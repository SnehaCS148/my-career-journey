# 🗄️ Apache Cassandra — Level 03, Module 03
# Distributed Storage and Compaction Engineering ⚙️

> 🎯 **Mission:** Understand Cassandra's internal storage engine, how writes become SSTables, how reads find data, how compaction reorganises storage, and how to engineer storage performance in distributed environments.

Welcome back, future database engineer! 😎

In the previous modules, we learned two important things:

- **Module 01:** How Cassandra distributes partitions across nodes.
- **Module 02:** How Cassandra replicates partitions and manages consistency.

But we haven't answered one very important question:

> What actually happens inside a Cassandra node after it receives a write request?

Does Cassandra immediately open a file and modify a row?

Does it overwrite the previous value?

How does it find data when millions of records are stored?

Why do database files multiply?

Why does Cassandra sometimes perform compaction?

And why can deleting a row actually create more storage work instead of immediately freeing disk space?

Today, we're going inside the engine. 🔬

---

# 🧭 PART 01 — MODULE ORIENTATION

## 1. Module Overview

Imagine you're managing a library.

Every time a new book arrives, you don't immediately reorganise every bookshelf.

Instead:

1. You record the new book in a temporary register.
2. You collect multiple new records.
3. You organise them into permanent storage.
4. Periodically, you reorganise the shelves.
5. You remove obsolete records when it's safe.

Cassandra follows a broadly similar idea.

It accepts writes efficiently, stores recent changes in memory, flushes data into immutable storage files, and later merges those files through compaction.

This is the foundation of Cassandra's storage architecture.

## 1.1 What will we master?

| Engineering area | What we investigate |
|---|---|
| Storage architecture | How Cassandra organises data internally |
| Write path | How incoming mutations are stored |
| Commit Log | How Cassandra protects acknowledged writes against crashes |
| Memtables | How recent writes are buffered in memory |
| Flush | How memory data becomes disk files |
| SSTables | Cassandra's immutable storage files |
| Read path | How Cassandra locates requested data |
| Bloom Filters | How Cassandra avoids unnecessary SSTable lookups |
| Index components | How Cassandra locates partition data |
| Compression | How stored data can use less disk space |
| Compaction | How SSTables are merged and reorganised |
| STCS | Size-Tiered Compaction Strategy |
| LCS | Leveled Compaction Strategy |
| TWCS | Time-Window Compaction Strategy |
| UCS | Unified Compaction Strategy |
| Tombstones | How Cassandra represents deleted data |
| Garbage collection | When obsolete data can be removed |
| Write amplification | How writes create additional storage work |
| Read amplification | How reads may need to inspect multiple files |
| Storage monitoring | How to diagnose storage problems |

## 1.2 Learning outcomes

By completing this module, you should be able to:

- Explain Cassandra's LSM-tree architecture.
- Trace a write from client request to persistent storage.
- Explain Commit Log, Memtable and SSTable responsibilities.
- Understand flushing and SSTable creation.
- Explain Cassandra's read path.
- Understand Bloom Filters, indexes and compression.
- Compare compaction strategies.
- Understand tombstones and deletion safety.
- Diagnose compaction backlog.
- Understand read, write and space amplification.
- Plan compaction for different workloads.
- Monitor storage behaviour using operational tools.
- Build a storage-engine visualisation project.

---

# 🗺️ 2. Complete Chapter Roadmap

This module contains 20 chapters.

| Chapter | Topic |
|---|---|
| 01 | Distributed Storage Architecture Fundamentals |
| 02 | Log-Structured Merge Trees (LSM Trees) |
| 03 | Cassandra Write Path |
| 04 | Commit Log Architecture and Durability |
| 05 | Memtables and In-Memory Data Organisation |
| 06 | Flush Operations and SSTable Creation |
| 07 | SSTable Architecture and Components |
| 08 | Cassandra Read Path and Data Retrieval |
| 09 | Bloom Filters and Partition Indexing |
| 10 | Compression and Storage Efficiency |
| 11 | Compaction Fundamentals |
| 12 | Size-Tiered Compaction Strategy (STCS) |
| 13 | Leveled Compaction Strategy (LCS) |
| 14 | Time-Window Compaction Strategy (TWCS) |
| 15 | Unified Compaction Strategy (UCS) |
| 16 | Tombstones, Deletions and Expiration |
| 17 | Garbage Collection and Tombstone Safety |
| 18 | Read, Write and Space Amplification |
| 19 | Storage Monitoring and Compaction Troubleshooting |
| 20 | Storage Performance and Production Engineering |

---

# 🧠 CHAPTER 01 — Distributed Storage Architecture Fundamentals

## 1.1 What is a storage engine?

Before understanding Cassandra, let's understand the term.

A database is software that allows applications to store, retrieve and manage information.

But the database needs an internal mechanism to organise that information.

That internal mechanism is called a **storage engine**.

Think of a school:

- Students are the data.
- Classrooms are storage locations.
- Registers are records.
- The librarian organises the records.
- The school administration manages access.

Similarly, a storage engine manages how database information is represented, stored, located and maintained.

## 1.2 How does Cassandra store information?

Cassandra uses an LSM-tree-oriented storage architecture.

LSM stands for:

**Log-Structured Merge Tree.**

Its storage architecture includes important components:

```text
                CLIENT WRITE
                     |
                     ▼
                COMMIT LOG
                     |
                     ▼
                  MEMTABLE
                     |
                     ▼
                   FLUSH
                     |
                     ▼
                  SSTABLE
                     |
                     ▼
                 COMPACTION
                     |
                     ▼
            REORGANISED SSTABLES
```

Don't worry if these words look complicated.

We'll understand every component individually.

## 1.3 The main storage components

| Component | Simple explanation |
|---|---|
| Commit Log | Records mutations for crash recovery |
| Memtable | Stores recent mutations in memory |
| Flush | Converts a Memtable into an SSTable |
| SSTable | Immutable disk-based storage structure |
| Compaction | Merges and reorganises SSTables |

## 1.4 Why doesn't Cassandra simply overwrite data?

Imagine a database containing 100 million records.

Every time one record changes, directly searching for and modifying its exact location on disk can be expensive.

Cassandra instead follows a write-optimised design.

It records new mutations efficiently and organises them into sorted storage files.

Later, it merges those files.

This is the basic motivation behind LSM-tree storage.

### 🧠 Remember

Traditional intuition:

```text
Update record
     |
     ▼
Find old location
     |
     ▼
Overwrite data
```

Cassandra's conceptual approach:

```text
New mutation
     |
     ▼
Write new information
     |
     ▼
Flush to immutable SSTable
     |
     ▼
Merge through compaction
```

An update may therefore create a newer version of data rather than modifying an existing SSTable in place.

---

# 🧠 CHAPTER 02 — Log-Structured Merge Trees (LSM Trees)

This is the foundation of Cassandra's storage engine.

## 2.1 First understand the problem

Suppose your application stores:

```text
Student 101 → Aman
Student 102 → Rahul
Student 103 → Sneha
```

Later, Student 101 changes their name.

```text
Student 101 → Aman Singh
```

How should the database store this update?

One approach would be to locate the existing record and overwrite it.

But Cassandra uses an LSM-based design.

It can write the newer mutation into a new storage structure and reconcile it with older data during reads and compaction.

## 2.2 What is an LSM tree?

An LSM tree is a storage structure designed to make writes efficient by collecting updates in memory and periodically merging sorted disk-based structures.

The general lifecycle:

```text
        NEW MUTATIONS
               |
               ▼
          MEMTABLE
               |
               ▼
             FLUSH
               |
               ▼
           SSTABLE 1
               |
               ▼
          MORE WRITES
               |
               ▼
          MEMTABLE 2
               |
               ▼
             FLUSH
               |
               ▼
           SSTABLE 2
               |
               ▼
           SSTABLE 3
               |
               ▼
           COMPACTION
               |
               ▼
        NEW SSTABLE SET
```

This is a conceptual diagram, not a literal fixed sequence of files.

A real Cassandra table can have multiple Memtables, SSTables, flushes and compaction operations active over time.

## 2.3 Why is this architecture useful?

### Advantage 1 — Efficient write handling

Cassandra can accept writes into memory structures and append mutations to its Commit Log.

It avoids performing arbitrary in-place updates to existing SSTable files.

### Advantage 2 — Sequential storage organisation

SSTables are sorted structures.

Their organisation helps Cassandra locate partition data efficiently.

### Advantage 3 — Background organisation

Compaction can merge SSTables and remove obsolete versions when safe.

### Advantage 4 — High write throughput potential

The architecture is particularly useful for workloads involving frequent writes and updates.

However, the trade-off is that reads may need to consider information from multiple storage structures.

## 2.4 LSM tree versus B-tree intuition

| Feature | LSM-oriented storage | B-tree-oriented storage |
|---|---|---|
| Typical write approach | Buffer and merge | Modify tree pages |
| Disk organisation | Multiple sorted structures | Tree-based pages |
| Background work | Compaction | Page management and maintenance |
| Read behaviour | May inspect multiple structures | Tree traversal |
| Write amplification | Can be significant | Depends on page and log behaviour |
| Common examples | Cassandra | Many relational database engines |

This is a high-level comparison. Real database engines use different optimisations, so don't assume every B-tree or LSM implementation behaves identically.

## 2.5 The important trade-off

LSM-based storage improves write handling but introduces maintenance work.

```text
          WRITE EFFICIENCY
                 ▲
                 |
                 |
       ┌─────────┴─────────┐
       |                   |
       ▼                   ▼
  More SSTables       Background
  may accumulate      compaction
       |                   |
       ▼                   ▼
  More read work      More disk and
                      CPU activity
```

This is why compaction strategy matters.

---

# 🧠 CHAPTER 03 — Cassandra Write Path

Now let's follow a real write request.

## 3.1 Example application request

Suppose a student management application executes:

```sql
INSERT INTO students (
    student_id,
    name,
    department
)
VALUES (
    101,
    'Aman',
    'CSE'
);
```

What happens internally?

## 3.2 Complete conceptual write flow

```text
              APPLICATION
                   |
                   ▼
              CASSANDRA
                   |
                   ▼
             COORDINATOR
                   |
                   ▼
            REPLICA NODES
                   |
          ┌────────┴────────┐
          ▼                 ▼
      COMMIT LOG         MEMTABLE
          |                 |
          ▼                 ▼
    Durable mutation   In-memory mutation
          |                 |
          └────────┬────────┘
                   |
                   ▼
             WRITE RESPONSE
                   |
                   ▼
                 CLIENT
```

The diagram simplifies the process.

In actual Cassandra execution, each replica processes the mutation through its storage engine, and the coordinator waits for acknowledgements according to the requested consistency level.

## 3.3 Step-by-step explanation

### Step 1 — Client sends a mutation

The application sends a write request.

```text
INSERT student_id = 101
```

### Step 2 — Coordinator handles the request

The coordinator determines the relevant replica nodes using partition information.

### Step 3 — Replicas process the mutation

Each relevant replica processes the mutation.

### Step 4 — Commit Log records the mutation

The Commit Log provides a recovery mechanism.

### Step 5 — Memtable receives the mutation

The mutation is applied to the relevant in-memory Memtable.

### Step 6 — Acknowledgement

The replica acknowledges according to the storage and write processing rules.

The coordinator returns success when the selected consistency requirement is satisfied.

### Step 7 — Later flushing

At a later point, the Memtable is flushed to disk as an SSTable.

### Step 8 — Compaction

Over time, SSTables may be merged and reorganised.

## 3.4 Does Cassandra wait for SSTable creation before acknowledging every write?

No.

A successful write does not generally require waiting for a Memtable flush.

The Commit Log and in-memory mutation handling are central to the write path.

This distinction is important:

```text
Write acknowledgement
       ≠
SSTable flush completion
```

## 3.5 Why does this matter?

Because it explains why Cassandra can handle many writes efficiently without immediately rewriting disk-based data structures.

It also explains why Commit Log durability and Memtable management are important.

---

# 🧠 CHAPTER 04 — Commit Log Architecture and Durability

## 4.1 What is the Commit Log?

The Commit Log is a write-ahead log used to help recover mutations after a crash.

Imagine writing important information in a notebook before organising it into permanent files.

If the computer crashes before the Memtable is flushed, Cassandra can use the Commit Log during recovery to reconstruct mutations that were not yet safely represented in SSTables.

## 4.2 Why is it necessary?

Consider:

```text
Application writes data
        |
        ▼
Memtable receives data
        |
        ▼
Machine crashes
```

Memory is volatile.

Volatile means that information in memory can be lost when the machine loses power or restarts.

Without a durable recovery mechanism, recent acknowledged mutations could be lost.

The Commit Log helps protect against this situation.

## 4.3 Conceptual flow

```text
                 WRITE
                   |
                   ▼
              COMMIT LOG
                   |
                   ▼
                MEMTABLE
                   |
                   ▼
              FLUSH TO SSTABLE
                   |
                   ▼
          COMMIT LOG SPACE RECLAIMED
          WHEN NO LONGER NEEDED
```

## 4.4 Commit Log segments

Cassandra manages Commit Log storage using segments.

A segment is a unit of Commit Log storage.

As mutations are written, segments are allocated and eventually become eligible for recycling when their mutations are safely represented in flushed SSTables.

The Commit Log is not simply one unlimited file.

## 4.5 Commit Log synchronisation

A key concept is how frequently Commit Log data is synchronised to durable storage.

Cassandra supports different Commit Log synchronisation modes and settings.

Depending on configuration and version, important concepts include:

- Periodic synchronisation.
- Batch synchronisation.

### Periodic mode

The system synchronises Commit Log data periodically.

This can improve throughput, but the durability window depends on configuration and storage behaviour.

### Batch mode

Writes wait for the required Commit Log synchronisation behaviour before the relevant acknowledgement can proceed.

This can provide stronger durability semantics at the cost of additional latency.

Exact settings and semantics should be checked against your Cassandra version.

## 4.6 Important Commit Log settings

Configuration names commonly include:

```yaml
commitlog_sync: periodic
commitlog_sync_period: 10000ms
```

or:

```yaml
commitlog_sync: batch
commitlog_sync_batch_window: 2ms
```

These are illustrative examples, not universal production recommendations.

The appropriate settings depend on durability requirements, hardware and Cassandra version.

## 4.7 Commit Log versus SSTable

| Commit Log | SSTable |
|---|---|
| Recovery-oriented log | Main persistent table storage structure |
| Records mutations | Stores sorted table data |
| Written as mutations arrive | Created through flush |
| Segments can be recycled | Immutable files are replaced through compaction |
| Helps crash recovery | Supports normal data retrieval |

## 4.8 Engineering checkpoint

Suppose a node crashes after receiving a write but before the Memtable flush completes.

What mechanism helps recover that mutation?

**Answer:** The Commit Log, subject to the configured durability behaviour and the write having reached the relevant durable logging point.

---

# 🧠 CHAPTER 05 — Memtables and In-Memory Data Organisation

## 5.1 What is a Memtable?

A Memtable is an in-memory structure that holds recent mutations for a Cassandra table.

Think of it as a temporary working area.

```text
           RECENT MUTATIONS
                   |
                   ▼
              MEMTABLE
                   |
          ┌────────┼────────┐
          ▼        ▼        ▼
       Record A Record B Record C
                   |
                   ▼
                 FLUSH
```

## 5.2 Why does Cassandra use Memtables?

Memory access is generally faster than disk access.

By buffering writes in memory, Cassandra can accept mutations without immediately performing an SSTable write for each operation.

## 5.3 Is there only one Memtable?

No.

Cassandra can maintain multiple Memtable instances and flush them over time.

The relevant structures are associated with tables and internal storage-engine management.

## 5.4 Memtable lifecycle

```text
        MUTATIONS ARRIVE
               |
               ▼
         ACTIVE MEMTABLE
               |
               ▼
        FLUSH CONDITION
               |
               ▼
        MEMTABLE SWITCH
               |
               ▼
       OLD MEMTABLE FLUSHED
               |
               ▼
           SSTABLE
```

While one Memtable is being flushed, newer writes can continue to enter an active Memtable.

This allows storage work to proceed without requiring every write to stop.

## 5.5 What causes Memtable flushing?

Flushes can occur for different reasons, including:

- Memtable size thresholds.
- Memory pressure.
- Explicit administrative action.
- Shutdown-related operations.
- Internal storage-engine management.

Don't assume that one fixed time interval controls every flush.

## 5.6 What happens after a flush?

The Memtable's contents are written into an SSTable.

The SSTable becomes part of the table's disk-based storage structures.

The Memtable can then be released after the flush lifecycle completes.

## 5.7 Important distinction

A Memtable is not the same as a cache.

A cache generally exists to accelerate repeated access.

A Memtable is part of Cassandra's write and storage lifecycle.

---

# 🧠 CHAPTER 06 — Flush Operations and SSTable Creation

## 6.1 What is flushing?

Flushing means writing the contents of a Memtable to disk as an SSTable.

Imagine this:

```text
MEMTABLE

101 → Aman
102 → Rahul
103 → Sneha
```

After flushing:

```text
SSTable-1

101 → Aman
102 → Rahul
103 → Sneha
```

The Memtable's data is now represented in an immutable disk-based structure.

## 6.2 Why is flushing important?

Flushing:

- Moves in-memory data to persistent storage.
- Creates SSTables.
- Allows Commit Log segments to become recyclable when their contents are no longer needed for recovery.
- Helps manage Memtable memory consumption.

## 6.3 Manual flush

For controlled experiments:

```bash
nodetool flush
```

This requests a flush of relevant Memtables.

You can also inspect the available command options:

```bash
nodetool help flush
```

## 6.4 Flush does not mean compaction

These operations are different.

| Flush | Compaction |
|---|---|
| Memtable becomes SSTable | Existing SSTables are merged or reorganised |
| Creates disk-based table files | Produces replacement SSTable files |
| Part of write lifecycle | Part of storage maintenance |
| Does not itself merge all old SSTables | May remove obsolete data when safe |

## 6.5 Example lifecycle

```text
MEMTABLE A
    |
    ▼
FLUSH
    |
    ▼
SSTABLE 1

MEMTABLE B
    |
    ▼
FLUSH
    |
    ▼
SSTABLE 2

MEMTABLE C
    |
    ▼
FLUSH
    |
    ▼
SSTABLE 3

SSTABLE 1 + SSTABLE 2 + SSTABLE 3
                  |
                  ▼
              COMPACTION
                  |
                  ▼
              SSTABLE 4
```

This is a simplified example. Compaction does not necessarily select every SSTable together.

---

# 🧠 CHAPTER 07 — SSTable Architecture and Components

Now we reach one of Cassandra's most important storage structures.

## 7.1 What is an SSTable?

SSTable means:

**Sorted String Table.**

It is an immutable, sorted, disk-based storage structure.

Immutable means that an existing SSTable is not modified in place through ordinary updates.

When new mutations arrive, they are represented through newer storage structures.

Compaction creates replacement SSTables.

## 7.2 Why is it called sorted?

Cassandra organises SSTable data using its internal ordering rules.

This allows efficient partition and clustering data access.

Remember:

- Partition keys identify partitions.
- Clustering columns order rows within partitions.
- SSTables store sorted representations of table data.

## 7.3 SSTable visual model

```text
              SSTABLE
                 |
      ┌──────────┼──────────┐
      ▼          ▼          ▼
   Data       Index       Metadata
  Storage     Files        Files
      |          |           |
      ▼          ▼           ▼
  Row data   Partition    Information
             locations    about data
```

## 7.4 Important SSTable components

Component names and exact layouts vary by Cassandra version and format.

Common component concepts include:

| Component | Purpose |
|---|---|
| Data | Stores partition and row data |
| Primary Index | Helps locate partition data |
| Summary | Provides an in-memory sampling of index information |
| Filter | Contains Bloom Filter information |
| Statistics | Stores metadata and statistics |
| Compression Information | Describes compressed data organisation |
| Digest | Supports integrity-related operations |
| TOC | Table of Contents for SSTable components |

Not every component is present in every SSTable format or version.

## 7.5 Data component

The Data component contains the actual stored partition and row information.

It is the core data-bearing part of the SSTable.

## 7.6 Primary Index

The Primary Index helps Cassandra locate partition data inside the SSTable.

It is not the same thing as a traditional SQL secondary index.

## 7.7 Summary

The Summary provides sampled index information that helps narrow down where partition index entries can be found.

It reduces the amount of index data that needs to be examined.

## 7.8 Filter

The Filter contains Bloom Filter information.

It helps Cassandra determine whether an SSTable definitely does not contain a requested partition.

We'll explore Bloom Filters in the next chapter.

## 7.9 Statistics

The Statistics component contains information about the SSTable, such as relevant metadata and statistics.

This information can support storage-engine operations.

## 7.10 Compression Information

When compression is enabled, Cassandra needs metadata describing how compressed data is organised and accessed.

This is associated with compression-related SSTable components.

## 7.11 Table of Contents

The TOC identifies the components belonging to an SSTable.

It helps Cassandra understand which files form the SSTable.

### 🧠 Mental model

Think of an SSTable as a book:

```text
BOOK
 |
 ├── Actual chapters      → Data
 ├── Page index           → Primary Index
 ├── Quick index guide    → Summary
 ├── "Definitely absent?" → Bloom Filter
 ├── Book metadata        → Statistics
 └── File contents list   → TOC
```

This is an analogy, but it helps connect the components.

---

# 🧠 CHAPTER 08 — Cassandra Read Path and Data Retrieval

We've understood writes.

Now let's understand how Cassandra retrieves data.

## 8.1 The problem

Suppose the table has:

```text
SSTable 1
SSTable 2
SSTable 3
SSTable 4
SSTable 5
```

The application requests:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

How does Cassandra find the requested partition?

It cannot simply assume that the latest SSTable contains everything.

A partition may have information in multiple SSTables.

## 8.2 Conceptual read path

```text
             READ REQUEST
                  |
                  ▼
              COORDINATOR
                  |
                  ▼
              REPLICA NODE
                  |
                  ▼
          MEMTABLE / SSTABLES
                  |
                  ▼
           BLOOM FILTER CHECK
                  |
                  ▼
             INDEX LOOKUP
                  |
                  ▼
             DATA RETRIEVAL
                  |
                  ▼
             RECONCILIATION
                  |
                  ▼
              READ RESULT
```

This is a simplified conceptual flow. The actual read path uses additional internal structures, caches and optimisations.

## 8.3 Step-by-step explanation

### Step 1 — Query arrives

The application requests a partition using its partition key.

### Step 2 — Relevant replica receives the request

The coordinator routes the request to suitable replicas according to the consistency level and routing behaviour.

### Step 3 — Cassandra examines available storage structures

Relevant information may exist in:

- Active Memtables.
- Flushing Memtables.
- Multiple SSTables.

### Step 4 — Bloom Filter checks

Bloom Filters can help eliminate SSTables that definitely do not contain the partition.

### Step 5 — Index lookup

If an SSTable may contain the partition, Cassandra uses index information to locate it.

### Step 6 — Data retrieval

Cassandra reads the required data.

### Step 7 — Reconciliation

Information from relevant storage structures is reconciled according to Cassandra's data model and conflict-resolution rules.

### Step 8 — Result returned

The replica returns its result to the coordinator.

The coordinator completes the client request when the consistency requirement is met.

## 8.4 Why can too many SSTables hurt reads?

Imagine searching for one record in 100 separate files.

Even if many files do not contain the partition, Cassandra may need to perform more checks.

This can increase:

- Read work.
- Index lookups.
- Disk access.
- CPU usage.
- Reconciliation work.

Compaction helps manage SSTable organisation.

---

# 🧠 CHAPTER 09 — Bloom Filters and Partition Indexing

## 9.1 The search problem

Suppose an SSTable contains thousands of partitions.

You want to retrieve:

```text
Partition 101
```

How can Cassandra avoid reading unnecessary files?

A Bloom Filter helps.

## 9.2 What is a Bloom Filter?

A Bloom Filter is a probabilistic data structure used to test whether an element may exist in a set.

It can return two kinds of results:

1. **Definitely not present.**
2. **Possibly present.**

It cannot produce a false negative under its normal assumptions.

But it can produce a false positive.

## 9.3 Visual example

Imagine three SSTables:

```text
SSTable A
SSTable B
SSTable C
```

The application requests partition 101.

```text
SSTable A → Definitely absent
SSTable B → Possibly present
SSTable C → Definitely absent
```

Cassandra can skip SSTables A and C for that partition lookup.

It investigates SSTable B further.

## 9.4 Why does a false positive happen?

A Bloom Filter may report that an element could exist even though it does not.

This means Cassandra performs an unnecessary lookup.

It does not mean Cassandra returns incorrect data.

## 9.5 Bloom Filter versus index

| Bloom Filter | Primary Index |
|---|---|
| Answers whether a partition may exist | Helps locate partition data |
| Probabilistic | Index-based location information |
| Can have false positives | Used to navigate to stored data |
| Can eliminate unnecessary SSTable lookups | Supports actual partition lookup |

## 9.6 False-positive probability

Bloom Filters have a configurable or calculated false-positive probability.

A simplified mathematical expression is:

\[
p \approx \left(1-e^{-kn/m}\right)^k
\]

Where:

- \(p\) = approximate false-positive probability.
- \(k\) = number of hash functions.
- \(n\) = number of inserted elements.
- \(m\) = number of bits in the filter.

This is the classic Bloom Filter approximation.

You do not need to memorise it immediately, but understand the relationship:

More filter memory can reduce false positives.

## 9.7 Engineering takeaway

Bloom Filters do not store the actual partition data.

They help Cassandra avoid unnecessary storage lookups.

---

# 🧠 CHAPTER 10 — Compression and Storage Efficiency

## 10.1 What is compression?

Imagine you have a text file containing:

```text
AAAAAAAAAAAAAAAAAAAAAAAAAAAA
```

A compression algorithm can represent repeated patterns more efficiently.

Compression reduces the amount of data stored on disk when the data is compressible.

Cassandra supports SSTable compression.

## 10.2 Why use compression?

Benefits:

- Reduced disk consumption.
- Potentially lower disk I/O.
- More efficient storage utilisation.

Costs:

- CPU work for compression and decompression.
- Memory requirements.
- Possible latency effects.

## 10.3 Compression trade-off

```text
          COMPRESSION
               |
       ┌───────┴────────┐
       ▼                ▼
  Less disk space   More CPU work
       |                |
       └───────┬────────┘
               ▼
        Workload-dependent
          performance
```

## 10.4 Compression configuration

A table can have compression settings in its table options.

Illustrative CQL:

```sql
CREATE TABLE students_compressed (
    student_id int PRIMARY KEY,
    name text,
    department text
)
WITH compression = {
    'class': 'LZ4Compressor'
};
```

The exact supported compressor classes and options depend on the Cassandra version and available implementation.

Inspect your version's documentation before using a particular compressor.

## 10.5 Important distinction

Compression does not solve:

- Poor partition design.
- Excessive SSTable count.
- Hot partitions.
- Inefficient queries.
- Uncontrolled tombstones.
- Compaction backlog.

Compression is one part of storage engineering, not a universal performance fix.

---

# 🧠 CHAPTER 11 — Compaction Fundamentals

This chapter introduces the operation that gives this module its name.

## 11.1 Why does compaction exist?

Remember the SSTable lifecycle.

```text
Memtable 1 → SSTable 1
Memtable 2 → SSTable 2
Memtable 3 → SSTable 3
Memtable 4 → SSTable 4
```

Over time, a table may accumulate many SSTables.

A single partition may have relevant data spread across several files.

This increases read and storage-management work.

Compaction helps organise those SSTables.

## 11.2 What is compaction?

Compaction is a background storage operation that selects SSTables, merges their data and produces new SSTables.

It can also remove obsolete data when Cassandra can safely determine that it is no longer needed.

## 11.3 Visual model

Before compaction:

```text
SSTable 1
SSTable 2
SSTable 3
SSTable 4
SSTable 5
```

During compaction:

```text
SSTable 1 ─┐
SSTable 2 ─┤
SSTable 3 ─┼──► COMPACTION
SSTable 4 ─┤
SSTable 5 ─┘
```

After compaction:

```text
New SSTable A
New SSTable B
```

The output count and sizes depend on the selected strategy, input files and available disk space.

## 11.4 What happens to old SSTables?

Cassandra writes replacement SSTables.

Once the new SSTables are successfully created and the old files are no longer needed, the old SSTables can be removed.

This is why compaction can temporarily require additional disk space.

## 11.5 Why is compaction important?

It can:

- Reduce the number of SSTables that reads must consider.
- Merge data from multiple SSTables.
- Remove obsolete versions when safe.
- Remove eligible tombstones.
- Improve storage organisation.

## 11.6 Compaction is not free

Compaction consumes:

- CPU.
- Disk I/O.
- Network bandwidth in some operational situations.
- Temporary disk space.

An overloaded compaction system can become a major production problem.

---

# 🧠 CHAPTER 12 — Size-Tiered Compaction Strategy (STCS)

## 12.1 What is STCS?

STCS means:

**Size-Tiered Compaction Strategy.**

It groups SSTables with similar sizes and compacts them together when selection conditions are satisfied.

Imagine a warehouse containing boxes.

Instead of mixing every box randomly, you group boxes of similar size and reorganise them together.

That is the basic intuition behind STCS.

## 12.2 Visual example

```text
Small SSTables:

[10 MB] [11 MB] [12 MB]

Medium SSTables:

[100 MB] [105 MB] [110 MB]

Large SSTables:

[1 GB] [1.1 GB] [1.2 GB]
```

STCS can select groups of similarly sized SSTables for compaction.

The exact selection process depends on its configuration and implementation.

## 12.3 How does STCS work?

1. New SSTables are created through flush.
2. SSTables accumulate.
3. Cassandra evaluates candidate SSTable groups.
4. Suitable groups are selected.
5. Their data is merged.
6. Replacement SSTables are produced.

## 12.4 Advantages

- Suitable for write-heavy workloads.
- Can provide good write throughput.
- Does not require the same fixed-level organisation as LCS.

## 12.5 Disadvantages

- Can create larger SSTables.
- May produce substantial temporary disk-space requirements.
- Reads may need to examine multiple SSTables.
- Space amplification can be significant in some workload patterns.

## 12.6 Example configuration

```sql
CREATE TABLE stcs_demo (
    id int PRIMARY KEY,
    value text
)
WITH compaction = {
    'class': 'SizeTieredCompactionStrategy'
};
```

This illustrates the legacy strategy class name.

Modern Cassandra releases also support Unified Compaction Strategy, which can represent different compaction behaviours.

## 12.7 When might STCS be useful?

Consider a workload that:

- Receives many writes.
- Has relatively flexible read-latency requirements.
- Can tolerate compaction-related storage overhead.
- Benefits from size-based grouping.

Do not choose STCS simply because it is the default in an older tutorial.

Evaluate the workload and Cassandra version.

---

# 🧠 CHAPTER 13 — Leveled Compaction Strategy (LCS)

## 13.1 What is LCS?

LCS means:

**Leveled Compaction Strategy.**

It organises SSTables into levels.

The goal is to manage SSTable overlap and improve read behaviour.

Think of a warehouse with numbered floors.

Each floor follows organisation rules.

```text
Level 0
   |
   ▼
Level 1
   |
   ▼
Level 2
   |
   ▼
Level 3
```

## 13.2 Why does LCS exist?

Under size-tiered organisation, multiple SSTables may overlap across token ranges.

A read may therefore need to consider multiple SSTables.

LCS attempts to reduce overlap at lower levels through a more structured layout.

## 13.3 Basic level model

```text
             LEVEL 0
       Multiple overlapping SSTables
                  |
                  ▼
             LEVEL 1
       More organised SSTables
                  |
                  ▼
             LEVEL 2
       More organised SSTables
                  |
                  ▼
             LEVEL 3
       More organised SSTables
```

This is a conceptual representation, not a literal description of every SSTable placement detail.

## 13.4 Important characteristics

LCS commonly uses:

- Level-based organisation.
- Size targets for SSTables.
- Compaction to move data between levels.
- Reduced overlap within lower levels.

## 13.5 Advantages

- Can improve read performance.
- Can reduce the number of overlapping SSTables.
- Useful for read-heavy workloads with appropriate data modelling.

## 13.6 Disadvantages

- Can generate more compaction work.
- Can increase write amplification.
- Requires sufficient disk I/O.
- Can be expensive for write-heavy workloads.

## 13.7 Example configuration

```sql
CREATE TABLE lcs_demo (
    id int PRIMARY KEY,
    value text
)
WITH compaction = {
    'class': 'LeveledCompactionStrategy'
};
```

## 13.8 STCS versus LCS

| Feature | STCS | LCS |
|---|---|---|
| Main organisation | Similar-sized groups | Multiple levels |
| Read behaviour | May inspect more overlapping SSTables | Designed to reduce overlap |
| Write amplification | Often lower than LCS | Can be higher |
| Space requirements | Can be substantial during compaction | Depends on level layout and workload |
| Typical fit | Write-oriented workloads | Read-sensitive workloads |

No strategy is universally faster.

Benchmark with realistic data and access patterns.

---

# 🧠 CHAPTER 14 — Time-Window Compaction Strategy (TWCS)

## 14.1 What is TWCS?

TWCS means:

**Time-Window Compaction Strategy.**

It groups SSTables according to time windows.

It is especially relevant for time-series workloads.

Examples:

- IoT sensor readings.
- Application logs.
- Monitoring metrics.
- Event streams.
- Telemetry.

## 14.2 Understand the problem

Imagine your application stores millions of sensor readings.

```text
10:00 → Temperature 25°C
10:01 → Temperature 26°C
10:02 → Temperature 25°C
10:03 → Temperature 27°C
```

Old data may expire after a configured retention period.

If old and new data are mixed across SSTables, removing expired data may become more difficult.

TWCS attempts to organise SSTables around time windows.

## 14.3 Visual model

```text
              TIME WINDOWS

         Window 1
       ┌────────────┐
       │ Old data   │
       └────────────┘

         Window 2
       ┌────────────┐
       │ Older data │
       └────────────┘

         Window 3
       ┌────────────┐
       │ New data   │
       └────────────┘
```

The exact grouping depends on the configured window duration and the SSTables' timestamp characteristics.

## 14.4 Why is it useful?

When data is written in a time-oriented pattern and expires in predictable groups, time-window organisation can make expiration and storage management more efficient.

## 14.5 Example configuration

```sql
CREATE TABLE sensor_readings (
    sensor_id text,
    event_time timestamp,
    temperature double,
    PRIMARY KEY (sensor_id, event_time)
)
WITH default_time_to_live = 2592000
AND compaction = {
    'class': 'TimeWindowCompactionStrategy',
    'compaction_window_unit': 'DAYS',
    'compaction_window_size': 1
};
```

This is an illustrative legacy TWCS configuration.

The table's partition-key design must also be appropriate for the ingestion volume and query patterns.

## 14.6 Important design warning

TWCS works best when timestamps and ingestion behaviour align with the time-window model.

Out-of-order writes, old timestamps and mixed data lifecycles can complicate its effectiveness.

Don't use TWCS merely because a table contains a timestamp column.

## 14.7 Example workloads

| Workload | TWCS suitability |
|---|---|
| IoT readings | Potentially suitable |
| Time-series metrics | Potentially suitable |
| Application logs | Potentially suitable |
| User profiles | Usually not the natural fit |
| Frequently updated customer records | Usually not the natural fit |

---

# 🧠 CHAPTER 15 — Unified Compaction Strategy (UCS)

Now let's discuss a modern Cassandra storage-engine concept.

## 15.1 What is UCS?

UCS means:

**Unified Compaction Strategy.**

It is a modern compaction strategy available in Apache Cassandra 5.0 and later.

It provides a more unified approach to compaction configuration and can support different compaction behaviours.

Rather than treating STCS, LCS and TWCS as completely separate choices, UCS provides configuration options for different compaction styles.

## 15.2 Why was UCS introduced?

Different workloads need different storage behaviour.

A write-heavy workload and a read-heavy workload may require different compaction characteristics.

A time-series workload may require time-oriented organisation.

UCS provides a unified framework for selecting and tuning such behaviours.

## 15.3 Important UCS concepts

Depending on version and configuration, UCS exposes options associated with:

- Scaling behaviour.
- SSTable size targets.
- Fanout.
- Level organisation.
- Time-window organisation.
- Compaction behaviour.

## 15.4 Scaling parameter intuition

UCS uses a scaling parameter to influence how SSTable sizes and compaction organisation grow.

The available scaling modes and exact behaviour should be checked against the Cassandra version being deployed.

The general engineering goal is to select a compaction profile that balances:

- Read amplification.
- Write amplification.
- Space amplification.
- Compaction throughput.
- Disk capacity.

## 15.5 Example configuration

A basic illustrative configuration:

```sql
CREATE TABLE ucs_demo (
    id int PRIMARY KEY,
    value text
)
WITH compaction = {
    'class': 'UnifiedCompactionStrategy'
};
```

This shows the strategy class, not a complete tuning recommendation.

## 15.6 UCS versus legacy strategies

| Strategy | Main concept |
|---|---|
| STCS | Group similarly sized SSTables |
| LCS | Organise SSTables into levels |
| TWCS | Organise SSTables by time windows |
| UCS | Unified configurable compaction framework |

## 15.7 Which should you choose?

There is no universal answer.

Consider:

1. Cassandra version.
2. Read/write ratio.
3. Data retention.
4. Partition-size distribution.
5. SSTable count.
6. Available disk capacity.
7. Compaction throughput.
8. Query latency targets.

### Engineering rule

Don't change a production compaction strategy just because a newer strategy exists.

Test the workload, understand migration implications and plan the change.

---

# 🧠 CHAPTER 16 — Tombstones, Deletions and Expiration

This is one of the most misunderstood Cassandra topics.

## 16.1 What happens when you delete data?

Suppose your table contains:

```text
Student 101 → Aman
Student 102 → Rahul
Student 103 → Sneha
```

You execute:

```sql
DELETE FROM students
WHERE student_id = 101;
```

A beginner might assume:

> Cassandra immediately removes the record from every SSTable.

But that is not how Cassandra normally works.

## 16.2 What is a tombstone?

A tombstone is a deletion marker.

Cassandra records information indicating that data has been deleted.

```text
Before deletion:

Student 101 → Aman

After deletion:

Student 101 → TOMBSTONE
```

The tombstone helps prevent older copies of the deleted data from reappearing during reconciliation.

## 16.3 Why not delete immediately?

Remember, the same partition may exist in multiple SSTables and replicas.

If Cassandra immediately removes a deletion marker, an older copy of the data might later be read or reintroduced during reconciliation.

The tombstone helps preserve deletion semantics while the system handles older data.

## 16.4 Tombstone lifecycle

```text
              DELETE
                 |
                 ▼
           TOMBSTONE CREATED
                 |
                 ▼
          TOMBSTONE STORED
                 |
                 ▼
        REPLICAS RECONCILED
                 |
                 ▼
        SAFE EXPIRATION CONDITIONS
                 |
                 ▼
       TOMBSTONE CAN BE REMOVED
                 |
                 ▼
        OBSOLETE DATA RECLAIMED
```

This is conceptual.

Actual tombstone removal depends on compaction, grace-period rules and whether Cassandra can safely establish that the deleted data will not reappear.

## 16.5 Time To Live (TTL)

TTL allows data to expire automatically after a specified duration.

Example:

```sql
INSERT INTO temporary_sessions (
    session_id,
    user_id
)
VALUES (
    'S101',
    101
)
USING TTL 3600;
```

The record is configured to expire after 3600 seconds.

That is one hour.

When the TTL expires, Cassandra treats the expired data as deleted through tombstone-related mechanisms.

It does not necessarily reclaim disk space at that exact second.

## 16.6 Default TTL

A table can have a default TTL.

```sql
CREATE TABLE temporary_events (
    event_id uuid PRIMARY KEY,
    message text
)
WITH default_time_to_live = 86400;
```

This configures a one-day default TTL for applicable inserted data.

An explicit per-write TTL can override the default for that write.

## 16.7 Tombstone-heavy workloads

Suppose your application repeatedly:

1. Inserts many records.
2. Deletes many records.
3. Runs large scans.

The table may accumulate substantial tombstone-related read work.

This can increase read latency.

### Important distinction

A tombstone is not simply a useless deleted row.

It is part of Cassandra's distributed deletion-correctness mechanism.

---

# 🧠 CHAPTER 17 — Garbage Collection and Tombstone Safety

## 17.1 What is garbage collection in this context?

In Cassandra storage engineering, obsolete data can eventually be removed during compaction when the relevant safety conditions are satisfied.

This is different from Java garbage collection.

Here we are discussing removal of obsolete on-disk database data, not JVM heap objects.

## 17.2 What is gc_grace_seconds?

`gc_grace_seconds` controls the grace period used in tombstone-removal safety.

It helps prevent tombstones from being discarded too early when replicas may have missed deletions.

Example:

```sql
ALTER TABLE students
WITH gc_grace_seconds = 864000;
```

This is ten days.

This value is illustrative, not a universal recommendation.

## 17.3 Why does the grace period matter?

Imagine:

```text
Replica A → Record deleted
Replica B → Offline
Replica C → Record deleted
```

Replica B missed the deletion.

If the tombstone is removed too early and Replica B later returns with its old value, that old data could potentially reappear through reconciliation.

The grace period is part of the mechanism that helps prevent this situation.

## 17.4 Why repair matters

Repair helps replicas reconcile missed data.

If replicas are not repaired within an appropriate operational schedule, tombstone safety assumptions can be violated.

This is why `gc_grace_seconds`, repair scheduling and node-outage duration must be considered together.

## 17.5 Can I set gc_grace_seconds to zero?

Don't do this casually.

A very short or zero grace period can be dangerous when replicas can be unavailable or repair coverage is incomplete.

It requires a carefully understood workload and operational design.

## 17.6 Tombstone removal conditions

Cassandra cannot safely remove a tombstone merely because it is old.

It must also consider whether obsolete data could still exist in other SSTables or replicas.

Compaction strategy and SSTable overlap affect how safely tombstones can be purged.

## 17.7 Common tombstone problems

| Problem | Possible consequence |
|---|---|
| Excessive deletes | More tombstones |
| Large TTL expiration volume | Tombstone-heavy storage |
| Poor query design | Expensive tombstone scanning |
| Infrequent repair | Replica safety risks |
| Incorrect grace period | Possible resurrection risk |
| Poor compaction planning | Tombstones remain longer |

## 17.8 Engineering recommendations

- Design tables around query patterns.
- Avoid massive uncontrolled deletion workloads.
- Use TTL intentionally.
- Monitor tombstone warnings.
- Maintain a safe repair schedule.
- Understand the consequences before changing `gc_grace_seconds`.
- Investigate tombstone-heavy read patterns.

---

# 🧠 CHAPTER 18 — Read, Write and Space Amplification

This chapter connects storage architecture to performance engineering.

Three important terms:

1. Read amplification.
2. Write amplification.
3. Space amplification.

Let's understand them using a simple warehouse.

## 18.1 Read amplification

Imagine a customer asks for one product.

You have stored the product information in multiple files.

You may need to inspect several files to assemble the answer.

That additional work is read amplification.

In Cassandra:

A read may need to examine multiple SSTables and reconcile information from them.

```text
             READ REQUEST
                  |
        ┌─────────┼─────────┐
        ▼         ▼         ▼
    SSTable 1 SSTable 2 SSTable 3
        |         |         |
        └─────────┼─────────┘
                  |
                  ▼
             RECONCILIATION
                  |
                  ▼
               RESULT
```

More SSTable checks can increase read work.

Bloom Filters and compaction help manage this.

## 18.2 Write amplification

Suppose the application writes 1 GB of logical data.

Compaction may later rewrite some of that data into new SSTables.

The physical amount of data written to disk can therefore exceed the logical amount written by the application.

This is write amplification.

A simplified expression:

\[
WA = \frac{\text{Total physical bytes written}}{\text{Logical bytes written}}
\]

Example:

```text
Logical application writes = 100 GB
Total physical writes      = 300 GB

Write amplification = 3
```

This is an illustrative calculation.

Real measurement requires defining exactly which physical writes are counted.

## 18.3 Space amplification

Space amplification measures the extra storage used relative to the logical live data.

A simplified expression:

\[
SA = \frac{\text{Physical storage used}}{\text{Logical live data}}
\]

Example:

```text
Logical live data = 100 GB
Physical storage  = 150 GB

Space amplification = 1.5
```

Actual storage usage can also include snapshots, backups, indexes, tombstones and temporary compaction output.

## 18.4 Comparison

| Amplification | Main question |
|---|---|
| Read amplification | How much extra work happens during reads? |
| Write amplification | How much extra data is written internally? |
| Space amplification | How much extra storage is occupied? |

## 18.5 Why do compaction strategies matter?

Different strategies balance these three costs differently.

```text
              COMPACTION STRATEGY
                       |
          ┌────────────┼────────────┐
          ▼            ▼            ▼
      READ COST     WRITE COST   SPACE COST
```

For example:

- LCS can reduce overlapping SSTables but may increase write amplification.
- STCS can provide good write throughput but may have higher space and read costs in some workloads.
- TWCS can help time-oriented retention workloads.
- UCS provides a configurable framework for selecting suitable behaviour.

## 18.6 The engineering objective

The objective is not to make every amplification factor zero.

That is unrealistic.

The objective is to balance them according to application requirements.

---

# 🧠 CHAPTER 19 — Storage Monitoring and Compaction Troubleshooting

Production database engineering requires observation.

A cluster can be online and still have serious storage problems.

## 19.1 Useful Cassandra commands

### Inspect node status

```bash
nodetool status
```

### Inspect node information

```bash
nodetool info
```

### Inspect table statistics

```bash
nodetool tablestats
```

### Inspect thread pools

```bash
nodetool tpstats
```

### Inspect compaction activity

```bash
nodetool compactionstats
```

### Inspect network and streaming activity

```bash
nodetool netstats
```

### Inspect available commands

```bash
nodetool help
```

Command options and output vary across Cassandra versions.

## 19.2 Important metrics

| Metric | Why it matters |
|---|---|
| SSTable count | Indicates storage-file accumulation |
| Pending compactions | Indicates queued compaction work |
| Compaction throughput | Shows compaction processing rate |
| Read latency | Indicates read performance |
| Write latency | Indicates write performance |
| Disk utilisation | Shows storage pressure |
| Tombstone warnings | Indicates tombstone-related read problems |
| Bloom Filter false positives | Helps assess filter effectiveness |
| Dropped messages | Indicates overloaded or delayed processing |
| Memtable memory | Shows in-memory write-buffer pressure |
| Commit Log usage | Helps understand log storage pressure |

## 19.3 Troubleshooting scenario A — Compaction backlog

Symptoms:

- Pending compactions keep increasing.
- Disk I/O remains high.
- SSTable count increases.
- Read latency becomes worse.

Potential causes:

- Compaction cannot process data as fast as SSTables are produced.
- Disk throughput is insufficient.
- CPU is constrained.
- Compaction concurrency or throughput is poorly tuned.
- Workload characteristics are unsuitable for the current strategy.

Do not blindly increase compaction throughput.

First inspect disk capacity, I/O, CPU, latency and workload.

## 19.4 Troubleshooting scenario B — Disk space pressure

Symptoms:

```text
Disk utilisation: Very high
```

Potential causes:

- Large SSTable accumulation.
- Compaction temporary space.
- Snapshots.
- Backups.
- Tombstones.
- Large partitions.
- High replication factor.

Compaction can temporarily require additional space because new SSTables are created before old SSTables are removed.

This is an important operational risk.

## 19.5 Troubleshooting scenario C — High read latency

Potential causes:

- Too many SSTables.
- Excessive tombstones.
- Large partitions.
- Disk latency.
- Bloom Filter false positives.
- Poor data modelling.
- Replica overload.
- Expensive reconciliation.

A compaction change may help some situations, but it cannot fix every underlying problem.

## 19.6 Troubleshooting scenario D — Large tombstone scans

Investigate:

- Delete volume.
- TTL patterns.
- Partition size.
- Query range.
- Repair health.
- Compaction strategy.
- Table retention design.

## 19.7 Never use these as first reactions

- Blindly increasing heap.
- Disabling compaction.
- Setting `gc_grace_seconds` to zero.
- Running major compaction on every table.
- Deleting SSTable files manually.
- Increasing every concurrency setting simultaneously.

These actions can create data safety and availability problems.

---

# 🧠 CHAPTER 20 — Storage Performance and Production Engineering

Now let's combine everything.

## 20.1 Workload determines storage behaviour

Imagine three applications.

### Application A — Social media feed

Characteristics:

- Frequent writes.
- Continuous updates.
- High ingestion volume.
- Many reads.

### Application B — Financial transaction history

Characteristics:

- Important correctness requirements.
- Frequent historical reads.
- Strong operational requirements.
- Long retention.

### Application C — IoT telemetry

Characteristics:

- Continuous time-series ingestion.
- Large volumes of historical data.
- Predictable retention periods.
- Time-oriented queries.

The same compaction strategy may not be ideal for all three.

## 20.2 Storage engineering decision process

```text
              UNDERSTAND WORKLOAD
                      |
                      ▼
               READ / WRITE RATIO
                      |
                      ▼
              DATA RETENTION NEEDS
                      |
                      ▼
              PARTITION STRUCTURE
                      |
                      ▼
               SELECT STRATEGY
                      |
                      ▼
              BENCHMARK STORAGE
                      |
                      ▼
              MONITOR COMPACTION
                      |
                      ▼
               OPTIMISE CAREFULLY
```

## 20.3 Production checklist

Before selecting a compaction strategy, investigate:

- Average and maximum partition size.
- Write rate.
- Read rate.
- Update frequency.
- Delete frequency.
- TTL usage.
- Data retention.
- SSTable count.
- Disk capacity.
- Disk throughput.
- Compaction backlog.
- Read latency.
- Write latency.
- Repair schedule.

## 20.4 Final engineering principle

A database storage engine is not optimised by changing one configuration setting.

It is optimised by understanding the workload, measuring its behaviour and adjusting the architecture based on evidence.

---

# 🧪 PART 02 — PRACTICAL LABORATORY PROGRAMME

Now let's turn the concepts into experiments.

Use a disposable development environment.

Do not experiment with compaction, deletion or SSTable management on production data without a reviewed operational plan.

## LAB 01 — Inspect Cassandra storage directories

Tasks:

1. Locate your Cassandra data directory.
2. Inspect the keyspace directories.
3. Identify table directories.
4. Observe SSTable-related files.
5. Document the component names.

Expected result:

A basic understanding of Cassandra's on-disk storage layout.

## LAB 02 — Create a storage laboratory table

```sql
CREATE KEYSPACE storage_lab
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};
```

```sql
USE storage_lab;

CREATE TABLE student_records (
    student_id int PRIMARY KEY,
    name text,
    department text
);
```

Insert sample data:

```sql
INSERT INTO student_records
(student_id, name, department)
VALUES
(101, 'Aman', 'CSE');
```

## LAB 03 — Observe Memtable and flush behaviour

1. Insert multiple records.
2. Inspect table statistics.
3. Run a manual flush.

```bash
nodetool flush
```

4. Inspect the storage directory.
5. Identify newly created SSTable components.

Document what changed.

## LAB 04 — Observe SSTable creation

Insert additional batches of data.

Flush between batches in your disposable environment.

Observe how multiple SSTables can be created.

Explain why Cassandra doesn't need to overwrite older SSTables for every mutation.

## LAB 05 — Understand updates

Insert:

```sql
INSERT INTO student_records
(student_id, name, department)
VALUES
(101, 'Aman', 'CSE');
```

Update:

```sql
UPDATE student_records
SET name = 'Aman Singh'
WHERE student_id = 101;
```

Flush between controlled stages.

Observe how newer mutations can be represented in newer SSTables.

Remember that internal storage details depend on the exact mutation and flush lifecycle.

## LAB 06 — Compare STCS and LCS

Create two tables with different compaction strategies.

STCS:

```sql
CREATE TABLE stcs_students (
    id int PRIMARY KEY,
    name text
)
WITH compaction = {
    'class': 'SizeTieredCompactionStrategy'
};
```

LCS:

```sql
CREATE TABLE lcs_students (
    id int PRIMARY KEY,
    name text
)
WITH compaction = {
    'class': 'LeveledCompactionStrategy'
};
```

Insert equivalent workloads.

Observe:

- SSTable count.
- Compaction activity.
- Read latency.
- Disk usage.

Do not expect identical results across different hardware and Cassandra versions.

## LAB 07 — Understand TTL

Create:

```sql
CREATE TABLE temporary_data (
    id int PRIMARY KEY,
    value text
);
```

Insert:

```sql
INSERT INTO temporary_data
(id, value)
VALUES
(1, 'temporary')
USING TTL 60;
```

Wait for expiry.

Inspect the data.

Explain why expiration does not mean immediate physical disk reclamation.

## LAB 08 — Explore tombstones

Delete data:

```sql
DELETE FROM student_records
WHERE student_id = 101;
```

Observe the logical result.

Study the role of tombstones and compaction.

Do not manually delete SSTable files.

## LAB 09 — Inspect compaction activity

Run:

```bash
nodetool compactionstats
```

Observe the output during a controlled workload.

Document:

- Active compactions.
- Pending tasks.
- Throughput.
- Completion status.

## LAB 10 — Build a time-series table

```sql
CREATE TABLE sensor_data (
    sensor_id text,
    event_time timestamp,
    temperature double,
    PRIMARY KEY (sensor_id, event_time)
);
```

Insert time-series data.

Study why time-based retention and compaction require workload-aware design.

---

# 🏗️ PART 03 — FINAL CAPSTONE PROJECT

# Cassandra Storage Engine Explorer 🔬

This is your major practical project for Module 03.

Build an interactive learning and analysis platform that explains how Cassandra stores and reorganises data.

The project should combine:

- Storage-engine concepts.
- Visual simulations.
- Actual Cassandra observations.
- Performance measurements.
- Technical documentation.

## 3.1 Project mission

Create a platform where an engineer can visualise:

1. Cassandra write path.
2. Commit Log.
3. Memtable lifecycle.
4. Flush operations.
5. SSTable creation.
6. Read path.
7. Bloom Filter checks.
8. Compaction.
9. Tombstone lifecycle.
10. Storage amplification.

## 3.2 Recommended technology stack

| Layer | Technology |
|---|---|
| Frontend | React |
| Language | TypeScript |
| Styling | Tailwind CSS |
| Visualisation | D3.js |
| Backend | FastAPI |
| Backend language | Python |
| Database | Apache Cassandra |
| Testing | Pytest |
| API testing | HTTPX |
| Containerisation | Docker |
| Documentation | Markdown |

## 3.3 System architecture

```text
                STORAGE ENGINE EXPLORER
                          |
              ┌───────────┴───────────┐
              ▼                       ▼
           FRONTEND                BACKEND
         React + TS               FastAPI
              |                       |
              |              ┌────────┼────────┐
              |              ▼        ▼        ▼
              |           Storage  Compaction  Metrics
              |           Engine    Simulator  Analyzer
              |              |        |        |
              └──────────────┴────────┴────────┘
                          |
                          ▼
                  CASSANDRA CLUSTER
                          |
                          ▼
                  STORAGE OBSERVATIONS
```

## 3.4 Required features

### Feature A — Write Path Visualiser

Show:

```text
Client
  ↓
Coordinator
  ↓
Replica
  ↓
Commit Log
  ↓
Memtable
  ↓
Flush
  ↓
SSTable
```

Allow the user to advance through the stages.

Display what happens at every stage.

### Feature B — Memtable Simulator

Inputs:

- Number of mutations.
- Approximate mutation size.
- Flush threshold.

Outputs:

- Memtable usage.
- Flush trigger.
- SSTable creation.

Clearly distinguish simulation assumptions from Cassandra's actual internal threshold logic.

### Feature C — SSTable Explorer

Display:

- SSTable count.
- File sizes.
- Partition ranges.
- Approximate timestamps.
- Compaction status.

Use actual observations when connected to a Cassandra test cluster.

### Feature D — Read Path Visualiser

Simulate:

- Memtable checks.
- Bloom Filter checks.
- Index lookups.
- SSTable data access.
- Result reconciliation.

### Feature E — Bloom Filter Demonstrator

Allow the user to:

1. Add sample partition keys.
2. Build a Bloom Filter.
3. Test keys.
4. Observe possible false positives.
5. Adjust filter size and hash count.

### Feature F — Compaction Simulator

Support educational simulations of:

- STCS.
- LCS.
- TWCS.
- UCS.

Show:

- Input SSTables.
- Selected SSTables.
- Output SSTables.
- Approximate bytes rewritten.
- Temporary disk-space estimate.

Do not present the simulator as a complete replica of Cassandra's internal compaction implementation.

### Feature G — Tombstone Explorer

Simulate:

```text
INSERT
  ↓
UPDATE
  ↓
DELETE
  ↓
TOMBSTONE
  ↓
GRACE PERIOD
  ↓
SAFE REMOVAL
```

Explain the safety conditions at each stage.

### Feature H — Amplification Calculator

Calculate:

\[
WA = \frac{PhysicalWrites}{LogicalWrites}
\]

\[
SA = \frac{PhysicalStorage}{LogicalLiveData}
\]

Include clear input validation and units.

### Feature I — Storage Health Dashboard

Display:

- SSTable count.
- Pending compactions.
- Disk utilisation.
- Read latency.
- Write latency.
- Tombstone-related warnings.
- Compaction throughput.

### Feature J — Engineering Report

Generate a report containing:

- Workload assumptions.
- Storage observations.
- Compaction analysis.
- Performance measurements.
- Recommendations.
- Limitations.

## 3.5 Suggested repository structure

```text
cassandra-storage-engine-explorer/
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── visualizations/
│   │   ├── simulations/
│   │   └── services/
│   └── package.json
│
├── backend/
│   ├── app/
│   │   ├── api/
│   │   ├── storage/
│   │   ├── compaction/
│   │   ├── bloom_filter/
│   │   ├── tombstones/
│   │   ├── metrics/
│   │   └── services/
│   │
│   ├── tests/
│   └── requirements.txt
│
├── cassandra/
│   ├── schema/
│   ├── docker/
│   └── scripts/
│
├── docs/
│   ├── architecture.md
│   ├── storage-engine.md
│   ├── compaction-analysis.md
│   ├── tombstone-analysis.md
│   └── performance-report.md
│
├── docker-compose.yml
└── README.md
```

## 3.6 Required backend modules

Implement independent components:

```text
WritePathSimulator
CommitLogModel
MemtableModel
FlushSimulator
SSTableModel
ReadPathSimulator
BloomFilterEngine
CompactionSimulator
TombstoneLifecycleModel
AmplificationCalculator
StorageMetricsAnalyzer
```

Each component should have meaningful unit tests.

## 3.7 Testing requirements

Test:

- Mutation lifecycle.
- Memtable capacity calculations.
- Flush triggers.
- SSTable creation.
- Bloom Filter membership.
- False-positive behaviour.
- Compaction input selection.
- Compaction output calculation.
- TTL expiry.
- Tombstone lifecycle.
- Amplification calculations.
- Invalid input handling.

Run:

```bash
pytest -v
```

## 3.8 Capstone completion standard

The project is complete only when:

- The visualisations work.
- The backend calculations are correct.
- The tests pass.
- Actual Cassandra observations are documented.
- Simulated behaviour is clearly distinguished from real Cassandra behaviour.
- Performance claims are supported by measurements.
- Technical limitations are documented.

A pretty dashboard without a working engineering model is not enough. 😭

---

# 🧩 PART 04 — INDUSTRY ENGINEERING CHALLENGES

These scenarios test whether you can apply storage concepts to real systems.

## Challenge 01 — Excessive SSTables

A table contains hundreds of SSTables.

Read latency is increasing.

Explain:

1. Why multiple SSTables affect reads.
2. How Bloom Filters help.
3. How compaction helps.
4. Why manually forcing major compaction may be dangerous.

## Challenge 02 — Compaction backlog

Your cluster receives writes faster than compaction can process data.

Pending compactions keep increasing.

Investigate:

- Disk throughput.
- CPU usage.
- SSTable creation rate.
- Compaction strategy.
- Disk capacity.
- Read/write workload.

Propose a measurement-based solution.

## Challenge 03 — Tombstone-heavy application

An application inserts millions of records and expires them through TTL.

Read queries become slow.

Explain:

- Tombstone creation.
- Tombstone scanning.
- TTL behaviour.
- Compaction.
- Repair requirements.
- Partition design.

## Challenge 04 — Disk space exhaustion

A production node has limited free disk space.

Compaction requires temporary space.

Explain why compaction can fail or become difficult under severe disk pressure.

Design a safe capacity-planning strategy.

## Challenge 05 — Read-heavy workload

A table serves many reads and relatively few writes.

Compare STCS and LCS.

Explain when a leveled organisation may be beneficial.

## Challenge 06 — Time-series workload

An IoT platform stores sensor readings with a 30-day retention period.

Design:

- Partitioning approach.
- TTL policy.
- Time-window configuration.
- Compaction approach.
- Monitoring strategy.

## Challenge 07 — Write-heavy workload

An event ingestion platform receives millions of writes.

Explain how compaction strategy affects write amplification and disk I/O.

## Challenge 08 — Commit Log recovery

A node crashes before a Memtable flush finishes.

Explain the role of the Commit Log in recovering recent mutations.

## Challenge 09 — Storage migration

A team wants to change the compaction strategy of an existing production table.

What should be tested before the change?

Discuss:

- Existing SSTables.
- Compaction backlog.
- Disk capacity.
- Workload behaviour.
- Rollback plan.
- Performance measurements.

## Challenge 10 — Tombstone resurrection risk

A replica remains unavailable for an extended period.

The cluster's tombstone grace period expires.

Explain why repair scheduling and tombstone removal safety must be considered together.

---

# 🎤 PART 05 — INTERVIEW PREPARATION

## Fundamentals

1. What is a storage engine?
2. What is an LSM tree?
3. Why does Cassandra use an LSM-oriented architecture?
4. What is an SSTable?
5. Why are SSTables immutable?
6. What is a Memtable?
7. What is flushing?
8. What is the difference between Memtable and SSTable?

## Write and read path

9. Explain Cassandra's write path.
10. What is the Commit Log?
11. Why is the Commit Log important?
12. What is the role of Commit Log synchronisation?
13. What happens when a Memtable is flushed?
14. Explain Cassandra's read path.
15. Why can reads involve multiple SSTables?
16. How does Cassandra reconcile data from different storage structures?

## SSTable internals

17. What is the Primary Index?
18. What is the Summary component?
19. What is a Bloom Filter?
20. What is a Bloom Filter false positive?
21. Why is the Bloom Filter not an index?
22. What is the purpose of SSTable metadata?
23. What is SSTable compression?
24. Why does an SSTable have multiple components?

## Compaction

25. What is compaction?
26. Why is compaction necessary?
27. What is STCS?
28. What is LCS?
29. What is TWCS?
30. What is UCS?
31. What is the difference between STCS and LCS?
32. Why can LCS increase write amplification?
33. Why is TWCS useful for time-series workloads?
34. What is compaction backlog?

## Tombstones and performance

35. What is a tombstone?
36. Why does Cassandra use tombstones?
37. What is TTL?
38. What is `gc_grace_seconds`?
39. Why is repair important for tombstone safety?
40. What are read, write and space amplification?

---

# 💻 PART 06 — CODING CHALLENGES

Implement these exercises in Python.

## Challenge 01 — Memtable size calculator

Implement:

```python
def calculate_memtable_size(
    mutation_sizes: list[int]
) -> int:
    pass
```

Example:

```python
calculate_memtable_size([100, 200, 300])
```

Expected:

```text
600
```

Use a consistent byte unit.

## Challenge 02 — Flush threshold simulator

Implement:

```python
def should_flush(
    current_size: int,
    threshold: int
) -> bool:
    pass
```

Validate negative values and invalid thresholds.

## Challenge 03 — SSTable size analyser

Input:

```python
sstables = [
    10,
    12,
    11,
    100,
    105,
    110,
    1000
]
```

Group files into approximate size categories.

Clearly label this as an educational grouping model rather than Cassandra's actual STCS implementation.

## Challenge 04 — Bloom Filter

Build a simple Bloom Filter using Python.

Requirements:

- Bit array.
- Multiple hash functions.
- Insert operation.
- Membership test.
- False-positive demonstration.

## Challenge 05 — Compaction byte calculator

Input:

```python
sstables = [100, 200, 300]
```

Calculate the total input bytes.

Add an illustrative output-size estimate and document why actual output size depends on data overlap, tombstones and compression.

## Challenge 06 — TTL expiry simulator

Input:

```python
records = [
    {"id": 1, "ttl": 60},
    {"id": 2, "ttl": 120},
    {"id": 3, "ttl": 30}
]
```

Create a simulation that marks records as expired after their TTL.

Do not confuse logical expiry with immediate physical disk reclamation.

## Challenge 07 — Tombstone lifecycle model

Implement states:

```text
LIVE
DELETED
TOMBSTONE
ELIGIBLE_FOR_PURGE
PURGED
```

Define transitions and document the simplified assumptions.

## Challenge 08 — Write amplification calculator

```python
def calculate_write_amplification(
    physical_bytes: int,
    logical_bytes: int
) -> float:
    pass
```

Handle zero and invalid values safely.

## Challenge 09 — Space amplification calculator

```python
def calculate_space_amplification(
    physical_storage: int,
    logical_live_data: int
) -> float:
    pass
```

## Challenge 10 — Compaction strategy analyser

Build a small program that accepts:

- Read/write ratio.
- Data retention.
- Approximate SSTable count.
- Disk capacity.
- Workload type.

Return educational strategy considerations.

Do not claim that a simplistic rule-based program can determine the optimal production strategy.

---

# 📚 PART 07 — TECHNICAL VOCABULARY

| Term | Meaning |
|---|---|
| Storage Engine | Internal database mechanism for storing and retrieving data |
| LSM Tree | Log-Structured Merge Tree |
| Commit Log | Mutation log used for crash recovery |
| Memtable | In-memory mutation structure |
| Flush | Writing Memtable contents to SSTable |
| SSTable | Immutable sorted storage structure |
| Primary Index | Helps locate partition data |
| Summary | Sampled index information |
| Bloom Filter | Probabilistic partition-presence check |
| False Positive | Bloom Filter says possibly present when absent |
| Compression | Encoding data using less storage |
| Compaction | Merging and reorganising SSTables |
| STCS | Size-Tiered Compaction Strategy |
| LCS | Leveled Compaction Strategy |
| TWCS | Time-Window Compaction Strategy |
| UCS | Unified Compaction Strategy |
| Tombstone | Marker representing deleted data |
| TTL | Time To Live |
| gc_grace_seconds | Tombstone safety grace-period setting |
| Read Amplification | Extra work needed to retrieve data |
| Write Amplification | Extra physical writes relative to logical writes |
| Space Amplification | Extra storage relative to logical live data |
| Compaction Backlog | Accumulated pending compaction work |
| SSTable | Sorted String Table |

---

# 📝 PART 08 — MODULE ASSESSMENT

Before completing this module, verify your understanding.

## Conceptual mastery

- [ ] Explain the LSM-tree architecture.
- [ ] Explain why Cassandra uses Memtables.
- [ ] Explain the Commit Log.
- [ ] Explain the write path.
- [ ] Explain flushing.
- [ ] Explain SSTable immutability.
- [ ] Explain the read path.

## SSTable mastery

- [ ] Understand SSTable components.
- [ ] Explain the Primary Index.
- [ ] Explain the Summary.
- [ ] Explain Bloom Filters.
- [ ] Explain false positives.
- [ ] Understand compression.

## Compaction mastery

- [ ] Explain compaction.
- [ ] Understand STCS.
- [ ] Understand LCS.
- [ ] Understand TWCS.
- [ ] Understand UCS.
- [ ] Compare compaction strategies.
- [ ] Explain compaction backlog.

## Deletion mastery

- [ ] Explain tombstones.
- [ ] Explain TTL.
- [ ] Explain `gc_grace_seconds`.
- [ ] Understand tombstone safety.
- [ ] Understand the relationship between repair and tombstones.

## Engineering mastery

- [ ] Inspect SSTables.
- [ ] Observe Memtable flushing.
- [ ] Monitor compaction.
- [ ] Analyse tombstone-heavy workloads.
- [ ] Calculate write amplification.
- [ ] Calculate space amplification.
- [ ] Build the capstone project.
- [ ] Document a workload-based compaction decision.

---

# 🧠 PART 09 — THE COMPLETE STORAGE ENGINE MENTAL MODEL

Let's connect everything.

```text
                    CLIENT APPLICATION
                            |
                            ▼
                      WRITE REQUEST
                            |
                            ▼
                       COORDINATOR
                            |
                            ▼
                      REPLICA NODE
                            |
               ┌────────────┴────────────┐
               ▼                         ▼
          COMMIT LOG                 MEMTABLE
               |                         |
               |                         ▼
               |                       FLUSH
               |                         |
               |                         ▼
               |                      SSTABLE
               |                         |
               |               ┌─────────┼─────────┐
               |               ▼         ▼         ▼
               |            INDEX     FILTER    DATA
               |               |         |         |
               |               └─────────┼─────────┘
               |                         |
               |                         ▼
               |                     COMPACTION
               |                         |
               |               ┌─────────┼─────────┐
               |               ▼         ▼         ▼
               |              STCS      LCS       TWCS
               |                         |
               |                         ▼
               |                        UCS
               |                         |
               |                         ▼
               |                 REORGANISED SSTABLES
               |                         |
               └─────────────────────────┤
                                         |
                                         ▼
                                    READ PATH
                                         |
                                         ▼
                                     REPLICA
                                         |
                                         ▼
                                    APPLICATION
```

This diagram combines the major concepts. The different compaction strategies are alternative configuration approaches, not sequential stages.

## The six concepts you must never confuse

| Concept | What it does |
|---|---|
| Commit Log | Helps recover mutations after a crash |
| Memtable | Holds recent mutations in memory |
| Flush | Converts Memtable contents into SSTables |
| SSTable | Stores immutable sorted data |
| Compaction | Merges and reorganises SSTables |
| Tombstone | Represents deletion information |

And remember:

> A flush creates SSTables. Compaction reorganises SSTables. A tombstone represents deletion. Repair helps reconcile replicas. These operations solve different problems.

---

# 📖 PART 10 — RECOMMENDED TECHNICAL DOCUMENTATION

Study the official Apache Cassandra documentation corresponding to your installed version.

Important documentation areas:

- Cassandra storage engine architecture.
- Commit Log.
- Memtables.
- SSTables.
- Read and write paths.
- Compaction strategies.
- Unified Compaction Strategy.
- Tombstones and TTL.
- Cassandra table properties.
- Nodetool operations.

Recommended technical resources:

- Apache Cassandra Documentation.
- Apache Cassandra Source Repository.
- Cassandra Storage Engine implementation.
- Cassandra Compaction documentation.
- Cassandra CQL reference.
- Cassandra operational documentation.

### Suggested research questions

1. How are Cassandra SSTables represented internally?
2. How does Cassandra choose SSTables for compaction?
3. How do Bloom Filters affect read performance?
4. How does UCS differ from legacy compaction strategies?
5. How does Cassandra safely remove tombstones?
6. How does incremental repair interact with storage maintenance?
7. How do compaction strategies affect disk-space amplification?
8. How does Cassandra manage Commit Log segments?

---

# 🏁 FINAL MODULE COMPLETION GOAL

At the beginning of this module, you may have thought:

> Cassandra stores data in database files.

Now you should understand that the storage engine is much more sophisticated.

You should be able to explain:

- How mutations enter Cassandra.
- Why Commit Log exists.
- How Memtables organise recent writes.
- How flush creates SSTables.
- How SSTable indexes help locate partitions.
- How Bloom Filters reduce unnecessary lookups.
- Why compaction is required.
- How different compaction strategies behave.
- Why tombstones exist.
- How TTL affects data lifecycle.
- Why repair and tombstone safety are connected.
- How storage amplification affects performance.

The goal isn't just to memorise the names of internal components.

The goal is to understand how they interact and how their behaviour affects a real production workload.

**You are now ready to move from understanding Cassandra's distributed storage to understanding its distributed coordination mechanisms.** 🚀

---

# 🚀 NEXT DESTINATION

# Apache Cassandra — Level 03, Module 04
# Distributed Transactions and Coordination

Our next module will explore:

1. Distributed operation coordination.
2. Atomicity and transaction fundamentals.
3. Cassandra batch operations.
4. Logged and unlogged batches.
5. Lightweight Transactions (LWT).
6. Paxos fundamentals.
7. Compare-and-set operations.
8. Serial consistency levels.
9. Conditional updates.
10. Distributed coordination costs.
11. Contention and latency.
12. Idempotency.
13. Retry safety.
14. Transaction design patterns.
15. Distributed workflow engineering.
16. Failure handling.
17. Coordination performance.
18. Real-world transaction modelling.
19. Distributed coordination troubleshooting.
20. Production transaction architecture.

And yes, we'll again start from zero and work our way toward real distributed systems engineering. 😎

**Module 03 complete — Storage Engine Engineering unlocked! 🔓**
