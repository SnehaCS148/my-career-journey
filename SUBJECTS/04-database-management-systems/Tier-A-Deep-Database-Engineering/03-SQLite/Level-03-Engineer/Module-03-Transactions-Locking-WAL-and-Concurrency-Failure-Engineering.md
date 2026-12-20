# SQLite L3 — Engineer 🛠️
## Module 03 — Transactions, Locking, WAL and Concurrency Failure Engineering ⚡

**Suggested filename:** `03-transactions-locking-wal-and-concurrency-failure-engineering.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L3 — Engineer 🔬  
**Technology:** SQLite 🗄️

---

# 1. Welcome to the Database Traffic-Control Room 🚦

Imagine a college database with 10,000 students. 🎓

Different parts of the application are accessing the same database:

- Student application is reading profiles. 📱
- Admin panel is updating student records. 💻
- Attendance service is inserting attendance. 📝
- Examination service is updating marks. 📊
- Background synchronisation is uploading offline events. 🔄

Now imagine two operations happen simultaneously.

**Connection A:**

```sql
UPDATE accounts
SET balance = balance - 500
WHERE id = 1;
```

**Connection B:**

```sql
UPDATE accounts
SET balance = balance + 500
WHERE id = 2;
```

Both connections want to modify the database.

What happens?

Can they write simultaneously?

What if one transaction is halfway complete and the application crashes?

What if one connection reads data while another modifies it?

What if a connection holds a lock for too long?

These are not theoretical questions.

They are real database engineering problems. 🧠

SQLite provides transaction management, locking and journaling mechanisms to coordinate database operations and protect consistency.

Our job is to understand those mechanisms deeply enough to diagnose failures.

---

# 2. First Understand Concurrency — Multiple Workers, One Database 👥

## 2.1 What Is Concurrency?

Concurrency means multiple operations make progress during overlapping periods of time.

Imagine two students using one library.

- Student A is reading a book.
- Student B is also reading a book.
- Student C wants to modify a shared noticeboard.

Multiple reading operations can coexist.

But modifying shared information requires coordination.

A database faces a similar challenge.

## 2.2 Concurrency Is Not the Same as Parallelism

These concepts are related but different.

| Concurrency | Parallelism |
|---|---|
| Multiple operations overlap in time | Multiple operations execute simultaneously |
| Can occur on one CPU through scheduling | Requires actual simultaneous execution resources |
| Focuses on coordinating work | Focuses on executing work at the same time |

A system can be concurrent without executing every operation at the exact same instant.

## 2.3 SQLite's Important Concurrency Rule

SQLite supports multiple simultaneous database connections.

It also supports multiple readers under appropriate conditions.

However:

**SQLite allows only one writer at a time for a particular database file.**

This is one of the most important rules to remember.

It does not mean only one application can open the database.

It means write transactions are serialised.

### Visualise the Rule 🚦

```text
                 SQLITE DATABASE
                        |
             +----------+----------+
             |                     |
             v                     v
          READER A              READER B
             |                     |
             +----------+----------+
                        |
                  READER C
                        |
                        v
                  READ ACCESS


                 WRITE ACCESS

                  WRITER A
                     |
                     v
                WRITE SLOT
                     |
                     v
                DATABASE FILE
```

Multiple readers can coexist.

Only one writer can hold the write transaction at a time.

In WAL mode, readers can generally continue reading while a writer is active.

In rollback-journal mode, readers and writers have different locking interactions.

We will investigate both.

---

# 3. Transactions — A Group of Operations That Must Behave as One Unit 📦

Before discussing locks, understand transactions.

## 3.1 What Is a Transaction?

A transaction is a logical unit of database work.

Imagine transferring ₹500 from Account A to Account B.

Two operations are required:

1. Subtract ₹500 from Account A.
2. Add ₹500 to Account B.

If only the first operation succeeds, money disappears from the combined account balance.

If only the second operation succeeds, money appears from nowhere.

We need both operations to succeed together or neither to take effect.

That is why we use a transaction.

## 3.2 Banking Example

Initial balances:

```text
Account A = ₹5,000
Account B = ₹2,000

Total = ₹7,000
```

Transfer ₹500.

Expected balances:

```text
Account A = ₹4,500
Account B = ₹2,500

Total = ₹7,000
```

The total remains unchanged.

## 3.3 Transaction Diagram

```text
             BEGIN TRANSACTION
                     |
                     v
          SUBTRACT ₹500 FROM A
                     |
                     v
            ADD ₹500 TO B
                     |
                     v
             CHECK BUSINESS RULE
                     |
             +-------+-------+
             |               |
          SUCCESS          FAILURE
             |               |
             v               v
          COMMIT          ROLLBACK
             |               |
             v               v
        SAVE CHANGES     UNDO CHANGES
```

The transaction protects the logical operation.

## 3.4 SQL Transaction Commands

SQLite supports the following transaction commands:

| Command | Purpose |
|---|---|
| `BEGIN` | Start a transaction |
| `COMMIT` | Commit a transaction |
| `ROLLBACK` | Undo uncommitted transaction changes |
| `SAVEPOINT` | Create a nested rollback boundary |
| `RELEASE` | Release a savepoint |
| `ROLLBACK TO` | Roll back to a savepoint |

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE id = 1;

UPDATE accounts
SET balance = balance + 500
WHERE id = 2;

COMMIT;
```

If something goes wrong before the commit:

```sql
ROLLBACK;
```

The uncommitted changes are undone.

---

# 4. ACID Properties — The Four Rules of Reliable Transactions 🛡️

ACID is a fundamental database concept.

It stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Remember it as the four pillars of transaction reliability. 🏛️

## 4.1 Atomicity — All or Nothing

Imagine a transaction contains three operations.

```text
Operation 1: SUCCESS
Operation 2: SUCCESS
Operation 3: FAILURE
```

Atomicity means the transaction does not leave only the first two operations committed as if the complete operation had succeeded.

The transaction is rolled back when appropriate.

**All operations in a transaction are committed together or their uncommitted effects are rolled back.**

## 4.2 Consistency — Preserve Database Rules

Suppose an account balance must never become negative.

You can enforce a rule:

```sql
CREATE TABLE accounts (
    id INTEGER PRIMARY KEY,
    balance INTEGER NOT NULL
        CHECK (balance >= 0)
);
```

A transaction must preserve applicable database constraints.

Consistency does not mean every application business rule is automatically understood by SQLite.

The application must also implement its business rules correctly.

## 4.3 Isolation — Control Interference

Imagine two transactions modify related data.

Without proper isolation, one operation might observe an inconsistent state or encounter a concurrency conflict.

SQLite uses locking, snapshots and transaction rules to coordinate concurrent access.

The precise behaviour depends on journal mode and transaction type.

## 4.4 Durability — Committed Means Persistent

After a transaction commits, SQLite is designed to preserve the committed changes across failures according to the configured durability settings and underlying storage guarantees.

However, durability is influenced by:

- Journal mode.
- `synchronous` setting.
- Filesystem behaviour.
- Operating-system behaviour.
- Storage hardware.
- Whether the hardware honours synchronisation requests.

Do not treat durability as independent of configuration.

---

# 5. SQLite Transaction Modes — DEFERRED, IMMEDIATE and EXCLUSIVE 🚦

SQLite supports three transaction-start modes.

These modes influence when locking and write access are acquired.

## 5.1 BEGIN DEFERRED

```sql
BEGIN DEFERRED;
```

This is the default transaction mode when `BEGIN` is used without an explicit mode.

The transaction does not immediately acquire a write transaction.

It begins as a deferred transaction.

If the first operation is a read, the transaction initially establishes read access.

If a later operation attempts to write, SQLite must obtain the necessary write access.

### Timeline

```text
BEGIN DEFERRED
       |
       v
   READ DATA
       |
       v
OTHER CONNECTION MAY WRITE
       |
       v
TRY TO WRITE
       |
       v
WRITE UPGRADE MAY FAIL
```

This behaviour matters when multiple connections are active.

## 5.2 BEGIN IMMEDIATE

```sql
BEGIN IMMEDIATE;
```

This attempts to start a write transaction immediately.

If another connection already holds a conflicting write transaction, SQLite may return `SQLITE_BUSY`.

Why use it?

Because it can reveal write contention at the beginning rather than after the application has performed preliminary work.

### Timeline

```text
BEGIN IMMEDIATE
       |
       v
REQUEST WRITE ACCESS
       |
       +------------------+
       |                  |
    AVAILABLE           BUSY
       |                  |
       v                  v
  START WRITE       WAIT / FAIL
```

This is useful when an application knows it intends to perform writes.

## 5.3 BEGIN EXCLUSIVE

```sql
BEGIN EXCLUSIVE;
```

This requests an exclusive transaction.

Its behaviour depends on the journaling mode.

In rollback-journal modes, it prevents other connections from reading while the exclusive transaction is active.

In WAL mode, `BEGIN EXCLUSIVE` and `BEGIN IMMEDIATE` have equivalent locking behaviour.

## 5.4 Comparison

| Transaction mode | Behaviour |
|---|---|
| DEFERRED | Delays write-transaction acquisition |
| IMMEDIATE | Attempts to acquire write transaction immediately |
| EXCLUSIVE | Requests exclusive access, with mode-dependent behaviour |

### Important Engineering Rule

Do not choose transaction modes based on habit.

Choose them according to the operation's requirements and the application's concurrency behaviour.

---

# 6. SQLite Locking — Who Gets to Access the Database? 🔐

A lock is a coordination mechanism.

It controls which operations can access or modify shared database resources.

Think of a meeting room.

- Multiple people may be allowed to observe a public presentation.
- Only one person may control the projector.
- Nobody should change the presentation while another person is modifying it without coordination.

SQLite uses locking to coordinate database access.

## 6.1 Rollback-Journal Locking States

In traditional rollback-journal locking, SQLite documents several lock states:

1. UNLOCKED.
2. SHARED.
3. RESERVED.
4. PENDING.
5. EXCLUSIVE.

Let's understand them.

### UNLOCKED

The connection holds no database lock.

Other connections can access the database according to their own locking requirements.

### SHARED

A connection holds a shared read lock.

Multiple connections may hold shared locks simultaneously.

Readers can coexist.

### RESERVED

A connection has indicated its intention to write.

It can hold a RESERVED lock while existing readers continue.

Only one RESERVED lock is allowed.

### PENDING

A connection is preparing to obtain exclusive access.

New readers are prevented from obtaining new shared locks.

Existing readers may still need to finish.

### EXCLUSIVE

The connection has exclusive access.

Other connections cannot hold conflicting database locks.

## 6.2 Lock Progression

```text
       UNLOCKED
           |
           v
        SHARED
           |
           v
       RESERVED
           |
           v
        PENDING
           |
           v
       EXCLUSIVE
```

This is a conceptual progression for rollback-journal write acquisition.

Not every transaction follows every state in a simple linear fashion.

SQLite's exact lock behaviour depends on transaction type and journal mode.

## 6.3 Why Do These States Matter?

Suppose a writer is waiting for readers to finish.

If a new reader keeps arriving, the writer may experience additional delay.

The PENDING state helps prevent new readers from continually joining while the writer is trying to obtain exclusive access.

This is part of SQLite's locking coordination.

---

# 7. Rollback Journal vs WAL — Two Different Strategies 📚

SQLite supports different journaling modes.

Two particularly important modes are:

- Rollback journal.
- Write-Ahead Logging, commonly called WAL.

Let's understand the difference.

## 7.1 Rollback Journal

In rollback-journal mode, SQLite uses a journal file to preserve original page content before modified database pages are written.

Think of editing a document.

Before changing a page, you preserve the original version.

If the operation fails before commit, the original information can be used to restore the database.

### Simplified Diagram

```text
             ORIGINAL DATABASE
                     |
                     v
             MODIFY PAGE DATA
                     |
                     v
            SAVE ORIGINAL PAGE
              IN JOURNAL FILE
                     |
                     v
             WRITE DB CHANGES
                     |
                     v
                  COMMIT
```

The rollback journal helps SQLite recover from interrupted transactions.

## 7.2 Write-Ahead Logging

WAL follows a different approach.

Instead of immediately writing changed database pages into the main database file, SQLite appends changes to a write-ahead log.

The main database file is updated later through checkpointing.

### WAL Diagram

```text
               APPLICATION
                    |
                    v
              WRITE TRANSACTION
                    |
                    v
               WAL FILE
                    |
                    v
             COMMIT RECORD
                    |
                    v
            TRANSACTION COMMITTED
                    |
                    v
               CHECKPOINT
                    |
                    v
             MAIN DATABASE FILE
```

The important principle:

**Changes are written to the WAL before they are checkpointed into the main database file.**

## 7.3 Why Is WAL Useful?

WAL often improves concurrency for applications with overlapping reads and writes.

Readers can continue reading an appropriate database snapshot while a writer appends changes to the WAL.

However:

**WAL does not allow multiple simultaneous writers.**

SQLite still permits only one writer at a time per database file.

---

# 8. WAL Internals — Understand the Log Structure 🧠

Now let's go deeper.

A WAL file is not simply a text log.

It contains structured binary information.

## 8.1 WAL File Structure

Conceptually:

```text
+-----------------------------------+
| WAL Header                        |
+-----------------------------------+
| Frame 1                           |
|                                   |
| Page Number                       |
| Database Size Information         |
| Checksums                         |
| Page Data                         |
+-----------------------------------+
| Frame 2                           |
|                                   |
| Page Number                       |
| Database Size Information         |
| Checksums                         |
| Page Data                         |
+-----------------------------------+
| Frame 3                           |
+-----------------------------------+
| ...                               |
+-----------------------------------+
```

The WAL header contains information about the WAL format and checksum configuration.

Each frame contains a database-page image and associated metadata.

## 8.2 What Is a WAL Frame?

A frame represents a page image written to the WAL.

When a transaction modifies a database page, SQLite can append the modified page to the WAL.

The WAL can contain multiple frames belonging to one or more transactions.

A commit marker in the relevant frame metadata indicates the completion of a transaction.

## 8.3 Why Are Checksums Important?

WAL structures use checksums to help detect invalid or damaged log content.

Checksums help with integrity verification of the WAL format.

They are not a replacement for backups or complete hardware-level reliability.

## 8.4 WAL Shared-Memory File

In WAL mode, SQLite commonly uses a shared-memory file with the `-shm` suffix.

Example:

```text
college.db
college.db-wal
college.db-shm
```

The shared-memory structure coordinates WAL access.

It contains information used for reader and writer coordination.

The SHM file is reconstructible and is not itself the durable record of committed transaction data.

Do not manually delete it while the database is active.

---

# 9. WAL Reader Snapshots and End Marks 👀

This is one of the most important WAL concepts.

Imagine a reader begins reading while a writer is modifying the database.

The reader needs a consistent view of the database.

It should not see half of one transaction and half of another.

SQLite uses snapshot-related WAL mechanisms to provide consistent reading.

## 9.1 What Is an End Mark?

A WAL reader identifies a point in the WAL that defines the committed history visible to that reader.

This is commonly described as the reader's end mark.

The reader sees the database state represented by the main database file plus applicable committed WAL frames up to that point.

### Visual Example

```text
WAL HISTORY
------------------------------------------------
Frame 1 | Frame 2 | Frame 3 | Frame 4 | Frame 5
------------------------------------------------
                      ^
                      |
                  READER A
                  END MARK

New writer activity:
                                      |
                                      v
                              Frame 6 | Frame 7
```

Reader A continues using its established snapshot.

Newer WAL frames do not automatically change that reader's view.

## 9.2 Why Does This Matter?

It allows a reader to continue reading a consistent snapshot while a writer makes progress.

This is one of the reasons WAL can provide better reader/writer coexistence.

## 9.3 Long-Running Readers

A long-running reader can prevent a checkpoint from fully advancing beyond the reader's required snapshot.

As a result, the WAL may continue growing.

This is called checkpoint pressure or checkpoint starvation in relevant situations.

It is an important production diagnostic issue.

---

# 10. Checkpointing — Move WAL Changes into the Main Database 📦

A checkpoint transfers eligible committed changes from the WAL into the main database file.

Think of the WAL as a temporary work ledger.

Checkpointing incorporates the completed work into the main database.

## 10.1 Checkpoint Diagram

```text
            MAIN DATABASE
                  |
                  |
             +----+----+
             |         |
             |   WAL   |
             |         |
             +----+----+
                  |
                  v
              CHECKPOINT
                  |
                  v
        APPLY ELIGIBLE WAL PAGES
                  |
                  v
            MAIN DATABASE
             UPDATED
```

## 10.2 Checkpoint Modes

SQLite supports several checkpoint modes.

| Mode | General behaviour |
|---|---|
| PASSIVE | Checkpoint what can be checkpointed without waiting aggressively |
| FULL | Attempts a complete checkpoint, waiting as necessary |
| RESTART | Like FULL, then attempts to restart WAL reuse |
| TRUNCATE | Like RESTART, then truncates the WAL file when possible |

Example:

```sql
PRAGMA wal_checkpoint(PASSIVE);
```

Another example:

```sql
PRAGMA wal_checkpoint(TRUNCATE);
```

These commands should be used with an understanding of active readers, writers and application workload.

## 10.3 Why Can the WAL Become Large?

Possible causes include:

- Continuous write activity.
- Long-running readers.
- Checkpoints not keeping up with writes.
- Checkpoint configuration.
- Application activity preventing complete checkpoint progress.

A large WAL file does not automatically mean corruption.

It may indicate that checkpointing cannot fully advance.

---

# 11. SQLite Concurrency Errors — BUSY vs LOCKED 🚨

Now we reach practical troubleshooting.

Two errors are especially important:

- `SQLITE_BUSY`
- `SQLITE_LOCKED`

They are related but not identical.

## 11.1 SQLITE_BUSY

`SQLITE_BUSY` generally means the requested operation cannot proceed because another database connection or process holds a conflicting lock.

Example:

Connection A:

```sql
BEGIN IMMEDIATE;

UPDATE accounts
SET balance = balance - 100
WHERE id = 1;
```

Connection A has an active write transaction.

Connection B:

```sql
BEGIN IMMEDIATE;
```

Connection B may receive `SQLITE_BUSY`.

Why?

Because the database already has a writer.

## 11.2 SQLITE_LOCKED

`SQLITE_LOCKED` generally indicates a conflict involving locks within the same connection or shared-cache locking mechanisms.

The precise cause depends on the API and configuration.

It should not be treated as simply another spelling of `SQLITE_BUSY`.

## 11.3 Comparison

| Error | General interpretation |
|---|---|
| SQLITE_BUSY | Conflicting database lock held by another connection or process |
| SQLITE_LOCKED | Lock conflict involving the same connection or shared-cache context |

## 11.4 Engineering Response

Do not blindly retry every database error.

First identify the cause.

For `SQLITE_BUSY`, a bounded retry may be appropriate when:

- The operation is safe to retry.
- The transaction can be restarted correctly.
- The error is genuinely transient.
- The retry policy has a finite limit.

For `SQLITE_LOCKED`, investigate the connection or shared-cache usage pattern.

---

# 12. BUSY_SNAPSHOT — A More Advanced WAL Failure ⚠️

This is a particularly important L3 concept.

Imagine:

1. Connection A begins a read transaction.
2. Connection A reads a snapshot.
3. Connection B modifies and commits the database.
4. Connection A attempts to upgrade its older read transaction into a writer.

Under relevant WAL snapshot conditions, A may encounter `SQLITE_BUSY_SNAPSHOT`.

Why?

Because the snapshot A started from is no longer suitable for upgrading to a write transaction without violating the required consistency model.

## 12.1 Timeline

```text
TIME
 |
 v

A: BEGIN DEFERRED
 |
 v
A: READ SNAPSHOT
 |
 |
B: BEGIN IMMEDIATE
 |
 v
B: UPDATE
 |
 v
B: COMMIT
 |
 |
A: ATTEMPT WRITE
 |
 v
BUSY_SNAPSHOT
```

## 12.2 Correct Recovery Approach

The transaction generally needs to be rolled back and restarted.

A simplified pattern:

```python
import sqlite3


def update_student(database_path, student_id):
    connection = sqlite3.connect(
        database_path,
        timeout=5
    )

    try:
        connection.execute(
            "BEGIN IMMEDIATE"
        )

        connection.execute(
            """
            UPDATE students
            SET marks = marks + 1
            WHERE id = ?
            """,
            (student_id,)
        )

        connection.commit()

    except sqlite3.Error:
        connection.rollback()
        raise

    finally:
        connection.close()
```

Starting with `BEGIN IMMEDIATE` can avoid some read-to-write upgrade conflicts by obtaining the write transaction before performing reads.

But it also acquires write access earlier, which may increase contention.

Choose transaction design based on the workload.

---

# 13. Busy Timeout — Should SQLite Wait? ⏳

Suppose a connection wants to write, but another connection currently holds the write transaction.

Should SQLite fail immediately?

Not necessarily.

A busy timeout allows SQLite to wait for a limited period when encountering certain lock conflicts.

Example:

```python
import sqlite3

connection = sqlite3.connect(
    "college.db",
    timeout=5
)
```

This configures a timeout of approximately five seconds for applicable busy handling.

You can also use:

```sql
PRAGMA busy_timeout = 5000;
```

The value is in milliseconds.

## 13.1 What Does Busy Timeout Actually Do?

Conceptually:

```text
WRITE REQUEST
     |
     v
LOCK AVAILABLE?
     |
 +---+---+
 |       |
YES      NO
 |       |
 v       v
WRITE   WAIT
         |
         v
    LOCK AVAILABLE?
         |
     +---+---+
     |       |
    YES      NO
     |       |
     v       v
   WRITE   BUSY ERROR
```

A timeout does not guarantee the operation will succeed.

It only provides a waiting opportunity for applicable busy conditions.

## 13.2 Should You Set a Very Large Timeout?

Not automatically.

A very large timeout may cause requests to wait excessively.

It can hide architectural problems such as:

- Long transactions.
- Poor transaction boundaries.
- Excessive write contention.
- Slow work performed inside transactions.

The correct timeout depends on application requirements.

---

# 14. Retry Engineering — Never Retry Blindly 🔁

Retries can help recover from temporary contention.

But careless retries can create serious problems.

Imagine a payment operation.

The application sends a payment request.

The database operation commits, but the application loses the response.

The application retries.

If the operation is not designed safely, the payment may be applied twice.

This is why we need idempotency.

## 14.1 What Is Idempotency?

An operation is idempotent if repeating it produces the same intended effect as performing it once.

Mathematically:

```text
f(f(x)) = f(x)
```

For example, setting an account status to `inactive` is naturally idempotent when implemented as a state-setting operation.

Incrementing a balance by ₹500 is not naturally idempotent.

Executing it twice increments the balance twice.

## 14.2 Idempotency Key

A payment or synchronisation request can carry a unique request identifier.

Example:

```sql
CREATE TABLE payment_requests (
    request_id TEXT PRIMARY KEY,
    account_id INTEGER NOT NULL,
    amount INTEGER NOT NULL,
    status TEXT NOT NULL
);
```

The application records the request identifier.

A repeated request with the same identifier can be recognised rather than applied again.

This requires careful transaction design so that recording the idempotency key and applying the business operation are atomic.

## 14.3 Bounded Retry Example

```python
import sqlite3
import time


def execute_with_retry(
    database_path,
    operation,
    attempts=4
):
    for attempt in range(attempts):
        connection = sqlite3.connect(
            database_path,
            timeout=1
        )

        try:
            result = operation(connection)
            connection.commit()
            return result

        except sqlite3.OperationalError as error:
            connection.rollback()

            error_code = getattr(
                error,
                "sqlite_errorcode",
                None
            )

            if error_code != sqlite3.SQLITE_BUSY:
                raise

            if attempt == attempts - 1:
                raise

            time.sleep(
                0.1 * (2 ** attempt)
            )

        except Exception:
            connection.rollback()
            raise

        finally:
            connection.close()
```

This is an educational pattern, not a universal production retry implementation.

A production implementation must consider:

- Extended SQLite error codes.
- Transaction restart semantics.
- Whether the operation is idempotent.
- Maximum total retry time.
- Cancellation.
- Logging.
- Connection lifecycle.
- Whether the error is actually transient.

Never retry every `OperationalError` as if it were a lock conflict.

---

# 15. Threading and Process Concurrency 👥

SQLite can be used by applications with multiple threads and processes.

But connection ownership and threading configuration matter.

## 15.1 SQLite Threading Modes

SQLite documents three threading modes:

### Single-Thread

Mutexing is disabled.

SQLite must not be used concurrently in ways that require internal thread safety.

### Multi-Thread

Multiple threads may use SQLite, but a single database connection or derived statement must not be used simultaneously by multiple threads.

### Serialized

SQLite serialises access to connection objects and related operations using mutexes.

The selected mode depends on build-time and runtime configuration.

## 15.2 Python Connection Thread Affinity

Python's standard `sqlite3` module normally checks that a connection is used from the thread that created it.

Example:

```python
connection = sqlite3.connect(
    "college.db"
)
```

Passing this connection to another thread may raise an error.

The parameter:

```python
check_same_thread=False
```

disables that Python-side check.

It does not automatically make every application-level use safe.

You still need proper coordination and transaction ownership.

## 15.3 Better Connection Ownership

A safer general design is:

```text
THREAD A
   |
   v
CONNECTION A

THREAD B
   |
   v
CONNECTION B

THREAD C
   |
   v
CONNECTION C
```

Each thread owns its connection.

This avoids uncontrolled sharing of a single connection object.

It does not remove SQLite's one-writer-at-a-time rule.

## 15.4 Multi-Process Access

Different processes can open the same database file when the underlying filesystem and SQLite VFS provide the required locking behaviour.

However, WAL mode relies on shared-memory coordination and is not suitable for every network filesystem or multi-host arrangement.

For multi-host shared database access, use an architecture designed for that environment rather than assuming SQLite file sharing will behave like a database server.

---

# 16. Async Applications and SQLite ⚡

Modern applications frequently use asynchronous frameworks.

For example:

- FastAPI.
- Async Python services.
- Desktop applications.
- Event-driven systems.

But SQLite operations through Python's standard `sqlite3` interface are synchronous.

A slow database operation can block the thread executing it.

## 16.1 The Problem

Imagine an asynchronous web server:

```text
REQUEST A
    |
    v
DATABASE QUERY
    |
    v
BLOCKING OPERATION
```

If the event-loop thread performs a blocking operation, unrelated requests may be delayed.

## 16.2 Better Approaches

Depending on the architecture:

- Use a thread pool for synchronous database work.
- Use an appropriate asynchronous SQLite wrapper.
- Keep transactions short.
- Avoid long-running operations on the event loop.
- Use explicit connection ownership.
- Avoid unbounded write queues.

An asynchronous wrapper does not transform SQLite into a multi-writer database.

It changes how the application waits for database operations.

## 16.3 Important Distinction

```text
ASYNC APPLICATION
       |
       v
MULTIPLE CONCURRENT TASKS
       |
       v
DATABASE CONNECTION MANAGEMENT
       |
       v
SQLITE
       |
       v
ONE WRITER AT A TIME
```

Asynchronous execution and database write concurrency are separate concepts.

---

# 17. Connection Pooling — Does SQLite Need It? 🔌

Server databases commonly use connection pools to manage database connections.

SQLite has a different architecture.

It is embedded inside the application.

A connection pool may still be useful in some applications, but it does not create additional write capacity.

## 17.1 Why Not Create Unlimited Connections?

More connections can introduce:

- Additional memory use.
- More connection-management complexity.
- More concurrent transaction conflicts.
- More opportunities for `SQLITE_BUSY`.
- Complicated lifecycle management.

## 17.2 A Better Local-First Architecture

For a modest desktop or mobile application, consider:

```text
             APPLICATION
                  |
                  v
          DATABASE ACCESS LAYER
                  |
          +-------+-------+
          |               |
          v               v
      READ TASKS       WRITE QUEUE
          |               |
          v               v
      CONNECTIONS     WRITE OWNER
          |               |
          +-------+-------+
                  |
                  v
              SQLITE
```

This is an architectural pattern, not a mandatory SQLite requirement.

It can be useful when the application has many background tasks but relatively modest write throughput requirements.

---

# 18. Long-Running Transactions — The Silent Trouble Maker 🐌

Consider this code:

```python
connection.execute("BEGIN IMMEDIATE")

connection.execute(
    "UPDATE students SET marks = 90 WHERE id = 1"
)

time.sleep(30)

connection.commit()
```

What is wrong?

The application holds the write transaction while sleeping.

During that period, other writers may be unable to proceed.

This creates unnecessary contention.

## 18.1 Better Transaction Design

```python
connection.execute("BEGIN IMMEDIATE")

connection.execute(
    "UPDATE students SET marks = 90 WHERE id = 1"
)

connection.commit()
```

Keep transactions short.

Avoid doing unrelated work while holding write access.

Examples of work that should generally remain outside the transaction when possible:

- Network requests.
- File downloads.
- User interaction.
- Long computations.
- Waiting for external services.

The transaction should protect the database operation, not the entire application workflow.

---

# 19. Concurrency Failure Laboratory 🧪

Now we will reproduce a real SQLite write conflict.

## Lab 1 — Reproduce SQLITE_BUSY

Create:

`sqlite_busy_lab.py`

```python
import sqlite3
import threading
import time


DATABASE = "busy_lab.db"


def setup_database():
    connection = sqlite3.connect(DATABASE)

    connection.execute("""
    CREATE TABLE IF NOT EXISTS accounts (
        id INTEGER PRIMARY KEY,
        balance INTEGER NOT NULL
    )
    """)

    connection.execute(
        "INSERT OR IGNORE INTO accounts VALUES (1, 5000)"
    )

    connection.commit()
    connection.close()


def writer_a():
    connection = sqlite3.connect(
        DATABASE,
        timeout=1
    )

    try:
        connection.execute("BEGIN IMMEDIATE")

        connection.execute("""
        UPDATE accounts
        SET balance = balance - 100
        WHERE id = 1
        """)

        print("Writer A holds the write transaction")

        time.sleep(4)

        connection.commit()

        print("Writer A committed")

    finally:
        connection.close()


def writer_b():
    time.sleep(0.5)

    connection = sqlite3.connect(
        DATABASE,
        timeout=1
    )

    try:
        connection.execute("BEGIN IMMEDIATE")

        connection.execute("""
        UPDATE accounts
        SET balance = balance - 100
        WHERE id = 1
        """)

        connection.commit()

        print("Writer B committed")

    except sqlite3.OperationalError as error:
        print("Writer B error:", error)

        connection.rollback()

    finally:
        connection.close()


if __name__ == "__main__":
    setup_database()

    thread_a = threading.Thread(
        target=writer_a
    )

    thread_b = threading.Thread(
        target=writer_b
    )

    thread_a.start()
    thread_b.start()

    thread_a.join()
    thread_b.join()
```

### Expected Learning

Writer A starts its write transaction.

Writer B attempts to obtain write access while A still holds it.

With the short timeout, B may encounter a busy error.

Exact timing and output depend on scheduling and system conditions.

## Lab 2 — Observe Reader and Writer Behaviour in WAL Mode

Create a database:

```sql
PRAGMA journal_mode = WAL;
```

Open two connections.

Connection A:

```sql
BEGIN;

SELECT *
FROM students
WHERE id = 1;
```

Keep the transaction open.

Connection B:

```sql
BEGIN IMMEDIATE;

UPDATE students
SET marks = 95
WHERE id = 1;

COMMIT;
```

Observe that WAL can allow the writer to commit while A continues reading its established snapshot, subject to the relevant locking conditions.

Then query again through connection A.

The existing read transaction continues to observe its original snapshot.

End the transaction:

```sql
COMMIT;
```

Start a new read transaction and observe the updated value.

## Lab 3 — Investigate WAL Growth

1. Enable WAL mode.
2. Open a long-running read transaction.
3. Perform writes from another connection.
4. Observe WAL file growth.
5. Attempt checkpointing.
6. Finish the long-running reader.
7. Checkpoint again.
8. Compare the behaviour.

Do not assume that a particular file size or checkpoint result will occur on every machine.

## Lab 4 — Compare Transaction Modes

Test:

```sql
BEGIN DEFERRED;
```

```sql
BEGIN IMMEDIATE;
```

```sql
BEGIN EXCLUSIVE;
```

Perform experiments with:

- One reader.
- Two readers.
- One writer.
- Two writers.

Repeat the experiments in rollback-journal mode and WAL mode.

Record the observed differences.

---

# 20. Production Concurrency Design — DHritii Companion OS 🤖

Now imagine DHritii running on a user's laptop.

Different components want to access local state:

```text
          DHritii Companion OS
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
    Learning    AI Memory    Sync Agent
      Agent       Agent        Agent
       |           |           |
       +-----------+-----------+
                   |
                   v
            SQLITE DATABASE
```

Possible problems:

- Multiple components try to write simultaneously.
- A synchronisation task holds a transaction too long.
- A read transaction remains open for several minutes.
- The WAL file grows.
- A retry applies the same event twice.
- A background operation blocks the application.

## 20.1 Recommended Design Principles

### Principle 1 — Short Transactions

Do not hold a write transaction while calling external services.

### Principle 2 — Explicit Connection Ownership

Avoid uncontrolled sharing of connection objects between threads.

### Principle 3 — Bounded Retry

Retries should have a maximum attempt count and an overall time budget.

### Principle 4 — Idempotent Synchronisation

Use stable event identifiers so repeated synchronisation requests do not duplicate logical operations.

### Principle 5 — Monitor WAL Behaviour

Track WAL size and checkpoint behaviour where operationally relevant.

### Principle 6 — Keep Central and Local Responsibilities Separate

SQLite can handle device-local state.

A shared central multi-user workload may require a server database such as PostgreSQL.

The right architecture depends on data ownership, workload and availability requirements.

---

# 21. Failure Investigation — The SCOPE Method 🕵️

When a database concurrency incident occurs, use a structured process.

## S — Symptom

What is happening?

Example:

"Application updates intermittently fail with database busy errors."

## C — Context

Understand:

- Number of connections.
- Number of processes.
- Journal mode.
- Transaction mode.
- Busy timeout.
- Application workload.
- Filesystem environment.

## O — Observation

Collect:

- Error codes.
- Error frequency.
- Transaction duration.
- WAL size.
- Checkpoint results.
- Query timings.

## P — Proof

Reproduce the failure in a controlled environment.

Test a hypothesis.

## E — Engineering Fix

Implement a change and verify it.

Possible fixes:

- Shorter transactions.
- Better write coordination.
- Correct retry policy.
- Improved idempotency.
- Appropriate journal mode.
- Correct connection ownership.
- Better checkpoint management.

Document the result.

Do not claim a root cause until the evidence supports it.

---

# 22. Common Misconceptions ❌

| Misconception | Correct understanding |
|---|---|
| SQLite supports only one connection. | Multiple connections are supported. |
| SQLite supports unlimited concurrent writers. | One writer at a time per database file. |
| WAL means multiple writers. | WAL improves reader/writer coexistence, not writer parallelism. |
| Busy timeout guarantees success. | It only allows limited waiting for applicable busy conditions. |
| BUSY and LOCKED are identical. | They represent different classes of locking conflicts. |
| Async SQLite means concurrent writes. | Async wrappers do not remove the single-writer rule. |
| `check_same_thread=False` solves thread safety. | It disables a Python-side thread check, not application-level coordination requirements. |
| A large WAL file means corruption. | It can indicate checkpoint lag or long-running readers. |
| Every transaction must use IMMEDIATE. | Transaction mode should match workload requirements. |
| Retrying is always safe. | Non-idempotent operations may execute twice. |
| SHM contains the only committed data. | Durable committed WAL content resides in the WAL, not solely in SHM. |
| A successful COMMIT guarantees identical durability on every storage device. | Durability depends on settings and storage guarantees. |

---

# 23. AKTU Examination Preparation 🎓

## Short Questions

1. Define a transaction.
2. Explain ACID properties.
3. What is concurrency?
4. What is database locking?
5. Define WAL.
6. What is a checkpoint?
7. Differentiate SQLITE_BUSY and SQLITE_LOCKED.
8. What is a busy timeout?
9. Define idempotency.
10. What is a transaction savepoint?

## Long Questions

### Q1. Explain ACID properties with a suitable example.

Include:

- Atomicity.
- Consistency.
- Isolation.
- Durability.
- Banking transaction example.

### Q2. Explain SQLite transaction modes.

Include:

- DEFERRED.
- IMMEDIATE.
- EXCLUSIVE.
- Behavioural differences.
- Use cases.

### Q3. Explain rollback journal and WAL.

Include:

- Purpose.
- Write behaviour.
- Recovery.
- Reader/writer interaction.
- Checkpointing.
- Comparison.

### Q4. Explain database concurrency and locking.

Include:

- Shared lock.
- Reserved lock.
- Pending lock.
- Exclusive lock.
- Reader/writer coordination.

---

# 24. GATE-Oriented Concept Checks 🧠

### Question 1

SQLite WAL mode permits:

A. Unlimited simultaneous writers.  
B. Multiple readers and one writer at a time.  
C. Only one connection.  
D. No concurrent reads.

**Answer:** B.

### Question 2

Which transaction mode attempts to obtain write access at transaction start?

A. DEFERRED.  
B. IMMEDIATE.  
C. AUTOCOMMIT.  
D. READ ONLY.

**Answer:** B.

### Question 3

What does checkpointing generally accomplish in WAL mode?

A. Deletes the database schema.  
B. Moves eligible WAL changes into the main database file.  
C. Disables transactions.  
D. Removes every index.

**Answer:** B.

### Question 4

A reader has an older WAL snapshot and attempts to upgrade to a writer after another connection has committed changes.

Which error may occur?

A. SQLITE_BUSY_SNAPSHOT.  
B. SQLITE_SCHEMA only.  
C. SQLITE_NOTADB.  
D. SQLITE_MISMATCH.

**Answer:** A.

### Question 5

Why can long-running readers cause WAL growth?

A. They delete the main database.  
B. They can prevent checkpoints from fully advancing beyond the reader's required snapshot.  
C. They disable all indexes.  
D. They remove database pages.

**Answer:** B.

---

# 25. Knowledge Check — Can You Explain the Traffic System? 🎯

Answer these questions without reading the lesson.

1. What is concurrency?
2. How is concurrency different from parallelism?
3. Why does SQLite permit only one writer at a time?
4. What is a transaction?
5. Explain all four ACID properties.
6. What is the difference between DEFERRED and IMMEDIATE?
7. What is the difference between RESERVED and EXCLUSIVE locks?
8. Why does SQLite use rollback journals?
9. How does WAL work?
10. What is a WAL frame?
11. What is a reader end mark?
12. Why can long-running readers delay checkpoint progress?
13. What is the difference between BUSY and LOCKED?
14. What is BUSY_SNAPSHOT?
15. What does busy timeout do?
16. Why should retries be bounded?
17. What is idempotency?
18. Why is connection ownership important?
19. Why does asynchronous execution not create multiple SQLite writers?
20. How would you investigate intermittent database busy errors?

---

# 26. Module Mastery Checklist 🏆

| Competency | Required evidence |
|---|---|
| Transaction fundamentals | Implement correct transaction boundaries |
| ACID | Explain and demonstrate transaction properties |
| Transaction modes | Compare DEFERRED, IMMEDIATE and EXCLUSIVE |
| Locking | Explain rollback-journal lock states |
| WAL | Explain WAL header, frames and commit behaviour |
| Snapshots | Explain reader end marks |
| Checkpointing | Run and interpret checkpoint operations |
| Concurrency errors | Reproduce BUSY and investigate LOCKED |
| BUSY_SNAPSHOT | Explain the read-to-write upgrade conflict |
| Busy timeout | Configure and test bounded waiting |
| Retry engineering | Implement safe bounded retry behaviour |
| Idempotency | Prevent duplicate logical operations |
| Threading | Design connection ownership |
| Async applications | Prevent event-loop blocking |
| Production design | Design reliable local database access |
| Investigation | Document a reproducible concurrency failure |

**Completion standard:** You should be able to reproduce a locking problem, identify the responsible transaction pattern and demonstrate a safe correction. 🔬

---

# 27. Final Engineering Perspective 🚀

Let's imagine our database is a road.

Readers are vehicles moving through the road.

Writers are maintenance vehicles that need controlled access to modify the road infrastructure.

Transactions are journeys that must reach a valid destination.

Locks are traffic signals.

WAL is a record of changes waiting to be incorporated into the main database.

Checkpoints move eligible changes into the main database.

Retries are attempts to continue after temporary traffic congestion.

Idempotency prevents repeating the same logical journey from accidentally applying the operation twice.

```text
             DATABASE RELIABILITY
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
      TRANSACTIONS  LOCKING      WAL
          |           |           |
          v           v           v
       ATOMICITY   COORDINATION  RECOVERY
          |           |           |
          +-----------+-----------+
                      |
                      v
              SAFE CONCURRENCY
                      |
                      v
             RELIABLE APPLICATION
```

The most important lesson:

**A reliable database is not one where conflicts never happen; it is one where conflicts are correctly controlled, detected and handled.** 🧠

## Bridge to Module 04 🔗

We have now explored SQLite's storage engine, query performance and concurrency mechanisms. 🚀

In Module 04, we will investigate database reliability, integrity verification, backup and recovery engineering, corruption diagnosis, failure scenarios and recovery objectives. 🛡️

Our next question:

**Suppose your database file becomes corrupted, the application crashes during a write, or a user accidentally deletes important records — how do you recover safely without making the situation worse?** 🧯

That's where database engineering becomes reliability engineering. 😎
