# 🕒 TIMESCALEDB — MODULE 01
# 🌸 FOUNDATIONS & CORE ENGINEERING

**Tier:** B — Applied Engineering  
**Technology:** TimescaleDB  
**Module:** 01 of 03  
**Level:** Beginner → Intermediate → Strong Technical Foundations  
**Primary language:** SQL  
**Database foundation:** PostgreSQL

> 🦚 **Our promise:** We will not simply mention a concept and run away. Every concept, technical term, mechanism and important subtopic introduced in this module will receive an explanation, an example and an engineering perspective.

---

# 🪷 OUR LEARNING PHILOSOPHY

Before we begin, imagine we're sitting together with a laptop.

You ask:

"Bro, what is a hypertable?"

I shouldn't reply:

"A hypertable is a time-partitioned abstraction."

And then disappear. 😂

You deserve to understand:

- What problem does it solve?
- Why was it introduced?
- How does it work?
- What happens internally?
- How do we create one?
- What happens when we insert data?
- How does it improve queries?
- When can it become inefficient?
- How do engineers use it?

That is how we will study every important concept.

Our teaching pattern:

```text
       REAL-WORLD PROBLEM
               │
               ▼
       SIMPLE EXPLANATION
               │
               ▼
       TECHNICAL CONCEPT
               │
               ▼
       INTERNAL WORKING
               │
               ▼
       SQL IMPLEMENTATION
               │
               ▼
       PRACTICAL EXAMPLE
               │
               ▼
       ENGINEERING TRADE-OFFS
               │
               ▼
       TEST YOUR UNDERSTANDING
```

No blind memorisation. No unexplained terminology. No running away after defining something. Deal? 🤝

---

# PART 01 — DATABASE AND TIME-SERIES FOUNDATIONS

# 1. Understanding Databases

Let's begin with something familiar.

Imagine you own a small stationery shop.

Every day, you sell:

| Product | Quantity | Price |
|---|---:|---:|
| Notebook | 5 | ₹50 |
| Pen | 10 | ₹10 |
| Pencil | 8 | ₹5 |
| Eraser | 4 | ₹5 |

Now imagine you want to remember every sale.

You could write everything in a notebook.

But after a few years?

Thousands of pages.

Finding a particular sale would become a headache. 😭

You need a systematic way to store, organise, retrieve and modify information.

That's the basic idea behind a database.

## 1.1 What is a database?

A database is an organised collection of data that can be stored, managed, retrieved and modified using a defined system.

Think of it as a digital warehouse.

```text
              DATABASE
                  │
        ┌─────────┼─────────┐
        │         │         │
        ▼         ▼         ▼
      USERS    PRODUCTS   ORDERS
        │         │         │
        ▼         ▼         ▼
     Records    Records   Records
```

A database is more than a collection of files.

It provides ways to:

- Organise information.
- Search for information.
- Update existing information.
- Delete information.
- Control access.
- Maintain consistency.
- Handle concurrent users.
- Recover from failures.

### Example

A university database might contain:

**Students**

| student_id | name | branch |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | ECE |
| 103 | Priya | IT |

**Courses**

| course_id | course_name |
|---|---|
| 1 | DBMS |
| 2 | Operating Systems |
| 3 | Computer Networks |

**Enrollments**

| student_id | course_id |
|---|---|
| 101 | 1 |
| 101 | 2 |
| 102 | 1 |

Instead of putting everything into one enormous table, we organise information into related structures.

That makes the database easier to maintain.

## 1.2 What is a DBMS?

DBMS stands for Database Management System.

A database is where information is organised.

A DBMS is the software responsible for managing that information.

Examples:

- PostgreSQL
- MySQL
- SQLite
- Oracle Database
- Microsoft SQL Server
- MongoDB

Imagine a library.

The books are the data.

The librarian, catalogue, borrowing system and security rules together represent the management system.

A DBMS performs similar responsibilities.

### Main responsibilities of a DBMS

**1. Data storage**

It manages how information is stored on disk or other storage media.

**2. Data retrieval**

It allows applications to request particular records.

**3. Data modification**

It supports inserting, updating and deleting information.

**4. Concurrency control**

Suppose 100 students access the university database simultaneously.

The DBMS coordinates their operations to preserve correctness.

**5. Security**

It controls who can read, modify or administer data.

**6. Recovery**

If the computer crashes, the DBMS provides mechanisms to recover database state.

**7. Query processing**

It interprets queries and determines how to execute them.

## 1.3 Database versus DBMS

| Database | DBMS |
|---|---|
| Organised collection of data | Software that manages data |
| Contains stored information | Provides operations on information |
| Represents the data repository | Represents the management system |
| Example: Student database | Example: PostgreSQL |

## 1.4 What is SQL?

SQL stands for Structured Query Language.

It is the standard language used to communicate with relational databases.

Let's create a tiny database table.

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT,
    branch TEXT
);
```

This creates a table named `students`.

Insert information:

```sql
INSERT INTO students
VALUES
    (101, 'Aman', 'CSE'),
    (102, 'Rahul', 'ECE'),
    (103, 'Priya', 'IT');
```

Retrieve information:

```sql
SELECT * FROM students;
```

Update information:

```sql
UPDATE students
SET branch = 'CSE'
WHERE student_id = 102;
```

Delete information:

```sql
DELETE FROM students
WHERE student_id = 103;
```

Notice something?

We describe what information we want, rather than manually telling the database how to locate every byte on the disk.

The database engine handles the underlying execution.

That's one of SQL's most powerful ideas.

---

# 2. Relational Database Fundamentals

PostgreSQL is the foundation on which TimescaleDB operates.

So, before studying TimescaleDB, we must understand the relational model.

## 2.1 What is a relational database?

A relational database stores structured information using relations, commonly represented as tables.

Consider:

```text
              STUDENTS TABLE

       student_id | name  | branch
       ------------|-------|--------
       101         | Aman  | CSE
       102         | Rahul | ECE
       103         | Priya | IT
```

Each table represents a relation.

Each row represents a tuple.

Each column represents an attribute.

### Important terminology

| Term | Meaning | Example |
|---|---|---|
| Relation | A table-like logical structure | students |
| Tuple | A row | Aman, 101, CSE |
| Attribute | A column | student_id |
| Domain | Allowed values for an attribute | INTEGER |
| Schema | Database structure | Table definitions |
| Record | Stored row | One student |
| Primary key | Unique row identifier | student_id |
| Foreign key | Reference to another table | course_id |

## 2.2 Primary keys

A primary key uniquely identifies each record.

For example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

You cannot insert two students with the same primary key.

Why?

Because the database needs a reliable way to distinguish one record from another.

## 2.3 Foreign keys

A foreign key connects records across tables.

```sql
CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id),
    course_id INTEGER REFERENCES courses(course_id)
);
```

The foreign key ensures that the referenced student or course exists.

This is called referential integrity.

## 2.4 Normalisation

Imagine storing this:

| student_id | student_name | course_1 | course_2 |
|---|---|---|---|
| 101 | Aman | DBMS | OS |
| 102 | Rahul | DBMS | CN |

This design becomes awkward when students take many courses.

Normalisation helps organise information into appropriate relations.

Its major goals include:

- Reducing unnecessary duplication.
- Preventing update anomalies.
- Improving consistency.
- Making relationships explicit.

### First Normal Form (1NF)

Each cell should contain an atomic value according to the chosen relational model.

Bad design:

| student_id | courses |
|---|---|
| 101 | DBMS, OS, CN |

Better design:

| student_id | course |
|---|---|
| 101 | DBMS |
| 101 | OS |
| 101 | CN |

### Second Normal Form (2NF)

The table must satisfy 1NF, and every non-key attribute must depend on the whole candidate key, not merely part of a composite candidate key.

### Third Normal Form (3NF)

The table must satisfy 2NF and avoid inappropriate transitive dependencies of non-key attributes on candidate keys.

Don't worry if these terms sound heavy.

The basic lesson is:

**Store information in a way that avoids unnecessary duplication and preserves logical relationships.**

## 2.5 Transactions and ACID

A transaction is a logical unit of database work.

Imagine transferring ₹500 from Account A to Account B.

Two operations must happen:

1. Subtract ₹500 from A.
2. Add ₹500 to B.

What if the computer crashes after the first operation?

Money disappears from one account but never reaches the other.

That's unacceptable.

Transactions solve this class of problem.

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 500
WHERE account_id = 2;

COMMIT;
```

If an error occurs before committing, the application can roll back the transaction.

### ACID properties

**A — Atomicity**

All operations happen or none of them happen.

**C — Consistency**

A transaction should preserve database constraints and invariants.

**I — Isolation**

Concurrent transactions should behave according to the configured isolation level.

**D — Durability**

Committed changes should survive failures covered by the database's durability guarantees.

### Why does this matter for TimescaleDB?

Because TimescaleDB is built on PostgreSQL.

We retain PostgreSQL's transactional foundation while adding specialised time-series capabilities.

A hypertable is not a separate database engine with unrelated transaction semantics.

---

# PART 02 — UNDERSTANDING TIME-SERIES DATA

# 3. What Is Time-Series Data?

Now we reach the heart of TimescaleDB.

Imagine a digital clock.

Every second, it changes.

Now imagine attaching a temperature sensor to that clock.

Every time the clock advances, the sensor produces a reading.

```text
10:00:01 → 28.0°C
10:00:02 → 28.2°C
10:00:03 → 28.1°C
10:00:04 → 28.4°C
10:00:05 → 28.5°C
```

Each measurement has:

- A timestamp.
- A measured value.
- Sometimes a device identifier.
- Sometimes additional metadata.

A collection of measurements associated with time is called time-series data.

## 3.1 The structure of time-series data

A general time-series record might look like this:

```text
timestamp              device_id    temperature
-------------------------------------------------
2026-12-21 10:00:01       101            28.0
2026-12-21 10:00:02       101            28.2
2026-12-21 10:00:03       101            28.1
2026-12-21 10:00:04       102            30.1
2026-12-21 10:00:05       102            30.3
```

The timestamp is central to the data's meaning.

Without it, we might know a sensor reported 28°C.

But we wouldn't know when.

And that makes historical analysis difficult.

## 3.2 Characteristics of time-series data

### 1. Time ordering

Measurements are associated with particular points in time.

We often need to retrieve them chronologically.

```sql
SELECT *
FROM sensor_readings
ORDER BY time ASC;
```

`ASC` means ascending order: older timestamps first.

`DESC` means descending order: newer timestamps first.

### 2. Continuous ingestion

Time-series systems often receive new observations continuously.

For example:

```text
Sensor → Reading → Database
Sensor → Reading → Database
Sensor → Reading → Database
Sensor → Reading → Database
```

This can happen thousands or millions of times.

### 3. Historical growth

Time-series tables generally grow as new observations arrive.

A system that collects one reading per second stores:

```text
60 readings/minute
3,600 readings/hour
86,400 readings/day
2,592,000 readings/30 days
```

For 10,000 sensors:

```text
2,592,000 × 10,000
= 25,920,000,000 readings
```

That's 25.92 billion observations in 30 days.

### 4. Append-heavy workloads

Many time-series workloads primarily insert new measurements.

Historical records may be read repeatedly but updated less frequently.

This is not a universal rule.

Some systems correct historical records, receive delayed events or modify device metadata.

### 5. Time-range queries

Typical questions include:

- Find readings from the previous hour.
- Calculate today's average.
- Compare this week with last week.
- Find the maximum temperature during a particular interval.

### 6. Temporal aggregation

We often summarise data over intervals.

For example:

```text
Raw readings:

10:00:01 → 28
10:00:02 → 29
10:00:03 → 31
10:00:04 → 28

Average = 29
```

Instead of displaying every reading, an application may display one average per minute.

### 7. Retention requirements

Some raw data loses value as it becomes older.

A monitoring application might retain:

- Raw readings for 30 days.
- Hourly summaries for one year.
- Daily summaries for five years.

This is called a data retention and lifecycle strategy.

---

# 4. Time-Series Data versus Event Data

These concepts are related, but not identical.

## Time-series data

Usually represents measurements or observations associated with time.

Example:

```text
10:00 → Temperature = 28°C
10:01 → Temperature = 29°C
10:02 → Temperature = 30°C
```

## Event data

Represents something that happened.

Example:

```text
10:00 → User logged in
10:01 → Payment completed
10:02 → Product added to cart
```

An event has a timestamp, but it also represents an occurrence or state transition.

### Comparison

| Feature | Time-Series Measurement | Event Data |
|---|---|---|
| Main purpose | Record changing values | Record occurrences |
| Example | CPU usage | Server restarted |
| Data type | Numeric, categorical or structured | Structured event |
| Common analysis | Trends and aggregates | Counts and event sequences |
| Typical query | Average temperature | Number of failed logins |

A database can store both.

TimescaleDB can handle time-series measurements and time-stamped event workloads.

The correct data model depends on the event structure and query requirements.

---

# 5. Time-Series Workloads

A workload is the pattern of operations a database must perform.

Imagine two databases.

Database A receives 100,000 new readings per second.

Database B receives 100 new readings per day but performs millions of historical analytical queries.

Both contain time-series data.

But their workloads are very different.

## 5.1 Write-heavy workloads

A write-heavy workload performs many insert operations.

Example: An industrial sensor network.

```text
10,000 sensors
      │
      ▼
Continuous measurements
      │
      ▼
Database ingestion
```

Engineering priorities:

- Ingestion throughput.
- Efficient indexes.
- Suitable chunk intervals.
- Connection management.
- Batch insertion.
- Storage efficiency.

## 5.2 Read-heavy workloads

A read-heavy workload performs many queries relative to its writes.

Example: A dashboard used by thousands of people.

Engineering priorities:

- Query execution.
- Index selection.
- Caching.
- Pre-aggregation.
- Efficient time-range filtering.

## 5.3 Mixed workloads

Most real applications have both.

For example:

A server-monitoring platform continuously stores metrics while dashboards retrieve historical information.

The database must balance ingestion and querying.

## 5.4 OLTP versus OLAP

These are two important database workload categories.

### OLTP — Online Transaction Processing

OLTP systems handle operational transactions.

Examples:

- Bank transfers.
- Orders.
- User registrations.
- Inventory updates.

Typical characteristics:

- Frequent small transactions.
- Individual-row lookups.
- Inserts, updates and deletes.
- Strong transactional requirements.

### OLAP — Online Analytical Processing

OLAP systems perform analytical operations.

Examples:

- Calculate average electricity consumption.
- Find monthly revenue.
- Analyse server performance trends.
- Compare millions of historical measurements.

Typical characteristics:

- Large scans.
- Aggregations.
- Historical analysis.
- Complex queries.

### Comparison

| Feature | OLTP | OLAP |
|---|---|---|
| Main goal | Operate applications | Analyse information |
| Data access | Often individual records | Often large datasets |
| Queries | Small and frequent | Analytical and complex |
| Operations | Insert/update/delete/read | Mostly read and aggregate |
| Example | Payment processing | Monthly sales analytics |

### Where does TimescaleDB fit?

TimescaleDB is particularly suited to time-series workloads that combine continuous ingestion with analytical queries.

It can support operational applications, but it is especially valuable when the workload involves large volumes of timestamped information and historical analysis.

---

# PART 03 — POSTGRESQL AND TIMESCALEDB

# 6. Understanding PostgreSQL

PostgreSQL is an open-source object-relational database management system.

It supports:

- Relational tables.
- SQL.
- Transactions.
- Constraints.
- Indexes.
- Views.
- Stored procedures and functions.
- JSON and JSONB.
- Extensions.
- Replication capabilities.
- Multiple concurrency and isolation mechanisms.

But why are we studying it?

Because TimescaleDB runs as a PostgreSQL extension.

## 6.1 What is a PostgreSQL extension?

Imagine PostgreSQL is a smartphone.

It already has essential features.

Now you install an application that adds specialised functionality.

The phone remains the underlying device.

The application extends what you can do.

A PostgreSQL extension follows a related idea.

It adds capabilities to an existing PostgreSQL installation.

Examples include:

- PostGIS — spatial and geographic functionality.
- pg_trgm — trigram-based text similarity.
- TimescaleDB — time-series functionality.
- pg_stat_statements — SQL execution statistics.

Extensions can add:

- Data types.
- Functions.
- Operators.
- Index access methods.
- Background processing.
- Hooks into database execution mechanisms.

## 6.2 How TimescaleDB relates to PostgreSQL

```text
             APPLICATION
                  │
                  ▼
              SQL QUERY
                  │
                  ▼
           POSTGRESQL SERVER
                  │
          ┌───────┴────────┐
          │                │
          ▼                ▼
    PostgreSQL Core    TimescaleDB
          │                │
          │         Time-Series Logic
          │                │
          └───────┬────────┘
                  │
                  ▼
             DATA STORAGE
```

TimescaleDB integrates with PostgreSQL's internal systems.

It extends functionality in areas such as:

- Data organisation.
- Query planning.
- Query execution.
- Time-based partition management.
- Background processing.
- Analytical storage.

The application still communicates through PostgreSQL-compatible interfaces.

## 6.3 Why not create an entirely new database?

Using PostgreSQL as the foundation provides important advantages.

**Existing SQL knowledge**

Developers can use familiar SQL.

**Existing ecosystem**

Applications can use PostgreSQL drivers and compatible tools.

**Relational capabilities**

Time-series information can be related to customers, devices, products and other entities.

**Transaction support**

PostgreSQL provides established transaction mechanisms.

**Operational maturity**

Many developers and database administrators already understand PostgreSQL.

The important trade-off is that TimescaleDB also inherits PostgreSQL's underlying operational considerations.

You still need to understand:

- PostgreSQL memory configuration.
- WAL.
- Vacuum.
- Connections.
- Query planning.
- Indexes.
- Replication.
- Backup and recovery.

Installing TimescaleDB does not magically eliminate those responsibilities. 😄

---

# 7. TimescaleDB Architecture

Let's put the pieces together.

```text
                  CLIENT
                    │
                    ▼
               POSTGRESQL
                    │
          ┌─────────▼─────────┐
          │   SQL INTERFACE   │
          └─────────┬─────────┘
                    │
          ┌─────────▼─────────┐
          │   QUERY PLANNER   │
          └─────────┬─────────┘
                    │
          ┌─────────▼─────────┐
          │   TIMESCALEDB     │
          │    EXTENSION      │
          └─────────┬─────────┘
                    │
       ┌────────────┼─────────────┐
       │            │             │
       ▼            ▼             ▼
   HYPERTABLES   HYPERCORE    BACKGROUND
       │            │          JOBS
       ▼            ▼             │
    CHUNKS       STORAGE          ▼
       │         MANAGEMENT   POLICIES
       │            │
       └──────┬─────┘
              │
              ▼
        POSTGRESQL STORAGE
```

Let's understand every major component.

## 7.1 SQL interface

The application sends SQL statements.

For example:

```sql
SELECT AVG(temperature)
FROM sensor_readings
WHERE time >= NOW() - INTERVAL '1 day';
```

The database receives the query and processes it.

## 7.2 Query planner

The query planner determines an execution strategy.

For example, should the database:

- Perform a sequential scan?
- Use an index?
- Exclude irrelevant chunks?
- Use parallel execution?
- Perform an aggregation?

The planner tries to choose an efficient plan based on available information and cost estimates.

## 7.3 Hypertable manager

A hypertable is the logical table abstraction through which we interact with time-series data.

Internally, it is divided into chunks.

We will understand this in detail later.

## 7.4 Storage engine

TimescaleDB supports rowstore and columnstore storage through Hypercore.

The choice of storage layout influences:

- Insert behaviour.
- Compression.
- Query performance.
- Data organisation.
- Storage consumption.

## 7.5 Background jobs

Some database operations can run automatically in the background.

Examples:

- Refreshing continuous aggregates.
- Managing retention policies.
- Converting eligible data into columnstore.
- Performing scheduled maintenance.

These jobs reduce the need for applications to manually perform every maintenance operation.

---

# PART 04 — TIME AND DATA MODELLING

# 8. Understanding Timestamps

A timestamp represents a particular point in time or a date-and-time value.

Time-series databases depend heavily on timestamps.

But there is an important trap.

**Not all timestamp representations mean the same thing.**

## 8.1 TIMESTAMP

In PostgreSQL:

```sql
TIMESTAMP
```

represents a date and time without time-zone information.

Example:

```text
2026-12-21 10:30:00
```

The database stores the date-time value without automatically identifying a global instant.

## 8.2 TIMESTAMPTZ

```sql
TIMESTAMPTZ
```

represents a timestamp with time-zone-aware interpretation.

PostgreSQL normalises the instant internally and displays it according to the current session time zone.

Example:

```sql
SELECT TIMESTAMPTZ '2026-12-21 10:30:00+05:30';
```

This identifies an instant in time.

The session time zone affects how it is displayed.

### Why does this matter?

Imagine two sensors:

- Sensor A operates in India.
- Sensor B operates in the United States.

Both report their local clock time as 10:00 AM.

Are these measurements simultaneous?

Not necessarily.

Their time zones differ.

For globally distributed systems, storing unambiguous instants is essential.

A common practice is:

**Store timestamps as TIMESTAMPTZ and use UTC consistently in application logic and system design.**

Display local time when needed.

## 8.3 Time zones versus UTC

UTC is the global reference standard used for timekeeping.

For example:

```text
India:       UTC+05:30
New York:    UTC-05:00 during standard time
London:      UTC+00:00 during standard time
```

A timestamp such as:

```text
2026-12-21 10:00:00+05:30
```

can be converted to UTC:

```text
2026-12-21 04:30:00+00:00
```

Both represent the same instant.

## 8.4 Daylight Saving Time

Some regions adjust clocks seasonally.

This creates situations where local clock times may be repeated or skipped.

For example, a local time of 02:30 may occur twice during a clock rollback, or not occur at all during a clock advance.

Therefore, storing ambiguous local timestamps can create problems.

Use time-zone-aware instants for event recording.

---

# 9. Data Types Used in Time-Series Systems

A data type defines what kind of value a column can store.

Let's design a sensor table.

```sql
CREATE TABLE sensor_readings (
    time TIMESTAMPTZ NOT NULL,
    device_id BIGINT NOT NULL,
    temperature DOUBLE PRECISION,
    humidity REAL,
    battery_voltage NUMERIC(6, 2),
    is_active BOOLEAN,
    status TEXT
);
```

Now let's understand every type.

## 9.1 BIGINT

Stores large signed integers.

```sql
device_id BIGINT
```

Useful for identifiers and large numeric values.

## 9.2 INTEGER

Stores 32-bit signed integers.

```sql
reading_count INTEGER
```

Use it when the expected numeric range fits.

## 9.3 SMALLINT

Stores smaller signed integers.

Useful for compact values with limited ranges.

## 9.4 REAL

Stores single-precision floating-point numbers.

```sql
humidity REAL
```

It uses approximately 4 bytes.

It has less precision than DOUBLE PRECISION.

## 9.5 DOUBLE PRECISION

Stores double-precision floating-point values.

```sql
temperature DOUBLE PRECISION
```

Useful for many scientific measurements and approximate numerical calculations.

However, floating-point numbers cannot represent every decimal value exactly.

For financial values requiring exact decimal arithmetic, NUMERIC is generally preferable.

## 9.6 NUMERIC

Stores exact decimal values within its supported precision and scale.

```sql
battery_voltage NUMERIC(6, 2)
```

This allows up to six total digits, with two digits after the decimal point.

For example:

```text
1234.56
```

## 9.7 TEXT

Stores variable-length text.

```sql
status TEXT
```

Examples:

```text
ACTIVE
WARNING
OFFLINE
```

## 9.8 BOOLEAN

Stores true or false, with SQL's additional NULL state.

```sql
is_active BOOLEAN
```

## 9.9 JSONB

Stores JSON data in PostgreSQL's decomposed binary representation.

Example:

```sql
metadata JSONB
```

Insert:

```sql
INSERT INTO sensor_readings_metadata
VALUES (
    101,
    '{"location": "Delhi", "model": "S-100"}'
);
```

JSONB is useful when records contain flexible metadata.

But don't put every field into JSONB simply because it is convenient.

Frequently queried and important fields often deserve explicit columns.

## 9.10 Choosing the correct data type

| Data | Suitable Type |
|---|---|
| Event timestamp | TIMESTAMPTZ |
| Device identifier | BIGINT |
| Temperature | DOUBLE PRECISION |
| Humidity | REAL or DOUBLE PRECISION |
| Exact financial value | NUMERIC |
| Device status | TEXT or an appropriate constrained type |
| Active flag | BOOLEAN |
| Flexible metadata | JSONB |

### Engineering warning

Choosing data types affects:

- Storage size.
- Precision.
- Index size.
- Arithmetic behaviour.
- Query performance.
- Data correctness.

Don't choose a type merely because it accepts your current example.

Think about the full range of values your system may receive.

---

# 10. Designing a Time-Series Schema

Let's build a real example.

Suppose we operate an IoT platform.

We have:

- Multiple devices.
- Each device has a location.
- Each device sends temperature and humidity.
- Every measurement has a timestamp.

A basic design:

```sql
CREATE TABLE sensor_readings (
    time TIMESTAMPTZ NOT NULL,
    device_id BIGINT NOT NULL,
    temperature DOUBLE PRECISION,
    humidity DOUBLE PRECISION
);
```

Why do we need these columns?

**time:** When was the reading produced?

**device_id:** Which device produced it?

**temperature:** What temperature was measured?

**humidity:** What humidity was measured?

## 10.1 Wide-table design

A wide-table design stores multiple related measurements in one row.

```text
time                  device_id  temperature  humidity
--------------------------------------------------------
10:00:01              101        28.2          60.1
10:00:02              101        28.3          60.2
```

This is often a natural model for sensor readings.

## 10.2 Narrow-table design

A narrow model stores individual measurements as separate rows.

```text
time       device_id    metric       value
------------------------------------------------
10:00:01   101          temperature  28.2
10:00:01   101          humidity     60.1
10:00:02   101          temperature  28.3
10:00:02   101          humidity     60.2
```

This design is more flexible when devices produce different measurement types.

But it may create more rows and require more complicated queries.

## 10.3 Which design should we use?

It depends.

Wide tables are often suitable when:

- Devices share a stable set of measurements.
- Queries commonly retrieve several measurements together.
- The schema is relatively consistent.

Narrow tables can be suitable when:

- Measurement types vary substantially.
- The data model is highly dynamic.
- New metric types appear frequently.

There is no universally correct design.

Choose according to the workload.

## 10.4 High-cardinality data

Cardinality refers to the number of distinct values in a column or combination of columns.

Suppose:

```text
status:
ACTIVE
WARNING
OFFLINE
```

This has low cardinality.

But:

```text
device_id:
1
2
3
...
10,000,000
```

This can have high cardinality.

Why does it matter?

High-cardinality dimensions can affect:

- Index size.
- Storage consumption.
- Partitioning decisions.
- Grouping performance.
- Query planning.

A common beginner mistake is assuming that adding more partition dimensions always improves performance.

It doesn't.

More partitions can increase management overhead and create small chunks.

Use additional partitioning dimensions only when justified by workload characteristics.

---

# PART 05 — HYPERTABLES AND CHUNKS

# 11. What Is a Hypertable?

Now we arrive at one of TimescaleDB's most important concepts.

Imagine a school has 10 years of attendance records.

Instead of organising everything into separate physical tables manually:

```text
attendance_2020
attendance_2021
attendance_2022
attendance_2023
...
```

you would prefer one logical table.

You want to ask:

```sql
SELECT *
FROM attendance
WHERE attendance_date >= '2025-01-01';
```

You don't want to manually search each year's table.

A hypertable provides a logical table abstraction over multiple time-partitioned chunks.

```text
                HYPERTABLE
                     │
          ┌──────────┼──────────┐
          │          │          │
          ▼          ▼          ▼
        CHUNK 1    CHUNK 2    CHUNK 3
          │          │          │
          ▼          ▼          ▼
       January    February     March
```

To the application, it behaves like one table.

Internally, TimescaleDB manages multiple chunks.

## 11.1 Why do hypertables exist?

A conventional table can grow extremely large.

When a query needs historical data, the database may need to inspect a large amount of information.

Partitioning allows data to be organised into smaller physical units.

For time-series workloads, time is a natural partitioning dimension.

For example:

```text
January readings → Chunk 1
February readings → Chunk 2
March readings → Chunk 3
```

If a query requests February, the database may avoid scanning January and March.

This is called partition pruning or chunk exclusion.

## 11.2 Creating a hypertable

First, create a normal PostgreSQL table.

```sql
CREATE TABLE sensor_readings (
    time TIMESTAMPTZ NOT NULL,
    device_id BIGINT NOT NULL,
    temperature DOUBLE PRECISION,
    humidity DOUBLE PRECISION
);
```

Now convert it into a hypertable:

```sql
SELECT create_hypertable(
    'sensor_readings',
    'time'
);
```

The first argument is the table name.

The second argument is the time-partitioning column.

This is the classic `create_hypertable` API.

Newer TimescaleDB releases also support newer table-creation syntax and configuration options. We will use syntax appropriate to the installed version in our practical environment.

## 11.3 Inserting into a hypertable

The application does not need to choose a chunk manually.

```sql
INSERT INTO sensor_readings
VALUES
(
    '2026-12-21 10:00:00+05:30',
    101,
    28.5,
    60.2
);
```

TimescaleDB routes the row to the appropriate chunk.

That is one of the biggest advantages.

## 11.4 Querying a hypertable

```sql
SELECT *
FROM sensor_readings
WHERE time >= '2026-12-21 00:00:00+05:30'
ORDER BY time DESC;
```

We query the logical hypertable.

We don't manually query every chunk.

## 11.5 What is a chunk?

A chunk is an underlying physical table representing a subset of a hypertable's data.

Each chunk corresponds to a particular partition interval and, where configured, a partition-key region.

Example:

```text
HYPERTABLE: sensor_readings

Chunk 1:
December 01 – December 07

Chunk 2:
December 08 – December 14

Chunk 3:
December 15 – December 21

Chunk 4:
December 22 – December 28
```

The intervals are illustrative.

The actual chunk interval depends on configuration and data organisation.

## 11.6 What is chunk interval?

The chunk interval determines the time range represented by a chunk.

Suppose the interval is seven days.

New time ranges are organised into chunks corresponding to seven-day intervals.

Why does this matter?

Because chunk size influences:

- Index size.
- Memory usage.
- Query planning.
- Ingestion performance.
- Maintenance overhead.
- Storage management.

A very large interval can create enormous chunks.

A very small interval can create too many chunks.

Both can be inefficient.

## 11.7 Chunk sizing

A useful starting point is to ensure that the active chunk and its indexes fit comfortably within available memory.

Why?

Imagine repeatedly inserting data into indexes much larger than available memory.

The database may repeatedly read and write index pages from disk.

This can create I/O pressure.

A smaller active working set can improve cache locality.

However, don't treat any fixed percentage of RAM as a universal law.

Measure:

- Active chunk size.
- Index size.
- Memory available.
- Insert rate.
- Query patterns.
- Number of active chunks.

Then tune the interval.

## 11.8 Changing chunk interval

The interval for future chunks can be changed.

Example:

```sql
SELECT set_chunk_time_interval(
    'sensor_readings',
    INTERVAL '1 day'
);
```

This affects subsequent chunk creation.

It does not automatically repartition all existing chunks.

That distinction matters.

## 11.9 Space partitioning

Sometimes time alone is insufficient.

Imagine 100,000 devices continuously sending measurements.

You may also want to divide data according to a device-related partitioning dimension.

This is commonly called space partitioning.

Conceptually:

```text
                 HYPERTABLE
                      │
                TIME DIMENSION
                      │
          ┌───────────┴───────────┐
          │                       │
          ▼                       ▼
       TIME RANGE A            TIME RANGE B
          │                       │
      ┌───┴───┐               ┌───┴───┐
      │       │               │       │
      ▼       ▼               ▼       ▼
   DEVICE   DEVICE          DEVICE   DEVICE
   GROUP 1  GROUP 2         GROUP 1  GROUP 2
```

TimescaleDB can partition by a time dimension and an additional partitioning dimension.

But be careful.

Creating many space partitions can increase the number of chunks and the management overhead.

Use it only when the workload benefits.

## 11.10 Chunk pruning

Suppose we have 100 chunks.

A query asks:

```sql
SELECT AVG(temperature)
FROM sensor_readings
WHERE time >= '2026-12-15'
  AND time < '2026-12-16';
```

If the data is partitioned by time, the planner can exclude chunks that cannot contain the requested interval.

```text
100 CHUNKS
    │
    ▼
TIME-RANGE ANALYSIS
    │
    ▼
RELEVANT CHUNKS
    │
    ▼
QUERY EXECUTION
```

This reduces unnecessary scanning.

However, pruning is not guaranteed to eliminate all irrelevant work in every query.

Query predicates, functions, parameter handling and planner knowledge all matter.

## 11.11 Hypertable versus ordinary table

| Feature | PostgreSQL Table | TimescaleDB Hypertable |
|---|---|---|
| SQL access | Yes | Yes |
| Relational constraints | Yes | Supported with hypertable-specific rules |
| Time partition management | Manual or declarative partitioning | TimescaleDB-managed chunks |
| Automatic chunk creation | Not inherently | Yes |
| Chunk pruning | Partition pruning where configured | Hypertable-aware chunk exclusion |
| Time-series policies | Not built in | TimescaleDB capabilities |

## 11.12 Inspecting chunks

TimescaleDB provides information views for inspecting hypertables and chunks.

For example:

```sql
SELECT *
FROM timescaledb_information.hypertables;
```

And:

```sql
SELECT *
FROM timescaledb_information.chunks;
```

These help administrators understand how the logical hypertable is organised physically.

---

# PART 06 — SQL AND TIME-SERIES OPERATIONS

# 12. Inserting Time-Series Data

Let's insert some real sensor readings.

```sql
INSERT INTO sensor_readings
(
    time,
    device_id,
    temperature,
    humidity
)
VALUES
(
    '2026-12-21 10:00:00+05:30',
    101,
    28.5,
    60.2
);
```

## 12.1 Inserting multiple records

```sql
INSERT INTO sensor_readings
(
    time,
    device_id,
    temperature,
    humidity
)
VALUES
    ('2026-12-21 10:00:00+05:30', 101, 28.5, 60.2),
    ('2026-12-21 10:01:00+05:30', 101, 28.6, 60.4),
    ('2026-12-21 10:02:00+05:30', 101, 28.8, 60.5);
```

This is a multi-row insert.

It is often more efficient than sending many independent insert statements.

## 12.2 Selecting records

```sql
SELECT *
FROM sensor_readings;
```

## 12.3 Filtering by time

```sql
SELECT *
FROM sensor_readings
WHERE time >= NOW() - INTERVAL '1 hour';
```

This retrieves records from the previous hour relative to the database's current time.

## 12.4 Filtering by device

```sql
SELECT *
FROM sensor_readings
WHERE device_id = 101;
```

## 12.5 Combining conditions

```sql
SELECT *
FROM sensor_readings
WHERE device_id = 101
  AND time >= NOW() - INTERVAL '24 hours';
```

## 12.6 Sorting records

```sql
SELECT *
FROM sensor_readings
ORDER BY time DESC
LIMIT 10;
```

This retrieves the ten most recent readings.

## 12.7 Updating records

Suppose a sensor sent an incorrect measurement.

```sql
UPDATE sensor_readings
SET temperature = 29.1
WHERE device_id = 101
  AND time = '2026-12-21 10:00:00+05:30';
```

TimescaleDB supports SQL updates, subject to the capabilities and restrictions of the particular table, storage state and operation.

For very large historical corrections, understand the underlying storage and operational cost before running broad updates.

## 12.8 Deleting records

```sql
DELETE FROM sensor_readings
WHERE device_id = 101
  AND time < NOW() - INTERVAL '30 days';
```

This deletes matching rows.

But when you need to remove large amounts of old time-series data, chunk-level removal may be much more efficient.

We will understand that in the retention section.

---

# 13. Upserts and Conflict Handling

An upsert means:

- Insert a record if it doesn't exist.
- Update the existing record if a defined conflict occurs.

Imagine a sensor sends the same timestamp and device ID twice.

We want the combination of timestamp and device ID to identify a measurement.

We can define:

```sql
CREATE TABLE sensor_readings (
    time TIMESTAMPTZ NOT NULL,
    device_id BIGINT NOT NULL,
    temperature DOUBLE PRECISION,
    humidity DOUBLE PRECISION,
    PRIMARY KEY (time, device_id)
);
```

Then:

```sql
INSERT INTO sensor_readings
VALUES (
    '2026-12-21 10:00:00+05:30',
    101,
    28.5,
    60.2
)
ON CONFLICT (time, device_id)
DO UPDATE
SET
    temperature = EXCLUDED.temperature,
    humidity = EXCLUDED.humidity;
```

`EXCLUDED` refers to the row proposed for insertion.

This pattern is useful for handling repeated delivery of the same logical observation.

### Important engineering detail

Hypertables impose rules on unique indexes and constraints.

Unique constraints generally need to include the partitioning columns so uniqueness can be enforced across chunks correctly.

Therefore, don't assume that a unique constraint on `device_id` alone will work on every hypertable.

Design keys with the partitioning structure in mind.

---

# 14. Aggregation Fundamentals

An aggregate function summarises multiple records.

Imagine:

```text
28
29
30
31
32
```

Instead of retrieving every value, we can calculate:

- Average.
- Minimum.
- Maximum.
- Sum.
- Count.

## 14.1 COUNT

```sql
SELECT COUNT(*)
FROM sensor_readings;
```

Counts rows.

## 14.2 AVG

```sql
SELECT AVG(temperature)
FROM sensor_readings;
```

Calculates the average of non-NULL temperature values.

## 14.3 MIN

```sql
SELECT MIN(temperature)
FROM sensor_readings;
```

Returns the minimum non-NULL temperature.

## 14.4 MAX

```sql
SELECT MAX(temperature)
FROM sensor_readings;
```

Returns the maximum.

## 14.5 SUM

```sql
SELECT SUM(temperature)
FROM sensor_readings;
```

Adds non-NULL values.

Remember: summing temperature readings is mathematically possible, but often not a meaningful business metric. Choose aggregates according to the meaning of your data.

## 14.6 GROUP BY

Suppose we have measurements from several devices.

```sql
SELECT
    device_id,
    AVG(temperature)
FROM sensor_readings
GROUP BY device_id;
```

This calculates one average per device.

## 14.7 HAVING

`WHERE` filters rows before grouping.

`HAVING` filters groups after aggregation.

```sql
SELECT
    device_id,
    AVG(temperature) AS avg_temp
FROM sensor_readings
GROUP BY device_id
HAVING AVG(temperature) > 30;
```

This returns devices whose average temperature is above 30.

---

# 15. Time Bucketing

Now comes one of the most useful TimescaleDB concepts.

Suppose a device produces one reading every second.

You have:

```text
10:00:01 → 28
10:00:02 → 29
10:00:03 → 30
10:00:04 → 31
10:00:05 → 32
```

Displaying every reading is unnecessary for many dashboards.

You may want one average per minute.

This is called time bucketing.

A time bucket groups timestamps into defined intervals.

## 15.1 Using time_bucket()

```sql
SELECT
    time_bucket(INTERVAL '1 minute', time) AS bucket,
    AVG(temperature) AS avg_temperature
FROM sensor_readings
GROUP BY bucket
ORDER BY bucket;
```

Let's understand it.

`INTERVAL '1 minute'` specifies the bucket width.

`time` is the timestamp column.

`AVG(temperature)` calculates the average within each bucket.

`GROUP BY bucket` groups measurements by their calculated interval.

Conceptually:

```text
RAW READINGS

10:00:01 → 28
10:00:02 → 29
10:00:03 → 30
10:00:04 → 31
10:00:05 → 32
       │
       ▼
TIME BUCKET: 1 MINUTE
       │
       ▼
10:00 → Average: 30
```

## 15.2 Different bucket sizes

Hourly:

```sql
time_bucket(INTERVAL '1 hour', time)
```

Daily:

```sql
time_bucket(INTERVAL '1 day', time)
```

Weekly:

```sql
time_bucket(INTERVAL '1 week', time)
```

Monthly:

```sql
time_bucket(INTERVAL '1 month', time)
```

## 15.3 Why is time bucketing useful?

It reduces the amount of information a dashboard needs to display.

It supports:

- Daily summaries.
- Hourly metrics.
- Monthly consumption.
- Monitoring charts.
- Financial analytics.
- Long-term trends.

## 15.4 Bucket boundaries

A bucket is not just a label.

Its start and end boundaries matter.

For example, hourly buckets usually represent intervals such as:

```text
10:00:00 – 10:59:59.999...
11:00:00 – 11:59:59.999...
```

The exact timestamp alignment and time-zone behaviour should be considered, especially when working with calendar-based reporting.

---

# 16. Window Functions

An aggregate combines multiple rows into a summary.

A window function calculates a value over related rows while retaining individual rows in the result.

Example:

```sql
SELECT
    time,
    device_id,
    temperature,
    AVG(temperature) OVER (
        PARTITION BY device_id
        ORDER BY time
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_average
FROM sensor_readings;
```

Let's decode it.

`PARTITION BY device_id` separates calculations by device.

`ORDER BY time` establishes the order.

`2 PRECEDING AND CURRENT ROW` uses the current row and the two preceding rows.

This gives a moving average over three observations where enough preceding rows exist.

### Why is this useful?

- Trend analysis.
- Moving averages.
- Running totals.
- Ranking.
- Change detection.
- Historical comparisons.

### Aggregate versus window function

| Aggregate | Window Function |
|---|---|
| Usually combines rows into fewer result rows | Retains individual result rows |
| GROUP BY is common | OVER clause is used |
| Summarises groups | Calculates across related rows |

---

# 17. Joins with Relational Tables

One of PostgreSQL's strengths is that time-series information can be joined with normal relational data.

Suppose:

**devices**

| device_id | location |
|---|---|
| 101 | Delhi |
| 102 | Mumbai |

**sensor_readings**

| device_id | temperature |
|---|---:|
| 101 | 28.5 |
| 102 | 30.2 |

We want to display temperature alongside location.

```sql
SELECT
    d.location,
    r.time,
    r.temperature
FROM sensor_readings r
JOIN devices d
    ON r.device_id = d.device_id;
```

This is a relational join.

It allows applications to combine operational metadata with historical measurements.

### Why does this matter?

A sensor reading alone might say:

```text
device_id = 101
temperature = 28.5
```

But the application may need:

```text
Location = Delhi
Temperature = 28.5°C
```

The relational model makes this possible.

---

# 18. Subqueries and CTEs

## 18.1 Subquery

A subquery is a query inside another query.

Example:

```sql
SELECT *
FROM sensor_readings
WHERE temperature > (
    SELECT AVG(temperature)
    FROM sensor_readings
);
```

First, the inner query calculates the average temperature.

Then, the outer query finds readings above that average.

## 18.2 Common Table Expression

A CTE gives a query result a temporary name within a larger statement.

```sql
WITH daily_stats AS (
    SELECT
        time_bucket(INTERVAL '1 day', time) AS day,
        AVG(temperature) AS avg_temperature
    FROM sensor_readings
    GROUP BY day
)
SELECT *
FROM daily_stats
WHERE avg_temperature > 30;
```

Think of a CTE as a named intermediate result.

It makes complex SQL easier to read.

A CTE is not automatically faster than a subquery. The optimiser's behaviour and the query structure determine execution.

---

# PART 07 — INDEXING AND QUERY EXECUTION

# 19. What Is an Index?

Imagine searching for a particular word in a 1,000-page book.

You could read every page.

Or you could use the index at the end.

A database index is a data structure that helps locate relevant rows without necessarily scanning the entire table.

## 19.1 B-tree index

B-tree indexes are PostgreSQL's default index type for many common operations.

Example:

```sql
CREATE INDEX idx_sensor_device
ON sensor_readings(device_id);
```

This creates an index on `device_id`.

A query such as:

```sql
SELECT *
FROM sensor_readings
WHERE device_id = 101;
```

may use the index if the planner estimates that it is beneficial.

## 19.2 Composite index

A composite index contains multiple columns.

```sql
CREATE INDEX idx_sensor_device_time
ON sensor_readings(device_id, time DESC);
```

This can be useful for queries that filter by device and retrieve recent readings.

```sql
SELECT *
FROM sensor_readings
WHERE device_id = 101
ORDER BY time DESC
LIMIT 20;
```

The order of columns matters.

An index on:

```text
(device_id, time)
```

is not identical to:

```text
(time, device_id)
```

The best ordering depends on the query patterns.

## 19.3 BRIN index

BRIN stands for Block Range INdex.

Instead of storing an index entry for every individual row, it stores summaries for ranges of table blocks.

It can be useful when values correlate with the physical ordering of records.

For example, append-heavy time-series data may have timestamps that broadly increase with physical storage order.

A BRIN index can be compact.

But it is lossy: matching block ranges may still require rechecking individual rows.

## 19.4 Indexing trade-offs

Indexes are not free.

They consume:

- Disk space.
- Memory when cached.
- CPU during maintenance.
- Additional work during inserts and updates.

Creating 20 indexes on a high-ingestion table may reduce insert throughput.

A good database engineer creates indexes based on real query patterns.

---

# 20. Understanding Query Execution Plans

How do we know whether a query is efficient?

We inspect its execution plan.

PostgreSQL provides:

```sql
EXPLAIN
SELECT *
FROM sensor_readings
WHERE device_id = 101;
```

This shows the planner's estimated execution strategy.

For actual runtime measurements:

```sql
EXPLAIN ANALYZE
SELECT *
FROM sensor_readings
WHERE device_id = 101;
```

`EXPLAIN ANALYZE` executes the query and reports actual execution information.

### Common scan types

**Sequential Scan**

Reads rows by scanning the table or relevant relation.

**Index Scan**

Uses an index to locate matching rows.

**Bitmap Index Scan**

Uses an index to build a bitmap of matching row locations.

**Bitmap Heap Scan**

Uses that bitmap to visit relevant table pages.

**Chunk Append**

Combines results across relevant chunks in hypertable queries.

The exact plan depends on the query and database version.

## 20.1 Why might PostgreSQL ignore an index?

Suppose a table contains 100 rows.

An index lookup might be more expensive than simply scanning all 100 rows.

Or perhaps 90% of rows match the condition.

The planner may decide that a sequential scan is cheaper.

An index existing does not mean it must always be used.

## 20.2 Statistics

PostgreSQL maintains statistics about table contents.

These help the planner estimate:

- How many rows will match.
- How selective a condition is.
- Which scan is suitable.
- Which join strategy may be efficient.

`ANALYZE` updates planner statistics.

```sql
ANALYZE sensor_readings;
```

`EXPLAIN ANALYZE` is especially useful because it lets us compare estimated and actual behaviour.

---

# PART 08 — TIME-SERIES ANALYTICS

# 21. Gap Filling

Imagine a sensor sends:

```text
10:00 → 28°C
10:01 → 29°C
10:02 → No reading
10:03 → 30°C
10:04 → No reading
10:05 → 31°C
```

A normal aggregation may return only buckets containing data.

But a monitoring dashboard might need every minute displayed.

Missing observations create gaps.

Gap filling helps represent missing time buckets in a query result.

TimescaleDB provides functionality such as `time_bucket_gapfill`.

Conceptually:

```text
10:00 → 28
10:01 → 29
10:02 → NULL
10:03 → 30
10:04 → NULL
10:05 → 31
```

The missing bucket can now be represented.

## 21.1 Why is gap filling useful?

- Monitoring dashboards.
- Sensor analytics.
- Historical trend visualisation.
- Financial data analysis.
- Missing-data investigation.

## 21.2 LOCF

LOCF stands for Last Observation Carried Forward.

Suppose:

```text
10:00 → 28
10:01 → 29
10:02 → Missing
10:03 → 30
```

LOCF fills the missing value using the last available observation.

```text
10:00 → 28
10:01 → 29
10:02 → 29
10:03 → 30
```

This can be useful when the last known state remains valid until a new observation arrives.

But it can be misleading for rapidly changing measurements.

For example, carrying forward a temperature reading for several hours may hide an important failure.

Always consider the meaning of missing data.

## 21.3 Interpolation

Interpolation estimates missing values using neighbouring observations.

Example:

```text
10:00 → 20
10:01 → Missing
10:02 → 24
```

A simple linear interpolation estimates:

```text
10:01 → 22
```

But this is an estimate, not a real sensor reading.

Never confuse generated values with observed values.

---

# 22. Time-Weighted Averages

Suppose a machine operates at different power levels.

```text
10:00 → 100 watts
10:01 → 200 watts
10:10 → 200 watts
```

A simple average of recorded values treats each observation equally.

But the time intervals are not equal.

If the machine remained at 100 watts for one minute and 200 watts for nine minutes, the time-weighted average is:

```text
(100 × 1 + 200 × 9) / 10

= 190 watts
```

A simple average would produce:

```text
(100 + 200 + 200) / 3

= 166.67 watts
```

These answers differ because the observations represent unequal durations.

TimescaleDB Toolkit provides time-weighted aggregation capabilities for suitable workloads.

This is particularly important for:

- Energy consumption.
- Financial prices.
- Sensor states.
- Performance metrics.

The correct weighting model depends on what each observation represents.

---

# 23. Counter Data

A counter is a value that generally increases over time.

Examples:

- Total network bytes transmitted.
- Total requests processed.
- Total electricity consumption.
- Total packets received.

Suppose:

```text
10:00 → 100
10:01 → 120
10:02 → 150
10:03 → 190
```

The increases are:

```text
10:00 → 0
10:01 → 20
10:02 → 30
10:03 → 40
```

These increases can represent activity during each interval.

But there is a complication.

## Counter resets

Suppose a server restarts.

```text
10:00 → 1000
10:01 → 1050
10:02 → 1100
10:03 → 10
10:04 → 40
```

The counter suddenly decreases.

This may indicate a reset rather than negative activity.

A naive subtraction produces an incorrect result.

Counter-aware aggregation must account for resets and the semantics of the underlying measurement.

TimescaleDB Toolkit includes counter-oriented functions for these use cases.

---

# 24. Statistical Summaries and Percentiles

An average does not tell the complete story.

Imagine two servers.

**Server A response times:**

```text
10, 11, 12, 13, 14 milliseconds
```

**Server B response times:**

```text
5, 5, 5, 5, 40 milliseconds
```

Both have different distributions.

For monitoring systems, percentiles can be more informative than averages.

## 24.1 Percentiles

The 95th percentile, commonly written P95, represents a threshold at or below which approximately 95% of observations fall, according to the chosen percentile definition.

If P95 response time is 300 ms, roughly 95% of observations are at or below that threshold.

This is useful for understanding tail latency.

## 24.2 Exact versus approximate percentiles

Exact percentiles can require substantial computation over large datasets.

Approximate percentile algorithms use compact summaries to reduce computation and memory requirements.

TimescaleDB Toolkit provides statistical and approximate aggregation functionality.

Choose the method based on required accuracy and workload.

---

# 25. TimescaleDB Toolkit and Hyperfunctions

The Toolkit extends the analytical capabilities available for time-series data.

Think of normal SQL functions as basic tools.

Toolkit adds specialised instruments for more advanced measurements.

Examples of analytical areas include:

- Time-weighted averages.
- Counter aggregation.
- Percentile approximation.
- Statistical summaries.
- State tracking.
- Time-series transformations.

A hyperfunction is a specialised function or aggregate designed for analytical workloads.

For example, a Toolkit counter aggregate can help analyse a cumulative counter while accounting for reset behaviour.

The exact function signatures depend on the installed Toolkit version.

We will verify them against the corresponding official documentation when implementing them.

---

# PART 09 — STORAGE AND HYPERCORE

# 26. Row-Oriented Storage

Imagine a spreadsheet.

```text
time       device_id   temperature   humidity
------------------------------------------------
10:00      101         28             60
10:01      101         29             61
10:02      102         30             62
```

In row-oriented storage, values belonging to a row are organised together.

Conceptually:

```text
ROW 1:
[time][device_id][temperature][humidity]

ROW 2:
[time][device_id][temperature][humidity]

ROW 3:
[time][device_id][temperature][humidity]
```

This is useful when operations frequently retrieve or modify complete records.

PostgreSQL's ordinary table storage uses a row-oriented heap representation.

## 26.1 Advantages

- Good for individual-row access.
- Useful for transactional operations.
- Natural representation of relational records.
- Suitable for many insert/update workloads.

## 26.2 Limitations

Suppose you have one billion rows and want only the temperature column.

A row-oriented system may need to access data organised alongside other columns.

This can increase unnecessary data movement for analytical scans.

---

# 27. Column-Oriented Storage

Now imagine storing each column together.

```text
TIME:
10:00, 10:01, 10:02

DEVICE:
101, 101, 102

TEMPERATURE:
28, 29, 30

HUMIDITY:
60, 61, 62
```

Instead of organising complete rows together, a columnstore organises values by column.

## 27.1 Why is this useful?

Suppose we ask:

```sql
SELECT AVG(temperature)
FROM sensor_readings;
```

We only need the temperature column.

A column-oriented layout can avoid reading unrelated columns.

## 27.2 Advantages

- Efficient analytical scans.
- Reduced unnecessary column reads.
- Better compression opportunities.
- Suitable for aggregations over large datasets.

## 27.3 Limitations

Columnstores are not automatically better for every workload.

Single-row updates and transactional access patterns may favour row-oriented storage.

This is why hybrid approaches are valuable.

---

# 28. Understanding Hypercore

Hypercore is TimescaleDB's hybrid rowstore/columnstore architecture.

It allows a hypertable to use rowstore and columnstore storage for different parts of its data lifecycle.

Imagine an IoT system.

Recent measurements arrive continuously.

Historical measurements are mostly read for analytics.

```text
           NEW MEASUREMENTS
                  │
                  ▼
              ROWSTORE
                  │
            Recent records
                  │
                  ▼
          ELIGIBLE HISTORICAL DATA
                  │
                  ▼
             COLUMNSTORE
                  │
                  ▼
          HISTORICAL ANALYTICS
```

This combines two useful storage strategies.

## 28.1 Why not store everything in columnstore?

Because new measurements often arrive continuously.

A rowstore is generally convenient for write-oriented workloads.

## 28.2 Why not store everything in rowstore?

Because large analytical scans may benefit from columnar organisation and compression.

## 28.3 Compression

Compression reduces the amount of storage required to represent information.

Time-series datasets often contain patterns that can be exploited.

For example:

```text
1000
1001
1002
1003
1004
```

Instead of storing every value independently, a compression algorithm can represent the sequence using differences.

### Delta encoding

Store the first value and differences:

```text
Original:

1000, 1001, 1002, 1003, 1004

Encoded conceptually:

1000, +1, +1, +1, +1
```

### Delta-of-delta encoding

Useful for regularly spaced timestamps.

Example:

```text
10:00:00
10:00:01
10:00:02
10:00:03
```

The differences between timestamps are themselves regular.

Delta-of-delta encoding exploits that regularity.

### Run-length encoding

Suppose:

```text
1, 1, 1, 1, 1, 2, 2, 2
```

We can represent it conceptually as:

```text
(1 repeated 5 times)
(2 repeated 3 times)
```

### Dictionary compression

Suppose:

```text
Delhi
Mumbai
Delhi
Delhi
Mumbai
```

Instead of repeating full strings, a dictionary can represent unique values and store compact references.

### XOR-based compression

Floating-point values can be compressed using relationships between their binary representations.

XOR-based techniques are useful when consecutive values share many common bits.

TimescaleDB's Hypercore compression uses combinations of encoding techniques according to data types and patterns.

**Important:** Compression is not magic. Its effectiveness depends on the data.

Highly repetitive values may compress well.

Random or nearly unique values may compress poorly.

## 28.4 Segmenting and ordering

Columnstore organisation can benefit from grouping related data and ordering it appropriately.

Two important concepts are:

**Segmenting:** Organising columnstore data into groups based on selected values, such as device ID.

**Ordering:** Sorting data within the columnstore according to selected columns.

Example:

```text
SEGMENT BY device_id
ORDER BY time
```

This can be useful when queries commonly retrieve historical readings for particular devices.

The correct configuration depends on query patterns.

## 28.5 Rowstore-to-columnstore conversion

TimescaleDB can convert eligible chunks into columnstore using Hypercore policies.

The database can perform this as a background operation.

The application continues querying the logical hypertable.

The storage representation is managed by TimescaleDB.

### Engineering consideration

Do not move data into columnstore too aggressively.

If data is still receiving frequent updates, conversion may introduce unnecessary operational work.

Choose conversion policies based on:

- Data age.
- Write frequency.
- Query workload.
- Update patterns.
- Storage requirements.

---

# PART 10 — BACKGROUND JOBS AND DATA LIFECYCLE

# 29. Background Jobs

A background job is work performed by the database without requiring an application request to trigger every individual operation.

Imagine you own a restaurant.

You don't wait for a customer to arrive before cleaning the kitchen.

Some tasks are scheduled automatically.

Database systems also perform scheduled maintenance.

TimescaleDB provides a background job scheduling framework for operations such as:

- Continuous aggregate refresh.
- Retention.
- Columnstore management.
- Other scheduled maintenance tasks.

The database administrator can inspect job information through TimescaleDB information views.

For example:

```sql
SELECT *
FROM timescaledb_information.job_stats;
```

This helps investigate job execution and failures.

---

# 30. Data Retention

Imagine your monitoring application stores every CPU reading forever.

After five years, you have billions of records.

Do you really need every raw measurement?

Perhaps not.

Maybe your organisation only needs:

- Raw readings for 30 days.
- Hourly averages for 12 months.
- Daily summaries for five years.

This is a data retention strategy.

## 30.1 Why is retention important?

- Controls storage growth.
- Reduces unnecessary historical data.
- Helps manage operational costs.
- Supports data lifecycle policies.
- Helps satisfy retention requirements.

## 30.2 Removing old rows

A normal SQL deletion:

```sql
DELETE FROM sensor_readings
WHERE time < NOW() - INTERVAL '30 days';
```

This deletes matching rows individually as part of database operations.

For very large datasets, it can generate substantial work.

## 30.3 Dropping chunks

If an entire chunk contains only data that should be removed, dropping the chunk can be much more efficient.

TimescaleDB provides `drop_chunks()`.

Example:

```sql
SELECT drop_chunks(
    'sensor_readings',
    older_than => INTERVAL '30 days'
);
```

This removes chunks whose data falls entirely outside the retention boundary.

It does not selectively delete individual old rows from a chunk that also contains newer data.

## 30.4 Automatic retention policies

We can schedule retention automatically.

```sql
SELECT add_retention_policy(
    'sensor_readings',
    INTERVAL '30 days'
);
```

This creates a policy that periodically removes eligible old chunks.

The background job executes according to its schedule.

### Important distinction

A retention policy is destructive.

Once a chunk is dropped, its data is not available through the hypertable.

Always verify:

- Retention requirements.
- Backup availability.
- Aggregate dependencies.
- Compliance obligations.
- Recovery requirements.

---

# 31. Continuous Aggregates — Foundations

We already understand ordinary aggregation.

Now let's solve a larger problem.

Imagine a table contains 500 million readings.

Every dashboard request asks:

"What was the average temperature per device for each day?"

Running that calculation repeatedly can be expensive.

We can store precomputed aggregate results.

A continuous aggregate is a specialised materialized view designed for time-series data.

It tracks changes to the underlying hypertable and refreshes affected aggregate data.

## 31.1 Ordinary view

An ordinary view stores a query definition.

Example:

```sql
CREATE VIEW daily_temperature AS
SELECT
    time_bucket(INTERVAL '1 day', time) AS day,
    AVG(temperature) AS avg_temperature
FROM sensor_readings
GROUP BY day;
```

When queried, the underlying query is generally executed to produce the view's result.

## 31.2 Materialized view

A materialized view stores the result of a query.

This can reduce repeated computation.

But the stored result must be refreshed to reflect changes in the source data.

## 31.3 Continuous aggregate

A TimescaleDB continuous aggregate uses specialised materialisation and invalidation mechanisms to update affected time ranges more efficiently than recomputing the entire result for every change.

Example:

```sql
CREATE MATERIALIZED VIEW daily_temperature
WITH (timescaledb.continuous) AS
SELECT
    time_bucket(INTERVAL '1 day', time) AS day,
    device_id,
    AVG(temperature) AS avg_temperature,
    MAX(temperature) AS max_temperature,
    MIN(temperature) AS min_temperature
FROM sensor_readings
GROUP BY day, device_id;
```

The query groups observations by day and device.

## 31.4 Refresh policies

A continuous aggregate can be refreshed automatically.

```sql
SELECT add_continuous_aggregate_policy(
    'daily_temperature',
    start_offset => INTERVAL '30 days',
    end_offset => INTERVAL '1 day',
    schedule_interval => INTERVAL '1 hour'
);
```

Let's understand these arguments.

**start_offset**

Defines how far back the refresh window begins relative to the policy execution time.

**end_offset**

Defines how close to the present the refresh window extends.

**schedule_interval**

Defines how frequently the policy runs.

Why leave the latest interval out?

Because the current time bucket may still be receiving new measurements.

Refreshing constantly changing data can create unnecessary work.

## 31.5 Real-time aggregation

Depending on the TimescaleDB version and configuration, queries against continuous aggregates can combine materialized historical results with more recent raw data.

This is known as real-time aggregation.

Conceptually:

```text
         HISTORICAL DATA
                │
                ▼
        MATERIALIZED RESULTS
                │
                │
                ├──────────────┐
                │              │
                ▼              ▼
          RECENT RAW DATA
                │              │
                └──────┬───────┘
                       │
                       ▼
                QUERY RESULT
```

Real-time aggregation behaviour is version- and configuration-dependent. In particular, modern releases do not necessarily enable it by default.

Never assume it is active without checking the installed version and view configuration.

## 31.6 Hierarchical continuous aggregates

Imagine we have:

```text
RAW READINGS
      │
      ▼
HOURLY AGGREGATES
      │
      ▼
DAILY AGGREGATES
      │
      ▼
MONTHLY AGGREGATES
```

One continuous aggregate can be built on another where supported.

This is called hierarchical continuous aggregation.

It is useful for long-term analytics because higher-level summaries can be derived from lower-level summaries.

## 31.7 Retention and continuous aggregates

A critical engineering issue:

Suppose raw data is retained for 30 days.

But a continuous aggregate policy refreshes the last 90 days.

If old raw chunks are removed, the refresh process may also remove corresponding aggregate results.

To preserve older summaries, coordinate:

- Raw-data retention.
- Aggregate refresh windows.
- Aggregate retention.
- Historical correction requirements.

Never configure retention and continuous aggregation independently.

They are connected parts of one data lifecycle.

---

# PART 11 — INSTALLATION AND DEVELOPMENT ENVIRONMENT

# 32. Understanding the Development Environment

Before using TimescaleDB, we need several components.

```text
             YOUR APPLICATION
                    │
                    ▼
                SQL CLIENT
                    │
                    ▼
              POSTGRESQL
                    │
                    ▼
              TIMESCALEDB
                    │
                    ▼
                STORAGE
```

Required components:

**PostgreSQL:** The database server.

**TimescaleDB extension:** Adds time-series capabilities.

**SQL client:** Allows us to communicate with the database.

**Application driver:** Connects our application to PostgreSQL.

**Operating system:** Hosts the database process.

## 32.1 Docker-based development

For a reproducible learning environment, Docker is a useful option.

Example Compose configuration:

```yaml
services:
  timescaledb:
    image: timescale/timescaledb:latest-pg17
    container_name: timescaledb-lab

    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: change_this_password
      POSTGRES_DB: telemetry

    ports:
      - "5432:5432"

    volumes:
      - timescale_data:/var/lib/postgresql/data

volumes:
  timescale_data:
```

This is a development example.

Before running it:

- Confirm that the selected image tag exists.
- Use a suitable supported PostgreSQL version.
- Replace the example password.
- Avoid exposing the database publicly.
- Use secrets management for real deployments.

Start:

```bash
docker compose up -d
```

Check the container:

```bash
docker ps
```

Connect:

```bash
docker exec -it timescaledb-lab psql -U postgres -d telemetry
```

## 32.2 Activating the extension

Inside PostgreSQL:

```sql
CREATE EXTENSION IF NOT EXISTS timescaledb;
```

This activates the extension in the current database.

Check:

```sql
SELECT extname, extversion
FROM pg_extension
WHERE extname = 'timescaledb';
```

If the extension is unavailable, check whether the TimescaleDB package is correctly installed for that PostgreSQL instance.

## 32.3 Why does each database need extension activation?

PostgreSQL extensions are enabled per database.

Installing the extension package at the operating-system level does not automatically activate it in every database.

This distinction is important:

```text
PACKAGE INSTALLED
        ≠
EXTENSION ACTIVATED IN DATABASE
```

## 32.4 Basic environment checks

PostgreSQL version:

```sql
SELECT version();
```

Current database:

```sql
SELECT current_database();
```

Current user:

```sql
SELECT current_user;
```

Installed extensions:

```sql
SELECT *
FROM pg_extension;
```

---

# PART 12 — CORE ENGINEERING LABORATORY

# 33. Build Our First Time-Series Database

Enough theory for a moment.

Let's build something.

Our project:

**Smart Sensor Monitoring Database**

We will simulate a small network of temperature and humidity sensors.

## 33.1 Create the database

```sql
CREATE DATABASE telemetry;
```

Connect to it.

Then activate TimescaleDB:

```sql
CREATE EXTENSION IF NOT EXISTS timescaledb;
```

## 33.2 Create a device metadata table

```sql
CREATE TABLE devices (
    device_id BIGINT PRIMARY KEY,
    device_name TEXT NOT NULL,
    location TEXT NOT NULL,
    installed_at TIMESTAMPTZ DEFAULT NOW()
);
```

Insert devices:

```sql
INSERT INTO devices
(device_id, device_name, location)
VALUES
    (101, 'Sensor-A', 'Delhi'),
    (102, 'Sensor-B', 'Mumbai'),
    (103, 'Sensor-C', 'Varanasi');
```

Why a separate devices table?

Because device metadata is relatively stable.

Sensor measurements change frequently.

Separating the two helps avoid repeating device names and locations in every measurement row.

## 33.3 Create the readings table

```sql
CREATE TABLE sensor_readings (
    time TIMESTAMPTZ NOT NULL,
    device_id BIGINT NOT NULL,
    temperature DOUBLE PRECISION,
    humidity DOUBLE PRECISION,

    FOREIGN KEY (device_id)
        REFERENCES devices(device_id)
);
```

This is initially an ordinary PostgreSQL table.

## 33.4 Convert it into a hypertable

```sql
SELECT create_hypertable(
    'sensor_readings',
    'time'
);
```

Now it is a hypertable.

## 33.5 Insert sensor readings

```sql
INSERT INTO sensor_readings
(time, device_id, temperature, humidity)
VALUES
    ('2026-12-21 10:00:00+05:30', 101, 28.1, 60.0),
    ('2026-12-21 10:01:00+05:30', 101, 28.3, 60.2),
    ('2026-12-21 10:02:00+05:30', 101, 28.5, 60.4),

    ('2026-12-21 10:00:00+05:30', 102, 30.1, 55.0),
    ('2026-12-21 10:01:00+05:30', 102, 30.3, 55.2),
    ('2026-12-21 10:02:00+05:30', 102, 30.5, 55.4);
```

## 33.6 Read the data

```sql
SELECT *
FROM sensor_readings
ORDER BY time;
```

## 33.7 Join with device information

```sql
SELECT
    r.time,
    d.device_name,
    d.location,
    r.temperature,
    r.humidity
FROM sensor_readings r
JOIN devices d
    ON r.device_id = d.device_id
ORDER BY r.time;
```

## 33.8 Calculate device averages

```sql
SELECT
    device_id,
    AVG(temperature) AS average_temperature,
    AVG(humidity) AS average_humidity
FROM sensor_readings
GROUP BY device_id;
```

## 33.9 Calculate time buckets

```sql
SELECT
    time_bucket(INTERVAL '5 minutes', time) AS bucket,
    device_id,
    AVG(temperature) AS avg_temperature
FROM sensor_readings
GROUP BY bucket, device_id
ORDER BY bucket;
```

## 33.10 Create an index

```sql
CREATE INDEX idx_readings_device_time
ON sensor_readings(device_id, time DESC);
```

## 33.11 Inspect the query plan

```sql
EXPLAIN ANALYZE
SELECT *
FROM sensor_readings
WHERE device_id = 101
ORDER BY time DESC;
```

## 33.12 Inspect hypertables

```sql
SELECT *
FROM timescaledb_information.hypertables;
```

## 33.13 Inspect chunks

```sql
SELECT *
FROM timescaledb_information.chunks;
```

Congratulations! 🎉

You have now created a real time-series database using PostgreSQL and TimescaleDB.

---

# PART 13 — OPERATING SYSTEM AND HARDWARE CONNECTIONS

# 34. Why Should a Database Engineer Understand Hardware?

Suppose your query is slow.

You keep creating indexes.

You rewrite SQL.

You change chunk intervals.

But the actual problem is that your disk is overloaded.

You are solving the wrong problem.

Database performance depends on the interaction between software and hardware.

Let's understand the important components.

## 34.1 CPU

The CPU executes instructions.

Database operations use CPU for:

- Query processing.
- Sorting.
- Aggregation.
- Compression.
- Decompression.
- Index operations.
- Expression evaluation.

A CPU-bound workload may not improve significantly by adding faster storage.

## 34.2 RAM

RAM holds data that processes need quickly.

PostgreSQL uses memory for:

- Shared buffers.
- Query execution.
- Sorting.
- Hash operations.
- Connection processes.
- Operating system page cache interactions.

More memory can improve caching, but excessive memory settings can cause resource exhaustion.

## 34.3 Disk I/O

Databases persist information to storage.

Disk I/O becomes important when:

- Reading large historical datasets.
- Writing new data.
- Flushing WAL.
- Performing checkpoints.
- Scanning indexes.
- Running maintenance.

SSD storage often provides better random-access performance than traditional HDDs.

## 34.4 WAL

WAL means Write-Ahead Logging.

Before certain changes are considered safely committed, PostgreSQL records the necessary information in its write-ahead log.

This supports crash recovery and durability.

Think of it as a transaction journal.

Instead of relying only on the final database pages, PostgreSQL can use WAL records to recover changes after a crash.

## 34.5 MVCC

MVCC means Multi-Version Concurrency Control.

It allows PostgreSQL transactions to work with database row versions according to transaction visibility rules.

Instead of every reader blocking every writer, PostgreSQL can allow many concurrent operations to proceed.

But old row versions may require cleanup.

This is one reason vacuuming matters.

## 34.6 VACUUM

PostgreSQL's MVCC system can leave obsolete row versions that are no longer needed by active transactions.

VACUUM helps reclaim or reuse space and maintain database health.

Example:

```sql
VACUUM sensor_readings;
```

`ANALYZE` updates statistics.

```sql
ANALYZE sensor_readings;
```

PostgreSQL also has autovacuum, which performs automatic maintenance.

TimescaleDB does not remove the need to understand PostgreSQL vacuum behaviour.

---

# PART 14 — COMMON ENGINEERING MISTAKES

# 35. Mistakes Beginners Should Avoid

### Mistake 1: Assuming TimescaleDB automatically makes every query faster

It doesn't.

Poor schema design and inefficient queries remain poor engineering.

### Mistake 2: Creating too many indexes

Every index adds storage and maintenance overhead.

### Mistake 3: Choosing arbitrary chunk intervals

Chunk intervals should reflect data volume, memory, query patterns and retention requirements.

### Mistake 4: Storing all timestamps as ambiguous local time

Use clear time-zone semantics.

### Mistake 5: Confusing missing data with zero

No sensor reading does not necessarily mean zero temperature.

### Mistake 6: Treating interpolated values as real measurements

Estimated information must remain distinguishable from observed information.

### Mistake 7: Deleting historical chunks without checking aggregates

Retention and continuous aggregate refresh windows must be coordinated.

### Mistake 8: Assuming columnstore is always better

Columnstore is particularly useful for analytical workloads, not necessarily every operation.

### Mistake 9: Ignoring PostgreSQL fundamentals

TimescaleDB relies on PostgreSQL's architecture and operational behaviour.

### Mistake 10: Benchmarking without a realistic workload

A benchmark with 1,000 records tells you very little about how your system behaves with billions of records.

---

# PART 15 — MODULE 01 KNOWLEDGE CHECK

# 36. Conceptual Questions

Try answering these without looking at the explanations above.

1. What is a database?
2. What is a DBMS?
3. What is a relational database?
4. What is the difference between a primary key and a foreign key?
5. Explain the ACID properties.
6. What is time-series data?
7. How is event data different from measurement data?
8. Explain OLTP and OLAP.
9. Why is PostgreSQL important to TimescaleDB?
10. What is a PostgreSQL extension?
11. What is a hypertable?
12. What is a chunk?
13. Why does chunk pruning matter?
14. What is a chunk interval?
15. What is space partitioning?
16. What is the difference between TIMESTAMP and TIMESTAMPTZ?
17. What is a composite index?
18. What is a BRIN index?
19. What does `EXPLAIN ANALYZE` do?
20. What is time bucketing?
21. What is a window function?
22. What is gap filling?
23. Explain LOCF.
24. What is a time-weighted average?
25. Why do counters need reset-aware calculations?
26. What is Hypercore?
27. How does rowstore differ from columnstore?
28. What is delta encoding?
29. What is dictionary compression?
30. What is a background job?
31. What is a retention policy?
32. What is a continuous aggregate?
33. Why must retention and continuous aggregate policies be coordinated?
34. What is WAL?
35. What is MVCC?

---

# 37. SQL Practice Exercises

Complete these using the sensor database.

**Exercise 01:** Create a device table.

**Exercise 02:** Create a sensor readings table.

**Exercise 03:** Convert the readings table into a hypertable.

**Exercise 04:** Insert at least 100 readings.

**Exercise 05:** Find the latest ten readings.

**Exercise 06:** Calculate average temperature per device.

**Exercise 07:** Find devices whose average temperature exceeds 30°C.

**Exercise 08:** Calculate hourly average temperatures.

**Exercise 09:** Join readings with device metadata.

**Exercise 10:** Create a composite index.

**Exercise 11:** Inspect the execution plan.

**Exercise 12:** Create a daily continuous aggregate.

**Exercise 13:** Inspect the chunk metadata.

**Exercise 14:** Investigate how retention policies work.

**Exercise 15:** Compare a normal aggregation with a continuous aggregate query.

---

# 38. Debugging Scenarios

These are not textbook definition questions.

Imagine you're working as a database engineer.

### Scenario A — Slow Dashboard

A dashboard takes 15 seconds to calculate average temperature.

What would you investigate?

Expected areas:

- Query plan.
- Time-range filtering.
- Indexes.
- Chunk pruning.
- Data volume.
- Continuous aggregates.
- Memory and I/O.

### Scenario B — Missing Sensor Data

A sensor stops reporting for ten minutes.

Your dashboard displays zero temperature.

Is this correct?

No.

You need to distinguish between:

- Actual zero measurement.
- Missing observation.
- Failed sensor.
- Delayed ingestion.

### Scenario C — Duplicate Readings

A sensor sends the same event twice.

How would you prevent duplicate logical records?

Investigate:

- Composite keys.
- Unique constraints.
- Idempotent ingestion.
- Upserts.
- Event identifiers.

### Scenario D — Storage Growth

Your database storage increases rapidly.

What would you inspect?

- Ingestion rate.
- Row size.
- Index size.
- Chunk size.
- Retention.
- Compression.
- Columnstore conversion.
- Data duplication.

### Scenario E — Historical Aggregates Disappear

You configured 30-day raw retention and 90-day continuous aggregate refresh.

Old aggregate data disappears after a refresh.

Why?

Because the aggregate refresh window may overlap data removed by the raw-data retention policy.

The policies need to be coordinated.

---

# PART 16 — INTERVIEW AND PROFESSIONAL UNDERSTANDING

# 39. Interview Questions with Answers

### Q1. What is TimescaleDB?

TimescaleDB is a PostgreSQL extension designed for time-series and event-data workloads. It provides hypertables, chunk management, time-series analytics, continuous aggregates and hybrid rowstore/columnstore capabilities.

### Q2. What is a hypertable?

A hypertable is a logical table abstraction over multiple underlying chunks. It allows users to query partitioned time-series data using normal SQL.

### Q3. What is a chunk?

A chunk is an underlying physical table that contains a subset of hypertable data associated with a partition range.

### Q4. Why is partitioning useful?

It allows the database to organise large datasets into smaller units and exclude irrelevant partitions during suitable queries.

### Q5. What is Hypercore?

Hypercore is TimescaleDB's hybrid rowstore/columnstore storage architecture.

### Q6. What is a continuous aggregate?

A continuous aggregate is a specialised materialized view that incrementally maintains time-series aggregate results as underlying data changes.

### Q7. What is chunk pruning?

Chunk pruning is the process of excluding chunks that cannot contain records satisfying a query's partition constraints.

### Q8. What is the difference between time_bucket and GROUP BY?

`GROUP BY` groups rows based on expressions.

`time_bucket` creates time-aligned intervals that can be used as grouping expressions.

### Q9. Why is TIMESTAMPTZ useful?

It represents an unambiguous instant in time and supports time-zone-aware input and output behaviour.

### Q10. Why is columnstore useful?

It can reduce storage requirements and improve analytical scans by organising and compressing column values efficiently.

### Q11. Why not create too many indexes?

Indexes consume storage and increase maintenance work during data modification.

### Q12. Why is PostgreSQL knowledge important?

TimescaleDB operates as a PostgreSQL extension and relies on PostgreSQL's transaction, storage, security, query processing and operational foundations.

---

# PART 17 — MODULE 01 COMPLETION STANDARD

# 40. What Must You Be Able to Do?

Finishing the document is not the same as mastering its content.

Before considering Module 01 complete, you should be able to:

## Database Foundations

- [ ] Explain databases and DBMS.
- [ ] Understand relational data modelling.
- [ ] Explain primary and foreign keys.
- [ ] Understand normalisation.
- [ ] Explain ACID.
- [ ] Understand SQL fundamentals.

## Time-Series Foundations

- [ ] Explain time-series data.
- [ ] Differentiate measurements and events.
- [ ] Understand workload types.
- [ ] Explain OLTP and OLAP.
- [ ] Design timestamp-aware schemas.
- [ ] Understand data retention requirements.

## PostgreSQL and TimescaleDB

- [ ] Explain PostgreSQL extensions.
- [ ] Explain TimescaleDB architecture.
- [ ] Understand hypertables.
- [ ] Understand chunks.
- [ ] Explain chunk intervals.
- [ ] Understand space partitioning.
- [ ] Explain chunk pruning.

## SQL and Analytics

- [ ] Insert and query sensor data.
- [ ] Use filters and sorting.
- [ ] Perform aggregations.
- [ ] Use joins and CTEs.
- [ ] Understand window functions.
- [ ] Use time_bucket.
- [ ] Understand gap filling.
- [ ] Explain time-weighted aggregation.
- [ ] Understand counter analysis.

## Storage and Operations

- [ ] Explain rowstore.
- [ ] Explain columnstore.
- [ ] Understand Hypercore.
- [ ] Explain compression fundamentals.
- [ ] Understand background jobs.
- [ ] Understand retention.
- [ ] Explain continuous aggregates.
- [ ] Understand PostgreSQL WAL and MVCC.

## Practical Implementation

- [ ] Install TimescaleDB.
- [ ] Activate the extension.
- [ ] Create a hypertable.
- [ ] Insert sample readings.
- [ ] Query historical information.
- [ ] Create useful indexes.
- [ ] Inspect query execution.
- [ ] Inspect chunks.
- [ ] Build an analytical query.
- [ ] Create a continuous aggregate.

---

# 🦚 FINAL WORD — THE FOUNDATION IS YOURS

Let's imagine our little sensor network again.

Thousands of devices are continuously sending information.

The database receives it.

Hypertables organise it.

Chunks divide the physical data.

Indexes help locate relevant information.

Hypercore provides a hybrid storage approach.

Time bucketing turns raw measurements into understandable intervals.

Continuous aggregates maintain useful summaries.

Retention policies manage historical data.

PostgreSQL provides the underlying relational and transactional foundation.

And you?

You are the engineer who understands how all these pieces work together. 😄

Remember this:

**A database engineer is not someone who memorises SQL commands. A database engineer understands the data, the workload, the architecture, the execution and the trade-offs.**

That's the foundation we are building.

```text
             TIMESCALEDB
                   │
                   ▼
        MODULE 01 — FOUNDATIONS
                   │
       ┌───────────┼───────────┐
       │           │           │
       ▼           ▼           ▼
    DATABASE   TIME-SERIES  POSTGRESQL
    CONCEPTS   ENGINEERING  FOUNDATION
       │           │           │
       └───────────┼───────────┘
                   │
                   ▼
          HYPERTABLE ENGINEERING
                   │
                   ▼
           SQL & ANALYTICS
                   │
                   ▼
         STORAGE & OPERATIONS
                   │
                   ▼
          PRACTICAL LABORATORY
                   │
                   ▼
           ENGINEERING MINDSET
                   │
                   ▼
             READY FOR M02 🚀
```

**Module 01 is the learning target. Its completion must be demonstrated through the practical exercises, not merely by reading this README.**
