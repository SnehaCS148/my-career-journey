# 🍃 MongoDB L3 — Module 03
# Transactions, Concurrency and Locking Failure Engineering 🔐

> 🎯 **Mission:** Understand database concurrency, atomicity, isolation, transactions, read and write concerns, WiredTiger concurrency control, write conflicts, transaction retries and production failure investigation. 🧠

---

# 1. 🧠 Welcome to the World of Concurrent Databases!

Imagine ek bank hai jahan 10,000 customers simultaneously transactions kar rahe hain. 🏦

Koi money transfer kar raha hai. 💸

Koi balance check kar raha hai. 👀

Koi payment receive kar raha hai. 💰

Koi account update kar raha hai. 📝

Ab ek interesting problem socho. 🤔

Suppose Aman ke bank account mein ₹5,000 hain. 💵

Aman simultaneously do transactions execute karta hai:

- Transaction A: ₹3,000 transfer.
- Transaction B: ₹2,000 transfer.

Agar database operations properly coordinate na hon, toh incorrect balance calculate ho sakta hai. 😵‍💫

Database ko ensure karna hai ki operations correct rules follow karein, even when many operations execute simultaneously. 🛡️

**This is the world of concurrency control and transaction engineering.** 🔥

## 1.1 What Is Concurrency?

Concurrency means multiple operations make progress during overlapping periods of time. ⚙️

Imagine:

```text
TIME ------------------------------------------------>

USER A:  READ ------ UPDATE ------ WRITE
USER B:       READ ------ UPDATE ------ WRITE
USER C:  READ ----------- READ ------ WRITE
```

Multiple operations overlap.

They may access the same documents, different documents or shared database resources.

## 1.2 Concurrency vs Parallelism

These terms are related but different. 🧠

| Concurrency | Parallelism |
|---|---|
| Multiple tasks make progress during overlapping periods | Multiple tasks execute at the same time |
| Focuses on coordination | Focuses on simultaneous execution |
| Can exist on one CPU through scheduling | Requires simultaneous execution resources |

A database can support concurrent operations even when the underlying system has limited CPU resources.

## 1.3 Why Concurrency Is Difficult

Because operations may:

- Read data while another operation modifies it.
- Update the same document.
- Depend on values changed by another operation.
- Hold resources while waiting.
- Fail because of write conflicts.
- Need retries.
- Require consistent multi-document behaviour.

🧠 The database must balance correctness, performance and availability.

---

# 2. 🍕 A Real-Life Analogy — Shared Pizza Problem

Imagine three friends share one pizza. 🍕

There are eight slices.

```text
          🍕 PIZZA
       8 SLICES TOTAL
```

Friend A counts eight slices.

Friend B also counts eight slices.

Friend A takes three slices.

Friend B, using the old information, assumes eight slices still exist and takes four.

Now the two friends have acted using outdated information. 😂

This resembles certain concurrency problems where operations make decisions based on data that changes before their operations finish.

Database systems need mechanisms to coordinate such operations.

---

# 3. 🔍 The Lost Update Problem

One of the most important concurrency problems is the lost update.

Suppose an account balance is ₹1,000.

Two operations attempt to modify it.

Transaction A wants to add ₹200.

Transaction B wants to subtract ₹100.

## 3.1 Incorrect Scenario

```text
INITIAL BALANCE = ₹1,000

        TRANSACTION A       TRANSACTION B
              |                   |
              v                   v
         READ 1000           READ 1000
              |                   |
              v                   v
        CALCULATE 1200      CALCULATE 900
              |                   |
              v                   v
         WRITE 1200          WRITE 900
              |                   |
              +---------+---------+
                        |
                        v
                FINAL BALANCE
                   ₹900
```

The expected balance is:

\[
1000 + 200 - 100 = 1100
\]

But the final balance becomes ₹900 in this simplified unsafe read-modify-write example.

The addition operation has effectively been lost. 😵

## 3.2 How Can We Prevent It?

One approach is to use an atomic conditional update.

Example:

```javascript
db.accounts.updateOne(
    {
        _id: "account-101",
        balance: {
            $gte: 100
        }
    },
    {
        $inc: {
            balance: -100
        }
    }
)
```

MongoDB provides atomicity for individual document writes.

The filter and update are applied as one atomic single-document operation.

This means the condition is evaluated as part of the update rather than relying on an unsafe separate application-level read followed by a write.

🧠 This is an extremely important engineering principle:

**Prefer atomic database operations over application-side read-modify-write sequences when the operation can be expressed atomically.**

---

# 4. 🔐 What Is a Database Transaction?

A transaction is a logical unit of work consisting of one or more database operations.

The goal is to ensure that the operations follow defined correctness and durability rules.

Imagine transferring ₹500 from Account A to Account B.

Two changes are required:

1. Deduct ₹500 from Account A.
2. Add ₹500 to Account B.

Both operations belong to one logical business operation.

```text
          MONEY TRANSFER
                 |
          +------+------+
          |             |
          v             v
       ACCOUNT A     ACCOUNT B
        - ₹500         + ₹500
          |             |
          +------+------+
                 |
                 v
           TRANSACTION
              RESULT
```

What if the first operation succeeds but the second fails?

The system could leave money missing.

A transaction provides a way to coordinate these changes atomically.

---

# 5. 🏆 ACID Properties — The Four Rules of Transactions

ACID is one of the most important concepts in database engineering.

ACID stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Let's understand them using a bank-transfer example. 🏦

## 5.1 Atomicity — All or Nothing

Atomicity means a transaction's operations are treated as one logical unit.

Either the transaction commits successfully, or its changes are aborted according to transaction semantics.

Example:

```text
TRANSFER ₹500

STEP 1: Deduct ₹500 from A
STEP 2: Add ₹500 to B

        BOTH SUCCEED
              |
              v
           COMMIT

        ONE FAILS
              |
              v
           ABORT
```

The objective is to prevent a partially completed transfer from being committed as a successful transaction.

## 5.2 Consistency — Preserve Valid Rules

Consistency means a transaction should preserve the application's and database's defined integrity rules.

Suppose:

```text
Account A = ₹1,000
Account B = ₹2,000
```

Total:

\[
1000 + 2000 = 3000
\]

After transferring ₹500:

```text
Account A = ₹500
Account B = ₹2,500
```

Total:

\[
500 + 2500 = 3000
\]

The total remains unchanged.

However, MongoDB does not automatically know every business rule.

The application and database schema must enforce the appropriate constraints.

## 5.3 Isolation — Control Concurrent Interference

Isolation concerns how concurrent transactions interact and what data they can observe.

Imagine two transactions modifying related information.

Isolation mechanisms help prevent invalid observations and unwanted interference according to the selected isolation semantics.

## 5.4 Durability — Committed Changes Survive Failures

Durability means successfully committed transaction changes are preserved according to the configured durability guarantees.

MongoDB's write concern and journaling behaviour are important here.

The exact guarantee depends on configuration and deployment topology.

## 5.5 ACID Summary

| Property | Meaning | Bank Example |
|---|---|---|
| Atomicity | All or nothing | Both account updates succeed together |
| Consistency | Preserve defined rules | Total balance remains correct |
| Isolation | Control concurrent interaction | Transactions do not produce invalid observations |
| Durability | Preserve committed changes | Successful transfer survives supported failures |

🧠 ACID is not a magic feature that automatically fixes incorrect application logic. Business invariants still need to be designed and enforced.

---

# 6. 🧩 MongoDB Atomicity — One Document vs Multiple Documents

This distinction is extremely important.

MongoDB provides atomicity at the single-document level.

That means an individual document write is atomic.

Example:

```javascript
db.students.updateOne(
    {
        _id: 101
    },
    {
        $set: {
            semester: 4,
            active: true
        },
        $inc: {
            completedLessons: 1
        }
    }
)
```

The update to this one document is atomic.

Other operations do not observe a partially applied version of that single-document update.

## 6.1 Multi-Document Operations

Now imagine:

```text
DOCUMENT A
   |
   v
UPDATE A

DOCUMENT B
   |
   v
UPDATE B

DOCUMENT C
   |
   v
UPDATE C
```

If your application requires all three document changes to succeed or fail together, you may need a multi-document transaction.

## 6.2 Important Distinction

| Operation | Atomicity |
|---|---|
| Update one document | Atomic |
| Update multiple fields in one document | Atomic |
| Update several documents individually | Not one shared atomic transaction by default |
| Multi-document transaction | Atomic transaction semantics across participating operations |

🧠 A database engineer should first ask whether the data model can express a business operation as one atomic document update.

Transactions are powerful, but they introduce additional coordination and operational costs.

---

# 7. 🔄 MongoDB Multi-Document Transactions

MongoDB supports transactions across multiple documents and collections in supported deployment configurations.

A multi-document transaction requires a replica set or sharded cluster.

A standalone MongoDB server does not support multi-document transactions.

This is an important setup requirement. ⚠️

## 7.1 Transaction Lifecycle

```text
            START SESSION
                  |
                  v
          START TRANSACTION
                  |
                  v
          EXECUTE OPERATION 1
                  |
                  v
          EXECUTE OPERATION 2
                  |
                  v
          EXECUTE OPERATION 3
                  |
                  v
          VALIDATE SUCCESS
                  |
            +-----+-----+
            |           |
            v           v
          COMMIT       ABORT
            |           |
            v           v
        SUCCESS       ROLLBACK
```

## 7.2 Basic Transaction Example in mongosh

Assume your MongoDB deployment is a replica set or sharded cluster.

```javascript
const session = db.getMongo().startSession();

const sessionDb = session.getDatabase("bank");

try {
    session.startTransaction();

    sessionDb.accounts.updateOne(
        {
            _id: "A"
        },
        {
            $inc: {
                balance: -500
            }
        }
    );

    sessionDb.accounts.updateOne(
        {
            _id: "B"
        },
        {
            $inc: {
                balance: 500
            }
        }
    );

    session.commitTransaction();

    print("Transaction committed");

} catch (error) {
    session.abortTransaction();

    print("Transaction aborted");

    throw error;

} finally {
    session.endSession();
}
```

This is a teaching example.

A production implementation must also validate that the debit operation actually matched the expected account and had sufficient balance.

It must handle transaction errors, retries, insufficient funds and idempotency correctly.

## 7.3 Why Sessions Matter

A session represents a logical sequence of operations between a client and MongoDB.

Transactions execute within sessions.

Sessions also support other MongoDB behaviours, including causal consistency features.

---

# 8. 🐍 Python Transaction Engineering with PyMongo

Let's implement the same idea in Python.

```python
from pymongo import MongoClient
from pymongo.errors import PyMongoError

client = MongoClient(
    "mongodb://localhost:27017"
)

db = client.bank
accounts = db.accounts

def transfer_money(
    sender_id,
    receiver_id,
    amount
):
    if amount <= 0:
        raise ValueError(
            "Transfer amount must be positive"
        )

    def transaction(session):
        debit = accounts.update_one(
            {
                "_id": sender_id,
                "balance": {
                    "$gte": amount
                }
            },
            {
                "$inc": {
                    "balance": -amount
                }
            },
            session=session
        )

        if debit.modified_count != 1:
            raise ValueError(
                "Insufficient funds or account unavailable"
            )

        credit = accounts.update_one(
            {
                "_id": receiver_id
            },
            {
                "$inc": {
                    "balance": amount
                }
            },
            session=session
        )

        if credit.matched_count != 1:
            raise ValueError(
                "Receiver account not found"
            )

    try:
        with client.start_session() as session:
            session.with_transaction(transaction)

        return {
            "success": True,
            "message": "Transfer completed"
        }

    except (PyMongoError, ValueError) as error:
        return {
            "success": False,
            "message": str(error)
        }
```

## 8.1 Important Production Considerations

This example introduces several engineering ideas:

- Validate transfer amount.
- Use a conditional debit.
- Verify that the sender account was updated.
- Verify that the receiver exists.
- Perform both changes in one transaction.
- Handle errors.
- Use the driver's transaction helper.

But it is not yet a complete financial transfer service.

A production system also needs:

- Authentication and authorisation.
- Idempotency keys.
- Transaction auditing.
- Currency precision rules.
- Duplicate-request protection.
- Proper business validation.
- Retry-safe external workflows.
- Operational monitoring.

Never store real financial amounts using floating-point arithmetic without an appropriate monetary representation strategy.

---

# 9. ⚠️ Transaction Retry — The Hidden Danger

This is one of the most important advanced concepts.

MongoDB transaction helpers can retry certain transaction operations when retryable transaction errors occur.

That means a transaction callback may execute more than once.

Imagine this code:

```python
def transaction(session):
    accounts.update_one(
        {
            "_id": "A"
        },
        {
            "$inc": {
                "balance": -100
            }
        },
        session=session
    )

    send_payment_notification()
```

What happens if the callback is retried?

The notification may be sent more than once.

This is dangerous. 😵‍💫

## 9.1 Never Put Unprotected External Side Effects Inside Retryable Transaction Callbacks

Examples of external side effects:

- Sending emails.
- Sending SMS.
- Charging a payment gateway.
- Publishing a message.
- Calling another API.
- Triggering an external workflow.

The transaction callback should contain database operations that can safely be retried according to the driver's transaction semantics.

## 9.2 Better Design — Transactional Outbox Pattern

One approach is to store a notification event inside the same database transaction.

```text
             TRANSACTION
                  |
          +-------+-------+
          |               |
          v               v
      ACCOUNT UPDATE   OUTBOX EVENT
          |               |
          +-------+-------+
                  |
                  v
               COMMIT
                  |
                  v
           OUTBOX WORKER
                  |
                  v
         SEND NOTIFICATION
```

Now the business state and notification intent are recorded atomically.

A separate worker processes the outbox event.

The worker should be designed for at-least-once processing with deduplication or idempotent delivery handling.

This does not automatically guarantee exactly-once delivery to an external service.

---

# 10. 🧠 What Is Idempotency?

Idempotency means repeating the same logical operation does not produce an additional unintended effect.

Imagine clicking a payment button twice.

Without protection:

```text
CLICK 1 -> ₹500 deducted
CLICK 2 -> ₹500 deducted again
```

With a suitable idempotency design:

```text
CLICK 1 -> Transaction accepted
CLICK 2 -> Existing result returned
```

## 10.1 Example Idempotency Record

```javascript
{
    _id: "payment-request-123",
    status: "completed",
    amount: 500,
    senderId: "A",
    receiverId: "B"
}
```

The request identifier should have a uniqueness guarantee.

A retry with the same request identifier should not create a second logical transfer.

## 10.2 Why Idempotency Matters

It helps protect against:

- Network retries.
- Duplicate HTTP requests.
- Client timeouts.
- Worker restarts.
- Message redelivery.
- Transaction callback retries.

Idempotency is a fundamental concept in reliable distributed applications.

---

# 11. 👀 Read Concern — What Data Can a Read Observe?

Now we enter an important MongoDB consistency concept.

Read concern controls the consistency and isolation properties of data returned by read operations.

Different read concerns provide different guarantees.

Common read concern levels include:

- `local`
- `available`
- `majority`
- `linearizable`
- `snapshot`

The availability and behaviour of specific read concerns depend on operation type and deployment topology.

## 11.1 Read Concern: Local

`local` returns data from the node's local view.

It does not guarantee that the returned data has been acknowledged by a majority of replica-set members.

A local read from a secondary may reflect replication state that differs from the primary.

## 11.2 Read Concern: Majority

`majority` returns data acknowledged by a majority of replica-set members.

This is useful when the application needs stronger guarantees around majority-committed data.

It does not mean that the application has read from every replica-set member.

## 11.3 Read Concern: Snapshot

`snapshot` provides a consistent snapshot of data for supported operations and transaction contexts.

It is especially important for understanding multi-document transactions.

## 11.4 Read Concern: Linearizable

`linearizable` provides stronger real-time ordering guarantees for supported primary reads.

It has specific restrictions and performance implications.

It should not be treated as a default setting for every application.

## 11.5 Read Concern Comparison

| Read Concern | Main Idea |
|---|---|
| `local` | Read the node's local data view |
| `available` | Return available data without majority-commit guarantees |
| `majority` | Read majority-committed data |
| `snapshot` | Read from a consistent snapshot |
| `linearizable` | Strong real-time ordering for supported reads |

---

# 12. ✍️ Write Concern — When Is a Write Acknowledged?

Write concern determines the acknowledgement requirements for write operations.

Imagine submitting an assignment.

You may want:

- Confirmation that it reached the teacher's computer.
- Confirmation that it was saved.
- Confirmation that several copies exist.

These are different acknowledgement requirements.

MongoDB write concern lets applications specify the required acknowledgement level.

## 12.1 Common Write Concern Values

### `w: 1`

The write is acknowledged by the primary.

```javascript
db.students.insertOne(
    {
        name: "Aman"
    },
    {
        writeConcern: {
            w: 1
        }
    }
)
```

### `w: "majority"`

The write waits for acknowledgement from a majority of the replica set according to the configured semantics.

```javascript
db.students.insertOne(
    {
        name: "Aman"
    },
    {
        writeConcern: {
            w: "majority"
        }
    }
)
```

### `j: true`

Requests journal acknowledgement according to the deployment's journaling configuration and supported semantics.

```javascript
db.students.insertOne(
    {
        name: "Aman"
    },
    {
        writeConcern: {
            w: 1,
            j: true
        }
    }
)
```

Exact behaviour depends on MongoDB version, storage configuration and topology.

## 12.2 Write Concern Trade-Off

```text
         STRONGER ACKNOWLEDGEMENT
                    |
                    v
            MORE CONFIDENCE
                    |
                    v
          POSSIBLE EXTRA LATENCY
```

A stronger acknowledgement requirement may increase latency.

But choosing weaker acknowledgement requirements without understanding the data-loss implications is dangerous.

---

# 13. 🧭 Read Preference — Which Replica Should Serve the Read?

MongoDB replica sets can contain multiple members.

Read preference controls how eligible replica-set members are selected for reads.

Common modes include:

- `primary`
- `primaryPreferred`
- `secondary`
- `secondaryPreferred`
- `nearest`

## 13.1 Primary

Reads go to the primary.

```text
       APPLICATION
            |
            v
          PRIMARY
```

This is the default read preference.

## 13.2 Secondary

Reads are directed to eligible secondary members.

```text
       APPLICATION
            |
       +----+----+
       |         |
       v         v
    SECONDARY SECONDARY
```

Secondary reads can distribute read workload, but they may return stale data because replication is asynchronous.

## 13.3 Important Difference

Read preference and read concern are not the same thing.

| Read Preference | Read Concern |
|---|---|
| Selects where a read is routed | Controls the consistency guarantees of returned data |
| Concerns server selection | Concerns data visibility |
| Primary/secondary choices | Local/majority/snapshot choices |

🧠 A database engineer must reason about both together.

---

# 14. 🔒 WiredTiger Concurrency Control

Remember Module 01?

We studied WiredTiger as MongoDB's storage engine.

Now let's understand its concurrency responsibilities.

WiredTiger supports concurrent operations through mechanisms including:

- Optimistic concurrency control.
- Multi-version concurrency control.
- Transaction management.
- Locking.
- Conflict detection.

The exact internal implementation is version-dependent.

## 14.1 What Is Locking?

A lock is a coordination mechanism used to control access to shared resources.

Imagine a classroom with one teacher checking exam papers.

Only one student can use the teacher's private desk at a time. 😄

The desk is a shared resource.

Similarly, database operations may need coordinated access to shared resources.

## 14.2 MongoDB Locking Hierarchy

MongoDB has locking at different resource levels.

Conceptually, these may include:

- Global.
- Database.
- Collection.
- Other internal resources.

Modern MongoDB also uses storage-engine-level concurrency mechanisms.

Do not assume that every operation locks an entire collection.

MongoDB's actual locking behaviour is more granular and depends on operation type and server version.

## 14.3 Intent Locks

Intent locks indicate an operation's intention to acquire more specific locks on lower-level resources.

Common lock modes include:

- `IS` — Intent Shared.
- `IX` — Intent Exclusive.
- `S` — Shared.
- `X` — Exclusive.

These modes help coordinate hierarchical locking.

---

# 15. 🧬 MVCC — Multi-Version Concurrency Control

This is one of the most important database concepts.

MVCC stands for **Multi-Version Concurrency Control**.

Imagine a document has several versions over time.

```text
DOCUMENT VERSION HISTORY

VERSION 1
balance = 1000
       |
       v
VERSION 2
balance = 900
       |
       v
VERSION 3
balance = 700
```

Instead of thinking only about one mutable value, MVCC systems manage visibility of versions according to transaction snapshots and timestamps.

## 15.1 Why MVCC Is Useful

It helps coordinate readers and writers.

Readers can access a logically consistent version while concurrent changes are being made.

Writers can create new versions without requiring every reader to stop.

This helps support concurrency.

## 15.2 Snapshot Visibility

Suppose Transaction A starts reading a consistent snapshot.

Transaction B updates a document.

Transaction A may continue observing data according to its snapshot rather than automatically seeing every newer modification.

This is a conceptual explanation of snapshot-based visibility.

Exact behaviour depends on MongoDB's read concern, transaction context and storage-engine implementation.

## 15.3 MVCC Does Not Mean No Conflicts

Writers can still conflict.

Transactions can still abort.

Locks and other coordination mechanisms still exist.

MVCC reduces certain forms of blocking, but it does not eliminate all concurrency problems.

---

# 16. ⚔️ Write Conflicts

A write conflict occurs when concurrent operations attempt incompatible modifications according to the database's concurrency rules.

Imagine two transactions modify the same document.

```text
TRANSACTION A             TRANSACTION B
      |                         |
      v                         v
  READ DOCUMENT             READ DOCUMENT
      |                         |
      v                         v
  MODIFY VALUE              MODIFY VALUE
      |                         |
      +-----------+-------------+
                  |
                  v
           WRITE CONFLICT
```

MongoDB may abort an operation or transaction when a conflict occurs.

The application may need to retry the transaction according to the error type and driver's retry semantics.

## 16.1 Why Write Conflicts Happen

Possible reasons include:

- Multiple transactions modifying overlapping documents.
- Concurrent updates.
- Snapshot-related write conflicts.
- High contention around a frequently modified record.

## 16.2 How to Investigate

Collect:

- Error codes.
- Error labels.
- Transaction logs.
- Retry counts.
- Query patterns.
- Hot-document information.
- Operation duration.
- Server statistics.

Do not simply increase retry counts without investigating the root cause.

---

# 17. ⏳ Lock Contention

Lock contention happens when operations compete for shared resources.

Imagine 100 people trying to enter one narrow doorway.

Only a limited number can pass at a time.

The others wait. 😅

```text
       100 OPERATIONS
              |
              v
        SHARED RESOURCE
              |
       +------+------+
       |             |
       v             v
    RESOURCE       WAITING
    AVAILABLE      OPERATIONS
```

## 17.1 Possible Symptoms

- Increased operation latency.
- Waiting operations.
- Throughput degradation.
- Contention-related metrics changing.
- Increased application timeouts.

## 17.2 Important Distinction

High lock activity does not automatically mean the database is unhealthy.

You must understand:

- Which lock is involved.
- How long it is held.
- Which operations need it.
- Whether waiting increases.
- Whether throughput is affected.

---

# 18. 🚨 Deadlocks — When Operations Wait for Each Other

A deadlock is a situation where operations wait in a cycle for resources held by one another.

Imagine:

- Person A holds Key 1 and waits for Key 2.
- Person B holds Key 2 and waits for Key 1.

Neither can proceed.

```text
         PERSON A
       HOLDS KEY 1
             |
             v
       WAITS FOR KEY 2
             |
             v
         PERSON B
       HOLDS KEY 2
             |
             v
       WAITS FOR KEY 1
             |
             +--------+
                      |
                      v
                DEADLOCK CYCLE
```

Database engines use different mechanisms to detect and resolve certain deadlock situations.

However, do not assume every database wait is a deadlock.

A long-running operation may simply be waiting for a resource that will eventually become available.

## 18.1 How to Investigate

Look for:

- Long-running transactions.
- Lock waits.
- Transaction conflicts.
- Operation logs.
- Repeated timeouts.
- Application-level resource cycles.

The solution may involve changing transaction scope, operation ordering or application coordination.

---

# 19. ⏱️ Long-Running Transactions

Long-running transactions can create operational problems.

Possible effects include:

- Increased resource retention.
- Snapshot history pressure.
- Higher storage-engine work.
- More complicated conflict behaviour.
- Delayed cleanup of old versions.
- Increased memory or storage pressure in relevant workloads.

## 19.1 Why Short Transactions Are Usually Better

Consider two designs.

### Design A

```text
START TRANSACTION
      |
      v
UPDATE ACCOUNT
      |
      v
CALL EXTERNAL API
      |
      v
WAIT 30 SECONDS
      |
      v
UPDATE AUDIT RECORD
      |
      v
COMMIT
```

### Design B

```text
START TRANSACTION
      |
      v
UPDATE ACCOUNT
      |
      v
WRITE OUTBOX EVENT
      |
      v
COMMIT
      |
      v
PROCESS OUTBOX SEPARATELY
```

Design B avoids keeping the database transaction open while waiting for an external service.

This generally produces a cleaner operational boundary.

---

# 20. 🧪 Practical Lab 01 — Enable a Local Replica Set

Multi-document transactions require a replica set or sharded cluster.

For a local learning environment, a single-node replica set is sufficient to practise transaction APIs.

However, a single-node replica set is not highly available.

It does not provide redundancy against loss of that node.

Start a local server with replica-set configuration.

Example:

```bash
mongod \
  --dbpath ./mongo-rs-data \
  --replSet rs0 \
  --bind_ip localhost \
  --port 27017
```

Then connect:

```bash
mongosh
```

Initiate the replica set:

```javascript
rs.initiate()
```

Check status:

```javascript
rs.status()
```

Wait until the node becomes primary.

⚠️ Use an isolated development data directory. Do not point this experiment at an existing production database directory.

---

# 21. 🧪 Practical Lab 02 — Test Atomic Single-Document Updates

Create an account:

```javascript
use concurrency_lab

db.accounts.insertOne({
    _id: "A",
    balance: 1000
})
```

Perform an atomic increment:

```javascript
db.accounts.updateOne(
    {
        _id: "A"
    },
    {
        $inc: {
            balance: 200
        }
    }
)
```

Inspect:

```javascript
db.accounts.findOne({
    _id: "A"
})
```

Repeat with multiple controlled updates.

Observe the final result.

### Learning Questions

1. Why is `$inc` useful?
2. Why is an atomic update safer than a separate read and write?
3. What happens if two updates target the same document?
4. What business rules still need to be validated?

---

# 22. 🧪 Practical Lab 03 — Multi-Document Transaction

Prepare:

```javascript
db.accounts.insertMany([
    {
        _id: "B",
        balance: 1000
    },
    {
        _id: "C",
        balance: 1000
    }
])
```

Execute a transaction:

```javascript
const session = db.getMongo().startSession();

const transactionDb =
    session.getDatabase("concurrency_lab");

try {
    session.startTransaction();

    transactionDb.accounts.updateOne(
        {
            _id: "B"
        },
        {
            $inc: {
                balance: -300
            }
        }
    );

    transactionDb.accounts.updateOne(
        {
            _id: "C"
        },
        {
            $inc: {
                balance: 300
            }
        }
    );

    session.commitTransaction();

} catch (error) {
    session.abortTransaction();

    throw error;

} finally {
    session.endSession();
}
```

Inspect both documents.

Then repeat with a deliberately invalid operation in your isolated lab and observe the transaction's behaviour.

A production-quality example should verify matched documents and enforce sufficient-funds rules before committing.

---

# 23. 🧪 Practical Lab 04 — Observe Concurrent Updates

Create a counter:

```javascript
db.counters.insertOne({
    _id: "visits",
    value: 0
})
```

Perform repeated atomic increments:

```javascript
for (let i = 0; i < 1000; i++) {
    db.counters.updateOne(
        {
            _id: "visits"
        },
        {
            $inc: {
                value: 1
            }
        }
    )
}
```

Inspect:

```javascript
db.counters.findOne({
    _id: "visits"
})
```

Now consider how the experiment changes when several independent clients execute updates simultaneously.

The expected final counter value should reflect the number of successfully applied increments.

For a real concurrency experiment, use multiple client processes or threads and record successful operations, failures and elapsed time.

Do not confuse a sequential loop with a concurrent workload.

---

# 24. 🧪 Practical Lab 05 — Read and Write Concern

Inspect your replica-set status:

```javascript
rs.status()
```

Experiment with write concern:

```javascript
db.students.insertOne(
    {
        name: "Aman",
        semester: 3
    },
    {
        writeConcern: {
            w: "majority"
        }
    }
)
```

Experiment with read concern:

```javascript
db.students.find(
    {
        name: "Aman"
    }
).readConcern("majority")
```

Observe the operation's result.

### Investigation Questions

1. What does `w: "majority"` request?
2. What does `readConcern("majority")` mean?
3. How do read concern and write concern differ?
4. What happens when the replica-set topology changes?
5. How might stronger acknowledgement requirements affect latency?

---

# 25. 🩺 Production Diagnostics

Now imagine the production database is experiencing write conflicts and slow transactions.

What do we investigate?

## 25.1 Server Status

```javascript
db.serverStatus()
```

Inspect relevant areas:

```javascript
const status = db.serverStatus();

printjson({
    connections: status.connections,
    transactions: status.transactions,
    locks: status.locks,
    wiredTiger: status.wiredTiger
});
```

Not every field is available in every version or deployment.

## 25.2 Current Operations

```javascript
db.currentOp()
```

Inspect active operations and their state where permitted.

This command may require appropriate privileges.

Avoid exposing sensitive query data in shared reports.

## 25.3 Replica-Set Status

```javascript
rs.status()
```

Inspect:

- Member health.
- Primary state.
- Secondary state.
- Replication progress.
- Election-related events.

## 25.4 Logs

Investigate:

- Transaction errors.
- Write conflicts.
- Timeouts.
- Replication state changes.
- Slow operations.
- Server restarts.

## 25.5 Diagnostic Report

```text
MongoDB Concurrency Incident
============================

Incident Time:

MongoDB Version:

Topology:

Affected Operations:

Transaction Duration:

Write Conflict Count:

Retry Count:

Lock Information:

Replication State:

Application Symptoms:

Root Cause Hypothesis:

Evidence:

Corrective Action:

Verification:
```

---

# 26. 🚨 Common Concurrency Engineering Mistakes

| Mistake | Why It Is Dangerous | Better Approach |
|---|---|---|
| Application-side read-modify-write | Can lose updates | Use atomic updates |
| Excessively long transactions | Holds resources longer | Keep transactions short |
| External API calls inside transactions | Retries may duplicate side effects | Use outbox pattern |
| Ignoring write concern | Durability assumptions may be wrong | Choose acknowledgement deliberately |
| Confusing read preference with read concern | Misunderstands routing vs consistency | Configure both appropriately |
| Assuming MVCC eliminates conflicts | Writers can still conflict | Handle conflict errors |
| Retrying every error blindly | Can hide real failures | Use error labels and retry rules |
| Treating every wait as deadlock | Incorrect diagnosis | Inspect resource dependencies |
| Using transactions for everything | Adds overhead and complexity | Prefer atomic document operations when suitable |

---

# 27. 🏭 Industry Case Study — DHritii Learning Platform

Imagine DHritii has a hypothetical learning-credit system.

Students receive credits after completing verified learning milestones.

Each student has:

```javascript
{
    _id: "STU-1001",
    credits: 100,
    completedLessons: 12
}
```

A lesson-completion event must:

1. Record lesson completion.
2. Increase credits.
3. Update progress.
4. Create an audit event.

## 27.1 The Concurrency Problem

The student completes two lessons almost simultaneously.

Both requests attempt to update the same student record.

A naïve implementation might read the existing credit balance, calculate a new value in application memory and write it back.

This creates a risk of lost updates.

## 27.2 Better Single-Document Design

If the business rules and data model allow the complete update to happen within one document, an atomic update can be considered.

```javascript
db.students.updateOne(
    {
        _id: "STU-1001"
    },
    {
        $inc: {
            credits: 10,
            completedLessons: 1
        }
    }
)
```

## 27.3 When a Transaction Is Needed

Suppose lesson completion and credit issuance are stored in separate collections and must be committed together.

A multi-document transaction may be appropriate.

```text
          LESSON COMPLETION
                  |
                  v
              TRANSACTION
                  |
          +-------+-------+
          |               |
          v               v
      PROGRESS          CREDIT
      RECORD            RECORD
          |               |
          +-------+-------+
                  |
                  v
                COMMIT
```

## 27.4 Additional Reliability Requirements

A production system should consider:

- Duplicate completion requests.
- Idempotency keys.
- Unique constraints.
- Audit records.
- Transaction retries.
- External notifications.
- Concurrent requests.
- Reconciliation jobs.

The goal is not simply to execute a transaction.

The goal is to maintain correct business behaviour under retries, failures and concurrent execution.

---

# 28. 🧠 AKTU and GATE Preparation

## Short Answer Questions

**Q1. What is concurrency?**

Concurrency is the overlapping progress of multiple operations during a period of time.

**Q2. What is a transaction?**

A transaction is a logical unit of database operations governed by transaction correctness and durability rules.

**Q3. What is ACID?**

ACID stands for Atomicity, Consistency, Isolation and Durability.

**Q4. What is atomicity?**

Atomicity ensures that a transaction is treated as an all-or-nothing unit.

**Q5. What is MVCC?**

Multi-Version Concurrency Control is a technique that manages multiple data versions to coordinate concurrent readers and writers.

**Q6. What is a write conflict?**

A write conflict occurs when concurrent operations attempt incompatible modifications under the database's concurrency rules.

**Q7. What is write concern?**

Write concern specifies the acknowledgement requirements for write operations.

**Q8. What is read concern?**

Read concern specifies consistency and isolation properties for data returned by read operations.

**Q9. What is read preference?**

Read preference determines which eligible replica-set members may serve read operations.

**Q10. What is idempotency?**

Idempotency means repeating a logical operation does not create an additional unintended effect.

## Long Answer Questions

1. Explain ACID properties with an example.
2. Explain MongoDB single-document and multi-document atomicity.
3. Describe the lifecycle of a MongoDB transaction.
4. Explain MVCC and its importance.
5. Differentiate read concern and write concern.
6. Explain MongoDB read preference modes.
7. Discuss write conflicts and transaction retries.
8. Explain locking and resource contention.
9. Describe the transactional outbox pattern.
10. Explain concurrency-related production failures.

## GATE-Style Concept Questions

**Question 1:** Which ACID property ensures all-or-nothing transaction execution?

A. Consistency  
B. Atomicity  
C. Isolation  
D. Durability  

**Answer:** B — Atomicity.

**Question 2:** What does MVCC stand for?

A. Multiple Version Control Commands  
B. Multi-Version Concurrency Control  
C. Memory Variable Cache Control  
D. Multi-Value Collection Control  

**Answer:** B.

**Question 3:** Which operation is atomic at the single-document level in MongoDB?

A. Updating multiple unrelated documents without a transaction  
B. Updating multiple fields in one document  
C. Calling an external payment API  
D. Sending an email  

**Answer:** B.

**Question 4:** Which setting controls write acknowledgement requirements?

A. Read preference  
B. Write concern  
C. Projection  
D. Collation  

**Answer:** B.

**Question 5:** What is a major danger of putting external side effects inside retryable transaction callbacks?

A. The callback becomes read-only  
B. Side effects may occur more than once  
C. BSON is disabled  
D. Indexes disappear  

**Answer:** B.

---

# 29. 🧩 Brain Training — Think Like a Database Engineer

Now let's test your understanding. 😎

### Challenge 01 — Lost Update

Two users read a counter value of 100.

One adds 20.

Another adds 30.

Explain how an unsafe read-modify-write implementation could produce an incorrect result.

Propose an atomic solution.

### Challenge 02 — Transaction Failure

A transaction updates Account A but fails while updating Account B.

Explain what should happen and why.

### Challenge 03 — Transaction Retry

A transaction callback updates a document and sends an email.

The transaction helper retries the callback.

What is the risk?

Design a safer approach.

### Challenge 04 — Read Concern

An application reads from a secondary and sees older data.

Explain how read preference and read concern influence this situation.

### Challenge 05 — Write Concern

A financial application uses weak acknowledgement requirements without understanding the failure model.

What risks should its engineers evaluate?

### Challenge 06 — Long Transactions

A transaction remains open for several minutes while waiting for an external API.

Explain the operational risks and propose a better design.

### Challenge 07 — Write Conflict

A frequently updated student document causes repeated transaction conflicts.

What could be causing the contention?

Suggest possible data-model or workload improvements.

### Challenge 08 — Exactly-Once Myth

An engineer claims that a transaction guarantees an email is sent exactly once.

Explain why this statement is incorrect.

---

# 30. 🏆 Practical Assignment — Build a Reliable Transfer Engine

Create a small local MongoDB application.

Your objective is to build a reliable account-transfer engine.

## Required Features

1. Account creation.
2. Balance validation.
3. Atomic debit.
4. Atomic credit.
5. Multi-document transaction.
6. Insufficient-funds handling.
7. Missing-account handling.
8. Transaction error handling.
9. Idempotency key.
10. Transaction audit record.
11. Automated tests.
12. Concurrent-request testing.

## Suggested Project Structure

```text
mongo-transfer-engine/
|
+-- app/
|   |
|   +-- database.py
|   +-- accounts.py
|   +-- transactions.py
|   +-- idempotency.py
|   +-- audit.py
|
+-- tests/
|   |
|   +-- test_accounts.py
|   +-- test_transfers.py
|   +-- test_concurrency.py
|   +-- test_idempotency.py
|
+-- README.md
+-- requirements.txt
```

## Required Test Scenarios

| Scenario | Expected Behaviour |
|---|---|
| Valid transfer | Both account balances update |
| Insufficient balance | Transfer rejected |
| Missing sender | Transfer rejected |
| Missing receiver | Transfer aborted |
| Duplicate request ID | No duplicate logical transfer |
| Concurrent transfers | Defined balance invariants preserved |
| Transaction retry | No duplicate external side effects |
| Server interruption | Recovery follows configured guarantees |

## Completion Standard

Your implementation must demonstrate:

- Correctness.
- Transaction handling.
- Atomicity.
- Idempotency.
- Failure handling.
- Repeatable tests.
- Evidence-based documentation.

Do not use real financial accounts or real money for this assignment.

---

# 31. 🏆 Module 03 Mastery Checklist

## Concurrency Fundamentals

- [ ] Explain concurrency and parallelism.
- [ ] Understand lost updates.
- [ ] Explain atomic single-document updates.
- [ ] Understand ACID.
- [ ] Explain isolation fundamentals.
- [ ] Understand MVCC.

## Transaction Engineering

- [ ] Start and commit transactions.
- [ ] Abort failed transactions.
- [ ] Use PyMongo transaction helpers.
- [ ] Understand transaction retry behaviour.
- [ ] Keep transactions short.
- [ ] Understand multi-document transaction requirements.
- [ ] Implement idempotency.
- [ ] Understand the transactional outbox pattern.

## Consistency and Durability

- [ ] Explain read concern.
- [ ] Explain write concern.
- [ ] Understand read preference.
- [ ] Differentiate the three concepts.
- [ ] Understand majority acknowledgement.
- [ ] Explain snapshot consistency.

## Failure Engineering

- [ ] Recognise write conflicts.
- [ ] Understand locking.
- [ ] Explain lock contention.
- [ ] Understand deadlocks.
- [ ] Investigate long-running transactions.
- [ ] Inspect transaction-related diagnostics.
- [ ] Build a repeatable concurrency test.

---

# 32. 🚀 Knowledge Bridge — Module 04

Bhai, ab tumne database ke andar multiple operations ko coordinate karne ke important mechanisms samajh liye. 🥹

You now understand:

- Why concurrency creates correctness problems.
- How atomic updates protect individual documents.
- How transactions coordinate multiple operations.
- How ACID properties work.
- Why MVCC matters.
- How read and write concerns affect guarantees.
- Why transaction retries require idempotency.
- How write conflicts and lock contention occur.

Lekin ab ek aur challenge hai. 🤔

Imagine tumhara MongoDB database ek machine par nahi, balki multiple machines par run kar raha hai. 🌍

One machine becomes unavailable.

Another machine must take responsibility.

Data must be replicated.

Large datasets may need distribution across multiple servers.

How does MongoDB manage all this? 😎

That's where our next module begins. 🔥

## Next: MongoDB L3 — Module 04

### Replication, Sharding and Distributed Database Diagnostics 🌐

Upcoming topics:

1. Distributed database fundamentals.
2. Replica-set architecture.
3. Primary and secondary members.
4. Replication and oplog.
5. Elections and failover.
6. Replication lag.
7. Read and write behaviour during failover.
8. Sharding architecture.
9. Shard keys.
10. Chunk distribution.
11. Balancing.
12. Query routing.
13. Sharded transactions.
14. Replication and sharding diagnostics.
15. Distributed failure investigation.
16. Production reliability engineering.

```text
MODULE 01
INTERNALS + STORAGE
       |
       v
MODULE 02
QUERY PERFORMANCE
       |
       v
MODULE 03
CONCURRENCY + TRANSACTIONS
       |
       v
MODULE 04
REPLICATION + SHARDING
       |
       v
MODULE 05
PRODUCTION ENGINEERING
```

---

# ❤️ Final Engineering Thought

A beginner asks:

**"How do I execute a transaction?"** 🤔

An engineer asks:

**"What happens if two transactions modify the same document, one operation fails, the client retries, the network disconnects or the server changes role during execution?"** 🧠

Real database engineering begins when you stop designing only for successful execution and start designing for failure. 🥹

**Build systems that remain correct even when operations overlap, requests repeat and machines fail.** 🔥

Welcome to MongoDB Concurrency and Transaction Engineering. 😎🔐
