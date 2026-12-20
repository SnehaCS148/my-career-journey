# MySQL L3 — Module 03
# Transactions, MVCC, Locking, Isolation, Deadlocks and Concurrency Engineering

> 🔬 Tier: A — Deep Database Engineering  
> 🎯 Mastery Level: L3 — Engineer  
> 📚 Module: 03 of 05  
> 🗄️ Database Engine: MySQL with InnoDB  
> 🧠 Mission: Understand, investigate and engineer concurrent database transactions without compromising correctness, consistency or performance.

---

# 1. The Classroom Problem — What Happens When 100 People Use One Database? 🏫

Imagine a university application with the following users:

- 500 students checking their marks.
- 50 teachers updating results.
- 10 administrators modifying student information.
- 20 staff members generating reports.

All of them are accessing the same database.

Now consider this situation.

A student has:

```text
Student ID: 101
Marks: 70
```

Two teachers accidentally try to update the marks at approximately the same time.

Teacher A wants to update marks to 85.

Teacher B wants to update marks to 90.

What should the final result be?

```text
                 DATABASE
                     |
          +----------+----------+
          |                     |
          v                     v
      TEACHER A              TEACHER B
          |                     |
          v                     v
       UPDATE 85             UPDATE 90
          |                     |
          +----------+----------+
                     |
                     v
             SAME DATABASE ROW
```

Possible problems:

- One update overwrites another.
- A transaction reads an inconsistent value.
- A query waits for another transaction.
- Two transactions become deadlocked.
- An application sees an unexpected result.

This is the world of **concurrent database processing**. 🔐

## 1.1 What is concurrency?

Concurrency means multiple operations make progress during overlapping periods.

They may execute simultaneously on different CPU cores, or their operations may be interleaved.

Example:

```text
TIME ─────────────────────────────────>

Transaction A:  READ ─ UPDATE ─ COMMIT
Transaction B:       READ ─ UPDATE ─ COMMIT
Transaction C:  READ ──────────── COMMIT
```

The operations overlap.

The database must coordinate them correctly.

## 1.2 Why is concurrency difficult?

Because operations may:

- Read shared data.
- Modify shared data.
- Depend on previous values.
- Need consistent snapshots.
- Require exclusive access.
- Fail before completing.

The database must manage these situations without unnecessarily stopping every user.

---

# 2. Sequential Execution vs Concurrent Execution 🧩

Let's understand the difference.

## 2.1 Sequential execution

Suppose Transaction A executes completely before Transaction B.

```text
TIME ─────────────────────────────>

Transaction A:
[ START ][ READ ][ UPDATE ][ COMMIT ]

Transaction B:
                              [ START ][ READ ][ UPDATE ][ COMMIT ]
```

This is easier to reason about.

But making every transaction wait for all other transactions would severely limit throughput.

## 2.2 Concurrent execution

```text
TIME ─────────────────────────────>

Transaction A:
[ START ][ READ ][ UPDATE ][ COMMIT ]

Transaction B:
       [ START ][ READ ][ UPDATE ][ COMMIT ]

Transaction C:
             [ START ][ READ ][ COMMIT ]
```

Now multiple transactions overlap.

Concurrency improves resource utilisation and can increase throughput.

However, it introduces coordination requirements.

## 2.3 Concurrency is not the same as parallelism

| Concept | Meaning |
|---|---|
| Concurrency | Multiple operations make progress during overlapping periods |
| Parallelism | Multiple operations execute simultaneously |
| Serial execution | Operations execute one after another |
| Interleaving | Operations are mixed in a particular execution order |

A database can support concurrency even when some operations are not physically executing at the same instant.

---

# 3. Transactions — The Database's Promise of Safe Operations 🔐

A transaction is a logical unit of database work.

Imagine transferring ₹1,000 from account A to account B.

Initial state:

```text
ACCOUNT A = ₹5,000
ACCOUNT B = ₹2,000

TOTAL = ₹7,000
```

Expected state:

```text
ACCOUNT A = ₹4,000
ACCOUNT B = ₹3,000

TOTAL = ₹7,000
```

Two updates must behave as one logical operation.

## 3.1 SQL implementation

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;

COMMIT;
```

If the application discovers an error before committing:

```sql
ROLLBACK;
```

The transaction's changes are rolled back.

## 3.2 Transaction lifecycle

```text
             BEGIN
               |
               v
          EXECUTION
               |
        +------+------+
        |             |
        v             v
      COMMIT       ROLLBACK
        |             |
        v             v
      SUCCESS       ABORT
```

A transaction may also be rolled back because of errors, deadlocks or other failures.

---

# 4. ACID — Four Rules That Make Transactions Trustworthy 🧠

ACID stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Think of ACID as the four safety rules of a database transaction.

## 4.1 Atomicity — All or Nothing

Imagine a money transfer.

```text
DEBIT A: ₹1,000
      |
      v
CREDIT B: ₹1,000
```

What if the debit succeeds but the credit fails?

The transaction must not leave the system in an incomplete transfer state.

Atomicity means the transaction's effects are committed as a unit or rolled back.

## 4.2 Consistency — Preserve Database Rules

Suppose a bank requires:

```text
balance >= 0
```

The database should not allow an invalid transaction to violate this declared constraint.

Example:

```sql
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    balance DECIMAL(12,2) NOT NULL,
    CHECK (balance >= 0)
) ENGINE=InnoDB;
```

A transaction should preserve applicable database constraints and business invariants.

Important:

The database does not automatically understand every business rule.

The application and database schema must implement the intended rules.

## 4.3 Isolation — Protect Concurrent Transactions

Suppose two users access the same account.

The database must manage their interactions so that the results follow the selected isolation semantics.

Isolation does not necessarily mean that every transaction executes completely alone.

It means concurrency is controlled according to the database's isolation model.

## 4.4 Durability — Committed Means Persisted

Once a transaction commits successfully, its changes should survive failures according to the configured durability guarantees.

InnoDB uses redo logging and recovery mechanisms to support this property.

---

# 5. Transaction Anomalies — What Goes Wrong Without Proper Isolation? 🚨

This is one of the most important theoretical and practical parts of this module.

We will understand five major phenomena:

1. Dirty read.
2. Non-repeatable read.
3. Phantom read.
4. Lost update.
5. Write skew.

Some of these are classical database anomalies; their exact possibility depends on the isolation model and locking behaviour.

## 5.1 Dirty Read — Reading Uncommitted Data 🫣

Imagine:

Initial value:

```text
balance = ₹5,000
```

Transaction A:

```sql
START TRANSACTION;

UPDATE accounts
SET balance = 1000
WHERE account_id = 1;
```

Transaction A has not committed.

Transaction B tries to read:

```sql
SELECT balance
FROM accounts
WHERE account_id = 1;
```

If B is permitted to see A's uncommitted change, it reads ₹1,000.

Then A rolls back.

The actual value returns to ₹5,000.

Transaction B read a value that was never committed.

That is a dirty read.

### Visual timeline

```text
TIME ───────────────────────────────>

TRANSACTION A
    UPDATE ₹5,000 → ₹1,000
                |
                | UNCOMMITTED
                |
                v
             ROLLBACK

TRANSACTION B
                READ ₹1,000
                |
                v
             DIRTY READ
```

InnoDB's READ UNCOMMITTED isolation level can permit dirty reads.

Under the stronger common isolation levels, ordinary consistent reads do not expose uncommitted changes from other transactions.

## 5.2 Non-Repeatable Read — Same Query, Different Value 🔄

Initial state:

```text
marks = 70
```

Transaction A:

```sql
START TRANSACTION;

SELECT marks
FROM results
WHERE student_id = 101;
```

It reads:

```text
70
```

Transaction B:

```sql
START TRANSACTION;

UPDATE results
SET marks = 85
WHERE student_id = 101;

COMMIT;
```

Transaction A reads again.

Under an isolation behaviour that permits a fresh snapshot for each read, it may now see:

```text
85
```

Same transaction.

Same row.

Different value.

This is a non-repeatable read.

## 5.3 Phantom Read — New Rows Appear 👻

Imagine Transaction A executes:

```sql
SELECT *
FROM students
WHERE marks >= 80;
```

It gets:

```text
Aarav  85
Riya   90
```

Transaction B inserts:

```sql
INSERT INTO students
VALUES (105, 'Kabir', 88);
```

Transaction B commits.

Transaction A executes the same query again.

It may see Kabir as an additional matching row under isolation behaviour that permits a new snapshot.

That is a phantom phenomenon.

### Visual

```text
FIRST READ

[ Aarav 85 ]
[ Riya  90 ]


SECOND READ

[ Aarav 85 ]
[ Riya  90 ]
[ Kabir 88 ]  ← NEW MATCHING ROW
```

Important:

InnoDB's REPEATABLE READ consistent reads use snapshot visibility, so repeated ordinary consistent reads generally see the same snapshot.

Locking reads and range-locking behaviour have additional rules.

## 5.4 Lost Update — One User's Change Disappears 😭

Initial balance:

```text
balance = ₹5,000
```

Two applications read the same value.

Transaction A reads ₹5,000.

Transaction B reads ₹5,000.

A calculates:

```text
5000 - 1000 = 4000
```

B calculates:

```text
5000 - 500 = 4500
```

A writes ₹4,000.

B later writes ₹4,500.

Final value:

```text
₹4,500
```

But the expected value was:

```text
₹3,500
```

The first update has effectively been lost.

This is a lost-update problem.

### Safer approach: Atomic SQL update

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;
```

For a second withdrawal:

```sql
UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;
```

InnoDB coordinates conflicting modifications using locking.

The arithmetic is performed by the database against the row value during the update.

For a real banking system, you must also enforce sufficient-balance rules and verify affected rows.

## 5.5 Write Skew — A More Subtle Problem 🧠

Imagine a hospital needs at least one doctor on duty.

Two doctors are currently on duty:

```text
Doctor A = ON DUTY
Doctor B = ON DUTY
```

Transaction A checks that Doctor B is on duty and decides Doctor A can go off duty.

Transaction B checks that Doctor A is on duty and decides Doctor B can go off duty.

Both transactions update different rows.

Final state:

```text
Doctor A = OFF DUTY
Doctor B = OFF DUTY
```

The business invariant has been violated.

Neither transaction necessarily overwrote the same row.

This is write skew.

It demonstrates why merely locking individual rows may not always protect a multi-row business invariant.

Possible solutions include:

- Stronger isolation.
- Explicit locking of relevant rows.
- A database-enforced constraint where possible.
- A serialisation strategy.
- Redesigning the transaction protocol.

---

# 6. Isolation Levels — How Much Independence Should Transactions Have? 🚦

Isolation levels define how concurrent transactions observe and interact with each other's work.

The four standard SQL isolation levels are:

1. READ UNCOMMITTED.
2. READ COMMITTED.
3. REPEATABLE READ.
4. SERIALIZABLE.

## 6.1 Comparison table

| Isolation level | Dirty reads | Non-repeatable reads | Phantom phenomena |
|---|---|---|---|
| READ UNCOMMITTED | Possible | Possible | Possible |
| READ COMMITTED | Prevented | Possible | Possible |
| REPEATABLE READ | Prevented | Prevented for repeated ordinary snapshot reads | Depends on the formal model and operation type |
| SERIALIZABLE | Prevented | Prevented | Prevented through serialisable execution behaviour |

This is the classical SQL isolation-level comparison.

Do not assume every DBMS implements each level with identical internal mechanisms.

## 6.2 READ UNCOMMITTED

This is the weakest standard isolation level.

It may permit dirty reads.

Use it only when its semantics are genuinely acceptable.

## 6.3 READ COMMITTED

A transaction's ordinary consistent reads generally receive a fresh read view for each statement.

Therefore, later reads may observe newly committed changes.

InnoDB uses row-level locking for modifications and appropriate locking reads.

## 6.4 REPEATABLE READ

This is commonly the default InnoDB isolation level.

Ordinary consistent reads within a transaction generally reuse the same read view once established.

This provides repeatable snapshot-style visibility.

However, locking reads and writes have different locking behaviour.

## 6.5 SERIALIZABLE

This provides the strongest standard isolation semantics.

Concurrent transactions behave as though they executed in a serial order.

The database may use stronger locking behaviour to enforce these semantics.

This can reduce concurrency and increase blocking.

---

# 7. Set the Isolation Level in MySQL ⚙️

Check the current setting:

```sql
SELECT @@transaction_isolation;
```

Set isolation for the current session:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

Or:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
```

Set a global default:

```sql
SET GLOBAL TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

Global changes generally affect new sessions rather than retroactively changing already established session settings.

Persistence across restart depends on configuration.

For production systems, document the intended isolation level and verify the actual value in application connections.

---

# 8. MVCC — Multiple Versions of the Same Row 👀

MVCC stands for Multi-Version Concurrency Control.

It allows database transactions to work with appropriate versions of data.

Let's build the concept from zero.

## 8.1 The library analogy

Imagine a textbook is updated.

Old edition:

```text
Marks = 70
```

New edition:

```text
Marks = 85
```

A student who started reading the old edition may continue using that edition.

A new student may receive the new edition.

The library can keep both editions temporarily.

MVCC works with a similar idea of multiple row versions.

## 8.2 InnoDB version management

InnoDB uses transaction information and undo records to support version visibility.

Simplified example:

```text
ROW VERSION 1
Marks = 70
     |
     v
UPDATE
     |
     v
ROW VERSION 2
Marks = 85
```

Undo information helps reconstruct an older version when required.

## 8.3 Important internal components

| Component | Purpose |
|---|---|
| Transaction ID | Identifies a transaction |
| Read view | Determines version visibility |
| Undo record | Helps reconstruct older row versions |
| DB_TRX_ID | Internal transaction-related record metadata |
| DB_ROLL_PTR | Internal pointer to undo information |

These are internal implementation concepts.

They are not ordinary SQL columns.

---

# 9. Consistent Reads — How Does MySQL Decide What You See? 🧠

A consistent read is a nonlocking read that uses MVCC visibility rules.

Example:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

Under the appropriate transaction context, InnoDB determines which committed row version is visible to the current read view.

## 9.1 Snapshot example

Initial:

```text
marks = 70
```

Transaction A starts.

Transaction A performs a consistent read and establishes a read view.

Transaction B updates:

```text
marks = 85
```

Transaction B commits.

Transaction A reads again.

Under REPEATABLE READ, the ordinary consistent read generally continues seeing the earlier snapshot.

Under READ COMMITTED, a later consistent read generally obtains a fresh read view and can see 85.

## 9.2 Why does this matter?

It allows readers to observe stable snapshots without requiring every ordinary read to lock all the rows it accesses.

This can improve concurrency.

But older versions must remain available while active read views may still need them.

---

# 10. Locking — When Does MySQL Need to Block Access? 🔒

MVCC is powerful, but it does not eliminate locking.

When transactions modify the same records, or request locking reads, InnoDB uses locks to coordinate access.

## 10.1 What is a lock?

A lock is a coordination mechanism that restricts conflicting operations.

Imagine two people trying to edit the same document.

You may allow both to read it.

But if both attempt incompatible modifications, the system needs coordination.

## 10.2 Shared lock

A shared lock generally permits compatible shared access but prevents conflicting exclusive modifications.

## 10.3 Exclusive lock

An exclusive lock prevents conflicting access while a transaction holds it.

Conceptual comparison:

| Lock | General purpose |
|---|---|
| Shared (S) | Compatible read locking |
| Exclusive (X) | Exclusive modification coordination |

InnoDB has more detailed lock compatibility rules.

Do not treat every ordinary SELECT as acquiring a shared record lock.

Ordinary consistent reads generally use MVCC rather than record-level locking.

---

# 11. Locking Reads — SELECT FOR UPDATE and FOR SHARE 🔐

Two important SQL patterns:

```sql
SELECT *
FROM accounts
WHERE account_id = 1
FOR UPDATE;
```

This requests an exclusive locking read for the qualifying records.

Another:

```sql
SELECT *
FROM accounts
WHERE account_id = 1
FOR SHARE;
```

This requests shared locking behaviour.

These statements are useful when an application must read data and then perform a coordinated modification.

## 11.1 Example — Safe withdrawal

```sql
START TRANSACTION;

SELECT balance
FROM accounts
WHERE account_id = 1
FOR UPDATE;
```

The application verifies that sufficient balance exists.

Then:

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

COMMIT;
```

The locking read helps prevent another transaction from modifying the same account row in a conflicting way before the transaction completes.

The application must still handle errors and verify the business rules.

## 11.2 Alternative — Conditional atomic update

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1
AND balance >= 1000;
```

Then inspect the affected-row count.

If one row was updated, the withdrawal succeeded.

If zero rows were updated, the account did not satisfy the condition or did not exist.

This can be simpler and more efficient for some business operations.

---

# 12. Record Locks — Protecting Individual Index Records 📌

A record lock protects an index record.

InnoDB's record locking is closely tied to index records.

Example:

```sql
START TRANSACTION;

SELECT *
FROM students
WHERE student_id = 101
FOR UPDATE;
```

Because `student_id` is a primary key, the lookup targets a specific clustered-index record.

The transaction can acquire an exclusive lock on the relevant record.

## Why indexes matter to locking

The index access path determines which records and ranges the engine examines.

A poorly chosen access path may cause a locking operation to affect a larger set of records than expected.

This is one reason query plans matter even when investigating concurrency.

---

# 13. Gap Locks — Protecting the Space Between Records 🕳️

A gap lock protects a gap between index records.

It does not simply lock one existing row.

Imagine an ordered index:

```text
10       20       30       40       50
 |        |        |        |        |
 +--------+--------+--------+--------+
```

A gap between 20 and 30 may be protected.

This can prevent certain insertions into that range.

## 13.1 Why do gap locks exist?

They help prevent phantom-producing insertions in relevant locking operations under InnoDB's locking rules.

They are particularly relevant to range-based locking reads and other operations.

## 13.2 Example

```sql
START TRANSACTION;

SELECT *
FROM students
WHERE student_id BETWEEN 100 AND 200
FOR UPDATE;
```

Depending on the index and execution plan, InnoDB may acquire next-key locks covering relevant records and gaps.

The exact locks depend on the access path, isolation level and statement.

Do not assume that the SQL range maps to one simple lock.

---

# 14. Next-Key Locks — Record Lock + Gap Lock 🧩

A next-key lock combines:

- A record lock.
- A gap lock preceding that record in index order.

Conceptually:

```text
INDEX

10 -------- 20 -------- 30 -------- 40

              [ RECORD 30 ]
              [ GAP 20-30 ]

        NEXT-KEY LOCK
```

Next-key locking helps prevent certain phantom insertions in relevant locking operations.

InnoDB commonly uses next-key locking for range-based locking operations under REPEATABLE READ.

However, exact behaviour varies by access path and other conditions.

A unique-index equality lookup for an existing unique record can often use a record lock without requiring a preceding gap lock.

---

# 15. Insert Intention Locks — Preparing to Insert a Record ➕

InnoDB uses insert intention locks as part of its insert coordination.

Imagine multiple transactions inserting into the same index gap.

They may be able to proceed without conflicting if their intended insertion positions do not conflict with other locking conditions.

Conceptual example:

```text
INDEX GAP

10 ------------------------- 20

       ↑              ↑
   INSERT A        INSERT B
```

Insert intention locks communicate intended insert positions within gaps.

They do not mean every insert is automatically conflict-free.

Other gap and record locks can still cause waiting.

---

# 16. Intention Locks — Table-Level Coordination 🏢

InnoDB uses intention locks to indicate that a transaction intends to acquire row-level locks within a table.

Two common types:

- IS — Intention Shared.
- IX — Intention Exclusive.

Why are these needed?

Imagine a building containing thousands of rooms.

A person wants to lock one room.

The building-management system needs to know that a lower-level lock exists or is intended.

Intention locks help coordinate table-level and row-level locking operations.

They do not mean the entire table is exclusively locked.

---

# 17. Lock Compatibility — Can Two Transactions Hold Locks Together? ⚖️

A simplified compatibility view:

| Existing lock | Requested S | Requested X |
|---|---:|---:|
| S | Compatible | Conflict |
| X | Conflict | Conflict |

This table describes the basic record-lock compatibility idea.

Real InnoDB lock interactions also include:

- Gap locks.
- Next-key locks.
- Insert intention locks.
- Intention table locks.
- Metadata locks.

Therefore, use this as a conceptual starting point rather than a complete lock-compatibility specification.

---

# 18. Deadlocks — When Two Transactions Trap Each Other 😵

This is a classic database engineering problem.

Imagine two people.

Person A holds a key to Room 1 and wants Room 2.

Person B holds a key to Room 2 and wants Room 1.

Neither can continue.

This is a deadlock.

## 18.1 Database example

Initial tables:

```sql
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    balance DECIMAL(12,2)
) ENGINE=InnoDB;
```

Insert:

```sql
INSERT INTO accounts VALUES
(1, 5000),
(2, 3000);
```

Open two sessions.

### Session A

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;
```

Session A locks account 1.

### Session B

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 2;
```

Session B locks account 2.

Now Session A requests account 2:

```sql
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 2;
```

It waits for Session B.

Session B requests account 1:

```sql
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 1;
```

It waits for Session A.

Now:

```text
          SESSION A
              |
              v
        HOLDS LOCK 1
              |
              v
       WAITS FOR LOCK 2
              |
              v
              |
              |
              ^
              |
       WAITS FOR LOCK 1
              ^
              |
        HOLDS LOCK 2
              |
              v
          SESSION B
```

Neither transaction can progress.

A deadlock exists.

## 18.2 How does InnoDB handle it?

InnoDB detects deadlocks and selects a transaction as the victim.

It rolls back the victim transaction so the other transaction can proceed.

The victim selection considers factors such as transaction size and rollback cost.

Do not assume that the same transaction will always be chosen.

## 18.3 Deadlock error

Applications should be prepared to receive:

```text
ERROR 1213 (40001): Deadlock found when trying to get lock
```

The application should handle this appropriately.

A common approach is to retry the complete transaction with bounded retries and a short backoff.

---

# 19. Deadlock Prevention — How Do Engineers Reduce Deadlocks? 🛡️

Deadlocks cannot always be eliminated, but good design reduces their frequency.

## Strategy 1 — Consistent lock ordering

Always update account IDs in ascending order.

Instead of:

```text
Transaction A: 1 → 2
Transaction B: 2 → 1
```

Prefer:

```text
Transaction A: 1 → 2
Transaction B: 1 → 2
```

Both transactions request locks in the same order.

This reduces circular-wait opportunities.

## Strategy 2 — Keep transactions short

Avoid holding locks while:

- Calling external APIs.
- Waiting for user input.
- Sending emails.
- Performing slow file operations.

## Strategy 3 — Use appropriate indexes

Poor index access paths can increase the number of records or ranges examined and locked.

## Strategy 4 — Avoid unnecessary updates

Do not update records when no actual change is needed.

## Strategy 5 — Handle retries

A transaction victim must be able to retry safely when appropriate.

## Strategy 6 — Monitor deadlocks

Use database diagnostics rather than guessing.

---

# 20. Deadlock Detection and Diagnostics 🔍

Inspect the latest detected deadlock:

```sql
SHOW ENGINE INNODB STATUS;
```

Look for:

```text
LATEST DETECTED DEADLOCK
```

The output can include:

- Transactions involved.
- SQL statements.
- Locks held.
- Locks requested.
- The transaction selected for rollback.

The output is diagnostic evidence, not a complete history of every deadlock.

For additional monitoring, inspect Performance Schema and relevant InnoDB status metrics.

Example:

```sql
SHOW GLOBAL STATUS LIKE 'Innodb_deadlocks';
```

Availability and interpretation should be checked for the server version.

---

# 21. Lock Waits — A Query That Is Waiting Is Not Necessarily Broken ⏳

Imagine:

Transaction A holds a lock.

Transaction B requests a conflicting lock.

Transaction B waits.

This is a lock wait.

It is not automatically a deadlock.

## Difference

| Lock wait | Deadlock |
|---|---|
| One transaction waits for another | Transactions form a circular dependency |
| The holder may eventually commit | Neither transaction can proceed without intervention |
| May resolve naturally | Requires deadlock resolution |
| Can cause latency | Usually causes one transaction to be rolled back |

## 21.1 Investigate active transactions

```sql
SELECT
    trx_id,
    trx_state,
    trx_started,
    trx_wait_started,
    trx_rows_locked,
    trx_rows_modified,
    trx_query

FROM information_schema.innodb_trx;
```

## 21.2 Investigate lock records

```sql
SELECT *
FROM performance_schema.data_locks;
```

## 21.3 Investigate waiting relationships

```sql
SELECT *
FROM performance_schema.data_lock_waits;
```

These views require appropriate permissions and depend on the MySQL version.

---

# 22. Lock Wait Timeout — What If a Transaction Waits Too Long? ⏰

InnoDB provides a lock-wait timeout mechanism.

Inspect:

```sql
SHOW VARIABLES LIKE 'innodb_lock_wait_timeout';
```

If a statement waits beyond the configured timeout, it can fail with a lock-wait timeout error.

A typical error is:

```text
ERROR 1205 (HY000): Lock wait timeout exceeded
```

Important distinction:

A lock-wait timeout does not have the same automatic transaction-wide rollback behaviour as a detected deadlock.

Depending on configuration and statement context, the failed statement may be rolled back while the surrounding transaction remains active.

Applications must handle the transaction state carefully.

Do not assume that receiving error 1205 means the entire transaction has automatically been rolled back.

---

# 23. Metadata Locks — Why Can ALTER TABLE Wait? 🏗️

So far, we have discussed InnoDB data locks.

But MySQL also uses metadata locks.

Metadata locks protect database object definitions and coordinate statements that use or modify those objects.

Example:

Session A:

```sql
START TRANSACTION;

SELECT *
FROM students;
```

Session A keeps its transaction open.

Session B:

```sql
ALTER TABLE students
ADD COLUMN phone VARCHAR(20);
```

Depending on the operation and metadata-lock requirements, Session B may need to wait for Session A's transaction to release its metadata lock.

This is one reason long-running transactions can delay schema changes.

Metadata locks are distinct from InnoDB record and gap locks.

---

# 24. Isolation and Locking Are Not the Same Thing 🧠

This distinction is extremely important.

Isolation describes the transaction visibility and concurrency guarantees.

Locking is one mechanism used to coordinate conflicting operations.

MVCC is another important mechanism.

```text
           TRANSACTION ISOLATION
                    |
          +---------+---------+
          |                   |
          v                   v
         MVCC               LOCKING
          |                   |
          v                   v
     ROW VERSIONS        CONFLICT CONTROL
          |                   |
          +---------+---------+
                    |
                    v
           CONCURRENCY CONTROL
```

An ordinary consistent SELECT can use MVCC without acquiring the same record locks as a locking read.

An UPDATE needs locking to coordinate conflicting modifications.

A locking SELECT explicitly requests locking behaviour.

---

# 25. Transaction Duration — Why Long Transactions Are Dangerous 🐢

Imagine a transaction starts at 10 AM and remains open until 2 PM.

During those four hours:

- Other transactions modify records.
- New row versions are created.
- Undo history accumulates.
- Older versions may remain necessary.
- Locks may remain held.

Long transactions can cause:

- Delayed purge.
- Increased undo-history retention.
- Lock contention.
- Metadata-lock delays.
- Higher operational complexity.

## Practical rule

Keep transactions as short as the business operation permits.

Avoid placing external network calls inside database transactions unless there is a carefully designed reason.

---

# 26. Savepoints — Can You Roll Back Only Part of a Transaction? ↩️

Sometimes you want partial rollback.

MySQL supports savepoints.

Example:

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

SAVEPOINT after_debit;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;
```

Suppose the second operation must be reversed.

```sql
ROLLBACK TO SAVEPOINT after_debit;
```

The transaction can continue.

Finally:

```sql
COMMIT;
```

Savepoints do not create independently committed nested transactions.

They provide rollback points inside a transaction.

---

# 27. Isolation Engineering — Choosing the Right Level 🎯

The strongest isolation level is not automatically the best choice for every application.

Consider:

| Workload | Important considerations |
|---|---|
| Read-heavy reporting | Snapshot consistency and workload impact |
| Banking operations | Strong business invariants and safe concurrent updates |
| Inventory management | Preventing overselling and lost updates |
| Social media feed | High concurrency and acceptable read freshness |
| Academic result publication | Correctness and consistency of related records |
| Reservation systems | Preventing duplicate bookings |

The correct design depends on business requirements.

## Example — Inventory reservation

Suppose inventory is:

```text
available_stock = 5
```

Two users attempt to reserve four units each.

A naive application reads stock, checks availability and then updates.

Both applications may observe five before either update completes.

A safer conditional update:

```sql
UPDATE inventory
SET available_stock = available_stock - 4
WHERE product_id = 101
AND available_stock >= 4;
```

Check affected rows.

Only one reservation can successfully satisfy the condition if only five units are available.

This is an example of using an atomic database operation to enforce a business rule.

---

# 28. Concurrency Engineering Patterns 🏗️

Let's explore useful application-level strategies.

## 28.1 Optimistic concurrency control

Assume conflicts are relatively uncommon.

Read a record and its version:

```text
product_id = 101
quantity = 20
version = 7
```

Update conditionally:

```sql
UPDATE products
SET quantity = 19,
    version = version + 1
WHERE product_id = 101
AND version = 7;
```

If the affected-row count is zero, the record changed after it was read.

The application can reload and retry or report a conflict.

## 28.2 Pessimistic concurrency control

Acquire locks before performing a coordinated modification.

Example:

```sql
START TRANSACTION;

SELECT quantity
FROM products
WHERE product_id = 101
FOR UPDATE;

UPDATE products
SET quantity = quantity - 1
WHERE product_id = 101;

COMMIT;
```

The transaction explicitly coordinates access using a locking read.

## 28.3 Which is better?

Neither is universally superior.

| Optimistic | Pessimistic |
|---|---|
| Detects conflicts at update time | Coordinates access using locks |
| Can work well with infrequent conflicts | Useful when conflicting changes must be coordinated |
| May require retries | May increase lock waits |
| Often simpler for low-contention workflows | Can be appropriate for critical multi-step updates |

---

# 29. Retry Engineering — What Should an Application Do After a Deadlock? 🔁

A deadlock is a normal possibility in concurrent transactional systems.

An application should not simply crash and abandon the user.

A robust strategy:

```text
START TRANSACTION
       |
       v
EXECUTE OPERATIONS
       |
       v
COMMIT?
       |
  +----+----+
  |         |
 YES        NO
  |         |
  v         v
SUCCESS   CLASSIFY ERROR
              |
              v
       RETRYABLE ERROR?
          /       \
        YES        NO
         |          |
         v          v
      BACKOFF     RETURN ERROR
         |
         v
       RETRY
```

Important engineering rules:

- Retry the entire transaction after a deadlock.
- Use bounded retry attempts.
- Use exponential or jittered backoff where appropriate.
- Ensure the operation is safe to retry.
- Do not retry every SQL error.
- Log retry events.
- Avoid infinite retry loops.

A retry-safe transaction must not accidentally perform external side effects twice.

---

# 30. Transactional Outbox — Handling Database Changes and Events 📬

Imagine a user purchases a course.

You need to:

1. Save the order in MySQL.
2. Publish an event to a message broker.

What if the database commit succeeds but message publishing fails?

Now the order exists, but other systems never receive the event.

This is a distributed consistency problem.

The transactional outbox pattern helps.

## 30.1 Basic architecture

```text
          APPLICATION
               |
               v
       MYSQL TRANSACTION
               |
        +------+------+
        |             |
        v             v
      ORDER         OUTBOX
      RECORD        EVENT
        |             |
        +------+------+
               |
               v
             COMMIT
               |
               v
        OUTBOX PUBLISHER
               |
               v
        MESSAGE BROKER
```

The order and outbox event are committed in the same database transaction.

A separate publisher sends pending events.

This does not automatically provide exactly-once delivery.

Consumers must be designed to handle duplicate delivery, commonly using idempotency.

This pattern is valuable in systems such as DHritii where database changes may trigger background processing.

---

# 31. Laboratory 01 — Dirty Read Demonstration 🧪

Use two independent MySQL sessions.

Prepare:

```sql
CREATE DATABASE concurrency_lab;

USE concurrency_lab;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    balance DECIMAL(12,2)
) ENGINE=InnoDB;

INSERT INTO accounts
VALUES (1, 5000);
```

### Session A

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

START TRANSACTION;

UPDATE accounts
SET balance = 1000
WHERE account_id = 1;
```

Do not commit.

### Session B

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;

START TRANSACTION;

SELECT *
FROM accounts
WHERE account_id = 1;
```

Observe whether Session B can see the uncommitted value.

### Session A

```sql
ROLLBACK;
```

### Session B

```sql
SELECT *
FROM accounts
WHERE account_id = 1;

COMMIT;
```

Record the results.

Then repeat using READ COMMITTED.

Explain the difference.

---

# 32. Laboratory 02 — Non-Repeatable Read Demonstration 🔄

### Session A

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT balance
FROM accounts
WHERE account_id = 1;
```

### Session B

```sql
START TRANSACTION;

UPDATE accounts
SET balance = 4500
WHERE account_id = 1;

COMMIT;
```

### Session A

```sql
SELECT balance
FROM accounts
WHERE account_id = 1;
```

Observe whether the second read returns a new value.

Repeat using REPEATABLE READ.

Remember that the first consistent read establishes the relevant snapshot behaviour.

---

# 33. Laboratory 03 — Lost Update Prevention 🛡️

Initialise:

```sql
UPDATE accounts
SET balance = 5000
WHERE account_id = 1;
```

Open two sessions.

Simulate an application that reads the balance and calculates a new value outside the database.

Observe how stale application-side calculations can overwrite another update.

Then implement the atomic approach:

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;
```

In the second session:

```sql
UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;
```

Compare the result.

Explain why performing arithmetic directly in the SQL update is safer than blindly writing a previously read value.

---

# 34. Laboratory 04 — Deadlock Reproduction 😵

Create:

```sql
CREATE TABLE deadlock_lab (
    id INT PRIMARY KEY,
    value INT
) ENGINE=InnoDB;

INSERT INTO deadlock_lab
VALUES (1, 100), (2, 200);
```

### Session A

```sql
START TRANSACTION;

UPDATE deadlock_lab
SET value = value + 10
WHERE id = 1;
```

### Session B

```sql
START TRANSACTION;

UPDATE deadlock_lab
SET value = value + 10
WHERE id = 2;
```

### Session A

```sql
UPDATE deadlock_lab
SET value = value + 10
WHERE id = 2;
```

Session A waits.

### Session B

```sql
UPDATE deadlock_lab
SET value = value + 10
WHERE id = 1;
```

A deadlock may now be detected.

Inspect:

```sql
SHOW ENGINE INNODB STATUS;
```

Document:

- Transaction A's held lock.
- Transaction A's requested lock.
- Transaction B's held lock.
- Transaction B's requested lock.
- Victim transaction.
- Error received.

Because deadlock timing depends on scheduling, coordinate the two sessions carefully.

---

# 35. Laboratory 05 — Metadata Lock Investigation 🏗️

Open Session A:

```sql
START TRANSACTION;

SELECT *
FROM deadlock_lab;
```

Leave the transaction open.

Open Session B:

```sql
ALTER TABLE deadlock_lab
ADD COLUMN description VARCHAR(100);
```

Observe whether the schema change waits.

Inspect metadata-lock information through Performance Schema where the required instruments and privileges are available.

Then:

```sql
COMMIT;
```

in Session A.

Observe what happens to the waiting DDL statement.

---

# 36. Industry Incident Simulation — The Inventory Disaster 📦

Imagine DHritii launches a paid course.

Only 10 seats are available.

Twenty users try to purchase the course simultaneously.

A naive application does this:

```text
1. Read available seats.
2. Check whether seats > 0.
3. Reduce seats.
4. Confirm booking.
```

Two users may both read the same available-seat count.

The system can oversell seats if the workflow is not properly coordinated.

## Engineering redesign

Use a conditional update:

```sql
UPDATE courses
SET available_seats = available_seats - 1
WHERE course_id = 501
AND available_seats > 0;
```

Check affected rows.

- One affected row: reservation can proceed.
- Zero affected rows: no seat was available or the course did not exist.

Then create the booking in the same transaction:

```sql
START TRANSACTION;

UPDATE courses
SET available_seats = available_seats - 1
WHERE course_id = 501
AND available_seats > 0;
```

The application checks whether one row was affected.

If yes:

```sql
INSERT INTO bookings (
    booking_id,
    course_id,
    student_id
)
VALUES (
    1001,
    501,
    101
);
```

Then:

```sql
COMMIT;
```

If the update affected zero rows:

```sql
ROLLBACK;
```

The application reports that no seats are available.

## What did we achieve?

- Avoided an unsafe read-then-write sequence.
- Used an atomic conditional update.
- Kept inventory and booking changes in one transaction.
- Used affected-row count as an explicit success condition.

Production systems must also enforce booking uniqueness and idempotency to handle repeated requests safely.

---

# 37. Transaction Engineering Checklist 🧠

Before implementing a transactional workflow, ask:

1. What is the business invariant?
2. Which records can change concurrently?
3. What isolation level is appropriate?
4. Can an atomic SQL operation simplify the workflow?
5. Do we need a locking read?
6. Which indexes support the locking access path?
7. How long will the transaction remain open?
8. What happens if the transaction is deadlocked?
9. Can the transaction be safely retried?
10. Are external side effects handled correctly?
11. What is the rollback behaviour?
12. How will the system be monitored?

These questions are useful in real backend engineering.

---

# 38. Common Misconceptions — Let's Clear the Confusion 😈

| Misconception | Correct understanding |
|---|---|
| MVCC means no locks exist | InnoDB still uses locks for modifications and locking reads |
| Every SELECT locks rows | Ordinary consistent reads generally use MVCC |
| REPEATABLE READ means no transaction can wait | Locking operations can still wait |
| A deadlock means MySQL is broken | Deadlocks are possible in valid concurrent workloads |
| Deadlock and lock timeout are identical | They are different failure conditions |
| COMMIT means all data pages are immediately flushed | Redo logging supports durability while data pages may be flushed later |
| A larger isolation level is always better | Isolation must match application requirements |
| Indexes eliminate all concurrency problems | Indexes affect access paths but do not replace transaction design |
| Retry every failed query | Retry only suitable errors and operations |
| A transaction should include external API calls | Usually keep external work outside database transactions unless carefully designed |
| Two transactions modifying different rows cannot conflict | They can still violate multi-row business invariants |
| A successful SQL statement means the entire business operation succeeded | Business workflows may involve additional validation and side effects |

---

# 39. AKTU and GATE Practice Questions 🎓

## Question 1

Define a transaction and explain ACID properties.

## Question 2

Differentiate between concurrency and parallelism.

## Question 3

Explain dirty read, non-repeatable read and phantom read with examples.

## Question 4

Explain the four standard isolation levels.

## Question 5

What is MVCC? Explain its role in InnoDB.

## Question 6

Differentiate between undo and redo logs.

## Question 7

Explain shared and exclusive locks.

## Question 8

What are record locks and gap locks?

## Question 9

Explain next-key locking.

## Question 10

What is a deadlock? Explain its necessary conditions.

## Question 11

Explain deadlock prevention techniques.

## Question 12

Differentiate between optimistic and pessimistic concurrency control.

## Question 13

Explain the lost-update problem and its prevention.

## Question 14

What is write skew?

## Question 15

Explain the transactional outbox pattern.

---

# 40. Advanced Engineering Challenges 🧩

These exercises test whether you can reason beyond memorised definitions.

## Challenge A — Banking system

Two transactions transfer money between accounts A and B in opposite directions.

Design a consistent lock-ordering strategy.

Explain how it reduces deadlocks.

## Challenge B — Inventory system

An item has 100 units.

Fifty users simultaneously attempt to purchase three units each.

Design a safe SQL-based inventory reservation mechanism.

Explain how you would handle insufficient stock.

## Challenge C — Long-running reporting transaction

A reporting transaction remains open for three hours.

Other transactions continuously update the same tables.

Explain how this can affect undo retention and purge.

Propose a safer reporting architecture.

## Challenge D — Write skew

Two doctors are on duty.

Each transaction checks that another doctor is on duty before updating its own row to OFF DUTY.

Explain why row-level locking on only the modified rows may not protect the invariant.

Propose two solutions.

## Challenge E — Distributed event publishing

An order commits successfully in MySQL, but message publishing fails.

Design a transactional outbox solution.

Explain how the consumer handles duplicate events.

---

# 41. DHritii Mini-Project — Transaction Reliability Laboratory 🚀

Build a small transaction-focused backend module.

## Project: DHritii Transaction Reliability Engine

### Core features

1. Account management.
2. Course-seat reservation.
3. Concurrent booking simulation.
4. Transaction retry mechanism.
5. Deadlock diagnostics.
6. Optimistic concurrency control.
7. Transactional outbox.

### Suggested architecture

```text
           REACT CLIENT
                |
                v
           FASTAPI BACKEND
                |
                v
        TRANSACTION SERVICE
                |
        +-------+-------+
        |               |
        v               v
     MYSQL DB       OUTBOX TABLE
        |               |
        v               v
   INNODB ENGINE    EVENT PUBLISHER
        |               |
        +-------+-------+
                |
                v
        RELIABILITY REPORT
```

### Evidence to collect

- Successful transaction count.
- Failed transaction count.
- Deadlock count.
- Retry count.
- Lock-wait observations.
- Booking consistency.
- Duplicate request handling.

Do not invent performance numbers.

Record measurements from actual tests.

---

# 42. Mastery Checklist — Are You Ready for Module 04? 🏆

## Transactions

- [ ] Explain transaction lifecycle.
- [ ] Explain ACID.
- [ ] Use START TRANSACTION.
- [ ] Use COMMIT.
- [ ] Use ROLLBACK.
- [ ] Use SAVEPOINT.

## Isolation

- [ ] Explain all four isolation levels.
- [ ] Explain dirty reads.
- [ ] Explain non-repeatable reads.
- [ ] Explain phantom phenomena.
- [ ] Explain lost updates.
- [ ] Explain write skew.
- [ ] Understand MVCC.
- [ ] Understand read views.

## Locking

- [ ] Explain shared locks.
- [ ] Explain exclusive locks.
- [ ] Explain record locks.
- [ ] Explain gap locks.
- [ ] Explain next-key locks.
- [ ] Understand insert intention locks.
- [ ] Understand intention table locks.
- [ ] Understand metadata locks.

## Deadlocks

- [ ] Reproduce a deadlock.
- [ ] Inspect InnoDB deadlock diagnostics.
- [ ] Explain lock ordering.
- [ ] Explain bounded retry mechanisms.
- [ ] Differentiate deadlocks from lock timeouts.

## Application engineering

- [ ] Implement an atomic inventory update.
- [ ] Implement optimistic concurrency.
- [ ] Implement pessimistic concurrency.
- [ ] Understand transaction duration.
- [ ] Design retry-safe operations.
- [ ] Understand transactional outbox.

## Practical evidence

- [ ] Complete the five laboratories.
- [ ] Document actual results.
- [ ] Complete the inventory incident simulation.
- [ ] Build the Transaction Reliability Engine prototype.

---

# 43. Knowledge Bridge — Module 04 Is Next 🌉

We now understand how MySQL coordinates concurrent transactions.

But production databases do not always fail in predictable ways.

Imagine:

- The server suddenly stops responding.
- A query takes several minutes unexpectedly.
- Disk usage increases rapidly.
- A transaction blocks dozens of requests.
- Replication falls behind.
- Connections become exhausted.
- A schema migration gets stuck.

An engineer must investigate the incident, identify the actual root cause and restore reliable operation.

That is our next challenge.

## Next module

**MySQL L3 — Module 04: Database Debugging, Failure Investigation, Root-Cause Analysis and Recovery Diagnostics.**

We will learn:

- Structured troubleshooting.
- Error-log investigation.
- InnoDB diagnostic interpretation.
- Connection and resource failures.
- Lock and transaction incidents.
- Storage and I/O investigation.
- Recovery diagnostics.
- Root-cause analysis.
- Incident documentation.

---

# 44. Final Engineering Thought 💡

A database engineer is not judged only by how quickly they write SQL.

They must understand what happens when hundreds of users modify shared data at the same time.

They must protect business invariants.

They must investigate locks.

They must design retry-safe transactions.

They must understand when MVCC is sufficient and when explicit coordination is required.

And most importantly:

**They must make concurrent systems reliable without unnecessarily sacrificing performance.** 🔐

**MySQL L3 — Module 03: Learning material complete.** 🏁

Practical mastery remains to be demonstrated through the laboratories, concurrency experiments and engineering evidence described in this module.
