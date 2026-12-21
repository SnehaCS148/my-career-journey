# 🚀 APACHE CASSANDRA
# LEVEL 03 — ENGINEER ⚙️
## DISTRIBUTED DATABASE ENGINEERING

> 🧠 Move beyond using a distributed database. Understand, engineer, evaluate and troubleshoot the distributed mechanisms that make it work.

**Level:** 03 of 06  
**Difficulty:** Intermediate → Advanced  
**Primary Domain:** Distributed Systems and Database Engineering  
**Database:** Apache Cassandra  
**Primary Goal:** Understand and engineer Cassandra's internal distributed behaviour.

---

# 🌌 00. WELCOME TO LEVEL 03!

Hey engineer! 👨🏻‍💻

Ab tak tumne database ke saath kaafi kaam kar liya:

- Database fundamentals samjhe.
- Cassandra architecture explore ki.
- CQL queries likhi.
- Data models design kiye.
- Python aur FastAPI se integration ki.
- Backend application architecture build karna seekha.

Lekin ab ek interesting question:

**Agar Cassandra ek distributed database hai, toh uska data multiple machines mein actually distribute kaise hota hai?**

Aur usse bhi interesting:

- Agar ek node crash ho jaye toh?
- Agar do replicas par different values hon toh?
- Agar network connection toot jaye toh?
- Agar ek data centre unavailable ho jaye toh?
- Agar ek node bahut zyada traffic receive karne lage toh?
- Agar data replicas mein synchronise na ho toh?

Yeh questions tumhe database user se distributed database engineer banayenge. 😎

## 00.1 The distributed database laboratory

Imagine karo tumhare paas ek library hai.

Ek library mein saari books rakhne ke bajaye tumne books ko multiple buildings mein distribute kar diya.

```text
                  🏛️ LIBRARY SYSTEM
                         |
           +-------------+-------------+
           |             |             |
           v             v             v
        BUILDING A    BUILDING B    BUILDING C
           |             |             |
           v             v             v
        BOOKS         BOOKS         BOOKS
```

Ab problems dekho:

- Book kis building mein rakhi jayegi?
- Duplicate copies kahan hongi?
- Ek building unavailable ho toh?
- Do copies different information show karein toh?
- New books sab buildings tak kaise pahunchengi?

Exactly isi tarah distributed databases ko solve karna padta hai.

Cassandra in problems ko distributed architecture, partitioning, replication, consistency, coordination aur recovery mechanisms ke through handle karta hai.

## 00.2 Level 03 mission

By the end of this level, you should be able to:

1. Explain how Cassandra distributes data.
2. Understand partition ownership and token ranges.
3. Analyse partition distribution.
4. Design replication strategies.
5. Understand consistency guarantees.
6. Investigate replica divergence.
7. Understand SSTables and compaction behaviour.
8. Understand distributed write and read paths.
9. Explain LWT and distributed coordination.
10. Understand failure detection.
11. Investigate node failures.
12. Understand recovery and repair mechanisms.
13. Analyse multi-datacenter behaviour.
14. Identify distributed-system bottlenecks.
15. Engineer reliable Cassandra deployments.
16. Debug real distributed database problems.

---

# 🧭 01. COMPLETE LEVEL 03 LEARNING MAP

```text
                 LEVEL 03
             DISTRIBUTED DATABASE
                 ENGINEERING
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
   MODULE 01       MODULE 02        MODULE 03
   PARTITIONING    REPLICATION      DISTRIBUTED
   AND DATA        AND              STORAGE
   DISTRIBUTION    CONSISTENCY      AND COMPACTION
       |               |               |
       +---------------+---------------+
                       |
                       v
                MODULE 04
             DISTRIBUTED TRANSACTIONS
               AND COORDINATION
                       |
                       v
                MODULE 05
              FAILURE DETECTION
                AND RECOVERY
                       |
                       v
                 FINAL CAPSTONE
                       |
                       v
            DISTRIBUTED CASSANDRA
              ENGINEERING LAB
```

## Level 03 module structure

| Module | Title | Primary focus |
|---|---|---|
| 01 | Partitioning and Data Distribution Engineering | How Cassandra distributes data |
| 02 | Replication and Consistency Engineering | How copies of data are maintained |
| 03 | Distributed Storage and Compaction Engineering | How data is stored internally |
| 04 | Distributed Transactions and Coordination | How distributed operations coordinate |
| 05 | Failure Detection, Recovery and Distributed Reliability | How Cassandra survives and recovers from failures |

**Total:** 5 modules.

**Level capstone:** Distributed Cassandra Engineering Laboratory.

---

# 🧩 MODULE 01 — PARTITIONING AND DATA DISTRIBUTION ENGINEERING

## 🎯 Module mission

Understand how Cassandra decides where data belongs and how it distributes that data across nodes.

Imagine tumhare paas 10 lakh student records hain.

Agar saare records ek hi machine par store kar diye toh kya hoga?

- Storage pressure increase hoga.
- Query load increase hoga.
- Single machine bottleneck ban sakti hai.
- Failure hone par large portion of data inaccessible ho sakta hai.

Cassandra data ko multiple nodes mein distribute karta hai.

But how?

That's our mission.

## Chapter roadmap

| Chapter | Topic |
|---|---|
| 01 | Distributed Data Partitioning Fundamentals |
| 02 | Partition Keys and Data Placement |
| 03 | Token Architecture and Token Generation |
| 04 | Consistent Hashing |
| 05 | Cassandra Token Ring |
| 06 | Murmur3Partitioner |
| 07 | Token Ranges and Ownership |
| 08 | Virtual Nodes (vnodes) |
| 09 | Partition Distribution Across Nodes |
| 10 | Replica Placement and Partition Ownership |
| 11 | Data Locality and Routing |
| 12 | Coordinator Node and Request Routing |
| 13 | Token-Aware Routing |
| 14 | Hot Partitions and Data Skew |
| 15 | Partition Size and Distribution Analysis |
| 16 | Partition Sizing and Workload Engineering |
| 17 | Node Addition and Token Redistribution |
| 18 | Node Removal and Data Movement |
| 19 | Rebalancing and Cluster Expansion |
| 20 | Partitioning Performance and Optimisation |

## 01.1 What is partitioning?

Partitioning means dividing a large dataset into smaller logical groups.

Example:

```text
          1,000,000 STUDENTS
                  |
                  v
             PARTITIONING
                  |
       +----------+----------+
       |          |          |
       v          v          v
    PARTITION   PARTITION   PARTITION
       A           B          C
       |           |          |
       v           v          v
    NODE 1       NODE 2     NODE 3
```

Cassandra uses the partition key to determine the token associated with a partition.

The partitioner's token mapping determines where the partition belongs in the cluster's token space.

## 01.2 Understand the token ring

Imagine a circular road.

Every node owns some section of the road.

```text
               TOKEN RING

             NODE A
          .------------.
        /                \
       /                  \
 NODE D                    NODE B
       \                  /
        \                /
          '------------'
             NODE C
```

This is a conceptual visualisation.

The real Cassandra token space is numeric, not a physical circular network.

For the common Murmur3Partitioner, tokens occupy a signed 64-bit range.

The token ring helps distribute partition ownership across nodes.

## 01.3 Consistent hashing

Consistent hashing maps partition keys into a token space.

Conceptually:

```text
PARTITION KEY
      |
      v
HASH FUNCTION
      |
      v
TOKEN
      |
      v
TOKEN RING
      |
      v
REPLICA PLACEMENT
```

Why is this useful?

When nodes are added or removed, consistent hashing helps limit how much data needs to move compared with a naive fixed modulo partitioning scheme.

## 01.4 Virtual nodes

A virtual node is a token range owned by a physical Cassandra node.

Instead of assigning one large continuous range to every node, Cassandra can assign multiple token ranges to each node.

```text
PHYSICAL NODE A
   |
   +-- VNODE 1
   +-- VNODE 2
   +-- VNODE 3
   +-- VNODE 4
```

Benefits:

- More flexible token distribution.
- Easier cluster expansion.
- More balanced ownership in suitable topologies.

But vnodes do not automatically guarantee perfectly balanced workload.

A cluster can have balanced token ownership and still suffer from hot partitions.

## 01.5 Hot partitions

Suppose one partition receives most of the traffic.

```text
NODE 1  ████
NODE 2  ████
NODE 3  ████████████████████
```

Node 3 becomes a bottleneck.

Possible causes:

- Poor partition-key design.
- Highly popular records.
- Large partitions.
- Uneven request distribution.
- Time-series data without suitable bucketing.

Solutions depend on workload.

Possible strategies:

- Redesign partition keys.
- Introduce time buckets.
- Split oversized access patterns.
- Use carefully designed bucketing.
- Analyse request distribution.

## Practical labs

1. Generate sample partition keys.
2. Calculate Murmur3 tokens.
3. Visualise token ranges.
4. Build a token ownership report.
5. Compare vnode distributions.
6. Identify hot partitions from workload data.
7. Simulate node addition.
8. Analyse redistribution behaviour.

## Module 01 project

### 🛠️ Cassandra Partition Distribution Explorer

Build a tool that:

- Accepts sample partition keys.
- Calculates their tokens.
- Visualises token distribution.
- Displays node ownership.
- Simulates vnode assignment.
- Detects skewed distributions.
- Generates a partition analysis report.

Suggested stack:

- Python.
- FastAPI.
- React.
- TypeScript.
- Cassandra Python Driver.
- Visualisation library.
- Pytest.

### Module 01 completion criteria

- [ ] Explain partitioning.
- [ ] Explain token generation.
- [ ] Understand consistent hashing.
- [ ] Explain token ring.
- [ ] Understand Murmur3Partitioner.
- [ ] Explain vnodes.
- [ ] Analyse partition distribution.
- [ ] Detect hot partitions.
- [ ] Understand node expansion.
- [ ] Complete Partition Distribution Explorer.

---

# 🧩 MODULE 02 — REPLICATION AND CONSISTENCY ENGINEERING

## 🎯 Module mission

Understand how Cassandra maintains multiple copies of data and how it decides when a distributed read or write can succeed.

This module answers one major question:

**Agar data multiple nodes par stored hai, toh Cassandra ensure kaise karta hai ki application ko acceptable data mile?**

## Chapter roadmap

| Chapter | Topic |
|---|---|
| 01 | Distributed Replication Fundamentals |
| 02 | Replication Factor |
| 03 | SimpleStrategy |
| 04 | NetworkTopologyStrategy |
| 05 | Data Centre and Rack-Aware Placement |
| 06 | Snitches and Topology Awareness |
| 07 | Replica Placement |
| 08 | Coordinator and Replica Communication |
| 09 | Consistency Level Fundamentals |
| 10 | ONE, TWO, THREE and ALL |
| 11 | QUORUM and LOCAL_QUORUM |
| 12 | EACH_QUORUM |
| 13 | Read and Write Consistency |
| 14 | Consistency and Availability Trade-offs |
| 15 | Read Repair |
| 16 | Hinted Handoff |
| 17 | Anti-Entropy Repair |
| 18 | Merkle Trees and Replica Comparison |
| 19 | Multi-Datacenter Replication |
| 20 | Replica Divergence and Consistency Engineering |

## 02.1 What is replication?

Replication means maintaining copies of data on multiple nodes.

Suppose one student record is stored with replication factor 3.

```text
          STUDENT RECORD
                 |
        +--------+--------+
        |        |        |
        v        v        v
      NODE A   NODE B   NODE C
      COPY 1   COPY 2   COPY 3
```

If one node becomes unavailable, other replicas may still serve requests.

Replication improves fault tolerance, but it is not a backup strategy.

## 02.2 Replication factor

Replication Factor (RF) determines how many replicas are maintained within a replication scope.

For example:

```text
RF = 3

REPLICA 1
REPLICA 2
REPLICA 3
```

The appropriate RF depends on:

- Cluster topology.
- Data-centre design.
- Availability requirements.
- Storage budget.
- Workload.
- Recovery strategy.

## 02.3 SimpleStrategy vs NetworkTopologyStrategy

### SimpleStrategy

A simple replication strategy that places replicas around the token ring.

It does not provide rack-aware placement.

It is generally suitable for development and simple test environments, not production multi-datacenter designs.

### NetworkTopologyStrategy

Allows replication factors to be configured independently for each data centre.

Example:

```sql
CREATE KEYSPACE studenthub
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3,
    'dc2': 3
};
```

This example assumes the cluster actually contains data centres named `dc1` and `dc2`.

The names must match the configured topology.

## 02.4 Consistency levels

Suppose RF = 3.

How many replicas must respond before the operation succeeds?

That depends on consistency level.

```text
          RF = 3
             |
     +-------+-------+
     |       |       |
     v       v       v
   NODE A  NODE B  NODE C
```

Example:

| Consistency level | Required responses |
|---|---:|
| ONE | 1 |
| TWO | 2 |
| THREE | 3 |
| QUORUM | 2 |
| ALL | 3 |

For RF = 3:

```text
QUORUM = floor(RF / 2) + 1

QUORUM = 2
```

For multi-datacenter deployments, local and global consistency scopes must be understood separately.

## 02.5 Read repair

Read repair helps reconcile replica differences encountered during reads, according to Cassandra's configured behaviour and version.

It is not a substitute for planned repair operations.

## 02.6 Hinted handoff

Suppose a replica is temporarily unavailable.

Cassandra may store a hint for that unavailable replica, subject to configured behaviour and limits.

When the replica becomes available, the hint can help deliver missed mutations.

But hinted handoff is not a replacement for anti-entropy repair.

## 02.7 Anti-entropy repair

Repair compares replica data and reconciles differences.

Cassandra uses Merkle-tree-based comparison techniques as part of repair.

Conceptual view:

```text
           REPLICA A
               |
               v
          MERKLE TREE
               |
               |
          COMPARISON
               |
               |
               v
          MERKLE TREE
               |
               v
           REPLICA B
```

The goal is to identify differences without blindly transferring every byte.

## 02.8 Replication and consistency are different

Important distinction:

**Replication determines where copies exist.**

**Consistency level determines what acknowledgement requirements apply to an operation.**

Do not confuse the two.

## Practical labs

1. Configure RF.
2. Compare replication strategies.
3. Inspect replica placement.
4. Execute queries with different consistency levels.
5. Observe behaviour when a replica becomes unavailable.
6. Study hinted handoff.
7. Perform anti-entropy repair.
8. Analyse replica divergence.
9. Experiment with multi-DC consistency.
10. Document availability and latency trade-offs.

## Module 02 project

### 🛠️ Cassandra Replication and Consistency Simulator

Build an educational simulator that:

- Models replica placement.
- Accepts replication factor.
- Simulates node availability.
- Models consistency-level acknowledgement requirements.
- Displays successful and unsuccessful operations.
- Explains quorum calculations.
- Demonstrates replica divergence.
- Visualises repair workflows.

Clearly label simulated behaviour separately from actual Cassandra behaviour.

### Module 02 completion criteria

- [ ] Explain replication.
- [ ] Understand RF.
- [ ] Compare replication strategies.
- [ ] Understand rack awareness.
- [ ] Understand consistency levels.
- [ ] Calculate quorum.
- [ ] Understand read repair.
- [ ] Understand hinted handoff.
- [ ] Understand anti-entropy repair.
- [ ] Understand multi-DC replication.
- [ ] Complete Replication and Consistency Simulator.

---

# 🧩 MODULE 03 — DISTRIBUTED STORAGE AND COMPACTION ENGINEERING

## 🎯 Module mission

Understand how Cassandra stores data internally, how writes become persistent storage structures, and why compaction matters.

Till now tum queries aur distributed architecture ke external behaviour ko understand kar rahe the.

Ab database ke storage engine ke andar jaayenge. 🔬

## Chapter roadmap

| Chapter | Topic |
|---|---|
| 01 | Cassandra Storage Engine Fundamentals |
| 02 | Write Path Architecture |
| 03 | Commit Log |
| 04 | Memtables |
| 05 | Memtable Flush |
| 06 | SSTables |
| 07 | Immutable Storage Structures |
| 08 | Read Path Architecture |
| 09 | Bloom Filters |
| 10 | Partition Index and Summary |
| 11 | Compression and Data Blocks |
| 12 | Tombstones |
| 13 | Deletion and Expiration |
| 14 | Compaction Fundamentals |
| 15 | Size-Tiered Compaction Strategy |
| 16 | Leveled Compaction Strategy |
| 17 | Time-Window Compaction Strategy |
| 18 | Compaction Throughput and Resource Management |
| 19 | Disk Space and Storage Amplification |
| 20 | Storage Performance and Optimisation |

## 03.1 What happens when data is written?

Suppose application executes:

```sql
INSERT INTO students_by_id (
    student_id,
    name
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    'Aman'
);
```

Does Cassandra immediately write every value into a normal database table file?

No.

Its storage engine uses multiple structures.

Simplified write path:

```text
          WRITE REQUEST
                |
                v
          COMMIT LOG
                |
                v
            MEMTABLE
                |
                v
          MEMTABLE FLUSH
                |
                v
             SSTABLE
                |
                v
        PERSISTENT STORAGE
```

The exact internal sequence includes additional coordination and acknowledgement behaviour, but this diagram captures the core storage concepts.

## 03.2 Commit Log

Commit Log helps Cassandra recover mutations after a crash.

Think of it as a durable record of operations.

```text
WRITE
  |
  v
COMMIT LOG
  |
  v
DURABLE MUTATION RECORD
```

## 03.3 Memtable

A Memtable is an in-memory data structure that stores mutations before being flushed to disk as SSTables.

Think:

- Memtable = working desk.
- SSTable = organised storage cabinet.

## 03.4 SSTable

SSTable stands for Sorted String Table.

It is an immutable on-disk storage structure.

Immutable means Cassandra does not normally modify existing SSTable contents in place.

New mutations are written through the storage engine and eventually flushed into new SSTables.

```text
          MEMTABLE
              |
              v
           FLUSH
              |
      +-------+-------+
      |       |       |
      v       v       v
   SSTABLE  SSTABLE  SSTABLE
      A       B       C
```

## 03.5 Why compaction is needed

Imagine tumne same student's information multiple times update ki.

Different SSTables may contain different versions of data.

Cassandra needs mechanisms to combine storage structures and discard obsolete information when safe.

This is where compaction comes in.

```text
 SSTABLE A   SSTABLE B   SSTABLE C
     |           |           |
     +-----------+-----------+
                 |
                 v
              COMPACTION
                 |
                 v
          NEW SSTABLE SET
```

Compaction can:

- Merge SSTables.
- Reconcile versions.
- Remove eligible obsolete data.
- Reduce the number of SSTables involved in reads.

It also consumes CPU, disk I/O and temporary disk space.

## 03.6 Compaction strategies

### Size-Tiered Compaction Strategy (STCS)

Groups SSTables of similar size for compaction.

Useful for some write-heavy workloads.

### Leveled Compaction Strategy (LCS)

Organises SSTables into levels with size and overlap constraints.

Can improve read predictability for suitable workloads but may increase write amplification.

### Time-Window Compaction Strategy (TWCS)

Groups SSTables around time windows.

Often useful for time-series and TTL-oriented workloads when data lifecycle is designed appropriately.

No compaction strategy is universally best.

Choose based on workload characteristics.

## 03.7 Tombstones

Cassandra does not simply erase a value from every replica immediately when you issue DELETE.

It records deletion information through tombstones.

Why?

Because replicas may be temporarily unavailable.

Without deletion markers, an older value might reappear during later reconciliation.

```text
OLD VALUE
    |
    v
DELETE MUTATION
    |
    v
TOMBSTONE
    |
    v
RECONCILIATION
    |
    v
ELIGIBLE FOR REMOVAL
```

Tombstone removal depends on safe conditions, including repair state and grace-period behaviour.

## Practical labs

1. Inspect Cassandra storage directories.
2. Observe SSTable creation.
3. Study memtable flush behaviour.
4. Inspect commit log configuration.
5. Explore SSTable metadata.
6. Compare compaction strategies.
7. Generate tombstones.
8. Observe compaction.
9. Measure disk-space usage.
10. Analyse read and write performance.

## Module 03 project

### 🛠️ Cassandra Storage Engine Explorer

Build a learning tool that:

- Visualises write path.
- Models commit log.
- Models memtables.
- Demonstrates SSTable creation.
- Simulates compaction.
- Shows tombstone lifecycle.
- Compares compaction strategies.
- Displays storage amplification concepts.

The simulator must clearly distinguish conceptual simulation from actual Cassandra internals.

### Module 03 completion criteria

- [ ] Explain write path.
- [ ] Understand commit log.
- [ ] Understand memtables.
- [ ] Understand SSTables.
- [ ] Explain read path.
- [ ] Understand Bloom filters.
- [ ] Understand tombstones.
- [ ] Explain compaction.
- [ ] Compare STCS, LCS and TWCS.
- [ ] Understand storage amplification.
- [ ] Complete Storage Engine Explorer.

---

# 🧩 MODULE 04 — DISTRIBUTED TRANSACTIONS AND COORDINATION

## 🎯 Module mission

Understand how distributed nodes coordinate operations when data is replicated across machines.

This module answers:

**When multiple nodes participate in a database operation, how does Cassandra coordinate the work?**

## Chapter roadmap

| Chapter | Topic |
|---|---|
| 01 | Distributed Coordination Fundamentals |
| 02 | Coordinator Node Architecture |
| 03 | Replica Coordination |
| 04 | Distributed Write Coordination |
| 05 | Distributed Read Coordination |
| 06 | Mutation Ordering and Timestamps |
| 07 | Last-Write-Wins Reconciliation |
| 08 | Distributed Conflict Resolution |
| 09 | Lightweight Transactions |
| 10 | Paxos Fundamentals |
| 11 | Paxos and Conditional Writes |
| 12 | Serial Consistency |
| 13 | LOCAL_SERIAL |
| 14 | Linearizability Fundamentals |
| 15 | Distributed Counters |
| 16 | Batch Operations |
| 17 | Logged and Unlogged Batches |
| 18 | Cross-Partition Coordination |
| 19 | Distributed Transaction Limitations |
| 20 | Coordination Performance and Correctness |

## 04.1 What is coordination?

Imagine three people maintaining copies of the same important document.

One person wants to update it.

The system needs to coordinate how that update is handled.

In a distributed database, multiple nodes may participate in one operation.

Coordination helps determine:

- Which nodes receive the operation.
- Which acknowledgements are required.
- How concurrent operations are reconciled.
- Whether conditional operations can proceed.
- How failures affect the result.

## 04.2 Coordinator node

A coordinator is the node handling a particular client request.

Cassandra is peer-to-peer; it does not have one permanent master responsible for every request.

```text
          CLIENT
             |
             v
        COORDINATOR
             |
       +-----+-----+
       |     |     |
       v     v     v
     REPLICA REPLICA REPLICA
       A      B      C
```

Different requests may be handled by different coordinators.

## 04.3 Last-write-wins reconciliation

Cassandra uses timestamp-based reconciliation for ordinary mutations.

Conceptually, when conflicting values exist, timestamp ordering is important.

But timestamp-based conflict resolution has implications:

- Clock synchronisation matters.
- Application-supplied timestamps must be handled carefully.
- Concurrent updates can overwrite each other.
- A later timestamp does not automatically mean a user's operation was logically later.

## 04.4 Lightweight Transactions

LWT means Lightweight Transaction.

Cassandra uses Paxos-based coordination for conditional operations.

Example:

```sql
INSERT INTO students_by_id (
    student_id,
    name
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    'Aman'
)
IF NOT EXISTS;
```

The operation is conditional.

It should only be applied if the condition is satisfied.

LWT provides stronger coordination guarantees than ordinary writes, but it is more expensive.

## 04.5 Paxos

Paxos is a distributed consensus protocol.

It helps nodes agree on a proposed value under defined assumptions.

Conceptual flow:

```text
        PROPOSAL
            |
            v
       COORDINATION
            |
            v
        ACCEPTANCE
            |
            v
       AGREEMENT
            |
            v
       COMMIT RESULT
```

This is a simplified educational representation, not a complete protocol trace.

## 04.6 Serial consistency

LWT operations use serial consistency settings.

Examples:

- SERIAL
- LOCAL_SERIAL

These control the scope of serial coordination.

The appropriate choice depends on the consistency and datacenter requirements.

## 04.7 Batches

Cassandra supports different batch types:

- Logged batch.
- Unlogged batch.
- Counter batch.

Important:

A Cassandra batch is not a general-purpose relational transaction.

Do not use large multi-partition batches as a replacement for proper data modelling or transaction design.

## Practical labs

1. Inspect coordinator behaviour.
2. Observe replica coordination.
3. Study mutation timestamps.
4. Simulate conflicting updates.
5. Execute conditional writes.
6. Compare ordinary writes with LWT.
7. Study Paxos concepts.
8. Compare serial consistency settings.
9. Experiment with logged and unlogged batches.
10. Analyse cross-partition batch overhead.

## Module 04 project

### 🛠️ Cassandra Coordination Visualiser

Build a simulator that:

- Visualises coordinator selection.
- Displays replica requests.
- Models acknowledgement requirements.
- Explains timestamp-based reconciliation.
- Demonstrates conditional writes.
- Visualises simplified Paxos stages.
- Compares ordinary writes and LWT.
- Explains batch limitations.

### Module 04 completion criteria

- [ ] Understand coordinator architecture.
- [ ] Understand replica coordination.
- [ ] Explain distributed reads and writes.
- [ ] Understand timestamps.
- [ ] Explain last-write-wins.
- [ ] Understand LWT.
- [ ] Explain Paxos fundamentals.
- [ ] Understand serial consistency.
- [ ] Compare batch types.
- [ ] Understand coordination overhead.
- [ ] Complete Coordination Visualiser.

---

# 🧩 MODULE 05 — FAILURE DETECTION, RECOVERY AND DISTRIBUTED RELIABILITY

## 🎯 Module mission

Understand how Cassandra detects unavailable nodes, handles temporary failures and restores cluster consistency.

This module is where distributed-systems engineering becomes real.

Imagine your Cassandra cluster has five nodes.

One suddenly stops responding.

What happens?

```text
           CASSANDRA CLUSTER
                  |
       +----------+----------+
       |          |          |
       v          v          v
     NODE A     NODE B     NODE C

                  |
                  v
              NODE D
                  |
             ❌ FAILURE

                  |
                  v
              NODE E
```

The cluster must determine whether the node is unavailable and handle requests appropriately.

## Chapter roadmap

| Chapter | Topic |
|---|---|
| 01 | Distributed Failure Fundamentals |
| 02 | Failure Detection Architecture |
| 03 | Gossip Protocol |
| 04 | Heartbeats |
| 05 | Phi Accrual Failure Detector |
| 06 | Node Failure Detection |
| 07 | Network Partitions |
| 08 | Node Down and Node Recovery |
| 09 | Hinted Handoff |
| 10 | Replica Repair |
| 11 | Anti-Entropy Repair |
| 12 | Streaming and Data Transfer |
| 13 | Bootstrap and Node Addition |
| 14 | Decommission and Node Removal |
| 15 | Replacement and Recovery Workflows |
| 16 | Node Restart and Recovery |
| 17 | Multi-Datacenter Failure Scenarios |
| 18 | Disaster Recovery Concepts |
| 19 | Operational Reliability and Incident Analysis |
| 20 | Failure Testing and Chaos Engineering |

## 05.1 What is failure detection?

Failure detection means identifying nodes that may no longer be available.

In a distributed system, detecting failure is difficult.

A node may be:

- Completely crashed.
- Temporarily overloaded.
- Experiencing network delay.
- Unreachable because of a network partition.
- Restarting.
- Responding slowly.

A slow node is not necessarily a dead node.

## 05.2 Gossip protocol

Gossip is a distributed communication mechanism through which Cassandra nodes exchange cluster membership and state information.

Imagine students sharing information with other students.

```text
NODE A <----> NODE B
  |              |
  v              v
NODE C <----> NODE D
```

Information gradually spreads across the cluster.

Gossip helps nodes maintain knowledge about cluster membership and state.

It does not replicate application data.

## 05.3 Heartbeats

Heartbeats help track node liveness.

A node periodically communicates signs of activity.

If expected communication is missing or delayed, failure detection may suspect a problem.

## 05.4 Phi Accrual Failure Detector

Cassandra uses a Phi Accrual Failure Detector.

Instead of treating a missed heartbeat as an immediate definitive failure, it calculates a suspicion value based on observed heartbeat arrival behaviour.

A larger phi value indicates stronger suspicion that the node is unavailable.

Important:

Phi is not simply the literal probability that a node has failed.

## 05.5 Network partitions

A network partition occurs when parts of a distributed system cannot communicate properly.

```text
          CLUSTER
             |
       +-----+-----+
       |           |
       v           v
    GROUP A     GROUP B

       ❌ NETWORK BREAK
```

Some nodes may still operate within their reachable group.

The system must handle the resulting availability and consistency trade-offs.

## 05.6 Node recovery

When an unavailable node returns, its data may be stale.

Cassandra uses several mechanisms and operational procedures to restore correctness.

These include:

- Hinted handoff.
- Repair.
- Streaming.
- Bootstrap and replacement workflows.
- Node-specific recovery procedures.

The correct workflow depends on the failure scenario.

## 05.7 Repair is important

Replication alone does not guarantee that replicas remain synchronised forever.

Repair is essential to reconcile replica data.

Operators must plan and execute repair appropriately.

## 05.8 Bootstrap and decommission

### Bootstrap

A new node joins the cluster and receives the data required for its assigned token ranges.

### Decommission

A node is intentionally removed from the cluster through an orderly procedure.

These operations involve data movement and must be planned carefully.

## 05.9 Chaos engineering

Chaos engineering means deliberately introducing controlled failures to understand system behaviour.

Example experiments:

- Stop a node.
- Restart a node.
- Introduce network latency.
- Interrupt connectivity.
- Observe replica availability.
- Measure recovery time.
- Verify repair behaviour.

Only perform destructive experiments in isolated test environments.

## Practical labs

1. Observe gossip state.
2. Inspect node status.
3. Study heartbeat behaviour.
4. Observe failure detection.
5. Stop a test node.
6. Examine cluster response.
7. Restart the node.
8. Observe recovery.
9. Execute repair in a test environment.
10. Add and remove nodes in a disposable cluster.
11. Simulate network interruption.
12. Write an incident report.

## Module 05 project

### 🛠️ Cassandra Failure and Recovery Laboratory

Build an educational and operational test environment that:

- Displays cluster node status.
- Records node-state changes.
- Simulates node failures.
- Observes cluster behaviour.
- Tracks recovery operations.
- Records repair status.
- Measures recovery time.
- Generates incident reports.

Use actual Cassandra commands and real test clusters where possible.

Clearly separate simulations from real cluster operations.

### Module 05 completion criteria

- [ ] Understand failure detection.
- [ ] Explain gossip.
- [ ] Understand heartbeats.
- [ ] Explain Phi Accrual Failure Detector.
- [ ] Understand network partitions.
- [ ] Analyse node failures.
- [ ] Understand recovery workflows.
- [ ] Understand repair.
- [ ] Understand bootstrap.
- [ ] Understand decommission.
- [ ] Perform safe failure experiments.
- [ ] Complete Failure and Recovery Laboratory.

---

# 🏆 02. LEVEL 03 FINAL CAPSTONE

# DISTRIBUTED CASSANDRA ENGINEERING LABORATORY

This is the main engineering project for Level 03.

Tumne five modules mein alag-alag distributed mechanisms seekhe.

Ab unhe ek integrated laboratory mein combine karna hai.

## 02.1 Project vision

Build a system that can inspect, visualise, analyse and experiment with important Cassandra distributed-system behaviours.

```text
          DISTRIBUTED CASSANDRA
             ENGINEERING LAB
                    |
      +-------------+-------------+
      |             |             |
      v             v             v
  PARTITION      REPLICATION     STORAGE
  ANALYSER       ANALYSER        ANALYSER
      |             |             |
      +-------------+-------------+
                    |
                    v
              COORDINATION
                ANALYSER
                    |
                    v
              FAILURE ANALYSER
                    |
                    v
             ENGINEERING REPORT
```

## 02.2 Main project modules

### A. Partition Distribution Engine

Features:

- Token calculations.
- Token range inspection.
- Node ownership.
- Vnode analysis.
- Partition skew detection.

### B. Replication Analysis Engine

Features:

- Replication factor analysis.
- Replica placement.
- Consistency-level modelling.
- Quorum calculation.
- Replica availability analysis.

### C. Storage Analysis Engine

Features:

- SSTable inspection.
- Compaction strategy analysis.
- Tombstone analysis.
- Storage utilisation.
- Read/write path visualisation.

### D. Coordination Analysis Engine

Features:

- Coordinator analysis.
- Replica acknowledgement modelling.
- LWT explanation.
- Paxos visualisation.
- Batch operation analysis.

### E. Failure Analysis Engine

Features:

- Node health.
- Failure events.
- Recovery tracking.
- Repair status.
- Incident reporting.

## 02.3 Suggested technology stack

| Layer | Technology |
|---|---|
| Frontend | React |
| Language | TypeScript |
| Backend | Python |
| API | FastAPI |
| Database | Apache Cassandra |
| Database Driver | Cassandra Python Driver |
| Testing | Pytest |
| API Testing | HTTPX |
| Containerisation | Docker |
| Orchestration | Docker Compose |
| Charts | Recharts or another suitable visualisation library |
| Version Control | Git and GitHub |
| Documentation | Markdown |

## 02.4 Suggested repository structure

```text
distributed-cassandra-engineering-lab/
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── visualisations/
│   │   ├── hooks/
│   │   └── services/
│   └── package.json
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── api/
│   │   ├── core/
│   │   ├── services/
│   │   ├── repositories/
│   │   ├── analyzers/
│   │   └── schemas/
│   │
│   └── tests/
│       ├── unit/
│       ├── integration/
│       └── failure/
│
├── experiments/
│   ├── partitioning/
│   ├── replication/
│   ├── storage/
│   ├── coordination/
│   └── recovery/
│
├── docs/
│   ├── architecture.md
│   ├── distributed-design.md
│   ├── experiment-results.md
│   ├── failure-analysis.md
│   └── engineering-decisions.md
│
├── infrastructure/
│   ├── docker/
│   └── cassandra/
│
├── scripts/
│
├── .env.example
├── .gitignore
└── README.md
```

## 02.5 Project documentation requirements

Document:

1. Architecture.
2. Cassandra cluster topology.
3. Replication strategy.
4. Partitioning design.
5. Consistency configuration.
6. Storage strategy.
7. Failure scenarios.
8. Recovery procedures.
9. Performance experiments.
10. Engineering decisions.

## 02.6 Engineering quality targets

The project should demonstrate:

- Correct understanding of Cassandra internals.
- Accurate distributed-system models.
- Real cluster experiments.
- Reproducible tests.
- Useful visualisations.
- Technical documentation.
- Evidence-based conclusions.
- Safe operational procedures.

Target approximately 3,000+ meaningful implementation LOC where justified.

Do not artificially increase code size.

A correct, reproducible experiment is more valuable than thousands of lines of decorative code.

---

# 🔬 03. CROSS-MODULE INDUSTRY ENGINEERING CHALLENGES

These challenges connect all five modules.

## Challenge 01 — Uneven Data Distribution

Your cluster has balanced token ownership but one node receives substantially more requests.

Investigate:

- Hot partitions.
- Partition-key design.
- Access-pattern skew.
- Request distribution.
- Replica routing.

Goal:

Identify why token balance does not necessarily equal workload balance.

## Challenge 02 — Replica Inconsistency

Different replicas contain different versions of a record.

Investigate:

- Mutation timestamps.
- Consistency levels.
- Read repair.
- Anti-entropy repair.
- Concurrent writes.

Goal:

Understand and explain the reconciliation process.

## Challenge 03 — Compaction Pressure

Your database has increasing SSTable counts and high disk I/O.

Investigate:

- Flush frequency.
- Compaction strategy.
- Tombstone density.
- Disk capacity.
- Read amplification.
- Write amplification.

Goal:

Produce an evidence-based compaction recommendation.

## Challenge 04 — Expensive Conditional Writes

Your application uses LWT for every write.

Latency increases.

Investigate:

- Paxos coordination.
- Conditional-write requirements.
- Ordinary write alternatives.
- Data-model redesign.
- Contention.

Goal:

Use LWT only where its guarantees are genuinely required.

## Challenge 05 — Datacenter Failure

An entire data centre becomes unreachable.

Investigate:

- NetworkTopologyStrategy.
- Local consistency levels.
- Global consistency levels.
- Client routing.
- Application availability.
- Recovery planning.

Goal:

Design a multi-DC resilience strategy.

## Challenge 06 — Returning Node Has Stale Data

A node was unavailable for an extended period.

After returning, it may not contain all recent mutations.

Investigate:

- Hinted handoff.
- Repair.
- Bootstrap and replacement.
- Replica consistency.
- Operational recovery.

Goal:

Select a safe recovery workflow.

## Challenge 07 — Storage Growth

Disk usage is increasing faster than expected.

Investigate:

- Replication factor.
- SSTables.
- Tombstones.
- TTL.
- Compaction.
- Data retention.
- Temporary compaction space.

Goal:

Create a storage capacity model.

## Challenge 08 — Distributed Latency

A query is taking longer than expected.

Investigate:

- Coordinator location.
- Replica location.
- Network latency.
- Consistency level.
- Partition size.
- Disk I/O.
- Compaction activity.

Goal:

Identify the actual source of latency instead of randomly changing configuration.

---

# 📊 04. LEVEL 03 ENGINEERING ASSESSMENT

## Knowledge assessment

| Domain | Expected capability |
|---|---|
| Partitioning | Explain token-based data distribution |
| Replication | Explain replica placement |
| Consistency | Analyse acknowledgement requirements |
| Storage | Explain write/read paths |
| Compaction | Evaluate storage behaviour |
| Coordination | Understand distributed operations |
| LWT | Explain Paxos-based conditional writes |
| Failure Detection | Analyse node availability |
| Recovery | Understand repair and recovery |
| Reliability | Design failure-aware systems |

## Practical assessment

You must be able to:

- Analyse a token ring.
- Explain replica placement.
- Calculate quorum.
- Inspect SSTables.
- Explain compaction.
- Analyse a conditional write.
- Identify node failures.
- Execute safe repair operations.
- Analyse a multi-node cluster.
- Document an incident.

## Suggested evaluation

| Assessment | Weight |
|---|---:|
| Conceptual understanding | 20% |
| Practical labs | 20% |
| Technical experiments | 20% |
| Engineering documentation | 15% |
| Final capstone | 25% |
| **Total** | **100%** |

Recommended completion target: 75% or above, with all safety-critical practical tasks completed correctly.

---

# 🎤 05. LEVEL 03 INTERVIEW PREPARATION

## Distributed architecture

1. What is partitioning?
2. What is consistent hashing?
3. What is a token?
4. What is a token ring?
5. What is Murmur3Partitioner?
6. What are vnodes?
7. What is a hot partition?
8. How does Cassandra distribute data?

## Replication and consistency

9. What is replication factor?
10. What is NetworkTopologyStrategy?
11. What is the difference between RF and consistency level?
12. What is QUORUM?
13. What is LOCAL_QUORUM?
14. What is read repair?
15. What is hinted handoff?
16. What is anti-entropy repair?

## Storage engine

17. What is a commit log?
18. What is a memtable?
19. What is an SSTable?
20. What happens during a flush?
21. What is compaction?
22. What is a tombstone?
23. Compare STCS and LCS.
24. When is TWCS useful?

## Coordination

25. What is a coordinator?
26. What is last-write-wins?
27. What is an LWT?
28. What is Paxos?
29. What is serial consistency?
30. Why are large Cassandra batches discouraged?

## Failure and reliability

31. What is gossip?
32. What is heartbeat?
33. What is Phi Accrual Failure Detector?
34. What is a network partition?
35. What happens when a node fails?
36. What is node bootstrap?
37. What is decommission?
38. Why is repair important?
39. Is replication equivalent to backup?
40. How would you recover an unavailable node?

---

# 🧪 06. LEVEL 03 KNOWLEDGE CHECKPOINT

Try answering these questions without reading the modules again.

### Partitioning

1. What determines the partition token?
2. Why does Cassandra use consistent hashing?
3. What is a vnode?
4. Can balanced token ownership still produce hot partitions?
5. Why is partition-key design important?

### Replication

6. What does RF represent?
7. How does NetworkTopologyStrategy differ from SimpleStrategy?
8. How is quorum calculated?
9. Why is repair necessary?
10. What is hinted handoff?

### Storage

11. What happens after a mutation reaches the storage engine?
12. What is a memtable?
13. Why are SSTables immutable?
14. What is a tombstone?
15. Why does compaction consume resources?

### Coordination

16. What is a coordinator node?
17. What is last-write-wins reconciliation?
18. What is an LWT?
19. Why does Paxos add overhead?
20. Are Cassandra batches equivalent to SQL transactions?

### Reliability

21. What does gossip communicate?
22. What does a phi value represent?
23. What is a network partition?
24. What is anti-entropy repair?
25. What is the difference between bootstrap and decommission?

### Engineering

26. How would you investigate hot partitions?
27. How would you investigate increasing SSTable counts?
28. How would you handle a failed replica?
29. How would you design a multi-DC deployment?
30. How would you test node failure safely?

---

# 📚 07. OFFICIAL LEARNING RESOURCES

Always verify commands and behaviour against the Cassandra version being used.

### Apache Cassandra

- [Apache Cassandra Documentation](https://cassandra.apache.org/doc/latest/)
- [Cassandra Architecture](https://cassandra.apache.org/doc/latest/cassandra/architecture/)
- [Cassandra Distributed Data](https://cassandra.apache.org/doc/latest/cassandra/architecture/dynamo.html)
- [Cassandra Storage Engine](https://cassandra.apache.org/doc/latest/cassandra/architecture/storage_engine.html)
- [Cassandra Configuration](https://cassandra.apache.org/doc/latest/cassandra/managing/configuration/)

### Distributed Systems

- [Apache Cassandra Architecture Documentation](https://cassandra.apache.org/doc/latest/)
- [The Dynamo Paper — Amazon](https://www.allthingsdistributed.com/files/amazon-dynamo-sosp2007.pdf)
- [The Paxos Made Simple Paper](https://lamport.azurewebsites.net/pubs/paxos-simple.pdf)

### Practical Tools

- [Cassandra Python Driver](https://docs.datastax.com/en/developer/python-driver/)
- [Docker Documentation](https://docs.docker.com/)
- [Pytest Documentation](https://docs.pytest.org/)

---

# 📖 08. IMPORTANT ENGINEERING VOCABULARY

| Term | Meaning |
|---|---|
| Partition | Logical group of rows sharing a partition key |
| Partition Key | Key used to determine partition placement |
| Token | Numeric value generated from a partition key |
| Token Ring | Logical organisation of token ranges |
| Consistent Hashing | Hashing strategy for distributed placement |
| Vnode | Virtual token range assigned to a physical node |
| Replication | Maintaining multiple copies of data |
| Replication Factor | Number of replicas within a replication scope |
| Replica | A node holding a copy of partition data |
| Consistency Level | Required acknowledgement condition |
| Quorum | Majority threshold |
| Coordinator | Node handling a client request |
| Commit Log | Durable mutation log |
| Memtable | In-memory write structure |
| SSTable | Immutable on-disk storage structure |
| Tombstone | Marker representing deleted or expired data |
| Compaction | Process that merges SSTables and reconciles obsolete data |
| Bloom Filter | Probabilistic structure for testing possible membership |
| Gossip | Distributed membership and state communication |
| Heartbeat | Periodic liveness signal |
| Phi Accrual | Failure suspicion mechanism |
| LWT | Lightweight Transaction |
| Paxos | Distributed consensus protocol |
| Anti-Entropy Repair | Replica reconciliation process |
| Bootstrap | Process of adding a node and acquiring its data |
| Decommission | Orderly removal of a node |
| Network Partition | Communication separation between system components |
| Data Centre | Logical group of Cassandra nodes |
| Rack | Failure-domain grouping within a data centre |
| Availability | Ability to respond to requests |
| Durability | Ability to retain acknowledged data |
| Latency | Time taken to complete an operation |
| Throughput | Amount of work completed per unit time |

---

# 🏁 09. LEVEL 03 COMPLETION CHECKLIST

## Module 01 — Partitioning and Data Distribution

- [ ] Understand partitioning.
- [ ] Understand tokens.
- [ ] Understand consistent hashing.
- [ ] Understand token ring.
- [ ] Understand vnodes.
- [ ] Analyse hot partitions.
- [ ] Understand data redistribution.
- [ ] Complete Partition Distribution Explorer.

## Module 02 — Replication and Consistency

- [ ] Understand replication factor.
- [ ] Compare replication strategies.
- [ ] Understand replica placement.
- [ ] Understand consistency levels.
- [ ] Calculate quorum.
- [ ] Understand read repair.
- [ ] Understand hinted handoff.
- [ ] Understand anti-entropy repair.
- [ ] Complete Replication and Consistency Simulator.

## Module 03 — Distributed Storage and Compaction

- [ ] Understand commit log.
- [ ] Understand memtables.
- [ ] Understand SSTables.
- [ ] Understand read and write paths.
- [ ] Understand tombstones.
- [ ] Compare compaction strategies.
- [ ] Analyse disk usage.
- [ ] Complete Storage Engine Explorer.

## Module 04 — Distributed Transactions and Coordination

- [ ] Understand coordinator architecture.
- [ ] Understand replica coordination.
- [ ] Understand mutation timestamps.
- [ ] Understand LWT.
- [ ] Understand Paxos.
- [ ] Understand serial consistency.
- [ ] Understand batch limitations.
- [ ] Complete Coordination Visualiser.

## Module 05 — Failure Detection and Recovery

- [ ] Understand gossip.
- [ ] Understand heartbeats.
- [ ] Understand phi accrual.
- [ ] Analyse node failure.
- [ ] Understand network partitions.
- [ ] Understand node recovery.
- [ ] Understand repair.
- [ ] Understand bootstrap and decommission.
- [ ] Complete Failure and Recovery Laboratory.

## Final capstone

- [ ] Build Distributed Cassandra Engineering Laboratory.
- [ ] Complete architecture documentation.
- [ ] Complete distributed-system experiments.
- [ ] Document failure scenarios.
- [ ] Produce technical analysis reports.
- [ ] Validate important claims against actual Cassandra behaviour.
- [ ] Complete final engineering assessment.

---

# 🌌 10. THE LEVEL 03 MINDSET

One last thing, engineer. 💙

Database engineering is not just about writing queries.

A distributed database is a collection of machines that must coordinate, exchange information, store data, detect failures and recover from unexpected conditions.

Think of your journey:

```text
LEVEL 01 — UNDERSTAND
        |
        v
"I understand Cassandra."

LEVEL 02 — IMPLEMENT
        |
        v
"I can build applications using Cassandra."

LEVEL 03 — ENGINEER
        |
        v
"I understand how Cassandra behaves
as a distributed system."

LEVEL 04 — EVALUATE
        |
        v
"I can compare technologies and
make architecture decisions."

LEVEL 05 — OPERATE
        |
        v
"I can deploy, monitor and maintain
production database systems."

LEVEL 06 — INNOVATE
        |
        v
"I can research, debug and contribute
to database technology itself."
```

## Your engineering transformation

At the beginning of this level, you may ask:

"How does Cassandra distribute data?"

By the end, you should be able to investigate:

"Why is this partition distribution producing uneven workload, how does replica placement affect request routing, what consistency requirements apply, and what is the safest way to recover the affected nodes?"

That is the difference between memorising database concepts and engineering distributed systems.

**Understand the mechanism. Experiment with the behaviour. Measure the result. Explain the trade-off. Build the solution.** 🧠⚙️

# 🚀 NEXT MISSION

## LEVEL 03 — MODULE 01
### PARTITIONING AND DATA DISTRIBUTION ENGINEERING

Our first mission:

**Understand how Cassandra transforms a partition key into a token and uses the token ring to distribute data across a cluster.**

Time to enter the distributed systems laboratory. 🔬💻
