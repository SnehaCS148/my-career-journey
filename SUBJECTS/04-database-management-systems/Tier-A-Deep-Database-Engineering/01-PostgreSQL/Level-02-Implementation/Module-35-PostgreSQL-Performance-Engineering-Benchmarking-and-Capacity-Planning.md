# 🚀 Module 35 — PostgreSQL Performance Engineering, Benchmarking and Capacity Planning

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `35-postgresql-performance-engineering-benchmarking-and-capacity-planning.md`

---

# 🎯 1. Mission Brief — Can Your Database Survive Real Traffic?

Imagine DHritii Companion OS is finally launched. 🎉

Initially, only 20 students use it.

Everything feels fast.

Then your application becomes popular.

Suddenly:

- 500 students log in simultaneously.
- 2,000 students open their dashboards.
- 1,000 students submit coding challenges.
- Background workers process learning activity.
- AI services save generated learning content.
- Analytics jobs calculate course statistics.

Your database begins receiving thousands of operations.

Some queries become slow.

Connection pools become exhausted.

CPU utilisation increases.

Storage I/O becomes a bottleneck.

Users start complaining:

> Bro, dashboard khul kyun nahi raha? 😭

This is where **performance engineering** becomes essential.

## 🧠 Our mission

By completing this module, you should be able to:

- Understand database performance engineering.
- Distinguish latency, throughput and concurrency.
- Understand workload characterisation.
- Measure p50, p95 and p99 latency.
- Understand benchmarking methodologies.
- Use PostgreSQL's `pgbench`.
- Generate concurrent database workloads.
- Perform load, stress and soak testing.
- Analyse query performance.
- Identify CPU, memory, storage and connection bottlenecks.
- Understand connection-pool capacity.
- Measure database resource utilisation.
- Estimate database capacity.
- Understand vertical and horizontal scaling.
- Design performance regression tests.
- Build a database benchmarking laboratory.
- Prepare a capacity-planning strategy for DHritii.

---

# 🧠 2. What Is Performance Engineering?

Let's start with a simple example.

Imagine two cars.

| Car | Maximum speed | Reliability |
|---|---:|---|
| Car A | 200 km/h | Breaks down frequently |
| Car B | 180 km/h | Runs reliably for long journeys |

Which is better?

It depends on the purpose.

If you only care about maximum speed, Car A may look better.

If you care about a long-distance transportation system, Car B may be more suitable.

Database performance works similarly.

A database is not considered good merely because one query executes quickly.

We must consider:

- Query latency.
- Transaction throughput.
- Concurrent users.
- Resource consumption.
- Reliability.
- Scalability.
- Operational stability.

### Definition

**Performance engineering is the systematic process of measuring, analysing and improving a system's performance while maintaining correctness, reliability and resource efficiency.**

### Visualisation — The Performance Triangle

```text
                  PERFORMANCE
                       |
             ┌─────────┼─────────┐
             |         |         |
             v         v         v
          LATENCY  THROUGHPUT  EFFICIENCY
             |         |         |
             v         v         v
          Response  Work done  Resource
            time     per time  consumption
```

A good performance engineer studies all three dimensions together.

---

# ⚡ 3. Three Fundamental Performance Concepts

Before benchmarking, understand three important terms.

## 3.1 Latency

Latency is the time taken to complete an operation.

Example:

A student clicks the dashboard button.

The API returns the dashboard data after 200 milliseconds.

The observed request latency is approximately 200 ms.

```text
USER REQUEST
     |
     v
DATABASE OPERATION
     |
     v
WAIT 200 ms
     |
     v
RESPONSE RECEIVED
```

Lower latency is generally desirable.

However, always measure the correct operation and include the relevant application overhead.

## 3.2 Throughput

Throughput measures how much work a system completes during a unit of time.

Example:

A database completes 500 transactions per second.

Its throughput is:

```text
500 transactions/second
```

Higher throughput can be desirable when the workload and resource constraints are comparable.

## 3.3 Concurrency

Concurrency describes how many operations are in progress during overlapping periods.

Imagine:

- Student A loads a dashboard.
- Student B submits an assignment.
- Student C searches a course.
- Student D updates a profile.

All four operations overlap.

That is concurrent activity.

### Visualisation

```text
TIME ─────────────────────────────────────>

REQUEST A  [==========]
REQUEST B     [==========]
REQUEST C        [======]
REQUEST D           [===========]

          OVERLAPPING EXECUTION
```

### Compare the three

| Concept | Main question |
|---|---|
| Latency | How long does one operation take? |
| Throughput | How much work completes per second? |
| Concurrency | How many operations overlap? |

### Important relationship

Increasing concurrency may improve throughput initially.

But after resources become saturated, additional concurrency may increase waiting time without improving throughput.

This is a common performance bottleneck.

---

# 📊 4. Understanding Percentile Latency — p50, p95 and p99

This is one of the most important concepts in professional performance engineering.

Imagine you measure 100 API requests.

Their response times are:

```text
10 ms
12 ms
15 ms
18 ms
...
200 ms
...
900 ms
```

The average response time alone does not describe the complete user experience.

Some users may experience very slow responses even when most requests are fast.

This is why we use percentiles.

## 4.1 p50 — Median latency

p50 means 50% of measured requests completed at or below this latency.

Example:

```text
p50 = 80 ms
```

Half of the requests completed in 80 ms or less.

## 4.2 p95 — 95th percentile

p95 means 95% of measured requests completed at or below this latency.

Example:

```text
p95 = 250 ms
```

Only approximately 5% of measured requests took longer than 250 ms.

## 4.3 p99 — 99th percentile

p99 means 99% of measured requests completed at or below this latency.

Example:

```text
p99 = 800 ms
```

Approximately 1% of measured requests took longer than 800 ms.

### Visualisation — The Latency Mountain

```text
REQUESTS
   |
   |       MOST REQUESTS
   |        /--------\
   |       /          \
   |      /            \
   |_____/______________\________________
   0       p50      p95       p99      TIME
```

### Example performance report

| Metric | Latency |
|---|---:|
| p50 | 80 ms |
| p95 | 250 ms |
| p99 | 800 ms |
| Maximum | 1,500 ms |

What does this tell us?

Most requests are reasonably fast, but a small percentage experience significant delays.

### Why are p95 and p99 important?

Imagine DHritii has 100,000 daily users.

Even if 99% of requests are fast, the remaining 1% may represent thousands of slow experiences.

That is why production performance monitoring often tracks percentile latency.

### Important statistical detail

Percentiles are calculated from a distribution of observations.

Do not calculate p95 by simply multiplying average latency by 0.95.

Also, percentile values from separate groups cannot generally be combined by averaging the percentiles.

For accurate aggregate reporting, use the underlying observations or mergeable histogram data appropriately.

---

# 🧮 5. Little's Law — Understanding Concurrency

Let's introduce a useful principle from queueing theory.

**Little's Law:**

\[
L = \lambda W
\]

Where:

- \(L\) = Average number of operations in the system.
- \(\lambda\) = Average arrival rate.
- \(W\) = Average time spent in the system.

### Example

Suppose DHritii receives:

```text
Arrival rate = 100 requests/second
Average response time = 0.2 seconds
```

Then:

\[
L = 100 \times 0.2
\]

\[
L = 20
\]

On average, approximately 20 requests are in the system.

### Why is this useful?

It helps us understand the relationship between:

- Request rate.
- Response time.
- Concurrent work.

If latency increases while arrival rate remains constant, the average number of in-flight requests also increases.

### Important

Little's Law describes a stable system under its assumptions.

It does not directly tell you how many PostgreSQL connections you should configure.

Application requests, database operations and database connections are not necessarily one-to-one.

---

# 🏭 6. Workload Characterisation — Understand What Your Database Does

Before benchmarking a database, understand its workload.

Imagine two applications.

### Application A — Social learning platform

- Many users read course information.
- Students frequently load dashboards.
- Course content is searched.
- Some users update progress.

### Application B — Payment processing platform

- Frequent INSERT operations.
- Account updates.
- Transaction consistency.
- Concurrent balance changes.
- Strict correctness requirements.

Should both databases use the same benchmark workload?

No.

Their workloads are fundamentally different.

## 6.1 Read-heavy workload

A workload dominated by SELECT operations.

Example:

```sql
SELECT *
FROM courses
WHERE course_id = 101;
```

## 6.2 Write-heavy workload

A workload dominated by INSERT, UPDATE and DELETE operations.

Example:

```sql
UPDATE student_progress
SET completion_percentage = 75
WHERE student_id = 101;
```

## 6.3 Mixed workload

A workload containing both reads and writes.

Most real applications use mixed workloads.

## 6.4 Analytical workload

A workload involving:

- Large aggregations.
- Reporting.
- Historical analysis.
- Complex joins.
- Large scans.

### Workload classification

| Workload | Typical operations |
|---|---|
| OLTP | Short transactional queries |
| OLAP | Large analytical queries |
| Read-heavy | Frequent SELECT |
| Write-heavy | Frequent INSERT/UPDATE |
| Mixed | Reads and writes |
| Batch processing | Large scheduled operations |

### DHritii example

```text
DHritii Workload
       |
       ├── Login and authentication
       |
       ├── Course browsing
       |
       ├── Student progress updates
       |
       ├── Quiz submissions
       |
       ├── Learning analytics
       |
       └── Background processing
```

A realistic benchmark should represent the important workload categories.

---

# 🧪 7. What Is Database Benchmarking?

Benchmarking means measuring system performance under a defined workload and environment.

A benchmark should answer questions such as:

- How many transactions can PostgreSQL process per second?
- How does latency change with concurrency?
- How much CPU is consumed?
- How much storage I/O occurs?
- Does connection pooling improve behaviour?
- What happens when workload intensity increases?
- How does a configuration change affect performance?

### Definition

**Database benchmarking is the controlled measurement of database performance using repeatable workloads and defined evaluation metrics.**

### Visualisation — Benchmark Laboratory

```text
       DEFINE WORKLOAD
              |
              v
       CONFIGURE DATABASE
              |
              v
       GENERATE REQUESTS
              |
              v
       COLLECT METRICS
              |
              v
       ANALYSE RESULTS
              |
              v
       IDENTIFY BOTTLENECKS
              |
              v
       REPEAT EXPERIMENT
```

### A benchmark is meaningful only when:

- The workload is documented.
- The hardware is known.
- PostgreSQL configuration is recorded.
- The dataset is described.
- The concurrency level is specified.
- Results are repeatable.
- Measurement limitations are documented.

A random performance number without context is not a useful benchmark.

---

# 🛠️ 8. Meet pgbench — PostgreSQL's Benchmarking Tool

PostgreSQL includes a benchmarking utility called `pgbench`.

It generates database workloads and measures performance.

It is commonly used for transaction-processing benchmarks.

### Check installation

```bash
pgbench --version
```

If the command is unavailable, install the PostgreSQL client/contrib package appropriate for your operating system and PostgreSQL distribution.

On Arch Linux, package availability and names should be checked against the installed PostgreSQL distribution.

On Windows, use the tools installed with your PostgreSQL distribution or a compatible PostgreSQL client package.

### What can pgbench do?

- Initialise benchmark tables.
- Generate transactions.
- Simulate multiple clients.
- Run transactions for a specified duration.
- Report transaction throughput.
- Report latency statistics.
- Execute custom scripts.
- Measure behaviour under different concurrency levels.

### Important

`pgbench` measures database workload behaviour.

It does not automatically reproduce the complete behaviour of your FastAPI application.

---

# 🧱 9. Initialise a pgbench Database

Use a disposable benchmarking database.

Do not run destructive benchmark initialisation against production.

Create a database:

```sql
CREATE DATABASE pgbench_lab;
```

Initialise pgbench:

```bash
pgbench -i -s 10 pgbench_lab
```

### Understand the command

| Argument | Meaning |
|---|---|
| `-i` | Initialise benchmark tables |
| `-s 10` | Scale factor 10 |
| `pgbench_lab` | Target database |

The scale factor controls the size of the standard benchmark dataset.

A larger scale factor generally creates more benchmark data.

It does not directly represent a particular number of real application users.

### Inspect benchmark tables

Connect:

```bash
psql -d pgbench_lab
```

List tables:

```sql
\dt
```

The standard benchmark schema includes tables such as:

```text
pgbench_accounts
pgbench_branches
pgbench_history
pgbench_tellers
```

These tables support the standard transaction workload.

---

# ⚡ 10. Run Your First Benchmark

Run:

```bash
pgbench -c 10 -j 2 -T 60 pgbench_lab
```

### Understand the options

| Option | Meaning |
|---|---|
| `-c 10` | 10 simulated clients |
| `-j 2` | 2 worker threads |
| `-T 60` | Run for 60 seconds |
| `pgbench_lab` | Benchmark database |

This creates a controlled test workload.

### Example output interpretation

A run may report:

```text
transaction type: <builtin: TPC-B (sort of)>
scaling factor: 10
number of clients: 10
number of threads: 2
duration: 60 s
number of transactions actually processed: 30000
latency average = 20.0 ms
tps = 500.0
```

These values are illustrative, not expected results.

### What is TPS?

TPS means transactions per second.

\[
TPS = \frac{\text{Completed Transactions}}{\text{Elapsed Time}}
\]

Example:

\[
TPS = \frac{30000}{60}
\]

\[
TPS = 500
\]

The benchmark completed approximately 500 transactions per second.

### Important

Do not compare TPS numbers from unrelated environments without accounting for workload, hardware, configuration, dataset and measurement methodology.

---

# 🧪 11. Benchmark at Different Concurrency Levels

Now we will observe how performance changes as concurrency increases.

Run separate experiments:

```bash
pgbench -c 1 -j 1 -T 60 pgbench_lab
```

```bash
pgbench -c 5 -j 2 -T 60 pgbench_lab
```

```bash
pgbench -c 10 -j 2 -T 60 pgbench_lab
```

```bash
pgbench -c 20 -j 4 -T 60 pgbench_lab
```

```bash
pgbench -c 40 -j 4 -T 60 pgbench_lab
```

Record:

- TPS.
- Average latency.
- Latency distribution.
- CPU utilisation.
- Memory usage.
- Disk activity.
- Connection utilisation.

### Example observation table

| Clients | TPS | Average latency |
|---:|---:|---:|
| 1 | 120 | 8 ms |
| 5 | 400 | 12 ms |
| 10 | 600 | 17 ms |
| 20 | 700 | 29 ms |
| 40 | 710 | 55 ms |

These are hypothetical values for learning.

### What do we observe?

Initially, increasing concurrency improves throughput.

Eventually, throughput approaches a plateau.

Latency continues increasing.

This indicates that the system may be approaching a resource or contention limit.

### Visualisation — The Throughput Plateau

```text
THROUGHPUT
    |
    |                 __________
    |             ___/
    |          __/
    |       __/
    |    __/
    |___/
    |
    +--------------------------------
       LOW     CONCURRENCY      HIGH
```

### Engineering lesson

More concurrent clients do not guarantee proportionally more throughput.

---

# 🧪 12. Load Testing, Stress Testing and Soak Testing

These three tests answer different questions.

## 12.1 Load testing

Measures system behaviour under an expected workload.

Example:

DHritii expects 500 concurrent users during normal peak activity.

We test the system under a representative workload around that operating condition.

## 12.2 Stress testing

Pushes the system beyond expected operating conditions.

The goal is to identify:

- Saturation points.
- Failure behaviour.
- Resource limits.
- Recovery characteristics.

## 12.3 Soak testing

Runs a sustained workload for an extended period.

The goal is to identify issues that appear over time.

Examples:

- Connection leaks.
- Memory growth.
- Increasing disk usage.
- Autovacuum problems.
- Replication lag.
- Performance degradation.

### Visualisation

```text
       LOAD TEST
    EXPECTED TRAFFIC
           |
           v
    NORMAL OPERATION


       STRESS TEST
    EXTREME TRAFFIC
           |
           v
    FIND FAILURE LIMIT


        SOAK TEST
   SUSTAINED TRAFFIC
           |
           v
    FIND LONG-TERM ISSUES
```

### Important

Stress testing should be performed in an isolated environment.

Never deliberately overload a production database without an approved testing plan and safeguards.

---

# 🧠 13. Benchmarking the Actual Application

`pgbench` is useful, but it cannot represent every DHritii operation.

Consider this request:

```text
GET /api/dashboard
```

The endpoint may:

1. Authenticate the user.
2. Retrieve profile information.
3. Load enrolled courses.
4. Retrieve learning progress.
5. Calculate statistics.
6. Retrieve notifications.
7. Serialize the response.

A database-only benchmark does not reproduce all these steps.

### Better approach

Use a combination of:

- `pgbench` for database-level benchmarking.
- HTTP load testing for API-level benchmarking.
- Distributed tracing for request-path analysis.
- PostgreSQL monitoring for database resource analysis.

### Example tool categories

| Tool | Purpose |
|---|---|
| pgbench | PostgreSQL workload benchmarking |
| k6 | HTTP/API load testing |
| Locust | User-behaviour load testing |
| JMeter | Load and performance testing |
| Prometheus | Metrics collection |
| Grafana | Monitoring dashboards |
| OpenTelemetry | Traces and telemetry |

The correct tool depends on the workload and testing objective.

---

# 🔥 14. Understand Database Bottlenecks

A bottleneck is a component that limits the performance of the overall system.

Imagine a highway with six lanes that suddenly becomes one lane.

Even if the rest of the highway is excellent, traffic flow is limited by that narrow section.

A database system also has bottlenecks.

Common categories include:

1. CPU.
2. Memory.
3. Storage I/O.
4. Network.
5. Database connections.
6. Locks and contention.
7. Inefficient SQL.
8. Poor data modelling.

### Visualisation — The Database Bottleneck Map

```text
             APPLICATION
                   |
                   v
            CONNECTION POOL
                   |
                   v
              POSTGRESQL
                   |
       ┌───────────┼───────────┐
       |           |           |
       v           v           v
      CPU        MEMORY       STORAGE
       |           |           |
       └───────────┼───────────┘
                   |
                   v
              QUERY RESULT
```

A bottleneck can exist at any layer.

Do not assume every slow query is caused by a missing index.

---

# 🖥️ 15. CPU Bottleneck Analysis

CPU performs computational work.

PostgreSQL uses CPU for:

- Query execution.
- Sorting.
- Hash operations.
- Expression evaluation.
- Index processing.
- Aggregation.
- Compression-related work.
- Background maintenance.

### Possible CPU bottleneck symptoms

- High sustained CPU utilisation.
- Queries taking longer as concurrency increases.
- CPU-heavy sorts and aggregations.
- Expensive expressions.
- Inefficient execution plans.

### Inspect PostgreSQL activity

```sql
SELECT
    pid,
    state,
    wait_event_type,
    wait_event,
    query_start,
    query
FROM pg_stat_activity
WHERE state = 'active'
ORDER BY query_start;
```

This helps identify active sessions.

It does not directly measure CPU consumption per query.

Use operating-system monitoring and suitable tracing or profiling tools for CPU analysis.

### Useful Linux commands

```bash
top
```

```bash
htop
```

```bash
pidstat -p ALL 1
```

### Engineering lesson

High CPU utilisation is not automatically bad.

A database using available CPU efficiently may be performing well.

The question is whether CPU saturation causes unacceptable latency or throughput degradation.

---

# 🧠 16. Memory Bottleneck Analysis

PostgreSQL uses memory for:

- Shared buffers.
- Sort operations.
- Hash operations.
- Connection processes.
- Query execution.
- Maintenance operations.

Important settings include:

```sql
SHOW shared_buffers;
```

```sql
SHOW work_mem;
```

```sql
SHOW maintenance_work_mem;
```

### Understanding work_mem

`work_mem` is not a single global memory allocation.

It applies to eligible query operations.

A complex query can use multiple sort or hash operations.

Multiple concurrent sessions can each consume memory for their operations.

### Example

Suppose:

```text
work_mem = 16 MB
Concurrent operations = 100
```

A rough illustrative calculation:

\[
16 \times 100 = 1600\ MB
\]

This is not a guaranteed memory allocation or a strict upper bound.

Actual usage depends on query plans, operation types and execution behaviour.

### Important lesson

Increasing `work_mem` blindly can create memory pressure.

Tune it using observed workloads and resource limits.

---

# 💾 17. Storage I/O Bottleneck Analysis

Database queries often read and write data pages.

Storage performance depends on:

- Read latency.
- Write latency.
- IOPS.
- Throughput.
- Queue depth.
- Filesystem behaviour.
- Operating-system cache.
- Storage-device characteristics.

### Common symptoms

- High I/O wait.
- Slow sequential scans.
- Slow checkpoint writes.
- Temporary-file activity.
- High latency during large data loads.
- Storage throughput saturation.

### Inspect PostgreSQL buffer statistics

```sql
SELECT
    datname,
    blks_hit,
    blks_read,
    temp_files,
    temp_bytes
FROM pg_stat_database
WHERE datname = current_database();
```

These are cumulative statistics.

Take repeated snapshots and calculate changes over time rather than interpreting one number in isolation.

### Inspect relation sizes

```sql
SELECT
    relname,
    pg_size_pretty(
        pg_total_relation_size(relid)
    ) AS total_size
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC;
```

### Linux storage monitoring

```bash
iostat -xz 1
```

This helps inspect device-level I/O statistics when the relevant system tools are installed.

### Important

A PostgreSQL buffer read does not necessarily mean a physical disk read.

The operating-system page cache may satisfy the read.

Use database and operating-system metrics together.

---

# 🔒 18. Connection Bottleneck Analysis

Imagine your application has 100 concurrent requests.

But the database connection pool has only 5 available connections.

Some requests must wait.

This can increase API latency even when PostgreSQL itself is not heavily loaded.

### Inspect connection usage

```sql
SELECT
    state,
    COUNT(*)
FROM pg_stat_activity
GROUP BY state
ORDER BY COUNT(*) DESC;
```

Inspect total connections:

```sql
SELECT
    COUNT(*) AS total_connections
FROM pg_stat_activity;
```

Inspect connection configuration:

```sql
SHOW max_connections;
```

### Inspect waiting and active sessions

```sql
SELECT
    pid,
    application_name,
    state,
    wait_event_type,
    wait_event,
    query_start
FROM pg_stat_activity
ORDER BY query_start;
```

### Important distinction

A high connection count does not automatically mean a database bottleneck.

Look for:

- Pool wait time.
- Active query count.
- Idle sessions.
- Idle-in-transaction sessions.
- Connection creation rate.
- Database resource saturation.

### Engineering lesson

Do not increase `max_connections` as the first response to pool exhaustion.

Investigate pool sizing, request concurrency and query duration first.

---

# 🔐 19. Lock Contention as a Performance Bottleneck

Remember Module 18?

Transactions can block one another when they request conflicting locks.

Imagine:

Transaction A updates a student record and remains open.

Transaction B attempts to update the same row.

Transaction B may need to wait.

### Visualisation

```text
TRANSACTION A
      |
      v
LOCK STUDENT ROW
      |
      v
UPDATE STUDENT
      |
      v
TRANSACTION STILL OPEN
      |
      | LOCK HELD
      |
      v
TRANSACTION B WAITS
      |
      v
HIGHER LATENCY
```

### Find blocked sessions

```sql
SELECT
    blocked.pid AS blocked_pid,
    blocked.query AS blocked_query,
    blocker.pid AS blocker_pid,
    blocker.query AS blocker_query
FROM pg_stat_activity AS blocked
JOIN pg_stat_activity AS blocker
    ON blocker.pid = ANY(
        pg_blocking_pids(blocked.pid)
    );
```

This helps identify blocking relationships.

### Common causes

- Long-running transactions.
- Incorrect transaction boundaries.
- Large updates.
- DDL operations.
- Conflicting row modifications.
- Poorly designed job processing.

### Engineering lesson

Performance tuning must include concurrency and locking analysis.

---

# 📈 20. Query-Level Performance Analysis

A slow database workload may be caused by inefficient SQL.

Remember Module 17?

We learned `EXPLAIN` and `EXPLAIN ANALYZE`.

Now we use them as performance-engineering tools.

Example:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    student_id,
    student_name,
    email
FROM students
WHERE email = 'aman@example.com';
```

Observe:

- Execution time.
- Estimated rows.
- Actual rows.
- Scan type.
- Buffer hits.
- Buffer reads.
- Filter conditions.
- Planning time.

### Important

`EXPLAIN ANALYZE` executes the query.

Use caution with DML statements.

For destructive operations, use a safe disposable environment or a carefully controlled transaction that is rolled back.

### Find expensive statements

If `pg_stat_statements` is installed and configured:

```sql
SELECT
    query,
    calls,
    total_exec_time,
    mean_exec_time,
    rows
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```

Column availability and statistics details can vary by PostgreSQL and extension version.

### Important distinction

A query with high average latency may be important.

A query with low average latency but millions of executions may also consume substantial total resources.

Measure both latency and cumulative workload cost.

---

# 📊 21. Database Cache Behaviour

PostgreSQL uses shared buffers to cache database pages.

The operating system also maintains its own filesystem cache.

A query may obtain data from:

- PostgreSQL shared buffers.
- Operating-system page cache.
- Storage device.

### Simplified visualisation

```text
          SQL QUERY
              |
              v
       POSTGRESQL BUFFERS
              |
        ┌─────┴─────┐
        |           |
        v           v
      CACHE      NOT FOUND
        |           |
        v           v
      RESULT    OS PAGE CACHE
                    |
              ┌─────┴─────┐
              |           |
              v           v
           CACHED      STORAGE
              |           |
              └─────┬─────┘
                    |
                    v
                  RESULT
```

### Database cache-hit ratio

A simplified calculation:

\[
Hit\ Ratio =
\frac{blks\_hit}
{blks\_hit + blks\_read}
\times 100
\]

Example:

```text
blks_hit = 9000
blks_read = 1000
```

\[
Hit\ Ratio =
\frac{9000}{10000} \times 100
\]

\[
= 90\%
\]

### Important warning

A high cache-hit ratio does not automatically mean the database is healthy.

A workload may still suffer from:

- CPU saturation.
- Lock contention.
- Poor query plans.
- Excessive network transfer.
- Slow writes.
- Memory pressure.

A cache-hit ratio is a diagnostic signal, not a complete performance score.

---

# 🧪 22. Custom Benchmark Workloads

The default pgbench workload is useful, but we can create custom workloads.

Suppose DHritii has a course table.

Create a custom benchmark script:

`course-read.sql`

```sql
SELECT
    course_id,
    course_name,
    difficulty
FROM courses
WHERE course_id = :course_id;
```

Run it using pgbench:

```bash
pgbench \
    -c 10 \
    -j 2 \
    -T 60 \
    -f course-read.sql \
    pgbench_lab
```

The example assumes the target database contains a compatible `courses` table and the benchmark script's parameters are defined appropriately for the chosen pgbench version and script mode.

For a more complete custom script, define variables and parameter generation explicitly.

Example:

```sql
\set course_id random(1, 1000)

SELECT
    course_id,
    course_name
FROM courses
WHERE course_id = :course_id;
```

### Why custom workloads?

They help approximate application behaviour.

You can simulate:

- Course lookups.
- Student progress updates.
- Search operations.
- Dashboard queries.
- Mixed read/write workloads.

### Important

A custom benchmark should represent realistic data distribution and query patterns.

Testing only one simple indexed lookup does not represent a complete production workload.

---

# 🧪 23. Benchmarking Methodology — Make Experiments Reproducible

A benchmark is an experiment.

If you change five variables simultaneously, you may not know which change caused the performance difference.

Use controlled experimentation.

### Step 1 — Define the question

Example:

Does increasing the connection pool from 10 to 20 improve throughput?

### Step 2 — Record the environment

Document:

- CPU.
- RAM.
- Storage.
- Operating system.
- PostgreSQL version.
- PostgreSQL configuration.
- Dataset size.
- Client configuration.

### Step 3 — Establish a baseline

Run the benchmark without changing configuration.

### Step 4 — Change one major variable

For example, modify pool size.

### Step 5 — Repeat the benchmark

Run multiple trials under comparable conditions.

### Step 6 — Compare results

Measure:

- Throughput.
- p50.
- p95.
- p99.
- CPU.
- Memory.
- Storage I/O.
- Error rate.

### Step 7 — Document conclusions

Explain what changed and why.

### Visualisation — Scientific Benchmark Loop

```text
       QUESTION
          |
          v
      BASELINE
          |
          v
    CHANGE ONE VARIABLE
          |
          v
      RUN TEST
          |
          v
    COLLECT METRICS
          |
          v
      COMPARE
          |
          v
     CONCLUSION
          |
          └──────────> REPEAT
```

### Golden rule

Never claim a performance improvement without measuring it under comparable conditions.

---

# 📐 24. Capacity Planning — How Much Can Your Database Handle?

Now we move from performance measurement to capacity planning.

Capacity planning estimates the resources required to support a workload.

Imagine DHritii currently has:

```text
Active users = 1,000
Peak API requests = 100 requests/second
Database = 1 PostgreSQL instance
```

Next year, the platform may have:

```text
Active users = 50,000
Peak API requests = 2,000 requests/second
```

Will the current infrastructure be sufficient?

We need measurements and forecasts.

### Definition

**Capacity planning is the process of estimating the compute, memory, storage, connection and throughput resources required to support current and expected workloads.**

### Main capacity dimensions

| Resource | Planning question |
|---|---|
| CPU | How much processing capacity is required? |
| Memory | How much working memory is required? |
| Storage | How much database space is required? |
| IOPS | How many storage operations are required? |
| Network | How much data must be transferred? |
| Connections | How many simultaneous database sessions are needed? |
| Throughput | How many transactions must be completed? |
| Replication | Can standby systems keep up? |

---

# 🧮 25. Estimate User Workload

Suppose DHritii has:

```text
Registered users = 50,000

Daily active users = 10,000

Peak simultaneous active users = 1,000

Average database operations per user per minute = 6
```

A simplified workload estimate:

\[
Operations/minute =
1000 \times 6
\]

\[
= 6000
\]

Convert to operations per second:

\[
Operations/second =
\frac{6000}{60}
\]

\[
= 100
\]

The estimated peak workload is approximately 100 database operations per second.

### Important assumptions

This estimate assumes:

- Each active user generates six database operations per minute.
- The workload is evenly distributed across the measured period.
- Every operation is counted consistently.
- Background processing is excluded.

Real workloads are bursty.

Peak traffic may be significantly higher than average traffic.

Also, one API request may generate multiple database operations.

### Better planning

Separate workloads into categories:

```text
PEAK DATABASE WORKLOAD
          |
   ┌──────┼────────┐
   |      |        |
   v      v        v
 READ   WRITE   BACKGROUND
 QUERY  QUERY    WORKERS
```

Estimate each category independently.

---

# 💾 26. Storage Capacity Planning

Database storage grows over time.

Suppose DHritii stores:

```text
Student records = 50,000
Average record storage = 2 KB
```

A simplified estimate:

\[
50,000 \times 2KB
\]

\[
= 100,000KB
\]

Approximately 100 MB using decimal units.

But this is only a simplified logical data estimate.

Actual PostgreSQL storage also includes:

- Heap page overhead.
- Tuple headers.
- Indexes.
- TOAST data.
- Free space.
- Dead tuples.
- WAL.
- Temporary files.
- System catalogues.

### Storage planning formula

A conceptual model:

\[
Total\ Storage =
Table\ Data +
Indexes +
WAL +
Operational\ Overhead +
Growth\ Reserve
\]

### Inspect actual database size

```sql
SELECT
    pg_size_pretty(
        pg_database_size(current_database())
    ) AS database_size;
```

Inspect largest relations:

```sql
SELECT
    relname,
    pg_size_pretty(
        pg_total_relation_size(relid)
    ) AS total_size
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC;
```

### Important

Do not estimate production storage using row count multiplied by one arbitrary average.

Measure actual table and index sizes from representative data.

---

# 📈 27. Growth Forecasting

Suppose the database currently occupies:

```text
Database size = 100 GB
Monthly growth = 10 GB
```

A simple linear forecast:

\[
Future\ Size =
Current\ Size +
Monthly\ Growth \times Months
\]

After 12 months:

\[
100 + (10 \times 12)
\]

\[
= 220GB
\]

This is a simplified forecast.

Real growth may be nonlinear because of:

- User growth.
- New features.
- Retention policies.
- Index creation.
- Data compression.
- Data deletion.
- VACUUM behaviour.
- Archival processes.

### Better forecasting approach

Measure database size periodically.

Calculate growth rates over several intervals.

Use workload and product-growth assumptions to create conservative, expected and high-growth scenarios.

---

# 🧮 28. CPU and Memory Capacity Planning

Suppose a benchmark shows:

```text
CPU utilisation = 80%
Throughput = 500 TPS
```

This does not mean doubling CPU cores will automatically double throughput.

Why?

Because the workload may also be limited by:

- Storage I/O.
- Locks.
- Network.
- Query serialisation.
- Connection contention.
- Other shared resources.

### Capacity planning requires bottleneck identification

```text
       LOW THROUGHPUT
              |
              v
       IDENTIFY LIMIT
              |
       ┌──────┼──────┐
       |      |      |
       v      v      v
      CPU    I/O   LOCKS
       |      |      |
       └──────┼──────┘
              |
              v
       SELECT IMPROVEMENT
```

### Memory considerations

Plan for:

- Shared buffers.
- Per-operation memory.
- Backend processes.
- Application connection pools.
- Operating-system memory.
- Filesystem cache.
- Monitoring and maintenance overhead.

Do not allocate all system RAM to PostgreSQL configuration parameters.

The operating system also needs memory.

---

# 🔌 29. Connection Capacity Planning

Suppose:

```text
FastAPI instances = 5
Pool size per instance = 10
Background workers = 10
Monitoring connections = 3
Administrative reserve = 5
```

Potential connection demand:

\[
(5 \times 10) + 10 + 3 + 5
\]

\[
= 68
\]

The database may need to accommodate approximately 68 connections under this configuration.

This is a planning estimate, not a recommendation to set `max_connections` to 68 exactly.

Consider:

- Deployment overlap.
- Failover connections.
- Maintenance tasks.
- Other services.
- Pool overflow.
- Reserved connection slots.
- PostgreSQL memory overhead.

### Important

Connection count is not the same as concurrent active queries.

Many connections may be idle.

A smaller, well-managed pool can sometimes provide better resource utilisation than hundreds of direct connections.

---

# 📉 30. Identify the Saturation Point

A saturation point is the operating region where increasing workload no longer produces useful throughput improvement and may cause latency to rise sharply.

Imagine this benchmark:

| Clients | TPS | p95 latency |
|---:|---:|---:|
| 5 | 200 | 30 ms |
| 10 | 350 | 45 ms |
| 20 | 600 | 80 ms |
| 40 | 700 | 180 ms |
| 80 | 705 | 450 ms |
| 120 | 700 | 900 ms |

These values are hypothetical.

### What do they tell us?

Throughput increases initially.

Around 40–80 clients, throughput approaches a plateau.

Latency continues increasing.

This suggests that adding more concurrency is no longer producing meaningful throughput improvement.

### Engineering objective

Operate within a sustainable region that meets the application's latency and reliability objectives.

Do not design a production system to remain permanently at the point of maximum observed benchmark throughput.

Leave capacity headroom for bursts and maintenance.

---

# 🏗️ 31. Vertical vs Horizontal Scaling

When a database becomes overloaded, one option is to increase resources.

There are two broad scaling approaches.

## 31.1 Vertical scaling

Increase resources on an existing server.

Examples:

- More CPU cores.
- More RAM.
- Faster storage.
- Higher storage throughput.

```text
BEFORE
┌──────────────┐
│ 4 CPU CORES  │
│ 16 GB RAM    │
└──────────────┘

AFTER
┌──────────────┐
│ 16 CPU CORES │
│ 64 GB RAM    │
└──────────────┘
```

### Advantages

- Relatively simple architecture.
- No immediate need to distribute writes.
- Often easier to operate.

### Limitations

- Hardware has practical limits.
- Larger machines can cost more.
- A single primary remains a major dependency.
- Some workloads do not scale linearly.

## 31.2 Horizontal scaling

Distribute workload across multiple systems.

Examples:

- Read replicas.
- Application-level sharding.
- Distributed database architectures.
- Partitioning across multiple systems.

```text
             APPLICATION
                   |
           ┌───────┼───────┐
           |       |       |
           v       v       v
        NODE A  NODE B  NODE C
```

### Important PostgreSQL distinction

PostgreSQL partitioning inside one cluster is not the same as distributing a database across independent machines.

Read replicas can distribute suitable read workloads.

They do not automatically distribute write workload across multiple primaries.

Sharding requires an explicit data-distribution and routing architecture.

### Engineering rule

Scale only after understanding the bottleneck and workload.

---

# 🔁 32. Read Scaling with Replicas

Suppose DHritii has:

- Many dashboard reads.
- Many course lookups.
- Fewer writes.

A primary PostgreSQL instance can handle writes.

Read replicas can serve suitable read queries.

```text
             APPLICATION
                   |
          ┌────────┴────────┐
          |                 |
          v                 v
       WRITE PATH        READ PATH
          |                 |
          v                 v
        PRIMARY         REPLICA
          |                 ^
          |                 |
          └────── WAL ──────┘
```

### Potential benefits

- Distribute read workload.
- Improve read capacity.
- Support reporting queries.
- Improve availability architecture.

### Important limitations

- Replication lag can make reads stale.
- Replicas still consume resources.
- Some queries must use the primary.
- Read-after-write consistency requires careful routing.
- Replication is not a substitute for backups.

### Example

A student updates their course progress.

Immediately after the update, the application may need to read the new value.

If the read goes to a lagging replica, the student may see the previous progress.

Route consistency-sensitive reads appropriately.

---

# 🧪 33. Performance Regression Testing

Imagine a developer changes an SQL query.

The new query returns the correct result.

But it is now twice as slow.

Functional tests may still pass.

This is a performance regression.

### Definition

A performance regression is a deterioration in performance introduced by a software, configuration, schema or workload change.

### Regression testing should measure

- Query latency.
- API latency.
- Throughput.
- Error rate.
- Resource consumption.
- Connection-pool waits.
- Database load.

### Example baseline

```text
Before change:

p95 API latency = 180 ms
Throughput = 500 requests/sec
```

After change:

```text
After change:

p95 API latency = 420 ms
Throughput = 390 requests/sec
```

The new version performs worse under the tested conditions.

### Important

Compare equivalent workloads and environments.

Do not treat every small measurement difference as a regression without considering benchmark variability.

---

# 🎯 34. SLO, SLA and Performance Targets

Performance engineering should connect to user expectations.

Three terms are useful.

## SLI — Service Level Indicator

A measurable reliability or performance metric.

Example:

```text
API request latency
```

## SLO — Service Level Objective

A target for an indicator.

Example:

```text
99% of dashboard requests complete within 500 ms.
```

## SLA — Service Level Agreement

A formal agreement defining service expectations and potentially associated remedies.

### Example DHritii objectives

| Indicator | Illustrative objective |
|---|---|
| Dashboard latency | p95 below 500 ms |
| API availability | 99.9% |
| Database connection errors | Below an agreed threshold |
| Failed transactions | Below an agreed threshold |
| Replication lag | Within workload-specific tolerance |

These are example targets, not universal recommendations.

### Why define targets?

Without a target, teams may optimise numbers that do not matter to users.

A dashboard that responds in 100 ms instead of 120 ms may not be worth a costly infrastructure redesign if the actual product objective is already satisfied.

---

# 🧪 35. Complete DHritii Benchmarking Laboratory

Now we will create a practical benchmarking project.

## Lab objective

Measure PostgreSQL behaviour under increasing concurrency.

## Step 1 — Create a disposable database

```sql
CREATE DATABASE dhritii_benchmark;
```

## Step 2 — Initialise pgbench

```bash
pgbench -i -s 10 dhritii_benchmark
```

## Step 3 — Run baseline benchmark

```bash
pgbench -c 5 -j 2 -T 60 dhritii_benchmark
```

Record the results.

## Step 4 — Increase concurrency

```bash
pgbench -c 10 -j 2 -T 60 dhritii_benchmark
```

```bash
pgbench -c 20 -j 4 -T 60 dhritii_benchmark
```

```bash
pgbench -c 40 -j 4 -T 60 dhritii_benchmark
```

## Step 5 — Inspect database activity

```sql
SELECT
    state,
    COUNT(*)
FROM pg_stat_activity
GROUP BY state;
```

## Step 6 — Inspect database statistics

```sql
SELECT
    datname,
    xact_commit,
    xact_rollback,
    blks_hit,
    blks_read,
    temp_files,
    temp_bytes
FROM pg_stat_database
WHERE datname = 'dhritii_benchmark';
```

## Step 7 — Inspect database size

```sql
SELECT
    pg_size_pretty(
        pg_database_size('dhritii_benchmark')
    );
```

## Step 8 — Observe operating-system resources

Linux:

```bash
top
```

```bash
iostat -xz 1
```

Windows:

Use Task Manager or Resource Monitor to inspect:

- CPU.
- Memory.
- Disk activity.
- Network activity.

## Step 9 — Repeat experiments

Run each configuration more than once.

Record the results in a benchmark report.

## Step 10 — Analyse

Identify:

- Throughput plateau.
- Latency growth.
- CPU saturation.
- Storage bottlenecks.
- Connection pressure.
- Lock contention.

---

# 📊 36. Benchmark Report Template

Use this structure for every serious benchmark.

## Experiment Information

| Field | Value |
|---|---|
| Experiment ID | BENCH-001 |
| PostgreSQL version | Record actual version |
| Operating system | Record actual OS |
| CPU | Record hardware |
| RAM | Record installed memory |
| Storage | Record device and type |
| Dataset size | Record actual size |
| Workload | Read/write/mixed |
| Concurrency | Record client count |
| Duration | Record test duration |

## Results

| Metric | Baseline | Test 1 | Test 2 |
|---|---:|---:|---:|
| TPS | — | — | — |
| p50 latency | — | — | — |
| p95 latency | — | — | — |
| p99 latency | — | — | — |
| CPU utilisation | — | — | — |
| Memory usage | — | — | — |
| Storage I/O | — | — | — |
| Error rate | — | — | — |

## Conclusion

Document:

1. What was tested?
2. What changed?
3. What improved?
4. What became worse?
5. Which resource became saturated?
6. What evidence supports the conclusion?
7. What should be tested next?

---

# 🧠 37. Common Benchmarking Mistakes

| Mistake | Why it is problematic | Better approach |
|---|---|---|
| Benchmarking on production without approval | Can disrupt real users | Use isolated environments |
| Comparing different hardware | Results are not directly comparable | Record environment |
| Testing only one query | Does not represent application workload | Use workload mix |
| Ignoring p95/p99 | Hides slow requests | Measure percentiles |
| Running one experiment | Results may be noisy | Repeat trials |
| Changing many settings together | Cause of improvement becomes unclear | Change one major variable |
| Ignoring cache state | Results may be misleading | Document cache conditions |
| Increasing connections blindly | May increase contention | Measure pool waits |
| Using tiny datasets | May hide realistic I/O behaviour | Use representative data |
| Ignoring correctness | Fast incorrect results are useless | Validate output |
| Treating TPS as the only metric | Ignores latency and reliability | Measure multiple dimensions |
| Ignoring background workload | Underestimates production demand | Include relevant background jobs |

---

# 🧯 38. Production Capacity-Planning Runbook

Before increasing database capacity, follow a structured investigation.

### Step 1 — Identify the symptom

Examples:

- Slow API.
- High database latency.
- Connection exhaustion.
- Replication lag.
- High CPU.
- Storage pressure.

### Step 2 — Identify the affected workload

Determine whether the issue affects:

- Reads.
- Writes.
- Reporting.
- Background workers.
- Specific endpoints.

### Step 3 — Inspect database metrics

Review:

- `pg_stat_activity`.
- `pg_stat_database`.
- `pg_stat_statements`.
- `pg_locks`.
- Replication statistics.
- Table and index sizes.

### Step 4 — Inspect operating-system metrics

Review:

- CPU.
- Memory.
- Disk utilisation.
- IOPS.
- Network throughput.

### Step 5 — Identify the actual bottleneck

Do not guess.

Use evidence.

### Step 6 — Select an appropriate improvement

Possible actions:

- Query optimisation.
- Index changes.
- Connection-pool tuning.
- Workload scheduling.
- Memory tuning.
- Storage improvements.
- Read replicas.
- Vertical scaling.
- Architectural changes.

### Step 7 — Benchmark again

Verify whether the change actually improved the target metric.

### Step 8 — Document the outcome

Record the original issue, investigation, change, measured result and remaining risks.

---

# 📝 39. AKTU Examination Preparation

## Important theory questions

**Q1. Define database performance engineering.**

Database performance engineering is the systematic measurement, analysis and optimisation of database performance while maintaining correctness and reliability.

**Q2. Define latency.**

Latency is the time required to complete an operation.

**Q3. Define throughput.**

Throughput is the amount of work completed per unit time.

**Q4. What is concurrency?**

Concurrency is the execution of multiple overlapping operations.

**Q5. What is database benchmarking?**

Benchmarking is the controlled measurement of database performance under a defined workload.

**Q6. What is pgbench?**

`pgbench` is PostgreSQL's built-in benchmarking utility for generating workloads and measuring transaction performance.

**Q7. Differentiate load testing and stress testing.**

Load testing evaluates behaviour under expected workload, while stress testing pushes the system beyond expected operating conditions.

**Q8. What is soak testing?**

Soak testing evaluates system behaviour under sustained workload over an extended period.

**Q9. What is p95 latency?**

It is the latency at or below which approximately 95% of measured observations fall.

**Q10. What is capacity planning?**

Capacity planning estimates resources required to support current and expected workloads.

**Q11. Differentiate vertical and horizontal scaling.**

Vertical scaling increases resources on an existing system, while horizontal scaling distributes workload across multiple systems.

**Q12. What is performance regression?**

A performance regression is a deterioration in performance introduced by a change.

**Q13. What is a bottleneck?**

A bottleneck is a resource or component that limits overall system performance.

**Q14. What is Little's Law?**

Little's Law states that average work in a stable system equals arrival rate multiplied by average time in the system.

---

# 🧩 40. GATE-Style Conceptual Questions

**Q1.** If 1,000 transactions complete in 10 seconds, what is throughput?

\[
TPS = \frac{1000}{10} = 100
\]

Answer: 100 transactions per second.

**Q2.** If arrival rate is 50 requests/second and average time in the system is 0.4 seconds, what is average concurrency?

\[
L = 50 \times 0.4 = 20
\]

Answer: 20 operations.

**Q3.** Does increasing concurrency always increase throughput?

Answer: No.

**Q4.** Which percentile is commonly used to understand tail latency?

Answer: p95 and p99.

**Q5.** What is the main purpose of pgbench?

Answer: PostgreSQL workload benchmarking.

**Q6.** Which test evaluates sustained workload over time?

Answer: Soak testing.

**Q7.** Does high cache-hit ratio guarantee high database performance?

Answer: No.

**Q8.** Does vertical scaling distribute writes across multiple independent PostgreSQL primaries?

Answer: No.

**Q9.** Can connection-pool exhaustion cause application latency even when SQL execution is fast?

Answer: Yes.

**Q10.** What does Little's Law describe?

Answer: The relationship between average concurrency, arrival rate and time in the system.

---

# 🧠 41. Knowledge Check

### Question 1

What does latency measure?

A. Database size  
B. Operation completion time  
C. Number of tables  
D. Number of indexes

### Question 2

What does TPS mean?

A. Tables per schema  
B. Transactions per second  
C. Total PostgreSQL storage  
D. Threads per server

### Question 3

Which tool is included with PostgreSQL for benchmarking?

A. pgbench  
B. Alembic  
C. DBeaver  
D. Redis

### Question 4

What does p95 represent?

A. 95% of observations are at or below that value  
B. 95% CPU utilisation  
C. 95 database connections  
D. 95 transactions

### Question 5

Which test checks behaviour under sustained workload?

A. Unit test  
B. Soak test  
C. Syntax test  
D. Schema test

### Question 6

What is a bottleneck?

A. A component limiting system performance  
B. A database backup  
C. A table constraint  
D. A SQL data type

### Question 7

What is vertical scaling?

A. Increasing resources on an existing system  
B. Deleting database tables  
C. Splitting SQL statements  
D. Changing column names

### Question 8

What does Little's Law describe?

A. Relationship between concurrency, arrival rate and time  
B. SQL query syntax  
C. Database normalisation  
D. Index structure

### Question 9

Does a high cache-hit ratio guarantee good performance?

A. Yes  
B. No

### Question 10

Why should benchmarks be repeated?

A. To improve measurement confidence  
B. To create duplicate databases  
C. To increase storage automatically  
D. To disable PostgreSQL

**Answer key:** 1-B, 2-B, 3-A, 4-A, 5-B, 6-A, 7-A, 8-A, 9-B, 10-A.

---

# 🏆 42. Independent Engineering Challenges

## Beginner Challenges

1. Explain latency, throughput and concurrency.
2. Calculate TPS from completed transactions and elapsed time.
3. Explain p50, p95 and p99.
4. Install and verify pgbench.
5. Create a disposable benchmarking database.
6. Initialise the standard pgbench dataset.
7. Run a benchmark with five clients.
8. Record average latency and TPS.
9. Inspect PostgreSQL activity.
10. Inspect database size.

## Intermediate Challenges

11. Benchmark at multiple concurrency levels.
12. Compare read-heavy and write-heavy workloads.
13. Create a custom pgbench script.
14. Inspect CPU and memory usage.
15. Analyse storage I/O.
16. Investigate connection-pool exhaustion.
17. Identify blocked database sessions.
18. Compare query plans.
19. Calculate approximate workload demand.
20. Create a database storage-growth forecast.

## Advanced Challenges

21. Design a mixed read/write benchmark.
22. Perform a controlled stress test.
23. Perform a soak test.
24. Compare two connection-pool configurations.
25. Investigate a throughput plateau.
26. Analyse p95 and p99 latency.
27. Build a capacity-planning model.
28. Design performance regression checks.
29. Compare primary-only and read-replica workloads.
30. Create a production performance runbook.

## Professional Challenge — DHritii Database Performance Laboratory

Build a repeatable performance laboratory for DHritii Companion OS.

### Required features

- Disposable PostgreSQL benchmark environment.
- Standard pgbench benchmark.
- Custom application-like workloads.
- Concurrency testing.
- Latency percentile reporting.
- Throughput measurement.
- CPU and memory monitoring.
- Storage I/O monitoring.
- Connection-pool analysis.
- Query bottleneck investigation.
- Capacity-planning model.
- Performance regression report.
- Documented benchmark methodology.

### Required evidence

- Benchmark scripts.
- Environment specification.
- Dataset description.
- Raw benchmark outputs.
- Comparison tables.
- Latency analysis.
- Throughput analysis.
- Resource-utilisation observations.
- Bottleneck investigation.
- Capacity forecast.
- Engineering recommendations.
- Final performance report.

---

# 📋 43. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Performance fundamentals | Explain latency, throughput and concurrency |
| Percentiles | Interpret p50, p95 and p99 |
| Workload analysis | Classify application workloads |
| Benchmarking | Design a repeatable experiment |
| pgbench | Initialise and execute benchmarks |
| Load testing | Test expected workload |
| Stress testing | Identify saturation behaviour |
| Soak testing | Evaluate sustained workload |
| CPU analysis | Identify CPU-related bottlenecks |
| Memory analysis | Understand PostgreSQL memory settings |
| Storage analysis | Investigate I/O behaviour |
| Connection analysis | Diagnose pool exhaustion |
| Lock analysis | Investigate contention |
| Query analysis | Interpret execution plans |
| Capacity planning | Estimate resource requirements |
| Storage forecasting | Estimate database growth |
| Scaling | Compare vertical and horizontal approaches |
| Regression testing | Detect performance deterioration |
| SLO design | Define measurable performance objectives |
| Documentation | Produce a benchmark report |

### L2 completion standard

You should be able to design repeatable PostgreSQL benchmarks, measure latency and throughput, identify resource bottlenecks, estimate workload capacity and recommend improvements based on measured evidence rather than assumptions.

---

# 🔗 44. Knowledge Bridge — Module 36

Congratulations, engineer! 🎉

You now understand how to measure database performance instead of simply assuming that a system is fast. 📊

You have learned benchmarking, workload characterisation, pgbench, concurrency, latency percentiles, bottleneck analysis and capacity planning. 🧠

But there is one final challenge in our L2 implementation journey.

A database that performs well in a benchmark must also be deployed, configured and maintained as a reliable application component.

Imagine DHritii is ready for production.

We need to prepare:

- Production database configuration.
- Deployment architecture.
- Secure environment settings.
- Database lifecycle management.
- Application readiness checks.
- Monitoring integration.
- Backup and recovery procedures.
- Deployment verification.
- Operational runbooks.

## 🚀 Next Module 36 — PostgreSQL Production Deployment, Configuration and Operational Readiness

We will bring together the implementation knowledge from this L2 journey and prepare a production-oriented PostgreSQL deployment.

---

# ❤️ Final Engineering Reminder

A database engineer does not optimise systems by randomly increasing RAM, adding indexes or buying a larger server. 😂

A database engineer measures the workload, identifies the bottleneck, tests a change and verifies the result. 🧠

Remember:

1. **Latency measures operation completion time.** ⏱️
2. **Throughput measures completed work per unit time.** ⚡
3. **Concurrency measures overlapping operations.** 🔄
4. **p95 and p99 reveal tail latency.** 📊
5. **Workload characterisation determines benchmark relevance.** 🎯
6. **pgbench provides controlled PostgreSQL benchmarking.** 🐘
7. **Load, stress and soak testing answer different questions.** 🧪
8. **Bottlenecks can exist in CPU, memory, storage, connections, locks or SQL.** 🔍
9. **Capacity planning must consider workload growth.** 📈
10. **Vertical and horizontal scaling solve different problems.** 🏗️
11. **Read replicas can distribute suitable read workloads but introduce consistency considerations.** 🔁
12. **Performance improvements must be measured, not guessed.** 🛡️

And remember this:

**A beginner asks, "How many users can PostgreSQL handle?" An engineer asks, "Which workload, on what hardware, with what latency objective, under which resource constraints, and how did we measure it?"** 😂❤️
