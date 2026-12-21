# 🕒 TIMESCALEDB
# MODULE 01 — FOUNDATIONS & CORE ENGINEERING

### 🦚 Tier B — Applied Engineering

> 🌸 **Our mission:** Build a complete understanding of TimescaleDB, starting with database fundamentals and progressing towards time-series architecture, storage, SQL engineering and practical implementation.

---

# 🪷 1. Welcome to Module 01!

Imagine you have a small digital weather station.

Every second, it sends information:

```text
10:00:01 → Temperature: 28°C
10:00:02 → Temperature: 28.1°C
10:00:03 → Temperature: 28.3°C
10:00:04 → Temperature: 28.2°C
10:00:05 → Temperature: 28.5°C
```

Now imagine 100,000 weather stations doing exactly the same thing.

Suddenly, we have millions of records arriving continuously.

And every record has one very important property:

**TIME! ⏰**

We need to store these records, retrieve historical information, calculate averages, identify unusual behaviour and understand how values change.

A normal database can store this information.

But how do we organise enormous amounts of time-based data efficiently?

How do we avoid scanning unnecessary historical records?

How do we efficiently calculate hourly, daily and monthly statistics?

How do we manage old data without making the entire system slow?

These are the questions that lead us to TimescaleDB.

Throughout this module, we'll discover the answers one concept at a time.

---

# 🎯 2. Module Objectives

By the end of this module, you should be able to:

### Conceptual understanding

- Understand what time-series data is.
- Understand why specialised time-series database capabilities are useful.
- Explain the relationship between PostgreSQL and TimescaleDB.
- Understand TimescaleDB's architecture.
- Explain hypertables and chunks.
- Understand time-based partitioning.
- Understand rowstore and columnstore.
- Explain Hypercore at a foundational level.
- Understand time-series analytical operations.

### Technical understanding

- Work confidently with PostgreSQL and SQL.
- Design time-series database schemas.
- Understand timestamps and time zones.
- Create and manage hypertables.
- Insert and retrieve time-series records.
- Create appropriate indexes.
- Understand query execution plans.
- Perform time-based aggregation.
- Understand continuous aggregates.
- Inspect storage and chunk behaviour.

### Engineering understanding

- Select appropriate data models.
- Identify inefficient query patterns.
- Understand basic performance bottlenecks.
- Analyse database storage requirements.
- Understand database maintenance.
- Connect TimescaleDB with Python applications.

---

# 🗺️ 3. Complete Module Syllabus

The module is divided into ten learning domains.

These are syllabus sections, not separate chapters.

```text
             MODULE 01
                  │
       ┌──────────┴──────────┐
       │                     │
       ▼                     ▼
   FOUNDATIONS          ENGINEERING
       │                     │
       ▼                     ▼
  DATABASE BASICS       SQL OPERATIONS
       │                     │
       ▼                     ▼
  TIMESCALEDB           TIME-SERIES
  ARCHITECTURE          ANALYTICS
       │                     │
       ▼                     ▼
  HYPERTABLES           STORAGE
       │                     │
       └──────────┬──────────┘
                  │
                  ▼
          PRACTICAL MASTERY
```

# 🌱 DOMAIN 01 — Database & Time-Series Foundations

### Objective

Understand the database concepts that make TimescaleDB easier to learn.

Before entering a specialised database, we must understand the problem it solves.

After all, we cannot appreciate a solution without understanding the problem! 😄

## Complete syllabus

### A. Database Fundamentals

- What is data?
- What is information?
- Structured, semi-structured and unstructured data.
- What is a database?
- What is a DBMS?
- What is an RDBMS?
- Database versus DBMS.
- Database server and database client.
- Database tables, rows and columns.
- Primary keys.
- Foreign keys.
- Relationships between tables.
- Database schemas.
- Database transactions.
- ACID properties.
- Database constraints.
- Database normalisation fundamentals.

### B. Relational Database Foundations

- Relational database model.
- Relations, tuples and attributes.
- Entity relationships.
- One-to-one relationships.
- One-to-many relationships.
- Many-to-many relationships.
- Relational algebra fundamentals.
- Relational integrity.
- SQL fundamentals.
- Database indexing.
- Query processing fundamentals.

### C. PostgreSQL Foundations

- Introduction to PostgreSQL.
- PostgreSQL history and development.
- PostgreSQL features.
- PostgreSQL architecture.
- PostgreSQL server processes.
- Database clusters.
- Databases and schemas.
- Tables and indexes.
- PostgreSQL data types.
- PostgreSQL transactions.
- PostgreSQL extensions.
- PostgreSQL configuration.
- PostgreSQL client-server communication.
- PostgreSQL ecosystem.

### D. Introduction to Time-Series Data

- Definition of time-series data.
- Characteristics of time-series datasets.
- Timestamp-based records.
- Time-series versus conventional relational data.
- Time-series versus event data.
- Time-series workloads.
- Regular and irregular sampling.
- High-frequency data.
- Low-frequency data.
- Historical observations.
- Real-time observations.
- Time-series data dimensions.
- Time-series data cardinality.
- Data ingestion frequency.
- Time-series data lifecycle.

### E. Time-Series Database Fundamentals

- Introduction to time-series databases.
- Purpose of specialised time-series databases.
- Time-series database architecture.
- Time-series ingestion patterns.
- Time-based indexing.
- Time-based partitioning.
- Time-series compression.
- Time-series aggregation.
- Data retention.
- Historical data management.
- Time-series query patterns.
- Time-series database use cases.

### F. OLTP and OLAP Fundamentals

- Introduction to OLTP.
- Introduction to OLAP.
- Transactional workloads.
- Analytical workloads.
- Row-oriented processing.
- Column-oriented processing.
- Mixed workloads.
- HTAP fundamentals.
- Time-series workload characteristics.
- Trade-offs between transactional and analytical processing.

### 🧪 Learning exercises

- Design a basic student database.
- Design a sensor data table.
- Identify the timestamp column.
- Differentiate relational and time-series records.
- Identify transactional and analytical queries.
- Explain why historical data analysis can become expensive.

### Expected outcome

You should understand databases, PostgreSQL, time-series data and the fundamental engineering problems TimescaleDB addresses.

---

# 🏛️ DOMAIN 02 — TimescaleDB Introduction & Architecture

### Objective

Understand TimescaleDB as a PostgreSQL extension and learn how its major components fit together.

## Complete syllabus

### A. TimescaleDB Introduction

- What is TimescaleDB?
- Why was TimescaleDB developed?
- TimescaleDB history and evolution.
- TimescaleDB as a PostgreSQL extension.
- PostgreSQL versus TimescaleDB.
- TimescaleDB feature overview.
- TimescaleDB architecture philosophy.
- TimescaleDB ecosystem.
- Open-source and commercial offerings.
- Licensing considerations.
- Self-hosted TimescaleDB.
- Managed TimescaleDB services.

### B. TimescaleDB Architecture

- PostgreSQL foundation.
- Extension architecture.
- TimescaleDB internal components.
- Hypertable subsystem.
- Chunk management subsystem.
- Background job framework.
- Time-series analytical functionality.
- Hypercore architecture.
- Storage management.
- Query planning integration.
- Query execution relationships.
- PostgreSQL interaction.
- Internal metadata concepts.

### C. Installation and Environment

- System requirements.
- Supported operating systems.
- PostgreSQL installation.
- TimescaleDB installation.
- Extension installation.
- Extension activation.
- Database creation.
- Configuration fundamentals.
- PostgreSQL configuration integration.
- Service management.
- Database connectivity.
- Installation verification.
- Version verification.
- Troubleshooting installation problems.

### D. Development Environment

- `psql` command-line client.
- PostgreSQL connection strings.
- Database users.
- Database roles.
- Database schemas.
- SQL scripts.
- Environment variables.
- Database configuration files.
- Docker fundamentals for TimescaleDB.
- Persistent storage.
- Container networking.
- Development database setup.

### 🧪 Learning exercises

- Install PostgreSQL.
- Install TimescaleDB.
- Activate the TimescaleDB extension.
- Create a database.
- Connect through `psql`.
- Inspect installed extensions.
- Examine database settings.
- Verify the TimescaleDB version.

### Expected outcome

You should understand how TimescaleDB extends PostgreSQL and have a working development environment.

---

# 🧱 DOMAIN 03 — Time-Series Data Modelling

### Objective

Learn to design schemas that represent real-world time-series information correctly.

Remember:

A poorly designed database can create problems even when the database engine is powerful.

We need to design intelligently.

## Complete syllabus

### A. Time and Timestamp Fundamentals

- Date and time representation.
- Timestamp data types.
- `TIMESTAMP`.
- `TIMESTAMPTZ`.
- UTC fundamentals.
- Time zones.
- Time-zone conversion.
- Epoch timestamps.
- Unix time.
- Timestamp precision.
- Microseconds and milliseconds.
- Time intervals.
- Date and time arithmetic.
- Daylight-saving-time considerations.

### B. Time-Series Schema Design

- Designing sensor tables.
- Designing event tables.
- Designing metric tables.
- Designing telemetry tables.
- Entity identifiers.
- Device identifiers.
- Measurement values.
- Timestamp columns.
- Additional dimensions.
- Metadata tables.
- Normalised time-series models.
- Denormalised time-series models.
- Wide versus narrow data models.
- Multi-sensor schemas.
- Multi-tenant time-series schemas.

### C. Data Integrity

- Primary keys.
- Composite primary keys.
- Unique constraints.
- Foreign keys.
- Check constraints.
- Not-null constraints.
- Duplicate observations.
- Duplicate event detection.
- Data validation.
- Referential integrity.
- Upsert strategies.
- Conflict handling.

### D. Time-Series Data Characteristics

- Sampling intervals.
- Irregular observations.
- Missing values.
- Null values.
- Out-of-order events.
- Late-arriving data.
- Duplicate records.
- Counter measurements.
- Gauge measurements.
- Cumulative measurements.
- State-change events.
- High-cardinality dimensions.

### E. Data Ingestion Fundamentals

- Single-row insertion.
- Multi-row insertion.
- Bulk insertion.
- Batch ingestion.
- Continuous ingestion.
- Event timestamps.
- Ingestion timestamps.
- Data validation before insertion.
- Data correction.
- Historical backfilling.
- Idempotent insertion fundamentals.

### 🧪 Learning exercises

Design schemas for:

1. Temperature monitoring.
2. Electricity consumption.
3. Vehicle telemetry.
4. Server metrics.
5. Financial market observations.

For every schema, justify:

- Timestamp representation.
- Primary key.
- Data types.
- Indexing requirements.
- Entity identification.
- Expected query patterns.

### Expected outcome

You should be able to design reliable time-series schemas instead of randomly adding columns until the database stops complaining. 😂

---

# ⚙️ DOMAIN 04 — Hypertables & Chunk Architecture

### Objective

Understand one of the most important TimescaleDB concepts: hypertables.

## Complete syllabus

### A. Hypertable Fundamentals

- Definition of hypertables.
- Purpose of hypertables.
- Regular PostgreSQL tables versus hypertables.
- Logical table abstraction.
- Physical data organisation.
- Hypertable creation.
- Existing-table conversion.
- Hypertable metadata.
- Hypertable schemas.
- Hypertable constraints.
- Hypertable indexes.

### B. Chunk Architecture

- Definition of chunks.
- Why chunks exist.
- Time-based chunking.
- Space-based partitioning.
- Partitioning dimensions.
- Chunk intervals.
- Chunk creation.
- Automatic chunk creation.
- Chunk boundaries.
- Chunk metadata.
- Chunk lifecycle.
- Chunk sizing.
- Chunk management.
- Chunk inspection.

### C. Partitioning Fundamentals

- Horizontal partitioning.
- Time-based partitioning.
- Space partitioning.
- Partitioning key selection.
- Partitioning strategy.
- High-cardinality considerations.
- Partition pruning.
- Chunk exclusion.
- Partitioning trade-offs.
- Partitioning versus indexing.

### D. Hypertable Engineering

- Creating hypertables using supported APIs.
- Hypertable configuration.
- Chunk interval configuration.
- Partitioning configuration.
- Hypertable index management.
- Schema modifications.
- Chunk maintenance.
- Chunk migration.
- Hypertable troubleshooting.
- Operational limitations.

### E. Chunk Query Behaviour

- Querying hypertables.
- Time-range filtering.
- Chunk exclusion.
- Chunk pruning.
- Query planning across chunks.
- Query execution across chunks.
- Accessing individual chunks.
- Inspecting chunk statistics.
- Understanding chunk-related performance.

### 🧪 Learning exercises

Create a temperature-monitoring hypertable.

Insert records spanning several months.

Then investigate:

- How many chunks exist?
- Which timestamps belong to which chunks?
- What happens when a new timestamp arrives?
- What happens when a query targets one specific week?
- How does the execution plan change when the query includes a time filter?

### Expected outcome

You should understand how hypertables organise large time-series datasets and why chunk management matters.

---

# 🧮 DOMAIN 05 — SQL & Time-Series Database Operations

### Objective

Develop strong SQL skills for working with TimescaleDB.

SQL is not simply a language we memorise.

It is the language through which we communicate our requirements to the database.

## Complete syllabus

### A. SQL Fundamentals

- SQL syntax.
- DDL.
- DML.
- DQL.
- DCL.
- TCL.
- Database creation.
- Table creation.
- Data types.
- Constraints.
- Table modification.
- Table deletion.
- Insert operations.
- Select operations.
- Update operations.
- Delete operations.

### B. Data Retrieval

- Selecting columns.
- Filtering records.
- Comparison operators.
- Logical operators.
- `BETWEEN`.
- `IN`.
- `LIKE`.
- `IS NULL`.
- Sorting.
- Limiting results.
- Offset-based retrieval.
- Time-range filtering.
- Date filtering.
- Timestamp filtering.

### C. SQL Aggregation

- `COUNT()`.
- `SUM()`.
- `AVG()`.
- `MIN()`.
- `MAX()`.
- `GROUP BY`.
- `HAVING`.
- Aggregate expressions.
- Grouping by time.
- Grouping by entity.
- Grouping by dimensions.

### D. Advanced SQL Fundamentals

- Joins.
- Inner joins.
- Left joins.
- Right joins.
- Full joins.
- Cross joins.
- Subqueries.
- Common Table Expressions.
- Window functions.
- Ranking functions.
- Lag and Lead.
- Conditional expressions.
- CASE statements.
- Set operations.
- Prepared statements.

### E. Database Operations

- Transactions.
- Commit.
- Rollback.
- Savepoints.
- Isolation levels.
- Concurrent operations.
- Locks.
- Upserts.
- Conflict resolution.
- Data modification.
- Transaction error handling.

### F. Time-Series SQL

- Extracting timestamp components.
- Time-range queries.
- Interval calculations.
- Time-based grouping.
- Time-series aggregations.
- Rolling calculations.
- Historical comparisons.
- Consecutive observations.
- Event ordering.
- Time-based joins.

### 🧪 Learning exercises

Write SQL queries to:

1. Find the highest temperature.
2. Calculate average temperature.
3. Find hourly averages.
4. Find daily maximum temperature.
5. Compare today's readings with yesterday's.
6. Find devices with missing observations.
7. Identify sensors that exceeded a threshold.
8. Find the latest reading for every sensor.
9. Calculate a moving average.
10. Generate a weekly report.

### Expected outcome

You should be comfortable writing SQL queries for real-world time-series workloads.

---

# 🔍 DOMAIN 06 — Indexing & Query Processing Fundamentals

### Objective

Understand how the database finds relevant information efficiently.

Imagine a library with one million books.

Without an index, you might need to inspect enormous numbers of books to find one particular title.

An index helps the database locate relevant information more efficiently.

But indexes also consume storage and introduce write-maintenance costs.

That's why indexing requires engineering judgement.

## Complete syllabus

### A. Indexing Fundamentals

- What is an index?
- Why indexes exist.
- Index structure fundamentals.
- Index lookup.
- Index scans.
- Sequential scans.
- Index maintenance.
- Index storage overhead.
- Read versus write trade-offs.

### B. PostgreSQL Index Types

- B-tree indexes.
- Hash indexes.
- GiST indexes.
- SP-GiST indexes.
- GIN indexes.
- BRIN indexes.
- Appropriate use cases.
- Index selection.

### C. TimescaleDB Indexing

- Hypertable indexes.
- Time-column indexing.
- Composite indexes.
- Multi-column indexes.
- Index ordering.
- Indexes across chunks.
- Chunk-specific indexing behaviour.
- Index selection for time-series queries.
- High-cardinality indexing considerations.
- Index maintenance.

### D. Query Processing

- SQL query lifecycle.
- Parsing.
- Analysis.
- Rewriting.
- Planning.
- Execution.
- Query planner.
- Query executor.
- Cost estimation.
- Table statistics.
- Index selection.
- Chunk exclusion.
- Parallel query execution fundamentals.

### E. Query Analysis

- `EXPLAIN`.
- `EXPLAIN ANALYZE`.
- Execution plans.
- Sequential scans.
- Index scans.
- Bitmap scans.
- Join plans.
- Aggregation plans.
- Sort operations.
- Execution time.
- Estimated versus actual rows.
- Buffer usage.
- Common performance mistakes.

### 🧪 Learning exercises

Compare:

- A query with and without an appropriate index.
- A query with and without a time-range condition.
- A query using one column versus multiple indexed columns.
- A query with a broad time range versus a narrow time range.

Record:

- Execution time.
- Scan type.
- Rows processed.
- Buffer activity.
- Planning time.

### Expected outcome

You should understand how indexing and query planning affect database performance.

---

# 📊 DOMAIN 07 — Time-Series Analytics & Hyperfunctions

### Objective

Learn how to transform raw time-series observations into useful information.

A database that only stores data is useful.

A database that helps us understand data is much more powerful.

## Complete syllabus

### A. Time-Based Aggregation

- Time grouping.
- Fixed intervals.
- Hourly aggregation.
- Daily aggregation.
- Weekly aggregation.
- Monthly aggregation.
- Custom time intervals.
- Aggregate functions.
- Grouping by time and entity.
- Multi-dimensional aggregation.

### B. Time Buckets

- Introduction to `time_bucket()`.
- Fixed-width time buckets.
- Bucket intervals.
- Bucket alignment.
- Time-zone considerations.
- Offset-based bucketing.
- Bucketing with dimensions.
- Time-bucket query optimisation.

### C. Missing Data Handling

- Missing observations.
- Empty time intervals.
- Gap filling.
- `time_bucket_gapfill()`.
- LOCF.
- Interpolation.
- Missing-value strategies.
- Difference between missing and zero-valued measurements.
- Data-quality considerations.

### D. Window Analytics

- Window functions.
- Rolling averages.
- Moving averages.
- Running totals.
- Lag.
- Lead.
- Ranking.
- Previous-observation comparisons.
- Time-based analytical windows.

### E. TimescaleDB Toolkit Fundamentals

- Introduction to TimescaleDB Toolkit.
- Toolkit installation.
- Toolkit function categories.
- Hyperfunctions.
- Statistical aggregation.
- Time-weighted aggregation.
- Counter aggregation.
- Percentile estimation.
- Approximate algorithms.
- Summary aggregation.
- Accessor functions.
- Toolkit data structures.

### F. Time-Series Data Types

- Gauge measurements.
- Counter measurements.
- Monotonically increasing counters.
- Counter resets.
- Rate calculations.
- Cumulative measurements.
- Irregular observations.
- Time-weighted measurements.
- State transitions.

### G. Analytical Applications

- Temperature analysis.
- Electricity consumption.
- CPU utilisation.
- Network traffic.
- Financial observations.
- Sensor anomaly detection fundamentals.
- Historical trend analysis.
- Performance monitoring.

### 🧪 Learning exercises

Given sensor readings, calculate:

- Hourly average.
- Daily maximum.
- Weekly minimum.
- Moving average.
- Time-weighted average.
- Counter rate.
- Approximate percentile.
- Missing intervals.
- Historical trends.

### Expected outcome

You should be able to convert raw observations into meaningful analytical results.

---

# 💾 DOMAIN 08 — Storage Architecture & Hypercore Fundamentals

### Objective

Understand how time-series information is stored and why different storage layouts matter.

## Complete syllabus

### A. PostgreSQL Storage Fundamentals

- Database files.
- Tablespaces.
- Heap storage.
- Pages and blocks.
- Tuple representation.
- Page organisation.
- TOAST fundamentals.
- Buffer cache.
- Shared buffers.
- WAL fundamentals.
- Storage inspection.

### B. Row-Oriented Storage

- Rowstore fundamentals.
- Row-oriented representation.
- Transactional access.
- Individual-row retrieval.
- Write-oriented workloads.
- Rowstore performance characteristics.
- Storage overhead.

### C. Column-Oriented Storage

- Columnstore fundamentals.
- Column-oriented representation.
- Analytical scans.
- Column selection.
- Columnar encoding.
- Data compression.
- Columnstore advantages.
- Columnstore trade-offs.

### D. Hypercore

- Introduction to Hypercore.
- Hypercore architecture.
- Rowstore and columnstore relationship.
- Hybrid storage concepts.
- Rowstore-to-columnstore conversion.
- Columnstore conversion policies.
- Segment-by concepts.
- Order-by concepts.
- Compression fundamentals.
- Columnstore data organisation.
- Analytical query behaviour.
- Storage inspection.
- Rowstore and columnstore workload selection.

### E. Storage Engineering

- Data volume estimation.
- Storage capacity.
- Compression ratio.
- Disk utilisation.
- Storage growth.
- Historical data storage.
- Chunk storage.
- Index storage.
- Storage maintenance.
- Data lifecycle considerations.

### 🧪 Learning exercises

- Inspect PostgreSQL storage.
- Compare rowstore and columnstore concepts.
- Examine hypertable chunks.
- Explore Hypercore configuration.
- Compare storage requirements.
- Investigate how analytical queries benefit from column-oriented storage.

### Expected outcome

You should understand how TimescaleDB organises data and why storage layout matters for different workloads.

---

# 🔄 DOMAIN 09 — Background Processing & Database Management

### Objective

Understand the processes that help maintain and manage a database beyond ordinary SQL queries.

A database doesn't magically maintain itself.

Behind the scenes, several processes help manage storage, statistics, maintenance and background work.

Let's discover those helpers. 😄

## Complete syllabus

### A. Background Processing

- PostgreSQL background processes.
- PostgreSQL background workers.
- TimescaleDB background workers.
- Background job framework.
- Scheduled database jobs.
- Job execution.
- Job configuration.
- Job statistics.
- Job failures.
- Retry behaviour.
- Background maintenance.

### B. Data Retention Fundamentals

- Data retention concepts.
- Historical data lifecycle.
- Retention policies.
- Retention intervals.
- Data expiration.
- Chunk dropping.
- Retention and continuous aggregates.
- Retention planning.
- Storage cost considerations.

### C. Continuous Aggregates Fundamentals

- Materialized views.
- Continuous aggregates.
- Continuous aggregate creation.
- Materialization.
- Refresh policies.
- Refresh windows.
- Invalidation fundamentals.
- Real-time aggregation concepts.
- Historical data corrections.
- Aggregate freshness.
- Continuous aggregate limitations.

### D. PostgreSQL Maintenance

- VACUUM.
- ANALYZE.
- Autovacuum.
- Statistics collection.
- Dead tuples.
- Transaction ID management.
- Checkpoints.
- WAL management fundamentals.
- Database maintenance planning.

### E. Database Inspection

- Database size.
- Table size.
- Index size.
- Hypertable inspection.
- Chunk inspection.
- Background job inspection.
- Extension metadata.
- PostgreSQL system catalogs.
- Database statistics.
- Basic monitoring queries.

### F. Database Configuration

- PostgreSQL configuration.
- Connection settings.
- Memory settings.
- Workload settings.
- Worker settings.
- WAL-related settings.
- Logging.
- Configuration reloads.
- Configuration verification.

### 🧪 Learning exercises

- Create a background job.
- Inspect job execution.
- Configure a basic retention policy.
- Create a continuous aggregate.
- Configure a refresh policy.
- Inspect database size.
- Investigate database statistics.
- Understand VACUUM and ANALYZE.

### Expected outcome

You should understand basic database maintenance and TimescaleDB's background management mechanisms.

---

# 🧪 DOMAIN 10 — Core Engineering Laboratory

### Objective

Combine everything learned into working implementations.

This is where theory starts becoming engineering experience.

No hiding behind definitions now. 😂

## LAB 01 — Environment Setup

Tasks:

- Install PostgreSQL.
- Install TimescaleDB.
- Configure the database.
- Activate the extension.
- Connect using `psql`.
- Verify the installation.

**Deliverable:** Working TimescaleDB development environment.

## LAB 02 — First Time-Series Database

Tasks:

- Create a database.
- Create a sensor table.
- Define suitable data types.
- Add constraints.
- Insert sample records.
- Retrieve observations.

**Deliverable:** Basic sensor database.

## LAB 03 — Hypertable Engineering

Tasks:

- Create a hypertable.
- Insert historical records.
- Generate multiple chunks.
- Inspect chunk metadata.
- Run time-range queries.
- Understand chunk pruning.

**Deliverable:** Working hypertable with historical records.

## LAB 04 — SQL Analytics

Tasks:

- Calculate averages.
- Calculate minimum and maximum values.
- Group records by time.
- Generate daily reports.
- Compare historical observations.
- Use window functions.

**Deliverable:** Time-series analytical SQL collection.

## LAB 05 — Indexing and Query Analysis

Tasks:

- Create indexes.
- Inspect query plans.
- Compare query execution.
- Investigate sequential scans.
- Investigate index scans.
- Understand query optimisation.

**Deliverable:** Query performance investigation report.

## LAB 06 — Time-Series Analytics

Tasks:

- Use `time_bucket()`.
- Perform gap filling.
- Explore LOCF.
- Explore interpolation.
- Calculate moving averages.
- Explore Toolkit hyperfunctions.

**Deliverable:** Time-series analytics SQL collection.

## LAB 07 — Storage Exploration

Tasks:

- Inspect database storage.
- Inspect chunks.
- Explore rowstore.
- Explore columnstore.
- Investigate Hypercore.
- Compare storage behaviour.

**Deliverable:** Storage investigation report.

## LAB 08 — Background Management

Tasks:

- Explore background jobs.
- Create a continuous aggregate.
- Configure a refresh policy.
- Explore retention policies.
- Inspect database statistics.

**Deliverable:** Basic database maintenance implementation.

## LAB 09 — Python Integration

Tasks:

- Connect Python to TimescaleDB.
- Insert sensor records.
- Retrieve observations.
- Execute analytical queries.
- Handle database errors.
- Implement basic ingestion.

**Deliverable:** Python-based sensor ingestion application.

## LAB 10 — Mini Engineering Project

### 🌡️ Smart Sensor Intelligence Database

Build a small system that:

1. Generates sensor readings.
2. Stores measurements in TimescaleDB.
3. Organises data using hypertables.
4. Calculates hourly averages.
5. Calculates daily statistics.
6. Detects threshold violations.
7. Retrieves historical observations.
8. Demonstrates appropriate indexing.
9. Uses continuous aggregates.
10. Produces a basic analytical report.

**Deliverable:** A documented, working time-series database project.

---

# 🧠 4. Practical Engineering Standards

Every implementation must follow a few important principles.

### Standard 01 — Understand Before Implementing

Before writing a query, understand:

- What data are we storing?
- Why are we storing it?
- How frequently does it arrive?
- How will the application retrieve it?
- How much data will accumulate?

### Standard 02 — Explain Every Important Decision

For every database design, document:

- Why this schema?
- Why this data type?
- Why this index?
- Why this chunk interval?
- Why this aggregation strategy?

### Standard 03 — Measure, Don't Guess

If someone says:

"This index makes the query faster."

Our response should be:

"Wonderful! Show me the execution plans and benchmark results." 😂

Measure:

- Execution time.
- Rows scanned.
- Buffer activity.
- Storage consumption.
- Ingestion throughput.
- Query latency.

### Standard 04 — Understand Limitations

Every feature has limitations.

We must understand:

- What it does.
- How it works.
- When it is useful.
- When it becomes inefficient.
- What alternatives exist.

---

# 🔗 5. Technology and Toolchain

The following technologies form our practical learning environment.

| Tool | Purpose |
|---|---|
| PostgreSQL | Relational database foundation |
| TimescaleDB | Time-series database capabilities |
| SQL | Database interaction |
| psql | Command-line database client |
| Python | Data generation and application development |
| Psycopg | PostgreSQL connectivity |
| SQLAlchemy | Database toolkit and ORM |
| FastAPI | Backend application development |
| Docker | Containerised environment |
| Git | Version control |
| GitHub | Project management and collaboration |
| Grafana | Future dashboard and observability integration |

We will distinguish between tools required for Module 01 and tools introduced for later modules.

---

# 🎓 6. Academic Connections — AKTU & GATE

Our main objective is applied engineering, but the underlying knowledge also supports computer science fundamentals.

| TimescaleDB Concept | Academic Subject |
|---|---|
| Relational model | DBMS |
| Keys and constraints | DBMS |
| Normalisation | DBMS |
| ACID | DBMS |
| Transactions | DBMS |
| Indexing | DBMS |
| Query processing | DBMS |
| SQL | DBMS |
| Row and column storage | DBMS |
| Memory management | Operating Systems |
| Disk I/O | Operating Systems |
| CPU scheduling | Operating Systems |
| Partitioning | DBMS / Distributed Systems |
| Aggregation | Data Processing |
| Time complexity | Data Structures and Algorithms |

### AKTU perspective

Focus on understanding:

- Database architecture.
- Relational models.
- SQL.
- Normalisation.
- Indexing.
- Transactions.
- Query processing.
- Storage management.

### GATE perspective

Pay particular attention to:

- Relational algebra.
- Functional dependencies.
- Normalisation.
- SQL query reasoning.
- Index structures.
- Transactions and concurrency.
- File organisation.
- Query optimisation.

**Important:** TimescaleDB-specific features such as hypertables and Hypercore are industry engineering topics, not separate standard GATE syllabus subjects.

---

# 📦 7. Recommended Repository Structure

```text
TIMESCALEDB/
│
├── README.md
│
├── MODULE-01-FOUNDATIONS/
│   │
│   ├── README.md
│   │
│   ├── 01-DATABASE-FOUNDATIONS/
│   ├── 02-TIMESCALEDB-ARCHITECTURE/
│   ├── 03-DATA-MODELLING/
│   ├── 04-HYPERTABLE-ENGINEERING/
│   ├── 05-SQL-ENGINEERING/
│   ├── 06-INDEXING-QUERY-PROCESSING/
│   ├── 07-TIME-SERIES-ANALYTICS/
│   ├── 08-STORAGE-HYPERCORE/
│   ├── 09-BACKGROUND-MANAGEMENT/
│   └── 10-PRACTICAL-LABORATORIES/
│
├── MODULE-02-INDUSTRY-ENGINEERING/
│   └── README.md
│
├── MODULE-03-ADVANCED-ENGINEERING/
│   └── README.md
│
└── PROJECTS/
    └── SMART-SENSOR-INTELLIGENCE/
```

The domain folders organise our work. They do not introduce a separate chapter hierarchy.

---

# 🏆 8. Module Completion Criteria

We will not mark this module complete simply because we have read the README.

Actual learning and implementation matter.

## Conceptual completion

- [ ] Understand database fundamentals.
- [ ] Understand PostgreSQL architecture.
- [ ] Understand time-series data.
- [ ] Understand TimescaleDB architecture.
- [ ] Understand hypertables.
- [ ] Understand chunks.
- [ ] Understand SQL operations.
- [ ] Understand indexing.
- [ ] Understand query processing.
- [ ] Understand time-series analytics.
- [ ] Understand Hypercore fundamentals.
- [ ] Understand background management.

## Practical completion

- [ ] Set up TimescaleDB.
- [ ] Create time-series schemas.
- [ ] Create hypertables.
- [ ] Insert historical data.
- [ ] Execute analytical SQL.
- [ ] Create and inspect indexes.
- [ ] Analyse query plans.
- [ ] Perform time-based aggregation.
- [ ] Explore continuous aggregates.
- [ ] Explore storage behaviour.
- [ ] Integrate Python.
- [ ] Complete the Smart Sensor Intelligence project.

## Engineering completion

- [ ] Explain architectural decisions.
- [ ] Identify basic query bottlenecks.
- [ ] Understand storage trade-offs.
- [ ] Understand database maintenance.
- [ ] Document practical experiments.
- [ ] Produce reproducible results.

---

# 🌸 9. What Comes After Module 01?

Once the foundations are genuinely understood, we will enter:

# MODULE 02 — APPLIED & INDUSTRY-LEVEL ENGINEERING

That is where we will explore:

- Advanced ingestion engineering.
- High-volume data pipelines.
- Advanced hypertable engineering.
- Advanced Hypercore.
- Continuous aggregate engineering.
- Advanced time-series analytics.
- Data retention and lifecycle management.
- Python and FastAPI integration.
- Kafka and MQTT integration patterns.
- Query optimisation.
- Production performance engineering.
- Security and reliability.
- Monitoring and observability.
- Backup and disaster recovery.
- Industry-oriented application development.

Module 01 teaches us how the machine works.

Module 02 teaches us how to use that machine to solve real industry problems.

Module 03 takes us deeper into internals, research and professional engineering.

---

# 🦚 10. A Final Thought Before We Begin

Imagine two engineers.

The first engineer knows how to execute:

```sql
SELECT AVG(temperature)
FROM sensor_data;
```

The second engineer understands:

- Where the data is stored.
- How the hypertable is organised.
- Which chunks need to be accessed.
- Whether an index is useful.
- How the query is executed.
- Whether columnstore is appropriate.
- How the result can be calculated more efficiently.

Both can write SQL.

But the second engineer understands the system.

**That is the difference we are working towards.**

```text
                MODULE 01
                     │
           ┌─────────┴─────────┐
           │                   │
       UNDERSTAND           IMPLEMENT
           │                   │
           ▼                   ▼
       ARCHITECTURE          SQL
           │                   │
           ▼                   ▼
        STORAGE             ANALYTICS
           │                   │
           └─────────┬─────────┘
                     │
                     ▼
             ENGINEERING SKILLS
                     │
                     ▼
              READY FOR MODULE 02
                     │
                     ▼
                  🚀🚀🚀
```

**Remember: Don't rush to become an engineer who knows everything. Become an engineer who understands what they know.**

🦚 *Our first foundation is now laid. The real learning begins with the concepts and practical work defined in this syllabus.*
