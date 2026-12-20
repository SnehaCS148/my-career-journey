# PostgreSQL L1 — Module 13: Transaction Isolation, Concurrency Anomalies and Concurrency-Control Engineering 🔐

> **Tier:** A — Deep Engineering  
> **Mastery level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous module:** Module 12 — Transaction Schedules, Serializability, Precedence Graphs and Recoverability  
> **Next module:** Module 14 — PostgreSQL Locking Architecture, Lock Modes, Deadlocks and Concurrency Diagnostics

---

# 🎯 1. Learning Mission — What Happens When Everyone Uses the Same Data?

Imagine you are developing a banking application. 🏦

Thousands of customers are transferring money, checking balances and making payments simultaneously.

Now imagine two transactions interacting with the same account.

- Transaction A reads a balance of ₹10,000. 👀
- Transaction B withdraws ₹3,000. 💸
- Transaction B commits the change. ✅
- Transaction A continues using the old balance. 😵

Is Transaction A working with the latest information?

Not necessarily.

Now imagine something more dangerous:

Two doctors are working in a hospital scheduling system.

The hospital requires at least one doctor to remain on duty.

Two doctors independently check the schedule, see that another doctor is available and both decide to go off duty.

The result?

Nobody remains on duty. 🚨

Each transaction may have followed the rule based on the information it initially observed, yet their combined result violates the business rule.

These are examples of **concurrency anomalies**.

A concurrency anomaly is an undesirable result caused by the interaction or ordering of concurrent transactions.

## 1.1 Your Learning Targets

By the end of this module, you should understand:

1. What transaction isolation actually protects.
2. What a concurrency anomaly is.
3. Dirty reads and why PostgreSQL prevents them.
4. Non-repeatable reads.
5. Phantom reads.
6. Lost updates.
7. Read skew.
8. Write skew.
9. Snapshot isolation.
10. The differences between PostgreSQL isolation levels.
11. How PostgreSQL implements Serializable Snapshot Isolation (SSI).
12. Why SERIALIZABLE transactions can fail.
13. How applications should retry failed transactions.
14. How to investigate concurrency-related problems.
15. How to choose an appropriate isolation strategy for a business workflow.

Our objective is to move from memorising isolation-level definitions to understanding the actual behaviour of concurrent database operations. 🧠

---

# 🌉 2. Knowledge Bridge — Connecting Modules 10, 11 and 12

Let's connect our previous learning. 🔗

| Module | Concept | Connection to Module 13 |
|---|---|---|
| Module 10 | ACID and transactions | Isolation is our main focus |
| Module 11 | MVCC and locks | These mechanisms control concurrent access |
| Module 12 | Schedules and serializability | We use schedule theory to reason about correctness |
| Module 13 | Concurrency anomalies | We investigate failures and their prevention |

Remember three important ideas:

- **MVCC** helps PostgreSQL maintain and expose appropriate row versions. 🧬
- **Locks** coordinate conflicting operations. 🔒
- **Isolation levels** determine the guarantees provided for concurrent transaction execution. 🛡️

These mechanisms work together.

---

# 🧩 3. What Is a Concurrency Anomaly?

Let's begin with a simple example.

Suppose a database contains:

```text
ACCOUNT 101

Balance = ₹10,000
```

Two transactions operate on this account.

```text
TRANSACTION A              TRANSACTION B

READ ₹10,000               READ ₹10,000

ADD ₹2,000                 SUBTRACT ₹1,000

WRITE ₹12,000              WRITE ₹9,000
```

If the application uses a badly designed read-modify-write workflow, one update may overwrite the other.

The expected balance was:

\[
10000 + 2000 - 1000 = 11000
\]

But the final balance could become ₹9,000.

Something went wrong because the transactions interacted incorrectly.

That is a concurrency anomaly.

## 3.1 Why Do Anomalies Happen?

Anomalies can arise because:

- Transactions execute concurrently.
- Multiple transactions access the same records.
- Different snapshots expose different database states.
- Read and write operations interact.
- Application logic depends on values that may change.
- Transaction isolation is weaker than the business rule requires.

## 3.2 The Main Anomalies

Today, we will study:

| Anomaly | Simple meaning |
|---|---|
| Dirty read | Reading another transaction's uncommitted change |
| Non-repeatable read | Reading the same row twice and seeing different values |
| Phantom read | Repeating a query and seeing a different matching row set |
| Lost update | One transaction's modification is overwritten by another |
| Read skew | A transaction observes values from inconsistent points in time |
| Write skew | Concurrent transactions modify different rows and jointly violate a rule |

These anomalies are related, but they are not interchangeable.

---

# 👻 4. Dirty Read — Reading Someone Else's Uncommitted Work

Imagine your friend is editing a document. 📝

They write:

```text
Final result = 95
```

But they have not saved the document.

You open the document and copy the value 95.

A moment later, your friend presses Undo and restores the previous value.

You have now used information that was never committed.

This is similar to a dirty read.

## 4.1 Definition

A dirty read occurs when one transaction reads a modification made by another transaction before that modification has committed.

## 4.2 Visualisation

Initial balance:

```text
₹10,000
```

Two transactions:

```text
TIME
 |
 |  Transaction A                 Transaction B
 |
 |  BEGIN                         BEGIN
 |
 |  UPDATE balance = 5000
 |
 |                                READ balance
 |                                Sees 5000
 |
 |  ROLLBACK
 |
 |                                Continues using
 |                                the invalid value
 |
 v
```

Transaction B observed an uncommitted value.

If Transaction A rolls back, that value never becomes committed.

## 4.3 Why Is It Dangerous?

A transaction might:

- Calculate another value using uncommitted data.
- Create an order based on an invalid balance.
- Make a business decision using a temporary state.
- Commit results that depend on a transaction that later aborts.

## 4.4 Does PostgreSQL Allow Dirty Reads?

No. ❌

PostgreSQL prevents dirty reads.

Even if you explicitly request:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL READ UNCOMMITTED;
```

PostgreSQL behaves as `READ COMMITTED`.

Therefore, ordinary SQL reads do not expose another transaction's uncommitted changes.

## 4.5 Practical Experiment

Create a table:

```sql
CREATE TABLE isolation_accounts (
    account_id INTEGER PRIMARY KEY,
    balance NUMERIC(12,2) NOT NULL
);

INSERT INTO isolation_accounts
VALUES (101, 10000);
```

### Session A

```sql
BEGIN;

UPDATE isolation_accounts
SET balance = 5000
WHERE account_id = 101;
```

Do not commit.

### Session B

```sql
BEGIN TRANSACTION
ISOLATION LEVEL READ COMMITTED;

SELECT balance
FROM isolation_accounts
WHERE account_id = 101;
```

Expected result:

```text
10000
```

Session B sees the previously committed version.

### Session A

```sql
ROLLBACK;
```

### Session B

```sql
COMMIT;
```

The experiment demonstrates that PostgreSQL prevents dirty reads.

### Memory Trick

Dirty read = **Reading uncommitted data.** 👻

---

# 🔄 5. Non-Repeatable Read — Same Question, Different Answer

Imagine you check your bank balance at 10 AM.

It shows ₹10,000.

You check again at 10:01 AM.

It shows ₹8,000.

Why?

Another transaction changed the account between your two reads.

This is a non-repeatable read.

## 5.1 Definition

A non-repeatable read occurs when a transaction reads the same row more than once and obtains different committed values because another transaction modified and committed that row between the reads.

## 5.2 Visualisation

```text
TRANSACTION A                 TRANSACTION B

BEGIN                         BEGIN

READ balance
₹10,000

                              UPDATE balance
                              ₹8,000

                              COMMIT

READ balance
₹8,000

COMMIT
```

The same query returned different values.

## 5.3 Why Does This Happen in PostgreSQL?

Under `READ COMMITTED`, PostgreSQL normally takes a new snapshot for each statement.

Therefore:

- First SELECT sees the earlier committed value.
- Another transaction commits an update.
- Second SELECT receives a new snapshot.
- Second SELECT sees the new committed value.

## 5.4 Preventing Non-Repeatable Reads

Use `REPEATABLE READ` when a transaction needs a stable snapshot across multiple statements.

Example:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;

SELECT balance
FROM isolation_accounts
WHERE account_id = 101;

-- Other transaction updates and commits.

SELECT balance
FROM isolation_accounts
WHERE account_id = 101;

COMMIT;
```

Both ordinary SELECT statements use the transaction's snapshot.

The second SELECT continues seeing the earlier visible version.

### Memory Trick

Non-repeatable read = **Same row, different answer.** 🔄

---

# 👻 6. Phantom Read — New Rows Suddenly Appear

Imagine you ask a university database:

"Show me all students whose age is greater than or equal to 20."

The query returns five students.

Another transaction inserts a student aged 22 and commits.

You run the same query again.

Now it returns six students.

The additional row is called a phantom in the context of this anomaly.

## 6.1 Definition

A phantom read occurs when a transaction repeats a query that searches for rows satisfying a condition and obtains a different set of matching rows because another transaction committed an insertion, deletion or relevant modification.

## 6.2 Visualisation

```text
FIRST QUERY

age >= 20

+---------+
| Student |
+---------+
| Aman    |
| Riya    |
| Kabir   |
| Neha    |
| Arjun   |
+---------+

RESULT = 5 ROWS
```

Another transaction inserts:

```text
Student: Priya
Age: 22
```

Second query:

```text
age >= 20
```

```text
+---------+
| Student |
+---------+
| Aman    |
| Riya    |
| Kabir   |
| Neha    |
| Arjun   |
| Priya   |
+---------+

RESULT = 6 ROWS
```

The matching result set changed.

## 6.3 PostgreSQL Behaviour

Under `READ COMMITTED`, a repeated query can see newly committed matching rows.

Under PostgreSQL `REPEATABLE READ`, ordinary reads use the same transaction snapshot, so the transaction does not see rows committed after that snapshot.

PostgreSQL `REPEATABLE READ` therefore prevents phantom reads.

`SERIALIZABLE` provides stronger guarantees by detecting dangerous concurrent dependency patterns.

### Memory Trick

Phantom read = **Same query, different set of rows.** 👻

---

# ⚔️ 7. Lost Update — When One Transaction Erases Another

This is one of the most practical concurrency problems.

Imagine a shared document containing:

```text
Counter = 10
```

Two users simultaneously increment it.

Expected result:

\[
10 + 1 + 1 = 12
\]

But both users read 10.

Both calculate 11.

Both write 11.

Final result:

```text
Counter = 11
```

One increment disappeared.

This is a lost update.

## 7.1 Definition

A lost update occurs when concurrent transactions modify the same logical data and one transaction's modification is overwritten or omitted by another.

## 7.2 Visualisation

```text
INITIAL VALUE = 10

       TRANSACTION A       TRANSACTION B
             |                   |
             v                   v
          READ 10             READ 10
             |                   |
             v                   v
        CALCULATE 11        CALCULATE 11
             |                   |
             v                   v
          WRITE 11            WRITE 11
             |                   |
             +---------+---------+
                       |
                       v
                FINAL VALUE = 11

             EXPECTED VALUE = 12
```

## 7.3 A Dangerous Application Pattern

Imagine an application executes:

```sql
SELECT balance
FROM isolation_accounts
WHERE account_id = 101;
```

It reads the value into application memory.

The application calculates a new value.

Then it executes:

```sql
UPDATE isolation_accounts
SET balance = 12000
WHERE account_id = 101;
```

Another transaction may have changed the balance between the SELECT and UPDATE.

The application might overwrite that newer value.

## 7.4 Safer Approach — Atomic UPDATE

Instead of reading the value into application memory and writing back a calculated literal, use:

```sql
UPDATE isolation_accounts
SET balance = balance + 2000
WHERE account_id = 101;
```

For a withdrawal:

```sql
UPDATE isolation_accounts
SET balance = balance - 1000
WHERE account_id = 101;
```

PostgreSQL coordinates conflicting updates to the same row.

Under `READ COMMITTED`, when an UPDATE waits for a concurrent updater, PostgreSQL rechecks the relevant row version and search condition before applying the update.

This avoids the simple lost-update pattern shown above.

## 7.5 What About REPEATABLE READ?

PostgreSQL's `REPEATABLE READ` detects a concurrent update to a row that the transaction is trying to update when that row has changed since the transaction's snapshot.

It can raise a serialization failure rather than silently applying the conflicting update.

The application must handle the failure.

## 7.6 Another Protection — SELECT FOR UPDATE

```sql
BEGIN;

SELECT balance
FROM isolation_accounts
WHERE account_id = 101
FOR UPDATE;

-- Application performs the required calculation.

UPDATE isolation_accounts
SET balance = 12000
WHERE account_id = 101;

COMMIT;
```

The row lock coordinates conflicting operations.

However, the application must still use correct transaction boundaries and avoid holding locks unnecessarily.

### Memory Trick

Lost update = **One transaction's work disappears behind another transaction's write.** 😭

---

# 🪞 8. Read Skew — Reading an Inconsistent Combination of Values

Now let's study a more interesting anomaly.

Imagine a banking system with two accounts.

| Account | Balance |
|---|---:|
| A | ₹6,000 |
| B | ₹4,000 |
| Total | ₹10,000 |

A transfer of ₹2,000 from A to B is happening.

The transaction updates both accounts.

The correct total should remain ₹10,000.

But another transaction reads the accounts at different moments.

## 8.1 Read Skew Scenario

Initial values:

```text
A = 6000
B = 4000
TOTAL = 10000
```

Transaction T1 performs the transfer:

```sql
BEGIN;

UPDATE isolation_accounts
SET balance = balance - 2000
WHERE account_id = 101;

UPDATE isolation_accounts
SET balance = balance + 2000
WHERE account_id = 102;

COMMIT;
```

Suppose another transaction reads account A before the transfer commits and account B after it commits.

It might observe:

```text
A = 6000
B = 6000
TOTAL = 12000
```

This combination never existed as a committed database state.

## 8.2 Visualisation

```text
                 REAL DATABASE

BEFORE TRANSFER
A = 6000
B = 4000
TOTAL = 10000
       |
       v
TRANSFER COMMITS
A = 4000
B = 6000
TOTAL = 10000
```

But the reader observes:

```text
READ A BEFORE COMMIT = 6000
READ B AFTER COMMIT  = 6000

OBSERVED TOTAL = 12000
```

The reader has combined values from different points in time.

This is read skew.

## 8.3 Why Can This Happen?

Under `READ COMMITTED`, each statement receives a new snapshot.

If the reader performs separate SELECT statements, those statements may observe different committed states.

## 8.4 Preventing Read Skew

A transaction-level snapshot can provide a consistent view across multiple ordinary reads.

Use:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;

SELECT balance
FROM isolation_accounts
WHERE account_id = 101;

SELECT balance
FROM isolation_accounts
WHERE account_id = 102;

COMMIT;
```

Both SELECT statements use the same transaction snapshot.

The transaction sees either the earlier committed state or the later committed state, depending on when its snapshot was established.

It does not combine those two states through separate ordinary reads.

### Memory Trick

Read skew = **Different pieces of data from different moments in time.** 🪞

---

# 🧠 9. Write Skew — The Sneaky One

This anomaly is particularly important because it demonstrates why snapshot isolation alone is not always sufficient.

Imagine a hospital has two doctors on duty.

The rule is:

**At least one doctor must remain on duty.**

Initial state:

| Doctor | On duty |
|---|---|
| Doctor A | TRUE |
| Doctor B | TRUE |

Two transactions start simultaneously.

- Transaction T1 checks whether Doctor B is on duty.
- Transaction T2 checks whether Doctor A is on duty.
- T1 decides Doctor A can go off duty.
- T2 decides Doctor B can go off duty.

Each transaction sees another doctor available.

Both update different rows.

The final result:

| Doctor | On duty |
|---|---|
| Doctor A | FALSE |
| Doctor B | FALSE |

Nobody remains on duty.

The business rule has been violated.

## 9.1 Why Is This Different From Lost Update?

In a lost update, transactions overwrite conflicting modifications to the same logical data.

In write skew, transactions can modify different rows.

Their individual decisions are based on a shared snapshot.

Together, their changes violate a cross-row business invariant.

## 9.2 Visualisation

```text
INITIAL STATE

Doctor A = ON
Doctor B = ON
At least one doctor must remain ON.

          +-------------------+
          |                   |
          v                   v
     TRANSACTION T1      TRANSACTION T2
          |                   |
          v                   v
     READ DOCTOR B       READ DOCTOR A
          |                   |
          v                   v
       SEES ON              SEES ON
          |                   |
          v                   v
     SET A = OFF          SET B = OFF
          |                   |
          +---------+---------+
                    |
                    v
              BOTH COMMIT
                    |
                    v
          A = OFF, B = OFF
                    |
                    v
             RULE VIOLATED
```

## 9.3 Why Can Snapshot Isolation Allow It?

Each transaction reads a consistent snapshot.

They update different rows.

Therefore, ordinary row-level write conflict detection may not detect a direct conflict between their writes.

However, their combined result violates a business rule that depends on both rows.

This is the classic write-skew problem.

## 9.4 Does PostgreSQL REPEATABLE READ Prevent This?

No.

PostgreSQL `REPEATABLE READ` can permit write skew.

This is a critical distinction.

PostgreSQL's `REPEATABLE READ` provides snapshot-isolation behaviour, but snapshot isolation is not equivalent to full serializability.

## 9.5 How Can We Prevent Write Skew?

Possible approaches include:

### Approach A — SERIALIZABLE

Use:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL SERIALIZABLE;
```

PostgreSQL uses Serializable Snapshot Isolation to detect dangerous dependency patterns.

One transaction may be aborted with a serialization failure.

### Approach B — Explicit Locking

Lock a shared coordination row or the relevant rows in a consistent order.

For example:

```sql
BEGIN;

SELECT *
FROM doctors
ORDER BY doctor_id
FOR UPDATE;

-- Check the on-duty count.

-- Update the selected doctor's status.

COMMIT;
```

The application must perform the business-rule check and update inside the same transaction.

### Approach C — Redesign the Data Model

Sometimes the invariant can be represented more directly through a different schema, a dedicated coordination record or an enforceable database constraint.

The correct design depends on the business requirement.

### Memory Trick

Write skew = **Different rows, individually reasonable decisions, collectively incorrect result.** 😈

---

# 📚 10. Snapshot Isolation — Understanding the Bigger Picture

We have repeatedly mentioned snapshots.

Now let's understand their role.

Snapshot isolation is a concurrency-control model in which a transaction reads from a consistent snapshot of the database.

Under PostgreSQL `REPEATABLE READ`, ordinary reads use a transaction-level snapshot.

Concurrent writes are coordinated, and conflicting updates can cause transaction failures.

## 10.1 Snapshot Example

Imagine the database at time T1:

```text
A = 100
B = 200
```

Transaction A begins and obtains a snapshot.

Later, Transaction B changes:

```text
A = 150
B = 250
```

Transaction B commits.

Transaction A continues using its original snapshot for ordinary reads.

It still sees:

```text
A = 100
B = 200
```

This gives Transaction A a stable view.

## 10.2 Snapshot Isolation's Strengths

- Prevents dirty reads.
- Prevents non-repeatable reads.
- Prevents phantom reads in PostgreSQL REPEATABLE READ.
- Allows many reads to proceed without blocking writers.
- Provides a consistent transaction-level view.

## 10.3 Snapshot Isolation's Limitation

It can allow write skew.

Therefore:

**A stable snapshot does not automatically guarantee serializable execution.**

This is one of the most important lessons in this module.

---

# 🛡️ 11. PostgreSQL Isolation Levels — Complete Comparison

Let's bring all the isolation levels together.

| Isolation level | Dirty reads | Non-repeatable reads | Phantom reads | Serialization anomalies |
|---|---|---|---|---|
| READ UNCOMMITTED | Prevented | Possible | Possible | Possible |
| READ COMMITTED | Prevented | Possible | Possible | Possible |
| REPEATABLE READ | Prevented | Prevented | Prevented in PostgreSQL | Possible |
| SERIALIZABLE | Prevented | Prevented | Prevented | Prevented for successfully committed transactions |

Important PostgreSQL-specific details:

- `READ UNCOMMITTED` behaves as `READ COMMITTED`.
- `READ COMMITTED` uses a new snapshot for each statement.
- `REPEATABLE READ` uses a transaction-level snapshot.
- `SERIALIZABLE` adds SSI-based checks to provide serializable execution.
- SERIALIZABLE transactions may abort and require retries.

## 11.1 Which Level Should We Use?

There is no universally best isolation level.

The correct choice depends on the business invariant and concurrency requirements.

| Workload | Possible approach |
|---|---|
| Ordinary independent reads | READ COMMITTED |
| Stable multi-query reporting snapshot | REPEATABLE READ |
| Cross-row invariant sensitive to write skew | SERIALIZABLE or suitable explicit locking |
| Inventory decrement | Atomic conditional UPDATE |
| Account modification | Atomic UPDATE or row locking |
| Complex concurrent booking | Constraints, transactions and appropriate locking or SERIALIZABLE |

These are starting points, not universal prescriptions.

Always test the actual workload.

---

# 🧬 12. Serializable Snapshot Isolation — How PostgreSQL Strengthens Snapshot Isolation

Now let's explore one of PostgreSQL's most interesting concurrency-control mechanisms.

It is called **Serializable Snapshot Isolation**, commonly abbreviated as SSI.

PostgreSQL uses SSI to implement its SERIALIZABLE isolation level.

## 12.1 Why Is SSI Needed?

Snapshot isolation gives transactions consistent snapshots.

But write skew demonstrates that individually consistent snapshots can still produce a non-serializable combined result.

PostgreSQL needs a mechanism to detect dangerous concurrent dependencies.

SSI provides this mechanism.

## 12.2 Read-Write Dependencies

Imagine:

- Transaction T1 reads a row.
- Transaction T2 changes that row.
- T2 commits.
- T1 continues based on the earlier snapshot.

This can create a read-write dependency.

We can represent it conceptually as:

\[
T1 \rightarrow T2
\]

The exact dependency direction and serialization-graph interpretation require care, but the important idea is that one transaction's read is affected by another transaction's write.

## 12.3 Dangerous Structures

SSI tracks relevant read-write dependencies.

Certain combinations can indicate a possible serialization anomaly.

PostgreSQL can abort one transaction rather than allow an unsafe concurrent execution to commit.

## 12.4 Visualisation

```text
         CONCURRENT TRANSACTIONS
                    |
                    v
             MVCC SNAPSHOTS
                    |
                    v
          TRACK READ-WRITE
             DEPENDENCIES
                    |
                    v
          DETECT DANGEROUS
              STRUCTURES
                    |
             +------+------+
             |             |
             v             v
          SAFE          UNSAFE
             |             |
             v             v
          COMMIT       ABORT ONE
                       TRANSACTION
```

This is a conceptual explanation of SSI.

PostgreSQL's implementation uses specialised predicate-locking and dependency-tracking mechanisms rather than simply applying ordinary row locks to every read.

## 12.5 Important Term — Serialization Failure

A transaction may receive an error similar to:

```text
ERROR: could not serialize access due to read/write dependencies among transactions
```

This means PostgreSQL rejected the transaction because its concurrent execution could violate serializability.

The application should retry the complete transaction when appropriate.

---

# 🔁 13. Transaction Retry Logic — A Real Engineering Requirement

When using SERIALIZABLE isolation, applications must be prepared for serialization failures.

A common mistake is to assume that every transaction will always commit successfully.

That assumption is incorrect.

## 13.1 Why Retry the Entire Transaction?

Imagine a transaction:

1. Reads account balance.
2. Checks a business condition.
3. Updates account.
4. Creates a transfer record.

A serialization failure means the transaction's execution must be reconsidered.

Retrying only the last UPDATE is not enough.

The earlier reads and decisions may also be invalid under the new execution.

Therefore, the entire logical transaction should normally be retried.

## 13.2 Conceptual Retry Algorithm

```text
START
  |
  v
BEGIN TRANSACTION
  |
  v
READ REQUIRED DATA
  |
  v
CHECK BUSINESS RULES
  |
  v
PERFORM MODIFICATIONS
  |
  v
COMMIT
  |
  +------ SUCCESS ------> DONE
  |
  +------ SERIALIZATION FAILURE
                    |
                    v
              ROLLBACK
                    |
                    v
               RETRY LATER
                    |
                    v
              BEGIN AGAIN
```

## 13.3 Python Example Using psycopg

The following example illustrates a retry structure for serialization failures.

```python
import time
import psycopg

MAX_RETRIES = 3

def perform_transfer(connection):
    with connection.transaction():
        connection.execute(
            """
            UPDATE accounts
            SET balance = balance - 1000
            WHERE account_id = 101
              AND balance >= 1000
            """
        )

        connection.execute(
            """
            UPDATE accounts
            SET balance = balance + 1000
            WHERE account_id = 102
            """
        )

        connection.execute(
            """
            INSERT INTO transfers(sender_id, receiver_id, amount)
            VALUES (101, 102, 1000)
            """
        )

def transfer_with_retry(connection):
    for attempt in range(MAX_RETRIES):
        try:
            connection.execute(
                "SET TRANSACTION ISOLATION LEVEL SERIALIZABLE"
            )

            perform_transfer(connection)
            return True

        except psycopg.errors.SerializationFailure:
            if attempt == MAX_RETRIES - 1:
                raise

            time.sleep(0.1 * (attempt + 1))

    return False
```

**Important implementation note:** This is a teaching illustration, not a complete production transfer implementation.

A production version must verify affected-row counts, handle insufficient funds and missing accounts, establish transaction characteristics at the correct point, and ensure that retries use a clean transaction state.

The connection and transaction-management behaviour should be verified against the specific psycopg version and application architecture.

## 13.4 Retryable Errors

Two important PostgreSQL SQLSTATE codes are:

| SQLSTATE | Meaning |
|---|---|
| `40001` | Serialization failure |
| `40P01` | Deadlock detected |

A deadlock victim may also need a full transaction retry.

Do not retry every database error blindly.

For example, a primary-key violation usually requires a different response.

---

# 🧪 14. Practical Lab — Observe READ COMMITTED

Now let's perform a real experiment.

You need two PostgreSQL sessions.

Use:

- Session A.
- Session B.

Create a table:

```sql
CREATE TABLE isolation_lab (
    id INTEGER PRIMARY KEY,
    balance INTEGER NOT NULL
);

INSERT INTO isolation_lab
VALUES (1, 10000);
```

## Session A

```sql
BEGIN TRANSACTION
ISOLATION LEVEL READ COMMITTED;

SELECT balance
FROM isolation_lab
WHERE id = 1;
```

Expected:

```text
10000
```

Keep Session A open.

## Session B

```sql
BEGIN;

UPDATE isolation_lab
SET balance = 8000
WHERE id = 1;

COMMIT;
```

## Session A

Execute the SELECT again:

```sql
SELECT balance
FROM isolation_lab
WHERE id = 1;
```

Expected:

```text
8000
```

Why?

Because READ COMMITTED uses a fresh snapshot for each statement.

Finish:

```sql
COMMIT;
```

**Observation to record:** The same transaction saw two different committed values.

---

# 🧪 15. Practical Lab — Observe REPEATABLE READ

Reset the row:

```sql
UPDATE isolation_lab
SET balance = 10000
WHERE id = 1;
```

## Session A

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;

SELECT balance
FROM isolation_lab
WHERE id = 1;
```

Expected:

```text
10000
```

## Session B

```sql
BEGIN;

UPDATE isolation_lab
SET balance = 8000
WHERE id = 1;

COMMIT;
```

## Session A

Run:

```sql
SELECT balance
FROM isolation_lab
WHERE id = 1;
```

Expected:

```text
10000
```

The transaction continues seeing its earlier snapshot.

Finish:

```sql
COMMIT;
```

**Observation to record:** The transaction maintained a stable view across statements.

---

# 🧪 16. Practical Lab — Observe a Serialization Failure

This experiment demonstrates how PostgreSQL SERIALIZABLE can reject conflicting transactions.

Create a simple table:

```sql
CREATE TABLE serializable_lab (
    id INTEGER PRIMARY KEY,
    value INTEGER NOT NULL
);

INSERT INTO serializable_lab
VALUES
(1, 100),
(2, 100);
```

The following two transactions will modify different rows after reading the other row.

## Session A

```sql
BEGIN TRANSACTION
ISOLATION LEVEL SERIALIZABLE;

SELECT *
FROM serializable_lab
WHERE id = 2;

UPDATE serializable_lab
SET value = value + 10
WHERE id = 1;
```

Do not commit yet.

## Session B

```sql
BEGIN TRANSACTION
ISOLATION LEVEL SERIALIZABLE;

SELECT *
FROM serializable_lab
WHERE id = 1;

UPDATE serializable_lab
SET value = value + 10
WHERE id = 2;
```

Now try:

```sql
COMMIT;
```

Then attempt to commit Session A:

```sql
COMMIT;
```

Depending on the transaction execution and timing, PostgreSQL should reject one transaction with a serialization failure.

The experiment illustrates a dangerous read-write dependency pattern.

**Important:** A serialization failure is not a database malfunction.

It is PostgreSQL enforcing the requested isolation guarantee.

After an error, roll back the failed transaction if needed before continuing.

---

# 🧪 17. Practical Lab — Demonstrate Write Skew

Let's implement the hospital example.

Create a table:

```sql
CREATE TABLE doctors (
    doctor_id INTEGER PRIMARY KEY,
    doctor_name TEXT NOT NULL,
    on_duty BOOLEAN NOT NULL
);

INSERT INTO doctors
VALUES
(1, 'Doctor A', TRUE),
(2, 'Doctor B', TRUE);
```

The business rule is:

At least one doctor must remain on duty.

## Session A

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;

SELECT COUNT(*)
FROM doctors
WHERE on_duty = TRUE;
```

Result:

```text
2
```

Now:

```sql
UPDATE doctors
SET on_duty = FALSE
WHERE doctor_id = 1;
```

Do not commit.

## Session B

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;

SELECT COUNT(*)
FROM doctors
WHERE on_duty = TRUE;
```

Result:

```text
2
```

Now:

```sql
UPDATE doctors
SET on_duty = FALSE
WHERE doctor_id = 2;
```

Commit Session A:

```sql
COMMIT;
```

Commit Session B:

```sql
COMMIT;
```

Because the transactions update different rows, both may commit under PostgreSQL REPEATABLE READ.

Final state:

```text
Doctor A = OFF
Doctor B = OFF
```

The business rule is violated.

This demonstrates write skew.

## 17.1 Repeat With SERIALIZABLE

Reset the data:

```sql
UPDATE doctors
SET on_duty = TRUE;
```

Repeat the same experiment using:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL SERIALIZABLE;
```

PostgreSQL should detect the dangerous concurrent dependency pattern and reject one transaction.

Verify the final state:

```sql
SELECT *
FROM doctors
ORDER BY doctor_id;
```

At least one doctor should remain on duty if the successful transaction design and retry handling preserve the invariant.

---

# 🏢 18. Industry Case Study — Inventory Reservation

Imagine an e-commerce platform.

A product has five units in stock.

Ten customers attempt to purchase one unit each.

The database must never allow stock to become negative.

## 18.1 Table Design

```sql
CREATE TABLE inventory (
    product_id INTEGER PRIMARY KEY,
    stock INTEGER NOT NULL CHECK(stock >= 0)
);

INSERT INTO inventory
VALUES (501, 5);
```

## 18.2 Weak Application Design

A weak workflow might be:

1. Read stock.
2. Check whether stock is greater than zero.
3. Decrease stock.
4. Create order.

The check and modification happen in separate steps.

Another transaction may change stock between them.

## 18.3 Safer Atomic Update

```sql
UPDATE inventory
SET stock = stock - 1
WHERE product_id = 501
AND stock > 0
RETURNING stock;
```

If one row is returned, one unit was reserved.

If no row is returned, the reservation failed because the product was unavailable or did not exist.

The application must check this result.

## 18.4 Include Order Creation in the Same Transaction

```sql
BEGIN;

UPDATE inventory
SET stock = stock - 1
WHERE product_id = 501
AND stock > 0
RETURNING product_id;

-- Application checks that exactly one row was returned.

INSERT INTO orders(order_id, product_id)
VALUES (1001, 501);

COMMIT;
```

If the inventory update fails, the application must not create the order.

If order creation fails, the inventory change must be rolled back.

This protects the database-side operation.

## 18.5 What About External Payment?

The database transaction cannot automatically roll back an external payment provider's action.

A production system needs an appropriate payment workflow, idempotency and reconciliation strategy.

Do not confuse local database atomicity with distributed transaction guarantees.

---

# 🔍 19. Diagnosing Concurrency Problems in PostgreSQL

A database engineer must be able to investigate problems rather than simply restart the server and hope for the best. 😅

PostgreSQL provides useful monitoring interfaces.

## 19.1 Inspect Active Transactions

```sql
SELECT
    pid,
    usename,
    state,
    xact_start,
    query_start,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE xact_start IS NOT NULL
ORDER BY xact_start;
```

Look for:

- Long-running transactions.
- Unexpected lock waits.
- Transactions that remain open.
- Applications executing unexpectedly long queries.

## 19.2 Inspect Blocking Transactions

```sql
SELECT
    pid,
    pg_blocking_pids(pid) AS blocking_pids,
    query
FROM pg_stat_activity
WHERE cardinality(pg_blocking_pids(pid)) > 0;
```

This identifies sessions blocked by other sessions.

## 19.3 Inspect Locks

```sql
SELECT
    pid,
    locktype,
    mode,
    granted,
    relation
FROM pg_locks
ORDER BY pid;
```

Remember that a row-level lock is not necessarily displayed as one simple entry per locked row in `pg_locks`.

PostgreSQL represents row-lock information through its locking implementation and related transaction state.

## 19.4 Identify Long-Running Transactions

```sql
SELECT
    pid,
    now() - xact_start AS transaction_age,
    state,
    query
FROM pg_stat_activity
WHERE xact_start IS NOT NULL
ORDER BY transaction_age DESC;
```

Long-running transactions may:

- Hold locks.
- Delay vacuum cleanup.
- Retain old snapshots.
- Increase table bloat.
- Reduce concurrency.

---

# ⚠️ 20. Common Engineering Mistakes

| Mistake | Why it is dangerous | Better approach |
|---|---|---|
| Assuming MVCC prevents every anomaly | Snapshot isolation can allow write skew | Understand the actual isolation guarantee |
| Using READ COMMITTED for every business rule | Some cross-row invariants need stronger coordination | Analyse the invariant |
| Reading and writing values separately without coordination | Can produce lost updates | Use atomic UPDATE or locking |
| Assuming REPEATABLE READ means SERIALIZABLE | PostgreSQL REPEATABLE READ can allow write skew | Use SERIALIZABLE or suitable explicit coordination |
| Retrying only the final statement | Earlier reads and decisions may be invalid | Retry the complete transaction |
| Ignoring serialization failures | Valid transaction attempts may repeatedly fail | Implement controlled retries |
| Holding transactions open unnecessarily | Causes lock and vacuum problems | Keep transaction boundaries short |
| Assuming database rollback reverses external actions | External services are independent | Use distributed workflow patterns |

---

# 🎓 21. AKTU Semester Examination Preparation

These definitions and comparisons are important for DBMS examinations.

## Important Definitions

**1. Dirty read**

A dirty read occurs when one transaction reads data modified by another transaction before that modification commits.

**2. Non-repeatable read**

A non-repeatable read occurs when repeated reads of the same row return different committed values.

**3. Phantom read**

A phantom read occurs when repeated executions of a query return different sets of matching rows.

**4. Lost update**

A lost update occurs when one transaction's modification is overwritten or omitted by another concurrent transaction.

**5. Read skew**

Read skew occurs when a transaction observes related values from different committed database states.

**6. Write skew**

Write skew occurs when concurrent transactions update different records based on a shared snapshot and collectively violate a business invariant.

**7. Snapshot isolation**

Snapshot isolation allows a transaction to read from a consistent database snapshot while coordinating conflicting writes.

**8. Serializable Snapshot Isolation**

SSI is PostgreSQL's mechanism for implementing SERIALIZABLE isolation through dependency tracking and detection of dangerous concurrent patterns.

## Important Questions

1. Explain dirty reads with an example.
2. Differentiate non-repeatable and phantom reads.
3. Explain lost updates.
4. Explain read skew with a banking example.
5. Explain write skew with a suitable example.
6. Explain snapshot isolation.
7. Differentiate snapshot isolation and serializability.
8. Explain PostgreSQL isolation levels.
9. Explain Serializable Snapshot Isolation.
10. Why do SERIALIZABLE transactions sometimes fail?
11. Explain the importance of transaction retry mechanisms.
12. Explain how atomic UPDATE statements help prevent lost updates.

## Diagram Practice

Practise drawing:

- Dirty-read timeline.
- Non-repeatable-read timeline.
- Phantom-read example.
- Lost-update diagram.
- Read-skew example.
- Write-skew diagram.
- Snapshot-isolation model.
- SSI dependency detection.
- Transaction retry workflow.

---

# 🧠 22. GATE Preparation — Conceptual Reasoning

Focus on distinguishing anomalies precisely.

| Question pattern | Important concept |
|---|---|
| Read before another transaction commits | Dirty read |
| Same row read twice with changed value | Non-repeatable read |
| Same predicate query returns additional rows | Phantom read |
| One modification overwrites another | Lost update |
| Related values read from different snapshots | Read skew |
| Different rows updated, shared rule violated | Write skew |
| Stable snapshot but non-serializable outcome | Snapshot isolation limitation |
| Dangerous dependencies detected | SSI |
| Transaction rejected under SERIALIZABLE | Serialization failure |

### Question 1

Can PostgreSQL READ UNCOMMITTED expose another transaction's uncommitted changes?

**Answer:** No, it behaves as READ COMMITTED.

### Question 2

Does PostgreSQL REPEATABLE READ prevent phantom reads?

**Answer:** Yes.

### Question 3

Can PostgreSQL REPEATABLE READ permit write skew?

**Answer:** Yes.

### Question 4

Does SERIALIZABLE guarantee that every transaction attempt commits successfully?

**Answer:** No, it may abort transactions to preserve serializability.

### Question 5

What should an application normally do after a serialization failure?

**Answer:** Roll back and retry the complete logical transaction when appropriate.

---

# 🧪 23. Independent Engineering Challenges

Now it's your turn to think like an engineer. 😎

## Challenge A — Bank Read Skew

Create two related bank accounts.

Simulate a transfer.

Read the two balances in separate statements under READ COMMITTED.

Try to observe a mixed state.

Repeat under REPEATABLE READ.

Explain the difference.

## Challenge B — Lost Update

Build a counter table.

Use two sessions to increment the same counter.

First implement the unsafe application-level read-modify-write pattern.

Then replace it with an atomic UPDATE.

Compare the results.

## Challenge C — Write Skew

Implement the hospital doctor scheduling example.

Demonstrate write skew under REPEATABLE READ.

Repeat under SERIALIZABLE.

Explain the serialization failure.

## Challenge D — Inventory Reservation

Build an inventory system.

Allow multiple sessions to reserve stock.

Prove that stock cannot become negative.

## Challenge E — Retry Logic

Create an application-level transaction retry mechanism.

Handle SQLSTATE `40001`.

Add a bounded retry count and appropriate delay.

## Challenge F — Concurrency Incident Report

Simulate a concurrency-related failure.

Prepare a report containing:

1. Initial database state.
2. Transaction A operations.
3. Transaction B operations.
4. Isolation level.
5. Observed anomaly.
6. Why the anomaly occurred.
7. Prevention strategy.
8. Verification evidence.

---

# 🏆 24. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Concurrency anomalies | Explain why concurrent transactions can produce undesirable outcomes |
| Dirty reads | Demonstrate why PostgreSQL prevents them |
| Non-repeatable reads | Reproduce under READ COMMITTED |
| Phantom reads | Explain changing predicate-query results |
| Lost updates | Demonstrate unsafe read-modify-write behaviour |
| Read skew | Explain inconsistent multi-row observations |
| Write skew | Reproduce using different-row updates |
| Snapshot isolation | Explain transaction-level snapshots |
| READ COMMITTED | Explain per-statement snapshots |
| REPEATABLE READ | Explain transaction-level snapshot behaviour |
| SERIALIZABLE | Explain SSI and serialization failures |
| Retry handling | Retry the complete transaction |
| Atomic SQL | Implement safe conditional updates |
| Production reasoning | Select suitable concurrency-control mechanisms |

**Mastery rule:** You should be able to explain why PostgreSQL REPEATABLE READ can still permit write skew and demonstrate how SERIALIZABLE changes the outcome. 🧠

---

# 🔗 25. Knowledge Bridge — What Comes Next?

We now understand the most important transaction anomalies and the guarantees provided by PostgreSQL isolation levels.

But we have not yet explored the locking system in sufficient depth.

For example:

- Why do different lock modes exist?
- Which lock modes conflict?
- What exactly does `FOR UPDATE` protect?
- What are table-level and row-level lock compatibility rules?
- How does PostgreSQL detect blocking?
- Why do foreign keys sometimes create unexpected locking interactions?
- How can we design systems that minimise lock contention?

These questions lead us into PostgreSQL's locking architecture.

## Next Module 14

**PostgreSQL Locking Architecture, Lock Modes, Deadlocks and Concurrency Diagnostics**

We will explore:

1. Locking fundamentals.
2. Table-level lock modes.
3. Row-level lock modes.
4. Lock compatibility matrix.
5. `SELECT FOR UPDATE`.
6. `FOR NO KEY UPDATE`.
7. `FOR SHARE`.
8. `FOR KEY SHARE`.
9. Advisory locks.
10. Lock waits and contention.
11. Deadlock detection.
12. `pg_locks` and `pg_stat_activity`.
13. `NOWAIT` and `SKIP LOCKED`.
14. Production debugging exercises.

---

# ❤️ Final Thought — Correctness Is More Important Than Simply Being Fast

Imagine a banking application processing thousands of transfers every second. 🏦

A fast database that occasionally loses money is not a successful database.

A reliable database must balance performance with correctness.

Remember:

- Dirty reads expose uncommitted data. 👻
- Non-repeatable reads change the value of a repeated row read. 🔄
- Phantom reads change the result set of a repeated query. 🪄
- Lost updates overwrite modifications. ⚔️
- Read skew combines values from different points in time. 🪞
- Write skew violates shared business rules through individually valid updates. 😈
- Snapshot isolation provides stable views but is not full serializability. 🧬
- SSI helps PostgreSQL enforce serializable execution. 🛡️

**The real skill of a database engineer is not merely knowing which isolation level is strongest; it is understanding which correctness guarantee the application actually requires.** 🚀
