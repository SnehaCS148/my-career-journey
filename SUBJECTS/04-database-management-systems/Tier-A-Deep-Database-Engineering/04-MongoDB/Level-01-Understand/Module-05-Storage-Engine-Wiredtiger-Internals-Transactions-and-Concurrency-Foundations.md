# 🍃 MONGODB L1 — UNDERSTAND

# MODULE 05 — STORAGE ENGINE, WIREDTIGER INTERNALS, TRANSACTIONS AND CONCURRENCY FOUNDATIONS ⚙️

**Technology:** MongoDB 🍃  
**Tier:** A — Deep Engineering 🏆  
**Level:** L1 — Understand 🧠  
**Module:** 05 of 05 🎯  
**Prerequisites:** MongoDB L1 Modules 01–04 📚

---

# 1. Welcome to the MongoDB Engine Room! 🏭

Bhai, imagine tumne ek application banayi hai jisme students ke records store hote hain. 🏫

User registration form fill karta hai aur application MongoDB ko ek document bhejti hai:

```javascript
{
  name: "Aman",
  age: 20,
  branch: "CSE",
  active: true
}
```

MongoDB ko ab ye document permanently store karna hai. 💾

Lekin ek important question hai:

**MongoDB document ko physically store kaise karta hai?** 🤔

Kya MongoDB simply document ko ek text file mein copy-paste kar deta hai?

Nahi! 😎

Database engine ke andar multiple sophisticated mechanisms kaam karte hain.

- Storage engine.
- Memory management.
- Data pages.
- Index structures.
- Transactions.
- Concurrency control.
- Journaling.
- Checkpointing.
- Recovery mechanisms.

In sabka coordinated operation database ko reliable banata hai.

## 1.1 Our Engine Room Map 🗺️

```text
                APPLICATION
                     |
                     v
                MONGODB SERVER
                     |
                     v
               QUERY PROCESSOR
                     |
                     v
               STORAGE ENGINE
                     |
                     v
                 WIREDTIGER
                     |
          +----------+----------+
          |          |          |
          v          v          v
        DATA       INDEXES    JOURNAL
          |          |          |
          +----------+----------+
                     |
                     v
               DISK STORAGE
```

This is a conceptual architecture diagram, not an exact internal execution call graph.

Our mission is to understand what each component does. 🧠

---

# 2. What Is a Storage Engine? 🧱

A storage engine is the database component responsible for managing how database information is stored, accessed and maintained.

Think about a library. 📚

The library has:

- Books.
- Shelves.
- Storage rooms.
- Catalogues.
- Organisation rules.
- Maintenance procedures.

Similarly, a database storage engine manages:

- Data storage.
- Index storage.
- Reading and writing.
- Memory caching.
- Concurrency mechanisms.
- Persistence.
- Recovery-related operations.

### Simple Definition

**A storage engine is the component that manages the physical storage and retrieval of database information.**

## 2.1 Database Server vs Storage Engine

These terms are not identical.

| Database Server | Storage Engine |
|---|---|
| Provides database services | Manages data storage mechanisms |
| Handles client connections | Handles storage operations |
| Coordinates query processing | Manages data and index structures |
| Manages authentication and server features | Manages storage-related concurrency and persistence |
| Coordinates database operations | Supports data access and recovery |

MongoDB server and WiredTiger work together.

## 2.2 What Is WiredTiger? 🐯

WiredTiger is the default storage engine in modern MongoDB deployments.

It provides important storage capabilities, including:

- Data storage.
- Index management.
- Compression.
- Caching.
- Concurrency control.
- Checkpointing.
- Journaling.

WiredTiger is an independent storage-engine technology integrated into MongoDB.

MongoDB also provides the surrounding database-server functionality.

---

# 3. Understanding Logical Data vs Physical Data 🧠

This is one of the most important database concepts.

Imagine you write:

```javascript
{
  name: "Aman",
  age: 20,
  branch: "CSE"
}
```

This is the logical representation of your data.

It describes what the information means.

But internally, MongoDB needs to represent this information using storage structures.

```text
             LOGICAL DOCUMENT
                     |
                     v
             BSON REPRESENTATION
                     |
                     v
              STORAGE ENGINE
                     |
                     v
          PHYSICAL STORAGE STRUCTURES
                     |
                     v
                   DISK
```

### Logical View

```javascript
{
  name: "Aman",
  age: 20
}
```

### Physical View

The storage engine organises information into internal structures such as pages, records and indexes.

You do not normally interact with these physical structures directly.

### Important Distinction

A collection is a logical database concept.

A storage page is a physical storage concept.

Do not confuse them.

---

# 4. What Is a Storage Page? 📄

Databases generally organise persistent data into manageable storage units.

These units are commonly called pages or blocks, depending on the storage system.

Think of a notebook. 📓

Instead of managing every letter independently, information is grouped into pages.

Similarly, storage engines manage information using organised storage units.

```text
             DATABASE FILE
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
     PAGE 1      PAGE 2      PAGE 3
       |           |           |
       v           v           v
     DATA        DATA        DATA
```

In WiredTiger, internal pages participate in B-tree structures and storage management.

### Why Pages Matter

Pages help storage engines:

- Organise records.
- Manage reads and writes.
- Use memory efficiently.
- Cache frequently accessed information.
- Maintain indexes.
- Support recovery operations.

The exact internal page format is an implementation detail and may change across WiredTiger versions.

---

# 5. Understanding B-Trees in WiredTiger 🌳

We previously studied indexes in Module 04.

Now connect that knowledge to storage.

WiredTiger uses B-tree structures for important data and index organisation.

A B-tree is a balanced tree structure in which nodes can contain multiple keys and references to child nodes.

### Visualisation

```text
                  [30 | 60]
                 /    |    \
                /     |     \
               v      v      v
          [10,20]  [40,50]  [70,80]
```

Imagine searching for 50.

```text
START
  |
  v
Compare with 30
  |
  v
50 is greater than 30
  |
  v
Move to middle/right child range
  |
  v
Find 50
```

The structure helps reduce unnecessary searching.

## 5.1 Data B-Trees and Index B-Trees

A database may maintain different B-tree structures for different purposes.

Conceptually:

| Structure | Purpose |
|---|---|
| Collection data structure | Organises stored documents |
| Secondary index structure | Organises indexed field values |
| `_id` index | Supports unique document identifier lookups |

MongoDB's internal record identifiers and index representations are more complicated than a simple document-per-node illustration.

### Important Lesson

Indexes are additional structures.

They do not mean MongoDB stores the entire collection only once inside a single index.

---

# 6. What Is a Cache? 🧠

Imagine tum roz ek particular textbook use karte ho. 📚

Instead of keeping it in a distant cupboard every time, you place it on your desk.

Now you can access it faster.

This is the basic idea behind caching.

A cache stores frequently or recently needed information in faster memory.

```text
              APPLICATION
                   |
                   v
             DATABASE QUERY
                   |
                   v
               CACHE CHECK
                   |
           +-------+-------+
           |               |
           v               v
        CACHE HIT       CACHE MISS
           |               |
           v               v
       READ MEMORY      READ STORAGE
           |               |
           |               v
           |          LOAD INTO CACHE
           |               |
           +-------+-------+
                   |
                   v
                RESULT
```

This is a simplified caching illustration.

## 6.1 WiredTiger Internal Cache

WiredTiger maintains an internal cache.

It helps keep frequently accessed database pages in memory.

Benefits include:

- Reduced storage reads.
- Faster repeated access.
- Better working-set management.
- Improved database performance.

## 6.2 What Is a Working Set?

A working set is the portion of data and index information that an application accesses frequently during a period.

Imagine your application has 10 million documents.

But users regularly access only 100,000 of them.

That frequently accessed portion may form an important part of the working set.

If the working set fits effectively within available memory, performance may improve.

If it does not, storage reads and cache evictions may increase.

## 6.3 Cache Eviction

Memory is limited.

When cache space is needed, the storage engine may remove or evict cached information according to its internal policies.

```text
              CACHE
                |
      +---------+---------+
      |         |         |
      v         v         v
    PAGE A    PAGE B    PAGE C
                |
                v
         SPACE REQUIRED
                |
                v
         EVICTION DECISION
                |
                v
         MEMORY RECLAIMED
```

Eviction is not the same as deleting the actual database record.

It means removing cached information from memory.

---

# 7. What Happens When You Insert a Document? ➕

Let's trace a simplified write operation.

Application executes:

```javascript
db.students.insertOne({
  name: "Aman",
  age: 20,
  branch: "CSE"
});
```

Conceptually:

```text
STEP 1
APPLICATION SENDS REQUEST
          |
          v
STEP 2
MONGODB VALIDATES REQUEST
          |
          v
STEP 3
DATABASE PROCESSES WRITE
          |
          v
STEP 4
STORAGE ENGINE MANAGES DATA
          |
          v
STEP 5
INDEXES ARE MAINTAINED
          |
          v
STEP 6
DURABILITY MECHANISMS APPLY
          |
          v
STEP 7
WRITE RESULT IS RETURNED
```

Actual implementation includes additional details such as write concern, replication, transaction context and storage-engine coordination.

### Important Point

Inserting a document may also require updating multiple indexes.

That is why unnecessary indexes can increase write cost.

---

# 8. What Is a Transaction? 🔐

Imagine you are transferring ₹500 from Account A to Account B.

Initial balances:

```text
ACCOUNT A = ₹2000
ACCOUNT B = ₹1000
```

Expected result:

```text
ACCOUNT A = ₹1500
ACCOUNT B = ₹1500
```

The transfer requires two operations:

1. Subtract ₹500 from Account A.
2. Add ₹500 to Account B.

What happens if the first operation succeeds but the second fails?

```text
ACCOUNT A = ₹1500
ACCOUNT B = ₹1000
```

Money has disappeared from the logical accounting system! 😭

A transaction helps group related operations into a controlled unit of work.

### Transaction Concept

```text
          BEGIN TRANSACTION
                  |
                  v
          DEBIT ACCOUNT A
                  |
                  v
          CREDIT ACCOUNT B
                  |
                  v
           BOTH SUCCESSFUL?
             /       \
           YES        NO
            |          |
            v          v
          COMMIT     ABORT
            |          |
            v          v
        SAVE RESULT  ROLLBACK
```

A transaction helps ensure that the related operations satisfy the required transactional guarantees.

---

# 9. ACID Properties — The Four Guardians 🛡️

ACID is one of the most important DBMS concepts for AKTU and GATE.

ACID stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Let's understand each one.

## 9.1 Atomicity — All or Nothing

Atomicity means a transaction is treated as one logical unit.

Either the transaction commits successfully or its changes are rolled back.

Example:

A bank transfer should not leave only the debit completed while the credit is missing.

```text
TRANSACTION
    |
    +-- Debit ₹500
    |
    +-- Credit ₹500
    |
    v
ALL OPERATIONS COMMIT
```

If the transaction fails:

```text
TRANSACTION FAILURE
       |
       v
ROLLBACK
       |
       v
NO PARTIAL COMMITTED TRANSFER
```

## 9.2 Consistency — Preserve Valid Database Rules

Consistency means a committed transaction preserves the database's defined invariants.

For example:

```text
ACCOUNT BALANCE MUST NOT VIOLATE BUSINESS RULES
```

A database cannot automatically understand every business rule.

Developers and database constraints must define the relevant invariants.

## 9.3 Isolation — Control Concurrent Transactions

Imagine two users accessing the same account simultaneously.

User A reads the balance.

User B also reads the balance.

Both try to update it.

Without suitable concurrency control, incorrect results may occur.

Isolation controls how concurrent transactions interact.

## 9.4 Durability — Committed Data Should Survive Failures

Suppose a transaction commits successfully.

Immediately afterward, the machine crashes.

Durability means committed data should survive failures covered by the configured durability guarantees.

MongoDB's actual durability depends on write concern, replication configuration, storage-engine journaling and hardware/filesystem behaviour.

### ACID Summary

| Property | Meaning |
|---|---|
| Atomicity | All or nothing |
| Consistency | Preserve defined invariants |
| Isolation | Control concurrent transaction interactions |
| Durability | Committed changes survive covered failures |

---

# 10. Single-Document Atomicity in MongoDB ⚡

One of MongoDB's important characteristics is single-document atomicity.

A write operation that modifies a single document is atomic at the document level.

Example:

```javascript
db.accounts.updateOne(
  {
    accountId: 101
  },
  {
    $inc: {
      balance: -500
    }
  }
);
```

The modification to that document is atomic.

This is useful because MongoDB encourages data modelling that often keeps related information together in a document.

### Visualisation

```text
DOCUMENT A
    |
    +-- balance
    |
    +-- accountId
    |
    +-- status
    |
    v
ATOMIC DOCUMENT UPDATE
```

However, an operation that modifies multiple documents does not automatically become one atomic transaction across all those documents.

For multi-document atomicity, use transactions where required.

---

# 11. Multi-Document Transactions 🔗

MongoDB supports multi-document transactions.

These allow multiple operations across documents, collections and supported deployment contexts to participate in one transaction.

Example:

```javascript
const session = db.getMongo().startSession();

const bank = session.getDatabase("bank");

try {
  session.startTransaction();

  bank.accounts.updateOne(
    {
      accountId: 101
    },
    {
      $inc: {
        balance: -500
      }
    }
  );

  bank.accounts.updateOne(
    {
      accountId: 102
    },
    {
      $inc: {
        balance: 500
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

This is a MongoDB Shell-style conceptual example; production applications normally use the session and transaction APIs provided by their language driver.

### Important Requirements

- Transactions require an appropriate deployment configuration.
- Replica sets support multi-document transactions.
- Sharded clusters support distributed transactions.
- Standalone deployment limitations apply.
- Transactions introduce additional overhead.
- Long-running transactions can increase resource pressure.
- Application code must handle transient errors and retry requirements appropriately.

Do not use multi-document transactions for every operation automatically.

Choose the simplest model that correctly satisfies the application's invariants.

---

# 12. What Is Concurrency? 👥

Concurrency means multiple operations or transactions can make progress during overlapping periods.

Imagine 100 students using a learning platform simultaneously.

At the same time:

- Student A updates progress.
- Student B loads course content.
- Student C submits a quiz.
- Student D checks achievements.
- Student E updates profile information.

The database must coordinate these operations safely.

```text
           MULTIPLE USERS
                 |
       +---------+---------+
       |         |         |
       v         v         v
      USER A   USER B    USER C
       |         |         |
       v         v         v
      WRITE     READ      WRITE
       |         |         |
       +---------+---------+
                 |
                 v
          DATABASE ENGINE
                 |
                 v
        CONCURRENCY CONTROL
```

Concurrency is not the same as parallel execution.

It describes overlapping operations, which may be interleaved or executed simultaneously depending on the system and available resources.

---

# 13. Why Is Concurrency Difficult? 🤯

Let's use a simple example.

An account has:

```text
BALANCE = ₹1000
```

Two transactions want to withdraw ₹700.

Both transactions read the same initial balance.

```text
TRANSACTION A            TRANSACTION B
      |                        |
      v                        v
 READ ₹1000                READ ₹1000
      |                        |
      v                        v
 CHECK ₹700 AVAILABLE      CHECK ₹700 AVAILABLE
      |                        |
      v                        v
 UPDATE BALANCE            UPDATE BALANCE
```

If operations are not properly coordinated, the application may produce an invalid result.

Databases use concurrency-control mechanisms to prevent or detect conflicting operations.

---

# 14. Locking — Coordinating Access 🔒

A lock is a mechanism used to coordinate access to shared resources.

Imagine a classroom with one examination room.

Only authorised students can enter according to the room's access rules.

Database locking follows a similar coordination principle.

MongoDB uses locking mechanisms at different internal levels.

WiredTiger also supports concurrency through its own storage-engine mechanisms.

Do not assume MongoDB uses one simple global lock for all normal operations.

Modern MongoDB deployments support substantial concurrent read/write activity.

## 14.1 Intent Locks

At the server locking layer, MongoDB uses intent lock modes.

These communicate that an operation intends to acquire locks at a lower level.

Important lock modes include:

- IS — Intent Shared.
- IX — Intent Exclusive.
- S — Shared.
- X — Exclusive.

You do not need to memorise every internal lock interaction at L1, but you should understand the purpose.

## 14.2 Lock Contention

Lock contention happens when multiple operations compete for a shared resource or lock.

Example:

```text
OPERATION A
    |
    v
ACQUIRE RESOURCE
    |
    v
OPERATION B REQUESTS RESOURCE
    |
    v
WAIT OR RETRY ACCORDING TO RULES
```

High contention can reduce throughput and increase latency.

---

# 15. MVCC — Multi-Version Concurrency Control 🧬

Now let's understand an advanced but fundamental database concept.

MVCC stands for:

**Multi-Version Concurrency Control.**

Imagine a student record is being updated.

Old version:

```javascript
{
  name: "Aman",
  age: 20
}
```

New version:

```javascript
{
  name: "Aman",
  age: 21
}
```

Instead of treating concurrent reads and writes as one simple sequence, MVCC-style mechanisms allow database operations to work with appropriate versions and visibility rules.

### Visualisation

```text
          DOCUMENT VERSION
                 |
        +--------+--------+
        |                 |
        v                 v
     VERSION 1         VERSION 2
       AGE 20            AGE 21
        |                 |
        v                 v
     OLDER STATE       NEWER STATE
```

This is a conceptual illustration, not a literal description of how WiredTiger stores every document version.

## 15.1 Why MVCC Is Useful

It helps coordinate concurrent reads and writes.

Important benefits include:

- Consistent read views.
- Reduced interference between readers and writers.
- Support for transactional isolation.
- Version-based visibility.

WiredTiger uses timestamp and snapshot-related mechanisms for transaction visibility.

MongoDB's full concurrency architecture also involves server-level locking and replication-related behaviour.

---

# 16. Isolation Levels and Snapshot Behaviour 🔍

Isolation describes what one transaction can observe while other transactions are operating.

MongoDB supports transaction read concerns that control aspects of read visibility and consistency.

Important read concerns include:

- `local`
- `available`
- `majority`
- `linearizable`
- `snapshot`

These are not interchangeable.

For example:

**Snapshot read concern** provides a consistent snapshot of data for supported operations and transaction contexts.

**Majority read concern** concerns data acknowledged by a majority of voting members.

**Linearizable read concern** provides stronger real-time ordering guarantees for supported reads under its requirements.

The exact availability and semantics depend on deployment type and operation context.

### Important Distinction

Read concern is not identical to transaction isolation levels as presented in every relational DBMS textbook.

Do not mechanically assume MongoDB's named read concerns map one-to-one onto SQL isolation levels.

---

# 17. Write Concern — When Is a Write Considered Acknowledged? ✍️

Imagine an application inserts an order.

When should the application consider that write successful?

Possible answers:

- When the primary acknowledges it.
- When a majority of replica-set members acknowledge it.
- When a specified number of members acknowledge it.
- When the required journaling condition is satisfied.

MongoDB uses **write concern** to control acknowledgement requirements.

Example:

```javascript
db.orders.insertOne(
  {
    orderId: 101,
    amount: 1499
  },
  {
    writeConcern: {
      w: "majority",
      j: true
    }
  }
);
```

This requests majority acknowledgement and journaling according to the deployment's supported write-concern semantics.

### Common Write Concern Values

| Value | Meaning |
|---|---|
| `w: 1` | Acknowledge after the primary applies the write |
| `w: "majority"` | Acknowledge after a calculated majority of voting members acknowledge |
| `w: 0` | No acknowledgement requested |
| `j: true` | Request journal acknowledgement where applicable |

Actual guarantees depend on topology, configuration and server version.

### Engineering Lesson

A successful write response is meaningful only when you understand the configured acknowledgement requirements.

---

# 18. What Is Journaling? 📓

Now imagine a student is updating a very important record.

Before the database can safely complete a storage operation, it needs mechanisms to recover from failures.

Journaling is one of those mechanisms.

A journal records information needed to recover database changes after certain failures.

Think of it like a diary of important changes.

```text
          DATABASE OPERATION
                  |
                  v
           JOURNAL RECORD
                  |
                  v
        JOURNAL PERSISTENCE
                  |
                  v
        DATA-PAGE CHECKPOINT
```

This is a simplified illustration.

WiredTiger uses journaling as part of its recovery and durability architecture.

### Why Journaling Matters

Imagine:

1. An operation modifies data.
2. The computer crashes unexpectedly.
3. Some data pages have not yet been written to their final checkpointed state.

Recovery mechanisms can use journal information to restore a consistent database state according to the storage-engine durability rules.

---

# 19. What Is a Checkpoint? 📍

A checkpoint is a storage-engine mechanism that establishes a consistent recoverable state of database data.

Think of a video game.

You play for 30 minutes.

Then the game saves your progress.

That saved state is like a checkpoint.

In a database:

```text
TIME 1
  |
  v
DATA MODIFICATION
  |
  v
TIME 2
  |
  v
CHECKPOINT
  |
  v
TIME 3
  |
  v
MORE MODIFICATIONS
  |
  v
JOURNAL RECORDS
```

WiredTiger checkpoints allow the storage engine to maintain a recoverable on-disk state.

### Why Are Checkpoints Useful?

- Establish durable storage states.
- Support recovery.
- Reduce the amount of journal history needed for recovery.
- Coordinate data persistence.

A checkpoint does not mean every future write is automatically safe regardless of write concern and journal configuration.

---

# 20. Journaling vs Checkpointing ⚖️

These concepts are related but different.

| Journaling | Checkpointing |
|---|---|
| Records recovery information | Establishes a consistent persisted state |
| Supports crash recovery | Supports recovery and storage consistency |
| Records changes according to journal mechanisms | Writes or reconciles data into checkpointed storage state |
| Helps protect changes before checkpoint completion | Reduces dependence on older journal history |

### Visualisation

```text
             WRITE OPERATION
                    |
          +---------+---------+
          |                   |
          v                   v
       JOURNAL             DATA STATE
          |                   |
          v                   v
      RECOVERY INFO       CHECKPOINT
          |                   |
          +---------+---------+
                    |
                    v
            DURABLE STORAGE
```

This diagram illustrates their relationship conceptually rather than prescribing an exact write sequence for every operation.

---

# 21. What Happens After a Crash? 🚨

Imagine your server suddenly loses power.

What happens when MongoDB starts again?

A simplified recovery process:

```text
          SERVER CRASH
               |
               v
        SERVER RESTARTS
               |
               v
       STORAGE ENGINE OPENS
               |
               v
       RECOVERY INFORMATION
               |
               v
       JOURNAL RECOVERY
               |
               v
       CONSISTENT DB STATE
               |
               v
          OPERATIONS RESUME
```

WiredTiger recovery uses its checkpoint and journal mechanisms.

The precise recovery behaviour depends on the failure type, storage state and configuration.

### Important Point

Do not manually delete WiredTiger journal files or other internal database files to "fix" a damaged database.

That can make recovery impossible or cause data loss.

---

# 22. Durability and Replication Are Different 🛡️

This distinction is important.

**Journaling** is a storage-engine durability mechanism.

**Replication** maintains copies of database data across members of a replica set.

They solve related but different problems.

```text
             DATABASE
                 |
        +--------+--------+
        |                 |
        v                 v
     JOURNAL           REPLICATION
        |                 |
        v                 v
   LOCAL RECOVERY     MULTIPLE MEMBERS
```

Journaling helps with local storage recovery.

Replication helps maintain availability and data copies across members.

Neither should be treated as a complete backup strategy.

---

# 23. WiredTiger Compression 📦

Databases often store large quantities of information.

Compression reduces storage requirements by representing data more compactly.

WiredTiger supports compression for database data and indexes through configurable compression mechanisms.

### Simple Example

Imagine:

```text
AAAAAAAABBBBBBBBCCCCCCCC
```

A compression technique may represent repeated patterns more compactly.

Real compression algorithms are much more sophisticated.

### Benefits

- Reduced storage consumption.
- Potentially reduced storage I/O.
- Better use of disk capacity.

### Trade-Offs

- CPU resources for compression/decompression.
- Workload-dependent performance.
- Different compression choices for different structures.

Do not assume compression always makes queries faster.

It depends on whether the saved I/O outweighs the additional processing cost.

---

# 24. Transactions and Document Modelling — Why Schema Design Matters 🧩

Remember Module 02?

We studied embedding and referencing.

Now connect that to transactions.

Imagine a course document contains:

```javascript
{
  courseId: 501,
  title: "Database Engineering",
  lessons: [
    {
      lessonId: 1,
      title: "Introduction"
    },
    {
      lessonId: 2,
      title: "Indexes"
    }
  ]
}
```

If you update one lesson inside the document, the modification can be atomic at the document level.

Now imagine the lessons are stored in separate documents across multiple collections.

A workflow modifying several documents may require a multi-document transaction if the application needs all-or-nothing behaviour.

### Engineering Decision

```text
RELATED DATA
     |
     v
CAN IT LIVE IN ONE DOCUMENT?
     |
  +--+--+
  |     |
 YES    NO
  |     |
  v     v
DOCUMENT  MULTI-DOCUMENT
ATOMICITY TRANSACTION MAY
          BE REQUIRED
```

This is a conceptual decision aid.

Do not embed unlimited arrays or large growing relationships merely to avoid transactions.

Data modelling must also consider document growth, access patterns and the 16 MiB BSON document limit.

---

# 25. What Is a Write Conflict? ⚔️

Imagine two transactions attempt conflicting modifications.

```text
TRANSACTION A
     |
     v
MODIFY DOCUMENT X

TRANSACTION B
     |
     v
MODIFY DOCUMENT X
```

Both operations may not be able to proceed independently without coordination.

A write conflict occurs when transactional operations conflict according to the database's concurrency rules.

MongoDB may abort an operation or transaction in conflict situations.

Applications must be designed to handle retryable transactional errors correctly.

### Important Lesson

A transaction failure does not always mean the database is broken.

It can be a normal consequence of concurrent workloads.

---

# 26. Deadlocks and Transaction Conflicts 🔄

A deadlock is a situation where operations wait on resources in a circular dependency.

Simple conceptual example:

```text
TRANSACTION A
    |
    v
HOLDS RESOURCE 1
    |
    v
WAITING FOR RESOURCE 2


TRANSACTION B
    |
    v
HOLDS RESOURCE 2
    |
    v
WAITING FOR RESOURCE 1
```

Neither can proceed.

Databases use detection and resolution mechanisms to handle deadlock situations where applicable.

Do not assume every MongoDB transaction conflict is a deadlock.

Write conflicts, lock waits and deadlocks are related concurrency topics but are not identical.

---

# 27. Transaction Performance Costs 💸

Transactions provide important guarantees, but they also have costs.

Potential costs include:

- Additional coordination.
- Snapshot management.
- Resource retention.
- More complex retry behaviour.
- Longer lock or conflict exposure.
- Increased latency.

A long-running transaction can hold resources and affect other operations.

### Example

Bad design:

```text
BEGIN TRANSACTION
      |
      v
UPDATE DOCUMENT
      |
      v
CALL EXTERNAL API
      |
      v
WAIT 30 SECONDS
      |
      v
UPDATE ANOTHER DOCUMENT
      |
      v
COMMIT
```

Holding a transaction open while waiting for a slow external API is generally undesirable.

Better approach:

- Keep transaction scope short.
- Perform external calls outside the transaction where appropriate.
- Use idempotent application workflows.
- Design recovery and retry behaviour.

---

# 28. Read Concern, Write Concern and Transactions — How They Connect 🔗

These concepts work together.

| Concept | Main Question |
|---|---|
| Read concern | What data visibility/consistency should a read require? |
| Write concern | What acknowledgement is required for a write? |
| Transaction | Which operations should participate in one atomic unit? |
| Storage-engine durability | How are changes persisted and recovered? |
| Replication | How are changes maintained across replica-set members? |

Imagine an online payment system.

It needs:

1. Correct business transaction logic.
2. Suitable read consistency.
3. Suitable write acknowledgement.
4. Durable storage.
5. Replication for availability.

These mechanisms solve different parts of the reliability problem.

---

# 29. MongoDB Storage and Concurrency Lab 🧪

Now let's investigate the concepts using a small local environment.

## Lab 01 — Inspect Database Statistics

Run:

```javascript
db.stats();
```

This provides database statistics.

Explore:

- Database size.
- Storage size.
- Collection count.
- Object count.
- Index statistics.

Remember that reported size fields have specific meanings and may reflect allocation, compression or storage-engine accounting.

## Lab 02 — Inspect Collection Statistics

```javascript
db.students.stats();
```

Investigate:

- Document count.
- Average document size.
- Storage size.
- Index count.
- Index size.

## Lab 03 — Inspect Indexes

```javascript
db.students.getIndexes();
```

Observe:

- Index names.
- Indexed fields.
- Unique properties.
- Other index options.

## Lab 04 — Inspect Server Status

```javascript
db.serverStatus();
```

This returns detailed server and storage-engine information.

Explore the storage-engine section:

```javascript
db.serverStatus().wiredTiger;
```

The exact available fields depend on MongoDB version and deployment.

Do not assume every metric is stable across releases.

## Lab 05 — Observe Transactions

Use a replica-set-enabled development deployment.

Create a session and perform a small transaction.

```javascript
const session = db.getMongo().startSession();

try {
  session.startTransaction();

  const txDb = session.getDatabase("training");

  txDb.students.updateOne(
    {
      _id: 1
    },
    {
      $set: {
        active: true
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

Verify the document after the transaction.

## Lab 06 — Explore Write Concern

Execute a test write with majority acknowledgement:

```javascript
db.students.insertOne(
  {
    name: "Test Student",
    age: 20
  },
  {
    writeConcern: {
      w: "majority"
    }
  }
);
```

Compare behaviour with your deployment's default write concern.

Do not assume a standalone deployment can demonstrate majority replica-set acknowledgement.

---

# 30. Common Beginner Misconceptions ⚠️

| Misconception | Correct Understanding |
|---|---|
| WiredTiger is the entire MongoDB server | It is MongoDB's storage engine |
| BSON documents are simply stored as readable JSON files | MongoDB uses internal storage structures |
| Cache and persistent storage are the same | Cache is memory; persistent storage survives restart |
| A checkpoint is a backup | It is a storage-engine recovery mechanism |
| Journaling and replication are identical | They solve different problems |
| Every update needs a multi-document transaction | Single-document writes are atomic |
| Every transaction is automatically durable under all failures | Durability depends on configuration and acknowledgement |
| MVCC means no locks exist | MongoDB uses multiple concurrency mechanisms |
| Every write conflict is a deadlock | These are distinct conditions |
| More transactions always mean better correctness | Transaction scope should match business invariants |
| Compression always improves speed | Compression has CPU and workload trade-offs |
| Replication replaces backups | Replication does not protect against every deletion or corruption scenario |

---

# 31. AKTU and GATE Preparation 🎓

## Short-Answer Questions

1. Define a database storage engine.
2. What is WiredTiger?
3. What is a storage page?
4. Define database caching.
5. What is a working set?
6. Define transaction.
7. Expand ACID.
8. What is atomicity?
9. Define concurrency.
10. What is MVCC?
11. Define journaling.
12. What is checkpointing?
13. What is write concern?
14. What is read concern?
15. Define write conflict.

## Long-Answer Questions

1. Explain the role of WiredTiger in MongoDB architecture.
2. Explain the relationship between logical documents and physical storage.
3. Describe the role of cache and working-set management.
4. Explain ACID properties with examples.
5. Explain single-document atomicity and multi-document transactions.
6. Discuss concurrency control in MongoDB.
7. Explain MVCC and its importance.
8. Differentiate journaling and checkpointing.
9. Explain the role of write concern and read concern.
10. Discuss the relationship between storage-engine durability and replication.

## GATE-Oriented Thinking

1. Analyse a transaction using ACID properties.
2. Differentiate atomicity and durability.
3. Explain why concurrency control is necessary.
4. Compare journaling and checkpointing.
5. Distinguish single-document and multi-document atomicity.
6. Explain why write concern affects durability guarantees.
7. Analyse the relationship between cache and working-set size.

---

# 32. Knowledge Check 🧠

### Q1. What is MongoDB's default storage engine in modern deployments?

A. MyISAM  
B. WiredTiger  
C. InnoDB  
D. RocksDB  

**Answer: B** ✅

### Q2. What does ACID stand for?

A. Atomicity, Consistency, Isolation, Durability  
B. Access, Control, Integrity, Distribution  
C. Atomicity, Concurrency, Indexing, Data  
D. Access, Consistency, Isolation, Distribution  

**Answer: A** ✅

### Q3. What is the purpose of a cache?

A. Permanently delete old documents  
B. Keep useful information in faster memory  
C. Replace indexes  
D. Encrypt every document  

**Answer: B** ✅

### Q4. What is a transaction?

A. A collection rename  
B. A controlled unit of database operations  
C. An index deletion  
D. A database backup file  

**Answer: B** ✅

### Q5. Which property means all-or-nothing execution?

A. Durability  
B. Isolation  
C. Atomicity  
D. Consistency  

**Answer: C** ✅

### Q6. What is journaling used for?

A. User-interface rendering  
B. Recovery and durability mechanisms  
C. Query formatting  
D. Document naming  

**Answer: B** ✅

### Q7. What is checkpointing?

A. A mechanism that establishes a consistent persisted storage state  
B. A user authentication process  
C. A document deletion command  
D. A type conversion function  

**Answer: A** ✅

### Q8. What is MVCC?

A. Multi-Version Concurrency Control  
B. Multiple Variable Cache Configuration  
C. MongoDB Version Control Collection  
D. Multi-Value Compression Control  

**Answer: A** ✅

---

# 33. Engineering Assignment — Build a MongoDB Storage and Transaction Research Notebook 🧪

Create a research notebook containing five sections.

## Section A — Storage Engine

Explain:

- What a storage engine does.
- Why MongoDB uses WiredTiger.
- Difference between logical and physical data.
- Purpose of storage pages.
- Role of B-tree structures.

## Section B — Memory and Cache

Investigate:

- WiredTiger cache.
- Working set.
- Cache hit and miss.
- Cache eviction.
- Memory and storage trade-offs.

## Section C — Transactions

Demonstrate:

- Single-document atomicity.
- Multi-document transaction.
- Commit.
- Abort.
- Rollback behaviour.
- ACID properties.

## Section D — Concurrency

Explain:

- Concurrent operations.
- Locking.
- MVCC.
- Write conflicts.
- Transaction retries.
- Isolation and read visibility.

## Section E — Durability

Explain:

- Write concern.
- Read concern.
- Journaling.
- Checkpointing.
- Crash recovery.
- Replication versus durability.

Use actual experiments wherever possible.

Clearly distinguish observed behaviour from theoretical explanations.

---

# 34. Module 05 Mastery Checklist 🏆

## Storage Engine

- [ ] Explain storage-engine responsibilities.
- [ ] Explain WiredTiger.
- [ ] Differentiate logical and physical data.
- [ ] Understand storage pages.
- [ ] Understand B-tree structures.
- [ ] Understand index storage.

## Memory and Caching

- [ ] Explain cache.
- [ ] Understand the working set.
- [ ] Understand cache hit and miss.
- [ ] Understand eviction.
- [ ] Explain memory and disk trade-offs.

## Transactions

- [ ] Define transactions.
- [ ] Explain ACID.
- [ ] Understand single-document atomicity.
- [ ] Understand multi-document transactions.
- [ ] Understand commit and abort.
- [ ] Understand transaction costs.

## Concurrency

- [ ] Explain concurrency.
- [ ] Understand locking.
- [ ] Understand MVCC.
- [ ] Understand write conflicts.
- [ ] Understand transaction isolation.
- [ ] Understand read concern.

## Durability

- [ ] Understand write concern.
- [ ] Explain journaling.
- [ ] Explain checkpointing.
- [ ] Understand recovery.
- [ ] Differentiate replication and journaling.
- [ ] Understand durability trade-offs.

---

# 35. MONGODB L1 — FINAL KNOWLEDGE INTEGRATION 🧠

Congratulations! 🥹

You have now reached the end of MongoDB L1.

Let's connect all five modules.

```text
                MONGODB L1
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
   MODULE 01      MODULE 02     MODULE 03
   FOUNDATIONS    DATA MODEL    BSON & MQL
       |             |             |
       +-------------+-------------+
                     |
                     v
                 MODULE 04
               QUERY PLANNER
                AND INDEXES
                     |
                     v
                 MODULE 05
              WIREDTIGER, STORAGE
              AND TRANSACTIONS
                     |
                     v
              COMPLETE L1 MODEL
```

## What You Should Now Understand

### Module 01 — Foundations 🍃

- What databases are.
- What DBMS means.
- What MongoDB is.
- How document databases work.
- How MongoDB architecture is organised.

### Module 02 — Data Modelling 🧩

- Documents and collections.
- Embedding and referencing.
- Relationships.
- Normalisation and denormalisation.
- Access-pattern-driven design.

### Module 03 — BSON and MQL 🔍

- BSON representation.
- BSON data types.
- Query filters.
- CRUD.
- Query operators.
- Arrays and nested documents.
- Null and missing-field semantics.

### Module 04 — Indexing and Query Processing ⚙️

- Index structures.
- B-tree concepts.
- Compound indexes.
- Multikey indexes.
- Query planner.
- COLLSCAN and IXSCAN.
- Query optimisation.

### Module 05 — Storage and Transactions 🧱

- WiredTiger.
- Storage pages.
- Cache and working set.
- Transactions.
- ACID.
- Concurrency.
- MVCC.
- Journaling.
- Checkpointing.
- Durability.

---

# 36. Final L1 Capstone — Design the DHritii Learning Database 🎓

Now combine your knowledge.

Design a small MongoDB database for a learning platform.

Your database should contain:

```text
DHritii Learning Database
|
+-- students
|
+-- courses
|
+-- lessons
|
+-- progress
|
+-- quizzes
|
+-- attempts
```

For each collection:

1. Define its purpose.
2. Design document structures.
3. Select BSON types.
4. Identify relationships.
5. Choose embedding or referencing.
6. Write common query patterns.
7. Propose indexes.
8. Explain transaction requirements.
9. Explain concurrency risks.
10. Document storage and reliability considerations.

### Required Deliverables

- Database architecture diagram.
- Collection design.
- Sample documents.
- Query examples.
- Index design.
- Transaction examples.
- Data consistency rules.
- Engineering decision report.

### Final Engineering Question

Imagine DHritii grows from 100 students to 10 million students.

Would your database design still work?

Which indexes would need review?

Which documents could grow too large?

Which workflows require multi-document transactions?

Which operations need stronger write concern?

These are the questions that move you from database user to database engineer. 😎

---

# 🍃 MONGODB L1 — UNDERSTAND COMPLETE

**All five L1 modules are now covered as learning material.** 🏆

**Next Level:** MongoDB L2 — Implement: Build Real MongoDB Applications and Database Infrastructure 🚀

Remember this one thing, bhai:

A database engineer does not merely understand where data is stored. 🧠

They understand how data is represented, accessed, modified, protected, recovered and trusted. 🔥
