# MySQL L4 — Module 03 🌐
# Consistency, Transactions, Scalability and Distributed Database Trade-offs

> 🏛️ Tier: A — Deep Database Engineering  
>
> 🎯 Mastery Level: L4 — Evaluate  
>
> 📚 Module: 03 of 05  
>
> 🗄️ Primary Database: MySQL  
>
> 🌍 Engineering Scope: Distributed databases, consistency, replication, partitioning, scalability and distributed-system trade-offs.

---

# 1. Welcome to the Distributed Database World 🌍

Imagine you build a small application.

Initially, only 10 students use it.

You have one database server.

```text
          APPLICATION
               |
               |
               v
        +--------------+
        |    MySQL     |
        |   DATABASE   |
        +--------------+
```

Everything works.

Students register, courses load and progress gets saved.

Then your application becomes popular. 😎

Now:

- 10,000 students use it.
- Thousands of requests arrive simultaneously.
- Users connect from different geographical locations.
- Your database stores millions of records.
- Read and write traffic increases.
- One machine becomes insufficient.

You try upgrading the server.

More RAM.

More CPU.

Faster SSD.

But eventually, one machine may no longer be the best solution.

Now you consider multiple machines working together.

Congratulations! 🎉

You have entered the world of distributed systems.

## 1.1 What is a distributed database?

A distributed database is a database system in which data is stored or managed across multiple interconnected machines or locations.

These machines coordinate to provide database functionality.

```text
                  APPLICATION
                       |
                       v
               DATABASE ROUTER
                       |
          +------------+------------+
          |            |            |
          v            v            v
      SERVER A     SERVER B     SERVER C
          |            |            |
       DATABASE     DATABASE     DATABASE
          |            |            |
          +------------+------------+
                       |
                       v
                DISTRIBUTED SYSTEM
```

A distributed database may distribute data through:

- Replication.
- Sharding.
- Partitioning across nodes.
- Distributed transaction coordination.

Not every multi-server database architecture uses all these techniques.

## 1.2 Why do we distribute databases?

| Requirement | Distributed approach |
|---|---|
| More read capacity | Read replicas |
| More write capacity | Sharding or distributed SQL |
| Higher availability | Replication and failover |
| Geographic proximity | Regional data placement |
| Large datasets | Horizontal partitioning |
| Failure resilience | Multiple independent nodes |

But distribution creates new problems.

- Network communication can fail.
- Nodes can become unavailable.
- Data replicas may disagree temporarily.
- Transactions become harder to coordinate.
- Recovery becomes more complicated.

The central lesson:

**Distribution can improve certain system properties, but it also introduces coordination costs and new failure modes.** 🧠

---

# 2. First Understand the Difference Between Scaling and Distribution 📈

Before studying distributed databases, understand scalability.

Scalability describes how effectively a system handles increasing workload or resource demand.

There are two major scaling approaches.

## 2.1 Vertical scaling — Scale Up ⬆️

Imagine your laptop.

You upgrade:

- 8 GB RAM to 16 GB.
- A slower processor to a faster processor.
- HDD to SSD.

The same machine becomes more powerful.

This is vertical scaling.

```text
BEFORE

       +-------------+
       |  SERVER A   |
       |   8 GB RAM  |
       |   2 CPU     |
       +-------------+


AFTER

       +-------------+
       |  SERVER A   |
       |  64 GB RAM  |
       |  16 CPU     |
       +-------------+
```

### Advantages

- Relatively simple architecture.
- No distributed transaction coordination required merely because of scaling.
- Easier data management.
- Often easier application integration.

### Limitations

- Hardware has practical limits.
- Larger machines can become expensive.
- A single machine may remain a failure domain.
- Some workloads cannot scale efficiently through hardware upgrades alone.

## 2.2 Horizontal scaling — Scale Out ➡️

Instead of making one machine stronger, add more machines.

```text
BEFORE

       +-------------+
       |  SERVER A   |
       +-------------+


AFTER

       +-------------+    +-------------+    +-------------+
       |  SERVER A   |    |  SERVER B   |    |  SERVER C   |
       +-------------+    +-------------+    +-------------+
```

Now work can potentially be distributed across machines.

### Advantages

- More aggregate resources.
- Potentially higher capacity.
- Multiple failure domains.
- Geographic distribution.

### Challenges

- Data coordination.
- Network latency.
- Replication lag.
- Distributed transactions.
- Operational complexity.

## 2.3 Vertical versus horizontal scaling

| Property | Vertical scaling | Horizontal scaling |
|---|---|---|
| Main idea | Stronger machine | More machines |
| Architecture | Usually simpler | More complex |
| Network coordination | Often limited | Often significant |
| Hardware ceiling | Single-machine limits | Aggregate cluster capacity |
| Failure handling | Single-machine failure concerns | Node and network failures |
| Operational effort | Usually lower | Usually higher |

### Engineering decision

Do not automatically choose horizontal scaling.

First investigate whether the actual bottleneck can be addressed through:

- Better SQL.
- Better indexes.
- Query optimisation.
- Connection pooling.
- Caching.
- Partitioning.
- Hardware upgrades.

Distribution should solve a real requirement, not simply make an architecture look impressive. 😄

---

# 3. The Three Important Distributed Database Operations 🧩

Three concepts are frequently confused.

Let's separate them.

## 3.1 Replication

Replication means maintaining copies of data on multiple database nodes.

```text
                PRIMARY
                   |
                   |
              REPLICATION
                   |
          +--------+--------+
          |                 |
          v                 v
      REPLICA A          REPLICA B
```

Possible purpose:

- Read scaling.
- Availability.
- Disaster recovery.
- Geographic data access.

## 3.2 Sharding

Sharding divides a dataset into separate subsets stored on different nodes.

```text
              COMPLETE DATASET
                     |
          +----------+----------+
          |          |          |
          v          v          v
       SHARD 1    SHARD 2    SHARD 3
          |          |          |
          v          v          v
       SERVER A  SERVER B  SERVER C
```

Each shard contains a portion of the overall dataset.

## 3.3 Partitioning

Partitioning divides a table or dataset into smaller logical or physical pieces.

It can happen within one database instance or across multiple nodes, depending on the architecture.

Example:

A student activity table may be partitioned by year.

```text
STUDENT_ACTIVITY

        |
        +---- 2024 PARTITION
        |
        +---- 2025 PARTITION
        |
        +---- 2026 PARTITION
```

Partitioning does not automatically mean distributed storage.

## 3.4 Comparison

| Concept | Main idea |
|---|---|
| Replication | Copy data |
| Sharding | Divide data across nodes |
| Partitioning | Divide data into partitions |

A distributed architecture may combine replication and sharding.

For example, every shard may have its own replicas.

---

# 4. Replication — Multiple Copies of the Same Data 🔁

Imagine a university maintains student records.

The primary database stores:

```text
Student: Aman
Marks: 85
```

The university creates replicas.

```text
              PRIMARY DATABASE
                 Aman = 85
                     |
             REPLICATION STREAM
                     |
          +----------+----------+
          |                     |
          v                     v
       REPLICA A             REPLICA B
       Aman = 85             Aman = 85
```

Now the system has multiple copies.

## 4.1 Why replication?

### Read scaling

Read queries can be distributed across replicas.

### Availability

If one database node fails, another node may continue serving supported operations.

### Disaster recovery

A separate replica may help recover data after some failures.

However, replication alone is not a complete backup strategy.

An accidental DELETE may also be replicated.

## 4.2 Primary-replica architecture

In a primary-replica model:

- The primary generally accepts writes.
- Replicas receive changes.
- Replicas may serve read queries.

```text
                   APPLICATION
                        |
               +--------+--------+
               |                 |
               v                 v
            WRITES              READS
               |                 |
               v                 v
            PRIMARY          REPLICAS
               |
               |
          REPLICATION
               |
        +------+------+
        |             |
        v             v
     REPLICA A     REPLICA B
```

This is a simplified architecture.

Actual routing and failover depend on the replication technology and application design.

---

# 5. MySQL Replication Fundamentals 🐬

MySQL supports replication using binary logs and replication processes.

Let's understand the conceptual flow.

## 5.1 Binary log

The binary log records database changes in a form that can be used for replication and point-in-time recovery.

Conceptually:

```text
TRANSACTION
     |
     v
BINARY LOG
     |
     v
REPLICATION TRANSPORT
     |
     v
REPLICA RECEIVES EVENTS
     |
     v
REPLICA APPLIES EVENTS
```

## 5.2 Source and replica

Modern MySQL documentation generally uses the terms:

- Source.
- Replica.

Older materials frequently use:

- Master.
- Slave.

You may encounter both in existing technical material.

## 5.3 Replication modes

### Asynchronous replication

The source does not necessarily wait for a replica to confirm that a transaction has been received or applied.

```text
CLIENT
  |
  v
SOURCE COMMIT
  |
  +--------------------+
  |                    |
  v                    v
SUCCESS             REPLICA
                  RECEIVES LATER
```

Advantages:

- Lower source-side coordination overhead.
- Common replication model.
- Useful for read replicas and recovery arrangements.

Risk:

A source failure can occur before some committed transactions reach a replica.

### Semisynchronous replication

Semisynchronous replication introduces an acknowledgement requirement from at least one replica according to the configured acknowledgement conditions.

It does not necessarily mean that the replica has already applied the transaction.

```text
CLIENT
  |
  v
SOURCE
  |
  v
SEND EVENT
  |
  v
REPLICA ACKNOWLEDGEMENT
  |
  v
SOURCE COMMIT RESPONSE
```

The precise commit and timeout behaviour depends on MySQL configuration and version.

### Synchronous replication

In a synchronous replication model, transaction completion is coordinated with required replicas according to the system's consistency and durability protocol.

It can reduce certain data-loss windows but introduces coordination and availability trade-offs.

Do not assume that all systems labelled synchronous implement identical guarantees.

---

# 6. Replication Lag — When Copies Are Not Equal Yet ⏳

Imagine:

The primary updates a student's marks.

```text
PRIMARY:
Marks = 95
```

But the replica has not applied the update.

```text
REPLICA:
Marks = 85
```

The replica is temporarily behind.

This is replication lag.

## 6.1 Timeline

```text
TIME ------------------------------------>

T1: PRIMARY UPDATE
       |
       v
    Marks = 95

T2: REPLICATION EVENT SENT
       |
       v
    NETWORK

T3: REPLICA RECEIVES EVENT
       |
       v
    WAITING TO APPLY

T4: REPLICA APPLIES EVENT
       |
       v
    Marks = 95
```

Between T1 and T4, reads from the replica may return stale information.

## 6.2 Why does lag happen?

Possible reasons:

- Network delay.
- Replica CPU saturation.
- Storage bottlenecks.
- Large transactions.
- Slow query application.
- Replication worker limitations.
- High write volume.

## 6.3 How does lag affect applications?

Suppose a student updates their profile.

Immediately afterwards, the application sends a read query to a replica.

The replica may still contain the old profile.

The student sees stale information.

This is a read-after-write consistency problem.

## 6.4 Engineering solutions

Possible approaches:

1. Read recent writes from the primary.
2. Use session-aware routing.
3. Wait for a replication position or transaction to become visible.
4. Use a consistency-aware application design.
5. Avoid replica reads for operations requiring immediate freshness.

Do not assume every read replica is suitable for every query.

---

# 7. Failover — What Happens When the Primary Dies? 🚨

Imagine the primary server suddenly becomes unavailable.

```text
BEFORE FAILURE

       PRIMARY
          |
      REPLICATION
          |
       REPLICA


AFTER FAILURE

       PRIMARY ❌

       REPLICA
          |
          v
     POSSIBLE PROMOTION
```

The system may promote a replica to become the new primary.

This is failover.

## 7.1 Failover objectives

- Restore service.
- Preserve committed data as required.
- Prevent conflicting primaries.
- Redirect applications.
- Maintain transaction correctness.

## 7.2 The dangerous situation: Split brain

Imagine two nodes both believe they are the primary.

```text
         NODE A
        PRIMARY
           |
           X
           |
         NODE B
        PRIMARY
```

Both accept writes.

Now the system can develop conflicting histories.

This is called split brain.

## 7.3 Preventing split brain

Systems use mechanisms such as:

- Quorum-based coordination.
- Fencing.
- Leader election.
- Consensus protocols.
- Controlled promotion.
- Single-writer enforcement.

A failover process must prevent two independent nodes from accepting incompatible writes.

---

# 8. Consistency — The Most Important Concept in This Module 🧠

Imagine you transfer money between two bank accounts.

Account A has ₹1,000.

Account B has ₹500.

You transfer ₹200.

Expected result:

```text
ACCOUNT A = ₹800
ACCOUNT B = ₹700
```

The total should remain:

\[
800 + 700 = 1500
\]

A correct transaction should preserve the application's defined invariant.

This is one form of consistency.

But distributed systems introduce a broader set of consistency concepts.

## 8.1 Database constraint consistency

A database must preserve its integrity constraints.

Examples:

- Primary-key uniqueness.
- Foreign-key validity.
- NOT NULL requirements.
- CHECK constraints.
- Application-level business invariants.

## 8.2 Replication consistency

Multiple copies of data should reflect updates according to the replication system's consistency guarantees.

## 8.3 Distributed consistency models

Different distributed systems provide different guarantees about when writes become visible and how reads relate to previous writes.

Let's understand the important models.

---

# 9. Strong Consistency and Eventual Consistency ⚖️

## 9.1 Strong consistency

A strongly consistent system provides a defined guarantee that reads observe writes according to the system's ordering and consistency rules.

For example, after a successful update, a subsequent read should not return an older value when the system promises that visibility.

The exact formal guarantee varies between systems.

Some systems provide linearizability.

Others provide serializable transactions.

These concepts are related but not identical.

## 9.2 Eventual consistency

Eventual consistency means that, if updates stop and communication/recovery conditions allow convergence, replicas will eventually converge.

It does not necessarily promise immediate visibility of every update.

### Example

```text
TIME 1

PRIMARY: Aman = 85
REPLICA: Aman = 85


TIME 2

PRIMARY: Aman = 95
REPLICA: Aman = 85


TIME 3

PRIMARY: Aman = 95
REPLICA: Aman = 95
```

The replica eventually catches up.

## 9.3 Comparison

| Property | Strong consistency | Eventual consistency |
|---|---|---|
| Immediate visibility | According to strong guarantee | Not necessarily |
| Stale reads | Restricted by guarantee | May occur |
| Coordination | Often more coordination | May allow less coordination |
| Availability during failures | Depends on protocol | Depends on protocol |
| Typical concern | Consistent observations | Eventual convergence |

Eventual consistency does not mean incorrect data.

It means the system permits some temporary differences under its defined model.

---

# 10. Linearizability — The Single-Truth Timeline ⏱️

Linearizability is a strong consistency property.

It requires operations to appear as if they occurred atomically at some point between their invocation and completion, while respecting real-time ordering of non-overlapping operations.

Let's simplify.

Imagine:

1. You write `balance = 900`.
2. The write completes successfully.
3. You then read the balance.

A linearizable system must not return an older balance for that subsequent read.

## Visual timeline

```text
TIME ------------------------------------>

WRITE BALANCE = 900
[ START -------- COMPLETE ]

                          READ BALANCE
                          [ START ---- COMPLETE ]

Expected read: 900
```

Linearizability is especially important for operations where users expect a single current truth.

Examples include:

- Certain financial operations.
- Inventory reservations.
- Unique identifier allocation.
- Critical coordination state.

Not every application operation requires linearizability.

---

# 11. Serializability — Transactions Behave Like a Safe Sequence 🔐

Serializability is a transaction isolation property.

A concurrent execution is serializable if its effect is equivalent to some valid serial ordering of those transactions.

Imagine two transactions.

### Transaction A

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;

COMMIT;
```

### Transaction B

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance + 100
WHERE account_id = 2;

COMMIT;
```

The database must ensure transaction execution preserves the relevant consistency rules.

A serializable schedule is equivalent to some serial execution order.

## 11.1 Important distinction

Serializability is not identical to linearizability.

- Serializability concerns equivalence to a serial transaction execution.
- Linearizability additionally respects real-time ordering of operations.

Do not use the terms interchangeably.

---

# 12. CAP Theorem — The Famous Distributed Systems Trade-off 🌐

Now comes one of the most famous topics in distributed systems.

CAP stands for:

- C — Consistency.
- A — Availability.
- P — Partition tolerance.

## 12.1 First understand network partition

Imagine three database nodes.

```text
        NODE A
           |
           |
        NETWORK
           |
       /       \
      X         X
     /           \
NODE B           NODE C
```

A network failure prevents some nodes from communicating.

This is a network partition.

The machines may still be running.

But they cannot exchange required messages.

## 12.2 What is consistency in CAP?

In the CAP theorem, consistency is commonly described as a single-copy or linearizable consistency guarantee.

It is not simply the same as relational constraints or ACID consistency.

## 12.3 What is availability in CAP?

Availability means that every request received by a non-failing node eventually receives a response.

The response may not necessarily contain the latest globally consistent value.

## 12.4 What is partition tolerance?

Partition tolerance means the system continues to operate in the presence of communication failures that split nodes into groups.

## 12.5 The central CAP insight

When a network partition occurs, a system cannot simultaneously guarantee both:

- Linearizable consistency.
- Availability for every request.

It must make a trade-off.

```text
             NETWORK PARTITION
                     |
           +---------+---------+
           |                   |
           v                   v
      CONSISTENCY          AVAILABILITY
           |                   |
           v                   v
   Reject or delay some   Respond despite
   requests if needed    partition conditions
```

## 12.6 CP-oriented behaviour

A CP-oriented system prioritises consistency during a partition.

Some operations may be rejected or delayed when the required quorum or coordination cannot be achieved.

## 12.7 AP-oriented behaviour

An AP-oriented system prioritises responding to requests during a partition.

It may permit temporary replica divergence and reconcile changes later.

These are simplified categories.

Real database systems may offer different guarantees for different operations and configurations.

## 12.8 Important CAP correction

CAP is not a general rule saying:

"Choose any two out of three at all times."

The meaningful trade-off appears during a network partition.

When the network is healthy, systems may provide both strong consistency and availability.

---

# 13. PACELC — CAP Is Not the Whole Story 🧩

CAP focuses on network partitions.

But what happens when there is no partition?

There may still be a latency-versus-consistency trade-off.

PACELC expands the discussion.

```text
IF PARTITION:

       P
       |
       +---- Choose between
             Availability and Consistency


ELSE:

       E
       |
       +---- Choose between
             Latency and Consistency
```

The full idea:

- If Partition, choose between Availability and Consistency.
- Else, choose between Latency and Consistency.

## Why is this useful?

Suppose a database performs synchronous coordination across geographically distant nodes.

It may provide strong consistency but incur network latency.

A different configuration may provide lower latency while allowing weaker consistency.

The best choice depends on business requirements.

---

# 14. Sharding — Divide the Data Across Machines 🍰

Imagine a university stores records for 1 million students.

One database server is becoming overloaded.

You decide to divide student records across multiple database servers.

This is sharding.

## 14.1 Horizontal sharding

Each shard stores a subset of rows.

```text
                 STUDENT DATA
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       SHARD A     SHARD B     SHARD C
       IDs 1-      IDs 2-      IDs 3-
       100000      200000      300000
```

The ranges here are only illustrative.

## 14.2 Sharding key

A sharding key determines where a record is placed.

Possible keys:

- User ID.
- Tenant ID.
- Region.
- Account ID.

The choice is critical.

A poor sharding key can create hot shards.

## 14.3 Range-based sharding

Example:

```text
SHARD A: student_id 1–100000
SHARD B: student_id 100001–200000
SHARD C: student_id 200001–300000
```

Advantages:

- Simple conceptual model.
- Range-based queries may be easier to route.

Disadvantages:

- Uneven data distribution.
- Hot ranges.
- Difficult range rebalancing.

## 14.4 Hash-based sharding

A hash function determines the shard.

Conceptually:

\[
Shard = Hash(Key) \bmod N
\]

Where:

- Key is the chosen identifier.
- N is the number of shards.

Example:

```text
Hash(user_id) % 3

Result 0 → SHARD A
Result 1 → SHARD B
Result 2 → SHARD C
```

Advantages:

- Can distribute keys more evenly when the hash and key distribution are suitable.

Disadvantages:

- Range queries may touch many shards.
- Changing shard count can require substantial data movement.

## 14.5 Directory-based sharding

A lookup directory maps records or tenants to shards.

```text
             APPLICATION
                  |
                  v
            SHARD DIRECTORY
                  |
        +---------+---------+
        |         |         |
        v         v         v
      USER A    USER B    USER C
        |         |         |
        v         v         v
     SHARD 1   SHARD 2   SHARD 3
```

Advantages:

- Flexible placement.
- Easier explicit tenant movement.

Disadvantages:

- Directory availability.
- Additional lookup overhead.
- Directory consistency requirements.

---

# 15. Sharding Problems — The Hidden Engineering Cost 😵

Sharding is powerful, but it introduces complexity.

## 15.1 Cross-shard joins

Suppose:

- Student data is in Shard A.
- Course data is in Shard B.

A query requiring both may need distributed coordination.

This can be expensive.

## 15.2 Cross-shard transactions

Suppose one transaction modifies records in two shards.

The system must coordinate both operations.

Possible issues:

- Partial failure.
- Network timeout.
- Transaction coordination.
- Recovery.

## 15.3 Rebalancing

Suppose Shard A becomes overloaded.

You add Shard D.

Now data may need to move.

This is rebalancing.

## 15.4 Hot shard

Imagine 90% of requests target one shard.

```text
SHARD A: ████████████████████
SHARD B: ███
SHARD C: ██
```

The cluster has multiple machines, but one is overloaded.

This is a hot-shard problem.

## 15.5 Operational complexity

Sharding increases requirements for:

- Monitoring.
- Routing.
- Backup.
- Recovery.
- Migration.
- Capacity planning.
- Security.
- Troubleshooting.

Never introduce sharding without a clear justification.

---

# 16. Distributed Transactions — One Operation, Multiple Databases 🔗

Imagine a purchase.

The application must:

1. Deduct money from an account.
2. Reserve a product.
3. Create an order.

These operations may involve different services or databases.

What if one operation succeeds and another fails?

```text
             PURCHASE
                 |
       +---------+---------+
       |         |         |
       v         v         v
    PAYMENT   INVENTORY   ORDER
       |         |         |
       v         v         v
    SUCCESS   FAILURE    SUCCESS
```

Now the system has an inconsistent business outcome.

Distributed transaction coordination attempts to manage this problem.

## 16.1 Two-phase commit

Two-phase commit, or 2PC, is a distributed transaction protocol.

It has two major phases.

### Phase 1 — Prepare

The coordinator asks participants whether they can commit.

```text
          COORDINATOR
               |
        +------+------+
        |             |
        v             v
     DATABASE A    DATABASE B
        |             |
        v             v
      PREPARE       PREPARE
        |             |
        v             v
      YES             YES
```

Participants prepare their work and report their readiness.

### Phase 2 — Commit

If all required participants vote to commit, the coordinator sends the commit decision.

```text
          COORDINATOR
               |
        COMMIT DECISION
               |
        +------+------+
        |             |
        v             v
     DATABASE A    DATABASE B
        |             |
        v             v
      COMMIT        COMMIT
```

If a participant cannot prepare, the coordinator can decide to abort.

## 16.2 Advantages

- Coordinates atomic outcomes across participants.
- Useful when distributed atomicity is required.

## 16.3 Limitations

- Coordination overhead.
- Blocking risks.
- Coordinator failure handling.
- Lock/resource retention.
- Network dependency.

Two-phase commit does not make distributed failures disappear.

---

# 17. Saga Pattern — A Different Approach to Distributed Workflows 🔄

Not every application needs a distributed ACID transaction.

A saga breaks a long business workflow into smaller local transactions.

Each transaction has a possible compensating action.

### Example: Online purchase

```text
STEP 1
Reserve inventory
      |
      v
STEP 2
Charge payment
      |
      v
STEP 3
Create order
      |
      v
STEP 4
Send confirmation
```

Suppose payment fails.

The system may execute a compensating action:

```text
RESERVE INVENTORY
      |
      v
PAYMENT FAILED
      |
      v
RELEASE INVENTORY
```

## 17.1 Compensation is not rollback

This distinction is important.

A database rollback reverses uncommitted transactional changes.

A saga compensation is a new business operation designed to counteract an earlier completed operation.

It may not perfectly reverse the real-world effect.

For example, an already-sent email cannot truly be unsent.

## 17.2 Saga advantages

- Avoids holding one distributed transaction open for a long time.
- Supports service-oriented architectures.
- Allows explicit failure handling.

## 17.3 Saga challenges

- Temporary intermediate states.
- Compensation design.
- Duplicate message handling.
- Idempotency.
- Workflow recovery.

---

# 18. Idempotency — Prevent Duplicate Business Operations 🔐

Imagine a user clicks "Pay".

The application sends a request.

The network times out.

The user clicks again.

Did the first request fail?

Or did payment succeed but the response get lost?

This is a classic distributed-systems problem.

## 18.1 What is idempotency?

An operation is idempotent if repeating it produces the same intended effect as performing it once.

Mathematically:

\[
f(f(x)) = f(x)
\]

For payment processing, we can use an idempotency key.

```text
REQUEST 1
Payment key: PAY-123
       |
       v
PROCESS PAYMENT


REQUEST 2
Payment key: PAY-123
       |
       v
RETURN EXISTING RESULT
```

The second request should not create another payment.

## 18.2 Example database structure

```sql
CREATE TABLE payment_requests (
    request_key VARCHAR(100) PRIMARY KEY,
    payment_id BIGINT,
    status VARCHAR(30) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

The application must implement a correct concurrency-safe protocol around this table.

A unique key alone is not the complete payment system.

## 18.3 Where idempotency matters

- Payments.
- Order creation.
- Booking.
- Message processing.
- Job execution.
- Retryable APIs.

---

# 19. Quorum — How Many Nodes Must Agree? 🗳️

Imagine a cluster containing five nodes.

The system may require a majority to agree on certain operations.

For five nodes:

\[
Quorum = \lfloor N/2 \rfloor + 1
\]

\[
Quorum = \lfloor 5/2 \rfloor + 1 = 3
\]

Therefore, the majority quorum is three.

```text
CLUSTER OF 5 NODES

NODE A  ✓
NODE B  ✓
NODE C  ✓

NODE D  ✗
NODE E  ✗

3 OUT OF 5 = MAJORITY
```

Quorum is used in many distributed coordination and replication protocols.

But do not assume that every database uses the same quorum rule.

The exact meaning depends on the protocol and configuration.

## 19.1 Why quorum matters

It helps systems coordinate decisions despite some node failures.

It can also help prevent conflicting leaders or inconsistent writes.

However, a quorum protocol does not automatically guarantee every possible form of consistency.

The complete protocol matters.

---

# 20. Consensus — How Distributed Nodes Agree 🧠

Imagine five nodes need to agree on the next committed operation.

But:

- Messages may be delayed.
- A node may crash.
- A network partition may occur.
- Nodes may restart.

How can they agree safely?

This is the consensus problem.

Consensus protocols help distributed nodes agree on decisions or an ordered log under defined failure assumptions.

Important examples include:

- Raft.
- Paxos.

## 20.1 Raft

Raft is a consensus algorithm designed to be understandable through concepts such as:

- Leader election.
- Log replication.
- Safety.
- Membership changes.

## 20.2 Simplified Raft illustration

```text
             CLUSTER
                |
                v
          LEADER ELECTION
                |
                v
             LEADER
                |
         REPLICATE LOG
                |
       +--------+--------+
       |        |        |
       v        v        v
     NODE B   NODE C   NODE D
```

The leader coordinates log replication.

Committed entries become part of the replicated state according to Raft's rules.

## 20.3 Why consensus is useful

Consensus underpins many distributed database architectures.

It can support:

- Replicated logs.
- Leader election.
- Metadata coordination.
- Strongly consistent state replication.

Not every replication architecture uses Raft or Paxos.

---

# 21. Distributed SQL — Relational Databases Across Nodes 🗄️

Traditional relational databases often begin with a single primary database server.

Distributed SQL systems aim to provide relational database functionality while distributing data and processing across multiple nodes.

Examples include:

- CockroachDB.
- TiDB.

These systems have different architectures and consistency protocols.

## 21.1 What makes distributed SQL interesting?

A distributed SQL system may provide:

- SQL interfaces.
- Relational schemas.
- Distributed transactions.
- Replication.
- Horizontal scaling.
- Fault tolerance.

But these capabilities do not mean all distributed SQL systems behave identically.

## 21.2 Distributed SQL challenges

- Network latency.
- Transaction coordination.
- Data placement.
- Rebalancing.
- Replication.
- Consensus overhead.
- Query planning across nodes.

## 21.3 Traditional MySQL versus distributed SQL

| Property | Traditional single-primary MySQL | Distributed SQL architecture |
|---|---|---|
| Data placement | Often one primary instance | Multiple nodes |
| Scaling | Vertical and read replicas | Distributed horizontal capabilities |
| Transactions | Local database transactions | May involve distributed coordination |
| Network dependence | Client-server communication | Internal node coordination too |
| Operations | Comparatively simpler | More complex |

This is a broad architectural comparison, not a statement that every MySQL deployment is single-server or every distributed SQL product has identical capabilities.

---

# 22. MySQL Group Replication and InnoDB Cluster 🐬

MySQL provides technologies for coordinated database availability and replication.

Two important terms are:

- Group Replication.
- InnoDB Cluster.

## 22.1 Group Replication

Group Replication enables a group of MySQL servers to coordinate replicated transactions.

It uses group communication and certification mechanisms.

It supports different deployment modes, including single-primary and multi-primary configurations.

The exact behaviour depends on configuration and supported topology.

## 22.2 InnoDB Cluster

InnoDB Cluster combines MySQL technologies for managing a high-availability cluster.

Its components include:

- MySQL servers using Group Replication.
- MySQL Router.
- MySQL Shell.

Conceptually:

```text
              APPLICATION
                   |
                   v
             MYSQL ROUTER
                   |
          +--------+--------+
          |        |        |
          v        v        v
       MYSQL A  MYSQL B  MYSQL C
          \        |       /
           \       |      /
            GROUP REPLICATION
```

## 22.3 Why use it?

- High availability.
- Coordinated replication.
- Managed cluster operations.
- Routing support.

## 22.4 Important limitation

A high-availability cluster is not automatically a complete disaster-recovery strategy.

You still need:

- Backups.
- Recovery procedures.
- Monitoring.
- Security.
- Failure testing.

---

# 23. Multi-Region Databases — When Users Live Far Apart 🌍

Imagine users access DHritii from:

- India.
- Europe.
- North America.

A single database region may introduce network latency for distant users.

A multi-region architecture distributes infrastructure geographically.

```text
                  GLOBAL USERS
                       |
              +--------+--------+
              |        |        |
              v        v        v
             INDIA   EUROPE   USA
              |        |        |
              v        v        v
           REGION A REGION B REGION C
```

## 23.1 Benefits

- Lower geographic access latency in suitable designs.
- Regional resilience.
- Data locality.
- Geographic capacity distribution.

## 23.2 Challenges

- Inter-region network latency.
- Data sovereignty.
- Conflict resolution.
- Replication delays.
- Cross-region transactions.
- Operational complexity.

## 23.3 Data locality

Some applications must store data in particular geographic regions due to legal, regulatory or business requirements.

This can influence architecture selection.

---

# 24. Consistency Models — A Wider Comparison 🧭

Different systems offer different consistency guarantees.

| Model | Main idea |
|---|---|
| Linearizability | Operations appear in one real-time-respecting order |
| Serializability | Transactions are equivalent to a serial order |
| Sequential consistency | Operations appear in a consistent order respecting each process's program order |
| Causal consistency | Causally related operations preserve their ordering |
| Eventual consistency | Replicas converge under suitable conditions |
| Read-your-writes | A client observes its previous successful writes |
| Monotonic reads | A client does not move backwards to an older observed state |

These are not interchangeable.

## 24.1 Read-your-writes example

You update your profile.

Then you read it again.

You expect to see your own update.

This is read-your-writes consistency.

## 24.2 Monotonic reads example

You read a post showing 100 likes.

Your next read should not show 90 likes because you accidentally reached an older replica.

This is the intuition behind monotonic reads.

## 24.3 Causal consistency example

You create a discussion post.

Then you add a comment to that post.

The comment should not appear before the post it depends on.

Causal consistency preserves this dependency ordering.

---

# 25. Database Selection — Match Consistency to Business Requirements 🎯

Different applications need different guarantees.

| Application | Important requirement |
|---|---|
| Bank transfer | Strong transaction correctness |
| Inventory reservation | Prevent overselling |
| Social feed | Some temporary staleness may be acceptable |
| Analytics dashboard | Slightly delayed data may be acceptable |
| Chat messaging | Ordering and delivery semantics matter |
| User profile | Read-your-writes may be important |
| Shopping cart | Correct updates and retry safety |

The correct architecture is determined by business requirements.

Do not select a consistency model because it sounds advanced.

Select it because the application needs it.

---

# 26. Engineering Case Study — DHritii Distributed Architecture 🧩

Let's design a hypothetical future architecture for DHritii.

The goal is not to distribute everything immediately.

The goal is to identify where distribution might become useful.

## 26.1 Initial architecture

```text
                  DHritii APPLICATION
                          |
                          v
                   PRIMARY DATABASE
                          |
                          v
                       MySQL
```

Suitable for an initial application with manageable workload.

## 26.2 Read-scaling architecture

```text
                   DHritii APP
                        |
                +-------+-------+
                |               |
                v               v
              WRITES          READS
                |               |
                v               v
             PRIMARY         REPLICA
                |
                +--- REPLICATION
```

Potentially useful for read-heavy operations.

## 26.3 Sharded architecture

```text
                    DHritii APP
                         |
                         v
                   SHARD ROUTER
                         |
            +------------+------------+
            |            |            |
            v            v            v
         SHARD A      SHARD B      SHARD C
            |            |            |
            v            v            v
         TENANTS      TENANTS      TENANTS
```

Potentially useful when data volume and write demand justify distributing ownership.

## 26.4 Proposed architecture evaluation

| Component | Question |
|---|---|
| Primary database | What is the transactional source of truth? |
| Read replicas | Which reads can tolerate replica lag? |
| Cache | Which data can be cached safely? |
| Sharding | Is one primary becoming a measurable bottleneck? |
| Vector database | Does vector workload justify a specialised engine? |
| Analytics system | Should analytical queries be isolated? |
| Recovery | How much data loss and downtime is acceptable? |

This is an evaluation blueprint, not a final production architecture.

---

# 27. Practical Lab 01 — Simulate Replication Lag 🧪

## Objective

Understand why reading from replicas can return stale data.

### Experiment design

Create two disposable database instances.

Configure replication according to the supported MySQL version and topology.

### Steps

1. Insert a test record into the source.
2. Verify that it appears on the replica.
3. Update the record on the source.
4. Observe replication status.
5. Read from the replica.
6. Observe whether the update is already visible.
7. Repeat under a controlled workload.

### Questions

- How is replication progress measured?
- What happens when the replica falls behind?
- How should the application route immediate reads?
- How would you detect replica lag?

### Expected outcome

A documented understanding of replication behaviour.

---

# 28. Practical Lab 02 — Compare Scaling Strategies 🧪

Design three theoretical or practical configurations.

### Configuration A

One database server.

### Configuration B

One primary and two read replicas.

### Configuration C

Three shards.

Compare:

- Read capacity.
- Write capacity.
- Data placement.
- Query routing.
- Failure handling.
- Operational complexity.
- Cross-node transactions.

Do not assume the configurations have equal hardware or performance without measuring them.

---

# 29. Practical Lab 03 — Model a Network Partition 🧪

Use a disposable distributed-system environment or a conceptual simulation.

Study this situation:

```text
NODE A ----- NODE B ----- NODE C

       NETWORK PARTITION

NODE A       X       NODE B
                       |
                       |
                     NODE C
```

Answer:

1. Which nodes can communicate?
2. Can a majority quorum still be formed?
3. Which operations can safely continue?
4. Which operations must wait or fail?
5. What happens after connectivity returns?

Do not experiment by disrupting a production network.

---

# 30. Practical Lab 04 — Design a Sharding Strategy 🧪

Consider 300,000 hypothetical student records.

Evaluate three approaches:

- Range-based sharding.
- Hash-based sharding.
- Directory-based sharding.

Use these requirements:

- Student lookup by ID.
- Tenant-based queries.
- Department-level reports.
- Data migration.
- Future capacity expansion.

Write a short architecture decision record.

Explain why your selected sharding key is appropriate.

---

# 31. Practical Lab 05 — Distributed Transaction Design 🧪

Consider an online course purchase.

Operations:

1. Reserve course capacity.
2. Process payment.
3. Create enrolment.
4. Send confirmation.

Design two possible solutions.

### Solution A

Distributed transaction using a coordination protocol.

### Solution B

Saga with compensating actions.

Compare:

- Atomicity.
- Failure recovery.
- Complexity.
- Intermediate states.
- Retry handling.
- Idempotency.

Explain which model better fits the requirements you defined.

---

# 32. Advanced Engineering Challenge — The Global University 🌎

A university has:

- 500,000 students.
- Multiple campuses.
- Users across multiple countries.
- A large learning platform.
- Transactional enrolment.
- Analytics dashboards.
- Learning activity events.

Design a database architecture.

Your report must answer:

1. Should the system use vertical or horizontal scaling?
2. Does it need read replicas?
3. Is sharding justified?
4. Which data should remain strongly consistent?
5. Which data may tolerate eventual consistency?
6. How should the system handle network partitions?
7. How should failover work?
8. What is the backup and recovery strategy?
9. How will the application avoid duplicate payments?
10. How will you monitor distributed failures?

There is no universal correct architecture.

Your architecture must be supported by explicit requirements and trade-off analysis.

---

# 33. AKTU and GATE Preparation 🎓

## Important theory questions

1. Define a distributed database.
2. Differentiate vertical and horizontal scaling.
3. Explain replication.
4. Explain sharding.
5. Differentiate sharding and partitioning.
6. What is replication lag?
7. Explain asynchronous and semisynchronous replication.
8. What is database failover?
9. Explain split brain.
10. Define strong consistency.
11. Explain eventual consistency.
12. Differentiate linearizability and serializability.
13. State the CAP theorem.
14. Explain network partition.
15. What is PACELC?
16. Explain range-based and hash-based sharding.
17. What is a distributed transaction?
18. Explain two-phase commit.
19. Explain the saga pattern.
20. Define idempotency.
21. What is quorum?
22. Explain consensus.
23. Describe the purpose of Raft.
24. What is distributed SQL?
25. Explain the purpose of MySQL Group Replication.

## Numerical practice

### Question 1 — Quorum

A distributed system contains seven nodes.

Calculate majority quorum.

\[
Quorum = \lfloor N/2 \rfloor + 1
\]

\[
= \lfloor 7/2 \rfloor + 1
\]

\[
=3+1=4
\]

Answer: Four nodes.

### Question 2 — Replication lag

A replica applies 8,000 events per second.

New events arrive at 10,000 events per second.

What happens to the backlog?

\[
Backlog\ Growth = Arrival\ Rate - Apply\ Rate
\]

\[
=10000-8000
\]

\[
=2000\ events/second
\]

The backlog grows by approximately 2,000 events per second while these rates remain constant.

### Question 3 — Shard distribution

A dataset contains 900,000 records distributed evenly across three shards.

\[
Records\ Per\ Shard = \frac{900000}{3}
\]

\[
=300000
\]

Each shard contains 300,000 records under the equal-distribution assumption.

---

# 34. Professional Engineering Review Checklist 🏆

## Distributed architecture

- [ ] Explain distributed databases.
- [ ] Differentiate vertical and horizontal scaling.
- [ ] Explain replication.
- [ ] Explain sharding.
- [ ] Differentiate partitioning and sharding.
- [ ] Understand read replicas.
- [ ] Explain replication lag.

## Consistency

- [ ] Explain strong consistency.
- [ ] Explain eventual consistency.
- [ ] Understand linearizability.
- [ ] Understand serializability.
- [ ] Explain read-your-writes.
- [ ] Understand causal consistency.
- [ ] Apply consistency models to business requirements.

## Distributed systems

- [ ] Understand CAP.
- [ ] Explain network partitions.
- [ ] Understand PACELC.
- [ ] Explain quorum.
- [ ] Understand consensus.
- [ ] Describe Raft conceptually.
- [ ] Understand split brain.

## Transaction engineering

- [ ] Explain distributed transactions.
- [ ] Understand two-phase commit.
- [ ] Explain saga.
- [ ] Differentiate compensation and rollback.
- [ ] Implement idempotency concepts.
- [ ] Understand retry safety.

## Architecture evaluation

- [ ] Compare traditional and distributed SQL.
- [ ] Understand MySQL Group Replication.
- [ ] Understand InnoDB Cluster.
- [ ] Evaluate multi-region architecture.
- [ ] Identify hot-shard risks.
- [ ] Evaluate operational complexity.

## Practical engineering

- [ ] Design a replication experiment.
- [ ] Design a sharding strategy.
- [ ] Model a network partition.
- [ ] Design distributed transaction handling.
- [ ] Prepare an architecture decision record.

---

# 35. Final Engineering Insight 💡

A distributed database is not simply a database copied across multiple computers.

It is a coordinated system that must deal with communication delays, partial failures, data placement, transaction ordering and consistency guarantees.

The more machines you introduce, the more coordination problems you must solve.

That is why good database engineering is not about distributing everything.

It is about understanding exactly when distribution provides enough value to justify its complexity.

**A simple, well-engineered database is often better than an unnecessarily distributed database.** 🧠

---

# 36. Knowledge Bridge — Module 04 Is Next 🌉

We have now studied:

- Database consistency.
- Replication.
- Sharding.
- Distributed transactions.
- CAP and PACELC.
- Consensus.
- Scalability.
- Distributed SQL.

Now we are ready to design complete database architectures.

Our next module will combine the knowledge from Modules 01, 02 and 03.

## Next Module

**MySQL L4 — Module 04: Database Architecture Selection, System Design and Technology Decision Engineering.**

We will learn how professional engineers turn business requirements into database architecture decisions. 🚀

---

## Module Completion Status 🏁

**Learning material:** Complete.

**Conceptual understanding:** Requires practice and self-assessment.

**Practical mastery:** Pending completion of the distributed architecture laboratories.

**Professional evidence:** Architecture decision record and distributed-system evaluation report required.
