# 🦂 ScyllaDB — Complete Technology Guide

> **From zero to production engineering: Understand, build, query, scale, monitor, and operate ScyllaDB.**
>
> 🧠 Learn the concepts.  
> 💻 Write real queries.  
> 🔬 Understand the internals.  
> 🏗️ Build practical applications.  
> 🚀 Learn how engineers operate distributed databases in production.

---

# 🌸 0. Welcome to ScyllaDB!

Imagine you're building an application with millions of users.

Every second:
- Thousands of users log in.
- Thousands of messages are sent.
- Millions of events are recorded.
- Applications request user information.
- Devices continuously send sensor data.
- Background services update records.

Your database must handle all of this without becoming a sleepy tortoise. 🐢

A traditional database might struggle if the workload grows beyond what its architecture can comfortably handle.

You could purchase a bigger server. But eventually, even that bigger server has limits.

So what if we distributed the work across multiple servers and designed the database engine to use modern CPU hardware extremely efficiently?

That's where **ScyllaDB** enters the conversation.

## 0.1 What exactly is ScyllaDB?

**ScyllaDB is a distributed NoSQL database designed for high-throughput, low-latency workloads.**

Let's break that sentence into understandable pieces.

| Term | Meaning |
|---|---|
| Distributed | Data and workload are spread across multiple machines. |
| NoSQL | A family of databases that do not rely exclusively on traditional relational table-and-join designs. |
| Throughput | How much work a system can complete in a given period. |
| Latency | How long one operation takes to complete. |
| Workload | The operations an application asks the database to perform. |

For example:

If a database processes 100,000 requests per second, that's its throughput under the tested conditions.

If one request takes 2 milliseconds, that's its latency.

A database can have high throughput but poor latency for individual requests, or low latency but limited throughput. Good engineering considers both.

ScyllaDB is built to deliver high performance while distributing work across multiple nodes and CPU cores.

## 0.2 Why does ScyllaDB exist?

Consider an application that stores 500 million user activity records.

A conventional single-server database may eventually encounter limitations involving:

- CPU capacity.
- Memory capacity.
- Disk throughput.
- Network bandwidth.
- Concurrent connections.
- Database contention.

**Contention** means multiple operations compete for the same resource.

Imagine 500 students trying to use one computer. The computer becomes a bottleneck.

Now give them multiple computers and distribute their work.

That's the basic idea behind horizontal scaling.

ScyllaDB was designed around distributed database principles and a highly optimized execution architecture.

## 0.3 Where is ScyllaDB useful?

Common workload categories include:

| Industry | Example |
|---|---|
| Social media | User timelines, activity feeds, messaging metadata |
| IoT | Device telemetry and sensor events |
| Gaming | Player state, leaderboards, session information |
| Finance | High-volume transaction-related data and event processing |
| Telecommunications | Subscriber and network-related records |
| E-commerce | Product activity, shopping events, user sessions |
| Observability | Application events and operational records |
| Real-time applications | Frequently accessed user and application state |

ScyllaDB is not automatically the best choice for every one of these systems.

The important question is whether its data model, consistency requirements, workload characteristics, and operational requirements match the application.

---

# 🗺️ 1. Complete Learning Map

We will study ScyllaDB through these areas.

| No. | Learning area | What you will understand |
|---:|---|---|
| 1 | Database Foundations | NoSQL, distributed databases, wide-column storage |
| 2 | Architecture | Nodes, clusters, shards, CPU architecture |
| 3 | Data Distribution | Partitioning, tokens, tablets, replication |
| 4 | Data Modeling | Keyspaces, tables, partition keys, clustering keys |
| 5 | CQL | Creating, inserting, updating, deleting, querying |
| 6 | Storage Engine | Memtables, SSTables, commit logs |
| 7 | Read and Write Paths | What happens internally when a request arrives |
| 8 | Consistency | Replication, consistency levels, quorum |
| 9 | Distributed Coordination | Gossip, Raft, lightweight transactions |
| 10 | Indexing | Secondary indexes, materialized views, search |
| 11 | Performance | Compaction, caching, concurrency, workload tuning |
| 12 | Application Development | Python, drivers, connection management |
| 13 | Advanced Features | CDC, counters, vector search, full-text search |
| 14 | Deployment | Docker, Linux, Kubernetes, ScyllaDB Operator |
| 15 | Operations | Repair, monitoring, backup, recovery |
| 16 | Security | Authentication, authorization, encryption |
| 17 | Production Engineering | Availability, scaling, capacity planning |
| 18 | Projects | Build real applications using ScyllaDB |

Every area is explained in this guide. This is not merely a list of topics to postpone.

---

# 🧱 2. Database Foundations

Before learning ScyllaDB, let's understand the database landscape.

## 2.1 What is a database?

A database is an organized system for storing, managing, retrieving, and modifying information.

Imagine a university application.

It may store:

- Student information.
- Course information.
- Attendance.
- Examination results.
- Fee records.

Instead of keeping everything in random files, we use a database to manage information systematically.

## 2.2 Relational databases

A relational database stores information in tables consisting of rows and columns.

Example:

**Students**

| student_id | name | branch | semester |
|---|---|---|---|
| 101 | Aman | CSE | 3 |
| 102 | Rahul | ECE | 3 |
| 103 | Sneha | IT | 3 |

Each row represents one student.

Each column represents a property of that student.

Examples of relational database systems include PostgreSQL and MySQL.

Relational databases are particularly useful when applications need:

- Relationships between entities.
- Complex joins.
- Transactions across multiple records.
- Structured constraints.
- Flexible analytical queries.

## 2.3 What is NoSQL?

NoSQL refers to database systems that use data models beyond the traditional relational-table model.

It does not mean that a database cannot use SQL-like queries.

It means that the database uses a different storage and data-management approach.

Common NoSQL categories include:

| Category | Data organization | Example |
|---|---|---|
| Key-value | Key mapped to a value | Redis |
| Document | JSON-like documents | MongoDB |
| Wide-column | Partitioned rows and columns | ScyllaDB |
| Graph | Nodes and relationships | Neo4j |
| Vector | Numerical embeddings | Milvus |

ScyllaDB belongs primarily to the wide-column database category.

## 2.4 What is a wide-column database?

A wide-column database organizes records using partitions and columns.

Unlike a simple relational-table design, a wide-column model is built around efficient access to groups of related data.

For example, suppose we store user messages.

A logical table could look like this:

| user_id | message_time | message |
|---|---|---|
| 101 | 10:00 | Hello |
| 101 | 10:02 | How are you? |
| 101 | 10:05 | Let's study |
| 102 | 10:01 | Good morning |

The database can organize all records belonging to user `101` together in one partition.

This makes a query such as:

"Give me the latest messages belonging to user 101"

a natural operation for the data model.

### Important distinction

A wide-column database is not simply a relational database with more columns.

Its partitioning and storage model are fundamental to how data is accessed.

You should design tables around the queries your application needs.

This is one of the most important ideas in ScyllaDB.

---

# 🏗️ 3. ScyllaDB Architecture

Now let's enter the engine room. 🔧

ScyllaDB is designed around distributed nodes and a specialized shard-per-core execution model.

## 3.1 Cluster

A **cluster** is a group of interconnected ScyllaDB nodes that collectively store and process data.

Example:

```text
                 APPLICATION
                      |
                      |
                SCYLLADB CLUSTER
                      |
          +-----------+-----------+
          |           |           |
        NODE 1      NODE 2      NODE 3
          |           |           |
       Storage     Storage     Storage
```

Instead of storing all information on one server, the cluster distributes information across multiple nodes.

A cluster can grow by adding nodes, subject to the deployment's topology and operational requirements.

## 3.2 Node

A node is one running ScyllaDB database instance.

It may run on:

- A physical server.
- A virtual machine.
- A cloud instance.
- A Kubernetes-managed machine or container environment.

Each node contributes resources such as:

- CPU.
- RAM.
- Storage.
- Network bandwidth.

For example:

```text
Cluster
  |
  +-- Node A
  |     +-- CPU
  |     +-- RAM
  |     +-- SSD
  |
  +-- Node B
  |     +-- CPU
  |     +-- RAM
  |     +-- SSD
  |
  +-- Node C
        +-- CPU
        +-- RAM
        +-- SSD
```

A node is not necessarily a separate physical computer. It is a database member with its own configured resources and identity.

## 3.3 Peer-to-peer architecture

ScyllaDB uses a peer-to-peer distributed architecture.

In a traditional primary-replica arrangement, one server may act as the primary writer while other servers maintain replicas.

ScyllaDB does not use that traditional fixed primary database node model for ordinary cluster operations.

Its nodes participate as peers.

A node receiving a request can coordinate the operation with other nodes that own the relevant data.

This helps avoid depending on one permanent central database server.

**Remember:** Peer-to-peer does not mean every node stores every record. Data ownership and replication determine where information is stored.

## 3.4 Shard-per-core architecture

This is one of ScyllaDB's most important engineering ideas.

A **CPU core** is an individual processing unit inside a processor.

A modern CPU may have multiple cores.

For example:

```text
CPU
+-------------------------------+
| Core 0 | Core 1 | Core 2 | Core 3 |
+-------------------------------+
```

Many database systems use shared internal structures and multiple threads that compete for shared resources.

ScyllaDB uses a different approach.

It divides a node into independent execution units called **shards**.

A shard is assigned responsibility for a portion of the node's data and work.

A simplified representation:

```text
                 SCYLLADB NODE
                       |
        +--------------+--------------+
        |              |              |
      SHARD 0        SHARD 1        SHARD 2
        |              |              |
      Core 0         Core 1         Core 2
        |              |              |
      Memory         Memory         Memory
        |              |              |
      Storage        Storage        Storage
```

Each shard manages its own execution resources.

### Why is this useful?

Imagine four workers.

Instead of allowing all four workers to fight over one shared notebook, each worker gets a separate notebook and handles their own assignments.

Less unnecessary coordination means less contention.

This design reduces the need for shared mutable state and locks in many critical execution paths.

### What is a lock?

A lock is a synchronization mechanism that controls access to a shared resource.

If one thread is modifying a shared object, another thread may need to wait.

Too much waiting can reduce performance.

ScyllaDB's architecture aims to minimize this kind of contention through isolation and explicit communication between shards.

### Does one shard always equal one physical CPU core?

The architecture is designed around CPU-core ownership, but actual deployment depends on CPU topology, affinity, configuration, and resource allocation.

Do not assume that every virtual CPU maps perfectly to an independent physical core.

## 3.5 Shared-nothing architecture

A shared-nothing design means that execution units own their resources rather than continuously competing for common mutable structures.

In ScyllaDB:

- Shards manage their own memory structures.
- Shards process their assigned work.
- Communication between shards is explicit.
- Cross-core coordination is reduced.

This design works particularly well with modern multi-core processors.

## 3.6 Asynchronous programming

ScyllaDB uses the Seastar framework, which provides an asynchronous execution model.

What does asynchronous mean?

Imagine ordering food.

**Synchronous approach:**

You place an order and stand at the counter doing nothing until the food is ready.

**Asynchronous approach:**

You place the order, receive a token, and do other work while the kitchen prepares your food.

In software, asynchronous operations allow a program to make progress on other work while waiting for an operation such as disk or network I/O.

This is especially useful in databases because many operations involve waiting for external resources.

---

# 🧭 4. Data Distribution: How ScyllaDB Knows Where Data Lives

A distributed database needs to answer an important question:

"If a user asks for a particular record, which server should receive the request?"

ScyllaDB uses partitioning and data-distribution mechanisms to solve this problem.

## 4.1 Partition

A partition is a group of rows associated with the same partition key.

Consider:

```text
messages
--------------------------------
user_id | time  | message
--------------------------------
101     | 10:00 | Hello
101     | 10:05 | Hi
101     | 10:10 | Welcome
102     | 10:01 | Good morning
102     | 10:06 | How are you?
```

If `user_id` is the partition key:

```text
Partition: user_id = 101
  10:00 -> Hello
  10:05 -> Hi
  10:10 -> Welcome

Partition: user_id = 102
  10:01 -> Good morning
  10:06 -> How are you?
```

Records belonging to one partition are managed together.

This is why selecting the correct partition key is so important.

## 4.2 Partition key

A partition key is the column or combination of columns used to identify a partition.

Example:

```sql
PRIMARY KEY (user_id, message_time)
```

Here:

- `user_id` is the partition key.
- `message_time` is the clustering column.

The partition key determines which partition contains the record.

The clustering column determines how rows are organized within that partition.

We will explore this in detail in the data-modeling section.

## 4.3 Hashing and tokens

ScyllaDB uses a partitioning mechanism that maps partition keys to tokens.

A **hash function** transforms an input into a numerical value.

Conceptually:

```text
user_id = 101
      |
      v
Hash function
      |
      v
Token = some numerical value
```

The token helps determine where the partition belongs in the cluster's data-distribution system.

A token is not the original user ID.

It is a numerical representation used for data placement.

## 4.4 Token ring and vNodes

Historically, Cassandra-compatible systems used a token-ring model.

Imagine all possible token values arranged around a circle.

```text
             NODE A
          /          \
       NODE D        NODE B
          \          /
             NODE C
```

Each node owns ranges of tokens.

A **virtual node**, commonly called a vNode, is a logical token range assigned to a node.

Multiple vNodes allow token ownership to be distributed across the cluster.

This is important historical architecture, and older ScyllaDB deployments and documentation may still use it.

## 4.5 Tablets: Modern data distribution

Modern ScyllaDB releases use **tablets** as a more flexible data-distribution mechanism.

A tablet is a logical portion of a table's partition space.

Each partition maps to a tablet, and the tablet has replicas according to the replication configuration.

Example:

```text
              TABLE
                |
       +--------+--------+
       |        |        |
    Tablet 1 Tablet 2 Tablet 3
       |        |        |
     Replicas Replicas Replicas
       |        |        |
     Nodes    Nodes    Nodes
```

### Why are tablets useful?

When a cluster grows or shrinks, data must be redistributed.

With tablet-based distribution, ScyllaDB can move tablet replicas between nodes and shards to balance ownership and resource utilization.

This helps make scaling more flexible.

### vNodes vs tablets

| Feature | vNodes | Tablets |
|---|---|---|
| Distribution unit | Token ranges | Logical table partitions |
| Placement | Token ownership | Tablet placement |
| Rebalancing | Traditional token movement | Tablet migration |
| Granularity | Token-range based | More flexible tablet-based |
| Usage | Legacy and older deployments | Modern tablet-based deployments |

Do not assume every ScyllaDB installation uses the same distribution mode. Version, configuration, and feature support matter.

---

# 🧬 5. Data Modeling

Now comes the part where many beginners make mistakes.

ScyllaDB is not designed around arbitrary relational queries.

Its data model should be designed according to the application's access patterns.

An **access pattern** is a specific way your application needs to read or write information.

Examples:

- Find a user by ID.
- Find all messages for a user.
- Find the latest 50 messages for a conversation.
- Find events for a device during a particular time range.

Before creating tables, identify these patterns.

## 5.1 Keyspace

A keyspace is a logical container for tables.

It is similar to a database namespace.

Example:

```sql
CREATE KEYSPACE social_app
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'datacenter1': 3
};
```

Let's understand every part.

- `CREATE KEYSPACE`: Creates a logical database namespace.
- `social_app`: The keyspace name.
- `replication`: Defines how data is replicated.
- `NetworkTopologyStrategy`: A replication strategy designed for datacenter-aware replication.
- `datacenter1`: The datacenter name.
- `3`: The replication factor for that datacenter.

The replication factor is explained shortly.

For a real cluster, use the actual datacenter name reported by the cluster.

Do not blindly copy `datacenter1`.

## 5.2 Table

A table stores structured records.

Example:

```sql
CREATE TABLE social_app.users (
    user_id UUID PRIMARY KEY,
    username TEXT,
    email TEXT
);
```

This creates a table with:

- `user_id`: A unique identifier.
- `username`: A text value.
- `email`: A text value.

`UUID` means Universally Unique Identifier.

It is a 128-bit identifier commonly represented as a string containing hexadecimal groups.

Example:

```text
550e8400-e29b-41d4-a716-446655440000
```

## 5.3 Primary key

A primary key uniquely identifies a row within the table's partitioning and clustering structure.

In ScyllaDB, the primary key has two important components:

1. Partition key.
2. Clustering columns.

Example:

```sql
PRIMARY KEY (user_id, message_time)
```

Here:

- `user_id` identifies the partition.
- `message_time` identifies and orders rows within that partition.

## 5.4 Composite partition keys

Sometimes one column is insufficient to distribute data effectively.

You can use multiple columns to construct a composite partition key.

Example:

```sql
PRIMARY KEY ((country, city), user_id)
```

Here:

```text
Partition key:
    country + city

Clustering column:
    user_id
```

The double parentheses indicate that `country` and `city` together form the partition key.

## 5.5 Clustering columns

Clustering columns determine the ordering of rows inside a partition.

Example:

```sql
CREATE TABLE social_app.messages (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender_id UUID,
    message TEXT,
    PRIMARY KEY ((conversation_id), message_time, message_id)
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

Let's understand the structure.

- `conversation_id`: Partition key.
- `message_time`: First clustering column.
- `message_id`: Second clustering column.

Rows belonging to the same conversation are stored in clustering order.

The descending time order is useful when retrieving recent messages first.

### Why is this powerful?

Instead of retrieving all messages and sorting them in application memory, the database can return records in the required clustering order.

Example query:

```sql
SELECT *
FROM social_app.messages
WHERE conversation_id = 123e4567-e89b-12d3-a456-426614174000
LIMIT 50;
```

The UUID must be valid and must correspond to the stored conversation.

## 5.6 Partition size and hot partitions

A partition can become very large if too many records are placed under one partition key.

This can create performance and operational problems.

A **hot partition** is a partition receiving disproportionately high traffic.

Example:

```text
Partition: global_counter
  |
  +-- Millions of requests
```

Every request targets the same logical partition.

This creates a bottleneck.

A better design may distribute records using a suitable combination of keys.

For time-series data, one possible design is:

```text
(device_id, day)
```

This spreads one device's records across daily partitions.

However, partitioning by day is not automatically correct for every workload. Consider query ranges, expected write rates, and partition sizes.

## 5.7 Denormalization

In relational databases, developers often normalize data to reduce duplication.

In ScyllaDB, denormalization is commonly used to support different access patterns efficiently.

Denormalization means storing some information more than once.

Suppose your application needs:

1. Messages by conversation.
2. Messages by sender.

You might maintain two tables:

```text
messages_by_conversation
messages_by_sender
```

Both may contain overlapping information.

Why?

Because each table is designed for a different query.

The trade-off is that the application must maintain both representations correctly.

**Remember:** Duplicate data is not automatically bad. Uncontrolled duplication and inconsistent updates are bad.

---

# 💻 6. CQL — Querying ScyllaDB

ScyllaDB supports CQL, the Cassandra Query Language.

CQL resembles SQL, but its query capabilities and data-access rules are different.

Do not assume that every SQL query works in CQL.

## 6.1 Create a table

```sql
CREATE TABLE social_app.users (
    user_id UUID PRIMARY KEY,
    username TEXT,
    age INT,
    city TEXT
);
```

## 6.2 Insert records

```sql
INSERT INTO social_app.users (
    user_id,
    username,
    age,
    city
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'aman',
    20,
    'Varanasi'
);
```

`INSERT` writes a row using its primary key.

In Cassandra-compatible databases, an insert generally behaves as an upsert.

An **upsert** means:

- Create the row if it does not exist.
- Update the specified columns if it already exists.

This is different from assuming that every insert must fail when a row already exists.

## 6.3 Read records

```sql
SELECT *
FROM social_app.users
WHERE user_id = 550e8400-e29b-41d4-a716-446655440000;
```

This query targets the primary key.

That is a natural and efficient access pattern.

## 6.4 Update records

```sql
UPDATE social_app.users
SET city = 'Lucknow'
WHERE user_id = 550e8400-e29b-41d4-a716-446655440000;
```

The `WHERE` clause identifies the row to update.

## 6.5 Delete records

```sql
DELETE FROM social_app.users
WHERE user_id = 550e8400-e29b-41d4-a716-446655440000;
```

This deletes the identified row.

## 6.6 Why arbitrary filtering is different

Suppose you execute:

```sql
SELECT *
FROM social_app.users
WHERE city = 'Varanasi';
```

If `city` is not part of the primary key and there is no suitable index or other supported access path, the query may be rejected or require an inefficient scan-like operation.

ScyllaDB encourages query-driven data modeling.

Do not design a relational schema first and expect every query to be efficient.

## 6.7 Batch operations

A CQL batch groups multiple mutations into one request.

Example:

```sql
BEGIN BATCH
INSERT INTO social_app.users (
    user_id, username
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'aman'
);

UPDATE social_app.users
SET username = 'aman_singh'
WHERE user_id = 550e8400-e29b-41d4-a716-446655440000;
APPLY BATCH;
```

However, batches are not a universal performance optimization.

Large batches can increase coordination overhead and create expensive partitions.

Use batches for appropriate mutation grouping, especially when their atomicity and scope are useful.

Avoid treating a batch as a replacement for a high-throughput ingestion pipeline.

---

# ⚙️ 7. Storage Engine Internals

Now let's understand how ScyllaDB stores information physically.

A database does not simply take every incoming record and immediately write it as a separate permanent file.

It uses internal structures to make writes efficient.

ScyllaDB uses an LSM-tree-inspired storage design.

## 7.1 What is an LSM tree?

LSM stands for **Log-Structured Merge Tree**.

It is a storage design optimized for write-heavy workloads.

Instead of repeatedly modifying data in place on disk, the system writes updates into memory structures and later flushes sorted data to disk.

This reduces the need for expensive random disk updates.

## 7.2 Commit log

A commit log is a sequential record of database mutations.

Before a mutation is considered safely persisted according to the configured durability behavior, the system records the operation in its commit-log mechanism.

Why?

Imagine your database receives:

```text
Balance updated from 500 to 700
```

The server suddenly loses power.

If the update existed only in volatile memory, it could be lost.

A durable log helps the database recover committed work after a crash.

A commit log is not a complete replacement for backups.

## 7.3 Memtable

A **Memtable** is an in-memory structure that stores recently written data.

Example:

```text
Incoming write
      |
      v
Commit log
      |
      v
Memtable
      |
      v
Flush to disk
```

Memtables are maintained per shard.

They accumulate updates until the database flushes their contents to disk.

## 7.4 SSTable

SSTable means **Sorted String Table**.

It is an immutable, sorted data file written to persistent storage.

Immutable means that the existing SSTable is not modified in place for ordinary updates.

New changes are written into new structures and eventually merged through compaction.

Example:

```text
MEMTABLE
   |
   | Flush
   v
SSTable-1
```

Later:

```text
New writes
    |
    v
Memtable
    |
    | Flush
    v
SSTable-2
```

Now the database may have multiple SSTables containing different versions of records.

## 7.5 Bloom filter

A Bloom filter is a probabilistic data structure used to determine whether a value is definitely absent from a set or might be present.

Suppose the database wants to find a partition.

Instead of opening every SSTable and searching blindly, it can consult Bloom filters.

A Bloom filter can say:

- Definitely not present.
- Might be present.

It can produce false positives, meaning it may say a value might exist when it does not.

But it is designed not to produce false negatives under its normal assumptions.

This helps reduce unnecessary disk reads.

## 7.6 Compaction

Compaction merges SSTables into new SSTables.

Why is this necessary?

Suppose a record is updated several times:

```text
SSTable 1: age = 18
SSTable 2: age = 19
SSTable 3: age = 20
```

The database needs to reconcile these versions when reading.

Compaction can merge the files and retain the appropriate live state while removing obsolete data when safe.

Compaction also helps manage tombstones and storage overhead.

## 7.7 Tombstones

A tombstone is a marker indicating that data has been deleted.

Why not immediately erase the record everywhere?

Because replicas may not all receive the deletion at the same time.

If one replica physically removed the record while another still held the old value, the old value might reappear during reconciliation.

A tombstone communicates the deletion across replicas.

Tombstones are eventually removed according to the database's garbage-collection and repair-related rules.

**Important:** Poorly designed queries and large deletion workloads can create excessive tombstones, harming read performance.

## 7.8 Compaction strategies

A compaction strategy determines how SSTables are grouped and merged.

Important strategies include:

### Incremental Compaction Strategy (ICS)

ICS is ScyllaDB's default compaction strategy in current documentation.

It incrementally organizes SSTables while managing storage and compaction work.

### Leveled Compaction Strategy (LCS)

LCS organizes SSTables into levels.

It is designed to provide controlled overlap between files at different levels, which can help read behavior for appropriate workloads.

### Time-Window Compaction Strategy (TWCS)

TWCS groups data according to time windows.

It is useful for certain time-series and time-based expiration workloads.

For example, sensor events that expire after a retention period may benefit from time-aware organization.

### Choosing a strategy

| Workload | Possible consideration |
|---|---|
| General workloads | ICS |
| Read-heavy workloads with predictable key access | LCS |
| Time-series data with TTL and time-based expiration | TWCS |

This is a starting point, not a universal rule. Benchmark with real data and retention patterns.

---

# 🔄 8. Read and Write Paths

Let's follow what happens when an application writes data.

## 8.1 Write path

Example:

```sql
INSERT INTO social_app.users (
    user_id,
    username
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'aman'
);
```

Simplified flow:

```text
Application
    |
    v
Coordinator Node
    |
    v
Identify partition and replicas
    |
    v
Send mutation to replicas
    |
    v
Commit log and Memtable
    |
    v
Replica acknowledgements
    |
    v
Return success when consistency condition is met
```

The exact internal sequence depends on the operation, durability settings, and version.

## 8.2 Read path

Suppose the application requests:

```sql
SELECT *
FROM social_app.users
WHERE user_id = 550e8400-e29b-41d4-a716-446655440000;
```

Simplified flow:

```text
Application
    |
    v
Coordinator
    |
    v
Locate replicas
    |
    v
Read relevant in-memory and disk structures
    |
    v
Reconcile versions and tombstones
    |
    v
Return result
```

The database may consult:

- Memtables.
- SSTables.
- Bloom filters.
- Index structures.
- Caches.
- Replica responses.

It does not necessarily read every SSTable.

---

# 🌍 9. Replication and Consistency

Distributed databases must handle failures.

Imagine three nodes:

```text
Node A
Node B
Node C
```

A record is stored on all three nodes.

If Node A goes offline, the other replicas may still serve the record.

This is replication.

## 9.1 Replication factor

The **Replication Factor (RF)** specifies how many replicas of a partition should exist.

Examples:

| RF | Copies |
|---:|---|
| 1 | One replica |
| 2 | Two replicas |
| 3 | Three replicas |

For example, RF = 3 means three replicas are maintained across appropriate nodes according to the replication strategy.

A replication factor of 3 does not mean three copies are stored on the same machine.

Replication placement is designed around cluster topology and failure domains.

## 9.2 SimpleStrategy

SimpleStrategy is a basic replication strategy.

It is generally intended for simple or test environments rather than production datacenter-aware deployments.

## 9.3 NetworkTopologyStrategy

NetworkTopologyStrategy is designed for datacenter-aware replication.

Example:

```sql
CREATE KEYSPACE production
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3,
    'dc2': 3
};
```

This requests three replicas in each configured datacenter.

Use the actual datacenter names reported by your cluster.

## 9.4 Consistency level

Replication alone does not define how many replicas must respond to a particular request.

That is controlled by the **consistency level**.

A consistency level determines how many replica acknowledgements are required for an operation to be considered successful.

Important levels:

| Level | Meaning |
|---|---|
| ONE | One replica must respond |
| TWO | Two replicas must respond |
| THREE | Three replicas must respond |
| QUORUM | A majority of replicas must respond |
| ALL | All replicas must respond |
| LOCAL_QUORUM | A majority in the local datacenter must respond |
| EACH_QUORUM | A quorum in each datacenter must respond |

For RF = 3:

```text
QUORUM = floor(3 / 2) + 1
       = 2
```

So two replica acknowledgements are required.

## 9.5 Read and write consistency

Suppose:

- RF = 3.
- Write consistency = QUORUM.
- Read consistency = QUORUM.

Then:

```text
Write quorum = 2
Read quorum  = 2
```

Because:

```text
Write quorum + Read quorum > RF
```

The read and write quorums overlap.

This is an important property for achieving certain consistency guarantees under the system's assumptions.

However, do not assume that every combination of consistency levels guarantees linearizability.

Ordinary quorum operations and lightweight transactions have different guarantees.

## 9.6 Eventual consistency

Eventual consistency means replicas may temporarily disagree but are expected to converge when updates are successfully propagated and conflicts are resolved.

For example:

```text
Node A: username = aman
Node B: username = aman
Node C: username = old_name
```

For a short period, the replicas may disagree.

After successful propagation and reconciliation, they should converge.

## 9.7 Stronger consistency

Applications that require stronger coordination can use higher consistency levels or lightweight transactions for supported operations.

The correct choice depends on:

- Application correctness.
- Availability requirements.
- Latency budget.
- Failure behavior.
- Multi-datacenter topology.

Do not select `ALL` simply because it sounds safer. It also makes operations unavailable if any required replica cannot respond.

---

# 🗳️ 10. Distributed Coordination: Gossip and Raft

A cluster needs to know which nodes exist and how cluster-wide metadata changes are coordinated.

## 10.1 Gossip protocol

Gossip is a decentralized communication protocol.

Nodes periodically exchange information about cluster membership and state.

Imagine three people sharing news:

- Person A tells B.
- B tells C.
- C tells A.

Information gradually spreads through the group.

Similarly, gossip helps nodes learn about other nodes and their status.

Gossip is associated with ScyllaDB's traditional cluster membership and topology mechanisms.

## 10.2 Raft consensus

Raft is a distributed consensus algorithm.

Consensus means that a group of nodes can agree on an ordered sequence of changes.

Raft uses:

- Leaders.
- Followers.
- Terms.
- Log replication.
- Heartbeats.
- Leader election.

A leader coordinates the replication of entries in the Raft log.

If the leader fails, the remaining members can elect another leader when the required quorum is available.

## 10.3 Why does ScyllaDB use Raft?

ScyllaDB historically relied on gossip for topology and schema changes and Paxos for lightweight transactions.

Raft is used to provide stronger coordination for distributed metadata and topology-related operations in newer architecture.

The migration and supported behavior depend on the ScyllaDB version and feature configuration.

**Important distinction:** Raft is not a replacement for every ordinary data-replication operation. It is a consensus mechanism used for specific coordination responsibilities.

---

# 🔐 11. Lightweight Transactions (LWT)

Sometimes an application must perform an update only if a condition is true.

Example:

"Reserve this username only if nobody has reserved it."

A normal read followed by a normal write can be unsafe when multiple clients perform the same operation concurrently.

Two clients may both read that the username is available.

Then both attempt to claim it.

This is a race condition.

## 11.1 What is a race condition?

A race condition occurs when the result of an operation depends on the timing or ordering of concurrent operations.

Example:

```text
Client A: Username is available
Client B: Username is available

Client A: Claim username
Client B: Claim username
```

Without appropriate coordination, both clients may believe they succeeded.

## 11.2 Conditional update

ScyllaDB supports lightweight transactions using conditional CQL operations.

Example:

```sql
INSERT INTO social_app.usernames (
    username,
    user_id
)
VALUES (
    'aman',
    550e8400-e29b-41d4-a716-446655440000
)
IF NOT EXISTS;
```

The operation succeeds only if the row does not already exist.

LWT uses consensus-based coordination and has additional latency and cost compared with ordinary writes.

Use it when conditional correctness matters, not for every write.

---

# 🔎 12. Indexing and Search

A database index helps locate records using a particular access path.

Without an appropriate index or primary-key access pattern, a query may need to examine too much data.

ScyllaDB supports several indexing-related features, but they should be chosen carefully.

## 12.1 Secondary indexes

A secondary index provides an additional lookup path for a column that is not the main partition key.

Example:

```sql
CREATE INDEX users_city_idx
ON social_app.users (city);
```

This creates an index on `city`.

A query may then use:

```sql
SELECT *
FROM social_app.users
WHERE city = 'Varanasi';
```

Whether this is an appropriate design depends on the index type, workload, cardinality, data distribution, and supported query pattern.

An index is not free.

It consumes resources and adds maintenance work during writes.

## 12.2 Materialized views

A materialized view is a database-maintained alternate representation of table data.

It can support another access pattern.

Think of it as another organized view of information that the database maintains as the underlying data changes.

Materialized views have restrictions and operational considerations.

Do not create one simply because a relational database would use a normal view.

## 12.3 Full-text search

ScyllaDB offers full-text search capabilities using indexed text and relevance scoring, including BM25-based ranking in supported configurations.

BM25 is a ranking algorithm used in information retrieval.

It estimates how relevant a document is to a search query using factors such as term frequency and document length.

This is different from ordinary exact-match database filtering.

## 12.4 Vector search

ScyllaDB also provides vector-search capabilities in supported releases and configurations.

A vector is a list of numerical values representing information.

Example:

```text
[0.12, 0.89, -0.34, 0.51]
```

An AI embedding model can convert text or other content into vectors.

A vector database or vector-search engine can compare these representations to find similar content.

Common similarity measures include:

- Cosine similarity.
- Euclidean distance.
- Dot product.

ScyllaDB's vector-search feature can support similarity-based retrieval as part of an application architecture.

However, evaluate its indexing, query, filtering, and operational characteristics against specialized vector databases before selecting it for a large retrieval system.

---

# 📡 13. Change Data Capture (CDC)

Change Data Capture is a mechanism for tracking changes made to database tables.

Imagine an order table.

Initially:

```text
order_id = 101
status = CREATED
```

Later:

```text
order_id = 101
status = PAID
```

Then:

```text
order_id = 101
status = SHIPPED
```

A downstream application may need to know about each transition.

For example:

- A notification service sends an update.
- An analytics service records the event.
- A search service updates its document.
- An audit system records the change.

CDC provides a way to consume database changes.

CDC is not automatically an unlimited historical audit log. Its retention and processing behavior must be configured and managed.

---

# 🧮 14. Counters and TTL

## 14.1 Counters

A counter column is designed for incrementing and decrementing values.

Example concept:

```text
post_id = 101
likes = 500
```

When a user likes the post, the counter increases.

Counters have special operational and consistency behavior.

They are not interchangeable with ordinary integer columns.

Use them only when their specific semantics fit the application.

## 14.2 TTL

TTL means **Time To Live**.

It specifies how long data should remain valid before it expires.

Example:

```sql
INSERT INTO social_app.sessions (
    session_id,
    username
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'aman'
)
USING TTL 3600;
```

`3600` means one hour in seconds.

TTL is useful for:

- Temporary sessions.
- Short-lived tokens.
- Expiring application state.
- Temporary event data.

Expired values are not necessarily physically removed from disk immediately.

Their cleanup depends on storage and compaction processes.

---

# 🐍 15. Application Development with Python

Now let's connect ScyllaDB to a real application.

We will use Python because it is widely used for backend development, APIs, data engineering, and AI applications.

## 15.1 Install a ScyllaDB-compatible driver

ScyllaDB provides its own Python driver.

A driver is a library that allows application code to communicate with a database using its network protocol.

Install the ScyllaDB Python driver using its official package instructions.

A typical installation command is:

```bash
pip install scylla-driver
```

Use a supported driver version and Python version combination.

## 15.2 Connect to ScyllaDB

```python
from cassandra.cluster import Cluster

cluster = Cluster(["127.0.0.1"])

session = cluster.connect()

print("Connected to ScyllaDB!")
```

The ScyllaDB Python driver exposes Cassandra-compatible APIs.

## 15.3 Select a keyspace

```python
session.set_keyspace("social_app")
```

This tells the session which keyspace to use by default.

## 15.4 Execute a query

```python
rows = session.execute(
    "SELECT * FROM users"
)

for row in rows:
    print(row)
```

## 15.5 Insert data safely

Use prepared statements and bound parameters instead of building queries through unsafe string concatenation.

```python
prepared = session.prepare("""
    INSERT INTO users (
        user_id,
        username,
        age,
        city
    )
    VALUES (?, ?, ?, ?)
""")

session.execute(
    prepared,
    (
        "550e8400-e29b-41d4-a716-446655440000",
        "aman",
        20,
        "Varanasi"
    )
)
```

The exact parameter types should match the table schema. For UUID columns, use an appropriate UUID object rather than relying on string conversion.

## 15.6 Connection pooling

A connection pool maintains reusable database connections.

Instead of opening and closing a new connection for every request, the application reuses established connections.

This reduces connection setup overhead.

ScyllaDB-aware drivers also provide optimizations such as shard awareness and tablet awareness where supported.

## 15.7 Why use the ScyllaDB driver?

ScyllaDB-aware drivers can understand the database's shard-per-core architecture.

They can establish connections that target shards more directly.

They may also use tablet information to route requests more efficiently.

A generic Cassandra driver may connect successfully because ScyllaDB supports the CQL binary protocol, but it may not take advantage of all ScyllaDB-specific routing optimizations.

---

# 🐳 16. Running ScyllaDB Locally

Let's get our hands dirty. 😎

The easiest development setup is Docker.

## 16.1 What is Docker?

Docker packages applications and their dependencies into containers.

A container is an isolated runtime environment.

Instead of manually installing every database dependency on your operating system, you can run ScyllaDB in a container.

## 16.2 Start a single-node development instance

```bash
docker run --name scylla \
    -d \
    -p 9042:9042 \
    scylladb/scylla
```

Port `9042` is commonly used for CQL client connections.

This is a development starting point, not a complete production configuration.

## 16.3 Open CQL Shell

```bash
docker exec -it scylla cqlsh
```

CQL Shell is an interactive command-line tool for executing CQL statements.

You can now create a keyspace and tables.

## 16.4 Check cluster status

```bash
docker exec -it scylla nodetool status
```

`nodetool` is an operational command-line utility for inspecting and managing ScyllaDB nodes.

## 16.5 Persistent storage

A container can be removed and recreated.

If data exists only in the container's writable layer, removing the container can destroy that data.

A persistent volume stores database files outside the temporary container layer.

Example:

```bash
docker run --name scylla \
    -d \
    -p 9042:9042 \
    -v scylla-data:/var/lib/scylla \
    scylladb/scylla
```

The named volume `scylla-data` persists independently of the container lifecycle.

**Important:** Persistent storage is not a backup. A disk failure or accidental deletion can still destroy data.

---

# ☸️ 17. Kubernetes and ScyllaDB Operator

Kubernetes is a platform for managing containerized applications across clusters of machines.

It helps manage:

- Deployment.
- Scheduling.
- Scaling.
- Service discovery.
- Health checks.
- Persistent storage.

ScyllaDB is stateful software, meaning it must preserve data across restarts and rescheduling.

That makes database deployment more complicated than deploying a stateless web server.

## 17.1 Pod

A Pod is Kubernetes' smallest deployable unit.

It contains one or more containers that share certain resources.

A ScyllaDB node can run inside a Kubernetes Pod.

## 17.2 StatefulSet

A StatefulSet manages stateful workloads that need stable identities and persistent storage.

Unlike a basic Deployment, StatefulSets are designed to maintain predictable identities for their Pods.

Database nodes benefit from stable identities and persistent volumes.

## 17.3 PersistentVolume and PersistentVolumeClaim

A PersistentVolume represents storage available to the cluster.

A PersistentVolumeClaim is a request for storage by an application.

Example:

```text
ScyllaDB Pod
    |
    v
PersistentVolumeClaim
    |
    v
PersistentVolume
    |
    v
Physical or Cloud Storage
```

If a Pod restarts, its data can remain available through its persistent storage.

## 17.4 ScyllaDB Operator

A Kubernetes Operator is software that automates the lifecycle management of a particular application.

The ScyllaDB Operator helps manage ScyllaDB clusters in Kubernetes.

It can automate tasks such as:

- Provisioning.
- Scaling.
- Upgrades.
- Repairs.
- Backups.
- Monitoring integration.

Instead of manually managing every Kubernetes object, you declare the desired cluster configuration.

The Operator works to bring the actual deployment toward that desired state.

### Important production warning

Running a database on Kubernetes does not automatically make it production-ready.

You must plan:

- Storage performance.
- CPU pinning and resource allocation.
- Memory configuration.
- Rack and datacenter topology.
- Network requirements.
- Failure domains.
- Backup and restore.
- Upgrade compatibility.

---

# 📊 18. Monitoring and Observability

A database may be running while performing terribly.

For example:

- Requests take too long.
- Disk usage is increasing.
- Compaction is falling behind.
- Replicas are unavailable.
- Nodes are overloaded.

Monitoring helps engineers detect these conditions.

## 18.1 Metrics

Metrics are numerical measurements of system behavior.

Examples:

| Metric | What it tells you |
|---|---|
| CPU utilization | How busy the processor is |
| Memory utilization | How much memory is being used |
| Disk latency | How long storage operations take |
| Request latency | How long database requests take |
| Throughput | How many operations are processed |
| Pending compactions | Whether compaction work is accumulating |
| Dropped messages | Whether internal messages are being discarded |
| Connection count | How many client connections exist |

## 18.2 Prometheus

Prometheus is a monitoring system that collects numerical metrics from configured targets.

ScyllaDB exposes metrics that can be collected by Prometheus.

## 18.3 Grafana

Grafana visualizes metrics using dashboards.

A database dashboard might show:

```text
CPU Usage
Memory Usage
Read Latency
Write Latency
Disk Usage
Compaction Activity
Node Health
```

A dashboard makes trends easier to understand.

## 18.4 Logging

Logs are textual records of events.

Example:

```text
2026-12-21 10:15:00 INFO Node started
2026-12-21 10:15:02 INFO Connected to cluster
2026-12-21 10:15:10 WARN Request latency elevated
```

Logs help engineers investigate what happened.

## 18.5 Distributed tracing

Tracing follows one request as it travels through multiple services.

Example:

```text
Frontend
   |
   v
API Service
   |
   v
Authentication
   |
   v
ScyllaDB
```

If the request takes two seconds, tracing can help identify which component consumed most of that time.

OpenTelemetry is a widely used framework for collecting traces, metrics, and logs.

---

# 🔐 19. Security

A production database may contain user records, private messages, device data, or financial information.

Security must be designed into the system.

## 19.1 Authentication

Authentication answers:

"Who are you?"

A client provides credentials or another supported identity mechanism.

The database verifies the identity.

## 19.2 Authorization

Authorization answers:

"What are you allowed to do?"

For example:

```text
Application User:
    Read user profiles

Application Admin:
    Read and modify user profiles

Database Operator:
    Manage database operations
```

Use appropriate roles and permissions.

## 19.3 TLS encryption

TLS protects network communication.

Without encryption, sensitive information could potentially be exposed while traveling between the application and database.

TLS helps protect data in transit.

## 19.4 Encryption at rest

Encryption at rest protects stored data.

It is commonly implemented using encrypted storage, filesystem encryption, or supported database encryption mechanisms.

## 19.5 Secrets management

Never store production database passwords directly in source code.

Bad:

```python
PASSWORD = "my-production-password"
```

Better:

```python
import os

PASSWORD = os.environ["SCYLLA_PASSWORD"]
```

For production, use a proper secrets-management solution and restrict access to secrets.

---

# 🛠️ 20. Backup, Restore, and Disaster Recovery

Replication and backup solve different problems.

Let's understand this carefully.

## 20.1 Why replication is not a backup

Suppose a user accidentally deletes a record.

If that deletion is replicated, every replica may eventually reflect the deletion.

Replication protects against certain node failures.

It does not automatically protect against accidental deletion, application bugs, or malicious changes.

That's why backups are essential.

## 20.2 Snapshot backup

A snapshot captures a point-in-time representation of database files.

ScyllaDB provides snapshot mechanisms through `nodetool`.

Example:

```bash
nodetool snapshot
```

A cluster-wide backup must account for every relevant node and the consistency requirements of the backup process.

## 20.3 Native backup

ScyllaDB also supports native backup mechanisms that can store SSTables in S3-compatible object storage.

ScyllaDB Manager can coordinate operational tasks such as backups and repairs.

## 20.4 Restore

A backup is useful only if it can be restored.

A restore plan should specify:

- What is being restored.
- Which backup is selected.
- Where data will be restored.
- Which schema is required.
- How consistency will be verified.
- How applications will reconnect.

Test restores regularly.

## 20.5 RPO and RTO

Two important disaster-recovery concepts:

**RPO — Recovery Point Objective**

How much data loss, measured in time, is acceptable?

Example:

An RPO of five minutes means the organization aims to lose no more than five minutes of data under the defined recovery scenario.

**RTO — Recovery Time Objective**

How long can the service remain unavailable?

Example:

An RTO of 30 minutes means the service should be restored within 30 minutes.

These are business requirements that influence technical architecture.

---

# 🚀 21. Scaling and Performance Engineering

ScyllaDB is designed to scale, but scaling must be planned.

## 21.1 Vertical scaling

Vertical scaling means giving a node more resources.

Examples:

- More CPU.
- More RAM.
- Faster storage.
- Better network capacity.

## 21.2 Horizontal scaling

Horizontal scaling means adding more nodes.

Example:

```text
Before:

Node A
Node B

After:

Node A
Node B
Node C
Node D
```

Adding nodes can increase aggregate capacity, but data must be distributed and replicated appropriately.

## 21.3 Capacity planning

Capacity planning estimates how much infrastructure a workload needs.

Consider:

- Dataset size.
- Replication factor.
- Growth rate.
- Write throughput.
- Read throughput.
- Request latency targets.
- Compaction overhead.
- Backup requirements.
- Failure tolerance.

Example:

Suppose your application stores 2 TB of logical data.

With RF = 3, the replicated logical data volume is approximately:

```text
2 TB × 3 = 6 TB
```

This is only a starting estimate.

Actual disk requirements also depend on:

- SSTable overhead.
- Compaction space.
- Temporary files.
- Snapshots.
- Data distribution.
- Free-space headroom.

Do not provision exactly 6 TB and expect a comfortable production system.

## 21.4 Latency optimization

Latency can be affected by:

- Poor partition design.
- Hot partitions.
- Disk performance.
- CPU saturation.
- Network congestion.
- Too many tombstones.
- Inefficient consistency settings.
- Poor client routing.
- Excessive compaction pressure.

A good engineer measures before changing configuration.

---

# 🧪 22. Practical Engineering Lab

Now let's combine the concepts into one working example.

We will build a small messaging data model.

## 22.1 Requirements

The application needs to:

1. Store conversations.
2. Store messages.
3. Retrieve the latest messages for a conversation.
4. Retrieve messages by a specific message identifier.
5. Expire temporary session data.

## 22.2 Create a keyspace

```sql
CREATE KEYSPACE messaging
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'datacenter1': 3
};
```

Use the correct datacenter name and a replication factor supported by the actual cluster.

## 22.3 Create conversations

```sql
CREATE TABLE messaging.conversations (
    conversation_id UUID PRIMARY KEY,
    created_at TIMESTAMP,
    title TEXT
);
```

## 22.4 Create messages by conversation

```sql
CREATE TABLE messaging.messages_by_conversation (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender_id UUID,
    content TEXT,
    PRIMARY KEY (
        (conversation_id),
        message_time,
        message_id
    )
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

This table is designed for retrieving messages belonging to a conversation.

## 22.5 Create messages by sender

```sql
CREATE TABLE messaging.messages_by_sender (
    sender_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    conversation_id UUID,
    content TEXT,
    PRIMARY KEY (
        (sender_id),
        message_time,
        message_id
    )
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

This second table supports a different access pattern.

The application must write to both tables consistently.

## 22.6 Query the latest messages

```sql
SELECT *
FROM messaging.messages_by_conversation
WHERE conversation_id = 550e8400-e29b-41d4-a716-446655440000
LIMIT 50;
```

## 22.7 What did we learn?

This small example demonstrates:

- Keyspaces.
- Tables.
- Partition keys.
- Clustering columns.
- Denormalization.
- Query-driven data modeling.
- Ordered retrieval.
- Distributed database design.

This is the kind of thinking you need when building real applications.

---

# 🏆 23. Major Industry Use Cases

## 23.1 Messaging systems

Store:

- Conversation metadata.
- Message history.
- Delivery state.
- User activity.

A partition can be designed around a conversation identifier.

However, very large conversations may require bucketing or another partitioning strategy to control partition size.

## 23.2 IoT telemetry

Imagine 100,000 devices sending readings every few seconds.

Store:

- Device ID.
- Timestamp.
- Temperature.
- Humidity.
- Status.

Time-based partitioning can help organize this information.

## 23.3 Gaming systems

Store:

- Player state.
- Game sessions.
- Inventory.
- Events.
- Activity history.

The system can distribute records across partitions and nodes.

## 23.4 Social media feeds

Store:

- User activity.
- Posts.
- Timeline entries.
- Notifications.

Different query patterns may require multiple denormalized tables.

## 23.5 AI application memory

An AI application can store:

- User activity.
- Conversation metadata.
- Session state.
- Event history.
- Selected embeddings or retrieval metadata.

ScyllaDB may serve as part of the application's operational data layer.

A specialized vector database may still be preferable when advanced vector indexing and retrieval are central to the workload.

---

# 🧠 24. ScyllaDB vs Other Databases

| Database | Main strength | Typical use |
|---|---|---|
| PostgreSQL | Relational model and SQL | Transactional applications |
| MySQL | Relational database ecosystem | Web applications |
| MongoDB | Document-oriented storage | Flexible JSON-like records |
| Redis | In-memory data structures | Caching and fast ephemeral data |
| Cassandra | Distributed wide-column storage | Large distributed workloads |
| ScyllaDB | High-performance distributed wide-column storage | Low-latency, high-throughput workloads |
| Milvus | Vector retrieval | Similarity search and AI retrieval |
| Elasticsearch | Search and analytics | Full-text search and log analysis |

## 24.1 ScyllaDB vs Cassandra

ScyllaDB is heavily influenced by Cassandra's architecture and data model.

Both support CQL and related concepts such as:

- Keyspaces.
- Tables.
- Partition keys.
- Clustering columns.
- Replication.
- Consistency levels.

ScyllaDB differentiates itself through its C++ implementation, Seastar-based asynchronous architecture, and shard-per-core execution model.

ScyllaDB-specific drivers can also exploit shard-aware routing.

Compatibility does not mean every operational feature, extension, configuration, or behavior is identical.

---

# 🧰 25. Engineering Challenges

A good database engineer must understand problems, not just syntax.

Try to solve these.

### Challenge 1 — Hot partition

Your application stores all user events under one partition key.

Traffic suddenly increases.

**Question:** Why could this become a bottleneck?

Think about partition ownership, request concentration, and write distribution.

### Challenge 2 — Large partitions

One partition grows to several gigabytes.

**Question:** What problems could this cause?

Think about memory, compaction, repair, and read behavior.

### Challenge 3 — Slow queries

A query becomes slow after the dataset grows.

**Question:** How would you investigate it?

Possible areas:

- Query design.
- Partition size.
- Indexing.
- Disk latency.
- CPU saturation.
- Tombstones.
- Compaction.

### Challenge 4 — Node failure

One node becomes unavailable.

**Question:** What happens to data stored on that node?

Consider RF, replica placement, consistency level, and failure-domain design.

### Challenge 5 — Accidental deletion

An application deletes important records.

**Question:** Why might replication fail to protect you?

Because deletion can propagate to replicas. You need a suitable backup and recovery strategy.

### Challenge 6 — Duplicate username

Two users attempt to register the same username simultaneously.

**Question:** How would you prevent conflicting claims?

Consider a lightweight transaction using `IF NOT EXISTS`.

---

# 🎓 26. Interview Questions

## Beginner

1. What is ScyllaDB?
2. What is a NoSQL database?
3. What is a wide-column database?
4. What is a keyspace?
5. What is a table?
6. What is CQL?
7. What is a primary key?
8. What is a partition key?
9. What is a clustering column?
10. What is denormalization?

## Intermediate

11. What is a cluster?
12. What is a node?
13. What is a shard?
14. Explain shard-per-core architecture.
15. What is a replication factor?
16. What is a consistency level?
17. What is QUORUM?
18. What is a token?
19. What are vNodes?
20. What are tablets?
21. What is a Memtable?
22. What is an SSTable?
23. What is a commit log?
24. What is a Bloom filter?
25. What is compaction?

## Advanced

26. Explain the ScyllaDB write path.
27. Explain the ScyllaDB read path.
28. What is a tombstone?
29. Why are hot partitions problematic?
30. What is a lightweight transaction?
31. How does Raft work at a high level?
32. What is the purpose of gossip?
33. What is CDC?
34. What is TWCS?
35. How do shard-aware drivers work?
36. What is tablet-aware routing?
37. Why is replication not a backup?
38. What is NetworkTopologyStrategy?
39. How would you investigate high read latency?
40. How would you design a messaging database?

## Production Engineering

41. How would you plan capacity for a growing cluster?
42. What happens when a node fails?
43. How do you safely add a node?
44. What is the role of ScyllaDB Operator?
45. How would you monitor a production cluster?
46. How do you plan disaster recovery?
47. What is the difference between RPO and RTO?
48. How do you avoid hot partitions?
49. How do you choose a compaction strategy?
50. How would you migrate an application from Cassandra to ScyllaDB?

---

# 📚 27. Glossary — Technical Words Without the Headache

| Term | Simple explanation |
|---|---|
| Database | Organized information storage system |
| NoSQL | Database family beyond traditional relational models |
| Distributed system | Multiple machines working together |
| Cluster | Group of connected database nodes |
| Node | One database member |
| Shard | Independent execution and data-management unit |
| CPU core | Individual processing unit inside a CPU |
| Partition | Group of rows sharing a partition key |
| Partition key | Determines the partition |
| Clustering key | Organizes rows inside a partition |
| Token | Numerical value used for data distribution |
| vNode | Logical token range |
| Tablet | Logical unit of modern table data distribution |
| Replication | Maintaining multiple copies of data |
| RF | Number of replicas |
| Consistency level | Required replica responses for an operation |
| Quorum | Majority of replicas |
| Gossip | Protocol for exchanging cluster-state information |
| Raft | Distributed consensus algorithm |
| LWT | Conditional transaction mechanism |
| CQL | Cassandra Query Language |
| Memtable | In-memory write structure |
| SSTable | Immutable sorted storage file |
| Commit log | Durable record of mutations |
| Bloom filter | Probabilistic structure for checking possible membership |
| Compaction | Merging SSTables |
| Tombstone | Marker representing deleted data |
| TTL | Time To Live |
| CDC | Change Data Capture |
| Throughput | Operations processed per unit of time |
| Latency | Time taken by an operation |
| Hot partition | Partition receiving disproportionately high traffic |
| Denormalization | Storing duplicate representations for access efficiency |
| LSM tree | Write-optimized storage structure |
| Operator | Software automating application operations in Kubernetes |
| RPO | Acceptable data-loss window |
| RTO | Acceptable recovery time |

---

# 🗂️ 28. Suggested Repository Structure

Use this structure to organize your ScyllaDB learning journey.

```text
ScyllaDB/
│
├── README.md
│
├── Module-01/
│   ├── README.md
│   ├── architecture.md
│   ├── data-modeling.md
│   ├── cql-basics.md
│   └── exercises/
│
├── Module-02/
│   ├── README.md
│   ├── advanced-cql.md
│   ├── python-integration.md
│   ├── indexing-search.md
│   ├── performance-tuning.md
│   └── projects/
│
├── Module-03/
│   ├── README.md
│   ├── deployment.md
│   ├── monitoring.md
│   ├── security.md
│   ├── backup-recovery.md
│   └── production-project/
│
├── Labs/
│   ├── docker/
│   ├── cql/
│   ├── python/
│   └── kubernetes/
│
└── Notes/
    ├── glossary.md
    ├── interview-questions.md
    └── troubleshooting.md
```

---

# ✅ 29. Completion Checklist

By the end of your ScyllaDB learning journey, you should be able to:

### Foundations
- [ ] Explain NoSQL and wide-column databases.
- [ ] Explain ScyllaDB's purpose.
- [ ] Understand clusters and nodes.
- [ ] Explain shard-per-core architecture.

### Data modeling
- [ ] Create keyspaces.
- [ ] Create tables.
- [ ] Select partition keys.
- [ ] Select clustering columns.
- [ ] Design tables around access patterns.
- [ ] Understand denormalization.
- [ ] Identify hot partitions.

### Database internals
- [ ] Explain the write path.
- [ ] Explain the read path.
- [ ] Understand commit logs.
- [ ] Understand Memtables and SSTables.
- [ ] Explain Bloom filters.
- [ ] Understand compaction and tombstones.

### Distributed systems
- [ ] Understand replication factor.
- [ ] Understand consistency levels.
- [ ] Explain quorum.
- [ ] Understand tablets and vNodes.
- [ ] Understand gossip and Raft.
- [ ] Understand lightweight transactions.

### Development
- [ ] Connect using Python.
- [ ] Use prepared statements.
- [ ] Implement CRUD operations.
- [ ] Design a messaging data model.
- [ ] Handle connection failures.

### Production
- [ ] Run ScyllaDB using Docker.
- [ ] Understand Kubernetes deployment.
- [ ] Understand ScyllaDB Operator.
- [ ] Monitor database health.
- [ ] Configure appropriate security.
- [ ] Plan backups and restores.
- [ ] Understand scaling and capacity planning.

---

# 🦚 30. Final Lesson

Let's finish with one important engineering lesson.

ScyllaDB is not simply a database where you memorize:

```sql
INSERT
SELECT
UPDATE
DELETE
```

The real engineering skill is understanding what happens behind those statements.

When you write:

```sql
SELECT *
FROM messages
WHERE conversation_id = ...;
```

You should be able to reason about:

1. How the partition key identifies the partition.
2. How the partition maps to a tablet or token range.
3. Which nodes own the relevant replicas.
4. How the coordinator handles the request.
5. How shards process the operation.
6. How Memtables, SSTables, and indexes help retrieve data.
7. How consistency requirements affect the response.
8. How the application receives the result.

That is the difference between someone who merely knows database syntax and someone who understands database engineering.

And remember:

**Don't just learn how to make a database work. Learn why it works, when it stops working, and how to make it work again.** ❤️

One concept at a time. One experiment at a time. One production problem at a time.

No rushing through headings and pretending we learned the subject. We understand it properly, then move forward. 🚀
