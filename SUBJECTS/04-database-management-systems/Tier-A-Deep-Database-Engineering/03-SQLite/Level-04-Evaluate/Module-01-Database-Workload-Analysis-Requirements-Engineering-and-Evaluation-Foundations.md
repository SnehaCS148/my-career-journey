# SQLite L4 — Evaluate ⚖️
## Module 01 — Database Workload Analysis, Requirements Engineering and Evaluation Foundations 🔍

**Suggested filename:** `01-database-workload-analysis-requirements-engineering-and-evaluation-foundations.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L4 — Evaluate ⚖️  
**Technology:** SQLite 🗄️  
**Prerequisites:** SQLite L1, L2 and L3 learning material 📚

---

# 1. Welcome to Database Architecture Investigation 🕵️

Imagine you are a software engineer working in a technology company. 🏢

Your manager gives you a project:

> Build a database system for a new learning application. 🎓

You immediately open your laptop and start installing SQLite.

But wait! ✋

What if the application will have 50,000 simultaneous users?

What if it needs to work without internet?

What if students upload thousands of records every minute?

What if teachers and students access the same data from different devices?

What if the application must continue working during network failures?

You cannot answer these questions by simply knowing SQL.

You must first understand the application.

**That is the purpose of database workload analysis and requirements engineering.** 🧠

## Our mission 🎯

By the end of this module, you should be able to:

1. Understand what a database workload is.
2. Identify different workload categories.
3. Analyse application read and write behaviour.
4. Understand performance requirements.
5. Understand reliability and scalability requirements.
6. Collect database requirements.
7. Identify hard constraints and soft preferences.
8. Build a realistic workload model.
9. Evaluate whether SQLite is a suitable candidate.
10. Produce a professional database requirements specification.

---

# 2. First Understand: What Is a Database Workload? 🧠

Let's start with a simple example.

Imagine a school library. 📚

Every day:

- Students search for books.
- Librarians issue books.
- Students return books.
- Librarians update book information.
- The principal generates reports.

All these operations create activity in the database.

The complete pattern of database activity is called a **database workload**.

### Simple definition

A database workload is the collection of operations, queries, transactions and resource demands that a database must handle during a particular period.

Think of it like traffic on a road. 🚗

A road engineer needs to know:

- How many vehicles use the road?
- What types of vehicles use it?
- At what time is traffic highest?
- Which directions are busiest?
- How much traffic can the road handle?

A database engineer asks similar questions.

```text
                  DATABASE WORKLOAD
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
        READS           WRITES         QUERIES
          |               |               |
          v               v               v
      Fetch data      Change data     Process data
          |               |               |
          +---------------+---------------+
                          |
                          v
                  RESOURCE DEMANDS
                          |
             +------------+------------+
             |            |            |
             v            v            v
            CPU         MEMORY        DISK
```

The database must process this workload using available resources.

---

# 3. Understanding Database Operations 🔍

Before analysing workloads, understand the basic operations.

## 3.1 Read Operations 📖

A read operation retrieves existing information.

Example:

```sql
SELECT *
FROM students
WHERE id = 101;
```

The database searches for a student and returns the matching record.

Other read operations include:

- Searching.
- Filtering.
- Sorting.
- Joining.
- Aggregating.
- Reporting.

## 3.2 Write Operations ✍️

A write operation changes database state.

There are three common SQL operations.

### INSERT

Adds a new record.

```sql
INSERT INTO students (
    id,
    name,
    department
)
VALUES (
    101,
    'Aman',
    'CSE'
);
```

### UPDATE

Changes an existing record.

```sql
UPDATE students
SET department = 'IT'
WHERE id = 101;
```

### DELETE

Removes a record.

```sql
DELETE FROM students
WHERE id = 101;
```

## 3.3 Transaction Operations 🔐

Sometimes several operations must succeed together.

Example: transferring money.

```text
ACCOUNT A
   |
   | Deduct ₹500
   v
ACCOUNT B
   |
   | Add ₹500
   v
TRANSFER COMPLETE
```

If money is deducted but not added, the application enters an incorrect state.

A transaction helps make related operations atomic.

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE id = 1;

UPDATE accounts
SET balance = balance + 500
WHERE id = 2;

COMMIT;
```

This example illustrates the transaction structure; a real transfer must also validate account existence, sufficient funds, affected-row counts and other business rules.

Transactions are important workload components because they influence locking, concurrency and latency.

---

# 4. OLTP vs OLAP — Two Different Database Workload Worlds 🌍

One of the most important concepts in database engineering is the difference between OLTP and OLAP.

Let's understand using a supermarket. 🛒

A customer buys a product.

The billing system records:

- Product.
- Quantity.
- Price.
- Payment.
- Time.

That is an operational transaction.

At the end of the month, the supermarket manager asks:

- Which product sold the most?
- Which month generated the highest revenue?
- Which branch performed best?
- What is the yearly sales trend?

These are analytical questions.

## 4.1 OLTP — Online Transaction Processing

OLTP systems handle regular operational transactions.

Examples:

- Banking.
- E-commerce checkout.
- Student registration.
- Inventory management.
- Booking systems.
- Account management.

Typical characteristics:

- Frequent transactions.
- Many small reads and writes.
- Short transactions.
- Data integrity requirements.
- Concurrent application activity.
- Fast response expectations.

### Visualisation

```text
       CUSTOMER 1
           |
           v
       TRANSACTION
           |
           v
       DATABASE
           ^
           |
       TRANSACTION
           ^
           |
       CUSTOMER 2
```

Many application operations interact with the database.

## 4.2 OLAP — Online Analytical Processing

OLAP systems are designed for analytical workloads.

Examples:

- Business intelligence.
- Historical reporting.
- Sales analysis.
- Data warehousing.
- Trend analysis.
- Large-scale aggregation.

Typical characteristics:

- Complex queries.
- Large data scans.
- Aggregations.
- Historical analysis.
- Read-intensive operations.

Example:

```sql
SELECT
    department,
    COUNT(*) AS student_count,
    AVG(marks) AS average_marks
FROM students
GROUP BY department;
```

This query calculates department-level statistics.

## 4.3 OLTP vs OLAP Comparison

| Characteristic | OLTP | OLAP |
|---|---|---|
| Main purpose | Operational transactions | Analytical processing |
| Query type | Usually smaller operations | Often complex queries |
| Data access | Frequent targeted reads/writes | Large analytical reads |
| Transactions | Common | Often less transaction-oriented |
| Typical use | Banking | Business intelligence |
| Data focus | Current operational data | Historical and aggregated data |

## Important Concept ⚠️

A database can support both operational and analytical queries.

However, a workload dominated by large analytical scans may need a different architecture from one dominated by short concurrent transactions.

Do not assume that every database is equally suitable for both.

---

# 5. Other Important Workload Categories 🧩

Not every workload fits neatly into OLTP or OLAP.

Let's explore additional categories.

## 5.1 Read-Heavy Workload 📖

The application reads much more frequently than it writes.

Example:

A public documentation platform.

```text
READS  ████████████████████
WRITES ██
```

Possible operations:

- Read articles.
- Search documentation.
- Retrieve user preferences.
- Display existing information.

Important evaluation factors:

- Query latency.
- Index efficiency.
- Cache effectiveness.
- Read concurrency.

SQLite may be a good candidate for certain local read-heavy workloads.

## 5.2 Write-Heavy Workload ✍️

The application changes data frequently.

Example:

A high-frequency event collection service.

```text
READS  ███
WRITES ████████████████████
```

Important evaluation factors:

- Write throughput.
- Transaction batching.
- Lock contention.
- Storage performance.
- Write amplification.

SQLite can handle many write workloads, but its one-writer-at-a-time model per database file is an important architectural constraint.

## 5.3 Mixed Workload 🔄

The application performs both reads and writes regularly.

Example:

An e-commerce application.

- Users search products.
- Users place orders.
- Inventory changes.
- Payments are recorded.
- Reports are generated.

This workload requires balanced evaluation.

## 5.4 Event-Driven Workload 📡

The application records events as they occur.

Example:

```text
USER LOGIN
    |
    v
LOGIN EVENT

COURSE OPENED
    |
    v
COURSE EVENT

LESSON COMPLETED
    |
    v
COMPLETION EVENT
```

Possible use cases:

- Activity tracking.
- Audit records.
- Application telemetry.
- Device events.
- Synchronisation logs.

Important questions:

- How many events arrive per second?
- How long should events be retained?
- Are duplicate events possible?
- Are writes sequential or random?
- Are events queried frequently?

## 5.5 Time-Series Workload ⏱️

A time-series workload stores observations associated with time.

Examples:

- Temperature measurements.
- CPU utilisation.
- Application metrics.
- Sensor readings.
- Network traffic.

Example schema:

```sql
CREATE TABLE sensor_readings (
    id INTEGER PRIMARY KEY,
    sensor_id INTEGER NOT NULL,
    recorded_at TEXT NOT NULL,
    temperature REAL NOT NULL
);
```

Typical operations:

- Insert new measurements.
- Query a time range.
- Calculate averages.
- Detect unusual changes.
- Compare historical periods.

SQLite can support local and moderate time-series workloads.

Large distributed time-series workloads may justify specialised systems.

## 5.6 Local-First Workload 📱

A local-first application stores important operational data on the user's device.

Examples:

- Notes applications.
- Offline learning applications.
- Desktop productivity tools.
- Mobile applications.

Typical requirements:

- Offline availability.
- Fast local reads.
- Local transactions.
- Data persistence.
- Synchronisation when connectivity returns.

SQLite is particularly relevant to this workload category.

## 5.7 Embedded Workload 🔌

An embedded workload uses a database engine directly inside an application or device.

Examples:

- Desktop software.
- Mobile applications.
- Industrial devices.
- IoT gateways.
- Local agents.

SQLite's embedded architecture makes it a natural candidate for many such workloads.

---

# 6. Workload Characterisation — Understand the Traffic Properly 🚦

Now we move beyond workload categories.

Two applications can both be read-heavy but have completely different requirements.

Example:

Application A reads one small row at a time.

Application B reads millions of rows and calculates aggregates.

Both are read-heavy.

But their performance requirements differ significantly.

We need more detailed measurements.

## 6.1 Read/Write Ratio

The read/write ratio tells us how much of the workload consists of reads versus writes.

Suppose an application performs:

- 800 read operations.
- 200 write operations.

Total operations:

```text
Total = 800 + 200
      = 1000
```

Read percentage:

```text
Read % = (800 / 1000) × 100
       = 80%
```

Write percentage:

```text
Write % = (200 / 1000) × 100
        = 20%
```

Therefore:

```text
READ  = 80%
WRITE = 20%
```

This is an operation-count ratio, not a measurement of bytes transferred or execution time.

### Practical Python Calculation

```python
reads = 800
writes = 200

total = reads + writes

read_percentage = reads / total * 100
write_percentage = writes / total * 100

print("Read:", read_percentage)
print("Write:", write_percentage)
```

Expected output:

```text
Read: 80.0
Write: 20.0
```

## 6.2 Transaction Frequency

Transaction frequency describes how often transactions occur.

For example:

```text
Application A:
10 transactions per second.

Application B:
500 transactions per second.
```

The second application has a much higher transaction rate.

But transaction frequency alone does not tell us transaction complexity.

One transaction might contain a single SELECT.

Another might contain 20 SQL statements and several constraint checks.

## 6.3 Query Complexity

Consider these queries.

Simple:

```sql
SELECT name
FROM students
WHERE id = 101;
```

More complex:

```sql
SELECT
    department,
    AVG(marks),
    MAX(marks),
    MIN(marks)
FROM students
GROUP BY department
HAVING AVG(marks) > 70;
```

The second query performs grouping and aggregation.

Complexity can influence:

- CPU consumption.
- Memory usage.
- Disk access.
- Query latency.
- Temporary storage.

## 6.4 Dataset Size

A database storing 10,000 records has different resource requirements from one storing 500 million records.

However, record count alone is insufficient.

You must also understand:

- Average row size.
- Index size.
- Large BLOB values.
- JSON document size.
- Historical retention.
- Data distribution.

## 6.5 Data Growth Rate

Suppose an application currently stores 2 GB.

It grows by 100 MB every month.

A simple estimate after 12 months is:

```text
Future Size =
Current Size + Monthly Growth × Months

= 2 GB + (100 MB × 12)
```

Using decimal units for simplicity:

```text
= 2 GB + 1.2 GB
= 3.2 GB
```

Real database growth may differ because of indexes, page allocation, deleted records, maintenance and changing data patterns.

## 6.6 Transaction Duration

Transaction duration is the time between transaction start and completion.

Imagine:

```text
Transaction A:

BEGIN
 |
 | SQL operation
 |
 | Application processing
 |
 | More SQL operations
 |
COMMIT
```

If unrelated work happens inside the transaction, it may hold locks longer than necessary.

This matters particularly in SQLite because write transactions are serialised.

## 6.7 Peak vs Average Traffic

Suppose an application receives:

```text
Average:
100 requests per minute.

Peak:
2,000 requests per minute.
```

If you benchmark only average traffic, you may miss important capacity problems.

Always evaluate realistic peak patterns.

---

# 7. Concurrency — How Many Things Happen at Once? 👥

Concurrency means multiple operations are in progress during overlapping periods.

Imagine a classroom where several students ask the teacher questions.

The teacher can listen to students in different ways, but cannot necessarily perform every task simultaneously.

Databases also have concurrency rules.

## 7.1 Concurrent Users vs Concurrent Connections

These terms are not identical.

**Concurrent users** means users actively interacting with the application during overlapping periods.

**Concurrent database connections** means database connections that are open or in use during overlapping periods.

One user may generate several operations.

An application may also maintain connections that are idle.

Therefore:

```text
Concurrent Users ≠ Concurrent Connections
```

## 7.2 SQLite Concurrency Model

SQLite supports multiple readers.

However, only one write transaction can write to a particular database file at a time.

```text
READER A --------+
                 |
READER B --------+------> SQLITE DATABASE
                 |
READER C --------+

WRITER A --------> WRITE TRANSACTION

WRITER B --------> WAITS OR ENCOUNTERS CONTENTION
```

WAL mode allows readers and a writer to coexist in many situations.

It does not allow multiple simultaneous writers to the same database file.

## 7.3 Why This Matters

Suppose your application has:

- 500 users.
- 100 concurrent readers.
- 50 simultaneous write requests.

Do not automatically conclude that SQLite cannot support the application.

You need to understand:

- How long writes take.
- How frequently writes occur.
- Whether requests can be queued.
- Whether writes can be batched.
- Whether contention is acceptable.
- Whether the workload can be partitioned safely.

User count alone is not enough to select a database.

---

# 8. Performance Requirements — What Does Fast Actually Mean? ⚡

A product manager says:

> The database should be fast.

This is not a useful engineering requirement.

We need measurable definitions.

## 8.1 Latency

Latency is the time taken to complete an operation.

Example:

A query starts at 10:00:00.000.

It completes at 10:00:00.050.

Latency:

```text
50 milliseconds
```

Lower latency generally means a faster response for that operation.

## 8.2 Throughput

Throughput describes how much work the system completes per unit of time.

Example:

```text
500 database operations per second
```

A system can have high throughput but still have high latency.

They measure different properties.

## 8.3 Average Latency

Suppose five requests take:

```text
10 ms
20 ms
30 ms
40 ms
100 ms
```

Average latency:

```text
(10 + 20 + 30 + 40 + 100) / 5

= 200 / 5

= 40 ms
```

## 8.4 Median Latency — p50

Sort the observations:

```text
10, 20, 30, 40, 100
```

The middle observation is 30 ms.

Therefore:

```text
Median = 30 ms
```

The median is less affected by an unusually slow observation than the average.

## 8.5 p95 and p99 Latency

These are percentile measurements.

- p95 means approximately 95% of observed operations complete at or below that latency threshold.
- p99 means approximately 99% complete at or below that threshold.

Consider:

```text
p50 = 20 ms
p95 = 100 ms
p99 = 500 ms
```

This tells us that most requests are relatively fast, but a small proportion are much slower.

For interactive applications, tail latency can be very important.

## 8.6 Latency Distribution

```text
FAST REQUESTS                         SLOW REQUESTS
     |                                      |
     v                                      v

10ms  15ms  20ms  25ms  40ms  100ms  500ms
 |-----|-----|-----|-----|------|-------|
                 |
                p50
```

The shape of the distribution matters.

Do not evaluate a database using only one average number.

---

# 9. Reliability Requirements — What Happens When Something Fails? 🛡️

Imagine your application stores student examination results.

A power failure occurs during a transaction.

What should happen?

You need reliability requirements.

## 9.1 Availability

Availability describes whether the system is accessible when required.

Example:

A learning application must allow students to access downloaded lessons even when the internet is unavailable.

Local database availability can help support this requirement.

## 9.2 Durability

Durability means committed changes should survive failures according to the system's configured guarantees and storage assumptions.

SQLite provides transactional durability mechanisms, but actual guarantees depend on settings and the underlying operating system, filesystem and hardware.

## 9.3 Recoverability

Recoverability describes whether the system can restore usable data after failure.

Example:

A database is accidentally deleted.

Can the application restore a verified backup?

That is a recovery requirement.

## 9.4 Fault Tolerance

Fault tolerance is the ability of a system to continue providing acceptable functionality despite certain failures.

A local-first application may continue operating during network loss because local data is available.

That does not automatically protect against device storage failure.

Different failure types require different protections.

---

# 10. RPO and RTO — Two Important Recovery Measurements ⏱️

These concepts are important in professional database architecture.

## 10.1 RPO — Recovery Point Objective

RPO describes the maximum acceptable amount of data loss measured in time.

Example:

Suppose your RPO is 15 minutes.

The recovery strategy should limit the potential loss of recent changes to the defined 15-minute objective.

```text
LAST RECOVERABLE POINT
          |
          |---- Maximum acceptable loss ----|
                                           NOW
```

## 10.2 RTO — Recovery Time Objective

RTO describes the target maximum time required to restore service after an interruption.

Example:

Suppose your RTO is 2 hours.

The recovery plan should aim to restore the service within that period.

```text
SERVICE FAILURE
      |
      v
RECOVERY START
      |
      |---- Target: 2 hours ----|
                               |
                               v
                         SERVICE RESTORED
```

## 10.3 RPO vs RTO

| Concept | Main question |
|---|---|
| RPO | How much data loss is acceptable? |
| RTO | How long can recovery take? |

A backup strategy must be designed around these objectives.

A backup that takes 10 hours to restore may be unacceptable for a system with a one-hour RTO.

---

# 11. Scalability Requirements — Can the System Grow? 📈

Scalability is the ability of a system to handle increased workload or resource demand.

Imagine a small shop becoming a national retail company.

Its database architecture may need to change as the business grows.

## 11.1 Vertical Scaling

Vertical scaling means increasing resources available to one machine.

Examples:

- More RAM.
- Faster CPU.
- Faster storage.
- More storage capacity.

```text
       SMALL SERVER
            |
            v
       BIGGER SERVER
```

SQLite may benefit from improved hardware, but vertical scaling does not remove its single-writer-per-database-file model.

## 11.2 Horizontal Scaling

Horizontal scaling means distributing work across multiple machines or nodes.

```text
          APPLICATION
               |
      +--------+--------+
      |        |        |
      v        v        v
    NODE A   NODE B   NODE C
```

This introduces additional complexity:

- Network communication.
- Data distribution.
- Replication.
- Consistency.
- Failure coordination.

SQLite is fundamentally an embedded database engine, not a built-in distributed database cluster.

Applications can build replication or synchronisation around SQLite, but those are separate architectural responsibilities.

## 11.3 Read Scaling

Read scaling means increasing the ability to serve more read requests.

Possible techniques include:

- Index optimisation.
- Caching.
- Replicas in suitable database architectures.
- Read distribution.
- Query optimisation.

## 11.4 Write Scaling

Write scaling means increasing the system's ability to handle more write activity.

Possible techniques include:

- Transaction batching.
- Shorter transactions.
- Queue-based writes.
- Partitioning.
- Distributed storage architectures.

SQLite's one-writer-per-database-file model must be considered when evaluating heavy concurrent write workloads.

---

# 12. Functional vs Non-Functional Requirements 🎯

Now we reach an important part of requirements engineering.

Imagine you are building a university application.

## 12.1 Functional Requirements

Functional requirements describe what the application must do.

Examples:

- Register students.
- Store examination marks.
- Update student profiles.
- Search courses.
- Generate reports.
- Record attendance.

They describe system behaviour.

## 12.2 Non-Functional Requirements

Non-functional requirements describe how well the system must perform or what constraints it must satisfy.

Examples:

- Search should return results within an agreed response time.
- The application should support a specified number of concurrent users.
- Data must be recoverable after a defined failure.
- Sensitive information must be protected.
- Offline access must be supported.

## 12.3 Comparison

| Functional | Non-functional |
|---|---|
| Register a student | Registration response-time target |
| Store marks | Data durability requirement |
| Search courses | Search latency target |
| Generate reports | Reporting performance target |
| Support login | Authentication security requirement |

A database evaluation must consider both.

---

# 13. Requirements Engineering — Understand Before Building 🧩

Requirements engineering is the process of discovering, documenting, analysing and validating what a system needs.

A database engineer should not rely only on assumptions.

## 13.1 Identify Stakeholders

Stakeholders are people or groups affected by the system.

Examples:

- End users.
- Developers.
- Database administrators.
- Security teams.
- Product managers.
- Business owners.
- Operations teams.

Each group may have different requirements.

## 13.2 Gather Requirements

Common techniques:

- Interviews.
- Questionnaires.
- Existing application analysis.
- System observation.
- Workload measurement.
- Documentation review.
- Prototype experiments.

## 13.3 Document Requirements

Avoid vague requirements.

Bad:

```text
The database should be very fast.
```

Better:

```text
The student profile lookup should meet
the agreed p95 latency target under
the documented representative workload.
```

The actual target must come from product requirements and measured feasibility.

## 13.4 Validate Requirements

Ask:

- Is the requirement understandable?
- Is it measurable?
- Is it technically feasible?
- Is it necessary?
- Is it testable?
- Does it conflict with another requirement?

---

# 14. Hard Constraints vs Soft Preferences 🚧

This distinction is extremely important.

Imagine you are choosing a vehicle.

A car must fit into your garage.

That is a hard constraint.

You would prefer a particular colour.

That is a soft preference.

Database selection works similarly.

## 14.1 Hard Constraints

A hard constraint must be satisfied.

Examples:

- The application must support offline access.
- The database must run on a particular platform.
- A required data-integrity property must be supported.
- The system must meet a mandatory security requirement.

A candidate that fails a critical hard constraint should normally be rejected.

## 14.2 Soft Preferences

Soft preferences are desirable but negotiable.

Examples:

- Familiar SQL syntax.
- Convenient administration.
- Lower development complexity.
- Existing team experience.
- Better ecosystem tooling.

## 14.3 Visual Decision Model

```text
             DATABASE CANDIDATE
                     |
                     v
             HARD CONSTRAINTS
                     |
             +-------+-------+
             |               |
            FAIL            PASS
             |               |
             v               v
          REJECT       SOFT PREFERENCES
                             |
                             v
                       EVALUATE SCORE
                             |
                             v
                      COMPARE CANDIDATES
```

Do not allow a high preference score to hide a critical requirement failure.

---

# 15. Workload Profiling — Build a Picture of the Application 📊

A workload profile is a structured description of the database activity an application generates.

Let's build one.

## Example: DHritii Local Learning Application

Imagine a user uses DHritii on a laptop.

Activities:

1. Opens the application.
2. Reads downloaded lessons.
3. Searches local notes.
4. Completes quizzes.
5. Saves progress.
6. Records learning events.
7. Synchronises changes when online.

Now translate these actions into database workload characteristics.

| Activity | Database operation | Workload type |
|---|---|---|
| Open lesson | SELECT | Read-heavy |
| Search notes | SELECT | Read-intensive |
| Complete quiz | INSERT/UPDATE | Transactional write |
| Save progress | UPDATE | Write |
| Record activity | INSERT | Event-driven |
| Synchronise | Read and write | Mixed |

This table is more useful than simply saying:

"The application needs SQLite."

It explains why SQLite is being considered.

---

# 16. Build a Workload Specification 📝

Let's design a formal specification.

Create:

`database-workload-requirements-specification.md`

Use this example as a starting template.

## Application Information

```text
Application:
DHritii Local Learning Application

Purpose:
Provide offline-capable learning experiences.

Primary users:
Individual desktop and mobile users.

Deployment:
Local application with optional server synchronisation.
```

## Workload Characteristics

```text
Primary workload:
Mixed read/write.

Read operations:
Lesson retrieval, notes search, progress lookup.

Write operations:
Quiz results, notes, learning progress.

Transaction pattern:
Short local transactions.

Offline requirement:
Required.

Network dependency:
Optional for local learning activities.
```

## Data Characteristics

```text
Data types:
Structured records, text, metadata.

Storage location:
Device-local database.

Data growth:
Expected to increase with user activity.

Retention:
Application-defined.
```

## Reliability Requirements

```text
Local persistence:
Required.

Backup:
Required.

Recovery:
Required.

Data integrity:
Required.

Offline operation:
Required for core learning features.
```

## Evaluation Questions

```text
1. Can SQLite support the local workload?

2. Are concurrent write demands acceptable?

3. Can the application maintain data integrity?

4. Can the database be backed up safely?

5. Can local changes be synchronised safely?

6. What happens when the device runs out of storage?

7. What happens when the application crashes?
```

This is a starting specification, not a completed architecture decision.

---

# 17. Practical Lab 01 — Analyse an Application Workload 🧪

## Objective

Create a workload profile for a simple university management system.

## Step 1 — Identify Operations

```text
Student registration
Course registration
Attendance update
Marks update
Result retrieval
Report generation
```

## Step 2 — Classify Operations

| Operation | Read or write? | Transaction? |
|---|---|---|
| Student registration | Write | Yes |
| Course registration | Read + write | Yes |
| Attendance update | Write | Yes |
| Marks update | Write | Yes |
| Result retrieval | Read | Usually |
| Report generation | Read | Depends on design |

## Step 3 — Identify Requirements

Answer:

- Is offline operation required?
- How many users may access the system?
- How frequently are records updated?
- Are simultaneous writes common?
- What recovery time is acceptable?
- How much data is expected?

## Step 4 — Produce the Workload Profile

Document your answers.

## Step 5 — Identify Candidate Databases

Possible candidates:

- SQLite.
- PostgreSQL.
- MySQL.

Do not select the final database yet.

That decision comes after further evaluation.

---

# 18. Practical Lab 02 — Calculate Workload Characteristics 🧮

Use this illustrative dataset:

```text
Read operations:       9,000
Write operations:      1,000
Total operations:     10,000
```

Calculate read/write percentages.

```text
Read percentage =
9000 / 10000 × 100
= 90%

Write percentage =
1000 / 10000 × 100
= 10%
```

Now calculate transaction frequency.

Suppose 10,000 transactions complete in 100 seconds.

```text
Transaction throughput =
10,000 / 100

= 100 transactions per second
```

Remember:

This is transaction throughput, not necessarily the number of individual SQL statements per second.

## Python Implementation

```python
reads = 9000
writes = 1000
duration_seconds = 100

total_operations = reads + writes

read_percentage = (
    reads / total_operations
) * 100

write_percentage = (
    writes / total_operations
) * 100

throughput = (
    total_operations / duration_seconds
)

print("Read percentage:", read_percentage)
print("Write percentage:", write_percentage)
print("Operations per second:", throughput)
```

Expected output:

```text
Read percentage: 90.0
Write percentage: 10.0
Operations per second: 100.0
```

The last value represents operations per second in this example, not transaction throughput unless each operation is one transaction.

---

# 19. Practical Lab 03 — Build a Simple Workload Profiler 🔬

Now let's create a small Python tool that classifies SQL statements.

Create:

`workload_profiler.py`

```python
from collections import Counter


def classify_query(query):
    normalized = query.strip().upper()

    if normalized.startswith("SELECT"):
        return "READ"

    if normalized.startswith(
        ("INSERT", "UPDATE", "DELETE", "REPLACE")
    ):
        return "WRITE"

    if normalized.startswith(
        ("CREATE", "ALTER", "DROP")
    ):
        return "SCHEMA"

    if normalized.startswith(
        ("BEGIN", "COMMIT", "ROLLBACK", "SAVEPOINT")
    ):
        return "TRANSACTION"

    return "OTHER"


queries = [
    "SELECT * FROM students",
    "SELECT * FROM courses",
    "INSERT INTO students VALUES (1, 'Aman')",
    "UPDATE students SET name = 'Rahul' WHERE id = 1",
    "DELETE FROM students WHERE id = 2",
    "CREATE TABLE books (id INTEGER PRIMARY KEY)"
]

results = Counter(
    classify_query(query)
    for query in queries
)

print("Workload classification")

for category, count in results.items():
    print(category, count)
```

This is an educational profiler.

It does not understand every possible SQL statement.

For example, a query beginning with `WITH` may perform a read or a write, depending on the statement.

A production profiler should use database instrumentation or a proper SQL parser instead of relying only on string prefixes.

---

# 20. Practical Lab 04 — Create a Requirement Validation Checklist 🛡️

Create:

`requirements-checklist.md`

```text
DATABASE REQUIREMENTS CHECKLIST

[ ] Application purpose documented
[ ] Stakeholders identified
[ ] Functional requirements documented
[ ] Non-functional requirements documented
[ ] Read/write workload identified
[ ] Peak workload considered
[ ] Dataset size estimated
[ ] Data growth estimated
[ ] Transaction patterns identified
[ ] Concurrency requirements documented
[ ] Latency targets defined
[ ] Throughput targets defined
[ ] Availability requirements defined
[ ] Durability requirements defined
[ ] Recovery requirements defined
[ ] Security requirements defined
[ ] Deployment constraints documented
[ ] Cost constraints documented
[ ] Hard constraints identified
[ ] Soft preferences identified
[ ] Acceptance criteria defined
```

Do not select a database before understanding the important requirements.

---

# 21. Industry Case Study — The Offline Learning Platform 🎓

Let's apply the concepts to a realistic application.

## Problem

A company wants to build a learning platform.

The application should:

- Store downloaded lessons.
- Save quiz results.
- Track learning progress.
- Work without internet.
- Synchronise data when internet returns.
- Protect user information.

## Step 1 — Understand the Workload

The application performs:

```text
LESSON OPENED
     |
     v
READ LESSON DATA

QUIZ COMPLETED
     |
     v
WRITE QUIZ RESULT

PROGRESS UPDATED
     |
     v
UPDATE LOCAL RECORD

INTERNET AVAILABLE
     |
     v
SYNCHRONISE DATA
```

## Step 2 — Identify Requirements

| Requirement | Importance |
|---|---|
| Offline operation | Critical |
| Local persistence | Critical |
| Transaction integrity | Critical |
| Backup and recovery | High |
| Synchronisation | High |
| Fast local reads | High |
| Centralised reporting | Depends on product requirements |

## Step 3 — Evaluate SQLite

Potential advantages:

- Embedded architecture.
- Local database file.
- No separate database server required.
- Transaction support.
- Efficient local access.

Potential limitations:

- One writer at a time per database file.
- No built-in distributed synchronisation system.
- No native server-account privilege model.
- Shared central multi-user access requires a different architecture.

## Step 4 — Consider Hybrid Architecture

```text
              LEARNING APPLICATION
                       |
             +---------+---------+
             |                   |
             v                   v
         LOCAL DATA          NETWORK
             |                   |
             v                   v
          SQLITE          CENTRAL API
                                 |
                                 v
                             POSTGRESQL
```

This architecture is a candidate, not a universal requirement.

SQLite can manage device-local data.

A central server database can manage shared data.

Synchronisation must be designed explicitly.

## Step 5 — Identify Unresolved Questions

- What happens when two devices update the same record?
- How are duplicate events detected?
- How are conflicting changes resolved?
- How are deleted records synchronised?
- How are offline operations authenticated?
- How is local data backed up?
- What happens when synchronisation partially fails?

These questions demonstrate why database selection and application architecture cannot be separated completely.

---

# 22. Common Engineering Mistakes 🚫

## Mistake 1 — Choosing a Database Before Understanding the Workload

Why is it wrong?

Because the selected database may not satisfy important requirements.

## Mistake 2 — Using Only User Count

Why is it wrong?

User count does not tell you:

- Query frequency.
- Transaction duration.
- Read/write ratio.
- Concurrency pattern.
- Dataset size.

## Mistake 3 — Treating All Reads as Equal

Why is it wrong?

A small indexed lookup and a large aggregation query have different resource demands.

## Mistake 4 — Ignoring Peak Traffic

Why is it wrong?

Average workload can hide peak-period bottlenecks.

## Mistake 5 — Ignoring Recovery Requirements

Why is it wrong?

A system that performs well but cannot meet recovery requirements may be unsuitable.

## Mistake 6 — Assuming Offline Support Means Complete Reliability

Why is it wrong?

Offline functionality does not protect against local disk failure, application corruption or device loss.

## Mistake 7 — Confusing Connections with Users

Why is it wrong?

Application users, open connections and actively executing transactions are different measurements.

---

# 23. AKTU Examination Preparation 🎓

## Short Questions

1. Define database workload.
2. What is OLTP?
3. What is OLAP?
4. Differentiate read-heavy and write-heavy workloads.
5. Define latency.
6. Define throughput.
7. What is transaction frequency?
8. Define concurrency.
9. What is scalability?
10. What is RPO?
11. What is RTO?
12. Differentiate functional and non-functional requirements.
13. What are hard constraints?
14. What are soft preferences?
15. What is workload profiling?

## Long Questions

### Q1. Explain OLTP and OLAP workloads with examples.

Include:

- Definitions.
- Characteristics.
- Examples.
- Comparison.

### Q2. Explain database workload characterisation.

Include:

- Read/write ratio.
- Transaction frequency.
- Query complexity.
- Dataset size.
- Concurrency.
- Peak traffic.

### Q3. Explain database performance metrics.

Include:

- Latency.
- Throughput.
- Average.
- Median.
- p95.
- p99.

### Q4. Explain scalability and its types.

Include:

- Vertical scaling.
- Horizontal scaling.
- Read scaling.
- Write scaling.

### Q5. Explain requirements engineering in database selection.

Include:

- Stakeholders.
- Requirement gathering.
- Functional requirements.
- Non-functional requirements.
- Validation.
- Acceptance criteria.

---

# 24. GATE-Oriented Concept Checks 🧠

### Question 1

An application performs 800 reads and 200 writes.

What is its read percentage?

A. 20%  
B. 40%  
C. 80%  
D. 100%

**Answer: C — 80%.**

### Question 2

Which workload is generally associated with complex historical analysis?

A. OLTP  
B. OLAP  
C. Embedded transaction only  
D. Network routing

**Answer: B — OLAP.**

### Question 3

Which metric describes completed operations per second?

A. Latency  
B. Throughput  
C. Availability  
D. Durability

**Answer: B — Throughput.**

### Question 4

What does RPO primarily measure?

A. Maximum acceptable data-loss window  
B. Query execution speed  
C. CPU utilisation  
D. Number of indexes

**Answer: A.**

### Question 5

Which statement about SQLite concurrency is correct?

A. SQLite permits unlimited simultaneous writers to one database file.  
B. SQLite has no concurrency support.  
C. SQLite permits concurrent readers and serialises write transactions.  
D. SQLite requires a dedicated database server.

**Answer: C.**

---

# 25. Knowledge Check — Test Your Engineering Brain 🧩

Try answering without looking at the explanations.

1. What is a database workload?
2. Why is workload analysis important?
3. Differentiate OLTP and OLAP.
4. What is a read-heavy workload?
5. What is a write-heavy workload?
6. Explain a mixed workload.
7. What is a time-series workload?
8. What is a local-first workload?
9. How do you calculate a read/write ratio?
10. Differentiate concurrent users and concurrent connections.
11. What is transaction duration?
12. Differentiate latency and throughput.
13. What do p95 and p99 represent?
14. Differentiate availability and durability.
15. Explain RPO and RTO.
16. Differentiate vertical and horizontal scaling.
17. What are functional requirements?
18. What are non-functional requirements?
19. Differentiate hard constraints and soft preferences.
20. Why is peak workload important?
21. Why is user count insufficient for database selection?
22. What information should a workload profile contain?
23. Why is offline support not equivalent to complete fault tolerance?
24. Why might SQLite be suitable for local learning applications?
25. What additional problems appear when local databases synchronise with a central server?

---

# 26. Module 01 — Final Practical Assignment 🏆

Build a complete workload and requirements specification for one of these applications:

1. DHritii Companion OS.
2. University management system.
3. Offline notes application.
4. E-commerce platform.
5. Learning management system.

## Required Deliverables

```text
module-01/
│
├── README.md
│
├── application-overview.md
│
├── functional-requirements.md
│
├── non-functional-requirements.md
│
├── workload-profile.md
│
├── performance-requirements.md
│
├── reliability-requirements.md
│
├── scalability-requirements.md
│
└── evaluation-questions.md
```

## Acceptance Criteria

Your work should demonstrate:

- Clear application understanding.
- Documented stakeholders.
- Functional requirements.
- Non-functional requirements.
- Workload classification.
- Read/write analysis.
- Transaction analysis.
- Concurrency requirements.
- Performance expectations.
- Recovery expectations.
- Scalability considerations.
- Explicit assumptions.
- Testable acceptance criteria.

You do not need to choose the final database in this module.

That is intentional.

First understand the problem.

Then evaluate candidate technologies in the following modules.

---

# 27. Module 01 — Mastery Checklist 🏅

You can consider this module practically complete when you can independently:

- [ ] Explain database workload.
- [ ] Identify OLTP and OLAP patterns.
- [ ] Identify read-heavy and write-heavy workloads.
- [ ] Characterise mixed workloads.
- [ ] Understand event-driven workloads.
- [ ] Understand time-series workloads.
- [ ] Understand local-first workloads.
- [ ] Calculate read/write percentages.
- [ ] Estimate transaction frequency.
- [ ] Explain query complexity.
- [ ] Analyse dataset size and growth.
- [ ] Understand concurrent users and connections.
- [ ] Explain latency and throughput.
- [ ] Interpret p50, p95 and p99.
- [ ] Define reliability requirements.
- [ ] Explain RPO and RTO.
- [ ] Differentiate vertical and horizontal scaling.
- [ ] Document functional requirements.
- [ ] Document non-functional requirements.
- [ ] Identify hard constraints.
- [ ] Identify soft preferences.
- [ ] Build a workload profile.
- [ ] Produce a database requirements specification.

Remember: completing a checklist means demonstrating the ability to perform the task, not merely reading its description.

---

# 28. Knowledge Bridge — What Comes Next? 🌉

We have now learned how to understand an application's workload.

But there is another important question:

**How do we compare actual database technologies against that workload?** 🤔

For example:

- How does SQLite's embedded architecture compare with PostgreSQL's client-server architecture?
- How does SQLite's write concurrency model differ from PostgreSQL and InnoDB?
- Which system offers the operational capabilities required by a particular deployment?
- What trade-offs arise when moving from a local database to a central server?

That is exactly what we will explore in:

## Module 02 — SQLite vs PostgreSQL vs MySQL: Architecture and Workload Comparison ⚔️

We will compare three major relational database systems using architecture, workload suitability, transaction behaviour, deployment and engineering trade-offs.

And remember our golden rule:

**We are not trying to find the most popular database. We are trying to find the database that best satisfies the actual requirements.** 🧠

---

# FINAL MESSAGE ❤️

Bhai, this module teaches an incredibly important engineering habit. 🥹

Whenever someone says:

> Which database should I use?

Your first response should be:

> What does your application actually need to do? 😎

That one question separates technology enthusiasm from engineering judgement.

**Understand the workload first. Evaluate the technology second. Make the decision last.** 🚀
