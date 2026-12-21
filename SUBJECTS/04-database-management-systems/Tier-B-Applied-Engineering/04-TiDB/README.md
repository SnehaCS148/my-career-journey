# 🐬 TiDB — Complete Technology Guide
## Distributed SQL Database | Architecture | Transactions | HTAP | Engineering

> 🧑‍🏫 **Our learning philosophy**
>
> Imagine you're building a digital city.
>
> Thousands of people are entering buildings, making payments, buying products, checking records, and generating reports.
>
> One small database server is eventually going to struggle with all this traffic.
>
> What if we could distribute the work across multiple machines while keeping the experience similar to using a familiar SQL database?
>
> That's the big idea behind TiDB.
>
> Our mission is to understand how it achieves this without sacrificing transaction correctness.
>
> So grab your notebook, a cup of chai ☕, and let's make distributed databases feel less scary!

---

# 📚 Complete Table of Contents

1. [Introduction to TiDB](#-1-introduction-to-tidb)
2. [Why Do We Need TiDB?](#-2-why-do-we-need-tidb)
3. [TiDB's Core Characteristics](#-3-tidbs-core-characteristics)
4. [TiDB Architecture — The Big Picture](#-4-tidb-architecture--the-big-picture)
5. [TiDB Server — The SQL Computing Layer](#-5-tidb-server--the-sql-computing-layer)
6. [TiKV — Distributed Transactional Storage](#-6-tikv--distributed-transactional-storage)
7. [PD — Placement Driver](#-7-pd--placement-driver)
8. [TiFlash — Analytical Storage](#-8-tiflash--analytical-storage)
9. [TiProxy — Connection Management](#-9-tiproxy--connection-management)
10. [How TiDB Stores Data](#-10-how-tidb-stores-data)
11. [Regions, Raft, and Replication](#-11-regions-raft-and-replication)
12. [Transactions and ACID](#-12-transactions-and-acid)
13. [MVCC and Timestamp Oracle](#-13-mvcc-and-timestamp-oracle)
14. [Two-Phase Commit](#-14-two-phase-commit-2pc)
15. [SQL Execution and Query Optimization](#-15-sql-execution-and-query-optimization)
16. [Indexes and Data Access](#-16-indexes-and-data-access)
17. [HTAP — Transactional and Analytical Processing](#-17-htap--transactional-and-analytical-processing)
18. [TiDB SQL and MySQL Compatibility](#-18-tidb-sql-and-mysql-compatibility)
19. [Schema Design and Data Modeling](#-19-schema-design-and-data-modeling)
20. [Partitioning and Distributed Data Management](#-20-partitioning-and-distributed-data-management)
21. [TiCDC and Change Data Capture](#-21-ticdc-and-change-data-capture)
22. [Backup, Restore, and Data Migration](#-22-backup-restore-and-data-migration)
23. [Scaling and High Availability](#-23-scaling-and-high-availability)
24. [Deployment Models](#-24-deployment-models)
25. [Monitoring and Performance Engineering](#-25-monitoring-and-performance-engineering)
26. [Security Engineering](#-26-security-engineering)
27. [TiDB vs MySQL vs CockroachDB](#-27-tidb-vs-mysql-vs-cockroachdb)
28. [Industry Applications](#-28-industry-applications)
29. [Practical SQL Workshop](#-29-practical-sql-workshop)
30. [Hands-On Learning Roadmap](#-30-hands-on-learning-roadmap)
31. [Interview Questions](#-31-interview-questions)
32. [Glossary](#-32-tidb-glossary)
33. [Completion Checklist](#-33-completion-checklist)

---

# 🐬 1. Introduction to TiDB

## 1.1 What is TiDB?

**TiDB is an open-source, distributed SQL database designed to provide horizontal scalability, strong consistency, high availability, and support for transactional and analytical workloads.**

It is developed by PingCAP.

Let's break that definition into small pieces.

### Open-source

Open-source means its source code is publicly available under an open-source license.

TiDB uses the Apache License 2.0.

You can:

- Read its source code.
- Study its internal implementation.
- Run it yourself.
- Contribute improvements.
- Build applications using it.

Repository:

https://github.com/pingcap/tidb

### Distributed

Distributed means the database's responsibilities are spread across multiple connected machines.

Instead of depending on one giant server, TiDB can use several machines working together.

```text
             ONE DATABASE SYSTEM
                      |
          -------------------------
          |           |           |
          v           v           v
        Node A      Node B      Node C
          |           |           |
          v           v           v
       Storage     Storage     Storage
```

These machines communicate and coordinate to behave like one database system.

### SQL database

SQL stands for Structured Query Language.

It is the language used to interact with relational databases.

For example:

```sql
SELECT *
FROM students
WHERE marks > 80;
```

You do not need to manually locate the machine containing every student record.

TiDB handles distributed data access internally.

### Horizontal scalability

Horizontal scaling means increasing system capacity by adding more machines.

Imagine:

```text
Before:

[Node A] [Node B]

After:

[Node A] [Node B] [Node C] [Node D]
```

Instead of continuously purchasing a bigger machine, you can expand the cluster.

TiDB separates computing and storage responsibilities, allowing different layers to scale independently.

### Strong consistency

Strong consistency means operations follow defined consistency guarantees so that committed changes are observed according to the database's transaction and isolation semantics.

For example:

```text
Account A = ₹5,000

Transfer ₹1,000 from A to B.

Account A = ₹4,000
Account B = ₹1,000
```

The database must not leave the transfer half-completed.

### High availability

High availability means the system can continue providing service despite supported infrastructure failures.

TiDB uses replicated data and distributed coordination to support fault tolerance.

---

## 1.2 Who develops TiDB?

TiDB is developed by **PingCAP**.

PingCAP created TiDB to address problems involving:

- Large transactional workloads.
- Horizontal scaling.
- High availability.
- Distributed SQL.
- Real-time analytics.

Its storage engine, TiKV, is also an independent open-source distributed key-value database project.

TiKV is a graduated project of the Cloud Native Computing Foundation (CNCF).

### What is CNCF?

The Cloud Native Computing Foundation is an organization that supports and hosts open-source cloud-native projects.

Examples of technologies in the cloud-native ecosystem include Kubernetes, Prometheus, and TiKV.

Being part of this ecosystem helps developers study, contribute to, and integrate these technologies.

---

## 1.3 TiDB pronunciation

TiDB is pronounced approximately:

**Tie-Dee-Bee**

The `Ti` stands for Titanium.

Now let's explore why this database exists.

---

# 🧩 2. Why Do We Need TiDB?

Before understanding TiDB, let's understand the limitations it aims to address.

## 2.1 Traditional database architecture

Imagine a university application.

It stores:

- Student records.
- Attendance.
- Examination results.
- Fee payments.
- Course registrations.

A traditional architecture might look like this:

```text
            University Application
                      |
                      v
                 MySQL Server
                      |
                      v
                  One Machine
```

Everything depends heavily on one database server.

Initially, this may work perfectly.

But the application grows.

## 2.2 Problem 1 — Increasing traffic

Initially:

```text
100 students
```

Later:

```text
10,000 students
```

Eventually:

```text
1,000,000 users
```

More users mean more database requests.

A request is an operation sent to the database, such as reading a student profile or inserting an attendance record.

The database must process more work.

## 2.3 Problem 2 — Storage growth

Suppose the application stores 100 GB of data.

After several years:

```text
100 GB
500 GB
1 TB
5 TB
10 TB
```

The database needs enough storage and processing capacity to manage this growing dataset.

## 2.4 Problem 3 — Expensive vertical scaling

Vertical scaling means upgrading an existing machine.

For example:

```text
Machine 1:
4 CPU cores
16 GB RAM

Machine 2:
16 CPU cores
64 GB RAM

Machine 3:
64 CPU cores
256 GB RAM
```

This can improve capacity.

But hardware has limits, and increasingly powerful machines can become expensive.

## 2.5 Problem 4 — Single point of failure

A Single Point of Failure (SPOF) is a component whose failure can bring down an important part of the system.

Example:

```text
Application
    |
    v
Database Server
    |
    X
  FAILURE
```

If the only database server becomes unavailable, the application may lose database access.

## 2.6 Problem 5 — Analytics affecting transactions

Suppose an e-commerce application processes orders.

At the same time, its management team wants to execute this query:

```sql
SELECT
    product_id,
    SUM(quantity) AS total_sold
FROM order_items
GROUP BY product_id;
```

This query calculates the total quantity sold for every product.

It may scan a large amount of data.

A large analytical query can consume significant CPU, memory, and storage resources.

If transactional queries compete for those resources, customers may experience slower order processing.

This is one of the problems TiDB's HTAP architecture aims to address.

---

## 2.7 TiDB's approach

TiDB distributes work across several components.

```text
                  APPLICATION
                       |
                       v
                  TiDB Server
                       |
               ----------------
               |              |
               v              v
             TiKV           TiFlash
          Row Storage    Column Storage
               |              |
               v              v
          Transactions     Analytics
```

The main idea:

- TiDB handles SQL processing.
- TiKV handles transactional storage.
- TiFlash provides columnar analytical storage.
- PD coordinates cluster metadata and scheduling.

We will understand each component in detail.

---

# ⚙️ 3. TiDB's Core Characteristics

## 3.1 Distributed SQL

Distributed SQL combines the familiar SQL interface with distributed execution and storage.

A traditional application might send SQL to one database server.

With TiDB, the SQL layer can coordinate work across multiple storage nodes.

The application still uses familiar SQL syntax.

## 3.2 MySQL compatibility

TiDB implements the MySQL wire protocol and supports a large portion of MySQL syntax and behavior.

The MySQL wire protocol is the communication format used by MySQL clients and servers.

Because of this compatibility, applications can often connect using existing MySQL drivers.

For example, a Python application can use a MySQL-compatible driver.

However:

**MySQL compatibility does not mean TiDB is internally MySQL.**

TiDB is a separately developed database system.

Some MySQL features and behaviors differ or are unsupported.

Always verify compatibility before migrating an application.

## 3.3 Horizontal scalability

TiDB separates compute and storage.

This means you can increase computing capacity independently of storage capacity.

For example:

```text
Need more SQL processing?

Add TiDB Server instances.

Need more transactional storage?

Add TiKV capacity.

Need more analytical processing?

Add TiFlash capacity.
```

This separation is one of TiDB's most important architectural properties.

## 3.4 ACID transactions

ACID represents four transaction properties.

| Property | Meaning |
|---|---|
| Atomicity | All operations succeed or none do |
| Consistency | Transactions preserve defined data rules |
| Isolation | Concurrent transactions follow defined isolation guarantees |
| Durability | Committed changes are protected against supported failures |

Example:

A bank transfer must update two accounts together.

```text
Account A = ₹10,000
Account B = ₹2,000

Transfer ₹1,000

Account A = ₹9,000
Account B = ₹3,000
```

If the second update fails, the first must not remain committed independently.

## 3.5 HTAP

HTAP stands for Hybrid Transactional and Analytical Processing.

It means a database architecture that supports transactional and analytical workloads together.

We will explore this in depth later.

## 3.6 High availability

TiDB uses replication, consensus, and cluster coordination to protect data against supported failures.

A failed node does not necessarily mean the entire database becomes unavailable.

The actual outcome depends on replica placement, quorum availability, and the affected component.

---

# 🏗️ 4. TiDB Architecture — The Big Picture

This is the most important section for understanding the entire technology.

TiDB is not one executable doing everything.

It is an ecosystem of cooperating components.

## 4.1 Classic self-managed architecture

The traditional TiDB cluster contains three primary components:

1. TiDB Server
2. TiKV Server
3. Placement Driver (PD)

TiFlash adds analytical storage.

```text
                   APPLICATION
                        |
                        v
                 MySQL Protocol
                        |
                        v
              +-------------------+
              |    TiDB Server    |
              |   SQL Computing   |
              +-------------------+
                        |
              ---------------------
              |                   |
              v                   v
       +-------------+     +-------------+
       |    TiKV     |     |   TiFlash   |
       | Row Storage |     |Columnar Data|
       +-------------+     +-------------+
              |                   |
              v                   v
        Transactional          Analytical
          Workloads             Workloads

                        |
                        v
              +-------------------+
              |        PD         |
              | Placement Driver  |
              +-------------------+
```

PD coordinates the cluster.

It manages metadata, timestamps, and placement decisions.

## 4.2 A simple analogy

Imagine a restaurant.

| TiDB component | Restaurant analogy |
|---|---|
| TiDB Server | Waiter taking orders |
| TiKV | Kitchen storing and preparing regular dishes |
| TiFlash | Special kitchen for large analytical reports |
| PD | Manager coordinating resources and table assignments |
| TiProxy | Receptionist managing incoming customers |

This analogy is not the actual implementation, but it helps you remember responsibilities.

## 4.3 What happens when a query arrives?

Suppose an application executes:

```sql
SELECT *
FROM customers
WHERE customer_id = 101;
```

The simplified execution flow is:

```text
1. Application sends SQL.
             |
             v
2. TiDB Server receives SQL.
             |
             v
3. SQL is parsed and optimized.
             |
             v
4. TiDB identifies required data.
             |
             v
5. TiDB contacts the relevant storage.
             |
             v
6. TiKV returns the data.
             |
             v
7. TiDB assembles the result.
             |
             v
8. Application receives the result.
```

Notice something important:

The application communicates with TiDB's SQL interface, not directly with every TiKV machine.

TiDB handles distributed data access.

---

# 🧠 5. TiDB Server — The SQL Computing Layer

## 5.1 What is TiDB Server?

TiDB Server is the SQL computing layer.

It receives SQL statements, processes them, creates execution plans, coordinates storage requests, and returns results.

It does not act as the primary persistent storage engine for application records.

## 5.2 Responsibilities

TiDB Server performs several tasks:

- Accepting client connections.
- Parsing SQL.
- Semantic analysis.
- Query optimization.
- Execution planning.
- Distributed query coordination.
- Transaction coordination.
- Returning results.

Let's understand these.

### SQL parsing

Parsing converts SQL text into a structured representation.

Example:

```sql
SELECT name
FROM students
WHERE marks > 80;
```

The parser identifies:

- `SELECT`: retrieve data.
- `name`: requested column.
- `FROM`: source table.
- `students`: table name.
- `WHERE`: filtering condition.
- `marks > 80`: filter expression.

The result is represented internally as an Abstract Syntax Tree (AST).

An AST is a tree-shaped representation of a program or expression.

### Semantic analysis

Semantic analysis checks whether the statement makes sense.

For example:

```sql
SELECT unknown_column
FROM students;
```

If `unknown_column` does not exist, semantic validation detects the problem.

### Query optimization

A query optimizer chooses an efficient execution strategy.

Suppose the database can use either:

- A full table scan.
- An index lookup.

The optimizer estimates their costs and chooses a plan.

### Distributed execution

If data is spread across several TiKV regions, TiDB coordinates the necessary operations.

It may request data from multiple storage locations and combine the results.

## 5.3 Stateless architecture

TiDB Server is designed to be stateless with respect to persistent application data.

Stateless means the SQL server does not need to keep the primary copy of database records locally.

Why is this useful?

Suppose one TiDB Server instance becomes overloaded.

You can add more TiDB Server instances and distribute client connections.

```text
            Load Balancer
                  |
        ---------------------
        |         |         |
        v         v         v
      TiDB 1    TiDB 2    TiDB 3
        |         |         |
        ---------------------
                  |
                  v
                TiKV
```

The storage data remains in the storage layer.

This makes compute scaling independent of storage scaling.

## 5.4 Is every TiDB Server identical?

They serve the same general SQL role, although their configuration, resources, and operational state may differ.

A load balancer or TiProxy can distribute incoming connections across suitable instances.

---

# 🗄️ 6. TiKV — Distributed Transactional Storage

Now meet one of TiDB's most important components.

## 6.1 What is TiKV?

TiKV is a distributed transactional key-value storage engine.

It stores the actual transactional data used by TiDB.

Let's understand the name.

### Key-value storage

A key-value store stores information as pairs.

```text
Key                  Value

student:101          Aman
student:102          Riya
student:103          Rahul
```

The key identifies a record.

The value contains the stored information.

TiKV is more advanced than this simple example: it supports ordered keys, transactions, MVCC, and distributed storage.

### Transactional storage

Transactional storage means the engine supports operations that must obey transaction correctness rules.

For example:

```text
Decrease Account A
Increase Account B
```

Both operations can participate in one transaction.

## 6.2 Why TiKV exists

TiDB separates SQL computation from persistent storage.

TiDB Server understands SQL.

TiKV manages distributed key-value data.

This separation allows each layer to scale independently.

## 6.3 How TiKV distributes data

TiKV divides its key space into smaller ranges called Regions.

For example:

```text
Entire Key Space
       |
       v
---------------------------------
|       |       |       |       |
R1      R2      R3      R4      R5
```

Each Region represents a continuous interval of keys.

Different Regions can be stored across different TiKV nodes.

## 6.4 TiKV and RocksDB

In the classic TiKV architecture, RocksDB is used as the underlying storage engine.

RocksDB is an embedded key-value storage library optimized for persistent storage workloads.

It provides mechanisms for storing and retrieving ordered key-value data efficiently.

Important concepts include:

**LSM tree:** A storage structure that organizes writes through memory tables and sorted files.

**MemTable:** An in-memory structure that temporarily holds new writes.

**SSTable:** A Sorted String Table, a file containing sorted key-value entries.

**Compaction:** A background process that merges and reorganizes storage files to control read and storage costs.

Conceptual write flow:

```text
Application Write
       |
       v
     TiKV
       |
       v
    MemTable
       |
       v
   WAL / Logs
       |
       v
   SSTables
       |
       v
Persistent Storage
```

This is a simplified view of the storage engine.

The actual write path includes transaction and Raft-related steps.

## 6.5 Why use a key-value engine?

A distributed SQL database needs an efficient way to store data and retrieve it by key.

A key-value engine provides the lower-level storage abstraction.

The SQL layer can then map tables, rows, and indexes into keys and values.

---

# 🧭 7. PD — Placement Driver

## 7.1 What is PD?

PD stands for Placement Driver.

It is the cluster coordination and metadata management component.

Think of PD as the manager of the distributed storage infrastructure.

It does not execute ordinary SQL queries like TiDB Server.

It coordinates the cluster.

## 7.2 Main responsibilities

PD manages:

1. Cluster metadata.
2. TiKV node information.
3. Region metadata.
4. Replica placement.
5. Scheduling decisions.
6. Timestamp allocation.

Let's understand each.

### Cluster metadata

Metadata is information describing the database system itself.

Examples:

- Which TiKV nodes exist?
- Which Regions exist?
- Which replicas belong to which Regions?
- Where are those replicas located?

PD maintains information needed to coordinate the cluster.

### Region placement

PD helps decide where replicas should be placed.

Example:

```text
Region 1 replicas:

Replica A -> TiKV Node 1
Replica B -> TiKV Node 2
Replica C -> TiKV Node 3
```

The goal is to maintain the required distribution and balance.

### Scheduling

Scheduling means deciding where data replicas or workload should be placed or moved.

Example:

```text
Node 1: Heavy load

Node 2: Medium load

Node 3: Light load
```

PD can coordinate scheduling decisions to improve cluster balance.

### Timestamp allocation

Distributed transactions need timestamps for ordering and consistency.

PD provides timestamp allocation through the Timestamp Oracle (TSO) service.

We will understand this in the MVCC section.

## 7.3 Why multiple PD nodes?

PD itself must be highly available.

A production PD deployment commonly uses an odd number of members, with three members being a standard starting topology.

PD uses a consensus mechanism to maintain its own state.

This is separate from the Raft groups used by TiKV Regions.

Do not confuse PD's coordination consensus with the data replication groups inside TiKV.

---

# 📊 8. TiFlash — Analytical Storage

TiFlash is the component that makes TiDB especially interesting for HTAP workloads.

## 8.1 Why not use TiKV for everything?

TiKV is row-oriented transactional storage.

This is useful for operations such as:

```sql
SELECT *
FROM orders
WHERE order_id = 1001;
```

But analytical queries often need to read a few columns across millions of rows.

Example:

```sql
SELECT
    product_id,
    SUM(quantity)
FROM order_items
GROUP BY product_id;
```

A row-oriented storage layout may need to read more data than necessary.

This is where columnar storage helps.

## 8.2 Row storage

Imagine this table:

| ID | Name | Age | City |
|---|---|---:|---|
| 1 | Aman | 20 | Varanasi |
| 2 | Riya | 21 | Delhi |
| 3 | Rahul | 19 | Jaipur |

A row-oriented representation stores records together.

Conceptually:

```text
Row 1: 1, Aman, 20, Varanasi
Row 2: 2, Riya, 21, Delhi
Row 3: 3, Rahul, 19, Jaipur
```

This is useful when retrieving complete records.

## 8.3 Columnar storage

Columnar storage organizes data by column.

```text
ID:
1, 2, 3

Name:
Aman, Riya, Rahul

Age:
20, 21, 19

City:
Varanasi, Delhi, Jaipur
```

Now imagine calculating the average age.

The database mainly needs the Age column.

It does not need to read Name or City.

This can reduce unnecessary data processing.

## 8.4 What is TiFlash?

TiFlash is a columnar analytical storage engine that maintains replicas of data from TiKV.

It is designed to accelerate analytical queries.

```text
                TiDB Server
                     |
            -------------------
            |                 |
            v                 v
           TiKV             TiFlash
        Row Storage      Column Storage
            |                 ^
            |                 |
            +-----------------+
             Data Replication
```

TiFlash receives data through asynchronous replication using the Raft Learner mechanism.

A learner replica receives replicated data without participating as a voting member in the same way as the regular Raft voters.

This helps maintain analytical replicas without making them ordinary voting replicas in the transactional Raft group.

## 8.5 Is TiFlash always enabled?

No.

TiFlash replicas are not automatically created for every table simply because TiFlash is installed.

You configure the required analytical replicas.

Example:

```sql
ALTER TABLE orders
SET TIFLASH REPLICA 1;
```

This requests one TiFlash replica for the table.

Check the syntax and availability against your deployed TiDB release.

## 8.6 How does TiDB choose TiFlash?

TiDB can use analytical replicas for eligible queries when the optimizer determines that TiFlash is appropriate.

It does not mean every query automatically runs on TiFlash.

A point lookup may be better served by TiKV.

A large analytical aggregation may benefit from TiFlash.

## 8.7 Consistency in TiFlash

Because TiFlash replication is asynchronous, it can temporarily lag behind TiKV.

TiDB uses replication progress and consistency checks to determine whether a TiFlash read can satisfy the required consistency guarantees.

Do not assume every TiFlash read always reflects the newest write instantaneously.

---

# 🚦 9. TiProxy — Connection Management

## 9.1 What is TiProxy?

TiProxy is a proxy layer designed for managing client connections to TiDB Server instances.

A proxy is an intermediary between clients and backend servers.

Instead of connecting directly to a particular TiDB instance, clients connect through the proxy.

```text
             Application
                  |
                  v
               TiProxy
                  |
          -----------------
          |       |       |
          v       v       v
        TiDB 1  TiDB 2  TiDB 3
```

## 9.2 Why use a proxy?

It can help with:

- Connection management.
- Traffic routing.
- Backend instance maintenance.
- Connection stability during certain operations.
- Load distribution.

## 9.3 Connection vs query

A connection is a communication session between an application and the database.

A query is an individual SQL operation sent through that connection.

One connection may execute many queries.

This distinction matters because connection management and query execution are different problems.

---

# 🧱 10. How TiDB Stores Data

Now let's understand how a relational table becomes distributed key-value data.

## 10.1 SQL table representation

Suppose we create:

```sql
CREATE TABLE students (
    id BIGINT PRIMARY KEY,
    name VARCHAR(100),
    age INT
);
```

We interact with the table using SQL.

But TiKV stores key-value data, not a traditional SQL table object.

TiDB maps relational data into an internal key format.

## 10.2 Table IDs

TiDB assigns internal identifiers to databases, tables, and indexes.

These identifiers help construct keys that represent SQL records.

The internal encoding is more complex than the following teaching example.

Conceptually:

```text
Table ID
   |
   v
Row ID
   |
   v
Encoded Record Key
   |
   v
Encoded Record Value
```

## 10.3 Row keys

A row key identifies a row.

For example:

```text
Table: students

Row ID: 101

Conceptual key:
table:students:row:101
```

The actual key encoding is internal and should not be assumed to use this literal text.

## 10.4 Index keys

Indexes also need storage.

Suppose:

```sql
CREATE INDEX idx_student_name
ON students(name);
```

TiDB maintains index data so the database can find matching records efficiently.

Conceptually:

```text
Index Key:
name = Aman

Index Value:
row identifier = 101
```

## 10.5 Why is this important?

Because table rows and indexes become distributed keys.

Those keys are assigned to Regions.

Regions are replicated and distributed across TiKV nodes.

This is the connection between SQL tables and distributed storage.

---

# 🗺️ 11. Regions, Raft, and Replication

This section is essential for understanding TiKV.

## 11.1 What is a Region?

A Region is a continuous key range in TiKV.

For example:

```text
Key Space
-----------------------------------
|       |       |       |         |
R1      R2      R3      R4        R5
```

Each Region stores a particular interval of keys.

The start boundary is included and the end boundary is excluded.

Conceptually:

```text
Region A = [Key 0, Key 100)

Region B = [Key 100, Key 200)
```

The value 100 belongs to Region B, not Region A.

## 11.2 Why divide data into Regions?

Imagine storing all records on one storage node.

That node would eventually become a bottleneck.

Regions allow the key space to be distributed across several TiKV nodes.

```text
                TiKV Cluster
                     |
          -----------------------
          |          |          |
          v          v          v
        Node 1     Node 2     Node 3
          |          |          |
          v          v          v
         R1,R2      R3,R4      R5,R6
```

## 11.3 Region splitting

As a Region grows or becomes too busy, TiKV can split it into smaller Regions.

Example:

```text
Before:

Region A
[Key 0 ---------------- Key 1000)

After:

Region A1
[Key 0 ------ Key 500)

Region A2
[Key 500 ---- Key 1000)
```

This helps distribute data and workload.

## 11.4 What is Raft?

Raft is a consensus algorithm.

Consensus means multiple replicas agree on an ordered sequence of operations.

TiKV uses Raft to replicate Region data.

## 11.5 Raft group

Each Region has a corresponding Raft replication group.

A group contains replicas distributed across TiKV nodes.

For a common three-replica configuration:

```text
             Region A
                 |
          ----------------
          |       |      |
          v       v      v
        Peer 1  Peer 2  Peer 3
        Node 1  Node 2  Node 3
```

## 11.6 Raft leader

The leader coordinates log replication for its Raft group.

Followers replicate the leader's log.

A Raft log is an ordered record of proposed operations.

Once the required quorum acknowledges an entry, it can be committed according to the Raft protocol.

## 11.7 Quorum

A quorum is a majority of voting replicas.

For three voting replicas:

```text
Quorum = 2
```

For five voting replicas:

```text
Quorum = 3
```

If one replica in a three-replica group fails, the remaining two may still form a quorum.

If only one remains, the group cannot commit new entries.

## 11.8 Why replication matters

Replication provides resilience against certain node failures.

If one node becomes unavailable, other replicas may continue serving operations.

However, replica placement matters.

Three replicas located in the same physical failure domain do not provide the same protection as replicas distributed across independent failure domains.

## 11.9 PD and Region scheduling

TiKV reports Region and replica information.

PD uses this information to make scheduling decisions.

For example:

```text
Node A: 100 Regions
Node B: 100 Regions
Node C: 300 Regions
```

PD may schedule Region movement to improve balance, subject to placement constraints and cluster conditions.

---

# 💳 12. Transactions and ACID

Now let's talk about something every serious application needs.

Transactions.

## 12.1 What is a transaction?

A transaction is a logical group of database operations treated as one unit.

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;

COMMIT;
```

This transfers ₹1,000 from one account to another.

The transaction should not leave the system with only one successful update.

## 12.2 Atomicity

Atomicity means all operations in a transaction succeed together or the transaction is rolled back.

Imagine:

```text
Debit Account A: SUCCESS

Credit Account B: FAILURE
```

The transaction must not leave the debit committed alone.

## 12.3 Consistency

Consistency means a transaction preserves the rules and constraints that define valid database states.

For example:

```text
Account balance must not be negative.
```

A transaction should not leave a valid database state in violation of that rule.

## 12.4 Isolation

Isolation describes how concurrent transactions interact.

Two users may attempt to update the same data simultaneously.

The database must provide defined behavior that prevents unacceptable interference.

TiDB supports multiple transaction modes and isolation semantics.

## 12.5 Durability

Durability means committed changes are protected against supported failures.

TiKV replication and durable storage mechanisms contribute to this protection.

## 12.6 Transaction modes

TiDB supports:

- Pessimistic transactions.
- Optimistic transactions.

Let's understand the difference.

### Optimistic transactions

Optimistic transactions assume conflicts are relatively uncommon.

They proceed without acquiring all necessary locks in advance and detect conflicts during commit processing.

Imagine two people editing the same document.

Both work independently.

When saving, the system checks whether their changes conflict.

If they do, one transaction may need to retry or fail.

### Pessimistic transactions

Pessimistic transactions acquire locks before modifying data.

A lock is a mechanism that coordinates concurrent access to a resource.

Imagine two people editing the same document.

The first person locks the document.

The second person must wait before making conflicting changes.

### Comparison

| Property | Optimistic | Pessimistic |
|---|---|---|
| Conflict detection | During commit | Through locking |
| Best suited for | Lower conflict rates | Higher conflict rates |
| Locking | Less locking during initial execution | Acquires locks before conflicting changes |
| Conflict cost | May require rollback/retry | May involve waiting |
| Main concern | Commit conflicts | Lock waits and deadlocks |

TiDB uses pessimistic transaction mode by default for newly created clusters from v3.0.8 onward.

Existing clusters upgraded from older versions may retain their previous configuration.

---

# 🕰️ 13. MVCC and Timestamp Oracle

This is a core distributed database concept.

Let's make it simple.

## 13.1 What is MVCC?

MVCC stands for Multi-Version Concurrency Control.

It means the database can maintain multiple versions of a record.

Instead of immediately destroying the old value when a row changes, the database maintains versions associated with timestamps.

Example:

```text
Account A

Version 1:
Balance = ₹5,000
Timestamp = 100

Version 2:
Balance = ₹4,000
Timestamp = 120

Version 3:
Balance = ₹3,500
Timestamp = 150
```

Different transactions may read different versions depending on their snapshot timestamps.

## 13.2 Why maintain multiple versions?

Suppose:

Transaction A starts reading a dataset.

Transaction B updates a row.

If Transaction A's read view suddenly changed halfway through execution, the result could become inconsistent.

MVCC allows a transaction to read a consistent snapshot according to its isolation semantics.

## 13.3 What is a timestamp?

A timestamp represents a logical point in transaction ordering.

TiDB uses timestamps to coordinate transaction versions.

## 13.4 TSO — Timestamp Oracle

TSO stands for Timestamp Oracle.

It allocates timestamps used by TiDB's distributed transaction system.

PD provides the timestamp allocation service.

Conceptually:

```text
Transaction begins
       |
       v
Requests timestamp
       |
       v
PD / TSO allocates timestamp
       |
       v
Transaction uses timestamp
```

A timestamp must be ordered appropriately so transactions can reason about versions and snapshots.

## 13.5 Snapshot

A snapshot is a consistent view of data at a particular logical timestamp.

Example:

```text
Transaction A starts at timestamp 100.

Transaction B updates data at timestamp 120.

Transaction A reads its snapshot at 100.
```

Transaction A can continue reading the version visible to its snapshot rather than automatically seeing every later update.

## 13.6 MVCC benefits

- Supports consistent reads.
- Helps coordinate concurrent transactions.
- Allows readers and writers to work with different versions.
- Provides the foundation for snapshot-based isolation.

## 13.7 Old versions and garbage collection

Old versions cannot remain forever.

They consume storage.

TiDB uses garbage collection (GC) to clean up versions that are no longer required under the configured safe-point rules.

A safe point is a timestamp boundary used to determine which historical versions must remain available.

Do not confuse GC with ordinary SQL `DELETE`.

A SQL delete changes the logical data.

MVCC garbage collection reclaims obsolete internal versions when they are safe to remove.

---

# 🔐 14. Two-Phase Commit (2PC)

Now we reach one of the most important transaction mechanisms.

## 14.1 Why do distributed transactions need coordination?

Imagine a transaction modifies data in two different Regions.

```text
Transaction
    |
    +------> Region A
    |
    +------> Region B
```

Both Regions must participate.

What if Region A succeeds but Region B fails?

The system must coordinate the transaction so that it does not partially commit.

TiDB uses a two-phase commit protocol with optimizations.

## 14.2 What is Two-Phase Commit?

Two-Phase Commit (2PC) is a protocol used to coordinate a transaction across multiple participants.

It contains two main phases:

1. Prepare.
2. Commit.

## 14.3 Phase 1 — Prepare

The transaction coordinator asks participating storage nodes to prepare the transaction.

Each participant checks whether it can commit and records the required transaction state.

Conceptually:

```text
             Coordinator
              /       \
             v         v
         Region A   Region B
             |         |
             v         v
          Prepare    Prepare
             |         |
             v         v
           Ready     Ready
```

## 14.4 Phase 2 — Commit

If the required participants successfully prepare, the coordinator proceeds with commit.

```text
             Coordinator
              /       \
             v         v
         Region A   Region B
             |         |
             v         v
           Commit    Commit
```

If the transaction cannot safely commit, the protocol uses rollback or recovery mechanisms.

## 14.5 Primary key and secondary keys in transaction commit

TiDB's transaction implementation uses a primary-key-based transaction record strategy.

The primary key is used as an important reference point for transaction state.

Secondary keys are associated with the transaction's write set.

This is part of TiDB's transaction protocol implementation.

## 14.6 What is a lock?

A lock records that a transaction has claimed or is modifying particular data.

Locks help coordinate concurrent transactions.

For example:

```text
Transaction A:
Locks Account A.

Transaction B:
Attempts to modify Account A.

Transaction B:
Must wait or resolve the conflict.
```

## 14.7 What happens when a transaction fails?

Distributed transactions require recovery logic.

If a coordinator fails during a transaction, participants must be able to determine the transaction's final state through the protocol's recovery mechanisms.

This is one reason distributed transaction protocols are more complicated than a simple local SQL update.

## 14.8 Important trade-off

Distributed transactions provide powerful correctness guarantees, but they involve coordination and network communication.

A transaction touching many Regions may be more expensive than a transaction touching a small local set of keys.

Therefore:

- Keep transactions appropriately scoped.
- Avoid unnecessary cross-Region operations.
- Use suitable data modeling.
- Avoid holding transactions open during slow external calls.

---

# 🔎 15. SQL Execution and Query Optimization

Let's understand what happens between typing SQL and receiving results.

## 15.1 SQL execution pipeline

```text
SQL Statement
     |
     v
Parsing
     |
     v
Semantic Analysis
     |
     v
Logical Optimization
     |
     v
Physical Planning
     |
     v
Distributed Execution
     |
     v
Result Assembly
     |
     v
Client Response
```

## 15.2 Logical plan

A logical plan describes what the query needs to do without committing to every low-level execution detail.

Example:

```sql
SELECT name
FROM students
WHERE marks > 80;
```

Logical operations:

1. Read students.
2. Filter rows with marks above 80.
3. Return name.

## 15.3 Physical plan

A physical plan describes how the database will execute those operations.

Possible choices include:

- Table scan.
- Index lookup.
- Hash join.
- Index join.
- Aggregation.
- Sort.

The exact plan depends on query shape, statistics, indexes, and optimizer decisions.

## 15.4 Cost-based optimization

The optimizer estimates the cost of possible plans.

Cost estimates may consider:

- Number of rows.
- Available indexes.
- Selectivity.
- Data distribution.
- CPU cost.
- I/O cost.
- Network cost.

It chooses a plan expected to perform well.

## 15.5 What is selectivity?

Selectivity describes how strongly a filter reduces the number of matching rows.

Example:

```text
Table rows = 1,000,000

Query A returns 500,000 rows.

Query B returns 10 rows.
```

Query B has much higher filtering selectivity.

This can influence whether an index is useful.

## 15.6 EXPLAIN

Use `EXPLAIN` to inspect a query plan.

```sql
EXPLAIN
SELECT *
FROM students
WHERE id = 101;
```

It helps you understand how TiDB intends to execute the query.

## 15.7 EXPLAIN ANALYZE

`EXPLAIN ANALYZE` executes the query and reports execution information.

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE id = 101;
```

This helps compare optimizer estimates with actual execution behavior.

Be careful with expensive statements in production because the query is actually executed.

## 15.8 Statistics

Statistics describe characteristics of table data.

Examples:

- Row counts.
- Value distributions.
- Histograms.
- Column characteristics.

The optimizer uses statistics to estimate query costs.

Stale or inaccurate statistics can lead to poor plan choices.

## 15.9 Common query problems

### Full table scan

A full table scan reads the table's rows to find matching records.

It may be acceptable for small tables.

It can be expensive for large tables.

### Missing index

If a query frequently filters by a column without a suitable index, the database may need to examine many rows.

### Expensive joins

A join combines related records from multiple tables.

Joining large datasets without suitable indexes or a good plan can be expensive.

### Large OFFSET

Deep pagination with large offsets can require unnecessary scanning.

Keyset pagination may be more appropriate for some workloads.

### N+1 queries

This occurs when an application performs one query to fetch a collection and then one additional query per item.

It creates unnecessary round trips.

---

# 📇 16. Indexes and Data Access

## 16.1 What is an index?

An index is a data structure that helps the database locate records without scanning the entire table.

Imagine a textbook.

Without an index, finding a topic may require checking every page.

With an index, you can locate the relevant page quickly.

## 16.2 Primary key

A primary key uniquely identifies each row.

Example:

```sql
CREATE TABLE students (
    id BIGINT PRIMARY KEY,
    name VARCHAR(100),
    age INT
);
```

Here, `id` identifies each student.

## 16.3 Secondary index

A secondary index is an additional index created on one or more columns.

Example:

```sql
CREATE INDEX idx_student_name
ON students(name);
```

Now queries filtering by `name` may be able to use the index.

## 16.4 Composite index

A composite index contains multiple columns.

Example:

```sql
CREATE INDEX idx_city_age
ON students(city, age);
```

The order matters.

An index beginning with `city` is especially useful for queries that filter using the leading column or an appropriate leading-column prefix.

Do not assume that reversing the column order produces the same access pattern.

## 16.5 Index trade-offs

Indexes improve certain reads but require:

- Additional storage.
- Maintenance during writes.
- Background work during creation.
- More complicated schema management.

Adding every possible index is not good engineering.

Create indexes based on real query patterns.

## 16.6 Unique index

A unique index prevents duplicate indexed values according to the database's uniqueness rules.

Example:

```sql
CREATE UNIQUE INDEX idx_unique_email
ON customers(email);
```

This is useful when email addresses must be unique.

## 16.7 Index investigation

Use:

```sql
SHOW INDEXES FROM students;
```

And:

```sql
EXPLAIN
SELECT *
FROM students
WHERE name = 'Aman';
```

Then investigate whether the optimizer uses an appropriate index.

---

# 📊 17. HTAP — Transactional and Analytical Processing

HTAP is one of TiDB's defining capabilities.

## 17.1 OLTP

OLTP means Online Transaction Processing.

It focuses on short, frequent, business-oriented transactions.

Examples:

- Creating an order.
- Updating inventory.
- Transferring money.
- Registering a customer.
- Updating attendance.

Typical characteristics:

- Many small operations.
- Frequent inserts and updates.
- Point lookups.
- Strong transaction correctness requirements.

## 17.2 OLAP

OLAP means Online Analytical Processing.

It focuses on analyzing larger datasets.

Examples:

- Monthly revenue.
- Product sales trends.
- Customer segmentation.
- Business reporting.
- Aggregations across millions of rows.

Typical characteristics:

- Large scans.
- Aggregations.
- Joins across large datasets.
- Reporting workloads.

## 17.3 Why combine them?

Traditionally, businesses may use:

```text
OLTP Database
      |
      v
Data Pipeline
      |
      v
Analytics Database
```

The data pipeline moves information from the transactional database to the analytical system.

This can introduce synchronization delay and operational complexity.

## 17.4 TiDB's HTAP approach

TiDB uses:

- TiKV for row-oriented transactional storage.
- TiFlash for columnar analytical storage.

```text
             APPLICATIONS
                   |
                   v
               TiDB Server
                   |
           -------------------
           |                 |
           v                 v
          TiKV             TiFlash
       Row Storage      Column Storage
           |                 ^
           |                 |
           +-----------------+
            Asynchronous
             Replication
```

## 17.5 Example

An online shopping platform receives orders continuously.

The order service executes:

```sql
INSERT INTO orders(order_id, amount)
VALUES (1001, 1500);
```

At the same time, the management team runs:

```sql
SELECT
    DATE(created_at),
    SUM(amount)
FROM orders
GROUP BY DATE(created_at);
```

The first query is transactional.

The second is analytical.

TiDB can use its HTAP architecture to serve these different query patterns.

## 17.6 Does HTAP mean zero impact?

No.

TiFlash reduces the need for analytical queries to use the transactional row store, but the system still consumes CPU, memory, network, and storage resources.

It also introduces replication and scheduling considerations.

HTAP is not unlimited free performance.

## 17.7 When should you use TiFlash?

Consider TiFlash for:

- Large aggregations.
- Analytical joins.
- Reporting.
- Scans over large datasets.
- Workloads that benefit from columnar processing.

Do not assume it is best for every query.

---

# 🐬 18. TiDB SQL and MySQL Compatibility

## 18.1 Why MySQL compatibility matters

Many applications already use MySQL.

TiDB's MySQL protocol compatibility allows many existing applications to connect using their existing client drivers.

This can reduce migration effort.

## 18.2 Basic SQL example

```sql
CREATE DATABASE university;

USE university;

CREATE TABLE students (
    id BIGINT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT,
    marks DECIMAL(5,2)
);
```

Insert records:

```sql
INSERT INTO students
(id, name, age, marks)
VALUES
(1, 'Aman', 20, 88.50),
(2, 'Riya', 21, 91.00);
```

Read records:

```sql
SELECT *
FROM students;
```

Filter records:

```sql
SELECT *
FROM students
WHERE marks > 90;
```

Update:

```sql
UPDATE students
SET marks = 95
WHERE id = 1;
```

Delete:

```sql
DELETE FROM students
WHERE id = 2;
```

## 18.3 Compatibility is not complete identity

TiDB supports much of MySQL syntax, but some features and behaviors differ.

For example, TiDB does not provide full compatibility with every MySQL feature such as:

- Triggers.
- Stored procedures.
- User-defined functions.

Other differences can involve:

- SQL modes.
- Collations.
- DDL behavior.
- Transaction behavior.
- System variables.
- Data types.
- Optimizer behavior.

Before migrating a MySQL application, inspect the official compatibility documentation and test the application.

## 18.4 MySQL drivers

Applications can use compatible MySQL drivers.

Examples include:

- MySQL Connector/Python.
- PyMySQL.
- MySQL Connector/J.
- Go MySQL driver.

The exact driver and version should be tested against the TiDB version being used.

---

# 🧬 19. Schema Design and Data Modeling

Good database architecture begins with good data modeling.

## 19.1 What is a schema?

A schema describes the structure of database objects.

It includes:

- Tables.
- Columns.
- Data types.
- Constraints.
- Indexes.
- Relationships.

## 19.2 Normalization

Normalization organizes relational data to reduce unnecessary duplication and update anomalies.

Example of poor design:

| Order ID | Customer | Customer Email | Product |
|---|---|---|---|
| 1 | Aman | a@example.com | Laptop |
| 2 | Aman | a@example.com | Mouse |

Customer details are repeated.

A normalized design separates customers and orders.

### Customers

| Customer ID | Name | Email |
|---|---|---|
| 101 | Aman | a@example.com |

### Orders

| Order ID | Customer ID | Product |
|---|---|---|
| 1 | 101 | Laptop |
| 2 | 101 | Mouse |

Now customer information is stored once.

## 19.3 Denormalization

Denormalization intentionally duplicates or precomputes data to improve particular read patterns.

It may help performance but introduces consistency and maintenance responsibilities.

## 19.4 Primary and foreign keys

A primary key uniquely identifies a row.

A foreign key establishes a relationship with a referenced key.

Example:

```sql
CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    customer_id BIGINT,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
```

A foreign key helps enforce referential integrity.

Referential integrity means relationships between records remain valid according to defined constraints.

## 19.5 Choosing data types

Choose types according to the meaning of the information.

| Data | Possible SQL type |
|---|---|
| Identifier | BIGINT |
| Person's name | VARCHAR |
| Age | INT |
| Money | DECIMAL |
| Date | DATE |
| Event timestamp | DATETIME / TIMESTAMP |
| Boolean-like value | BOOLEAN |

For money, use an appropriate exact decimal representation rather than relying on floating-point approximations.

## 19.6 Distributed schema design considerations

In a distributed database, schema design should also consider:

- Key distribution.
- Write hotspots.
- Index maintenance.
- Transaction boundaries.
- Access locality.
- Data growth.
- Query patterns.

A schema that performs well on a small local database may need adjustment when deployed across a large distributed cluster.

---

# 🧩 20. Partitioning and Distributed Data Management

## 20.1 What is partitioning?

Partitioning divides a table into smaller logical or physical sections according to a partitioning strategy.

It can help manage large datasets and improve certain query patterns.

## 20.2 Range partitioning

Range partitioning divides data according to ranges of values.

Example:

```text
Orders Table

Partition 1: January
Partition 2: February
Partition 3: March
```

This is useful for time-oriented data.

## 20.3 List partitioning

List partitioning assigns rows to partitions according to specific values.

Example:

```text
Partition A: Region = North

Partition B: Region = South

Partition C: Region = East
```

## 20.4 Hash partitioning

Hash partitioning uses a hash function to distribute values across partitions.

A hash function converts an input into a derived value used for distribution.

This can help distribute data when the chosen key has a suitable distribution.

## 20.5 Partition pruning

Partition pruning means the optimizer can exclude partitions that cannot contain the requested rows.

Example:

```sql
SELECT *
FROM orders
WHERE order_date >= '2026-01-01'
  AND order_date < '2026-02-01';
```

If the table is partitioned by date, the database may avoid reading unrelated partitions.

## 20.6 Partitioning vs Regions

These are different concepts.

| Partition | Region |
|---|---|
| SQL-level table organization | TiKV key-range storage unit |
| Defined by table partitioning rules | Managed by distributed storage |
| Helps organize/query table data | Helps distribute and replicate key ranges |

A table partition can span multiple TiKV Regions.

Do not assume one partition always equals one Region.

---

# 🔄 21. TiCDC and Change Data Capture

## 21.1 What is CDC?

CDC stands for Change Data Capture.

It captures database changes and delivers them to downstream systems.

Example:

```text
Application
    |
    v
TiDB
    |
    v
  TiCDC
    |
    +------> Kafka
    |
    +------> Downstream Database
    |
    +------> Analytics System
```

## 21.2 What is TiCDC?

TiCDC is TiDB's change data capture component.

It can capture changes from TiDB and replicate them to supported downstream systems.

## 21.3 Why do businesses need CDC?

Imagine an e-commerce system.

When an order is created, other systems may need to know about it.

- Search index.
- Analytics pipeline.
- Notification service.
- Data warehouse.

CDC provides a mechanism to propagate changes without requiring every application request to synchronously update every downstream system.

## 21.4 Eventual consistency

Downstream systems may receive changes after a delay.

This is called eventual consistency.

The primary database can contain the latest committed record while the search index is still processing the corresponding event.

## 21.5 CDC failure handling

A reliable CDC pipeline needs to consider:

- Replication lag.
- Consumer failures.
- Duplicate processing.
- Ordering requirements.
- Checkpoint progress.
- Downstream capacity.
- Recovery procedures.

## 21.6 TiCDC vs TiFlash

Do not confuse them.

| TiCDC | TiFlash |
|---|---|
| Captures and delivers changes to downstream systems | Provides columnar analytical replicas |
| Data integration component | Analytical storage component |
| Used for pipelines and synchronization | Used for analytical queries |
| External consumers receive events | TiDB can execute eligible analytical queries on it |

---

# 💾 22. Backup, Restore, and Data Migration

## 22.1 Backup

A backup is a recoverable copy of database data stored separately from the active database infrastructure.

It protects against:

- Accidental deletion.
- Corruption.
- Infrastructure loss.
- Certain security incidents.

## 22.2 Restore

Restore is the process of recovering database data from a backup.

A backup is not useful until you have verified that it can be restored.

## 22.3 TiDB Backup & Restore

TiDB provides Backup & Restore (BR) tooling for supported backup and recovery operations.

It supports workflows involving cluster data and supported storage destinations.

Actual capabilities depend on version, deployment type, and backup method.

## 22.4 Full backup

A full backup captures the relevant data at a recovery point.

## 22.5 Incremental backup

An incremental backup captures changes since an earlier backup.

It can reduce repeated backup work.

## 22.6 Point-in-time recovery

Point-in-time recovery means recovering data to a particular historical time, subject to the available backup and log history.

## 22.7 Migration tools

The TiDB ecosystem includes tools for moving and synchronizing data.

Important tools include:

### TiDB Data Migration (DM)

DM is used for migrating data from supported MySQL-compatible upstream databases to TiDB.

It supports migration workflows and synchronization.

### TiDB Lightning

TiDB Lightning is designed for importing large datasets into TiDB efficiently.

It is useful for initial data loading.

### TiDB Data Migration and TiCDC are different

DM is primarily associated with upstream migration and synchronization into TiDB.

TiCDC captures changes from TiDB and sends them downstream.

### Why does migration need planning?

A database migration involves more than copying rows.

You must consider:

- Schema compatibility.
- Data types.
- Indexes.
- Constraints.
- SQL differences.
- Data validation.
- Application cutover.
- Replication lag.
- Rollback or recovery.

---

# 📈 23. Scaling and High Availability

## 23.1 Scaling TiDB Server

If SQL processing capacity is insufficient, additional TiDB Server instances can increase compute capacity.

```text
Before:

TiDB 1

After:

TiDB 1
TiDB 2
TiDB 3
```

## 23.2 Scaling TiKV

If transactional storage capacity or workload demands increase, additional TiKV capacity can be introduced.

PD coordinates Region and replica scheduling.

Adding a node does not instantly distribute every existing Region equally.

Rebalancing requires time and resources.

## 23.3 Scaling TiFlash

Additional TiFlash capacity can support analytical workload growth.

The required replicas and data placement must be configured appropriately.

## 23.4 Vertical vs horizontal scaling

**Vertical scaling:** Increase the resources of an existing machine.

**Horizontal scaling:** Add more machines.

TiDB supports horizontal scaling across its major layers.

## 23.5 High availability

TiDB's availability depends on the health and redundancy of its components.

Consider:

- TiDB Server instances.
- PD quorum.
- TiKV Region quorum.
- Network connectivity.
- Replica placement.
- Storage health.

A failure in one component does not necessarily have the same impact as a failure in another.

## 23.6 Failure example

Suppose one TiKV node fails.

```text
Region A:

Replica 1 -> Node 1 (FAILED)
Replica 2 -> Node 2
Replica 3 -> Node 3
```

If the remaining voting replicas form a quorum, supported operations can continue.

The cluster can then recover redundancy by scheduling replacement replicas as conditions permit.

---

# ☁️ 24. Deployment Models

TiDB can be deployed in several ways.

## 24.1 TiDB Self-Managed

Self-managed means you operate the infrastructure yourself.

You are responsible for:

- Deployment.
- Configuration.
- Monitoring.
- Upgrades.
- Backup.
- Security.
- Capacity planning.
- Recovery.

This is useful for learning how the system works internally.

## 24.2 TiDB Cloud

TiDB Cloud is PingCAP's managed database service.

A managed service reduces the amount of infrastructure administration performed directly by the customer.

However, users still need to understand:

- SQL design.
- Access control.
- Workload behavior.
- Data modeling.
- Cost.
- Application connectivity.

Managed does not mean responsibility disappears.

## 24.3 TiUP

TiUP is a package and cluster management tool for TiDB.

It can help deploy and manage components on physical or virtual machines.

Typical operations include:

- Deployment.
- Starting and stopping services.
- Scaling.
- Upgrading.
- Configuration management.
- Cluster inspection.

## 24.4 TiDB Operator

TiDB Operator manages TiDB clusters on Kubernetes.

It automates parts of deployment and lifecycle management.

Kubernetes is a container orchestration platform.

A container packages software and its dependencies.

A Kubernetes Operator uses application-specific logic to automate operational tasks.

## 24.5 Kubernetes architecture

```text
             Kubernetes Cluster
                     |
          -----------------------
          |          |          |
          v          v          v
        TiDB       TiKV         PD
        Pods       Pods         Pods
          |          |          |
          v          v          v
       Services   Persistent   Persistent
                  Volumes      Volumes
```

Persistent storage is especially important for TiKV and other stateful components.

Do not treat database containers as disposable stateless application containers.

---

# 📡 25. Monitoring and Performance Engineering

A database engineer must know whether the cluster is healthy.

## 25.1 Monitoring

Monitoring is the continuous observation of system behavior.

It helps answer:

- Is the cluster healthy?
- Are nodes overloaded?
- Are queries slow?
- Is storage growing?
- Are transactions failing?
- Is replication lag increasing?

## 25.2 Prometheus

Prometheus is an open-source monitoring and metrics collection system.

It can collect numerical metrics from applications and infrastructure.

## 25.3 Grafana

Grafana is a platform for visualizing metrics and building dashboards.

Example dashboard:

```text
CPU Usage
Memory Usage
Disk Usage
Query Latency
Transaction Rate
Region Distribution
Replication Status
```

## 25.4 TiDB Dashboard

TiDB provides a dashboard for inspecting cluster status and performance.

Depending on version and deployment, it can help investigate:

- SQL statements.
- Query execution.
- Cluster health.
- Region distribution.
- Hotspots.
- Performance issues.

## 25.5 Slow queries

A slow query is a query that takes longer than expected.

Possible causes:

- Missing indexes.
- Expensive joins.
- Large scans.
- Poor statistics.
- Data skew.
- Resource contention.
- Network overhead.

## 25.6 Hotspot

A hotspot is a part of the system receiving disproportionate traffic.

Example:

```text
Node A: 20% workload
Node B: 25% workload
Node C: 90% workload
```

This imbalance can reduce overall performance.

Possible causes include:

- Sequential keys.
- Concentrated write traffic.
- A popular key.
- Poor data distribution.

## 25.7 Latency percentiles

Average latency does not tell the complete story.

P50: 50th percentile.

P95: 95th percentile.

P99: 99th percentile.

Example:

```text
P50 = 10 ms
P95 = 80 ms
P99 = 500 ms
```

Most queries are fast, but a small proportion are much slower.

## 25.8 Performance investigation workflow

```text
Identify the slow operation
          |
          v
Inspect SQL
          |
          v
Inspect execution plan
          |
          v
Check indexes and statistics
          |
          v
Check hotspots and contention
          |
          v
Check CPU, memory, disk, network
          |
          v
Test an improvement
          |
          v
Measure again
```

---

# 🔐 26. Security Engineering

Security must be considered at every layer.

## 26.1 Authentication

Authentication verifies who is connecting.

Examples:

- Database username and password.
- Certificate-based authentication.

## 26.2 Authorization

Authorization determines what a user is allowed to do.

Example:

```text
Reporting User:
SELECT permission

Application User:
Required read/write permissions

Administrator:
Controlled administrative permissions
```

## 26.3 TLS

TLS protects communication between clients and the database.

It helps prevent unauthorized observation or modification of network traffic.

## 26.4 Encryption at rest

Encryption at rest protects stored data.

The exact implementation depends on deployment type and storage configuration.

## 26.5 Least privilege

Each application should receive only the permissions necessary for its responsibilities.

Do not give every application administrator-level access.

## 26.6 SQL injection

SQL injection occurs when untrusted input changes the structure or meaning of SQL.

Unsafe:

```python
query = (
    "SELECT * FROM users "
    "WHERE name = '" + user_input + "'"
)
```

Safer:

```python
cursor.execute(
    "SELECT * FROM users WHERE name = %s",
    (user_input,)
)
```

Use parameterized queries.

## 26.7 Secrets management

Do not hardcode database passwords in source code.

Use environment variables or an appropriate secrets manager.

Never commit production credentials to GitHub.

## 26.8 Backup security

Backups may contain sensitive data.

Protect them using:

- Restricted access.
- Encryption.
- Secure credentials.
- Retention policies.
- Restore testing.
- Appropriate storage protection.

---

# ⚖️ 27. TiDB vs MySQL vs CockroachDB

Now let's compare the technologies you've been learning.

| Feature | MySQL | TiDB | CockroachDB |
|---|---|---|---|
| Database model | Relational | Distributed relational | Distributed relational |
| SQL compatibility | Native MySQL | MySQL-compatible | PostgreSQL-compatible |
| Main architecture | Traditional client-server | Distributed SQL | Distributed SQL |
| Storage | MySQL storage engines | TiKV, with TiFlash for analytics | Distributed KV storage |
| Horizontal scaling | Requires additional architecture or solutions | Native distributed architecture | Native distributed architecture |
| Distributed transactions | Depends on configuration and architecture | Supported | Supported |
| HTAP | Not its primary built-in architecture | TiKV + TiFlash | Not its primary design focus |
| Consensus | Depends on deployment | Raft-based TiKV replication | Raft-based replication |
| SQL ecosystem | MySQL | MySQL-compatible ecosystem | PostgreSQL-compatible ecosystem |

## 27.1 TiDB vs MySQL

TiDB is designed for distributed SQL and horizontal scaling.

MySQL is a widely used relational database with a mature ecosystem.

TiDB's MySQL compatibility makes it attractive for certain migration scenarios.

But migration still requires compatibility testing.

## 27.2 TiDB vs CockroachDB

Both are distributed SQL databases.

However, they have different design priorities and implementation details.

TiDB:

- MySQL compatibility.
- TiKV transactional storage.
- TiFlash analytical storage.
- HTAP architecture.
- PD-based cluster coordination.

CockroachDB:

- PostgreSQL wire-protocol compatibility.
- Distributed SQL execution.
- Replicated ranges.
- Raft-based consensus.
- Multi-region database locality features.

Neither is universally better.

Choose based on workload, compatibility, architecture, operational requirements, and cost.

---

# 🏢 28. Industry Applications

TiDB can be useful in systems that need scalable transactions and analytical capabilities.

## 28.1 E-commerce

Possible workloads:

- Product catalog.
- Orders.
- Inventory.
- Customer records.
- Sales reporting.

## 28.2 Financial services

Possible workloads:

- Account records.
- Transaction processing.
- Ledger systems.
- Financial reporting.

Financial applications require particularly careful correctness, security, and compliance design.

## 28.3 SaaS platforms

Possible workloads:

- Tenant data.
- Subscription information.
- User activity.
- Reporting.
- Operational dashboards.

## 28.4 Gaming

Possible workloads:

- Player profiles.
- Game inventory.
- Leaderboards.
- Match history.
- Transaction records.

## 28.5 Logistics

Possible workloads:

- Shipment records.
- Delivery status.
- Warehouse inventory.
- Operational reporting.

## 28.6 AI applications

TiDB's newer ecosystem includes vector search capabilities in public preview for supported versions and deployment offerings.

A vector is a numerical representation of data.

For example, an embedding model can convert a text passage into a list of numbers.

Vector search finds records whose numerical representations are similar.

This can be useful for:

- Semantic search.
- Retrieval-augmented generation (RAG).
- AI memory.
- Similarity search.

**Important:** Vector capabilities and availability are version- and deployment-dependent. Verify their maturity and support status before designing a production system around them.

---

# 🧪 29. Practical SQL Workshop

Let's build a small university database.

## 29.1 Create database

```sql
CREATE DATABASE university;

USE university;
```

A database is a logical container for database objects.

## 29.2 Create students

```sql
CREATE TABLE students (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    city VARCHAR(100),
    marks DECIMAL(5,2)
);
```

Explanation:

- `BIGINT`: Large integer.
- `PRIMARY KEY`: Unique row identifier.
- `AUTO_INCREMENT`: Automatically generated increasing identifier.
- `VARCHAR(100)`: Variable-length text.
- `NOT NULL`: A value is required.
- `DECIMAL(5,2)`: Exact decimal with five total digits and two decimal places.

## 29.3 Insert data

```sql
INSERT INTO students
(name, age, city, marks)
VALUES
('Aman', 20, 'Varanasi', 88.50),
('Riya', 21, 'Delhi', 91.00),
('Rahul', 19, 'Jaipur', 76.50);
```

## 29.4 Retrieve data

```sql
SELECT *
FROM students;
```

## 29.5 Filtering

```sql
SELECT *
FROM students
WHERE marks > 80;
```

## 29.6 Sorting

```sql
SELECT *
FROM students
ORDER BY marks DESC;
```

`DESC` means descending order.

## 29.7 Aggregation

```sql
SELECT AVG(marks)
FROM students;
```

`AVG()` calculates the average value.

## 29.8 Grouping

```sql
SELECT
    city,
    COUNT(*) AS total_students
FROM students
GROUP BY city;
```

`GROUP BY` groups records that share a value.

`COUNT(*)` counts rows.

## 29.9 Create an index

```sql
CREATE INDEX idx_students_city
ON students(city);
```

## 29.10 Inspect query plan

```sql
EXPLAIN
SELECT *
FROM students
WHERE city = 'Varanasi';
```

## 29.11 Transaction example

```sql
BEGIN;

UPDATE students
SET marks = 95
WHERE id = 1;

UPDATE students
SET marks = 90
WHERE id = 2;

COMMIT;
```

Both updates belong to one transaction.

If an error occurs, use an appropriate rollback strategy.

## 29.12 Rollback

```sql
BEGIN;

UPDATE students
SET marks = 0
WHERE id = 1;

ROLLBACK;
```

`ROLLBACK` cancels the uncommitted transaction.

---

# 🗺️ 30. Hands-On Learning Roadmap

The following roadmap organizes the complete TiDB learning journey.

It is not a list of concepts to memorise. Every topic should be studied with explanations, SQL exercises, implementation, and troubleshooting.

## Module 01 — Foundations & Architecture

### Topics

1. Distributed database fundamentals.
2. TiDB introduction.
3. TiDB architecture.
4. TiDB Server internals.
5. TiKV storage engine.
6. PD architecture.
7. TiFlash architecture.
8. TiProxy and connection routing.
9. Regions and key-range distribution.
10. Raft and replication.
11. MVCC.
12. TSO.
13. SQL-to-KV mapping.
14. Basic cluster deployment.

### Outcome

You should be able to explain how a SQL statement travels through TiDB and reaches distributed storage.

## Module 02 — Applied & Advanced Engineering

### Topics

1. Advanced SQL and MySQL compatibility.
2. Schema design.
3. Index engineering.
4. Query optimization.
5. Transaction modes.
6. Pessimistic transactions.
7. Optimistic transactions.
8. Distributed transaction execution.
9. Two-Phase Commit.
10. MVCC and snapshot reads.
11. Locking and concurrency.
12. Partitioning.
13. TiFlash and HTAP engineering.
14. CDC fundamentals and TiCDC.
15. Application integration.
16. Transaction retry handling.
17. Performance testing.
18. Practical distributed application patterns.

### Outcome

You should be able to build an application that uses TiDB correctly and efficiently.

## Module 03 — Production & Industry Engineering

### Topics

1. Production architecture.
2. Hardware and infrastructure.
3. TiUP operations.
4. Kubernetes and TiDB Operator.
5. Cluster scaling.
6. High availability.
7. Failure handling.
8. Backup and restore.
9. Disaster recovery.
10. TiDB Lightning and data migration.
11. Security engineering.
12. Monitoring and alerting.
13. Performance troubleshooting.
14. Cluster maintenance.
15. Upgrades.
16. Capacity planning.
17. TiCDC operations.
18. Cost optimization.
19. Production testing.
20. Industry capstone.

### Outcome

You should be able to reason about operating TiDB in a real business environment.

---

# 🎤 31. Interview Questions

## Fundamentals

**Q1. What is TiDB?**

TiDB is an open-source distributed SQL database designed for horizontal scalability, strong consistency, high availability, and HTAP workloads.

**Q2. Who developed TiDB?**

PingCAP.

**Q3. Is TiDB based on MySQL internally?**

No. It is a separately developed distributed database that supports the MySQL protocol and much of MySQL's syntax.

**Q4. What does HTAP mean?**

Hybrid Transactional and Analytical Processing.

**Q5. What are the three main TiDB components?**

TiDB Server, TiKV, and PD.

## Architecture

**Q6. What is TiDB Server?**

The stateless SQL computing layer.

**Q7. What is TiKV?**

A distributed transactional key-value storage engine.

**Q8. What is PD?**

The Placement Driver responsible for cluster metadata, timestamp allocation, and scheduling.

**Q9. What is TiFlash?**

A columnar analytical storage engine that maintains replicas of TiKV data.

**Q10. What is TiProxy?**

A proxy designed to manage and route client connections to TiDB Server instances.

## Distributed storage

**Q11. What is a Region?**

A continuous range of keys in TiKV.

**Q12. What is Raft?**

A consensus algorithm used to coordinate replicated state.

**Q13. What is a quorum?**

A majority of voting replicas.

**Q14. What is Region splitting?**

Dividing a large Region into smaller key ranges.

**Q15. What is PD scheduling?**

The process of coordinating placement and movement of replicas and Regions.

## Transactions

**Q16. What is MVCC?**

Multi-Version Concurrency Control, which maintains multiple versions of records.

**Q17. What is TSO?**

Timestamp Oracle, the service that allocates transaction timestamps.

**Q18. What is 2PC?**

Two-Phase Commit, a protocol for coordinating distributed transactions.

**Q19. Optimistic vs pessimistic transactions?**

Optimistic transactions detect conflicts during commit processing; pessimistic transactions acquire locks before conflicting modifications.

**Q20. What is a snapshot?**

A consistent view of data at a particular logical timestamp.

## HTAP

**Q21. OLTP vs OLAP?**

OLTP handles transactional operations. OLAP handles analytical workloads.

**Q22. Why does TiDB use TiFlash?**

To provide columnar storage for analytical queries.

**Q23. Does TiFlash replicate synchronously?**

Its columnar replicas are asynchronously replicated using the Raft Learner mechanism.

**Q24. Does every query use TiFlash?**

No. TiDB's optimizer chooses an appropriate execution path for eligible queries.

## Operations

**Q25. What is TiCDC?**

TiDB's change data capture component.

**Q26. What is TiUP?**

A package and cluster management tool for TiDB.

**Q27. What is TiDB Operator?**

A Kubernetes operator for managing TiDB clusters.

**Q28. What is TiDB Lightning?**

A tool for efficiently importing large datasets into TiDB.

**Q29. What is DM?**

Data Migration tooling for supported upstream migration and synchronization workflows.

**Q30. Why is backup different from replication?**

Replication maintains copies of current data, while backups preserve recoverable historical data.

---

# 📖 32. TiDB Glossary

| Term | Full form / Meaning |
|---|---|
| TiDB | Distributed SQL database |
| PingCAP | Organization developing TiDB |
| TiKV | Distributed transactional key-value storage |
| PD | Placement Driver |
| TiFlash | Columnar analytical storage |
| TiProxy | TiDB connection proxy |
| SQL | Structured Query Language |
| OLTP | Online Transaction Processing |
| OLAP | Online Analytical Processing |
| HTAP | Hybrid Transactional and Analytical Processing |
| ACID | Atomicity, Consistency, Isolation, Durability |
| MVCC | Multi-Version Concurrency Control |
| TSO | Timestamp Oracle |
| 2PC | Two-Phase Commit |
| Raft | Consensus algorithm |
| Region | Continuous key range in TiKV |
| Replica | Copy of data |
| Quorum | Majority of voting replicas |
| Snapshot | Consistent data view at a timestamp |
| GC | Garbage Collection |
| Safe point | Timestamp boundary used for historical-version retention |
| AST | Abstract Syntax Tree |
| Optimizer | Component choosing an execution strategy |
| Index | Structure accelerating data lookup |
| Partition | Logical division of a table |
| CDC | Change Data Capture |
| TiCDC | TiDB change data capture component |
| BR | Backup & Restore |
| DM | Data Migration |
| TiUP | TiDB package and cluster management tool |
| TiDB Operator | Kubernetes operator for TiDB |
| Kubernetes | Container orchestration platform |
| Prometheus | Metrics monitoring system |
| Grafana | Monitoring and visualization platform |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| TLS | Transport Layer Security |
| CNCF | Cloud Native Computing Foundation |

---

# ✅ 33. Completion Checklist

## Foundations

- [ ] I can explain what TiDB is.
- [ ] I understand why distributed SQL exists.
- [ ] I understand horizontal scaling.
- [ ] I can explain TiDB's major components.
- [ ] I understand compute-storage separation.

## Architecture

- [ ] I understand TiDB Server.
- [ ] I understand TiKV.
- [ ] I understand PD.
- [ ] I understand TiFlash.
- [ ] I understand TiProxy.
- [ ] I can explain the SQL request lifecycle.

## Distributed storage

- [ ] I understand key-value storage.
- [ ] I understand Regions.
- [ ] I understand Region splitting.
- [ ] I understand Raft.
- [ ] I understand replication.
- [ ] I can calculate quorum.

## Transactions

- [ ] I understand ACID.
- [ ] I understand MVCC.
- [ ] I understand TSO.
- [ ] I understand snapshots.
- [ ] I understand 2PC.
- [ ] I understand optimistic transactions.
- [ ] I understand pessimistic transactions.

## Query engineering

- [ ] I can write SQL queries.
- [ ] I understand indexes.
- [ ] I can inspect query plans.
- [ ] I understand query optimization.
- [ ] I understand partitioning.
- [ ] I understand TiFlash and HTAP.

## Ecosystem

- [ ] I understand TiCDC.
- [ ] I understand Backup & Restore.
- [ ] I understand TiDB Lightning.
- [ ] I understand DM.
- [ ] I understand TiUP.
- [ ] I understand TiDB Operator.

## Industry readiness

- [ ] I can explain production deployment.
- [ ] I understand high availability.
- [ ] I understand backup and recovery.
- [ ] I understand security fundamentals.
- [ ] I can investigate slow queries.
- [ ] I can explain capacity planning.
- [ ] I can design a distributed application using TiDB.

---

# 🏁 Final Message

Congratulations! 🎉

You now have the complete conceptual map of TiDB.

But remember one thing:

A distributed database is not just a bigger SQL server.

It is a coordinated system of computing, storage, replication, timestamps, transactions, and network communication.

Whenever you study a component, ask yourself three questions:

```text
1. WHAT does this component do?

2. WHY does the architecture need it?

3. HOW does it communicate with the other components?
```

For example:

```text
TiDB Server
    |
    | SQL execution
    v
TiKV
    |
    | Distributed data
    v
Regions
    |
    | Replication
    v
Raft
    |
    | Coordination
    v
PD
```

Once you understand how these pieces cooperate, distributed database architecture becomes much easier to reason about.

> 🌱 Learn patiently.
>
> 🧠 Question every design decision.
>
> 🔍 Understand the internal mechanism.
>
> 🛠️ Build things with your own hands.
>
> ❤️ And never be embarrassed to ask why something works the way it does.

**Our target is not to memorise TiDB. Our target is to understand distributed database engineering.** 🚀

---

## Official Documentation

- TiDB documentation: https://docs.pingcap.com/tidb/stable/
- TiDB architecture: https://docs.pingcap.com/tidb/stable/architecture/
- TiDB computing: https://docs.pingcap.com/tidb/stable/tidb-computing/
- TiKV storage: https://docs.pingcap.com/tidb/stable/tidb-storage/
- TiDB transactions: https://docs.pingcap.com/tidb/stable/transaction-overview/
- TiFlash: https://docs.pingcap.com/tidb/stable/tiflash-overview/
- TiDB GitHub: https://github.com/pingcap/tidb
- TiKV GitHub: https://github.com/tikv/tikv
- TiDB Operator: https://docs.pingcap.com/tidb-in-kubernetes/stable/
