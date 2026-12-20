# 🔬 PostgreSQL L4 — Module 02
# Benchmark Engineering, Scalability and Performance Trade-offs

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L4 — Evaluate  
**Module:** 02 of 03  
**Previous Module:** Database Technology Comparison and Workload Analysis  
**Next Module:** Architecture Decisions, Technology Selection and Engineering Documentation

**Suggested file path:**

`SUBJECTS/04-database-management-systems/01-tier-a-deep-engineering/01-postgresql/04-evaluate/02-benchmark-engineering-scalability-and-performance-trade-offs.md`

---

# 🌟 1. Welcome to the Database Performance Laboratory

Imagine two database companies make these claims. 😎

**Database A:**

> Our database processes 100,000 operations per second!

**Database B:**

> Our database processes 20,000 operations per second!

Which database is better?

Most beginners will immediately choose Database A.

But wait. 🛑

What if Database A:

- Uses 64 CPU cores.
- Uses 512 GB RAM.
- Has extremely expensive storage.
- Was tested with simple read operations.
- Had no concurrent writes.
- Was tested with a dataset that fits entirely in memory.

And Database B:

- Uses 8 CPU cores.
- Uses 16 GB RAM.
- Handles complex transactions.
- Uses realistic production-like data.
- Maintains strict consistency requirements.

Would Database A still be the obvious winner?

Not necessarily.

**Performance numbers without testing conditions are incomplete evidence.** 🧠

That is why we need benchmark engineering.

## 🎯 What you will learn

By the end of this module, you should be able to:

1. Understand database performance mathematically.
2. Distinguish latency, throughput and concurrency.
3. Interpret p50, p90, p95 and p99 latency.
4. Understand database bottlenecks.
5. Design representative benchmark workloads.
6. Use PostgreSQL's `pgbench`.
7. Understand benchmark tools such as YCSB and sysbench.
8. Measure CPU, RAM, disk and network utilisation.
9. Understand vertical and horizontal scaling.
10. Investigate replication, partitioning and sharding trade-offs.
11. Compare database technologies fairly.
12. Produce a reproducible benchmark report.

---

# 🧠 2. First Principle — What Does Performance Actually Mean?

Let's understand performance using a familiar example.

Imagine a restaurant. 🍕

Customers arrive, place orders and receive food.

The restaurant has:

- Chefs.
- Kitchen equipment.
- Tables.
- Waiters.
- Storage.
- A queue of customers.

A database system has similar resource constraints:

| Restaurant | Database |
|---|---|
| Customers | Application requests |
| Kitchen | Query execution engine |
| Chefs | CPU resources and workers |
| Ingredients | Stored data |
| Kitchen equipment | Memory and storage |
| Waiting queue | Request queue |
| Food preparation time | Query execution time |
| Orders completed | Throughput |

Now imagine 100 customers arrive simultaneously.

What happens?

Some orders finish quickly.

Some wait.

Some take much longer.

The restaurant's performance cannot be described by one number.

The same is true for databases. ❤️

## 2.1 The Four Important Performance Dimensions

```text
                 DATABASE PERFORMANCE
                           |
        +------------------+------------------+
        |                  |                  |
        v                  v                  v
      LATENCY          THROUGHPUT         RESOURCE USE
        |                  |                  |
        v                  v                  v
   How long does      How much work       CPU, RAM,
   one request take?  gets completed?     disk, network
                           |
                           v
                       CONCURRENCY
                           |
                           v
                   How many operations
                   run simultaneously?
```

These dimensions interact with one another.

A database can have low latency at low concurrency but perform poorly under heavy load.

A database can have high throughput while some requests experience unacceptable latency.

A database can deliver good performance while consuming an excessive amount of hardware.

Therefore, we must measure multiple dimensions together.

---

# ⏱️ 3. Latency — How Long Does One Operation Take?

Latency is the time taken for an operation to complete from the perspective of the measurement being used.

For a database request:

```text
APPLICATION
    |
    | Submit query
    v
DATABASE
    |
    | Parse / plan / execute
    |
    v
RESULT RETURNED
    |
    v
APPLICATION RECEIVES RESULT
```

The elapsed time between submission and completion is the observed latency.

## 3.1 Simple Example

Suppose five database requests take:

| Request | Latency |
|---|---:|
| R1 | 10 ms |
| R2 | 15 ms |
| R3 | 12 ms |
| R4 | 18 ms |
| R5 | 20 ms |

Average latency:

\[
\text{Average} =
\frac{10+15+12+18+20}{5}
\]

\[
=15\text{ ms}
\]

The average latency is 15 milliseconds.

## 3.2 Why Average Latency Can Mislead You

Suppose 100 requests produce:

- 99 requests taking 10 ms.
- 1 request taking 2,000 ms.

Average latency:

\[
\frac{(99\times10)+2000}{100}
\]

\[
=29.9\text{ ms}
\]

The average is approximately 30 ms.

But one user waited two full seconds.

This is why performance engineering uses percentile measurements.

---

# 📊 4. Percentile Latency — Understanding p50, p90, p95 and p99

This is one of the most important topics in performance engineering.

Imagine 100 students take an examination.

You arrange their scores from lowest to highest.

The 50th percentile tells you the value at which approximately 50% of observations are at or below that value.

Latency percentiles work similarly.

## 4.1 p50 — Median Latency

p50 means 50% of measured requests completed at or below this latency.

It represents the middle of the latency distribution.

## 4.2 p90

90% of requests completed at or below p90.

Approximately 10% took longer.

## 4.3 p95

95% of requests completed at or below p95.

Approximately 5% took longer.

## 4.4 p99

99% of requests completed at or below p99.

Approximately 1% took longer.

### Visualisation: The latency distribution

Suppose a benchmark produces the following results:

| Metric | Latency |
|---|---:|
| p50 | 10 ms |
| p90 | 25 ms |
| p95 | 40 ms |
| p99 | 180 ms |

```text
LOW LATENCY -------------------------------- HIGH LATENCY

p50         p90       p95                         p99
 |           |         |                           |
 v           v         v                           v
10 ms       25 ms     40 ms                       180 ms
 |-----------|---------|---------------------------|
 50%         90%       95%                         99%
```

The p99 value indicates that the slowest tail of the workload is significantly slower than the median.

This may indicate:

- Lock contention.
- Storage delays.
- Resource saturation.
- Network delays.
- Large or complex queries.
- Connection queueing.
- Cache misses.

But the percentile alone does not identify the cause.

We need additional investigation.

## 4.5 Why Do Production Engineers Care About p99?

Suppose your application serves one million requests.

Even if 99% are fast, approximately 10,000 requests may exceed the p99 threshold.

For a large application, a small percentage can represent a large number of users.

This is why tail latency matters.

### Important distinction

Percentiles are calculated from a distribution of observations.

Different tools may use different histogram, sampling and quantile algorithms.

When comparing benchmark reports, use consistent measurement methods.

---

# 🚀 5. Throughput — How Much Work Can the Database Complete?

Throughput measures completed work per unit of time.

For example:

- Requests per second.
- Queries per second.
- Transactions per second.
- Operations per second.
- Records ingested per second.

## 5.1 Simple Example

Suppose a database completes 12,000 transactions in 60 seconds.

\[
\text{Throughput} =
\frac{\text{Completed Transactions}}{\text{Time}}
\]

\[
=\frac{12000}{60}
\]

\[
=200\text{ transactions/second}
\]

The throughput is 200 transactions per second.

## 5.2 Requests vs Queries vs Transactions

These terms are not interchangeable.

Imagine one HTTP request executes three SQL statements inside one transaction.

```text
ONE HTTP REQUEST
       |
       v
BEGIN TRANSACTION
       |
       +---- SQL QUERY 1
       |
       +---- SQL QUERY 2
       |
       +---- SQL QUERY 3
       |
       v
COMMIT
```

This represents:

- One application request.
- Three SQL statements.
- One transaction.

A benchmark reporting 1,000 transactions per second is not necessarily reporting 1,000 SQL statements per second.

Always inspect what the tool counts.

## 5.3 Throughput Is Not the Same as Speed

Consider:

| Database | Throughput | p99 latency |
|---|---:|---:|
| A | 20,000 ops/s | 500 ms |
| B | 15,000 ops/s | 40 ms |

Database A completes more operations per second.

Database B has much lower tail latency.

Which is better?

It depends on the application.

For a latency-sensitive user-facing operation, B may be preferable.

For a bulk-processing workload with relaxed latency objectives, A may be preferable.

We cannot select a winner without requirements.

---

# 👥 6. Concurrency — What Happens When Many Users Arrive?

Concurrency refers to overlapping operations.

Imagine a university registration system.

At 10 AM, 5,000 students attempt to register simultaneously.

```text
STUDENT 1 ----+
STUDENT 2 ----+
STUDENT 3 ----+
STUDENT 4 ----+----> DATABASE
STUDENT 5 ----+
STUDENT 6 ----+
STUDENT 7 ----+
```

The database must coordinate:

- Connections.
- Queries.
- Transactions.
- Locks.
- CPU scheduling.
- Memory.
- Storage operations.

## 6.1 Concurrency vs Parallelism

These terms are related but different.

### Concurrency

Multiple tasks make progress during overlapping periods.

### Parallelism

Multiple tasks actually execute at the same time on different execution resources.

For example:

```text
CONCURRENCY

Task A:  |----|       |----|
Task B:     |----|       |----|

Tasks overlap in time.
```

```text
PARALLELISM

CPU 1:  |---------- Task A ----------|
CPU 2:  |---------- Task B ----------|

Both execute simultaneously.
```

A database can support many concurrent sessions without executing every query in parallel.

## 6.2 Why More Connections Can Make Performance Worse

Beginners often think:

"More connections = more speed."

Not necessarily. 😭

Every connection can consume resources.

More concurrent operations may cause:

- CPU contention.
- Memory pressure.
- Lock contention.
- Context switching.
- Storage saturation.
- Increased queueing.

PostgreSQL commonly uses a separate backend process for each client session, alongside background and parallel worker processes.

Therefore, uncontrolled connection growth can be expensive.

Connection pooling helps manage connection usage.

## 6.3 Connection Pooling

A connection pool reuses a controlled number of database connections.

```text
       APPLICATION REQUESTS
       |    |    |    |    |
       v    v    v    v    v
       CONNECTION POOL
              |
        +-----+-----+
        |     |     |
        v     v     v
       DB1   DB2   DB3
        \     |     /
         \    |    /
          DATABASE
```

Instead of opening a new database connection for every operation, the application borrows and returns connections.

PgBouncer is a commonly used PostgreSQL connection pooler.

We will investigate pooling behaviour and transaction pooling constraints later.

---

# 🧮 7. Little's Law — The Relationship Between Concurrency, Throughput and Latency

This is a powerful concept from queueing theory.

Little's Law:

\[
L=\lambda W
\]

Where:

- \(L\) = average number of requests in the system.
- \(\lambda\) = average arrival or throughput rate, under stable conditions.
- \(W\) = average time spent in the system.

Let's use a simple example.

Suppose:

- Throughput = 100 requests/second.
- Average time in system = 0.2 seconds.

Then:

\[
L=100\times0.2
\]

\[
L=20
\]

Approximately 20 requests are in the system on average.

### Visualisation

```text
          100 REQUESTS/SECOND
                   |
                   v
              REQUEST QUEUE
                   |
                   v
              DATABASE
                   |
                   v
              RESPONSES

Average time = 0.2 seconds

Average requests in system = 20
```

### Why is this useful?

It helps you reason about:

- Queue length.
- Request concurrency.
- Response time.
- Throughput.

But remember:

Little's Law describes average values for a stable system.

It does not directly predict p99 latency or maximum system capacity.

---

# 🔥 8. Understanding Database Bottlenecks

A bottleneck is a resource or component that limits overall system performance.

Imagine a water pipeline.

```text
WIDE PIPE ---- WIDE PIPE ---- NARROW PIPE ---- WIDE PIPE
                                    |
                                    v
                              BOTTLENECK
```

Even if the other pipes are extremely wide, the narrow section restricts flow.

Databases experience similar limitations.

## 8.1 CPU Bottleneck

Symptoms may include:

- High CPU utilisation.
- Expensive query execution.
- Complex expressions.
- Heavy sorting.
- Hash operations.
- Too many concurrent operations.

Potential investigation:

- `EXPLAIN ANALYZE`.
- Operating-system CPU metrics.
- Query statistics.
- Execution plans.
- Parallel query behaviour.

## 8.2 Memory Bottleneck

Symptoms may include:

- Memory pressure.
- Excessive temporary files.
- Cache misses.
- Operating-system swapping.
- Poor query performance under concurrency.

Potential investigation:

- Memory utilisation.
- `work_mem`.
- Shared buffers.
- Sort and hash operations.
- Operating-system memory statistics.

Remember: PostgreSQL's `work_mem` can be consumed by multiple eligible operations across sessions.

It is not a guaranteed total memory allocation per connection.

## 8.3 Storage Bottleneck

Symptoms may include:

- High disk latency.
- Storage queueing.
- Slow writes.
- Excessive random I/O.
- Checkpoint-related pressure.

Potential investigation:

- Disk latency.
- IOPS.
- Throughput.
- Filesystem capacity.
- PostgreSQL buffer statistics.
- WAL activity.

## 8.4 Network Bottleneck

Symptoms may include:

- Slow application-to-database communication.
- High network latency.
- Packet loss.
- Limited network bandwidth.
- Large result transfers.

Potential investigation:

- Network round-trip time.
- Bandwidth.
- Packet retransmissions.
- Query result sizes.
- Application/database deployment distance.

## 8.5 Lock Contention

Symptoms may include:

- Queries waiting for locks.
- Long transaction durations.
- Deadlocks.
- Increased tail latency.

Useful PostgreSQL tools include:

```sql
SELECT
    pid,
    state,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE wait_event_type = 'Lock';
```

Investigate blockers:

```sql
SELECT
    pid,
    pg_blocking_pids(pid) AS blocking_pids,
    query
FROM pg_stat_activity
WHERE cardinality(pg_blocking_pids(pid)) > 0;
```

### Important lesson

A slow database is not always a database-engine problem.

The bottleneck may be in the application, network, operating system, storage or workload design.

---

# 🧪 9. What Is Benchmark Engineering?

Benchmark engineering is the disciplined process of measuring system performance using controlled, representative and repeatable experiments.

A benchmark should answer a specific engineering question.

Examples:

- How does query latency change as concurrency increases?
- Does an index improve this workload?
- How does data volume affect query execution?
- Does connection pooling improve throughput?
- What happens when storage becomes saturated?
- How do PostgreSQL and MongoDB behave under a defined document workload?

A benchmark should not simply produce a big number.

It should produce useful evidence.

## 9.1 The Benchmark Lifecycle

```text
             ENGINEERING QUESTION
                       |
                       v
                DEFINE OBJECTIVE
                       |
                       v
                DESIGN WORKLOAD
                       |
                       v
                PREPARE DATASET
                       |
                       v
                CONFIGURE SYSTEM
                       |
                       v
                 RUN EXPERIMENT
                       |
                       v
                COLLECT METRICS
                       |
                       v
                 ANALYSE RESULTS
                       |
                       v
                REPEAT EXPERIMENT
                       |
                       v
                 REPORT FINDINGS
```

Every stage matters.

A poorly designed workload can produce misleading results even if the measurement tool is excellent.

---

# 🧱 10. Designing a Representative Benchmark Workload

Let's say you want to benchmark a university application.

You should not run only:

```sql
SELECT 1;
```

That query tells you almost nothing about the application's real database workload.

Instead, identify important application operations.

## 10.1 Example Workload

| Operation | Category | Frequency |
|---|---|---:|
| Student lookup | Read | 25% |
| Course lookup | Read | 20% |
| Course registration | Write | 15% |
| Progress update | Write | 15% |
| Result retrieval | Read | 10% |
| Activity insertion | Write | 10% |
| Analytics summary | Read | 5% |

These percentages are illustrative.

The total workload distribution is 100%.

## 10.2 Workload Characteristics

A benchmark should define:

### Dataset size

How many records?

### Data distribution

Are records uniformly distributed, or do some students and courses receive much more traffic?

### Query complexity

Are operations simple lookups, joins, aggregations or multi-step transactions?

### Read/write ratio

How much of the workload reads and how much modifies data?

### Concurrency

How many clients operate simultaneously?

### Transaction boundaries

Which statements belong to one transaction?

### Think time

Do simulated users pause between operations?

### Data freshness

Does the workload access recent data or historical records?

### Cache behaviour

Does the working set fit in memory?

These characteristics influence results.

---

# 🎲 11. Uniform vs Skewed Workloads

Imagine 100,000 students.

A uniform workload distributes requests evenly.

```text
STUDENT 1: 10 requests
STUDENT 2: 10 requests
STUDENT 3: 10 requests
STUDENT 4: 10 requests
```

A skewed workload concentrates requests on popular records.

```text
STUDENT 1: 10,000 requests
STUDENT 2: 5,000 requests
STUDENT 3: 20 requests
STUDENT 4: 10 requests
```

Real systems frequently have skewed access patterns.

For example:

- Popular courses receive more traffic.
- Famous products receive more visits.
- Certain accounts receive more transactions.
- Recent activity is accessed more frequently than old activity.

A uniform benchmark may fail to expose hot-key bottlenecks.

We must select a distribution that represents the intended application.

---

# 🌡️ 12. Warm Cache vs Cold Cache

Caching has a major influence on benchmark results.

Imagine a database frequently accesses the same data.

After the first access, relevant data may be present in memory.

Subsequent accesses can be faster.

This is a simplified warm-cache situation.

## 12.1 Cold Cache

The relevant data is not already available in the cache layer being examined.

```text
QUERY
  |
  v
CACHE MISS
  |
  v
STORAGE ACCESS
  |
  v
RESULT
```

## 12.2 Warm Cache

The relevant data is already cached.

```text
QUERY
  |
  v
CACHE HIT
  |
  v
RESULT
```

### Important correction

A PostgreSQL shared-buffer miss does not prove that physical storage was accessed.

The operating-system page cache may still contain the data.

Therefore, "cold cache" must be defined precisely.

Possible cache layers include:

- PostgreSQL shared buffers.
- Operating-system page cache.
- Storage-controller cache.
- Application cache.
- External Redis cache.

A benchmark must state which cache conditions were controlled and which were not.

Do not casually restart a production server to create a cold-cache experiment.

---

# 🧪 13. Benchmark Tool 01 — pgbench

Now let's start with PostgreSQL's own benchmark utility.

`pgbench` is a PostgreSQL benchmarking tool.

It can:

- Initialise benchmark tables.
- Execute standard workloads.
- Execute custom scripts.
- Simulate concurrent clients.
- Measure transaction throughput.
- Measure latency.

It is useful for PostgreSQL-specific benchmark experiments.

## 13.1 Verify Installation

```bash
pgbench --version
```

You should see the installed version.

If the command is unavailable, check whether PostgreSQL's client utilities are installed and accessible through your PATH.

## 13.2 Prepare a Practice Database

Use a dedicated disposable database.

```sql
CREATE DATABASE benchmark_lab;
```

Connect:

```bash
psql -d benchmark_lab
```

Never initialise benchmark data inside a database containing important information.

## 13.3 Initialise pgbench Data

```bash
pgbench -i -s 10 benchmark_lab
```

Understand the parameters:

| Parameter | Meaning |
|---|---|
| `-i` | Initialise benchmark tables |
| `-s 10` | Use scale factor 10 |
| `benchmark_lab` | Target database |

The scale factor controls the size of the generated standard dataset.

The resulting table sizes and row counts depend on the pgbench version and initialisation options.

## 13.4 Run a Basic Benchmark

```bash
pgbench -c 10 -j 2 -T 60 benchmark_lab
```

Understand every parameter:

| Parameter | Meaning |
|---|---|
| `-c 10` | 10 concurrent clients |
| `-j 2` | 2 worker threads in the benchmark client |
| `-T 60` | Run for 60 seconds |
| Database | Target database |

Important:

`-j 2` describes pgbench's client-side worker threads, not PostgreSQL server parallel workers.

The benchmark can report:

- Number of transactions.
- Transactions per second.
- Latency statistics.
- Failed transactions.
- Other execution details.

Exact output depends on pgbench version and options.

## 13.5 Change Concurrency

Run separate experiments:

```bash
pgbench -c 1 -j 1 -T 60 benchmark_lab
```

```bash
pgbench -c 5 -j 2 -T 60 benchmark_lab
```

```bash
pgbench -c 10 -j 2 -T 60 benchmark_lab
```

```bash
pgbench -c 20 -j 4 -T 60 benchmark_lab
```

Record the results.

Do not run all experiments simultaneously on the same database if your objective is to compare their isolated performance.

## 13.6 What Are We Investigating?

We want to understand:

- Does throughput increase with concurrency?
- Does latency increase?
- When does performance stop improving?
- Does CPU become saturated?
- Do requests begin waiting for locks?
- Does storage become the bottleneck?

### Example result table

The following values are hypothetical, not measured results.

| Clients | TPS | Average latency |
|---:|---:|---:|
| 1 | 150 | 6 ms |
| 5 | 600 | 8 ms |
| 10 | 950 | 11 ms |
| 20 | 1,100 | 18 ms |
| 40 | 1,120 | 36 ms |

Notice what happens.

Throughput stops increasing significantly while latency continues rising.

This may indicate that the system is approaching a resource or coordination limit.

We need further measurements to identify the actual bottleneck.

---

# 🧪 14. Benchmark Tool 02 — sysbench

`sysbench` is a general-purpose benchmarking tool.

It can evaluate different types of workloads, including database workloads.

Common use cases include:

- CPU testing.
- Memory testing.
- File I/O testing.
- Database OLTP-style tests.

It is commonly used with MySQL and PostgreSQL through appropriate drivers and configurations.

## 14.1 Why Use sysbench?

Suppose you want to compare two database deployments under a controlled workload.

You can configure similar:

- Dataset sizes.
- Concurrency.
- Test duration.
- Operation distribution.

Then collect comparable metrics.

However, a default sysbench workload may not represent your actual application.

Customisation is often necessary.

## 14.2 Important Considerations

Before comparing systems, verify:

- Equivalent workload semantics.
- Similar transaction boundaries.
- Equivalent consistency requirements.
- Dataset size.
- Index configuration.
- Connection behaviour.
- Hardware.
- Measurement method.

A benchmark is only fair when the compared systems perform equivalent work.

---

# 🧪 15. Benchmark Tool 03 — YCSB

YCSB stands for Yahoo! Cloud Serving Benchmark.

It is widely associated with benchmarking cloud-serving and NoSQL data systems.

It provides a framework for defining workloads and measuring performance.

Common workload patterns include:

- Read-heavy.
- Write-heavy.
- Read-modify-write.
- Scan-oriented.
- Mixed read/write.

## 15.1 Why Is YCSB Important?

Suppose you want to compare:

- Cassandra.
- MongoDB.
- Redis.
- Other supported systems.

YCSB can provide a common benchmark framework through suitable database bindings.

This is useful for comparative experiments.

However, common benchmark interfaces do not make all databases semantically identical.

You must still check:

- What each operation means.
- What consistency guarantees apply.
- What durability settings are enabled.
- Whether indexes and data models are equivalent.
- Whether the connector is introducing overhead.

## 15.2 A Typical Benchmark Workflow

```text
              YCSB
                |
                v
         LOAD PHASE
                |
                v
        DATABASE DATASET
                |
                v
        WORKLOAD PHASE
                |
                v
       LATENCY + THROUGHPUT
                |
                v
          RESULT REPORT
```

The load phase creates initial data.

The workload phase executes configured operations.

---

# 🧪 16. Other Benchmark and Monitoring Tools

| Tool | Primary purpose |
|---|---|
| pgbench | PostgreSQL benchmark workloads |
| sysbench | General system and database benchmarking |
| YCSB | Cloud-serving and NoSQL workload benchmarks |
| Apache JMeter | Application-level performance testing |
| k6 | HTTP and application workload testing |
| Python | Custom benchmark automation |
| EXPLAIN ANALYZE | PostgreSQL query execution analysis |
| Prometheus | Metrics collection and monitoring |
| Grafana | Metrics visualisation |
| `iostat` | Storage I/O statistics |
| `vmstat` | System resource statistics |
| `sar` | Historical system activity statistics |

A database benchmark and an application benchmark answer different questions.

### Database benchmark

How does the database perform under a particular workload?

### Application benchmark

How does the complete application behave under simulated user traffic?

Both can be important.

---

# 🖥️ 17. Resource Monitoring — CPU, Memory, Disk and Network

A benchmark without resource monitoring is incomplete.

Suppose throughput decreases.

You need to investigate why.

## 17.1 CPU Monitoring

On Linux:

```bash
top
```

Or:

```bash
htop
```

For PostgreSQL-specific process investigation:

```bash
ps -ef | grep postgres
```

Questions:

- Is CPU utilisation high?
- Are PostgreSQL backend processes consuming CPU?
- Is the operating system under heavy load?
- Are there competing processes?

## 17.2 Memory Monitoring

```bash
free -h
```

Useful for examining:

- Total memory.
- Used memory.
- Available memory.
- Swap usage.

PostgreSQL configuration parameters to understand include:

- `shared_buffers`.
- `work_mem`.
- `maintenance_work_mem`.
- `effective_cache_size`.

Remember:

`effective_cache_size` is a planner estimate of available cache, not a memory allocation.

## 17.3 Disk Monitoring

```bash
iostat -xz 1
```

This can help investigate:

- Device utilisation.
- Read/write throughput.
- Average request size.
- I/O latency indicators.
- Queueing.

The exact columns depend on the operating system and tool version.

## 17.4 Network Monitoring

Useful Linux tools include:

```bash
ss -s
```

```bash
ip -s link
```

For detailed investigation, you may also use:

- `sar -n DEV`.
- `iftop`.
- `nload`.
- Packet capture tools in an authorised lab.

Network measurements should distinguish application-to-database traffic from other machine traffic.

---

# 🔍 18. PostgreSQL Query-Level Performance Analysis

Now connect benchmark measurements with the PostgreSQL query engine.

A benchmark tells you how the system behaved.

Query analysis helps explain why.

## 18.1 EXPLAIN

```sql
EXPLAIN
SELECT *
FROM pgbench_accounts
WHERE aid = 100;
```

This displays the planned execution strategy.

It does not execute the query.

## 18.2 EXPLAIN ANALYZE

```sql
EXPLAIN ANALYZE
SELECT *
FROM pgbench_accounts
WHERE aid = 100;
```

This executes the query and reports actual execution information.

Be careful when using `EXPLAIN ANALYZE` with INSERT, UPDATE or DELETE because the statement really executes.

## 18.3 Buffers

```sql
EXPLAIN (
    ANALYZE,
    BUFFERS
)
SELECT *
FROM pgbench_accounts
WHERE aid = 100;
```

Useful buffer metrics include:

- Shared hit.
- Shared read.
- Shared dirtied.
- Shared written.
- Temporary block activity.

Interpret them carefully.

A shared-buffer read is not proof of a physical disk read because the operating system may serve the request from its page cache.

## 18.4 Query Statistics

PostgreSQL's `pg_stat_statements` extension can help identify frequently executed and expensive queries.

A simplified example:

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

Availability and column details depend on PostgreSQL version.

The extension normally requires:

- Configuration through `shared_preload_libraries`.
- A server restart after changing that setting.
- `CREATE EXTENSION pg_stat_statements` in the database where it is queried.

Do not assume it is installed or enabled by default.

---

# 📈 19. Understanding Scalability

Scalability describes how a system handles growth in workload or resource requirements.

Imagine your application grows from:

- 100 users.
- To 10,000 users.
- To 1 million users.
- To 100 million users.

Can the architecture handle that growth?

Scalability is not just about adding hardware.

It includes:

- Database design.
- Query patterns.
- Network.
- Application architecture.
- Data distribution.
- Operational complexity.
- Cost.

There are two major scaling approaches.

---

# 🏗️ 20. Vertical Scaling — Scale Up

Vertical scaling means increasing resources available to one machine.

For example:

```text
BEFORE

+----------------------+
| Database Server      |
|                      |
| 4 CPU Cores          |
| 8 GB RAM             |
| 100 GB Storage       |
+----------------------+

           |
           v

AFTER

+----------------------+
| Database Server      |
|                      |
| 16 CPU Cores         |
| 64 GB RAM            |
| 1 TB Storage         |
+----------------------+
```

## 20.1 Advantages

- Relatively straightforward architecture.
- No automatic need for distributed transactions.
- Less application-level data distribution complexity.
- Can improve performance significantly when the bottleneck is a resource that can be expanded.

## 20.2 Limitations

- Hardware has practical limits.
- More powerful machines can become expensive.
- A single machine remains an important failure domain.
- Some bottlenecks cannot be solved by adding CPU or RAM.
- Scaling may require downtime or migration depending on the environment.

## 20.3 PostgreSQL Example

Suppose your database is CPU-bound.

Increasing CPU capacity may help if the workload can use additional CPU resources.

But if the bottleneck is lock contention, a larger server may not solve the underlying problem.

Always identify the bottleneck first.

---

# 🌐 21. Horizontal Scaling — Scale Out

Horizontal scaling means increasing the number of machines or nodes.

```text
              APPLICATION
                    |
                    v
               DISTRIBUTION
                    |
          +---------+---------+
          |         |         |
          v         v         v
        NODE A    NODE B    NODE C
```

This approach can increase capacity and resilience.

But distributed systems introduce additional engineering challenges.

Examples:

- Network communication.
- Replication.
- Consistency.
- Data placement.
- Coordination.
- Failure detection.
- Rebalancing.
- Distributed transactions.

## 21.1 Horizontal Scaling Is Not Automatically Better

Suppose one server can handle the workload comfortably.

Introducing five database nodes may add:

- More network traffic.
- More operational work.
- Replication complexity.
- Monitoring requirements.
- Data consistency concerns.
- Infrastructure costs.

Do not distribute a system merely because distributed databases sound impressive. 😭

---

# 🔁 22. Read Replicas — Scaling Read Workloads

PostgreSQL supports physical streaming replication.

A primary server sends WAL information to standby servers.

```text
              APPLICATION
                    |
          +---------+---------+
          |                   |
          v                   v
       WRITES               READS
          |                   |
          v                   v
       PRIMARY            REPLICA
          |                   ^
          |                   |
          +---- WAL ----------+
```

A common architecture routes writes to the primary and selected reads to replicas.

## 22.1 Benefits

- Read capacity can increase.
- Standby servers can support recovery objectives.
- Some analytical or reporting reads can be separated from primary workloads.

## 22.2 Trade-offs

- Replicas can lag.
- Read-after-write consistency can be affected.
- Replication introduces network and operational requirements.
- Read workloads can interfere with recovery replay through conflicts.
- Failover requires careful orchestration.

### Important

A read replica does not automatically increase write capacity on the primary.

It primarily helps with selected read workloads.

---

# 🧩 23. Partitioning — Dividing Large Tables

Partitioning divides a logical table into smaller physical partitions.

Example:

A learning platform stores attendance records.

Instead of one enormous table, records can be partitioned by month.

```text
             ATTENDANCE
                  |
       +----------+----------+
       |          |          |
       v          v          v
    JANUARY    FEBRUARY    MARCH
    PARTITION  PARTITION   PARTITION
```

PostgreSQL supports:

- Range partitioning.
- List partitioning.
- Hash partitioning.

## 23.1 Why Partition?

Potential benefits:

- Partition pruning.
- Easier retention management.
- Partition-level maintenance.
- Better organisation of large datasets.
- Potential performance improvements for suitable access patterns.

## 23.2 Limitations

- Partition design introduces complexity.
- Queries may still need to scan many partitions.
- Planning overhead can increase.
- Unique constraints have partition-key restrictions.
- Partitioning does not automatically distribute data across machines.

Partitioning is not the same as sharding.

---

# 🌍 24. Sharding — Distributing Data Across Machines

Sharding divides data into separate subsets stored on different nodes.

Imagine a student platform with 100 million users.

A conceptual design might distribute student records by user ID.

```text
               APPLICATION
                     |
                     v
                SHARD ROUTER
                     |
          +----------+----------+
          |          |          |
          v          v          v
       SHARD 1    SHARD 2    SHARD 3
       IDs 1-33M  33-66M     66-100M
```

The ranges above are illustrative.

Real sharding strategies can use:

- Range partitioning.
- Hash partitioning.
- Directory-based routing.
- Geographic distribution.

## 24.1 Why Sharding?

Potential benefits:

- Distributing storage.
- Distributing query load.
- Increasing capacity.
- Scaling write workloads across nodes.

## 24.2 Sharding Challenges

- Cross-shard joins.
- Distributed transactions.
- Data movement.
- Rebalancing.
- Hot shards.
- Uneven distribution.
- Global uniqueness.
- Operational complexity.

### Example: Hot Shard

Suppose one shard receives 80% of all requests.

```text
SHARD 1: 10% TRAFFIC
SHARD 2: 10% TRAFFIC
SHARD 3: 80% TRAFFIC
```

Although the system has three shards, one is overloaded.

This is called workload skew.

Adding more shards does not automatically fix a bad distribution strategy.

---

# 🧠 25. Replication vs Partitioning vs Sharding

These concepts are commonly confused.

| Concept | Main purpose | Basic idea |
|---|---|---|
| Replication | Redundancy and selected read scaling | Copy data to other nodes |
| Partitioning | Organise a table into smaller parts | Split a logical table |
| Sharding | Distribute data across nodes | Assign different subsets to different machines |

### Visual comparison

```text
REPLICATION

PRIMARY
   |
   +----> REPLICA A
   |
   +----> REPLICA B


PARTITIONING

TABLE
  |
  +----> PARTITION 1
  |
  +----> PARTITION 2


SHARDING

DATASET
  |
  +----> MACHINE A
  |
  +----> MACHINE B
  |
  +----> MACHINE C
```

These strategies solve different problems.

They can also be combined in a larger architecture.

---

# ⚖️ 26. Performance Trade-offs — Every Optimisation Has a Cost

One of the most important lessons in engineering is that optimisation rarely comes without trade-offs.

Let's examine common decisions.

## 26.1 More Indexes

**Potential benefit:** Faster selected reads.

**Potential cost:**

- More storage.
- Additional write overhead.
- More maintenance.
- Increased backup size.

## 26.2 Denormalisation

**Potential benefit:**

- Fewer joins.
- Faster retrieval for selected queries.
- Simpler read paths.

**Potential cost:**

- Data duplication.
- More complex updates.
- Risk of inconsistent copies.

## 26.3 Caching

**Potential benefit:**

- Lower repeated-read latency.
- Reduced load on the primary database.

**Potential cost:**

- Stale data.
- Invalidation complexity.
- Additional infrastructure.
- Cache-miss behaviour.

## 26.4 Replication

**Potential benefit:**

- Redundancy.
- Read scaling.
- Recovery support.

**Potential cost:**

- Replication lag.
- Additional storage.
- Network traffic.
- Failover complexity.

## 26.5 Partitioning

**Potential benefit:**

- Better pruning for suitable queries.
- Improved data lifecycle management.

**Potential cost:**

- More schema and maintenance complexity.
- Planning overhead.
- Constraint restrictions.

## 26.6 Sharding

**Potential benefit:**

- Distributed capacity.
- Distributed storage and workload.

**Potential cost:**

- Cross-shard coordination.
- Routing complexity.
- Rebalancing.
- Harder consistency management.

### Engineering principle

An optimisation is valuable only when its benefits exceed its costs for the actual workload.

---

# 🧪 27. Hands-On Laboratory — Build a PostgreSQL Benchmark Environment

Now we will build a small experimental environment.

The goal is to understand the benchmark process, not to achieve record-breaking performance.

## 27.1 Environment

You can use:

- PostgreSQL.
- `pgbench`.
- Python.
- Linux monitoring tools.
- A disposable practice database.

Your existing Arch Linux environment is suitable for this kind of local laboratory.

Do not use a production database or a database containing important information.

## 27.2 Create the Benchmark Database

```sql
CREATE DATABASE benchmark_lab;
```

Connect:

```bash
psql -d benchmark_lab
```

Initialise pgbench:

```bash
pgbench -i -s 10 benchmark_lab
```

## 27.3 Record Initial Environment

Collect:

```bash
pgbench --version
```

```bash
psql --version
```

```bash
lscpu
```

```bash
free -h
```

```bash
lsblk
```

Record:

- PostgreSQL version.
- pgbench version.
- CPU model.
- CPU core count.
- RAM.
- Storage type.
- Operating system.
- PostgreSQL configuration.
- Dataset scale.

Without this information, benchmark results are difficult to reproduce.

## 27.4 Run Baseline Benchmark

```bash
pgbench -c 1 -j 1 -T 60 benchmark_lab
```

Record:

- TPS.
- Average latency.
- Failed transactions.
- CPU usage.
- Memory usage.

## 27.5 Increase Concurrency

Run:

```bash
pgbench -c 5 -j 2 -T 60 benchmark_lab
```

Then:

```bash
pgbench -c 10 -j 2 -T 60 benchmark_lab
```

Then:

```bash
pgbench -c 20 -j 4 -T 60 benchmark_lab
```

Run each test separately.

## 27.6 Compare Results

Create a results table:

| Clients | TPS | Average latency | CPU | Memory |
|---:|---:|---:|---:|---:|
| 1 | Record | Record | Record | Record |
| 5 | Record | Record | Record | Record |
| 10 | Record | Record | Record | Record |
| 20 | Record | Record | Record | Record |

Do not fill this table with guessed measurements.

## 27.7 Analyse

Ask:

1. Did throughput increase?
2. Did average latency increase?
3. Did CPU utilisation increase?
4. Did storage utilisation increase?
5. Did throughput stop scaling?
6. Were any errors observed?
7. Did the system show signs of contention?

Your explanation is more important than the biggest TPS number.

---

# 🧪 28. Practical Laboratory — Custom PostgreSQL Workload

The default pgbench workload is useful, but it does not represent every application.

Let's create a simplified learning-platform workload.

## 28.1 Create a Table

```sql
CREATE TABLE benchmark_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks INTEGER NOT NULL CHECK (
        marks BETWEEN 0 AND 100
    )
);
```

## 28.2 Insert Test Data

```sql
INSERT INTO benchmark_students (
    student_name,
    department,
    marks
)
SELECT
    'Student ' || n,
    CASE
        WHEN n % 3 = 0 THEN 'CSE'
        WHEN n % 3 = 1 THEN 'ECE'
        ELSE 'ME'
    END,
    (n % 101)
FROM generate_series(1, 100000) AS n;
```

This creates 100,000 test records.

## 28.3 Test a Point Lookup

```sql
SELECT *
FROM benchmark_students
WHERE student_id = 50000;
```

## 28.4 Test Filtering

```sql
SELECT *
FROM benchmark_students
WHERE department = 'CSE';
```

## 28.5 Test Aggregation

```sql
SELECT
    department,
    AVG(marks)
FROM benchmark_students
GROUP BY department;
```

## 28.6 Investigate Execution Plans

```sql
EXPLAIN ANALYZE
SELECT *
FROM benchmark_students
WHERE department = 'CSE';
```

Create an index:

```sql
CREATE INDEX idx_benchmark_students_department
ON benchmark_students(department);
```

Run the query again.

Compare:

- Estimated rows.
- Actual rows.
- Execution time.
- Plan choice.
- Buffer activity.

Important: On a small table, PostgreSQL may correctly choose a sequential scan even after creating an index.

Do not assume that an index must always be used.

## 28.7 Benchmark Caveat

One execution is not a reliable benchmark.

For meaningful measurements:

- Repeat the experiment.
- Control the dataset.
- Use consistent cache conditions.
- Avoid unrelated workloads.
- Collect resource metrics.
- Compare the distribution of results.

---

# 🐍 29. Programming Laboratory — Build a Benchmark Result Calculator

We will use Python to analyse benchmark measurements.

Create:

`benchmark_analyser.py`

```python
def calculate_workload(
    total_operations,
    read_operations,
    write_operations,
    duration_seconds
):
    if duration_seconds <= 0:
        raise ValueError(
            "Duration must be greater than zero."
        )

    if min(
        total_operations,
        read_operations,
        write_operations
    ) < 0:
        raise ValueError(
            "Operation counts cannot be negative."
        )

    if read_operations + write_operations != total_operations:
        raise ValueError(
            "Read and write counts must equal total operations."
        )

    read_percentage = (
        read_operations / total_operations * 100
        if total_operations else 0
    )

    write_percentage = (
        write_operations / total_operations * 100
        if total_operations else 0
    )

    read_rate = read_operations / duration_seconds
    write_rate = write_operations / duration_seconds
    total_rate = total_operations / duration_seconds

    return {
        "read_percentage": read_percentage,
        "write_percentage": write_percentage,
        "read_ops_per_second": read_rate,
        "write_ops_per_second": write_rate,
        "total_ops_per_second": total_rate
    }


result = calculate_workload(
    total_operations=50000,
    read_operations=35000,
    write_operations=15000,
    duration_seconds=3600
)

for key, value in result.items():
    print(f"{key}: {value:.2f}")
```

Expected calculations:

```text
read_percentage: 70.00
write_percentage: 30.00
read_ops_per_second: 9.72
write_ops_per_second: 4.17
total_ops_per_second: 13.89
```

This calculator measures workload composition.

It is not a database benchmark by itself.

The operations and duration must come from actual measurements or explicitly defined test data.

---

# 📊 30. Benchmark Result Interpretation

Suppose you compare two database configurations.

The following dataset is hypothetical and exists only to demonstrate interpretation.

| Metric | Configuration A | Configuration B |
|---|---:|---:|
| Throughput | 8,000 TPS | 7,200 TPS |
| p50 latency | 8 ms | 6 ms |
| p95 latency | 35 ms | 18 ms |
| p99 latency | 180 ms | 55 ms |
| CPU utilisation | 95% | 75% |
| Memory usage | 12 GB | 10 GB |

Which configuration is better?

It depends on the service objectives.

### Configuration A

- Higher throughput.
- Higher CPU usage.
- Worse tail latency.

### Configuration B

- Lower throughput.
- Lower median and tail latency.
- Lower CPU usage.

If the application needs maximum transaction throughput and tolerates the observed latency, A may be attractive.

If the application has strict latency objectives, B may be preferable.

But before deciding, investigate:

- Whether both completed equivalent work.
- Whether both used equivalent durability settings.
- Whether errors were included.
- Whether hardware was identical.
- Whether tests were repeated.
- Whether results are statistically stable.

---

# 🧠 31. Statistical Thinking — How Much Should You Trust a Benchmark?

Benchmark results are measurements.

Measurements contain noise.

Sources include:

- Operating-system scheduling.
- Background processes.
- Network variation.
- Cache state.
- Storage variation.
- Thermal throttling.
- Concurrent workloads.
- Dataset differences.

## 31.1 Repeat Experiments

Do not trust a single run.

A simple experimental plan:

```text
CONFIGURATION A
    |
    +---- Run 1
    |
    +---- Run 2
    |
    +---- Run 3
    |
    +---- Run 4
    |
    +---- Run 5
    |
    v
COMPARE DISTRIBUTION
```

Repeatability helps reveal instability.

## 31.2 Mean vs Median

Mean:

\[
\bar{x}=\frac{\sum x_i}{n}
\]

Median:

The middle value after sorting observations.

The mean is sensitive to extreme values.

The median is more robust to outliers.

Both can be useful, depending on the question.

## 31.3 Standard Deviation

Standard deviation describes the spread of observations around their mean.

A high standard deviation indicates greater variability.

A benchmark with high variability may be difficult to compare reliably.

## 31.4 Confidence Intervals

A confidence interval expresses uncertainty around an estimated quantity under a statistical model.

For example, a 95% confidence interval is produced by a procedure that, under its assumptions, captures the true parameter in approximately 95% of repeated samples.

Do not confuse this with saying there is a 95% probability that a fixed parameter lies inside one already-calculated frequentist interval.

For serious benchmark comparisons, statistical methods should match the measurement design and distribution.

## 31.5 Correlation vs Causation

Suppose CPU usage increases while latency increases.

That does not automatically prove CPU caused the latency increase.

Both may be influenced by another factor, such as higher concurrency.

Investigate with controlled experiments.

---

# 🚨 32. Common Benchmarking Mistakes

| Mistake | Why it is misleading |
|---|---|
| Measuring only one query | Does not represent a workload |
| Using only average latency | Hides tail latency |
| Ignoring failed operations | Makes results look better than reality |
| Comparing different hardware | Creates unfair comparisons |
| Using tiny datasets | May hide scaling problems |
| Testing only warm cache | Can misrepresent other cache conditions |
| Ignoring concurrency | Misses contention and saturation |
| Changing multiple settings simultaneously | Makes cause identification difficult |
| Comparing different consistency guarantees | Compares different work |
| Publishing only the best run | Hides variability |
| Ignoring resource utilisation | Hides infrastructure cost |
| Using a benchmark unrelated to production | Produces weak evidence |

### Professional rule

A benchmark should be reproducible by another engineer.

Document enough information for someone else to recreate the experiment.

---

# 🏭 33. Industry Case Study — A Learning Platform Performance Incident

Imagine DHritii has grown significantly.

Users report that:

- Course pages load quickly sometimes.
- Some requests take several seconds.
- Examination results occasionally load slowly.
- CPU usage is frequently high.
- Database connections increase during peak periods.

What should we do?

Not immediately increase server size. 😭

## Step 1 — Define the Problem

Collect:

- Request latency.
- Database query latency.
- Throughput.
- Error rate.
- Connection count.
- CPU utilisation.
- Memory utilisation.
- Storage metrics.

## Step 2 — Identify the Workload

Determine:

- Read/write distribution.
- Most frequently executed queries.
- Peak concurrency.
- Data volume.
- Popular courses.
- Hot records.

## Step 3 — Investigate Database Behaviour

Use:

- `pg_stat_activity`.
- `pg_stat_statements`.
- `EXPLAIN ANALYZE`.
- `pg_locks`.
- PostgreSQL logs.

## Step 4 — Form Hypotheses

Potential causes:

1. Missing or unsuitable indexes.
2. Excessive query count.
3. N+1 application queries.
4. Connection exhaustion.
5. Lock contention.
6. Storage bottlenecks.
7. Inefficient pagination.
8. Poorly controlled caching.

## Step 5 — Run Controlled Experiments

Change one relevant factor at a time where possible.

Measure before and after.

## Step 6 — Document Findings

Produce:

- Root-cause hypothesis.
- Evidence.
- Benchmark configuration.
- Results.
- Risks.
- Recommended changes.

This is how performance engineering becomes a repeatable discipline.

---

# 🧩 34. Advanced Concept — Coordinated Omission

This is a more advanced benchmarking issue.

Suppose a benchmark tool sends a new request only after the previous request completes.

When the system slows down, the benchmark itself sends fewer requests.

This can hide the latency that would have been observed if requests had continued arriving at their intended rate.

This measurement problem is known as coordinated omission.

### Visualisation

```text
EXPECTED REQUEST ARRIVALS

R1   R2   R3   R4   R5   R6   R7
|----|----|----|----|----|----|


SYSTEM BECOMES SLOW

R1
 |
 |-------------------- LONG DELAY
                       |
                       R2
```

The benchmark's request-generation behaviour can hide the time during which the system was overloaded.

For workloads with a target arrival rate, use a benchmark design that accounts for scheduled request arrivals and queueing delays.

Tools differ in how they measure latency and account for this issue.

Always inspect the methodology.

---

# 🧮 35. Advanced Concept — Saturation and the Performance Knee

A system often shows a pattern as concurrency increases.

Initially:

- Throughput rises.
- Latency remains acceptable.

Eventually:

- Throughput growth slows.
- Latency begins increasing rapidly.
- Resource contention becomes more significant.

This transition is sometimes called the performance knee.

### Conceptual graph

```text
THROUGHPUT
    ^
    |
    |                       _________
    |                   ___/
    |               ___/
    |           ___/
    |       ___/
    |_______/________________________> CONCURRENCY

               SATURATION REGION
```

Latency often behaves differently:

```text
LATENCY
    ^
    |
    |                         /
    |                        /
    |                      _/
    |                  ___/
    |____________ ____/______________> CONCURRENCY

                     KNEE
```

These diagrams are conceptual, not measured curves.

The location of the knee depends on workload, hardware, configuration and measurement conditions.

A good benchmark identifies where the system stops scaling efficiently.

---

# 🧰 36. Engineering Project — DHritii Benchmark Laboratory

Now let's turn this module into a real project.

## Project name

**DHritii Database Performance Evaluation Laboratory**

## Objective

Create a reproducible environment for evaluating PostgreSQL workloads.

## Suggested project structure

```text
dhritii-benchmark-lab/
|
+-- README.md
|
+-- configs/
|   +-- database.yaml
|   +-- workload.yaml
|
+-- datasets/
|   +-- generation-notes.md
|
+-- scripts/
|   +-- run_pgbench.sh
|   +-- collect_metrics.sh
|   +-- analyse_results.py
|
+-- workloads/
|   +-- read-heavy.sql
|   +-- write-heavy.sql
|   +-- mixed-workload.sql
|
+-- results/
|   +-- baseline/
|   +-- concurrency/
|   +-- index-comparison/
|
+-- reports/
|   +-- benchmark-report.md
|
+-- docs/
    +-- methodology.md
    +-- environment.md
    +-- limitations.md
```

## Required Features

### 1. Environment Documentation

Record:

- OS.
- PostgreSQL version.
- CPU.
- RAM.
- Storage.
- Configuration.

### 2. Workload Definition

Define:

- Read/write ratio.
- Dataset size.
- Query patterns.
- Concurrency.
- Transaction boundaries.

### 3. Benchmark Execution

Run repeatable benchmark experiments.

### 4. Metric Collection

Collect:

- Throughput.
- Average latency.
- p50.
- p95.
- p99.
- Error rate.
- CPU.
- Memory.
- Disk I/O.

### 5. Result Analysis

Compare experiments and identify bottlenecks.

### 6. Engineering Report

Explain:

- What was tested.
- Why it was tested.
- How it was tested.
- What was observed.
- What limitations exist.
- What decisions the evidence supports.

---

# 🎓 37. AKTU and GATE Examination Preparation

## Short-Answer Questions

1. Define database latency.
2. Define throughput.
3. What is concurrency?
4. What is benchmark engineering?
5. What is p95 latency?
6. Differentiate vertical and horizontal scaling.
7. What is replication?
8. Define database partitioning.
9. What is sharding?
10. What is a performance bottleneck?

## Long-Answer Questions

1. Explain database performance metrics with suitable examples.
2. Explain latency and throughput and differentiate between them.
3. Discuss p50, p90, p95 and p99 latency.
4. Explain the steps involved in designing a database benchmark.
5. Explain vertical and horizontal scaling.
6. Differentiate replication, partitioning and sharding.
7. Discuss database performance bottlenecks.
8. Explain the importance of resource monitoring during benchmarking.
9. Discuss the limitations of benchmark comparisons.
10. Explain the relationship between concurrency, throughput and response time using Little's Law.

## GATE-Style Questions

### Question 1

A system completes 12,000 transactions in 60 seconds.

Its throughput is:

A. 20 TPS  
B. 100 TPS  
C. 200 TPS  
D. 720 TPS

**Answer:** C.

### Question 2

If p95 latency is 100 ms, approximately what proportion of measured requests completed at or below 100 ms?

A. 5%  
B. 50%  
C. 95%  
D. 100%

**Answer:** C.

### Question 3

Which of the following is vertical scaling?

A. Adding more database nodes.  
B. Increasing CPU and RAM of an existing server.  
C. Splitting data among multiple shards.  
D. Creating additional read replicas.

**Answer:** B.

### Question 4

A PostgreSQL read replica primarily helps with:

A. Automatically increasing primary write capacity.  
B. Selected read scaling and redundancy.  
C. Eliminating all replication lag.  
D. Removing the need for backups.

**Answer:** B.

### Question 5

Little's Law is expressed as:

A. L = λW  
B. L = λ/W  
C. L = W/λ  
D. L = λ + W

**Answer:** A.

### Question 6

Which metric is particularly useful for understanding slow tail requests?

A. p99 latency.  
B. Database name.  
C. Table count.  
D. Number of SQL keywords.

**Answer:** A.

---

# 🧠 38. Deep Understanding Quiz

Answer these without looking at the previous sections.

1. Why can a database have high throughput but poor p99 latency?
2. Why does increasing concurrency eventually stop improving throughput?
3. Why is a single benchmark run insufficient?
4. What is the difference between application requests and database transactions?
5. Why is a warm-cache benchmark potentially misleading?
6. What is a database bottleneck?
7. Why can adding more indexes reduce write performance?
8. How does a read replica differ from a shard?
9. Why can horizontal scaling introduce consistency challenges?
10. What is coordinated omission?
11. What does the performance knee represent?
12. Why should benchmark results include hardware and configuration details?

---

# 🏆 39. Module 02 Mastery Checklist

## Performance Fundamentals

- [ ] I understand latency.
- [ ] I understand throughput.
- [ ] I understand concurrency.
- [ ] I understand parallelism.
- [ ] I can interpret p50, p90, p95 and p99.
- [ ] I understand Little's Law.
- [ ] I can explain system saturation.

## Benchmark Engineering

- [ ] I can define a benchmark objective.
- [ ] I can design a representative workload.
- [ ] I understand uniform and skewed workloads.
- [ ] I understand warm and cold cache conditions.
- [ ] I can use pgbench.
- [ ] I understand sysbench and YCSB.
- [ ] I can collect reproducible results.
- [ ] I can identify benchmarking mistakes.

## Performance Investigation

- [ ] I can identify CPU bottlenecks.
- [ ] I can investigate memory pressure.
- [ ] I can investigate storage pressure.
- [ ] I can investigate network bottlenecks.
- [ ] I can identify lock contention.
- [ ] I can use EXPLAIN ANALYZE.
- [ ] I understand PostgreSQL query statistics.

## Scalability

- [ ] I understand vertical scaling.
- [ ] I understand horizontal scaling.
- [ ] I understand read replicas.
- [ ] I understand partitioning.
- [ ] I understand sharding.
- [ ] I can distinguish replication from partitioning and sharding.
- [ ] I understand scaling trade-offs.

## Practical Engineering

- [ ] I created a benchmark environment.
- [ ] I ran a baseline benchmark.
- [ ] I tested multiple concurrency levels.
- [ ] I recorded resource utilisation.
- [ ] I compared results.
- [ ] I documented limitations.
- [ ] I created a benchmark report.

---

# 📊 40. Assessment Rubric

| Competency | Beginner | Intermediate | Advanced |
|---|---|---|---|
| Metrics | Knows definitions | Calculates metrics | Interprets distributions |
| Benchmark design | Runs basic tests | Creates controlled tests | Builds reproducible workloads |
| Investigation | Notices slow queries | Identifies bottlenecks | Proves root causes |
| Scalability | Understands scaling types | Compares approaches | Evaluates trade-offs |
| Statistics | Understands averages | Uses percentiles | Interprets variability |
| Documentation | Records output | Creates reports | Produces reproducible evidence |

The objective is not to memorise tool commands.

The objective is to understand what the measurements mean and what conclusions they justify.

---

# 🔗 41. Knowledge Bridge — The Final L4 Module

We now have two important capabilities.

**Module 01:** We learned how to classify database technologies and workloads.

**Module 02:** We learned how to measure performance, analyse scalability and investigate trade-offs.

Now comes the final question:

Suppose you have evaluated PostgreSQL, MongoDB, Redis, Qdrant and ClickHouse.

You have workload specifications, performance measurements and technical comparisons.

How do you turn all that information into a professional architecture decision?

That is the job of the next module.

## 🚀 Next Module

**L4 — Module 03: Architecture Decisions, Technology Selection and Engineering Documentation**

Suggested filename:

`03-architecture-decisions-technology-selection-and-engineering-documentation.md`

We will learn:

- Requirements engineering.
- Technology selection.
- Weighted decision matrices.
- Risk evaluation.
- Polyglot persistence.
- Monolithic versus distributed database architectures.
- Architecture Decision Records.
- Professional technical reports.
- DHritii Companion OS database architecture evaluation.

By the end, you will be able to defend a database architecture decision using evidence rather than personal preference.

---

# ❤️ Final Engineering Reminder

A professional database engineer does not say:

"My favourite database is PostgreSQL, so let's use it everywhere."

A professional database engineer says:

"Let's understand the workload, define measurable requirements, identify candidate technologies, run representative experiments and choose the architecture that satisfies our constraints."

That is the difference between knowing database commands and practising database engineering. 🧠🐘

**And remember:** a benchmark result without methodology is just a number wearing a lab coat. 😭🔬
