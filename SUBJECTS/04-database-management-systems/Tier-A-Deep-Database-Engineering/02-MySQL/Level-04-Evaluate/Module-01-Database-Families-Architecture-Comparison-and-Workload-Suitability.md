# MySQL L4 — Module 01 🧠
# Database Families, Architecture Comparison and Workload Suitability

> 🏛️ Tier: A — Deep Database Engineering  
>
> 🎯 Mastery Level: L4 — Evaluate  
>
> 📚 Module: 01 of 05  
>
> 🗄️ Primary Reference: MySQL  
>
> 🔬 Learning Focus: Database families, data models, architecture, workload suitability and technology evaluation.

---

# 1. Welcome to the Database Architecture Museum 🏛️

Imagine that you are building a massive university management system.

Your system must store:

- Student details.
- Teacher details.
- Courses.
- Enrolments.
- Examination results.
- Attendance.
- Notifications.
- Learning recommendations.
- Searchable content.
- Analytics.

Now imagine that someone gives you ten different database technologies.

They ask:

**"Which database should we use?"** 🤔

Before answering, understand something important.

A database is not simply a place where information is stored.

Different database systems organise information differently, access it differently, distribute it differently and optimise for different workloads.

Think of databases as different kinds of buildings.

| Building 🏢 | Database analogy |
|---|---|
| Filing cabinet | Relational database |
| Flexible document archive | Document database |
| Fast-access locker | Key-value database |
| Distributed warehouse | Wide-column database |
| Relationship map | Graph database |
| Similarity-search laboratory | Vector database |
| Analytical library | Columnar database |

You would not store every type of material in the same building.

Likewise, you should not force every application workload into the same database architecture.

## 1.1 Our mission

By the end of this module, you should be able to:

1. Identify major database families.
2. Understand how their data models differ.
3. Understand their architectural differences.
4. Recognise their strengths and limitations.
5. Map application workloads to suitable database families.
6. Compare MySQL with other database technologies.
7. Explain why a technology is appropriate for a particular problem.

---

# 2. First Understand: What Is a Data Model? 🧩

Before learning database families, understand the term **data model**.

A data model describes how information is organised, represented and related inside a database system.

Think of a school.

It contains:

- Students.
- Teachers.
- Subjects.
- Classes.
- Marks.

How should we represent these things?

There are different possibilities.

## 2.1 Relational representation

A relational database organises data into relations, commonly implemented as tables.

Example:

### STUDENTS

| student_id | name | department_id |
|---:|---|---:|
| 101 | Aman | 10 |
| 102 | Rahul | 20 |
| 103 | Priya | 10 |

### DEPARTMENTS

| department_id | department_name |
|---:|---|
| 10 | CSE |
| 20 | ECE |

The relationship between the tables is established through keys.

```text
           STUDENTS
       +----------------+
       | student_id     |
       | name           |
       | department_id  |
       +-------+--------+
               |
               | Foreign Key
               |
               v
          DEPARTMENTS
       +----------------+
       | department_id  |
       | department_name|
       +----------------+
```

This is a natural way to represent structured information with defined relationships.

## 2.2 Document representation

A document database may represent the same student as a document.

```json
{
  "student_id": 101,
  "name": "Aman",
  "department": {
    "id": 10,
    "name": "CSE"
  },
  "subjects": [
    "DBMS",
    "Operating Systems",
    "Computer Networks"
  ]
}
```

Instead of splitting every piece of information across tables, related information may be embedded in a document.

## 2.3 Key-value representation

A key-value database stores values associated with keys.

```text
KEY: student:101

VALUE:
{
  "name": "Aman",
  "department": "CSE"
}
```

The application accesses the value using its key.

## 2.4 Graph representation

A graph database represents entities as nodes and their relationships as edges.

```text
       [Aman]
          |
          | ENROLLED_IN
          |
          v
      [DBMS Course]
          |
          | TAUGHT_BY
          |
          v
       [Teacher]
```

This representation is particularly useful when relationships and traversals are central to the workload.

## 2.5 Vector representation

A vector database stores numerical representations called embeddings.

Example:

```text
"Database management systems"

          |
          v
       EMBEDDING
          |
          v
[0.12, -0.45, 0.81, 0.09, ...]
```

The database can search for vectors that are similar according to a selected distance or similarity measure.

This is useful in semantic search and retrieval systems.

### Important observation 🧠

The same real-world entity can be represented using different data models.

The question is not merely:

"Can this database store the information?"

The more important question is:

"Can this database represent and retrieve the information efficiently while satisfying our requirements?"

---

# 3. The Database Family Tree 🌳

Let's classify the major database families.

```text
                    DATABASE SYSTEMS
                           |
       +-------------------+-------------------+
       |                   |                   |
       v                   v                   v
   RELATIONAL            NoSQL              SPECIALISED
       |                   |                   |
       v                   v                   v
    MySQL              Document             Graph
    PostgreSQL         Key-Value            Vector
    SQLite             Wide-Column          Time-Series
    Oracle             Multi-Model          Columnar
    SQL Server                               Search
                                             Distributed SQL
```

This is a simplified educational classification.

Some systems support multiple data models or workloads, so these categories are not always mutually exclusive.

---

# 4. Relational Databases — The Organised Record Room 🗄️

A relational database organises data into relations, typically represented as tables.

It uses a schema to define the structure of data.

## 4.1 Main characteristics

- Tables.
- Rows.
- Columns.
- Primary keys.
- Foreign keys.
- Constraints.
- SQL.
- Joins.
- Transactions.

## 4.2 Example

Consider an orders table.

```sql
CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    order_date DATETIME NOT NULL
);
```

The table defines a structured representation of orders.

## 4.3 Why relational databases are powerful

They support:

- Structured data.
- Relationships.
- Data integrity constraints.
- Complex SQL queries.
- Transactional workflows.
- Controlled schema evolution.

## 4.4 Major relational databases

### MySQL

MySQL

A widely used relational database.

Important characteristics:

- SQL-based relational model.
- InnoDB transactional storage engine.
- ACID transaction support with InnoDB.
- Replication capabilities.
- Indexing and query optimisation.
- Broad application ecosystem.

Common workloads:

- Web applications.
- E-commerce.
- Learning management systems.
- Business applications.
- Transactional APIs.

### PostgreSQL

PostgreSQL

An advanced open-source relational database.

Important characteristics:

- Strong SQL support.
- MVCC.
- Rich data types.
- JSONB.
- Extensions.
- Advanced indexing.
- Extensibility.
- Powerful query capabilities.

Common workloads:

- Complex transactional systems.
- Enterprise applications.
- Geospatial applications.
- Data-intensive backends.
- Applications requiring extensible relational capabilities.

### SQLite

SQLite

A lightweight embedded database.

Important characteristics:

- Serverless architecture.
- Database stored in a file.
- Minimal administration.
- SQL support.
- ACID transactions.
- Suitable for embedded and local applications.

Common workloads:

- Mobile applications.
- Desktop software.
- Local application storage.
- Prototypes.
- Embedded devices.

SQLite is not simply a smaller MySQL server.

Its architecture and concurrency characteristics are different.

### Oracle Database

Oracle Database

An enterprise-oriented relational database.

Commonly associated with:

- Enterprise transaction processing.
- Large business systems.
- Advanced database administration.
- High-availability configurations.
- Enterprise application ecosystems.

### Microsoft SQL Server

Microsoft SQL Server

A relational database with strong integration into Microsoft's ecosystem.

Commonly used in:

- Enterprise applications.
- Business intelligence.
- Data integration.
- Reporting systems.
- Windows and Azure-oriented environments.

## 4.5 Relational database comparison

| Database | Important strength | Typical consideration |
|---|---|---|
| MySQL | Mature web and transactional ecosystem | Feature and engine behaviour must be evaluated |
| PostgreSQL | Rich SQL and extensibility | More advanced capabilities require careful design |
| SQLite | Simple embedded deployment | Different concurrency and deployment model |
| Oracle | Enterprise database ecosystem | Licensing and operational complexity |
| SQL Server | Microsoft ecosystem integration | Licensing and platform considerations |

These are broad positioning observations, not universal performance rankings.

## 4.6 When should you consider a relational database?

Consider relational systems when:

- Data has clear relationships.
- Constraints are important.
- Transactions matter.
- SQL queries are useful.
- Data consistency is important.
- The workload involves multiple related entities.

Example:

A university system with students, courses, enrolments and examination results is a natural candidate for relational storage.

---

# 5. Document Databases — The Flexible Document Archive 📚

Imagine that every student has a file.

The file contains:

- Personal information.
- Courses.
- Preferences.
- Learning progress.
- Optional metadata.

Different students may have different optional fields.

A document database is designed to store and retrieve document-oriented records.

## 5.1 What is a document?

A document is a structured data object, often represented using JSON-like formats.

Example:

```json
{
  "student_id": 101,
  "name": "Aman",
  "department": "CSE",
  "preferences": {
    "theme": "dark",
    "language": "English"
  },
  "courses": [
    {
      "course_id": 501,
      "title": "Database Systems",
      "progress": 65
    },
    {
      "course_id": 502,
      "title": "Operating Systems",
      "progress": 40
    }
  ]
}
```

The document contains nested information.

## 5.2 Why document databases exist

Relational systems commonly represent related entities through multiple tables and joins.

Document systems can embed related information into a single document.

This may make particular read patterns simpler.

But embedding everything is not always a good design.

Large duplicated documents can create update complexity and consistency problems.

## 5.3 MongoDB

MongoDB

MongoDB is a popular document-oriented database.

Important characteristics:

- BSON document storage.
- Flexible document structures.
- Indexing.
- Aggregation pipeline.
- Replication.
- Sharding.
- Multi-document transactions.

Example:

```javascript
db.students.insertOne({
    student_id: 101,
    name: "Aman",
    department: "CSE",
    skills: ["C", "Python", "SQL"]
});
```

## 5.4 CouchDB

Apache CouchDB

CouchDB is a document database associated with:

- JSON documents.
- HTTP-based API.
- Replication.
- Revision-based document management.
- Distributed and occasionally connected application scenarios.

## 5.5 Couchbase

Couchbase

Couchbase combines document-oriented data management with key-value access and distributed database capabilities.

## 5.6 Document database advantages

- Flexible document structures.
- Natural representation of nested data.
- Convenient retrieval of embedded information.
- Useful for evolving application records.
- Horizontal scaling capabilities in supported architectures.

## 5.7 Document database limitations

- Data duplication can increase.
- Cross-document consistency needs careful design.
- Complex relationships may be less natural.
- Uncontrolled schema flexibility can reduce data quality.
- Large document updates may be expensive.

## 5.8 When should you consider document databases?

Consider them when:

- Records naturally form documents.
- Nested structures are common.
- Data structures vary across records.
- Application access patterns are document-oriented.
- Relationships do not require extensive relational joins.

---

# 6. Key-Value Databases — The Super-Fast Locker System 🔑

Imagine a locker room.

Every locker has a unique number.

You provide the number and retrieve the stored item.

That is the basic idea behind a key-value database.

```text
KEY                  VALUE
--------------------------------
user:101             User object
session:abc123       Session data
cache:course:501     Course information
```

The key identifies the value.

## 6.1 Redis

Redis

Redis is an in-memory data structure store frequently used for key-value access and caching.

It supports data structures such as:

- Strings.
- Lists.
- Sets.
- Sorted sets.
- Hashes.
- Streams.
- Other specialised structures.

Example:

```redis
SET user:101 "Aman"
GET user:101
```

Output:

```text
"Aman"
```

## 6.2 Why Redis is useful

Consider a learning platform.

Every time a student opens the dashboard, the application might retrieve the same course information.

Instead of repeatedly querying the primary database, an application may cache suitable data in Redis.

```text
          USER REQUEST
                |
                v
           REDIS CACHE
            /       \
           /         \
          v           v
        HIT          MISS
         |             |
         v             v
    RETURN DATA     QUERY MYSQL
                       |
                       v
                  UPDATE CACHE
                       |
                       v
                  RETURN DATA
```

This can reduce repeated database work.

## 6.3 Important warning

Caching introduces a consistency challenge.

Suppose a student's course progress changes in MySQL.

But Redis still contains the previous progress value.

Now the user may see stale information.

This is called a cache consistency or cache invalidation problem.

## 6.4 Other key-value systems

- Amazon DynamoDB can provide key-value and document-oriented data models.
- Aerospike is designed for distributed high-performance key-value workloads.
- Valkey is an open-source in-memory data structure store.

## 6.5 When should you consider key-value databases?

- Caching.
- Sessions.
- Fast key-based lookups.
- Counters.
- Rate limiting.
- Suitable real-time state management.

---

# 7. Wide-Column Databases — The Distributed Data Warehouse 📦

Imagine a university with millions of students.

It generates huge amounts of activity records.

These records must be distributed across multiple machines.

A wide-column database is designed around partitioned, distributed data access patterns.

It is not simply a relational table with more columns.

## 7.1 Cassandra

Apache Cassandra

Cassandra is a distributed wide-column database.

Important characteristics:

- Distributed architecture.
- Partition-based data organisation.
- Replication.
- Tunable consistency.
- High write-throughput-oriented design.
- Query-driven data modelling.

## 7.2 Cassandra data model

Consider:

```text
STUDENT_ACTIVITY
----------------------------------
student_id
activity_time
activity_type
course_id
```

A Cassandra design may use a partition key and clustering columns.

Conceptual example:

```sql
CREATE TABLE student_activity (
    student_id UUID,
    activity_time TIMESTAMP,
    activity_type TEXT,
    course_id UUID,
    PRIMARY KEY (student_id, activity_time)
);
```

This design organises activity records by student and orders rows within the partition using the clustering column.

Real schemas must account for partition size and access patterns.

## 7.3 ScyllaDB

ScyllaDB

ScyllaDB is a distributed database designed around a Cassandra-compatible data model and protocol ecosystem, with its own implementation architecture.

## 7.4 Apache HBase

Apache HBase

HBase is a distributed wide-column database associated with the Hadoop ecosystem.

## 7.5 Important characteristics

- Distributed data placement.
- Partition-based access.
- Replication.
- High-scale workloads.
- Query-driven modelling.

## 7.6 Important limitations

- Data modelling is strongly influenced by query patterns.
- Arbitrary relational joins are not the primary model.
- Partition design is critical.
- Operational complexity can be significant.
- Cross-partition operations require careful consideration.

## 7.7 When should you consider wide-column databases?

Consider them when:

- Data volume is very large.
- Workload is distributed.
- Access patterns are predictable.
- High write throughput is important.
- Horizontal distribution is a central requirement.

Do not select Cassandra simply because you expect your application to become popular someday.

First establish whether its architecture solves an actual requirement.

---

# 8. Graph Databases — The Relationship Detective 🕸️

Imagine a social network.

A person knows other people.

Those people know more people.

Some people share interests.

Some people attend the same university.

The relationships themselves become important data.

A graph database represents this naturally.

## 8.1 Graph fundamentals

A graph contains:

**Nodes:** Represent entities.

**Edges:** Represent relationships.

**Properties:** Store information about nodes and edges.

Example:

```text
             [Aman]
             /    \
         FRIEND  STUDIES
           /        \
          v          v
      [Rahul]     [CSE]
          |
        FRIEND
          |
          v
       [Priya]
```

## 8.2 Neo4j

Neo4j

Neo4j is a graph database that uses a property-graph model.

It supports Cypher as a graph query language.

Example:

```cypher
CREATE
(a:Student {name: "Aman"}),
(b:Course {name: "DBMS"}),
(a)-[:ENROLLED_IN]->(b);
```

Query:

```cypher
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
RETURN s.name, c.name;
```

This retrieves student-course relationships.

## 8.3 Graph databases are useful for

- Social networks.
- Recommendation relationships.
- Fraud detection.
- Knowledge graphs.
- Network analysis.
- Relationship-heavy applications.

## 8.4 Why not use graphs for everything?

Graph databases may be less natural for workloads dominated by conventional financial transactions and relational reporting.

A relational database can represent graphs too.

The difference is in the model, query operations and performance characteristics.

## 8.5 When should you consider a graph database?

When relationships and traversals are central to the application.

For example:

"Find all learning resources connected through prerequisite relationships within three levels."

That is a graph-shaped problem.

---

# 9. Vector Databases — The Semantic Similarity Laboratory 🧠

Now we enter modern AI infrastructure.

Imagine that a student searches:

"How do database transactions prevent inconsistent updates?"

The system has stored a lesson titled:

"ACID Properties and Transaction Isolation."

The wording is different, but the meaning is related.

Traditional exact string matching may not retrieve the best result.

Semantic retrieval uses numerical representations of meaning.

## 9.1 What is an embedding?

An embedding is a numerical vector representing an object such as text, an image or another input.

Example:

```text
Text:
"Database transactions"

          |
          v
   EMBEDDING MODEL
          |
          v
[0.12, 0.45, -0.22, 0.78, ...]
```

Similar meanings may produce vectors that are close under a chosen similarity or distance measure.

## 9.2 Vector search

Suppose we have three vectors.

```text
V1 = [0.1, 0.2, 0.3]
V2 = [0.2, 0.3, 0.4]
V3 = [0.9, 0.1, 0.7]
```

The system can compare vectors using measures such as:

- Cosine similarity.
- Euclidean distance.
- Inner product.

The chosen metric must be appropriate for the embedding model and indexing strategy.

## 9.3 Qdrant

Qdrant

Qdrant is a vector-search engine/database designed for similarity search.

It supports:

- Vector storage.
- Similarity search.
- Metadata filtering.
- Payload management.
- Indexing.
- Distributed deployment capabilities.

## 9.4 Milvus

Milvus

Milvus is a vector database designed for large-scale vector search workloads.

## 9.5 PostgreSQL with pgvector

pgvector

PostgreSQL can support vector similarity search using the pgvector extension.

This matters because a separate vector database is not always necessary.

## 9.6 Vector database use cases

- Semantic search.
- Retrieval-augmented generation.
- Recommendation systems.
- Similarity matching.
- Image search.
- Document retrieval.

## 9.7 Important limitations

- Embedding quality depends on the embedding model.
- Similarity does not guarantee factual relevance.
- Metadata filtering matters.
- Index configuration affects recall and latency.
- Vector storage consumes resources.
- Evaluation requires representative queries.

### DHritii connection

A DHritii learning assistant might retrieve lessons based on semantic similarity.

The architecture must evaluate whether PostgreSQL with pgvector is sufficient or whether a dedicated system such as Qdrant is justified.

Do not introduce an additional database merely because it is associated with AI.

---

# 10. Columnar Databases — The Data Analysis Specialist 📊

Imagine a spreadsheet containing:

| Student | Department | Marks | Year |
|---|---|---:|---:|
| Aman | CSE | 85 | 2026 |
| Rahul | ECE | 78 | 2026 |
| Priya | CSE | 92 | 2025 |

Suppose you want to calculate the average marks of all students.

A row-oriented system stores records together.

A column-oriented system stores values by column-oriented structures.

## 10.1 Row-oriented storage

Conceptually:

```text
ROW 1: Aman, CSE, 85, 2026
ROW 2: Rahul, ECE, 78, 2026
ROW 3: Priya, CSE, 92, 2025
```

## 10.2 Column-oriented storage

Conceptually:

```text
STUDENT:    Aman, Rahul, Priya
DEPARTMENT: CSE, ECE, CSE
MARKS:      85, 78, 92
YEAR:       2026, 2026, 2025
```

Columnar storage can be advantageous when analytical queries scan a small number of columns across many records.

## 10.3 ClickHouse

ClickHouse

ClickHouse is a column-oriented analytical database.

Common workloads:

- Event analytics.
- Large aggregations.
- Reporting.
- Observability data.
- Analytical queries.

## 10.4 DuckDB

DuckDB

DuckDB is an analytical database designed for efficient analytical workloads.

It is useful for:

- Local data analysis.
- SQL over files.
- Data science workflows.
- Embedded analytics.
- Data transformation.

## 10.5 Snowflake and BigQuery

Snowflake

Google BigQuery

Both are associated with cloud analytical workloads.

Their architectures and operational models differ from a conventional self-managed transactional MySQL server.

## 10.6 When should you consider columnar systems?

- Large analytical scans.
- Aggregations across many records.
- Reporting.
- Data warehousing.
- Historical event analysis.

A columnar database is not automatically the best replacement for a transactional database.

OLTP and OLAP have different access patterns.

---

# 11. Time-Series Databases — The Timeline Specialists ⏱️

Some applications continuously generate time-stamped measurements.

Examples:

- CPU metrics.
- Database latency.
- Sensor readings.
- Application events.
- Network measurements.
- Financial time-series data.

A time-series database is designed to manage such workloads efficiently.

## 11.1 Example data

| Timestamp | Metric | Value |
|---|---|---:|
| 10:00 | CPU | 32 |
| 10:01 | CPU | 36 |
| 10:02 | CPU | 41 |
| 10:03 | CPU | 39 |

The time dimension is central.

## 11.2 TimescaleDB

TimescaleDB

TimescaleDB extends PostgreSQL with time-series-oriented capabilities.

It is associated with:

- Time-partitioned data.
- Time-series querying.
- Compression features.
- Continuous aggregates.
- SQL-based analytics.

## 11.3 When should you consider time-series systems?

- Monitoring platforms.
- IoT systems.
- Telemetry.
- Historical metrics.
- Event measurements.

A normal relational database can store timestamps too.

The question is whether specialised time-series capabilities provide enough value for the actual workload.

---

# 12. Search-Oriented Databases — Finding Information Efficiently 🔎

Imagine searching thousands of documents.

You do not necessarily want exact database-record matching.

You may need:

- Full-text search.
- Tokenisation.
- Relevance ranking.
- Text analysis.
- Filtering.
- Aggregations.

## 12.1 Elasticsearch

Elasticsearch

Elasticsearch is a distributed search and analytics engine.

It is commonly associated with:

- Full-text search.
- Search relevance.
- Log analysis.
- Document indexing.
- Aggregations.

## 12.2 Search index versus primary database

Consider this architecture:

```text
              APPLICATION
                   |
                   v
              MYSQL
            PRIMARY DATA
                   |
                   v
             DATA INDEXING
                   |
                   v
             ELASTICSEARCH
              SEARCH INDEX
                   |
                   v
            SEARCH RESULTS
```

The search index may be derived from the primary database.

It should not automatically be treated as the authoritative source of transactional data.

## 12.3 Important trade-offs

- Search indexes may become temporarily stale.
- Indexing pipelines require monitoring.
- Storage is duplicated.
- Reindexing may be necessary.
- Search relevance requires tuning.

---

# 13. Distributed SQL Databases — Relational Systems Across Machines 🌐

Traditional relational database systems can run on a single server or support replication and other distributed configurations.

Distributed SQL systems aim to combine relational SQL interfaces with distributed data management.

## 13.1 CockroachDB

CockroachDB

CockroachDB is a distributed SQL database designed around distributed transactions and replicated data.

## 13.2 TiDB

TiDB

TiDB is a distributed SQL database with MySQL protocol compatibility.

Compatibility does not mean every MySQL feature or behaviour is identical.

## 13.3 Why distributed SQL exists

Imagine a business operating across multiple geographical regions.

It may require:

- Distributed data storage.
- Horizontal scaling.
- Transactional semantics.
- Resilience against node failures.
- SQL-based application access.

Distributed SQL systems attempt to address these requirements.

## 13.4 Important trade-offs

- Distributed coordination.
- Network latency.
- Operational complexity.
- Distributed transaction overhead.
- Failure-domain design.
- Version and compatibility considerations.

Distributed architecture is not automatically faster than a well-designed single-node database.

---

# 14. Database Families — Master Comparison Table ⚖️

| Family | Data organisation | Typical strength | Example |
|---|---|---|---|
| Relational | Tables and relations | Structured transactional data | MySQL |
| Document | JSON-like documents | Flexible nested records | MongoDB |
| Key-value | Key mapped to value | Fast key-based access | Redis |
| Wide-column | Distributed partitions and columns | Large distributed workloads | Cassandra |
| Graph | Nodes and relationships | Relationship traversal | Neo4j |
| Vector | Numerical vectors | Similarity retrieval | Qdrant |
| Columnar | Column-oriented storage | Analytical scans | ClickHouse |
| Time-series | Time-indexed measurements | Temporal workloads | TimescaleDB |
| Search | Indexed documents and terms | Full-text retrieval | Elasticsearch |
| Distributed SQL | Distributed relational data | Distributed transactional SQL | CockroachDB |

Remember:

These are simplified descriptions of database families.

Real products may combine multiple capabilities.

---

# 15. OLTP, OLAP and HTAP — The Workload Perspective 🎯

One of the most important concepts in database evaluation is workload classification.

## 15.1 OLTP — Online Transaction Processing

OLTP systems handle operational transactions.

Examples:

- User login.
- Bank transfers.
- Course enrolment.
- Shopping orders.
- Inventory updates.

Typical characteristics:

- Frequent small transactions.
- High concurrency.
- Short response-time expectations.
- Strong correctness requirements.

## 15.2 OLAP — Online Analytical Processing

OLAP systems perform analysis over large datasets.

Examples:

- Total sales by region.
- Student performance analysis.
- Monthly revenue trends.
- Historical usage reports.

Typical characteristics:

- Large scans.
- Aggregations.
- Analytical joins.
- Historical data.
- Complex reporting.

## 15.3 HTAP — Hybrid Transactional and Analytical Processing

HTAP describes systems or architectures designed to support transactional and analytical workloads together.

The implementation and guarantees vary between products.

## 15.4 Visual comparison

```text
                  WORKLOAD
                     |
          +----------+----------+
          |                     |
          v                     v
        OLTP                  OLAP
          |                     |
          v                     v
    SMALL TRANSACTIONS     LARGE ANALYSIS
          |                     |
          v                     v
    INSERT / UPDATE         AGGREGATION
    POINT LOOKUP            REPORTING
    TRANSACTIONS            HISTORICAL DATA
```

## 15.5 Example

An online university application:

- Student login → OLTP.
- Course registration → OLTP.
- Exam result insertion → OLTP.
- Five-year performance report → OLAP.

Trying to run every large analytical query on the transactional primary database may affect operational performance.

This is a design decision that should be evaluated using actual workload measurements.

---

# 16. Data Model Selection — Choose the Shape Before the Product 🧠

Let's use the same university problem.

| Requirement | Natural data model to evaluate |
|---|---|
| Student records | Relational or document |
| Course enrolment | Relational |
| User sessions | Key-value |
| Social relationships | Graph |
| Semantic lesson search | Vector |
| Historical usage analytics | Columnar |
| System metrics | Time-series |
| Full-text course search | Search-oriented |

These are candidate models, not automatic product recommendations.

A relational system may satisfy multiple requirements on its own.

A specialised database should be introduced only when its benefits justify the additional operational and consistency complexity.

---

# 17. Database Selection Decision Tree 🌳

Use this simplified decision process.

```text
                    START
                      |
                      v
          Are structured relationships
          and transactions central?
                  /       \
                YES        NO
                 |          |
                 v          v
             RELATIONAL   What is central?
                            |
            +---------------+---------------+
            |               |               |
            v               v               v
        DOCUMENT         KEY-VALUE         GRAPH
        RECORDS          LOOKUPS        RELATIONSHIPS
            |
            |
            +----------------------------------+
                                               |
                                  Other workload needs
                                               |
                  +----------------------------+-------------------+
                  |                |               |               |
                  v                v               v               v
                VECTOR          ANALYTICAL      TIME-SERIES       SEARCH
                SEARCH          QUERIES          DATA             TEXT
```

Real architecture selection may involve multiple workloads and multiple databases.

Do not treat this decision tree as a substitute for requirements analysis.

---

# 18. Practical Lab 01 — Compare MySQL and PostgreSQL 🧪

## Objective

Understand how two relational database systems compare under an equivalent application workload.

### Step 1 — Define a common schema

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL
);
```

### Step 2 — Create equivalent test data

Use the same logical dataset in both systems.

### Step 3 — Run equivalent operations

- INSERT.
- SELECT.
- UPDATE.
- DELETE.
- JOIN.
- GROUP BY.

### Step 4 — Inspect query plans

MySQL:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department = 'CSE';
```

PostgreSQL:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department = 'CSE';
```

For actual execution measurements, use suitable execution-analysis tools with care.

### Step 5 — Record differences

Evaluate:

- SQL compatibility.
- Data types.
- Index options.
- Transaction behaviour.
- Query plans.
- Administration.
- Operational complexity.

Do not declare a winner based on a single query.

---

# 19. Practical Lab 02 — Relational versus Document Modelling 🧪

Use the student profile example.

### Relational version

Create separate tables for:

- Students.
- Courses.
- Enrolments.

### Document version

Represent the student and suitable embedded course information as a document.

### Compare

1. How many queries are needed?
2. How is a student's course list retrieved?
3. What happens when a course title changes?
4. How is duplication managed?
5. How are relationships maintained?
6. What happens when a student has thousands of courses?

The goal is to understand modelling trade-offs rather than prove that one representation is universally superior.

---

# 20. Practical Lab 03 — MySQL and Redis Caching 🧪

Build a simple experiment.

### Without cache

```text
REQUEST
   |
   v
 MYSQL QUERY
   |
   v
 RESPONSE
```

### With cache

```text
REQUEST
   |
   v
 REDIS LOOKUP
   |
   +------ HIT ------> RESPONSE
   |
   +------ MISS -----> MYSQL QUERY
                         |
                         v
                     CACHE DATA
                         |
                         v
                      RESPONSE
```

Evaluate:

- Cache hit rate.
- Query count.
- Response latency.
- Memory consumption.
- Stale-data behaviour.

Try changing a record in MySQL and observe how your caching design handles the old value.

---

# 21. Practical Lab 04 — Relational versus Graph Relationships 🧪

Create a simple learning prerequisite structure.

```text
C PROGRAMMING
      |
      v
DATA STRUCTURES
      |
      v
ALGORITHMS
      |
      v
ADVANCED ALGORITHMS
```

Model this using:

- Relational tables.
- Graph nodes and relationships.

Ask:

- How do we retrieve immediate prerequisites?
- How do we find all prerequisites?
- How do we identify dependent courses?
- How difficult is each query?
- What changes when relationships become complex?

You are evaluating the model and access pattern.

---

# 22. Practical Lab 05 — Vector Search Awareness 🧪

Create a small set of learning documents.

Example:

```text
Document A:
Introduction to database transactions.

Document B:
ACID properties and transaction reliability.

Document C:
Computer graphics fundamentals.
```

Generate embeddings using a suitable embedding model.

Store vectors in a vector-search system or an appropriate PostgreSQL extension.

Search with:

"How do databases maintain reliable transactions?"

Compare the retrieved documents.

Evaluate:

- Similarity score.
- Relevance.
- Retrieval latency.
- Metadata filtering.
- False-positive results.

Remember that semantic similarity is not the same as factual correctness.

---

# 23. Engineering Case Study — Choosing Databases for DHritii 🧩

Suppose DHritii needs a database architecture.

Let's evaluate the workload.

| Feature | Workload | Candidate family |
|---|---|---|
| Accounts | Transactional | Relational |
| Course catalogue | Structured retrieval | Relational or document |
| Enrolments | Transactional | Relational |
| User sessions | Key-based access | Key-value |
| Course prerequisites | Relationship traversal | Relational or graph |
| Semantic memory | Similarity retrieval | Vector |
| Learning analytics | Large aggregations | Columnar |
| Application logs | Search and analysis | Search-oriented |

## Important architecture question

Should we immediately deploy seven different databases?

No. 😭

That would create unnecessary complexity.

A sensible starting architecture might use:

- One primary relational database.
- Redis only if measured caching requirements justify it.
- A vector-search capability when semantic retrieval requirements justify it.
- Analytical or search infrastructure when their workloads outgrow the primary database's appropriate role.

This is an example of incremental architecture evaluation, not a final DHritii architecture decision.

---

# 24. Common Database Selection Mistakes 🚨

| Mistake | Correct thinking |
|---|---|
| Choosing the most popular database | Choose based on workload |
| Assuming NoSQL means faster | Measure the actual workload |
| Using a graph database for every relationship | Evaluate query patterns |
| Introducing Redis everywhere | Measure caching benefits |
| Assuming vector databases understand meaning perfectly | Evaluate embedding and retrieval quality |
| Assuming distributed SQL is always faster | Consider network and coordination costs |
| Choosing a database before requirements | Define requirements first |
| Ignoring operations | Evaluate deployment and recovery |
| Comparing different datasets | Use equivalent datasets |
| Trusting one benchmark | Repeat controlled experiments |

---

# 25. AKTU and GATE Preparation 🎓

## Important questions

1. Define a data model.
2. Explain the relational database model.
3. Differentiate relational and document databases.
4. Explain key-value databases with examples.
5. What is a wide-column database?
6. Explain graph databases.
7. What is a vector database?
8. Differentiate row-oriented and column-oriented storage.
9. Explain time-series databases.
10. What is a search-oriented database?
11. Differentiate OLTP and OLAP.
12. What is HTAP?
13. Explain the purpose of distributed SQL databases.
14. Discuss the advantages and limitations of document databases.
15. Why is workload analysis important in database selection?

## Conceptual exercise

A university system contains:

- Student accounts.
- Course registrations.
- Learning recommendations.
- Searchable lessons.
- Historical analytics.

Identify suitable database families for each workload and justify your answer.

There is no single mandatory product combination.

Your explanation should focus on data model, access patterns, consistency, performance and operational complexity.

---

# 26. Advanced Thinking Challenges 🧠

### Challenge 01

Can MySQL store JSON?

If yes, why might someone still choose MongoDB?

### Challenge 02

Can PostgreSQL perform vector similarity search?

If yes, why might someone still choose Qdrant?

### Challenge 03

Can a relational database represent a graph?

If yes, why do graph databases exist?

### Challenge 04

Can Redis persist data?

If yes, why is it commonly used as a cache?

### Challenge 05

Can a columnar database store transactional records?

If yes, why might it not be the preferred primary OLTP database?

### Challenge 06

Can MySQL handle analytics?

If yes, why might an organisation introduce ClickHouse?

### Challenge 07

If a database can support every feature, does that mean it is the best architecture?

Explain why capability alone does not determine suitability.

---

# 27. Module 01 Mastery Checklist 🏆

## Database foundations

- [ ] Explain what a data model is.
- [ ] Explain relational databases.
- [ ] Explain document databases.
- [ ] Explain key-value databases.
- [ ] Explain wide-column databases.
- [ ] Explain graph databases.
- [ ] Explain vector databases.
- [ ] Explain columnar databases.
- [ ] Explain time-series databases.
- [ ] Explain search-oriented databases.
- [ ] Explain distributed SQL databases.

## Architecture understanding

- [ ] Compare tables and documents.
- [ ] Understand partition-based data models.
- [ ] Understand graph nodes and edges.
- [ ] Understand vector embeddings.
- [ ] Understand columnar storage.
- [ ] Understand database replication and distribution at a conceptual level.

## Workload evaluation

- [ ] Identify OLTP workloads.
- [ ] Identify OLAP workloads.
- [ ] Understand HTAP.
- [ ] Identify read-heavy workloads.
- [ ] Identify write-heavy workloads.
- [ ] Map application requirements to candidate database families.

## Technology evaluation

- [ ] Compare MySQL and PostgreSQL.
- [ ] Compare MySQL and SQLite.
- [ ] Understand MongoDB.
- [ ] Understand Redis.
- [ ] Understand Cassandra.
- [ ] Understand Neo4j.
- [ ] Understand Qdrant.
- [ ] Understand ClickHouse.
- [ ] Understand Elasticsearch.
- [ ] Understand TimescaleDB.
- [ ] Understand distributed SQL concepts.

## Practical evidence

- [ ] Complete relational comparison lab.
- [ ] Complete document modelling lab.
- [ ] Complete caching experiment.
- [ ] Complete graph modelling exercise.
- [ ] Complete vector retrieval experiment.
- [ ] Prepare a database-family evaluation report.

---

# 28. Knowledge Bridge — Module 02 Is Next 🌉

We now understand the major database families.

But understanding architecture alone is not enough.

Suppose someone says:

"Database A is twice as fast as Database B."

What does that mean?

- Twice as fast for which query?
- With how many users?
- On what hardware?
- With what dataset?
- With what consistency guarantees?
- Under what cache conditions?

A benchmark number without context can be misleading.

Our next mission is to learn how to measure database performance scientifically.

## Next Module

**MySQL L4 — Module 02: Database Performance Evaluation, Benchmark Methodology and Workload Analysis.**

We will learn:

- Latency and throughput.
- Percentiles.
- Workload modelling.
- Benchmark design.
- Sysbench.
- mysqlslap.
- YCSB.
- Controlled experiments.
- Statistical interpretation.
- Comparative database performance evaluation.

---

# 29. Final Engineering Lesson 💡

A database is not good simply because it stores information.

It is good when its architecture fits the workload, preserves the required correctness, performs within acceptable limits and can be operated sustainably.

**A professional database engineer does not ask which database is the most powerful. They ask which database is the most appropriate for the problem.** 🧠

**MySQL L4 — Module 01: Learning material complete.** 🏁

Practical mastery requires completion of the comparison laboratories and an evidence-based technology evaluation report.
