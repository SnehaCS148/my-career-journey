# 🧠 Apache Cassandra — Level 04, Module 01
# Cassandra vs Other Database Technologies
## Database Evaluation, Comparative Architecture & Engineering Decision Science

> 🎯 **Module Mission:** Database ka naam dekhkar technology select nahi karni. Workload, architecture, consistency, scalability, performance, cost aur operational complexity samajhkar database choose karna seekhna hai.

---

# 🌟 0. Welcome to Database Decision Engineering!

Imagine karo tum ek software company mein database engineer ho. Company tumse kehti hai:

> "Humein ek application banani hai jisme millions of users honge. Humein fast reads, high write throughput, reliable storage aur future mein horizontal scaling chahiye."

Tum kya karoge?

- PostgreSQL select karoge?
- MongoDB?
- Redis?
- Apache Cassandra?
- MySQL?
- Ya multiple databases ka combination?

Yahi is module ka central question hai.

Aur ek important baat:

**Database engineering ka matlab sirf database chalana nahi. Correct problem ke liye correct database select karna bhi database engineering hai.** 😎

## 0.1 Database selection ka real meaning

Database selection ek engineering decision hai jisme hum evaluate karte hain:

| Evaluation factor | Simple meaning |
|---|---|
| Data model | Data kis structure mein store hoga? |
| Read performance | Data kitni efficiently retrieve hoga? |
| Write performance | Data kitni efficiently insert/update hoga? |
| Scalability | Users aur data badhne par system kaise grow karega? |
| Consistency | Different reads ko data ki freshness kaise guarantee hogi? |
| Availability | Failure ke time service kitni accessible rahegi? |
| Durability | Acknowledged data survive karega ya nahi? |
| Query flexibility | Kis type ki queries supported hain? |
| Operations | Database maintain karna kitna difficult hai? |
| Cost | Infrastructure aur maintenance ka total expense kya hai? |

### 🧩 Visualise the decision

```text
                 SOFTWARE REQUIREMENT
                         |
                         ▼
                  UNDERSTAND DATA
                         |
                         ▼
                 ANALYSE WORKLOAD
                         |
             ┌───────────┼───────────┐
             ▼           ▼           ▼
           READS       WRITES      MIXED
             |           |           |
             └───────────┼───────────┘
                         ▼
                  EVALUATE DATABASES
                         |
          ┌──────────────┼──────────────┐
          ▼              ▼              ▼
       SQL DB        NoSQL DB       SPECIALISED DB
          |              |              |
          └──────────────┼──────────────┘
                         ▼
                TEST WITH EVIDENCE
                         |
                         ▼
                SELECT ARCHITECTURE
                         |
                         ▼
                  DOCUMENT DECISION
```

Database selection is not a popularity contest. It's an engineering evaluation. 🧪

---

# 🗺️ 1. Module Learning Map

## What will you master?

By the end of this module, you should be able to:

1. Explain major database families.
2. Understand the architectural differences between SQL and NoSQL databases.
3. Compare Cassandra with PostgreSQL, MySQL, MongoDB, Redis, HBase, Neo4j and other technologies.
4. Identify workloads suitable for Cassandra.
5. Identify workloads where Cassandra is a poor choice.
6. Understand relational and non-relational data modelling.
7. Evaluate consistency and availability requirements.
8. Compare vertical and horizontal scaling.
9. Understand distributed database trade-offs.
10. Build a technically justified database selection report.

## Module Structure

| Section | Topic | Engineering outcome |
|---|---|---|
| 01 | Database Technology Landscape | Understand database families |
| 02 | SQL vs NoSQL Architecture | Compare storage and query models |
| 03 | Cassandra vs Other Databases | Perform technology comparison |
| 04 | Workload-Based Selection | Match technology with workload |
| 05 | Architecture Trade-offs | Understand engineering compromises |
| 06 | Database Evaluation Framework | Build evidence-based decisions |
| 07 | Practical Labs | Experiment with databases |
| 08 | Industry Case Studies | Apply knowledge to real systems |
| 09 | Capstone Project | Build a database evaluation platform |

---

# 📚 PART 01 — DATABASE TECHNOLOGY LANDSCAPE

# 2. First Understand: What Is a Database?

Imagine tumhare paas 10,000 students ka record hai.

Har student ke paas:

- Student ID
- Name
- Email
- Course
- Semester
- Marks

Agar tum ye sab information notebooks mein maintain karoge, toh:

- Searching difficult hogi.
- Duplicate information create hogi.
- Updating difficult hoga.
- Multiple users ek saath information manage nahi kar paayenge.

Database is problem ko solve karta hai.

**Database is an organised system for storing, managing and retrieving data.**

Database Management System (DBMS) woh software hai jo database ko manage karta hai.

```text
             USER / APPLICATION
                     |
                     ▼
              DATABASE DRIVER
                     |
                     ▼
                 DBMS ENGINE
                     |
             ┌───────┼────────┐
             ▼       ▼        ▼
           QUERY   STORAGE  SECURITY
           ENGINE  ENGINE   CONTROL
             |       |        |
             └───────┼────────┘
                     ▼
                STORED DATA
```

## 2.1 Database families

Different problems ke liye different database architectures develop hui hain.

Let's understand them.

```text
                       DATABASES
                           |
       ┌───────────┬───────┼────────┬───────────┐
       ▼           ▼       ▼        ▼           ▼
   RELATIONAL   DOCUMENT  KEY-VALUE WIDE-COLUMN GRAPH
       |           |       |        |           |
   PostgreSQL   MongoDB  Redis   Cassandra    Neo4j
   MySQL
       |
       └─────────────────────────────────────────
                           |
                   OTHER SPECIALISED
                           |
              ┌────────────┼────────────┐
              ▼            ▼            ▼
          TIME SERIES   SEARCH       ANALYTICAL
          InfluxDB      OpenSearch   ClickHouse
```

Let's understand each family deeply.

---

# 3. Relational Databases (RDBMS)

## 3.1 What is a relational database?

Relational databases store structured data in tables.

Think of an Excel spreadsheet.

```text
STUDENT TABLE

+------------+----------+---------+
| Student_ID | Name     | Course  |
+------------+----------+---------+
| 101        | Aman     | CSE     |
| 102        | Rahul    | IT      |
| 103        | Priya    | CSE     |
+------------+----------+---------+
```

A table contains:

- Rows: individual records.
- Columns: properties of records.
- Primary key: uniquely identifies a record.
- Foreign key: connects related tables.

### Primary key example

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    course VARCHAR(50)
);
```

Here `student_id` uniquely identifies every student.

### Foreign key example

```sql
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    course_id INT,
    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);
```

Now student records can reference course records.

## 3.2 What is a relationship?

Suppose:

```text
STUDENT
  |
  | belongs to
  ▼
COURSE
```

One course can have multiple students.

This is a one-to-many relationship.

Common relationship types:

| Relationship | Example |
|---|---|
| One-to-One | Person ↔ Passport |
| One-to-Many | Department ↔ Employees |
| Many-to-Many | Students ↔ Subjects |

Many-to-many relationships commonly use an intermediate junction table.

## 3.3 What is JOIN?

Suppose student information and course information are stored separately.

We can combine them:

```sql
SELECT
    students.name,
    courses.course_name
FROM students
JOIN courses
    ON students.course_id = courses.course_id;
```

JOIN allows relational databases to retrieve related information from multiple tables.

### Visual explanation

```text
STUDENTS                   COURSES

+------+----------+        +------+-----------+
| ID   | CourseID |        | ID   | Name      |
+------+----------+        +------+-----------+
| 101  | 1        |        | 1    | CSE       |
| 102  | 2        |        | 2    | IT        |
| 103  | 1        |        | 3    | ECE       |
+------+----------+        +------+-----------+
          |
          └──── JOIN ──────┘
                  |
                  ▼
           STUDENT + COURSE
```

## 3.4 ACID properties

Relational database engineering often focuses on transaction correctness.

ACID means:

- A — Atomicity
- C — Consistency
- I — Isolation
- D — Durability

### Atomicity

A transaction happens completely or not at all.

Imagine transferring ₹500.

```text
ACCOUNT A = ₹2000
ACCOUNT B = ₹1000

TRANSFER ₹500

STEP 1: Deduct ₹500 from A
STEP 2: Add ₹500 to B
```

If step 1 succeeds but step 2 fails, the transaction should roll back.

We should not lose the money in between.

### Consistency

A transaction must preserve the database's defined integrity rules.

For example:

```text
Balance must not become negative.
Student ID must remain unique.
Required fields must not be NULL.
```

### Isolation

Concurrent transactions should behave according to the database's isolation guarantees.

Two users updating the same record should not accidentally corrupt the result.

### Durability

Once a transaction is successfully committed, its result should survive the failures covered by the database's durability guarantees.

### Remember this:

```text
ACID = Transaction correctness

Atomicity   → All or nothing
Consistency → Valid state
Isolation   → Controlled concurrency
Durability  → Committed data survives
```

## 3.5 Examples of relational databases

- PostgreSQL
- MySQL
- MariaDB
- Microsoft SQL Server
- Oracle Database

### When should you consider relational databases?

- Banking transactions.
- Accounting systems.
- Inventory management.
- Student management systems.
- Enterprise resource planning.
- Applications with complex relationships.
- Systems requiring rich SQL queries and transaction guarantees.

### When might a relational database become difficult?

Consider a globally distributed application receiving extremely high write volume.

Depending on workload and architecture, a relational system may require complex partitioning, replication, sharding and operational coordination.

This does not mean relational databases cannot scale.

It means the scaling architecture must be evaluated against the actual requirements.

---

# 4. Document Databases

## 4.1 What is a document database?

A document database stores records as documents, commonly represented using JSON-like structures.

Imagine student information:

```json
{
  "student_id": 101,
  "name": "Aman",
  "course": "CSE",
  "skills": [
    "C",
    "Python",
    "Java"
  ],
  "address": {
    "city": "Lucknow",
    "country": "India"
  }
}
```

Unlike a traditional relational table, the document can contain nested structures.

## 4.2 Why are documents useful?

Suppose every student has a different collection of skills.

```json
{
  "name": "Aman",
  "skills": ["C", "Python"]
}
```

Another student:

```json
{
  "name": "Priya",
  "skills": ["Java", "Python", "SQL", "React"]
}
```

Document databases can naturally represent these varying structures.

## 4.3 Schema flexibility

Relational systems commonly define table schemas.

Document databases often allow documents in a collection to have different fields, although validation rules and application-level schema discipline can still be applied.

**Flexible schema does not mean no schema design.**

Poor document modelling can produce:

- Duplicate data.
- Oversized documents.
- Difficult updates.
- Inconsistent structures.
- Expensive cross-document operations.

## 4.4 Example: MongoDB

MongoDB is a popular document database.

Example document insertion:

```javascript
db.students.insertOne({
    student_id: 101,
    name: "Aman",
    course: "CSE"
});
```

Find a student:

```javascript
db.students.findOne({
    student_id: 101
});
```

Update a student:

```javascript
db.students.updateOne(
    { student_id: 101 },
    { $set: { course: "Computer Science" } }
);
```

## 4.5 When should you consider document databases?

- Content management systems.
- Product catalogues.
- User profiles.
- Applications with evolving document structures.
- Systems where related information is naturally retrieved together.

### Document database vs relational database

| Feature | Relational | Document |
|---|---|---|
| Primary structure | Tables | Documents |
| Data format | Rows and columns | JSON-like documents |
| Relationships | Foreign keys and joins | References or embedding |
| Schema | Usually explicit | Often flexible |
| Query language | SQL | Database-specific APIs |
| Transactions | Strong relational transaction support | Varies by product |
| Best fit | Structured relationships | Document-oriented records |

---

# 5. Key-Value Databases

## 5.1 What is a key-value database?

Think of a dictionary in Python.

```python
student = {
    "101": "Aman",
    "102": "Rahul",
    "103": "Priya"
}
```

Every value is accessed using a key.

```text
KEY             VALUE

101  ───────►   Aman
102  ───────►   Rahul
103  ───────►   Priya
```

A key-value database applies this concept to persistent or distributed storage.

## 5.2 Redis example

Redis supports key-value operations and several data structures.

```redis
SET student:101 "Aman"
GET student:101
```

Output:

```text
"Aman"
```

Another example:

```redis
SET session:abc123 "active"
EXPIRE session:abc123 3600
```

The key expires after the configured lifetime.

## 5.3 Why is Redis useful?

Redis is frequently used for:

- Caching.
- Session storage.
- Rate limiting.
- Real-time counters.
- Queues and stream-based workflows.
- Fast data access.

However, Redis is not simply "a cache".

It has persistence options, replication and multiple data structures. Its suitability depends on configuration, workload and durability requirements.

## 5.4 When should you consider key-value databases?

When your application primarily needs:

```text
GIVE ME VALUE FOR THIS KEY
```

Examples:

- User session lookup.
- Cache lookup.
- Shopping cart state.
- Rate-limiting counters.
- Short-lived application state.

---

# 6. Wide-Column Databases

Now we reach our main subject. 😎

## 6.1 What is a wide-column database?

A wide-column database stores data using a distributed, partition-oriented model.

It is designed to support large-scale workloads with flexible column layouts and efficient access through selected partition keys.

Apache Cassandra belongs to this database family.

Other examples include:

- Apache Cassandra
- Apache HBase
- Google Cloud Bigtable

## 6.2 Understand the structure

Consider this logical table:

```text
USER_ACTIVITY

+---------+------------+-------------+----------+
| user_id | event_time | event_type  | device   |
+---------+------------+-------------+----------+
| 101     | 10:00      | LOGIN       | MOBILE   |
| 101     | 10:05      | VIEW        | MOBILE   |
| 101     | 10:10      | PURCHASE    | MOBILE   |
| 102     | 10:02      | LOGIN       | LAPTOP   |
+---------+------------+-------------+----------+
```

In Cassandra, the partition key determines how rows are grouped and distributed.

The clustering columns determine ordering within a partition.

Example:

```sql
CREATE TABLE user_activity (
    user_id INT,
    event_time TIMESTAMP,
    event_type TEXT,
    device TEXT,
    PRIMARY KEY (user_id, event_time)
);
```

Here:

- `user_id` is the partition key.
- `event_time` is the clustering column.

Conceptually:

```text
PARTITION: user_id = 101

       event_time
            |
     ┌──────┼──────┐
     ▼      ▼      ▼
   10:00  10:05  10:10
   LOGIN   VIEW  PURCHASE
```

Cassandra can distribute different partitions across nodes.

The physical distribution depends on the partitioner, token ownership and replication strategy.

## 6.3 Important Cassandra characteristics

- Peer-to-peer distributed architecture.
- No traditional single master for ordinary read/write coordination.
- Partition-based data distribution.
- Configurable replication.
- Tunable consistency levels.
- CQL query interface.
- LSM-tree-oriented storage architecture.
- Horizontal scaling through cluster expansion.
- Query-driven data modelling.

### Very important!

Cassandra is not a relational database with its tables distributed automatically.

It has a different data model and different query-design philosophy.

You must design tables around the queries your application needs.

---

# 7. Graph Databases

## 7.1 What is a graph database?

A graph database represents information using:

- Nodes.
- Relationships (edges).
- Properties.

Imagine a social network.

```text
       AMAN
      /    \
 follows   follows
    /        \
   ▼          ▼
 PRIYA ----> RAHUL
       follows
```

This is a graph.

Nodes represent entities.

Edges represent relationships.

Properties describe nodes and edges.

## 7.2 Example

```text
(Aman)-[:FOLLOWS]->(Priya)
(Priya)-[:FOLLOWS]->(Rahul)
```

Graph databases are useful when relationships are central to the problem.

Example technology:

Neo4j

## 7.3 Graph database use cases

- Social networks.
- Recommendation engines.
- Fraud relationship analysis.
- Knowledge graphs.
- Network topology.
- Identity and access relationships.

## 7.4 Why not Cassandra for every graph problem?

Cassandra is optimised around partition-oriented access patterns.

A graph traversal may require following many relationships across many entities.

This is fundamentally different from retrieving a known partition efficiently.

You can model certain graph-like access patterns in Cassandra, but a graph database may be more suitable when arbitrary relationship traversal is the core workload.

---

# 8. Time-Series Databases

## 8.1 What is time-series data?

Data recorded over time.

Example:

```text
TIME        TEMPERATURE
10:00       28°C
10:01       28.5°C
10:02       29°C
10:03       29.2°C
```

Every record is associated with a time dimension.

Examples:

- CPU metrics.
- Sensor readings.
- Network measurements.
- Financial observations.
- Application telemetry.

## 8.2 Why specialised time-series databases?

They may provide specialised features for:

- Time-based querying.
- Data retention.
- Downsampling.
- Aggregation.
- Compression.
- Time-window analysis.

Example:

InfluxDB

Cassandra can also store time-series data when the partition design, retention strategy and access patterns are suitable.

But a dedicated time-series database may provide more convenient specialised analytical features.

---

# 9. Search-Oriented Databases

Search systems are designed to retrieve information based on search terms, relevance and indexed content.

Example:

OpenSearch

Imagine a shopping website.

User searches:

```text
"wireless headphones with noise cancellation"
```

The system may need:

- Full-text search.
- Tokenisation.
- Relevance ranking.
- Fuzzy matching.
- Filters.
- Aggregations.

A traditional Cassandra query is not a direct replacement for a dedicated search engine.

Cassandra can serve as the operational data store while a search engine maintains a search-oriented representation.

This is one example of polyglot persistence.

---

# 🧪 PART 02 — SQL VS NoSQL ARCHITECTURE

# 10. What Is SQL?

SQL stands for Structured Query Language.

It is used to define, query and manipulate data in relational database systems.

Example:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

SQL is declarative.

You describe what data you want. The database's query planner determines how to retrieve it.

# 11. What Is NoSQL?

NoSQL is a broad category of non-relational database technologies.

It does not mean that every NoSQL database has the same architecture.

Different NoSQL systems may use:

- Documents.
- Key-value pairs.
- Wide-column structures.
- Graphs.

Some NoSQL databases support SQL-like query languages. Others expose APIs or specialised query languages.

Cassandra Query Language (CQL) looks similar to SQL, but Cassandra is not a conventional relational database.

## 11.1 SQL vs NoSQL

| Feature | Relational SQL systems | NoSQL systems |
|---|---|---|
| Data model | Relational tables | Varies |
| Schema | Usually explicitly defined | Depends on technology |
| Relationships | Joins and constraints | Often application/model specific |
| Query model | SQL | Varies by product |
| Transactions | Commonly central | Varies by product |
| Scaling | Vertical and horizontal approaches | Often designed around distributed scaling |
| Data duplication | Often minimised through normalisation | Often accepted for access efficiency |
| Best fit | Structured relationships and transactions | Varies by workload |

### Important correction

Never memorise:

```text
SQL = slow
NoSQL = fast
```

This is incorrect.

Performance depends on:

- Data structure.
- Query design.
- Indexes.
- Hardware.
- Network.
- Concurrency.
- Data volume.
- Configuration.
- Workload.

A properly designed PostgreSQL database can outperform a poorly designed Cassandra application.

Engineering is not a fan club. 😂

---

# 12. Normalisation vs Denormalisation

This is a major difference in data modelling philosophy.

## 12.1 What is normalisation?

Normalisation organises relational data to reduce unnecessary duplication and improve integrity.

Suppose:

```text
STUDENT TABLE

ID   NAME    COURSE
1    Aman    CSE
2    Priya   CSE
3    Rahul   IT
```

The course name repeats.

A more normalised structure might be:

```text
STUDENTS

ID   NAME   COURSE_ID
1    Aman   10
2    Priya  10
3    Rahul  20

COURSES

ID   COURSE_NAME
10   CSE
20   IT
```

Now course information is stored separately.

This can reduce duplication and make updates more consistent.

## 12.2 What is denormalisation?

Denormalisation intentionally duplicates or combines data to make specific read patterns more efficient.

Example:

```text
USER_PROFILE

USER_ID   NAME    COURSE
101       Aman    CSE
102       Priya   IT
```

The course information may be duplicated into another table if an application needs it frequently without performing a join.

## 12.3 Why is denormalisation common in Cassandra?

Cassandra is designed around known query patterns.

Suppose an application needs:

1. Find all events for a user.
2. Find all events of a particular type for a user.

Instead of expecting a relational-style join, you may create separate query-oriented tables.

```text
TABLE 1: EVENTS_BY_USER

Partition key: user_id
Clustering: event_time
```

```text
TABLE 2: EVENTS_BY_USER_AND_TYPE

Partition key: (user_id, event_type)
Clustering: event_time
```

This duplicates some information but makes each query align with a designed table.

### The trade-off

```text
NORMALISATION
      |
      ▼
LESS DUPLICATION
      |
      ▼
RELATIONSHIP-BASED QUERIES


DENORMALISATION
      |
      ▼
MORE DUPLICATION
      |
      ▼
QUERY-OPTIMISED ACCESS
```

Denormalisation creates additional responsibilities:

- Updating multiple tables.
- Handling partial failures.
- Maintaining consistency between copies.
- Managing storage overhead.
- Designing idempotent writes.

It is not free performance.

---

# 13. Vertical Scaling vs Horizontal Scaling

Another critical architecture concept.

## 13.1 Vertical scaling

Vertical scaling means increasing the resources of one machine.

For example:

```text
BEFORE

CPU: 4 cores
RAM: 8 GB
STORAGE: 500 GB

          |
          ▼

AFTER

CPU: 16 cores
RAM: 64 GB
STORAGE: 2 TB
```

This is also called scaling up.

Advantages:

- Simple architecture.
- Fewer distributed-system concerns.
- Can improve performance without application-level sharding.

Limitations:

- Hardware has upper limits.
- Larger machines may cost more.
- A single-machine failure can remain a major availability risk.

## 13.2 Horizontal scaling

Horizontal scaling means adding more machines.

```text
            APPLICATION
                 |
          DISTRIBUTED CLUSTER
                 |
      ┌──────────┼──────────┐
      ▼          ▼          ▼
    NODE 1     NODE 2     NODE 3
      |          |          |
    DATA       DATA       DATA
```

Advantages:

- More aggregate capacity.
- Can distribute data and workload.
- Can improve fault tolerance with suitable replication and topology.

Challenges:

- Network communication.
- Replica coordination.
- Data distribution.
- Repair.
- Failure detection.
- Operational complexity.

## 13.3 Cassandra scaling

Cassandra is designed for horizontal scaling.

Adding nodes can increase the cluster's available resources and redistribute token ownership.

However:

**Adding nodes does not automatically guarantee linear performance improvement.**

Performance depends on workload distribution, network, storage, compaction, replication, partition design and other bottlenecks.

---

# 🔬 PART 03 — CASSANDRA VS OTHER DATABASES

# 14. Understand the Cassandra Architecture First

Before comparing Cassandra, understand its architectural identity.

## 14.1 Peer-to-peer architecture

Cassandra uses a peer-to-peer cluster architecture.

```text
               CLIENT
                  |
                  ▼
               NODE A
             /    |    \
            /     |     \
           ▼      ▼      ▼
        NODE B  NODE C  NODE D
           \      |      /
            \     |     /
             PEER NETWORK
```

Each node can participate in coordinating requests.

There is no traditional single master that must process all ordinary writes.

## 14.2 Partition-based distribution

A partition key determines the token used to distribute a partition across the cluster.

Conceptually:

```text
USER ID
   |
   ▼
PARTITION KEY
   |
   ▼
TOKEN GENERATION
   |
   ▼
TOKEN RING
   |
   ▼
REPLICA PLACEMENT
   |
   ▼
DISTRIBUTED STORAGE
```

## 14.3 Replication

Replication stores copies of data on multiple nodes.

Suppose:

```text
Replication Factor = 3
```

Conceptually, three replicas are maintained for each partition within the configured replication scope.

This helps support availability and fault tolerance.

But replication is not backup.

It does not protect against every accidental deletion, logical corruption or destructive operation.

## 14.4 Tunable consistency

Cassandra allows clients to specify consistency levels for operations.

Examples:

- ONE
- TWO
- THREE
- QUORUM
- ALL
- LOCAL_QUORUM
- EACH_QUORUM

The correct consistency level depends on replication topology and application requirements.

For example, in a single data centre with RF=3:

```text
QUORUM = floor(3 / 2) + 1
       = 2
```

This means two replicas must respond successfully for that quorum operation.

It does not mean that every possible concurrency scenario becomes serialisable.

## 14.5 Storage architecture

Cassandra uses an LSM-tree-oriented storage architecture.

Simplified write path:

```text
APPLICATION WRITE
       |
       ▼
COMMIT LOG
       |
       ▼
MEMTABLE
       |
       ▼
SSTABLE FLUSH
       |
       ▼
COMPACTION
```

This architecture supports efficient write handling but introduces compaction and read-amplification considerations.

These concepts were studied in Level 03.

---

# 15. Cassandra vs PostgreSQL

Let's compare two different database philosophies.

## 15.1 PostgreSQL identity

PostgreSQL is a powerful open-source relational database.

Its strengths include:

- SQL.
- Rich relational queries.
- Joins.
- Transactions.
- Constraints.
- Indexes.
- JSON and JSONB support.
- Extensions.
- Advanced query planning.

## 15.2 Cassandra identity

Cassandra focuses on distributed, partition-oriented workloads.

Its strengths include:

- Horizontal distribution.
- Replication.
- High-throughput workload designs.
- Multi-node availability.
- Predictable query-oriented data modelling.

## 15.3 Architecture comparison

| Dimension | PostgreSQL | Cassandra |
|---|---|---|
| Database family | Relational | Wide-column |
| Data model | Tables and relationships | Partitions and clustering |
| Query language | SQL | CQL |
| Joins | Supported | No general relational joins |
| Transactions | Rich ACID transactions | Different distributed consistency and lightweight transaction mechanisms |
| Data modelling | Relationship and integrity oriented | Query-driven |
| Scaling | Vertical and horizontal architectures | Designed for horizontal distribution |
| Replication | Streaming and logical replication options | Distributed replica placement |
| Consistency | Transaction and isolation guarantees | Tunable consistency levels |
| Typical strength | Complex relational workloads | Distributed query-driven workloads |

### When PostgreSQL may be a better choice

Imagine an online banking application.

You need:

- Account records.
- Transaction history.
- Referential integrity.
- Complex queries.
- Multi-row transaction processing.
- Strict business rules.

A relational database may be a natural starting point.

### When Cassandra may be a better choice

Imagine a global IoT platform.

You need:

- Continuous event ingestion.
- Data distributed across many nodes.
- Large-scale partition-oriented queries.
- High availability.
- Time-based access patterns.

Cassandra may be a strong candidate if its consistency and query limitations match the requirements.

### Engineering conclusion

Neither is universally better.

The correct question is:

> Which architecture satisfies the application's requirements with acceptable complexity and cost?

---

# 16. Cassandra vs MySQL

MySQL is a widely used relational database.

It is common in:

- Web applications.
- E-commerce systems.
- Content platforms.
- Business applications.
- Transaction-oriented systems.

## Comparison

| Dimension | MySQL | Cassandra |
|---|---|---|
| Data model | Relational | Wide-column |
| Queries | SQL | CQL |
| Joins | Supported | No general joins |
| Schema | Table-oriented | Query-driven table design |
| Transactions | ACID support in InnoDB | Distributed consistency model |
| Distribution | Replication and sharding architectures | Native distributed cluster architecture |
| Data access | Flexible relational queries | Designed query patterns |
| Scaling | Multiple approaches | Horizontal distribution is central |

### Example

A product order system might require:

```text
ORDER
  |
  ├── CUSTOMER
  |
  ├── PRODUCTS
  |
  └── PAYMENT
```

MySQL can naturally represent and query these relationships.

A high-volume event ingestion system might instead benefit from Cassandra's partition-based architecture.

Again, workload decides.

---

# 17. Cassandra vs MongoDB

This comparison is especially important because both are commonly discussed under NoSQL.

## 17.1 MongoDB

MongoDB stores documents.

Example:

```json
{
  "_id": 101,
  "name": "Aman",
  "course": "CSE",
  "skills": ["C", "Python", "Java"]
}
```

## 17.2 Cassandra

Cassandra stores partition-oriented rows.

Example:

```sql
CREATE TABLE students_by_id (
    student_id INT PRIMARY KEY,
    name TEXT,
    course TEXT
);
```

## 17.3 Comparison

| Dimension | MongoDB | Cassandra |
|---|---|---|
| Family | Document | Wide-column |
| Data structure | BSON documents | Partitioned rows |
| Primary design | Document modelling | Query-driven partition modelling |
| Distribution | Sharding | Token-based distribution |
| Replication | Replica sets | Replication strategies |
| Query model | Rich document queries | CQL with partition-oriented access |
| Relationships | Embedding/referencing | Query-oriented table design |
| Transactions | Multi-document transactions supported | Lightweight transactions for specific conditional operations |
| Strength | Flexible document workloads | Distributed partition-oriented workloads |

### Example: User profile system

Suppose:

```json
{
  "user_id": 101,
  "name": "Aman",
  "skills": [
    "Python",
    "C++",
    "SQL"
  ],
  "projects": [
    "Chat Application",
    "Fake News Detector"
  ]
}
```

MongoDB may be a natural fit when the user profile is retrieved and updated as a document.

### Example: Event history

Suppose millions of devices continuously send events.

```text
DEVICE 101 → EVENT
DEVICE 102 → EVENT
DEVICE 103 → EVENT
DEVICE 104 → EVENT
```

Cassandra may be a candidate when the access patterns are predictable and distributed write throughput is important.

### Important lesson

NoSQL does not mean all NoSQL databases are interchangeable.

MongoDB and Cassandra solve different data-access problems.

---

# 18. Cassandra vs Redis

Redis and Cassandra are very different technologies.

## Redis

Redis is an in-memory data structure store with persistence and distributed capabilities.

## Cassandra

Cassandra is a distributed wide-column database with an LSM-tree-based storage engine.

### Comparison

| Dimension | Redis | Cassandra |
|---|---|---|
| Core identity | In-memory data structure store | Distributed wide-column database |
| Main access model | Key-based data structures | Partition-based CQL queries |
| Data structures | Strings, hashes, lists, sets, sorted sets, streams, etc. | Rows, columns, partitions |
| Typical use | Cache, sessions, counters | Distributed operational data |
| Persistence | Configurable persistence mechanisms | Persistent distributed storage |
| Scaling | Deployment-dependent clustering and replication | Peer-to-peer distributed cluster |
| Workload | Low-latency key/data-structure operations | Large distributed query-driven workloads |

### Practical scenario

A shopping application may use:

```text
REDIS
  └── Session cache
  └── Rate limits
  └── Frequently accessed product cache

CASSANDRA
  └── Large-scale user activity history
  └── Distributed event records
```

This is an example of using multiple databases for different responsibilities.

It also introduces cache invalidation and consistency concerns.

---

# 19. Cassandra vs HBase

Both are wide-column distributed database technologies, but their architectures differ.

## HBase

Apache HBase is built on the Hadoop ecosystem and commonly uses HDFS for underlying storage.

## Cassandra

Cassandra uses its own distributed storage and replication architecture.

### Comparison

| Dimension | HBase | Cassandra |
|---|---|---|
| Family | Wide-column | Wide-column |
| Architecture | HBase cluster with RegionServers and HMaster | Peer-to-peer |
| Storage | Commonly HDFS-backed | Local SSTable-based storage |
| Coordination | Hadoop ecosystem and deployment coordination | Gossip and distributed peer communication |
| Data distribution | Regions | Token ranges and partitions |
| Replication | HDFS and HBase deployment mechanisms | Cassandra replica placement |
| Query interface | HBase APIs and ecosystem tools | CQL |
| Typical strength | Hadoop-integrated large-scale data access | Distributed operational workloads |

Neither is automatically better.

The surrounding ecosystem and operational requirements matter.

---

# 20. Cassandra vs Neo4j

Neo4j is a graph database.

Cassandra is a wide-column database.

| Dimension | Neo4j | Cassandra |
|---|---|---|
| Data model | Nodes and relationships | Partitions and rows |
| Main strength | Relationship traversal | Partition-oriented distributed access |
| Query language | Cypher | CQL |
| Typical workload | Graph traversal | High-scale distributed queries |
| Data access | Relationship-oriented | Known partition/query patterns |

### Example

If the core question is:

> Find all people connected to Aman through three relationship levels.

A graph database may be a better fit.

If the core question is:

> Retrieve all events for user 101 ordered by event time.

Cassandra may be a more natural candidate.

---

# 21. Cassandra vs InfluxDB

InfluxDB is designed for time-series workloads.

Cassandra can also store time-series information.

But their design priorities differ.

| Dimension | InfluxDB | Cassandra |
|---|---|---|
| Family | Time-series database | Wide-column database |
| Main focus | Time-series operations | Distributed query-driven storage |
| Data access | Time-oriented queries | Partition-oriented queries |
| Retention | Time-series retention capabilities | TTL and compaction strategies |
| Aggregation | Time-series analytical features | Query and application design dependent |
| Typical use | Monitoring and sensor data | Distributed events and operational records |

### Example

A monitoring platform might need:

```text
CPU USAGE
MEMORY USAGE
NETWORK LATENCY
DISK I/O
```

If the application requires specialised time-series analysis, a dedicated time-series database may be preferable.

If it requires distributed event storage with known partition-based access patterns, Cassandra may be considered.

---

# 22. Cassandra vs OpenSearch

OpenSearch is a search and analytics engine.

Cassandra is not a full-text search engine.

| Dimension | OpenSearch | Cassandra |
|---|---|---|
| Main purpose | Search and analytics | Distributed operational storage |
| Search | Full-text and relevance-based | Partition-oriented query access |
| Indexing | Search-oriented inverted indexes | Database indexes and query-oriented design |
| Typical use | Product search, logs, document search | Events, activity records, distributed operational data |

### Real application architecture

```text
              APPLICATION
                   |
                   ▼
              DATA INGESTION
                   |
          ┌────────┴────────┐
          ▼                 ▼
      CASSANDRA          OPENSEARCH
          |                 |
     Operational       Search index
        storage        and retrieval
          |                 |
          └────────┬────────┘
                   |
                   ▼
              USER RESULTS
```

This architecture is possible, but now you must handle:

- Data synchronisation.
- Index updates.
- Event delivery.
- Retry mechanisms.
- Duplicate processing.
- Failure recovery.
- Search index rebuilding.

A second database is not free.

---

# 📊 PART 04 — DATABASE COMPARISON MATRIX

# 23. Technology Comparison at a Glance

The following is a conceptual comparison, not a universal benchmark or ranking.

| Database | Family | Strong use-case candidates | Main design consideration |
|---|---|---|---|
| PostgreSQL | Relational | Complex transactional applications | Rich relational queries and integrity |
| MySQL | Relational | Web and transactional applications | Relational data and transactions |
| MongoDB | Document | Flexible document-oriented applications | Document modelling |
| Redis | Key-value/data structures | Caching and low-latency operations | Memory, persistence and workload |
| Cassandra | Wide-column | Distributed operational data | Partition and query design |
| HBase | Wide-column | Hadoop-integrated data workloads | Hadoop ecosystem |
| Neo4j | Graph | Relationship-heavy applications | Graph traversal |
| InfluxDB | Time-series | Metrics and sensor data | Time-series query patterns |
| OpenSearch | Search | Full-text search and analytics | Search indexing and relevance |
| ClickHouse | Columnar analytical | Large-scale analytical queries | OLAP and columnar execution |

## 23.1 Don't confuse OLTP and OLAP

### OLTP — Online Transaction Processing

OLTP systems handle operational transactions.

Examples:

- Place an order.
- Update account details.
- Register a user.
- Record a payment.

Typical characteristics:

- Many small transactions.
- Concurrent users.
- Low-latency operations.
- Correctness and consistency requirements.

### OLAP — Online Analytical Processing

OLAP systems analyse large amounts of historical data.

Examples:

- Revenue by month.
- Sales by region.
- Customer trends.
- Long-term business analysis.

Typical characteristics:

- Large scans.
- Aggregations.
- Historical analysis.
- Complex analytical queries.

### Visualise the difference

```text
OLTP

CUSTOMER
   |
   ▼
PLACE ORDER
   |
   ▼
UPDATE RECORD
   |
   ▼
TRANSACTION COMPLETE


OLAP

MILLIONS OF RECORDS
        |
        ▼
     ANALYSIS
        |
        ▼
   AGGREGATION
        |
        ▼
 BUSINESS REPORT
```

Cassandra is generally an operational database, not a general-purpose OLAP replacement.

---

# ⚙️ PART 05 — UNDERSTANDING DISTRIBUTED DATABASE TRADE-OFFS

# 24. What Is a Distributed System?

A distributed system consists of multiple computers communicating over a network to perform a coordinated task.

Imagine a company with offices in:

- Delhi.
- Mumbai.
- Bengaluru.

Each office has computers, but they work together as one larger system.

A distributed database applies a similar idea to data storage and access.

```text
                 APPLICATION
                      |
                NETWORK REQUEST
                      |
        ┌─────────────┼─────────────┐
        ▼             ▼             ▼
     SERVER A      SERVER B      SERVER C
        |             |             |
      DATA A        DATA B        DATA C
        |             |             |
        └─────────────┼─────────────┘
                      |
                DISTRIBUTED SYSTEM
```

## 24.1 Why distribute data?

- Increase available capacity.
- Distribute workloads.
- Improve resilience.
- Support geographically distributed deployments.
- Avoid relying on one machine for all data.

## 24.2 What new problems appear?

Distributed systems introduce:

- Network latency.
- Network partitions.
- Partial failures.
- Replica divergence.
- Clock and timestamp considerations.
- Coordination overhead.
- Data repair.
- Operational complexity.

In a single machine, communication between components may be local.

In a distributed system, network communication can fail independently.

This is a fundamental difference.

---

# 25. CAP Theorem

CAP is one of the most discussed concepts in distributed database engineering.

CAP stands for:

- Consistency.
- Availability.
- Partition tolerance.

## 25.1 Consistency

In the CAP context, consistency refers to the behaviour of reads and writes during a distributed operation, commonly discussed in terms of linearizability.

It is not identical to every database's consistency terminology.

## 25.2 Availability

Every request received by a non-failing node receives a response, though the response may not contain the most recent write.

## 25.3 Partition tolerance

The system continues operating despite communication failures that split nodes into groups unable to communicate with one another.

## 25.4 The network partition problem

Imagine:

```text
          NODE A
             |
             X
       NETWORK FAILURE
             X
             |
          NODE B
```

Node A and Node B cannot communicate.

What should the system do?

- Refuse certain operations to preserve stronger consistency?
- Continue responding despite potentially divergent information?

This is the central CAP trade-off during a partition.

### Important correction

CAP does not say:

```text
Choose any two forever:
C + A
C + P
A + P
```

In a distributed system that experiences a network partition, the design must make trade-offs between consistency and availability for affected operations.

When there is no partition, different guarantees and behaviours may be possible.

### Cassandra and CAP

Cassandra is often discussed as an AP-oriented database because of its availability-oriented distributed design.

However, this label is incomplete.

Cassandra supports tunable consistency levels and different operation behaviours.

You must evaluate the actual consistency level, replication topology and failure scenario.

**Do not simply memorise "Cassandra = AP" and stop thinking.**

---

# 26. What Is Strong Consistency?

Strong consistency commonly refers to guarantees under which reads observe writes according to a defined ordering, often linearizability.

Imagine:

```text
USER A WRITES:
Balance = ₹5000

USER B READS:
Balance = ?
```

A strongly consistent system may provide guarantees that prevent User B from observing an older value after the relevant write has completed, subject to the system's precise consistency model.

Strong consistency can require coordination.

Coordination may increase latency or reduce availability during certain failures.

## 26.1 Eventual consistency

Eventual consistency allows replicas to temporarily disagree, with the expectation that they converge if updates stop and reconciliation succeeds.

```text
TIME 1

NODE A = 100
NODE B = 90
NODE C = 90

       |
       ▼

REPLICATION / RECONCILIATION

       |
       ▼

TIME 2

NODE A = 100
NODE B = 100
NODE C = 100
```

This is a simplified conceptual illustration.

Actual convergence depends on the database's replication, conflict-resolution and repair mechanisms.

## 26.2 Tunable consistency in Cassandra

Cassandra allows consistency levels to be selected per operation.

For a simple single-DC example with RF=3:

| Consistency level | Required responses |
|---|---:|
| ONE | 1 |
| TWO | 2 |
| THREE | 3 |
| QUORUM | 2 |
| ALL | 3 |

These values assume the relevant replication scope contains three replicas.

The required number differs when RF or the consistency level changes.

### Quorum formula

```text
QUORUM = floor(RF / 2) + 1
```

For RF=3:

```text
QUORUM = floor(3 / 2) + 1
       = 2
```

For RF=5:

```text
QUORUM = floor(5 / 2) + 1
       = 3
```

### Read/write intersection

For a simple single-replica-set model:

```text
W + R > RF
```

Where:

- W = number of replica acknowledgements for write.
- R = number of replica responses for read.
- RF = replication factor.

This can establish replica-set intersection under the model's assumptions.

It is not a universal guarantee of linearizability or serialisable transactions.

Cassandra also has timestamps, concurrent writes, repair and topology-specific behaviour to consider.

---

# 27. What Is Durability?

Durability means protecting committed data against failures covered by the database's guarantees and configuration.

For example:

```text
CLIENT SENDS WRITE
        |
        ▼
DATABASE ACKNOWLEDGES
        |
        ▼
MACHINE RESTARTS
        |
        ▼
DATA MUST SURVIVE
```

The exact durability guarantee depends on:

- Commit-log configuration.
- Replication.
- Storage hardware.
- Filesystem behaviour.
- Acknowledgement conditions.
- Backup and recovery procedures.

Replication and backup solve different problems.

```text
REPLICATION
  → Multiple live copies

BACKUP
  → Recoverable historical copy

DISASTER RECOVERY
  → Restore service and data after serious failure
```

---

# 28. What Is Polyglot Persistence?

Polyglot persistence means using multiple database technologies within one application or system.

Example:

```text
                  E-COMMERCE SYSTEM
                         |
          ┌──────────────┼──────────────┐
          ▼              ▼              ▼
      POSTGRESQL       REDIS        CASSANDRA
          |              |              |
       ORDERS         CACHE        ACTIVITY LOGS
          |              |              |
          └──────────────┼──────────────┘
                         |
                         ▼
                     OPENSEARCH
                         |
                         ▼
                   PRODUCT SEARCH
```

Why use multiple databases?

Because different workloads have different requirements.

But this architecture introduces:

- More infrastructure.
- More monitoring.
- More backups.
- More security policies.
- More operational expertise.
- Data synchronisation challenges.
- More complex failure handling.

### Engineering rule

Use another database only when its benefits justify its additional operational cost.

---

# 🧠 PART 06 — WORKLOAD-BASED DATABASE SELECTION

# 29. What Is a Workload?

A workload is the actual pattern of operations performed by an application.

It includes:

- Reads.
- Writes.
- Updates.
- Deletes.
- Query complexity.
- Data volume.
- Request rate.
- Concurrency.
- Data growth.
- Latency expectations.

A database cannot be evaluated properly without understanding its workload.

## 29.1 Read-heavy workload

An application performs far more reads than writes.

Example:

```text
READS  = 950,000
WRITES = 50,000
```

Illustrative ratio:

```text
95% reads
5% writes
```

Possible requirements:

- Efficient retrieval.
- Indexing.
- Caching.
- Read replicas.
- Predictable latency.

Possible candidates include relational databases, document databases or key-value stores depending on query patterns.

## 29.2 Write-heavy workload

An application receives a large number of writes.

Example:

```text
READS  = 100,000
WRITES = 900,000
```

Possible requirements:

- High ingestion throughput.
- Efficient write paths.
- Partition distribution.
- Storage management.
- Backpressure handling.

Cassandra may be a strong candidate for suitable distributed write-heavy workloads.

But a write-heavy workload alone does not automatically make Cassandra the best choice.

## 29.3 Mixed workload

A system performs substantial reads and writes.

Examples:

- E-commerce.
- Social media.
- Financial platforms.
- Enterprise applications.

You must understand which operations are most important and what consistency each requires.

---

# 30. Workload Classification

| Workload | Example | Potential database candidates |
|---|---|---|
| Transactional | Order processing | PostgreSQL, MySQL |
| Document-oriented | User profiles | MongoDB |
| Key-value | Sessions and cache | Redis |
| Distributed event ingestion | IoT events | Cassandra |
| Relationship traversal | Social graph | Neo4j |
| Time-series | Sensor metrics | InfluxDB |
| Full-text search | Product search | OpenSearch |
| Analytical processing | Large historical reports | ClickHouse |

These are candidate mappings, not exclusive rules.

---

# 31. Latency vs Throughput

Two terms that engineers must never confuse.

## 31.1 Latency

Latency measures how long an operation takes.

Example:

```text
REQUEST SENT
     |
     ▼
DATABASE PROCESSES
     |
     ▼
RESPONSE RECEIVED

TOTAL = 20 milliseconds
```

## 31.2 Throughput

Throughput measures how many operations a system completes within a unit of time.

Example:

```text
1 second

1000 requests completed

Throughput = 1000 operations/second
```

## 31.3 High throughput does not guarantee low latency

Imagine a system processes 100,000 operations per second.

But some requests take several seconds.

The system may have high aggregate throughput and still deliver poor tail latency.

This is why engineers measure both.

---

# 32. Percentile Latency

Average latency does not tell the entire story.

Suppose 100 requests produce these simplified results:

```text
Most requests: 10 ms
Some requests: 100 ms
Few requests: 1000 ms
```

Average latency may hide the slow requests.

Percentiles help us understand the distribution.

| Metric | Meaning |
|---|---|
| P50 | 50% of requests completed at or below this latency |
| P90 | 90% completed at or below this latency |
| P95 | 95% completed at or below this latency |
| P99 | 99% completed at or below this latency |

Example:

```text
P50 = 10 ms
P95 = 80 ms
P99 = 300 ms
```

This means:

- Half of requests complete in 10 ms or less.
- 95% complete in 80 ms or less.
- 99% complete in 300 ms or less.

The slowest 1% may take longer than 300 ms.

### Why is P99 important?

Large applications may serve millions of requests.

Even a small percentage of slow requests can affect thousands of users.

---

# 33. Availability vs Reliability

These terms are related but different.

## Availability

How often a service is usable and accessible according to its defined measurement.

## Reliability

The probability that a system performs correctly over a period under specified conditions.

A service can be reachable but still return incorrect results.

Therefore:

```text
AVAILABLE ≠ ALWAYS CORRECT
```

## 33.1 Availability calculation

A simplified availability formula:

```text
Availability =
      Uptime
  -------------------
  Uptime + Downtime
```

Example:

```text
Uptime   = 99 hours
Downtime = 1 hour

Availability = 99 / 100
             = 99%
```

Availability targets must be defined with a measurement window and clear service boundaries.

---

# 34. Scalability vs Elasticity

### Scalability

The system's ability to handle increasing workload by increasing resources.

### Elasticity

The ability to dynamically adjust resources as demand changes.

Example:

```text
NORMAL LOAD
    |
    ▼
3 NODES

HIGH LOAD
    |
    ▼
6 NODES

LOW LOAD
    |
    ▼
3 NODES
```

Cassandra can scale horizontally, but adding and removing nodes requires careful operational procedures.

Do not assume a production cluster can be resized without planning.

---

# 🔧 PART 07 — DATABASE SELECTION FRAMEWORK

# 35. The Seven-Step Selection Method

Whenever someone asks you:

> "Which database should we use?"

Follow this process.

## Step 1 — Understand the application

Ask:

- What does the application do?
- Who uses it?
- What data is stored?
- What operations are performed?
- What is the expected growth?

## Step 2 — Identify query patterns

Write down actual queries.

Example:

```text
Q1: Get user profile by user ID.
Q2: Get all events for a user.
Q3: Find products by name.
Q4: Generate monthly revenue report.
Q5: Transfer money between accounts.
```

These queries may require different data-access capabilities.

## Step 3 — Measure workload characteristics

Identify:

- Reads per second.
- Writes per second.
- Concurrent clients.
- Dataset size.
- Growth rate.
- Latency target.
- Availability target.

## Step 4 — Identify consistency requirements

Ask:

- Can the application tolerate temporarily stale data?
- Does it require strict transaction guarantees?
- Are operations conditional?
- Is cross-record atomicity required?
- What happens during a network partition?

## Step 5 — Shortlist database candidates

Choose technologies based on actual requirements.

Example:

```text
REQUIREMENT: RELATIONAL TRANSACTIONS
       |
       ▼
SHORTLIST: PostgreSQL / MySQL

REQUIREMENT: DISTRIBUTED EVENT STORAGE
       |
       ▼
SHORTLIST: Cassandra / OTHER CANDIDATES
```

## Step 6 — Test candidates

Run realistic tests.

Do not select based on marketing claims or one benchmark screenshot.

## Step 7 — Document the decision

Create an Architecture Decision Record (ADR).

Explain:

- What was selected?
- Why was it selected?
- Which alternatives were considered?
- What trade-offs were accepted?
- What risks remain?

---

# 36. Weighted Database Evaluation

You can score candidate technologies using a transparent evaluation matrix.

Suppose an application has these priorities:

| Criterion | Weight |
|---|---:|
| Scalability | 25 |
| Availability | 20 |
| Query suitability | 20 |
| Consistency | 15 |
| Operational simplicity | 10 |
| Cost | 10 |
| **Total** | **100** |

Each database receives a score from 1 to 5 for every criterion.

Formula:

```text
Weighted Score =
SUM(weight × rating) / SUM(weights)
```

Example Python:

```python
criteria = {
    "scalability": 25,
    "availability": 20,
    "query_suitability": 20,
    "consistency": 15,
    "operations": 10,
    "cost": 10
}

ratings = {
    "scalability": 5,
    "availability": 5,
    "query_suitability": 3,
    "consistency": 3,
    "operations": 2,
    "cost": 3
}

total_weight = sum(criteria.values())

weighted_score = sum(
    criteria[key] * ratings[key]
    for key in criteria
) / total_weight

print("Weighted score:", weighted_score)
```

### Important warning

A weighted score is a decision-support tool, not scientific proof.

Scores depend on assumptions and evaluator judgement.

A database with a higher total score may still be unacceptable if it fails a mandatory requirement.

For example, if a system requires a transaction guarantee that a candidate cannot provide, a high scalability score does not compensate for that failure.

Use mandatory constraints before weighted scoring.

---

# 🧪 PART 08 — PRACTICAL ENGINEERING LABS

# 37. Lab Environment

Recommended tools:

| Tool | Purpose |
|---|---|
| Docker | Run isolated databases |
| PostgreSQL | Relational comparison |
| MongoDB | Document comparison |
| Redis | Key-value comparison |
| Cassandra | Wide-column comparison |
| Python | Workload simulation |
| Jupyter | Data analysis |
| Git | Version control |
| Prometheus | Metrics |
| Grafana | Visualisation |
| YCSB | Workload benchmarking |

Official resources:

- [Apache Cassandra Documentation](https://cassandra.apache.org/doc/latest/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [MongoDB Documentation](https://www.mongodb.com/docs/)
- [Redis Documentation](https://redis.io/docs/)
- [Apache HBase Documentation](https://hbase.apache.org/book.html)
- [Neo4j Documentation](https://neo4j.com/docs/)
- [InfluxDB Documentation](https://docs.influxdata.com/)
- [OpenSearch Documentation](https://docs.opensearch.org/)
- [YCSB GitHub Repository](https://github.com/brianfrankcooper/YCSB)

Use current documentation for the exact versions installed in your lab.

---

# 38. LAB 01 — Understand Different Database Models

### Objective

Understand how the same information is represented by different database families.

Use this student record:

```json
{
  "id": 101,
  "name": "Aman",
  "course": "CSE",
  "skills": ["C", "Python", "Java"]
}
```

### Tasks

1. Represent it as a relational table.
2. Represent it as a MongoDB document.
3. Represent it as Redis key-value entries.
4. Design a Cassandra table.
5. Explain which model makes sense for which query.

### Expected learning

You should understand that the same business entity can be represented differently depending on the database model and workload.

---

# 39. LAB 02 — Relational JOIN vs Cassandra Query Design

### Scenario

An application needs:

1. Student profile by ID.
2. All events for a student.
3. Events by type for a student.

### Tasks

1. Design relational tables.
2. Write SQL queries using JOIN where appropriate.
3. Design Cassandra query-specific tables.
4. Compare read paths.
5. Identify duplication introduced by Cassandra modelling.

### Deliverable

Create:

```text
lab-02/
├── relational-schema.sql
├── relational-queries.sql
├── cassandra-schema.cql
└── comparison.md
```

---

# 40. LAB 03 — Understand Key-Value Access

### Tasks

1. Store user sessions using Redis.
2. Retrieve a session by key.
3. Apply expiration.
4. Create a simple counter.
5. Explain why this is different from Cassandra's partition-based data model.

---

# 41. LAB 04 — Explore Document Modelling

### Tasks

1. Create student documents.
2. Store nested address information.
3. Store arrays of skills.
4. Query by a selected field.
5. Update a nested field.
6. Compare embedded and referenced structures.

---

# 42. LAB 05 — Cassandra Query-Driven Modelling

Create:

```sql
CREATE KEYSPACE evaluation_lab
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};
```

This is a local learning configuration, not a production recommendation.

Create a query-oriented table:

```sql
CREATE TABLE evaluation_lab.events_by_user (
    user_id INT,
    event_time TIMESTAMP,
    event_type TEXT,
    payload TEXT,
    PRIMARY KEY (user_id, event_time)
) WITH CLUSTERING ORDER BY (
    event_time DESC
);
```

Insert sample data:

```sql
INSERT INTO evaluation_lab.events_by_user
(user_id, event_time, event_type, payload)
VALUES
(101, '2026-01-01 10:00:00', 'LOGIN', 'mobile');

INSERT INTO evaluation_lab.events_by_user
(user_id, event_time, event_type, payload)
VALUES
(101, '2026-01-01 10:05:00', 'VIEW', 'dashboard');
```

Retrieve events:

```sql
SELECT *
FROM evaluation_lab.events_by_user
WHERE user_id = 101;
```

### Questions

1. Which field is the partition key?
2. Which field is the clustering column?
3. Why is this query supported efficiently?
4. What happens if we want all events across every user?
5. Would this table be suitable for unlimited events per user?

The last question is important.

An unbounded partition can create serious performance and storage problems.

Real-world designs may use time buckets or other partitioning strategies.

---

# 43. LAB 06 — Compare Read and Write Patterns

Create three hypothetical workloads.

```text
WORKLOAD A
95% READS
5% WRITES

WORKLOAD B
10% READS
90% WRITES

WORKLOAD C
50% READS
50% WRITES
```

### Tasks

1. Describe each workload.
2. Identify important database capabilities.
3. Shortlist two candidate databases for each.
4. Explain your selection.
5. List what needs benchmarking.

Do not invent performance numbers.

---

# 44. LAB 07 — Build a Database Selection Matrix

Create a spreadsheet or Python program comparing:

- PostgreSQL.
- MySQL.
- MongoDB.
- Redis.
- Cassandra.

Evaluate:

- Query flexibility.
- Transactions.
- Scaling architecture.
- Data model.
- Consistency.
- Operational complexity.
- Cost.

Document the assumptions behind every score.

---

# 45. LAB 08 — CAP Scenario Simulation

Create a conceptual distributed cluster:

```text
NODE A ←──────► NODE B
  |                |
  |                |
  └────── X ───────┘
       PARTITION
```

Answer:

1. What happens if Node A receives a write?
2. Can Node B communicate with Node A?
3. Should Node B accept a read?
4. What if the application requires the latest value?
5. What if availability is more important than freshness?

You are not expected to implement a production consensus algorithm in this lab.

The objective is to reason about distributed-system trade-offs.

---

# 46. LAB 09 — Polyglot Persistence Architecture

Design a fictional social media application.

Requirements:

- User profile.
- User session.
- Activity history.
- Full-text post search.
- Relationship graph.

Choose a database for each responsibility.

Draw the architecture.

Explain the data synchronisation strategy.

---

# 47. LAB 10 — Write an Architecture Decision Record

Create:

```text
ADR-001-database-selection.md
```

Use this template:

```markdown
# ADR-001: Database Selection

## Status
Proposed

## Context
Describe the application and requirements.

## Requirements
- Read workload:
- Write workload:
- Data volume:
- Consistency:
- Availability:
- Latency:
- Growth:

## Alternatives
1. PostgreSQL
2. MongoDB
3. Cassandra

## Decision
Selected database:

## Reasons
Explain the decision.

## Trade-offs
List accepted compromises.

## Risks
List technical and operational risks.

## Validation Plan
Describe the benchmarks and tests required.

## Review Conditions
Explain when this decision should be reconsidered.
```

This is an important industry skill.

Engineers should be able to explain not only what they built, but why they built it that way.

---

# 🏭 PART 09 — INDUSTRY CASE STUDIES

# 48. Case Study 01 — Banking Application

### Requirement

A banking platform manages:

- Customer accounts.
- Transactions.
- Account balances.
- Payment records.
- Audit history.

### Questions

1. Is relational modelling useful?
2. Are multi-row transactions important?
3. What consistency guarantees are required?
4. Is Cassandra suitable for the entire system?
5. Could Cassandra be useful for a separate event history workload?

### Discussion

A relational database is a natural candidate for core transactional records and account operations.

Cassandra might be evaluated for separate high-volume activity or event workloads.

The architecture must preserve business correctness.

---

# 49. Case Study 02 — Global IoT Platform

### Requirement

Millions of devices send readings.

```text
DEVICE 1 → 10 EVENTS / SECOND
DEVICE 2 → 10 EVENTS / SECOND
DEVICE 3 → 10 EVENTS / SECOND
...
```

Requirements:

- Distributed ingestion.
- Time-oriented access.
- Large data volume.
- Fault tolerance.
- Horizontal scaling.

### Questions

1. Is Cassandra a suitable candidate?
2. What should the partition key represent?
3. Could device IDs create hot partitions?
4. How would time bucketing help?
5. Is a time-series database also worth evaluating?

### Discussion

Cassandra can be a strong candidate for suitably modelled distributed event ingestion.

However, a time-series database may offer specialised functionality for metrics and temporal analysis.

The correct choice requires workload testing.

---

# 50. Case Study 03 — E-Commerce Application

### Requirement

The application needs:

- Orders.
- Customers.
- Payments.
- Product search.
- Shopping sessions.
- Activity history.

### Possible architecture

```text
                  E-COMMERCE
                       |
      ┌────────────────┼────────────────┐
      ▼                ▼                ▼
  POSTGRESQL         REDIS          OPENSEARCH
      |                |                |
   ORDERS           SESSION         SEARCH
   PAYMENTS         CACHE           PRODUCTS
                       |
                       |
                 CASSANDRA
                       |
                  USER EVENTS
```

This is a possible architecture, not a default recommendation.

### Questions

1. Why use PostgreSQL for orders?
2. Why use Redis for sessions?
3. Why use OpenSearch for product search?
4. Why might Cassandra be used for activity history?
5. What happens if OpenSearch indexing fails?
6. How would the system recover from delayed event delivery?

---

# 51. Case Study 04 — Social Media Platform

### Requirements

- User profiles.
- Posts.
- Likes.
- Comments.
- Followers.
- Activity feeds.

Potential database candidates:

| Feature | Candidate |
|---|---|
| User profiles | PostgreSQL or MongoDB |
| Session cache | Redis |
| Activity history | Cassandra |
| Relationship traversal | Graph database |
| Full-text search | OpenSearch |

### Engineering challenge

One database may not efficiently handle every access pattern.

You must decide whether polyglot persistence is justified.

---

# 52. Case Study 05 — Monitoring Platform

### Requirements

- CPU metrics.
- Memory metrics.
- Network metrics.
- Historical observations.
- Alerts.
- Dashboards.

Potential candidates:

- Time-series database.
- Search and analytics engine.
- Relational metadata store.
- Cassandra for selected distributed event workloads.

### Questions

1. What is the data retention requirement?
2. How frequently are observations written?
3. Are aggregations required?
4. Is historical downsampling required?
5. What latency is expected for dashboards?

---

# 🧑‍💻 PART 10 — CODING CHALLENGES

# 53. Challenge 01 — Workload Classifier

Write a Python program that accepts read and write percentages.

```python
def classify_workload(read_percentage, write_percentage):
    if read_percentage < 0 or write_percentage < 0:
        return "Invalid input"

    if read_percentage + write_percentage != 100:
        return "Percentages must total 100"

    if read_percentage >= 80:
        return "Read-heavy"

    if write_percentage >= 80:
        return "Write-heavy"

    return "Mixed workload"


print(classify_workload(90, 10))
print(classify_workload(10, 90))
print(classify_workload(50, 50))
```

### Improve it

Add:

- Input validation.
- Decimal percentages.
- Workload descriptions.
- Unit tests.

---

# 54. Challenge 02 — Quorum Calculator

Write a program to calculate quorum.

```python
def calculate_quorum(replication_factor):
    if replication_factor <= 0:
        raise ValueError("Replication factor must be positive")

    return replication_factor // 2 + 1


print(calculate_quorum(3))
print(calculate_quorum(5))
print(calculate_quorum(7))
```

Expected:

```text
3 → 2
5 → 3
7 → 4
```

### Improve it

Add a function that checks whether a given read/write response count intersects under the simplified replica-set model.

---

# 55. Challenge 03 — Latency Percentiles

Use Python:

```python
import statistics

latencies = [
    10, 12, 11, 15, 18,
    20, 22, 25, 80, 300
]

print("Average:", statistics.mean(latencies))
print("Median:", statistics.median(latencies))
```

Now implement P95 and P99 using a clearly documented percentile calculation method.

Different percentile algorithms may produce slightly different values for small datasets.

---

# 56. Challenge 04 — Database Score Calculator

Build a Python program that:

1. Accepts evaluation criteria.
2. Accepts weights.
3. Accepts database ratings.
4. Calculates weighted scores.
5. Rejects invalid inputs.
6. Displays a ranking.
7. Displays the assumptions.

Remember: a score does not replace mandatory requirement checks.

---

# 57. Challenge 05 — Query Pattern Analyser

Create a small application that accepts query descriptions:

```text
GET USER BY ID
GET ALL EVENTS FOR USER
SEARCH PRODUCT BY NAME
TRANSFER MONEY
GET ALL FOLLOWERS
```

Classify each operation as:

- Key lookup.
- Relational transaction.
- Document query.
- Graph traversal.
- Full-text search.
- Partition-based query.

Then suggest candidate database families.

Your application should explain its suggestions rather than blindly outputting a database name.

---

# 🧠 PART 11 — ADVANCED ENGINEERING CONCEPTS

# 58. What Is Data Locality?

Data locality means keeping related or frequently accessed data close to where it is processed.

In distributed systems, network communication can become a major source of latency.

Example:

```text
APPLICATION IN INDIA
         |
         ▼
DATABASE NODE IN INDIA
         |
         ▼
LOCAL NETWORK ACCESS
```

Compare:

```text
APPLICATION IN INDIA
         |
         ▼
DATABASE NODE IN ANOTHER REGION
         |
         ▼
CROSS-REGION NETWORK
```

Network distance can affect latency.

Cassandra supports multi-datacenter deployments, but topology, replication and consistency levels must be designed carefully.

---

# 59. What Is Data Locality vs Data Distribution?

These terms are related but different.

- Distribution: where data is placed across machines.
- Locality: how close data is to the workload accessing it.

A database may distribute data across multiple nodes but still produce expensive network access patterns.

A good architecture considers both.

---

# 60. What Is Sharding?

Sharding means splitting a dataset into multiple pieces and distributing those pieces across machines.

Example:

```text
10 MILLION USERS

SHARD 1 → USERS 1–2 MILLION
SHARD 2 → USERS 2–4 MILLION
SHARD 3 → USERS 4–6 MILLION
SHARD 4 → USERS 6–8 MILLION
SHARD 5 → USERS 8–10 MILLION
```

This is a simplified illustration.

Different databases use different partitioning and sharding mechanisms.

Cassandra distributes partitions through its token architecture.

MongoDB supports sharding.

Relational databases can also be sharded through native, extension-based or application-level approaches.

---

# 61. What Is Hot Partitioning?

A hot partition occurs when one partition receives disproportionately high traffic or stores disproportionately large data.

Example:

```text
PARTITION A → 1,000 REQUESTS
PARTITION B → 10 REQUESTS
PARTITION C → 12 REQUESTS
```

Partition A becomes a hotspot.

Possible consequences:

- Uneven resource utilisation.
- Increased latency.
- Reduced throughput.
- Storage imbalance.

### Cassandra example

Suppose every application event uses:

```text
PRIMARY KEY (event_type, event_time)
```

If almost all users generate `LOGIN` events, the `LOGIN` partition may become extremely hot.

A better design may need a more balanced partition key and time bucketing.

Always validate with realistic traffic distributions.

---

# 62. What Is Data Skew?

Data skew means data or requests are distributed unevenly.

Example:

```text
NODE A → 70% workload
NODE B → 15% workload
NODE C → 10% workload
NODE D → 5% workload
```

This can happen even when data is distributed across nodes.

Potential causes:

- Poor partition key selection.
- Uneven access patterns.
- Popular tenants.
- Hot keys.
- Unbalanced data sizes.

Data distribution must be evaluated using actual workload patterns.

---

# 63. What Is Query-Driven Data Modelling?

Traditional relational modelling often begins with entities and relationships.

Cassandra modelling commonly begins with queries.

Example requirements:

```text
Q1: Get all orders for a customer.
Q2: Get an order by order ID.
Q3: Get orders by customer and month.
```

Design tables around these queries.

```text
orders_by_customer
orders_by_id
orders_by_customer_month
```

This may introduce duplicated information.

That duplication is deliberate if it supports required access patterns.

But it must be managed.

---

# 64. What Is an Index?

An index is an additional data structure used to help retrieve records efficiently.

Imagine a book.

Without an index, you may need to scan every page.

With an index, you can jump closer to the required topic.

Relational example:

```sql
CREATE INDEX idx_student_name
ON students(name);
```

Cassandra has its own indexing options, including Storage-Attached Indexes in Cassandra 5.0.

Index suitability depends on:

- Cardinality.
- Query patterns.
- Data distribution.
- Index implementation.
- Version.
- Workload.

Do not assume adding an index automatically improves every query.

---

# 65. What Is Operational Complexity?

A database is not just its query language.

It must also be:

- Deployed.
- Configured.
- Monitored.
- Backed up.
- Secured.
- Upgraded.
- Repaired.
- Recovered.
- Capacity-planned.

Consider:

```text
DATABASE A
Easy deployment
Limited capabilities for requirement

DATABASE B
Excellent workload fit
More complex operations
```

The engineering decision must consider the total cost of ownership.

A technically powerful database may still be a poor choice if the team cannot operate it reliably.

---

# 66. What Is Total Cost of Ownership?

Total cost of ownership (TCO) includes more than infrastructure pricing.

```text
TCO =
Hardware / Cloud
+ Storage
+ Network
+ Licensing
+ Operations
+ Monitoring
+ Backup
+ Engineering time
+ Training
+ Maintenance
```

Example:

A managed database may have a higher monthly infrastructure bill but lower operational overhead.

A self-managed cluster may reduce service costs but require more engineering effort.

Evaluate the full system.

---

# 67. Database Portability and Vendor Lock-In

Vendor lock-in happens when moving from one technology or provider becomes difficult or expensive.

Potential causes:

- Proprietary query features.
- Provider-specific APIs.
- Managed-service integrations.
- Data formats.
- Operational tooling.
- Application dependencies.

A database selection process should consider:

- Export capabilities.
- Migration tooling.
- Data format.
- Application coupling.
- Backup portability.
- Recovery options.

Portability is not always the highest priority, but it should be an explicit decision.

---

# 🔍 PART 12 — PERFORMANCE EVALUATION

# 68. Why Benchmarking Matters

A database may look excellent in a comparison article.

But your workload may behave differently.

Benchmarking answers:

> How does this database perform under the workload that our application actually needs?

## 68.1 Benchmarking metrics

| Metric | Meaning |
|---|---|
| Throughput | Operations completed per unit time |
| Latency | Time taken per operation |
| P50 | Median latency |
| P95 | 95th-percentile latency |
| P99 | 99th-percentile latency |
| CPU utilisation | Processor usage |
| Memory usage | RAM consumption |
| Disk I/O | Storage activity |
| Network throughput | Data transferred over network |
| Error rate | Failed operations |

## 68.2 Fair benchmarking

A valid comparison should control:

- Hardware.
- CPU.
- RAM.
- Storage.
- Network.
- Dataset size.
- Dataset distribution.
- Query mix.
- Concurrency.
- Replication factor.
- Consistency level.
- Cache state.
- Software versions.
- Configuration.
- Client-driver behaviour.

### Bad benchmark

```text
POSTGRESQL
Small dataset
1 node
Warm cache

VS

CASSANDRA
Large dataset
3 nodes
Cold cache
```

This comparison is unfair.

### Better benchmark

```text
SAME WORKLOAD
SAME DATA SIZE
SAME HARDWARE BUDGET
SAME NETWORK CONDITIONS
DOCUMENTED CONFIGURATION
REPEATED TESTS
```

Even then, make sure the workload is valid for each database.

Do not force a relational database to execute an unnatural workload and call the result an objective winner.

---

# 69. Benchmarking Tools

## YCSB

Yahoo Cloud Serving Benchmark is commonly used to evaluate database systems under defined workload patterns.

Repository:

https://github.com/brianfrankcooper/YCSB

## Cassandra Stress

Cassandra provides `cassandra-stress` for workload testing.

Example:

```bash
cassandra-stress help
```

A simple example workload:

```bash
cassandra-stress write n=100000
```

Use a disposable lab environment and understand the tool's configuration before running larger tests.

## JMeter

Apache JMeter can simulate application-level workloads and test request behaviour.

## Prometheus and Grafana

Prometheus collects metrics.

Grafana visualises metrics and dashboards.

These tools help analyse:

- CPU.
- Memory.
- Latency.
- Throughput.
- Errors.
- Disk usage.

---

# 70. Benchmark Result Interpretation

Suppose a hypothetical experiment reports:

| Database | Throughput | P95 latency |
|---|---:|---:|
| Database A | 10,000 ops/s | 25 ms |
| Database B | 12,000 ops/s | 60 ms |
| Database C | 8,000 ops/s | 15 ms |

These are illustrative values, not real benchmark results.

Which is best?

It depends.

If throughput is the highest priority, Database B may deserve attention.

If P95 latency is the highest priority, Database C may deserve attention.

If both matter, Database A might be a better compromise.

But you still need to inspect:

- Error rate.
- Data correctness.
- Cost.
- Resource consumption.
- Durability.
- Availability.
- Operational complexity.

One metric never tells the complete story.

---

# 🧪 PART 13 — RESEARCH AND ENGINEERING THINKING

# 71. How to Read a Database Research Paper

When reading a database paper, do not immediately focus on the abstract's performance claims.

Use this checklist:

1. What problem does the paper solve?
2. What system is being proposed?
3. What assumptions are made?
4. What architecture is used?
5. What workload is tested?
6. Which baseline systems are compared?
7. What hardware is used?
8. What metrics are measured?
9. What limitations are acknowledged?
10. Can the results be reproduced?

## 71.1 Important research topics

Explore:

- Distributed database architecture.
- Replication protocols.
- Consistency models.
- Partitioning.
- Storage engines.
- LSM trees.
- Compaction.
- Transaction processing.
- Distributed coordination.
- Database benchmarking.
- Query optimisation.

## 71.2 Research sources

- [VLDB Conference](https://www.vldb.org/)
- [ACM SIGMOD](https://sigmod.org/)
- [USENIX](https://www.usenix.org/)
- [Google Research](https://research.google/)
- [Apache Cassandra Documentation](https://cassandra.apache.org/doc/latest/)

---

# 72. Architecture Decision Records

An ADR documents an important architectural decision.

Why is this useful?

Imagine six months later someone asks:

> Why did we select Cassandra instead of PostgreSQL?

If your only answer is:

> Because it was popular.

That's not engineering evidence. 😂

An ADR preserves the reasoning.

### Example decision statement

```text
Decision:

We selected Cassandra for the event-ingestion subsystem.

Reason:

The subsystem requires distributed partition-oriented writes,
multi-node replication and known query patterns.

Rejected alternative:

PostgreSQL was considered, but the current workload and
distribution requirements justified evaluating Cassandra.

Accepted trade-offs:

- Query-driven modelling.
- Denormalisation.
- Distributed operational complexity.
- Repair and compaction management.

Validation:

The decision must be supported by realistic benchmarks,
failure testing and capacity analysis.
```

---

# 🏗️ PART 14 — MODULE CAPSTONE PROJECT

# 73. Project: Distributed Database Architecture Evaluation Platform

## 73.1 Project objective

Build a platform that helps engineers evaluate database technologies against application requirements.

This project should not simply recommend Cassandra every time.

It should compare multiple technologies and explain its reasoning.

## 73.2 Real-world problem

A company has an application idea.

The team enters:

- Application type.
- Expected data volume.
- Read/write ratio.
- Query patterns.
- Consistency needs.
- Availability target.
- Latency target.
- Scaling requirements.
- Operational constraints.

The platform produces:

- Candidate database families.
- Technology comparison.
- Weighted scores.
- Mandatory requirement failures.
- Risks.
- Architecture recommendations.
- Benchmark plan.

## 73.3 Proposed architecture

```text
                  USER INTERFACE
                        |
                        ▼
                  REQUIREMENT FORM
                        |
                        ▼
                 WORKLOAD ANALYSER
                        |
                        ▼
                DATABASE CANDIDATES
                        |
             ┌──────────┼──────────┐
             ▼          ▼          ▼
         RELATIONAL   DOCUMENT   WIDE-COLUMN
             |          |          |
             └──────────┼──────────┘
                        |
                        ▼
                EVALUATION ENGINE
                        |
                        ▼
                  SCORE ENGINE
                        |
                        ▼
                 TRADE-OFF ANALYSER
                        |
                        ▼
                 FINAL EVALUATION
                        |
                        ▼
                 REPORT GENERATOR
```

## 73.4 Recommended technology stack

### Backend

- Python.
- FastAPI.
- Pydantic.
- SQLAlchemy where relational persistence is needed.

### Frontend

- React.
- TypeScript.
- Vite.
- Tailwind CSS.

### Storage

For the evaluation platform itself, PostgreSQL or SQLite may be suitable.

The platform should evaluate other databases without requiring every evaluated database to be installed.

### Testing

- Pytest.
- Unit tests.
- Integration tests.
- Input validation tests.

### Documentation

- Markdown.
- Architecture diagrams.
- ADRs.

## 73.5 Project structure

```text
database-evaluation-platform/
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── api/
│   │   │   ├── requirements.py
│   │   │   └── evaluations.py
│   │   │
│   │   ├── models/
│   │   │   ├── requirement.py
│   │   │   └── database.py
│   │   │
│   │   ├── engine/
│   │   │   ├── workload.py
│   │   │   ├── scoring.py
│   │   │   ├── selection.py
│   │   │   └── tradeoffs.py
│   │   │
│   │   └── reports/
│   │       └── generator.py
│   │
│   └── tests/
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── services/
│   │   └── types/
│   │
│   └── package.json
│
├── docs/
│   ├── architecture.md
│   ├── database-comparison.md
│   ├── benchmark-plan.md
│   └── ADR-001.md
│
├── datasets/
│
├── README.md
└── LICENSE
```

## 73.6 Core modules

### Module A — Requirement Collection

Collect application requirements.

Example:

```json
{
  "application_type": "IoT platform",
  "read_percentage": 20,
  "write_percentage": 80,
  "data_volume_gb": 5000,
  "requires_graph_traversal": false,
  "requires_full_text_search": false,
  "requires_relational_transactions": false,
  "horizontal_scaling": true
}
```

### Module B — Workload Classification

Classify:

- Read-heavy.
- Write-heavy.
- Mixed.
- Transactional.
- Analytical.
- Time-series.
- Graph-oriented.
- Search-oriented.

### Module C — Database Catalogue

Store candidate database metadata.

Example:

```python
databases = {
    "PostgreSQL": {
        "family": "Relational",
        "supports_sql": True,
        "supports_joins": True
    },

    "MongoDB": {
        "family": "Document",
        "supports_sql": False,
        "supports_joins": False
    },

    "Cassandra": {
        "family": "Wide-column",
        "supports_sql": False,
        "supports_joins": False
    },

    "Redis": {
        "family": "Key-value",
        "supports_sql": False,
        "supports_joins": False
    }
}
```

This is a simplified educational catalogue, not a complete capability specification.

### Module D — Scoring Engine

Implement weighted scoring.

### Module E — Trade-off Engine

Display:

- Advantages.
- Limitations.
- Operational challenges.
- Consistency considerations.
- Scaling considerations.

### Module F — Report Generator

Generate a report containing:

```text
DATABASE EVALUATION REPORT

Application:
IoT Event Platform

Workload:
Write-heavy

Candidate technologies:
Cassandra
InfluxDB
PostgreSQL

Evaluation:
Query suitability
Scaling
Consistency
Operational complexity
Cost

Decision:
Requires benchmark validation.

Risks:
Partition hotspots
Retention strategy
Cross-region latency

Next steps:
Run realistic tests.
```

## 73.7 Capstone requirements

Your project must:

- Accept structured requirements.
- Validate user inputs.
- Classify workloads.
- Compare at least five database technologies.
- Apply mandatory constraints.
- Calculate transparent weighted scores.
- Display trade-offs.
- Generate a report.
- Store evaluation history.
- Include automated tests.
- Include documentation.
- Explain why a candidate was selected or rejected.

## 73.8 Advanced extensions

After the core version:

1. Add benchmark result import.
2. Add historical comparison.
3. Add cost estimation.
4. Add architecture diagrams.
5. Add database migration risk analysis.
6. Add multi-database architecture recommendations.
7. Add workload simulation.
8. Add confidence and evidence tracking.

Do not present simulated benchmark data as real measured performance.

---

# 🎤 PART 15 — INTERVIEW PREPARATION

# 74. Beginner-Level Questions

### Q1. What is a database?

A database is an organised system for storing, managing and retrieving data.

### Q2. What is DBMS?

DBMS is software that manages databases.

### Q3. What is RDBMS?

A relational database management system stores data using related tables.

### Q4. What is NoSQL?

NoSQL is a broad category of non-relational database technologies.

### Q5. What is a primary key?

A field or combination of fields that uniquely identifies a record.

### Q6. What is a foreign key?

A field that references a key in another table, usually to establish a relationship.

### Q7. What is normalisation?

A method of structuring relational data to reduce unnecessary duplication and improve integrity.

### Q8. What is denormalisation?

Intentionally duplicating or combining data to support particular access patterns.

### Q9. What is Cassandra?

Apache Cassandra is a distributed wide-column database designed for scalable, highly available workloads.

### Q10. What is MongoDB?

MongoDB is a document-oriented database.

---

# 75. Intermediate-Level Questions

### Q11. What is the difference between SQL and NoSQL?

SQL commonly refers to relational database systems using structured queries, while NoSQL includes multiple non-relational data models.

### Q12. What is horizontal scaling?

Adding more machines to increase system capacity.

### Q13. What is vertical scaling?

Increasing the resources of an existing machine.

### Q14. What is replication?

Maintaining multiple copies of data across nodes or locations.

### Q15. What is partitioning?

Dividing data into smaller pieces for storage and access.

### Q16. Why is Cassandra query-driven?

Because its data model is designed around known query patterns and partition-based access.

### Q17. What is a wide-column database?

A database family that organises data using partitioned rows and flexible column-oriented structures.

### Q18. What is polyglot persistence?

Using multiple database technologies within one application or system.

### Q19. What is CAP theorem?

A distributed-system theorem describing the trade-off between consistency and availability during network partitions.

### Q20. What is eventual consistency?

A consistency model in which replicas may temporarily differ but are expected to converge under suitable conditions.

---

# 76. Advanced-Level Questions

### Q21. Why might Cassandra be preferred over PostgreSQL?

For certain distributed, partition-oriented workloads requiring horizontal distribution, replication and high write throughput.

### Q22. Why might PostgreSQL be preferred over Cassandra?

For workloads requiring rich relational queries, joins, constraints and multi-row ACID transactions.

### Q23. Why is Cassandra not a universal replacement for relational databases?

Because its data model, query capabilities and transaction model differ significantly from relational systems.

### Q24. What is a hot partition?

A partition receiving disproportionately high requests or storing disproportionate amounts of data.

### Q25. Why is denormalisation common in Cassandra?

Because tables are designed around query patterns rather than relying on general relational joins.

### Q26. What is data skew?

Uneven distribution of data or workload across system components.

### Q27. Why is benchmark fairness important?

Different hardware, data distributions, configurations and workloads can produce misleading comparisons.

### Q28. What is P99 latency?

The latency value at or below which 99% of measured operations complete.

### Q29. Why is Redis different from Cassandra?

Redis focuses on in-memory data structures and key-based access, while Cassandra is a persistent distributed wide-column database.

### Q30. Can Cassandra and PostgreSQL coexist?

Yes. They can serve different responsibilities within a polyglot persistence architecture.

---

# 77. Scenario-Based Interview Questions

### Q31. You are building a banking system. Would you use Cassandra?

Explain the transactional requirements, data relationships and consistency guarantees before deciding.

### Q32. You are building an IoT ingestion platform. Would you consider Cassandra?

Yes, potentially. Evaluate ingestion rate, partition design, time bucketing, retention and read patterns.

### Q33. Your application needs full-text search. Is Cassandra enough?

Not necessarily. A dedicated search engine may be more appropriate.

### Q34. Your application needs complex graph traversal. What would you evaluate?

A graph database such as Neo4j.

### Q35. Your application needs extremely fast session lookups. What might you consider?

Redis or another suitable key-value system.

### Q36. Your Cassandra cluster has a hot partition. What would you investigate?

Partition key selection, traffic skew, data size, access patterns and time bucketing.

### Q37. A database performs well in a benchmark but poorly in production. Why?

Possible causes include workload mismatch, concurrency, network conditions, data skew, resource contention, cache differences and configuration.

### Q38. Can a higher throughput database always be called faster?

No. Latency, error rate, correctness, resource usage and workload suitability must also be considered.

### Q39. Does replication replace backup?

No. Replication maintains live copies, while backups support recovery from historical or destructive events.

### Q40. How do you justify a database selection?

Use requirements, workload evidence, benchmarks, architectural trade-offs, cost and a documented ADR.

---

# 🧩 PART 16 — KNOWLEDGE CHECK

# 78. Multiple Choice Questions

### 1. Which database family uses tables and relational relationships?

A. Graph  
B. Relational  
C. Key-value  
D. Time-series

**Answer:** B

### 2. MongoDB primarily uses which data model?

A. Documents  
B. Graphs  
C. Key-value only  
D. Relational tables

**Answer:** A

### 3. Cassandra belongs to which database family?

A. Relational  
B. Graph  
C. Wide-column  
D. Search engine

**Answer:** C

### 4. Redis is commonly used for:

A. Graph traversal only  
B. Caching and data-structure operations  
C. Relational joins  
D. Full-text search only

**Answer:** B

### 5. Which database is graph-oriented?

A. Neo4j  
B. Redis  
C. Cassandra  
D. MySQL

**Answer:** A

### 6. What does P99 represent?

A. Average latency  
B. Minimum latency  
C. 99th-percentile latency  
D. Maximum throughput

**Answer:** C

### 7. Which scaling method adds more machines?

A. Vertical  
B. Horizontal  
C. Local  
D. Static

**Answer:** B

### 8. Which is a time-series database candidate?

A. InfluxDB  
B. Neo4j  
C. Redis only  
D. MySQL only

**Answer:** A

### 9. What is denormalisation?

A. Removing all data  
B. Intentionally duplicating or combining data  
C. Deleting indexes  
D. Disabling replication

**Answer:** B

### 10. What is the main purpose of an ADR?

A. Store passwords  
B. Document architectural decisions  
C. Compress data  
D. Execute queries

**Answer:** B

---

# 79. True or False

1. All NoSQL databases use the same architecture.  
   **False**

2. Cassandra supports query-driven data modelling.  
   **True**

3. PostgreSQL cannot scale horizontally in any architecture.  
   **False**

4. Redis can be used for caching.  
   **True**

5. Cassandra is a graph database.  
   **False**

6. P99 latency can reveal slow requests hidden by averages.  
   **True**

7. Replication and backup are identical.  
   **False**

8. A database with the highest throughput is always the best choice.  
   **False**

9. Denormalisation can increase write complexity.  
   **True**

10. Database selection should consider operational complexity.  
    **True**

---

# 📖 PART 17 — GLOSSARY

| Term | Meaning |
|---|---|
| DBMS | Database Management System |
| RDBMS | Relational Database Management System |
| SQL | Structured Query Language |
| NoSQL | Broad category of non-relational databases |
| ACID | Atomicity, Consistency, Isolation, Durability |
| OLTP | Online Transaction Processing |
| OLAP | Online Analytical Processing |
| Partition | Logical data grouping used in distribution |
| Sharding | Dividing data across machines |
| Replication | Maintaining multiple data copies |
| Denormalisation | Intentional data duplication |
| Normalisation | Structured relational data organisation |
| Latency | Time taken by an operation |
| Throughput | Operations completed per unit time |
| P95 | 95th-percentile latency |
| P99 | 99th-percentile latency |
| CAP | Consistency, Availability, Partition tolerance |
| TCO | Total Cost of Ownership |
| ADR | Architecture Decision Record |
| Data skew | Uneven distribution |
| Hot partition | Disproportionately loaded partition |
| Polyglot persistence | Multiple database technologies in one system |
| Data locality | Keeping data close to its workload |
| Workload | Actual pattern of database operations |
| Durability | Persistence of acknowledged data under defined guarantees |

---

# 🎯 PART 18 — MODULE COMPLETION CHECKLIST

Before marking this module complete, verify the following.

## Conceptual understanding

- [ ] I can explain what a database is.
- [ ] I understand relational databases.
- [ ] I understand document databases.
- [ ] I understand key-value databases.
- [ ] I understand wide-column databases.
- [ ] I understand graph databases.
- [ ] I understand time-series databases.
- [ ] I understand search-oriented databases.

## Comparative understanding

- [ ] I can compare Cassandra and PostgreSQL.
- [ ] I can compare Cassandra and MySQL.
- [ ] I can compare Cassandra and MongoDB.
- [ ] I can compare Cassandra and Redis.
- [ ] I can compare Cassandra and HBase.
- [ ] I can compare Cassandra and Neo4j.
- [ ] I can compare Cassandra and InfluxDB.
- [ ] I can compare Cassandra and OpenSearch.

## Engineering understanding

- [ ] I understand ACID.
- [ ] I understand normalisation and denormalisation.
- [ ] I understand vertical and horizontal scaling.
- [ ] I understand CAP theorem.
- [ ] I understand strong and eventual consistency.
- [ ] I understand throughput and latency.
- [ ] I understand P95 and P99.
- [ ] I understand hot partitions and data skew.
- [ ] I understand polyglot persistence.
- [ ] I understand total cost of ownership.

## Practical work

- [ ] I completed the database model comparison lab.
- [ ] I designed Cassandra query-oriented tables.
- [ ] I implemented the quorum calculator.
- [ ] I implemented the workload classifier.
- [ ] I created a database evaluation matrix.
- [ ] I wrote an Architecture Decision Record.
- [ ] I completed the capstone's core functionality.
- [ ] I documented benchmark assumptions and results.

---

# 🚀 PART 19 — WHAT COMES NEXT?

## Level 04 — Evaluate

You have now completed the conceptual foundation of database technology evaluation.

The next modules take this understanding further.

### Module 02 — Workload Engineering and Architecture Selection

You will learn:

- Workload characterisation.
- Read/write patterns.
- OLTP vs OLAP workload analysis.
- Data volume estimation.
- Query-pattern analysis.
- Consistency and availability requirements.
- Capacity estimation.
- Architecture selection.
- Multi-database architecture.
- Workload-to-database mapping.

### Module 03 — Benchmarking and Performance Decision Science

You will learn:

- Benchmark methodology.
- Throughput measurement.
- Latency distributions.
- P50, P95 and P99 analysis.
- Concurrency.
- Resource monitoring.
- YCSB.
- Cassandra Stress.
- Benchmark fairness.
- Performance bottleneck analysis.
- Evidence-based technology decisions.

### Module 04 — Data Modelling Evaluation and Architecture Optimisation

You will learn:

- Partition design evaluation.
- Data distribution.
- Partition size.
- Hot partitions.
- Data skew.
- Query optimisation.
- Indexing decisions.
- Denormalisation trade-offs.
- Architecture optimisation.

### Module 05 — Distributed Database Decision Research

You will learn:

- Distributed database research.
- Consistency models.
- CAP analysis.
- Distributed coordination.
- Research-paper analysis.
- Architecture Decision Records.
- Technical evidence evaluation.

---

# 🏆 FINAL ENGINEERING MINDSET

Before selecting any database, remember this:

```text
                    THE DATABASE DECISION PYRAMID

                         REQUIREMENTS
                              ▲
                              |
                         WORKLOAD
                              ▲
                              |
                       DATA ACCESS PATTERN
                              ▲
                              |
                         ARCHITECTURE
                              ▲
                              |
                       BENCHMARK EVIDENCE
                              ▲
                              |
                      OPERATIONAL REALITY
                              ▲
                              |
                       FINAL DECISION
```

A beginner asks:

> Which database is fastest?

An intermediate engineer asks:

> Which database supports my application's workload?

An advanced engineer asks:

> Which architecture satisfies the workload, consistency, availability, scalability, cost and operational constraints?

A professional database engineer asks:

> What evidence supports this decision, what trade-offs am I accepting, and how will I know when this architecture is no longer suitable?

That last question is the mindset we are building. 🧠

**One final rule:**

Don't become a Cassandra fanboy. Don't become a PostgreSQL fanboy. Don't become a MongoDB fanboy.

Become the engineer who understands all of them, knows their limitations, and selects the right tool for the right problem. 😂💻

**Module 01 — Database Technology Comparison: COMPLETE LEARNING MATERIAL.**

Actual mastery comes after completing the labs, validating the concepts and building the capstone. Reading a README is the beginning of engineering, not the finish line. 🚀
