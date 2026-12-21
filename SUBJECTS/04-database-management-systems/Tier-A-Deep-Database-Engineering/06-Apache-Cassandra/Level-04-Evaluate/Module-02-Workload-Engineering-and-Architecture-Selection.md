# 🧠 Apache Cassandra — Level 04, Module 02
# Workload Engineering and Architecture Selection
## Workload Analysis, Capacity Planning, Data Access Patterns & Distributed Architecture Design

> 🎯 **Module Mission:** Learn how to understand an application's real workload, estimate its resource requirements, evaluate architectural constraints and select a database architecture using engineering evidence instead of assumptions.

---

# 🌟 0. Welcome to Workload Engineering!

Imagine karo tum ek company mein database engineer ho.

Company kehti hai:

> "We are building a social media platform. We expect 1 million users. Users can create posts, upload activity, follow other users and view feeds. We need a scalable database architecture."

Ab tum kya karoge?

Kya directly Cassandra install kar doge? 😂

Nahi!

Pehle tum questions puchoge:

- Kitne users daily active honge?
- Har user kitni requests generate karega?
- Kitni requests reads hongi?
- Kitni writes hongi?
- Kitna data daily generate hoga?
- Data kitne saal store karna hai?
- Kitni latency acceptable hai?
- Data kitna fresh hona chahiye?
- Agar ek node fail ho jaye toh kya hona chahiye?
- Application ko single region chahiye ya multiple regions?
- Kya users ko complex search chahiye?
- Kya transactions required hain?

Yahi hai **Workload Engineering**.

## 0.1 What is workload engineering?

Workload engineering is the process of understanding, measuring, modelling and planning the operations that an application performs against its infrastructure.

Simple language mein:

**Workload = Application database se kya-kya kaam karwati hai, kitni baar karwati hai aur kitne pressure mein karwati hai.**

Example:

```text
                SOCIAL MEDIA APPLICATION
                           |
             ┌─────────────┼─────────────┐
             ▼             ▼             ▼
          READS          WRITES        UPDATES
             |             |             |
        View posts     Create posts   Edit profile
        View feeds     Upload events  Update settings
        View profile   Add comments   Like/unlike
             |             |             |
             └─────────────┼─────────────┘
                           ▼
                     DATABASE WORKLOAD
```

Database selection se pehle workload samajhna mandatory hai.

---

# 🗺️ 1. MODULE LEARNING MAP

## 1.1 What will you master?

By completing this module, you should be able to:

1. Understand application workload characteristics.
2. Identify read-heavy, write-heavy and mixed workloads.
3. Understand OLTP and OLAP.
4. Analyse database query patterns.
5. Estimate users, requests and throughput.
6. Calculate data growth and storage requirements.
7. Understand concurrency and connection demand.
8. Analyse latency and availability requirements.
9. Understand consistency requirements.
10. Identify partitioning and data-distribution requirements.
11. Estimate infrastructure capacity.
12. Understand single-region and multi-region architecture.
13. Design architectures using one or multiple databases.
14. Identify workload bottlenecks.
15. Build a workload-based architecture recommendation.
16. Create an Architecture Decision Record.

## 1.2 Module curriculum

| Section | Topic | Engineering outcome |
|---|---|---|
| 01 | Application Workload Fundamentals | Understand workload |
| 02 | Workload Classification | Identify workload types |
| 03 | Request and Traffic Modelling | Estimate requests |
| 04 | Query Pattern Engineering | Analyse access patterns |
| 05 | Data Volume and Growth | Estimate storage |
| 06 | Performance and Latency Requirements | Define performance targets |
| 07 | Consistency and Availability Requirements | Define correctness and resilience |
| 08 | Capacity Planning | Estimate infrastructure |
| 09 | Architecture Selection | Select database architecture |
| 10 | Distributed Architecture Design | Design distributed systems |
| 11 | Practical Engineering Labs | Apply concepts |
| 12 | Industry Case Studies | Solve realistic scenarios |
| 13 | Capstone Project | Build a workload analyser |

---

# 📚 PART 01 — APPLICATION WORKLOAD FUNDAMENTALS

# 2. First Understand: What Is an Application Workload?

Consider an online shopping application.

A customer performs these operations:

```text
1. Open website.
2. Search for a product.
3. View product details.
4. Add product to cart.
5. Update cart quantity.
6. Place an order.
7. Check order status.
```

Every operation creates work for the backend.

Some operations read data.

Some operations write data.

Some operations update existing data.

Some operations require multiple database operations.

Therefore, an application's workload is a combination of different operations.

## 2.1 Workload components

```text
                       APPLICATION WORKLOAD
                                |
              ┌─────────────────┼─────────────────┐
              ▼                 ▼                 ▼
           REQUESTS           DATA              USERS
              |                 |                 |
       ┌──────┼──────┐    ┌─────┼─────┐      ┌────┼────┐
       ▼      ▼      ▼    ▼     ▼     ▼      ▼    ▼    ▼
      READ  WRITE UPDATE SIZE GROWTH RETENTION ACTIVE CONCURRENT
```

A proper workload analysis must consider all these dimensions.

## 2.2 Important workload dimensions

| Dimension | Question |
|---|---|
| Request rate | How many operations happen per second? |
| Read/write ratio | How many reads and writes happen? |
| Data size | How much information is stored? |
| Data growth | How quickly does storage increase? |
| Concurrency | How many operations execute simultaneously? |
| Query complexity | How expensive are database queries? |
| Latency | How quickly must operations complete? |
| Availability | How often must the service remain usable? |
| Consistency | How fresh and coordinated must data be? |
| Retention | How long should data remain stored? |
| Geographic distribution | Where are users and data located? |
| Burst traffic | How much traffic arrives suddenly? |

### 🧠 Remember this mental model

```text
DATABASE WORKLOAD =
        WHAT?
       + HOW MUCH?
       + HOW OFTEN?
       + HOW FAST?
       + HOW LONG?
       + FROM WHERE?
```

---

# 3. Understand CRUD Operations

Most application database operations can be described using CRUD.

CRUD means:

- C — Create
- R — Read
- U — Update
- D — Delete

## 3.1 Create

Adding new information.

```sql
INSERT INTO students
(student_id, name, course)
VALUES
(101, 'Aman', 'CSE');
```

## 3.2 Read

Retrieving information.

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

## 3.3 Update

Changing existing information.

```sql
UPDATE students
SET course = 'Computer Science'
WHERE student_id = 101;
```

## 3.4 Delete

Removing information.

```sql
DELETE FROM students
WHERE student_id = 101;
```

These are relational SQL examples.

Cassandra has similar-looking CQL operations, but its query design and supported operation semantics are different.

## 3.5 Why CRUD matters for workload engineering

Suppose an application performs:

```text
READ   = 800,000 operations
CREATE = 150,000 operations
UPDATE = 40,000 operations
DELETE = 10,000 operations
```

Total:

```text
800,000 + 150,000 + 40,000 + 10,000
= 1,000,000 operations
```

Read percentage:

```text
800,000 / 1,000,000 × 100
= 80%
```

Write-like percentage:

```text
(150,000 + 40,000 + 10,000)
 / 1,000,000 × 100
= 20%
```

This workload is read-heavy.

But don't stop here.

A simple key lookup and a query scanning millions of records are both reads, yet their resource requirements are very different.

**Operation count alone is not enough. Query cost matters.**

---

# 🔥 PART 02 — WORKLOAD CLASSIFICATION

# 4. Read-Heavy Workload

A read-heavy workload performs significantly more reads than writes.

Example:

```text
TOTAL OPERATIONS = 1,000,000

READS  = 900,000
WRITES = 100,000

READ RATIO  = 90%
WRITE RATIO = 10%
```

### Real-world examples

- News websites.
- Product catalogues.
- Public information portals.
- Content platforms.
- Frequently accessed profiles.
- Read-oriented dashboards.

### What should an engineer investigate?

- Query patterns.
- Indexing.
- Caching.
- Read latency.
- Read replicas.
- Data locality.
- Hot records.
- Cache invalidation.
- Consistency requirements.

### Visualise it

```text
             READ-HEAVY SYSTEM

                  100%
                    |
          ┌─────────┴─────────┐
          ▼                   ▼
       90% READ             10% WRITE
          |                   |
          ▼                   ▼
    Retrieve records      Change records
          |
          ▼
    Query optimisation
```

### Which databases might be considered?

Depending on the access pattern:

- PostgreSQL.
- MySQL.
- MongoDB.
- Redis.
- Cassandra.
- Search-oriented databases.

There is no automatic winner.

---

# 5. Write-Heavy Workload

A write-heavy workload performs significantly more writes than reads.

Example:

```text
TOTAL OPERATIONS = 1,000,000

READS  = 100,000
WRITES = 900,000

READ RATIO  = 10%
WRITE RATIO = 90%
```

### Real-world examples

- IoT telemetry ingestion.
- Activity event collection.
- Sensor data collection.
- Logging pipelines.
- Large-scale event recording.
- Certain financial or transactional workloads.

### What should an engineer investigate?

- Write throughput.
- Partition-key distribution.
- Storage throughput.
- Commit-log behaviour.
- Memtable pressure.
- Flush frequency.
- Compaction.
- Replication traffic.
- Write acknowledgement requirements.
- Backpressure.

### Cassandra connection

Cassandra's LSM-tree-based storage architecture is designed to support efficient write handling.

Simplified write path:

```text
APPLICATION
     |
     ▼
COORDINATOR
     |
     ▼
REPLICAS
     |
     ▼
COMMIT LOG + MEMTABLE
     |
     ▼
SSTABLE FLUSH
     |
     ▼
COMPACTION
```

Remember:

High write throughput does not mean unlimited writes.

Poor partition design, disk limitations, compaction pressure and network bottlenecks can reduce performance.

---

# 6. Mixed Workload

A mixed workload performs substantial reads and writes.

Example:

```text
READS  = 500,000
WRITES = 500,000

READ RATIO  = 50%
WRITE RATIO = 50%
```

### Examples

- E-commerce platforms.
- Social media.
- Collaboration applications.
- Online learning platforms.
- Enterprise applications.

Mixed workloads require balancing read and write performance.

A database architecture must be evaluated using the actual query mix.

---

# 7. Balanced Workload vs Mixed Workload

These terms are often used interchangeably, but they need not mean exactly the same thing.

A mixed workload contains different operation types.

A balanced workload has relatively similar proportions of those operations.

For example:

```text
MIXED WORKLOAD

Reads  = 70%
Writes = 30%


BALANCED WORKLOAD

Reads  = 50%
Writes = 50%
```

Both contain reads and writes.

Only the second is balanced by operation count.

---

# 8. OLTP — Online Transaction Processing

OLTP systems handle day-to-day operational transactions.

Imagine a railway reservation system.

```text
USER
 |
 ▼
SEARCH TRAIN
 |
 ▼
SELECT SEAT
 |
 ▼
BOOK TICKET
 |
 ▼
PROCESS PAYMENT
 |
 ▼
CONFIRM BOOKING
```

These operations may involve multiple records and business rules.

### Typical OLTP characteristics

- Many concurrent users.
- Frequent small transactions.
- Fast response requirements.
- Data integrity.
- Transaction correctness.
- Short operational queries.

### Examples

- Banking.
- Order processing.
- Ticket booking.
- Inventory systems.
- Student registration.

### Database candidates

Relational databases are commonly strong candidates for traditional transactional workloads.

Other databases may also serve operational workloads depending on transaction and consistency requirements.

---

# 9. OLAP — Online Analytical Processing

OLAP systems analyse large amounts of historical data.

Imagine a company wants to answer:

- What were the sales last year?
- Which product performed best?
- Which city generated the most revenue?
- How did customer activity change over six months?

These queries may process millions or billions of records.

### Visualise it

```text
              HISTORICAL DATA
                     |
          ┌──────────┼──────────┐
          ▼          ▼          ▼
        SALES      USERS      ORDERS
          |          |          |
          └──────────┼──────────┘
                     |
                     ▼
                AGGREGATION
                     |
                     ▼
                ANALYTICS
                     |
                     ▼
                BUSINESS REPORT
```

### Typical OLAP characteristics

- Large datasets.
- Aggregations.
- Historical analysis.
- Complex analytical queries.
- Scans across many records.
- Reporting and business intelligence.

### Database candidates

- ClickHouse.
- Snowflake.
- BigQuery.
- Redshift.
- Other analytical platforms.

Cassandra can support selected analytical pipelines and queries, but it is not a general-purpose OLAP replacement.

## 9.1 OLTP vs OLAP

| Feature | OLTP | OLAP |
|---|---|---|
| Purpose | Operational transactions | Data analysis |
| Operations | Frequent small operations | Large analytical queries |
| Data focus | Current operational state | Historical and aggregated data |
| Query pattern | Short, targeted | Complex, scan-heavy |
| Example | Place order | Analyse yearly sales |
| Typical concern | Transaction correctness | Analytical performance |

### Important industry concept

A production application may use:

```text
OLTP DATABASE
      |
      ▼
DATA PIPELINE
      |
      ▼
ANALYTICAL STORAGE
      |
      ▼
BUSINESS INTELLIGENCE
```

Operational storage and analytical storage do not have to be the same system.

---

# 10. Batch Workload vs Real-Time Workload

## Batch processing

Data is collected and processed in groups.

Example:

```text
EVENTS COLLECTED
       |
       ▼
WAIT FOR BATCH
       |
       ▼
PROCESS 10,000 EVENTS
       |
       ▼
STORE RESULTS
```

Examples:

- Daily report generation.
- Nightly reconciliation.
- Historical data transformation.
- Bulk data migration.

## Real-time or near-real-time processing

Events are processed continuously or with a small delay.

```text
EVENT ARRIVES
      |
      ▼
PROCESS EVENT
      |
      ▼
UPDATE SYSTEM
      |
      ▼
RESULT AVAILABLE
```

Examples:

- Live activity tracking.
- Fraud detection pipelines.
- Real-time dashboards.
- Event notifications.

### Engineering distinction

"Real-time" should not be used casually.

A system with a 2-second processing delay is not necessarily suitable for a control system requiring millisecond-level deterministic response.

Define the actual latency requirement.

---

# 📊 PART 03 — REQUEST AND TRAFFIC MODELLING

# 11. What Is Request Rate?

Request rate tells us how many operations arrive in a given period.

Common units:

- Requests per second (RPS).
- Queries per second (QPS).
- Transactions per second (TPS).
- Writes per second (WPS).

These units can describe different things.

For example:

One application request may produce three database queries.

Therefore:

```text
APPLICATION RPS ≠ DATABASE QPS
```

## 11.1 Simple example

Suppose an application receives 10,000 requests in 100 seconds.

```text
RPS = Total Requests / Time

RPS = 10,000 / 100

RPS = 100
```

The application receives an average of 100 requests per second.

## 11.2 Database operation amplification

Suppose:

- 1 application request.
- 2 database reads.
- 1 database write.

Then:

```text
1 API REQUEST
     |
     ├── READ 1
     ├── READ 2
     └── WRITE 1
```

If the application receives 100 requests per second:

```text
Database reads/sec  = 100 × 2 = 200
Database writes/sec = 100 × 1 = 100

Total database operations/sec = 300
```

This is called a useful form of request-to-database-operation modelling.

It is especially important when planning capacity.

---

# 12. Average Traffic vs Peak Traffic

Suppose your application receives:

```text
Daily requests = 8,640,000
```

Average RPS:

```text
8,640,000 / 86,400
= 100 requests/sec
```

Does that mean your server only needs to handle 100 requests per second?

No!

Imagine traffic distribution:

```text
02:00 AM → 20 RPS
08:00 AM → 80 RPS
01:00 PM → 150 RPS
08:00 PM → 500 RPS
```

The average may be 100 RPS, but the peak is 500 RPS.

Infrastructure must be planned around the expected traffic profile, not just the daily average.

### Visualise traffic

```text
REQUESTS
  |
500|                           ▲
400|                         /   \
300|                       /       \
200|             ▲       /           \
100|______/\____/ \_____/______________\___
  |
  +---------------------------------------->
                 TIME
```

This is a conceptual traffic curve, not measured data.

## 12.1 Peak-to-average ratio

Formula:

```text
Peak-to-Average Ratio =
Peak Traffic / Average Traffic
```

Example:

```text
Peak = 500 RPS
Average = 100 RPS

Ratio = 500 / 100
      = 5
```

The system experiences a peak five times its average traffic.

This matters for:

- Autoscaling.
- Connection pools.
- CPU headroom.
- Network capacity.
- Storage throughput.
- Queue capacity.

---

# 13. Burst Traffic

Burst traffic occurs when requests arrive in a short, intense period.

Example:

A shopping website announces a limited-time sale.

```text
NORMAL TRAFFIC

100 RPS
   |
   ▼

SALE ANNOUNCED

2,000 RPS
   |
   ▼

TRAFFIC BURST
```

Possible consequences:

- CPU saturation.
- Connection exhaustion.
- Queue growth.
- Increased latency.
- Request timeouts.
- Retry storms.
- Database overload.

### How can engineers handle burst traffic?

- Rate limiting.
- Request queues.
- Backpressure.
- Caching.
- Capacity headroom.
- Autoscaling where supported.
- Load shedding.
- Retry policies with exponential backoff and jitter.
- Database connection management.

### Important Cassandra consideration

A sudden traffic burst can overwhelm nodes even if average workload is reasonable.

Partition hotspots and write distribution must be considered.

---

# 14. User Count vs Active Users vs Concurrent Users

This is one of the most important workload estimation concepts.

Imagine an application has:

```text
REGISTERED USERS = 1,000,000
```

Does that mean one million users are using it simultaneously?

No.

Let's distinguish:

### Registered users

All accounts created in the application.

### Daily active users (DAU)

Users who perform a defined activity during a day.

### Monthly active users (MAU)

Users active during a month.

### Concurrent users

Users or sessions simultaneously active at a particular time.

These are different metrics.

## 14.1 Example

```text
REGISTERED USERS = 1,000,000

DAU = 100,000

PEAK CONCURRENT USERS = 8,000
```

The database capacity should be planned using the actual request workload generated by active and concurrent users, not simply the registered-user count.

## 14.2 Requests per active user

Suppose:

```text
DAU = 100,000

Average requests per user/day = 200
```

Total daily requests:

```text
100,000 × 200
= 20,000,000 requests/day
```

Average RPS:

```text
20,000,000 / 86,400
≈ 231.48 RPS
```

If peak traffic is 4 times the average:

```text
Peak RPS ≈ 231.48 × 4

Peak RPS ≈ 926 RPS
```

This is a planning estimate, not a benchmark result.

---

# 15. Little's Law — A Powerful Workload Concept

Little's Law connects:

- Concurrency.
- Throughput.
- Average time in the system.

Formula:

```text
L = λ × W
```

Where:

- L = average number of operations in the system.
- λ = average arrival/completion rate.
- W = average time in the system.

### Example

Suppose:

```text
Throughput = 200 requests/second

Average response time = 0.5 seconds
```

Then:

```text
L = 200 × 0.5

L = 100
```

Approximately 100 requests are in the system on average under the model's assumptions.

### Python implementation

```python
def calculate_concurrency(throughput, response_time):
    if throughput < 0 or response_time < 0:
        raise ValueError("Inputs must not be negative")

    return throughput * response_time


print(calculate_concurrency(200, 0.5))
```

Output:

```text
100.0
```

### Why is this useful?

It helps estimate:

- Concurrent requests.
- Queue occupancy.
- In-flight operations.
- Resource demand.

But remember: average concurrency is not the same as peak concurrency.

---

# 16. Retry Traffic and Request Amplification

Suppose an application sends 1,000 requests.

Some fail.

The client retries them.

Now the database receives more than 1,000 requests.

```text
CLIENT
  |
  ▼
1,000 REQUESTS
  |
  ▼
SOME REQUESTS FAIL
  |
  ▼
RETRIES
  |
  ▼
1,300 TOTAL ATTEMPTS
```

A retry storm can make an overloaded database even more overloaded.

### Safer retry design

- Retry only appropriate failures.
- Use bounded retry counts.
- Use exponential backoff.
- Add jitter.
- Use idempotency where required.
- Set timeouts.
- Apply circuit breakers when appropriate.
- Avoid retrying non-idempotent operations blindly.

### Example exponential backoff

```text
Attempt 1 → 100 ms
Attempt 2 → 200 ms
Attempt 3 → 400 ms
Attempt 4 → 800 ms
```

Jitter adds randomness so many clients do not retry at exactly the same moment.

---

# 🔍 PART 04 — QUERY PATTERN ENGINEERING

# 17. What Is a Query Pattern?

A query pattern describes how an application retrieves or modifies data.

Example:

```text
GET USER PROFILE BY USER ID

GET ALL POSTS FOR USER

GET ORDERS BY CUSTOMER AND MONTH

GET EVENTS BY DEVICE AND TIME RANGE
```

Database modelling must consider actual query patterns.

For Cassandra, this is especially important because partition design and query design are closely connected.

## 17.1 Start with application questions

Imagine an IoT platform.

The application needs:

```text
Q1: Get the latest readings for a device.

Q2: Get readings for a device during a time range.

Q3: Get the latest status of a device.

Q4: Get all readings from every device in a region.
```

Now ask:

- Which queries are frequent?
- Which queries need low latency?
- Which queries can tolerate delays?
- Which queries access large amounts of data?
- Which queries require aggregation?
- Which queries cross partitions?

These answers determine the architecture.

---

# 18. Point Lookup vs Range Query vs Scan

## 18.1 Point lookup

Retrieve one specific record.

Example:

```sql
SELECT *
FROM users
WHERE user_id = 101;
```

Conceptually:

```text
USER ID = 101
      |
      ▼
FIND RECORD
      |
      ▼
RETURN RESULT
```

## 18.2 Range query

Retrieve records within a range.

Example:

```sql
SELECT *
FROM orders
WHERE order_date >= '2026-01-01'
  AND order_date < '2026-02-01';
```

This is a relational example.

Cassandra range queries must align with the table's partition and clustering design.

## 18.3 Full scan

Read a large portion or all of a dataset.

Example:

```text
READ MILLIONS OF RECORDS
          |
          ▼
FILTER RECORDS
          |
          ▼
RETURN RESULTS
```

Full scans can be expensive.

They may be appropriate in analytical systems but unsuitable for latency-sensitive operational queries.

---

# 19. Query Frequency and Query Cost

Suppose an application has three queries:

| Query | Frequency | Average cost |
|---|---:|---:|
| Get user profile | 10,000/s | 1 unit |
| Get activity feed | 5,000/s | 5 units |
| Generate report | 10/s | 1000 units |

A query with low frequency may still consume significant resources.

Approximate cost units per second:

```text
Profile:
10,000 × 1 = 10,000

Feed:
5,000 × 5 = 25,000

Report:
10 × 1000 = 10,000

Total = 45,000 units/sec
```

The activity-feed query contributes the largest total cost.

This is why engineers examine both frequency and cost.

The cost units here are illustrative, not measured database resource units.

---

# 20. Query Access Patterns in Cassandra

Cassandra tables are designed around queries.

Suppose we need:

```text
Q1: Get all events for a user.

Q2: Get events for a user during a time period.

Q3: Get all events of a particular type for a user.
```

We can design tables based on these access patterns.

### Table 1 — Events by user

```sql
CREATE TABLE events_by_user (
    user_id UUID,
    event_time TIMESTAMP,
    event_type TEXT,
    payload TEXT,
    PRIMARY KEY (user_id, event_time)
) WITH CLUSTERING ORDER BY (
    event_time DESC
);
```

### Table 2 — Events by user and type

```sql
CREATE TABLE events_by_user_type (
    user_id UUID,
    event_type TEXT,
    event_time TIMESTAMP,
    payload TEXT,
    PRIMARY KEY (
        (user_id, event_type),
        event_time
    )
) WITH CLUSTERING ORDER BY (
    event_time DESC
);
```

### Understand the difference

```text
TABLE 1

PARTITION KEY = user_id

All events for one user
       |
       ▼
Time-ordered rows


TABLE 2

PARTITION KEY = user_id + event_type

Events for one user and one event type
       |
       ▼
Time-ordered rows
```

The second table duplicates some information.

But it supports a different query pattern.

### Important design questions

- How many events can one partition contain?
- How large can a partition become?
- Is the partition key evenly distributed?
- Does one user generate unusually high traffic?
- Is time bucketing required?
- Does the application need a query across all users?

Do not assume that one partition per user is safe for an unlimited event history.

---

# 21. Query Pattern Matrix

Create a matrix before choosing a database.

| Query | Frequency | Data scope | Latency target | Candidate capability |
|---|---:|---|---:|---|
| Get user by ID | High | One record | 20 ms | Key lookup |
| Search product name | High | Many products | 100 ms | Full-text search |
| Get user events | High | One partition | 50 ms | Partition query |
| Generate monthly report | Low | Large dataset | 5 sec | Analytical processing |
| Transfer account balance | Medium | Multiple records | 100 ms | Transaction support |

These latency targets are illustrative requirements, not universal benchmarks.

This matrix helps identify whether one database can handle everything efficiently.

---

# 22. Query Fan-Out

Query fan-out occurs when one logical request triggers multiple downstream requests.

Example:

```text
USER REQUEST
     |
     ▼
GET ACTIVITY FEED
     |
     ├── Query 1
     ├── Query 2
     ├── Query 3
     ├── Query 4
     └── Query 5
```

If a single API request triggers 20 database queries, the database workload is much larger than the API request count suggests.

### Why is fan-out dangerous?

- More network calls.
- Higher aggregate latency.
- Increased database load.
- More failure opportunities.
- More resource consumption.

### Engineering approaches

- Precompute frequently accessed results.
- Design suitable query-oriented tables.
- Use caching carefully.
- Batch independent operations where appropriate.
- Reduce unnecessary round trips.
- Measure actual query fan-out.

For Cassandra, data modelling can help avoid expensive application-level fan-out.

---

# 23. Data Locality and Query Locality

Suppose a user frequently accesses their own activity history.

A suitable partition design may place those events together logically.

```text
USER 101
   |
   ▼
PARTITION 101
   |
   ├── EVENT 1
   ├── EVENT 2
   └── EVENT 3
```

This is a query-locality idea.

However, if one user's partition becomes extremely large or receives disproportionate traffic, this design can become problematic.

A better design may require time buckets:

```text
USER 101

2026-01 → PARTITION A
2026-02 → PARTITION B
2026-03 → PARTITION C
```

This limits partition growth, but requires the application to query the relevant buckets.

There is no free lunch. 🍽️

---

# 📦 PART 05 — DATA VOLUME AND GROWTH ESTIMATION

# 24. What Is Data Volume?

Data volume means the amount of information stored by an application.

It may be measured in:

- KB.
- MB.
- GB.
- TB.
- PB.

Database engineers must estimate current and future data volume.

## 24.1 Basic storage formula

```text
Raw Data Size =
Number of Records × Average Record Size
```

Example:

```text
Records = 10,000,000

Average record size = 1 KB

Raw data size = 10,000,000 KB
```

Using decimal units:

```text
10,000,000 KB ≈ 10 GB
```

This is only a raw payload estimate.

Actual database storage can differ due to:

- Metadata.
- Indexes.
- Storage encoding.
- Row and partition structures.
- Compression.
- Tombstones.
- Compaction.
- Replication.

---

# 25. Daily Data Growth

Suppose an IoT application generates:

```text
10,000,000 events/day

Average event size = 500 bytes
```

Daily raw data:

```text
10,000,000 × 500
= 5,000,000,000 bytes
```

Approximately:

```text
5 GB/day
```

Monthly raw data for a 30-day month:

```text
5 × 30 = 150 GB
```

Yearly raw data for 365 days:

```text
5 × 365 = 1,825 GB
```

Approximately:

```text
1.825 TB/year
```

This is a simplified decimal-unit estimate before database overhead and replication.

---

# 26. Storage Growth Projection

Suppose:

```text
Daily raw data = 5 GB
Retention = 365 days
```

Base raw storage:

```text
5 × 365 = 1,825 GB
```

Now suppose the database stores three replicas.

Simplified replicated data volume:

```text
1,825 × 3
= 5,475 GB
```

Approximately:

```text
5.475 TB
```

This is a conceptual estimate.

Actual disk requirements must also account for compaction space, indexes, snapshots, operational headroom, filesystem overhead and workload behaviour.

### Visualise it

```text
RAW DATA
  1.825 TB
      |
      ▼
REPLICATION FACTOR 3
      |
      ▼
REPLICATED DATA
  5.475 TB
      |
      ▼
ADD OPERATIONAL HEADROOM
      |
      ▼
PLANNED STORAGE CAPACITY
```

Do not use replication factor as the only storage multiplier in a production capacity plan.

---

# 27. Replication and Storage Planning

In Cassandra, replication factor determines how many replicas are maintained within a configured replication scope.

For example:

```text
RF = 3
```

Conceptually, three replicas are stored.

But actual storage planning must consider:

- Replication factor per data centre.
- Data distribution.
- Compaction.
- Compression.
- Tombstones.
- Snapshots.
- Commit logs.
- Temporary disk usage.
- Free-space requirements.

### Multi-datacenter example

```text
DC1 → RF 3
DC2 → RF 3
```

The total replica count across both data centres may be six for each partition.

This affects total storage planning.

---

# 28. Data Retention

Data retention defines how long data should remain available.

Example:

```text
EVENT DATA

January → Retain
February → Retain
March → Retain
April → Retain
May → Delete after policy expiry
```

Retention requirements may be based on:

- Legal requirements.
- Business needs.
- Analytics.
- Storage cost.
- Privacy.
- Compliance.

### Cassandra and TTL

Cassandra supports Time To Live (TTL).

Example:

```sql
INSERT INTO events_by_user (
    user_id,
    event_time,
    event_type,
    payload
)
VALUES (
    101,
    '2026-01-01 10:00:00',
    'LOGIN',
    'mobile'
)
USING TTL 86400;
```

The value is configured to expire after 86,400 seconds, or 24 hours.

Important:

- Expiration creates tombstones.
- Physical removal is handled later through storage maintenance and compaction.
- TTL design must consider tombstone accumulation.
- Retention policies should be designed with partition and compaction strategies.

---

# 29. Data Growth Is Not Always Linear

Suppose an application grows:

```text
MONTH 1 → 1 million events
MONTH 2 → 2 million events
MONTH 3 → 4 million events
MONTH 4 → 8 million events
```

This is exponential-like growth in the example.

A simple linear projection would be misleading.

Engineers should examine:

- Historical growth.
- User acquisition.
- Seasonal traffic.
- Business campaigns.
- Product launches.
- New features.
- Data retention.
- Average record size changes.

Capacity planning must be revised as the product evolves.

---

# 30. Hot Data vs Cold Data

Not every record is accessed equally.

### Hot data

Frequently accessed data.

Examples:

- Recent user activity.
- Current sessions.
- Active product inventory.

### Cold data

Rarely accessed historical data.

Examples:

- Old event history.
- Archived reports.
- Inactive account records.

### Why does this matter?

Hot and cold data may have different:

- Performance requirements.
- Storage requirements.
- Retention requirements.
- Cost requirements.

Possible architecture:

```text
               APPLICATION
                    |
             ┌──────┴──────┐
             ▼             ▼
          HOT DATA       COLD DATA
             |             |
             ▼             ▼
        FAST STORAGE    LOWER-COST STORAGE
```

This is a general storage architecture concept.

Actual implementation depends on database and infrastructure capabilities.

---

# ⚡ PART 06 — PERFORMANCE AND LATENCY REQUIREMENTS

# 31. What Is Latency?

Latency measures how long an operation takes.

Example:

```text
REQUEST SENT
    |
    ▼
DATABASE PROCESSING
    |
    ▼
RESPONSE RECEIVED
```

If the operation takes 50 milliseconds:

```text
Latency = 50 ms
```

## 31.1 Application latency vs database latency

These are not the same.

Suppose:

```text
API RESPONSE TIME = 120 ms

Network overhead = 20 ms
Application processing = 30 ms
Database query = 50 ms
Other processing = 20 ms
```

Total:

```text
20 + 30 + 50 + 20 = 120 ms
```

Improving the database query by 10 ms will reduce total response time by 10 ms, assuming other components remain unchanged.

But if database latency is only 5 ms, database optimisation may not be the most important task.

### Engineering rule

Measure the entire request path.

Do not blame the database automatically.

---

# 32. Latency Budget

A latency budget assigns a portion of the total response-time target to different components.

Example:

```text
TOTAL API TARGET = 200 ms

NETWORK       = 30 ms
APPLICATION   = 50 ms
DATABASE      = 70 ms
OTHER         = 50 ms
```

This is an illustrative budget.

If the database regularly takes 150 ms, it exceeds its allocated budget.

Latency budgets help engineers identify where optimisation is necessary.

---

# 33. Percentile Latency

Average latency can hide slow requests.

Suppose:

```text
P50 = 10 ms
P90 = 25 ms
P95 = 40 ms
P99 = 200 ms
```

Interpretation:

- 50% of requests finish in 10 ms or less.
- 90% finish in 25 ms or less.
- 95% finish in 40 ms or less.
- 99% finish in 200 ms or less.

The slowest 1% can take longer.

### Why should we care about P99?

Because large applications serve huge numbers of requests.

A small percentage of slow operations may still affect thousands of users.

---

# 34. Tail Latency

Tail latency refers to the slower end of a latency distribution.

Example:

```text
MOST REQUESTS
      |
      ▼
10–20 ms

SOME REQUESTS
      |
      ▼
100–300 ms

VERY SLOW REQUESTS
      |
      ▼
1,000 ms
```

Possible causes:

- Disk I/O.
- Network delay.
- Garbage collection pauses.
- Compaction pressure.
- Queueing.
- Lock contention.
- Hot partitions.
- Resource exhaustion.
- Downstream service delays.

In Cassandra, engineers may investigate:

- Read latency.
- Write latency.
- Compaction.
- Pending compactions.
- Dropped messages.
- Disk utilisation.
- JVM pauses.
- Partition hotspots.
- Network performance.

---

# 35. Throughput

Throughput measures completed work per unit of time.

Example:

```text
10,000 operations completed
in 10 seconds

Throughput = 1,000 ops/sec
```

High throughput is useful when an application must process many operations.

But high throughput does not guarantee low latency.

A system may process many operations per second while individual requests experience long waits.

---

# 36. Concurrency

Concurrency means multiple operations are in progress during overlapping periods.

Example:

```text
TIME
 |
 ├── Request A ──────────┐
 |
 ├──── Request B ────────┤
 |
 └────── Request C ──────┘
```

These requests overlap.

Concurrency can increase:

- CPU usage.
- Memory usage.
- Connection usage.
- Queueing.
- Disk activity.
- Network activity.

### Why is too much concurrency dangerous?

A database may have limited resources.

If too many operations arrive simultaneously:

- Queues grow.
- Latency increases.
- Requests time out.
- Clients retry.
- Load increases further.

This can create a feedback loop.

---

# 37. Backpressure

Backpressure means slowing or controlling incoming work when downstream components cannot process it fast enough.

Imagine:

```text
PRODUCERS
   |
   ▼
REQUEST QUEUE
   |
   ▼
DATABASE
```

If producers generate 10,000 operations/sec but the database can safely process 5,000 operations/sec, the queue grows.

Without control, memory may be exhausted.

Backpressure techniques include:

- Bounded queues.
- Rate limiting.
- Request rejection.
- Producer throttling.
- Consumer scaling.
- Admission control.

### Important

Adding more retries is not a solution to overload.

Retries may make overload worse.

---

# 38. SLO, SLA and SLI

These terms are essential for production architecture.

## SLI — Service Level Indicator

A measured value representing service performance.

Examples:

- Successful request percentage.
- P99 latency.
- Availability.
- Error rate.

## SLO — Service Level Objective

A target for an SLI.

Example:

```text
99.9% of valid requests
must complete successfully
during the monthly measurement window.
```

## SLA — Service Level Agreement

A formal agreement defining service commitments and possible consequences if they are not met.

### Relationship

```text
SLI
 |
 ▼
WHAT WE MEASURE
 |
 ▼
SLO
 |
 ▼
WHAT WE TARGET
 |
 ▼
SLA
 |
 ▼
WHAT WE PROMISE CONTRACTUALLY
```

### Availability example

Suppose the target is 99.9% availability.

For a 30-day month:

```text
Total time = 30 × 24 × 60
           = 43,200 minutes

0.1% downtime budget
= 43.2 minutes
```

This is a simplified calculation assuming continuous measurement over the month.

---

# 🌐 PART 07 — CONSISTENCY AND AVAILABILITY REQUIREMENTS

# 39. Business Requirements Come Before Database Settings

Imagine a shopping cart.

If a customer adds an item, should it appear immediately on every device?

Maybe the application can tolerate a small delay.

Now imagine a bank account balance.

Can the application tolerate showing an incorrect balance after a confirmed transfer?

The answer may be very different.

Therefore, consistency requirements depend on business consequences.

## 39.1 Questions engineers should ask

- Can users temporarily see stale data?
- Does a confirmed write need to be immediately visible?
- Can operations be retried safely?
- Are concurrent updates expected?
- Does the system require conditional updates?
- Is cross-record atomicity required?
- What happens during network failures?

---

# 40. Consistency Models

Different systems provide different consistency guarantees.

Some commonly discussed models include:

- Strong consistency.
- Linearizability.
- Sequential consistency.
- Causal consistency.
- Eventual consistency.
- Read-your-writes consistency.

These terms are not interchangeable.

### Linearizability

Operations appear to occur atomically at some point between invocation and completion, while respecting real-time ordering.

### Eventual consistency

Replicas may temporarily disagree but are expected to converge under suitable conditions.

### Read-your-writes

A client sees its own completed writes in subsequent reads, subject to the system's guarantee.

### Why does this matter?

A system's consistency model influences:

- Application behaviour.
- User experience.
- Failure handling.
- Coordination.
- Latency.
- Availability.

---

# 41. Cassandra Consistency Levels

Cassandra supports tunable consistency levels.

Examples include:

- ONE
- TWO
- THREE
- QUORUM
- ALL
- LOCAL_ONE
- LOCAL_QUORUM
- EACH_QUORUM

The exact set and semantics should be checked against the Cassandra version and operation.

For a simple single-DC setup with RF=3:

```text
ONE   = 1 replica response
TWO   = 2 replica responses
THREE = 3 replica responses
QUORUM = 2 replica responses
ALL   = 3 replica responses
```

### Quorum formula

```text
QUORUM = floor(RF / 2) + 1
```

For RF=3:

```text
QUORUM = 2
```

For RF=5:

```text
QUORUM = 3
```

### Important engineering distinction

A consistency level defines the replica acknowledgement or response requirement for an operation.

It is not a blanket guarantee of serialisable transactions.

The result depends on:

- Replication topology.
- Read and write consistency levels.
- Concurrent writes.
- Timestamps.
- Failure conditions.
- Repair behaviour.

---

# 42. Availability Requirements

Availability means the service can respond according to its defined service requirements.

Imagine:

```text
APPLICATION
    |
    ▼
NODE A FAILED
    |
    ▼
OTHER REPLICAS AVAILABLE?
    |
    ├── YES → Request may continue
    |
    └── NO  → Operation may fail
```

Cassandra replication can support availability when enough appropriate replicas remain reachable.

But availability depends on:

- Replication factor.
- Node placement.
- Data-centre topology.
- Consistency level.
- Network health.
- Application timeouts.
- Failure scenario.

A replicated system is not automatically highly available under every failure.

---

# 43. Durability and Data Loss Requirements

Ask:

- Can acknowledged data be lost after a node failure?
- How many replicas exist?
- What is the commit-log configuration?
- What is the backup policy?
- How frequently are backups taken?
- What is the acceptable recovery point?

### RPO — Recovery Point Objective

RPO describes the maximum acceptable amount of data loss measured in time.

Example:

```text
RPO = 15 minutes
```

The recovery process should aim to limit data loss to no more than 15 minutes under the defined disaster scenario.

### RTO — Recovery Time Objective

RTO describes the target time to restore service.

Example:

```text
RTO = 2 hours
```

The service should be restored within two hours under the defined recovery scenario.

### Visualise it

```text
DISASTER
   |
   ├── RPO → How much data can we lose?
   |
   └── RTO → How long can recovery take?
```

These are business requirements that directly affect architecture and operations.

---

# 🏗️ PART 08 — CAPACITY PLANNING

# 44. What Is Capacity Planning?

Capacity planning estimates the infrastructure required to handle present and future workload.

It considers:

- CPU.
- Memory.
- Storage.
- Network.
- IOPS.
- Throughput.
- Connections.
- Replication.
- Growth.
- Failure headroom.

### Basic principle

```text
WORKLOAD
   |
   ▼
RESOURCE REQUIREMENTS
   |
   ▼
INFRASTRUCTURE CAPACITY
   |
   ▼
PERFORMANCE VALIDATION
   |
   ▼
CAPACITY PLAN
```

---

# 45. CPU Capacity

CPU handles computation.

Database CPU usage may increase due to:

- Query processing.
- Compression.
- Encryption.
- Compaction.
- Serialization.
- Network processing.
- Background tasks.

Cassandra may use CPU for:

- Coordinator work.
- Replica operations.
- Compaction.
- Compression.
- Bloom filter processing.
- Garbage collection support.

### Engineering questions

- Is CPU consistently saturated?
- Is one node overloaded?
- Is the workload evenly distributed?
- Are compactions competing with foreground requests?
- Are expensive queries being executed?

Never decide to increase CPU without understanding the bottleneck.

---

# 46. Memory Capacity

Memory is used for:

- Operating-system cache.
- Application heap.
- Database structures.
- Buffers.
- Index structures.
- Network buffers.

In Cassandra, important memory-related components include:

- JVM heap.
- Memtables.
- Bloom filters.
- Key cache.
- Row cache where configured.
- Operating-system page cache.

### Important concept

More heap is not automatically better.

Large JVM heaps can affect garbage collection behaviour.

Memory sizing should follow version-specific documentation, workload testing and production observations.

Do not copy random heap settings from a blog.

---

# 47. Storage Capacity

Storage planning considers:

- Raw data.
- Replication.
- Compression.
- Indexes.
- Compaction.
- Snapshots.
- Commit logs.
- Temporary files.
- Free-space headroom.

### Example

Suppose:

```text
Raw dataset = 2 TB
Replication factor = 3
```

Simplified replicated volume:

```text
2 × 3 = 6 TB
```

But planning exactly 6 TB of disk is unsafe.

Additional storage is required for operational overhead and safe compaction.

---

# 48. Disk IOPS and Throughput

These are related but different.

### IOPS

Input/output operations per second.

Measures how many storage operations can be performed per second.

### Throughput

Amount of data transferred per second.

Example:

```text
10,000 IOPS
```

means 10,000 storage operations per second.

```text
500 MB/s
```

means 500 megabytes transferred per second.

A storage system can have high throughput but insufficient IOPS for small random operations, or high IOPS but limited bandwidth.

### Cassandra relevance

Storage performance affects:

- SSTable reads.
- Commit-log writes.
- Compaction.
- Flushes.
- Recovery.
- Background operations.

---

# 49. Network Capacity

Distributed databases communicate between nodes.

Cassandra uses network communication for:

- Client requests.
- Replica requests.
- Gossip.
- Streaming.
- Repair.
- Hints.
- Multi-datacenter operations.

Network limitations can affect:

- Replication.
- Latency.
- Throughput.
- Node recovery.
- Data streaming.

### Example

Suppose one node needs to stream 500 GB to another node.

The transfer time depends on:

- Available network bandwidth.
- Competing traffic.
- Disk throughput.
- Compression.
- CPU.
- Streaming configuration.

Node replacement and expansion should be planned with network capacity in mind.

---

# 50. Capacity Headroom

Never plan infrastructure for exactly the expected average workload.

Systems need room for:

- Traffic bursts.
- Growth.
- Maintenance.
- Node failure.
- Repair.
- Compaction.
- Rebalancing.
- Unexpected workload changes.

Example:

```text
EXPECTED PEAK LOAD = 1,000 RPS

PLANNED CAPACITY = 1,500 RPS
```

This represents 50% headroom in this illustrative example.

The correct headroom depends on workload variability, failure requirements and cost constraints.

---

# 51. N+1 Capacity Planning

N+1 planning means a system can continue to meet its defined capacity requirement after losing one component, with sufficient remaining capacity.

Example:

```text
3 NODES

NODE A → 500 RPS
NODE B → 500 RPS
NODE C → 500 RPS

TOTAL CAPACITY = 1,500 RPS
```

If Node A fails, Nodes B and C must handle the remaining workload.

But remember:

This example assumes capacity can be redistributed and that the remaining nodes can handle the load.

A production design must also consider replication, data availability, network and consistency requirements.

---

# 52. Little's Law and Capacity Planning

Recall:

```text
L = λ × W
```

Suppose:

```text
Arrival rate = 500 requests/sec

Average time = 0.2 sec
```

Then:

```text
L = 500 × 0.2
  = 100
```

Approximately 100 operations are in the system on average.

Now imagine response time increases to 1 second.

```text
L = 500 × 1
  = 500
```

The number of in-flight requests increases to approximately 500.

This may increase memory and queue requirements.

This is one reason latency and concurrency must be analysed together.

---

# 53. Capacity Planning Is an Iterative Process

```text
        INITIAL ESTIMATE
               |
               ▼
         BUILD TEST ENV
               |
               ▼
         RUN WORKLOAD
               |
               ▼
        COLLECT METRICS
               |
               ▼
        IDENTIFY BOTTLENECK
               |
               ▼
         CHANGE DESIGN
               |
               ▼
          TEST AGAIN
               |
               └───────────────┐
                               |
                               ▼
                        VALIDATED PLAN
```

Capacity planning is not a one-time spreadsheet exercise.

It must be revisited as workload and architecture change.

---

# 🌍 PART 09 — ARCHITECTURE SELECTION

# 54. What Is Database Architecture Selection?

Architecture selection means choosing a database structure and deployment model that satisfies application requirements.

It includes more than selecting a database product.

You must decide:

- Which database?
- Single-node or distributed?
- Managed or self-managed?
- Single-region or multi-region?
- What replication strategy?
- What consistency model?
- How will backups work?
- How will applications connect?
- How will data be migrated?
- How will failures be handled?

---

# 55. Single-Database Architecture

The application uses one database system.

```text
              APPLICATION
                   |
                   ▼
                DATABASE
                   |
                   ▼
                  DATA
```

### Advantages

- Simpler deployment.
- Fewer operational components.
- Easier monitoring.
- Less data synchronisation complexity.

### Limitations

- One database must support the entire workload.
- Different access patterns may require compromises.
- Scaling may become difficult.
- Database failure can affect the entire application.

A single database can be perfectly appropriate for many applications.

Do not introduce unnecessary complexity.

---

# 56. Distributed Database Architecture

A distributed database uses multiple nodes.

```text
                APPLICATION
                     |
              ┌──────┼──────┐
              ▼      ▼      ▼
            NODE A NODE B NODE C
              |      |      |
              └──────┼──────┘
                     |
                 DISTRIBUTED
                    DATA
```

### Advantages

- Distributed capacity.
- Replication.
- Horizontal scaling.
- Potentially improved availability.

### Challenges

- Network failures.
- Data distribution.
- Replica consistency.
- Repair.
- Monitoring.
- Node replacement.
- Operational complexity.

Cassandra is designed around this distributed architecture.

---

# 57. Single-Region vs Multi-Region Architecture

## Single-region

All database nodes are deployed within one geographic region.

```text
             USERS
               |
               ▼
           REGION A
               |
       ┌───────┼───────┐
       ▼       ▼       ▼
      NODE A  NODE B  NODE C
```

### Benefits

- Lower complexity.
- Potentially lower latency for local users.
- Easier operational coordination.

### Limitations

- Regional failure risk.
- Users far away may experience higher latency.
- Disaster recovery needs separate planning.

## Multi-region

Database nodes are deployed across geographic regions.

```text
              APPLICATION
                   |
          ┌────────┴────────┐
          ▼                 ▼
       REGION A          REGION B
          |                 |
      ┌───┼───┐         ┌───┼───┐
      ▼   ▼   ▼         ▼   ▼   ▼
      A1  A2  A3        B1  B2  B3
```

### Benefits

- Geographic distribution.
- Potential regional resilience.
- Local access possibilities.
- Disaster-recovery options.

### Challenges

- Cross-region latency.
- Network cost.
- Replication complexity.
- Conflict and consistency considerations.
- Operational complexity.

### Cassandra relevance

Cassandra supports multi-datacenter replication using NetworkTopologyStrategy.

Example:

```sql
CREATE KEYSPACE global_app
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3,
    'dc2': 3
};
```

The data-centre names must match the actual cluster topology.

This example configures a replication factor of three in each specified data centre.

---

# 58. Managed vs Self-Managed Database

## Managed database

A cloud provider operates much of the database infrastructure.

Examples may include:

- Amazon Keyspaces.
- Google Cloud Bigtable.
- Managed PostgreSQL services.
- Managed MongoDB services.

## Self-managed database

Your team operates the database infrastructure.

Responsibilities may include:

- Installation.
- Configuration.
- Monitoring.
- Scaling.
- Repair.
- Backup.
- Upgrades.
- Security.
- Recovery.

### Comparison

| Dimension | Managed | Self-managed |
|---|---|---|
| Infrastructure operations | Provider handles selected tasks | Team handles most tasks |
| Control | Service-dependent | Greater direct control |
| Customisation | Service-dependent | More flexible |
| Maintenance | Partially abstracted | Team responsibility |
| Cost | Service and usage based | Infrastructure plus operations |
| Expertise | Still required | Significant operational expertise |

Managed does not mean maintenance-free.

Always inspect the provider's exact service guarantees and limitations.

---

# 59. Database Selection Decision Tree

Use this as a first-pass decision aid.

```text
START
  |
  ▼
WHAT IS THE MAIN DATA MODEL?
  |
  ├── RELATIONAL DATA + TRANSACTIONS
  |          |
  |          ▼
  |      Evaluate PostgreSQL / MySQL
  |
  ├── DOCUMENT-CENTRIC DATA
  |          |
  |          ▼
  |      Evaluate MongoDB
  |
  ├── KEY-VALUE / CACHE
  |          |
  |          ▼
  |      Evaluate Redis
  |
  ├── GRAPH RELATIONSHIPS
  |          |
  |          ▼
  |      Evaluate Neo4j
  |
  ├── TIME-SERIES ANALYSIS
  |          |
  |          ▼
  |      Evaluate InfluxDB / alternatives
  |
  ├── FULL-TEXT SEARCH
  |          |
  |          ▼
  |      Evaluate OpenSearch
  |
  └── DISTRIBUTED PARTITION-ORIENTED DATA
             |
             ▼
         Evaluate Cassandra
```

This is a starting point, not a final recommendation.

The next step is to test the candidate against actual workload requirements.

---

# 60. Architecture Selection Using Mandatory Constraints

Weighted scoring is useful, but mandatory requirements must come first.

Imagine an application requires:

```text
REQUIREMENT 1:
Multi-row ACID transactions.

REQUIREMENT 2:
Complex relational joins.

REQUIREMENT 3:
Strong integrity constraints.
```

A database candidate that cannot satisfy these requirements should not be selected just because it scores highly on horizontal scalability.

### Two-stage selection

```text
CANDIDATE DATABASES
         |
         ▼
MANDATORY REQUIREMENT CHECK
         |
    ┌────┴────┐
    ▼         ▼
  PASS       FAIL
    |         |
    ▼         ▼
EVALUATE    REJECT OR
SCORES      RECONSIDER
    |
    ▼
BENCHMARK
    |
    ▼
FINAL DECISION
```

This prevents attractive but unsuitable architectures from winning a spreadsheet competition.

---

# 61. Architecture Selection Matrix

Consider a hypothetical event-ingestion application.

Requirements:

- Write-heavy workload.
- Distributed data.
- Known query patterns.
- High availability.
- Large historical data.
- Limited need for relational joins.

Potential candidates:

| Criterion | PostgreSQL | MongoDB | Cassandra |
|---|---|---|---|
| Distributed partition-oriented writes | Architecture-dependent | Sharding supported | Core design focus |
| Rich relational joins | Strong | Different document-oriented model | No general joins |
| Flexible documents | JSON support | Core model | Not primary model |
| Query-driven partition design | Different approach | Shard and document design | Core design focus |
| Multi-node replication | Supported | Supported | Supported |
| Operational complexity | Deployment-dependent | Deployment-dependent | Requires distributed-system expertise |

A final decision requires workload testing, consistency analysis, operational evaluation and cost modelling.

---

# 🧩 PART 10 — POLYGLOT PERSISTENCE AND ARCHITECTURE COMPOSITION

# 62. What Is Polyglot Persistence?

Polyglot persistence means using different database technologies for different application responsibilities.

Example:

```text
                    E-COMMERCE PLATFORM
                             |
          ┌──────────────────┼──────────────────┐
          ▼                  ▼                  ▼
      POSTGRESQL           REDIS             CASSANDRA
          |                  |                  |
       ORDERS              CACHE            ACTIVITY
       PAYMENTS           SESSIONS          HISTORY
          |                  |                  |
          └──────────────────┼──────────────────┘
                             |
                             ▼
                         OPENSEARCH
                             |
                             ▼
                        PRODUCT SEARCH
```

## 62.1 Why use multiple databases?

Because one system may not efficiently support every access pattern.

Example:

- PostgreSQL handles transactional orders.
- Redis handles short-lived cache entries.
- Cassandra stores distributed event history.
- OpenSearch supports full-text search.

## 62.2 The hidden cost

Each database introduces:

- Monitoring.
- Backup.
- Security.
- Infrastructure.
- Upgrade planning.
- Operational expertise.
- Failure modes.
- Data synchronisation.

Therefore:

**Use multiple databases only when the workload justifies the complexity.**

---

# 63. Data Synchronisation

Imagine an application stores a product in PostgreSQL and maintains a search copy in OpenSearch.

When a product changes:

```text
POSTGRESQL UPDATED
       |
       ▼
EVENT GENERATED
       |
       ▼
MESSAGE QUEUE
       |
       ▼
SEARCH INDEX UPDATED
```

What if the search update fails?

You need:

- Retry handling.
- Dead-letter handling.
- Idempotency.
- Monitoring.
- Reconciliation.
- Reindexing procedures.

This is an important part of polyglot architecture.

## 63.1 Change Data Capture (CDC)

CDC captures changes made to a database and makes them available to downstream systems.

Possible uses:

- Update search indexes.
- Populate analytical stores.
- Trigger event processing.
- Synchronise read models.

CDC must be designed with ordering, duplicate events, retries and recovery in mind.

---

# 64. CQRS — Command Query Responsibility Segregation

CQRS separates the model used to perform changes from the model used to retrieve data.

Simple concept:

```text
                APPLICATION
                     |
             ┌───────┴───────┐
             ▼               ▼
          COMMAND          QUERY
             |               |
             ▼               ▼
         WRITE MODEL      READ MODEL
             |               |
             └───────┬───────┘
                     |
                     ▼
              APPLICATION DATA
```

### Commands

Change system state.

Examples:

- Create order.
- Update profile.
- Add comment.

### Queries

Retrieve information.

Examples:

- Get user profile.
- Display order history.
- View activity feed.

### Why use CQRS?

Different read and write patterns may require different data models.

### Trade-offs

- More infrastructure.
- Data synchronisation.
- Eventual consistency between models.
- More complicated debugging.
- More complicated testing.

CQRS is not required for every application.

---

# 65. Event-Driven Architecture

In event-driven systems, components communicate through events.

Example:

```text
ORDER CREATED
      |
      ▼
EVENT PRODUCED
      |
      ▼
MESSAGE BROKER
      |
  ┌───┼────────┐
  ▼   ▼        ▼
EMAIL INVENTORY ANALYTICS
```

Potential technologies include:

- Apache Kafka.
- RabbitMQ.
- Cloud messaging services.

A database may store operational state while a message broker distributes events.

### Cassandra connection

Cassandra can store event-oriented data and support distributed workloads.

But Cassandra is not automatically a replacement for a message broker.

Databases and messaging systems have different responsibilities.

---

# 🔬 PART 11 — ADVANCED WORKLOAD ENGINEERING

# 66. Workload Characterisation

Workload characterisation means describing a workload in enough detail to understand its resource and performance requirements.

A useful workload profile includes:

```text
WORKLOAD PROFILE
----------------------------

Application:
Social Media

Active Users:
100,000 DAU

Average API RPS:
500

Peak API RPS:
2,000

Read Ratio:
75%

Write Ratio:
25%

Database Queries/API Request:
3 average

Average Data Growth:
50 GB/day

Retention:
180 days

P95 Target:
100 ms

P99 Target:
250 ms

Deployment:
Multi-region candidate

Consistency:
Defined per operation
```

These numbers are illustrative.

A real profile must come from requirements, telemetry or carefully justified estimates.

---

# 67. Workload Variability

Not every day has the same workload.

Examples:

- Weekday traffic.
- Weekend traffic.
- Seasonal demand.
- Product launches.
- Flash sales.
- Breaking news.
- Marketing campaigns.

A capacity plan should examine:

- Average load.
- Peak load.
- Peak duration.
- Burst frequency.
- Growth rate.
- Recovery after bursts.

### Example

```text
MONDAY       → 500 RPS
TUESDAY      → 520 RPS
WEDNESDAY    → 510 RPS
THURSDAY     → 600 RPS
FRIDAY       → 900 RPS
SALE DAY     → 3,000 RPS
```

Planning only around 500 RPS would be risky.

---

# 68. Workload Isolation

Sometimes different workloads interfere with each other.

Example:

```text
                 DATABASE CLUSTER
                       |
             ┌─────────┴─────────┐
             ▼                   ▼
        LIVE REQUESTS       BACKGROUND JOBS
             |                   |
         USER TRAFFIC        BULK PROCESSING
```

A large background job may compete for CPU, disk or network resources with user-facing requests.

Possible solutions:

- Separate processing infrastructure.
- Queue-based scheduling.
- Workload throttling.
- Dedicated analytical systems.
- Resource isolation.
- Time-window scheduling.

### Cassandra relevance

Compaction and repair are background activities that consume resources.

They must be considered when evaluating production workload capacity.

---

# 69. Multi-Tenancy

Multi-tenancy means one application serves multiple customers or organisations.

Example:

```text
                SAAS PLATFORM
                     |
        ┌────────────┼────────────┐
        ▼            ▼            ▼
      TENANT A     TENANT B     TENANT C
        |            |            |
      DATA A       DATA B       DATA C
```

Questions:

- Should tenants share tables?
- Should large tenants have separate partitions?
- Can one tenant overload the system?
- Are tenant-specific isolation requirements needed?
- How should quotas be enforced?

### Cassandra considerations

Partition keys must account for tenant distribution.

If one tenant generates disproportionately high traffic, tenant-level hotspots can occur.

A tenant ID alone may not always be a sufficient partition key.

---

# 70. Workload Skew

Imagine three devices:

```text
DEVICE A → 1,000 events/hour
DEVICE B → 1,000 events/hour
DEVICE C → 1,000,000 events/hour
```

If the partition design assumes all devices behave similarly, Device C may create a hotspot.

This is workload skew.

### Engineering approaches

- Analyse actual traffic distributions.
- Use suitable partition keys.
- Introduce time buckets.
- Split exceptionally large workloads.
- Design tenant-specific strategies where needed.
- Test skewed data, not just uniform synthetic data.

Uniform benchmark data can hide production problems.

---

# 71. Read Amplification and Write Amplification

These concepts are important in storage-engine evaluation.

## Read amplification

A logical read may require multiple physical reads.

In an LSM-tree storage engine, data may exist in multiple SSTables.

The database may need to consult several structures to retrieve a result.

Bloom filters and indexes can reduce unnecessary reads, but they do not eliminate every cost.

## Write amplification

A logical write can cause more physical storage writes due to:

- Memtable flushes.
- Compaction.
- Data rewriting.
- Metadata updates.

### Visualise it

```text
LOGICAL WRITE
      |
      ▼
SSTABLE CREATION
      |
      ▼
COMPACTION
      |
      ▼
DATA REWRITTEN
      |
      ▼
PHYSICAL WRITES
```

These factors influence storage capacity and performance planning.

---

# 72. Partition Size and Workload Design

A Cassandra partition should be designed with expected data size and query behaviour in mind.

Consider:

```text
PARTITION KEY = user_id
```

A user may generate:

```text
1,000 events
```

Another may generate:

```text
10 million events
```

The second user's partition may become much larger.

### Possible strategy: time buckets

```text
USER 101

JANUARY → PARTITION A
FEBRUARY → PARTITION B
MARCH → PARTITION C
```

Example table:

```sql
CREATE TABLE events_by_user_month (
    user_id UUID,
    month_bucket TEXT,
    event_time TIMESTAMP,
    event_type TEXT,
    payload TEXT,
    PRIMARY KEY (
        (user_id, month_bucket),
        event_time
    )
) WITH CLUSTERING ORDER BY (
    event_time DESC
);
```

Example query:

```sql
SELECT *
FROM events_by_user_month
WHERE user_id = 101
AND month_bucket = '2026-01';
```

This example illustrates the design pattern.

The appropriate bucket size depends on:

- Event volume.
- Record size.
- Query requirements.
- Retention.
- Traffic distribution.

Do not select a bucket size without estimating partition growth.

---

# 73. Workload Testing vs Production Traffic

A synthetic workload is generated by a testing tool.

Production workload is created by real application behaviour.

They may differ.

### Synthetic workload

```text
USER A → 100 REQUESTS
USER B → 100 REQUESTS
USER C → 100 REQUESTS
```

### Production workload

```text
USER A → 10 REQUESTS
USER B → 50 REQUESTS
USER C → 50,000 REQUESTS
```

The second workload has significant skew.

Therefore, realistic testing should model:

- User behaviour.
- Data distribution.
- Request mix.
- Hot keys.
- Burst traffic.
- Concurrency.
- Retry behaviour.
- Query complexity.

---

# 🧪 PART 12 — PRACTICAL ENGINEERING LABS

# 74. Lab Environment

Recommended tools:

| Tool | Purpose |
|---|---|
| Python | Workload modelling |
| Jupyter Notebook | Calculations and analysis |
| Docker | Disposable database environments |
| Apache Cassandra | Distributed database experiments |
| PostgreSQL | Relational comparison |
| Redis | Key-value comparison |
| MongoDB | Document comparison |
| YCSB | Database workload generation |
| Cassandra Stress | Cassandra workload testing |
| Prometheus | Metrics collection |
| Grafana | Metrics visualisation |
| Git | Version control |

Use isolated lab environments.

Do not perform experimental load tests against production systems without an approved test plan.

---

# 75. LAB 01 — CRUD Workload Classifier

## Objective

Build a program that classifies a workload.

### Input

```text
Reads: 80%
Creates: 10%
Updates: 7%
Deletes: 3%
```

### Expected result

```text
Read-heavy workload
```

### Python implementation

```python
def classify_workload(reads, creates, updates, deletes):
    values = [reads, creates, updates, deletes]

    if any(value < 0 for value in values):
        raise ValueError("Percentages cannot be negative")

    if sum(values) != 100:
        raise ValueError("Percentages must total 100")

    write_percentage = creates + updates + deletes

    if reads >= 80:
        return "Read-heavy"

    if write_percentage >= 80:
        return "Write-heavy"

    return "Mixed"


print(classify_workload(80, 10, 7, 3))
print(classify_workload(10, 70, 15, 5))
print(classify_workload(50, 20, 20, 10))
```

### Improve it

- Support decimal percentages.
- Add unit tests.
- Add workload descriptions.
- Handle invalid input.
- Export results to JSON.

---

# 76. LAB 02 — RPS Calculator

## Objective

Calculate average requests per second.

```python
def calculate_rps(total_requests, duration_seconds):
    if total_requests < 0:
        raise ValueError("Request count cannot be negative")

    if duration_seconds <= 0:
        raise ValueError("Duration must be positive")

    return total_requests / duration_seconds


print(calculate_rps(100000, 1000))
```

Expected:

```text
100.0
```

### Challenge

Extend it to calculate:

- Average RPS.
- Peak RPS.
- Peak-to-average ratio.
- Daily request count.

---

# 77. LAB 03 — User Traffic Estimator

### Scenario

```text
DAU = 100,000

Requests per user per day = 150

Peak multiplier = 4
```

Calculate:

```text
Daily requests
Average RPS
Peak RPS
```

Python:

```python
def estimate_traffic(
    daily_active_users,
    requests_per_user,
    peak_multiplier
):
    if daily_active_users < 0:
        raise ValueError("DAU cannot be negative")

    if requests_per_user < 0:
        raise ValueError("Request count cannot be negative")

    if peak_multiplier < 0:
        raise ValueError("Peak multiplier cannot be negative")

    daily_requests = (
        daily_active_users * requests_per_user
    )

    average_rps = daily_requests / 86400

    peak_rps = average_rps * peak_multiplier

    return {
        "daily_requests": daily_requests,
        "average_rps": average_rps,
        "peak_rps": peak_rps
    }


result = estimate_traffic(100000, 150, 4)

for key, value in result.items():
    print(key, ":", value)
```

---

# 78. LAB 04 — Data Growth Calculator

### Scenario

```text
Events per day = 5,000,000

Average event size = 800 bytes

Retention = 180 days
```

Calculate raw data growth.

```python
def estimate_storage(
    events_per_day,
    bytes_per_event,
    retention_days
):
    if min(
        events_per_day,
        bytes_per_event,
        retention_days
    ) < 0:
        raise ValueError("Inputs cannot be negative")

    daily_bytes = events_per_day * bytes_per_event

    total_bytes = daily_bytes * retention_days

    return {
        "daily_gb": daily_bytes / 1_000_000_000,
        "retention_gb": total_bytes / 1_000_000_000
    }


result = estimate_storage(
    5_000_000,
    800,
    180
)

print(result)
```

### Extend it

Add:

- Replication factor.
- Compression assumption.
- Storage overhead assumption.
- Free-space headroom.
- Monthly growth.

Clearly label all overhead factors as assumptions.

---

# 79. LAB 05 — Little's Law Calculator

```python
def calculate_in_flight(throughput, latency_seconds):
    if throughput < 0 or latency_seconds < 0:
        raise ValueError("Inputs cannot be negative")

    return throughput * latency_seconds


print(calculate_in_flight(500, 0.2))
```

Expected:

```text
100
```

### Challenge

Create a table showing concurrency for:

| Throughput | Latency |
|---:|---:|
| 100 RPS | 100 ms |
| 500 RPS | 200 ms |
| 1000 RPS | 500 ms |
| 2000 RPS | 1 second |

---

# 80. LAB 06 — Query Cost Analyser

Create sample queries:

```python
queries = [
    {
        "name": "Get user profile",
        "frequency": 10000,
        "cost": 1
    },
    {
        "name": "Get activity feed",
        "frequency": 5000,
        "cost": 5
    },
    {
        "name": "Generate report",
        "frequency": 10,
        "cost": 1000
    }
]
```

Calculate:

```text
Total estimated query cost/sec
```

Identify which query contributes the largest total cost.

This is a simplified workload model.

Real database query cost must be measured using actual metrics.

---

# 81. LAB 07 — Workload Skew Simulation

Create three users:

```python
traffic = {
    "user_A": 100,
    "user_B": 200,
    "user_C": 10000
}
```

Calculate:

- Total traffic.
- Percentage of traffic generated by each user.
- Highest traffic user.
- Skew ratio.

Explain why a partition key based only on user ID may produce a hotspot.

---

# 82. LAB 08 — Cassandra Query Pattern Design

### Scenario

An IoT application needs:

1. Latest events for a device.
2. Events for a device in a given month.
3. Events by device and event type.

Design tables.

Example:

```sql
CREATE TABLE device_events_by_month (
    device_id UUID,
    month_bucket TEXT,
    event_time TIMESTAMP,
    event_type TEXT,
    payload TEXT,
    PRIMARY KEY (
        (device_id, month_bucket),
        event_time
    )
) WITH CLUSTERING ORDER BY (
    event_time DESC
);
```

### Tasks

1. Identify the partition key.
2. Identify clustering columns.
3. Explain the query this table supports.
4. Estimate expected partition size.
5. Explain the impact of high-volume devices.
6. Propose a strategy for unusually active devices.

---

# 83. LAB 09 — Architecture Comparison

Create a fictional application.

Requirements:

```text
User profiles
Activity history
Full-text search
Session management
Transactional orders
```

Evaluate:

- PostgreSQL.
- MongoDB.
- Redis.
- Cassandra.
- OpenSearch.

For each responsibility, justify your database choice.

Do not use a database just because it appears in the list.

---

# 84. LAB 10 — Multi-Region Architecture Design

Draw a multi-region architecture.

Requirements:

- Two regions.
- Cassandra deployment.
- Replication factor three per region.
- Local application access.
- Disaster recovery planning.

Document:

- Data-centre names.
- Replication strategy.
- Consistency levels.
- Network requirements.
- Failure scenarios.
- Recovery strategy.

---

# 85. LAB 11 — Capacity Planning Spreadsheet

Build a spreadsheet containing:

| Parameter | Value |
|---|---:|
| Daily active users | 100,000 |
| Requests per user/day | 150 |
| Peak multiplier | 4 |
| Events per day | 5,000,000 |
| Average event size | 800 bytes |
| Retention | 180 days |
| Replication factor | 3 |

Calculate:

- Daily request count.
- Average RPS.
- Peak RPS.
- Raw daily data.
- Raw retained data.
- Simplified replicated data estimate.

Add separate assumptions for storage overhead and headroom.

---

# 86. LAB 12 — Create a Workload Profile Document

Create:

```text
docs/workload-profile.md
```

Document:

```markdown
# Application Workload Profile

## Application
Name:

## Users
Registered users:
Daily active users:
Peak concurrent users:

## Traffic
Average RPS:
Peak RPS:
Burst multiplier:

## Operations
Read percentage:
Write percentage:
Update percentage:
Delete percentage:

## Data
Average record size:
Daily data growth:
Retention:
Expected annual growth:

## Performance
P50 target:
P95 target:
P99 target:

## Consistency
Required guarantees:

## Availability
Availability objective:

## Deployment
Single region or multi-region:

## Query Patterns
1.
2.
3.

## Risks
1.
2.
3.

## Validation Plan
1.
2.
3.
```

This document will become the foundation of your capstone.

---

# 🏭 PART 13 — INDUSTRY CASE STUDIES

# 87. Case Study 01 — Global Social Media Platform

## Business requirement

A social platform has:

```text
Registered users = 10 million

Daily active users = 1 million

Average API requests/user/day = 100
```

### Step 1 — Daily requests

```text
1,000,000 × 100
= 100,000,000 requests/day
```

### Step 2 — Average RPS

```text
100,000,000 / 86,400
≈ 1,157.4 RPS
```

### Step 3 — Peak traffic

Assume a peak multiplier of 5:

```text
1,157.4 × 5
≈ 5,787 RPS
```

These are hypothetical planning estimates.

### Requirements

- User profiles.
- Posts.
- Activity feed.
- Follower relationships.
- Search.
- Notifications.

### Possible architecture

```text
                   SOCIAL PLATFORM
                          |
        ┌─────────────────┼──────────────────┐
        ▼                 ▼                  ▼
    POSTGRESQL         CASSANDRA           REDIS
        |                 |                  |
   CORE ACCOUNT       ACTIVITY DATA        CACHE
   RECORDS            AND EVENTS           SESSIONS
        |                 |                  |
        └─────────────────┼──────────────────┘
                          |
                       OPENSEARCH
                          |
                     FULL-TEXT SEARCH
```

A graph database could also be evaluated for relationship-heavy workloads.

### Engineering questions

1. What is the read/write ratio?
2. How should feed queries work?
3. What is the expected partition size?
4. Can a celebrity account become a hotspot?
5. Should feeds be precomputed?
6. What consistency does the application require?
7. What happens when search indexing is delayed?

---

# 88. Case Study 02 — IoT Monitoring Platform

## Requirement

A company manages 100,000 devices.

Each device sends one event every 10 seconds.

### Step 1 — Events per second

```text
100,000 devices / 10 seconds

= 10,000 events/second
```

### Step 2 — Events per day

```text
10,000 × 86,400

= 864,000,000 events/day
```

### Step 3 — Raw storage

Assume each event is 500 bytes.

```text
864,000,000 × 500

= 432,000,000,000 bytes
```

Approximately:

```text
432 GB/day
```

This excludes database storage overhead.

### Questions

- Can Cassandra support this workload?
- How should devices be partitioned?
- Will some devices produce much more data?
- Is time bucketing required?
- What retention period is needed?
- Is real-time aggregation required?
- Would a dedicated time-series system be more suitable?

### Possible architecture

```text
DEVICES
   |
   ▼
EVENT INGESTION
   |
   ▼
MESSAGE BROKER
   |
   ├───────────────┐
   ▼               ▼
CASSANDRA       ANALYTICS
   |               |
   ▼               ▼
EVENT STORAGE   TIME-SERIES / OLAP
```

Cassandra is a candidate, not an automatic answer.

At this scale, benchmark design, infrastructure sizing and partition distribution become critical.

---

# 89. Case Study 03 — Banking Application

## Requirements

- Account management.
- Money transfers.
- Transaction records.
- Audit logs.
- Customer history.

### Important questions

1. Does the application require atomic updates across multiple records?
2. What consistency guarantees are mandatory?
3. How should concurrent transfers be handled?
4. How are duplicate payment requests prevented?
5. How are transactions audited?
6. What are the recovery requirements?

### Architecture consideration

A relational database may be a natural candidate for the core account and transaction model.

Cassandra may be evaluated for selected distributed event-history workloads.

Do not choose a database based only on high write throughput when financial correctness is the primary requirement.

---

# 90. Case Study 04 — E-Commerce Flash Sale

## Scenario

A platform normally receives:

```text
500 RPS
```

During a flash sale:

```text
5,000 RPS
```

Traffic increases ten times.

### Potential problems

- Product hotspots.
- Inventory contention.
- Database connection exhaustion.
- Queue buildup.
- Cache stampedes.
- Payment retries.
- Increased latency.

### Architecture techniques

- Redis caching.
- Rate limiting.
- Queue-based order processing.
- Inventory reservation design.
- Idempotency keys.
- Capacity headroom.
- Controlled retries.

### Critical question

Should inventory updates use the same consistency and transaction model as user activity history?

Not necessarily.

Different data domains can have different correctness requirements.

---

# 91. Case Study 05 — Online Learning Platform

## Requirements

- User profiles.
- Course content.
- Lesson progress.
- Quiz submissions.
- Coding practice.
- Learning analytics.
- Activity history.

### Possible architecture

```text
                  LEARNING PLATFORM
                          |
          ┌───────────────┼───────────────┐
          ▼               ▼               ▼
      POSTGRESQL       REDIS          CASSANDRA
          |               |               |
       COURSES         CACHE          ACTIVITY
       QUIZZES         SESSIONS       EVENTS
       PROGRESS
          |
          ▼
       ANALYTICS
```

### Questions

1. Which data requires relational integrity?
2. Which data can be cached?
3. Which events may be stored in Cassandra?
4. Which analytics require a separate analytical engine?
5. How should user progress remain consistent?

This is an example of matching architecture to data responsibility.

---

# 📈 PART 14 — BENCHMARK AND VALIDATION PLANNING

# 92. Why Is Workload Validation Necessary?

An architecture may look perfect on paper.

But real systems contain:

- Network delays.
- Uneven data.
- Unexpected concurrency.
- Background tasks.
- Failure conditions.
- Expensive queries.
- Resource contention.

Therefore, workload estimates must be validated.

## 92.1 Validation stages

```text
REQUIREMENTS
    |
    ▼
WORKLOAD MODEL
    |
    ▼
SYNTHETIC TEST
    |
    ▼
REALISTIC DATA DISTRIBUTION
    |
    ▼
LOAD TEST
    |
    ▼
STRESS TEST
    |
    ▼
FAILURE TEST
    |
    ▼
CAPACITY REVIEW
```

---

# 93. Load Testing

Load testing checks how a system performs under an expected workload.

Example:

```text
TARGET = 1,000 RPS

TEST DURATION = 30 MINUTES
```

Measure:

- Throughput.
- P50 latency.
- P95 latency.
- P99 latency.
- Error rate.
- CPU.
- Memory.
- Disk I/O.
- Network.
- Queue depth.

## 93.1 Stress testing

Stress testing pushes the system beyond expected capacity to understand its failure behaviour.

Example:

```text
1,000 RPS
    |
    ▼
2,000 RPS
    |
    ▼
4,000 RPS
    |
    ▼
8,000 RPS
```

Questions:

- When does latency increase sharply?
- When do errors begin?
- Does the system recover after load decreases?
- Are queues bounded?
- Does one node fail first?

Use disposable environments or approved performance-testing environments.

---

# 94. Soak Testing

Soak testing runs a workload for an extended period.

Why?

Some issues only appear over time:

- Memory leaks.
- Compaction backlog.
- Storage growth.
- Connection leaks.
- Resource exhaustion.
- Increasing latency.

A system that performs well for five minutes may behave differently after 24 hours.

---

# 95. Failure Testing

A workload plan must also include failure scenarios.

Examples:

- One node becomes unavailable.
- Network latency increases.
- A data centre becomes unreachable.
- Storage fills.
- A client retries aggressively.
- Repair overlaps with normal traffic.

For Cassandra, failure testing must consider:

- Replica availability.
- Consistency level.
- Coordinator behaviour.
- Hinted handoff.
- Repair.
- Streaming.
- Recovery time.

Never assume replication alone guarantees recovery from every disaster.

---

# 96. Benchmark Tools

## YCSB

Used to generate defined database workloads and compare systems.

Repository:

https://github.com/brianfrankcooper/YCSB

## Cassandra Stress

Used for Cassandra-specific workload generation.

```bash
cassandra-stress help
```

Example:

```bash
cassandra-stress write n=100000
```

## Apache JMeter

Used for application-level performance and load testing.

## Prometheus

Collects system and application metrics.

## Grafana

Visualises metrics.

## Linux tools

```bash
top
```

```bash
iostat
```

```bash
vmstat
```

```bash
free -h
```

```bash
df -h
```

Use tools according to their documentation and understand what each metric represents.

---

# 🧠 PART 15 — ARCHITECTURE DECISION SCIENCE

# 97. Build a Requirement-to-Architecture Map

A useful architecture decision starts with explicit requirements.

Example:

| Requirement | Importance | Validation |
|---|---|---|
| 5,000 peak RPS | Mandatory | Load test |
| P99 under 250 ms | Mandatory | Latency measurement |
| Multi-region | High | Architecture review |
| 180-day retention | Mandatory | Storage calculation |
| Horizontal scaling | High | Scale test |
| Full-text search | High | Search workload test |

A database that fails a mandatory requirement should not proceed as a valid candidate without an architectural change.

---

# 98. Weighted Evaluation

After mandatory checks, use a scoring model.

Example:

| Criterion | Weight |
|---|---:|
| Query suitability | 25 |
| Performance | 20 |
| Consistency | 15 |
| Scalability | 15 |
| Availability | 10 |
| Operations | 10 |
| Cost | 5 |
| Total | 100 |

Give each candidate a score from 1 to 5.

Formula:

```text
Weighted Score =
SUM(weight × rating) / SUM(weights)
```

Python:

```python
weights = {
    "query_suitability": 25,
    "performance": 20,
    "consistency": 15,
    "scalability": 15,
    "availability": 10,
    "operations": 10,
    "cost": 5
}

ratings = {
    "query_suitability": 4,
    "performance": 5,
    "consistency": 3,
    "scalability": 5,
    "availability": 5,
    "operations": 3,
    "cost": 4
}

total_weight = sum(weights.values())

score = sum(
    weights[key] * ratings[key]
    for key in weights
) / total_weight

print("Weighted score:", score)
```

### Important

The score is only as good as the evidence and assumptions behind it.

A score of 4.5 does not prove that a database will deliver a particular latency.

Benchmark and validate.

---

# 99. Architecture Decision Record

Create:

```text
docs/ADR-002-workload-architecture-selection.md
```

Template:

```markdown
# ADR-002: Workload and Architecture Selection

## Status
Proposed

## Context
Describe the application.

## Business Requirements
- Users:
- Data volume:
- Growth:
- Retention:
- Availability:
- Latency:

## Workload
- Average RPS:
- Peak RPS:
- Read percentage:
- Write percentage:
- Concurrency:
- Query patterns:

## Consistency Requirements
Describe required guarantees.

## Availability Requirements
Describe failure scenarios.

## Candidates
1.
2.
3.

## Mandatory Constraints
List requirements every candidate must satisfy.

## Evaluation
Compare candidates.

## Decision
Selected architecture:

## Reasons
Explain the decision.

## Trade-offs
List accepted compromises.

## Capacity Plan
Document estimated resources.

## Risks
List technical and operational risks.

## Validation Plan
Describe benchmark and failure testing.

## Review Conditions
Describe when the architecture should be reconsidered.
```

---

# 🏗️ PART 16 — MODULE CAPSTONE PROJECT

# 100. Project: Intelligent Workload and Database Architecture Planner

## Project mission

Build an engineering tool that analyses an application's workload and produces an explainable database architecture recommendation.

The system should not blindly recommend Cassandra.

It should analyse:

- Application type.
- Query patterns.
- Request rate.
- Data growth.
- Read/write ratio.
- Latency.
- Consistency.
- Availability.
- Retention.
- Geographic requirements.
- Operational complexity.

Then it should suggest candidate database architectures.

## 100.1 Core user journey

```text
USER
 |
 ▼
CREATE APPLICATION PROFILE
 |
 ▼
ENTER WORKLOAD DETAILS
 |
 ▼
DEFINE QUERY PATTERNS
 |
 ▼
DEFINE CONSISTENCY REQUIREMENTS
 |
 ▼
ESTIMATE DATA GROWTH
 |
 ▼
RUN WORKLOAD ANALYSIS
 |
 ▼
CHECK MANDATORY CONSTRAINTS
 |
 ▼
COMPARE DATABASE CANDIDATES
 |
 ▼
GENERATE ARCHITECTURE OPTIONS
 |
 ▼
GENERATE ENGINEERING REPORT
```

---

# 101. Project Architecture

```text
                FRONTEND APPLICATION
                         |
                         ▼
                    FASTAPI
                         |
       ┌─────────────────┼─────────────────┐
       ▼                 ▼                 ▼
  WORKLOAD ENGINE   CAPACITY ENGINE   QUERY ANALYSER
       |                 |                 |
       └─────────────────┼─────────────────┘
                         |
                         ▼
                  DECISION ENGINE
                         |
               ┌─────────┼─────────┐
               ▼         ▼         ▼
            DATABASE   SCORING   TRADE-OFF
            CATALOGUE  ENGINE     ENGINE
               |         |         |
               └─────────┼─────────┘
                         |
                         ▼
                  REPORT GENERATOR
                         |
                         ▼
                  ENGINEERING REPORT
```

---

# 102. Recommended Technology Stack

## Backend

- Python.
- FastAPI.
- Pydantic.
- SQLAlchemy.
- Pytest.

## Frontend

- React.
- TypeScript.
- Vite.
- Tailwind CSS.

## Storage

Use PostgreSQL or SQLite for storing evaluation profiles and reports.

## Visualisation

- Recharts.
- Mermaid.
- Chart.js.

## Development tools

- Git.
- GitHub.
- Docker.
- VS Code or another IDE.

---

# 103. Project Folder Structure

```text
workload-architecture-planner/
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   │
│   │   ├── api/
│   │   │   ├── workloads.py
│   │   │   ├── capacity.py
│   │   │   └── recommendations.py
│   │   │
│   │   ├── models/
│   │   │   ├── workload.py
│   │   │   ├── requirements.py
│   │   │   └── database.py
│   │   │
│   │   ├── services/
│   │   │   ├── workload_analysis.py
│   │   │   ├── query_analysis.py
│   │   │   ├── storage_estimation.py
│   │   │   ├── traffic_estimation.py
│   │   │   ├── capacity_planning.py
│   │   │   └── architecture_selection.py
│   │   │
│   │   └── reports/
│   │       └── report_generator.py
│   │
│   └── tests/
│       ├── test_workload.py
│       ├── test_capacity.py
│       └── test_selection.py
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
│   ├── workload-model.md
│   ├── capacity-planning.md
│   ├── database-comparison.md
│   └── ADR-002.md
│
├── sample-workloads/
│
├── README.md
└── LICENSE
```

---

# 104. Core Feature 01 — Workload Input

Example input:

```json
{
  "application_name": "IoT Platform",
  "daily_active_users": 100000,
  "requests_per_user_per_day": 150,
  "read_percentage": 20,
  "write_percentage": 80,
  "average_event_size_bytes": 800,
  "retention_days": 180,
  "peak_multiplier": 4,
  "requires_graph_queries": false,
  "requires_full_text_search": false,
  "requires_relational_transactions": false,
  "multi_region": true
}
```

Validate:

- No negative values.
- Read and write percentages total 100.
- Retention is valid.
- User counts are reasonable.
- Required fields are present.

---

# 105. Core Feature 02 — Traffic Analysis

Calculate:

- Daily requests.
- Average RPS.
- Peak RPS.
- Estimated concurrency.
- Read operations.
- Write operations.

Display the results with explanations.

---

# 106. Core Feature 03 — Storage Analysis

Calculate:

- Daily raw storage.
- Monthly raw storage.
- Retained raw storage.
- Replicated storage estimate.
- Growth projections.

Allow assumptions for:

- Average record size.
- Compression.
- Replication.
- Storage overhead.
- Headroom.

Every assumption should be visible in the report.

---

# 107. Core Feature 04 — Query Analysis

Allow the user to enter:

```text
GET USER BY ID
GET EVENTS BY DEVICE
SEARCH PRODUCT
GENERATE MONTHLY REPORT
TRANSFER MONEY
```

Classify:

- Key lookup.
- Partition query.
- Relational transaction.
- Search query.
- Analytical query.
- Graph traversal.

The system should explain why each database family may or may not fit.

---

# 108. Core Feature 05 — Architecture Recommendation

Generate multiple candidate architectures.

Example:

```text
APPLICATION: E-COMMERCE

CANDIDATE A
PostgreSQL + Redis + OpenSearch

CANDIDATE B
MongoDB + Redis + OpenSearch

CANDIDATE C
PostgreSQL + Cassandra + Redis + OpenSearch
```

For each candidate, display:

- Benefits.
- Limitations.
- Mandatory requirement compatibility.
- Operational complexity.
- Cost considerations.
- Benchmark requirements.

---

# 109. Core Feature 06 — Engineering Report

Generate:

```text
WORKLOAD AND ARCHITECTURE REPORT

Application:
IoT Platform

Workload:
Write-heavy

Average RPS:
Calculated value

Peak RPS:
Calculated value

Data growth:
Calculated estimate

Retention:
180 days

Query patterns:
Device-based time queries

Consistency requirements:
User-defined

Candidate databases:
Cassandra
InfluxDB
Other evaluated candidates

Architecture:
Pending benchmark validation

Risks:
- Partition skew
- Storage growth
- Retention complexity
- Multi-region latency

Validation:
- Load testing
- Failure testing
- Storage testing
- Query testing
```

The platform must clearly distinguish estimates from measured results.

---

# 110. Advanced Capstone Extensions

After building the core platform:

1. Import real benchmark results.
2. Compare workload profiles.
3. Add capacity forecasting.
4. Add cost estimation.
5. Add workload visualisation.
6. Add partition-distribution simulation.
7. Add failure-scenario analysis.
8. Add multi-region architecture modelling.
9. Add database migration planning.
10. Add ADR generation.
11. Add historical decision tracking.
12. Add recommendation confidence and evidence tracking.

---

# 🎤 PART 17 — INTERVIEW PREPARATION

# 111. Beginner Questions

### Q1. What is a workload?

The pattern of operations an application performs against a system.

### Q2. What is a read-heavy workload?

A workload where read operations form a large proportion of total operations.

### Q3. What is a write-heavy workload?

A workload where write operations form a large proportion of total operations.

### Q4. What is a mixed workload?

A workload containing significant read and write operations.

### Q5. What is OLTP?

Online Transaction Processing, used for operational transactions.

### Q6. What is OLAP?

Online Analytical Processing, used for analysing large amounts of data.

### Q7. What is RPS?

Requests per second.

### Q8. What is concurrency?

The number of operations or users active simultaneously or overlapping in time.

### Q9. What is data retention?

The period for which data must remain stored and available.

### Q10. What is capacity planning?

Estimating resources needed to handle expected workloads and growth.

---

# 112. Intermediate Questions

### Q11. What is the difference between average and peak RPS?

Average RPS represents the average request rate, while peak RPS represents the highest observed or expected request rate over a defined interval.

### Q12. Why is registered-user count insufficient for capacity planning?

Because registered users are not necessarily active or concurrent and may generate very different request rates.

### Q13. What is Little's Law?

It states that average items in a system equal arrival rate multiplied by average time in the system.

`L = λ × W`

### Q14. What is query fan-out?

One logical application request triggers multiple downstream requests.

### Q15. What is data skew?

Uneven distribution of data or workload.

### Q16. What is a hot partition?

A partition receiving disproportionately high traffic or storing disproportionately large data.

### Q17. What is a latency budget?

A planned allocation of response-time allowance across system components.

### Q18. What is backpressure?

A mechanism that controls incoming work when downstream components cannot process it at the same rate.

### Q19. What is an SLO?

A measurable target for a service-level indicator.

### Q20. What is an RPO?

The maximum acceptable amount of data loss expressed as time.

---

# 113. Advanced Questions

### Q21. Why is average RPS insufficient for capacity planning?

Because traffic can be bursty, uneven and highly variable. Peak traffic and concurrency must also be considered.

### Q22. How can query fan-out affect Cassandra performance?

It increases the number of database requests, network calls and total work required for a single application operation.

### Q23. Why is a uniform benchmark dataset insufficient?

It may hide hot partitions, tenant skew and uneven access patterns present in production.

### Q24. How do you estimate Cassandra storage?

Start with raw data volume, then account for replication, compression, indexes, compaction, snapshots, commit logs and operational headroom.

### Q25. Why can increasing concurrency reduce performance?

Because resource contention, queueing and saturation may increase latency and error rates.

### Q26. Why is multi-region architecture complex?

It introduces network latency, replication traffic, consistency considerations and additional failure modes.

### Q27. How does Little's Law help capacity planning?

It relates throughput and response time to average in-flight work, helping estimate concurrency and queue occupancy.

### Q28. What is the difference between load testing and stress testing?

Load testing evaluates expected workload; stress testing pushes beyond expected capacity to understand system limits and failure behaviour.

### Q29. Why should database architecture consider business requirements?

Because technical characteristics must support the application's correctness, availability and user-experience requirements.

### Q30. Why is polyglot persistence operationally expensive?

Each additional database introduces its own infrastructure, security, monitoring, backup, synchronisation and maintenance responsibilities.

---

# 114. Scenario-Based Questions

### Q31. An application has 1 million registered users. Can you estimate database capacity directly?

No. First determine active users, request rates, concurrency, query patterns, data volume and peak traffic.

### Q32. An application receives 1,000 RPS, but each API request triggers five database queries. What is the approximate database query rate?

Approximately 5,000 queries per second, assuming every request triggers exactly five database queries.

### Q33. A system's P50 latency is good but P99 is very high. What would you investigate?

Tail latency, hot partitions, storage delays, compaction, JVM pauses, network delays, queues and resource contention.

### Q34. Your average RPS is 500 but peak RPS is 5,000. What does this indicate?

A high peak-to-average ratio. Capacity planning must account for bursts.

### Q35. A device sends 1 million events per day while others send 1,000. What is the concern?

Workload skew and potential hot partitions.

### Q36. Your application needs full-text search and distributed event storage. Must one database handle both?

No. Polyglot persistence may be considered if the additional operational complexity is justified.

### Q37. Why should a database architecture be load-tested before production?

To validate throughput, latency, resource use, failure behaviour and capacity assumptions.

### Q38. Your application has a strict RPO of five minutes. What must you investigate?

Backup frequency, replication, log durability, recovery procedures and the actual ability to meet the target.

### Q39. Why should background compaction be included in capacity testing?

Because background operations compete for CPU, disk and network resources with foreground workload.

### Q40. How do you decide whether Cassandra is suitable?

Analyse partition-oriented query patterns, workload distribution, consistency, availability, data growth, latency, operational expertise and benchmark evidence.

---

# 🧩 PART 18 — KNOWLEDGE CHECK

# 115. Multiple Choice Questions

### 1. Which metric describes requests completed per second?

A. Latency  
B. Throughput  
C. Retention  
D. Replication

**Answer: B**

### 2. Which workload performs significantly more writes?

A. Read-heavy  
B. Write-heavy  
C. Analytical only  
D. Search-only

**Answer: B**

### 3. Which workload is designed for large-scale analytical queries?

A. OLTP  
B. OLAP  
C. CRUD  
D. Cache-only

**Answer: B**

### 4. What does RPS mean?

A. Records per storage  
B. Requests per second  
C. Replicas per system  
D. Reads per schema

**Answer: B**

### 5. Which formula represents Little's Law?

A. L = λ × W  
B. L = λ / W  
C. L = W / λ  
D. L = λ + W

**Answer: A**

### 6. What does P99 represent?

A. Average latency  
B. Minimum latency  
C. 99th-percentile latency  
D. Maximum throughput

**Answer: C**

### 7. What is a hot partition?

A. A partition with high CPU temperature  
B. A disproportionately loaded partition  
C. An encrypted partition  
D. An archived partition

**Answer: B**

### 8. What is backpressure?

A. Increasing all retries  
B. Controlling incoming work during overload  
C. Removing replication  
D. Deleting old data

**Answer: B**

### 9. What does RTO represent?

A. Recovery Time Objective  
B. Read Throughput Output  
C. Replica Transfer Operation  
D. Request Timeout Order

**Answer: A**

### 10. What does RPO represent?

A. Replica Processing Order  
B. Recovery Point Objective  
C. Read Performance Output  
D. Request Processing Operation

**Answer: B**

---

# 116. True or False

1. Registered users are equal to concurrent users.  
   **False**

2. Average RPS always represents peak traffic.  
   **False**

3. One API request may trigger multiple database queries.  
   **True**

4. High throughput guarantees low latency.  
   **False**

5. Little's Law connects concurrency, throughput and response time.  
   **True**

6. Uniform test data always represents production data accurately.  
   **False**

7. Cassandra uses partition-oriented data modelling.  
   **True**

8. Replication factor is the only consideration in storage planning.  
   **False**

9. Background operations can affect foreground latency.  
   **True**

10. Polyglot persistence always makes an architecture simpler.  
    **False**

---

# 📖 PART 19 — ENGINEERING GLOSSARY

| Term | Meaning |
|---|---|
| Workload | Pattern of operations performed by an application |
| RPS | Requests per second |
| QPS | Queries per second |
| TPS | Transactions per second |
| WPS | Writes per second |
| CRUD | Create, Read, Update, Delete |
| OLTP | Online Transaction Processing |
| OLAP | Online Analytical Processing |
| DAU | Daily Active Users |
| MAU | Monthly Active Users |
| Concurrency | Overlapping active operations |
| Throughput | Completed operations per unit time |
| Latency | Time taken by an operation |
| P50 | 50th-percentile latency |
| P95 | 95th-percentile latency |
| P99 | 99th-percentile latency |
| Tail latency | Slow end of latency distribution |
| Burst traffic | Sudden increase in incoming workload |
| Backpressure | Control of incoming work under overload |
| Query fan-out | One request triggers multiple downstream queries |
| Data skew | Uneven data or workload distribution |
| Hot partition | Disproportionately loaded partition |
| Data retention | Period for which data is stored |
| Capacity planning | Estimating required infrastructure |
| Headroom | Extra capacity reserved for growth and variability |
| IOPS | Input/output operations per second |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| SLI | Service Level Indicator |
| SLO | Service Level Objective |
| SLA | Service Level Agreement |
| CQRS | Command Query Responsibility Segregation |
| CDC | Change Data Capture |
| Polyglot persistence | Multiple database technologies in one system |
| Data locality | Keeping data near the workload accessing it |

---

# 🎯 PART 20 — MODULE COMPLETION CHECKLIST

## Conceptual understanding

- [ ] I understand application workload.
- [ ] I understand CRUD operations.
- [ ] I understand read-heavy workloads.
- [ ] I understand write-heavy workloads.
- [ ] I understand mixed workloads.
- [ ] I understand OLTP.
- [ ] I understand OLAP.
- [ ] I understand batch and real-time processing.

## Traffic engineering

- [ ] I can calculate RPS.
- [ ] I can calculate average and peak traffic.
- [ ] I understand registered, active and concurrent users.
- [ ] I can estimate requests per active user.
- [ ] I understand Little's Law.
- [ ] I understand request amplification.
- [ ] I understand burst traffic.
- [ ] I understand retry storms.

## Query engineering

- [ ] I can identify query patterns.
- [ ] I understand point lookups.
- [ ] I understand range queries.
- [ ] I understand query fan-out.
- [ ] I can analyse query frequency and cost.
- [ ] I understand Cassandra query-driven modelling.
- [ ] I understand partition design.
- [ ] I understand hot partitions.

## Capacity planning

- [ ] I can estimate raw data size.
- [ ] I can estimate daily data growth.
- [ ] I can calculate retention storage.
- [ ] I understand replication overhead.
- [ ] I understand CPU capacity.
- [ ] I understand memory capacity.
- [ ] I understand storage IOPS.
- [ ] I understand network capacity.
- [ ] I understand capacity headroom.
- [ ] I understand N+1 planning.

## Architecture selection

- [ ] I understand single-database architecture.
- [ ] I understand distributed architecture.
- [ ] I understand single-region architecture.
- [ ] I understand multi-region architecture.
- [ ] I understand managed and self-managed deployment.
- [ ] I understand polyglot persistence.
- [ ] I understand CQRS.
- [ ] I understand event-driven architecture.
- [ ] I can create an architecture decision matrix.
- [ ] I can document an ADR.

## Practical work

- [ ] I completed the workload classifier.
- [ ] I built the RPS calculator.
- [ ] I built the data growth calculator.
- [ ] I implemented Little's Law.
- [ ] I analysed query costs.
- [ ] I simulated workload skew.
- [ ] I designed Cassandra query patterns.
- [ ] I completed a capacity planning spreadsheet.
- [ ] I created a workload profile.
- [ ] I completed the capstone core functionality.

---

# 🚀 PART 21 — WHAT COMES NEXT?

## Level 04 — Evaluate

### Module 01 — Cassandra vs Other Database Technologies

Focus:

- Database families.
- SQL vs NoSQL.
- Database comparisons.
- Distributed-system trade-offs.
- Database selection foundations.

### Module 02 — Workload Engineering and Architecture Selection

Focus:

- Workload analysis.
- Traffic modelling.
- Query patterns.
- Capacity planning.
- Architecture selection.
- Distributed architecture design.

**This is the module you are studying now.**

### Module 03 — Benchmarking and Performance Decision Science

Next, we move from estimating performance to measuring it.

You will study:

1. Benchmark design.
2. Benchmark fairness.
3. YCSB workloads.
4. Cassandra Stress.
5. Throughput measurement.
6. Latency distributions.
7. P50, P95 and P99.
8. Concurrency testing.
9. Resource monitoring.
10. CPU, memory, disk and network bottlenecks.
11. Compaction and performance.
12. Failure testing.
13. Benchmark result interpretation.
14. Evidence-based database comparison.

### Module 04 — Data Modelling Evaluation and Architecture Optimisation

You will learn to evaluate and optimise partition design, data distribution, query performance, denormalisation, indexing and storage behaviour.

### Module 05 — Distributed Database Decision Research

You will learn to analyse distributed-system research, compare consistency models, examine architectural trade-offs and produce evidence-based technical decisions.

---

# 🏆 FINAL ENGINEERING MINDSET

Let's finish with one mental model.

Imagine a database as a restaurant.

```text
                   RESTAURANT
                       |
            ┌──────────┼──────────┐
            ▼          ▼          ▼
         CUSTOMERS   ORDERS     KITCHEN
            |          |          |
         TRAFFIC     WORKLOAD   RESOURCES
            |          |          |
            └──────────┼──────────┘
                       |
                       ▼
                  PERFORMANCE
```

If 100 customers arrive, a small kitchen may be enough.

If 10,000 customers arrive simultaneously, you need a different plan.

But simply making the kitchen bigger may not solve everything.

Maybe:

- Orders are poorly organised.
- One chef receives every request.
- Ingredients are unavailable.
- Customers keep retrying.
- The kitchen is too far away.
- Some orders take much longer than others.

A database system faces similar problems.

**Workload engineering is the process of understanding what the system must handle before deciding how to build it.**

Remember these five rules:

1. Never plan capacity using registered-user count alone.
2. Never confuse average traffic with peak traffic.
3. Never assume all reads have the same cost.
4. Never select Cassandra merely because the workload is large.
5. Never approve an architecture without validating its assumptions.

A beginner asks:

> Which database should I install?

An intermediate engineer asks:

> How much traffic will the database receive?

An advanced engineer asks:

> What are the workload distribution, query cost, latency targets, consistency requirements and resource constraints?

A professional engineer asks:

> Can I demonstrate with measurements that this architecture will satisfy the business requirements, including expected growth and failure scenarios?

**That is the mindset this module is designed to develop.** 🧠💻

---

## 🎓 MODULE 02 — COMPLETION STANDARD

Reading the material establishes conceptual familiarity.

To claim engineering mastery, complete the practical labs, build the capstone, document assumptions and validate the workload calculations.

Your final deliverables should include:

```text
module-02/
│
├── README.md
│
├── labs/
│   ├── workload-classifier.py
│   ├── rps-calculator.py
│   ├── traffic-estimator.py
│   ├── storage-calculator.py
│   ├── little-law.py
│   └── query-cost-analyser.py
│
├── capstone/
│   ├── backend/
│   ├── frontend/
│   └── tests/
│
└── docs/
    ├── workload-profile.md
    ├── capacity-plan.md
    ├── architecture.md
    └── ADR-002.md
```

**Module 02 — Workload Engineering and Architecture Selection: Complete Learning Specification.** 🚀
