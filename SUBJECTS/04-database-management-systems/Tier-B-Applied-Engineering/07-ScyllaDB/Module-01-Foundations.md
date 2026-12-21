# 🦂 ScyllaDB — Module 01
## Foundations & Architecture

> 🌱 From understanding databases to understanding how ScyllaDB works internally.
>
> **Difficulty:** Beginner → Intermediate  
> **Track:** Distributed Database Engineering  
> **Technology:** ScyllaDB  
> **Query Language:** CQL  
> **Primary Language for Labs:** CQL and Python  
> **Learning Objective:** Understand the architecture, internal components, data distribution, storage engine, and execution model of ScyllaDB.

---

# 🌸 MODULE 01 — THE BEGINNING

## 🧭 What are we actually learning?

Before touching ScyllaDB, imagine you're building a messaging application.

Your application has:

- 100,000 registered users.
- 20,000 active conversations.
- Millions of messages.
- Users sending messages simultaneously.
- Users opening conversations from different countries.
- Servers occasionally crashing.
- Network connections sometimes failing.

Where will all this information live?

How will the application find a particular message?

What happens if one database server crashes?

How can multiple servers cooperate without becoming confused?

How can the database handle thousands of requests without making users wait?

These are database engineering problems.

ScyllaDB provides an architecture designed to address many of these challenges.

By the end of this module, you should understand the major ideas behind its design.

## 🗺️ Module roadmap

| Chapter | Topic | What you will understand |
|---|---|---|
| 00 | Learning foundations | What we are building and why |
| 01 | Database fundamentals | Databases, SQL, NoSQL, distributed systems |
| 02 | Wide-column databases | Partitions, rows, columns, access patterns |
| 03 | Introduction to ScyllaDB | Purpose, capabilities, design philosophy |
| 04 | Cluster architecture | Nodes, clusters, peers, datacenters |
| 05 | Shard-per-core architecture | Shards, CPU cores, Seastar, asynchronous execution |
| 06 | Data distribution | Partition keys, tokens, tablets, vNodes |
| 07 | Replication | Replicas, replication factor, failure domains |
| 08 | Consistency | Eventual consistency, consistency levels, quorum |
| 09 | CQL foundations | Keyspaces, tables, data types, primary keys |
| 10 | Storage engine | Commit log, Memtable, SSTable, LSM tree |
| 11 | Read and write paths | How requests travel through the database |
| 12 | Distributed coordination | Gossip, Raft, schema coordination |
| 13 | Query architecture | Drivers, coordinators, request routing |
| 14 | Performance foundations | Throughput, latency, hot partitions, bottlenecks |
| 15 | Local installation | Docker, CQL Shell, cluster inspection |
| 16 | Practical laboratory | Build and explore a working database |
| 17 | Troubleshooting | Understand common beginner mistakes |
| 18 | Engineering exercises | Apply what you learned |
| 19 | Interview preparation | Test your conceptual understanding |
| 20 | Final assessment | Verify module completion |

---

# 🧱 CHAPTER 01 — DATABASE FUNDAMENTALS

## 1.1 What is a database?

A database is an organized system for storing, retrieving, updating, and managing information.

Think about your college.

The college needs to maintain information about:

- Students.
- Teachers.
- Subjects.
- Attendance.
- Examination results.
- Fees.
- Departments.

Imagine storing everything in hundreds of random text files.

One file contains student names, another contains attendance, another contains fees, and nobody remembers which file is correct.

Congratulations! You have created a data-management disaster. 😂

A database solves this by organizing information and providing controlled ways to access it.

### What does a Database Management System do?

A Database Management System (DBMS) is software responsible for managing a database.

Its responsibilities include:

1. Storing information.
2. Retrieving information.
3. Updating information.
4. Deleting information.
5. Controlling concurrent access.
6. Enforcing data rules.
7. Managing durability.
8. Handling failures.
9. Providing security mechanisms.

**Concurrent access** means multiple users or applications can access the database at the same time.

For example, 500 students may open their examination results simultaneously.

The DBMS must manage those requests without corrupting the data.

### Database vs DBMS

| Database | DBMS |
|---|---|
| Organized collection of information | Software that manages the information |
| Contains stored records | Provides operations to manage records |
| Example: Student records | Example: PostgreSQL software |

A simple analogy:

- Database = Library books.
- DBMS = Library management system.
- User = Student searching for a book.

The library management system knows where books are stored and how they can be borrowed.

---

## 1.2 What is a relational database?

A relational database organizes information into tables.

Each table contains rows and columns.

Consider a student table:

### `students`

| student_id | name | branch | semester |
|---:|---|---|---:|
| 101 | Aman | CSE | 3 |
| 102 | Rahul | ECE | 3 |
| 103 | Sneha | IT | 3 |
| 104 | Priya | CSE | 3 |

Let's understand the terminology.

**Table:** A structured collection of related records.

**Row:** One complete record.

**Column:** One property of a record.

**Schema:** The definition of how data is organized, including tables, columns, data types, and constraints.

For example, the schema might say:

- `student_id` must be an integer.
- `name` must be text.
- `semester` must be an integer.

### Relationships

Relational databases can connect tables through relationships.

For example:

`students`

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Rahul |

`attendance`

| attendance_id | student_id | subject | status |
|---:|---:|---|---|
| 1 | 101 | DBMS | Present |
| 2 | 101 | DSA | Present |
| 3 | 102 | DBMS | Absent |

Here, `student_id` connects attendance records with students.

A relational database can use a JOIN operation to combine related records.

Example:

```sql
SELECT
    students.name,
    attendance.subject,
    attendance.status
FROM students
JOIN attendance
ON students.student_id = attendance.student_id;
```

The JOIN operation combines information from multiple tables based on a relationship.

### When are relational databases useful?

They are particularly useful when applications require:

- Complex relationships.
- Multi-table transactions.
- Flexible filtering.
- Joins.
- Referential integrity.
- Structured business records.

Examples include banking applications, accounting systems, inventory systems, and many traditional web applications.

---

## 1.3 What is NoSQL?

NoSQL refers to a family of database systems that use data models beyond the traditional relational approach.

The name is commonly interpreted as "Not Only SQL."

Important clarification:

**NoSQL does not mean that every NoSQL database rejects SQL-like query languages.**

ScyllaDB supports CQL, a SQL-like language.

The important difference is its underlying data model and query architecture.

### Main categories of NoSQL databases

| Category | How information is organized | Example |
|---|---|---|
| Key-value | Key mapped to a value | Redis |
| Document | JSON-like documents | MongoDB |
| Wide-column | Partitioned rows and columns | ScyllaDB |
| Graph | Nodes and relationships | Neo4j |
| Vector | Numerical vector representations | Milvus |

Let's understand each one.

### A. Key-value database

Imagine a dictionary:

```text
"name"     -> "Aman"
"age"      -> 20
"branch"   -> "CSE"
```

You provide a key, and the database returns its associated value.

This is useful for caching, sessions, and simple key-based lookups.

### B. Document database

A document database stores structured documents.

Example:

```json
{
  "user_id": 101,
  "name": "Aman",
  "branch": "CSE",
  "skills": [
    "Python",
    "C++",
    "SQL"
  ]
}
```

This is useful when records contain flexible or nested structures.

### C. Wide-column database

A wide-column database organizes information around partitions and rows.

ScyllaDB belongs to this category.

It is designed for distributed data storage and query patterns where efficient access to partitioned data is important.

### D. Graph database

A graph database represents information using:

- Nodes: Entities.
- Edges: Relationships.
- Properties: Additional information.

For example:

```text
Aman ---- FRIEND_OF ---- Rahul
  |
  |
  STUDIES
  |
  v
 CSE
```

This is useful when relationships are the primary focus.

### E. Vector database

A vector database stores numerical representations called embeddings.

For example:

```text
"Database engineering"
        |
        v
Embedding model
        |
        v
[0.12, 0.87, 0.34, -0.21]
```

These vectors can be compared to find semantically similar information.

Vector databases are particularly useful in AI retrieval systems.

---

## 1.4 Why do distributed databases exist?

Let's say your application has one database server.

```text
             APPLICATION
                  |
                  v
             DATABASE
             SERVER A
```

Initially, everything works.

But your application grows.

Now you have:

- More users.
- More requests.
- More stored records.
- More concurrent operations.

Eventually, Server A may become overloaded.

### What is a bottleneck?

A bottleneck is a component that limits the performance of the entire system.

For example:

```text
Application: Can send 100,000 requests/second

Database server: Can process 20,000 requests/second
```

The database becomes the bottleneck.

The application may be capable of sending more requests, but the database cannot process them quickly enough.

### Solution 1: Vertical scaling

Vertical scaling means increasing the resources of one server.

For example:

```text
Before:

4 CPU cores
16 GB RAM

After:

32 CPU cores
128 GB RAM
```

This can increase capacity.

However, one machine still has physical and economic limits.

### Solution 2: Horizontal scaling

Horizontal scaling means adding more machines.

```text
                 APPLICATION
                      |
                      v
              DATABASE CLUSTER
                      |
          +-----------+-----------+
          |           |           |
        NODE A      NODE B      NODE C
```

Instead of depending on one machine, the application uses a cluster of machines.

The workload and data can be distributed across them.

### Vertical vs horizontal scaling

| Feature | Vertical scaling | Horizontal scaling |
|---|---|---|
| Meaning | Increase one machine's resources | Add more machines |
| CPU | Upgrade CPU | Add nodes |
| RAM | Add memory | Add nodes with memory |
| Complexity | Often simpler initially | Requires distributed coordination |
| Limit | Hardware limits | Cluster and workload limits |
| Example | 8 cores → 32 cores | 2 nodes → 5 nodes |

### Why is horizontal scaling difficult?

Adding machines is not enough.

You must solve several problems:

1. Which machine stores a record?
2. What happens when a machine fails?
3. How are multiple copies maintained?
4. How do machines communicate?
5. How do you avoid conflicting updates?
6. How do you redistribute data when adding machines?

These problems belong to distributed systems engineering.

And this is where ScyllaDB becomes interesting.

---

# 🧩 CHAPTER 02 — WIDE-COLUMN DATABASES

## 2.1 Understanding the wide-column model

Let's imagine a messaging application.

It stores messages:

| conversation_id | message_id | sender | message |
|---|---|---|---|
| 100 | 1 | Aman | Hello |
| 100 | 2 | Rahul | Hi |
| 100 | 3 | Aman | How are you? |
| 200 | 1 | Priya | Good morning |
| 200 | 2 | Aman | Morning! |

We can organize messages by conversation.

```text
CONVERSATION 100
  |
  +-- Message 1
  +-- Message 2
  +-- Message 3

CONVERSATION 200
  |
  +-- Message 1
  +-- Message 2
```

This grouping is called a partition.

A partition is a collection of rows that share the same partition-key value.

The partition is a fundamental concept in ScyllaDB.

## 2.2 What is a partition key?

A partition key determines which partition a row belongs to.

Suppose the primary key is:

```sql
PRIMARY KEY (conversation_id, message_id)
```

Then:

- `conversation_id` is the partition key.
- `message_id` is the clustering column.

All records with the same `conversation_id` belong to the same logical partition.

Example:

```text
conversation_id = 100
    |
    +-- message_id = 1
    +-- message_id = 2
    +-- message_id = 3

conversation_id = 200
    |
    +-- message_id = 1
    +-- message_id = 2
```

### Why is this important?

Because the partition key helps determine where data is located in the distributed cluster.

If your application knows the partition key, ScyllaDB can identify the relevant data location.

### An everyday analogy

Imagine a college library.

Every book has a department shelf:

```text
CSE Shelf
   |
   +-- Book A
   +-- Book B
   +-- Book C

ECE Shelf
   |
   +-- Book D
   +-- Book E
```

The department tells us which shelf to visit.

The book identifier helps us find the exact book on that shelf.

In this analogy:

- Department = Partition key.
- Book identifier = Clustering column.

## 2.3 What is a clustering column?

A clustering column controls how rows are ordered within a partition.

Example:

```sql
PRIMARY KEY (conversation_id, message_time)
```

Here:

- `conversation_id` determines the partition.
- `message_time` determines the order of records inside that partition.

Imagine:

```text
Conversation 100

10:00 -> Hello
10:05 -> How are you?
10:10 -> Let's study
10:15 -> Goodbye
```

The messages belong to one conversation and are organized by time.

This makes time-range queries natural.

## 2.4 Composite partition key

Sometimes one column does not provide sufficient distribution.

You can combine multiple columns into a partition key.

Example:

```sql
PRIMARY KEY ((user_id, activity_date), event_time)
```

Here:

```text
Partition key:
    user_id + activity_date

Clustering column:
    event_time
```

The double parentheses indicate a composite partition key.

For example:

```text
(user_id = 101, date = 2026-12-21)
```

is one partition.

```text
(user_id = 101, date = 2026-12-22)
```

is another partition.

This technique is commonly called bucketing.

### Why use bucketing?

Suppose one user generates 10 million events over several years.

If every event belongs to the same partition, the partition may grow excessively large.

Instead, divide the data into daily partitions.

```text
User 101
   |
   +-- 21 December partition
   |      +-- Events
   |
   +-- 22 December partition
   |      +-- Events
   |
   +-- 23 December partition
          +-- Events
```

This limits partition growth.

But the bucket size must be chosen according to the actual write rate and query patterns.

## 2.5 Why query-driven data modeling matters

Traditional relational design often begins with entities and their relationships.

ScyllaDB data modeling places much more emphasis on how the application will query the data.

Imagine your application requires:

1. Find messages by conversation.
2. Find messages by sender.
3. Find the latest messages.
4. Find messages in a time range.

A single table may not efficiently support every access pattern.

You may need multiple tables containing overlapping information.

This is called denormalization.

We will implement this design in the practical section.

## 2.6 What is a hot partition?

A hot partition is a partition receiving disproportionately high traffic.

Example:

```text
                 APPLICATION
                      |
                      v
              PARTITION: GLOBAL
                      |
          +-----------+-----------+
          |           |           |
       Request     Request     Request
       Request     Request     Request
       Request     Request     Request
```

All operations target the same logical partition.

This can concentrate work on a limited set of resources.

A well-designed partition key distributes requests more evenly.

**Important:** A hot partition is not simply a large partition. A partition can be large without receiving heavy traffic, and a small partition can become hot if it receives intense traffic.

---

# 🦂 CHAPTER 03 — INTRODUCTION TO SCYLLADB

## 3.1 What is ScyllaDB?

ScyllaDB is a distributed wide-column NoSQL database designed for high-throughput and low-latency workloads.

Let's decode the terminology.

**Distributed:** Multiple nodes cooperate to store and process information.

**Wide-column:** Data is organized using partitioned rows and columns.

**High throughput:** The system can process a large number of operations per unit of time.

**Low latency:** Individual operations can complete quickly.

ScyllaDB is compatible with the Cassandra Query Language ecosystem and supports CQL.

It also provides ScyllaDB-specific capabilities and optimizations.

## 3.2 Why was ScyllaDB developed?

ScyllaDB was designed to address performance and resource-efficiency challenges in large-scale distributed database workloads.

Its architecture uses:

- C++ implementation.
- Seastar asynchronous framework.
- Shard-per-core execution.
- Shared-nothing principles.
- Distributed data placement.
- Replication.
- LSM-based storage.

Let's understand these one by one.

### C++

ScyllaDB is implemented primarily in C++.

C++ provides low-level control over memory, CPU usage, and system resources.

This makes it suitable for systems software where performance and resource management are important.

### Seastar

Seastar is an asynchronous C++ framework used by ScyllaDB.

It provides:

- Event-driven execution.
- Asynchronous I/O.
- Shard-based execution.
- Efficient CPU utilization.
- Communication between shards.

We will understand its role in the architecture shortly.

### Shard-per-core

ScyllaDB divides execution work into shards associated with CPU cores.

This reduces unnecessary sharing and coordination between execution units.

### Shared-nothing

Execution units own their resources instead of continuously competing for shared mutable structures.

### Distributed data placement

Data is distributed across nodes and shards.

### Replication

Multiple copies of data can exist on different nodes to tolerate failures.

### LSM-based storage

The storage engine uses memory structures and immutable disk files to support efficient writes.

---

## 3.3 ScyllaDB vs Apache Cassandra

ScyllaDB and Apache Cassandra share important design concepts.

Both use:

- CQL.
- Partition keys.
- Clustering columns.
- Keyspaces.
- Replication.
- Consistency levels.
- SSTables.
- Distributed data placement.

However, they are not identical implementations.

| Area | ScyllaDB | Apache Cassandra |
|---|---|---|
| Implementation | Primarily C++ | Java |
| Execution model | Seastar-based asynchronous model | JVM-based architecture |
| CPU architecture | Shard-per-core design | Thread-based execution architecture |
| Data model | Cassandra-compatible wide-column model | Wide-column model |
| Query language | CQL | CQL |
| Driver optimization | ScyllaDB-aware shard routing available | Cassandra driver ecosystem |
| Storage concepts | LSM and SSTables | LSM and SSTables |

### What does compatibility mean?

Compatibility means that systems support certain common interfaces or behaviors.

It does not mean every feature, extension, configuration, or operational procedure is identical.

Always verify compatibility when migrating applications.

---

## 3.4 ScyllaDB deployment types

ScyllaDB can be deployed in different ways.

### A. Single-node development environment

One ScyllaDB instance runs on your machine.

```text
Laptop
  |
  +-- ScyllaDB
```

Useful for:

- Learning CQL.
- Testing schemas.
- Building applications.
- Running small experiments.

It does not provide node-level redundancy.

### B. Standalone deployment

A standalone deployment runs ScyllaDB as an individual database server.

It can serve real applications, but it does not provide the same distributed cluster capabilities as a multi-node deployment.

### C. Cluster deployment

A cluster contains multiple ScyllaDB nodes.

```text
             SCYLLADB CLUSTER
                    |
        +-----------+-----------+
        |           |           |
      NODE A      NODE B      NODE C
```

This enables distributed data placement, replication, and horizontal scaling.

### D. Kubernetes deployment

ScyllaDB can run on Kubernetes using the ScyllaDB Operator.

Kubernetes handles container orchestration, while the Operator manages database-specific lifecycle operations.

We will study production deployment in a later module.

---

# 🏗️ CHAPTER 04 — SCYLLADB CLUSTER ARCHITECTURE

This is the heart of Module 01.

If you understand this chapter, ScyllaDB will stop looking like a collection of mysterious database boxes. 😂

## 4.1 What is a cluster?

A cluster is a group of interconnected ScyllaDB nodes that work together.

Example:

```text
                  APPLICATION
                       |
                       v
                SCYLLADB CLUSTER
                       |
          +------------+------------+
          |            |            |
        NODE A       NODE B       NODE C
          |            |            |
        SHARDS       SHARDS       SHARDS
          |            |            |
        STORAGE      STORAGE      STORAGE
```

The nodes communicate over a network.

They collectively store and process the application's data.

## 4.2 What is a node?

A node is an individual ScyllaDB database instance.

A node has:

- CPU resources.
- Memory.
- Storage.
- Network interfaces.
- Database processes.
- Shards.

For example:

```text
NODE A
  |
  +-- CPU
  |
  +-- RAM
  |
  +-- SSD
  |
  +-- ScyllaDB process
  |
  +-- Network interface
```

A node may run on a physical machine, virtual machine, cloud instance, or supported container environment.

## 4.3 What is a peer?

A peer is another node participating in the cluster.

ScyllaDB uses a peer-to-peer architecture.

This means the cluster does not depend on one permanent central database node for ordinary data operations.

A node can receive a client request and coordinate the operation with the replicas responsible for the relevant data.

### Is every node equal?

At the distributed data layer, ScyllaDB nodes are peers rather than traditional fixed master and slave database roles.

However, different nodes may perform different responsibilities for a particular request.

For example, one node can coordinate a request while other nodes serve the relevant replicas.

## 4.4 What is a datacenter?

A datacenter is a logical grouping of database nodes.

It may represent:

- A physical datacenter.
- A cloud region.
- A deployment location.
- A defined infrastructure failure domain.

Example:

```text
                  CLUSTER
                     |
          +----------+----------+
          |                     |
      DATACENTER A          DATACENTER B
          |                     |
      +---+---+             +---+---+
      |       |             |       |
    NODE A  NODE B        NODE C  NODE D
```

Datacenter information is important when configuring replication.

It helps the database place replicas across different infrastructure locations.

## 4.5 What is a rack?

A rack is a logical or physical grouping of nodes within a datacenter.

In ScyllaDB topology, rack awareness helps distribute replicas across different failure domains.

A failure domain is a group of infrastructure components that may fail together.

For example:

- One physical rack.
- One power circuit.
- One network switch.
- One availability zone.

If all replicas are placed in one failure domain, a single infrastructure failure could affect all copies.

Distributing replicas across failure domains improves resilience.

## 4.6 What is a coordinator?

A coordinator is the node that handles a particular client request and coordinates the work needed to complete it.

Example:

```text
APPLICATION
    |
    v
NODE A
(Coordinator)
    |
    +----------+
    |          |
    v          v
 NODE B      NODE C
 Replica     Replica
```

The coordinator:

1. Receives the request.
2. Identifies the relevant data.
3. Determines which replicas are responsible.
4. Sends the required requests.
5. Collects acknowledgements or results.
6. Applies the requested consistency requirements.
7. Returns the response to the client.

A coordinator is not a permanent primary node.

Different requests may be coordinated by different nodes.

## 4.7 Does every node store all data?

No.

That would waste resources and defeat the purpose of distributed storage.

Data is partitioned and distributed.

Replication creates additional copies according to the keyspace configuration.

For example:

```text
PARTITION A -> NODE 1, NODE 2, NODE 3

PARTITION B -> NODE 2, NODE 3, NODE 4

PARTITION C -> NODE 1, NODE 3, NODE 4
```

The exact placement depends on the cluster's data-distribution mechanism and replication configuration.

## 4.8 Shared-nothing architecture

ScyllaDB uses a shared-nothing execution model.

This means execution units manage their own resources instead of constantly competing for shared mutable data structures.

Imagine four employees.

Bad design:

```text
Employee A ----+
Employee B ----+---- ONE SHARED NOTEBOOK
Employee C ----+
Employee D ----+
```

Everyone wants to write in the same notebook.

They must wait for one another.

Better design:

```text
Employee A ---- Notebook A
Employee B ---- Notebook B
Employee C ---- Notebook C
Employee D ---- Notebook D
```

Each person manages their own work.

If information must move between employees, they communicate explicitly.

This is similar to ScyllaDB's shard-oriented execution model.

### Why is this useful?

It can reduce:

- Lock contention.
- Shared-state coordination.
- Unnecessary synchronization.
- Cross-core interference.

It does not eliminate all communication or coordination. Distributed database operations still require networking, synchronization, and consistency handling.

---

# ⚡ CHAPTER 05 — SHARD-PER-CORE ARCHITECTURE

Now we reach one of ScyllaDB's most important differentiators.

Take a deep breath. 😄

We are going to understand exactly what a shard is.

## 5.1 First, understand CPU cores

A CPU is the processor that executes instructions.

A CPU can contain multiple cores.

For example:

```text
                  CPU
       +--------------------------+
       |                          |
       | Core 0 | Core 1 | Core 2 |
       |                          |
       | Core 3 | Core 4 | Core 5 |
       |                          |
       +--------------------------+
```

Each core can execute instructions independently.

A multi-core CPU can process multiple streams of work concurrently.

## 5.2 What is a thread?

A thread is an execution sequence within a process.

A process is a running program.

A program can create multiple threads to perform work concurrently.

Example:

```text
Database Process
      |
      +-- Thread 1
      |
      +-- Thread 2
      |
      +-- Thread 3
```

Threads may share memory within the same process.

This is useful, but shared memory creates coordination challenges.

## 5.3 What is a lock?

A lock is a synchronization mechanism that controls access to shared resources.

Imagine two threads updating the same object.

```text
Thread A ----+
             |
             v
       Shared Counter
             ^
             |
Thread B ----+
```

If both modify the counter simultaneously without proper synchronization, the result may be incorrect.

A lock can ensure that only one thread accesses the protected resource at a time.

However, locks can introduce waiting and contention.

## 5.4 What is a shard?

A shard is an independent execution unit responsible for a portion of a node's work and data.

ScyllaDB uses a shard-per-core design.

Conceptually:

```text
                 SCYLLADB NODE
                       |
          +------------+------------+
          |            |            |
        SHARD 0      SHARD 1      SHARD 2
          |            |            |
        CORE 0       CORE 1       CORE 2
          |            |            |
        MEMORY       MEMORY       MEMORY
          |            |            |
        DATA         DATA         DATA
```

Each shard has its own execution context and manages its assigned resources.

### What does shard-per-core actually mean?

It means ScyllaDB structures much of its execution around independent shards associated with CPU cores.

Rather than having many threads constantly competing over shared mutable structures, the system attempts to give each shard ownership of its work.

### Is a shard a separate database server?

No.

A shard is an internal execution unit within a ScyllaDB node.

A node contains multiple shards.

A cluster contains multiple nodes.

```text
CLUSTER
  |
  +-- NODE A
  |     +-- SHARD 0
  |     +-- SHARD 1
  |     +-- SHARD 2
  |
  +-- NODE B
  |     +-- SHARD 0
  |     +-- SHARD 1
  |     +-- SHARD 2
```

## 5.5 Why does each shard own data?

Suppose all shards modify the same shared data structure.

They need coordination.

That coordination can become expensive.

ScyllaDB tries to avoid unnecessary sharing by assigning data and execution responsibilities to shards.

This provides several benefits:

- Better CPU utilization.
- Reduced lock contention in critical execution paths.
- More predictable resource ownership.
- Better locality of execution.
- Efficient asynchronous communication.

## 5.6 What is data locality?

Data locality means keeping computation close to the resources or data it needs.

Imagine a worker who has all their required documents on their own desk.

They do not need to walk to another office every five minutes.

Similarly, a shard can perform work on data it owns without constantly communicating with other shards.

This can reduce coordination overhead.

## 5.7 What happens when a request needs another shard?

Sometimes a request requires work that belongs to another shard.

The shards communicate.

This communication is handled through the framework's messaging and scheduling mechanisms.

Therefore:

**Shard-per-core does not mean shards never communicate. It means communication is structured rather than relying on uncontrolled shared-memory access.**

## 5.8 Can a shard use multiple CPU cores?

The shard-per-core design is based on assigning a shard to a CPU core.

Do not assume every deployment's logical CPU layout maps perfectly to physical hardware.

Virtual machines, hyperthreading, CPU affinity, container CPU limits, and hardware topology can affect actual performance.

## 5.9 What is Seastar?

Seastar is an asynchronous C++ framework.

ScyllaDB uses it to build its high-performance execution architecture.

It provides:

- An event-driven programming model.
- Asynchronous I/O.
- Shard management.
- Scheduling.
- Memory management facilities.
- Inter-shard communication.

Think of Seastar as the execution foundation that helps ScyllaDB coordinate work efficiently.

## 5.10 What is asynchronous execution?

Let's use a restaurant example.

### Synchronous behavior

You order food.

The waiter stands beside you and does nothing else until the kitchen finishes preparing it.

Then the waiter takes another order.

This wastes time.

### Asynchronous behavior

You place your order.

The waiter sends it to the kitchen.

While the kitchen prepares your food, the waiter serves other customers.

When your food is ready, the waiter delivers it.

In software, an asynchronous operation allows the program to continue processing other work while waiting for an operation to complete.

Database operations frequently involve waiting for:

- Disk I/O.
- Network responses.
- Other shards.
- Other replicas.

Asynchronous execution helps avoid blocking a thread unnecessarily during such waits.

## 5.11 What is event-driven programming?

An event is something that happens and requires the system to react.

Examples:

- A network packet arrives.
- A disk operation completes.
- A timer expires.
- A client sends a request.

An event-driven system schedules work in response to these events.

Instead of continuously waiting for one operation to finish, the program can process other ready tasks.

## 5.12 What is CPU affinity?

CPU affinity means restricting a process or thread to run on selected CPU cores.

Why would a database care?

Because CPU placement can affect:

- Cache locality.
- Scheduling overhead.
- Resource contention.
- Predictability.

ScyllaDB's architecture makes careful CPU allocation important.

This is one reason production deployment requires more than simply running a container and hoping for the best. 😂

---

# 🧭 CHAPTER 06 — DATA DISTRIBUTION

A distributed database needs a way to decide where a particular partition belongs.

Let's understand how ScyllaDB approaches this.

## 6.1 Why distribute data?

Suppose we store one billion records.

One server may not have enough:

- Disk space.
- Memory.
- CPU capacity.
- Network bandwidth.

We divide the data across nodes.

```text
             ONE LARGE DATASET
                     |
              DISTRIBUTION
                     |
        +------------+------------+
        |            |            |
      NODE A       NODE B       NODE C
      Data A       Data B       Data C
```

This is partitioning and distribution.

## 6.2 Hashing

A hash function transforms an input into a numerical value.

For example:

```text
Input: user_id = 101

        |
        v

   HASH FUNCTION

        |
        v

Token = numerical value
```

The database uses the resulting token as part of its data-placement process.

A token is not the same thing as the original partition key.

It is a numerical representation used for distribution.

## 6.3 Why use hashing?

Imagine you have 100,000 users.

If user IDs are sequential, simply placing records based on their original numerical values could produce undesirable distribution under some partitioning schemes.

Hashing helps spread partition keys across a token space.

A good distribution mechanism aims to avoid concentrating all partitions on one node.

## 6.4 Token space

A token space is the range of possible token values produced by the partitioner.

Historically, Cassandra-compatible systems commonly used a ring-based token model.

Imagine a circle representing the token space.

```text
                   NODE A
                /          \
               /            \
          NODE D            NODE B
               \            /
                \          /
                   NODE C
```

Nodes own portions of the token space.

A partition's token determines the corresponding ownership range.

## 6.5 What are virtual nodes?

A virtual node, or vNode, is a logical token range assigned to a physical database node.

Instead of one node owning one large continuous range, it can own multiple smaller ranges.

For example:

```text
NODE A:
  Range 1
  Range 4
  Range 7

NODE B:
  Range 2
  Range 5
  Range 8

NODE C:
  Range 3
  Range 6
  Range 9
```

This can help distribute ownership and simplify certain forms of balancing.

vNodes are important when understanding traditional ScyllaDB and Cassandra ring architecture.

## 6.6 What are tablets?

Modern ScyllaDB uses tablet-based data distribution.

A tablet is a logical portion of a table's partition space.

Each partition maps deterministically to a tablet.

The tablet has replicas according to the configured replication factor.

Example:

```text
                 TABLE
                   |
        +----------+----------+
        |          |          |
     TABLET A   TABLET B   TABLET C
        |          |          |
      REPLICAS   REPLICAS   REPLICAS
        |          |          |
       NODES      NODES      NODES
```

### Why tablets exist

Imagine you add a new node to your cluster.

Before adding it:

```text
NODE A: 50% data
NODE B: 50% data
```

After adding it, the cluster should distribute data across three nodes.

```text
NODE A: Approximately balanced share
NODE B: Approximately balanced share
NODE C: Approximately balanced share
```

The system must move data while maintaining service availability and respecting replication requirements.

Tablets provide a more flexible unit for moving and balancing data.

## 6.7 Tablet load balancing

ScyllaDB's tablet load-balancing mechanism can move tablets:

- Between nodes.
- Between shards within nodes.

This helps balance storage and workload.

As a table grows, tablets can split so that their data can be managed more flexibly.

The exact behavior depends on the release and configuration.

## 6.8 vNodes vs tablets

| Feature | vNodes | Tablets |
|---|---|---|
| Distribution unit | Token range | Logical table partition-space unit |
| Placement | Node token ownership | Tablet replica placement |
| Rebalancing | Traditional token movement | Tablet migration |
| Granularity | Token-range based | More flexible table-level distribution |
| Role | Traditional architecture | Modern data distribution |

### Important engineering note

Do not assume that every ScyllaDB cluster uses tablets.

Version and configuration matter.

When examining an existing deployment, identify its supported distribution mode before applying architecture assumptions.

## 6.9 What happens when a node is added?

A simplified process:

```text
1. New node joins cluster
          |
          v
2. Cluster recognizes the node
          |
          v
3. Data placement is evaluated
          |
          v
4. Required data movement occurs
          |
          v
5. Load becomes more balanced
```

The exact process depends on the cluster's distribution architecture and operational procedure.

Adding a node is not simply connecting a new computer to the network.

It is a distributed data-management operation.

---

# 🛡️ CHAPTER 07 — REPLICATION AND FAULT TOLERANCE

## 7.1 What is replication?

Replication means maintaining multiple copies of data.

Suppose a partition is stored on Node A.

If Node A fails, the data may become unavailable if no other copy exists.

Instead, maintain copies on multiple nodes.

```text
             PARTITION A
                  |
        +---------+---------+
        |         |         |
      NODE A    NODE B    NODE C
       COPY      COPY      COPY
```

Now the system has multiple replicas.

## 7.2 What is a replica?

A replica is a copy of a partition stored on a node.

For example:

```text
Node A -> Partition 101
Node B -> Partition 101
Node C -> Partition 101
```

Each node holds a replica of the same logical partition.

## 7.3 Replication Factor

Replication Factor (RF) specifies how many replicas should exist for a partition.

| RF | Number of replicas |
|---:|---:|
| 1 | 1 |
| 2 | 2 |
| 3 | 3 |
| 4 | 4 |

Example:

```text
RF = 3

Partition A:
  Node A -> Replica
  Node B -> Replica
  Node C -> Replica
```

### What happens with RF = 1?

There is only one copy.

If that node fails and no usable recovery copy exists, the data may be lost or unavailable.

### What happens with RF = 3?

There are three copies.

A node failure does not necessarily make the partition unavailable.

The remaining replicas may still serve requests, depending on the consistency level and failure scenario.

## 7.4 Why not use RF = 10?

More replicas provide additional redundancy, but they also cost resources.

For example:

If logical data size is 1 TB:

```text
RF = 1 -> Approximately 1 TB
RF = 2 -> Approximately 2 TB
RF = 3 -> Approximately 3 TB
```

This is a simplified estimate before storage overhead.

Higher replication factors also increase:

- Storage consumption.
- Write coordination.
- Network traffic.
- Maintenance work.

Choose replication based on availability and consistency requirements.

## 7.5 NetworkTopologyStrategy

ScyllaDB supports replication strategies.

The most important production-oriented strategy is NetworkTopologyStrategy.

It allows replication factors to be configured separately for datacenters.

Example:

```sql
CREATE KEYSPACE production
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3,
    'dc2': 3
};
```

This requests three replicas in each datacenter.

The datacenter names must match the actual cluster topology.

## 7.6 Failure domains

A failure domain is a group of components that can fail together.

Example:

```text
DATACENTER
   |
   +-- RACK A
   |     +-- NODE 1
   |     +-- NODE 2
   |
   +-- RACK B
   |     +-- NODE 3
   |     +-- NODE 4
```

If every replica is placed in Rack A, a rack-level failure can affect all copies.

Rack-aware placement helps distribute replicas across separate failure domains where possible.

## 7.7 Fault tolerance

Fault tolerance is the ability of a system to continue operating despite certain failures.

Examples:

- One node stops responding.
- One disk fails.
- A network connection is interrupted.
- A server restarts.

Replication helps provide fault tolerance.

But fault tolerance is not unlimited.

If enough replicas fail, the data may become unavailable.

## 7.8 Replication is not backup

This is extremely important.

Imagine someone accidentally deletes an important record.

The deletion can propagate to all replicas.

```text
DELETE RECORD
     |
     v
REPLICA A -> Deleted
REPLICA B -> Deleted
REPLICA C -> Deleted
```

Replication faithfully reproduces the deletion.

A backup provides a separate recovery point.

**Replication protects against certain infrastructure failures. Backup protects against data-loss scenarios such as accidental deletion and corruption, depending on the backup strategy.**

---

# ⚖️ CHAPTER 08 — CONSISTENCY FUNDAMENTALS

Now let's address a classic distributed-systems problem.

Suppose three nodes store the same record.

```text
Node A: balance = 500
Node B: balance = 500
Node C: balance = 500
```

An update changes the balance.

The replicas must coordinate so the system can return a response according to the requested consistency guarantees.

## 8.1 What is consistency?

Consistency describes the guarantees a database provides about the visibility and agreement of data across operations and replicas.

Different databases provide different consistency models.

Different operations may also use different consistency settings.

## 8.2 Eventual consistency

Eventual consistency means replicas may temporarily disagree but are expected to converge when updates are successfully propagated and conflicts are resolved.

Example:

```text
After update:

Node A: balance = 700
Node B: balance = 700
Node C: balance = 500
```

Node C has not yet reflected the update.

Later:

```text
Node A: balance = 700
Node B: balance = 700
Node C: balance = 700
```

The replicas have converged.

Eventual consistency is not the same as random or permanent inconsistency.

## 8.3 What is a consistency level?

A consistency level determines how many replica responses are required for a particular operation to be considered successful.

Important consistency levels include:

| Level | Meaning |
|---|---|
| ONE | One replica response is required |
| TWO | Two replica responses are required |
| THREE | Three replica responses are required |
| QUORUM | A majority of replicas is required |
| ALL | All replicas are required |
| LOCAL_QUORUM | A majority of replicas in the local datacenter |
| EACH_QUORUM | A quorum in each datacenter |

Availability and latency depend on the consistency level and the cluster's current state.

## 8.4 Understanding quorum

Quorum means a majority.

The basic calculation is:

```text
QUORUM = floor(RF / 2) + 1
```

Example:

```text
RF = 3

QUORUM = floor(3 / 2) + 1
       = 1 + 1
       = 2
```

Two replica responses are required.

For RF = 5:

```text
QUORUM = floor(5 / 2) + 1
       = 3
```

Three replica responses are required.

## 8.5 Read and write quorum

Suppose:

```text
RF = 3

Write consistency = QUORUM
Read consistency  = QUORUM
```

Then:

```text
Write quorum = 2
Read quorum  = 2
```

Because:

```text
2 + 2 > 3
```

The read and write replica sets must overlap when the operations involve the same replica set under the relevant assumptions.

This is an important quorum property.

However, do not jump to the conclusion that every quorum combination gives full linearizability.

Other factors, including conflict resolution, operation ordering, and lightweight transactions, matter.

## 8.6 What is linearizability?

Linearizability is a strong consistency guarantee.

It means each operation appears to take effect at one instant between its invocation and completion, while respecting real-time ordering.

Imagine:

1. A client writes `status = PAID`.
2. The write completes.
3. Another client begins reading afterward.

A linearizable system must ensure that the later read observes a state consistent with the completed write, subject to the operation's specified semantics.

This is stronger than simply saying replicas eventually converge.

## 8.7 Consistency vs availability

In distributed systems, network failures can prevent nodes from communicating.

A database may have to decide whether to:

- Return a response using the replicas currently available.
- Wait for additional replicas.
- Reject the operation because the required consistency condition cannot be met.

This is a trade-off between consistency requirements, availability, and latency.

The correct choice depends on the application.

For a product view counter, temporary replica differences may be acceptable.

For a unique resource reservation, stronger coordination may be necessary.

## 8.8 Lightweight transactions

A lightweight transaction (LWT) is a mechanism for conditional operations.

Example:

"Insert this username only if it does not already exist."

```sql
INSERT INTO users (
    username,
    user_id
)
VALUES (
    'aman',
    550e8400-e29b-41d4-a716-446655440000
)
IF NOT EXISTS;
```

Without a conditional operation, two clients might both attempt to claim the same username.

LWT provides a stronger coordination mechanism for supported conditional operations.

It uses consensus-based coordination and has additional latency.

Use it where the correctness requirement justifies the cost.

---

# 🗄️ CHAPTER 09 — CQL FOUNDATIONS

Now let's write actual database commands.

CQL stands for **Cassandra Query Language**.

It is the primary query language used by ScyllaDB's CQL interface.

It resembles SQL, but it has its own rules and limitations.

## 9.1 What is a keyspace?

A keyspace is a logical container for tables.

It is similar to a database namespace.

Example:

```sql
CREATE KEYSPACE college
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'datacenter1': 3
};
```

Explanation:

- `CREATE KEYSPACE`: Create a keyspace.
- `college`: Keyspace name.
- `replication`: Define replication settings.
- `NetworkTopologyStrategy`: Use datacenter-aware replication.
- `datacenter1`: Datacenter name.
- `3`: Replication factor for that datacenter.

For a local learning environment, use the datacenter name actually reported by the instance.

A single-node development environment should use a replication configuration appropriate to that environment. Do not copy a production RF of 3 into a one-node cluster and expect three physical replicas.

## 9.2 What is a table?

A table stores structured records.

Example:

```sql
CREATE TABLE college.students (
    student_id UUID PRIMARY KEY,
    name TEXT,
    branch TEXT,
    semester INT
);
```

The table contains:

| Column | Type | Meaning |
|---|---|---|
| student_id | UUID | Student identifier |
| name | TEXT | Student name |
| branch | TEXT | Academic branch |
| semester | INT | Current semester |

## 9.3 CQL data types

CQL provides data types for different kinds of information.

| Data type | Purpose | Example |
|---|---|---|
| INT | 32-bit integer | 20 |
| BIGINT | 64-bit integer | 9876543210 |
| TEXT | Text string | 'Aman' |
| VARCHAR | Text string | 'CSE' |
| BOOLEAN | True or false | true |
| UUID | Unique identifier | UUID value |
| TIMESTAMP | Date and time | Timestamp value |
| DATE | Calendar date | Date value |
| TIME | Time of day | Time value |
| FLOAT | Floating-point number | 2.5 |
| DOUBLE | Double-precision number | 3.14159 |
| DECIMAL | Decimal numeric value | 99.50 |
| BLOB | Binary data | Encoded bytes |
| LIST | Ordered collection | [1, 2, 3] |
| SET | Unique collection | {'CSE', 'IT'} |
| MAP | Key-value collection | {'name': 'Aman'} |

### What is UUID?

UUID means Universally Unique Identifier.

It is a 128-bit identifier.

Example:

```text
550e8400-e29b-41d4-a716-446655440000
```

It is commonly used to identify records without relying on a central sequential ID generator.

### What is BLOB?

BLOB means Binary Large Object.

It represents binary data.

Examples include:

- Encoded file contents.
- Binary payloads.
- Raw byte sequences.

Do not automatically store huge files directly in database rows. Consider dedicated object storage for large media.

### What are collection types?

Collection types store multiple values in one column.

A LIST:

```text
["Python", "C++", "SQL"]
```

A SET:

```text
{"CSE", "IT"}
```

A MAP:

```text
{
  "name": "Aman",
  "branch": "CSE"
}
```

Collections are useful for bounded, related values.

They should not be treated as unlimited nested databases.

## 9.4 What is a primary key?

A primary key uniquely identifies a row within a table.

Every ScyllaDB CQL table must have a primary key.

Example:

```sql
CREATE TABLE college.students (
    student_id UUID PRIMARY KEY,
    name TEXT
);
```

Here, `student_id` is the primary key.

In ScyllaDB, the primary key has two possible components:

1. Partition key.
2. Clustering columns.

## 9.5 Partition key vs clustering key

Consider:

```sql
CREATE TABLE college.messages (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    content TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time
    )
);
```

Here:

- `conversation_id` is the partition key.
- `message_time` is the clustering column.

All messages in one conversation belong to the same partition.

Rows are ordered by message time.

### Composite partition key

```sql
PRIMARY KEY (
    (user_id, activity_date),
    event_time
)
```

Here:

- `user_id` and `activity_date` together form the partition key.
- `event_time` is the clustering column.

## 9.6 Creating a table with clustering order

```sql
CREATE TABLE college.messages (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender_id UUID,
    content TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time,
        message_id
    )
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

The table is designed to store messages by conversation and order them by time.

`DESC` means descending order.

`ASC` means ascending order.

## 9.7 INSERT

```sql
INSERT INTO college.students (
    student_id,
    name,
    branch,
    semester
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'Aman',
    'CSE',
    3
);
```

This inserts a row.

In CQL, INSERT generally has upsert behavior.

If the primary key already exists, the specified columns can be updated.

## 9.8 SELECT

```sql
SELECT *
FROM college.students
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

This retrieves the record identified by its primary key.

## 9.9 UPDATE

```sql
UPDATE college.students
SET semester = 4
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

This changes the student's semester value.

## 9.10 DELETE

```sql
DELETE FROM college.students
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

This deletes the identified row.

Internally, deletion uses tombstone-related mechanisms rather than always physically erasing bytes immediately.

## 9.11 Why does CQL restrict queries?

Suppose you execute:

```sql
SELECT *
FROM college.students
WHERE branch = 'CSE';
```

If `branch` is not part of the primary key and no suitable supported index exists, the database may reject the query or require an inefficient filtering operation.

Why?

Because ScyllaDB is designed around predictable partition access.

It does not promise that every arbitrary relational query will be efficient.

This is why access-pattern-driven data modeling is essential.

---

# 💾 CHAPTER 10 — STORAGE ENGINE INTERNALS

Now we enter the storage engine.

Imagine someone sends this command:

```sql
INSERT INTO college.students (
    student_id,
    name,
    branch,
    semester
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'Aman',
    'CSE',
    3
);
```

Where does the data physically go?

Does the database immediately create a separate file for this one row?

No.

ScyllaDB uses a storage design based on the Log-Structured Merge Tree approach.

## 10.1 What is an LSM tree?

LSM stands for Log-Structured Merge Tree.

It is a storage architecture designed to support efficient writes.

Instead of modifying existing disk records for every update, the database:

1. Records mutations in a durable log.
2. Maintains recent data in memory.
3. Flushes memory structures to disk.
4. Merges disk files through compaction.

Simplified:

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
             SSTABLE
                |
                v
             COMPACTION
```

This architecture is particularly useful for write-heavy workloads.

## 10.2 What is a commit log?

A commit log is a sequential record of database mutations.

A mutation is a change to data.

Examples:

- Insert a row.
- Update a column.
- Delete a record.

Why does a commit log exist?

Imagine a database writes information into RAM.

Suddenly, the server loses power.

RAM is volatile memory, meaning its contents disappear when power is lost.

The commit log helps preserve the mutations needed for recovery.

A simplified representation:

```text
Mutation 1 -> Recorded
Mutation 2 -> Recorded
Mutation 3 -> Recorded
```

After a crash, the database can replay appropriate logged mutations during recovery.

### Is the commit log the same as a backup?

No.

The commit log is part of local durability and crash-recovery mechanisms.

It is not a substitute for a separate backup strategy.

## 10.3 What is a Memtable?

A Memtable is an in-memory data structure that stores recent database mutations.

Example:

```text
Incoming records
       |
       v
    MEMTABLE
       |
       +-- Student A
       +-- Student B
       +-- Student C
```

Memtables are maintained per shard.

They accumulate data until the database flushes their contents to disk.

## 10.4 What is a flush?

A flush is the process of writing a Memtable's contents to persistent storage as SSTable data.

Example:

```text
MEMTABLE
   |
   | FLUSH
   v
SSTABLE FILES
```

Once the data is safely represented in the flushed files, the database can eventually release the corresponding memory structures and commit-log segments according to its internal lifecycle.

## 10.5 What is an SSTable?

SSTable means Sorted String Table.

It is an immutable, ordered storage format used by ScyllaDB.

Immutable means that an existing SSTable is not modified in place during ordinary writes.

Instead, new data is written to new storage structures.

Example:

```text
Memtable
   |
   v
Flush
   |
   v
SSTable-1
```

Later:

```text
New Memtable
   |
   v
Flush
   |
   v
SSTable-2
```

Now the database may have multiple SSTables.

## 10.6 Why are SSTables immutable?

Imagine modifying an existing large disk file every time one record changes.

That can require expensive random writes and create complicated storage management.

Immutable files simplify many storage operations.

New updates are written into new structures.

Older and newer data can later be merged through compaction.

## 10.7 What is a Bloom filter?

A Bloom filter is a probabilistic data structure used to determine whether an item is definitely absent from a set or might be present.

Suppose the database wants to find a partition.

It has several SSTables.

Instead of searching every file blindly, it can consult Bloom filters.

A Bloom filter can answer:

```text
Definitely not here.
```

or:

```text
Might be here.
```

It can produce a false positive.

A false positive means the filter says an item might exist even though it does not.

Under normal assumptions, it does not produce false negatives.

This helps avoid unnecessary disk reads.

## 10.8 What is compaction?

Compaction merges SSTables into new SSTables.

Why is this needed?

Imagine:

```text
SSTable 1:
  student_id = 101
  semester = 2

SSTable 2:
  student_id = 101
  semester = 3

SSTable 3:
  student_id = 101
  semester = 4
```

The same logical record has changed several times.

Compaction can merge the files and reconcile older and newer versions.

It can also remove obsolete data when the database determines that doing so is safe.

### Why not compact everything immediately?

Compaction consumes resources.

It requires:

- CPU.
- Disk bandwidth.
- Temporary disk space.
- Memory.
- I/O scheduling.

The database manages compaction according to its strategy and workload.

## 10.9 What is a tombstone?

A tombstone is a marker indicating that data has been deleted.

Suppose:

```text
Replica A: Record deleted
Replica B: Old record still exists
Replica C: Old record still exists
```

If the system simply erased the record on Replica A without communicating the deletion, older replicas might later reintroduce the value.

A tombstone communicates the deletion state.

Tombstones are important in replicated systems.

They are eventually removed according to garbage-collection and repair-related rules.

### Why can tombstones be problematic?

Too many tombstones can make reads more expensive because the database may need to examine and reconcile them.

This is why large deletion workloads and poorly designed time-to-live patterns require careful engineering.

## 10.10 What is TTL?

TTL means Time To Live.

It defines how long data should remain valid before expiring.

Example:

```sql
INSERT INTO college.sessions (
    session_id,
    username
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'aman'
)
USING TTL 3600;
```

`3600` represents one hour in seconds.

TTL is useful for:

- Temporary sessions.
- Expiring tokens.
- Short-lived application state.
- Temporary event data.

Expired data is not necessarily physically removed immediately.

Its cleanup is associated with storage and compaction processes.

## 10.11 Complete storage-engine picture

```text
                 APPLICATION
                      |
                      v
                 WRITE REQUEST
                      |
                      v
                 COMMIT LOG
                      |
                      v
                   MEMTABLE
                      |
                      v
                 FLUSH TO DISK
                      |
                      v
                   SSTABLES
                      |
                      v
                  COMPACTION
                      |
                      v
             CLEANER STORAGE LAYOUT
```

The exact internal scheduling and persistence sequence is more sophisticated, but this diagram captures the essential concepts.

---

# 🔄 CHAPTER 11 — READ AND WRITE PATHS

A database engineer should understand what happens internally when a client sends a request.

Let's follow one write and one read.

## 11.1 What is a write path?

The write path is the sequence of operations used to process a database mutation.

Example:

```sql
INSERT INTO college.students (
    student_id,
    name
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'Aman'
);
```

### Simplified write flow

```text
APPLICATION
    |
    v
SCYLLADB NODE
    |
    v
COORDINATOR
    |
    v
IDENTIFY PARTITION
    |
    v
IDENTIFY REPLICAS
    |
    v
SEND MUTATION
    |
    +-------------------+
    |                   |
    v                   v
  NODE A              NODE B
    |                   |
    v                   v
COMMIT LOG           COMMIT LOG
    |                   |
    v                   v
MEMTABLE             MEMTABLE
    |                   |
    v                   v
ACKNOWLEDGEMENT      ACKNOWLEDGEMENT
    |                   |
    +---------+---------+
              |
              v
      CONSISTENCY CHECK
              |
              v
       CLIENT RESPONSE
```

This is a conceptual view.

The exact write path depends on the consistency level, durability configuration, replica availability, and implementation details.

### Step 1: Client sends a request

The application sends a CQL request through a driver.

### Step 2: Coordinator receives it

A node acts as the coordinator for this request.

### Step 3: Partition is identified

The partition key is used to identify the relevant data location.

### Step 4: Replicas are identified

The cluster determines which nodes are responsible for the partition.

### Step 5: Mutation is sent

The mutation is sent to the relevant replicas.

### Step 6: Local persistence and memory structures

Each replica processes the mutation through its local storage mechanisms.

### Step 7: Acknowledgements are collected

The coordinator waits for the number of replica responses required by the consistency level.

### Step 8: Client receives the result

If the consistency condition is satisfied, the operation can return successfully.

## 11.2 What is a read path?

The read path is the sequence of operations used to retrieve data.

Example:

```sql
SELECT *
FROM college.students
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

Simplified flow:

```text
APPLICATION
    |
    v
COORDINATOR
    |
    v
IDENTIFY PARTITION
    |
    v
CONTACT REPLICAS
    |
    v
CHECK RELEVANT DATA
    |
    +--------------------+
    |                    |
    v                    v
MEMTABLE             SSTABLES
    |                    |
    +----------+---------+
               |
               v
        RECONCILE RESULTS
               |
               v
         RETURN RESPONSE
```

### Step 1: Receive query

The coordinator receives the CQL request.

### Step 2: Identify partition

The partition key identifies the required data.

### Step 3: Locate replicas

The coordinator determines which replicas contain the partition.

### Step 4: Examine storage structures

Relevant data may exist in memory and persistent storage.

### Step 5: Reconcile versions

If multiple versions or tombstones exist, the database reconciles them according to its data and consistency rules.

### Step 6: Return result

The coordinator sends the result to the application.

## 11.3 Why can reads be slower than writes?

Writes can be efficient because they are appended to logs and memory structures.

Reads may need to examine multiple storage structures and reconcile versions.

However, actual performance depends heavily on:

- Cache behavior.
- Partition design.
- SSTable count.
- Disk performance.
- Query shape.
- Replication.
- Consistency level.

Do not assume writes are always faster than reads. Benchmark the real workload.

---

# 🤝 CHAPTER 12 — DISTRIBUTED COORDINATION

Multiple database nodes must maintain a shared understanding of cluster membership and metadata.

Let's understand two important mechanisms.

## 12.1 Gossip protocol

Gossip is a decentralized protocol used to exchange information between nodes.

Imagine a group of friends.

One person learns that a friend has moved to another city.

They tell another friend.

That friend tells someone else.

Eventually, information spreads through the group.

This is the basic idea behind gossip.

In a database cluster, nodes exchange information about cluster state and membership.

### What information can be exchanged?

Depending on the implementation and configuration, gossip-related state can include:

- Node membership.
- Node status.
- Topology-related information.
- Cluster-state information.

### Why is gossip useful?

It avoids depending on one central server to tell every node everything.

Nodes learn about cluster state through decentralized communication.

### Does gossip perform every distributed operation?

No.

Gossip is not the mechanism responsible for every data write or every coordination task.

It is important to distinguish membership and topology communication from data replication and consensus operations.

## 12.2 Raft consensus

Raft is a distributed consensus algorithm.

Consensus means that a group of nodes agrees on an ordered sequence of changes.

Imagine three committee members:

```text
Member A
Member B
Member C
```

They must agree on a shared decision.

A consensus protocol coordinates their agreement even when some members become unavailable, subject to the protocol's quorum requirements.

### Raft terminology

**Leader:** The node currently coordinating the Raft group.

**Follower:** A node that follows the leader's log.

**Term:** A logical period associated with leader elections.

**Log:** An ordered sequence of proposed changes.

**Heartbeat:** A message used by the leader to maintain authority.

### Simplified Raft process

```text
           LEADER
              |
              v
        Proposes change
              |
       +------+------+
       |             |
       v             v
    Follower A    Follower B
       |             |
       +------+------+
              |
              v
       Required quorum
              |
              v
       Change committed
```

If the leader fails, the group can elect another leader when the necessary quorum is available.

### What does ScyllaDB use Raft for?

ScyllaDB uses Raft for specific distributed coordination and metadata/topology operations in newer architecture.

Do not confuse Raft with ordinary replica writes.

Ordinary data replication and Raft-based coordination have different responsibilities.

### What about Paxos?

Paxos is another family of distributed consensus protocols.

ScyllaDB has historically used Paxos-based mechanisms for lightweight transactions.

The supported mechanisms and their exact roles depend on the ScyllaDB release.

---

# 🔌 CHAPTER 13 — CLIENT-SERVER ARCHITECTURE

Applications do not normally manipulate database files directly.

They communicate through a database protocol and client library.

## 13.1 What is a database driver?

A driver is a software library that allows an application to communicate with a database.

For example:

```text
PYTHON APPLICATION
        |
        v
DATABASE DRIVER
        |
        v
SCYLLADB
```

The driver handles tasks such as:

- Establishing connections.
- Sending queries.
- Receiving responses.
- Managing connection pools.
- Handling timeouts.
- Retrying appropriate operations.
- Routing requests.

## 13.2 What is CQL native protocol?

ScyllaDB supports a binary client-server protocol used by CQL drivers.

A binary protocol is a structured format in which requests and responses are encoded as bytes.

It allows the driver and database to communicate efficiently.

The application generally does not need to implement the protocol manually.

The driver handles it.

## 13.3 What is connection pooling?

Opening a new network connection for every request is expensive.

A connection pool maintains reusable connections.

Example:

```text
                 APPLICATION
                      |
                CONNECTION POOL
                 /    |    \
                /     |     \
             CONN 1 CONN 2 CONN 3
                \     |     /
                 \    |    /
                  SCYLLADB
```

The application reuses connections instead of constantly creating new ones.

## 13.4 What is shard awareness?

ScyllaDB-aware drivers can understand the database's shard-per-core architecture.

They can route requests more directly to the appropriate shard.

Why is this useful?

Imagine a node contains eight shards.

A generic client may send a request to the node without knowing which shard owns the relevant data.

The node may need to forward work internally.

A shard-aware driver can establish connections that help target the appropriate shard more directly.

This can reduce unnecessary internal routing.

## 13.5 What is tablet awareness?

Tablet-aware drivers can use tablet metadata to improve request routing.

They can determine which nodes own the relevant tablet replicas.

This helps route requests more intelligently.

Support depends on the driver and ScyllaDB versions.

## 13.6 What is retry logic?

A retry is an attempt to execute an operation again after a failure.

Example:

```text
Application sends query
        |
        v
Temporary network failure
        |
        v
Retry decision
        |
        v
Attempt again
```

Retries must be designed carefully.

Why?

Because an operation might have succeeded on the database even if the client never received the response.

Blindly retrying a non-idempotent operation can cause duplicate effects.

**Idempotent operation:** An operation that can be repeated without changing the final result beyond the first successful execution.

For example, setting a status to `PAID` can be idempotent under appropriate conditions.

Incrementing a counter is generally not idempotent because repeating it changes the value again.

---

# 📈 CHAPTER 14 — PERFORMANCE FOUNDATIONS

A database engineer must understand how performance is measured.

## 14.1 Throughput

Throughput measures how much work a system completes in a given time.

Example:

```text
Database processes:

50,000 requests per second
```

Its throughput under that test is 50,000 requests per second.

Throughput is affected by:

- CPU.
- Disk.
- Memory.
- Network.
- Query complexity.
- Concurrency.
- Data distribution.

## 14.2 Latency

Latency measures how long an operation takes.

Example:

```text
Request sent
    |
    v
Response received

Elapsed time = 5 milliseconds
```

That operation's latency is 5 ms.

## 14.3 Throughput vs latency

Imagine a restaurant.

Restaurant A serves 100 customers per hour, but each customer waits 30 minutes.

Restaurant B serves 80 customers per hour, and customers wait 5 minutes.

Restaurant A has higher throughput in this example.

Restaurant B has lower waiting time.

A system must consider both metrics.

## 14.4 What is concurrency?

Concurrency means multiple operations are in progress during overlapping periods.

Example:

```text
Request A: ---------
Request B:    ---------
Request C:       --------
```

The requests overlap.

A database must manage concurrent requests without violating correctness.

## 14.5 What is a workload?

A workload is the pattern of operations sent to a database.

Examples:

### Write-heavy workload

```text
100,000 writes
10,000 reads
```

### Read-heavy workload

```text
10,000 writes
100,000 reads
```

### Mixed workload

```text
50,000 writes
50,000 reads
```

Different workloads require different data-modeling and tuning decisions.

## 14.6 What is a hot node?

A hot node is a node receiving disproportionately high work compared with other nodes.

Possible causes:

- Uneven data distribution.
- Hot partitions.
- Uneven request routing.
- Skewed workload.
- Hardware differences.

## 14.7 What is a bottleneck?

A bottleneck is a resource or component limiting overall performance.

Possible database bottlenecks:

| Resource | Possible symptom |
|---|---|
| CPU | High CPU utilization |
| Memory | Memory pressure |
| Disk | High storage latency |
| Network | Increased communication latency |
| Data distribution | Hot nodes or partitions |
| Compaction | Growing compaction backlog |
| Application | Excessive connections or retries |

## 14.8 What is backpressure?

Backpressure is a mechanism that prevents a system from accepting more work than it can process safely.

Imagine a water pipe.

If water enters faster than it can leave, pressure builds.

Similarly, if requests arrive faster than a database can process them, queues can grow and latency can increase.

A well-designed system controls request flow.

---

# 🧪 CHAPTER 15 — LOCAL INSTALLATION LAB

Enough theory. Let's actually run ScyllaDB. 😎

We will use Docker for a local development environment.

## 15.1 What is Docker?

Docker is a platform for packaging and running applications in containers.

A container provides an isolated runtime environment.

Instead of manually installing all database dependencies on your operating system, you can run ScyllaDB in a container.

## 15.2 What is an image?

A container image is a packaged filesystem and configuration used to create containers.

Example:

```text
scylladb/scylla
```

This is the image reference used in the following Docker commands.

## 15.3 What is a container?

A container is a running instance created from an image.

Think of:

- Image = Recipe.
- Container = Prepared meal.

One image can be used to create multiple containers.

## 15.4 Check Docker

Run:

```bash
docker --version
```

Check whether Docker is running:

```bash
docker info
```

If Docker is not installed, install Docker Desktop or another supported Docker Engine setup.

## 15.5 Start ScyllaDB

```bash
docker run --name scylla-lab \
    -d \
    -p 9042:9042 \
    scylladb/scylla
```

Explanation:

| Option | Purpose |
|---|---|
| `docker run` | Create and start a container |
| `--name scylla-lab` | Assign a container name |
| `-d` | Run in the background |
| `-p 9042:9042` | Map the CQL port |
| `scylladb/scylla` | Container image |

The command uses the image's default configuration.

For a real development environment, consider resource limits, persistent storage, and a pinned image version.

## 15.6 Check container status

```bash
docker ps
```

This displays running containers.

To see logs:

```bash
docker logs scylla-lab
```

Logs help you inspect startup progress and errors.

## 15.7 Open CQL Shell

CQL Shell is an interactive command-line client.

Run:

```bash
docker exec -it scylla-lab cqlsh
```

You should now see a CQL prompt.

Conceptually:

```text
Connected to ...
cqlsh>
```

You are now communicating with ScyllaDB.

## 15.8 Check the cluster

Exit CQL Shell:

```sql
EXIT;
```

Then run:

```bash
docker exec -it scylla-lab nodetool status
```

`nodetool` is a command-line utility used for inspecting and managing database nodes.

You should see information about the local node.

## 15.9 Persistent volume

A Docker container can be removed and recreated.

If database files are stored only inside the container's writable layer, deleting the container can destroy the data.

A named volume provides persistent storage.

Example:

```bash
docker volume create scylla-lab-data
```

Run a container with the volume:

```bash
docker run --name scylla-lab \
    -d \
    -p 9042:9042 \
    -v scylla-lab-data:/var/lib/scylla \
    scylladb/scylla
```

The volume keeps database files outside the container's temporary writable layer.

### Important distinction

Persistent storage is not a backup.

If the volume is deleted or the underlying disk fails, data can still be lost.

---

# 🔬 CHAPTER 16 — HANDS-ON CQL LAB

Now let's create a small college database.

## 16.1 Open CQL Shell

```bash
docker exec -it scylla-lab cqlsh
```

## 16.2 Inspect existing keyspaces

```sql
DESCRIBE KEYSPACES;
```

This lists the keyspaces visible to the connected user.

## 16.3 Create a development keyspace

For a single-node local development environment:

```sql
CREATE KEYSPACE college
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};
```

We are using SimpleStrategy because this is a simple local lab.

It is not the preferred strategy for a production multi-datacenter deployment.

## 16.4 Select the keyspace

```sql
USE college;
```

Now commands can refer to tables inside this keyspace without repeatedly specifying the keyspace name.

## 16.5 Create a student table

```sql
CREATE TABLE students (
    student_id UUID PRIMARY KEY,
    name TEXT,
    branch TEXT,
    semester INT,
    city TEXT
);
```

## 16.6 Insert a student

```sql
INSERT INTO students (
    student_id,
    name,
    branch,
    semester,
    city
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'Aman',
    'CSE',
    3,
    'Varanasi'
);
```

## 16.7 Read the student

```sql
SELECT *
FROM students
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

You should see the inserted record.

## 16.8 Update the student

```sql
UPDATE students
SET semester = 4
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

## 16.9 Verify the update

```sql
SELECT *
FROM students
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

## 16.10 Delete the student

```sql
DELETE FROM students
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

Verify:

```sql
SELECT *
FROM students
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;
```

The row should no longer be returned as live data.

---

# 🧩 CHAPTER 17 — PARTITION AND CLUSTERING LAB

This lab is important because understanding the primary key is essential for ScyllaDB engineering.

## 17.1 Create a messages table

```sql
CREATE TABLE messages (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender TEXT,
    content TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time,
        message_id
    )
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

Let's understand the key.

```text
Partition key:
    conversation_id

Clustering columns:
    message_time
    message_id
```

All messages for one conversation belong to the same partition.

Within that partition, records are ordered by message time and then message ID.

## 17.2 Insert messages

Use the same conversation ID for multiple messages.

```sql
INSERT INTO messages (
    conversation_id,
    message_time,
    message_id,
    sender,
    content
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    '2026-12-21T10:00:00',
    550e8400-e29b-41d4-a716-446655440001,
    'Aman',
    'Hello'
);
```

Insert another message:

```sql
INSERT INTO messages (
    conversation_id,
    message_time,
    message_id,
    sender,
    content
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    '2026-12-21T10:05:00',
    550e8400-e29b-41d4-a716-446655440002,
    'Rahul',
    'Hi Aman'
);
```

## 17.3 Retrieve messages

```sql
SELECT *
FROM messages
WHERE conversation_id =
    550e8400-e29b-41d4-a716-446655440000;
```

## 17.4 Retrieve the latest messages

```sql
SELECT *
FROM messages
WHERE conversation_id =
    550e8400-e29b-41d4-a716-446655440000
LIMIT 20;
```

The descending clustering order makes recent messages a natural retrieval pattern.

## 17.5 Retrieve a time range

```sql
SELECT *
FROM messages
WHERE conversation_id =
    550e8400-e29b-41d4-a716-446655440000
AND message_time >= '2026-12-21T10:00:00'
AND message_time <= '2026-12-21T11:00:00';
```

This uses the partition key and clustering column to identify a specific range.

### What did we learn?

We learned that:

- The partition key determines the logical data grouping.
- Clustering columns order data within that grouping.
- The primary key determines the table's access structure.
- Query design and table design are closely connected.

---

# 🐍 CHAPTER 18 — PYTHON CONNECTION FOUNDATION

Let's connect our database to Python.

## 18.1 What is a Python database driver?

A Python driver is a library that allows Python code to communicate with a database.

ScyllaDB provides a ScyllaDB-compatible Python driver.

Install it:

```bash
pip install scylla-driver
```

The package exposes APIs compatible with the Cassandra Python driver ecosystem.

## 18.2 Connect to ScyllaDB

```python
from cassandra.cluster import Cluster

cluster = Cluster(["127.0.0.1"])

session = cluster.connect()

print("Connected successfully!")
```

Explanation:

- `Cluster` represents the cluster connection configuration.
- `127.0.0.1` is the local host address.
- `connect()` creates a session.
- `session` is used to execute database operations.

The driver may use connection pooling and other internal mechanisms.

## 18.3 Select a keyspace

```python
session.set_keyspace("college")
```

## 18.4 Retrieve records

```python
rows = session.execute(
    "SELECT * FROM students"
)

for row in rows:
    print(row)
```

## 18.5 Use prepared statements

Prepared statements allow the driver to prepare a query and bind values separately.

This is preferable to constructing queries through unsafe string concatenation.

```python
prepared = session.prepare("""
    SELECT *
    FROM students
    WHERE student_id = ?
""")
```

Execute it:

```python
from uuid import UUID

student_id = UUID(
    "550e8400-e29b-41d4-a716-446655440000"
)

rows = session.execute(
    prepared,
    (student_id,)
)

for row in rows:
    print(row)
```

Prepared statements help with:

- Safe parameter binding.
- Query reuse.
- Avoiding manual value escaping.

They do not automatically make an inefficient data model efficient.

---

# 🧯 CHAPTER 19 — COMMON BEGINNER MISTAKES

Let's save ourselves from future debugging headaches. 😂

## Mistake 1: Treating ScyllaDB like PostgreSQL

You create tables and expect arbitrary JOINs and filters to work efficiently.

**Why this is wrong:**

ScyllaDB is designed around partition-oriented access.

**Better approach:**

Identify access patterns before designing tables.

## Mistake 2: Choosing a poor partition key

You use one constant value as the partition key.

Every request targets the same partition.

**Result:**

A hot partition.

**Better approach:**

Choose keys that distribute workload appropriately.

## Mistake 3: Creating enormous partitions

You place years of events into one unbounded partition.

**Result:**

Potentially expensive reads, maintenance, compaction, and operational work.

**Better approach:**

Consider bucketing and bounded partition growth.

## Mistake 4: Assuming RF = 3 means three servers are enough for every failure scenario

Replication factor is only one part of availability design.

You must also consider:

- Node placement.
- Rack placement.
- Datacenter topology.
- Consistency level.
- Network failures.

## Mistake 5: Assuming replication is backup

A deletion may propagate to replicas.

**Better approach:**

Maintain and test independent backups.

## Mistake 6: Ignoring consistency levels

A request may fail if the required number of replicas cannot respond.

**Better approach:**

Understand consistency requirements and failure behavior.

## Mistake 7: Retrying every failed write

A client may not know whether a timed-out operation actually succeeded.

Blind retries can create duplicate effects.

**Better approach:**

Use appropriate idempotency and retry policies.

## Mistake 8: Treating every container as production-ready

A working Docker container does not guarantee:

- Persistent storage.
- Replication.
- Security.
- Monitoring.
- Backup.
- High availability.

**Better approach:**

Treat local development and production deployment as different engineering environments.

---

# 🧠 CHAPTER 20 — CONCEPT CHECKPOINTS

Try answering these without looking at the explanations.

## Checkpoint A — Database foundations

**Q1.** What is the difference between a database and a DBMS?

**Q2.** Why do distributed databases exist?

**Q3.** What is the difference between vertical and horizontal scaling?

**Q4.** Is NoSQL a single database product?

**Q5.** What is a wide-column database?

## Checkpoint B — Architecture

**Q6.** What is a ScyllaDB cluster?

**Q7.** What is a node?

**Q8.** What is a coordinator?

**Q9.** What is a datacenter?

**Q10.** Why is rack awareness useful?

## Checkpoint C — Shard architecture

**Q11.** What is a shard?

**Q12.** How does shard-per-core architecture work?

**Q13.** What is a lock?

**Q14.** Why does shared-state contention matter?

**Q15.** What is Seastar?

**Q16.** What is asynchronous execution?

## Checkpoint D — Data distribution

**Q17.** What is a partition key?

**Q18.** What is a token?

**Q19.** What is a vNode?

**Q20.** What is a tablet?

**Q21.** Why does data distribution matter?

## Checkpoint E — Replication and consistency

**Q22.** What is replication?

**Q23.** What is replication factor?

**Q24.** What is quorum?

**Q25.** What is eventual consistency?

**Q26.** Why is replication not a backup?

## Checkpoint F — Storage engine

**Q27.** What is a commit log?

**Q28.** What is a Memtable?

**Q29.** What is an SSTable?

**Q30.** Why are SSTables immutable?

**Q31.** What is compaction?

**Q32.** What is a tombstone?

**Q33.** What is a Bloom filter?

---

# 🧩 CHAPTER 21 — ENGINEERING SCENARIOS

These are not simple definitions. These are situations you might encounter while building real applications.

## Scenario 1 — The overloaded messaging application

Your messaging application stores all messages under:

```text
partition_key = "ALL_MESSAGES"
```

It receives 100,000 writes per second.

### What is wrong?

Every message targets the same logical partition.

This can create a hot partition and concentrate work.

### How would you improve it?

Design a partition key based on the actual access pattern.

For example:

```text
conversation_id
```

For very large conversations, consider time-based or sequence-based bucketing.

## Scenario 2 — The disappearing database

You run ScyllaDB in Docker.

You insert records.

Then you remove the container.

Your records disappear.

### Why?

The data was stored in the container's writable layer rather than a persistent volume.

### Solution

Use persistent storage.

Remember: persistent volumes are still not backups.

## Scenario 3 — The failed node

Your cluster has:

```text
RF = 3
```

One node stops responding.

### What happens?

The other replicas may continue serving requests.

Whether a particular read or write succeeds depends on replica availability and the selected consistency level.

## Scenario 4 — The slow read

Your database initially performs well.

After months of operation, reads become slower.

Possible causes:

- Larger partitions.
- Increased SSTable count.
- Tombstones.
- Disk pressure.
- CPU saturation.
- Hot partitions.
- Poor data distribution.

### Engineering approach

Measure first.

Inspect metrics, query patterns, storage behavior, and partition sizes.

Do not randomly change configuration.

## Scenario 5 — Duplicate account creation

Two clients try to create the same username.

### What can go wrong?

Both clients may observe that the username is available.

Both then attempt to insert it.

### Solution

Use a conditional operation such as `IF NOT EXISTS` when the table and application requirements support this approach.

---

# 📝 CHAPTER 22 — PRACTICE EXERCISES

## Exercise 1 — Basic database creation

Create a keyspace called:

```text
university
```

Create a table:

```text
students
```

Required fields:

- student_id
- name
- branch
- semester
- city

Tasks:

1. Create the keyspace.
2. Create the table.
3. Insert five students.
4. Retrieve a student using the primary key.
5. Update a student's semester.
6. Delete a student.

## Exercise 2 — Messaging model

Create a table called:

```text
messages_by_conversation
```

Required fields:

- conversation_id
- message_time
- message_id
- sender_id
- content

Requirements:

- Conversation ID must be the partition key.
- Message time and message ID must be clustering columns.
- Newest messages should appear first.

## Exercise 3 — Time-series model

Imagine IoT devices sending sensor readings.

Design a table with:

- device_id
- event_date
- event_time
- temperature
- humidity

Your objective is to prevent one device's entire history from accumulating in a single unbounded partition.

Use a composite partition key.

## Exercise 4 — Architecture explanation

Draw a diagram containing:

- Application.
- Coordinator.
- Three ScyllaDB nodes.
- Shards inside each node.
- Replicas.
- Storage.

Explain how a write request travels through the system.

## Exercise 5 — Failure analysis

A three-node cluster uses RF = 3.

One node goes offline.

Answer:

1. How many replicas remain available?
2. Can a QUORUM write succeed?
3. Can an ALL write succeed?
4. Why does replication help?
5. Why is a backup still required?

Assume the other two replicas are healthy and reachable.

---

# 🎯 CHAPTER 23 — MODULE 01 MINI PROJECT

## Project: University Activity Storage System

Let's build a small database for university activity records.

### Requirements

The application stores:

- Student profiles.
- Student activity events.
- Activity timestamps.
- Department information.

### Table 1: Students

```sql
CREATE TABLE university.students (
    student_id UUID PRIMARY KEY,
    name TEXT,
    branch TEXT,
    semester INT,
    city TEXT
);
```

### Table 2: Activities

```sql
CREATE TABLE university.activities_by_student (
    student_id UUID,
    activity_date DATE,
    event_time TIMESTAMP,
    event_id UUID,
    event_type TEXT,
    description TEXT,
    PRIMARY KEY (
        (student_id, activity_date),
        event_time,
        event_id
    )
) WITH CLUSTERING ORDER BY (
    event_time DESC,
    event_id ASC
);
```

### Why did we use this key?

```text
Partition key:
    student_id + activity_date

Clustering columns:
    event_time + event_id
```

This design groups a student's activities by date.

It also orders events within a daily partition.

### Example access patterns

1. Retrieve a student profile by ID.
2. Retrieve a student's activities for a specific day.
3. Retrieve the latest activities for a particular day.
4. Retrieve activities within a time range for a specific student and date.

### What should you learn from this project?

You should be able to explain:

- Why the student ID is part of the partition key.
- Why the date is included.
- Why event time is a clustering column.
- Why multiple tables may be required for different access patterns.
- How the schema affects data distribution.

---

# 🎤 CHAPTER 24 — INTERVIEW QUESTIONS WITH EXPLANATIONS

## Beginner questions

### 1. What is ScyllaDB?

ScyllaDB is a distributed wide-column NoSQL database designed for high-throughput and low-latency workloads.

### 2. What is a distributed database?

A database that distributes data and processing across multiple interconnected machines.

### 3. What is a cluster?

A group of database nodes working together.

### 4. What is a node?

An individual database instance participating in a cluster.

### 5. What is a partition?

A group of rows sharing the same partition-key value.

### 6. What is a partition key?

The column or columns that identify the partition to which a row belongs.

### 7. What is a clustering column?

A primary-key component that determines the order of rows inside a partition.

### 8. What is CQL?

Cassandra Query Language, a SQL-like query language supported by ScyllaDB.

### 9. What is a keyspace?

A logical container for tables and their replication configuration.

### 10. What is replication?

Maintaining multiple copies of data across nodes.

## Intermediate questions

### 11. Explain shard-per-core architecture.

ScyllaDB organizes execution around independent shards associated with CPU cores, reducing unnecessary shared-state coordination.

### 12. What is Seastar?

An asynchronous C++ framework used by ScyllaDB to implement its execution architecture.

### 13. What is a coordinator?

The node handling a client request and coordinating work with the relevant replicas.

### 14. What is a token?

A numerical value derived from a partition key and used in data distribution.

### 15. What is a tablet?

A logical unit of table partition space used in modern ScyllaDB data distribution.

### 16. What is RF?

Replication Factor: the number of replicas maintained for a partition.

### 17. What is quorum?

A majority of replicas.

### 18. What is a Memtable?

An in-memory structure that holds recent mutations.

### 19. What is an SSTable?

An immutable, ordered storage file on disk.

### 20. What is a commit log?

A sequential log of mutations used for durability and crash recovery.

## Advanced questions

### 21. Explain the write path.

A request is coordinated, routed to relevant replicas, processed through local durability and memory structures, and acknowledged according to the requested consistency level.

### 22. Explain the read path.

The coordinator contacts relevant replicas, retrieves required data from memory and disk structures, reconciles versions, and returns the result.

### 23. What is a hot partition?

A partition receiving disproportionately high traffic, potentially creating a workload bottleneck.

### 24. What is a tombstone?

A marker representing deleted data that helps replicas reconcile deletion state.

### 25. What is compaction?

The process of merging SSTables and managing obsolete versions and storage overhead.

### 26. What is the difference between vNodes and tablets?

vNodes represent token ranges assigned to nodes, while tablets are logical units of table partition space used for modern data placement and rebalancing.

### 27. Why is replication not backup?

Because replicated deletion or corruption can affect all copies, while independent backups provide recovery points.

### 28. Why are shard-aware drivers useful?

They can route requests more directly to the shard responsible for the data.

### 29. What is eventual consistency?

A model in which replicas may temporarily disagree but are expected to converge after updates propagate and conflicts are resolved.

### 30. Why is query-driven modeling important?

Because ScyllaDB's partition-oriented architecture rewards data models designed around the application's required access patterns.

---

# 📖 CHAPTER 25 — COMPLETE GLOSSARY

| Term | Explanation |
|---|---|
| Database | Organized system for storing information |
| DBMS | Software that manages databases |
| Relational database | Database organized around related tables |
| NoSQL | Family of nontraditional relational data models |
| Wide-column database | Database organized around partitions and columns |
| Distributed database | Database running across multiple machines |
| Cluster | Group of connected database nodes |
| Node | One database instance |
| Peer | Another participating cluster node |
| Datacenter | Logical grouping of nodes |
| Rack | Physical or logical failure-domain grouping |
| Coordinator | Node coordinating a client request |
| Shard | Independent execution unit within a node |
| CPU core | Individual processing unit |
| Thread | Execution sequence within a process |
| Lock | Synchronization mechanism for shared resources |
| Seastar | Asynchronous C++ framework |
| Asynchronous | Allows other work to progress while an operation is pending |
| Partition | Group of rows sharing a partition key |
| Partition key | Determines partition identity |
| Clustering column | Organizes rows inside a partition |
| Composite key | Key made from multiple columns |
| Token | Numerical value used for data distribution |
| vNode | Logical token range |
| Tablet | Logical unit of modern table data distribution |
| Replication | Maintaining multiple data copies |
| Replica | One copy of a partition |
| RF | Replication Factor |
| Quorum | Majority of replicas |
| Consistency level | Required replica responses |
| Gossip | Decentralized cluster-state communication |
| Raft | Distributed consensus algorithm |
| CQL | Cassandra Query Language |
| Keyspace | Logical container for tables |
| Schema | Definition of data organization |
| UUID | Universally Unique Identifier |
| Commit log | Sequential record of mutations |
| Memtable | In-memory write structure |
| SSTable | Immutable sorted storage file |
| LSM tree | Log-Structured Merge Tree |
| Bloom filter | Probabilistic membership-check structure |
| Compaction | Merging SSTables |
| Tombstone | Marker representing deleted data |
| TTL | Time To Live |
| Throughput | Work completed per unit of time |
| Latency | Time taken for an operation |
| Concurrency | Overlapping execution of operations |
| Bottleneck | Component limiting system performance |
| Hot partition | Partition receiving disproportionately high traffic |
| Backpressure | Control mechanism for excessive incoming work |
| Driver | Application library for database communication |
| Connection pool | Reusable database connections |
| Shard awareness | Routing that understands shard ownership |
| Tablet awareness | Routing that uses tablet placement information |

---

# 🏁 CHAPTER 26 — MODULE COMPLETION CHECKLIST

Do not mark this module complete merely because you read the headings.

Mark a topic complete when you can explain it without looking at the README.

## Database foundations

- [ ] Explain what a database is.
- [ ] Explain what a DBMS does.
- [ ] Understand relational databases.
- [ ] Understand NoSQL categories.
- [ ] Explain wide-column databases.
- [ ] Explain distributed systems.
- [ ] Compare horizontal and vertical scaling.

## ScyllaDB architecture

- [ ] Explain what ScyllaDB is.
- [ ] Understand clusters and nodes.
- [ ] Explain peer-to-peer architecture.
- [ ] Understand coordinators.
- [ ] Understand datacenters and racks.
- [ ] Explain shared-nothing architecture.

## Shard architecture

- [ ] Understand CPU cores and threads.
- [ ] Understand locks and contention.
- [ ] Explain shard-per-core architecture.
- [ ] Understand Seastar.
- [ ] Explain asynchronous execution.
- [ ] Understand data locality.

## Data distribution

- [ ] Explain partition keys.
- [ ] Understand tokens.
- [ ] Understand vNodes.
- [ ] Understand tablets.
- [ ] Compare tablets and vNodes.
- [ ] Understand data balancing.

## Replication and consistency

- [ ] Explain replication.
- [ ] Understand RF.
- [ ] Understand NetworkTopologyStrategy.
- [ ] Understand consistency levels.
- [ ] Calculate quorum.
- [ ] Explain eventual consistency.
- [ ] Understand LWT fundamentals.
- [ ] Explain why replication is not backup.

## Storage engine

- [ ] Explain LSM trees.
- [ ] Understand commit logs.
- [ ] Understand Memtables.
- [ ] Understand SSTables.
- [ ] Explain Bloom filters.
- [ ] Explain compaction.
- [ ] Understand tombstones.
- [ ] Understand TTL.

## Practical work

- [ ] Run ScyllaDB using Docker.
- [ ] Open CQL Shell.
- [ ] Create a keyspace.
- [ ] Create tables.
- [ ] Insert records.
- [ ] Retrieve records.
- [ ] Update records.
- [ ] Delete records.
- [ ] Design a partitioned messaging table.
- [ ] Connect using Python.

---

# 🦚 FINAL LESSON — THINK LIKE A DATABASE ENGINEER

Let's connect everything.

Suppose an application executes:

```sql
SELECT *
FROM messages
WHERE conversation_id =
    550e8400-e29b-41d4-a716-446655440000;
```

You should now be able to reason about the entire journey.

```text
                APPLICATION
                     |
                     v
                CQL DRIVER
                     |
                     v
              COORDINATOR NODE
                     |
                     v
              PARTITION IDENTIFIED
                     |
                     v
            DATA DISTRIBUTION LOOKUP
                     |
                     v
             RELEVANT REPLICAS FOUND
                     |
           +---------+---------+
           |                   |
           v                   v
        NODE A              NODE B
           |                   |
         SHARD               SHARD
           |                   |
      MEMTABLE/SSTABLE    MEMTABLE/SSTABLE
           |                   |
           +---------+---------+
                     |
                     v
             RESULT RECONCILIATION
                     |
                     v
               APPLICATION
```

Now imagine Node A fails.

You should understand why replication matters.

Imagine the partition grows too large.

You should understand why partition design matters.

Imagine thousands of requests target one conversation.

You should understand the possibility of a hot partition.

Imagine the database restarts.

You should understand the role of the commit log.

Imagine the number of SSTables grows.

You should understand compaction.

Imagine a request times out.

You should understand why blindly retrying every write can be dangerous.

**This is database engineering.**

It is not just writing CQL statements. It is understanding how data moves, where it lives, how it is protected, and how the system behaves under pressure.

And one final reminder:

🌱 Learn patiently.  
🧠 Question every design decision.  
🔬 Test your assumptions.  
💻 Build something real.  
🚀 Never confuse memorizing terminology with understanding a system.

**Module 01 complete when you can explain the architecture, draw the request flow, and build the laboratory without blindly copying commands.** ❤️
