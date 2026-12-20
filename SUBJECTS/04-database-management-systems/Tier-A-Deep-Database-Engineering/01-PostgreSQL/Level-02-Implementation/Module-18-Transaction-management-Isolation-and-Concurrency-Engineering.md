# 🔐 Module 18 — Transaction Management, Isolation and Concurrency Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `18-transaction-management-isolation-and-concurrency-engineering.md`

---

# 🎯 1. Mission Brief — What Happens When Everyone Uses the Database Together?

Imagine DHritii University opens examination registration. 🎓

There are 100 examination seats remaining.

At the same time, 1,000 students click **Register**.

What should happen?

- Exactly 100 valid registrations should succeed.
- The remaining students should receive an appropriate response.
- No student should receive duplicate registration.
- Payment and registration data should remain consistent.
- A server crash should not leave a partially completed transaction.

Now imagine something worse. 😭

Two students attempt to reserve the final available seat at exactly the same time.

Without appropriate concurrency control, both requests might believe the seat is available.

This is where transaction management becomes essential.

### 🎮 Our mission

By the end of this module, you should be able to:

1. Understand database transactions.
2. Use BEGIN, COMMIT and ROLLBACK.
3. Explain ACID properties.
4. Understand transaction states.
5. Understand PostgreSQL MVCC.
6. Explain transaction snapshots.
7. Understand isolation levels.
8. Identify concurrency anomalies.
9. Understand locks and lock modes.
10. Use SELECT FOR UPDATE and SELECT FOR SHARE.
11. Use NOWAIT and SKIP LOCKED.
12. Understand deadlocks and lock waits.
13. Implement safe concurrent updates.
14. Understand optimistic and pessimistic concurrency.
15. Understand PostgreSQL SERIALIZABLE isolation.
16. Investigate concurrent database activity.
17. Build transaction-safe application workflows.

---

# 🧠 2. What Is a Transaction?

A transaction is a logical unit of database work that should be treated as one operation.

Imagine transferring ₹1,000 from Account A to Account B.

Initial balances:

```text
ACCOUNT A = ₹5,000
ACCOUNT B = ₹2,000
```

After the transfer:

```text
ACCOUNT A = ₹4,000
ACCOUNT B = ₹3,000
```

Two database operations are required:

1. Subtract ₹1,000 from Account A.
2. Add ₹1,000 to Account B.

But what if the first operation succeeds and the second fails?

```text
ACCOUNT A = ₹4,000
ACCOUNT B = ₹2,000
```

₹1,000 has disappeared from the application's accounting perspective. 😭

We need both operations to succeed together or neither operation to take effect.

That is the central purpose of a transaction.

### Visualisation — One financial transfer

```text
       TRANSFER ₹1,000
              |
              v
       BEGIN TRANSACTION
              |
              v
    ┌─────────────────────┐
    │ DEBIT ACCOUNT A     │
    │ ₹5,000 → ₹4,000     │
    └─────────────────────┘
              |
              v
    ┌─────────────────────┐
    │ CREDIT ACCOUNT B    │
    │ ₹2,000 → ₹3,000     │
    └─────────────────────┘
              |
              v
         COMMIT
              |
              v
       TRANSFER COMPLETE
```

If an operation fails:

```text
       TRANSACTION ERROR
              |
              v
           ROLLBACK
              |
              v
      UNCOMMITTED CHANGES
          ARE ABORTED
```

### Remember

A transaction is not necessarily one SQL statement.

It can contain several SQL statements that collectively represent one logical operation.

---

# 🧱 3. Your First Transaction — BEGIN, COMMIT and ROLLBACK

PostgreSQL provides SQL commands to control transactions.

## 3.1 BEGIN

Starts a transaction block.

```sql
BEGIN;
```

## 3.2 COMMIT

Makes the transaction's changes committed.

```sql
COMMIT;
```

## 3.3 ROLLBACK

Aborts the current transaction and discards its uncommitted changes.

```sql
ROLLBACK;
```

### Practical example

Create a table:

```sql
CREATE TABLE bank_accounts (
    account_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_holder TEXT NOT NULL,
    balance NUMERIC(12,2) NOT NULL
        CHECK (balance >= 0)
);
```

Insert two accounts:

```sql
INSERT INTO bank_accounts (
    account_holder,
    balance
)
VALUES
    ('Aman', 5000),
    ('Riya', 2000);
```

Now transfer ₹1,000:

```sql
BEGIN;

UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_holder = 'Aman';

UPDATE bank_accounts
SET balance = balance + 1000
WHERE account_holder = 'Riya';

COMMIT;
```

Check the balances:

```sql
SELECT *
FROM bank_accounts;
```

Expected:

| Account holder | Balance |
|---|---:|
| Aman | 4,000 |
| Riya | 3,000 |

### Test rollback

```sql
BEGIN;

UPDATE bank_accounts
SET balance = balance - 500
WHERE account_holder = 'Aman';

SELECT *
FROM bank_accounts;

ROLLBACK;
```

After rollback:

```sql
SELECT *
FROM bank_accounts;
```

The committed balance remains unchanged.

### Important detail

A transaction should check that the intended rows were actually updated.

For example, if an account ID does not exist, an UPDATE may affect zero rows without automatically raising an error.

Application code should validate affected-row counts and roll back when the business operation cannot be completed correctly.

---

# 🧠 4. ACID Properties — The Four Pillars of Transactions

ACID is one of the most important concepts in database engineering.

It stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Think of ACID as four security guards protecting a database transaction. 🛡️

```text
              ACID
               |
    ┌──────────┼──────────┐
    |          |          |
    v          v          v
 ATOMICITY CONSISTENCY ISOLATION
               |
               v
           DURABILITY
```

Let's understand each property.

## 4.1 Atomicity — All or Nothing

Atomicity means a transaction is treated as one indivisible logical unit.

Either its changes are committed together or its uncommitted changes are aborted.

### Example

A bank transfer contains:

```text
DEBIT A
   |
   v
CREDIT B
```

If the credit operation fails, the transaction must not leave only the debit committed.

### Visualisation

```text
         TRANSACTION
              |
       ┌──────┴──────┐
       |             |
       v             v
   ALL SUCCESS   OPERATION FAILS
       |             |
       v             v
     COMMIT       ROLLBACK
       |             |
       v             v
   ALL CHANGES    ABORTED
    COMMITTED
```

Atomicity is not the same as saying that every application workflow across multiple external systems automatically becomes atomic.

A database transaction cannot independently roll back an external payment gateway operation.

That requires additional distributed-system design.

## 4.2 Consistency — Preserve Valid Database Rules

Consistency means a successfully committed transaction must preserve the database's defined integrity constraints.

Suppose:

```sql
CHECK (balance >= 0)
```

A transaction attempting to make an account balance negative violates the constraint.

PostgreSQL rejects the invalid change.

### Example

```sql
UPDATE bank_accounts
SET balance = -100
WHERE account_id = 1;
```

This fails because of the CHECK constraint.

### Important understanding

Consistency does not mean PostgreSQL automatically understands every business rule.

You must correctly implement rules using:

- PRIMARY KEY.
- FOREIGN KEY.
- UNIQUE.
- CHECK.
- NOT NULL.
- Appropriate application logic.
- Appropriate transaction design.

## 4.3 Isolation — Concurrent Transactions Should Not Interfere Incorrectly

Imagine two users update the same account.

```text
USER A                   USER B
  |                        |
  v                        v
READ BALANCE             READ BALANCE
  |                        |
  v                        v
CALCULATE UPDATE          CALCULATE UPDATE
  |                        |
  v                        v
WRITE RESULT              WRITE RESULT
```

Without appropriate concurrency control, one operation could overwrite another.

Isolation controls how concurrent transactions interact and what data changes they can observe.

We will study this in detail.

## 4.4 Durability — Committed Means Persisted

Once PostgreSQL confirms a transaction has committed under its configured durability guarantees, the transaction is expected to survive a database crash.

PostgreSQL uses Write-Ahead Logging (WAL) to support crash recovery.

### Visualisation

```text
TRANSACTION CHANGES
        |
        v
GENERATE WAL RECORDS
        |
        v
FLUSH REQUIRED WAL
        |
        v
COMMIT CONFIRMED
        |
        v
CRASH RECOVERY CAN
RECONSTRUCT COMMITTED STATE
```

Exact durability guarantees depend on configuration, synchronous commit behaviour, storage reliability and replication requirements.

---

# 🔄 5. Transaction Lifecycle

A transaction moves through different states.

A simplified lifecycle:

```text
       NOT STARTED
            |
            v
       IN PROGRESS
            |
       ┌────┴─────┐
       |          |
       v          v
   COMMIT      ERROR
       |          |
       v          v
   COMMITTED   FAILED
                  |
                  v
               ABORTED
```

### Important PostgreSQL behaviour

If a statement fails inside an explicit transaction block, the transaction generally enters an aborted state.

Subsequent ordinary statements fail until the transaction is rolled back or recovered to a valid savepoint.

Example:

```sql
BEGIN;

INSERT INTO bank_accounts (
    account_holder,
    balance
)
VALUES (
    'Test User',
    1000
);

SELECT 1 / 0;

SELECT *
FROM bank_accounts;
```

The division-by-zero error aborts the transaction.

The final SELECT will not execute successfully in that aborted transaction.

Recover:

```sql
ROLLBACK;
```

### Check transaction state in psql

The psql prompt can indicate transaction state.

For example:

```text
database_engineering_lab=>
```

Inside a transaction:

```text
database_engineering_lab=*>
```

In an aborted transaction:

```text
database_engineering_lab=!>
```

This is a useful practical debugging signal.

---

# 🧩 6. Savepoints — Roll Back Only Part of a Transaction

Sometimes you don't want to abort the entire transaction.

You may want to undo only a section.

PostgreSQL supports SAVEPOINT.

Example:

```sql
BEGIN;

INSERT INTO bank_accounts (
    account_holder,
    balance
)
VALUES (
    'User A',
    1000
);

SAVEPOINT after_first_insert;

INSERT INTO bank_accounts (
    account_holder,
    balance
)
VALUES (
    'User B',
    2000
);

ROLLBACK TO SAVEPOINT after_first_insert;

COMMIT;
```

The second insert is rolled back, while the first insert remains part of the committed transaction.

### Visualisation

```text
BEGIN
  |
  v
INSERT A
  |
  v
SAVEPOINT S1
  |
  v
INSERT B
  |
  v
ROLLBACK TO S1
  |
  v
COMMIT
```

### Release a savepoint

```sql
RELEASE SAVEPOINT after_first_insert;
```

This removes the named savepoint.

### Important detail

Savepoints are useful for controlled partial recovery within one transaction.

They do not create independently committed transactions.

---

# 🧠 7. MVCC — Multi-Version Concurrency Control

Now we reach one of PostgreSQL's most important internal mechanisms.

**MVCC stands for Multi-Version Concurrency Control.**

Let's understand it with a simple example.

Suppose a student has:

```text
MARKS = 75
```

A teacher updates the marks:

```sql
UPDATE results
SET marks = 90
WHERE student_id = 100;
```

Does PostgreSQL simply overwrite the old physical row?

Not in the ordinary in-place sense used by many beginners' mental models.

PostgreSQL generally creates a new row version for the updated tuple.

The old version may remain until it is no longer needed and can be cleaned up.

### Visualisation

```text
          ROW HISTORY

    VERSION 1
    marks = 75
         |
         | UPDATE
         v
    VERSION 2
    marks = 90
```

Different transactions may observe different row versions depending on their snapshots and isolation level.

This is central to PostgreSQL's concurrency model.

### Why is MVCC useful?

It allows ordinary readers and writers to operate with less direct blocking than a simplistic single-version locking model.

For example, a normal SELECT can often read a consistent snapshot while another transaction updates rows.

### Important note

MVCC does not mean PostgreSQL never uses locks.

PostgreSQL uses locks for writes, explicit row locking, DDL and other operations.

MVCC and locking work together.

---

# 📸 8. Transaction Snapshots — What Does a Transaction See?

Imagine two transactions.

```text
TRANSACTION A              TRANSACTION B
      |                          |
      v                          v
  START                         START
      |                          |
      v                          v
  READ BALANCE               UPDATE BALANCE
      |                          |
      v                          v
  SEES ₹5,000                SET ₹6,000
                                 |
                                 v
                               COMMIT
```

What does Transaction A see after Transaction B commits?

The answer depends on its isolation level.

A snapshot determines which row versions are visible to a transaction or statement.

### Read Committed

Under PostgreSQL's default READ COMMITTED isolation level, each ordinary command generally gets a new snapshot.

Therefore, two SELECT statements in the same transaction can observe different committed data.

### Repeatable Read

Under REPEATABLE READ, ordinary reads use a transaction-level snapshot established by the first non-transaction-control statement.

The transaction continues to see a consistent snapshot for ordinary reads.

### Serializable

SERIALIZABLE adds monitoring to detect certain dangerous dependency patterns and may abort transactions that could otherwise produce a non-serializable result.

We will examine these levels shortly.

---

# ⚖️ 9. Transaction Isolation Levels

Isolation levels define the visibility and concurrency behaviour of transactions.

The SQL standard describes four major isolation levels:

1. READ UNCOMMITTED.
2. READ COMMITTED.
3. REPEATABLE READ.
4. SERIALIZABLE.

PostgreSQL supports these names, but its implementation has some important differences.

| Isolation level | PostgreSQL behaviour |
|---|---|
| READ UNCOMMITTED | Behaves as READ COMMITTED |
| READ COMMITTED | New snapshot for each command |
| REPEATABLE READ | Transaction-level snapshot isolation |
| SERIALIZABLE | Serializable Snapshot Isolation |

Let's understand them individually.

---

# 🟢 10. READ COMMITTED

READ COMMITTED is PostgreSQL's default transaction isolation level.

Set it explicitly:

```sql
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

### How it works

Each ordinary command sees data committed before that command's snapshot was taken.

Example:

```text
TRANSACTION A              TRANSACTION B
      |                          |
      v                          v
     BEGIN                     BEGIN
      |                          |
      v                          v
  SELECT BALANCE              UPDATE BALANCE
      |                          |
      v                          v
   ₹5,000                     ₹6,000
                                 |
                                 v
                               COMMIT
      |
      v
  SECOND SELECT
      |
      v
   ₹6,000
```

Transaction A can see the newly committed balance in its second SELECT.

### Practical experiment

Open two psql sessions.

**Session A:**

```sql
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT balance
FROM bank_accounts
WHERE account_id = 1;
```

Keep the transaction open.

**Session B:**

```sql
UPDATE bank_accounts
SET balance = balance + 500
WHERE account_id = 1;

COMMIT;
```

**Session A again:**

```sql
SELECT balance
FROM bank_accounts
WHERE account_id = 1;
```

The second SELECT can see Session B's committed update.

Finish:

```sql
COMMIT;
```

### Important characteristic

READ COMMITTED prevents dirty reads.

It does not guarantee that repeated reads return the same result.

---

# 🟡 11. REPEATABLE READ

REPEATABLE READ gives a transaction a stable snapshot for ordinary reads.

Set it:

```sql
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
```

### Experiment

**Session A:**

```sql
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;

SELECT balance
FROM bank_accounts
WHERE account_id = 1;
```

**Session B:**

```sql
UPDATE bank_accounts
SET balance = balance + 500
WHERE account_id = 1;

COMMIT;
```

**Session A:**

```sql
SELECT balance
FROM bank_accounts
WHERE account_id = 1;
```

Session A continues to see the version visible to its snapshot.

### Important PostgreSQL detail

PostgreSQL's REPEATABLE READ prevents non-repeatable reads and phantoms for ordinary snapshot reads.

However, it can still permit serialization anomalies involving concurrent transactions.

For example, write skew can occur.

This is why SERIALIZABLE remains important.

---

# 🔴 12. SERIALIZABLE

SERIALIZABLE is the strongest standard isolation level.

Its goal is to ensure that successfully committed concurrent transactions behave as if they had executed in some serial order.

PostgreSQL implements this using **Serializable Snapshot Isolation (SSI)**.

### Example — University room allocation

Suppose two rooms are available.

Two administrators independently check availability and assign rooms.

Each transaction reads the same initial state.

They then make changes based on that state.

A concurrent schedule may create a result that cannot be explained by any valid serial ordering.

SERIALIZABLE detects certain dangerous dependency structures and may abort one transaction.

### Set SERIALIZABLE

```sql
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT *
FROM bank_accounts
WHERE account_id = 1;

COMMIT;
```

In a real application, serialization failures must be handled by retrying the entire transaction when appropriate.

### Important error

A serialization failure commonly uses SQLSTATE:

```text
40001
```

Applications should distinguish retryable transaction failures from ordinary validation errors.

### Important lesson

SERIALIZABLE does not mean transactions never conflict.

It means PostgreSQL protects serializable correctness, sometimes by aborting a transaction that must be retried.

---

# 🧪 13. Concurrency Anomalies — Understand the Problems

Let's explore the main concurrency problems.

## 13.1 Dirty Read

A dirty read occurs when one transaction reads another transaction's uncommitted changes.

Conceptual example:

```text
TRANSACTION A              TRANSACTION B
      |                          |
      v                          v
  UPDATE BALANCE              BEGIN
      |                          |
      v                          v
  BALANCE = 900              READ BALANCE
      |                          |
      v                          v
  ROLLBACK                   SEES 900
```

Transaction B observed a value that was never committed.

PostgreSQL prevents dirty reads at every supported isolation level.

READ UNCOMMITTED behaves as READ COMMITTED in PostgreSQL.

## 13.2 Non-Repeatable Read

A transaction reads a row, another transaction modifies and commits it, and the first transaction reads it again and sees a different value.

```text
TRANSACTION A              TRANSACTION B
      |                          |
      v                          v
  READ MARKS = 75
      |
      |
      |                      UPDATE MARKS = 90
      |                          |
      |                          v
      |                        COMMIT
      |
      v
  READ MARKS AGAIN
      |
      v
       90
```

READ COMMITTED can allow this.

REPEATABLE READ prevents it for ordinary snapshot reads.

## 13.3 Phantom Read

A transaction executes a condition-based query.

Another transaction inserts a row satisfying that condition.

The first transaction repeats the query and sees an additional matching row.

Example:

```sql
SELECT *
FROM bank_accounts
WHERE balance > 10000;
```

Another transaction inserts or updates a row so that it satisfies the condition.

Under a new READ COMMITTED snapshot, the first transaction may see an additional row.

PostgreSQL REPEATABLE READ prevents this for ordinary snapshot reads.

## 13.4 Lost Update

A lost update occurs when one transaction overwrites another transaction's change.

Example:

Initial balance:

```text
₹5,000
```

Two users independently calculate updates.

```text
TRANSACTION A              TRANSACTION B
      |                          |
      v                          v
  READ ₹5,000                READ ₹5,000
      |                          |
      v                          v
  CALCULATE ₹6,000           CALCULATE ₹5,500
      |                          |
      v                          v
  WRITE ₹6,000               WRITE ₹5,500
```

If the application performs unsafe read-modify-write operations, one update may be lost.

PostgreSQL's READ COMMITTED handling of concurrent UPDATE statements includes row locking and re-evaluation of applicable conditions, but application-level logic can still produce lost-update problems when values are calculated outside the database and later overwritten.

### Safer approach — Atomic update

Instead of reading and calculating in application code:

```sql
UPDATE bank_accounts
SET balance = balance + 500
WHERE account_id = 1;
```

This expresses the update as one database operation.

For more complex workflows, explicit locking or optimistic version checks may be appropriate.

## 13.5 Write Skew

Write skew is a concurrency anomaly that can occur under snapshot isolation.

Imagine a university must always have at least one administrator on duty.

Two administrators are currently on duty.

Each transaction checks that at least one other administrator remains active, then disables its own administrator record.

```text
INITIAL STATE

ADMIN A = ACTIVE
ADMIN B = ACTIVE
```

Transaction A:

```text
Checks B is active.
Disables A.
```

Transaction B:

```text
Checks A is active.
Disables B.
```

Both transactions may commit under snapshot isolation, leaving nobody active.

This is write skew.

SERIALIZABLE isolation can detect the dangerous dependency structure and abort a transaction when necessary.

### Important lesson

Snapshot consistency does not automatically guarantee every cross-row business invariant.

---

# 🔒 14. Locks — How PostgreSQL Coordinates Concurrent Work

MVCC helps readers and writers operate concurrently.

But PostgreSQL still needs locks.

A lock is a concurrency-control mechanism that coordinates access to database resources.

Imagine a classroom has one key.

If one student has exclusive permission to use the classroom, another student cannot simultaneously take an incompatible action.

Database locks serve a similar coordination purpose.

### Types of locks

PostgreSQL uses several lock categories.

- Table-level locks.
- Row-level locks.
- Transaction-level locks.
- Advisory locks.
- Internal lightweight locks.
- Buffer and other internal synchronization mechanisms.

We will focus on the practical SQL-level locking mechanisms first.

---

# 🧱 15. Table-Level Locks

PostgreSQL uses table-level lock modes.

Common modes include:

- ACCESS SHARE.
- ROW SHARE.
- ROW EXCLUSIVE.
- SHARE UPDATE EXCLUSIVE.
- SHARE.
- SHARE ROW EXCLUSIVE.
- EXCLUSIVE.
- ACCESS EXCLUSIVE.

### Example

A normal SELECT generally acquires:

```text
ACCESS SHARE
```

An ordinary INSERT, UPDATE or DELETE generally acquires:

```text
ROW EXCLUSIVE
```

A TRUNCATE requires:

```text
ACCESS EXCLUSIVE
```

### Compatibility intuition

Some lock modes can coexist, while others conflict.

For example:

- Ordinary SELECT can generally run alongside ordinary INSERT, UPDATE and DELETE.
- ACCESS EXCLUSIVE conflicts with every other table-level lock mode.

### Important point

A table-level ROW EXCLUSIVE lock does not mean that every row in the table becomes exclusively locked.

The name refers to the table-level lock mode, not an exclusive lock on every row.

---

# 🔐 16. Row-Level Locks

Row-level locks coordinate conflicting operations on individual rows.

Consider:

```sql
BEGIN;

SELECT *
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE;
```

PostgreSQL locks the selected row against conflicting row-level operations until the transaction ends.

### Why use FOR UPDATE?

Imagine two administrators attempting to modify the same account.

```text
SESSION A                  SESSION B
    |                          |
    v                          v
SELECT FOR UPDATE          SELECT FOR UPDATE
    |                          |
    v                          v
LOCK ACQUIRED              WAITING
    |                          |
    v                          |
UPDATE BALANCE                  |
    |                          |
    v                          |
COMMIT                         |
                               v
                         LOCK ACQUIRED
```

Session B waits until Session A releases the conflicting lock.

### Important detail

Row locks block conflicting operations, not every possible read.

An ordinary SELECT can generally read an older visible row version while another transaction holds a row lock.

---

# 🧰 17. SELECT FOR UPDATE

Syntax:

```sql
SELECT *
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE;
```

This locks selected rows for update.

### Practical example

```sql
BEGIN;

SELECT balance
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE;

UPDATE bank_accounts
SET balance = balance - 500
WHERE account_id = 1;

COMMIT;
```

This is useful when application logic needs to inspect a row and then make a protected decision based on its current value.

### Important warning

Do not hold row locks longer than necessary.

Long transactions can cause:

- Lock waits.
- Reduced concurrency.
- Deadlocks.
- Delayed cleanup.
- Application timeouts.

---

# 🤝 18. SELECT FOR SHARE

PostgreSQL also supports:

```sql
SELECT *
FROM bank_accounts
WHERE account_id = 1
FOR SHARE;
```

This acquires a shared row-level lock.

It allows compatible shared locking while preventing certain conflicting updates and deletes.

### Comparison

| Clause | Purpose |
|---|---|
| FOR UPDATE | Strong row lock for update-oriented operations |
| FOR SHARE | Shared row lock |
| FOR NO KEY UPDATE | Weaker update-oriented row lock |
| FOR KEY SHARE | Protects key-related row stability |

These modes have different compatibility rules.

For ordinary application development, begin with `FOR UPDATE` and learn the weaker modes as you encounter specific requirements.

---

# ⚡ 19. NOWAIT — Do Not Wait for a Lock

Sometimes an application should fail immediately instead of waiting.

Example:

```sql
BEGIN;

SELECT *
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE NOWAIT;
```

If a conflicting lock prevents the row from being locked immediately, PostgreSQL raises an error.

### Where is this useful?

- Interactive administration tools.
- Operations that should fail fast.
- Systems with strict response-time requirements.

The application must handle the lock error appropriately.

---

# 🏃 20. SKIP LOCKED — Process Only Available Work

Imagine DHritii has 10,000 background tasks.

Five workers process tasks simultaneously.

We do not want every worker to select the same task and wait for another worker.

Use:

```sql
SELECT *
FROM background_jobs
WHERE status = 'PENDING'
ORDER BY created_at
FOR UPDATE SKIP LOCKED
LIMIT 10;
```

Locked rows are skipped instead of waited on.

### Visualisation

```text
       PENDING JOBS
            |
    ┌───────┼────────┐
    |       |        |
    v       v        v
  JOB 1   JOB 2    JOB 3
  FREE    LOCKED   FREE
    |       |        |
    v       X        v
 WORKER   SKIPPED   WORKER
```

### Practical job-claiming example

Create a queue:

```sql
CREATE TABLE background_jobs (
    job_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    job_type TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

Insert tasks:

```sql
INSERT INTO background_jobs(job_type)
VALUES
    ('EMAIL'),
    ('REPORT'),
    ('NOTIFICATION'),
    ('ANALYTICS');
```

Claim tasks atomically:

```sql
BEGIN;

WITH selected_jobs AS (
    SELECT job_id
    FROM background_jobs
    WHERE status = 'PENDING'
    ORDER BY created_at, job_id
    FOR UPDATE SKIP LOCKED
    LIMIT 5
)
UPDATE background_jobs AS jobs
SET status = 'PROCESSING'
FROM selected_jobs
WHERE jobs.job_id = selected_jobs.job_id
RETURNING jobs.*;

COMMIT;
```

This is a useful pattern for concurrent workers.

### Important production warning

SKIP LOCKED provides an intentionally inconsistent view of available work.

It is suitable for queue-like workloads, not general-purpose consistent reporting.

A robust production queue also needs:

- Worker identity.
- Claim timestamps.
- Retry counters.
- Lease expiry.
- Failure handling.
- Idempotent processing.
- Stuck-job recovery.

---

# 💥 21. Deadlocks — When Transactions Wait for Each Other

A deadlock occurs when transactions form a circular waiting dependency.

Imagine:

- Transaction A holds Lock 1 and needs Lock 2.
- Transaction B holds Lock 2 and needs Lock 1.

Neither can proceed.

### Visualisation

```text
          TRANSACTION A
               |
               v
          HOLDS LOCK 1
               |
               v
          NEEDS LOCK 2
               |
               v
               X
               |
               |
          LOCK HELD BY
               |
               v
          TRANSACTION B
               |
               v
          HOLDS LOCK 2
               |
               v
          NEEDS LOCK 1
               |
               └───────────>
```

### Practical experiment

Create two accounts:

```sql
INSERT INTO bank_accounts (
    account_holder,
    balance
)
VALUES
    ('Deadlock A', 5000),
    ('Deadlock B', 5000);
```

Find their IDs:

```sql
SELECT account_id, account_holder
FROM bank_accounts
WHERE account_holder LIKE 'Deadlock%';
```

Assume:

```text
Deadlock A = ID 3
Deadlock B = ID 4
```

**Session A:**

```sql
BEGIN;

UPDATE bank_accounts
SET balance = balance - 100
WHERE account_id = 3;
```

**Session B:**

```sql
BEGIN;

UPDATE bank_accounts
SET balance = balance - 100
WHERE account_id = 4;
```

Now:

**Session A:**

```sql
UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 4;
```

Session A waits.

**Session B:**

```sql
UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 3;
```

Now a circular dependency exists.

PostgreSQL detects the deadlock and aborts one transaction.

### How to prevent deadlocks

A common strategy is consistent lock ordering.

For example:

Always update accounts in ascending account ID order.

```text
LOWER ID FIRST
      |
      v
HIGHER ID SECOND
```

Other strategies include:

- Keep transactions short.
- Lock only required rows.
- Avoid unnecessary application pauses inside transactions.
- Use appropriate indexes for lock-targeting queries.
- Implement retry handling for deadlock errors.

### Important error code

PostgreSQL deadlock detection commonly reports:

```text
40P01
```

Applications should handle this error deliberately.

---

# 🧠 22. Optimistic vs Pessimistic Concurrency

There are two broad ways to coordinate concurrent updates.

## 22.1 Pessimistic Concurrency

Assume conflicts may occur.

Lock the resource before modifying it.

Example:

```sql
BEGIN;

SELECT *
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE;

UPDATE bank_accounts
SET balance = balance - 100
WHERE account_id = 1;

COMMIT;
```

### Mental model

```text
LOCK FIRST
    |
    v
READ SAFELY
    |
    v
MODIFY
    |
    v
COMMIT
```

Useful when conflicting modifications are likely or the decision depends on protected current state.

## 22.2 Optimistic Concurrency

Assume conflicts are relatively uncommon.

Allow work to proceed, but verify that the data has not changed before saving.

A common technique is version checking.

Create a table:

```sql
CREATE TABLE versioned_documents (
    document_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    content TEXT NOT NULL,
    version INTEGER NOT NULL DEFAULT 1
);
```

Read:

```sql
SELECT *
FROM versioned_documents
WHERE document_id = 1;
```

Suppose the application reads version 4.

Update:

```sql
UPDATE versioned_documents
SET
    content = 'Updated content',
    version = version + 1
WHERE document_id = 1
AND version = 4;
```

If one row is updated, the expected version matched.

If zero rows are updated, another transaction may have changed the document.

The application should treat this as a concurrency conflict.

### Comparison

| Pessimistic | Optimistic |
|---|---|
| Locks before modification | Checks for conflicting changes |
| Can create lock waits | Can produce retry/conflict responses |
| Useful for high-contention operations | Useful for low-to-moderate contention workflows |
| Requires careful lock management | Requires version validation |

---

# 🧮 23. Safe Inventory Reservation

Let's implement a real-world example.

Suppose DHritii sells a course with limited seats.

Create:

```sql
CREATE TABLE course_inventory (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_name TEXT NOT NULL,
    available_seats INTEGER NOT NULL
        CHECK (available_seats >= 0)
);
```

Insert:

```sql
INSERT INTO course_inventory (
    course_name,
    available_seats
)
VALUES (
    'Advanced Database Engineering',
    100
);
```

### Unsafe approach

1. Read available seats.
2. Calculate new value in application code.
3. Write the new value.

Two users may read the same available count and overwrite each other's result.

### Safer atomic update

```sql
UPDATE course_inventory
SET available_seats = available_seats - 1
WHERE course_id = 1
AND available_seats > 0
RETURNING available_seats;
```

This operation:

- Checks availability.
- Decrements the count.
- Returns the updated value.

All within one SQL statement.

If no row is returned, the course may have no available seats or the course ID may not exist.

### Add registration integrity

```sql
CREATE TABLE course_registrations (
    registration_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_id BIGINT NOT NULL
        REFERENCES course_inventory(course_id),
    student_id BIGINT NOT NULL,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE(course_id, student_id)
);
```

### Complete transaction

```sql
BEGIN;

UPDATE course_inventory
SET available_seats = available_seats - 1
WHERE course_id = 1
AND available_seats > 0
RETURNING course_id;

INSERT INTO course_registrations (
    course_id,
    student_id
)
VALUES (
    1,
    1001
);

COMMIT;
```

### Important application requirement

The application must verify that the UPDATE returned a row before attempting the registration INSERT.

If it returned no row, it must not register the student.

If the INSERT fails, the application must roll back the transaction so that the seat decrement is also undone.

The UNIQUE constraint prevents duplicate registrations for the same student and course.

### Professional warning

Real registration systems may also need:

- Payment state management.
- Idempotency keys.
- Expiring seat reservations.
- Registration deadlines.
- Retry handling.
- External payment coordination.
- Auditing.
- Reservation expiration workers.

A database transaction alone does not make an entire distributed workflow atomic.

---

# 🔍 24. Inspect Locks and Active Transactions

Now let's learn to investigate PostgreSQL itself.

### View active sessions

```sql
SELECT
    pid,
    usename,
    state,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity;
```

Useful columns:

| Column | Meaning |
|---|---|
| pid | Backend process ID |
| usename | Connected role |
| state | Session state |
| wait_event_type | Type of wait |
| wait_event | Specific wait event |
| query | Current or most recent query text, subject to privileges |

### Inspect locks

```sql
SELECT
    locktype,
    relation::regclass AS relation,
    mode,
    granted,
    pid
FROM pg_locks;
```

The `granted` column indicates whether a lock has been granted.

### Find waiting sessions

```sql
SELECT
    pid,
    usename,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE wait_event_type = 'Lock';
```

### Inspect blockers

PostgreSQL provides:

```sql
SELECT
    pid,
    pg_blocking_pids(pid) AS blocking_pids,
    query
FROM pg_stat_activity
WHERE cardinality(pg_blocking_pids(pid)) > 0;
```

This can help identify sessions blocked by other sessions.

### Important warning

Do not terminate database sessions casually.

First understand:

- Which transaction is running.
- Which application owns it.
- What locks it holds.
- Whether termination could interrupt important work.
- Whether the application can safely retry.

---

# ⏱️ 25. Long-Running Transactions

A transaction should generally remain open only as long as necessary.

Consider:

```sql
BEGIN;

UPDATE bank_accounts
SET balance = balance - 100
WHERE account_id = 1;

-- Application waits for user input for 10 minutes.

UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 2;

COMMIT;
```

This is poor application design.

The transaction remains open while the application waits.

### Why is this dangerous?

Long-running transactions can:

- Hold locks.
- Delay cleanup of obsolete row versions.
- Retain old snapshots.
- Increase contention.
- Cause connection-pool exhaustion.
- Complicate operational recovery.

### Inspect idle transactions

```sql
SELECT
    pid,
    usename,
    state,
    xact_start,
    query_start,
    query
FROM pg_stat_activity
WHERE state = 'idle in transaction';
```

### Engineering principle

Do not perform slow network requests, user interaction or unrelated application work inside a database transaction unless there is a carefully justified design.

---

# 🧪 26. Practical Laboratory — Two-Session Concurrency Workshop

This laboratory requires two database sessions.

You can use:

- Two terminal windows with psql.
- Two DBeaver SQL editors.
- Two pgAdmin query tools.

## Lab A — Observe READ COMMITTED

Session A:

```sql
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT balance
FROM bank_accounts
WHERE account_id = 1;
```

Session B:

```sql
UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 1;

COMMIT;
```

Session A:

```sql
SELECT balance
FROM bank_accounts
WHERE account_id = 1;

COMMIT;
```

Record whether the second read observes the committed update.

## Lab B — Observe REPEATABLE READ

Session A:

```sql
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;

SELECT balance
FROM bank_accounts
WHERE account_id = 1;
```

Session B:

```sql
UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 1;

COMMIT;
```

Session A:

```sql
SELECT balance
FROM bank_accounts
WHERE account_id = 1;

COMMIT;
```

Observe snapshot behaviour.

## Lab C — Observe Row Locking

Session A:

```sql
BEGIN;

SELECT *
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE;
```

Session B:

```sql
UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 1;
```

Session B waits until Session A ends its transaction.

Session A:

```sql
COMMIT;
```

Observe Session B.

## Lab D — Observe NOWAIT

Session A:

```sql
BEGIN;

SELECT *
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE;
```

Session B:

```sql
BEGIN;

SELECT *
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE NOWAIT;
```

Session B should fail immediately if the conflicting lock is held.

Finish both transactions safely.

## Lab E — Observe SKIP LOCKED

Session A:

```sql
BEGIN;

SELECT *
FROM background_jobs
WHERE status = 'PENDING'
ORDER BY job_id
FOR UPDATE;
```

Session B:

```sql
SELECT *
FROM background_jobs
WHERE status = 'PENDING'
ORDER BY job_id
FOR UPDATE SKIP LOCKED;
```

Observe how Session B skips rows locked by Session A.

## Lab F — Observe Deadlock Detection

Reproduce the two-account deadlock from Section 21.

Observe:

- Waiting session.
- Deadlock error.
- Aborted transaction.
- Remaining transaction behaviour.

Do not leave either session inside an unfinished transaction.

---

# 🏭 27. Industry Case Study — Payment Processing

Imagine DHritii processes a student course payment.

The workflow contains:

1. Create payment record.
2. Reserve course seat.
3. Mark registration as confirmed.
4. Record payment status.

A simplified database transaction could be:

```sql
BEGIN;

UPDATE course_inventory
SET available_seats = available_seats - 1
WHERE course_id = 1
AND available_seats > 0
RETURNING course_id;

INSERT INTO course_registrations (
    course_id,
    student_id
)
VALUES (
    1,
    1001
);

INSERT INTO payment_records (
    student_id,
    amount,
    payment_status
)
VALUES (
    1001,
    2500,
    'PENDING'
);

COMMIT;
```

This is a simplified example.

The application must verify the seat update succeeded and handle all errors correctly.

### What about an external payment gateway?

Suppose the application sends a request to a payment provider.

That provider is not part of the PostgreSQL transaction.

A PostgreSQL ROLLBACK cannot reverse an already completed external payment.

A robust design may use:

- Payment intent records.
- Idempotency keys.
- Outbox pattern.
- Retryable event processing.
- Payment reconciliation.
- Compensating actions.
- Explicit payment and registration state machines.

### Important engineering distinction

**Database atomicity** protects database operations within a transaction.

**Distributed workflow consistency** requires additional coordination between independent systems.

---

# 📝 28. AKTU Examination Preparation

## Important theory questions

### Q1. Define a transaction.

A transaction is a logical unit of database operations that is executed as one unit of work.

### Q2. Explain ACID properties.

- Atomicity: All-or-nothing execution.
- Consistency: Preservation of database integrity rules.
- Isolation: Controlled interaction among concurrent transactions.
- Durability: Committed changes survive failures under configured guarantees.

### Q3. What is MVCC?

Multi-Version Concurrency Control is a mechanism that maintains multiple row versions so transactions can access appropriate snapshots while concurrent modifications occur.

### Q4. What is COMMIT?

COMMIT successfully ends the current transaction and makes its changes committed.

### Q5. What is ROLLBACK?

ROLLBACK aborts the current transaction and discards its uncommitted changes.

### Q6. Define deadlock.

A deadlock occurs when transactions form a circular waiting dependency in which each transaction waits for a resource held by another.

### Q7. What is a savepoint?

A savepoint is a named point within a transaction to which partial rollback can occur.

### Q8. What is transaction isolation?

Transaction isolation defines how concurrent transactions observe and interact with each other's changes.

### Q9. Differentiate optimistic and pessimistic concurrency.

Optimistic concurrency detects conflicts through validation, while pessimistic concurrency uses locks to prevent conflicting operations.

### Q10. What is SELECT FOR UPDATE?

It locks selected rows against conflicting row-level operations until the transaction ends.

---

# 🧠 29. GATE-Style Conceptual Questions

**Q1.** Which ACID property ensures all-or-nothing execution?

**Answer:** Atomicity.

**Q2.** Which PostgreSQL isolation level is the default?

**Answer:** READ COMMITTED.

**Q3.** Does PostgreSQL support dirty reads?

**Answer:** No. READ UNCOMMITTED behaves as READ COMMITTED.

**Q4.** Which isolation level uses a transaction-level snapshot for ordinary reads?

**Answer:** REPEATABLE READ.

**Q5.** Which isolation level provides serializable execution guarantees?

**Answer:** SERIALIZABLE.

**Q6.** What is the purpose of SELECT FOR UPDATE?

**Answer:** To lock selected rows against conflicting row-level operations.

**Q7.** Which clause skips rows that are already locked?

**Answer:** SKIP LOCKED.

**Q8.** What is a deadlock?

**Answer:** A circular dependency involving transactions waiting for locks held by one another.

**Q9.** Which PostgreSQL error code commonly identifies a deadlock?

**Answer:** 40P01.

**Q10.** Which PostgreSQL error code commonly identifies a serialization failure?

**Answer:** 40001.

---

# 🧠 30. Knowledge Check

Try these before looking at the answers. 😈

### Question 1

What does ACID stand for?

A. Atomicity, Consistency, Isolation, Durability  
B. Access, Control, Integrity, Data  
C. Atomicity, Control, Indexing, Durability  
D. Analysis, Consistency, Isolation, Database

### Question 2

Which command begins an explicit transaction?

A. START DATABASE  
B. BEGIN  
C. CREATE TRANSACTION  
D. OPEN

### Question 3

Which command aborts an uncommitted transaction?

A. COMMIT  
B. SAVEPOINT  
C. ROLLBACK  
D. ANALYZE

### Question 4

What does MVCC stand for?

A. Multiple Value Concurrent Control  
B. Multi-Version Concurrency Control  
C. Managed Version Control  
D. Multi-Variable Cache Control

### Question 5

What is PostgreSQL's default isolation level?

A. READ UNCOMMITTED  
B. READ COMMITTED  
C. REPEATABLE READ  
D. SERIALIZABLE

### Question 6

Which clause can skip rows already locked by another transaction?

A. NOWAIT  
B. SKIP LOCKED  
C. DISTINCT  
D. OFFSET

### Question 7

What causes a deadlock?

A. A circular lock dependency  
B. An empty table  
C. A missing index in every case  
D. A SELECT statement

### Question 8

What does SELECT FOR UPDATE do?

A. Deletes selected rows  
B. Locks selected rows against conflicting row-level operations  
C. Creates an index  
D. Changes the transaction isolation level

### Question 9

Which error code commonly identifies serialization failure?

A. 40001  
B. 23505  
C. 40P01  
D. 42P01

### Question 10

Does PostgreSQL ROLLBACK reverse a completed external payment gateway transaction?

A. Yes  
B. No

**Answer key:** 1-A, 2-B, 3-C, 4-B, 5-B, 6-B, 7-A, 8-B, 9-A, 10-B.

---

# 🧪 31. Independent Engineering Challenges

## Beginner Challenges

1. Create a transaction using BEGIN and COMMIT.
2. Perform multiple INSERT operations inside one transaction.
3. Roll back an UPDATE.
4. Create and use a SAVEPOINT.
5. Demonstrate transaction-aborted state after a statement error.

## Intermediate Challenges

6. Demonstrate READ COMMITTED using two sessions.
7. Demonstrate REPEATABLE READ using two sessions.
8. Observe row locking with SELECT FOR UPDATE.
9. Test NOWAIT.
10. Test SKIP LOCKED.
11. Inspect active transactions.
12. Inspect pg_locks.
13. Identify a blocking session.
14. Reproduce a deadlock.

## Advanced Challenges

15. Demonstrate a lost-update-prone application workflow.
16. Implement atomic balance updates.
17. Implement optimistic version checking.
18. Implement safe inventory reservation.
19. Handle serialization failures in application code.
20. Build a concurrent job queue.
21. Investigate long-running transactions.
22. Implement consistent lock ordering.

## Professional Challenge — DHritii Concurrent Registration Engine

Build a registration system that supports:

- Multiple students registering simultaneously.
- Limited course capacity.
- Duplicate-registration prevention.
- Safe seat reservation.
- Transaction rollback.
- Lock-aware processing.
- Payment state tracking.
- Retryable transaction failures.
- Audit records.
- Concurrent background workers.

### Required tests

1. Run 100 concurrent registration requests against 20 available seats.
2. Verify that no more than 20 seats are allocated.
3. Verify that no student is registered twice for the same course.
4. Simulate a transaction failure after seat reservation.
5. Verify rollback restores the seat count.
6. Simulate two workers claiming the same pending jobs.
7. Verify workers do not process the same locked job simultaneously.
8. Simulate a serialization failure and implement retry handling.

### Evidence required

- SQL schema.
- Transaction design.
- Application implementation.
- Concurrent test scripts.
- Execution results.
- Lock investigation.
- Error-handling strategy.
- Correctness report.

---

# 🏆 32. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Transaction fundamentals | Explain transaction boundaries |
| BEGIN / COMMIT / ROLLBACK | Implement transaction lifecycle |
| ACID | Explain all four properties |
| Savepoints | Perform partial rollback |
| MVCC | Explain row versions |
| Snapshots | Explain visibility |
| READ COMMITTED | Demonstrate statement snapshots |
| REPEATABLE READ | Demonstrate stable snapshots |
| SERIALIZABLE | Handle serialization failures |
| Concurrency anomalies | Identify common anomalies |
| Table locks | Understand lock modes |
| Row locks | Implement protected updates |
| FOR UPDATE | Lock selected rows |
| FOR SHARE | Understand shared row locking |
| NOWAIT | Implement fail-fast locking |
| SKIP LOCKED | Implement concurrent job claiming |
| Deadlocks | Reproduce and diagnose |
| Optimistic concurrency | Implement version checking |
| Pessimistic concurrency | Implement locking |
| Lock monitoring | Inspect pg_locks and pg_stat_activity |
| Application correctness | Implement retry and rollback logic |

### Mastery levels

- **Level 1 — Understand:** Explain ACID, MVCC and isolation.
- **Level 2 — Implement:** Build transaction-safe SQL workflows.
- **Level 3 — Engineer:** Diagnose locks, deadlocks and concurrency anomalies.
- **Level 4 — Professional readiness:** Design robust concurrent application workflows.

---

# 🔗 33. Knowledge Bridge — Module 19

Congratulations! 🎉

You now understand how PostgreSQL coordinates multiple transactions while maintaining database correctness.

But imagine a production database with thousands of concurrent transactions.

What happens internally when transactions modify the same pages?

How does PostgreSQL coordinate locking, WAL generation and crash recovery?

What happens when the server suddenly loses power?

How does the database recover committed changes without accepting incomplete operations?

We need to understand the storage and recovery mechanisms that protect database reliability.

## Next Module 19 — WAL, Checkpoints and Crash Recovery Engineering

We'll explore:

- Write-Ahead Logging.
- WAL records.
- WAL segments.
- WAL buffers.
- Commit durability.
- Checkpoints.
- Dirty pages.
- Background writer.
- WAL writer.
- Crash recovery.
- Redo operations.
- Full-page writes.
- WAL archiving.
- Point-in-time recovery.
- Recovery configuration.
- WAL inspection.
- Backup and recovery connections.
- Practical crash-recovery laboratory.

---

# ❤️ Final Engineering Reminder

A transaction is not merely a group of SQL commands. 🧠

It is a carefully controlled unit of work that protects database correctness under failures and concurrency.

Remember these principles:

**1. ACID protects transactional correctness.** 🛡️

**2. MVCC allows concurrent transactions to observe appropriate row versions.** 🔄

**3. Locks coordinate conflicting operations.** 🔐

**4. SERIALIZABLE can abort transactions to preserve serializable correctness.** ⚖️

**5. Long-running transactions are operational risks.** ⏳

**6. External systems require additional distributed-workflow design.** 🌐

Your goal is not merely to make two SQL sessions work.

Your goal is to build database applications that remain correct when thousands of users act simultaneously. 🚀
