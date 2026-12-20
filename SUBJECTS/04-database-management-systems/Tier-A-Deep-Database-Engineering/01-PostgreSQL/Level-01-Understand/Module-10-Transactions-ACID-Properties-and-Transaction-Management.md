# PostgreSQL L1 — Module 10: Transactions, ACID Properties and Transaction Management 🔐

> **Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Module:** 10  
> **Previous module:** Constraints, Data Integrity and Referential Integrity  
> **Next module:** PostgreSQL Concurrency Control, MVCC and Transaction Isolation

---

# 🎯 1. Learning Mission — Make Multiple Database Operations Behave Like One

Imagine you are transferring ₹5,000 from Aman’s bank account to Riya’s bank account. 💸

Aman's account contains ₹20,000.

Riya's account contains ₹10,000.

The transfer requires two operations:

1. Deduct ₹5,000 from Aman's account.
2. Add ₹5,000 to Riya's account.

The expected result is:

| Account | Before | After |
|---|---:|---:|
| Aman | ₹20,000 | ₹15,000 |
| Riya | ₹10,000 | ₹15,000 |
| Total | ₹30,000 | ₹30,000 |

Everything looks good. 😎

But imagine this happens:

- PostgreSQL deducts ₹5,000 from Aman.
- The application crashes.
- The second operation never happens.

Now the database contains:

| Account | Balance |
|---|---:|
| Aman | ₹15,000 |
| Riya | ₹10,000 |
| Total | ₹25,000 |

Where did ₹5,000 go? 😭

This is a serious data consistency problem.

We need a mechanism that makes both operations behave as one logical unit.

That mechanism is called a **transaction**.

**Definition:** A database transaction is a logical unit of work containing one or more database operations that are treated as a single unit for transaction processing.

By the end of this module, you should understand:

- What transactions are and why databases need them.
- How `BEGIN`, `COMMIT` and `ROLLBACK` work.
- What ACID properties mean.
- How savepoints work.
- What transaction states represent.
- How PostgreSQL handles transaction failures.
- How multiple operations can be grouped safely.
- What happens when concurrent transactions interact.
- How to implement reliable payment and booking workflows.
- How to investigate transaction-related failures.

Our objective is simple:

**Learn to make database operations reliable even when applications fail, users act simultaneously or individual operations encounter errors.** 🛡️

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Let's connect our previous learning. 🔗

| Previous module | What we learned | Connection to transactions |
|---|---|---|
| Module 02 | Relational design and normalisation | Transactions protect related database changes |
| Module 03 | Data types and NULL | Transactions operate on typed values and NULL semantics |
| Module 04 | PostgreSQL server architecture | The server manages sessions, processes and transaction execution |
| Module 05 | SQL execution pipeline | SQL statements are planned and executed within transaction contexts |
| Module 06 | Relational algebra | Queries retrieve and transform relational data |
| Module 07 | Indexing fundamentals | Index structures are maintained during modifications |
| Module 08 | Advanced index types | Different index structures have their own maintenance requirements |
| Module 09 | Constraints and integrity | Transactions help preserve database consistency across multiple operations |

Remember the university enrolment system from Module 09. 🏫

An enrolment may require:

1. Checking that the student exists.
2. Checking that the course exists.
3. Creating the enrolment.
4. Updating the available seat count.
5. Recording an audit event.

These operations are related.

If the third operation succeeds but the fourth fails, the database may enter an incorrect state unless the workflow is designed properly.

Transactions help us manage such multi-operation workflows.

---

# 🧩 3. What Is a Transaction?

Let's understand this with an everyday example. 😊

Imagine you are purchasing a laptop online.

The system must:

1. Confirm that the product exists.
2. Check stock availability.
3. Reserve one unit.
4. Record the order.
5. Record the payment.
6. Confirm the purchase.

These operations together represent one logical business activity.

A database transaction allows multiple SQL operations to be grouped into a single transaction boundary.

Visualise it:

```text
             CUSTOMER PURCHASE
                    |
                    v
              BEGIN TRANSACTION
                    |
          +---------+---------+
          |         |         |
          v         v         v
       CHECK     RESERVE    CREATE
       STOCK      STOCK     ORDER
          |         |         |
          +---------+---------+
                    |
                    v
               RECORD PAYMENT
                    |
                    v
              ALL OPERATIONS
                 SUCCESS?
                /        \
               /          \
             YES           NO
              |             |
              v             v
           COMMIT        ROLLBACK
              |             |
              v             v
        SAVE CHANGES    UNDO CHANGES
```

This is a conceptual workflow.

The database transaction does not automatically guarantee that an external payment provider has completed a real-world payment; that requires additional distributed-system design, which we will discuss later.

## 3.1 Why Are Transactions Necessary?

Without transactions, related operations can leave partial results behind.

Consider:

```sql
UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 5000
WHERE account_id = 102;
```

These are two separate SQL statements.

If the first succeeds and the second fails, the first change may remain committed under ordinary autocommit execution.

A transaction groups them:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 5000
WHERE account_id = 102;

COMMIT;
```

Now the two updates belong to one transaction.

If the operation cannot be completed, the transaction can be rolled back.

## 3.2 Transaction Boundary

A transaction boundary marks the beginning and end of a logical unit of work.

```text
         TRANSACTION BOUNDARY
      ┌─────────────────────────┐
      │                         │
      │     SQL OPERATION 1     │
      │                         │
      │     SQL OPERATION 2     │
      │                         │
      │     SQL OPERATION 3     │
      │                         │
      └─────────────────────────┘
```

The transaction is completed using `COMMIT` or `ROLLBACK`.

---

# 🔐 4. ACID Properties — The Four Pillars of Reliable Transactions

ACID is one of the most important concepts in database management systems.

ACID stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Let's understand each using the same bank-transfer example. 🏦

## 4.1 Atomicity — All or Nothing

Imagine a transaction contains five operations.

Four succeed.

The fifth fails.

Should the database preserve the first four operations even though the overall task failed?

Usually, no.

Atomicity means that a transaction's effects are treated as an all-or-nothing unit.

Either the transaction commits successfully, or its transactional changes are rolled back.

Visualise:

```text
              TRANSACTION
                   |
          +--------+--------+
          |        |        |
          v        v        v
        STEP 1   STEP 2   STEP 3
          |        |        |
          +--------+--------+
                   |
                   v
              STEP 4 FAILS
                   |
                   v
               ROLLBACK
                   |
                   v
         TRANSACTIONAL CHANGES
             ARE UNDONE
```

### Example

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 5000
WHERE account_id = 102;

ROLLBACK;
```

After the rollback, neither update remains committed.

**Important:** A rollback does not reverse every possible external side effect.

For example, it cannot automatically reverse:

- An email already sent.
- An external payment already processed.
- A message already published to an external service.
- A file already written outside PostgreSQL.

Atomicity applies to the transactional database work, not automatically to the entire external world.

### Memory trick

Atomicity means:

**All together or none together.** 🧠

---

## 4.2 Consistency — Respect the Database Rules

Imagine the total amount of money across two bank accounts is ₹30,000.

Before the transfer:

\[
A + B = 30000
\]

After a transfer of ₹5,000:

\[
(A - 5000) + (B + 5000) = 30000
\]

The total should remain unchanged.

Consistency means that a transaction must preserve the database's defined integrity rules when moving from one valid committed state to another.

These rules may include:

- Primary keys.
- Foreign keys.
- Unique constraints.
- Check constraints.
- Application-enforced business invariants.
- Other transactional consistency requirements.

### Example

Suppose:

```sql
CREATE TABLE accounts (
    account_id INTEGER PRIMARY KEY,
    balance NUMERIC(12,2) NOT NULL
        CHECK(balance >= 0)
);
```

The CHECK constraint prevents a negative account balance from being committed.

If an update attempts to violate the constraint, PostgreSQL rejects it.

### Important distinction

The database cannot automatically understand every business rule.

For example, a CHECK constraint can ensure that one account balance is non-negative.

But ensuring that the sum of balances across several independent records remains equal to a particular amount requires appropriate transaction logic and possibly additional integrity mechanisms.

**Memory trick:**

Consistency means:

**The database moves from one valid state to another valid state.** 🛡️

---

## 4.3 Isolation — Transactions Should Not Interfere Incorrectly

Imagine two employees accessing the same product inventory.

The database shows one laptop remaining.

Employee A starts purchasing it.

At nearly the same time, Employee B also starts purchasing it.

Both see one available laptop.

Both attempt to purchase it.

What should happen?

We should not allow the system to accidentally sell the same last unit twice.

Isolation concerns how concurrent transactions interact and what each transaction can observe.

Visualise:

```text
             SHARED DATABASE
                    |
          +---------+---------+
          |                   |
          v                   v
      TRANSACTION A       TRANSACTION B
          |                   |
          v                   v
      READ STOCK           READ STOCK
          |                   |
          v                   v
      ATTEMPT UPDATE       ATTEMPT UPDATE
          |                   |
          +---------+---------+
                    |
                    v
            CONCURRENCY CONTROL
                    |
                    v
          CONSISTENT OUTCOME
```

PostgreSQL uses Multi-Version Concurrency Control (MVCC) together with locking and other concurrency mechanisms.

We will study these internals in Module 11.

### Isolation does not always mean transactions execute one after another

Multiple transactions can execute concurrently.

The database controls their interactions according to the configured isolation level and locking rules.

### Memory trick

Isolation means:

**Concurrent work must not create an invalid view or outcome.** 🔒

---

## 4.4 Durability — Committed Means Persistent

Imagine a bank transfer succeeds.

The database returns:

```text
COMMIT
```

Immediately afterward, the server loses power.

Should the committed transaction disappear?

No.

Durability means that once a transaction has successfully committed, its effects are designed to survive subsequent failures covered by the database's durability guarantees.

PostgreSQL uses Write-Ahead Logging (WAL) to support crash recovery and durability.

The simplified idea is:

```text
             TRANSACTION CHANGES
                    |
                    v
             WRITE-AHEAD LOG
                    |
                    v
            COMMIT RECORD
                    |
                    v
             DURABLE COMMIT
                    |
                    v
             ACKNOWLEDGEMENT
```

PostgreSQL's exact write and acknowledgement behaviour depends on configuration, synchronous commit settings, storage guarantees and replication configuration.

We will explore WAL in a later module.

### Memory trick

Durability means:

**Once committed, the transaction's effects should survive the failures covered by the durability configuration.** 💾

---

## 4.5 ACID Summary

| Property | Meaning | Simple example |
|---|---|---|
| Atomicity | All or nothing | Both account updates succeed or neither commits |
| Consistency | Preserve integrity rules | Account balance cannot become negative |
| Isolation | Control concurrent interaction | Two buyers cannot incorrectly purchase the same last item |
| Durability | Preserve committed changes | Committed transfer survives a server crash under the configured durability guarantees |

Remember this sentence:

**ACID makes database transactions reliable, consistent and predictable under failure and concurrency.** ❤️

---

# ⚙️ 5. PostgreSQL Transaction Commands

Now let's use actual SQL.

PostgreSQL provides several commands for transaction management.

The most important are:

| Command | Purpose |
|---|---|
| `BEGIN` | Start an explicit transaction |
| `START TRANSACTION` | Alternative transaction-start command |
| `COMMIT` | Commit the transaction |
| `ROLLBACK` | Abort the current transaction |
| `SAVEPOINT` | Create a rollback point |
| `ROLLBACK TO SAVEPOINT` | Roll back part of the transaction |
| `RELEASE SAVEPOINT` | Remove a savepoint |

Let's explore each.

## 5.1 BEGIN — Start a Transaction

```sql
BEGIN;
```

This begins an explicit transaction block.

You can also write:

```sql
START TRANSACTION;
```

## 5.2 COMMIT — Save the Transaction

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101;

COMMIT;
```

`COMMIT` successfully completes the transaction.

The transaction's changes become committed.

## 5.3 ROLLBACK — Cancel the Transaction

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101;

ROLLBACK;
```

The update is undone as part of the transaction rollback.

## 5.4 Autocommit — An Important PostgreSQL Behaviour

What happens if you execute a SQL statement without explicitly starting a transaction?

PostgreSQL operates each statement within a transaction.

For ordinary standalone SQL execution, the statement is automatically committed if it succeeds and rolled back if it fails.

This behaviour is commonly called autocommit in client tools and application drivers.

Example:

```sql
UPDATE students
SET age = 21
WHERE student_id = 101;
```

If executed as a standalone statement outside an explicit transaction block, it is committed automatically when successful.

You do not need to manually write `BEGIN` and `COMMIT` around every simple statement.

## 5.5 Explicit Transaction Example

```sql
BEGIN;

INSERT INTO students(
    student_id,
    name,
    age
)
VALUES (101, 'Aman', 20);

INSERT INTO enrolments(
    enrolment_id,
    student_id,
    course_name
)
VALUES (1, 101, 'DBMS');

COMMIT;
```

Both operations are part of one transaction.

If an error occurs and the transaction is rolled back, the successful earlier insert is not committed.

---

# 🔄 6. ROLLBACK — Recover From an Unsuccessful Operation

Imagine you are transferring money.

The first update succeeds.

The second update fails because the destination account does not exist.

The database must not commit only the first update.

Let's build a demonstration.

## 6.1 Create an Account Table

```sql
CREATE TABLE accounts (
    account_id INTEGER PRIMARY KEY,
    account_name TEXT NOT NULL,
    balance NUMERIC(12,2) NOT NULL
        CHECK(balance >= 0)
);
```

Insert accounts:

```sql
INSERT INTO accounts
VALUES
(101, 'Aman', 20000),
(102, 'Riya', 10000);
```

## 6.2 Start the Transaction

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 5000
WHERE account_id = 999;
```

The second update affects zero rows because account 999 does not exist.

Notice something important:

An UPDATE that affects zero rows is not automatically an SQL error.

The database may successfully execute the statement while changing no rows.

Therefore, the application or transaction logic must verify the expected row count.

## 6.3 Roll Back

```sql
ROLLBACK;
```

The first update is undone.

The balances return to their original committed values.

## 6.4 Verify

```sql
SELECT *
FROM accounts
ORDER BY account_id;
```

Expected result:

| account_id | account_name | balance |
|---:|---|---:|
| 101 | Aman | 20000.00 |
| 102 | Riya | 10000.00 |

This demonstrates atomicity.

---

# 🧩 7. SAVEPOINT — Undo Part of a Transaction

Sometimes we do not want to cancel the entire transaction.

Imagine an online order process:

1. Create an order.
2. Add an order item.
3. Attempt to add another optional item.
4. The optional item fails.
5. Continue with the original order.

We may want to undo only the operation after a particular point.

This is where a savepoint becomes useful.

## 7.1 What Is a Savepoint?

A savepoint is a named point inside a transaction to which you can roll back without aborting the entire transaction.

Visualise:

```text
              BEGIN
                |
                v
           OPERATION 1
                |
                v
          SAVEPOINT A
                |
                v
           OPERATION 2
                |
                v
           OPERATION 3
                |
                v
           ERROR OCCURS
                |
                v
       ROLLBACK TO A
                |
                v
        OPERATION 2 AND 3
          ARE UNDONE
                |
                v
           CONTINUE
                |
                v
             COMMIT
```

## 7.2 SQL Example

```sql
BEGIN;

INSERT INTO students
VALUES (201, 'Kabir', 21);

SAVEPOINT student_created;

INSERT INTO enrolments
VALUES (201, 201, 'DBMS');

ROLLBACK TO SAVEPOINT student_created;

COMMIT;
```

The student insert remains part of the transaction.

The enrolment insert is undone.

The transaction can still commit.

The example assumes suitable table definitions and that the inserted student and enrolment values satisfy their constraints.

## 7.3 RELEASE SAVEPOINT

After completing the operation, you can release the savepoint.

```sql
BEGIN;

INSERT INTO students
VALUES (202, 'Neha', 20);

SAVEPOINT checkpoint_one;

UPDATE students
SET age = 21
WHERE student_id = 202;

RELEASE SAVEPOINT checkpoint_one;

COMMIT;
```

Releasing a savepoint removes that named rollback point.

It does not independently commit the transaction.

## 7.4 Important Behaviour

`ROLLBACK TO SAVEPOINT` does not end the entire transaction.

The transaction remains active.

This is useful for controlled recovery inside a larger operation.

However, savepoints are not a replacement for designing proper transaction boundaries.

---

# 🚦 8. Transaction States — The Life of a Transaction

A transaction passes through different logical states.

Let's understand them using a simplified state machine.

```text
               BEGIN
                 |
                 v
               ACTIVE
                 |
         +-------+-------+
         |               |
         v               v
      COMMIT           ERROR
         |               |
         v               v
      COMMITTED       FAILED
                         |
                         v
                      ROLLBACK
                         |
                         v
                      ABORTED
```

These are simplified conceptual states.

A successful transaction reaches a committed state.

A failed transaction can enter an aborted state.

## 8.1 Active State

The transaction has started and is executing statements.

## 8.2 Failed State

An error has occurred that aborts the current transaction block.

In PostgreSQL, many statement errors inside an explicit transaction block leave the transaction in an aborted state.

Further ordinary SQL commands are rejected until the transaction is rolled back, or rolled back to a suitable savepoint.

## 8.3 Committed State

The transaction successfully completed using `COMMIT`.

## 8.4 Aborted State

The transaction was rolled back.

Its uncommitted transactional changes are discarded.

---

# 🚨 9. What Happens When a SQL Statement Fails?

This is a very important PostgreSQL behaviour.

Imagine:

```sql
BEGIN;

INSERT INTO students
VALUES (101, 'Aman');

INSERT INTO students
VALUES (101, 'Riya');

SELECT *
FROM students;

COMMIT;
```

Suppose `student_id` is a primary key.

The second insert violates the primary-key constraint.

PostgreSQL reports an error.

The transaction is now in an aborted state.

The following SELECT will not execute normally inside that failed transaction.

The COMMIT will not successfully commit the earlier insert.

You must roll back:

```sql
ROLLBACK;
```

Then the transaction is ended.

## 9.1 Recovering With a Savepoint

You can isolate a risky operation:

```sql
BEGIN;

INSERT INTO students
VALUES (101, 'Aman');

SAVEPOINT before_optional_insert;

INSERT INTO students
VALUES (101, 'Riya');

ROLLBACK TO SAVEPOINT before_optional_insert;

COMMIT;
```

The first insert can be committed.

The failed second insert is rolled back to the savepoint.

This is useful when a failure is expected and the larger transaction can safely continue.

**Important:** Do not use savepoints to hide unexpected integrity failures without investigating them.

---

# 🏦 10. Complete Bank Transfer — Professional Transaction Design

Now let's build a realistic bank transfer.

We need:

- A sender account.
- A receiver account.
- A positive transfer amount.
- Sufficient sender balance.
- Correct balance updates.
- A record of the transfer.

## 10.1 Create Accounts

```sql
CREATE TABLE accounts (
    account_id BIGINT PRIMARY KEY,
    account_name TEXT NOT NULL,
    balance NUMERIC(14,2) NOT NULL
        CHECK(balance >= 0)
);
```

Insert:

```sql
INSERT INTO accounts
VALUES
(101, 'Aman', 20000),
(102, 'Riya', 10000);
```

## 10.2 Create a Transfer History Table

```sql
CREATE TABLE transfers (
    transfer_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sender_id BIGINT NOT NULL REFERENCES accounts(account_id),
    receiver_id BIGINT NOT NULL REFERENCES accounts(account_id),
    amount NUMERIC(14,2) NOT NULL CHECK(amount > 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CHECK(sender_id <> receiver_id)
);
```

This table records completed transfer information.

## 10.3 Basic Transaction

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101
AND balance >= 5000;

UPDATE accounts
SET balance = balance + 5000
WHERE account_id = 102;

INSERT INTO transfers(sender_id, receiver_id, amount)
VALUES (101, 102, 5000);

COMMIT;
```

This demonstrates the grouping of related database operations.

However, a production implementation must verify that both account updates affected exactly one row.

It must also handle concurrency correctly.

We will improve this implementation next.

## 10.4 The Row-Count Problem

Imagine account 101 does not exist.

The first UPDATE changes zero rows.

But the second UPDATE may still succeed.

That could result in an incorrect transfer.

A production-quality transfer must verify the expected affected-row count and abort if the expected account is missing or insufficient funds exist.

## 10.5 A Safer PL/pgSQL Implementation

PostgreSQL's PL/pgSQL allows us to check how many rows were updated.

For example:

```sql
CREATE OR REPLACE PROCEDURE transfer_money(
    p_sender_id BIGINT,
    p_receiver_id BIGINT,
    p_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_rows INTEGER;
BEGIN
    IF p_amount <= 0 THEN
        RAISE EXCEPTION 'Transfer amount must be positive';
    END IF;

    IF p_sender_id = p_receiver_id THEN
        RAISE EXCEPTION 'Sender and receiver must differ';
    END IF;

    UPDATE accounts
    SET balance = balance - p_amount
    WHERE account_id = p_sender_id
      AND balance >= p_amount;

    GET DIAGNOSTICS v_rows = ROW_COUNT;

    IF v_rows <> 1 THEN
        RAISE EXCEPTION
            'Sender account missing or insufficient balance';
    END IF;

    UPDATE accounts
    SET balance = balance + p_amount
    WHERE account_id = p_receiver_id;

    GET DIAGNOSTICS v_rows = ROW_COUNT;

    IF v_rows <> 1 THEN
        RAISE EXCEPTION 'Receiver account does not exist';
    END IF;

    INSERT INTO transfers(sender_id, receiver_id, amount)
    VALUES (p_sender_id, p_receiver_id, p_amount);
END;
$$;
```

Call the procedure inside a transaction:

```sql
BEGIN;

CALL transfer_money(101, 102, 5000);

COMMIT;
```

If the procedure raises an exception, the transaction cannot simply continue as if everything succeeded.

The application should handle the error and roll back the transaction.

### Important production consideration

The procedure above illustrates atomicity and row-count validation, but concurrent transfers still require careful design.

For example, two transactions may attempt transfers involving the same accounts in opposite directions.

Locking accounts in a consistent order can help reduce deadlock risk.

We will explore locking and concurrency control in Module 11.

---

# 🧠 11. Transactions and Concurrency — When Two People Work at Once

Now imagine a product inventory system.

There is only one laptop left.

Two customers click Buy at almost the same time.

Both requests reach the database.

What happens?

This is a concurrency problem.

## 11.1 Concurrent Transactions

A concurrent transaction is a transaction executing during a time period that overlaps with another transaction.

For example:

```text
TIME
 |
 |  Transaction A       Transaction B
 |
 |  BEGIN               BEGIN
 |
 |  READ STOCK = 1      READ STOCK = 1
 |
 |  UPDATE STOCK = 0    UPDATE STOCK = 0
 |
 |  COMMIT              COMMIT
 |
 v
```

This is a simplified illustration of a dangerous application-level read-then-write workflow.

A proper concurrency-control strategy is needed to ensure that the system does not sell more stock than is available.

## 11.2 A Safer Atomic Inventory Update

Instead of reading the stock in one statement and updating it later, we can use a conditional UPDATE:

```sql
UPDATE products
SET stock = stock - 1
WHERE product_id = 501
AND stock > 0
RETURNING stock;
```

What happens?

- If stock is available, PostgreSQL updates the row.
- If stock is zero, no row is updated.
- The application checks whether a row was returned.

This combines the availability condition and stock modification in one database statement.

Under PostgreSQL's normal `READ COMMITTED` behaviour, concurrent updates to the same row are coordinated, and the condition is evaluated against the applicable row version after waiting when necessary.

For an order involving several related operations, execute the inventory update and order creation within one transaction.

Example:

```sql
BEGIN;

UPDATE products
SET stock = stock - 1
WHERE product_id = 501
AND stock > 0
RETURNING product_id;

-- Application verifies that exactly one row was returned.

INSERT INTO orders(order_id, product_id)
VALUES (1001, 501);

COMMIT;
```

If the inventory update returns no row, the application must not create the order and should roll back or otherwise abort the workflow.

**Engineering lesson:** Prefer atomic database operations over separate application-level reads and writes when the rule can be expressed in SQL. 🎯

---

# ⚔️ 12. Transaction Anomalies — What Can Go Wrong?

When multiple transactions execute concurrently, incorrect interactions can produce anomalies.

We will study these in detail in later modules, but you should know the terminology now.

## 12.1 Dirty Read

A dirty read occurs when one transaction reads uncommitted changes made by another transaction.

Example:

```text
Transaction A:
UPDATE balance = 5000

Transaction B:
READ balance = 5000

Transaction A:
ROLLBACK
```

Transaction B has observed a value that never became committed.

PostgreSQL does not allow dirty reads.

Even when `READ UNCOMMITTED` is requested, PostgreSQL behaves as `READ COMMITTED`.

## 12.2 Non-Repeatable Read

A non-repeatable read occurs when a transaction reads the same row twice and sees different committed values because another transaction modified it between those reads.

Example:

```text
Transaction A:
READ balance = 10000

Transaction B:
UPDATE balance = 8000
COMMIT

Transaction A:
READ balance = 8000
```

Under PostgreSQL `READ COMMITTED`, each statement obtains a new snapshot, so this can happen.

## 12.3 Phantom Read

A phantom read occurs when a transaction repeats a query and sees a different set of rows because another transaction inserted or deleted matching rows.

Example:

```sql
SELECT *
FROM students
WHERE age >= 20;
```

Another transaction inserts a student aged 22 and commits.

Repeating the query may return an additional row under `READ COMMITTED`.

## 12.4 Serialization Anomaly

A serialization anomaly occurs when concurrent transactions produce a result that cannot be explained by any valid serial execution order.

This is one reason stronger isolation levels exist.

PostgreSQL's `SERIALIZABLE` isolation level uses Serializable Snapshot Isolation techniques to detect dangerous concurrent patterns and abort transactions when necessary.

### Quick Comparison

| Anomaly | Basic meaning |
|---|---|
| Dirty read | Reading another transaction's uncommitted data |
| Non-repeatable read | Same row produces different committed values on repeated reads |
| Phantom read | Repeated query returns a different matching row set |
| Serialization anomaly | Concurrent result cannot be explained by a valid serial order |

Remember:

PostgreSQL's MVCC and isolation mechanisms determine which anomalies are possible under each isolation level.

We will study this deeply in Module 11.

---

# 🧪 13. Transaction Isolation Levels — A Preview

PostgreSQL supports these standard isolation-level names:

1. Read Uncommitted.
2. Read Committed.
3. Repeatable Read.
4. Serializable.

You can specify an isolation level:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;
```

Or:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL SERIALIZABLE;
```

PostgreSQL has important implementation details:

| Isolation level | PostgreSQL behaviour |
|---|---|
| READ UNCOMMITTED | Behaves as READ COMMITTED |
| READ COMMITTED | Each statement gets a fresh snapshot |
| REPEATABLE READ | Uses a transaction-level snapshot and prevents non-repeatable reads and phantoms in PostgreSQL |
| SERIALIZABLE | Adds serializability checks and may abort transactions |

Do not assume every database implements these levels identically.

In PostgreSQL, REPEATABLE READ is implemented using snapshot isolation and provides stronger phantom protection than the minimum SQL standard requirement.

SERIALIZABLE provides stronger guarantees but can produce serialization failures that applications must retry.

We will cover the internal mechanisms in Module 11.

---

# 💾 14. Durability and Write-Ahead Logging — How Does PostgreSQL Remember?

Imagine a transaction commits successfully.

Then the database server suddenly crashes.

How does PostgreSQL recover committed data?

One major mechanism is **Write-Ahead Logging**, commonly called WAL.

## 14.1 What Is WAL?

WAL is a logging mechanism that records changes in a durable log before the corresponding modified data pages must be written to their final table or index locations.

The core principle is:

**Write the log record before relying on the corresponding data-page write.**

Visualise:

```text
           DATABASE CHANGE
                  |
                  v
             WAL RECORD
                  |
                  v
          WAL DURABILITY RULE
                  |
                  v
          DATA PAGE WRITING
                  |
                  v
           NORMAL OPERATION
```

The exact order of operations is more detailed than this simplified diagram.

## 14.2 Why Is WAL Useful?

Suppose PostgreSQL modifies a database page in memory.

The system crashes before the modified page reaches its final disk location.

If the relevant WAL records are safely available, PostgreSQL can use them during crash recovery.

This helps restore the database to a consistent state.

## 14.3 Commit and WAL

A transaction's commit is associated with a WAL commit record.

PostgreSQL's durability behaviour depends on whether the required WAL records have been flushed according to the configured commit and replication settings.

Important configuration includes:

```sql
SHOW synchronous_commit;
```

And:

```sql
SHOW fsync;
```

These settings influence durability behaviour.

Do not disable durability-related settings on a production database without understanding the consequences.

## 14.4 Is WAL the Same as a Database Backup?

No. ❌

WAL supports crash recovery and can also support point-in-time recovery when combined with suitable base backups and archived WAL.

A backup strategy is a separate operational requirement.

We will study WAL, checkpoints, recovery and backups in later modules.

---

# 🧯 15. Deadlocks — When Transactions Wait for Each Other Forever

Imagine two people trying to enter two locked rooms.

Person A holds the key to Room 1 and wants Room 2.

Person B holds the key to Room 2 and wants Room 1.

Neither can proceed.

This is similar to a database deadlock. 😭

## 15.1 Database Deadlock Example

Suppose two accounts exist:

- Account 101.
- Account 102.

Transaction A:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 101;
```

Transaction B:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 102;
```

Now Transaction A tries:

```sql
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 102;
```

It waits because Transaction B holds a conflicting row lock.

Transaction B tries:

```sql
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 101;
```

It waits because Transaction A holds a conflicting row lock.

Now each transaction waits for the other.

This creates a deadlock cycle.

## 15.2 How Does PostgreSQL Handle It?

PostgreSQL detects deadlocks.

When it detects a deadlock, it aborts one transaction so that the other can proceed.

The application must handle the error and retry the aborted transaction when appropriate.

## 15.3 How Can We Reduce Deadlocks?

One useful technique is to acquire locks in a consistent order.

For example:

Always update the account with the smaller ID first.

Then update the account with the larger ID.

This reduces the possibility of opposite lock acquisition orders.

Other useful practices include:

- Keep transactions short.
- Avoid unnecessary locks.
- Access shared resources in a consistent order.
- Handle deadlock errors.
- Use retry logic where appropriate.

**Important:** Deadlocks are not always caused by incorrect SQL; they can arise from legitimate concurrent operations with conflicting lock orders.

---

# 🧰 16. Practical PostgreSQL Transaction Commands

Keep these commands ready.

| Command | Purpose |
|---|---|
| `BEGIN` | Start transaction |
| `COMMIT` | Commit transaction |
| `ROLLBACK` | Abort transaction |
| `SAVEPOINT` | Create rollback point |
| `ROLLBACK TO SAVEPOINT` | Undo work after savepoint |
| `RELEASE SAVEPOINT` | Remove savepoint |
| `SET TRANSACTION` | Configure current transaction characteristics |
| `SET TRANSACTION ISOLATION LEVEL` | Set isolation level |
| `SHOW transaction_isolation` | Inspect current isolation level |

Example:

```sql
BEGIN;

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT *
FROM accounts;

COMMIT;
```

The isolation level must be configured at an appropriate point in the transaction, before the transaction performs queries or modifications that prevent changing its characteristics.

Inspect the current default:

```sql
SHOW default_transaction_isolation;
```

Inspect the current transaction isolation:

```sql
SHOW transaction_isolation;
```

---

# 🧪 17. Practical Engineering Lab — Transaction Behaviour

Let's create a dedicated lab.

## 17.1 Create a Lab Schema

```sql
CREATE SCHEMA transaction_lab;

SET search_path TO transaction_lab, public;
```

## 17.2 Create Accounts

```sql
CREATE TABLE accounts (
    account_id INTEGER PRIMARY KEY,
    account_name TEXT NOT NULL,
    balance NUMERIC(12,2) NOT NULL
        CHECK(balance >= 0)
);
```

Insert:

```sql
INSERT INTO accounts
VALUES
(101, 'Aman', 20000),
(102, 'Riya', 10000),
(103, 'Rahul', 15000);
```

## 17.3 Test COMMIT

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 102;

COMMIT;
```

Verify:

```sql
SELECT *
FROM accounts
ORDER BY account_id;
```

## 17.4 Test ROLLBACK

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 500
WHERE account_id = 102;

ROLLBACK;
```

Verify that the committed balances remain unchanged.

## 17.5 Test SAVEPOINT

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 101;

SAVEPOINT checkpoint_one;

UPDATE accounts
SET balance = balance + 100
WHERE account_id = 102;

ROLLBACK TO SAVEPOINT checkpoint_one;

COMMIT;
```

Observe which changes remain committed.

## 17.6 Test Constraint Failure

```sql
BEGIN;

UPDATE accounts
SET balance = -500
WHERE account_id = 101;

COMMIT;
```

The CHECK constraint rejects the invalid update.

The transaction becomes aborted.

Execute:

```sql
ROLLBACK;
```

## 17.7 Test Isolation Configuration

```sql
BEGIN TRANSACTION
ISOLATION LEVEL REPEATABLE READ;

SHOW transaction_isolation;

COMMIT;
```

Then try:

```sql
BEGIN TRANSACTION
ISOLATION LEVEL SERIALIZABLE;

SHOW transaction_isolation;

COMMIT;
```

Observe the isolation-level setting.

## 17.8 Clean Up

Only execute this when you no longer need the experiment.

```sql
DROP SCHEMA transaction_lab CASCADE;
```

---

# 🏢 18. Industry Case Study — Online Payment System

Imagine you are developing a payment system for an online store.

A customer purchases a product worth ₹4,000.

The application must:

1. Create an order.
2. Reserve stock.
3. Record the payment status.
4. Update the order status.
5. Store an audit event.

A failure during these steps can create serious problems.

## Scenario A — Order Created, Stock Not Reserved

The customer receives an order confirmation, but another customer buys the same last item.

This creates an overselling problem.

## Scenario B — Payment Recorded, Order Missing

The payment service reports success, but the database transaction fails before the order is committed.

The customer may be charged without a corresponding order.

## Scenario C — Application Retries a Request

The application times out and retries the same payment request.

Without duplicate-request protection, the system might process the same payment twice.

## Engineering Approach

A reliable system should consider:

- Database transactions for related database changes.
- Conditional inventory updates.
- Unique idempotency keys.
- Correct transaction boundaries.
- Payment-provider reconciliation.
- Durable event recording.
- Retry handling.
- Monitoring and audit logs.

### Important distributed-systems distinction

A PostgreSQL transaction cannot automatically make an external payment provider part of the same ACID transaction.

For example:

```text
POSTGRESQL DATABASE
          |
          v
    CREATE ORDER
          |
          v
    PAYMENT PROVIDER
          |
          v
    EXTERNAL PAYMENT
```

The payment provider operates independently.

A production architecture may use:

- Idempotency keys.
- Transactional outbox patterns.
- Reconciliation jobs.
- Sagas or compensating actions.
- Durable payment state machines.

These mechanisms help coordinate workflows across independent systems.

We will explore these ideas when our curriculum reaches distributed systems and production database engineering.

---

# ⚠️ 19. Common Transaction Mistakes

| Mistake | Why it is wrong | Better approach |
|---|---|---|
| Updating related records without a transaction | Partial changes may remain committed | Group related database operations |
| Forgetting COMMIT | Changes remain uncommitted until transaction completion | Commit successful work |
| Forgetting ROLLBACK after errors | PostgreSQL transaction may remain aborted | Roll back the transaction |
| Assuming UPDATE always changes one row | It may affect zero rows | Check affected-row count |
| Keeping transactions open too long | Holds resources and can interfere with other transactions | Keep transaction boundaries short |
| Treating database rollback as external rollback | External actions cannot automatically be undone | Use distributed workflow patterns |
| Ignoring deadlocks | Transactions can be aborted | Use consistent lock ordering and retries |
| Assuming ACID automatically validates every business rule | Some rules need explicit enforcement | Define integrity rules carefully |
| Assuming COMMIT guarantees external replication | Durability depends on configuration and replication settings | Understand synchronous replication requirements |

---

# 🎓 20. AKTU Semester Examination Preparation

This module is central to transaction-management concepts in DBMS.

## Important Definitions

**1. What is a transaction?**

A transaction is a logical unit of database operations that is executed as a single unit of work.

**2. What is atomicity?**

Atomicity ensures that a transaction's database changes are treated as all or nothing.

**3. What is consistency?**

Consistency ensures that transactions preserve the database's defined integrity rules.

**4. What is isolation?**

Isolation controls how concurrent transactions interact and observe one another's changes.

**5. What is durability?**

Durability ensures that committed transaction effects survive failures covered by the database's durability configuration.

**6. What is a savepoint?**

A savepoint is a named point inside a transaction to which partial rollback is possible.

## Important Questions

1. Define a transaction and explain its characteristics.
2. Explain ACID properties with examples.
3. Differentiate COMMIT and ROLLBACK.
4. Explain savepoints with SQL syntax.
5. Explain transaction states.
6. What is a deadlock?
7. Explain the importance of concurrency control.
8. Explain Write-Ahead Logging and its role in durability.

## Diagram Practice

Practise drawing:

- ACID properties.
- Transaction lifecycle.
- Transaction commit and rollback.
- Savepoint recovery.
- Concurrent transaction execution.
- Deadlock cycle.
- WAL-based recovery concept.

**Examination advice:** ACID is frequently tested through definitions and scenarios, so practise explaining each property using a real-world example rather than memorising only its expansion. ✍️

---

# 🧠 21. GATE Preparation — Logical Reasoning

Focus on these concepts:

| Concept | Required understanding |
|---|---|
| ACID | Correctness and reliability properties |
| Transaction boundaries | BEGIN, COMMIT and ROLLBACK |
| Savepoints | Partial rollback |
| Concurrent execution | Interleaving of transactions |
| Dirty reads | Uncommitted data visibility |
| Non-repeatable reads | Changing values across repeated reads |
| Phantom reads | Changing result sets |
| Deadlocks | Circular waiting |
| Isolation levels | Permitted concurrent behaviours |
| WAL | Recovery and durability |

### Question 1 — Atomicity

A transaction contains three operations.

The first two succeed, but the third fails and the transaction is rolled back.

Which ACID property is demonstrated?

**Answer: Atomicity.**

### Question 2 — Durability

A transaction commits successfully.

The server subsequently crashes.

Which ACID property concerns the preservation of the committed changes?

**Answer: Durability.**

### Question 3 — Savepoints

A transaction contains five operations.

A savepoint is created after operation two.

The transaction rolls back to that savepoint.

Which operations are undone?

**Answer:** Operations performed after the savepoint are undone, while earlier transactional changes remain available to the transaction.

### Question 4 — PostgreSQL Isolation

Which isolation level does PostgreSQL use when `READ UNCOMMITTED` is requested?

**Answer:** PostgreSQL behaves as `READ COMMITTED`.

---

# 🧪 22. Independent Engineering Challenges

Now the tutor is stepping aside. 😎

You must demonstrate that you can design transaction-safe workflows.

### Challenge A — Bank Transfer

Create two accounts.

Transfer money using a transaction.

Verify:

- Sender balance decreases.
- Receiver balance increases.
- Total money remains unchanged.
- Failed transfers do not leave partial changes.

### Challenge B — Insufficient Balance

Attempt to transfer more money than the sender owns.

Design the SQL workflow so that the transfer fails safely.

### Challenge C — Missing Receiver

Attempt to transfer money to a non-existent account.

Verify that the sender's money is not lost.

### Challenge D — Savepoint Recovery

Create a transaction with three operations.

Place a savepoint after the first operation.

Cause the third operation to fail.

Recover using the savepoint and explain the resulting state.

### Challenge E — Inventory Protection

Create an inventory table.

Use a conditional UPDATE to prevent stock from becoming negative.

Return the updated stock value.

### Challenge F — Two-Session Experiment

Open two PostgreSQL sessions.

Use separate transactions to update the same account.

Observe how one transaction interacts with the other.

Record:

- Which session waits.
- Which session commits.
- Which values become visible.
- What happens when a transaction rolls back.

### Challenge G — Transaction Failure Report

Simulate a transaction failure.

Write a report containing:

1. Initial database state.
2. Operations attempted.
3. Failure encountered.
4. Transaction state.
5. Recovery action.
6. Final database state.
7. Evidence from SQL queries.

---

# 🏆 23. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Transaction fundamentals | Explain why transactions are necessary |
| ACID | Explain all four properties with examples |
| Transaction commands | Use BEGIN, COMMIT and ROLLBACK |
| Savepoints | Recover from partial transaction failures |
| Transaction states | Explain active, failed, committed and aborted states |
| Error handling | Recover from PostgreSQL transaction failures |
| Bank transfer | Build a transaction-safe transfer workflow |
| Inventory | Prevent negative stock through atomic updates |
| Concurrency | Explain why simultaneous transactions need coordination |
| Isolation | Explain the four isolation-level names |
| Deadlocks | Explain circular waiting and recovery |
| Durability | Explain WAL's role in crash recovery |
| Industry workflows | Distinguish database transactions from external-system coordination |

**Mastery rule:** If you can write `BEGIN` and `COMMIT` but cannot explain what happens when an application crashes halfway through a transaction, you have not mastered this module yet. 🧠

---

# 🔗 24. Knowledge Bridge — What Comes Next?

We have learned how PostgreSQL groups operations into transactions.

But now a much deeper question appears.

**How does PostgreSQL allow multiple transactions to work on the same database without unnecessarily blocking one another?** 🤔

Imagine:

- Transaction A reads an account.
- Transaction B updates that account.
- Transaction C reads the account at the same time.
- Transaction D tries to delete a related record.

PostgreSQL must coordinate these operations.

It needs to answer:

- Which version of a row should a transaction see?
- When should a transaction wait?
- When should a transaction be aborted?
- How are locks acquired and released?
- How are concurrent updates controlled?
- What exactly does each isolation level guarantee?

These questions take us into the internals of PostgreSQL concurrency control.

## Next Module 11

**PostgreSQL Concurrency Control, MVCC, Transaction Isolation and Locking Fundamentals**

We will explore:

1. Why concurrency control is necessary.
2. Multi-Version Concurrency Control (MVCC).
3. Tuple versions.
4. Transaction IDs and visibility.
5. Snapshots.
6. READ COMMITTED.
7. REPEATABLE READ.
8. SERIALIZABLE.
9. Row-level locks.
10. Table-level locks.
11. Lock modes.
12. Deadlocks and lock monitoring.
13. Real concurrent-session experiments.
14. Performance and concurrency trade-offs.

---

# ❤️ Final Thought — Transactions Are the Database's Promise

Imagine your database as a bank. 🏦

- Atomicity promises that a transfer will not be half-completed. 🤝
- Consistency promises that database rules remain respected. 🛡️
- Isolation coordinates simultaneous operations. 🔒
- Durability protects committed work against failures covered by the configured recovery guarantees. 💾

These four properties form the foundation of reliable transactional database systems.

A database engineer must think beyond:

"Did my SQL query execute?"

The more important questions are:

"Did the complete business operation succeed?"

"Did the database preserve correctness?"

"What happens if the application crashes?"

"What happens if another user performs the same operation simultaneously?"

That is the mindset we are building. 🧠

**Remember: A successful SQL statement is not necessarily a successful business transaction.** 😎🚀
