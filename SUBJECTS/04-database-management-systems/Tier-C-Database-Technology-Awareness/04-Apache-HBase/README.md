
# 🐘 Apache HBase — Complete Technology Study

## Tier C · Technology 04/12

> 🧭 **Our mission:** Understand Apache HBase from absolute zero to distributed database engineering. Learn its data model, internal architecture, storage engine, HDFS integration, Java APIs, query patterns, consistency, replication, security, performance optimization, and real-world applications.
>
> 💙 A small promise: We won't just name a technical term and run away like a student who sees the examination hall. Every important concept will be explained when it first appears.

---

# 🗺️ COMPLETE TABLE OF CONTENTS

1. What Is Apache HBase?
2. Why Was HBase Created?
3. Database Fundamentals
4. Understanding the HBase Data Model
5. HBase vs Traditional Relational Databases
6. Installation and Environment Setup
7. HBase Shell — Your First Interaction
8. Complete CRUD Operations
9. Row Keys and Row-Key Design
10. Column Families and Column Qualifiers
11. Cell Versions and Timestamps
12. HBase Architecture — Complete Overview
13. HMaster
14. RegionServer
15. ZooKeeper and Cluster Coordination
16. HDFS and Distributed Storage
17. Regions, Region Splitting, and Assignment
18. HBase Write Path
19. Write-Ahead Log (WAL)
20. MemStore and HFile
21. HBase Read Path
22. BlockCache and Bloom Filters
23. Compaction
24. Consistency and Atomicity
25. Scans, Gets, and Filters
26. Java Client API
27. REST and Thrift Interfaces
28. MapReduce and Bulk Loading
29. Apache Phoenix and SQL Access
30. HBase Replication and Disaster Recovery
31. Security and Authentication
32. Coprocessors
33. Performance Engineering
34. Monitoring and Troubleshooting
35. Production Deployment
36. HBase vs Other Databases
37. Industry Applications
38. When NOT to Use HBase
39. Practical Capstone Project
40. Interview Questions
41. Practical Engineering Challenges
42. Complete Glossary
43. Final Engineering Checklist

---

# 1. 🐘 What Is Apache HBase?

Imagine a university application.

It has information about:

- 10 lakh students.
- Their attendance.
- Their examination records.
- Their activity history.
- Their course registrations.
- Their application events.

Now imagine this application grows.

It has 10 million records.

Then 100 million.

Then several billion.

And users expect to retrieve particular records quickly.

A normal database may struggle if its architecture and workload are not designed for this scale.

This is where Apache HBase enters the conversation.

**Apache HBase is an open-source, distributed, non-relational database designed for low-latency random read and write access to extremely large datasets.**

Let's understand every word.

### 🧩 Apache

HBase is an Apache Software Foundation project.

It is open-source software, meaning its source code is publicly available under its project license.

### 🧩 Distributed

Distributed means that work and data are spread across multiple computers.

Instead of depending on one machine, HBase can use a cluster of machines.

A cluster is a group of computers working together to provide one service.

```text
                 HBASE CLUSTER
                       |
          +------------+------------+
          |            |            |
          v            v            v
        Server 1     Server 2     Server 3
          |            |            |
          v            v            v
        Data A       Data B       Data C
```

### 🧩 Non-relational

HBase does not primarily organize information as relational tables with fixed columns and SQL-based relationships.

It uses a wide-column data model.

We'll understand that model in detail shortly.

### 🧩 Low-latency

Latency means the time taken to complete an operation.

If retrieving one student record takes 5 milliseconds, the operation has a latency of approximately 5 ms.

Low latency means responding quickly.

### 🧩 Random read and write access

Random access means the application can directly access a particular record using its key rather than reading the entire dataset sequentially.

For example:

```text
GET student_101
```

The application wants one particular student.

It does not want to read all 10 million students.

### 🧩 Big data

Big data refers to datasets whose size, velocity, or complexity creates challenges for traditional data-processing approaches.

HBase is designed for large distributed datasets.

It is particularly suitable when applications need predictable access patterns over enormous amounts of structured or semi-structured data.

## 🧠 The simplest mental model

Think of HBase as a gigantic distributed dictionary.

```text
ROW KEY                  VALUE
--------------------------------------
student_101              Student data
student_102              Student data
student_103              Student data
student_104              Student data
```

Except that HBase supports multiple column families, qualifiers, and versions inside each row.

Its data model is much more powerful than an ordinary dictionary.

---

# 2. 🎯 Why Was HBase Created?

Let's understand the problem it solves.

Imagine a social media platform.

Millions of users generate activities:

- Posts.
- Likes.
- Comments.
- Messages.
- Notifications.
- Profile updates.
- Activity records.

The system must store and retrieve huge quantities of data.

A traditional relational database can certainly handle substantial workloads. However, scaling certain extremely large, distributed, high-throughput workloads requires careful architectural decisions.

HBase was designed to address this class of problem.

## Problem 1 — Massive data volume

Suppose an application stores 5 billion activity records.

One machine may not have sufficient storage or processing capacity.

HBase distributes data across multiple machines.

## Problem 2 — High write throughput

Write throughput measures how many write operations a system can handle per second.

Suppose:

```text
Application receives:
100,000 events/second
```

The system needs to store those events efficiently.

HBase can distribute storage and write workloads across regions and RegionServers.

## Problem 3 — Fast record lookup

Imagine retrieving the latest activity for a particular user.

A well-designed row key can make it possible to locate the relevant region and retrieve the requested data without scanning the entire table.

## Problem 4 — Horizontal scalability

Horizontal scaling means increasing capacity by adding more machines.

```text
Before scaling:

       Server 1
          |
       Database


After scaling:

       Server 1
          |
     +----+----+
     |         |
     v         v
 Server 2   Server 3
```

HBase is designed to distribute data across machines.

## Problem 5 — Large sparse datasets

Sparse data means many possible fields exist, but individual records use only a small subset.

Imagine IoT devices.

Device A measures:

- Temperature.
- Humidity.

Device B measures:

- Temperature.
- Pressure.
- Vibration.

Device C measures:

- Temperature.
- Voltage.

A wide-column model can accommodate such varying sets of qualifiers without requiring every possible field to be populated in every row.

---

# 3. 🧱 Database Fundamentals

Before understanding HBase internals, let's learn the basic vocabulary.

## 3.1 Database

A database is an organized collection of information.

Example:

```text
University Database
       |
       +-- Students
       +-- Attendance
       +-- Courses
       +-- Examination Records
```

## 3.2 Table

A table is a named collection of rows.

Example:

```text
students
```

HBase has tables, but do not assume they behave exactly like SQL tables.

## 3.3 Row

A row represents one record identified by a row key.

Example:

```text
Row Key: student_101
```

## 3.4 Column

In HBase, a column is identified by two parts:

```text
Column Family : Column Qualifier
```

Example:

```text
profile:name
profile:email
academic:semester
academic:branch
```

We'll explore these in detail.

## 3.5 Cell

A cell is an individual stored value.

A cell is identified by:

```text
Row Key
+ Column Family
+ Column Qualifier
+ Timestamp / Version
```

Example:

```text
student_101
    |
    +-- profile:name = Aman
    |
    +-- profile:email = aman@example.com
    |
    +-- academic:semester = 3
```

## 3.6 Byte arrays

Here is a technical detail beginners often miss.

HBase stores row keys, column-family qualifiers, and cell values as byte sequences.

A byte is a unit of digital information containing 8 bits.

A bit is either 0 or 1.

For example:

```text
A = 01000001
```

HBase's low-level data model is therefore byte-oriented.

The application decides how values should be serialized and interpreted.

Serialization means converting structured information into a byte representation.

Deserialization means converting those bytes back into usable information.

For example, an application might serialize an integer, JSON object, or timestamp before storing it.

---

# 4. 🧩 Understanding the HBase Data Model

This is the most important foundation of HBase.

Let's build an example table.

Table name:

```text
students
```

Imagine the following data:

| Row Key | profile:name | profile:email | academic:semester |
|---|---|---|---|
| student_101 | Aman | aman@example.com | 3 |
| student_102 | Rahul | rahul@example.com | 4 |
| student_103 | Sneha | sneha@example.com | 3 |

At first glance, this looks like a relational table.

But the internal model is different.

## 4.1 Wide-column model

HBase is a wide-column database.

A wide-column database organizes data using row keys, column families, qualifiers, and versions.

It allows different rows to contain different qualifiers.

For example:

```text
student_101
    profile:name = Aman
    profile:email = aman@example.com

student_102
    profile:name = Rahul
    profile:email = rahul@example.com
    profile:github = rahul-dev
```

Student 102 has an additional qualifier.

This is perfectly possible.

The table does not require every row to contain exactly the same set of qualifiers.

## 4.2 Column Family

A column family is a group of related columns.

Example:

```text
profile:name
profile:email
profile:phone

academic:semester
academic:branch
academic:cgpa
```

Here:

- `profile` is a column family.
- `academic` is another column family.

Column families are defined when the table is created or modified.

Why?

Because HBase organizes storage and configuration around column families.

A column family has settings such as:

- Compression.
- Versions.
- Block size.
- Data encoding.
- Bloom-filter configuration.

Therefore, column-family design is an important architectural decision.

## 4.3 Column Qualifier

A qualifier identifies a particular column inside a family.

Example:

```text
profile:name
```

Here:

```text
profile = Column Family
name    = Qualifier
```

Qualifiers can be created dynamically when data is written.

You do not need to declare every possible qualifier when creating the table.

## 4.4 Cell

Let's inspect one cell:

```text
student_101
    |
    +-- profile:name
            |
            +-- Aman
```

The cell has:

- Row key: `student_101`
- Family: `profile`
- Qualifier: `name`
- Timestamp: a version timestamp
- Value: `Aman`

## 4.5 Sparse data

A sparse table contains many possible columns but only a subset of them for each row.

Example:

```text
Student 101:
    profile:name
    profile:email

Student 102:
    profile:name
    profile:email
    profile:github

Student 103:
    profile:name
    academic:semester
```

HBase does not require empty values for every possible qualifier.

This makes it useful for flexible, large-scale datasets.

## 4.6 Multi-dimensional map

A useful conceptual model for HBase is a map addressed by:

```text
Row Key
    |
    +-- Column Family
            |
            +-- Qualifier
                    |
                    +-- Version
                            |
                            +-- Value
```

Mathematically, you can think of a cell as:

```text
(row, family, qualifier, timestamp) -> value
```

This is why HBase is sometimes described as a multidimensional sorted map.

---

# 5. ⚖️ HBase vs Traditional Relational Databases

Let's compare HBase with PostgreSQL and SQL Server.

| Feature | HBase | PostgreSQL / SQL Server |
|---|---|---|
| Data model | Wide-column | Relational |
| Primary access | Row-key based | SQL queries |
| Schema | Column families defined; qualifiers flexible | Tables with defined columns |
| Joins | No native general-purpose relational JOIN model | Strong JOIN support |
| Transactions | Row-level atomic operations | Rich multi-row transactions |
| Scaling | Distributed horizontal architecture | Depends on architecture and deployment |
| Query language | Java API, Shell, filters, integrations | SQL |
| Storage | Distributed HFiles, commonly on HDFS | Database-managed storage |
| Best suited for | Huge distributed key-based workloads | General relational applications |

### Example: When PostgreSQL makes sense

You have:

- Students.
- Courses.
- Teachers.
- Enrollment records.

You frequently join these entities and enforce complex relationships.

A relational database is a natural choice.

### Example: When HBase makes sense

You have billions of sensor readings.

The common operation is:

```text
Retrieve all sensor records for device_101
between two timestamps.
```

A well-designed HBase row-key model may be very suitable.

### Important lesson

HBase is not a replacement for every relational database.

It is designed for a different workload.

---

# 6. ⚙️ Installation and Environment Setup

HBase is part of the Hadoop ecosystem.

It uses Java and commonly uses Hadoop Distributed File System (HDFS) for distributed storage.

Let's understand the dependencies.

## 6.1 Java

HBase is implemented primarily in Java.

The Java Virtual Machine (JVM) is the runtime environment that executes Java bytecode.

The exact JDK requirement depends on the HBase release.

Check the supported Java versions in the official documentation before installing.

## 6.2 Hadoop

Apache Hadoop provides distributed storage and data-processing infrastructure.

HBase commonly uses HDFS as its storage layer.

## 6.3 ZooKeeper

ZooKeeper is a distributed coordination service.

HBase uses coordination mechanisms to manage cluster state and server availability.

Modern releases have evolved their internal coordination implementation, so do not assume every version has identical ZooKeeper dependencies or deployment requirements.

## 6.4 Standalone installation

Standalone mode is the easiest way to learn HBase.

It runs the major HBase components in one JVM and stores data on the local filesystem.

This is useful for experimentation, not a production high-availability deployment.

Official guide:

https://hbase.apache.org/docs/getting-started/

## 6.5 Verify Java

```bash
java -version
```

## 6.6 Download HBase

Use the official Apache downloads page:

https://hbase.apache.org/downloads.html

Check the release notes and Java compatibility for the chosen version.

## 6.7 Extract the archive

Example:

```bash
tar -xzf hbase-2.6.7-bin.tar.gz
```

The exact filename depends on the release downloaded.

## 6.8 Start HBase

From the extracted directory:

```bash
bin/start-hbase.sh
```

## 6.9 Open the Web UI

The HBase Master web interface commonly uses:

```text
http://localhost:16010
```

The actual bind address and port can be configured.

## 6.10 Open HBase Shell

```bash
bin/hbase shell
```

You should see a prompt similar to:

```text
hbase(main):001:0>
```

Congratulations! 🎉

You are now communicating with HBase.

---

# 7. 🖥️ HBase Shell — Your First Interaction

HBase Shell is a command-line interface used to interact with HBase.

A command-line interface (CLI) lets you control software by typing commands.

Let's explore the important commands.

## 7.1 Show existing tables

```ruby
list
```

This lists the tables available in the cluster.

## 7.2 Show cluster status

```ruby
status
```

This displays cluster information.

## 7.3 Show HBase version

```ruby
version
```

## 7.4 Create a namespace

A namespace is a logical grouping of tables.

Think of it as a folder for database tables.

```ruby
create_namespace 'university'
```

## 7.5 List namespaces

```ruby
list_namespace
```

## 7.6 Create a table

```ruby
create 'university:students', 'profile', 'academic'
```

Here:

- `university:students` is the namespaced table name.
- `profile` is a column family.
- `academic` is another column family.

## 7.7 Describe a table

```ruby
describe 'university:students'
```

This shows table metadata and column-family configuration.

## 7.8 Disable a table

```ruby
disable 'university:students'
```

Disabling a table makes it unavailable for normal table operations while administrative changes can be performed.

## 7.9 Enable a table

```ruby
enable 'university:students'
```

## 7.10 Drop a table

```ruby
disable 'university:students'
drop 'university:students'
```

A table must be disabled before it can be dropped through the usual Shell workflow.

⚠️ Dropping a table is destructive. Never experiment on production data.

---

# 8. 📦 Complete CRUD Operations

CRUD means:

- Create.
- Read.
- Update.
- Delete.

Let's work with our student table.

## 8.1 Create / Insert

HBase uses `put` to insert or update a cell.

```ruby
put 'university:students',
    'student_101',
    'profile:name',
    'Aman'
```

Explanation:

```text
put TABLE, ROW_KEY, COLUMN, VALUE
```

This stores:

```text
Row Key: student_101
Column: profile:name
Value: Aman
```

Add more information:

```ruby
put 'university:students',
    'student_101',
    'profile:email',
    'aman@example.com'
```

```ruby
put 'university:students',
    'student_101',
    'academic:semester',
    '3'
```

The row now contains multiple cells.

## 8.2 Read a row

```ruby
get 'university:students', 'student_101'
```

This retrieves the requested row.

## 8.3 Read a particular column

```ruby
get 'university:students',
    'student_101',
    {COLUMN => 'profile:name'}
```

This retrieves only the specified column.

## 8.4 Update

In HBase, `put` is used for both inserting and updating.

```ruby
put 'university:students',
    'student_101',
    'academic:semester',
    '4'
```

The new value is written for the cell.

HBase's versioning model may retain previous cell versions depending on configuration.

This is different from simply overwriting a relational table field.

## 8.5 Delete a column

```ruby
delete 'university:students',
       'student_101',
       'profile:email'
```

## 8.6 Delete a row

```ruby
deleteall 'university:students',
          'student_101'
```

This deletes the row's cells according to the operation's deletion semantics.

## 8.7 Scan a table

```ruby
scan 'university:students'
```

Scan retrieves multiple rows.

It is useful when you need to iterate over a range or a larger portion of a table.

## 8.8 Count rows

```ruby
count 'university:students'
```

This can be expensive on a large table because it may require scanning records.

Do not use full-table counting casually in a high-traffic production application.

## 8.9 Check table existence

```ruby
exists 'university:students'
```

## 8.10 Truncate a table

```ruby
truncate 'university:students'
```

This removes table data while retaining the table structure through a destructive administrative operation.

Use it only when you deliberately intend to erase the data.

---

# 9. 🔑 Row Keys and Row-Key Design

This is arguably the most important HBase engineering concept.

A row key uniquely identifies a row.

Example:

```text
student_101
```

But here's something special:

**HBase stores rows in sorted row-key order.**

The ordering is based on the byte representation of the keys.

This has major performance consequences.

## 9.1 Why row-key design matters

Suppose your application stores sensor data.

```text
sensor_001
sensor_002
sensor_003
sensor_004
```

A good row key helps HBase locate records efficiently.

A poor row key can distribute writes badly or make common queries expensive.

## 9.2 Sequential row keys and hotspotting

Imagine millions of records are inserted with keys like:

```text
000001
000002
000003
000004
000005
```

If new keys are always at one end of the sorted key space, new writes can concentrate on a small set of regions.

This is called hotspotting.

A hotspot occurs when one part of a distributed system receives disproportionately high traffic.

```text
REGION 1       REGION 2       REGION 3
   |              |              |
   |              |              |
Low traffic    Low traffic    Heavy writes
                                |
                                v
                            BOTTLENECK
```

This can limit the benefit of horizontal distribution.

## 9.3 Salted row keys

Salting means adding a prefix to distribute keys across different regions.

Instead of:

```text
10001
10002
10003
10004
```

Use:

```text
01_10001
02_10002
03_10003
00_10004
```

The prefix is chosen using a deterministic method, such as a hash.

For example:

```text
bucket = hash(device_id) % 4
```

Then:

```text
row_key = bucket + "_" + device_id + "_" + timestamp
```

This can spread writes across multiple key ranges.

### Tradeoff

If the application needs to retrieve all records for one device, it may need to query multiple salted partitions and combine the results.

So salting improves write distribution but can complicate reads.

## 9.4 Reverse timestamps

Suppose we need the newest records first.

A common technique is to use a reversed timestamp:

```text
Long.MAX_VALUE - timestamp
```

This converts later timestamps into smaller sortable values.

The row key can then be structured like:

```text
device_101#reversed_timestamp
```

This can make recent records appear earlier in the sorted key range.

## 9.5 Composite row keys

A composite key combines multiple fields.

Example:

```text
user_id#date#event_id
```

This supports queries based on the order of those components.

For example:

```text
user_101#20261221#event_001
```

## 9.6 Row-key design checklist

Before creating a table, ask:

1. What is the most common lookup?
2. What is the most common scan?
3. Which fields should appear in the row key?
4. Will writes be evenly distributed?
5. Do we need chronological ordering?
6. Will one customer create a hotspot?
7. How will we retrieve all records belonging to one entity?

### Golden rule

In HBase, row-key design is not an afterthought.

It is part of your application architecture.

---

# 10. 🧩 Column Families and Column Qualifiers

Let's explore them more deeply.

Suppose our table stores student data.

```text
profile:name
profile:email
profile:phone

academic:semester
academic:branch
academic:cgpa
```

Here we have two families:

```text
profile
academic
```

And six qualifiers.

## 10.1 Why group columns?

Different data categories may have different access patterns.

For example:

- Profile information is accessed frequently.
- Academic information is accessed separately.
- Activity metadata may be much larger.

Grouping related columns helps organize storage and configure families appropriately.

## 10.2 Column-family configuration

A column family can have:

- Maximum versions.
- Compression algorithm.
- Bloom-filter settings.
- Block size.
- Data-block encoding.
- Time-to-live settings.

## 10.3 Why not create hundreds of families?

Each family has storage and operational overhead.

More families can increase:

- Memory requirements.
- Flush activity.
- Compaction complexity.
- Operational tuning.

A common design recommendation is to keep the number of column families relatively small.

Group columns with similar access and storage characteristics.

## 10.4 Dynamic qualifiers

You can write a new qualifier without adding it to a predefined relational-style column list.

Example:

```ruby
put 'university:students',
    'student_101',
    'profile:github',
    'aman-dev'
```

The `profile` family must already exist, but the `github` qualifier can be introduced dynamically.

---

# 11. ⏱️ Cell Versions and Timestamps

HBase supports multiple versions of a cell.

Imagine a student's semester field.

At different times:

```text
2026-01-01 -> Semester 2
2026-07-01 -> Semester 3
2027-01-01 -> Semester 4
```

HBase can retain different versions according to the column-family version configuration.

## 11.1 What is a timestamp?

A timestamp identifies a version of a cell.

It is commonly represented as a 64-bit integer.

Applications often use Unix timestamps expressed in milliseconds.

A Unix timestamp represents elapsed time from the Unix epoch.

The Unix epoch begins on January 1, 1970 UTC.

## 11.2 Multiple versions

Suppose:

```text
student_101
academic:semester
```

Contains:

```text
Timestamp 300 -> 4
Timestamp 200 -> 3
Timestamp 100 -> 2
```

A query can retrieve the latest value or request multiple versions.

## 11.3 Configure maximum versions

Example:

```ruby
create 'students',
       {NAME => 'academic', VERSIONS => 5}
```

This configures the family to retain up to five versions per cell, subject to retention and deletion rules.

## 11.4 Read multiple versions

```ruby
get 'students',
    'student_101',
    {COLUMN => 'academic:semester', VERSIONS => 5}
```

## 11.5 Time-to-live (TTL)

TTL stands for Time To Live.

It specifies how long data should remain available before it expires.

Example:

A temporary event table may retain records for 30 days.

```ruby
create 'events',
       {NAME => 'data', TTL => 2592000}
```

Here:

```text
2,592,000 seconds = 30 days
```

Expiration and physical removal are not necessarily immediate.

Compaction and storage maintenance determine when obsolete data is physically removed.

---

# 12. 🏗️ HBase Architecture — Complete Overview

Now we move into the engine room.

Imagine HBase as a large organization.

Different components have different responsibilities.

```text
                  CLIENT APPLICATION
                          |
                          v
                     HBASE CLIENT
                          |
                          v
                       HMASTER
                          |
             +------------+------------+
             |            |            |
             v            v            v
         RegionServer  RegionServer  RegionServer
             |            |            |
             v            v            v
          Regions       Regions      Regions
             |            |            |
             +------------+------------+
                          |
                          v
                         HDFS
                          |
              +-----------+-----------+
              |                       |
              v                       v
           DataNode                DataNode
```

Important components:

1. HMaster.
2. RegionServer.
3. Regions.
4. ZooKeeper / coordination mechanisms.
5. HDFS.
6. WAL.
7. MemStore.
8. HFiles.
9. BlockCache.

Let's understand them individually.

---

# 13. 👑 HMaster

HMaster is the administrative coordinator of an HBase cluster.

Think of it as the manager responsible for cluster organization.

It does not normally handle every individual data request.

Instead, it manages cluster-level operations.

## Responsibilities

### 13.1 Region assignment

A region is a portion of an HBase table.

HMaster helps assign regions to RegionServers.

### 13.2 Load balancing

Load balancing means distributing work across servers.

Suppose:

```text
Server A: 90 regions
Server B: 20 regions
Server C: 15 regions
```

This may indicate an imbalance.

HBase can move regions to distribute workload more evenly.

The correct balance depends on region sizes and workload, not simply region counts.

### 13.3 RegionServer monitoring

HMaster tracks RegionServer availability.

If a RegionServer becomes unavailable, HBase must recover and reassign its regions.

### 13.4 Table administration

Administrative operations include:

- Creating tables.
- Deleting tables.
- Modifying schemas.
- Assigning regions.
- Managing namespaces.

### 13.5 Master high availability

Production HBase deployments can use multiple HMaster processes with active and standby roles.

The standby master can take over if the active master fails.

This is called high availability.

High availability means designing a system to remain operational despite certain failures.

---

# 14. 🖥️ RegionServer

RegionServer is the component that serves table data.

It manages regions and handles client read/write requests.

Think of it as the worker responsible for actual database operations.

## Responsibilities

- Serving reads.
- Accepting writes.
- Managing regions.
- Maintaining MemStores.
- Writing data to HFiles.
- Managing caches.
- Performing compactions.
- Splitting regions.

## 14.1 RegionServer internal structure

```text
               REGIONSERVER
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
      Region A    Region B    Region C
        |
        +-----------------------+
        |                       |
        v                       v
     MemStore                 StoreFiles
        |                       |
        v                       v
     In-memory                HFiles
     data
```

Each region contains a Store for every column family.

A Store contains:

- A MemStore.
- StoreFiles.

StoreFiles are the persistent files used to store data.

HFiles are the underlying storage-file format.

## 14.2 RegionServer background tasks

RegionServers run background workers.

Examples include:

**MemStoreFlusher**

Flushes in-memory data to persistent storage.

**Compaction workers**

Merge StoreFiles.

**Region split workers**

Manage region splitting.

**WAL management**

Handle log rolling and related maintenance.

---

# 15. 🧭 ZooKeeper and Cluster Coordination

ZooKeeper is a distributed coordination service used in HBase deployments.

Let's understand what coordination means.

Imagine three RegionServers.

How does the cluster know:

- Which server is alive?
- Which server is unavailable?
- Which server currently hosts a region?
- Which master is active?

These are coordination problems.

ZooKeeper provides mechanisms for distributed coordination.

## 15.1 Distributed coordination

Distributed coordination means multiple computers maintain shared knowledge about important system state.

## 15.2 Ephemeral nodes

ZooKeeper supports ephemeral nodes.

An ephemeral node exists only while the associated client session remains active.

If the session expires, ZooKeeper removes the ephemeral node.

This can help detect server failure.

## 15.3 Session

A session is a logical connection between a client and ZooKeeper.

Heartbeats and session timeouts help determine whether a process remains connected.

## 15.4 Modern HBase versions

HBase's coordination architecture has evolved.

Some newer versions support alternative coordination arrangements.

Always check the deployment guide for the exact HBase version rather than blindly copying older ZooKeeper configurations.

---

# 16. 🗄️ HDFS and Distributed Storage

HDFS stands for Hadoop Distributed File System.

It is a distributed filesystem designed to store large datasets across multiple machines.

HBase commonly stores its persistent data in HDFS.

## 16.1 Why HDFS?

Imagine storing a 10 TB dataset.

A single computer may not have enough disk capacity.

HDFS distributes files across multiple DataNodes.

```text
                 HDFS
                  |
       +----------+----------+
       |          |          |
       v          v          v
    DataNode 1 DataNode 2 DataNode 3
       |          |          |
       v          v          v
    Block A    Block B    Block C
```

## 16.2 NameNode

The NameNode manages filesystem metadata.

Metadata means information describing files and their locations.

It tracks where file blocks are stored.

## 16.3 DataNode

A DataNode stores actual file blocks.

It serves read and write operations.

## 16.4 Replication

HDFS can maintain multiple copies of data blocks.

If one DataNode fails, another replica may be available.

This protects against certain storage failures.

## 16.5 HBase and HDFS relationship

HBase manages:

- Tables.
- Rows.
- Regions.
- Column families.
- Versions.
- Read/write operations.

HDFS provides:

- Distributed persistent file storage.
- Block replication.
- Filesystem access.

```text
              HBASE
                |
                v
          HBase Storage
                |
                v
               HDFS
                |
        +-------+-------+
        |       |       |
        v       v       v
      Node 1  Node 2  Node 3
```

HBase can use filesystem abstractions and other supported storage configurations, but HDFS is the standard foundation for many distributed deployments.

---

# 17. 🧩 Regions, Region Splitting, and Assignment

This section is extremely important.

A region is a horizontal partition of an HBase table.

Suppose a table contains:

```text
A
B
C
D
E
F
G
H
```

Initially, a table may be represented by one region.

As it grows, HBase can split the region into smaller regions.

```text
              TABLE
                |
                v
           Region 1
           A to H
                |
                | Split
                v
        +-------+-------+
        |               |
        v               v
     Region 2        Region 3
      A to D          E to H
```

## 17.1 Why split regions?

A single region should not grow indefinitely.

Splitting allows HBase to distribute different key ranges across RegionServers.

## 17.2 Region boundaries

Regions cover contiguous ranges of row keys.

For example:

```text
Region 1: [A, D)
Region 2: [D, H)
```

The notation `[A, D)` means:

- A is included.
- D is excluded.

The exact boundaries depend on the configured split points and key ordering.

## 17.3 Region assignment

Region assignment means deciding which RegionServer hosts a region.

Example:

```text
Region 1 -> RegionServer A
Region 2 -> RegionServer B
Region 3 -> RegionServer C
```

## 17.4 Region movement

A region can be moved between RegionServers.

This may happen during balancing or recovery.

## 17.5 `hbase:meta`

HBase maintains a special catalog table named:

```text
hbase:meta
```

It stores metadata about regions, including their location information.

Clients use this metadata to locate the RegionServer responsible for a row-key range.

## 17.6 Region count

Too many small regions can create operational overhead.

Too few regions can limit distribution.

Region sizing should be based on:

- Table size.
- Workload.
- Available RegionServers.
- Storage capacity.
- Compaction cost.
- Split behavior.

---

# 18. ✍️ HBase Write Path

Now let's understand what happens when an application writes a record.

Suppose the application executes:

```ruby
put 'students',
    'student_101',
    'profile:name',
    'Aman'
```

What happens internally?

```text
             CLIENT
                |
                v
        Locate target region
                |
                v
          RegionServer
                |
                v
        Write-Ahead Log
                |
                v
            MemStore
                |
                v
        Later: Flush to disk
                |
                v
              HFile
```

Let's understand each step.

### Step 1 — Locate the region

The client determines which region contains the row key.

It uses cached region information and metadata lookups when needed.

### Step 2 — Contact RegionServer

The client sends the write operation to the responsible RegionServer.

### Step 3 — Write to WAL

The write is recorded in the Write-Ahead Log.

This helps recover data if the RegionServer fails before flushing the in-memory data.

### Step 4 — Update MemStore

The data is added to the relevant in-memory MemStore.

### Step 5 — Acknowledge the write

Once the required durability conditions are satisfied, the client receives confirmation.

The exact acknowledgement behavior depends on WAL and durability configuration.

### Step 6 — Flush later

When the MemStore reaches its configured flush threshold or a flush is triggered, its contents are written to persistent StoreFiles.

### Step 7 — HFile

The data becomes part of an HFile stored in the configured filesystem.

---

# 19. 📝 Write-Ahead Log (WAL)

WAL stands for Write-Ahead Log.

It is a log of edits made to data.

Why does HBase need it?

Imagine:

1. A client writes a record.
2. HBase stores the record in memory.
3. The RegionServer crashes.
4. The in-memory data disappears.

Disaster! 😭

How can the system recover the write?

The WAL provides the necessary recovery information.

## 19.1 Why "write ahead"?

The system records the change in the log before relying on the later persistent data-file flush.

The basic principle is:

```text
Record recovery information
          |
          v
Update in-memory state
          |
          v
Persist data files later
```

## 19.2 WAL recovery

Suppose a RegionServer fails.

HBase can identify affected regions and replay relevant WAL edits during recovery.

Replay means applying recorded changes again.

This helps reconstruct data that had not yet been flushed to HFiles.

## 19.3 WAL rolling

A WAL file does not grow forever.

HBase periodically rolls the WAL.

Rolling means closing one log file and starting another.

## 19.4 WAL splitting

After a RegionServer failure, its WAL data may need to be separated and processed for the affected regions.

This is known as WAL splitting.

## 19.5 Durability

Durability means committed data should survive the failures covered by the system's durability guarantees.

HBase provides durability settings through its APIs.

Be careful with options that bypass WAL logging.

Disabling WAL durability can put recently written data at risk.

Never change durability settings simply because a benchmark looks faster.

---

# 20. 🧠 MemStore and HFile

These are two fundamental storage components.

## 20.1 MemStore

MemStore is an in-memory structure that stores recent updates for a Store.

A Store corresponds to one column family within one region.

Example:

```text
Region: student_101 range

Column Family: profile
      |
      v
   MemStore
```

MemStore makes recently written data available for reads before it is flushed to disk.

## 20.2 Flush

Flush means moving MemStore contents to persistent storage.

```text
          MEMSTORE
          In memory
              |
              | Flush
              v
           HFILE
          On disk
```

A flush creates or contributes to a new StoreFile.

## 20.3 HFile

HFile is HBase's persistent storage-file format.

It stores sorted key-value data.

It is designed to support efficient access to large datasets.

## 20.4 StoreFile

A StoreFile is the persistent file representation managed by a Store.

In modern HBase storage, HFiles are the common underlying format.

## 20.5 Why separate memory and disk?

Memory is much faster than persistent storage for many operations.

But RAM is limited and volatile.

Disk provides durable capacity but generally has higher access latency.

HBase combines both:

- MemStore for recent in-memory writes.
- HFiles for persistent storage.

## 20.6 Simplified storage model

```text
                REGION
                   |
          +--------+--------+
          |                 |
          v                 v
      Column Family A   Column Family B
          |                 |
          v                 v
       MemStore           MemStore
          |                 |
          v                 v
        HFiles             HFiles
```

---

# 21. 📖 HBase Read Path

Now suppose the application requests:

```ruby
get 'students', 'student_101'
```

What happens?

```text
             CLIENT
                |
                v
        Locate target region
                |
                v
          RegionServer
                |
                v
          BlockCache?
                |
          +-----+-----+
          |           |
         Yes          No
          |           |
          v           v
       Return       Check MemStore
                     |
                     v
                 Read HFiles
                     |
                     v
                 Merge data
                     |
                     v
                Return result
```

This is a simplified explanation.

HBase may examine multiple data sources to determine the correct visible version of a cell.

## 21.1 Block

A block is a unit of data read from or written to a storage file.

HFiles contain structured blocks.

## 21.2 BlockCache

BlockCache stores frequently accessed HFile blocks in memory.

Imagine users repeatedly retrieving the same student profile.

Instead of reading the relevant block from disk every time, HBase may serve it from memory.

This improves read performance.

## 21.3 Cache hit

A cache hit occurs when the requested data is found in the cache.

## 21.4 Cache miss

A cache miss occurs when the requested data is not in the cache.

The system may need to retrieve it from persistent storage.

## 21.5 Read amplification

Read amplification means performing more underlying reads than the logical amount of data requested.

For example, one application request may require examining multiple StoreFiles and blocks.

Compaction and effective indexing structures help control this cost.

---

# 22. 🧊 BlockCache and Bloom Filters

Two important performance mechanisms.

## 22.1 BlockCache

As explained earlier, BlockCache stores frequently used data blocks in memory.

Benefits:

- Faster repeated reads.
- Reduced disk I/O.
- Better performance for hot data.

A hot dataset is a dataset accessed frequently.

## 22.2 Bloom Filter

A Bloom filter is a probabilistic data structure that helps determine whether a particular item may exist in a set.

Let's make it simple.

Imagine a StoreFile.

Before searching through its contents, HBase wants to know:

"Is the requested row key even present in this file?"

A Bloom filter can help answer.

It has two possible results:

1. Definitely not present.
2. Possibly present.

It can produce false positives.

A false positive means the filter says an item might exist when it actually does not.

But a properly implemented Bloom filter does not produce false negatives for items represented by the filter.

### Example

Suppose a query searches for:

```text
student_999
```

The Bloom filter says:

```text
Definitely absent.
```

HBase can skip unnecessary file work.

If it says:

```text
Possibly present.
```

HBase performs the actual lookup.

### Why probabilistic?

Bloom filters use compact memory rather than storing a full exact membership list.

This makes them efficient for large datasets.

### Common HBase Bloom filter types

**ROW**

Useful for checking whether a row may exist in a StoreFile.

**ROWCOL**

Useful for checking whether a particular row and column combination may exist.

The appropriate choice depends on access patterns.

---

# 23. 🧹 Compaction

Over time, HBase creates multiple HFiles.

Imagine:

```text
HFile 1
HFile 2
HFile 3
HFile 4
HFile 5
```

A read may need to examine information from several files.

Too many files can increase read overhead.

Compaction combines files into fewer, larger files.

```text
HFile 1
HFile 2
HFile 3
HFile 4
HFile 5
    |
    v
COMPACTION
    |
    v
New HFile
```

## 23.1 Minor compaction

Minor compaction merges a selected group of smaller files.

It reduces the number of StoreFiles.

It generally does not perform all the cleanup associated with major compaction.

## 23.2 Major compaction

Major compaction processes all relevant StoreFiles in a Store.

It can:

- Merge files.
- Remove obsolete versions beyond retention rules.
- Process deletion markers.
- Remove expired data when eligible.

Major compaction can be resource-intensive.

## 23.3 Tombstones

A tombstone is a deletion marker.

Why does HBase need one?

Imagine three replicas or storage files contain different versions of a value.

If a deletion simply removed one copy, older copies might become visible again.

A tombstone communicates that the value or row has been deleted.

Compaction can eventually remove obsolete data and deletion markers when it is safe to do so.

## 23.4 Why compaction matters

Compaction improves read efficiency but consumes:

- Disk I/O.
- CPU.
- Temporary storage.
- Network resources in distributed storage environments.

Poorly scheduled compaction can affect production latency.

---

# 24. 🔒 Consistency and Atomicity

Let's understand what HBase guarantees.

## 24.1 Strong consistency

HBase is designed to provide strong consistency for its normal read/write model.

A successful write to a row is visible to subsequent reads according to the system's consistency guarantees.

This is possible because the row is served through its assigned region and coordinated by the RegionServer.

## 24.2 Atomicity

Atomicity means an operation either happens as one indivisible operation or does not happen.

HBase provides row-level atomicity for supported row mutations.

For example, multiple cell updates within one row mutation can be applied atomically.

## 24.3 Row-level atomicity

Suppose:

```text
student_101
    profile:name
    profile:email
    academic:semester
```

A supported row mutation can update multiple cells in that same row atomically.

However, HBase does not provide general multi-row ACID transactions like a traditional relational database.

## 24.4 ACID

ACID stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

HBase should not be described as providing the same general-purpose multi-row ACID transaction model as PostgreSQL or SQL Server.

It provides important consistency and atomicity guarantees, but their scope is different.

## 24.5 Compare operations

HBase supports conditional operations such as:

```text
checkAndPut
checkAndDelete
```

These allow an application to perform a mutation only if a condition is satisfied.

Example:

Update a record only if its status is still `pending`.

This helps avoid certain race conditions.

A race condition occurs when the outcome depends on the timing of concurrent operations.

---

# 25. 🔎 Scans, Gets, and Filters

HBase offers several data-access operations.

## 25.1 Get

Get retrieves one specific row.

Example:

```ruby
get 'students', 'student_101'
```

Use it when the row key is known.

## 25.2 Put

Put writes or updates cells.

## 25.3 Delete

Delete creates deletion markers for the requested cells or rows.

## 25.4 Scan

Scan iterates through multiple rows.

Example:

```ruby
scan 'students'
```

A scan can retrieve a full table or a limited range.

## 25.5 Start and stop row

```ruby
scan 'students',
     {STARTROW => 'student_100',
      STOPROW => 'student_200'}
```

This requests a range of row keys.

HBase's range semantics must be considered carefully: the start row is included and the stop row is excluded in the normal scan range behavior.

## 25.6 Filters

Filters restrict which rows or cells are returned.

They can reduce unnecessary data transfer to the client.

Examples:

**RowFilter**

Filters rows based on row-key comparisons.

**PrefixFilter**

Returns rows whose keys start with a specified prefix.

**ColumnPrefixFilter**

Filters qualifiers by prefix.

**QualifierFilter**

Filters cells based on column qualifiers.

**ValueFilter**

Filters cells based on their values.

**SingleColumnValueFilter**

Filters rows based on the value of a particular column.

## 25.7 Example: Prefix filtering

Suppose row keys look like:

```text
student_101
student_102
teacher_101
teacher_102
```

You want rows beginning with:

```text
student_
```

A PrefixFilter can help.

## 25.8 Example: Value filtering

Suppose you want students whose status is:

```text
active
```

A SingleColumnValueFilter can inspect the relevant column.

However, filters do not magically turn HBase into a relational query engine.

A poorly designed scan may still examine a large number of rows.

**The row key should do as much of the filtering work as possible.**

---

# 26. ☕ Java Client API

HBase is implemented in Java and provides a Java client API.

This is one of the most important ways applications communicate with HBase.

Let's understand the core classes.

## 26.1 Configuration

Configuration contains connection and runtime settings.

## 26.2 Connection

A Connection represents a connection to the HBase cluster.

It is heavyweight and should generally be reused.

## 26.3 Admin

Admin provides administrative operations.

Examples:

- Create tables.
- Delete tables.
- Modify schemas.
- Inspect cluster state.

## 26.4 Table

Table represents a table and provides data operations.

Examples:

- Get.
- Put.
- Delete.
- Scan.

## 26.5 Put

Put represents a write operation.

## 26.6 Get

Get represents a row retrieval operation.

## 26.7 Delete

Delete represents a deletion operation.

## 26.8 Scan

Scan represents a range or table scan.

## 26.9 Maven dependency

Maven is a Java build and dependency-management tool.

A dependency is an external library your application needs.

Add the HBase client dependency using a version compatible with your cluster.

Example:

```xml
<dependency>
    <groupId>org.apache.hbase</groupId>
    <artifactId>hbase-client</artifactId>
    <version>2.6.7</version>
</dependency>
```

Use the version matching your actual deployment. Do not mix incompatible client and server versions.

## 26.10 Java example: Write a record

```java
import org.apache.hadoop.hbase.TableName;
import org.apache.hadoop.hbase.client.Connection;
import org.apache.hadoop.hbase.client.ConnectionFactory;
import org.apache.hadoop.hbase.client.Table;
import org.apache.hadoop.hbase.client.Put;
import org.apache.hadoop.hbase.util.Bytes;

public class HBaseExample {

    public static void main(String[] args) throws Exception {

        var config = org.apache.hadoop.hbase.HBaseConfiguration.create();

        try (
            Connection connection =
                ConnectionFactory.createConnection(config);

            Table table =
                connection.getTable(
                    TableName.valueOf("university:students")
                )
        ) {

            Put put = new Put(Bytes.toBytes("student_101"));

            put.addColumn(
                Bytes.toBytes("profile"),
                Bytes.toBytes("name"),
                Bytes.toBytes("Aman")
            );

            put.addColumn(
                Bytes.toBytes("profile"),
                Bytes.toBytes("email"),
                Bytes.toBytes("aman@example.com")
            );

            table.put(put);

            System.out.println("Record inserted successfully.");
        }
    }
}
```

## 26.11 Understand `Bytes`

HBase uses byte arrays for its low-level data representation.

The `Bytes` utility converts common Java values into byte arrays.

Example:

```java
Bytes.toBytes("Aman");
```

Converts a string to bytes.

```java
Bytes.toString(data);
```

Converts bytes back into a string.

## 26.12 Java example: Read a record

```java
import org.apache.hadoop.hbase.TableName;
import org.apache.hadoop.hbase.client.*;
import org.apache.hadoop.hbase.util.Bytes;

public class ReadStudent {

    public static void main(String[] args) throws Exception {

        var config =
            org.apache.hadoop.hbase.HBaseConfiguration.create();

        try (
            Connection connection =
                ConnectionFactory.createConnection(config);

            Table table =
                connection.getTable(
                    TableName.valueOf("university:students")
                )
        ) {

            Get get = new Get(Bytes.toBytes("student_101"));

            Result result = table.get(get);

            byte[] value = result.getValue(
                Bytes.toBytes("profile"),
                Bytes.toBytes("name")
            );

            if (value != null) {
                System.out.println(Bytes.toString(value));
            }
        }
    }
}
```

## 26.13 Java example: Scan records

```java
import org.apache.hadoop.hbase.TableName;
import org.apache.hadoop.hbase.client.*;
import org.apache.hadoop.hbase.util.Bytes;

public class ScanStudents {

    public static void main(String[] args) throws Exception {

        var config =
            org.apache.hadoop.hbase.HBaseConfiguration.create();

        try (
            Connection connection =
                ConnectionFactory.createConnection(config);

            Table table =
                connection.getTable(
                    TableName.valueOf("university:students")
                )
        ) {

            Scan scan = new Scan();

            try (ResultScanner scanner = table.getScanner(scan)) {

                for (Result result : scanner) {

                    System.out.println(
                        Bytes.toString(result.getRow())
                    );
                }
            }
        }
    }
}
```

### Production rules

- Reuse the Connection.
- Close Table and ResultScanner resources.
- Avoid unbounded scans.
- Use appropriate timeouts.
- Handle retries.
- Avoid creating a new connection for every request.
- Monitor RegionServer and client-side latency.

---

# 27. 🌐 REST and Thrift Interfaces

Not every application is written in Java.

HBase provides alternative interfaces.

## 27.1 REST API

REST allows applications to communicate with HBase over HTTP.

REST stands for Representational State Transfer.

A REST gateway can expose table and row operations over HTTP.

This is useful when a client cannot directly use the Java API.

## 27.2 REST gateway

A REST gateway acts as an intermediary.

```text
Python / JavaScript Client
          |
          v
       HTTP REST
          |
          v
      REST Gateway
          |
          v
         HBase
```

## 27.3 Thrift

Apache Thrift is a framework for cross-language remote procedure calls.

RPC means Remote Procedure Call.

It allows one program to invoke functionality exposed by another program over a network.

Thrift provides language-neutral service interfaces.

## 27.4 REST vs Thrift

| Feature | REST | Thrift |
|---|---|---|
| Communication | HTTP | RPC protocol |
| Data style | HTTP resources | Service methods |
| Browser friendliness | Higher | Lower |
| Cross-language support | Yes | Yes |
| Main advantage | Simplicity and interoperability | Structured RPC interfaces |

Use the interface supported by your application and operational environment.

---

# 28. ⚡ MapReduce and Bulk Loading

HBase is part of the Hadoop ecosystem.

This makes it possible to integrate it with large-scale data-processing frameworks.

## 28.1 MapReduce

MapReduce is a distributed processing model.

It divides a large processing task into smaller tasks.

**Map stage:** Processes input records and produces intermediate key-value pairs.

**Reduce stage:** Combines or aggregates intermediate results.

Example:

Suppose we have one billion activity records.

We want the number of events generated by each device.

Map:

```text
device_101 -> 1
device_101 -> 1
device_102 -> 1
```

Reduce:

```text
device_101 -> 2
device_102 -> 1
```

HBase can participate in Hadoop MapReduce workflows.

## 28.2 Bulk loading

Suppose you need to import 500 million records.

Sending each record through the normal client write path may be inefficient.

HBase supports bulk loading using HFiles.

The general workflow is:

```text
       LARGE DATASET
             |
             v
       MapReduce Job
             |
             v
        Generate HFiles
             |
             v
       Bulk Load into HBase
             |
             v
          HBase Table
```

Bulk loading prepares sorted HFiles and loads them into the appropriate table regions.

## 28.3 Why use bulk loading?

Benefits include:

- Efficient large-scale ingestion.
- Reduced normal client write overhead.
- Better use of distributed data-processing pipelines.

## 28.4 When to use it

Bulk loading is useful for:

- Historical data imports.
- Large migrations.
- Batch ingestion.
- Precomputed datasets.
- Periodic data pipelines.

---

# 29. 🧮 Apache Phoenix and SQL Access

HBase does not natively provide the same general-purpose SQL query engine as PostgreSQL.

But applications may need SQL.

This is where Apache Phoenix becomes relevant.

Apache Phoenix is a SQL layer built for HBase.

It provides SQL-like access to HBase data.

## 29.1 What problem does Phoenix solve?

Imagine a developer who knows SQL but does not want to write every data operation using low-level HBase Java APIs.

Phoenix provides a higher-level SQL interface.

## 29.2 Example

A SQL-style query might look like:

```sql
SELECT *
FROM STUDENTS
WHERE STUDENT_ID = 'student_101';
```

The actual table mapping and schema configuration depend on how Phoenix tables are created and mapped.

## 29.3 Phoenix features

Depending on version and configuration, Phoenix supports:

- SQL queries.
- Secondary indexes.
- JDBC integration.
- Joins and query processing capabilities.
- Aggregations.
- Transactions under supported configurations.

## 29.4 JDBC

JDBC stands for Java Database Connectivity.

It is a standard Java API for communicating with database systems.

Phoenix exposes JDBC connectivity.

## 29.5 Important limitation

Phoenix does not transform HBase into an ordinary relational database.

HBase's underlying storage model and distributed behavior still matter.

Good row-key and table design remain essential.

---

# 30. 🔄 HBase Replication and Disaster Recovery

Replication means copying data changes from one HBase cluster to another.

Imagine:

```text
           PRIMARY CLUSTER
                  |
                  |
              Replication
                  |
                  v
           SECONDARY CLUSTER
```

The secondary cluster can be used for:

- Disaster recovery.
- Geographic distribution.
- Data aggregation.
- Read-oriented workloads, where the chosen consistency model permits.

## 30.1 WAL-based replication

HBase replication uses Write-Ahead Log entries to propagate changes.

The source cluster records updates in WAL files.

Replication processes transfer eligible edits to destination clusters.

## 30.2 Asynchronous replication

Asynchronous means the source cluster does not wait for the destination cluster to confirm every write before acknowledging the normal write.

This reduces coupling between clusters.

However, there may be a delay before changes reach the destination.

This means the destination may temporarily contain older data.

## 30.3 Eventual consistency

Eventual consistency means replicas are expected to converge when updates are successfully propagated and no newer conflicting operations prevent that convergence.

## 30.4 Synchronous replication

HBase also provides synchronous replication capabilities for supported configurations.

This has different availability and failure semantics from asynchronous replication.

It can be useful when stronger cross-cluster durability requirements exist.

But it introduces additional operational and latency considerations.

Do not assume synchronous replication behaves like a universal distributed SQL transaction.

## 30.5 Replication scope

HBase replication is configured at the column-family level.

The destination table and corresponding column families must be configured appropriately.

## 30.6 Replication checklist

- Configure source and destination clusters.
- Ensure compatible table structures.
- Configure replication peers.
- Enable replication for the intended column families.
- Monitor replication lag.
- Test destination recovery.
- Validate security permissions.
- Document failover procedures.

## 30.7 Replication is not automatically a backup

If an application deletes a record and the deletion is replicated, the secondary cluster may also reflect that deletion.

Maintain independent backups and test restoration.

---

# 31. 🔐 Security and Authentication

Security is not optional.

Especially when storing:

- Student records.
- Financial information.
- Customer data.
- Device telemetry.
- Application activity.

## 31.1 Authentication

Authentication answers:

**Who are you?**

HBase commonly integrates with Hadoop security mechanisms.

A major mechanism is Kerberos.

## 31.2 Kerberos

Kerberos is a network authentication protocol.

It uses tickets to authenticate users and services.

Instead of sending a password repeatedly across the network, clients obtain and use authentication tickets.

## 31.3 Authorization

Authorization answers:

**What are you allowed to do?**

A user might have permission to read a table but not modify it.

## 31.4 Role-Based Access Control

RBAC stands for Role-Based Access Control.

It assigns permissions based on roles.

Examples:

```text
student_reader
teacher_writer
database_admin
```

## 31.5 HBase permissions

HBase supports permission levels such as:

| Permission | Meaning |
|---|---|
| R | Read |
| W | Write |
| X | Execute |
| C | Create |
| A | Admin |

Permissions can be assigned at different scopes.

## 31.6 Access Control Lists

ACL stands for Access Control List.

It defines which users or groups can perform specific operations on resources.

## 31.7 Visibility Labels

Visibility labels allow data to be tagged with access restrictions.

This can support cell-level visibility policies.

## 31.8 Encryption at rest

Encryption at rest protects stored information.

HBase supports transparent encryption mechanisms for HFiles and WAL data when properly configured with an appropriate key-management system.

## 31.9 Encryption in transit

Encryption in transit protects network communication.

Use supported secure communication configurations for clients and cluster services.

## 31.10 Production security checklist

- Enable appropriate authentication.
- Configure authorization.
- Use least privilege.
- Protect HDFS permissions.
- Secure ZooKeeper or other coordination mechanisms.
- Encrypt sensitive stored data.
- Protect network traffic.
- Secure backups.
- Rotate credentials and keys.
- Audit administrative operations.

---

# 32. 🧩 Coprocessors

A coprocessor is a server-side extension mechanism in HBase.

It allows custom code to execute within HBase processes.

Let's understand why this exists.

Imagine every application request needs to perform a small operation near the data.

If the application retrieves thousands of records and processes them on its own server, network transfer can become expensive.

A coprocessor can move certain computation closer to the data.

## 32.1 Endpoint coprocessors

Endpoint coprocessors expose custom server-side operations.

They can be useful for specialized distributed computations.

## 32.2 Observer coprocessors

Observer coprocessors allow custom code to intercept particular events or operations.

For example, they may observe certain table or region lifecycle operations.

## 32.3 Benefits

- Server-side customization.
- Reduced client-side processing in suitable cases.
- Custom business logic near data.
- Specialized execution.

## 32.4 Risks

Coprocessors run inside important HBase processes.

Poorly written code can affect:

- Stability.
- Performance.
- Security.
- Availability.

Only deploy carefully tested and trusted coprocessors.

---

# 33. 🚀 Performance Engineering

Let's think like a production engineer.

A database is not fast simply because its documentation says it is distributed.

Performance depends on architecture, data design, workload, and configuration.

## 33.1 Latency

Latency is the time taken by an operation.

Example:

```text
GET student_101
Time = 8 ms
```

## 33.2 Throughput

Throughput is the number of operations completed per unit of time.

Example:

```text
50,000 writes per second
```

## 33.3 Row-key distribution

Poor row-key design can create hotspots.

Use carefully designed composite keys, salting, or other strategies when appropriate.

## 33.4 Number of regions

Too many regions create management overhead.

Too few regions can reduce the system's ability to distribute workloads.

Tune region sizing based on actual usage.

## 33.5 Column-family design

Avoid creating unnecessary families.

Group related columns with similar storage and access characteristics.

## 33.6 Compression

Compression reduces the amount of storage required.

It can also reduce I/O.

But compression consumes CPU.

HBase supports several compression choices depending on the build and environment.

Examples include:

- Snappy.
- LZ4.
- GZIP.
- Other supported codecs.

Choose based on the balance between CPU usage, storage savings, and read/write performance.

## 33.7 Bloom filters

Bloom filters can reduce unnecessary file lookups.

## 33.8 BlockCache

BlockCache improves repeated reads.

## 33.9 Batching

Batching combines multiple operations into fewer client interactions.

This can reduce network overhead.

## 33.10 Bulk loading

Use bulk loading for large imports rather than treating millions of historical records as ordinary interactive writes.

## 33.11 Scan optimization

Avoid unrestricted full-table scans where possible.

Use:

- Start and stop rows.
- Appropriate filters.
- Limited columns.
- Bounded result sizes.
- Suitable row-key structures.

## 33.12 Garbage collection

HBase runs on the JVM.

Garbage collection is the process by which Java reclaims memory occupied by objects that are no longer needed.

Poor memory configuration can cause:

- Long pauses.
- High CPU use.
- Memory pressure.
- Out-of-memory failures.

Tune heap and garbage collection based on measured workload.

## 33.13 Performance investigation

```text
User Reports Slow Reads
          |
          v
Measure Request Latency
          |
          v
Inspect Row-Key Distribution
          |
          v
Check RegionServer Load
          |
          v
Inspect BlockCache
          |
          v
Check StoreFile Count
          |
          v
Review Compaction
          |
          v
Inspect HDFS I/O
          |
          v
Optimize and Measure Again
```

Never change ten settings at once.

Find the bottleneck first.

---

# 34. 📊 Monitoring and Troubleshooting

Monitoring means continuously observing system health and behavior.

A production HBase deployment needs monitoring.

## 34.1 HMaster Web UI

The HMaster web interface provides cluster and table information.

Common default address:

```text
http://localhost:16010
```

## 34.2 Important metrics

Monitor:

- RegionServer availability.
- Region count.
- Request rate.
- Read latency.
- Write latency.
- MemStore size.
- BlockCache hit ratio.
- HFile count.
- Compaction queue.
- WAL size.
- HDFS health.
- JVM heap.
- Garbage collection pauses.
- Replication lag.

## 34.3 Logs

Logs contain information about application behavior and failures.

Common areas include:

- HMaster logs.
- RegionServer logs.
- Coordination service logs.
- HDFS logs.
- Client logs.

## 34.4 Common problem: RegionServer crash

Possible causes:

- JVM out-of-memory.
- Hardware failure.
- Network problems.
- Disk issues.
- Unexpected process termination.

Investigation:

1. Inspect RegionServer logs.
2. Check JVM memory.
3. Check operating system logs.
4. Inspect HDFS health.
5. Verify region reassignment.
6. Confirm WAL recovery.

## 34.5 Common problem: Write hotspot

Symptoms:

- One RegionServer is overloaded.
- Other servers remain relatively idle.
- Write latency increases.

Possible cause:

Poor row-key distribution.

Solution:

Reconsider row-key design and region distribution.

## 34.6 Common problem: Too many StoreFiles

Symptoms:

- Increased read latency.
- Higher disk I/O.
- Compaction pressure.

Possible cause:

Frequent flushes or insufficient compaction progress.

Solution:

Investigate MemStore flush behavior, StoreFile counts, compaction queues, and available resources.

## 34.7 Common problem: Slow scans

Possible causes:

- Poor row-key design.
- Full-table scanning.
- Too many columns requested.
- Large result sets.
- Region hotspots.
- Insufficient caching.

Solution:

Redesign the query around row-key ranges and access patterns.

---

# 35. 🏭 Production Deployment

Running HBase on your laptop and running it for millions of users are very different tasks.

A production system must consider failure, capacity, security, and maintenance.

## 35.1 Cluster sizing

Estimate:

- Total stored data.
- Expected daily growth.
- Write throughput.
- Read throughput.
- Region count.
- Replication factor.
- HDFS storage capacity.
- Memory requirements.

## 35.2 High availability

Use appropriate HMaster high-availability configuration.

Plan for RegionServer failures.

Ensure HDFS itself is configured for availability.

## 35.3 Capacity planning

Suppose your application stores:

```text
Daily incoming data: 100 GB
Retention: 180 days
```

Ignoring compression and overhead:

```text
100 GB × 180 = 18,000 GB
```

That is approximately 18 TB of raw data.

Actual storage requirements will differ because of:

- Compression.
- HDFS replication.
- Index and file overhead.
- WAL retention.
- Compaction.
- Snapshots.
- Operational headroom.

## 35.4 Backups

Use supported HBase backup and snapshot mechanisms.

A snapshot represents a point-in-time view of a table's data and metadata.

Snapshots are useful for recovery and migration workflows.

However, a snapshot should not be treated as an independent disaster-recovery strategy unless its underlying storage is also protected.

## 35.5 Disaster recovery

Define:

**RPO — Recovery Point Objective**

How much data loss can the business tolerate?

**RTO — Recovery Time Objective**

How long can the system remain unavailable?

Test both using actual recovery exercises.

## 35.6 Upgrade planning

Before upgrading:

1. Read the release notes.
2. Check Java compatibility.
3. Check Hadoop compatibility.
4. Review deprecated configuration.
5. Back up important data.
6. Test on a non-production cluster.
7. Plan rollback or recovery.
8. Monitor after deployment.

Never upgrade a large distributed database cluster casually.

---

# 36. ⚖️ HBase vs Other Databases

Let's compare HBase with technologies from our database roadmap.

| Feature | HBase | Cassandra | ScyllaDB | MongoDB | PostgreSQL |
|---|---|---|---|---|---|
| Data model | Wide-column | Wide-column | Wide-column | Document | Relational |
| Storage foundation | HFiles, commonly HDFS | LSM-based | LSM-based | Document storage engine | Relational storage engine |
| Primary access | Row key | Partition key | Partition key | Document/query | SQL |
| Distributed design | Yes | Yes | Yes | Yes | Depends on deployment |
| SQL | Through Phoenix | CQL, SQL-like | CQL-compatible | Query language | Native SQL |
| Strong consistency | Core HBase read/write model | Tunable consistency | Tunable consistency | Deployment-dependent | Strong transactional model |
| Massive sparse datasets | Strong fit | Strong fit | Strong fit | Different model | Possible, workload-dependent |
| Hadoop integration | Strong | Available through integrations | Available through integrations | Available through integrations | Available through integrations |

## 36.1 HBase vs Cassandra

Both are wide-column databases.

HBase commonly relies on HDFS and uses a RegionServer/region architecture.

Cassandra uses a different distributed architecture based on partitioning and replication across nodes.

Cassandra is often selected for always-on distributed workloads with tunable consistency.

HBase is attractive for workloads that fit its Hadoop ecosystem and row-key-oriented model.

## 36.2 HBase vs ScyllaDB

ScyllaDB is designed for high-performance distributed wide-column workloads.

It uses a different architecture and storage implementation.

HBase's Hadoop/HDFS integration is an important distinction.

## 36.3 HBase vs MongoDB

MongoDB organizes data into BSON documents.

HBase organizes information using row keys, column families, qualifiers, and versions.

MongoDB is generally more natural for document-oriented application data.

HBase is often more suitable for enormous key-addressable datasets.

## 36.4 HBase vs PostgreSQL

PostgreSQL is a relational database with rich SQL and transaction support.

HBase is not a substitute for PostgreSQL when the application depends heavily on relational joins and multi-row transactions.

Choose according to workload requirements.

---

# 37. 🏢 Industry Applications

Where does HBase make sense?

## 37.1 Social media activity

Store large volumes of:

- User activities.
- Engagement records.
- Event histories.
- User-specific feeds.

## 37.2 IoT telemetry

IoT means Internet of Things.

It refers to physical devices connected to networks that generate data.

Examples:

- Smart meters.
- Industrial sensors.
- Connected vehicles.
- Environmental monitoring devices.

HBase can store large volumes of time-series-like telemetry when the access pattern is well designed.

## 37.3 Security analytics

Security systems generate:

- Authentication events.
- Firewall logs.
- Access records.
- Device activity.
- Threat indicators.

HBase can store large event datasets for key-based retrieval and distributed processing.

## 37.4 AdTech

AdTech means advertising technology.

Advertising platforms process large amounts of:

- Impressions.
- Clicks.
- User activity.
- Campaign events.

HBase can be used for large-scale event and profile storage.

## 37.5 Recommendation systems

Recommendation platforms can store user and item information used by recommendation pipelines.

For example:

```text
user_101
    |
    +-- preferred_category
    +-- recent_activity
    +-- viewed_products
```

## 37.6 Time-series data

Time-series data is information recorded over time.

Examples:

- CPU usage.
- Sensor readings.
- Network metrics.
- Application events.

A suitable row-key structure can support efficient retrieval by entity and time range.

---

# 38. 🚫 When NOT to Use HBase

A good engineer does not select a database simply because it sounds powerful.

HBase may be a poor choice when:

## 38.1 Your application needs complex relational joins

HBase is not designed as a general-purpose relational query engine.

## 38.2 Your dataset is small

If your application stores 5,000 users and a few thousand transactions, a distributed HBase cluster may be unnecessary complexity.

## 38.3 Your workload needs arbitrary queries

HBase performs best when access patterns are known and designed around row keys.

## 38.4 Your application needs general multi-row ACID transactions

Use a database whose transaction model matches those requirements.

## 38.5 Your team does not need Hadoop-style infrastructure

Operating HBase requires understanding distributed storage, memory, JVM tuning, regions, compaction, and cluster operations.

Do not introduce that complexity without a real requirement.

---

# 39. 🛠️ Practical Capstone Project

## Project: Distributed University Activity Store

Now let's apply what we learned.

### Goal

Build a backend system that stores large amounts of student activity and attendance information using HBase.

### Requirements

1. Store student profiles.
2. Store attendance events.
3. Store examination activity.
4. Retrieve records by student ID.
5. Retrieve events within a date range.
6. Support bulk data imports.
7. Design distributed row keys.
8. Monitor cluster health.
9. Implement access control.
10. Test recovery.

## 39.1 Architecture

```text
                REACT FRONTEND
                       |
                       v
                  FASTAPI
                       |
                       v
                JAVA HBASE SERVICE
                       |
                       v
                    HBASE
                       |
          +------------+------------+
          |            |            |
          v            v            v
      RegionServer RegionServer RegionServer
          |            |            |
          +------------+------------+
                       |
                       v
                      HDFS
```

## 39.2 Student table

Table:

```text
university:students
```

Column families:

```text
profile
academic
```

Example row:

```text
student_101
    |
    +-- profile:name = Aman
    +-- profile:email = aman@example.com
    +-- academic:semester = 3
    +-- academic:branch = CSE
```

## 39.3 Attendance table

Table:

```text
university:attendance
```

Suggested row key:

```text
student_id#date#subject_id
```

Example:

```text
student_101#20261221#DSA
```

Column family:

```text
attendance
```

Qualifiers:

```text
attendance:status
attendance:marked_by
attendance:created_at
```

## 39.4 Activity table

Table:

```text
university:activity
```

Suggested row key:

```text
student_id#reversed_timestamp#event_id
```

This can support retrieval of recent activity for one student.

## 39.5 Development phases

### Phase 1 — Setup

- Install Java.
- Install HBase.
- Start a standalone instance.
- Open HBase Shell.
- Create namespaces and tables.

### Phase 2 — Data modeling

- Design row keys.
- Define column families.
- Choose version retention.
- Add test records.

### Phase 3 — Java service

- Add HBase client dependency.
- Implement Put.
- Implement Get.
- Implement Scan.
- Implement Delete.
- Handle connection lifecycle.

### Phase 4 — Backend API

- Build FastAPI endpoints.
- Validate requests.
- Add authentication.
- Integrate the Java data service.

### Phase 5 — Performance

- Generate test data.
- Measure read latency.
- Measure write throughput.
- Inspect region distribution.
- Test filters and scans.

### Phase 6 — Distributed deployment

- Deploy a multi-node environment.
- Configure HDFS.
- Configure HBase services.
- Observe region assignment.
- Test RegionServer failure.

### Phase 7 — Production readiness

- Configure security.
- Configure monitoring.
- Plan backups.
- Test snapshots.
- Test recovery.
- Document operational procedures.

### Final success condition

Your application should store and retrieve large datasets through a carefully designed row-key model, distribute workload across the cluster, and recover from the failures covered by your deployment architecture.

---

# 40. 🎤 Interview Questions

## Beginner

**Q1. What is Apache HBase?**

Apache HBase is an open-source distributed wide-column NoSQL database designed for low-latency access to massive datasets.

**Q2. What is a row key?**

A row key uniquely identifies a row and determines its position in the table's sorted key space.

**Q3. What is a column family?**

A column family groups related qualifiers and defines important storage configuration.

**Q4. What is a column qualifier?**

A qualifier identifies a particular column within a column family.

**Q5. What is a cell?**

A cell is a value identified by row key, family, qualifier, and timestamp.

**Q6. What is HBase Shell?**

It is a command-line interface for interacting with HBase.

## Intermediate

**Q7. What is HMaster?**

HMaster manages cluster-level operations such as region assignment and load balancing.

**Q8. What is RegionServer?**

A RegionServer hosts regions and handles data operations.

**Q9. What is a region?**

A region is a horizontal partition of a table's row-key range.

**Q10. What is HDFS?**

Hadoop Distributed File System is a distributed filesystem commonly used for HBase persistence.

**Q11. What is WAL?**

Write-Ahead Log records changes for recovery before their eventual flush to persistent data files.

**Q12. What is MemStore?**

MemStore is an in-memory structure that holds recent updates for a Store.

**Q13. What is HFile?**

HFile is HBase's persistent sorted storage-file format.

**Q14. What is compaction?**

Compaction merges StoreFiles and helps manage obsolete data and deletion markers.

## Advanced

**Q15. Why is row-key design important?**

Because rows are stored in sorted key order and the key determines data distribution and efficient access patterns.

**Q16. What is hotspotting?**

Hotspotting occurs when too much workload is concentrated on a small portion of the key space or cluster.

**Q17. What is a Bloom filter?**

A probabilistic data structure that can help determine whether a key may exist in a file.

**Q18. What is BlockCache?**

A cache that stores frequently accessed HFile blocks in memory.

**Q19. What is region splitting?**

It divides a region into smaller regions to support distribution and manage growth.

**Q20. What is WAL splitting?**

It processes a failed RegionServer's WAL data so affected regions can recover their edits.

**Q21. Does HBase support multi-row ACID transactions?**

It does not provide a general-purpose multi-row ACID transaction model equivalent to a traditional relational database.

**Q22. What is Apache Phoenix?**

It is a SQL layer that provides SQL-style access to HBase.

**Q23. What is bulk loading?**

It is an efficient method of importing large datasets through prepared HFiles.

**Q24. What is replication?**

It propagates data changes between HBase clusters.

**Q25. Why is HBase useful for IoT?**

It can store large volumes of device events and support efficient access when the row-key model matches the workload.

---

# 41. 🧪 Practical Engineering Challenges

Reading is not enough.

Let's see whether you can operate the database.

## Challenge 1 — Create a student database

Create:

```text
university:students
```

Column families:

```text
profile
academic
```

Insert five student records.

Retrieve each student.

Update the semester field.

Delete one student's email.

## Challenge 2 — Design a row key

Design a row key for an application that stores 10 million device readings per day.

Requirements:

- Retrieve data by device ID.
- Retrieve a date range.
- Avoid write hotspots.
- Support recent-first queries.

Explain your design decisions.

## Challenge 3 — Understand versions

Create a table with five versions per family.

Write the same cell several times.

Retrieve multiple versions.

Explain why timestamps matter.

## Challenge 4 — Explore regions

Create a large test table.

Inspect its regions.

Observe region assignment and splitting.

Explain how HBase distributes the table.

## Challenge 5 — Understand WAL

Read the WAL documentation.

Explain how a RegionServer failure can be recovered.

Draw the write path and recovery path.

## Challenge 6 — Optimize reads

Create a dataset with thousands of rows.

Compare:

- Single-row Get.
- Full-table Scan.
- Bounded Scan.
- Prefix-based Scan.

Measure latency.

## Challenge 7 — Bulk loading

Generate a large dataset.

Prepare HFiles using the supported bulk-load workflow.

Load them into a table.

Compare the process with normal client writes.

## Challenge 8 — Failure testing

In a disposable test environment:

1. Start a multi-node cluster.
2. Insert records.
3. Stop a RegionServer.
4. Observe region recovery.
5. Inspect logs.
6. Verify data availability.

Never perform destructive failure experiments on production infrastructure.

## Challenge 9 — Security

Configure authentication and authorization in a test cluster.

Create a read-only user.

Verify that write operations are rejected.

## Challenge 10 — Production design

Design a cluster for:

```text
Daily ingestion: 200 GB
Retention: 90 days
Read workload: High
Write workload: High
Availability requirement: High
```

Explain:

- Storage requirements.
- HDFS replication.
- Region sizing.
- Row-key design.
- RegionServer capacity.
- Backup strategy.
- Recovery strategy.
- Monitoring.

---

# 42. 📚 Complete Glossary

| Term | Meaning |
|---|---|
| Apache HBase | Distributed wide-column NoSQL database |
| Hadoop | Distributed storage and processing ecosystem |
| HDFS | Hadoop Distributed File System |
| HMaster | HBase cluster manager |
| RegionServer | Server responsible for serving regions |
| Region | Horizontal partition of a table |
| Row Key | Unique identifier of a row |
| Column Family | Group of related columns |
| Qualifier | Column identifier within a family |
| Cell | Individual stored value |
| Timestamp | Version identifier for a cell |
| Version | Historical cell value |
| Namespace | Logical grouping of tables |
| ZooKeeper | Distributed coordination service |
| NameNode | HDFS metadata manager |
| DataNode | HDFS block-storage worker |
| WAL | Write-Ahead Log |
| MemStore | In-memory write structure |
| HFile | Persistent HBase storage-file format |
| StoreFile | Persistent file managed by a Store |
| Store | Column-family storage inside a region |
| Flush | Moving MemStore data into persistent files |
| Compaction | Merging StoreFiles |
| Minor Compaction | Compaction of selected StoreFiles |
| Major Compaction | Compaction across relevant StoreFiles |
| Tombstone | Deletion marker |
| Block | Storage unit within a file |
| BlockCache | Cache for frequently accessed blocks |
| Bloom Filter | Probabilistic membership data structure |
| Hotspotting | Uneven concentration of workload |
| Region Splitting | Dividing a region into smaller regions |
| Region Assignment | Allocating a region to a RegionServer |
| Load Balancing | Distributing workload across servers |
| MapReduce | Distributed data-processing model |
| Bulk Loading | Efficient large-scale data ingestion |
| Coprocessor | Server-side HBase extension |
| Phoenix | SQL layer for HBase |
| JDBC | Java Database Connectivity |
| REST | Resource-oriented HTTP interface style |
| Thrift | Cross-language RPC framework |
| RPC | Remote Procedure Call |
| Kerberos | Network authentication protocol |
| RBAC | Role-Based Access Control |
| ACL | Access Control List |
| Visibility Label | Label-based cell access control |
| Replication | Propagation of data between clusters |
| Strong Consistency | Reads observe committed updates according to consistency guarantees |
| Atomicity | Operation behaves as an indivisible unit |
| Latency | Time taken by an operation |
| Throughput | Work completed per unit of time |
| Garbage Collection | Reclamation of unused JVM memory |
| Snapshot | Point-in-time representation of table data |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |

---

# 43. ✅ Final Engineering Checklist

Before marking Apache HBase as completed, make sure you can do these things.

## Fundamentals

- [ ] Explain what HBase is.
- [ ] Explain the wide-column model.
- [ ] Explain row keys.
- [ ] Explain column families.
- [ ] Explain qualifiers.
- [ ] Explain cells and versions.
- [ ] Distinguish HBase from relational databases.

## Operations

- [ ] Install HBase.
- [ ] Start HBase.
- [ ] Use HBase Shell.
- [ ] Create namespaces.
- [ ] Create tables.
- [ ] Perform Put operations.
- [ ] Perform Get operations.
- [ ] Perform Delete operations.
- [ ] Perform scans.
- [ ] Configure versions.

## Architecture

- [ ] Explain HMaster.
- [ ] Explain RegionServer.
- [ ] Explain ZooKeeper's coordination role.
- [ ] Explain HDFS.
- [ ] Explain NameNode and DataNode.
- [ ] Explain regions.
- [ ] Explain region splitting.
- [ ] Explain region assignment.
- [ ] Explain `hbase:meta`.

## Storage Engine

- [ ] Explain the write path.
- [ ] Explain WAL.
- [ ] Explain WAL recovery.
- [ ] Explain MemStore.
- [ ] Explain flush.
- [ ] Explain HFiles.
- [ ] Explain the read path.
- [ ] Explain BlockCache.
- [ ] Explain Bloom filters.
- [ ] Explain compaction.
- [ ] Explain tombstones.

## Development

- [ ] Use the Java client.
- [ ] Understand Connection and Table.
- [ ] Use Put and Get.
- [ ] Use Scan.
- [ ] Understand REST.
- [ ] Understand Thrift.
- [ ] Understand Phoenix.
- [ ] Understand MapReduce.
- [ ] Understand bulk loading.

## Distributed Systems

- [ ] Explain row-key hotspotting.
- [ ] Explain region distribution.
- [ ] Explain strong consistency.
- [ ] Explain row-level atomicity.
- [ ] Understand replication.
- [ ] Understand asynchronous replication.
- [ ] Understand synchronous replication.
- [ ] Understand snapshots and recovery.

## Production Engineering

- [ ] Configure security.
- [ ] Understand Kerberos.
- [ ] Understand RBAC and ACLs.
- [ ] Monitor RegionServers.
- [ ] Monitor HDFS.
- [ ] Monitor compaction.
- [ ] Tune JVM memory.
- [ ] Design backups.
- [ ] Plan disaster recovery.
- [ ] Troubleshoot hotspots.
- [ ] Perform failure testing.

---

# 🧠 FINAL MENTAL MODEL — HOW HBASE WORKS

Let's connect the entire system.

```text
                  APPLICATION
                       |
                       v
                  HBASE CLIENT
                       |
                       v
                ROW KEY LOOKUP
                       |
                       v
                   REGIONS
                       |
                       v
                 REGIONSERVER
                       |
          +------------+------------+
          |                         |
          v                         v
       WRITE                     READ
          |                         |
          v                         v
         WAL                    BlockCache
          |                         |
          v                         v
       MemStore                 MemStore
          |                         |
          v                         v
        Flush                    HFiles
          |                         |
          v                         |
        HFiles <--------------------+
          |
          v
       COMPACTION
          |
          v
          HDFS
          |
     +----+----+
     |         |
     v         v
 DataNode   DataNode
     |         |
     +----+----+
          |
          v
      DURABLE STORAGE
```

Meanwhile, the cluster management system handles:

```text
              HMASTER
                 |
                 v
         REGION ASSIGNMENT
                 |
                 v
          LOAD BALANCING
                 |
                 v
        CLUSTER COORDINATION
```

And replication can propagate changes to another cluster:

```text
        PRIMARY HBASE
              |
              v
          WAL EDITS
              |
              v
          REPLICATION
              |
              v
       SECONDARY HBASE
```

## 🌱 The final lesson

Apache HBase is not merely a database that stores rows and columns.

Its real engineering strength comes from combining:

- Distributed storage.
- Sorted row-key access.
- Wide-column data modeling.
- Region-based partitioning.
- RegionServer-based data serving.
- WAL-based recovery.
- In-memory writes through MemStore.
- Persistent HFiles.
- Caching and Bloom filters.
- Compaction.
- Hadoop ecosystem integration.

Remember this simple picture:

**HMaster organizes the cluster. RegionServers serve the data. Regions divide the table. WAL protects writes. MemStore holds recent updates. HFiles persist data. HDFS stores the files across machines.**

If you understand these relationships, HBase's architecture becomes much easier to reason about.

And one last piece of engineering wisdom:

🦚 **Never distribute data before understanding how your application accesses it.**

A clever row key can make a distributed database shine. A careless row key can turn an entire cluster into one overloaded machine.

Understand the problem first, design the data model second, and choose the technology with wisdom. 💙

**Technology 04/12 — Apache HBase: Study complete.**

**Next technology: IBM IMS — Tier C, Technology 05/12.**
