# 🐘 PostgreSQL L4 — Module 01
# Database Technology Comparison and Workload Analysis

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L4 — Evaluate  
**Module:** 01 of 03  
**Previous Level:** L3 — Engineer  
**Next Module:** Benchmark Engineering, Scalability and Performance Trade-offs

**Suggested file path:**

`SUBJECTS/04-database-management-systems/01-tier-a-deep-engineering/01-postgresql/04-evaluate/01-database-technology-comparison-and-workload-analysis.md`

---

# 🌟 1. Welcome to the Database Evaluation Laboratory

Imagine you're developing a massive learning platform. 🎓

Students can:

- Register accounts.
- Enrol in courses.
- Submit assignments.
- Attempt examinations.
- Watch educational videos.
- Search learning resources.
- Receive notifications.
- Interact with AI companions.
- Generate learning analytics.
- Access personalised recommendations.

Now imagine your application has 10 million users. 😳

Suddenly, different problems appear:

- Student registration needs reliable transactions.
- Notifications need extremely fast access.
- Analytics requires processing large datasets.
- Search requires finding relevant documents.
- AI recommendations require similarity search.
- Learning relationships may require graph traversal.

Would one database be equally efficient for all these tasks?

Not necessarily. 🧠

This is where database evaluation becomes important.

## 🎯 What you will learn

By the end of this module, you should be able to:

1. Explain what a database technology actually is.
2. Identify major database families.
3. Understand how different databases represent information.
4. Distinguish SQL and NoSQL systems.
5. Understand OLTP and OLAP workloads.
6. Identify workload characteristics.
7. Understand consistency and distributed-system trade-offs.
8. Compare PostgreSQL, MySQL, SQLite, MongoDB, Redis, Cassandra, Neo4j, Qdrant and ClickHouse.
9. Select candidate databases for different application scenarios.
10. Explain why a database is suitable or unsuitable for a particular workload.

**Our central principle:**

> Never select a database before understanding the problem it needs to solve. ❤️

---

# 🧠 2. First Understand: What Is a Database?

Let's start from absolute zero. 🌱

Suppose you have 100 students in a classroom.

You need to remember:

- Their names.
- Roll numbers.
- Marks.
- Departments.
- Attendance.
- Course registrations.

You could write everything in a notebook.

But what happens when the classroom contains 10 lakh students?

Your notebook becomes difficult to manage. 😭

You need a system that can:

- Store information.
- Find information.
- Modify information.
- Delete information.
- Protect information.
- Allow multiple people to access information.
- Recover information after failures.

That system is broadly what we call a database management system.

## 2.1 Database vs DBMS

These two terms are related but different.

| Term | Meaning |
|---|---|
| Data | Individual facts or information |
| Database | An organised collection of data |
| DBMS | Software that manages databases |
| Database server | A running database service |
| Database client | Software or application connecting to a database |
| Database engine | Core software responsible for database operations |

### Example

```text
       YOUR APPLICATION
              |
              v
       DATABASE DRIVER
              |
              v
       DATABASE SERVER
              |
              v
        DATABASE ENGINE
              |
              v
         STORED DATA
```

PostgreSQL, MySQL and MongoDB are examples of database management systems.

SQLite is a database engine commonly embedded directly into applications rather than operating as a separate database server.

## 2.2 Why Do Different Database Technologies Exist?

Because different applications have different requirements.

Consider these situations:

| Situation | Main requirement |
|---|---|
| Banking transaction | Correctness and durability |
| Gaming leaderboard | Fast ranking and updates |
| Social media feed | High-volume reads and writes |
| Analytics dashboard | Large-scale aggregation |
| AI semantic memory | Similarity search |
| Navigation network | Relationship traversal |
| Mobile application | Local embedded storage |

One storage design cannot be assumed to optimise every workload.

Think of databases like vehicles. 🚗

- A truck carries heavy cargo.
- A racing car optimises speed.
- A bus transports many passengers.
- A motorcycle is compact and flexible.

You wouldn't choose a truck for a Formula 1 race.

Similarly, you shouldn't select a database merely because it is popular.

---

# 🗺️ 3. The Database Technology Family Tree

Before comparing individual databases, we need to understand their families.

```text
                  DATABASE SYSTEMS
                         |
       +-----------------+------------------+
       |                 |                  |
       v                 v                  v
   RELATIONAL          NoSQL              SPECIALISED
       |                 |                  |
       |        +--------+---------+        |
       |        |        |         |        |
       v        v        v         v        v
    Tables   Document  Key-Value  Wide    Analytical
                              Column     Databases
       |        |        |         |        |
       v        v        v         v        v
 PostgreSQL MongoDB    Redis   Cassandra ClickHouse

                         |
              +----------+----------+
              |          |          |
              v          v          v
            Graph      Vector    Search
              |          |          |
              v          v          v
           Neo4j       Qdrant   Elasticsearch
```

This is a conceptual classification.

Real systems may support capabilities from multiple categories.

For example:

- PostgreSQL supports relational data, JSONB, full-text search and vector extensions.
- MongoDB supports document-oriented data and additional search capabilities.
- Redis provides multiple in-memory data structures.
- ClickHouse is a column-oriented analytical DBMS.

The family name tells us about the system's primary design philosophy, not every capability it possesses.

---

# 🏛️ 4. Relational Databases — Information in Tables

Let's begin with the family you already know: relational databases.

Examples:

- PostgreSQL.
- MySQL.
- SQLite.
- Oracle Database.
- Microsoft SQL Server.

## 4.1 What Is a Relational Database?

A relational database organises data into relations, commonly represented as tables.

Consider a university database.

### STUDENTS

| student_id | name | department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | ECE |
| 103 | Priya | CSE |

### COURSES

| course_id | course_name |
|---:|---|
| 1 | Database Systems |
| 2 | Computer Networks |
| 3 | Operating Systems |

### ENROLLMENTS

| student_id | course_id |
|---:|---:|
| 101 | 1 |
| 101 | 2 |
| 102 | 1 |
| 103 | 3 |

Notice something important.

Student information is stored separately from course information.

The ENROLLMENTS table connects them.

This is the fundamental idea behind relational modelling.

## 4.2 Primary Keys and Foreign Keys

A primary key uniquely identifies a row.

A foreign key establishes a relationship with a referenced key.

```text
STUDENTS
+------------+
| student_id | <---------+
+------------+           |
                         |
                         |
                  ENROLLMENTS
                  +------------+
                  | student_id |
                  | course_id  |
                  +------------+
                         |
                         |
                         v
                      COURSES
```

This structure helps maintain referential integrity.

For example, an enrollment should not reference a student who does not exist, assuming the appropriate foreign-key constraint is enforced.

## 4.3 Why Are Relational Databases Powerful?

They provide:

- Structured data modelling.
- Relationships between entities.
- Constraints.
- Transactions.
- SQL.
- Joins.
- Aggregations.
- Strong integrity mechanisms.
- Mature indexing and query optimisation.

Consider a student registration transaction.

```sql
BEGIN;

INSERT INTO students (
    student_id,
    name,
    department
)
VALUES (
    104,
    'Aman',
    'CSE'
);

INSERT INTO enrollments (
    student_id,
    course_id
)
VALUES (
    104,
    1
);

COMMIT;
```

Both operations belong to one transaction.

If an error occurs and the transaction is rolled back, neither insertion is committed.

This is extremely useful when multiple changes must succeed or fail together.

## 4.4 Relational Database Limitations

Relational databases are not automatically optimal for every workload.

Potential challenges include:

- Complex joins over poorly indexed large datasets.
- Expensive cross-machine coordination in distributed deployments.
- Storage and indexing overhead.
- Operational complexity at large scale.
- Data-model friction when the workload is naturally document-oriented.

These are workload-dependent challenges, not universal weaknesses.

## 🧪 Mini Lab: Relational Thinking

Suppose you are building an online shopping application.

You have:

- Customers.
- Products.
- Orders.
- Order items.
- Payments.

Design the following relationships:

```text
CUSTOMER
   |
   | places
   v
 ORDER
   |
   | contains
   v
 ORDER_ITEM
   |
   | references
   v
 PRODUCT

ORDER
   |
   | receives
   v
 PAYMENT
```

**Challenge:** Why should an order item reference a product rather than copying every product attribute into the customer table?

Think about consistency, duplication and data integrity.

---

# 📄 5. Document Databases — Information as Documents

Now imagine storing a student's complete profile.

A relational design may use several connected tables.

A document database can represent related information as a nested document.

MongoDB is a well-known example.

## 5.1 What Is a Document Database?

A document database stores information as documents, commonly using BSON or JSON-like structures.

Example:

```json
{
  "student_id": 101,
  "name": "Aman",
  "department": "CSE",
  "skills": [
    "C",
    "Python",
    "PostgreSQL"
  ],
  "profile": {
    "year": 2,
    "semester": 3
  }
}
```

Instead of splitting every piece of information into separate tables, related data can be embedded inside one document.

## 5.2 Visualise the Difference

### Relational model

```text
STUDENT
   |
   +------ STUDENT_SKILLS
   |
   +------ STUDENT_PROFILE
   |
   +------ STUDENT_COURSES
```

### Document model

```text
             STUDENT DOCUMENT
                    |
          +---------+---------+
          |         |         |
          v         v         v
        PROFILE   SKILLS    COURSES
          |         |         |
          +---------+---------+
                    |
              ONE DOCUMENT
```

The second model can be convenient when an application frequently retrieves the complete profile together.

## 5.3 Embedding vs Referencing

Two important document-modelling strategies are:

### Embedding

Store related data inside the parent document.

```json
{
  "student_id": 101,
  "name": "Aman",
  "address": {
    "city": "Kanpur",
    "state": "Uttar Pradesh"
  }
}
```

Useful when:

- Related information is frequently retrieved together.
- The embedded data has a suitable lifecycle.
- The document size remains manageable.
- Duplication and update requirements are acceptable.

### Referencing

Store related records separately and reference them.

```json
{
  "student_id": 101,
  "name": "Aman",
  "course_ids": [1, 2, 3]
}
```

Useful when:

- Related data is shared.
- Data grows independently.
- Embedding would create excessive duplication.
- Separate updates are required.

## 5.4 Advantages

- Natural representation of nested data.
- Flexible document structures.
- Convenient access to related embedded information.
- Useful for certain content and profile workloads.
- Horizontal distribution capabilities in suitable systems.

## 5.5 Limitations and Trade-offs

- Cross-document relationships can require additional queries or joins.
- Duplication can create update anomalies.
- Flexible schema does not remove the need for data validation.
- Document growth can create performance and size concerns.
- Transaction and consistency behaviour must be evaluated for the specific system and deployment.

### Important Engineering Insight

A flexible schema is not the same as having no schema.

Your application still needs rules about what valid data looks like.

---

# ⚡ 6. Key-Value Databases — The Fast Lookup Counter

Imagine a library where every book has a unique identification number.

The librarian doesn't need to search every shelf manually.

They look up the identification number and retrieve the book.

A key-value database follows a similar idea.

Redis is a major example.

## 6.1 What Is a Key-Value Database?

A key-value system stores information associated with a key.

```text
KEY                 VALUE
-----------------------------------
user:101            Aman
session:abc123      session-data
counter:visits      2500
cache:course:1      course-data
```

Conceptually:

```text
             KEY
              |
              v
        LOOKUP MECHANISM
              |
              v
            VALUE
```

The key identifies the associated value.

## 6.2 Redis Example

Redis commands:

```redis
SET user:101 "Aman"
GET user:101
```

Output:

```text
"Aman"
```

Store a session:

```redis
SET session:abc123 "active" EX 3600
```

The key expires after 3,600 seconds.

## 6.3 Why Is Redis Useful?

Redis supports several data structures:

- Strings.
- Lists.
- Sets.
- Sorted sets.
- Hashes.
- Streams.
- Bitmaps.
- HyperLogLogs.

This makes it useful for:

- Caching.
- Sessions.
- Rate limiting.
- Leaderboards.
- Counters.
- Queues and streams.
- Temporary application state.

## 6.4 Redis Is Not Merely a Cache

Redis is frequently used as a cache, but its capabilities extend beyond caching.

It supports persistence and replication options, although the exact durability and recovery guarantees depend on configuration and deployment.

You must evaluate whether the selected persistence mode satisfies the application's requirements.

## 6.5 Important Limitations

- In-memory data has memory-cost implications.
- Large values can create memory pressure.
- Cache invalidation is difficult.
- Replication and failover require careful design.
- Redis should not automatically replace a relational transactional database.

### 🧪 Mini Lab

Design a Redis key structure for:

1. Student sessions.
2. Course popularity counters.
3. A leaderboard.
4. API rate limits.
5. Recently accessed learning resources.

Think about how keys expire, how data is updated and whether information must survive a restart.

---

# 🏢 7. Wide-Column Databases — Data Distributed Across Many Nodes

Now imagine a social media application receiving millions of activity events.

You need a storage system designed for distributed data across many machines.

Apache Cassandra is an example of a wide-column database.

ScyllaDB and Apache HBase are other technologies in this general family, though their architectures and semantics differ.

## 7.1 What Is a Wide-Column Database?

A wide-column database organises data using concepts such as:

- Keyspaces or namespaces.
- Tables.
- Partition keys.
- Clustering columns.
- Columns.

Do not confuse this model with a traditional relational database table that simply has many columns.

In Cassandra, partitioning and data distribution are fundamental parts of the data model.

## 7.2 Cassandra Conceptual Structure

```text
              KEYSPACE
                  |
                  v
                TABLE
                  |
                  v
             PARTITION KEY
                  |
                  v
             DATA PARTITION
                  |
                  v
            CLUSTERING ROWS
                  |
                  v
                COLUMNS
```

## 7.3 Example

Suppose you need to store student activity by student and date.

A conceptual Cassandra table might be:

```sql
CREATE TABLE student_activity (
    student_id UUID,
    activity_date DATE,
    activity_time TIMESTAMP,
    activity_type TEXT,
    description TEXT,
    PRIMARY KEY (
        (student_id, activity_date),
        activity_time
    )
) WITH CLUSTERING ORDER BY (
    activity_time DESC
);
```

The partition key is:

```text
(student_id, activity_date)
```

The clustering column is:

```text
activity_time
```

This design organises records so that a student's activity for a given date can be retrieved efficiently.

The exact design should account for partition size, access patterns and retention.

## 7.4 Why Cassandra?

Cassandra is designed for distributed, highly available data workloads.

Its important characteristics include:

- Distributed architecture.
- Partition-based data distribution.
- Replication.
- Tunable consistency.
- Query-driven data modelling.
- High write-throughput potential.
- Multi-node operation.

## 7.5 Important Trade-offs

- Data modelling is strongly access-pattern-driven.
- Joins are not the normal modelling strategy.
- Denormalisation is common.
- Partition-key selection is critical.
- Hot partitions can become bottlenecks.
- Consistency configuration influences behaviour.
- Operational complexity increases with distributed deployment.

### Engineering Insight

In a relational database, you often begin by modelling entities and relationships.

In Cassandra, you frequently begin by asking:

"What queries must this application execute?"

Then you design tables around those access patterns.

That is a major difference in modelling philosophy.

---

# 🕸️ 8. Graph Databases — Information as Relationships

Imagine a social network.

A person can:

- Follow another person.
- Be friends with another person.
- Work with another person.
- Learn from another person.
- Share interests with another person.

The relationships themselves become extremely important.

A graph database is designed to represent and explore such connected information.

Neo4j is a popular example.

## 8.1 What Is a Graph?

A graph contains:

- Nodes.
- Edges.
- Properties.

### Nodes

Represent entities.

Examples:

- Student.
- Course.
- Teacher.
- Skill.

### Edges

Represent relationships.

Examples:

- ENROLLED_IN.
- TEACHES.
- KNOWS.
- LEARNED.
- RELATED_TO.

### Properties

Represent attributes attached to nodes or relationships.

## 8.2 Visualisation

```text
             [AMAN]
                |
                | LEARNED
                v
             [PYTHON]
                |
                | RELATED_TO
                v
          [PROGRAMMING]
                |
                | REQUIRES
                v
          [DATA STRUCTURES]
                |
                | USED_IN
                v
            [PROJECTS]
```

This structure naturally represents connected knowledge.

## 8.3 Neo4j Example

Cypher query:

```cypher
CREATE
    (s:Student {name: 'Aman'}),
    (c:Course {name: 'Database Systems'}),
    (s)-[:ENROLLED_IN]->(c);
```

Find courses in which Aman is enrolled:

```cypher
MATCH
    (s:Student {name: 'Aman'})
    -[:ENROLLED_IN]->
    (c:Course)
RETURN c.name;
```

## 8.4 Where Are Graph Databases Useful?

- Social networks.
- Fraud relationship analysis.
- Recommendation systems.
- Knowledge graphs.
- Network topology.
- Dependency analysis.
- Connected-data exploration.

## 8.5 Limitations

- Graph traversal performance depends on data shape and query patterns.
- Some analytical workloads are better suited to columnar systems.
- Simple transactional workloads may not justify introducing a separate graph database.
- Operational and integration complexity must be considered.

### 🧪 Mini Lab

Design a knowledge graph for DHritii Academy.

Entities:

- Student.
- Course.
- Chapter.
- Concept.
- Skill.
- Project.

Relationships:

- ENROLLED_IN.
- CONTAINS.
- TEACHES.
- REQUIRES.
- PRACTISES.
- COMPLETED.

Challenge: How could the graph help identify which concepts a student should learn before attempting a particular project?

---

# 🧬 9. Vector Databases — Finding Similarity Instead of Exact Matches

This section is especially important for modern AI systems. 🤖

Traditional databases are excellent at answering questions such as:

```sql
SELECT *
FROM courses
WHERE course_name = 'Database Systems';
```

But AI applications often need to answer a different kind of question:

"Find learning resources that are semantically similar to this sentence."

Suppose a student searches:

> How do I understand relationships between database tables?

The application might also want to retrieve content titled:

- Relational database modelling.
- Primary and foreign keys.
- Database normalisation.
- Entity relationships.

The wording differs, but the meaning is related.

This is where vector embeddings become useful.

## 9.1 What Is an Embedding?

An embedding is a numerical representation of information produced by an embedding model.

For example:

```text
"Database relationships"
          |
          v
    EMBEDDING MODEL
          |
          v
[0.12, -0.48, 0.91, 0.33, ...]
```

The output is a vector.

A vector is an ordered collection of numerical values.

The actual dimensions depend on the embedding model.

## 9.2 What Is Vector Similarity?

Suppose two sentences are converted into vectors.

A similarity algorithm measures how closely their vectors relate under a selected distance or similarity function.

Common methods include:

- Cosine similarity.
- Euclidean distance.
- Dot product.

### Conceptual visualisation

```text
               VECTOR SPACE

                    B
                   /
                  /
             A---+
                  \
                   \
                    C

A and B: more similar
A and C: less similar
```

This is only a conceptual two-dimensional illustration; real embeddings usually have many dimensions.

## 9.3 Vector Database Architecture

```text
         TEXT OR IMAGE
                |
                v
        EMBEDDING MODEL
                |
                v
          VECTOR ARRAY
                |
                v
         VECTOR DATABASE
                |
                v
      SIMILARITY SEARCH INDEX
                |
                v
        NEAREST RESULTS
```

Qdrant and Milvus are specialised vector database technologies.

PostgreSQL can also support vector search through the pgvector extension.

## 9.4 Example: Qdrant Conceptual Record

```json
{
  "id": 101,
  "vector": [0.12, -0.48, 0.91, 0.33],
  "payload": {
    "topic": "Database Relationships",
    "course": "DBMS"
  }
}
```

The vector is used for similarity search.

The payload contains associated metadata.

## 9.5 Important Trade-offs

- Embedding quality depends on the embedding model.
- Vector dimensions affect storage and computation.
- Approximate nearest-neighbour search can trade exactness for speed.
- Index configuration affects recall, latency and resource usage.
- Metadata filtering affects retrieval behaviour.
- Embedding generation introduces additional computation and cost.
- Vector search does not replace relational constraints or transactional data modelling.

### Important Engineering Insight

A vector database doesn't understand meaning in the human sense.

It searches numerical representations that an embedding model has produced.

The quality of retrieval depends on the entire pipeline:

```text
CONTENT
   |
   v
CHUNKING
   |
   v
EMBEDDING MODEL
   |
   v
VECTOR STORAGE
   |
   v
SIMILARITY SEARCH
   |
   v
RERANKING
   |
   v
RETRIEVED CONTEXT
```

This will become highly relevant when we evaluate DHritii's semantic-memory architecture.

---

# 📊 10. Columnar Analytical Databases — Designed for Large-Scale Analysis

Imagine a university has 10 million examination records.

You want to calculate:

- Average marks.
- Department-wise performance.
- Semester-wise pass percentages.
- Course popularity.
- Year-over-year trends.

You might need to scan only a few columns from millions of records.

This is where column-oriented analytical databases become useful.

ClickHouse is a major example.

## 10.1 Row-Oriented Storage

A simplified row-oriented representation:

```text
ROW 1: [101, Aman, CSE, 85]
ROW 2: [102, Rahul, ECE, 76]
ROW 3: [103, Priya, CSE, 92]
```

The values belonging to one record are stored together conceptually.

This can be useful for transactional operations that frequently access complete rows.

PostgreSQL and MySQL are examples of row-oriented relational database systems.

## 10.2 Column-Oriented Storage

A simplified column-oriented representation:

```text
STUDENT_ID:
101, 102, 103

NAME:
Aman, Rahul, Priya

DEPARTMENT:
CSE, ECE, CSE

MARKS:
85, 76, 92
```

Values from the same column are stored together conceptually.

This can be advantageous for analytical queries that scan selected columns across many rows.

## 10.3 Why Is This Useful?

Consider:

```sql
SELECT AVG(marks)
FROM examination_results;
```

The query only needs the marks column.

A columnar system can be particularly efficient for such analytical patterns because it is designed to process column-oriented data.

Actual performance depends on compression, execution engine, indexes, data distribution, query design and hardware.

## 10.4 ClickHouse Example

A simplified table:

```sql
CREATE TABLE examination_results
(
    student_id UInt64,
    department LowCardinality(String),
    marks UInt8
)
ENGINE = MergeTree
ORDER BY (department, student_id);
```

Analytical query:

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM examination_results
GROUP BY department;
```

## 10.5 Limitations and Trade-offs

- Not every transactional workload fits a columnar architecture.
- Updates and mutations have different performance characteristics from traditional row-oriented OLTP systems.
- Data ordering and partitioning matter.
- Query patterns should be understood before designing the storage layout.
- The correct consistency and ingestion guarantees depend on the system and configuration.

---

# 🔎 11. Search Engines vs Database Systems

A search engine is designed to retrieve relevant information using search-oriented data structures and ranking mechanisms.

Elasticsearch is a prominent example.

Imagine searching a university resource library.

You enter:

"learn database transactions"

A search system may retrieve documents based on:

- Token matching.
- Relevance scoring.
- Text analysis.
- Inverted indexes.
- Filters.
- Ranking.

## 11.1 What Is an Inverted Index?

Suppose we have three documents:

```text
D1: Learn PostgreSQL
D2: Learn Database Systems
D3: Learn Computer Networks
```

A simplified inverted index:

```text
TERM             DOCUMENTS
--------------------------------
Learn            D1, D2, D3
PostgreSQL       D1
Database         D2
Systems          D2
Computer         D3
Networks         D3
```

Instead of scanning every document for every word, the index maps terms to documents containing them.

## 11.2 Search Engine vs Relational Database

| Dimension | Relational database | Search engine |
|---|---|---|
| Primary purpose | General data management | Search and retrieval |
| Data integrity | Rich constraints | Different indexing and validation model |
| Querying | SQL and relational operations | Search DSL and filters |
| Text relevance | Available, system-dependent | Central design focus |
| Transactions | Mature relational transaction model | Different guarantees and scope |
| Typical role | Source of truth | Search-oriented retrieval |

Search systems may also support aggregations, structured filtering and vector search.

The important question is whether the application needs search-specific capabilities enough to justify a separate system.

---

# 🧠 12. SQL vs NoSQL — Understanding the Actual Difference

This is a common interview and examination topic.

But we will understand it properly rather than memorising a comparison table. 😄

## 12.1 What Is SQL?

SQL stands for Structured Query Language.

It is commonly used to define, retrieve and manipulate data in relational databases.

Example:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

## 12.2 What Is NoSQL?

NoSQL is a broad term used for database systems that do not follow the traditional relational model as their primary data model.

It commonly includes:

- Document databases.
- Key-value databases.
- Wide-column databases.
- Graph databases.

NoSQL does not mean that these databases cannot query data.

Many have powerful query languages and structured query interfaces.

Some also support SQL-like languages.

## 12.3 SQL vs NoSQL Comparison

| Dimension | Relational SQL systems | Common NoSQL systems |
|---|---|---|
| Primary data model | Relational tables | Varies by family |
| Schema | Usually explicitly structured | Often more flexible or model-specific |
| Relationships | Joins and constraints | References, embedding or graph relationships |
| Transactions | Mature transaction support | Varies by technology |
| Scaling | Vertical and horizontal approaches | Varies; many emphasise distributed scaling |
| Query model | SQL | Technology-specific APIs/languages |
| Typical use | Transactional and relational data | Workload-specific data models |

### Important correction

SQL versus NoSQL is not a simple comparison of:

- Slow versus fast.
- Old versus new.
- Vertical versus horizontal scaling.
- Strict versus no consistency.

Those statements are misleading.

Different systems have different architectures and guarantees.

PostgreSQL, for example, supports horizontal read scaling through replication and can be distributed through additional architectures and technologies.

Some NoSQL systems support strong consistency and transactions.

Always inspect the specific system.

---

# ⚙️ 13. Understanding Workloads — The Most Important Evaluation Skill

Now we reach the heart of this module. ❤️

A database workload describes the operations and access patterns an application produces.

Imagine two applications.

### Application A — Banking System

- Transfers money.
- Updates account balances.
- Maintains transaction history.
- Enforces consistency.
- Requires reliable transaction processing.

### Application B — Analytics Platform

- Reads millions of records.
- Calculates averages.
- Groups data.
- Produces reports.
- Performs large aggregations.

Both applications use databases.

But their workloads are very different.

Therefore, their database requirements may also differ.

---

# 💳 14. OLTP — Online Transaction Processing

OLTP systems process individual business transactions.

Examples:

- Banking transactions.
- E-commerce orders.
- Student registrations.
- Ticket bookings.
- Payment processing.
- Account updates.

## 14.1 Example

A student registers for a course.

```text
STUDENT
   |
   v
REQUEST REGISTRATION
   |
   v
CHECK COURSE CAPACITY
   |
   v
VALIDATE STUDENT
   |
   v
INSERT ENROLLMENT
   |
   v
COMMIT TRANSACTION
```

This operation may involve several related database changes.

## 14.2 OLTP Characteristics

| Characteristic | Typical behaviour |
|---|---|
| Operations | Frequent small transactions |
| Reads | Often individual record lookups |
| Writes | Frequent inserts and updates |
| Concurrency | Many simultaneous users |
| Latency | Often important |
| Integrity | Frequently critical |
| Data access | Usually selective |
| Transaction size | Often relatively small |

These are common patterns, not mandatory rules for every OLTP system.

## 14.3 Why PostgreSQL Fits Many OLTP Workloads

PostgreSQL provides:

- ACID transactions.
- MVCC.
- Constraints.
- Indexes.
- SQL.
- Lock management.
- Concurrency control.
- WAL-based crash recovery.

Consider an inventory update:

```sql
UPDATE products
SET stock = stock - 1
WHERE product_id = 101
  AND stock > 0
RETURNING stock;
```

The operation checks and updates stock in one statement.

This helps prevent a common read-modify-write race condition.

However, a complete order workflow may still require careful transaction design and idempotency.

## 14.4 OLTP Evaluation Questions

When evaluating a database for OLTP, ask:

1. Does it support the required transaction boundaries?
2. What isolation levels are available?
3. How does it handle concurrent writes?
4. What happens when a server crashes?
5. How are constraints enforced?
6. How does it handle indexes and point lookups?
7. What are its durability guarantees?
8. How does it behave under high concurrency?

---

# 📈 15. OLAP — Online Analytical Processing

OLAP systems analyse large amounts of data.

Examples:

- Sales reports.
- Financial analytics.
- Student performance analysis.
- Business intelligence.
- Historical trend analysis.
- Data warehouse queries.

## 15.1 Example

A university wants to calculate average marks by department.

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM examination_results
GROUP BY department;
```

The query may examine a large number of rows.

Its purpose is not to update one student's record.

Its purpose is to analyse many records.

## 15.2 OLAP Characteristics

| Characteristic | Typical behaviour |
|---|---|
| Operations | Large analytical queries |
| Reads | Heavy |
| Writes | Often bulk ingestion or batch-oriented |
| Data volume | Frequently large |
| Aggregation | Common |
| Query duration | Can be longer |
| Access pattern | Scans and aggregations |
| Users | Analysts, reporting systems and BI tools |

## 15.3 Why Columnar Databases Can Help

Consider a table containing:

- Student ID.
- Name.
- Department.
- Semester.
- Course.
- Marks.
- Attendance.
- Registration date.
- Graduation date.

If a query only needs department and marks, processing every unrelated column may be wasteful.

Columnar systems are designed to exploit this kind of analytical access pattern.

ClickHouse is an example.

## 15.4 OLTP vs OLAP

| Dimension | OLTP | OLAP |
|---|---|---|
| Main purpose | Process transactions | Analyse data |
| Query pattern | Small, selective operations | Large scans and aggregations |
| Writes | Frequent transactional writes | Often bulk or batch ingestion |
| Data | Current operational records | Often historical and integrated |
| Users | Application users | Analysts and reporting users |
| Example | Place an order | Analyse yearly sales |

### Visualisation

```text
             DATABASE WORKLOAD
                     |
            +--------+--------+
            |                 |
            v                 v
           OLTP              OLAP
            |                 |
            v                 v
      TRANSACTIONS         ANALYTICS
            |                 |
            v                 v
      UPDATE ONE ORDER    ANALYSE MILLIONS
            |                 |
            v                 v
       LOW-LATENCY       LARGE AGGREGATIONS
       OPERATIONS
```

## 15.5 Can PostgreSQL Handle OLAP?

Yes.

PostgreSQL supports analytical queries, grouping, window functions, indexes, partitioning and parallel query execution.

But a specialised analytical system may be more suitable for particular large-scale analytical workloads.

That must be demonstrated through representative tests.

---

# ⏱️ 16. Time-Series Workloads

Time-series data is information associated with time.

Examples:

- CPU usage every second.
- Application response times.
- Temperature readings.
- Stock prices.
- Sensor measurements.
- User activity events.

## 16.1 Example

```text
TIME                  CPU_USAGE
--------------------------------
10:00:00              35%
10:00:01              38%
10:00:02              42%
10:00:03              39%
10:00:04              45%
```

The important characteristics include:

- Time ordering.
- Continuous ingestion.
- Historical queries.
- Time-based aggregation.
- Retention policies.
- Compression.
- Downsampling.

## 16.2 Why Is Time-Series Storage Special?

Imagine storing 100 million sensor measurements.

You may frequently ask:

- What was the average temperature yesterday?
- Which server had the highest CPU usage?
- How did latency change over the last hour?
- What was the maximum memory usage this month?

Time-oriented partitioning and specialised compression can help such workloads.

## 16.3 Candidate Technologies

- PostgreSQL.
- TimescaleDB.
- ClickHouse.
- InfluxDB.
- VictoriaMetrics.

Each has different capabilities and design trade-offs.

PostgreSQL can handle many time-series workloads without a separate specialised database.

A specialised system becomes worth evaluating when the workload justifies its additional complexity.

---

# 🔍 17. Search Workloads

Search workloads retrieve relevant information from a large collection of documents or records.

Example:

A student searches:

"database isolation levels explained"

The application wants to retrieve useful learning resources.

Important characteristics:

- Text indexing.
- Tokenisation.
- Ranking.
- Relevance.
- Fuzzy matching.
- Filtering.
- Faceted search.
- Highlighting.
- Language processing.

Candidate technologies:

- PostgreSQL full-text search.
- Elasticsearch.
- OpenSearch.

The right choice depends on search complexity, data volume, ranking requirements, operational constraints and application architecture.

---

# 🧊 18. Caching Workloads

A cache stores data that is expected to be accessed repeatedly.

Imagine your application receives 100,000 requests for the same course information.

Fetching the information from the primary database every time may be unnecessary.

A cache can reduce repeated work.

```text
              USER REQUEST
                    |
                    v
               CHECK CACHE
                    |
           +--------+--------+
           |                 |
         FOUND             NOT FOUND
           |                 |
           v                 v
       RETURN DATA       QUERY DATABASE
                             |
                             v
                        STORE IN CACHE
                             |
                             v
                         RETURN DATA
```

## 18.1 Cache Characteristics

- Frequently accessed data.
- Fast lookup.
- Repeated reads.
- Expiration.
- Invalidation.
- Memory constraints.
- Stale-data risks.

Redis is frequently used for this purpose.

## 18.2 Cache Invalidation Problem

Suppose your course price changes from ₹500 to ₹600.

But Redis still contains the old value.

Your application may show ₹500 even though the database contains ₹600.

This is a cache consistency problem.

We will investigate:

- Time-to-live.
- Cache-aside.
- Write-through.
- Write-behind.
- Invalidation.
- Versioning.
- Stale data.
- Cache stampedes.

A cache is not automatically correct merely because it is fast.

---

# 🕸️ 19. Graph Workloads

Graph workloads focus on relationships and paths.

Examples:

- Friend recommendations.
- Fraud networks.
- Dependency graphs.
- Knowledge graphs.
- Recommendation systems.

Suppose a student has learned Python and wants to discover the next relevant concept.

```text
[Python]
    |
    v
[Programming]
    |
    v
[Data Structures]
    |
    v
[Algorithms]
    |
    v
[Problem Solving]
```

A graph query can traverse relationships to discover connected concepts.

A relational database can also model graphs through relationship tables and recursive queries.

A graph database becomes attractive when relationship traversal is central and sufficiently complex to justify it.

---

# 🤖 20. Vector Retrieval Workloads

Vector retrieval is useful when the application needs similarity-based search.

Examples:

- Semantic document retrieval.
- AI memory.
- Recommendation systems.
- Image similarity.
- Question answering.
- Retrieval-Augmented Generation.

A vector search system may use:

- Embeddings.
- Distance metrics.
- ANN indexes.
- Metadata filtering.
- Hybrid retrieval.
- Reranking.

### Example DHritii workflow

```text
        USER QUESTION
              |
              v
       EMBEDDING MODEL
              |
              v
       QUERY VECTOR
              |
              v
       VECTOR SEARCH
              |
              v
       CANDIDATE RESULTS
              |
              v
          RERANKING
              |
              v
       RELEVANT CONTEXT
              |
              v
          AI RESPONSE
```

Candidate technologies include pgvector, Qdrant and Milvus.

We will evaluate whether a specialised vector database is necessary or whether PostgreSQL with pgvector is sufficient.

---

# 🧮 21. How to Analyse an Unknown Workload

Now let's develop an actual engineering method.

Suppose someone gives you a new application.

You cannot immediately say:

"Use PostgreSQL."

First, investigate the workload.

## 21.1 Workload Analysis Checklist

### A. Data Characteristics

Ask:

- What kind of data is stored?
- Is it structured?
- Is it semi-structured?
- Is it unstructured?
- Are relationships important?
- Does the schema change frequently?
- How large can records become?

### B. Access Patterns

Ask:

- Is the application read-heavy?
- Is it write-heavy?
- Does it perform frequent updates?
- Does it need joins?
- Does it perform large aggregations?
- Does it require full-text search?
- Does it need vector similarity?

### C. Performance Requirements

Ask:

- What is the acceptable latency?
- How many requests occur per second?
- How many concurrent users are expected?
- Are there sudden traffic spikes?
- What are the p95 and p99 latency objectives?

### D. Consistency Requirements

Ask:

- Must every committed write be immediately visible?
- Can replicas be slightly behind?
- Can temporary stale data be tolerated?
- Must multiple operations be atomic?
- What happens if a node becomes unavailable?

### E. Operational Requirements

Ask:

- Who will manage the database?
- How will backups work?
- How will recovery be tested?
- How will the system be monitored?
- How difficult are upgrades?
- What infrastructure budget exists?

---

# 📐 22. Quantifying a Workload

Professional evaluation should convert vague requirements into measurable quantities.

Let's use an illustrative learning platform.

Assume:

- 100,000 daily active users.
- 10 million stored learning events.
- 70% reads.
- 30% writes.
- Peak traffic of 2,000 requests per second.
- Transactional registration.
- Analytical reporting.
- Semantic content retrieval.

These are hypothetical planning values, not measured facts.

## 22.1 Read/Write Ratio

Suppose 70% of database operations are reads and 30% are writes.

```text
TOTAL OPERATIONS = 100%

READS  = 70%
WRITES = 30%
```

The read/write ratio is:

```text
70 : 30

Simplified:

7 : 3
```

This gives an initial understanding of the workload.

But it does not tell us whether the system is easy to operate or which database is best.

A single complex analytical query may cost more than thousands of simple key lookups.

Therefore, operation count alone is insufficient.

## 22.2 Request Rate

If the system receives 2,000 requests per second:

```text
REQUEST RATE = 2,000 requests/second
```

But be careful.

Application requests and database operations are not necessarily equal.

One HTTP request may execute several SQL queries.

Another request may execute no database query because the data comes from a cache.

## 22.3 Data Growth

Suppose the application creates 100,000 events per day.

Annual event count:

```text
100,000 × 365

= 36,500,000 events/year
```

That is approximately 36.5 million events per year.

Storage requirements also depend on:

- Average row size.
- Index overhead.
- Replication.
- Compression.
- Retention.
- Backups.
- WAL.
- Metadata.

Do not estimate storage using row count alone.

---

# ⚖️ 23. Understanding Consistency

Consistency is one of the most important concepts in database engineering.

But the word has multiple meanings.

In relational database discussions, consistency often refers to maintaining declared integrity rules and valid state.

In distributed systems, consistency can refer to the visibility and ordering of operations across replicas.

We must distinguish these meanings.

## 23.1 Database Integrity

Suppose a student ID must be unique.

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL
);
```

The primary key prevents duplicate student IDs.

This is an integrity guarantee.

## 23.2 Strong Consistency in Distributed Systems

Imagine a database has two replicas.

```text
             CLIENT
                |
                v
             PRIMARY
                |
          +-----+-----+
          |           |
          v           v
       REPLICA A   REPLICA B
```

A client writes a new value.

If a subsequent read is served by a replica that has not yet received the update, the client may observe stale information.

Different systems offer different consistency models and replication guarantees.

We must understand those guarantees before selecting a technology.

## 23.3 Eventual Consistency

Eventual consistency means that if no new updates occur and communication continues successfully, replicas are expected to converge.

It does not mean that every read is immediately consistent.

It also does not automatically mean that data loss is acceptable.

The exact guarantees depend on the system.

## 23.4 Read-Your-Writes

Suppose you update your profile picture.

You immediately open your profile again.

You expect to see your new picture.

This expectation is called read-your-writes consistency.

Some distributed application architectures need to enforce this behaviour through routing, session consistency or replication guarantees.

## 23.5 Monotonic Reads

Suppose you read a value and later read again.

Monotonic reads means that you should not move backward to an older observed version.

This matters when reading from distributed replicas.

---

# 🌐 24. CAP Theorem — A Proper Engineering Explanation

CAP is frequently explained incorrectly.

Let's understand it carefully.

CAP describes a trade-off that becomes important when a distributed system experiences a network partition.

The three concepts are:

- Consistency.
- Availability.
- Partition tolerance.

## 24.1 Consistency

In the CAP context, consistency is commonly discussed in terms of linearizability: operations appear to occur atomically in a single order consistent with real-time ordering.

This is more specific than the general idea of database integrity.

## 24.2 Availability

Availability means that every request received by a non-failing node receives a response, though the response need not contain the most recent value under the CAP formulation.

## 24.3 Partition Tolerance

A network partition occurs when parts of a distributed system cannot communicate reliably.

```text
          DISTRIBUTED SYSTEM

             NODE A
                |
                |
          NETWORK LINK
                X
          NETWORK PARTITION
                X
                |
                |
             NODE B
```

The two sides may temporarily lose communication.

## 24.4 CP and AP Behaviour

During a partition, a system designed to preserve the relevant consistency guarantee may reject or delay some operations.

A system designed to remain available may accept operations that can later require reconciliation or expose weaker consistency.

Conceptually:

| Design emphasis during partition | Behaviour |
|---|---|
| CP | Preserve consistency; some requests may be rejected or delayed |
| AP | Continue responding; some responses may be stale or conflicting |

### Important clarification

CAP does not say that a distributed database permanently chooses only two properties in all circumstances.

The trade-off is about behaviour during network partitions.

A distributed system should be evaluated using its actual consistency guarantees, failure behaviour and configuration.

## 24.5 Why CAP Matters

Suppose you're building a payment system.

You may prefer to reject an operation rather than risk accepting conflicting updates.

Now suppose you're building a social-media-like activity feed.

You may tolerate a short delay before all replicas show the same new activity.

Different applications can legitimately choose different trade-offs.

---

# 🧪 25. Technology Comparison Laboratory

Now let's connect the theory to actual technologies.

This section introduces evaluation candidates.

It does not declare universal performance winners.

## 25.1 PostgreSQL vs MySQL vs SQLite

| Dimension | PostgreSQL | MySQL | SQLite |
|---|---|---|---|
| Primary model | Relational | Relational | Relational |
| Deployment | Server-based | Server-based | Embedded |
| SQL | Extensive SQL support | SQL | SQL |
| Transactions | Yes | Engine-dependent; InnoDB supports transactions | Yes |
| Concurrency model | MVCC and locking | InnoDB MVCC and locking | File-based locking and journal/WAL mechanisms |
| Extensions | Rich extension system | Plugin/component ecosystem | Extension ecosystem |
| Typical fit | General-purpose server database | Web and transactional applications | Embedded and local applications |

### PostgreSQL

Evaluate when you need:

- Rich relational capabilities.
- Complex queries.
- Advanced indexing.
- Extensions.
- Strong transactional features.
- Mature server database architecture.

### MySQL

Evaluate when you need:

- A mature relational server.
- Broad application ecosystem support.
- Established operational tooling.
- Workload-compatible MySQL ecosystem features.

### SQLite

Evaluate when you need:

- Embedded database storage.
- Local application persistence.
- Minimal administration.
- Single-file database deployment.
- Offline-first functionality.

SQLite is not simply a smaller PostgreSQL server.

Its deployment and concurrency architecture are fundamentally different.

---

## 25.2 PostgreSQL vs MongoDB

| Dimension | PostgreSQL | MongoDB |
|---|---|---|
| Primary model | Relational | Document |
| Data representation | Tables and rows | BSON documents |
| Relationships | Joins and foreign keys | Embedding, references and supported joins |
| Schema | Relational constraints | Flexible document schema with validation options |
| Transactions | ACID | Multi-document transaction support |
| Query model | SQL | MongoDB query language |
| Common fit | Relational and transactional applications | Document-centric applications |

### Evaluation scenario

An application stores:

- User profiles.
- Nested preferences.
- Flexible configuration documents.
- Transactional account information.

You must investigate whether a document model provides enough benefit to justify the additional architectural and operational considerations.

Do not select MongoDB merely because the application contains JSON.

PostgreSQL also supports JSONB.

---

## 25.3 PostgreSQL vs Redis

These technologies are often complementary rather than direct replacements.

| Dimension | PostgreSQL | Redis |
|---|---|---|
| Primary purpose | General-purpose database | In-memory data structures and data services |
| Data model | Relational | Key-value and structured data types |
| Querying | SQL | Commands and specialised APIs |
| Transactions | Full relational transaction system | Redis transaction and scripting semantics |
| Persistence | Durable database storage | Configurable persistence |
| Typical role | Primary application database | Cache, sessions, counters, specialised workloads |

### Evaluation scenario

A course platform needs:

- Student registration.
- Course records.
- Session management.
- Rate limiting.
- Leaderboards.

A reasonable architecture to investigate is:

- PostgreSQL for transactional records.
- Redis for selected high-frequency or ephemeral workloads.

Whether both are necessary must be justified.

---

## 25.4 PostgreSQL vs Cassandra

| Dimension | PostgreSQL | Cassandra |
|---|---|---|
| Primary model | Relational | Wide-column |
| Data access | Rich SQL | Query-driven model |
| Relationships | Joins and foreign keys | Denormalised access patterns |
| Distribution | Multiple deployment architectures | Distributed ring-based architecture |
| Transactions | Rich relational transactions | Different partition-oriented guarantees |
| Typical fit | Relational transactional workloads | Distributed, write-heavy workloads with suitable access patterns |

### Evaluation scenario

A globally distributed activity platform generates enormous volumes of events.

You need to evaluate:

- Write distribution.
- Partition-key design.
- Replication.
- Consistency level.
- Read patterns.
- Hot partitions.
- Operational complexity.

Cassandra may be a candidate, but it is not automatically superior to PostgreSQL simply because the dataset is large.

---

## 25.5 PostgreSQL vs Neo4j

| Dimension | PostgreSQL | Neo4j |
|---|---|---|
| Primary model | Relational | Graph |
| Relationships | Foreign keys and joins | Native graph relationships |
| Traversal | Joins and recursive queries | Graph traversal |
| Query language | SQL | Cypher |
| Typical fit | General transactional applications | Relationship-heavy workloads |

### Evaluation scenario

A knowledge platform needs to find learning paths between skills, courses and projects.

You should investigate whether relational joins and recursive queries are sufficient or whether a graph database provides meaningful benefits.

---

## 25.6 PostgreSQL + pgvector vs Qdrant

| Dimension | PostgreSQL + pgvector | Qdrant |
|---|---|---|
| Primary architecture | Relational DB with vector extension | Specialised vector database |
| Relational data | Native PostgreSQL | Associated payload and application integration |
| Vector retrieval | Supported through pgvector | Core capability |
| Transactions | PostgreSQL transaction system | Qdrant-specific consistency and update semantics |
| Operational model | Existing PostgreSQL infrastructure | Additional service |
| Typical fit | Combined relational and vector workloads | Dedicated vector retrieval workloads |

### Evaluation scenario

DHritii needs semantic memory.

You must evaluate:

- Vector count.
- Embedding dimensions.
- Similarity metrics.
- Metadata filters.
- Recall.
- Query latency.
- Update patterns.
- Backup and recovery.
- Integration complexity.
- Whether PostgreSQL already meets requirements.

The correct choice depends on the measured workload.

---

## 25.7 PostgreSQL vs ClickHouse

| Dimension | PostgreSQL | ClickHouse |
|---|---|---|
| Primary model | Row-oriented relational | Column-oriented analytical |
| Main strength | General transactional database | Analytical processing |
| Data ingestion | Transactional and bulk loading | High-throughput analytical ingestion |
| Querying | SQL | SQL |
| Typical fit | OLTP and mixed workloads | OLAP and large analytical workloads |

### Evaluation scenario

Your application generates millions of activity records.

You want dashboards showing:

- Daily active learners.
- Course completion trends.
- Average learning duration.
- Popular lessons.
- Performance by department.

PostgreSQL may be enough initially.

ClickHouse becomes a candidate when analytical workload characteristics justify it.

---

# 🧭 26. The Database Selection Decision Tree

Let's build a first-pass selection framework.

This is not a final technology selector; it helps narrow down candidates.

```text
                 START
                   |
                   v
          WHAT IS THE MAIN NEED?
                   |
     +-------------+--------------+
     |             |              |
     v             v              v
 TRANSACTIONS    DOCUMENTS     ANALYTICS
     |             |              |
     v             v              v
 Relational     MongoDB       ClickHouse
 candidates     candidate     candidate
     |
     v
 PostgreSQL /
 MySQL /
 SQLite
     
Additional workload branches:

CACHE / FAST LOOKUP
    |
    v
  Redis

RELATIONSHIP TRAVERSAL
    |
    v
  Neo4j

DISTRIBUTED WIDE-COLUMN
    |
    v
  Cassandra / ScyllaDB

VECTOR SIMILARITY
    |
    v
  pgvector / Qdrant / Milvus

TEXT SEARCH
    |
    v
 PostgreSQL FTS / Elasticsearch
```

### ⚠️ The important rule

This decision tree identifies candidates.

It does not prove that a candidate is the best technology.

Final selection requires deeper technical evaluation and, where necessary, representative benchmarking.

---

# 🔬 27. Workload Analysis: A Practical Case Study

Let's analyse DHritii Companion OS.

The platform includes:

- Authentication.
- User profiles.
- Learning courses.
- Chapter progress.
- Quizzes.
- Coding exercises.
- AI companion.
- Semantic memory.
- Learning analytics.
- Activity feeds.
- Search.
- Knowledge relationships.

We will not select technologies blindly.

Instead, we will classify each workload.

| Feature | Main workload | Candidate |
|---|---|---|
| Authentication | Transactional | PostgreSQL |
| User profiles | Relational/document | PostgreSQL or MongoDB |
| Course progress | Transactional | PostgreSQL |
| Quiz submissions | Transactional | PostgreSQL |
| AI conversation history | Relational/document | PostgreSQL or document DB |
| Semantic memory | Vector retrieval | pgvector or Qdrant |
| Learning analytics | Analytical | PostgreSQL or ClickHouse |
| Activity feed | Transactional/event-oriented | PostgreSQL or specialised event architecture |
| Session caching | Cache | Redis |
| Knowledge relationships | Graph traversal | PostgreSQL or Neo4j |
| Search | Full-text retrieval | PostgreSQL FTS or Elasticsearch |

These are initial candidates.

They are not final architecture decisions.

## 27.1 Start with Requirements

For every workload, define:

- Data volume.
- Read/write ratio.
- Concurrency.
- Latency objective.
- Consistency requirement.
- Retention.
- Security.
- Recovery.
- Operational ownership.

## 27.2 Identify the Minimum Architecture

A good initial architecture might use PostgreSQL as the primary database.

Additional systems should be introduced only when their benefits are justified.

For example:

```text
                 DHritii Application
                         |
                         v
                    PostgreSQL
                         |
            +------------+------------+
            |                         |
            v                         v
       Transactional             Application
           Data                   Integration
            |
            +-------------------------------+
            |               |               |
            v               v               v
         Redis          pgvector        ClickHouse
         Cache           Option          Option
```

This is a conceptual architecture, not a mandatory implementation.

The important engineering question is:

**Which additional system solves a demonstrated limitation that PostgreSQL cannot reasonably satisfy for the target workload?**

---

# 🧪 28. Practical Laboratory 01 — Workload Classification

## Objective

Classify application operations into workload categories.

### Scenario

An online learning platform performs these operations:

1. Student login.
2. Course registration.
3. Course search.
4. Learning activity tracking.
5. Weekly performance report.
6. Session caching.
7. AI semantic retrieval.
8. Knowledge graph exploration.
9. Payment recording.
10. Real-time leaderboard.

### Your task

Create a table:

| Operation | Workload category | Important requirement |
|---|---|---|
| Student login | Transactional | Account correctness |
| Course registration | OLTP | Integrity and concurrency |
| Course search | Search | Relevance and filtering |
| Activity tracking | Event/time-series | Ingestion and retention |
| Weekly report | OLAP | Aggregation |
| Session caching | Cache | Fast retrieval |
| Semantic retrieval | Vector | Similarity and recall |
| Knowledge exploration | Graph | Relationship traversal |
| Payment recording | OLTP | Transaction correctness |
| Leaderboard | Ranking/cache | Fast updates and reads |

### Completion condition

Explain why each classification makes sense.

Do not simply copy the table.

---

# 🧪 29. Practical Laboratory 02 — Read/Write Workload Analysis

## Objective

Learn to calculate basic workload characteristics.

Suppose an application processes 50,000 database operations in one hour.

- 35,000 are reads.
- 15,000 are writes.

### Step 1 — Calculate percentages

Read percentage:

```text
(35,000 / 50,000) × 100

= 70%
```

Write percentage:

```text
(15,000 / 50,000) × 100

= 30%
```

### Step 2 — Calculate average operations per second

```text
50,000 / 3,600

≈ 13.89 operations/second
```

### Step 3 — Calculate read and write rates

```text
READ RATE:

35,000 / 3,600
≈ 9.72 reads/second

WRITE RATE:

15,000 / 3,600
≈ 4.17 writes/second
```

### Step 4 — Interpret the results

This workload is read-heavy by operation count.

But we still need to know:

- Are reads simple or complex?
- Are writes transactional?
- Are there traffic spikes?
- Are requests concurrent?
- Are operations latency-sensitive?
- How many database operations occur per application request?

A read-heavy workload is not automatically a good fit for a particular database.

---

# 🧪 30. Practical Laboratory 03 — Identify the Database Candidate

For each scenario, select one or more candidate technologies and explain your reasoning.

### Scenario A

A mobile application needs a local database that works without a network connection.

Possible candidates:

- SQLite.
- PostgreSQL.
- Cassandra.

### Scenario B

A system needs in-memory counters and expiring session values.

Possible candidates:

- Redis.
- PostgreSQL.
- ClickHouse.

### Scenario C

An application stores complex connected relationships and performs repeated graph traversal.

Possible candidates:

- Neo4j.
- SQLite.
- Redis.

### Scenario D

An analytics platform processes billions of historical events.

Possible candidates:

- ClickHouse.
- PostgreSQL.
- SQLite.

### Scenario E

An AI assistant needs semantic retrieval from millions of vector embeddings.

Possible candidates:

- Qdrant.
- Milvus.
- PostgreSQL with pgvector.

### Important

There may be more than one valid answer.

Your job is to identify the requirements that make one option more appropriate than another.

---

# 🧪 31. Practical Laboratory 04 — Build a Workload Specification

Create a document named:

`dhritii-database-workload-specification.md`

Use this structure:

```markdown
# Database Workload Specification

## 1. Application Overview

## 2. Functional Requirements

## 3. Non-Functional Requirements

## 4. Data Characteristics

## 5. Access Patterns

## 6. Read/Write Ratio

## 7. Concurrency Expectations

## 8. Latency Objectives

## 9. Consistency Requirements

## 10. Data Growth Expectations

## 11. Availability Requirements

## 12. Backup and Recovery Requirements

## 13. Candidate Database Technologies

## 14. Open Questions

## 15. Evaluation Plan
```

Do not invent production metrics.

Mark unknown values as unknown and identify how you would measure or estimate them.

---

# 🏭 32. Industry Engineering Scenarios

Understanding theory is good.

Understanding how it applies to real systems is even better. ❤️

## Scenario 1 — E-Commerce Inventory

A customer purchases the last available product.

Two customers attempt to purchase it simultaneously.

Potential problems:

- Overselling.
- Concurrent updates.
- Duplicate payments.
- Inconsistent inventory.
- Failed order creation.

Evaluation requirements:

- Transaction support.
- Concurrency control.
- Integrity constraints.
- Idempotency.
- Recovery.
- Correctness under contention.

A relational transactional database is a natural candidate to investigate.

## Scenario 2 — Social Media Activity Feed

Millions of users generate activities.

Potential requirements:

- High ingestion rate.
- Recent activity retrieval.
- Ranking.
- Pagination.
- Fan-out strategies.
- Caching.
- Retention.

Candidate systems may include relational databases, distributed event infrastructure, caching systems and specialised storage.

The architecture depends on feed-generation strategy and workload distribution.

## Scenario 3 — Banking Ledger

A banking system maintains balances and financial transactions.

Important requirements:

- Correctness.
- Transaction integrity.
- Auditability.
- Durability.
- Reconciliation.
- Controlled access.
- Recovery.

Performance matters, but correctness cannot be sacrificed casually.

## Scenario 4 — AI Knowledge Platform

An AI assistant retrieves useful information from learning materials.

Potential requirements:

- Document ingestion.
- Chunking.
- Embedding generation.
- Vector indexing.
- Metadata filtering.
- Hybrid search.
- Reranking.
- Version management.

Candidate technologies include PostgreSQL with pgvector, Qdrant and Elasticsearch.

## Scenario 5 — Monitoring Platform

A monitoring platform receives millions of measurements.

Potential requirements:

- High ingestion.
- Time-based queries.
- Retention.
- Aggregation.
- Compression.
- Downsampling.

Candidate technologies include TimescaleDB, ClickHouse and other time-series systems.

---

# 🎓 33. AKTU Examination Preparation

This section connects our engineering knowledge to academic learning.

## Short-Answer Questions

1. Define a DBMS.
2. What is a relational database?
3. Define a document database.
4. What is a key-value database?
5. Explain the graph database model.
6. Define OLTP.
7. Define OLAP.
8. What is a time-series database?
9. What is a vector embedding?
10. Define eventual consistency.

## Long-Answer Questions

1. Explain the classification of database management systems with examples.
2. Compare relational and NoSQL databases.
3. Explain the architecture and applications of document databases.
4. Differentiate OLTP and OLAP systems.
5. Explain key-value, document, graph and wide-column database models.
6. Discuss database selection based on workload characteristics.
7. Explain the CAP theorem and its significance in distributed databases.
8. Compare row-oriented and column-oriented storage.

## GATE-Style Questions

### Question 1

Which of the following is a primary characteristic of a relational database?

A. Data is stored exclusively as key-value pairs.  
B. Data is represented using relations and attributes.  
C. Relationships cannot be represented.  
D. Transactions are impossible.

**Answer:** B.

### Question 2

Which workload is most strongly associated with large-scale historical data aggregation?

A. OLTP.  
B. OLAP.  
C. Session caching.  
D. Simple key lookup.

**Answer:** B.

### Question 3

Which database model naturally represents entities and their relationships as nodes and edges?

A. Key-value.  
B. Graph.  
C. Document.  
D. Relational only.

**Answer:** B.

### Question 4

A system requires fast retrieval of frequently accessed temporary session values with expiration. Which technology is a reasonable candidate?

A. Redis.  
B. ClickHouse.  
C. Neo4j.  
D. Cassandra exclusively.

**Answer:** A.

### Question 5

Which statement about CAP is correct?

A. CAP says every database permanently loses one of three properties.  
B. CAP concerns trade-offs during network partitions in distributed systems.  
C. CAP means SQL databases cannot be distributed.  
D. CAP guarantees all replicas are always identical.

**Answer:** B.

---

# 🧠 34. Deep Understanding Quiz

Try these without looking at previous sections.

### Question 1

Why might a relational database be a good choice for a banking application?

### Question 2

Why might embedding student course information inside one document be useful?

### Question 3

What problem does a key-value database solve efficiently?

### Question 4

Why does Cassandra require careful partition-key design?

### Question 5

What is the difference between a graph node and a graph edge?

### Question 6

Why are embeddings useful for semantic retrieval?

### Question 7

Why can columnar storage be beneficial for analytical workloads?

### Question 8

Why is a read-heavy workload not sufficient information for selecting a database?

### Question 9

What is the difference between database integrity and distributed consistency?

### Question 10

Why is introducing multiple database technologies not automatically a good architecture decision?

---

# 💻 35. Programming and Engineering Exercises

## Exercise 1 — Workload Classifier

Write a Python program that accepts an operation description and classifies it into one of these categories:

- OLTP.
- OLAP.
- Caching.
- Search.
- Time-series.
- Graph.
- Vector retrieval.

Start with simple keyword-based classification.

Then improve it using structured input fields.

## Exercise 2 — Workload Calculator

Write a Python program that accepts:

- Total operations.
- Read operations.
- Write operations.
- Measurement duration.

Calculate:

- Read percentage.
- Write percentage.
- Read operations per second.
- Write operations per second.
- Total operations per second.

Validate that read and write counts add up to the total.

## Exercise 3 — Database Comparison Dataset

Create a CSV file containing:

```text
database,family,primary_workload,major_strength,major_tradeoff
```

Add all Tier A technologies.

The descriptions must be based on actual architecture, not unsupported performance claims.

## Exercise 4 — Architecture Decision Matrix

Write a Python program that accepts criteria weights and candidate scores.

Calculate weighted scores.

Also display individual criteria so that a high aggregate score cannot hide a critical failure.

---

# 🚨 36. Common Engineering Mistakes

Avoid these mistakes from the beginning.

| Mistake | Why it is wrong |
|---|---|
| PostgreSQL is always best | Workloads differ |
| NoSQL is always faster | Performance depends on access patterns and architecture |
| More indexes always improve performance | Indexes create write and storage overhead |
| Document databases need no schema | Application data still needs validation |
| Redis is always a replacement for SQL | Their primary models and guarantees differ |
| Cassandra is automatically best for big data | Partitioning and query requirements matter |
| Vector databases understand meaning | Embedding models generate numerical representations |
| Columnar databases are best for every query | Workload patterns differ |
| CAP means permanently choosing two properties | The trade-off concerns partition behaviour |
| A benchmark score proves suitability | The workload may not represent production |

### The most important lesson

**Technology selection without workload analysis is guessing with expensive infrastructure.** 😭

---

# 🏆 37. Module 01 Mastery Checklist

Before moving to Module 02, verify your understanding.

## Conceptual Mastery

- [ ] I can explain what a DBMS does.
- [ ] I understand relational databases.
- [ ] I understand document databases.
- [ ] I understand key-value databases.
- [ ] I understand wide-column databases.
- [ ] I understand graph databases.
- [ ] I understand vector databases.
- [ ] I understand analytical columnar databases.
- [ ] I can explain SQL and NoSQL accurately.

## Workload Mastery

- [ ] I can classify OLTP workloads.
- [ ] I can classify OLAP workloads.
- [ ] I understand time-series workloads.
- [ ] I understand caching workloads.
- [ ] I understand search workloads.
- [ ] I understand graph workloads.
- [ ] I understand vector retrieval workloads.
- [ ] I can analyse read/write patterns.
- [ ] I can identify workload constraints.

## Evaluation Mastery

- [ ] I can compare database families.
- [ ] I can identify suitable candidates.
- [ ] I understand transaction and consistency requirements.
- [ ] I can explain CAP correctly.
- [ ] I can identify architectural trade-offs.
- [ ] I can justify an initial database selection.

## Practical Mastery

- [ ] I completed the workload classification laboratory.
- [ ] I calculated a read/write workload.
- [ ] I completed the candidate selection exercises.
- [ ] I created the workload specification.
- [ ] I documented DHritii's initial workload requirements.

---

# 📊 38. Assessment Rubric

| Competency | Beginner | Intermediate | Advanced |
|---|---|---|---|
| Database families | Recognises names | Explains models | Evaluates architecture |
| Workload analysis | Identifies basic types | Classifies scenarios | Quantifies requirements |
| Consistency | Knows basic terms | Explains guarantees | Evaluates trade-offs |
| Technology selection | Selects by familiarity | Compares candidates | Justifies decisions |
| Practical application | Completes guided tasks | Builds specifications | Independently analyses workloads |

You should aim for advanced competency before considering this module complete.

---

# 🔗 39. Knowledge Bridge — What Comes Next?

We have now learned how to identify database families and classify application workloads.

But there is one major question remaining.

Suppose you have narrowed the candidates to PostgreSQL and MongoDB.

How do you scientifically determine which one performs better for your actual application?

You cannot simply execute one query once and declare a winner.

You need:

- Representative datasets.
- Controlled workloads.
- Repeatable experiments.
- Concurrency testing.
- Latency measurements.
- Throughput measurements.
- Resource monitoring.
- Statistical interpretation.

That is the purpose of the next module.

## Next Module

**L4 — Module 02: Benchmark Engineering, Scalability and Performance Trade-offs**

Suggested filename:

`02-benchmark-engineering-scalability-and-performance-trade-offs.md`

We will build a real benchmark laboratory and learn to measure database performance like engineers rather than trusting random internet benchmark charts. 🔬📊

---

# ❤️ Final Message

You have just crossed an important conceptual boundary.

Earlier, you learned how to build PostgreSQL systems and investigate their internal behaviour.

Now you're learning how to evaluate technologies based on actual engineering requirements.

Remember these three questions whenever someone recommends a database:

1. What exact problem are we solving?
2. What workload will the database actually receive?
3. What evidence proves this technology is suitable?

If you can answer these three questions with technical reasoning, you're developing the mindset of a database engineer. 🧠🐘

**And please, don't start installing nine databases on your laptop just because we discussed nine technologies.** 😭😂

First understand the workload; then choose the experiment; then choose the technology.
