# PostgreSQL L1 — Module 11: Concurrency Control, MVCC, Transaction Isolation and Locking Fundamentals 🔐

> **Tier:** A — Deep Engineering  
> **Mastery level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous module:** Module 10 — Transactions, ACID Properties and Transaction Management  
> **Next module:** Module 12 — Transaction Schedules, Serializability and Concurrency Anomalies

---

# 🎯 1. Learning Mission — How Does a Database Handle Thousands of Users?

Imagine you are building an online shopping application. 🛒

At 8 PM, thousands of customers are using it simultaneously.

- Customer A checks a laptop's price. 💻
- Customer B updates their delivery address. 📦
- Customer C purchases the last available laptop. 🛍️
- Customer D checks the same laptop's stock. 👀
- Customer E cancels an order. 🔄
- Customer F checks their payment history. 💳

All these operations may reach PostgreSQL at almost the same time.

Now imagine PostgreSQL had no concurrency-control mechanism.

😵 One customer might read incomplete changes, another might overwrite an update, and two customers might incorrectly purchase the same last item.

This is why databases need **concurrency control**.

## 1.1 What Will You Learn?

By the end of this module, you should understand:

1. What concurrency means in database systems.
2. Why concurrency control is necessary.
3. What serial and concurrent execution mean.
4. What a database schedule represents.
5. What MVCC means.
6. Why PostgreSQL maintains multiple row versions.
7. How PostgreSQL determines which row version a transaction can see.
8. What transaction snapshots are.
9. How READ COMMITTED works.
10. How REPEATABLE READ works.
11. How SERIALIZABLE works.
12. What database locks are.
13. The difference between row-level and table-level locks.
14. How `SELECT FOR UPDATE` works.
15. How PostgreSQL handles concurrent updates.
16. What deadlocks are and how to investigate them.
17. How to inspect running transactions and locks.

Our goal is not merely to memorise definitions.

We want to understand how PostgreSQL behaves when multiple users interact with the same data. 🧠

---

# 🌉 2. Knowledge Bridge — What Did Module 10 Teach Us?

In Module 10, we studied transactions and ACID properties.

Remember these four properties:

| ACID property | Main responsibility |
|---|---|
| Atomicity | All or nothing |
| Consistency | Preserve integrity rules |
| Isolation | Control concurrent transaction interactions |
| Durability | Preserve committed changes |

Today, we will focus primarily on **Isolation**.

Consider two transactions:

```text
TRANSACTION A                  TRANSACTION B

BEGIN                          BEGIN

READ account balance           READ account balance

UPDATE account balance         UPDATE account balance

COMMIT                         COMMIT
```

Both transactions access the same database.

The database must coordinate their interactions.

This coordination is called concurrency control.

## 2.1 Connection to Earlier Modules

| Module | Connection |
|---|---|
| Module 05 | SQL execution and query plans |
| Module 07 | Heap tables, indexes and tuple locations |
| Module 09 | Constraints and integrity |
| Module 10 | Transactions and ACID |
| Module 11 | Concurrent transactions, MVCC and locks |

Remember our indexing lessons.

A PostgreSQL table stores rows in a heap relation, while indexes help locate rows.

But what happens when a row is updated while another transaction is reading it?

That is where MVCC becomes important. 🔍

---

# 🧩 3. What Is Concurrency?

Let's start with an everyday example.

Imagine a classroom with one whiteboard.

Three students are using it:

- Student A is reading a formula.
- Student B is writing a new formula.
- Student C is correcting an existing formula.

All three are interacting with the same resource.

This is similar to concurrent database access.

**Concurrency** means that multiple operations make progress during overlapping periods of time.

In a database, multiple transactions may execute concurrently.

## 3.1 Concurrent Execution

```text
TIME  ───────────────────────────────────────>

Transaction A:  BEGIN ─ READ ─ UPDATE ─ COMMIT
Transaction B:       BEGIN ─ READ ─ UPDATE ─ COMMIT
Transaction C:            BEGIN ─ READ ─ COMMIT
```

Notice that the operations overlap.

They do not necessarily execute one after another.

## 3.2 Why Is Concurrency Useful?

Without concurrency, a database might force every transaction to wait until all previous transactions finish.

Imagine 10,000 users waiting in a single queue.

That would be extremely inefficient.

Concurrency allows independent operations to make progress together.

Benefits include:

- Better resource utilisation.
- Higher throughput.
- Improved application responsiveness.
- Support for multiple simultaneous users.
- Better scalability.

But concurrency introduces correctness challenges.

---

# 🚦 4. Serial Execution vs Concurrent Execution

Before understanding MVCC, we must understand two execution models.

## 4.1 Serial Execution

In serial execution, one transaction completes before another transaction starts.

```text
TIME ───────────────────────────────────>

Transaction A:
[ BEGIN | READ | UPDATE | COMMIT ]

Transaction B:
                                  [ BEGIN | READ | UPDATE | COMMIT ]
```

There is no overlap between the transactions.

This is easier to reason about.

However, it can limit performance because other transactions must wait even when their operations could safely execute concurrently.

## 4.2 Concurrent Execution

In concurrent execution, operations from multiple transactions are interleaved.

```text
TIME ───────────────────────────────────>

Transaction A: BEGIN ─ READ ───── UPDATE ─ COMMIT
Transaction B:     BEGIN ─ READ ─ UPDATE ─ COMMIT
```

Concurrent execution improves throughput, but the database must control conflicting operations.

## 4.3 A Very Important Distinction

Concurrency does not mean every operation executes at precisely the same physical instant.

It means their execution periods overlap, and the system coordinates their progress.

A database can use CPU scheduling, multiple processes, locks and MVCC to manage this work.

---

# ⚠️ 5. What Can Go Wrong Without Concurrency Control?

Let's use a bank account.

Initial balance:

```text
Account 101 = ₹10,000
```

Two transactions operate on it.

- Transaction A deposits ₹2,000.
- Transaction B withdraws ₹1,000.

The expected final balance is:

\[
10000 + 2000 - 1000 = 11000
\]

But a badly coordinated read-modify-write implementation can lose an update.

## 5.1 Lost Update Problem

Imagine both transactions read the original balance.

```text
INITIAL BALANCE = ₹10,000

       TRANSACTION A       TRANSACTION B
             |                   |
             v                   v
       READ 10,000          READ 10,000
             |                   |
             v                   v
       ADD 2,000            SUBTRACT 1,000
             |                   |
             v                   v
       WRITE 12,000         WRITE 9,000
             |                   |
             +---------+---------+
                       |
                       v
              FINAL BALANCE = 9,000
```

The final balance is wrong.

Transaction A's update was overwritten by Transaction B.

The correct answer should have been ₹11,000.

This problem is called a **lost update**.

The diagram illustrates a dangerous read-modify-write pattern; exact outcomes depend on the database's isolation and update mechanism.

## 5.2 Why Does This Happen?

Because both transactions calculated their updates using the same old value.

The second write overwrote the first result.

## 5.3 A Safer SQL Approach

Instead of reading the balance into the application, modifying it there and writing it back, use an atomic SQL update:

```sql
UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 101;
```

And:

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 101;
```

PostgreSQL coordinates conflicting updates to the same row.

Under `READ COMMITTED`, an UPDATE that must wait for another concurrent update rechecks its search condition against the updated row version before proceeding.

This prevents the simple lost-update pattern shown above.

**Engineering lesson:** Express database changes as atomic SQL operations whenever possible. 🎯

---

# 🧠 6. What Is Concurrency Control?

Concurrency control is the collection of database mechanisms used to coordinate simultaneous transactions while preserving the required correctness guarantees.

Its responsibilities include:

- Controlling access to shared data.
- Managing conflicting modifications.
- Determining which row versions are visible.
- Preventing or detecting invalid concurrent outcomes.
- Coordinating transaction execution.
- Supporting the configured isolation level.

PostgreSQL uses several mechanisms.

Two especially important ones are:

1. Multi-Version Concurrency Control (MVCC).
2. Locking.

Let's understand them separately.

---

# 🧬 7. MVCC — Multi-Version Concurrency Control

This is the heart of today's module. ❤️

MVCC stands for:

**Multi-Version Concurrency Control.**

Let's break the name into three parts.

| Word | Meaning |
|---|---|
| Multi | Multiple |
| Version | Different versions of the same logical row |
| Concurrency | Multiple transactions working simultaneously |

Therefore, MVCC means a concurrency-control approach that maintains multiple versions of data so transactions can access appropriate versions according to visibility rules.

## 7.1 First Understand the Problem

Suppose a student record contains:

```text
student_id = 101
name = Aman
age = 20
```

Transaction A is reading this student.

At the same time, Transaction B wants to change the student's age to 21.

A simple approach might force the reader to wait until the writer finishes.

But that could unnecessarily reduce concurrency.

PostgreSQL uses MVCC to allow readers and writers to interact more efficiently.

## 7.2 The Multiple-Version Idea

Think of a student's record as a sequence of photographs. 📸

```text
STUDENT 101

VERSION 1
Name: Aman
Age: 20
     |
     v
VERSION 2
Name: Aman
Age: 21
     |
     v
VERSION 3
Name: Aman
Age: 22
```

These are conceptual versions of the same logical row.

Different transactions may be allowed to see different versions depending on their snapshots and the transaction visibility rules.

**Important:** PostgreSQL does not simply overwrite every old row immediately when an UPDATE happens.

An UPDATE generally creates a new tuple version, while the previous version becomes obsolete for transactions that can no longer see it.

The old version may remain physically present until PostgreSQL determines that it can be removed safely.

## 7.3 MVCC Visualisation

```text
                  STUDENT 101
                       |
              +--------+--------+
              |                 |
              v                 v
         OLD VERSION        NEW VERSION
              |                 |
          Age = 20           Age = 21
              |                 |
              v                 v
       Some snapshots       Newer snapshots
       may see this         may see this
```

This is a conceptual representation, not a literal guarantee that every transaction sees one of these versions without considering its snapshot.

## 7.4 Why Is MVCC Useful?

MVCC allows PostgreSQL to support many read operations without requiring ordinary readers to block writers or ordinary writers to block readers.

For example:

- Transaction A reads a row.
- Transaction B updates that row.
- Transaction A can continue reading the version visible to its snapshot.
- Transaction B can commit its new version.

This reduces unnecessary read-write blocking.

However, conflicting writes still require coordination.

MVCC does not eliminate locks.

---

# 🏗️ 8. How PostgreSQL Stores Row Versions

Now let's connect MVCC with the PostgreSQL storage architecture we learned earlier.

PostgreSQL stores table data in heap pages.

A page contains physical tuples.

When a row is updated, PostgreSQL commonly creates a new tuple version.

Each tuple includes system metadata that helps PostgreSQL determine transaction visibility.

Two particularly important fields are:

- `xmin`
- `xmax`

## 8.1 What Is xmin?

`xmin` identifies the transaction that inserted the tuple version.

Think:

**xmin = Who created this row version?**

## 8.2 What Is xmax?

`xmax` is transaction-related metadata associated with the tuple's deletion or replacement.

Think:

**xmax = Which transaction is associated with ending this version's normal visibility?**

There are important implementation details involving aborted transactions, multixacts and other states, so `xmax` should not be interpreted as a simple universally valid deletion timestamp.

## 8.3 Example

Suppose transaction 100 inserts a student.

```text
student_id = 101
name = Aman
age = 20
xmin = 100
xmax = 0
```

The transaction metadata is simplified for learning.

Now transaction 110 updates the age.

PostgreSQL may produce a new version:

```text
OLD VERSION
student_id = 101
name = Aman
age = 20
xmin = 100
xmax = 110
```

```text
NEW VERSION
student_id = 101
name = Aman
age = 21
xmin = 110
xmax = 0
```

The old tuple is associated with transaction 110 ending its normal visibility.

The new tuple was created by transaction 110.

Whether a particular transaction can see either tuple depends on transaction visibility rules and commit status.

## 8.4 Inspecting Tuple Metadata

PostgreSQL exposes system columns such as:

```sql
SELECT
    xmin,
    xmax,
    ctid,
    *
FROM students;
```

You may observe transaction-related metadata.

However:

- Transaction IDs can wrap around.
- Their values should not be treated as permanent application identifiers.
- `xmax` can have meanings beyond a simple deletion marker.
- `ctid` identifies a physical tuple location and is not a stable primary key.
- PostgreSQL may reuse or change physical tuple locations.

Do not build application logic around these internal fields.

They are useful for learning and diagnostics.

---

# 👁️ 9. Transaction Visibility — Which Version Can I See?

Now comes the most interesting question.

Suppose a row has multiple versions.

How does PostgreSQL decide which version a transaction can see?

It uses transaction visibility rules.

A major part of this is the **snapshot**.

## 9.1 What Is a Snapshot?

A transaction snapshot represents a view of transaction visibility at a particular point.

It helps PostgreSQL determine which concurrent transaction changes are visible to a query.

Imagine a classroom attendance register.

At 9 AM, you take a photograph of the attendance list.

At 9:05 AM, another student enters.

Your photograph does not automatically change.

It still represents the attendance state captured at 9 AM.

A database snapshot is conceptually similar, although PostgreSQL's internal visibility rules are more sophisticated.

## 9.2 Snapshot Example

```text
TIME
 |
 |  Transaction A starts
 |          |
 |          v
 |     SNAPSHOT A
 |          |
 |          |
 |  Transaction B updates row
 |          |
 |          v
 |       COMMIT
 |          |
 |          |
 |  Transaction A reads row
 |          |
 v
```

Whether Transaction A sees Transaction B's update depends on its isolation level and snapshot rules.

At `READ COMMITTED`, PostgreSQL normally takes a new snapshot for each statement.

At `REPEATABLE READ`, it uses a transaction-level snapshot.

We will compare these behaviours shortly.

---

# 🔬 10. MVCC Does Not Mean There Are No Locks

This is a common misunderstanding.

Some learners think:

"PostgreSQL uses MVCC, so it does not need locks."

That is incorrect.

MVCC and locking work together.

| MVCC | Locking |
|---|---|
| Maintains row versions | Coordinates conflicting access |
| Helps determine row visibility | Protects operations that require coordination |
| Supports non-blocking ordinary reads | Makes conflicting writes wait or fail |
| Works through snapshots and tuple metadata | Works through lock acquisition and compatibility |

For example:

A normal SELECT can often read an older visible row version while another transaction updates the row.

But two transactions trying to modify the same row may need to wait for each other.

**Remember:** MVCC reduces unnecessary blocking; it does not remove concurrency conflicts.

---

# 🔒 11. What Is a Database Lock?

Imagine a library has one rare book.

Two students want to edit its official catalogue entry.

The librarian temporarily controls access so the catalogue does not become inconsistent.

A database lock is a coordination mechanism that restricts conflicting operations on a database resource.

Locks may apply to:

- Tables.
- Rows.
- Pages in some database systems.
- Other database resources.

PostgreSQL uses several lock types and modes.

## 11.1 Why Are Locks Necessary?

Consider two transactions trying to update the same bank account.

```text
TRANSACTION A              TRANSACTION B

UPDATE account             UPDATE account
       |                         |
       v                         v
ACQUIRES ROW LOCK          REQUESTS CONFLICTING LOCK
       |                         |
       v                         v
MODIFIES ROW                WAITS
       |
       v
COMMIT
       |
       +-------------------------+
                                 |
                                 v
                         CONTINUES AFTER WAIT
```

The exact behaviour depends on the lock modes and transaction isolation level.

## 11.2 Lock Duration

Many PostgreSQL transaction locks remain held until the transaction ends.

For example, a row lock acquired through `SELECT FOR UPDATE` normally remains until the transaction commits or rolls back.

This is why long-running transactions can create serious operational problems.

---

# 🧱 12. Table-Level Locks

PostgreSQL uses table-level locks to coordinate operations on entire relations.

For example, an ordinary SELECT acquires an `ACCESS SHARE` table lock.

An UPDATE acquires a `ROW EXCLUSIVE` table lock.

These names are PostgreSQL lock modes.

## 12.1 Important Table Lock Modes

| Lock mode | General purpose |
|---|---|
| ACCESS SHARE | Ordinary reads |
| ROW SHARE | Used by locking SELECT commands |
| ROW EXCLUSIVE | Common data modification commands |
| SHARE UPDATE EXCLUSIVE | Used by certain maintenance operations |
| SHARE | Restricts concurrent modifications |
| SHARE ROW EXCLUSIVE | Stronger coordination |
| EXCLUSIVE | Restricts many conflicting operations |
| ACCESS EXCLUSIVE | Strongest table lock; blocks ordinary access including SELECT |

## 12.2 Example

```sql
SELECT *
FROM students;
```

This normally acquires an `ACCESS SHARE` lock on the table.

An UPDATE:

```sql
UPDATE students
SET age = 21
WHERE student_id = 101;
```

Normally acquires a `ROW EXCLUSIVE` table lock.

These two modes are compatible.

That is why an ordinary SELECT does not automatically block an UPDATE.

The SELECT can still read an appropriate visible row version through MVCC.

## 12.3 Important Note

`ROW EXCLUSIVE` is a table-lock name.

It does not mean the statement locks every row in the table.

PostgreSQL uses separate row-level locking mechanisms for individual rows.

---

# 🔐 13. Row-Level Locks

Row-level locks coordinate operations involving particular rows.

They are especially important when implementing:

- Bank transfers.
- Inventory reservation.
- Order processing.
- Booking systems.
- Account updates.
- Payment workflows.

## 13.1 SELECT FOR UPDATE

This command selects rows and locks them against conflicting updates and locking operations.

Example:

```sql
BEGIN;

SELECT *
FROM accounts
WHERE account_id = 101
FOR UPDATE;
```

The selected row is locked for the transaction.

Another transaction attempting a conflicting update or lock on that row may have to wait.

The lock is normally held until the transaction ends.

Finish:

```sql
COMMIT;
```

## 13.2 Visualisation

```text
              ACCOUNT 101
                   |
                   v
           TRANSACTION A
                   |
                   v
             FOR UPDATE
                   |
                   v
             ROW LOCKED
                   |
          +--------+--------+
          |                 |
          v                 v
     READ VISIBLE       CONFLICTING
       VERSION          UPDATE REQUEST
                            |
                            v
                          WAIT
```

An ordinary SELECT can generally still read a visible version of the row.

A conflicting update or row-lock request may wait.

## 13.3 SELECT FOR NO KEY UPDATE

```sql
SELECT *
FROM accounts
WHERE account_id = 101
FOR NO KEY UPDATE;
```

This obtains a row lock weaker than `FOR UPDATE` in PostgreSQL's row-lock hierarchy.

It is used for updates that do not require the stronger key-protecting lock mode.

## 13.4 SELECT FOR SHARE

```sql
SELECT *
FROM accounts
WHERE account_id = 101
FOR SHARE;
```

This prevents conflicting modifications that require stronger row locks while allowing compatible share locks.

## 13.5 SELECT FOR KEY SHARE

```sql
SELECT *
FROM accounts
WHERE account_id = 101
FOR KEY SHARE;
```

This is a weaker row lock used to protect key-related aspects of a row.

It is relevant to foreign-key coordination.

## 13.6 Lock Mode Summary

| Row-lock mode | General behaviour |
|---|---|
| FOR KEY SHARE | Protects key-related values |
| FOR SHARE | Blocks conflicting modifications |
| FOR NO KEY UPDATE | Protects against stronger conflicting updates |
| FOR UPDATE | Strongest ordinary row-lock mode |

These modes have a specific conflict matrix.

Do not assume their compatibility only from their names; we will study the exact matrix in the next engineering levels.

---

# 🧪 14. Practical Experiment — Two PostgreSQL Sessions

Now we stop reading and start experimenting. 😎

You need two PostgreSQL sessions connected to the same database.

You can use:

- Two terminal windows running `psql`.
- Two separate query tabs in pgAdmin.
- Two DBeaver SQL editors connected to the same database.

Call them:

- Session A.
- Session B.

## 14.1 Create the Experiment Table

Run this once:

```sql
CREATE TABLE concurrency_accounts (
    account_id INTEGER PRIMARY KEY,
    balance NUMERIC(12,2) NOT NULL
);

INSERT INTO concurrency_accounts
VALUES (101, 10000);
```

## 14.2 Experiment 1 — UPDATE Waiting

### Session A

```sql
BEGIN;

UPDATE concurrency_accounts
SET balance = balance + 1000
WHERE account_id = 101;
```

Do not commit yet.

Session A has modified the row and holds the necessary locks.

### Session B

```sql
BEGIN;

UPDATE concurrency_accounts
SET balance = balance - 500
WHERE account_id = 101;
```

Session B may now wait for Session A.

Observe the behaviour.

### Return to Session A

```sql
COMMIT;
```

Session B can now proceed after the conflicting transaction finishes, subject to its transaction and isolation behaviour.

Complete Session B:

```sql
COMMIT;
```

Verify:

```sql
SELECT *
FROM concurrency_accounts
WHERE account_id = 101;
```

Expected final balance:

\[
10000 + 1000 - 500 = 10500
\]

This experiment demonstrates write coordination.

---

# 👁️ 15. Practical Experiment — MVCC in Action

Now let's observe how an ordinary reader interacts with an uncommitted update.

Reset the value:

```sql
UPDATE concurrency_accounts
SET balance = 10000
WHERE account_id = 101;
```

## Session A

```sql
BEGIN;

UPDATE concurrency_accounts
SET balance = 12000
WHERE account_id = 101;
```

Do not commit.

## Session B

```sql
SELECT *
FROM concurrency_accounts
WHERE account_id = 101;
```

Under the default `READ COMMITTED` isolation level, Session B should normally see the previously committed balance of 10000 rather than Session A's uncommitted value.

Why?

Because dirty reads are not allowed.

PostgreSQL uses MVCC visibility rules to return an appropriate committed version.

## Return to Session A

```sql
COMMIT;
```

## Session B

Execute the SELECT again:

```sql
SELECT *
FROM concurrency_accounts
WHERE account_id = 101;
```

Now Session B can see the committed balance of 12000.

This is one of the most important demonstrations of MVCC.

**A reader can often continue reading a committed version while another transaction is modifying the row.** ❤️

---

# 🧠 16. Transaction Isolation Levels — Deep Understanding

Now let's examine the isolation levels introduced in Module 10.

PostgreSQL supports four SQL isolation-level names:

1. READ UNCOMMITTED.
2. READ COMMITTED.
3. REPEATABLE READ.
4. SERIALIZABLE.

Their behaviour differs.

## 16.1 READ UNCOMMITTED

The SQL standard defines READ UNCOMMITTED as the weakest isolation level.

It can permit dirty reads in systems that implement those semantics.

However, PostgreSQL does not implement dirty reads.

If you request:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL READ UNCOMMITTED;
```

PostgreSQL behaves as READ COMMITTED.

Therefore, PostgreSQL does not expose another transaction's uncommitted row changes through ordinary SQL reads.

## 16.2 READ COMMITTED

This is PostgreSQL's default isolation level.

Each statement obtains a new snapshot.

Imagine:

### Session A

```sql
BEGIN;

SELECT balance
FROM concurrency_accounts
WHERE account_id = 101;
```

Suppose it returns:

```text
10000
```

### Session B

```sql
BEGIN;

UPDATE concurrency_accounts
SET balance = 15000
WHERE account_id = 101;

COMMIT;
```

### Session A

Run the same query again:

```sql
SELECT balance
FROM concurrency_accounts
WHERE account_id = 101;
```

It may now return:

```text
15000
```

Why?

Because the second SELECT receives a new statement snapshot.

A transaction can therefore observe different committed values across separate statements.

This is a non-repeatable read.

### READ COMMITTED Characteristics

- Each statement gets a fresh snapshot.
- Dirty reads are prevented.
- Non-repeatable reads are possible.
- Phantoms are possible.
- Conflicting writes are coordinated.

## 16.3 REPEATABLE READ

This level provides a stable transaction-level snapshot.

Once the transaction establishes its snapshot, subsequent ordinary reads use that snapshot.

Example:

### Session A

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;

SELECT balance
FROM concurrency_accounts
WHERE account_id = 101;
```

Suppose it returns:

```text
15000
```

### Session B

```sql
BEGIN;

UPDATE concurrency_accounts
SET balance = 18000
WHERE account_id = 101;

COMMIT;
```

### Session A

```sql
SELECT balance
FROM concurrency_accounts
WHERE account_id = 101;
```

Session A continues seeing its earlier snapshot value:

```text
15000
```

Even though Session B has committed 18000.

Session A finishes:

```sql
COMMIT;
```

### Important PostgreSQL Behaviour

PostgreSQL's REPEATABLE READ prevents:

- Dirty reads.
- Non-repeatable reads.
- Phantom reads.

However, it can still allow certain serialization anomalies.

This distinction is important for examinations and engineering work.

## 16.4 SERIALIZABLE

This is PostgreSQL's strongest standard transaction isolation level.

The objective is to ensure that successfully committed concurrent transactions produce a result equivalent to some serial execution order.

PostgreSQL uses Serializable Snapshot Isolation (SSI) techniques to detect dangerous dependency patterns.

If PostgreSQL detects that a concurrent execution could produce a serialization anomaly, it may abort one transaction.

Example:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL SERIALIZABLE;

SELECT *
FROM accounts;

COMMIT;
```

In real applications, a SERIALIZABLE transaction can fail with a serialization error.

The application must be prepared to retry the entire transaction when appropriate.

### Isolation Comparison

| Property | READ COMMITTED | REPEATABLE READ | SERIALIZABLE |
|---|---|---|---|
| Dirty reads | Prevented | Prevented | Prevented |
| Non-repeatable reads | Possible | Prevented | Prevented |
| Phantom reads | Possible | Prevented in PostgreSQL | Prevented |
| Serialization anomalies | Possible | Possible | Prevented for committed transactions |
| Snapshot model | Per statement | Per transaction | Transaction snapshot with SSI checks |

PostgreSQL maps READ UNCOMMITTED to READ COMMITTED.

---

# ⚔️ 17. Deadlocks — When Transactions Block Each Other

We introduced deadlocks in Module 10.

Now let's understand them through locking.

Imagine:

- Transaction A locks Account 101.
- Transaction B locks Account 102.
- Transaction A requests Account 102.
- Transaction B requests Account 101.

Both are waiting.

Neither can continue.

This creates a circular wait.

## 17.1 Deadlock Diagram

```text
       TRANSACTION A
             |
             v
       HOLDS ACCOUNT 101
             |
             v
       WANTS ACCOUNT 102
             |
             |
             v
       TRANSACTION B
             |
             v
       HOLDS ACCOUNT 102
             |
             v
       WANTS ACCOUNT 101
             |
             +------------------+
                                |
                                v
                       CIRCULAR WAIT
```

PostgreSQL detects deadlocks and aborts one transaction.

## 17.2 Practical Deadlock Experiment

Prepare two accounts:

```sql
CREATE TABLE deadlock_lab (
    account_id INTEGER PRIMARY KEY,
    balance INTEGER NOT NULL
);

INSERT INTO deadlock_lab
VALUES
(1, 1000),
(2, 1000);
```

### Session A

```sql
BEGIN;

UPDATE deadlock_lab
SET balance = balance + 100
WHERE account_id = 1;
```

### Session B

```sql
BEGIN;

UPDATE deadlock_lab
SET balance = balance + 100
WHERE account_id = 2;
```

### Session A

```sql
UPDATE deadlock_lab
SET balance = balance + 100
WHERE account_id = 2;
```

Session A waits.

### Session B

```sql
UPDATE deadlock_lab
SET balance = balance + 100
WHERE account_id = 1;
```

Now the deadlock cycle is created.

PostgreSQL should detect the deadlock and abort one transaction.

The exact victim is not something your application should assume in advance.

The surviving transaction may proceed once the conflict is resolved.

## 17.3 Preventing Deadlocks

Use these practices:

- Acquire locks in a consistent order.
- Keep transactions short.
- Avoid unnecessary row locks.
- Avoid waiting for user input while a transaction is open.
- Retry deadlock victims when appropriate.
- Monitor lock waits.

---

# 🧰 18. NOWAIT and SKIP LOCKED

PostgreSQL offers useful options for locking queries.

## 18.1 NOWAIT

Normally, a locking SELECT may wait when a conflicting lock exists.

`NOWAIT` tells PostgreSQL not to wait.

Example:

```sql
SELECT *
FROM concurrency_accounts
WHERE account_id = 101
FOR UPDATE NOWAIT;
```

If a conflicting lock prevents immediate acquisition, PostgreSQL raises an error instead of waiting.

This is useful when an application prefers to fail quickly.

## 18.2 SKIP LOCKED

`SKIP LOCKED` skips rows that cannot be locked immediately.

Example:

```sql
SELECT *
FROM job_queue
WHERE status = 'pending'
ORDER BY job_id
FOR UPDATE SKIP LOCKED
LIMIT 5;
```

This can be useful for job queues.

Imagine several worker processes are processing jobs.

Worker A locks jobs 1 and 2.

Worker B can skip those locked rows and select other available jobs.

However, `SKIP LOCKED` intentionally provides an inconsistent view of the data because locked rows are omitted.

It is appropriate for queue-like workloads, not for ordinary queries that require a complete result set.

---

# 🔍 19. Monitoring Transactions and Locks

A database engineer must know how to investigate a database that appears stuck.

PostgreSQL exposes useful system views and functions.

## 19.1 pg_stat_activity

This view shows information about server processes and their current activity.

```sql
SELECT
    pid,
    usename,
    application_name,
    state,
    wait_event_type,
    wait_event,
    xact_start,
    query_start,
    query
FROM pg_stat_activity;
```

Important columns:

| Column | Meaning |
|---|---|
| pid | Server process ID |
| usename | Connected database role |
| application_name | Application-provided connection name |
| state | Current connection state |
| wait_event_type | Category of wait |
| wait_event | Specific wait event |
| xact_start | Transaction start time |
| query_start | Query start time |
| query | Current or most recent query, depending on state |

## 19.2 pg_locks

This view provides information about outstanding locks.

```sql
SELECT
    pid,
    locktype,
    relation,
    mode,
    granted
FROM pg_locks;
```

The `granted` column indicates whether the lock has been granted.

## 19.3 pg_blocking_pids()

This function identifies processes blocking a given process.

```sql
SELECT
    pid,
    pg_blocking_pids(pid) AS blocking_pids,
    query
FROM pg_stat_activity
WHERE cardinality(pg_blocking_pids(pid)) > 0;
```

This is useful when diagnosing lock waits.

## 19.4 Investigating Long-Running Transactions

```sql
SELECT
    pid,
    state,
    xact_start,
    now() - xact_start AS transaction_age,
    query
FROM pg_stat_activity
WHERE xact_start IS NOT NULL
ORDER BY xact_start;
```

Long-running transactions can cause problems.

They may:

- Hold locks for too long.
- Delay maintenance.
- Prevent old tuple versions from becoming removable.
- Increase table bloat.
- Consume database resources.

---

# 🧹 20. MVCC and VACUUM — Why Old Row Versions Need Cleanup

Remember that PostgreSQL can create new tuple versions during UPDATE operations.

But what happens to old versions?

They cannot always be deleted immediately.

An older transaction might still need to see them.

PostgreSQL must preserve versions while they remain potentially visible to active snapshots.

Eventually, obsolete versions can be reclaimed through maintenance.

This is one purpose of VACUUM.

## 20.1 Conceptual Lifecycle

```text
          INSERT ROW
              |
              v
         ROW VERSION 1
              |
              v
            UPDATE
              |
              v
         ROW VERSION 2
              |
              v
       OLD VERSION OBSOLETE
              |
              v
     WAIT UNTIL SAFE TO REMOVE
              |
              v
            VACUUM
              |
              v
       RECLAIM DEAD SPACE
```

This is a simplified conceptual lifecycle.

VACUUM makes dead tuple space reusable; it does not generally shrink the physical table file back to the operating system.

## 20.2 Why Long Transactions Are Dangerous

Imagine Transaction A starts at 9 AM and remains open.

Other transactions update the same table throughout the day.

Some older row versions may still be required by Transaction A's snapshot.

This can delay cleanup.

Consequences may include:

- Increased table bloat.
- More storage usage.
- Increased maintenance work.
- Reduced query efficiency.
- Transaction ID wraparound risk if transaction horizons are neglected.

This is why database engineers monitor long-running transactions.

---

# 🏢 21. Industry Case Study — Food Delivery Application

Imagine a food delivery application.

A restaurant has one available delivery slot.

Two customers attempt to reserve it simultaneously.

The database must ensure that the slot is not incorrectly assigned twice.

A simplified table:

```sql
CREATE TABLE delivery_slots (
    slot_id INTEGER PRIMARY KEY,
    available BOOLEAN NOT NULL
);
```

Insert:

```sql
INSERT INTO delivery_slots
VALUES (1, TRUE);
```

## 21.1 Unsafe Application Logic

An application might:

1. Read `available`.
2. If TRUE, continue.
3. Update it to FALSE.

Two users could both read TRUE before either update completes.

This is a classic check-then-act race condition.

## 21.2 Safer Atomic SQL

```sql
UPDATE delivery_slots
SET available = FALSE
WHERE slot_id = 1
AND available = TRUE
RETURNING slot_id;
```

Only a successful reservation returns the slot.

The application should check whether a row was returned.

This is a simple example of combining the condition and state change into one database operation.

## 21.3 More Complex Booking Systems

For more complex reservations involving multiple records, a transaction and suitable locking or constraints may be required.

For example, a hotel room booking system might need to prevent overlapping reservations.

PostgreSQL exclusion constraints, range types and transactions can help enforce such rules.

The correct solution depends on the business rule and concurrency pattern.

---

# 🧪 22. Independent Engineering Laboratory

Now you have several experiments to complete.

## Lab A — Concurrent Updates

Create one account.

Open two sessions.

Update the same row from both sessions.

Observe which transaction waits.

Record the final balance.

## Lab B — MVCC Visibility

Start a transaction in Session A.

Update a row without committing.

Read that row from Session B.

Observe which version is visible.

Commit Session A and repeat the read.

Explain the result.

## Lab C — READ COMMITTED

In Session A, read a row twice.

Between the reads, update and commit the row from Session B.

Observe the difference.

## Lab D — REPEATABLE READ

Repeat Lab C using:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;
```

Observe whether the first transaction continues seeing its original snapshot.

## Lab E — Row-Level Locking

Use:

```sql
SELECT *
FROM concurrency_accounts
WHERE account_id = 101
FOR UPDATE;
```

From another session, attempt a conflicting update.

Observe the wait.

## Lab F — NOWAIT

Repeat the locking experiment with:

```sql
FOR UPDATE NOWAIT;
```

Observe the error when the row cannot be locked immediately.

## Lab G — SKIP LOCKED

Lock several rows in one session.

From another session, select using:

```sql
FOR UPDATE SKIP LOCKED;
```

Observe which rows are returned.

## Lab H — Deadlock

Reproduce the two-account deadlock experiment.

Record the PostgreSQL error.

Explain why one transaction was aborted.

## Lab I — Monitoring

Use `pg_stat_activity`, `pg_locks` and `pg_blocking_pids()` to investigate a lock wait.

Prepare a short diagnostic report.

---

# 🎓 23. AKTU Semester Examination Preparation

These concepts are essential to understanding transaction management and concurrency control.

## Important Definitions

**1. What is concurrency?**

Concurrency is the overlapping execution of multiple transactions or operations.

**2. What is concurrency control?**

Concurrency control coordinates concurrent transactions to preserve the required correctness properties.

**3. What is MVCC?**

MVCC is a concurrency-control approach that maintains multiple versions of data and uses visibility rules to determine which version a transaction can access.

**4. What is a transaction snapshot?**

A transaction snapshot represents a view of transaction visibility used to determine which concurrent changes are visible.

**5. What is a database lock?**

A database lock is a coordination mechanism that restricts conflicting access to a database resource.

**6. What is a deadlock?**

A deadlock occurs when transactions form a circular waiting dependency in which each waits for a resource held by another.

## Important Questions

1. Define concurrency control and explain its importance.
2. Differentiate serial and concurrent execution.
3. Explain MVCC.
4. Explain the role of xmin and xmax.
5. What is a transaction snapshot?
6. Differentiate row-level and table-level locks.
7. Explain PostgreSQL transaction isolation levels.
8. Explain deadlocks with an example.
9. Explain the use of SELECT FOR UPDATE.
10. Explain the importance of VACUUM in MVCC-based storage.

## Diagram Practice

Practise drawing:

- Serial versus concurrent execution.
- MVCC version chain.
- Transaction visibility.
- Row-level locking.
- Deadlock cycle.
- Transaction snapshot.
- Old tuple version cleanup.

---

# 🧠 24. GATE Preparation — Conceptual Reasoning

GATE questions often test the logical behaviour of concurrent transactions.

Focus on:

- Transaction interleaving.
- Dirty reads.
- Non-repeatable reads.
- Phantom reads.
- Lost updates.
- Lock compatibility.
- Deadlocks.
- Isolation levels.
- Serializability.
- Transaction snapshots.

### Question 1

A transaction reads a committed value.

Another transaction updates and commits that value.

The first transaction reads it again under PostgreSQL READ COMMITTED.

Can the second read return a different value?

**Answer:** Yes, because READ COMMITTED takes a new snapshot for each statement.

### Question 2

Can an ordinary PostgreSQL SELECT read another transaction's uncommitted UPDATE value?

**Answer:** No, PostgreSQL prevents dirty reads.

### Question 3

Does MVCC eliminate all locking?

**Answer:** No, MVCC and locking work together.

### Question 4

What happens when PostgreSQL detects a deadlock?

**Answer:** It aborts one transaction to break the circular wait.

### Question 5

Does PostgreSQL REPEATABLE READ permit phantom reads?

**Answer:** PostgreSQL's REPEATABLE READ implementation prevents phantom reads, although serialization anomalies can still occur.

---

# 🏆 25. Mastery Checklist

| Competency | Evidence |
|---|---|
| Concurrency | Explain overlapping transactions |
| Serial execution | Explain sequential transaction execution |
| Concurrent execution | Explain interleaved transaction operations |
| Concurrency anomalies | Explain lost updates and related problems |
| MVCC | Explain multiple row versions |
| Tuple metadata | Explain xmin and xmax conceptually |
| Snapshots | Explain transaction visibility |
| Locking | Explain why database locks are needed |
| Table locks | Recognise PostgreSQL table lock modes |
| Row locks | Use SELECT FOR UPDATE |
| Isolation | Explain PostgreSQL isolation levels |
| Deadlocks | Reproduce and investigate a deadlock |
| NOWAIT | Explain immediate lock failure |
| SKIP LOCKED | Explain its usefulness in queue processing |
| Monitoring | Use PostgreSQL activity and lock views |
| VACUUM | Explain why obsolete tuple versions require cleanup |

**Mastery rule:** You should be able to explain why a transaction sees an older committed row version even though another transaction has already updated that row. 🧠

---

# 🔗 26. Knowledge Bridge — What Comes Next?

We now understand the mechanisms PostgreSQL uses to coordinate concurrent transactions.

But we still need to answer a more mathematical question:

**How do we determine whether an interleaved execution of transactions is correct?** 🤔

Consider:

```text
Transaction A:
READ(X)
WRITE(X)

Transaction B:
READ(Y)
WRITE(Y)
```

Now imagine their operations are interleaved in different orders.

Are all possible orders correct?

Can one schedule produce a result equivalent to executing A and B one after another?

How can we prove that?

These questions lead us to transaction schedules and serializability.

## Next Module 12

**PostgreSQL and DBMS Transaction Schedules, Conflict Serializability, View Serializability and Precedence Graphs**

We will study:

1. Transaction schedules.
2. Serial schedules.
3. Non-serial schedules.
4. Conflict operations.
5. Conflict equivalence.
6. Conflict serializability.
7. Precedence graphs.
8. Cycle detection.
9. View serializability.
10. Recoverable schedules.
11. Cascadeless schedules.
12. Strict schedules.
13. Worked AKTU and GATE problems.
14. Practical transaction-interleaving experiments.

---

# ❤️ Final Thought — The Database Is Never Alone

Imagine PostgreSQL as a busy railway station. 🚉

Thousands of passengers are moving through it.

Some are reading information.

Some are changing reservations.

Some are waiting for a resource.

Some are trying to cancel an operation.

The database must coordinate everything without losing track of correctness.

- MVCC provides multiple versions of data. 🧬
- Snapshots determine which versions are visible. 👁️
- Locks coordinate conflicting operations. 🔒
- Isolation levels define concurrency guarantees. 🛡️
- Deadlock detection resolves circular waiting. ⚙️
- VACUUM helps reclaim obsolete tuple versions. 🧹

And the most important lesson:

**A database must not merely store correct data; it must preserve correctness while thousands of people are using that data simultaneously.** ❤️🚀

Welcome to the world of database engineering. 😎
