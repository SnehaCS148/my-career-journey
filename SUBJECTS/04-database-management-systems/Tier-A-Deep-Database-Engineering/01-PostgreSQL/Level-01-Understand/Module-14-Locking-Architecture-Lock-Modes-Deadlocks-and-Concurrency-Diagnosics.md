# PostgreSQL L1 — Module 14: Locking Architecture, Lock Modes, Deadlocks and Concurrency Diagnostics 🔐

> **Tier:** A — Deep Engineering  
> **Mastery level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous module:** Module 13 — Transaction Isolation, Concurrency Anomalies and Concurrency-Control Engineering  
> **Next module:** Module 15 — PostgreSQL Write-Ahead Logging (WAL), Checkpoints and Crash Recovery

---

# 🎯 1. Learning Mission — Welcome to the Database Control Room

Imagine tum ek large e-commerce application ke database engineer ho. 🛒

Thousands of customers simultaneously:

- Products search kar rahe hain. 🔍
- Orders place kar rahe hain. 📦
- Payments process kar rahe hain. 💳
- Inventory update kar rahe hain. 📊
- Addresses modify kar rahe hain. 🏠

Suddenly, customers complain:

- Product page open ho raha hai, but order place nahi ho raha. 😵
- Payment request bahut der tak pending hai. ⏳
- Database queries stuck dikh rahi hain. 🚨
- Kuch transactions wait kar rahi hain, lekin reason samajh nahi aa raha. 🤔

Tum PostgreSQL monitoring screen open karte ho.

Wahan tumhe dikhta hai:

```text
PID     STATE                  WAIT EVENT
------------------------------------------------
4210    active                 Lock
4211    active                 Lock
4212    idle in transaction    ClientRead
4213    active                 DataFileRead
```

Ab tumhara kaam sirf SQL likhna nahi hai.

Tumhe investigate karna hai:

1. Kaun transaction lock hold kar rahi hai?
2. Kaun transaction wait kar rahi hai?
3. Kaun-se lock modes conflict kar rahe hain?
4. Kya deadlock hua hai?
5. Kya application unnecessarily transaction open chhod rahi hai?
6. Kya lock contention performance ko damage kar raha hai?

Yahi real database engineering hai. 🧠

## 1.1 Learning Targets

Is module ke end tak tum:

1. Database locks ka purpose explain kar paoge.
2. PostgreSQL lock architecture ka overview samajh paoge.
3. Table-level lock modes identify kar paoge.
4. Row-level lock modes differentiate kar paoge.
5. Lock compatibility matrices read kar paoge.
6. `SELECT FOR UPDATE` aur related clauses use kar paoge.
7. Advisory locks samajh paoge.
8. Lock waits aur lock contention investigate kar paoge.
9. Deadlock detection explain kar paoge.
10. `NOWAIT` aur `SKIP LOCKED` ke practical uses samajh paoge.
11. `pg_locks`, `pg_stat_activity` aur `pg_blocking_pids()` use kar paoge.
12. Production locking problems ke possible causes identify kar paoge.

---

# 🌉 2. Knowledge Bridge — What Have We Learned So Far?

Pichhle modules ko connect karte hain. 🔗

| Module | Important concept | Locking se connection |
|---|---|---|
| Module 07 | Indexes and heap storage | Locks protect database resources during operations |
| Module 09 | Constraints | Conflicting modifications can affect integrity |
| Module 10 | Transactions and ACID | Locks often remain until transaction completion |
| Module 11 | MVCC | Row versions and locks work together |
| Module 12 | Serializability | Operation ordering determines correctness |
| Module 13 | Concurrency anomalies | Locks can help prevent conflicting modifications |
| Module 14 | Locking architecture | We investigate how PostgreSQL coordinates access |

Remember these three concepts:

- **MVCC:** Which row version can a transaction see? 👁️
- **Locks:** Which conflicting operations must coordinate or wait? 🔒
- **Isolation:** What correctness guarantees does the transaction receive? 🛡️

These concepts work together, not independently.

---

# 🧩 3. What Is a Database Lock?

Imagine your classroom has one laboratory computer.

Two students want to modify the same project file.

If both overwrite the file simultaneously, one student's changes might disappear.

So the teacher creates a rule:

"When someone is modifying this file, conflicting modifications must wait."

This is the basic idea behind locking.

**A database lock is a coordination mechanism that restricts conflicting operations on a database resource.**

## 3.1 Why Does PostgreSQL Need Locks?

Consider two transactions:

```text
TRANSACTION A                 TRANSACTION B

UPDATE account                UPDATE account
       |                            |
       v                            v
ACQUIRES LOCK                 REQUESTS CONFLICTING LOCK
       |                            |
       v                            v
MODIFIES ROW                    WAITS
       |
       v
COMMIT
       |
       +----------------------------+
                                    |
                                    v
                             CONTINUES
```

The second transaction may need to wait until the first transaction finishes.

This prevents unsafe simultaneous modifications.

## 3.2 Locks Are Not Always Bad

A common beginner misunderstanding is:

"Locks slow down databases, so we should avoid them completely."

Not quite. 😄

Locks are necessary for correctness.

The engineering goal is not to eliminate all locks.

The goal is to:

- Acquire appropriate locks.
- Hold them for an appropriate duration.
- Avoid unnecessary conflicts.
- Prevent deadlocks.
- Reduce lock contention.
- Preserve business invariants.

---

# 🏗️ 4. PostgreSQL Locking Architecture — The Big Picture

PostgreSQL has several kinds of locks and locking-related mechanisms.

For learning, divide them into these broad groups:

```text
                  POSTGRESQL LOCKING
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
      TABLE LOCKS      ROW LOCKS      OTHER LOCKS
          |               |               |
          v               v               v
     Relation-level   Tuple-level      Advisory
      coordination    coordination       locks
                          |
                          v
                   Transaction-level
                    coordination
```

PostgreSQL also uses internal mechanisms such as lightweight locks and buffer-content locks to protect shared internal data structures.

We will distinguish those from ordinary SQL-visible transaction locks.

## 4.1 Important Lock Categories

| Lock category | Main purpose |
|---|---|
| Table-level locks | Coordinate operations on a relation |
| Row-level locks | Coordinate conflicting operations on particular rows |
| Advisory locks | Application-defined coordination |
| Transaction ID locks | Coordinate transaction-related dependencies |
| Predicate locks | Track relevant read dependencies for SERIALIZABLE execution |
| Lightweight locks | Protect internal shared-memory structures |
| Buffer-content locks | Coordinate access to shared buffer contents |

Not all these locks behave identically.

Some are acquired automatically by PostgreSQL.

Some can be requested explicitly through SQL.

Some are internal implementation mechanisms.

---

# 🧱 5. Table-Level Locks — Protecting an Entire Table

Imagine a university database contains a table named `students`.

An ordinary query might read records.

Another query might insert records.

Another operation might modify the table's structure.

PostgreSQL uses table-level locks to coordinate these operations.

## 5.1 Example — Ordinary SELECT

```sql
SELECT *
FROM students;
```

PostgreSQL normally acquires:

```text
ACCESS SHARE
```

This lock protects the relation against conflicting structural operations while allowing ordinary compatible operations.

## 5.2 Example — UPDATE

```sql
UPDATE students
SET age = 21
WHERE student_id = 101;
```

PostgreSQL normally acquires:

```text
ROW EXCLUSIVE
```

This is a **table-level lock mode**, despite the word ROW in its name.

Important distinction:

`ROW EXCLUSIVE` does not mean that the table-level lock itself is a lock on every individual row.

The UPDATE also acquires appropriate row-level locks on affected rows.

## 5.3 Major Table Lock Modes

PostgreSQL provides eight principal table-level lock modes.

| Lock mode | General purpose |
|---|---|
| ACCESS SHARE | Ordinary reads |
| ROW SHARE | Used by locking SELECT commands |
| ROW EXCLUSIVE | Common INSERT, UPDATE, DELETE and MERGE operations |
| SHARE UPDATE EXCLUSIVE | Certain maintenance and concurrent index operations |
| SHARE | Restricts concurrent data modifications |
| SHARE ROW EXCLUSIVE | Stronger coordination for certain operations |
| EXCLUSIVE | Restricts most conflicting table operations |
| ACCESS EXCLUSIVE | Strongest table lock |

Let's understand the most important ones.

### ACCESS SHARE

Normally acquired by:

```sql
SELECT *
FROM students;
```

It allows ordinary readers and many data-modification operations to coexist.

However, it conflicts with `ACCESS EXCLUSIVE`.

### ROW SHARE

Normally acquired by locking SELECT commands such as:

```sql
SELECT *
FROM students
FOR UPDATE;
```

It coordinates the table-level aspect of a row-locking operation.

### ROW EXCLUSIVE

Normally acquired by:

```sql
INSERT INTO students
VALUES (102, 'Riya', 20);
```

And:

```sql
UPDATE students
SET age = 21
WHERE student_id = 101;
```

It is compatible with ordinary `ACCESS SHARE` reads.

### SHARE UPDATE EXCLUSIVE

Used by operations such as certain VACUUM and concurrent-index maintenance activities.

It has compatibility restrictions that allow some maintenance operations to coexist while preventing conflicting operations.

### ACCESS EXCLUSIVE

This is the strongest ordinary table lock mode.

It conflicts with every other table lock mode.

For example:

```sql
TRUNCATE TABLE students;
```

Normally requires `ACCESS EXCLUSIVE`.

Many table-structure-changing operations also require it.

An ordinary SELECT must wait if an incompatible `ACCESS EXCLUSIVE` lock is held.

---

# 🧠 6. Table Lock Compatibility — The Permission Matrix

Now let's learn an important engineering concept.

Two locks are compatible if PostgreSQL allows both lock modes to be held simultaneously on the same resource.

If they conflict, one request may need to wait until the conflicting lock is released.

## 6.1 How to Read a Compatibility Matrix

Suppose:

- Transaction A holds a lock.
- Transaction B requests another lock on the same table.

We inspect the compatibility matrix.

If the combination is compatible, both can coexist.

If the combination conflicts, Transaction B may wait.

## 6.2 PostgreSQL Table Lock Conflict Matrix

The following matrix uses `✓` for compatible combinations and `✗` for conflicting combinations.

| Requested / Held | AS | RS | RE | SUE | S | SRX | E | AX |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ACCESS SHARE | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ |
| ROW SHARE | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ |
| ROW EXCLUSIVE | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| SHARE UPDATE EXCLUSIVE | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ | ✗ |
| SHARE | ✓ | ✓ | ✗ | ✗ | ✓ | ✗ | ✗ | ✗ |
| SHARE ROW EXCLUSIVE | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ |
| EXCLUSIVE | ✓ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ |
| ACCESS EXCLUSIVE | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ | ✗ |

**Abbreviations:**

- AS = ACCESS SHARE.
- RS = ROW SHARE.
- RE = ROW EXCLUSIVE.
- SUE = SHARE UPDATE EXCLUSIVE.
- S = SHARE.
- SRX = SHARE ROW EXCLUSIVE.
- E = EXCLUSIVE.
- AX = ACCESS EXCLUSIVE.

The matrix is symmetric because lock compatibility is mutual.

## 6.3 Example 1 — SELECT and UPDATE

Transaction A:

```sql
BEGIN;

SELECT *
FROM students;
```

Transaction B:

```sql
BEGIN;

UPDATE students
SET age = 22
WHERE student_id = 101;
```

The table-level modes are:

- A holds `ACCESS SHARE`.
- B requests `ROW EXCLUSIVE`.

They are compatible.

Therefore, the table-level locks do not make the UPDATE wait for the ordinary SELECT.

MVCC allows the SELECT to read an appropriate visible row version.

## 6.4 Example 2 — SELECT and TRUNCATE

Transaction A:

```sql
BEGIN;

SELECT *
FROM students;
```

Transaction B:

```sql
BEGIN;

TRUNCATE TABLE students;
```

The table-level modes are:

- A holds `ACCESS SHARE`.
- B requests `ACCESS EXCLUSIVE`.

These modes conflict.

Transaction B must wait until the conflicting lock is released.

This is why a seemingly simple maintenance operation can block application queries.

---

# 🔐 7. Row-Level Locks — Protecting Particular Rows

Now let's move from the entire table to individual records.

Imagine the `accounts` table contains:

| Account ID | Balance |
|---|---:|
| 101 | 10,000 |
| 102 | 15,000 |
| 103 | 20,000 |

Transaction A modifies Account 101.

Transaction B modifies Account 103.

These operations can generally proceed concurrently because they affect different rows and do not otherwise conflict.

But if both transactions attempt to modify Account 101, they need coordination.

## 7.1 Basic Row Lock Example

```sql
BEGIN;

SELECT *
FROM accounts
WHERE account_id = 101
FOR UPDATE;
```

PostgreSQL acquires a row-level lock on the selected row.

The transaction normally retains it until COMMIT or ROLLBACK.

## 7.2 Visualisation

```text
              ACCOUNTS TABLE
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
   ACCOUNT 101   ACCOUNT 102   ACCOUNT 103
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
       v
  CONFLICTING ACCESS
       |
       v
      WAITS
```

An ordinary SELECT can generally continue reading a visible row version.

A conflicting row-lock request or modification may need to wait.

## 7.3 Important Point

Row-level locks do not normally block every operation on a table.

They coordinate conflicting access to specific rows.

This is why PostgreSQL can support high concurrency.

---

# ⚔️ 8. PostgreSQL Row-Level Lock Modes

PostgreSQL has four principal row-level lock modes.

| Row-lock mode | General purpose |
|---|---|
| FOR KEY SHARE | Protects key-related values |
| FOR SHARE | Prevents conflicting modifications |
| FOR NO KEY UPDATE | Protects against conflicting updates |
| FOR UPDATE | Strongest ordinary row-lock mode |

Let's explore them.

## 8.1 FOR KEY SHARE

```sql
SELECT *
FROM accounts
WHERE account_id = 101
FOR KEY SHARE;
```

This is the weakest of the four row-level lock modes.

It prevents conflicting operations that would delete the row or modify key values in ways that conflict with the lock.

It is relevant to foreign-key coordination.

## 8.2 FOR SHARE

```sql
SELECT *
FROM accounts
WHERE account_id = 101
FOR SHARE;
```

This allows compatible share locks but conflicts with stronger row modifications.

It can be useful when a transaction needs to protect a row against concurrent changes without requesting the strongest lock.

## 8.3 FOR NO KEY UPDATE

```sql
SELECT *
FROM accounts
WHERE account_id = 101
FOR NO KEY UPDATE;
```

This obtains a row lock weaker than `FOR UPDATE`.

It is appropriate for certain updates that do not modify key columns.

## 8.4 FOR UPDATE

```sql
SELECT *
FROM accounts
WHERE account_id = 101
FOR UPDATE;
```

This obtains the strongest ordinary row-level lock mode.

It conflicts with all four row-level lock modes requested by other transactions.

## 8.5 Row-Level Lock Conflict Matrix

Here is the compatibility matrix.

| Requested / Held | KEY SHARE | SHARE | NO KEY UPDATE | UPDATE |
|---|---:|---:|---:|---:|
| KEY SHARE | ✓ | ✓ | ✓ | ✗ |
| SHARE | ✓ | ✓ | ✗ | ✗ |
| NO KEY UPDATE | ✓ | ✗ | ✗ | ✗ |
| UPDATE | ✗ | ✗ | ✗ | ✗ |

### Memory Trick

The stronger the requested row lock, the more competing operations it can block.

However, do not assume the strongest lock is always the best choice.

A weaker compatible lock can improve concurrency when it satisfies the business requirement.

---

# 🧪 9. Practical Experiment — Row Lock Compatibility

Let's test row locking with two PostgreSQL sessions.

Create a table:

```sql
CREATE TABLE lock_lab (
    id INTEGER PRIMARY KEY,
    balance INTEGER NOT NULL
);

INSERT INTO lock_lab
VALUES
(1, 1000),
(2, 2000);
```

## Experiment A — Two SHARE Locks

### Session A

```sql
BEGIN;

SELECT *
FROM lock_lab
WHERE id = 1
FOR SHARE;
```

### Session B

```sql
BEGIN;

SELECT *
FROM lock_lab
WHERE id = 1
FOR SHARE;
```

Both requests are compatible.

Session B should not need to wait merely because Session A holds the same `FOR SHARE` lock.

Finish both:

```sql
COMMIT;
```

## Experiment B — SHARE and UPDATE

### Session A

```sql
BEGIN;

SELECT *
FROM lock_lab
WHERE id = 1
FOR SHARE;
```

### Session B

```sql
BEGIN;

UPDATE lock_lab
SET balance = 1500
WHERE id = 1;
```

Session B may wait because its update requires a conflicting row lock.

Now commit Session A:

```sql
COMMIT;
```

Session B can continue.

Finish Session B:

```sql
COMMIT;
```

## Experiment C — Different Rows

### Session A

```sql
BEGIN;

SELECT *
FROM lock_lab
WHERE id = 1
FOR UPDATE;
```

### Session B

```sql
BEGIN;

SELECT *
FROM lock_lab
WHERE id = 2
FOR UPDATE;
```

These operations lock different rows.

They can normally proceed without conflicting with each other.

---

# 🔍 10. Important SELECT Locking Clauses

PostgreSQL supports additional options that help applications control waiting behaviour.

## 10.1 NOWAIT

Normally, a locking query may wait when another transaction holds a conflicting lock.

`NOWAIT` changes this behaviour.

Example:

```sql
SELECT *
FROM lock_lab
WHERE id = 1
FOR UPDATE NOWAIT;
```

If PostgreSQL cannot immediately acquire the required lock, it raises an error instead of waiting.

### When Is NOWAIT Useful?

- Applications that prefer immediate failure.
- Interactive workflows where waiting is undesirable.
- Services that want to report resource contention.
- Operations with strict response-time requirements.

Remember that a lock error inside an explicit transaction places that transaction in an aborted state until it is rolled back or recovered using an appropriate savepoint.

## 10.2 SKIP LOCKED

This option skips rows that cannot be locked immediately.

Example:

```sql
SELECT *
FROM job_queue
WHERE status = 'pending'
ORDER BY job_id
FOR UPDATE SKIP LOCKED
LIMIT 5;
```

Imagine three workers processing jobs.

```text
JOB QUEUE

JOB 1  -> LOCKED BY WORKER A
JOB 2  -> LOCKED BY WORKER A
JOB 3  -> AVAILABLE
JOB 4  -> AVAILABLE
JOB 5  -> AVAILABLE
```

Worker B can skip Jobs 1 and 2 and select available jobs.

### Why Is It Useful?

It is useful for queue-like workloads where workers should not wait for jobs already being processed by other workers.

### Important Warning

`SKIP LOCKED` intentionally returns an incomplete view of the matching rows.

It is useful for task distribution, not for queries that require every matching row.

---

# 🏭 11. Building a PostgreSQL Job Queue

Let's turn the previous concept into a small engineering implementation.

Create a table:

```sql
CREATE TABLE job_queue (
    job_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    payload JSONB NOT NULL,
    status TEXT NOT NULL DEFAULT 'pending',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

Insert sample jobs:

```sql
INSERT INTO job_queue (payload)
VALUES
('{"task":"send_email"}'),
('{"task":"generate_report"}'),
('{"task":"process_payment"}'),
('{"task":"resize_image"}'),
('{"task":"send_notification"}');
```

## 11.1 Worker Transaction

A worker can claim a job using:

```sql
BEGIN;

SELECT job_id, payload
FROM job_queue
WHERE status = 'pending'
ORDER BY job_id
FOR UPDATE SKIP LOCKED
LIMIT 1;
```

The worker now holds a row lock on the selected job.

It can mark the job as processing:

```sql
UPDATE job_queue
SET status = 'processing'
WHERE job_id = 1;
```

Then commit:

```sql
COMMIT;
```

### Important Production Design Note

The example assumes the selected job ID is 1 for illustration.

A real worker must use the actual ID returned by the SELECT.

A more robust claim operation can combine selection and update using a common table expression:

```sql
WITH next_job AS (
    SELECT job_id
    FROM job_queue
    WHERE status = 'pending'
    ORDER BY job_id
    FOR UPDATE SKIP LOCKED
    LIMIT 1
)
UPDATE job_queue AS q
SET status = 'processing'
FROM next_job
WHERE q.job_id = next_job.job_id
RETURNING q.job_id, q.payload;
```

Run this statement inside an appropriate transaction.

### Engineering Considerations

A production queue also needs:

- Worker ownership or lease information.
- Retry counts.
- Failure status.
- Job timeout handling.
- Idempotent job execution.
- Recovery of abandoned jobs.
- Monitoring.
- Appropriate indexing.

`SKIP LOCKED` solves concurrent job claiming; it does not automatically solve every queue reliability problem.

---

# 🧠 12. Advisory Locks — Application-Defined Coordination

So far, PostgreSQL has been locking tables and rows.

But sometimes the application needs to coordinate work that is not naturally represented by one row.

Imagine:

- Only one report-generation process should run at a time.
- A particular customer import should not run twice simultaneously.
- A scheduled maintenance task should have one active owner.
- A resource identified by an application-specific number needs coordination.

This is where advisory locks become useful.

## 12.1 What Is an Advisory Lock?

An advisory lock is a lock acquired using an application-defined key.

PostgreSQL does not automatically infer the business meaning of that key.

The application defines what the lock represents.

For example:

```sql
SELECT pg_advisory_lock(1001);
```

The application may interpret key `1001` as:

```text
RESOURCE 1001 = MONTHLY REPORT GENERATION
```

Another process requesting the same conflicting advisory lock will wait.

## 12.2 Session-Level Advisory Locks

Example:

```sql
SELECT pg_advisory_lock(1001);
```

This acquires a session-level advisory lock.

It remains held until explicitly released or the session ends.

Release it using:

```sql
SELECT pg_advisory_unlock(1001);
```

### Important

A session-level advisory lock is not automatically released merely because the current transaction commits.

That is a key distinction.

## 12.3 Transaction-Level Advisory Locks

Example:

```sql
BEGIN;

SELECT pg_advisory_xact_lock(1001);

-- Perform coordinated database work.

COMMIT;
```

A transaction-level advisory lock is released automatically when the transaction ends.

This is often easier to reason about when the lock is needed only for one transaction.

## 12.4 Non-Blocking Advisory Locks

PostgreSQL also provides try-lock functions.

For example:

```sql
SELECT pg_try_advisory_lock(1001);
```

The result indicates whether the session acquired the lock immediately.

Transaction-level equivalent:

```sql
SELECT pg_try_advisory_xact_lock(1001);
```

These functions are useful when an application should proceed only if it can acquire the lock immediately.

## 12.5 Advisory Lock Design Warning

Advisory locks are cooperative.

PostgreSQL does not automatically prevent ordinary SQL statements from modifying the underlying business rows just because an advisory lock exists.

All application components that need the same protection must follow the same advisory-lock protocol.

---

# 🧬 13. Lightweight Locks — Protecting PostgreSQL Internals

Now let's briefly enter PostgreSQL's internal architecture.

Ordinary SQL transaction locks are not the only locks PostgreSQL uses.

PostgreSQL also uses **lightweight locks**, commonly called LWLocks.

These protect internal shared-memory structures.

Examples include:

- Shared buffer-management structures.
- Certain internal data structures.
- Coordination around WAL-related internal operations.
- Other shared-memory resources.

## 13.1 Why Are They Needed?

Imagine multiple PostgreSQL backend processes accessing shared memory.

Without coordination, they could modify the same internal structure simultaneously and corrupt its state.

LWLocks provide efficient internal coordination.

## 13.2 Transaction Locks vs Lightweight Locks

| Feature | Transaction-level locks | Lightweight locks |
|---|---|---|
| Main purpose | Coordinate database transaction operations | Protect internal shared structures |
| Typical visibility | SQL-visible through lock views | Internal implementation and wait-event information |
| Lifetime | Often held until transaction end, depending on lock type | Usually short-lived |
| Examples | Row locks, table locks | Shared-buffer and internal structure coordination |

Do not confuse LWLocks with ordinary SQL row locks.

They solve different problems.

---

# 🔐 14. Predicate Locks — Connecting Back to SERIALIZABLE

In Module 13, we studied Serializable Snapshot Isolation.

Now we can connect it to PostgreSQL locking terminology.

PostgreSQL uses predicate-locking mechanisms to track read dependencies under SERIALIZABLE isolation.

These are represented internally through `SIReadLock` entries.

## 14.1 What Is the Purpose?

Imagine a transaction reads:

```sql
SELECT *
FROM doctors
WHERE on_duty = TRUE;
```

Another transaction changes rows in a way that could invalidate the first transaction's assumptions.

PostgreSQL needs to track relevant read-write dependencies.

Predicate locks help with this tracking.

## 14.2 Are They Ordinary Blocking Locks?

No.

PostgreSQL's SERIALIZABLE predicate locks are primarily used for dependency detection.

They generally do not block writers in the same way ordinary row-level locks do.

They help PostgreSQL identify dangerous concurrent execution patterns.

## 14.3 Inspecting Predicate Locks

```sql
SELECT
    pid,
    locktype,
    mode,
    relation,
    page,
    tuple
FROM pg_locks
WHERE mode = 'SIReadLock';
```

You may see predicate-lock entries while SERIALIZABLE transactions are active or when their dependency information is still relevant.

Their granularity may vary.

---

# 🚨 15. Lock Contention — When Too Many Transactions Compete

Imagine a restaurant with one cashier.

Twenty customers arrive simultaneously.

Only one customer can use the cashier at a time.

Everyone else waits.

This is contention.

In a database, **lock contention occurs when multiple transactions compete for incompatible locks on the same resources.**

## 15.1 Visualisation

```text
TRANSACTION A ----+
                  |
TRANSACTION B ----+----> SHARED RESOURCE
                  |           |
TRANSACTION C ----+           v
                  |        LOCKED
TRANSACTION D ----+           |
                              v
                         WAIT QUEUE
```

## 15.2 Common Causes

- Long-running transactions.
- Frequently updated rows.
- Large batch updates.
- Unnecessarily strong row locks.
- DDL operations requiring strong table locks.
- Poor transaction boundaries.
- Application processes waiting for external services while holding locks.
- Inconsistent resource-acquisition order.

## 15.3 Why Is Contention Dangerous?

It can cause:

- Increased query latency.
- Reduced throughput.
- Connection-pool exhaustion.
- Request timeouts.
- Cascading application slowdowns.
- Increased operational complexity.

## 15.4 How Can We Reduce It?

- Keep transactions short.
- Update only required rows.
- Use appropriate indexes to locate target rows efficiently.
- Avoid unnecessary `FOR UPDATE`.
- Acquire locks in a consistent order.
- Do not wait for user input inside an open transaction.
- Avoid network calls while holding database locks.
- Monitor blocked sessions.

---

# 🔄 16. Deadlocks — Circular Waiting

We introduced deadlocks in Module 11.

Now let's understand their connection to PostgreSQL lock architecture.

A deadlock occurs when transactions form a cycle of dependencies in which each waits for a resource held by another.

## 16.1 The Two-Account Example

Initial state:

```text
ACCOUNT 101 = ₹10,000
ACCOUNT 102 = ₹15,000
```

Transaction A locks Account 101.

Transaction B locks Account 102.

Then:

- A requests Account 102.
- B requests Account 101.

Both wait.

## 16.2 Visualisation

```text
             TRANSACTION A
                   |
                   v
          HOLDS ACCOUNT 101
                   |
                   v
          REQUESTS ACCOUNT 102
                   |
                   v
             TRANSACTION B
                   |
                   v
          HOLDS ACCOUNT 102
                   |
                   v
          REQUESTS ACCOUNT 101
                   |
                   +------------------+
                                      |
                                      v
                               CIRCULAR WAIT
```

## 16.3 Reproduce a Deadlock

Create a table:

```sql
CREATE TABLE deadlock_accounts (
    account_id INTEGER PRIMARY KEY,
    balance INTEGER NOT NULL
);

INSERT INTO deadlock_accounts
VALUES
(101, 10000),
(102, 15000);
```

### Session A

```sql
BEGIN;

UPDATE deadlock_accounts
SET balance = balance + 100
WHERE account_id = 101;
```

### Session B

```sql
BEGIN;

UPDATE deadlock_accounts
SET balance = balance + 100
WHERE account_id = 102;
```

### Session A

```sql
UPDATE deadlock_accounts
SET balance = balance + 100
WHERE account_id = 102;
```

Session A waits.

### Session B

```sql
UPDATE deadlock_accounts
SET balance = balance + 100
WHERE account_id = 101;
```

Now PostgreSQL can detect the deadlock.

It aborts one transaction to break the cycle.

The exact victim should not be assumed in application logic.

## 16.4 What Happens After Detection?

The selected transaction receives an error similar to:

```text
ERROR: deadlock detected
SQLSTATE: 40P01
```

The failed transaction must be rolled back before the connection can be used for further work in that transaction context.

The application may retry the complete logical transaction if retrying is safe.

---

# 🛡️ 17. Deadlock Prevention — Consistent Lock Ordering

One practical way to reduce deadlocks is to acquire resources in a consistent order.

Suppose every account transfer locks the smaller account ID first.

For example:

```text
Transfer 101 -> 102

Lock 101
Lock 102
```

And:

```text
Transfer 102 -> 101

Lock 101
Lock 102
```

Both transactions follow the same acquisition order.

This reduces the possibility of circular waiting between these two account locks.

## 17.1 Example

```sql
BEGIN;

SELECT *
FROM deadlock_accounts
WHERE account_id IN (101, 102)
ORDER BY account_id
FOR UPDATE;

-- Perform transfer logic.

COMMIT;
```

This is a useful illustration of consistent ordering.

However, the query must be integrated correctly into the complete transaction design.

Consistent ordering reduces deadlock risk; it does not prove that every possible deadlock in a complex application has been eliminated.

## 17.2 Other Prevention Techniques

- Keep transactions short.
- Lock only necessary rows.
- Use predictable resource ordering.
- Avoid unnecessary table locks.
- Avoid waiting on external systems inside transactions.
- Handle deadlock errors through bounded retries.
- Investigate repeated deadlocks instead of treating retries as the permanent solution.

---

# 🔍 18. PostgreSQL Lock Monitoring — The Engineer's Toolkit

Now let's enter the database control room.

PostgreSQL exposes several useful monitoring views and functions.

## 18.1 pg_stat_activity

This view contains information about server processes and their activity.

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
FROM pg_stat_activity
ORDER BY xact_start NULLS LAST;
```

Important columns:

| Column | Meaning |
|---|---|
| pid | PostgreSQL server process ID |
| usename | Connected database role |
| application_name | Client-provided application identifier |
| state | Connection state |
| wait_event_type | Category of the current wait |
| wait_event | Specific wait event |
| xact_start | Start time of current transaction |
| query_start | Start time of current or most recent query |
| query | Current or most recent query, depending on state |

### What Should You Look For?

- `active` sessions.
- Long-running transactions.
- `idle in transaction`.
- Sessions waiting on locks.
- Unexpectedly old queries.

## 18.2 pg_locks

This view exposes information about outstanding locks.

```sql
SELECT
    pid,
    locktype,
    relation,
    mode,
    granted,
    waitstart
FROM pg_locks
ORDER BY pid;
```

Important columns:

| Column | Meaning |
|---|---|
| pid | Process requesting or holding a lock |
| locktype | Type of lockable object |
| relation | Relation OID when applicable |
| mode | Requested lock mode |
| granted | Whether the lock has been granted |
| waitstart | When the lock wait began, if waiting |

A row with `granted = FALSE` represents a lock request that has not yet been granted.

## 18.3 pg_blocking_pids()

This function helps identify sessions blocking another session.

```sql
SELECT
    pid,
    pg_blocking_pids(pid) AS blocking_pids,
    query
FROM pg_stat_activity
WHERE cardinality(pg_blocking_pids(pid)) > 0;
```

This is often a useful starting point for investigating blocking.

## 18.4 Find Long-Running Transactions

```sql
SELECT
    pid,
    state,
    now() - xact_start AS transaction_age,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE xact_start IS NOT NULL
ORDER BY transaction_age DESC;
```

Long-running transactions deserve investigation.

They may hold locks, retain old snapshots and delay vacuum cleanup.

---

# 🧪 19. Build a Lock-Blocking Investigation Query

Let's combine the monitoring information.

The following query identifies sessions waiting for locks and the sessions blocking them.

```sql
SELECT
    blocked.pid AS blocked_pid,
    blocked.usename AS blocked_user,
    blocked.application_name AS blocked_application,
    blocked.state AS blocked_state,
    now() - blocked.query_start AS waiting_duration,
    blocked.query AS blocked_query,
    blocker.pid AS blocker_pid,
    blocker.usename AS blocker_user,
    blocker.state AS blocker_state,
    blocker.query AS blocker_query
FROM pg_stat_activity AS blocked
CROSS JOIN LATERAL
    unnest(pg_blocking_pids(blocked.pid)) AS blocking(pid)
JOIN pg_stat_activity AS blocker
    ON blocker.pid = blocking.pid
WHERE cardinality(pg_blocking_pids(blocked.pid)) > 0;
```

## 19.1 How Does This Query Work?

1. `pg_stat_activity` provides active session information.
2. `pg_blocking_pids()` identifies blocking process IDs.
3. `unnest()` converts the returned PID array into rows.
4. The query joins blocked sessions with their blockers.
5. The result shows both sides of the problem.

This is a useful starting point for lock diagnostics.

It is not a complete deadlock-analysis tool, and its results can change while queries are running.

---

# ⚠️ 20. Idle in Transaction — A Hidden Production Problem

Imagine an application starts a transaction.

It reads a row.

Then the application waits for the user to confirm something.

The transaction remains open for five minutes.

```text
BEGIN
  |
  v
READ DATA
  |
  v
WAIT FOR USER INPUT
  |
  v
WAIT
  |
  v
WAIT
  |
  v
COMMIT
```

This is dangerous when the transaction holds locks or retains an old snapshot.

PostgreSQL may show:

```text
state = idle in transaction
```

## 20.1 Why Is It a Problem?

An idle transaction can:

- Retain locks.
- Delay cleanup of obsolete row versions.
- Increase table bloat.
- Retain old snapshots.
- Consume connection-pool capacity.
- Cause other transactions to wait.

## 20.2 Better Application Design

Avoid this:

```text
BEGIN
READ DATA
WAIT FOR USER
CALL EXTERNAL API
UPDATE DATA
COMMIT
```

Prefer a design that performs slow external work outside the database transaction where possible.

Then open a short transaction for the required database changes.

Of course, the exact workflow depends on the business operation and consistency requirements.

---

# 🧠 21. Lock Timeouts and Deadlock Timeouts

PostgreSQL provides settings that help control waiting behaviour.

## 21.1 lock_timeout

`lock_timeout` limits how long a statement waits to acquire a lock.

Example:

```sql
SET lock_timeout = '3s';
```

If a lock cannot be acquired within that interval, PostgreSQL raises an error.

This is useful for applications that prefer bounded waiting.

## 21.2 statement_timeout

`statement_timeout` limits how long a statement can run.

Example:

```sql
SET statement_timeout = '30s';
```

This is different from `lock_timeout`.

- `lock_timeout` limits lock-acquisition waiting.
- `statement_timeout` limits statement execution time.

## 21.3 deadlock_timeout

`deadlock_timeout` controls how long PostgreSQL waits before checking for a deadlock while a process is waiting for a lock.

Example:

```sql
SHOW deadlock_timeout;
```

It is not a general maximum lock-wait duration.

PostgreSQL's deadlock detector checks for a cycle after the configured delay.

Avoid changing this setting without understanding its workload and operational implications.

---

# 🏢 22. Industry Case Study — Payment Processing

Imagine a payment system.

A customer submits a payment request.

Two requests accidentally arrive simultaneously.

Both try to process the same order.

A dangerous implementation might:

1. Read order status.
2. See `pending`.
3. Contact payment provider.
4. Mark order as paid.

Both requests might observe `pending`.

Both may attempt payment processing.

## 22.1 Database-Level Coordination

A transaction might claim the order using:

```sql
BEGIN;

SELECT *
FROM orders
WHERE order_id = 1001
FOR UPDATE;

-- Verify the current order state.

UPDATE orders
SET status = 'processing'
WHERE order_id = 1001
AND status = 'pending';

COMMIT;
```

This coordinates conflicting database operations.

## 22.2 Why Is This Not the Entire Payment Solution?

Because database locks do not automatically make an external payment provider participate in the same transaction.

A production design also needs:

- Payment-provider idempotency keys.
- Durable payment-attempt records.
- Retry-safe request handling.
- Reconciliation.
- Outbox or workflow mechanisms where appropriate.
- Correct handling of uncertain external outcomes.

Never assume a database row lock alone guarantees exactly-once external payment execution.

---

# 🧰 23. Common Locking Mistakes

| Mistake | Consequence | Better practice |
|---|---|---|
| Using `FOR UPDATE` for every SELECT | Unnecessary blocking | Use the weakest suitable lock |
| Keeping transactions open for minutes | Lock retention and vacuum problems | Short transaction boundaries |
| Updating rows in inconsistent order | Increased deadlock risk | Consistent lock ordering |
| Ignoring `pg_stat_activity` | Blocking remains unexplained | Monitor active and waiting sessions |
| Assuming ordinary SELECT blocks UPDATE | Incorrect concurrency reasoning | Understand MVCC and table-lock compatibility |
| Treating `SKIP LOCKED` as a complete query result | Missing rows may be overlooked | Use it for appropriate queue workloads |
| Treating advisory locks as automatic business constraints | Uncooperative code can bypass them | Establish a consistent application protocol |
| Retrying every database error | Repeated failures and incorrect behaviour | Retry only appropriate errors |
| Increasing timeouts without investigation | Problems become slower rather than solved | Find the actual blocking transaction |

---

# 🧪 24. Independent Engineering Laboratory

Now it's your turn to operate the database control room. 🧑‍💻

## Lab A — Table Lock Compatibility

1. Open Session A.
2. Start a transaction.
3. Run an ordinary SELECT.
4. In Session B, execute an UPDATE.
5. Observe whether the UPDATE waits.
6. Repeat with a table operation requiring `ACCESS EXCLUSIVE`.
7. Explain the difference.

## Lab B — Row Lock Compatibility

1. Acquire `FOR SHARE` in Session A.
2. Acquire `FOR SHARE` in Session B.
3. Observe compatibility.
4. Repeat with an UPDATE.
5. Explain why the second operation waits.

## Lab C — Different-Row Locking

1. Lock Account 101 in Session A.
2. Lock Account 102 in Session B.
3. Update both rows independently.
4. Observe that different rows can normally be modified concurrently.

## Lab D — NOWAIT

1. Lock a row in Session A.
2. Attempt to lock the same row using `FOR UPDATE NOWAIT` in Session B.
3. Record the error.
4. Explain why PostgreSQL did not wait.

## Lab E — SKIP LOCKED

1. Lock several queue rows in Session A.
2. Select available rows in Session B using `SKIP LOCKED`.
3. Record which rows were returned.
4. Explain why the result is incomplete.

## Lab F — Advisory Locks

1. Acquire a session-level advisory lock.
2. Try to acquire the same lock from another session.
3. Observe the wait.
4. Release the lock.
5. Repeat with a transaction-level advisory lock.

## Lab G — Deadlock

1. Lock Account 101 in Session A.
2. Lock Account 102 in Session B.
3. Request the opposite rows.
4. Observe deadlock detection.
5. Record SQLSTATE `40P01`.

## Lab H — Production Diagnostics

1. Create a blocking situation.
2. Inspect `pg_stat_activity`.
3. Inspect `pg_locks`.
4. Use `pg_blocking_pids()`.
5. Prepare a short incident report.

---

# 🎓 25. AKTU Semester Examination Preparation

These are important definitions and explanations for DBMS examinations.

## Important Definitions

**1. Database lock**

A database lock is a mechanism used to coordinate concurrent access to database resources.

**2. Table-level lock**

A table-level lock coordinates operations on an entire database relation.

**3. Row-level lock**

A row-level lock coordinates conflicting operations on a particular row.

**4. Lock compatibility**

Two lock modes are compatible if they can coexist on the same resource.

**5. Lock contention**

Lock contention occurs when transactions compete for incompatible locks on the same resource.

**6. Deadlock**

A deadlock occurs when transactions form a circular waiting dependency.

**7. Advisory lock**

An advisory lock is an application-defined lock used for coordination outside automatic row or table locking rules.

**8. NOWAIT**

NOWAIT requests a lock without waiting and raises an error if immediate acquisition is impossible.

**9. SKIP LOCKED**

SKIP LOCKED skips rows that cannot be locked immediately.

**10. Lightweight lock**

A lightweight lock is an internal PostgreSQL synchronization mechanism used to protect shared internal structures.

## Important Questions

1. Explain database locking and its importance.
2. Differentiate table-level and row-level locks.
3. Explain PostgreSQL table lock modes.
4. Explain row-level lock modes.
5. Explain lock compatibility with a matrix.
6. Explain the working of `SELECT FOR UPDATE`.
7. Differentiate NOWAIT and SKIP LOCKED.
8. Explain advisory locks.
9. Explain lock contention.
10. Explain deadlocks and their prevention.
11. Explain how PostgreSQL detects blocking sessions.
12. Differentiate transaction locks and lightweight locks.

## Diagram Practice

Practise drawing:

- PostgreSQL locking architecture.
- Table lock compatibility matrix.
- Row lock compatibility matrix.
- Row-level lock acquisition.
- Lock wait queue.
- Deadlock cycle.
- Advisory lock coordination.
- Blocking-session investigation flow.

---

# 🧠 26. GATE Preparation — Important Reasoning Patterns

GATE questions may test lock compatibility, transaction interleaving and deadlocks.

Focus on these ideas:

| Question pattern | Concept to apply |
|---|---|
| Two operations on different rows | Check whether their resources conflict |
| Two lock modes on one table | Use table-lock compatibility |
| Two row locks on one row | Use row-lock compatibility |
| Transaction A waits for B | Identify the blocking resource |
| Circular waiting | Deadlock |
| Lock acquired without waiting | NOWAIT |
| Locked rows omitted | SKIP LOCKED |
| Application-defined coordination | Advisory locks |

### Question 1

Does `ACCESS SHARE` conflict with `ROW EXCLUSIVE`?

**Answer:** No.

### Question 2

Does `ACCESS SHARE` conflict with `ACCESS EXCLUSIVE`?

**Answer:** Yes.

### Question 3

Are two `FOR SHARE` row locks compatible?

**Answer:** Yes.

### Question 4

Does `FOR UPDATE` conflict with `FOR KEY SHARE` on the same row?

**Answer:** Yes.

### Question 5

Does a session-level advisory lock automatically disappear after COMMIT?

**Answer:** No, it remains until explicitly released or the session ends.

### Question 6

What is SQLSTATE `40P01`?

**Answer:** Deadlock detected.

---

# 🏆 27. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Lock fundamentals | Explain why locks are needed |
| Lock architecture | Identify major PostgreSQL lock categories |
| Table locks | Recognise the eight table-level modes |
| Table compatibility | Read the compatibility matrix |
| Row locks | Explain the four row-level modes |
| Row compatibility | Determine compatible and conflicting modes |
| SELECT FOR UPDATE | Lock selected rows correctly |
| NOWAIT | Demonstrate immediate lock failure |
| SKIP LOCKED | Build a concurrent job-claiming query |
| Advisory locks | Demonstrate application-defined coordination |
| Lightweight locks | Explain their internal purpose |
| Predicate locks | Explain their connection to SERIALIZABLE |
| Lock contention | Identify common causes |
| Deadlocks | Reproduce and investigate a deadlock |
| Diagnostics | Use PostgreSQL lock-monitoring tools |
| Production reasoning | Recommend ways to reduce unnecessary blocking |

**Mastery rule:** You should be able to reproduce a lock wait, identify the blocking transaction and explain why the requested lock mode conflicts with the lock already held. 🧠

---

# 🔗 28. Knowledge Bridge — What Comes Next?

We have now explored how PostgreSQL coordinates access to database resources. 🔐

But an important question remains.

**What happens when PostgreSQL successfully commits a transaction and the computer suddenly loses power?** ⚡

Will the committed data survive?

How does PostgreSQL recover after a crash?

How does it know which database changes must be replayed?

How does it protect committed transactions from being lost?

These questions introduce another critical PostgreSQL subsystem.

## Next Module 15

**PostgreSQL Write-Ahead Logging (WAL), Checkpoints, Crash Recovery and Durability**

We will explore:

1. Why databases need crash recovery.
2. What Write-Ahead Logging means.
3. WAL records.
4. WAL segments.
5. The WAL-before-data rule.
6. Commit records.
7. Checkpoints.
8. Crash recovery.
9. Redo and recovery concepts.
10. `pg_wal` directory.
11. WAL inspection tools.
12. `pg_stat_wal`.
13. Full-page images.
14. WAL retention and disk-space considerations.
15. Practical crash-recovery architecture.

---

# ❤️ Final Thought — Locks Are Traffic Signals for Database Operations

Imagine PostgreSQL as a busy city intersection. 🚦

Thousands of vehicles are moving through it.

Some can pass simultaneously.

Some need to wait.

Some movements conflict.

Some drivers accidentally create a deadlock-like situation.

The traffic-control system must coordinate everyone without bringing the entire city to a standstill.

That is the purpose of locking.

- Table locks coordinate access to relations. 🏢
- Row locks coordinate conflicting row operations. 🔐
- Advisory locks coordinate application-defined resources. 🤝
- Predicate locks help SERIALIZABLE dependency detection. 🧠
- Deadlock detection breaks circular waits. 🚨
- Monitoring tools help engineers investigate blocking. 🔍

**A good database engineer does not try to eliminate every lock; they design transactions so that necessary locks are acquired efficiently, held briefly and released safely.** 🚀
