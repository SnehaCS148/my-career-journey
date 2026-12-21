# 🏛️ APACHE CASSANDRA — LEVEL 01
# MODULE 02: CASSANDRA FUNDAMENTALS AND DATA MODELLING

### 🧠 From Understanding Databases to Designing Distributed Data

![Database](https://img.shields.io/badge/Database-Apache%20Cassandra-blue)
![Level](https://img.shields.io/badge/Level-01%20Understand-purple)
![Module](https://img.shields.io/badge/Module-02-orange)
![Difficulty](https://img.shields.io/badge/Difficulty-Beginner%20to%20Intermediate-green)

> 🎯 **Mission:** Understand Apache Cassandra, learn its data model, design efficient tables, and develop the ability to translate real application requirements into Cassandra schemas.

---

# 💌 00. Welcome to Module 02!

Hey future database engineer! 👋🏻

Module 01 mein humne ek important journey complete ki:

```text
DATA
  |
  ▼
DATABASE
  |
  ▼
DBMS
  |
  ▼
SQL vs NoSQL
  |
  ▼
DISTRIBUTED SYSTEMS
  |
  ▼
PARTITIONING + REPLICATION
  |
  ▼
APACHE CASSANDRA
```

Ab ek interesting situation imagine karo.

Tum ek social media application develop kar rahe ho.

Application mein:

- 10 lakh users hain. 👥
- Har user posts create karta hai. 📝
- Har post par comments aate hain. 💬
- Users ek doosre ko follow karte hain. ❤️
- Har second thousands of activities generate hoti hain.

Ab database design karna hai.

Tum ek simple table bana sakte ho:

```text
USERS
----------------
user_id
name
email
password
posts
comments
followers
```

Lekin kya ye design har query ko efficiently support karega?

Suppose application ko ye queries execute karni hain:

1. Find a user by ID.
2. Find all posts created by a user.
3. Find all comments on a particular post.
4. Find recent posts from a user.
5. Find a user's followers.

Ek single generic table se sab kuch efficiently manage karna difficult ho sakta hai.

Aur yahin Cassandra ka most important design principle enter karta hai:

# 💡 QUERY-DRIVEN DATA MODELLING

Cassandra mein hum sirf entities dekhkar tables design nahi karte.

Hum pehle application ke access patterns samajhte hain.

Phir un queries ko efficiently support karne ke liye tables design karte hain.

**Remember this sentence throughout the module:**

> In Cassandra, understand the queries first, then design the tables.

---

# 🎯 01. Module Learning Objectives

Module complete hone ke baad tum:

### Cassandra Fundamentals

- Apache Cassandra explain kar sakoge.
- Cassandra ka purpose samajh sakoge.
- Cassandra ke major characteristics identify kar sakoge.
- Cassandra ko other database systems se compare kar sakoge.
- Cassandra ke advantages aur limitations explain kar sakoge.

### Cassandra Data Model

- Keyspace understand kar sakoge.
- Tables, rows aur columns samajh sakoge.
- Primary key structure explain kar sakoge.
- Partition keys identify kar sakoge.
- Clustering columns understand kar sakoge.
- Composite primary keys design kar sakoge.
- Static columns aur collections samajh sakoge.
- User-defined types ka purpose explain kar sakoge.

### Data Modelling

- Application access patterns identify kar sakoge.
- Query-driven table design kar sakoge.
- Denormalisation understand kar sakoge.
- Data duplication ke benefits aur risks samajh sakoge.
- Partition design evaluate kar sakoge.
- Common schema design mistakes identify kar sakoge.

### Practical Engineering

- Cassandra development environment prepare kar sakoge.
- `cqlsh` use kar sakoge.
- Keyspaces create kar sakoge.
- Tables create kar sakoge.
- Records insert kar sakoge.
- Data retrieve kar sakoge.
- Different primary key structures experiment kar sakoge.

### Final Goal

Tum ek real application requirement ko Cassandra data model mein convert karna seekh jaoge.

---

# 🗺️ 02. Complete Module Roadmap

```text
             MODULE 02
                 |
                 ▼
        APACHE CASSANDRA
                 |
       ┌─────────┴─────────┐
       |                   |
       ▼                   ▼
   FUNDAMENTALS        DATA MODEL
       |                   |
       ▼                   ▼
  Cassandra Intro       Keyspaces
       |                Tables
       ▼                Rows
  DB Comparisons        Columns
       |                Primary Keys
       ▼                Partitions
  Use Cases             Clustering
       |                   |
       └─────────┬─────────┘
                 |
                 ▼
          DATA MODELLING
                 |
       ┌─────────┼─────────┐
       |         |         |
       ▼         ▼         ▼
    QUERIES  PARTITIONS  DESIGN
       |         |         |
       └─────────┼─────────┘
                 |
                 ▼
           PRACTICAL CQL
                 |
                 ▼
             PROJECT
```

## 📚 Topic Index

| Section | Topic |
|---|---|
| 01 | Introduction to Apache Cassandra |
| 02 | History and Evolution |
| 03 | Cassandra vs Other Databases |
| 04 | Understanding the Wide-Column Model |
| 05 | Cassandra Data Model |
| 06 | Keyspaces |
| 07 | Tables, Rows and Columns |
| 08 | Primary Keys |
| 09 | Partition Keys |
| 10 | Clustering Columns |
| 11 | Composite Primary Keys |
| 12 | Static Columns |
| 13 | Cassandra Data Types |
| 14 | Collections |
| 15 | User-Defined Types |
| 16 | Query-Driven Data Modelling |
| 17 | Denormalisation |
| 18 | Partition Design |
| 19 | Access Patterns |
| 20 | Practical Cassandra Labs |
| 21 | Industry Case Studies |
| 22 | Module Project |

---

# 🧩 PART 01 — INTRODUCTION TO APACHE CASSANDRA

# 03. What Is Apache Cassandra?

Let's start with a simple question.

Imagine ek normal computer hai.

Uske paas:

- 8 GB RAM.
- 4 CPU cores.
- 256 GB storage.

Tum us computer par ek database run kar rahe ho.

Initially everything works.

But application grows.

Ab:

- Data bahut increase ho gaya.
- Requests bahut increase ho gayi.
- Storage requirement badh gayi.
- Multiple users simultaneously data access kar rahe hain.

Tum existing machine ko upgrade kar sakte ho.

But hardware ki limits hoti hain.

What if you could distribute database responsibilities across multiple computers?

Yahi distributed database architecture ka important idea hai.

### Technical Definition

Apache Cassandra is an open-source, distributed, wide-column NoSQL database designed to handle large-scale data workloads across multiple nodes with high availability and horizontal scalability.

Official project:

https://cassandra.apache.org/

### Cassandra in One Picture

```text
                 APPLICATION
                      |
                      ▼
              CASSANDRA CLUSTER
                      |
          ┌───────────┼───────────┐
          |           |           |
          ▼           ▼           ▼
        NODE A      NODE B      NODE C
          |           |           |
          ▼           ▼           ▼
        DATA        DATA        DATA
```

Each node participates in the distributed database system.

Data can be distributed and replicated across nodes according to the cluster configuration.

### Important Characteristics

1. Distributed architecture.
2. Peer-to-peer design.
3. Horizontal scalability.
4. Replication.
5. Tunable consistency.
6. Wide-column data model.
7. High-throughput workload support.
8. Multi-data-centre deployment capabilities.

### Simple Analogy

Imagine ek university ki library.

Initially:

```text
          📚 LIBRARY
               |
               ▼
          ONE BUILDING
```

Students increase.

Library needs more space.

Instead of making one building infinitely large, the university creates additional library buildings.

```text
          UNIVERSITY LIBRARIES
                  |
          ┌───────┼───────┐
          |       |       |
          ▼       ▼       ▼
       BUILDING BUILDING BUILDING
          A       B       C
```

Multiple buildings cooperate to provide library services.

Cassandra's distributed architecture follows a related idea, although actual data placement, routing and replication involve much more sophisticated mechanisms.

---

# 04. History and Evolution of Cassandra

Understanding a technology's history helps us understand the problems it was designed to solve.

### Origin

Apache Cassandra was originally developed at Facebook.

Its initial purpose was to support large-scale inbox search requirements.

The project combined ideas from distributed database research, particularly:

- Amazon Dynamo's distributed architecture concepts.
- Google's Bigtable data model concepts.

Cassandra was open-sourced in 2008 and later became an Apache Software Foundation project.

### Why Is This History Important?

Because Cassandra was designed around problems such as:

- Large data volumes.
- Distributed storage.
- High availability.
- Multi-node operation.
- Scalable write-heavy workloads.

It was not originally designed as a direct replacement for every relational database.

### Engineering Lesson

Always understand the original problem a technology was built to solve.

It helps you decide whether that technology is suitable for your own application.

---

# 05. Cassandra's Main Design Philosophy

Cassandra has a different design philosophy from traditional relational databases.

Let's compare the general approaches.

### Traditional Relational Thinking

You often begin with entities and their relationships.

Example:

```text
STUDENTS
COURSES
ENROLLMENTS
```

Then you use relationships and joins to answer different questions.

### Cassandra Thinking

You begin with application access patterns.

Example:

```text
QUERY 1:
Find student by ID.

QUERY 2:
Find courses enrolled by student.

QUERY 3:
Find students enrolled in course.
```

Then you design tables to support those queries.

### Visual Difference

```text
RELATIONAL APPROACH

Entities
   |
   ▼
Relationships
   |
   ▼
Normalised Tables
   |
   ▼
Queries
```

```text
CASSANDRA APPROACH

Application Requirements
   |
   ▼
Access Patterns
   |
   ▼
Query Design
   |
   ▼
Tables
   |
   ▼
Data Distribution
```

This is one of the most important differences you need to understand.

---

# 🧩 PART 02 — CASSANDRA VS OTHER DATABASES

# 06. Cassandra vs PostgreSQL

Let's compare Cassandra with PostgreSQL.

### PostgreSQL

PostgreSQL is a powerful open-source relational database management system.

It supports:

- Relational tables.
- SQL.
- Joins.
- Foreign keys.
- Transactions.
- Constraints.
- Advanced querying.

### Cassandra

Cassandra is a distributed wide-column NoSQL database.

It focuses on:

- Distributed storage.
- High availability.
- Horizontal scaling.
- Query-driven data models.
- Replication.
- Tunable consistency.

### Comparison

| Feature | PostgreSQL | Cassandra |
|---|---|---|
| Database Model | Relational | Wide-column |
| Query Language | SQL | CQL |
| Relationships | Foreign keys and joins | Generally modelled through application access patterns and duplicated data |
| Scaling | Supports multiple scaling architectures | Designed for horizontal cluster scaling |
| Transactions | Rich ACID transaction support | Different transaction model; lightweight transactions available |
| Schema | Relational schema | Cassandra table schema |
| Data Modelling | Often normalisation-oriented | Query-driven, often denormalised |
| Architecture | Multiple deployment models | Peer-to-peer distributed cluster |
| Best Fit | Relational and transactional workloads | Suitable large-scale distributed workloads |

### Example

Suppose you are creating a banking application.

You need:

- Account transfers.
- Transaction integrity.
- Complex relational queries.
- Strong transactional guarantees.

PostgreSQL may be a natural choice.

Now suppose you are creating a large-scale event ingestion platform.

You need:

- High write throughput.
- Distribution across many nodes.
- Predictable access patterns.
- Replicated data.

Cassandra may be worth evaluating.

---

# 07. Cassandra vs MySQL

MySQL is another popular relational database.

| Feature | MySQL | Cassandra |
|---|---|---|
| Model | Relational | Wide-column |
| Language | SQL | CQL |
| Relationships | Supports relational relationships | Relationships generally handled through data modelling and application logic |
| Joins | Supported | No general relational JOIN support |
| Primary Architecture | Depends on deployment | Distributed peer-to-peer |
| Data Modelling | Often normalised | Query-driven |
| Scaling | Multiple approaches | Horizontal cluster scaling is a core design goal |

### Remember

MySQL is not automatically slow at scale.

Cassandra is not automatically faster.

Performance depends on workload, schema, architecture, configuration and operational execution.

---

# 08. Cassandra vs MongoDB

MongoDB is a document-oriented database.

It stores information in BSON documents.

Example:

```json
{
  "_id": 101,
  "name": "Aman",
  "department": "CSE",
  "skills": [
    "Python",
    "Java"
  ]
}
```

Cassandra organises data using partitions, rows and columns.

### Comparison

| Feature | MongoDB | Cassandra |
|---|---|---|
| Model | Document | Wide-column |
| Data Representation | BSON documents | Rows and columns within partitions |
| Query Interface | MongoDB Query Language | CQL |
| Data Modelling | Document and access-pattern oriented | Strongly query-driven |
| Relationships | Embedded documents and references | Usually designed through query-specific tables |
| Distributed Architecture | Supports sharding and replication | Peer-to-peer distributed architecture |
| Typical Strength | Flexible document-oriented workloads | Distributed wide-column workloads |

### When to Consider MongoDB

- Flexible document structures.
- Nested application objects.
- Document-oriented access patterns.

### When to Consider Cassandra

- Large-scale distributed workloads.
- Predictable query patterns.
- High-volume writes.
- Multi-node availability requirements.

---

# 09. Cassandra vs Redis

Redis is an in-memory data structure store.

It supports different structures such as:

- Strings.
- Lists.
- Sets.
- Sorted sets.
- Hashes.
- Streams.

Cassandra is a persistent wide-column database.

### Comparison

| Feature | Redis | Cassandra |
|---|---|---|
| Main Model | Key-value and data structures | Wide-column |
| Primary Design | In-memory data access | Distributed persistent storage |
| Data Structures | Rich built-in structures | Tables, partitions and columns |
| Persistence | Configurable persistence | Disk-based persistent storage architecture |
| Common Uses | Caching, sessions, queues and real-time operations | Large-scale distributed application data |
| Query Model | Commands and data-structure operations | CQL |

### Important

Redis also supports persistence and clustering.

It is not correct to say that Redis cannot persist data.

Similarly, Cassandra also uses memory heavily in its storage engine.

The difference is their primary data models and system design goals.

---

# 10. Database Selection — Engineering Decision

Suppose you have these applications.

| Application | Possible Database |
|---|---|
| Banking transactions | PostgreSQL |
| User sessions | Redis |
| Product documents | MongoDB |
| Social graph | Neo4j |
| Large-scale event ingestion | Cassandra |
| Student relational management | PostgreSQL |
| Distributed message/event storage | Cassandra may be suitable |

These are example starting points, not absolute rules.

### Database Selection Checklist

Before selecting a database, ask:

1. What type of data will be stored?
2. How much data will be generated?
3. What are the common queries?
4. How frequently will data be written?
5. How frequently will data be read?
6. What consistency guarantees are required?
7. How much availability is required?
8. Does the system need horizontal scaling?
9. What is the team's operational expertise?
10. What is the total infrastructure cost?

**Never choose a database because it is trending. Choose it because it solves your actual engineering problem.**

---

# 🧩 PART 03 — UNDERSTANDING THE WIDE-COLUMN MODEL

# 11. What Is a Wide-Column Database?

Now we reach the main database category.

Cassandra belongs to the wide-column database family.

Let's first understand the idea.

Imagine a student database.

```text
STUDENT ID: 101

Name       → Aman
Department → CSE
Age        → 20
City       → Varanasi
```

A simple table representation looks familiar.

But Cassandra introduces an important concept:

**Data is organised into partitions, and rows inside a partition can be ordered using clustering columns.**

Let's visualise.

```text
             TABLE
               |
               ▼
          PARTITION A
               |
        ┌──────┼──────┐
        |      |      |
        ▼      ▼      ▼
      ROW 1  ROW 2  ROW 3
```

A Cassandra table is logically organised around a primary key.

The primary key determines:

- Which partition contains a row.
- How rows are identified.
- How rows are ordered within a partition.

### Important Clarification

Cassandra is not simply a table with unlimited columns.

Its wide-column model has specific partitioning and clustering semantics.

You must understand those semantics to design efficient schemas.

---

# 12. Cassandra's Logical Data Hierarchy

Let's understand the main objects.

```text
           CASSANDRA CLUSTER
                   |
                   ▼
               KEYSPACE
                   |
                   ▼
                 TABLE
                   |
             ┌─────┼─────┐
             |     |     |
             ▼     ▼     ▼
           ROW   ROW   ROW
             |     |     |
             ▼     ▼     ▼
           COLUMNS AND VALUES
```

### Important Components

| Component | Meaning |
|---|---|
| Cluster | Group of Cassandra nodes |
| Keyspace | Top-level namespace containing tables and replication configuration |
| Table | Logical structure storing rows and columns |
| Row | Record identified by its primary key |
| Column | Named attribute containing a value |
| Partition | Logical group of rows sharing the same partition-key value |

---

# 🧩 PART 04 — KEYSPACES

# 13. What Is a Keyspace?

Imagine a school has different departments.

Each department has its own records.

You could organise the information into separate logical groups.

Similarly, Cassandra uses keyspaces to organise tables and define replication settings.

### Technical Definition

A keyspace is a top-level namespace in Cassandra that contains tables and specifies replication configuration.

### Visualisation

```text
              CASSANDRA
                  |
                  ▼
          UNIVERSITY_KEYSPACE
                  |
       ┌──────────┼──────────┐
       |          |          |
       ▼          ▼          ▼
    STUDENTS   COURSES   RESULTS
```

### Keyspace Responsibilities

1. Organises tables.
2. Defines replication strategy.
3. Defines replication factor through the replication configuration.
4. Provides a namespace for database objects.

### Create a Keyspace

Example:

```sql
CREATE KEYSPACE university
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};
```

### Understand the Query

`CREATE KEYSPACE` creates a keyspace.

`university` is the keyspace name.

`replication` defines the replication configuration.

`SimpleStrategy` is a replication strategy intended mainly for simple or single-data-centre scenarios.

`replication_factor: 1` means one replica per partition in the configured scope.

### Production Note

For production multi-data-centre deployments, `NetworkTopologyStrategy` is generally the appropriate strategy.

Do not blindly use `SimpleStrategy` for production clusters.

### Example With NetworkTopologyStrategy

```sql
CREATE KEYSPACE university
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3,
    'dc2': 2
};
```

This example configures:

- Three replicas in data centre `dc1`.
- Two replicas in data centre `dc2`.

The data-centre names must match your actual cluster configuration.

### View Keyspaces

```sql
DESCRIBE KEYSPACES;
```

### Select a Keyspace

```sql
USE university;
```

### Delete a Keyspace

```sql
DROP KEYSPACE university;
```

⚠️ Warning: Dropping a keyspace removes its tables and stored data. Never run destructive commands on production data without an approved recovery plan.

---

# 🧩 PART 05 — TABLES, ROWS AND COLUMNS

# 14. What Is a Table?

A table is a logical structure that stores rows and columns.

Example:

```text
TABLE: STUDENTS

┌────────────┬────────┬────────────┐
│ student_id │ name   │ department │
├────────────┼────────┼────────────┤
│ 101        │ Aman   │ CSE        │
│ 102        │ Riya   │ IT         │
│ 103        │ Rahul  │ ECE        │
└────────────┴────────┴────────────┘
```

### Rows

A row represents one record.

Example:

```text
101 | Aman | CSE
```

### Columns

A column represents an attribute.

Example:

```text
student_id
name
department
```

### Values

Values are the actual stored data.

Example:

```text
101
Aman
CSE
```

### Create a Table

```sql
CREATE TABLE university.students (
    student_id INT PRIMARY KEY,
    name TEXT,
    department TEXT
);
```

### Insert Data

```sql
INSERT INTO university.students (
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

### Retrieve Data

```sql
SELECT *
FROM university.students;
```

### Expected Result

```text
student_id | name | department
-----------+------+-----------
101        | Aman | CSE
```

### Describe Table

```sql
DESCRIBE TABLE university.students;
```

---

# 🧩 PART 06 — PRIMARY KEY

# 15. What Is a Primary Key?

Now pay attention.

This is one of the most important Cassandra concepts.

Imagine a school with 1,000 students.

Many students may have the same name.

For example:

```text
Aman
Aman
Aman
Riya
Riya
```

How will you uniquely identify a student?

Using a unique student ID.

Example:

```text
101 → Aman
102 → Aman
103 → Aman
104 → Riya
105 → Riya
```

The ID distinguishes records.

### General Definition

A primary key identifies rows in a database table.

### Cassandra Primary Key

In Cassandra, the primary key has two possible components:

1. Partition key.
2. Clustering columns.

The partition key is mandatory.

Clustering columns are optional.

### General Syntax

```sql
PRIMARY KEY (
    partition_key,
    clustering_column_1,
    clustering_column_2
)
```

### Visualisation

```text
             PRIMARY KEY
                  |
         ┌────────┴────────┐
         |                 |
         ▼                 ▼
    PARTITION KEY     CLUSTERING
                          |
                          ▼
                    CLUSTERING
                     COLUMNS
```

### Important

If a primary key contains only one column:

```sql
PRIMARY KEY (student_id)
```

That column is the partition key.

If a primary key contains multiple columns:

```sql
PRIMARY KEY (
    student_id,
    semester
)
```

The first component is the partition key.

The remaining component is a clustering column.

This distinction is extremely important.

---

# 16. Partition Key vs Clustering Column

Let's use a practical example.

Imagine a messaging application.

You want to store messages for each conversation.

Each conversation has many messages.

You want to retrieve all messages for one conversation in chronological order.

What should the data model look like?

### Partition Key

`conversation_id`

It identifies the partition containing the conversation's messages.

### Clustering Column

`message_time`

It organises rows within that partition.

### Table

```sql
CREATE TABLE messages_by_conversation (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender_id UUID,
    message_text TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time
    )
);
```

### Visualisation

```text
       PARTITION KEY
      conversation_id
             |
             ▼
      CONVERSATION 101
             |
       ┌─────┼─────┐
       |     |     |
       ▼     ▼     ▼
     ROW 1 ROW 2 ROW 3
       |     |     |
       ▼     ▼     ▼
      TIME  TIME  TIME
```

### What Does the Partition Key Do?

It determines the partition identity.

Cassandra uses the partition key to determine the partition's token and placement in the cluster.

### What Does the Clustering Column Do?

It determines row ordering within a partition.

In our example, message timestamps can be used to order messages.

### Important Engineering Insight

A good partition key should distribute data effectively and support the application's query patterns.

A bad partition key can create:

- Hot partitions.
- Uneven distribution.
- Very large partitions.
- Performance problems.

We will study partition distribution in greater depth in Module 03.

---

# 🧩 PART 07 — COMPOSITE PRIMARY KEYS

# 17. What Is a Composite Primary Key?

A composite primary key uses multiple columns to identify rows.

In Cassandra, this term is especially important because the partition-key component and clustering components have distinct roles.

Let's understand using a student example.

A student can have multiple semester records.

```text
STUDENT 101

Semester 1 → 85
Semester 2 → 89
Semester 3 → 92
```

We want:

- All semester records for one student.
- Records ordered by semester.

### Schema

```sql
CREATE TABLE student_results (
    student_id INT,
    semester INT,
    marks INT,
    PRIMARY KEY (
        student_id,
        semester
    )
);
```

### Understand the Key

```text
PRIMARY KEY (
    student_id,
    semester
)
```

Here:

- `student_id` = Partition key.
- `semester` = Clustering column.

### Insert Data

```sql
INSERT INTO student_results (
    student_id,
    semester,
    marks
)
VALUES (
    101,
    1,
    85
);
```

```sql
INSERT INTO student_results (
    student_id,
    semester,
    marks
)
VALUES (
    101,
    2,
    89
);
```

```sql
INSERT INTO student_results (
    student_id,
    semester,
    marks
)
VALUES (
    101,
    3,
    92
);
```

### Retrieve All Results for Student 101

```sql
SELECT *
FROM student_results
WHERE student_id = 101;
```

Expected conceptual result:

| student_id | semester | marks |
|---|---:|---:|
| 101 | 1 | 85 |
| 101 | 2 | 89 |
| 101 | 3 | 92 |

### Composite Partition Key

Sometimes the partition key itself contains multiple columns.

Example:

```sql
CREATE TABLE student_results_by_department (
    department TEXT,
    student_id INT,
    semester INT,
    marks INT,
    PRIMARY KEY (
        (department, student_id),
        semester
    )
);
```

Here:

- `(department, student_id)` = Composite partition key.
- `semester` = Clustering column.

### Visualisation

```text
             PRIMARY KEY
                  |
         ┌────────┴─────────┐
         |                  |
         ▼                  ▼
   PARTITION KEY       CLUSTERING
         |              COLUMN
         ▼                  |
   ┌───────────┐            ▼
   │ DEPARTMENT│         SEMESTER
   │ STUDENT ID│
   └───────────┘
```

### Important Difference

Compare:

```sql
PRIMARY KEY (
    student_id,
    semester
)
```

with:

```sql
PRIMARY KEY (
    (department, student_id),
    semester
)
```

In the first example, `student_id` alone is the partition key.

In the second example, both `department` and `student_id` together form the partition key.

Parentheses matter. A lot. 😭

---

# 🧩 PART 08 — PARTITIONING FUNDAMENTALS

# 18. What Is a Partition?

A partition is a logical group of rows sharing the same partition-key value.

Let's use this table:

```sql
CREATE TABLE student_results (
    student_id INT,
    semester INT,
    marks INT,
    PRIMARY KEY (
        student_id,
        semester
    )
);
```

Insert:

| student_id | semester | marks |
|---|---:|---:|
| 101 | 1 | 85 |
| 101 | 2 | 89 |
| 101 | 3 | 92 |
| 102 | 1 | 78 |
| 102 | 2 | 82 |

Conceptual partition organisation:

```text
             TABLE
               |
       ┌───────┴────────┐
       |                |
       ▼                ▼
   PARTITION 101    PARTITION 102
       |                |
    ┌──┼──┐          ┌──┼──┐
    |  |  |          |  |  |
    ▼  ▼  ▼          ▼  ▼  ▼
   S1 S2 S3         S1 S2
```

Every row belonging to student 101 shares the same partition key.

### Why Is Partitioning Important?

Partitioning determines how data is organised and distributed.

It influences:

- Data placement.
- Query efficiency.
- Storage distribution.
- Load distribution.
- Scalability.

### Bad Partition Key Example

Imagine a table where every record uses:

```text
country = "India"
```

If most records belong to India, that partition may become extremely large and receive excessive traffic.

This can create a hot partition.

### Better Design

Choose partition keys based on:

- Data distribution.
- Query patterns.
- Expected data volume.
- Write frequency.
- Partition size.

There is no universally perfect partition key.

It depends on the workload.

---

# 🧩 PART 09 — CLUSTERING COLUMNS

# 19. What Are Clustering Columns?

Clustering columns organise rows within the same partition.

Imagine one conversation containing messages.

```text
CONVERSATION 101

Message 1 → 10:00 AM
Message 2 → 10:05 AM
Message 3 → 10:10 AM
```

Partition key:

`conversation_id`

Clustering column:

`message_time`

### Schema

```sql
CREATE TABLE messages_by_conversation (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender_id UUID,
    message_text TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time
    )
)
WITH CLUSTERING ORDER BY (
    message_time ASC
);
```

### Meaning

`conversation_id` identifies the partition.

`message_time` orders messages inside the partition.

### Clustering Order

Ascending:

```sql
WITH CLUSTERING ORDER BY (
    message_time ASC
);
```

Descending:

```sql
WITH CLUSTERING ORDER BY (
    message_time DESC
);
```

The ordering applies to rows within a partition.

### Multiple Clustering Columns

Example:

```sql
CREATE TABLE messages_by_conversation (
    conversation_id UUID,
    message_date DATE,
    message_time TIME,
    message_id UUID,
    message_text TEXT,
    PRIMARY KEY (
        conversation_id,
        message_date,
        message_time,
        message_id
    )
);
```

Here:

- `conversation_id` = Partition key.
- `message_date` = First clustering column.
- `message_time` = Second clustering column.
- `message_id` = Third clustering column.

### Why Multiple Clustering Columns?

They provide more precise row identification and ordering within a partition.

However, query restrictions follow the clustering-column order and schema design.

---

# 🧩 PART 10 — STATIC COLUMNS

# 20. What Is a Static Column?

Imagine a department has many students.

The department name is the same for every student in that department.

You could repeat the department information in every row.

But Cassandra provides static columns for certain partition-level values.

A static column stores a value associated with a partition rather than independently with each clustering row.

### Example

```sql
CREATE TABLE students_by_department (
    department TEXT,
    student_id INT,
    student_name TEXT STATIC,
    semester INT,
    PRIMARY KEY (
        department,
        student_id
    )
);
```

Wait!

In the schema above, `student_name` is declared static.

That means its value is shared at the partition level.

This is not a good student-specific design because every student row in a department partition would share the same static value.

Let's correct the example.

```sql
CREATE TABLE department_students (
    department TEXT,
    student_id INT,
    student_name TEXT,
    department_head TEXT STATIC,
    PRIMARY KEY (
        department,
        student_id
    )
);
```

Here:

- `department` = Partition key.
- `student_id` = Clustering column.
- `student_name` = Regular column.
- `department_head` = Static column.

The department head is shared across rows within a department partition.

### Visualisation

```text
PARTITION: CSE

Static:
Department Head = Dr. Sharma

Rows:
---------------------------
101 | Aman
102 | Riya
103 | Rahul
```

### Important Rules

- Static columns are associated with a partition.
- They are useful when one value is shared across rows in that partition.
- They are not a replacement for normal columns.
- They require a partition key and clustering columns in the table design.

---

# 🧩 PART 11 — CASSANDRA DATA TYPES

# 21. Why Do Data Types Matter?

Imagine you store a person's age.

Should it be:

```text
"20"
```

or:

```text
20
```

The first is text.

The second is an integer.

A database uses data types to understand the kind of values stored in columns.

Correct data types improve schema clarity and help prevent invalid representations.

---

# 22. Numeric Data Types

| Type | Meaning | Example |
|---|---|---|
| `tinyint` | Small signed integer | 12 |
| `smallint` | Small signed integer | 320 |
| `int` | 32-bit signed integer | 1000 |
| `bigint` | 64-bit signed integer | 900000 |
| `varint` | Variable-precision integer | Very large integer |
| `float` | 32-bit floating-point | 12.5 |
| `double` | 64-bit floating-point | 123.456 |
| `decimal` | Variable-precision decimal | 99.99 |

### Example

```sql
CREATE TABLE product_prices (
    product_id INT PRIMARY KEY,
    price DECIMAL,
    stock INT
);
```

---

# 23. Text and Boolean Types

| Type | Purpose |
|---|---|
| `text` | Text values |
| `varchar` | Text values |
| `ascii` | ASCII character data |
| `boolean` | True or false |

Example:

```sql
CREATE TABLE user_profiles (
    user_id UUID PRIMARY KEY,
    name TEXT,
    email TEXT,
    active BOOLEAN
);
```

Insert:

```sql
INSERT INTO user_profiles (
    user_id,
    name,
    email,
    active
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    'Aman',
    'aman@example.com',
    true
);
```

---

# 24. UUID and TimeUUID

UUID means Universally Unique Identifier.

It represents an identifier designed to be unique with extremely high probability.

Example:

```text
550e8400-e29b-41d4-a716-446655440000
```

Cassandra supports:

- `uuid`
- `timeuuid`

### UUID

A general UUID type.

### TimeUUID

A UUID type based on UUID version 1 semantics, carrying time-related ordering information.

Example:

```sql
CREATE TABLE events (
    event_id TIMEUUID PRIMARY KEY,
    event_name TEXT
);
```

### Why Use UUID?

- Distributed identifier generation.
- Reduced dependence on a central sequential ID generator.
- Useful for distributed application records.

### Important

UUIDs do not automatically guarantee perfect business-level ordering.

Choose identifier types according to the query and application requirements.

---

# 25. Date and Time Types

| Type | Meaning |
|---|---|
| `timestamp` | Date and time |
| `date` | Calendar date |
| `time` | Time of day |
| `duration` | Duration value |

Example:

```sql
CREATE TABLE events_by_day (
    event_day DATE,
    event_time TIME,
    event_id UUID,
    event_name TEXT,
    PRIMARY KEY (
        event_day,
        event_time,
        event_id
    )
);
```

### Engineering Tip

Time-based data modelling requires careful consideration of:

- Time zones.
- Event ordering.
- Timestamp precision.
- Partition size.
- Retention.
- Query patterns.

We will explore these concepts further in later modules.

---

# 26. Other Important Data Types

| Type | Purpose |
|---|---|
| `blob` | Binary data |
| `inet` | IP address |
| `list` | Ordered collection |
| `set` | Unique collection |
| `map` | Key-value collection |
| `tuple` | Fixed-position group of values |
| `frozen` | Immutable collection or user-defined value representation |

Exact supported types and syntax should always be verified against the Cassandra version selected for the project.

---

# 🧩 PART 12 — COLLECTIONS

# 27. What Are Collections?

Sometimes one column needs to contain multiple values.

Example:

A student has multiple skills.

```text
Aman:
- Python
- Java
- C++
```

Instead of creating separate columns:

```text
skill_1
skill_2
skill_3
```

Cassandra provides collection types.

Main collection types:

1. List.
2. Set.
3. Map.

---

# 28. LIST

A list stores an ordered collection of values.

Example:

```sql
CREATE TABLE student_skills (
    student_id INT PRIMARY KEY,
    skills LIST<TEXT>
);
```

Insert:

```sql
INSERT INTO student_skills (
    student_id,
    skills
)
VALUES (
    101,
    ['Python', 'Java', 'C++']
);
```

Retrieve:

```sql
SELECT *
FROM student_skills
WHERE student_id = 101;
```

### List Characteristics

- Maintains element ordering.
- Can contain duplicate values.
- Useful for relatively small collections.

---

# 29. SET

A set stores unique values.

Example:

```sql
CREATE TABLE student_languages (
    student_id INT PRIMARY KEY,
    languages SET<TEXT>
);
```

Insert:

```sql
INSERT INTO student_languages (
    student_id,
    languages
)
VALUES (
    101,
    {'English', 'Hindi'}
);
```

### Set Characteristics

- Values are unique.
- Useful when duplicates are not meaningful.
- Does not provide list-style positional ordering.

---

# 30. MAP

A map stores key-value pairs.

Example:

```sql
CREATE TABLE student_metadata (
    student_id INT PRIMARY KEY,
    details MAP<TEXT, TEXT>
);
```

Insert:

```sql
INSERT INTO student_metadata (
    student_id,
    details
)
VALUES (
    101,
    {
        'city': 'Varanasi',
        'department': 'CSE'
    }
);
```

### Map Visualisation

```text
       STUDENT METADATA

       city       → Varanasi
       department → CSE
```

### Collection Comparison

| Type | Stores | Duplicate Values |
|---|---|---|
| List | Ordered values | Allowed |
| Set | Unique values | Not allowed |
| Map | Key-value pairs | Keys must be unique |

### ⚠️ Collection Design Warning

Collections are not a replacement for properly designed tables.

Avoid large, unbounded collections.

They can create:

- Large partitions.
- Expensive updates.
- Memory pressure.
- Read and write inefficiencies.

Use collections when the collection is reasonably bounded and naturally belongs to the row.

For large independently queried data, separate tables are often better.

---

# 🧩 PART 13 — USER-DEFINED TYPES

# 31. What Is a User-Defined Type?

Sometimes normal data types are not expressive enough.

Imagine a user has an address.

An address contains:

- House number.
- Street.
- City.
- Postal code.

Instead of treating everything as unrelated columns, Cassandra supports user-defined types.

A UDT allows you to define a custom structured type.

### Create a UDT

```sql
CREATE TYPE university.address (
    house_no TEXT,
    street TEXT,
    city TEXT,
    postal_code TEXT
);
```

### Use the UDT

```sql
CREATE TABLE university.student_addresses (
    student_id INT PRIMARY KEY,
    address FROZEN<address>
);
```

### Insert

```sql
INSERT INTO university.student_addresses (
    student_id,
    address
)
VALUES (
    101,
    {
        house_no: '12A',
        street: 'Main Road',
        city: 'Varanasi',
        postal_code: '221001'
    }
);
```

### Why Use UDTs?

- Represent structured values.
- Improve schema organisation.
- Avoid repeating complex structures.
- Model related attributes together.

### What Does FROZEN Mean?

A frozen value is treated as an immutable value at the collection or UDT level.

You generally replace the complete frozen value rather than independently updating its internal fields.

Use it when the value should be treated as a single unit.

---

# 🧩 PART 14 — QUERY-DRIVEN DATA MODELLING

# 32. What Is Query-Driven Data Modelling?

Now we reach the most important engineering topic in this module.

Imagine you are building an e-commerce platform.

You need these operations:

1. Find a customer by ID.
2. Find all orders of a customer.
3. Find an order by order ID.
4. Find orders placed on a particular day.
5. Find all items in an order.

Should you create one universal table for everything?

No.

First understand the queries.

Then design tables around those queries.

### Query-Driven Design Process

```text
       APPLICATION REQUIREMENTS
                  |
                  ▼
          IDENTIFY ENTITIES
                  |
                  ▼
          IDENTIFY QUERIES
                  |
                  ▼
         IDENTIFY ACCESS PATTERNS
                  |
                  ▼
          DESIGN PRIMARY KEYS
                  |
                  ▼
            DESIGN TABLES
                  |
                  ▼
          VALIDATE THE SCHEMA
```

### What Is an Access Pattern?

An access pattern describes how an application reads or writes data.

Example:

```text
Access Pattern 1:
Get customer profile using customer_id.

Access Pattern 2:
Get all orders for customer_id.

Access Pattern 3:
Get order details using order_id.
```

These access patterns influence table design.

---

# 33. Step-by-Step Data Modelling

Let's design a simple e-commerce database.

## Step 1 — Understand Requirements

The application needs:

- Customers.
- Orders.
- Order items.
- Product information.

## Step 2 — Identify Queries

| Query ID | Query |
|---|---|
| Q1 | Get customer by customer ID |
| Q2 | Get orders by customer ID |
| Q3 | Get order by order ID |
| Q4 | Get items by order ID |

## Step 3 — Identify Tables

We can design:

```text
customers_by_id
orders_by_customer
orders_by_id
order_items_by_order
```

Notice something?

We have multiple tables.

Why?

Because each table supports a specific access pattern.

## Step 4 — Design Keys

### Table 1: customers_by_id

```sql
CREATE TABLE customers_by_id (
    customer_id UUID PRIMARY KEY,
    name TEXT,
    email TEXT,
    city TEXT
);
```

Partition key:

`customer_id`

Query:

```sql
SELECT *
FROM customers_by_id
WHERE customer_id = ?;
```

### Table 2: orders_by_customer

```sql
CREATE TABLE orders_by_customer (
    customer_id UUID,
    order_time TIMESTAMP,
    order_id UUID,
    total DECIMAL,
    status TEXT,
    PRIMARY KEY (
        customer_id,
        order_time,
        order_id
    )
);
```

Partition key:

`customer_id`

Clustering columns:

- `order_time`
- `order_id`

Query:

```sql
SELECT *
FROM orders_by_customer
WHERE customer_id = ?;
```

### Table 3: orders_by_id

```sql
CREATE TABLE orders_by_id (
    order_id UUID PRIMARY KEY,
    customer_id UUID,
    order_time TIMESTAMP,
    total DECIMAL,
    status TEXT
);
```

Query:

```sql
SELECT *
FROM orders_by_id
WHERE order_id = ?;
```

### Table 4: order_items_by_order

```sql
CREATE TABLE order_items_by_order (
    order_id UUID,
    item_id UUID,
    product_name TEXT,
    quantity INT,
    unit_price DECIMAL,
    PRIMARY KEY (
        order_id,
        item_id
    )
);
```

Query:

```sql
SELECT *
FROM order_items_by_order
WHERE order_id = ?;
```

### Final Architecture

```text
              E-COMMERCE
                  |
        ┌─────────┼──────────┐
        |         |          |
        ▼         ▼          ▼
   CUSTOMERS    ORDERS     ORDER ITEMS
        |         |          |
        ▼         ▼          ▼
   BY CUSTOMER  BY CUSTOMER BY ORDER
        |         |          |
        └─────────┼──────────┘
                  |
                  ▼
             QUERY-DRIVEN
              DATA MODEL
```

### Important Insight

`orders_by_customer` and `orders_by_id` contain overlapping information.

This duplication is intentional.

It supports different query patterns efficiently.

We will study this design philosophy more deeply in the next section.

---

# 🧩 PART 15 — DENORMALISATION

# 34. What Is Normalisation?

In relational database design, normalisation organises data to reduce unnecessary redundancy and improve integrity.

Example:

Instead of repeating customer information in every order row, you may keep customer details in one table and reference them through a key.

```text
CUSTOMERS
---------
customer_id
name
email

ORDERS
------
order_id
customer_id
total
```

The order table references the customer.

This is a common relational design.

---

# 35. What Is Denormalisation?

Denormalisation intentionally duplicates or reorganises data to make certain reads more efficient.

Cassandra commonly uses denormalised, query-specific table designs.

### Example

Table A:

```text
orders_by_customer
```

Table B:

```text
orders_by_id
```

Both may contain:

- Order ID.
- Customer ID.
- Order time.
- Total amount.
- Status.

Why duplicate?

Because the application needs different queries.

### Visualisation

```text
             ORDER DATA
                 |
          ┌──────┴──────┐
          |             |
          ▼             ▼
    BY CUSTOMER      BY ORDER ID
          |             |
          ▼             ▼
      CUSTOMER         ORDER
       QUERY           QUERY
```

### Advantages

- Efficient query-specific reads.
- Less dependence on relational joins.
- Predictable access paths.
- Data can be organised for particular workloads.

### Disadvantages

- Additional storage.
- More complex writes.
- Potentially inconsistent copies.
- More complicated update logic.

### Engineering Challenge

Suppose an order's status changes from:

```text
PENDING
```

to:

```text
SHIPPED
```

If the same order exists in multiple tables, the application may need to update multiple copies.

This creates a data synchronisation problem.

### Important Rule

Denormalisation is not random duplication.

It is deliberate duplication driven by known application queries.

---

# 🧩 PART 16 — PARTITION DESIGN

# 36. Why Partition Design Matters

A partition is the basic logical unit of data distribution in Cassandra.

Poor partition design can create serious performance problems.

Let's understand with an example.

Suppose you design:

```sql
CREATE TABLE events (
    event_type TEXT,
    event_time TIMESTAMP,
    event_id UUID,
    message TEXT,
    PRIMARY KEY (
        event_type,
        event_time,
        event_id
    )
);
```

Imagine almost every event has:

```text
event_type = "LOGIN"
```

Then a huge amount of data may be concentrated in one partition.

This is dangerous.

### Problem: Hot Partition

A hot partition receives disproportionately high traffic or workload.

```text
NODE A
  |
  ▼
PARTITION LOGIN
  |
  ▼
VERY HIGH TRAFFIC
  |
  ▼
BOTTLENECK
```

### Better Partition Design

Possible designs may use a combination of:

- Event type.
- Time bucket.
- Tenant ID.
- User ID.
- Carefully chosen bucket identifier.

For example:

```sql
CREATE TABLE events_by_type_and_day (
    event_type TEXT,
    event_day DATE,
    event_time TIMESTAMP,
    event_id UUID,
    message TEXT,
    PRIMARY KEY (
        (event_type, event_day),
        event_time,
        event_id
    )
);
```

Now the partition key contains:

- `event_type`.
- `event_day`.

This creates separate logical partitions for different event types and dates.

### Important

Time bucketing helps control partition growth, but it does not automatically solve every hot-partition problem.

If one event type receives enormous traffic, further partitioning strategies may be needed.

The correct design depends on actual traffic distribution.

---

# 37. What Makes a Good Partition Key?

A good partition key should be evaluated using several factors.

### 1. Query Compatibility

Does it support the required queries?

### 2. Distribution

Does it distribute data reasonably across the cluster?

### 3. Partition Size

Can partitions remain within a manageable size?

### 4. Traffic Distribution

Will one partition receive excessive traffic?

### 5. Growth Pattern

How will the partition grow over time?

### 6. Data Locality

Can the required records be retrieved efficiently?

### Partition Design Checklist

- [ ] Partition key supports the main query.
- [ ] Partition size is bounded or predictable.
- [ ] Traffic is not concentrated unnecessarily.
- [ ] Data growth is understood.
- [ ] Clustering order supports retrieval requirements.
- [ ] Partition distribution is evaluated.

---

# 🧩 PART 17 — CASSANDRA QUERY THINKING

# 38. Why Cassandra Queries Are Different

Cassandra is not a relational database with all relational query capabilities.

Its query model is designed around partition access.

Suppose:

```sql
CREATE TABLE students (
    student_id INT,
    department TEXT,
    name TEXT,
    PRIMARY KEY (
        student_id
    )
);
```

This query is aligned with the partition key:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

But this query does not use the partition key:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

Depending on the schema and available indexes, Cassandra may reject the query or require filtering.

### Why?

Cassandra needs to locate the relevant partition efficiently.

It cannot assume that an arbitrary column provides a direct route to the required data.

### Better Approach

If the application frequently needs students by department, design a table for that query.

```sql
CREATE TABLE students_by_department (
    department TEXT,
    student_id INT,
    name TEXT,
    PRIMARY KEY (
        department,
        student_id
    )
);
```

Now:

```sql
SELECT *
FROM students_by_department
WHERE department = 'CSE';
```

This query targets the partition key.

### Important Engineering Principle

Instead of forcing Cassandra to search the entire dataset, design the table around the required access pattern.

---

# 39. Why Cassandra Does Not Use General Relational Joins

Relational databases commonly use joins to combine related tables.

Example:

```sql
SELECT *
FROM students
JOIN enrollments
ON students.student_id = enrollments.student_id;
```

Cassandra does not support general relational `JOIN` operations.

Why?

Because its distributed data model is designed around predictable partition access rather than arbitrary cross-table relational joins.

### What Do We Do Instead?

We can:

1. Denormalise data.
2. Create query-specific tables.
3. Retrieve related data using multiple queries when appropriate.
4. Coordinate operations in application logic.

### Example

Instead of joining:

```text
CUSTOMERS + ORDERS
```

Create a table:

```text
orders_by_customer
```

This table contains the fields required for the customer-order query.

---

# 🧩 PART 18 — PRACTICAL CASSANDRA ENVIRONMENT

# 40. Preparing the Development Environment

Now let's move from theory to actual Cassandra.

### Required Tools

| Tool | Purpose |
|---|---|
| Apache Cassandra | Database server |
| Docker | Local containerised environment |
| `cqlsh` | Cassandra shell |
| Python | Application experiments |
| Git | Version control |

### Version Selection

For learning, choose a supported Cassandra release and pin the exact version.

For example, a project may use an Apache Cassandra 5.0 image if that version is suitable for its environment.

Do not use an unpinned `latest` image for reproducible project work.

Always verify version compatibility with the official documentation.

---

# 41. Run Cassandra Using Docker

If Docker is installed, start a local Cassandra container.

Example:

```bash
docker run --name cassandra-learning \
  -p 9042:9042 \
  -d cassandra:5.0
```

This is a single-node learning environment.

It is not a production cluster.

### Check Container

```bash
docker ps
```

### View Logs

```bash
docker logs cassandra-learning
```

Cassandra may take some time to initialise.

Wait until the node is ready before connecting.

### Open CQL Shell

```bash
docker exec -it cassandra-learning cqlsh
```

### Exit

```sql
EXIT;
```

### Stop Container

```bash
docker stop cassandra-learning
```

### Start Again

```bash
docker start cassandra-learning
```

### Important

This basic example uses the container's internal storage defaults.

For durable local development data, configure a persistent Docker volume.

---

# 42. Explore Cassandra Using CQLSH

After opening `cqlsh`, try:

```sql
DESCRIBE KEYSPACES;
```

Explore system information:

```sql
SELECT release_version
FROM system.local;
```

The result tells you the Cassandra release version reported by the node.

### Why Do We Use CQLSH?

`cqlsh` allows developers to:

- Execute CQL statements.
- Create keyspaces.
- Create tables.
- Insert records.
- Retrieve records.
- Inspect schemas.
- Experiment with data modelling.

---

# 🧪 PART 19 — PRACTICAL LABORATORIES

# LAB 01 — Create Your First Keyspace

### Objective

Understand keyspace creation and replication configuration.

### Step 1

Open `cqlsh`.

### Step 2

Create a keyspace:

```sql
CREATE KEYSPACE learning_db
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};
```

### Step 3

Verify:

```sql
DESCRIBE KEYSPACES;
```

### Step 4

Select:

```sql
USE learning_db;
```

### Questions

1. What is a keyspace?
2. Why does Cassandra need replication configuration?
3. What does replication factor 1 mean?
4. Why is this example suitable only for a simple learning environment?

---

# LAB 02 — Create Your First Table

### Objective

Understand rows, columns and primary keys.

Create:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name TEXT,
    department TEXT,
    age INT
);
```

Insert:

```sql
INSERT INTO students (
    student_id,
    name,
    department,
    age
)
VALUES (
    101,
    'Aman',
    'CSE',
    20
);
```

Retrieve:

```sql
SELECT *
FROM students;
```

### Challenge

Insert:

- 5 students.
- Different departments.
- Different ages.

Then retrieve each student using their ID.

---

# LAB 03 — Understand Partition Keys

### Objective

Create a table with a partition key and clustering column.

```sql
CREATE TABLE student_results (
    student_id INT,
    semester INT,
    marks INT,
    PRIMARY KEY (
        student_id,
        semester
    )
);
```

Insert:

```sql
INSERT INTO student_results
(student_id, semester, marks)
VALUES
(101, 1, 85);
```

```sql
INSERT INTO student_results
(student_id, semester, marks)
VALUES
(101, 2, 89);
```

```sql
INSERT INTO student_results
(student_id, semester, marks)
VALUES
(102, 1, 78);
```

Retrieve:

```sql
SELECT *
FROM student_results
WHERE student_id = 101;
```

### Observe

Student 101's records belong to one partition.

Student 102's records belong to another partition.

### Challenge

1. Add five students.
2. Add multiple semester records.
3. Query results for one student.
4. Explain why student ID is the partition key.
5. Explain why semester is a clustering column.

---

# LAB 04 — Composite Partition Key

### Objective

Understand how multiple columns can form the partition key.

```sql
CREATE TABLE results_by_department (
    department TEXT,
    student_id INT,
    semester INT,
    marks INT,
    PRIMARY KEY (
        (department, student_id),
        semester
    )
);
```

Insert:

```sql
INSERT INTO results_by_department
(department, student_id, semester, marks)
VALUES
('CSE', 101, 1, 85);
```

Retrieve:

```sql
SELECT *
FROM results_by_department
WHERE department = 'CSE'
AND student_id = 101;
```

### Challenge

Compare this table with `student_results`.

Explain how their partition structures differ.

---

# LAB 05 — Explore Clustering Order

### Objective

Understand clustering column ordering.

Create:

```sql
CREATE TABLE messages_by_user (
    user_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    message_text TEXT,
    PRIMARY KEY (
        user_id,
        message_time,
        message_id
    )
)
WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

Insert sample messages using valid UUIDs and timestamps.

Retrieve:

```sql
SELECT *
FROM messages_by_user
WHERE user_id = 11111111-1111-1111-1111-111111111111;
```

### Observe

Rows are ordered according to the declared clustering order.

### Challenge

1. Add another clustering column.
2. Experiment with ASC and DESC.
3. Explain the difference between partition key and clustering columns.

---

# LAB 06 — Explore Collections

### Objective

Understand list, set and map.

Create:

```sql
CREATE TABLE student_profiles (
    student_id INT PRIMARY KEY,
    skills LIST<TEXT>,
    languages SET<TEXT>,
    metadata MAP<TEXT, TEXT>
);
```

Insert:

```sql
INSERT INTO student_profiles (
    student_id,
    skills,
    languages,
    metadata
)
VALUES (
    101,
    ['Python', 'Java', 'C++'],
    {'Hindi', 'English'},
    {
        'city': 'Varanasi',
        'department': 'CSE'
    }
);
```

Retrieve:

```sql
SELECT *
FROM student_profiles
WHERE student_id = 101;
```

### Challenge

Create another record with:

- Three skills.
- Two languages.
- Three metadata values.

Explain the difference between the three collection types.

---

# LAB 07 — Build a Query-Driven Schema

### Objective

Translate application requirements into Cassandra tables.

Scenario:

You are building an online learning platform.

Required queries:

1. Find student by ID.
2. Find courses created by instructor.
3. Find lessons by course.
4. Find enrolments by student.
5. Find progress by student and course.

### Task

Design at least five tables.

For each table document:

```text
TABLE NAME:

APPLICATION QUERY:

PARTITION KEY:

CLUSTERING COLUMNS:

OTHER COLUMNS:

EXPECTED DATA SIZE:

WHY THIS DESIGN?
```

Do not create tables randomly.

Each table must support a documented query.

---

# 🧩 PART 20 — INDUSTRY CASE STUDIES

# 43. Case Study 01 — Messaging Platform

### Requirements

An application stores messages.

Queries:

- Get messages by conversation.
- Get latest messages.
- Get a particular message.
- Get conversations by user.

### Possible Tables

```text
messages_by_conversation
message_by_id
conversations_by_user
```

### Engineering Questions

- What is the partition key?
- What are clustering columns?
- How will message ordering work?
- What happens when conversations become extremely large?
- How should partitions be bounded?

---

# 44. Case Study 02 — IoT Sensor Platform

### Requirements

Sensors continuously send readings.

Queries:

- Get readings for one sensor.
- Get readings for a particular day.
- Get recent readings.
- Retrieve sensor metadata.

### Possible Table

```sql
CREATE TABLE readings_by_sensor_day (
    sensor_id UUID,
    reading_day DATE,
    reading_time TIMESTAMP,
    reading_id UUID,
    temperature DOUBLE,
    humidity DOUBLE,
    PRIMARY KEY (
        (sensor_id, reading_day),
        reading_time,
        reading_id
    )
);
```

### Understand the Design

Partition key:

- `sensor_id`
- `reading_day`

Clustering columns:

- `reading_time`
- `reading_id`

Why include the date in the partition key?

To create separate partitions for different days and help control partition growth.

But actual bucket size must be evaluated using sensor frequency and retention requirements.

---

# 45. Case Study 03 — E-commerce Orders

### Requirements

- Customer order history.
- Order details.
- Items within an order.
- Order status.

Possible tables:

```text
orders_by_customer
orders_by_id
order_items_by_order
```

### Questions

1. Why are multiple tables used?
2. Why might data be duplicated?
3. How do updates affect multiple tables?
4. How will order history be sorted?
5. What happens when one customer has millions of orders?

---

# 46. Case Study 04 — Social Media Activity

### Requirements

- User activity.
- Posts by user.
- Activity by day.
- Post details.

Possible tables:

```text
posts_by_user
post_by_id
activity_by_user_day
```

### Engineering Questions

- How should user data be partitioned?
- How should activity be bucketed?
- What is a hot partition?
- How will large users be handled?
- Which queries need duplicated data?

---

# 🏆 PART 21 — MODULE PROJECT

# Cassandra Data Modelling Laboratory

### Project Objective

Build a practical learning and experimentation environment that demonstrates how Cassandra schemas are designed around application access patterns.

This project will connect:

- Cassandra fundamentals.
- CQL.
- Data modelling.
- Primary keys.
- Partitioning.
- Clustering.
- Denormalisation.
- Application requirements.

## 21.1 Project Modules

### Component 01 — Cassandra Fundamentals Explorer

Display:

- Cassandra overview.
- Wide-column database concepts.
- Keyspace hierarchy.
- Tables and partitions.
- Primary key structure.

### Component 02 — Keyspace Designer

Allow users to:

- Enter keyspace names.
- Select replication strategy.
- Define replication factor or data-centre replication settings.
- Generate CQL.

### Component 03 — Table Designer

Allow users to define:

- Table name.
- Column names.
- Data types.
- Partition key.
- Clustering columns.
- Clustering order.

Generate valid CQL for the chosen design.

### Component 04 — Primary Key Visualiser

Show:

- Simple primary key.
- Composite primary key.
- Composite partition key.
- Clustering columns.

### Component 05 — Partition Visualiser

Demonstrate:

- Partition grouping.
- Different partition-key values.
- Multiple rows in a partition.
- Partition size estimation.
- Hot partition scenarios.

### Component 06 — Query-Driven Design Studio

Input:

- Application requirements.
- Required queries.
- Expected data volume.
- Query frequency.

Output:

- Suggested table structure.
- Candidate partition key.
- Clustering columns.
- Design explanation.
- Potential risks.

Any automatically suggested design should be treated as a proposal requiring engineering review.

### Component 07 — Schema Comparison

Compare alternative schema designs.

Evaluate:

- Query compatibility.
- Partition distribution.
- Expected partition growth.
- Data duplication.
- Write complexity.
- Read efficiency.

### Component 08 — CQL Playground

Support practical demonstrations:

- CREATE KEYSPACE.
- CREATE TABLE.
- INSERT.
- SELECT.
- UPDATE.
- DELETE.

### Component 09 — Learning Assessment

Include:

- Quizzes.
- Coding exercises.
- Schema design challenges.
- Scenario-based questions.
- Interview questions.

---

# 47. Suggested Technology Stack

| Component | Technology |
|---|---|
| Frontend | React |
| Programming Language | TypeScript |
| Styling | Tailwind CSS / CSS |
| Backend | Python |
| API | FastAPI |
| Database | Apache Cassandra |
| Testing | Pytest |
| Version Control | Git |
| Documentation | Markdown |
| Deployment | Docker |

Choose the actual stack based on project requirements.

---

# 48. Suggested Folder Structure

```text
cassandra-data-modelling-lab/
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── visualizers/
│   │   ├── designers/
│   │   └── utils/
│   │
│   └── package.json
│
├── backend/
│   ├── app/
│   │   ├── routes/
│   │   ├── services/
│   │   ├── schemas/
│   │   └── main.py
│   │
│   └── tests/
│
├── cassandra/
│   ├── schemas/
│   ├── seed_data/
│   └── scripts/
│
├── docs/
│   ├── architecture.md
│   ├── data-modelling.md
│   ├── access-patterns.md
│   └── design-decisions.md
│
├── README.md
└── LICENSE
```

---

# 49. Engineering Quality Requirements

The project must contain:

- Clean modular architecture.
- Reusable components.
- Valid CQL generation.
- Input validation.
- Error handling.
- Database connectivity.
- Automated tests.
- Meaningful documentation.
- Clear visualisations.
- Responsive design.
- Version-pinned environment configuration.

### Implementation Target

Maintain a target of **3,000+ meaningful lines of implementation code** for implementation-heavy modules where the scope justifies it.

Do not count:

- Generated files as original implementation.
- Duplicate code.
- Unnecessary boilerplate.
- Repeated content used only to increase LOC.

Track separately:

- Application code.
- Tests.
- Documentation.
- Generated assets.

The quality of the implementation matters more than the line count.

---

# 🧠 PART 22 — PROBLEM-SOLVING CHALLENGES

These challenges train you to think like a database engineer.

## Challenge 01 — Student Records

An application needs:

- Student profile by ID.
- Results by semester.
- Students by department.

Design suitable Cassandra tables.

Explain each primary key.

## Challenge 02 — Messaging

A conversation can contain millions of messages.

Design a schema that supports:

- Messages by conversation.
- Messages in chronological order.
- Retrieval of recent messages.

Discuss how partition size can be controlled.

## Challenge 03 — E-commerce

A customer can place thousands of orders.

Design tables for:

- Orders by customer.
- Order by ID.
- Items by order.

Explain why you might duplicate order information.

## Challenge 04 — IoT

A sensor generates one reading every second.

Design a time-bucketed partition strategy.

Estimate how many records a single partition might contain if you use:

- One-minute buckets.
- One-hour buckets.
- One-day buckets.

Assume a sensor produces one record per second.

Calculate:

```text
Records per minute = 60

Records per hour = 3,600

Records per day = 86,400
```

Now imagine 10,000 sensors.

Think about total data volume and partition distribution.

## Challenge 05 — Find the Bad Schema

Consider:

```sql
CREATE TABLE all_data (
    id UUID PRIMARY KEY,
    user_id UUID,
    post_id UUID,
    message_id UUID,
    order_id UUID,
    sensor_id UUID,
    payload TEXT
);
```

Questions:

1. Why might this table be poorly designed?
2. Which queries does it support?
3. What access patterns are missing?
4. Should different application entities be stored in separate tables?
5. How would you redesign it?

---

# 🎤 PART 23 — TECHNICAL INTERVIEW QUESTIONS

## Cassandra Fundamentals

1. What is Apache Cassandra?
2. Why is Cassandra called a wide-column database?
3. What is a peer-to-peer architecture?
4. What are the main features of Cassandra?
5. What are the limitations of Cassandra?
6. How does Cassandra differ from PostgreSQL?
7. How does Cassandra differ from MongoDB?
8. What is CQL?
9. What is a keyspace?
10. What is a replication strategy?

## Cassandra Data Model

11. What is a partition?
12. What is a primary key?
13. What is a partition key?
14. What is a clustering column?
15. What is a composite primary key?
16. What is a composite partition key?
17. What is a static column?
18. What is a collection?
19. What is a UDT?
20. What does FROZEN mean?

## Data Modelling

21. What is query-driven data modelling?
22. What is an access pattern?
23. Why does Cassandra encourage denormalisation?
24. What is a hot partition?
25. How can partition size become problematic?
26. Why does Cassandra not support general relational joins?
27. Why can multiple tables contain duplicated information?
28. How do you select a partition key?
29. Why should unbounded collections be avoided?
30. What is time bucketing?

## Practical Design Questions

31. Design a student management schema.
32. Design a messaging schema.
33. Design an e-commerce order schema.
34. Design an IoT sensor schema.
35. Design a social media activity schema.

### Interview Answer Framework

```text
CONCEPT
   |
   ▼
DEFINITION
   |
   ▼
TECHNICAL WORKING
   |
   ▼
EXAMPLE
   |
   ▼
ADVANTAGES
   |
   ▼
LIMITATIONS
   |
   ▼
ENGINEERING DECISION
```

---

# 📝 PART 24 — ASSESSMENT

## Assessment A — Conceptual

1. Explain Apache Cassandra.
2. Explain the wide-column model.
3. Explain keyspaces.
4. Explain primary keys.
5. Explain partition keys.
6. Explain clustering columns.
7. Explain composite primary keys.
8. Explain static columns.
9. Explain Cassandra collections.
10. Explain UDTs.

## Assessment B — CQL

Write queries to:

- Create a keyspace.
- Create a table.
- Insert records.
- Retrieve records.
- Create a table with clustering columns.
- Create a table with a composite partition key.
- Create a collection.
- Create a UDT.

## Assessment C — Data Modelling

Design a Cassandra schema for:

- University system.
- Messaging application.
- IoT system.
- E-commerce platform.

Every table must have a documented query requirement.

## Assessment D — Engineering Reasoning

Explain:

- Why Cassandra uses query-driven modelling.
- Why denormalisation is common.
- Why partition keys matter.
- Why clustering columns matter.
- Why hot partitions are dangerous.
- Why one table cannot efficiently support every possible query.

---

# 📖 PART 25 — GLOSSARY

| Term | Meaning |
|---|---|
| Apache Cassandra | Distributed wide-column NoSQL database |
| CQL | Cassandra Query Language |
| Keyspace | Namespace containing tables and replication configuration |
| Table | Logical structure containing rows and columns |
| Row | Record in a table |
| Column | Named data attribute |
| Primary Key | Key identifying a row |
| Partition Key | Key component determining partition identity |
| Clustering Column | Key component ordering rows within a partition |
| Composite Primary Key | Primary key involving multiple columns |
| Composite Partition Key | Partition key involving multiple columns |
| Static Column | Column value shared within a partition |
| Collection | List, set or map of values |
| UDT | User-Defined Type |
| Frozen | Immutable value representation for a collection or UDT |
| Denormalisation | Intentional data duplication or restructuring |
| Access Pattern | How an application reads or writes data |
| Hot Partition | Partition receiving disproportionate workload |
| Time Bucketing | Dividing time-based records into bounded time groups |
| Replication Factor | Number of replicas configured for a partition |
| SimpleStrategy | Basic replication strategy |
| NetworkTopologyStrategy | Data-centre-aware replication strategy |

---

# 📚 PART 26 — OFFICIAL LEARNING RESOURCES

Always prefer official documentation for commands and version-specific behaviour.

### Apache Cassandra

- Documentation: https://cassandra.apache.org/doc/
- Source Code: https://github.com/apache/cassandra
- CQL Reference: https://cassandra.apache.org/doc/latest/cassandra/developing/cql/index.html
- Data Modelling: https://cassandra.apache.org/doc/latest/cassandra/developing/data-modeling/index.html

### Development Tools

- Docker: https://docs.docker.com/
- Python: https://docs.python.org/3/
- FastAPI: https://fastapi.tiangolo.com/
- Git: https://git-scm.com/doc

### Recommended Reading

- Designing Data-Intensive Applications — Martin Kleppmann.
- Cassandra: The Definitive Guide — Jeff Carpenter and Eben Hewitt.

---

# 🏁 PART 27 — FINAL COMPLETION CHECKLIST

## Cassandra Fundamentals

- [ ] I understand Apache Cassandra.
- [ ] I understand why Cassandra was created.
- [ ] I understand its major characteristics.
- [ ] I can compare Cassandra with PostgreSQL.
- [ ] I can compare Cassandra with MySQL.
- [ ] I can compare Cassandra with MongoDB.
- [ ] I can compare Cassandra with Redis.

## Data Model

- [ ] I understand keyspaces.
- [ ] I understand tables.
- [ ] I understand rows and columns.
- [ ] I understand primary keys.
- [ ] I understand partition keys.
- [ ] I understand clustering columns.
- [ ] I understand composite primary keys.
- [ ] I understand composite partition keys.
- [ ] I understand static columns.
- [ ] I understand Cassandra data types.
- [ ] I understand collections.
- [ ] I understand UDTs.
- [ ] I understand frozen values.

## Data Modelling

- [ ] I understand query-driven modelling.
- [ ] I can identify access patterns.
- [ ] I can design tables for specific queries.
- [ ] I understand denormalisation.
- [ ] I understand partition design.
- [ ] I can identify potential hot partitions.
- [ ] I understand time bucketing.
- [ ] I understand why Cassandra does not use general relational joins.

## Practical

- [ ] Cassandra environment prepared.
- [ ] CQLSH explored.
- [ ] Keyspace created.
- [ ] Tables created.
- [ ] Records inserted.
- [ ] Queries executed.
- [ ] Partition key experiments completed.
- [ ] Clustering experiments completed.
- [ ] Collection experiments completed.
- [ ] Query-driven schema designed.

## Project

- [ ] Architecture documented.
- [ ] Keyspace designer implemented.
- [ ] Table designer implemented.
- [ ] Primary key visualiser implemented.
- [ ] Partition visualiser implemented.
- [ ] Query-driven design studio implemented.
- [ ] Tests written.
- [ ] Documentation completed.

---

# 🚀 FINAL MISSION

## LEVEL 01 — MODULE 02 COMPLETE LEARNING MATERIAL

You have now explored the foundations of Apache Cassandra's data model.

Let's remember the most important concepts:

```text
             APACHE CASSANDRA
                     |
                     ▼
                  KEYSPACE
                     |
                     ▼
                   TABLE
                     |
                     ▼
                 PRIMARY KEY
                     |
            ┌────────┴────────┐
            |                 |
            ▼                 ▼
       PARTITION KEY     CLUSTERING
                              |
                              ▼
                           COLUMNS
                     |
                     ▼
              QUERY-DRIVEN DESIGN
                     |
                     ▼
                DENORMALISATION
                     |
                     ▼
              EFFICIENT DATA MODEL
```

## 💗 One Important Lesson

A beginner asks:

"How do I create a Cassandra table?"

An intermediate developer asks:

"Which primary key should I use?"

A database engineer asks:

"What queries must this application support, how will data be distributed, and what happens when the workload grows?"

That third question is the mindset we are building. 🧠

Do not rush.

Understand the partition key.

Understand the clustering columns.

Understand why every table exists.

And most importantly, never create tables without understanding the queries they are supposed to support.

---

# 🏆 NEXT MISSION

## LEVEL 01 — MODULE 03

# Cassandra Architecture and Distributed Nodes

In the next module, we will explore:

1. Cassandra peer-to-peer architecture.
2. Nodes and clusters.
3. Data centres and racks.
4. Token ring.
5. Consistent hashing.
6. Virtual nodes.
7. Partition distribution.
8. Replication.
9. Coordinator nodes.
10. Gossip protocol.
11. Failure detection.
12. Node recovery fundamentals.

We will move from understanding Cassandra's data model to understanding how Cassandra actually distributes and manages that data across multiple machines.

**Module 02 status:** Learning material prepared.

**Completion status:** Pending practical execution, project implementation and assessment.

Keep learning. Keep experimenting. Keep questioning.

**We are not just learning Cassandra. We are learning how to engineer distributed databases.** 🧠💻🚀
