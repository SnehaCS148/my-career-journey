# 🐬 TiDB — Module 01
# Foundations & Architecture
### Understanding the Brain, Storage, and Distributed Architecture of TiDB

> 🪷 **A little wisdom before we begin**
>
> Imagine building a city.
>
> You need people to manage the city, buildings to store things, roads to connect everything, and rules to ensure that everyone works together.
>
> A distributed database is surprisingly similar.
>
> TiDB has computing components, storage components, coordination components, communication protocols, and rules that keep data correct.
>
> If you understand how these pieces work together, distributed databases stop looking like magic.
>
> And remember: we are not here to memorise names. We are here to understand the engineering behind them. ❤️

---

# 📚 Complete Module Syllabus

| No. | Topic | What we will understand |
|---|---|---|
| 01 | Distributed Database Fundamentals | Why distributed databases exist |
| 02 | Introduction to TiDB | Purpose, history, design goals |
| 03 | TiDB Architecture | Complete system architecture |
| 04 | TiDB Server | SQL computing layer |
| 05 | TiKV | Distributed transactional storage |
| 06 | Placement Driver (PD) | Cluster coordination and scheduling |
| 07 | TiFlash | Columnar analytical storage |
| 08 | TiProxy | Connection management |
| 09 | Component Communication | RPC, protocols, and request flow |
| 10 | Key-Value Storage | How relational records become keys |
| 11 | Regions and Stores | Distributed data organization |
| 12 | Raft and Multi-Raft | Consensus and replication |
| 13 | MVCC | Multiple versions of records |
| 14 | TSO | Distributed timestamp allocation |
| 15 | Transaction Architecture | Distributed transaction fundamentals |
| 16 | Two-Phase Commit | How distributed transactions commit |
| 17 | SQL Execution Pipeline | How SQL becomes storage operations |
| 18 | Coprocessor | Computation pushed toward storage |
| 19 | Row vs Column Storage | TiKV and TiFlash storage models |
| 20 | Compute-Storage Separation | Independent scaling |
| 21 | TiDB Deployment | Understanding a local cluster |
| 22 | Practical Architecture Lab | Run and inspect TiDB |
| 23 | Architecture Troubleshooting | Diagnose basic problems |
| 24 | Interview Preparation | Explain the architecture confidently |
| 25 | Completion Checklist | Verify actual understanding |

---

# 🧩 01. Distributed Database Fundamentals

Before learning TiDB, we must understand the problem it is designed to solve.

Otherwise, learning its architecture would be like learning how an engine works without knowing why cars need engines. 😭

## 1.1 What is a database?

A database is an organized system for storing, managing, and retrieving information.

Consider a college application.

It needs to store:

- Student names.
- Roll numbers.
- Attendance.
- Examination results.
- Course registrations.
- Fee payments.

A relational database stores this information in tables.

Example:

### Students Table

| Student ID | Name | Age | Department |
|---:|---|---:|---|
| 101 | Aman | 20 | CSE |
| 102 | Riya | 21 | IT |
| 103 | Rahul | 19 | CSE |

We can retrieve information using SQL:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

A database handles the storage, organization, and retrieval of this information.

## 1.2 What is a database server?

A database server is a machine or process that provides database services to applications.

Example:

```text
        Student Application
                |
                |
                v
        Database Server
                |
                v
           Database
```

The application sends a request.

The database server processes it and returns the result.

A database server may run on:

- A physical computer.
- A virtual machine.
- A cloud instance.
- A container.
- A managed database infrastructure.

## 1.3 What happens when data increases?

Suppose your college application starts with 100 students.

Everything works smoothly.

Then it grows:

```text
Year 1:       100 students
Year 2:     5,000 students
Year 3:    50,000 students
Year 4:   500,000 students
Year 5: 5,000,000 students
```

Now the database must handle:

- More records.
- More simultaneous requests.
- More storage.
- More CPU consumption.
- More network communication.
- More concurrent transactions.

A single machine may eventually become insufficient.

This is where scaling becomes important.

## 1.4 What is vertical scaling?

Vertical scaling means increasing the resources of an existing machine.

Suppose your database currently runs on:

```text
Machine A

CPU: 4 cores
RAM: 16 GB
Storage: 500 GB
```

You upgrade it:

```text
Machine B

CPU: 16 cores
RAM: 64 GB
Storage: 2 TB
```

The database gets more resources without distributing its work across additional database machines.

### Advantages

- Relatively straightforward.
- No major distributed architecture required.
- Can improve performance for resource-constrained workloads.

### Disadvantages

- Hardware has physical limits.
- Powerful machines can become expensive.
- The machine can remain a single point of failure.
- Scaling eventually becomes difficult.

## 1.5 What is horizontal scaling?

Horizontal scaling means adding more machines to share the workload.

Instead of upgrading one machine continuously, you introduce additional machines.

```text
             DATABASE SYSTEM
                    |
          ---------------------
          |         |         |
          v         v         v
        Node 1    Node 2    Node 3
          |         |         |
          v         v         v
        Storage   Storage   Storage
```

Each node contributes resources to the overall system.

### Advantages

- More total infrastructure capacity.
- Work can be distributed.
- Data can be replicated.
- Infrastructure can grow incrementally.

### Disadvantages

- Nodes must communicate.
- Data distribution becomes complicated.
- Transactions may require coordination.
- Network failures become important.
- Distributed consistency must be maintained.

**Important:** Horizontal scaling is not simply adding three computers and hoping they behave like one database. The software must coordinate them correctly.

## 1.6 What is a distributed system?

A distributed system is a collection of independent computers that communicate over a network to provide a coordinated service.

Each computer is independent.

It has its own:

- CPU.
- Memory.
- Operating system.
- Storage.
- Network connection.

But the computers cooperate.

Example:

```text
                 APPLICATION
                      |
                      v
              DISTRIBUTED SYSTEM
                      |
           -----------------------
           |          |          |
           v          v          v
         Node A     Node B     Node C
           |          |          |
           -----------------------
                      |
               Shared Service
```

The system must coordinate operations across these machines.

## 1.7 What is a node?

A node is an individual machine or running instance participating in a distributed system.

In TiDB:

- A TiDB Server instance is a node in the SQL layer.
- A TiKV Server instance is a storage node.
- A PD Server instance is a coordination node.

The word *node* describes an instance or participant; it does not mean every node performs the same responsibility.

## 1.8 What is a cluster?

A cluster is a group of connected nodes working together.

Example:

```text
                TiDB CLUSTER
                      |
          -------------------------
          |           |           |
          v           v           v
        TiDB        TiKV          PD
        Nodes       Nodes        Nodes
```

A cluster is the complete coordinated database environment.

## 1.9 What is replication?

Replication means maintaining multiple copies of data.

Suppose a record is stored on three machines:

```text
             Student Record
                    |
          ---------------------
          |         |         |
          v         v         v
       Replica 1 Replica 2 Replica 3
       Node A    Node B    Node C
```

Why?

If Node A fails, the other replicas may still have the data.

Replication is one of the foundations of fault tolerance.

### Is replication the same as backup?

No!

Replication maintains copies of the current database state.

If someone accidentally deletes a record and that deletion is successfully replicated, all replicas may reflect the deletion.

A backup provides a separate recoverable copy of historical data.

Remember:

```text
Replication = Infrastructure resilience

Backup = Historical data recovery
```

## 1.10 What is fault tolerance?

Fault tolerance is the ability of a system to continue operating correctly despite certain component failures.

Imagine:

```text
Node A: FAILED ❌
Node B: WORKING ✅
Node C: WORKING ✅
```

A correctly configured replicated system may continue operating using the surviving replicas.

But not every failure is survivable.

The result depends on:

- Number of replicas.
- Replica placement.
- Network connectivity.
- Quorum availability.
- Type of operation.

## 1.11 What is consistency?

Consistency means operations follow the database's defined rules for observing and changing data.

Example:

```text
Account A = ₹5,000

Transfer ₹1,000 to Account B.

Expected:

Account A = ₹4,000
Account B = ₹1,000
```

The database must not leave an invalid partial transfer.

## 1.12 What is distributed SQL?

Distributed SQL combines:

1. A relational SQL interface.
2. Distributed computing.
3. Distributed storage.
4. Transaction coordination.
5. Consistency mechanisms.

An application can write familiar SQL while the database handles the distributed infrastructure internally.

That is the category to which TiDB belongs.

---

# 🐬 02. Introduction to TiDB

## 2.1 What is TiDB?

TiDB is an open-source, distributed SQL database developed by PingCAP.

It is designed for:

- Horizontal scalability.
- Strong consistency.
- High availability.
- Distributed transactions.
- Hybrid Transactional and Analytical Processing (HTAP).

It supports the MySQL wire protocol and a large portion of MySQL syntax and behavior.

Let's break that down.

### Open-source

Its source code is publicly available.

Repository:

https://github.com/pingcap/tidb

The project uses the Apache License 2.0.

You can study the source code, run it, and contribute according to the project's contribution rules.

### Distributed SQL database

TiDB provides a relational SQL interface over a distributed computing and storage architecture.

You do not have to manually decide which TiKV machine stores every record.

TiDB handles distributed data access.

### MySQL compatibility

TiDB implements the MySQL client-server protocol.

This means many existing MySQL drivers and applications can connect to TiDB.

For example:

```text
Python Application
        |
        v
MySQL Connector
        |
        v
      TiDB
```

But compatibility is not complete identity.

TiDB is not MySQL internally.

Some MySQL features and behaviors are different or unsupported.

## 2.2 Who developed TiDB?

TiDB is developed by PingCAP.

PingCAP designed TiDB to address large-scale transactional and analytical database requirements.

The project is written primarily in Go.

Its ecosystem includes several independent components and tools.

## 2.3 TiDB's major design goals

### Goal 1: Scale horizontally

Increase capacity by adding machines rather than depending entirely on a larger single server.

### Goal 2: Separate computation and storage

SQL processing and persistent data storage have separate responsibilities.

### Goal 3: Preserve transaction correctness

Support distributed transactions with defined consistency and isolation guarantees.

### Goal 4: Improve availability

Use replicated data and distributed coordination to tolerate supported infrastructure failures.

### Goal 5: Support HTAP

Provide both transactional and analytical capabilities through different storage representations.

## 2.4 What is HTAP?

HTAP stands for Hybrid Transactional and Analytical Processing.

It combines two workload categories.

**OLTP — Online Transaction Processing**

Examples:

- Register a customer.
- Create an order.
- Transfer money.
- Update inventory.

**OLAP — Online Analytical Processing**

Examples:

- Calculate monthly revenue.
- Analyze product sales.
- Generate reports.
- Calculate customer trends.

TiDB uses TiKV and TiFlash to support these different workload patterns.

We will understand exactly how later.

---

# 🏗️ 03. TiDB Architecture — Complete Overview

This is the central topic of Module 01.

Do not rush it.

If you understand this section deeply, the remaining components become much easier.

## 3.1 Why does TiDB have multiple components?

A traditional database often combines SQL processing and storage within one server architecture.

TiDB separates important responsibilities.

Why?

Because each responsibility has different scaling requirements.

For example:

- SQL processing needs CPU and memory.
- Transactional storage needs durable storage and replication.
- Analytical processing benefits from columnar storage.
- Cluster coordination needs reliable metadata management.

Putting all responsibilities into one tightly coupled component makes independent scaling more difficult.

## 3.2 Main architecture

A typical TiDB architecture contains:

1. TiDB Server.
2. TiKV Server.
3. PD Server.

TiFlash is an optional analytical storage component.

TiProxy is an optional connection proxy.

```text
                     APPLICATION
                          |
                          |
                          v
                 +------------------+
                 |    TiProxy       |
                 | Connection Proxy |
                 +------------------+
                          |
                          v
                 +------------------+
                 |   TiDB Server    |
                 |  SQL Computing   |
                 +------------------+
                          |
                ---------------------
                |                   |
                v                   v
        +---------------+   +---------------+
        |     TiKV      |   |    TiFlash    |
        | Row Storage   |   | Column Storage|
        +---------------+   +---------------+
                |                   ^
                |                   |
                +-------------------+
                 Replication of Data

                          |
                          v
                 +------------------+
                 |        PD        |
                 | Cluster Manager |
                 +------------------+
```

The diagram is conceptual: PD coordinates the cluster rather than acting as an intermediate SQL data path.

## 3.3 Component responsibility table

| Component | Main responsibility |
|---|---|
| TiDB Server | SQL parsing, planning, and execution |
| TiKV Server | Distributed transactional key-value storage |
| PD Server | Metadata, scheduling, and timestamp allocation |
| TiFlash | Columnar analytical storage |
| TiProxy | Client connection routing and management |

Let's understand the whole architecture through a restaurant analogy.

## 3.4 Restaurant analogy 🍽️

Imagine a restaurant.

A customer arrives and asks for food.

- The receptionist manages the customer's entry.
- The waiter takes the order.
- The kitchen prepares the food.
- The storage room keeps ingredients.
- The manager coordinates the restaurant.

Now map that to TiDB:

| Restaurant | TiDB |
|---|---|
| Receptionist | TiProxy |
| Waiter | TiDB Server |
| Storage room | TiKV |
| Analytical kitchen | TiFlash |
| Manager | PD |

Remember that this is an analogy, not a literal mapping of internal implementation.

## 3.5 What happens when a query arrives?

Suppose an application sends:

```sql
SELECT *
FROM students
WHERE id = 101;
```

Let's follow the request.

### Step 1: Client connection

The application connects to TiDB.

If TiProxy is deployed, the connection may pass through it.

### Step 2: SQL reception

TiDB Server receives the SQL statement.

### Step 3: SQL parsing

TiDB checks the syntax and creates an internal representation of the statement.

### Step 4: Query planning

The optimizer chooses how to retrieve the required data.

### Step 5: Distributed data access

TiDB determines which keys and Regions are involved.

### Step 6: Storage request

TiDB sends the required requests to TiKV.

### Step 7: Data processing

TiKV reads the requested data and returns results.

Some computation may be pushed down to storage-side processing.

### Step 8: Result assembly

TiDB assembles the result into the SQL response format.

### Step 9: Client response

The application receives the result.

```text
Application
    |
    v
TiProxy (optional)
    |
    v
TiDB Server
    |
    +---- SQL Parsing
    |
    +---- Query Optimization
    |
    +---- Execution Planning
    |
    v
TiKV / TiFlash
    |
    v
Result
    |
    v
Application
```

That is the fundamental request journey.

---

# 🧠 04. TiDB Server — SQL Computing Layer

## 4.1 What is TiDB Server?

TiDB Server is the SQL computing layer of the database.

It accepts SQL requests from applications and coordinates their execution.

It does not act as the primary persistent storage engine for application records.

The actual transactional data is stored in TiKV.

## 4.2 Why is TiDB Server called a stateless computing layer?

Stateless means that TiDB Server does not maintain the primary persistent copy of application data locally.

The data lives in the storage layer.

This makes it possible to run multiple TiDB Server instances.

```text
              APPLICATIONS
                    |
                    v
               LOAD BALANCER
                    |
          -----------------------
          |          |          |
          v          v          v
        TiDB 1     TiDB 2     TiDB 3
          |          |          |
          -----------------------
                    |
                    v
                  TiKV
```

If more SQL processing capacity is needed, additional TiDB instances can be deployed.

The application data does not need to be copied into every TiDB Server instance.

**Important:** Stateless does not mean TiDB Server has no memory or internal state. It maintains connections, caches, execution state, and other temporary information. It means it is not the authoritative persistent storage for application rows.

## 4.3 Responsibilities of TiDB Server

### A. Client connection management

TiDB accepts connections from applications through the MySQL protocol.

The MySQL protocol defines how clients and database servers communicate.

### B. SQL parsing

Parsing checks whether SQL follows the language grammar.

Example:

```sql
SELECT name
FROM students
WHERE age > 18;
```

The parser identifies:

- SELECT operation.
- Requested column.
- Source table.
- Filter condition.

It constructs an internal representation.

### C. Semantic analysis

Semantic analysis checks whether the SQL statement makes sense.

For example:

```sql
SELECT unknown_column
FROM students;
```

If the column does not exist, semantic validation reports an error.

### D. Query optimization

The optimizer evaluates possible execution strategies.

Example:

```sql
SELECT *
FROM students
WHERE id = 101;
```

Possible approaches:

- Scan the entire table.
- Use the primary key.

The optimizer evaluates the available options and selects an appropriate plan.

### E. Query execution

The execution engine performs the selected operations.

It may coordinate work across multiple storage Regions.

### F. Result formatting

TiDB returns the result in a format understood by MySQL-compatible clients.

## 4.4 Can we run multiple TiDB Servers?

Yes.

This is one of the major benefits of compute-storage separation.

Example:

```text
Before:

Application
    |
    v
  TiDB 1
    |
    v
  TiKV

After:

        Load Balancer
          /       \
         v         v
       TiDB 1   TiDB 2
          \       /
           \     /
             TiKV
```

Both SQL servers can access the same distributed storage layer.

## 4.5 Does TiDB Server store SQL tables?

It processes SQL requests, but the persistent application records are stored in TiKV.

This separation is fundamental.

---

# 🗄️ 05. TiKV — Distributed Transactional Storage

Now meet the component responsible for storing transactional data.

## 5.1 What is TiKV?

TiKV is a distributed transactional key-value database.

It is the primary row-oriented storage engine used by TiDB.

It supports:

- Key-value operations.
- Distributed storage.
- Transactions.
- MVCC.
- Raft-based replication.
- Snapshot reads.

TiKV is also an independent open-source project.

Repository:

https://github.com/tikv/tikv

## 5.2 What is a key-value database?

A key-value database stores data as key-value pairs.

Example:

```text
Key                  Value
--------------------------------
student:101          Aman
student:102          Riya
student:103          Rahul
```

A key identifies an item.

A value contains the corresponding data.

A key-value database can retrieve a value using its key.

Conceptually:

```text
GET student:101

Result:
Aman
```

TiKV supports much more than simple key-value lookups, including ordered keys and transactional operations.

## 5.3 Why does TiDB use TiKV?

TiDB needs a storage engine capable of:

- Storing large datasets.
- Distributing keys across machines.
- Replicating data.
- Processing transactional operations.
- Supporting consistent reads and writes.

TiKV provides these storage capabilities.

## 5.4 How does TiKV store data internally?

In the classic TiKV architecture, RocksDB is used as an underlying persistent storage engine.

Let's understand RocksDB.

### What is RocksDB?

RocksDB is an embedded key-value storage engine.

Embedded means it is used as a library inside another application rather than necessarily operating as a separate network server.

It is designed for persistent key-value storage.

### What is an LSM tree?

LSM stands for Log-Structured Merge Tree.

It is a storage design optimized for write-heavy workloads.

Instead of modifying large sorted files for every small write, the system accumulates changes and reorganizes data through background merging.

Conceptually:

```text
Incoming Writes
       |
       v
  Memory Table
       |
       v
 Sorted Storage Files
       |
       v
   Compaction
       |
       v
 Persistent Storage
```

### MemTable

A MemTable is an in-memory data structure that temporarily stores recent changes.

### SSTable

SSTable stands for Sorted String Table.

It is an immutable sorted file containing key-value entries.

Immutable means the file is not modified in place after creation.

### Compaction

Compaction merges and reorganizes storage files.

Why?

Over time, multiple files may contain overlapping key ranges and older versions.

Compaction helps control read overhead and storage usage.

### WAL

WAL stands for Write-Ahead Log.

A write-ahead log records changes before they are considered safely persisted through the relevant storage mechanism.

This helps recovery after certain failures.

The exact TiKV write path includes Raft replication and RocksDB persistence; do not assume a simple standalone RocksDB write is the complete TiKV transaction path.

## 5.5 TiKV storage flow

A simplified conceptual view:

```text
SQL Request
    |
    v
TiDB Server
    |
    v
TiKV API
    |
    v
Transaction / Raft
    |
    v
RocksDB
    |
    v
Persistent Storage
```

The real implementation includes transaction state, locks, Raft logs, and multiple column families.

We will build that understanding step by step.

---

# 🧭 06. PD — Placement Driver

## 6.1 What is PD?

PD stands for Placement Driver.

It is the central cluster coordination and metadata management component.

Think of PD as the coordinator responsible for understanding how the cluster is organized and making placement decisions.

## 6.2 Main responsibilities

PD has several important responsibilities.

### A. Cluster metadata

Metadata means information describing the database structure and infrastructure.

Examples:

- Which TiKV nodes exist?
- Which Regions exist?
- Which replicas belong to a Region?
- Where are those replicas located?
- What is the cluster topology?

PD maintains the metadata required for coordination.

### B. Region scheduling

PD coordinates the placement and movement of Region replicas.

For example:

```text
Node A: 100 Regions
Node B: 100 Regions
Node C: 300 Regions
```

Node C holds more Regions than the other nodes.

PD can schedule Region movement to improve balance, subject to the cluster's placement rules and constraints.

### C. Timestamp allocation

Transactions need timestamps.

PD provides the Timestamp Oracle (TSO) service.

We will explain TSO in detail later.

### D. Load balancing

Load balancing means distributing workload or data more evenly across available infrastructure.

PD uses cluster information and scheduling rules to coordinate placement.

## 6.3 Why is PD important?

Imagine a city with thousands of buildings.

Someone must know:

- Where every building is.
- Which buildings have capacity.
- Which areas are overloaded.
- Where new resources should be placed.

PD provides similar coordination information for the TiDB cluster.

## 6.4 Does PD store the actual SQL rows?

No.

PD stores cluster metadata and coordination state.

TiKV stores the transactional application data.

Do not confuse metadata with business records.

## 6.5 Does PD have a single point of failure?

A production PD deployment uses multiple PD members to provide high availability.

PD uses a consensus mechanism for its own state.

A three-member PD cluster can maintain a majority if one member becomes unavailable.

```text
       PD Cluster
       /   |   \
      v    v    v
    PD 1  PD 2  PD 3
```

PD is commonly deployed with an odd number of members.

The majority requirement is important because the PD cluster must agree on coordination state.

## 6.6 PD versus TiKV Raft

There are two different levels of consensus to understand.

**PD consensus:** Maintains PD's own coordination state.

**TiKV Region Raft:** Replicates data for individual Regions.

These are not the same Raft group.

A cluster contains many Region-level Raft groups, while PD has its own consensus group.

---

# 📊 07. TiFlash — Columnar Analytical Storage

## 7.1 Why does TiFlash exist?

Imagine an e-commerce platform.

Customers continuously place orders.

At the same time, the company wants to calculate:

- Total sales.
- Most popular products.
- Monthly revenue.
- Customer purchase patterns.

These analytical queries may scan millions of records.

Transactional and analytical queries have different access patterns.

TiFlash provides columnar storage to improve analytical processing.

## 7.2 What is row-oriented storage?

A row-oriented storage layout stores the fields of a record together.

Consider:

| ID | Name | Age | City |
|---:|---|---:|---|
| 1 | Aman | 20 | Varanasi |
| 2 | Riya | 21 | Delhi |
| 3 | Rahul | 19 | Jaipur |

Conceptually:

```text
Row 1: 1, Aman, 20, Varanasi
Row 2: 2, Riya, 21, Delhi
Row 3: 3, Rahul, 19, Jaipur
```

This is useful when retrieving complete records.

Example:

```sql
SELECT *
FROM students
WHERE id = 1;
```

## 7.3 What is columnar storage?

Columnar storage organizes values by column.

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

Suppose we want the average age.

```sql
SELECT AVG(age)
FROM students;
```

The database mainly needs the Age column.

It does not need to read Name or City.

This can reduce unnecessary data processing.

## 7.4 What is TiFlash?

TiFlash is TiDB's columnar analytical storage engine.

It maintains columnar replicas of data stored in TiKV.

```text
                 TiDB
                   |
          -------------------
          |                 |
          v                 v
         TiKV             TiFlash
      Row Storage      Column Storage
          |                 ^
          |                 |
          +-----------------+
           Raft replication
```

## 7.5 What is a learner replica?

A learner is a Raft replica that receives replicated log entries but does not participate as a voting member in the same way as ordinary Raft voters.

TiFlash uses the Raft Learner mechanism for its analytical replicas.

This lets TiFlash receive changes from TiKV without making the analytical replica an ordinary voting member of the transactional Raft group.

## 7.6 Is TiFlash automatically used?

No.

TiFlash must be deployed and replicas must be configured for the required tables.

Example:

```sql
ALTER TABLE orders
SET TIFLASH REPLICA 1;
```

This requests one TiFlash replica for the table.

## 7.7 How does TiDB select TiFlash?

TiDB's optimizer can choose TiKV or TiFlash for eligible queries.

For example:

### Point lookup

```sql
SELECT *
FROM orders
WHERE order_id = 1001;
```

A row-oriented lookup in TiKV may be more appropriate.

### Analytical aggregation

```sql
SELECT
    product_id,
    SUM(quantity)
FROM order_items
GROUP BY product_id;
```

TiFlash may be more appropriate.

The optimizer considers the query plan and available statistics.

## 7.8 Does TiFlash always contain the latest change immediately?

TiFlash replication is asynchronous.

A new change may take some time to reach its columnar replica.

However, TiFlash validates replication progress for reads and provides documented snapshot consistency guarantees.

Do not assume asynchronous replication means that every query must blindly return stale data.

TiDB's read path performs consistency checks according to the requested semantics.

---

# 🚦 08. TiProxy — Connection Management

## 8.1 What is a proxy?

A proxy is an intermediary that receives client requests and forwards them to backend servers.

Imagine a reception desk.

Customers do not need to choose which employee will handle their request.

The receptionist directs them to an appropriate employee.

A database proxy can provide similar connection routing.

## 8.2 What is TiProxy?

TiProxy is a proxy designed for TiDB connection management.

It sits between applications and TiDB Server instances.

```text
              APPLICATION
                   |
                   v
                TiProxy
                   |
          -------------------
          |         |       |
          v         v       v
        TiDB 1   TiDB 2   TiDB 3
```

## 8.3 Why use TiProxy?

It can help with:

- Connection routing.
- Load distribution.
- Connection management.
- Backend maintenance.
- Connection stability during certain cluster operations.

## 8.4 What is a database connection?

A connection is a communication session between an application and a database server.

For example:

```text
Python Application
        |
        v
Database Connection
        |
        v
      TiDB
```

A connection can carry multiple SQL statements.

## 8.5 Connection vs query

Do not confuse them.

**Connection:** The communication channel.

**Query:** An SQL operation sent through that channel.

One connection may execute hundreds of queries.

## 8.6 Is TiProxy mandatory?

No.

It is an optional component.

Applications can connect through other supported load-balancing and routing arrangements.

---

# 🌐 09. Component Communication — RPC and Protocols

Distributed components must communicate over a network.

Let's understand how.

## 9.1 What is a protocol?

A protocol is a set of rules defining how systems communicate.

For example, two people can communicate only if they share a language or another communication method.

Computers also need agreed rules.

Examples:

- HTTP.
- HTTPS.
- MySQL wire protocol.
- gRPC.

## 9.2 MySQL wire protocol

TiDB exposes a MySQL-compatible client connection interface.

This allows applications to use many existing MySQL drivers.

Example:

```text
Python Application
        |
        v
MySQL Connector
        |
        v
TiDB Server
```

## 9.3 What is RPC?

RPC stands for Remote Procedure Call.

It allows one software component to request an operation from another component over a network.

Imagine:

```text
Component A:
"Please retrieve these records."

Component B:
"Here are the records."
```

The components communicate as though requesting operations from one another.

## 9.4 What is gRPC?

gRPC is a remote procedure call framework.

It supports communication between services using defined service interfaces.

TiDB components use gRPC-based communication for important internal interactions.

## 9.5 Why does internal communication matter?

Because distributed SQL execution involves several components.

A SQL request may cause:

- TiDB-to-PD metadata requests.
- TiDB-to-TiKV storage requests.
- TiKV-to-TiKV Raft replication.
- TiKV-to-PD coordination updates.
- TiKV-to-TiFlash replication.

The network is part of the database architecture.

## 9.6 Network latency

Network latency is the time required for information to travel between endpoints.

Example:

```text
TiDB -> TiKV

Network latency = 2 ms
```

If a transaction requires several sequential network round trips, latency can accumulate.

This is why distributed transactions require careful design.

---

# 🧱 10. Key-Value Storage and SQL Data Mapping

This section explains a very important architectural transformation.

You write relational SQL.

TiKV stores key-value data.

How does that happen?

## 10.1 Relational table

Suppose you create:

```sql
CREATE TABLE students (
    id BIGINT PRIMARY KEY,
    name VARCHAR(100),
    age INT
);
```

You interact with:

- Table name.
- Columns.
- Rows.
- Indexes.

But TiKV operates on keys and values.

## 10.2 Table identifiers

TiDB assigns internal identifiers to database objects such as tables and indexes.

These identifiers help distinguish one table's records from another table's records.

## 10.3 Row keys

A row key identifies a row.

For teaching purposes, imagine:

```text
Table: students
Row ID: 101

Conceptual key:
students:row:101
```

The actual TiDB encoding uses internal structured key formats. The example above is only a mental model.

## 10.4 Row values

The row value contains encoded column data.

Conceptually:

```text
Key:
students:row:101

Value:
name = Aman
age = 20
```

## 10.5 Index keys

Indexes also need storage.

Example:

```sql
CREATE INDEX idx_student_name
ON students(name);
```

Conceptually:

```text
Index key:
name = Aman

Index value:
row identifier = 101
```

The actual internal representation is more sophisticated.

## 10.6 Why encode relational data into keys?

Because distributed key-value storage can efficiently:

- Organize ordered key ranges.
- Distribute keys.
- Replicate ranges.
- Retrieve records.
- Execute transactional operations.

This mapping connects the SQL layer to the storage layer.

## 10.7 Why does key ordering matter?

TiKV organizes keys in ordered ranges.

Therefore, the way keys are encoded influences:

- Which keys are close together.
- How Regions split.
- Which Regions receive traffic.
- How data is distributed.

Poor key design can contribute to hotspots.

We will investigate that engineering consequence in the next module.

---

# 🗺️ 11. Regions, Stores, and Distributed Data Organization

This is one of the most important TiKV concepts.

## 11.1 What is a Store?

A Store is the storage instance managed by a TiKV Server.

In simple terms:

**TiKV Server = Running storage process.**

**Store = Its storage identity and associated storage resources in the TiKV cluster.**

The terms are closely related but are not always interchangeable in internal architecture.

## 11.2 What is a Region?

A Region is a continuous range of keys in TiKV.

Imagine all keys arranged in sorted order.

```text
KEY SPACE

--------------------------------------------
|             |             |              |
|  Region A   |  Region B   |   Region C   |
|             |             |              |
--------------------------------------------
```

Each Region covers a key interval.

## 11.3 Key range

A key range is defined by a starting key and an ending key.

TiKV uses a left-closed, right-open interval:

```text
[StartKey, EndKey)
```

This means:

- StartKey is included.
- EndKey is excluded.

Example:

```text
Region A = [0, 100)

Region B = [100, 200)
```

Key 99 belongs to Region A.

Key 100 belongs to Region B.

This avoids overlap between adjacent ranges.

## 11.4 Why use Regions?

Imagine storing every key on one machine.

That machine eventually becomes a bottleneck.

Regions divide the key space into smaller units.

Different Regions can be distributed across multiple TiKV nodes.

```text
                TiKV CLUSTER
                     |
          -----------------------
          |          |          |
          v          v          v
        Node 1     Node 2     Node 3
          |          |          |
        R1,R2      R3,R4      R5,R6
```

## 11.5 Region size

TiKV uses a configurable Region size, with a default target size commonly documented as 256 MiB.

This is a target used by Region management and splitting behavior, not a promise that every Region will always be exactly 256 MiB.

## 11.6 Region splitting

As a Region grows beyond configured thresholds, it can be split into smaller Regions.

Example:

### Before

```text
Region A

[Key 0 ---------------------- Key 1000)
```

### After

```text
Region A1
[Key 0 -------- Key 500)

Region A2
[Key 500 ------ Key 1000)
```

Why?

Smaller Regions provide more flexibility for:

- Data distribution.
- Scheduling.
- Load balancing.
- Parallelism.

## 11.7 Region merging

Small adjacent Regions may be merged when the cluster's Region management rules determine that merging is appropriate.

This helps avoid excessive numbers of tiny Regions.

## 11.8 Important distinction: SQL partitions vs TiKV Regions

These are not the same.

| SQL partition | TiKV Region |
|---|---|
| Logical organization of a table | Storage key-range unit |
| Defined by table partitioning rules | Managed by TiKV and PD |
| Belongs to relational table design | Belongs to distributed storage architecture |

A single SQL partition can span multiple TiKV Regions.

Do not assume one SQL partition equals one Region.

---

# 🛡️ 12. Raft and Multi-Raft

Now let's understand how TiKV protects distributed data.

## 12.1 What problem does replication create?

Suppose three machines contain copies of the same data.

```text
Node A: Balance = ₹5,000

Node B: Balance = ₹5,000

Node C: Balance = ₹5,000
```

A user transfers ₹1,000.

How do all machines agree on the new value?

What happens if one machine receives the update but another does not?

The system needs a consensus mechanism.

## 12.2 What is Raft?

Raft is a consensus algorithm.

Consensus means multiple replicas agree on an ordered sequence of operations.

TiKV uses Raft to replicate data across Region replicas.

## 12.3 Raft group

Each Region has its own Raft replication group.

Example:

```text
              REGION A
                  |
          -----------------
          |       |       |
          v       v       v
       Replica  Replica  Replica
          A       B       C
```

The replicas form a Raft group.

A replica is called a Peer in TiKV terminology.

## 12.4 Leader

The Raft leader coordinates log replication for its group.

It receives proposals and coordinates replication to followers.

## 12.5 Followers

Followers receive and replicate log entries from the leader.

They maintain their own copy of the group's replicated state.

## 12.6 Raft log

A Raft log is an ordered sequence of proposed operations.

Example:

```text
Log 1: Create Account
Log 2: Add ₹1,000
Log 3: Subtract ₹200
```

Replicas replicate the log so that their state remains consistent.

## 12.7 Quorum

A quorum is a majority of voting replicas.

Formula:

```text
Quorum = floor(N / 2) + 1
```

For three replicas:

```text
Quorum = 2
```

For five replicas:

```text
Quorum = 3
```

### Example: Three replicas

```text
Replica A: AVAILABLE
Replica B: AVAILABLE
Replica C: FAILED
```

Two replicas remain.

They can form a quorum.

### Example: Only one replica remains

```text
Replica A: AVAILABLE
Replica B: FAILED
Replica C: FAILED
```

Only one replica remains.

The quorum requirement is not met.

The Region cannot commit new Raft entries.

This protects correctness.

## 12.8 Leader election

A leader can become unavailable.

Raft uses leader election to choose a new leader.

Conceptually:

```text
Before:

Leader A
Followers B, C

After Leader A fails:

Leader B
Follower C
```

The actual election depends on Raft's voting and timeout rules.

## 12.9 Multi-Raft

A TiKV cluster contains many Regions.

Each Region has its own Raft group.

Therefore, TiKV manages many independent Raft groups.

This architecture is called Multi-Raft.

```text
TiKV Cluster
    |
    +---- Region 1 Raft Group
    |
    +---- Region 2 Raft Group
    |
    +---- Region 3 Raft Group
    |
    +---- Region 4 Raft Group
    |
    +---- Region 5 Raft Group
```

Why?

Because one global Raft group would be a bottleneck for a large distributed storage system.

Multiple groups allow independent data ranges to replicate and operate separately.

## 12.10 What does PD do here?

PD receives cluster information and coordinates Region placement and scheduling.

For example, it can help maintain replica distribution across stores and failure domains.

PD does not replace the Region's Raft leader.

These are different responsibilities.

---

# 🕰️ 13. MVCC — Multi-Version Concurrency Control

This concept appears in many advanced databases.

Let's understand it slowly.

## 13.1 The problem: Concurrent reads and writes

Imagine:

Transaction A reads a student's marks.

At the same time, Transaction B updates those marks.

```text
Transaction A:
Read marks = 80

Transaction B:
Update marks = 95
```

How should Transaction A behave?

Should its result suddenly change halfway through execution?

A database needs a consistent rule.

## 13.2 What is MVCC?

MVCC stands for Multi-Version Concurrency Control.

It means the database maintains multiple versions of a record.

Instead of immediately replacing every old value, the system keeps versions associated with timestamps.

Example:

```text
Student 101

Version 1:
Marks = 80
Timestamp = 100

Version 2:
Marks = 90
Timestamp = 120

Version 3:
Marks = 95
Timestamp = 150
```

Different transactions can read versions according to their snapshot timestamps.

## 13.3 What is a snapshot?

A snapshot is a consistent view of data at a particular logical timestamp.

Example:

```text
Transaction A starts at timestamp 110.

Transaction B updates marks at timestamp 120.

Transaction A reads its snapshot.
```

Transaction A can continue reading the version visible at its snapshot.

It does not automatically see every change committed after that snapshot.

## 13.4 Why is MVCC useful?

It helps:

- Provide consistent reads.
- Support concurrent transactions.
- Reduce unnecessary read/write blocking.
- Preserve historical versions required by active transactions.

## 13.5 Does MVCC eliminate locking?

No.

This is an important misconception.

MVCC manages versions and read visibility.

Transactions may still need locks to coordinate conflicting writes.

TiKV uses transaction locks and MVCC together.

## 13.6 MVCC storage concept

A simplified conceptual representation:

```text
Logical Key:
student:101

Versions:

student:101 @ 150 -> Marks 95
student:101 @ 120 -> Marks 90
student:101 @ 100 -> Marks 80
```

The actual TiKV internal encoding is more detailed.

TiKV uses separate internal records and metadata to represent versions and locks.

## 13.7 Garbage collection

Old versions consume storage.

Some versions are no longer needed once active transactions and the configured historical-read window no longer require them.

Garbage Collection (GC) reclaims obsolete MVCC versions.

### What is a safe point?

A safe point is a timestamp boundary that helps determine which historical versions must be preserved.

Versions older than the safe point can become eligible for garbage collection, subject to the database's rules.

GC does not mean deleting current SQL rows.

It means reclaiming obsolete internal historical versions.

---

# ⏱️ 14. TSO — Timestamp Oracle

## 14.1 Why do distributed transactions need timestamps?

Transactions may execute on different machines.

The system needs a consistent way to order transaction snapshots and commits.

A timestamp provides a logical reference point.

## 14.2 What is TSO?

TSO stands for Timestamp Oracle.

It is a service that allocates timestamps used by TiDB's distributed transaction system.

PD provides the TSO service.

## 14.3 What is a timestamp?

A timestamp represents a logical point in the database's transaction timeline.

Imagine:

```text
Transaction A -> Timestamp 100

Transaction B -> Timestamp 120

Transaction C -> Timestamp 150
```

These timestamps help determine transaction ordering and snapshot visibility.

## 14.4 Why can't every machine simply use its local clock?

Because different machines may have slightly different physical clocks.

For example:

```text
Machine A clock: 10:00:00.100

Machine B clock: 10:00:00.080
```

Their clocks do not necessarily agree perfectly.

A distributed database needs a coordinated timestamp allocation mechanism.

## 14.5 How does TSO work conceptually?

```text
Transaction begins
       |
       v
TiDB requests timestamp
       |
       v
PD / TSO allocates timestamp
       |
       v
Transaction uses timestamp
       |
       v
MVCC determines visible versions
```

## 14.6 Logical timestamps

TiDB's timestamps are not simply ordinary human-readable dates.

They encode logical ordering information.

The exact timestamp representation and allocation implementation are internal details.

For learning purposes, remember:

**TSO provides ordered timestamps that help TiDB coordinate distributed transactions and snapshots.**

## 14.7 TSO and MVCC relationship

These two concepts work together.

```text
TSO
 |
 | Provides timestamps
 v
MVCC
 |
 | Uses timestamps to determine
 | which versions are visible
 v
Consistent Snapshot
```

TSO provides the timestamp.

MVCC uses it to determine the correct version of data.

---

# 💳 15. Transaction Architecture

Now we combine ACID, MVCC, timestamps, and distributed storage.

## 15.1 What is a transaction?

A transaction is a group of database operations treated as one logical unit.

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

Both operations belong to one transaction.

## 15.2 ACID properties

### Atomicity

All operations succeed together or the transaction is rolled back.

### Consistency

The transaction preserves defined data rules and constraints.

### Isolation

Concurrent transactions behave according to the database's isolation guarantees.

### Durability

Committed changes are protected against supported failures.

## 15.3 What is a transaction conflict?

A conflict occurs when concurrent transactions interact with the same data in a way that requires coordination.

Example:

```text
Account A = ₹1,000

Transaction 1:
Subtract ₹800

Transaction 2:
Subtract ₹700
```

Both transactions want to modify the same balance.

The database must prevent invalid results.

## 15.4 Optimistic transactions

Optimistic transactions assume conflicts are relatively uncommon.

They execute and check for conflicts during commit processing.

If a conflict is detected, the transaction may need to roll back and retry.

## 15.5 Pessimistic transactions

Pessimistic transactions acquire locks before making conflicting modifications.

A lock is a coordination mechanism that prevents incompatible concurrent operations from proceeding simultaneously.

Example:

```text
Transaction A:
Locks Account A.

Transaction B:
Attempts to update Account A.

Transaction B:
Must wait or resolve the conflict.
```

## 15.6 Comparison

| Property | Optimistic | Pessimistic |
|---|---|---|
| Main assumption | Conflicts are uncommon | Conflicts may occur |
| Conflict handling | Detect during commit | Coordinate using locks |
| Main cost | Possible retries | Lock waits |
| Suitable workload | Lower contention | Higher contention |

TiDB uses pessimistic transaction mode by default for newly created clusters from v3.0.8 onward.

Clusters upgraded from older versions may preserve previous configuration.

---

# 🔐 16. Two-Phase Commit (2PC)

This is one of the most important distributed transaction concepts.

## 16.1 Why is distributed commit difficult?

Imagine a transaction modifies records stored in two different Regions.

```text
Transaction
    |
    +------> Region A
    |
    +------> Region B
```

Both Regions must participate.

Suppose Region A succeeds but Region B fails.

The database must not leave the transaction partially committed.

## 16.2 What is Two-Phase Commit?

Two-Phase Commit (2PC) is a distributed transaction protocol.

It coordinates participants using two main phases:

1. Prewrite/prepare.
2. Commit.

TiDB's implementation includes optimizations to reduce coordination overhead.

## 16.3 Phase 1 — Prewrite

The transaction coordinator sends prewrite requests to the participating Regions.

Participants check whether the transaction can proceed and record the necessary transaction state and locks.

Conceptually:

```text
             Coordinator
              /       \
             v         v
         Region A   Region B
             |         |
             v         v
          Prewrite  Prewrite
             |         |
             v         v
          Prepared  Prepared
```

## 16.4 Phase 2 — Commit

After successful preparation, the coordinator commits the transaction.

```text
             Coordinator
              /       \
             v         v
         Region A   Region B
             |         |
             v         v
           Commit    Commit
```

The transaction's final state is coordinated through its primary-key transaction record and related lock information.

## 16.5 Primary key in transaction coordination

TiDB uses a primary key in its transaction protocol to help coordinate transaction status.

The primary key acts as an important reference point for the transaction.

Secondary keys are associated with the transaction's write set.

## 16.6 What happens if a participant fails?

Distributed transactions need recovery mechanisms.

If the coordinator fails during a transaction, participants must determine the transaction's status using the protocol's transaction metadata and recovery procedures.

This is why distributed transaction implementations are more complex than local database updates.

## 16.7 Why are optimizations necessary?

Ordinary 2PC involves multiple network round trips.

TiDB implements optimizations such as:

- Async Commit.
- One-Phase Commit (1PC).

These can reduce commit latency in supported situations.

### Async Commit

Async Commit is a transaction commit optimization that can reduce the need for the traditional synchronous commit sequence.

It uses transaction metadata and recovery rules to preserve correctness.

### One-Phase Commit

One-Phase Commit is an optimization that can commit a transaction through a single storage phase when the transaction meets the required conditions.

It cannot be used for every distributed transaction.

## 16.8 Engineering lesson

Distributed transactions provide correctness, but coordination has a cost.

Therefore:

- Keep transactions appropriately scoped.
- Avoid unnecessary cross-Region operations.
- Avoid very long-running transactions.
- Do not hold transactions open while calling slow external APIs.
- Design keys and data access patterns carefully.

---

# 🔎 17. SQL Execution Pipeline

Now let's see how TiDB converts SQL into distributed storage operations.

## 17.1 SQL statement

Consider:

```sql
SELECT name
FROM students
WHERE marks > 80;
```

The database cannot execute this as plain text.

It must understand the statement and create an execution plan.

## 17.2 Step 1 — Parsing

The parser checks SQL grammar.

It recognizes:

- SELECT.
- Column name.
- Table name.
- WHERE.
- Comparison expression.

It builds an Abstract Syntax Tree (AST).

### What is an AST?

AST means Abstract Syntax Tree.

It is a tree-shaped representation of a program or expression.

Conceptual example:

```text
             SELECT
                |
             students
                |
             FILTER
                |
            marks > 80
```

This is only a simplified visual representation.

## 17.3 Step 2 — Binding and semantic analysis

The database checks whether referenced tables and columns exist.

It also resolves names, types, and other semantic information.

Example:

```sql
SELECT unknown_column
FROM students;
```

If the column does not exist, semantic analysis detects the problem.

## 17.4 Step 3 — Logical optimization

The optimizer improves the logical operations required by the query.

It may:

- Push filters closer to data access.
- Simplify expressions.
- Reorder joins where appropriate.
- Remove unnecessary operations.

## 17.5 Step 4 — Physical planning

The database chooses concrete execution operators.

Examples:

- Table scan.
- Index lookup.
- Hash join.
- Aggregation.
- Sort.
- Selection.

## 17.6 Step 5 — Distributed execution

TiDB determines which storage Regions contain the required keys.

It sends requests to the relevant TiKV or TiFlash components.

## 17.7 Step 6 — Result assembly

The database combines results from distributed execution and returns the SQL result.

## 17.8 Complete pipeline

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
TiKV / TiFlash
      |
      v
Result Assembly
      |
      v
Client Response
```

## 17.9 What is a query plan?

A query plan is the execution strategy chosen by the optimizer.

Example:

```sql
EXPLAIN
SELECT *
FROM students
WHERE id = 101;
```

It helps you inspect how TiDB intends to execute the query.

## 17.10 What is EXPLAIN ANALYZE?

`EXPLAIN ANALYZE` executes the query and collects execution information.

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE id = 101;
```

It helps compare estimated and actual execution behavior.

Be careful: it actually executes the query, so expensive statements should not be run casually on production systems.

---

# ⚡ 18. Coprocessor — Push Computation Toward Storage

## 18.1 What is a coprocessor?

A coprocessor is a component that performs supported computations closer to where the data is stored.

Instead of transferring every raw record to the SQL server, the storage layer can perform certain operations and return a smaller result.

## 18.2 Why is this useful?

Imagine a table contains one million records.

You only want the average age.

A naive approach would transfer every row to TiDB and calculate the average there.

That would create unnecessary data movement.

With computation pushed down to storage:

```text
TiDB
  |
  | Request: Calculate average age
  v
TiKV Coprocessor
  |
  | Reads required data
  | Performs supported calculation
  v
Partial Result
  |
  v
TiDB
```

The amount of transferred data can be reduced.

## 18.3 What is predicate pushdown?

A predicate is a filtering condition.

Example:

```sql
WHERE age > 18
```

Predicate pushdown means moving this filtering operation closer to the data source.

Instead of sending every row to TiDB and filtering there, the storage layer filters supported data before returning it.

## 18.4 What is aggregation pushdown?

Aggregation means calculating summaries such as:

- COUNT.
- SUM.
- AVG.
- MIN.
- MAX.

When supported, aggregation pushdown lets storage perform part of this calculation.

## 18.5 Why can't every operation be pushed down?

The storage engine only supports particular operations and execution semantics.

The optimizer decides which computations can be pushed down.

Unsupported operations must be performed elsewhere in the execution plan.

---

# 📚 19. Row Storage vs Columnar Storage

Let's connect TiKV and TiFlash.

## 19.1 Row-oriented storage

A row-oriented layout stores the fields of each record together.

Example:

```text
ID | Name  | Age | City
---------------------------
1  | Aman  | 20  | Varanasi
2  | Riya  | 21  | Delhi
3  | Rahul | 19  | Jaipur
```

It is useful for:

- Point lookups.
- Complete record retrieval.
- Frequent inserts and updates.
- Transactional operations.

TiKV is the row-oriented transactional storage engine in TiDB's standard architecture.

## 19.2 Columnar storage

A columnar layout stores values from the same column together.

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

It is useful for:

- Aggregations.
- Large scans.
- Analytical queries.
- Processing selected columns from large datasets.

TiFlash provides columnar storage.

## 19.3 Comparison

| Feature | TiKV | TiFlash |
|---|---|---|
| Storage orientation | Row-oriented | Column-oriented |
| Primary workload | Transactional | Analytical |
| Data source | Primary transactional storage | Replicated from TiKV |
| Write path | Transactional writes | Receives replicated changes |
| Typical strength | Point lookups and transactional access | Large analytical scans |

## 19.4 Why use both?

Different workloads benefit from different storage layouts.

A database that provides both can support HTAP workloads more effectively.

---

# 🧱 20. Compute-Storage Separation

This is one of TiDB's most important architectural principles.

## 20.1 Traditional coupled architecture

In a coupled architecture, computing and storage responsibilities are tightly connected.

Conceptually:

```text
       Database Server
       ---------------
       SQL Processing
       Data Storage
       ---------------
```

Increasing SQL capacity may also involve changing the storage machine.

## 20.2 Separated architecture

TiDB separates SQL computation from storage.

```text
          SQL COMPUTE
        ---------------
        |             |
        v             v
      TiDB 1        TiDB 2
        |             |
        ---------------
               |
               v
          DISTRIBUTED
            STORAGE
               |
        ----------------
        |      |       |
        v      v       v
      TiKV 1 TiKV 2  TiKV 3
```

## 20.3 Why is this beneficial?

Suppose:

- The data size is manageable.
- SQL traffic increases significantly.

You may need more TiDB Server instances without increasing the number of TiKV nodes immediately.

Alternatively:

- SQL traffic remains similar.
- Storage volume grows.

You may need additional TiKV capacity.

## 20.4 Independent scaling

| Problem | Potential scaling direction |
|---|---|
| SQL processing bottleneck | Add TiDB Server capacity |
| Transactional storage capacity | Add TiKV capacity |
| Analytical workload growth | Add TiFlash capacity |
| Connection management demand | Scale or tune routing/proxy layer |

Scaling must be based on measurements, not guesses.

## 20.5 Does independent scaling mean zero coordination?

No.

The components still communicate.

Adding TiKV nodes can trigger Region scheduling and rebalancing.

Adding TiFlash nodes may require replica placement and data movement.

Independent scaling means the layers can be adjusted separately—not that they have no operational dependencies.

---

# 💻 21. TiDB Deployment — Understanding a Local Cluster

Enough theory for a moment.

Let's run the database. 😎

## 21.1 Deployment options

TiDB can be used through:

1. TiDB Cloud.
2. Self-managed deployment.
3. Local TiUP Playground.
4. Kubernetes deployment.

For learning architecture, a local Playground is a convenient starting point.

## 21.2 What is TiUP?

TiUP is the package and cluster management tool used in the TiDB ecosystem.

It can help manage TiDB components and clusters.

TiUP includes different components for local playground usage and cluster operations.

## 21.3 What is TiUP Playground?

TiUP Playground starts a local test cluster.

It is designed for learning and development, not production deployment.

A default Playground cluster can start:

- One TiDB instance.
- One TiKV instance.
- One PD instance.
- One TiFlash instance.

The exact components and versions depend on the command and installed release.

## 21.4 System requirements

The official quick-start documentation recommends approximately:

- 4 CPU cores.
- 10 GiB of memory.

These are recommendations for the documented local environment, not universal minimums for every deployment.

Close unnecessary applications if your machine has limited memory.

## 21.5 Install TiUP on Linux

Follow the current official installation instructions.

The general installation pattern is:

```bash
curl --proto '=https' --tlsv1.2 -sSf \
https://tiup.io/install.sh | sh
```

This executes the official installation script.

Only execute installation scripts from trusted official sources.

After installation, initialize the environment using the shell profile path shown by the installer.

For example:

```bash
source ~/.bashrc
```

If you use Fish, use the appropriate Fish configuration or environment setup rather than blindly sourcing a Bash file.

Check the installation:

```bash
tiup --version
```

## 21.6 Start the local cluster

```bash
tiup playground
```

The first run may download the required components.

After startup, the output provides connection details.

A common local SQL endpoint is:

```text
127.0.0.1:4000
```

The Dashboard commonly uses a local PD endpoint.

Use the actual endpoints printed by your Playground startup output.

## 21.7 Start a specified version

To test a specific release:

```bash
tiup playground v8.5.8
```

Use a version supported by the official release documentation and available through TiUP.

Pinning a version makes your learning environment more reproducible.

## 21.8 Start multiple instances

For example:

```bash
tiup playground v8.5.8 \
  --db 2 \
  --pd 3 \
  --kv 3
```

This creates a local simulated cluster with multiple instances of the selected components.

However, running several processes on one physical machine does not provide genuine machine-level fault isolation.

If the physical machine crashes, every local process may become unavailable.

## 21.9 Connect using the MySQL client

If the MySQL client is installed:

```bash
mysql --comments \
  --host 127.0.0.1 \
  --port 4000 \
  -u root
```

Use the username and authentication configuration provided by your environment.

## 21.10 Verify the connection

Run:

```sql
SELECT VERSION();
```

Then:

```sql
SHOW DATABASES;
```

If these commands return results, your SQL connection is working.

## 21.11 Create a database

```sql
CREATE DATABASE tidb_learning;
```

Select it:

```sql
USE tidb_learning;
```

## 21.12 Create a table

```sql
CREATE TABLE students (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    city VARCHAR(100)
);
```

## 21.13 Insert records

```sql
INSERT INTO students
(name, age, city)
VALUES
('Aman', 20, 'Varanasi'),
('Riya', 21, 'Delhi'),
('Rahul', 19, 'Jaipur');
```

## 21.14 Read records

```sql
SELECT *
FROM students;
```

## 21.15 Inspect indexes

```sql
SHOW INDEXES FROM students;
```

## 21.16 Inspect the execution plan

```sql
EXPLAIN
SELECT *
FROM students
WHERE id = 1;
```

## 21.17 Stop the Playground

Use the supported Playground shutdown procedure for your installed TiUP version.

If the Playground was started interactively, follow its displayed shutdown instructions.

Do not kill random processes or delete data directories while the cluster is running.

---

# 🔬 22. Practical Architecture Lab

Now let's connect the components to real observations.

## Lab 1 — Identify the database version

Execute:

```sql
SELECT VERSION();
```

**Question:** Which TiDB version is running?

**Why it matters:** Database behavior and feature support depend on version.

## Lab 2 — Identify databases

```sql
SHOW DATABASES;
```

**Question:** Which databases are available?

## Lab 3 — Create a table

```sql
CREATE DATABASE architecture_lab;

USE architecture_lab;

CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);
```

## Lab 4 — Insert data

```sql
INSERT INTO products
VALUES
(101, 'Laptop', 55000.00),
(102, 'Keyboard', 1500.00),
(103, 'Mouse', 800.00);
```

## Lab 5 — Query data

```sql
SELECT *
FROM products;
```

## Lab 6 — Inspect the query plan

```sql
EXPLAIN
SELECT *
FROM products
WHERE product_id = 101;
```

**Question:** Which access path does the optimizer select?

## Lab 7 — Add a secondary index

```sql
CREATE INDEX idx_product_name
ON products(product_name);
```

Inspect it:

```sql
SHOW INDEXES FROM products;
```

## Lab 8 — Inspect the cluster

Where available, use the TiDB Dashboard to examine:

- TiDB instances.
- TiKV instances.
- PD instances.
- Region information.
- SQL statements.
- Cluster health.

## Lab 9 — Observe TiFlash

If TiFlash is running, configure a replica for the test table:

```sql
ALTER TABLE products
SET TIFLASH REPLICA 1;
```

Then inspect its replica status through the supported system metadata and Dashboard.

Remember that replica creation and synchronization take time.

A successful DDL statement does not mean the replica is immediately ready.

## Lab 10 — Explain the architecture

Without looking at the notes, explain this diagram:

```text
Application
    |
    v
TiDB Server
    |
    +------> TiKV
    |
    +------> TiFlash
    |
    v
PD coordinates the cluster
```

Your explanation must cover:

- SQL processing.
- Transactional storage.
- Analytical storage.
- Region placement.
- Replication.
- Timestamp allocation.

---

# 🧯 23. Architecture Troubleshooting

Understanding architecture also means knowing what happens when a component fails.

## 23.1 TiDB Server unavailable

Symptoms:

- Applications cannot connect to that TiDB instance.
- SQL requests through that endpoint fail.

Possible response:

- Check the process.
- Check network connectivity.
- Check load-balancer health.
- Use another healthy TiDB instance if the deployment supports it.

Remember: TiDB Server does not hold the primary persistent application dataset.

## 23.2 TiKV node unavailable

Possible effects:

- Some Region replicas become unavailable.
- Reads or writes may be affected.
- Operations may continue if the relevant Region groups retain quorum.

Investigate:

- Node health.
- Region health.
- Raft quorum.
- Disk health.
- Network connectivity.

## 23.3 PD unavailable

PD coordinates cluster metadata and scheduling.

A highly available PD cluster can tolerate a minority failure while maintaining quorum.

If PD loses quorum, coordination operations may be affected.

The exact impact depends on the operation and the existing cluster state.

## 23.4 TiFlash unavailable

Transactional writes in TiKV are designed not to depend on TiFlash being available as an ordinary voting replica.

However, analytical queries requiring TiFlash may be affected or need another execution path.

## 23.5 Network failure

Distributed databases rely on network communication.

Network failures can affect:

- SQL requests.
- Storage requests.
- Raft replication.
- PD communication.
- TiFlash replication.

Never assume a network issue is equivalent to a process crash.

A machine can still be running while being unreachable.

## 23.6 TSO latency

If timestamp allocation becomes slow, transaction startup and commit workflows that require timestamps can be affected.

Investigate:

- PD health.
- Network latency.
- TSO-related metrics.
- Cluster resource usage.

## 23.7 Slow SQL

Possible causes:

- Missing index.
- Poor execution plan.
- Large scan.
- Expensive join.
- Data skew.
- Network overhead.
- Hotspot.
- Resource saturation.

Start with `EXPLAIN` and `EXPLAIN ANALYZE`, then inspect the cluster.

---

# 🎓 24. Interview Preparation

These questions check whether you understand the architecture rather than merely remembering terminology.

## Distributed database fundamentals

**Q1. What is a distributed database?**

A database system that distributes computing, storage, or both across multiple connected machines.

**Q2. What is horizontal scaling?**

Increasing system capacity by adding more machines.

**Q3. What is vertical scaling?**

Increasing the resources of an existing machine.

**Q4. What is a cluster?**

A group of connected nodes working together.

**Q5. What is replication?**

Maintaining multiple copies of data.

## TiDB architecture

**Q6. What is TiDB?**

An open-source distributed SQL database developed by PingCAP.

**Q7. What are the three main TiDB components?**

TiDB Server, TiKV Server, and PD Server.

**Q8. What does TiDB Server do?**

It processes SQL, optimizes queries, and coordinates execution.

**Q9. What does TiKV do?**

It provides distributed transactional key-value storage.

**Q10. What does PD do?**

It manages cluster metadata, scheduling, and timestamp allocation.

**Q11. What is TiFlash?**

A columnar analytical storage engine that maintains replicas of TiKV data.

**Q12. What is TiProxy?**

A proxy for managing client connections to TiDB Server instances.

## Distributed storage

**Q13. What is a Region?**

A continuous key range in TiKV.

**Q14. What is a Store?**

A storage instance managed by a TiKV Server.

**Q15. What is Region splitting?**

Dividing a large key range into smaller Regions.

**Q16. What is Raft?**

A consensus algorithm used for replicated data coordination.

**Q17. What is Multi-Raft?**

An architecture in which many independent Raft groups manage different Regions.

**Q18. What is quorum?**

A majority of voting replicas.

## Transaction architecture

**Q19. What is MVCC?**

Multi-Version Concurrency Control, which maintains multiple versions of data.

**Q20. What is TSO?**

Timestamp Oracle, a service that allocates transaction timestamps.

**Q21. What is 2PC?**

Two-Phase Commit, a protocol for coordinating distributed transactions.

**Q22. What is a learner replica?**

A replica that receives replicated log entries without participating as an ordinary voting member.

## Query processing

**Q23. What is an AST?**

Abstract Syntax Tree, a tree representation of a parsed statement.

**Q24. What is a query optimizer?**

The component that selects an execution strategy.

**Q25. What is predicate pushdown?**

Moving filtering operations closer to the data source.

**Q26. What is a coprocessor?**

A component that performs supported computations near the storage layer.

**Q27. Why use columnar storage?**

It can reduce unnecessary data reading for analytical queries that access selected columns.

---

# 📖 25. TiDB Module 01 Glossary

| Term | Meaning |
|---|---|
| Database | Organized system for storing and retrieving information |
| Distributed system | Multiple machines cooperating over a network |
| Node | Individual system participant |
| Cluster | Group of connected nodes |
| Horizontal scaling | Adding machines |
| Vertical scaling | Increasing resources on existing machines |
| Replication | Maintaining multiple copies of data |
| Fault tolerance | Ability to survive supported failures |
| Consistency | Correctness of data operations under defined guarantees |
| TiDB | Distributed SQL database |
| PingCAP | TiDB's developer |
| TiDB Server | SQL computing layer |
| TiKV | Distributed transactional key-value storage |
| PD | Placement Driver |
| TiFlash | Columnar analytical storage |
| TiProxy | Connection proxy |
| SQL | Structured Query Language |
| MySQL protocol | Client-server communication protocol used by MySQL-compatible clients |
| RPC | Remote Procedure Call |
| gRPC | Remote procedure call framework |
| Key-value | Storage model based on key-value pairs |
| RocksDB | Embedded persistent key-value storage engine |
| LSM tree | Log-Structured Merge Tree |
| MemTable | In-memory write structure |
| SSTable | Sorted String Table |
| WAL | Write-Ahead Log |
| Store | TiKV storage instance |
| Region | Continuous range of keys in TiKV |
| Peer | Replica of a Region |
| Raft | Consensus algorithm |
| Raft group | Group of replicas coordinating through Raft |
| Leader | Raft member coordinating replication |
| Follower | Raft member replicating the leader's log |
| Quorum | Majority of voting replicas |
| Multi-Raft | Many independent Raft groups |
| MVCC | Multi-Version Concurrency Control |
| Snapshot | Consistent view of data at a logical timestamp |
| GC | Garbage Collection |
| Safe point | Timestamp boundary for historical-version retention |
| TSO | Timestamp Oracle |
| ACID | Atomicity, Consistency, Isolation, Durability |
| Transaction | Logical group of database operations |
| 2PC | Two-Phase Commit |
| Optimistic transaction | Transaction that detects conflicts during commit processing |
| Pessimistic transaction | Transaction that coordinates conflicting operations using locks |
| AST | Abstract Syntax Tree |
| Query plan | Strategy used to execute SQL |
| Optimizer | Component choosing an execution strategy |
| Coprocessor | Storage-side computation component |
| Predicate pushdown | Moving filters closer to data |
| OLTP | Online Transaction Processing |
| OLAP | Online Analytical Processing |
| HTAP | Hybrid Transactional and Analytical Processing |
| TiUP | TiDB package and cluster management tool |
| TiDB Playground | Local test-cluster deployment tool |

---

# ✅ 26. Module 01 Completion Checklist

Do not mark a topic complete just because you read its heading.

Try explaining it without looking.

## Distributed database foundations

- [ ] I understand what a database server is.
- [ ] I understand nodes and clusters.
- [ ] I can explain vertical scaling.
- [ ] I can explain horizontal scaling.
- [ ] I understand replication.
- [ ] I understand fault tolerance.
- [ ] I can explain distributed SQL.

## TiDB architecture

- [ ] I understand TiDB's design goals.
- [ ] I can draw the architecture.
- [ ] I understand compute-storage separation.
- [ ] I understand TiDB Server.
- [ ] I understand TiKV.
- [ ] I understand PD.
- [ ] I understand TiFlash.
- [ ] I understand TiProxy.

## Distributed storage

- [ ] I understand key-value storage.
- [ ] I understand RocksDB.
- [ ] I understand LSM trees.
- [ ] I understand MemTables and SSTables.
- [ ] I understand Regions.
- [ ] I understand Stores and Peers.
- [ ] I understand Region splitting.
- [ ] I understand Raft.
- [ ] I understand Multi-Raft.
- [ ] I can calculate quorum.

## Transaction architecture

- [ ] I understand ACID.
- [ ] I understand MVCC.
- [ ] I understand snapshots.
- [ ] I understand garbage collection.
- [ ] I understand safe points.
- [ ] I understand TSO.
- [ ] I understand optimistic transactions.
- [ ] I understand pessimistic transactions.
- [ ] I understand 2PC.
- [ ] I understand Async Commit and 1PC conceptually.

## SQL execution

- [ ] I understand SQL parsing.
- [ ] I understand AST.
- [ ] I understand semantic analysis.
- [ ] I understand query optimization.
- [ ] I understand physical planning.
- [ ] I understand distributed execution.
- [ ] I understand coprocessors.
- [ ] I understand predicate pushdown.

## Practical work

- [ ] I have started TiDB Playground.
- [ ] I have connected using a MySQL client.
- [ ] I have created a database.
- [ ] I have created tables.
- [ ] I have inserted records.
- [ ] I have inspected indexes.
- [ ] I have used EXPLAIN.
- [ ] I have explored the Dashboard.
- [ ] I can explain the complete SQL request lifecycle.

---

# 🏁 Module 01 — Final Engineering Challenge

Time to check whether the architecture has actually entered your brain. 😂❤️

## Challenge Scenario

Imagine an e-commerce application.

A customer executes:

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 101;
```

The transaction also credits another account.

Meanwhile:

- The records are distributed across multiple TiKV Regions.
- Each Region has replicated peers.
- One TiKV node suddenly becomes unavailable.
- The transaction needs timestamps.
- The database must preserve transaction correctness.
- The application expects a result.

### Explain the complete journey.

Your explanation must cover:

1. How the application connects to TiDB.
2. How TiDB parses the SQL.
3. How the query optimizer creates an execution plan.
4. How TiDB determines the required storage keys.
5. How TiKV identifies the relevant Regions.
6. How Region leaders coordinate writes.
7. How Raft replicates changes.
8. Why quorum matters.
9. How TSO provides transaction timestamps.
10. How MVCC manages record versions.
11. How 2PC coordinates the distributed transaction.
12. What happens when one node fails.
13. How the final result returns to the application.

If you can explain all thirteen steps, you have understood the core architecture.

---

# ❤️ A Final Note

One last thing before we close this module.

Distributed databases become difficult when we study their components as unrelated names.

So always connect them:

```text
                  APPLICATION
                       |
                       v
                  TiDB SERVER
                       |
              SQL + QUERY PLAN
                       |
                       v
                     TiKV
                       |
                 KEY / VALUE
                       |
                       v
                    REGIONS
                       |
                       v
                  RAFT GROUPS
                       |
                       v
                 REPLICATED DATA

                       ^
                       |
                       PD
          Metadata + Scheduling + TSO

                       |
                       v
                    TiFlash
              Analytical Replicas
```

Keep these relationships in your mind.

- TiDB understands SQL.
- TiKV stores transactional data.
- PD coordinates the cluster.
- Raft maintains replicated state.
- Regions divide the key space.
- MVCC maintains multiple versions.
- TSO provides transaction timestamps.
- 2PC coordinates distributed commits.
- TiFlash provides columnar analytical storage.

And remember:

> 🌱 Don't rush to know everything.
>
> 🧠 Understand one mechanism properly.
>
> 🔍 Ask why it exists.
>
> 🛠️ Experiment with it.
>
> ❤️ Make mistakes in your test environment and learn from them.
>
> 🚀 That is how an engineer grows.

**Module 01 complete: TiDB Foundations & Architecture.**
