# 🧠 REDIS LEVEL 04 — MODULE 01
# DATABASE TECHNOLOGY COMPARISON & EVALUATION ENGINEERING

### Redis vs PostgreSQL · MySQL · MongoDB · Memcached · Cassandra · SQLite · Kafka

> 🎯 **Mission:** Understand the database ecosystem, compare database technologies through their architecture and workload characteristics, perform practical experiments, and learn to select the correct technology for a real-world engineering problem.

---

# 🌍 00. WELCOME TO THE DATABASE DECISION LAB

Imagine karo tum ek software engineer ho. Tumhari company tumhe ek project deti hai:

**Build a college management platform.**

Platform mein ye features hone chahiye:

- Student registration.
- Login and authentication.
- Attendance.
- Examination results.
- Student profiles.
- Notifications.
- Real-time updates.
- Frequently accessed dashboards.
- Activity history.

Ab ek interesting question:

**Kya in sabhi features ke liye ek hi database use karna chahiye?**

Maybe yes. Maybe no.

Lekin answer decide karne se pehle humein samajhna hoga ki har database kis type ki problems solve karne ke liye designed hai.

Imagine your databases as different specialists:

```text
                  🏢 SOFTWARE COMPANY
                          |
              Different Data Problems
                          |
       +------------------+------------------+
       |                  |                  |
       v                  v                  v
  TRANSACTIONS          CACHE             EVENTS
       |                  |                  |
       v                  v                  v
  PostgreSQL            Redis              Kafka
  MySQL                 Memcached
       |
       +------------------+
       |
       v
  DOCUMENTS
       |
       v
    MongoDB

  DISTRIBUTED LARGE-SCALE DATA
       |
       v
    Cassandra

  LOCAL APPLICATION DATA
       |
       v
     SQLite
```

Ye technologies ek doosre ki enemies nahi hain. 😂

Real applications mein multiple databases ek saath bhi use ho sakte hain.

Is concept ko **polyglot persistence** kehte hain.

## 🧭 What is Polyglot Persistence?

Polyglot persistence means using different database technologies within the same application or system according to their individual strengths.

Example:

| Application Requirement | Possible Technology |
|---|---|
| Student's permanent academic record | PostgreSQL |
| Login session | Redis |
| Frequently accessed dashboard | Redis |
| Flexible product/document data | MongoDB |
| Event history and distribution | Kafka |
| Local offline application data | SQLite |

The idea is simple:

**Use the right storage technology for the right responsibility.**

---

# 🗺️ 01. MODULE LEARNING MAP

```text
                 MODULE 01
             DATABASE COMPARISON
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
   DATABASE          DATABASE        EVALUATION
  FUNDAMENTALS      TECHNOLOGIES      FRAMEWORK
       |               |               |
       v               v               v
  Understand       Compare seven     Evaluate
  data models      technologies      objectively
       |               |               |
       +---------------+---------------+
                       |
                       v
              PRACTICAL LABORATORY
                       |
                       v
              COMPARISON REPORTS
                       |
                       v
              FINAL CAPSTONE
```

## Topics Covered

| Topic | Subject |
|---|---|
| 01 | Database Fundamentals and Classification |
| 02 | Redis vs PostgreSQL |
| 03 | Redis vs MySQL |
| 04 | Redis vs MongoDB |
| 05 | Redis vs Memcached |
| 06 | Redis vs Cassandra |
| 07 | Redis vs SQLite |
| 08 | Redis vs Kafka |
| 09 | Database Evaluation Framework |
| 10 | Database Technology Evaluation Laboratory |

## 🎓 Learning Outcomes

After completing this module, you should be able to:

- Explain what databases actually do.
- Differentiate SQL and NoSQL.
- Understand database architecture categories.
- Explain Redis' data model.
- Understand relational databases.
- Understand document databases.
- Understand wide-column databases.
- Understand embedded databases.
- Understand event-streaming platforms.
- Compare Redis with seven technologies.
- Analyse database strengths and limitations.
- Select databases based on application requirements.
- Build multi-database applications.
- Perform controlled database comparisons.
- Write technical architecture comparison reports.

---

# 🧒 02. BEFORE DATABASE COMPARISON — UNDERSTAND THE BASICS

## 2.1 What is Data?

Data means information.

Examples:

```text
Aman
21
CSE
AKTU
95
```

Individually, these are pieces of information.

When organised meaningfully:

```json
{
  "name": "Aman",
  "age": 21,
  "branch": "CSE",
  "university": "AKTU",
  "attendance": 95
}
```

Now we have a structured representation of a student.

A database helps applications store, retrieve, update and manage such information.

## 2.2 What is a Database?

A database is an organised collection of data that can be accessed and managed by software.

Think of a school library.

Without organisation:

- Books are scattered.
- Finding a book takes time.
- Records may be lost.
- Updating information becomes difficult.

With an organised system:

- Every book has an identifier.
- Books are categorised.
- Records can be searched.
- Information can be updated.

A database performs a similar organisational role for digital information.

## 2.3 What is a DBMS?

DBMS stands for Database Management System.

It is software responsible for managing databases.

It typically provides mechanisms for:

- Data storage.
- Data retrieval.
- Data updates.
- Data deletion.
- Query processing.
- Access control.
- Concurrency.
- Recovery.
- Integrity enforcement.

### Database vs DBMS

| Database | DBMS |
|---|---|
| Organised collection of data | Software that manages data |
| Contains information | Provides mechanisms to manipulate information |
| Example: student records | Example: PostgreSQL |

## 2.4 Database Server and Database Client

Imagine a restaurant.

- Customer = Client.
- Kitchen = Server.
- Food request = Query.
- Prepared food = Response.

Database applications work similarly.

```text
       APPLICATION
            |
            | Database Request
            v
      DATABASE CLIENT
            |
            | Network / Connection
            v
      DATABASE SERVER
            |
            v
       QUERY ENGINE
            |
            v
       DATA STORAGE
            |
            v
       RESULT RESPONSE
```

Example:

A Python application requests student information.

The database receives the request, processes it and returns the result.

Important: Not every database is a separate network server. SQLite, for example, is an embedded database engine accessed directly through a library.

---

# 🧩 03. UNDERSTANDING DATABASE DATA MODELS

A data model describes how a database organises and represents information.

Let's understand the major models.

## 3.1 Relational Database

A relational database stores information in tables.

Imagine a student table:

| student_id | name | branch |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Riya | IT |
| 103 | Rahul | ECE |

A table consists of:

- Rows.
- Columns.
- Values.

### Important Concepts

**Table:** Collection of related records.

**Row:** One complete record.

**Column:** One attribute.

**Primary Key:** Identifies a record uniquely.

**Foreign Key:** Establishes a relationship with another table.

### Example

Student table:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    branch VARCHAR(50)
);
```

Attendance table:

```sql
CREATE TABLE attendance (
    attendance_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    attendance_percentage DECIMAL(5,2),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
);
```

Notice something interesting.

The attendance table references the student table.

This is a relationship.

### Visualisation

```text
        STUDENTS
  +-------------------+
  | student_id (PK)   |
  | name              |
  | branch            |
  +-------------------+
           |
           | 1
           |
           | MANY
           v
       ATTENDANCE
  +-------------------+
  | attendance_id     |
  | student_id (FK)   |
  | percentage        |
  +-------------------+
```

### Key Properties

- Structured schema.
- Relationships.
- SQL queries.
- Constraints.
- Transactions.
- Joins.
- Indexes.

### Technologies

- PostgreSQL.
- MySQL.
- SQLite.

---

## 3.2 Key-Value Database

Imagine a dictionary.

You search for a word and receive its meaning.

A key-value database follows a similar idea.

```text
KEY                 VALUE

user:101       ->   Aman
user:102       ->   Riya
user:103       ->   Rahul
```

The key identifies the value.

### Redis Example

```bash
SET user:101 "Aman"

GET user:101
```

Output:

```text
"Aman"
```

### Important Characteristics

- Key-based access.
- Flexible value representations.
- Fast lookup patterns.
- Simple access model.
- Data structures may be supported depending on the database.

Redis is more capable than a simple key-value store because it offers multiple data structures and specialised operations.

### Technologies

- Redis.
- Memcached.

---

## 3.3 Document Database

Imagine storing a student's complete profile as one document.

```json
{
  "student_id": 101,
  "name": "Aman",
  "branch": "CSE",
  "skills": [
    "Python",
    "Java",
    "Redis"
  ],
  "address": {
    "city": "Varanasi",
    "state": "Uttar Pradesh"
  }
}
```

A document database stores information in document-oriented structures.

Different documents may have different fields, depending on schema and validation rules.

### Important Concepts

- Documents.
- Collections.
- JSON/BSON-style representations.
- Flexible schemas.
- Document indexes.
- Aggregation.
- Embedded documents.
- Document relationships.

### Technology

MongoDB.

---

## 3.4 Wide-Column Database

Imagine a large organisation storing billions of event records distributed across multiple machines.

A wide-column database organises data using partition and clustering concepts.

Cassandra uses a distributed wide-column model.

Its data modelling is strongly influenced by query patterns.

Important concepts:

- Keyspace.
- Table.
- Partition key.
- Clustering columns.
- Replication factor.
- Consistency level.
- Compaction.
- Partition distribution.

Unlike a relational database, Cassandra is not designed around arbitrary relational joins.

---

## 3.5 Embedded Database

An embedded database operates inside an application process rather than requiring a separate database server.

Imagine a desktop notes application.

It needs to store:

- Notes.
- Settings.
- User preferences.
- Local records.

SQLite can store this information in a database file.

```text
        DESKTOP APPLICATION
                 |
                 v
          SQLITE LIBRARY
                 |
                 v
          DATABASE FILE
```

Important characteristics:

- Lightweight.
- No separate database server required.
- SQL support.
- Local file-based storage.
- Transaction support.

---

## 3.6 Event Streaming Platform

Imagine a college application generates these events:

```text
StudentRegistered
StudentLoggedIn
AssignmentSubmitted
ResultPublished
```

Instead of treating every event as a simple database record, an event-streaming platform allows applications to publish and consume event sequences.

Kafka is designed for this type of distributed event-streaming workload.

Important concepts:

- Producer.
- Consumer.
- Topic.
- Partition.
- Offset.
- Consumer group.
- Retention.
- Replication.
- Event replay.

Redis also offers messaging mechanisms:

- Pub/Sub.
- Streams.

However, Kafka and Redis Streams have different architectures, guarantees and operational models.

---

# ⚖️ 04. SQL VS NoSQL — THE BIG PICTURE

## What is SQL?

SQL stands for Structured Query Language.

It is used to interact with relational databases.

Example:

```sql
SELECT *
FROM students
WHERE branch = 'CSE';
```

SQL provides a declarative way to express what data you want.

## What is NoSQL?

NoSQL refers to a broad category of non-relational database technologies.

It does not mean that every NoSQL database has the same architecture.

Different NoSQL databases may use:

- Key-value models.
- Document models.
- Wide-column models.
- Graph models.

### Comparison

| Dimension | SQL Databases | NoSQL Databases |
|---|---|---|
| Data model | Relational | Multiple models |
| Schema | Often structured | Varies by technology |
| Relationships | Strong relational support | Model-dependent |
| Query language | SQL | Technology-specific |
| Transactions | Commonly supported | Varies |
| Scaling | Vertical and horizontal options | Technology-dependent |
| Data integrity | Often rich constraints | Model-dependent |

### Important Correction

SQL does not mean slow.

NoSQL does not mean fast.

A database's performance depends on its architecture, workload, configuration, data model, hardware and query patterns.

---

# 🐘 05. REDIS VS POSTGRESQL

## 5.1 Meet PostgreSQL

PostgreSQL is an open-source relational database management system.

It is widely used for applications that require:

- Structured data.
- Complex queries.
- Relationships.
- Transactions.
- Constraints.
- Data integrity.
- Flexible SQL querying.

Redis and PostgreSQL solve overlapping but different problems.

### Beginner Analogy

Imagine two systems in a college:

**Redis:** An express counter that gives frequently needed information quickly.

**PostgreSQL:** The official academic records office maintaining detailed student information.

The express counter should not automatically become the permanent authority for every academic record.

## 5.2 PostgreSQL Architecture Fundamentals

Learn these concepts.

### A. Tables and Relations

Tables organise records into rows and columns.

### B. Primary and Foreign Keys

Primary keys uniquely identify records.

Foreign keys establish relationships and can enforce referential integrity.

### C. Indexes

An index helps the database find records without necessarily scanning every row.

Example:

```sql
CREATE INDEX idx_students_branch
ON students(branch);
```

An index can improve reads but requires storage and adds maintenance cost to writes.

### D. Query Planner

PostgreSQL chooses an execution plan for a query.

You should understand:

- Sequential scan.
- Index scan.
- Bitmap scan.
- Join strategies.
- Cost estimation.
- EXPLAIN.
- EXPLAIN ANALYZE.

### E. Transactions

A transaction groups operations into a logical unit.

Example:

A bank transfer should not subtract money from one account while failing to add it to the other.

### F. MVCC

Multi-Version Concurrency Control allows transactions to work with different row versions according to PostgreSQL's visibility rules.

It is an important part of PostgreSQL concurrency behaviour.

### G. WAL

Write-Ahead Logging records changes in a log before corresponding data pages are written.

WAL supports crash recovery and replication mechanisms.

---

## 5.3 Redis Architecture Fundamentals

Redis provides a different access model.

Learn:

- Keys.
- Strings.
- Hashes.
- Lists.
- Sets.
- Sorted sets.
- Streams.
- Expiration.
- Persistence.
- Replication.
- Transactions.
- Lua scripting.
- Redis Cluster.
- Redis Sentinel.

Example:

```bash
SET student:101:name "Aman"

HSET student:101 \
    branch "CSE" \
    semester "3"

HGETALL student:101
```

Redis allows specialised data operations without requiring every interaction to be expressed as a relational SQL query.

---

## 5.4 Detailed Comparison

| Feature | Redis | PostgreSQL |
|---|---|---|
| Data model | Key-value and data structures | Relational |
| Query interface | Redis commands | SQL |
| Complex joins | No general relational join engine | Yes |
| Constraints | Application/model-dependent | Rich database constraints |
| Transactions | MULTI/EXEC, WATCH, scripts and Functions | Relational transactions |
| Persistence | RDB/AOF options | WAL and database storage |
| Expiration | Native key expiration | Usually application/schema-managed |
| Indexing | Data-structure and module-specific mechanisms | Rich indexing system |
| Replication | Redis replication | Streaming/logical replication options |
| Sharding | Redis Cluster | Multiple scaling approaches, including extensions and application-level partitioning |
| Common role | Cache and specialised low-latency operations | Primary transactional data store |

## 5.5 When Should You Use Redis?

Potential workloads:

- Caching.
- Session storage.
- Rate limiting.
- Temporary state.
- Leaderboards.
- Real-time counters.
- Certain coordination mechanisms.
- Frequently accessed data.
- Short-lived information.

## 5.6 When Should You Use PostgreSQL?

Potential workloads:

- Student records.
- Financial records.
- Orders.
- Relational data.
- Transactional workflows.
- Complex joins.
- Data integrity requirements.
- Reporting queries.

## 5.7 Hybrid Architecture

The most important practical pattern is using both systems.

```text
                  USER REQUEST
                       |
                       v
                  APPLICATION
                       |
                       v
                  CHECK REDIS
                    /     \
                 HIT       MISS
                  |          |
                  v          v
              RETURN     QUERY POSTGRES
                            |
                            v
                       STORE IN REDIS
                            |
                            v
                          RETURN
```

This pattern is called **cache-aside**.

### Python Practical Implementation

Install dependencies:

```bash
pip install redis psycopg[binary]
```

Create:

`redis_postgres_demo.py`

```python
import json
import os

import redis
import psycopg
from psycopg.rows import dict_row


REDIS_URL = os.getenv(
    "REDIS_URL",
    "redis://localhost:6379/0"
)

DATABASE_URL = os.getenv(
    "DATABASE_URL",
    "postgresql://postgres:postgres@localhost:5432/college"
)

cache = redis.Redis.from_url(
    REDIS_URL,
    decode_responses=True
)


def get_student(student_id: int):
    cache_key = f"student:{student_id}"

    cached = cache.get(cache_key)

    if cached is not None:
        print("Cache HIT")
        return json.loads(cached)

    print("Cache MISS")

    with psycopg.connect(
        DATABASE_URL,
        row_factory=dict_row
    ) as connection:

        student = connection.execute(
            """
            SELECT student_id, name, branch
            FROM students
            WHERE student_id = %s
            """,
            (student_id,)
        ).fetchone()

    if student is None:
        return None

    result = dict(student)

    cache.set(
        cache_key,
        json.dumps(result),
        ex=300
    )

    return result


def update_student_name(student_id: int, name: str):
    with psycopg.connect(DATABASE_URL) as connection:

        connection.execute(
            """
            UPDATE students
            SET name = %s
            WHERE student_id = %s
            """,
            (name, student_id)
        )

    cache.delete(f"student:{student_id}")


if __name__ == "__main__":
    print(get_student(101))
    print(get_student(101))
```

This example demonstrates:

1. Check Redis first.
2. If data exists, return it.
3. Otherwise, query PostgreSQL.
4. Store the result in Redis.
5. Invalidate the cache after an update.

Production considerations:

- Connection lifecycle.
- Error handling.
- Cache availability.
- Serialization.
- Cache invalidation races.
- Transaction boundaries.
- Database retries.
- Monitoring.
- Security.

Do not assume that the example's simple invalidation logic solves every concurrent-update scenario.

## 5.8 PostgreSQL Practical Labs

### Lab 01 — Relational Student Database

Build:

- Students table.
- Courses table.
- Enrollments table.
- Attendance table.

Implement CRUD and joins.

### Lab 02 — Indexing Experiment

Create a large dataset.

Compare query plans with and without a suitable index.

Record:

- Execution time.
- Query plan.
- Rows scanned.
- Index storage.

### Lab 03 — Transaction Experiment

Implement a transaction that updates multiple related records.

Simulate failure and verify rollback.

### Lab 04 — Redis Cache Integration

Connect PostgreSQL with Redis.

Implement cache-aside.

### Lab 05 — Cache Invalidation

Update a student record and verify that stale cached information is not returned after the invalidation completes.

### Lab 06 — Performance Comparison

Compare:

- Direct PostgreSQL lookup.
- Redis cache hit.
- Redis cache miss.

Record actual latency distributions.

### Lab 07 — Failure Experiment

Stop Redis temporarily.

Ensure the application follows an explicit fallback policy rather than failing unexpectedly.

### Lab 08 — Architecture Report

Explain which records belong in PostgreSQL and which data can be cached.

---

# 🐬 06. REDIS VS MYSQL

## 6.1 Meet MySQL

MySQL is a relational database management system.

It is commonly used for:

- Web applications.
- E-commerce.
- Business applications.
- Transactional systems.
- Structured records.

MySQL supports SQL and multiple storage engines. In typical transactional applications, InnoDB is the central storage engine to understand.

## 6.2 InnoDB Fundamentals

### A. Storage Engine

The storage engine determines how data is stored and managed.

### B. B-tree Indexes

InnoDB commonly uses B-tree-based indexes to organise and retrieve data efficiently.

### C. Buffer Pool

The InnoDB buffer pool caches frequently accessed data and index pages in memory.

### D. Redo Log

Redo logging helps recover committed changes after a crash.

### E. Undo Log

Undo information supports rollback and consistent reads.

### F. MVCC

Multi-Version Concurrency Control supports concurrent transaction visibility.

### G. Replication

MySQL supports replication mechanisms, including binary-log-based replication.

---

## 6.3 Redis vs MySQL

| Dimension | Redis | MySQL |
|---|---|---|
| Main model | Key-value/data structures | Relational |
| Interface | Redis commands | SQL |
| Joins | No general relational joins | Supported |
| Transactions | Redis transaction mechanisms | ACID relational transactions |
| Constraints | Limited compared with relational DBs | Rich constraints |
| Persistence | RDB/AOF | InnoDB storage and redo logging |
| Memory | Primarily memory-oriented | Uses buffer pool and persistent storage |
| Expiration | Native TTL | Usually application-managed |
| Common role | Cache and specialised data access | Primary transactional database |

## 6.4 MySQL Practical Implementation

Create a database:

```sql
CREATE DATABASE college;

USE college;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    branch VARCHAR(50)
);
```

Insert:

```sql
INSERT INTO students
VALUES
(101, 'Aman', 'CSE'),
(102, 'Riya', 'IT');
```

Read:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

Update:

```sql
UPDATE students
SET branch = 'CSE'
WHERE student_id = 102;
```

## 6.5 Hybrid MySQL + Redis Architecture

```text
             APPLICATION
                  |
                  v
             REDIS CACHE
               /     \
             HIT     MISS
              |       |
              v       v
           RETURN   MYSQL
                      |
                      v
                  CACHE DATA
                      |
                      v
                    RETURN
```

## 6.6 Practical Labs

1. Install MySQL.
2. Create relational tables.
3. Implement CRUD.
4. Explore primary and foreign keys.
5. Create indexes.
6. Analyse query execution.
7. Study InnoDB fundamentals.
8. Connect Redis.
9. Implement cache-aside.
10. Test invalidation.
11. Compare database-only and cached reads.
12. Write a technical comparison.

### Important Engineering Exercise

Compare MySQL and PostgreSQL for the same application.

Do not assume that choosing Redis means MySQL and PostgreSQL become interchangeable.

Both relational systems have their own features, operational models, ecosystems and workload characteristics.

---

# 🍃 07. REDIS VS MONGODB

## 7.1 Meet MongoDB

MongoDB is a document-oriented database.

It stores records as BSON documents.

BSON is a binary representation of JSON-like documents with additional data types.

Imagine a product catalogue:

```json
{
  "_id": 101,
  "name": "Laptop",
  "brand": "ExampleBrand",
  "price": 65000,
  "specifications": {
    "ram": "16GB",
    "storage": "512GB SSD"
  },
  "tags": [
    "electronics",
    "computer"
  ]
}
```

A document can naturally represent nested structures.

## 7.2 Important MongoDB Concepts

### Database

A logical container for collections.

### Collection

A group of documents.

### Document

A BSON record containing fields and values.

### Index

A structure that supports efficient query access.

### Aggregation Pipeline

A sequence of processing stages that transforms and analyses documents.

### Replication

MongoDB uses replica sets to provide redundancy and failover.

### Sharding

MongoDB distributes data across shards according to a shard key and sharding strategy.

## 7.3 Document Model vs Redis Data Structures

Consider the same student information.

MongoDB:

```json
{
  "_id": 101,
  "name": "Aman",
  "branch": "CSE",
  "skills": ["Python", "Java"]
}
```

Redis:

```bash
HSET student:101 \
  name "Aman" \
  branch "CSE"
```

Redis also supports lists, sets, sorted sets and other data structures.

Redis can support JSON-oriented workloads through Redis Stack/Redis Query Engine capabilities, depending on the distribution and version being used.

But storing JSON does not automatically give Redis the same document-query capabilities or operational semantics as MongoDB.

## 7.4 Comparison

| Dimension | Redis | MongoDB |
|---|---|---|
| Core model | Key-value and data structures | Document |
| Data representation | Multiple Redis types | BSON documents |
| Query approach | Key-oriented and feature-specific | Document query language |
| Nested documents | Depends on data model/features | Native document representation |
| Aggregation | Specialised operations and modules | Aggregation pipeline |
| Transactions | Redis transaction mechanisms | Multi-document transactions |
| Indexing | Type/module-dependent | Document indexes |
| Common role | Cache and specialised access | Document-oriented applications |

## 7.5 When MongoDB May Be Suitable

- Flexible document structures.
- Content management.
- Product catalogues.
- Document-oriented application data.
- Applications with document-based access patterns.

## 7.6 When Redis May Be Suitable

- Temporary session state.
- Caching documents.
- Counters.
- Leaderboards.
- Low-latency key-based access.
- Temporary application state.

## 7.7 Practical Labs

### Lab 01 — Product Catalogue

Build a product collection in MongoDB.

### Lab 02 — Document Queries

Implement filtering and projection.

### Lab 03 — Aggregation

Calculate product statistics using aggregation pipelines.

### Lab 04 — Redis Representation

Represent selected product information using Redis hashes or JSON capabilities where available.

### Lab 05 — Cache Product Data

Use Redis to cache frequently requested product documents.

### Lab 06 — Invalidation

Update product information in MongoDB and invalidate Redis entries.

### Lab 07 — Query Flexibility

Compare document queries with Redis key-oriented operations.

### Lab 08 — Data Modelling Decision

Identify which application data belongs in MongoDB and which should be cached in Redis.

---

# ⚡ 08. REDIS VS MEMCACHED

This comparison is particularly important.

Both Redis and Memcached are commonly used in caching architectures.

But their feature sets differ.

## 8.1 What is Memcached?

Memcached is a distributed in-memory caching system.

It primarily provides simple key-value operations.

Example:

```text
product:101 -> Product information
user:101    -> User summary
```

It is designed for straightforward caching workloads.

## 8.2 Memcached Architecture

```text
          APPLICATION
               |
               v
          MEMCACHED
               |
        +------+------+
        |             |
        v             v
      GET           SET
        |             |
        v             v
      VALUE       STORE VALUE
```

Memcached does not provide Redis-style native persistence and replication features.

Its distributed behaviour commonly relies on clients distributing keys among servers.

## 8.3 Redis Architecture

Redis offers:

- Strings.
- Hashes.
- Lists.
- Sets.
- Sorted sets.
- Streams.
- Expiration.
- Persistence.
- Replication.
- Cluster support.
- Scripting.
- Transactions.

## 8.4 Comparison

| Dimension | Redis | Memcached |
|---|---|---|
| Primary model | Multiple data structures | Key-value |
| Persistence | RDB/AOF | Primarily ephemeral |
| Replication | Supported | No equivalent built-in Redis-style replication architecture |
| Data structures | Rich | Simple values |
| Expiration | Supported | Supported |
| Atomic operations | Multiple specialised operations | Basic atomic commands |
| Cluster model | Redis Cluster | Commonly client-side distribution |
| Common use | Cache and broader specialised data services | Simple distributed cache |

## 8.5 Practical Experiments

### Lab 01 — Environment Setup

Run Redis and Memcached independently.

### Lab 02 — Basic SET/GET

Store and retrieve identical values.

### Lab 03 — Expiration

Set keys with expiration and verify behaviour.

### Lab 04 — Payload Comparison

Test:

- 100-byte values.
- 1-KB values.
- 10-KB values.
- 100-KB values.

Record actual measurements.

### Lab 05 — Concurrency

Increase the number of clients.

Observe throughput and latency.

### Lab 06 — Redis Data Structures

Implement a leaderboard using sorted sets.

Observe why simple key-value caching does not provide the same data-structure interface.

### Lab 07 — Failure Behaviour

Stop a caching service and evaluate application fallback.

### Lab 08 — Final Decision

Determine which system is appropriate for a simple caching workload and which offers features needed by a more complex application.

---

# 🌐 09. REDIS VS CASSANDRA

## 9.1 Meet Apache Cassandra

Cassandra is a distributed wide-column NoSQL database.

It is designed for distributed data storage across multiple nodes.

Important areas:

- High write throughput.
- Partitioned data.
- Replication.
- Horizontal scaling.
- Distributed availability.

Cassandra's data model must be designed around queries.

## 9.2 Understanding Cassandra Data Organisation

### Keyspace

A logical namespace that defines important replication settings.

### Table

Stores records with a defined schema.

### Partition Key

Determines the partition to which data belongs.

### Clustering Columns

Determine how rows are organised within a partition.

### Replication Factor

Specifies how many replicas of data are maintained.

### Consistency Level

Controls the number of replicas involved in a read or write operation.

## 9.3 Cassandra Architecture Mental Model

```text
               CLIENT REQUEST
                     |
                     v
               COORDINATOR
                     |
         +-----------+-----------+
         |           |           |
         v           v           v
      NODE A       NODE B      NODE C
         |           |           |
         v           v           v
      REPLICA      REPLICA     REPLICA
```

This is a simplified illustration of a replicated operation.

Actual replica placement and coordination depend on the cluster topology, replication strategy and consistency level.

## 9.4 Redis vs Cassandra

| Dimension | Redis | Cassandra |
|---|---|---|
| Core model | Key-value and data structures | Wide-column |
| Architecture | In-memory-oriented server | Distributed storage system |
| Data distribution | Redis Cluster | Cassandra partitioning |
| Persistence | RDB/AOF | Persistent storage architecture |
| Query style | Redis commands | CQL |
| Scaling | Cluster-based sharding | Distributed horizontal scaling |
| Consistency | Redis-specific replication and cluster behaviour | Configurable consistency levels |
| Common role | Low-latency access and caching | Distributed persistent workloads |

## 9.5 Important Concept: Partition Key

Example Cassandra table:

```sql
CREATE TABLE student_events (
    student_id UUID,
    event_time TIMESTAMP,
    event_type TEXT,
    PRIMARY KEY (student_id, event_time)
);
```

Here:

- `student_id` is the partition key.
- `event_time` is the clustering column.

This is a simplified example.

Production table design must account for query patterns, partition size and data distribution.

## 9.6 Practical Labs

1. Set up Cassandra.
2. Create a keyspace.
3. Create tables.
4. Insert records.
5. Query using partition keys.
6. Study clustering columns.
7. Examine replication settings.
8. Experiment with consistency levels.
9. Compare Redis and Cassandra data models.
10. Model an event-history workload.
11. Model a recent-event lookup using Redis.
12. Prepare a technology selection report.

### Engineering Question

Suppose an application stores years of device telemetry.

Would you store all historical data in Redis?

What would be the memory implications?

Would Cassandra or another persistent time-series-oriented system be more appropriate?

Analyse the workload before deciding.

---

# 📱 10. REDIS VS SQLITE

## 10.1 Meet SQLite

SQLite is a small, embedded relational database engine.

Unlike PostgreSQL or MySQL in their usual deployment models, SQLite does not require a separate database server process.

It is often used in:

- Mobile applications.
- Desktop applications.
- Local data storage.
- Embedded systems.
- Development tools.
- Offline-first applications.

## 10.2 SQLite Architecture

```text
          APPLICATION
               |
               v
         SQLITE LIBRARY
               |
               v
         DATABASE FILE
               |
               v
        LOCAL FILE SYSTEM
```

The application communicates with SQLite through a library.

## 10.3 Important SQLite Concepts

- Database file.
- Tables.
- SQL.
- Transactions.
- Indexes.
- Journal mode.
- WAL mode.
- Locking.
- Concurrent readers and writers.
- File-backed storage.

## 10.4 Redis vs SQLite

| Dimension | Redis | SQLite |
|---|---|---|
| Deployment | Client-server | Embedded |
| Data model | Key-value/data structures | Relational |
| Storage | Memory-oriented with persistence options | Database file |
| SQL | No | Yes |
| Joins | No general relational join engine | Yes |
| Network requirement | Normally accessed through server connection | Not required for local database access |
| Typical use | Cache and shared application state | Local persistent application data |

## 10.5 Practical Labs

1. Create a SQLite database.
2. Build a notes table.
3. Implement CRUD.
4. Add indexes.
5. Enable WAL mode.
6. Test concurrent readers and writers.
7. Create a Redis-backed temporary cache.
8. Compare local reads and Redis reads.
9. Test offline application behaviour.
10. Document the architecture decision.

### Real-World Scenario

A mobile learning application may use SQLite to store downloaded lessons locally and Redis on the backend for shared caching.

These technologies can complement each other.

---

# 📬 11. REDIS VS KAFKA

This comparison requires special attention because Kafka and Redis are not identical categories of technology.

## 11.1 What is Event Streaming?

Imagine an online store.

A customer places an order.

The application generates:

```text
OrderCreated
```

Other services may need to react:

- Inventory service.
- Payment service.
- Notification service.
- Analytics service.

An event-streaming architecture allows services to consume events without requiring every service to call every other service directly.

## 11.2 Meet Kafka

Apache Kafka is a distributed event-streaming platform.

It provides durable event storage, event distribution and replay according to configured retention and processing semantics.

## 11.3 Kafka Fundamentals

### Producer

Publishes events.

### Consumer

Reads events.

### Topic

Logical event-stream category.

### Partition

A topic is divided into partitions for distribution and parallelism.

### Offset

Identifies a position in a partition.

### Consumer Group

A group of consumers that cooperate to process topic partitions.

### Retention

Determines how long records are retained according to configured policies.

## 11.4 Kafka Architecture

```text
              EVENT PRODUCERS
                     |
                     v
                   KAFKA
                     |
              +------+------+
              |      |      |
              v      v      v
          PARTITION PARTITION PARTITION
              |      |      |
              +------+------+
                     |
                     v
               CONSUMER GROUP
                     |
          +----------+----------+
          |          |          |
          v          v          v
       SERVICE A  SERVICE B  SERVICE C
```

## 11.5 Redis Messaging Options

Redis offers two important messaging mechanisms.

### A. Pub/Sub

Publisher sends a message.

Subscribers receive messages while subscribed.

Important characteristic:

Redis Pub/Sub does not provide a durable replayable event history.

A disconnected subscriber generally misses messages published during the disconnection.

### B. Redis Streams

Streams provide:

- Persistent stream entries.
- Consumer groups.
- Message identifiers.
- Pending entries.
- Acknowledgements.
- Replay.
- Retention and trimming mechanisms.

Streams are more suitable than Pub/Sub when applications require message history and consumer recovery.

## 11.6 Comparison

| Dimension | Redis Pub/Sub | Redis Streams | Kafka |
|---|---|---|---|
| Messaging | Yes | Yes | Yes |
| Durable history | No | Yes, configuration-dependent | Yes, configuration-dependent |
| Consumer groups | No | Yes | Yes |
| Replay | No | Yes | Yes |
| Partitioning | No Kafka-style partition model | Stream-based model | Native topic partitions |
| Large-scale event platform | Not its primary purpose | Redis-based stream workloads | Core purpose |
| Operational model | Redis server | Redis server | Kafka cluster |

## 11.7 Practical Labs

### Lab 01 — Redis Pub/Sub

Create:

- Publisher.
- Subscriber.
- Multiple channels.

Observe message delivery.

### Lab 02 — Subscriber Disconnect

Disconnect the subscriber and publish messages.

Observe what happens.

### Lab 03 — Redis Streams

Create a stream and publish events.

### Lab 04 — Consumer Groups

Create consumers and process entries.

### Lab 05 — Pending Entries

Simulate a consumer failure.

Inspect pending messages.

### Lab 06 — Recovery

Implement pending-entry recovery and acknowledgement.

### Lab 07 — Kafka Producer

Publish order events.

### Lab 08 — Kafka Consumer

Consume events and track offsets.

### Lab 09 — Event Replay

Reprocess retained events.

### Lab 10 — Comparison

Compare:

- Durability.
- Consumer behaviour.
- Replay.
- Scaling.
- Operational complexity.

### Important Engineering Lesson

A message broker, an event stream and a cache are different responsibilities.

Choose the system based on delivery requirements, durability, retention, ordering, replay and operational needs.

---

# 📊 12. COMPLETE DATABASE COMPARISON MATRIX

Now combine all the technologies.

| Technology | Main Data Model | Common Strength | Common Role |
|---|---|---|---|
| Redis | Key-value/data structures | Low-latency specialised operations | Cache, sessions, coordination |
| PostgreSQL | Relational | Transactions and complex queries | Primary transactional database |
| MySQL | Relational | Transactional application storage | Web and business applications |
| MongoDB | Document | Flexible document representation | Document-oriented applications |
| Memcached | Key-value | Simple caching | Distributed cache |
| Cassandra | Wide-column | Distributed persistent data | Large-scale distributed workloads |
| SQLite | Embedded relational | Local persistent SQL storage | Desktop and mobile applications |
| Kafka | Event log/stream | Durable event distribution | Event streaming |

## 12.1 Technology Selection Decision Tree

```text
                 WHAT ARE YOU BUILDING?
                          |
              +-----------+-----------+
              |           |           |
              v           v           v
          RELATIONS     CACHE       EVENTS
              |           |           |
              v           v           v
       PostgreSQL /     Redis /      Kafka /
          MySQL        Memcached   Redis Streams

              |
              +------------------------------+
              |               |              |
              v               v              v
           DOCUMENT       DISTRIBUTED       LOCAL
              |               |              |
              v               v              v
           MongoDB        Cassandra         SQLite
```

This is only a starting decision tree.

A real decision requires detailed workload and requirement analysis.

---

# 🔬 13. DATABASE EVALUATION FRAMEWORK

Now comes one of the most important topics in this module.

How do we evaluate a database objectively?

We need a framework.

Without one, database comparisons become random opinions.

## 13.1 Data Model Evaluation

Ask:

- Is the data relational?
- Is it document-oriented?
- Is it key-value?
- Is it event-based?
- Does the application need joins?
- Are relationships important?
- Is the schema stable?
- Are nested documents common?

## 13.2 Query Capability

Evaluate:

- Point lookups.
- Range queries.
- Filtering.
- Aggregation.
- Joins.
- Sorting.
- Full-text search.
- Secondary indexes.
- Query flexibility.

A database that is excellent for key lookups may not be suitable for complex relational queries.

## 13.3 Transaction Support

Understand:

- Atomicity.
- Consistency.
- Isolation.
- Durability.
- Transaction scope.
- Concurrent writes.
- Rollbacks.
- Isolation anomalies.

### ACID

**Atomicity:** A transaction succeeds completely or is rolled back.

**Consistency:** Transactions preserve database-defined integrity rules.

**Isolation:** Concurrent transactions follow the database's isolation semantics.

**Durability:** Committed changes survive failures according to the database's durability guarantees and configuration.

Important:

Do not assume that every technology implements identical transaction semantics.

## 13.4 Consistency Evaluation

Understand:

- Strong consistency.
- Eventual consistency.
- Read-after-write behaviour.
- Monotonic reads.
- Replication lag.
- Conflict handling.
- Stale reads.
- Quorum-based operations.

Ask:

"What should the user observe after a successful write?"

For example:

If a student changes their name, should every application component immediately see the new name?

If yes, your architecture must address cache invalidation and consistency.

## 13.5 Durability Evaluation

Questions:

- Is data persisted?
- What happens after a crash?
- What is the recovery process?
- Is replication enabled?
- Are backups available?
- What is the recovery point objective?
- What is the recovery time objective?

Remember:

Replication is not a substitute for backup.

A replicated accidental deletion may propagate to replicas.

## 13.6 Scalability Evaluation

Compare:

- Vertical scaling.
- Horizontal scaling.
- Partitioning.
- Sharding.
- Replication.
- Rebalancing.
- Data locality.
- Cross-partition operations.

## 13.7 Performance Evaluation

Measure:

- p50 latency.
- p95 latency.
- p99 latency.
- Throughput.
- CPU.
- Memory.
- Network.
- Storage I/O.
- Connection utilisation.

## 13.8 Operational Evaluation

Consider:

- Installation.
- Configuration.
- Deployment.
- Monitoring.
- Backups.
- Upgrades.
- Recovery.
- Security.
- Debugging.
- Maintenance.
- Team expertise.

## 13.9 Cost Evaluation

Infrastructure cost includes more than server prices.

Consider:

- CPU.
- RAM.
- Storage.
- Network.
- Replicas.
- Backup storage.
- Managed service fees.
- Monitoring.
- Engineering time.
- Maintenance.
- Failure recovery.

---

# 🧮 14. DATABASE SCORING SYSTEM

Build a simple decision-support model.

Suppose we compare two database architectures for a hypothetical application.

Use weighted scoring.

```text
Weighted Score =
    Sum of (Criterion Weight × Normalised Score)
```

Example:

| Criterion | Weight |
|---|---:|
| Data model suitability | 25% |
| Transaction support | 20% |
| Latency | 15% |
| Scalability | 15% |
| Durability | 15% |
| Operational complexity | 10% |

The total weight is 100%.

Suppose a candidate receives:

| Criterion | Weight | Score out of 5 |
|---|---:|---:|
| Data model | 25 | 5 |
| Transactions | 20 | 5 |
| Latency | 15 | 3 |
| Scalability | 15 | 4 |
| Durability | 15 | 5 |
| Operations | 10 | 4 |

Calculation:

```text
(25 × 5 + 20 × 5 + 15 × 3
 + 15 × 4 + 15 × 5 + 10 × 4) / 5

= 440 / 5

= 88 / 100
```

This score is illustrative.

### Important Limitation

Weighted scoring is a decision-support technique, not scientific proof.

Some requirements should be treated as mandatory constraints.

For example:

If the application requires a specific durability guarantee, a database that cannot meet that requirement should not win merely because it scores well in other categories.

---

# 🧪 15. PRACTICAL DATABASE COMPARISON LABORATORY

This section converts theory into engineering.

## Laboratory Rules

Every experiment must document:

1. Objective.
2. Hypothesis.
3. Database versions.
4. Hardware configuration.
5. Operating system.
6. Dataset.
7. Workload.
8. Concurrency.
9. Test duration.
10. Measurement methodology.
11. Results.
12. Limitations.
13. Conclusion.

Never invent measurements.

Use actual observations.

## Lab 01 — Database Environment Setup

Install or run:

- Redis.
- PostgreSQL.
- MySQL.
- MongoDB.
- Memcached.
- Cassandra.
- SQLite.
- Kafka.

You do not need to run all distributed systems simultaneously on a resource-constrained laptop.

Use separate experiments and containerised environments.

Deliverable:

Environment documentation and version report.

## Lab 02 — Basic CRUD Comparison

Perform equivalent operations where meaningful:

- Create.
- Read.
- Update.
- Delete.

Record differences in query and data models.

## Lab 03 — Data Modelling Comparison

Represent the same student information in:

- Redis.
- PostgreSQL.
- MySQL.
- MongoDB.
- SQLite.

Compare:

- Schema.
- Query style.
- Relationships.
- Data retrieval.
- Update behaviour.

## Lab 04 — Indexing Comparison

Explore indexing in relational and document databases.

Compare query plans and execution behaviour.

## Lab 05 — Transaction Comparison

Study transaction semantics in PostgreSQL, MySQL, MongoDB, SQLite and Redis.

Do not treat all transaction APIs as equivalent.

## Lab 06 — Persistence Comparison

Explore:

- Redis RDB.
- Redis AOF.
- PostgreSQL WAL.
- MySQL redo logging.
- SQLite journaling and WAL.
- MongoDB persistence mechanisms.
- Cassandra commit log and SSTables.

## Lab 07 — Caching Comparison

Compare Redis and Memcached.

## Lab 08 — Document Query Comparison

Compare MongoDB document queries with Redis key-based and JSON-oriented capabilities.

## Lab 09 — Distributed Storage Comparison

Explore Redis Cluster and Cassandra partitioning.

## Lab 10 — Event Streaming Comparison

Compare Redis Pub/Sub, Redis Streams and Kafka.

## Lab 11 — Failure Behaviour

Stop selected database services.

Observe:

- Application errors.
- Reconnection.
- Data availability.
- Recovery.
- Data loss risks.

## Lab 12 — Data Retention

Compare data expiration and retention mechanisms.

## Lab 13 — Dataset Size

Test small, medium and large datasets.

Record actual resource consumption.

## Lab 14 — Workload Comparison

Run read-heavy and write-heavy workloads.

## Lab 15 — Final Evaluation

Create a comparison report supported by experimental evidence.

---

# 🏗️ 16. MODULE PROJECTS

Complete these projects to demonstrate real engineering ability.

## Project 01 — Multi-Database Student Management System

Build a student management application.

Responsibilities:

- PostgreSQL/MySQL for permanent student records.
- Redis for frequently accessed student summaries.
- SQLite for optional local application data.

Features:

- Student registration.
- Student lookup.
- Student update.
- Attendance.
- Cached dashboard.
- Cache invalidation.
- Database fallback.
- Error handling.

## Project 02 — Redis vs Memcached Benchmark

Build a common caching workload generator.

Features:

- Configurable payload size.
- Configurable concurrency.
- GET/SET workload.
- Expiration.
- Latency measurement.
- Throughput measurement.
- CSV output.

## Project 03 — Document and Cache Integration

Use MongoDB for product documents.

Use Redis for frequently accessed product information.

Implement:

- Product lookup.
- Product updates.
- Cache population.
- Cache invalidation.
- Missing-product handling.

## Project 04 — Distributed Event Comparison

Build an order-event application.

Implement:

- Redis Pub/Sub version.
- Redis Streams version.
- Kafka version.

Compare:

- Delivery.
- Consumer behaviour.
- Replay.
- Recovery.
- Operational complexity.

## Project 05 — Database Evaluation CLI

Create a command-line tool that stores comparison criteria and generates reports.

Possible commands:

```bash
db-eval init

db-eval database list

db-eval compare redis postgresql

db-eval experiment run

db-eval report generate
```

## Project 06 — Database Architecture Advisor

Create a rule-based decision-support application.

Input:

- Workload type.
- Data model.
- Transaction requirements.
- Durability requirements.
- Expected dataset.
- Query complexity.
- Latency target.
- Operational constraints.

Output:

- Candidate technologies.
- Reasons.
- Limitations.
- Risks.
- Required validation experiments.

Important:

The tool should produce recommendations with explanations, not claim to automatically discover a universally best database.

---

# 🧰 17. RECOMMENDED TECHNOLOGY STACK

For this module, use Python as the primary experimental language.

## Python Libraries

| Library | Purpose |
|---|---|
| redis | Redis client |
| psycopg | PostgreSQL connectivity |
| mysql-connector-python | MySQL connectivity |
| pymongo | MongoDB connectivity |
| cassandra-driver | Cassandra connectivity |
| sqlite3 | SQLite access |
| confluent-kafka | Kafka client |
| pymemcache | Memcached client |
| pytest | Automated testing |
| pandas | Experimental data processing |
| matplotlib | Result visualisation |
| pydantic | Data validation |
| typer | CLI development |

Use asynchronous clients where appropriate, but keep the initial implementations simple and testable.

## Infrastructure

- Docker.
- Docker Compose.
- Git.
- Linux terminal.
- Python virtual environments.
- Environment variables.
- pytest.
- GitHub Actions.

## Development Practices

- Type hints.
- Logging.
- Exception handling.
- Configuration management.
- Unit testing.
- Integration testing.
- Reproducible experiments.
- Documentation.
- Version pinning.

---

# 📁 18. COMPLETE REPOSITORY STRUCTURE

```text
redis-level-04-evaluate/
│
└── module-01-database-comparison/
    │
    ├── README.md
    │
    ├── fundamentals/
    │   ├── database-basics.md
    │   ├── dbms-vs-database.md
    │   ├── sql-vs-nosql.md
    │   ├── relational-model.md
    │   ├── key-value-model.md
    │   ├── document-model.md
    │   ├── wide-column-model.md
    │   ├── embedded-database.md
    │   └── event-streaming.md
    │
    ├── comparisons/
    │   ├── redis-vs-postgresql/
    │   ├── redis-vs-mysql/
    │   ├── redis-vs-mongodb/
    │   ├── redis-vs-memcached/
    │   ├── redis-vs-cassandra/
    │   ├── redis-vs-sqlite/
    │   └── redis-vs-kafka/
    │
    ├── implementations/
    │   ├── student-management/
    │   ├── cache-integration/
    │   ├── product-catalogue/
    │   ├── event-processing/
    │   └── database-advisor/
    │
    ├── experiments/
    │   ├── crud/
    │   ├── indexing/
    │   ├── transactions/
    │   ├── persistence/
    │   ├── caching/
    │   ├── failure/
    │   └── data-modelling/
    │
    ├── benchmark/
    │   ├── workloads/
    │   ├── datasets/
    │   ├── collectors/
    │   └── results/
    │
    ├── reports/
    │   ├── database-comparison/
    │   ├── architecture-decisions/
    │   └── experiment-reports/
    │
    ├── diagrams/
    │
    ├── tests/
    │
    ├── docs/
    │
    ├── scripts/
    │
    ├── docker/
    │
    ├── .env.example
    ├── .gitignore
    ├── pyproject.toml
    └── requirements.txt
```

---

# 📈 19. IMPLEMENTATION TARGETS

This module is not complete merely because its README exists.

It must contain working implementations.

## Minimum Meaningful LOC Target: 3,000+

Suggested allocation:

| Component | LOC Target |
|---|---:|
| Database adapters | 500+ |
| CRUD implementations | 300+ |
| Comparison utilities | 350+ |
| Integration projects | 500+ |
| Workload generators | 350+ |
| Metrics and result processing | 300+ |
| Automated tests | 400+ |
| CLI and report generation | 300+ |
| **Total** | **3,000+** |

These are planning targets, not measured results.

Only meaningful, tested source code counts.

## Minimum Practical Lab Target: 20+

Recommended allocation:

| Area | Labs |
|---|---:|
| Database fundamentals | 2 |
| PostgreSQL | 4 |
| MySQL | 2 |
| MongoDB | 3 |
| Memcached | 2 |
| Cassandra | 2 |
| SQLite | 2 |
| Kafka and Redis messaging | 3 |
| **Total** | **20** |

---

# 🧠 20. DEBUGGING AND ENGINEERING CHALLENGES

A real engineer must know what to do when things go wrong.

Complete these challenges.

### Challenge 01

Redis returns stale product information after the product is updated in PostgreSQL.

Investigate:

- Cache invalidation.
- Race conditions.
- TTL.
- Concurrent requests.

### Challenge 02

PostgreSQL queries become slow after the dataset grows.

Investigate:

- Query plans.
- Indexes.
- Sequential scans.
- Statistics.
- Query design.

### Challenge 03

Memcached loses cached values after restart.

Explain why this behaviour is expected and how the application should respond.

### Challenge 04

MongoDB queries are slow on a frequently filtered field.

Investigate indexing and query plans.

### Challenge 05

Cassandra experiences uneven partition sizes.

Investigate:

- Partition key.
- Data distribution.
- Query design.
- Partition growth.

### Challenge 06

SQLite experiences write contention.

Investigate:

- Transaction duration.
- Locking.
- WAL mode.
- Concurrent writer limitations.

### Challenge 07

A Redis Pub/Sub subscriber disconnects and misses events.

Explain the behaviour and evaluate Redis Streams or Kafka for the requirement.

### Challenge 08

Your benchmark claims Redis is faster, but the two databases used different hardware and persistence settings.

Explain why the comparison is invalid.

---

# 🎓 21. INTERVIEW AND KNOWLEDGE VALIDATION

You must answer these without memorising definitions alone.

## Fundamentals

1. What is a database?
2. What is a DBMS?
3. What is a database engine?
4. What is a relational data model?
5. What is a key-value data model?
6. What is a document database?
7. What is a wide-column database?
8. What is an embedded database?
9. What is event streaming?
10. What is polyglot persistence?

## PostgreSQL and MySQL

11. Redis vs PostgreSQL?
12. Redis vs MySQL?
13. What is MVCC?
14. What is WAL?
15. What is a database index?
16. What is a foreign key?
17. What is a transaction?
18. What is the purpose of a query planner?
19. What is the difference between redo and undo logging?
20. Why are relational constraints useful?

## MongoDB and Cassandra

21. What is BSON?
22. What is a MongoDB collection?
23. What is an aggregation pipeline?
24. What is a partition key?
25. What are clustering columns?
26. What is a replication factor?
27. Why is Cassandra query-driven?
28. What is the difference between document and wide-column models?

## Caching and Messaging

29. Redis vs Memcached?
30. What is cache-aside?
31. What is cache invalidation?
32. What is Redis Pub/Sub?
33. What are Redis Streams?
34. What is a Kafka consumer group?
35. What is an event offset?
36. What is event replay?

## Architecture

37. When should Redis not be the primary database?
38. When is SQLite a good choice?
39. Why might an application use Redis and PostgreSQL together?
40. How do you select a database for a new project?

---

# 🏆 22. FINAL CAPSTONE — DATABASE TECHNOLOGY EVALUATION LAB

## Mission

Build a unified application that evaluates multiple database technologies.

### Application Scenario

A company wants to build a platform containing:

- User profiles.
- Product catalogue.
- Shopping carts.
- Orders.
- Notifications.
- Event history.
- Analytics.

You must evaluate the database technologies and recommend a suitable architecture.

### Required Deliverables

#### Deliverable A — Database Research

Write comparison documents for all seven comparisons.

#### Deliverable B — Working Implementations

Build at least three meaningful integrations:

1. PostgreSQL + Redis.
2. MongoDB + Redis.
3. Redis Streams or Kafka event processing.

Include additional technology experiments for MySQL, Memcached, Cassandra and SQLite.

#### Deliverable C — Experimental Evidence

Record:

- Actual query results.
- Latency.
- Throughput where measured.
- Memory usage.
- Resource consumption.
- Failure observations.

#### Deliverable D — Decision Reports

For every important decision, document:

- Context.
- Requirements.
- Options.
- Selected technology.
- Reasons.
- Trade-offs.
- Risks.
- Validation plan.

#### Deliverable E — Final Architecture

Produce a system architecture showing which technology handles which responsibility.

#### Deliverable F — Tests

Include:

- Unit tests.
- Integration tests.
- Failure tests.
- Data consistency tests.
- Adapter tests.

### Final Architecture Example

```text
                  CLIENT APPLICATION
                          |
                          v
                     API SERVER
                          |
         +----------------+----------------+
         |                |                |
         v                v                v
     USER SERVICE    PRODUCT SERVICE   ORDER SERVICE
         |                |                |
         v                v                v
     PostgreSQL        MongoDB          PostgreSQL
         |                |                |
         +----------------+----------------+
                          |
                          v
                       REDIS
                          |
             +------------+------------+
             |            |            |
             v            v            v
           Cache       Sessions     Rate Limits
                          |
                          v
                   EVENT PROCESSING
                          |
                    Kafka / Streams
                          |
            +-------------+-------------+
            |             |             |
            v             v             v
         Inventory    Notification   Analytics
```

This is a reference architecture, not a mandatory implementation.

Your final architecture must be based on the requirements and experiments you actually complete.

---

# ✅ 23. MODULE COMPLETION CHECKLIST

## Foundation

- [ ] Understand database and DBMS.
- [ ] Understand client-server architecture.
- [ ] Understand relational data.
- [ ] Understand key-value data.
- [ ] Understand document data.
- [ ] Understand wide-column data.
- [ ] Understand embedded databases.
- [ ] Understand event streaming.
- [ ] Understand SQL vs NoSQL.

## Database Comparison

- [ ] Redis vs PostgreSQL.
- [ ] Redis vs MySQL.
- [ ] Redis vs MongoDB.
- [ ] Redis vs Memcached.
- [ ] Redis vs Cassandra.
- [ ] Redis vs SQLite.
- [ ] Redis vs Kafka.

## Practical Implementation

- [ ] Student management application.
- [ ] Redis and PostgreSQL integration.
- [ ] Redis and MySQL integration.
- [ ] Redis and MongoDB integration.
- [ ] Redis and Memcached experiments.
- [ ] Cassandra experiments.
- [ ] SQLite experiments.
- [ ] Redis Streams experiments.
- [ ] Kafka experiments.

## Engineering

- [ ] Compare data models.
- [ ] Compare query models.
- [ ] Understand transaction differences.
- [ ] Understand persistence differences.
- [ ] Understand replication differences.
- [ ] Analyse scalability.
- [ ] Analyse operational complexity.
- [ ] Document technology trade-offs.

## Final Validation

- [ ] Complete 20+ labs.
- [ ] Complete 3,000+ meaningful LOC.
- [ ] Pass automated tests.
- [ ] Produce comparison reports.
- [ ] Produce architecture decision records.
- [ ] Complete the final capstone.
- [ ] Review all experimental evidence.

---

# 🌟 24. FINAL ENGINEERING LESSON

Let's remember the most important idea from this module.

```text
                 DATABASE ENGINEERING
                          |
                          v
                UNDERSTAND THE PROBLEM
                          |
                          v
                  UNDERSTAND THE DATA
                          |
                          v
                 UNDERSTAND THE WORKLOAD
                          |
                          v
                 COMPARE TECHNOLOGIES
                          |
                          v
                TEST REAL IMPLEMENTATIONS
                          |
                          v
                MEASURE ACTUAL BEHAVIOUR
                          |
                          v
                 DOCUMENT TRADE-OFFS
                          |
                          v
                 MAKE THE DECISION
```

Redis is powerful.

PostgreSQL is powerful.

MySQL is powerful.

MongoDB is powerful.

Cassandra, SQLite, Memcached and Kafka are powerful in their respective domains.

But no database wins every competition.

A database is good when its architecture matches the problem it is supposed to solve.

**Remember this one sentence:**

> A good database engineer does not ask, "Which database is the fastest?" A good database engineer asks, "Which database best satisfies this application's requirements, and what evidence proves it?"

🎯 **MODULE 01 MISSION: UNDERSTAND THE DATABASE ECOSYSTEM. COMPARE WITH EVIDENCE. CHOOSE WITH ENGINEERING REASONING.**

Now you're not just learning Redis.

You're learning how to become a database engineer. 🚀
