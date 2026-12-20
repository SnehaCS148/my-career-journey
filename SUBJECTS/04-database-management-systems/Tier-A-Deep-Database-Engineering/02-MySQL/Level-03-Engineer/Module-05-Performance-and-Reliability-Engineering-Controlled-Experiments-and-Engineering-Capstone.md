# MySQL L3 — Module 05 🚀
# Performance and Reliability Engineering, Controlled Experiments and Engineering Capstone

> 🏛️ Tier: A — Deep Database Engineering  
>
> 🎯 Mastery Level: L3 — Engineer  
>
> 📚 Module: 05 of 05  
>
> 🗄️ Database: MySQL with InnoDB  
>
> 🧠 Mission: Learn to measure database performance, identify bottlenecks, design controlled experiments, evaluate reliability and engineer evidence-based improvements.

---

# 1. Welcome to the Performance Engineering Laboratory 🔬

Imagine two database engineers.

👨‍💻 Engineer A says:

"My query is faster now. I added three indexes."

👨‍🔬 Engineer B says:

"I measured the baseline, identified the bottleneck, changed one variable, repeated the workload, compared latency percentiles and resource utilisation, and verified that write performance did not regress."

Which engineer would you trust with a production database?

Obviously Engineer B. 😎

Because **performance engineering is not about making random changes; it is about measuring system behaviour and improving it systematically.**

## 1.1 What is database performance engineering?

Database performance engineering is the discipline of understanding, measuring, analysing and improving database behaviour under a defined workload.

It involves:

- Query optimisation.
- Index engineering.
- Transaction efficiency.
- Concurrency management.
- Memory utilisation.
- CPU utilisation.
- Storage I/O.
- Connection management.
- Workload modelling.
- Benchmarking.
- Capacity planning.
- Reliability measurement.

## 1.2 The performance engineering cycle

```text
              DEFINE WORKLOAD
                    |
                    v
              MEASURE BASELINE
                    |
                    v
             IDENTIFY BOTTLENECK
                    |
                    v
             FORM A HYPOTHESIS
                    |
                    v
             CHANGE ONE VARIABLE
                    |
                    v
              RUN EXPERIMENT
                    |
                    v
             COMPARE RESULTS
                    |
              +-----+-----+
              |           |
              v           v
          IMPROVED     REGRESSED
              |           |
              v           v
         DOCUMENT      ROLLBACK
         THE CHANGE
              |
              v
        VERIFY RELIABILITY
```

This cycle is the foundation of our engineering laboratory.

---

# 2. First Understand: What Does Fast Actually Mean? ⚡

Suppose an application performs 1,000 database requests.

We measure how long each request takes.

Some finish quickly.

Some take longer.

Some become extremely slow.

Averages alone can hide this behaviour.

## 2.1 Latency

Latency is the time required to complete an operation.

For a database query:

```text
Query sent
    |
    v
Database processes query
    |
    v
Result returned
```

The elapsed time is query latency.

Example:

```text
Query A = 10 ms
Query B = 20 ms
Query C = 30 ms
```

Here, each value represents the observed latency of one operation.

## 2.2 Throughput

Throughput measures how much work a system completes per unit of time.

For databases, it may be measured as:

- Queries per second.
- Transactions per second.
- Requests per second.
- Rows processed per second.

Formula:

\[
Throughput = \frac{Completed\ Operations}{Time}
\]

Example:

A database completes 600 transactions in 10 seconds.

\[
Throughput = \frac{600}{10}=60
\]

Therefore:

**Throughput = 60 transactions per second.**

## 2.3 Latency versus throughput

Imagine a restaurant.

🍕 Latency = How long one customer waits for their order.

🍕 Throughput = How many orders the restaurant completes per minute.

A restaurant may serve many customers per minute while some individual customers still experience long waits.

Likewise, a database can have high throughput and poor tail latency.

---

# 3. Percentiles — Why Averages Can Lie! 📊

Suppose a database processes 100 requests.

Ninety requests finish in 20 milliseconds.

Ten requests finish in 500 milliseconds.

The average may look acceptable, but some users experience significant delays.

This is why engineers examine latency percentiles.

## 3.1 p50

The 50th percentile is the median latency.

Approximately half of observed requests finish at or below this value.

## 3.2 p95

The 95th percentile indicates that approximately 95% of observed requests finish at or below this latency.

## 3.3 p99

The 99th percentile indicates that approximately 99% finish at or below this latency.

Percentiles describe a measured population; they are not guarantees for every future request.

### Visual example

The following values are illustrative:

| Metric | Latency |
|---|---:|
| p50 | 20 ms |
| p95 | 90 ms |
| p99 | 300 ms |
| Maximum | 700 ms |

Interpretation:

- Most requests are reasonably fast.
- A smaller group takes much longer.
- A few requests experience severe delay.

### The tail-latency problem

```text
REQUESTS

Fast:
[20] [18] [22] [19] [21] [17] [20] [23]

Slower:
[90] [110] [140]

Very slow:
[300] [500] [700]
```

The slowest requests can dominate user experience.

This is particularly important for:

- Login systems.
- Payment processing.
- Course registration.
- Search endpoints.
- Real-time applications.

---

# 4. Concurrency — What Happens When Many Users Arrive Together? 👥

Imagine a database serving one user.

The system may perform perfectly.

Now imagine 100 users arrive simultaneously.

The database must handle concurrent operations.

Concurrency introduces additional costs:

- CPU scheduling.
- Memory usage.
- Lock contention.
- Connection management.
- Storage pressure.
- Transaction coordination.

## 4.1 Concurrency is not the same as parallelism

**Concurrency:** Multiple tasks make progress during overlapping periods.

**Parallelism:** Multiple tasks execute simultaneously.

A database can support concurrent transactions even when some operations are waiting for locks or I/O.

## 4.2 Concurrency illustration

```text
TIME ------------------------------------->

Transaction A: [READ] [UPDATE] [COMMIT]

Transaction B:     [READ] [UPDATE] [COMMIT]

Transaction C:         [READ] [COMMIT]
```

The operations overlap.

The database must coordinate access to shared resources while preserving correctness.

## 4.3 Why more connections may reduce performance

Imagine 10 people sharing a workspace.

Now imagine 10,000 people trying to use the same workspace.

More people do not automatically mean more completed work.

Excessive concurrency can increase:

- Context switching.
- Lock waits.
- Memory consumption.
- CPU contention.
- Queueing delay.

The goal is not maximum connection count.

The goal is sustainable useful throughput.

---

# 5. Little's Law — Understanding Queues and Database Workloads 🧮

Little's Law is a fundamental relationship in queueing systems.

\[
L = \lambda W
\]

Where:

- \(L\) = Average number of items in the system.
- \(\lambda\) = Average arrival or completion rate.
- \(W\) = Average time spent in the system.

For a stable system with consistent measurement boundaries:

\[
Average\ Concurrency = Throughput \times Average\ Response\ Time
\]

### Example

Suppose:

- Throughput = 100 requests per second.
- Average response time = 0.2 seconds.

Then:

\[
L = 100 \times 0.2
\]

\[
L = 20
\]

Approximately 20 requests are present in the system on average.

### Why is this useful?

It helps engineers reason about:

- Connection-pool sizing.
- Request queues.
- Database concurrency.
- Application capacity.
- Response-time changes.

### Important distinction

Little's Law does not mean that increasing concurrency automatically increases throughput.

If the database reaches its capacity limit, additional requests may simply wait longer.

---

# 6. Bottleneck Engineering — Find the Weakest Link 🔗

A database workload depends on multiple resources.

```text
             APPLICATION
                  |
                  v
             NETWORK
                  |
                  v
              MYSQL
             /  |  \
            /   |   \
           v    v    v
         CPU  MEMORY STORAGE
                  |
                  v
              DATABASE
```

Performance may be limited by any one of these components.

## 6.1 CPU bottleneck

Possible signs:

- High CPU utilisation.
- Expensive SQL execution.
- Large sorting operations.
- Heavy aggregation.
- Excessive query concurrency.

## 6.2 Memory bottleneck

Possible signs:

- Frequent disk reads.
- Memory pressure.
- Swapping.
- Poor cache effectiveness.
- Operating-system memory exhaustion.

## 6.3 Storage bottleneck

Possible signs:

- High I/O latency.
- Slow writes.
- Large queues.
- Frequent page reads.
- Storage throughput limitations.

## 6.4 Lock bottleneck

Possible signs:

- Long lock waits.
- Transactions blocking each other.
- Deadlocks.
- Low throughput despite available CPU capacity.

## 6.5 Network bottleneck

Possible signs:

- High network latency.
- Packet loss.
- Slow communication between application and database.
- Large result sets transferred unnecessarily.

## 6.6 Application bottleneck

Possible signs:

- Inefficient connection handling.
- Excessive sequential queries.
- Application-side processing delays.
- Poor request batching.

**Important:** High CPU, memory or disk usage is not automatically a bottleneck. You must connect resource measurements to the workload's actual performance.

---

# 7. Query Performance Engineering — Measure Before Optimising 🔍

We studied query execution plans in Module 02.

Now we will use them as part of a repeatable engineering process.

## 7.1 Example database

```sql
CREATE DATABASE performance_lab;

USE performance_lab;

CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    student_name VARCHAR(100),
    department_id INT,
    email VARCHAR(150),
    created_at DATETIME
);
```

Insert representative test data using a controlled data-generation method.

A tiny table is usually unsuitable for drawing conclusions about large-table performance.

## 7.2 Baseline query

```sql
SELECT *
FROM students
WHERE department_id = 10;
```

Inspect the plan:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 10;
```

For actual execution measurements:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 10;
```

Remember: `EXPLAIN ANALYZE` executes the statement.

Use caution with modifying statements.

## 7.3 Form a hypothesis

Example:

"The query may scan many rows because department_id does not have a suitable index."

This is a hypothesis, not a confirmed diagnosis.

## 7.4 Apply a controlled change

```sql
CREATE INDEX idx_students_department
ON students(department_id);
```

Run the same workload again.

Compare:

- Actual execution time.
- Rows examined.
- Selected access path.
- CPU behaviour.
- Storage activity.

Do not conclude that an index helped simply because it exists.

---

# 8. Index Engineering — Every Index Has a Cost 🏗️

Indexes can improve retrieval performance.

But they also consume resources.

Imagine a book.

Without an index, you may need to inspect every page.

With an index, you can find a topic much faster.

But the index itself takes space and must be maintained when the book changes.

Database indexes work on a related principle.

## 8.1 Read benefit

A suitable index may reduce the number of rows the database needs to inspect.

## 8.2 Write cost

INSERT, UPDATE and DELETE operations may require index maintenance.

## 8.3 Storage cost

Indexes consume disk space and may increase memory requirements.

## 8.4 Index selection

Consider:

```sql
CREATE INDEX idx_orders_customer_date
ON orders(customer_id, order_date);
```

This composite index can support suitable queries using:

- `customer_id`.
- `customer_id` and `order_date`.

It is not automatically optimal for queries filtering only by `order_date`.

The leftmost-prefix principle matters.

## 8.5 Index experiment

Compare these workloads:

```sql
SELECT *
FROM orders
WHERE customer_id = 100;
```

```sql
SELECT *
FROM orders
WHERE customer_id = 100
AND order_date >= '2026-01-01';
```

```sql
SELECT *
FROM orders
WHERE order_date >= '2026-01-01';
```

Inspect execution plans.

Then compare the results with your index design.

---

# 9. Workload Modelling — What Are We Actually Testing? 🧠

A database is not defined only by its tables.

It is also defined by how applications use those tables.

A workload describes the operations performed against a database.

Example:

| Operation | Workload share |
|---|---:|
| SELECT | 70% |
| INSERT | 15% |
| UPDATE | 10% |
| DELETE | 5% |

These percentages are illustrative.

They are not measured DHritii workload statistics.

## 9.1 OLTP workload

OLTP stands for Online Transaction Processing.

Typical characteristics:

- Many short transactions.
- Frequent reads and writes.
- High concurrency.
- Strong correctness requirements.
- Relatively small operations.

Examples:

- Login.
- Payments.
- Course registration.
- Inventory updates.

## 9.2 Analytical workload

Analytical workloads often involve:

- Large scans.
- Aggregations.
- Reporting.
- Historical analysis.
- Complex filtering.

Example:

```sql
SELECT
    department_id,
    COUNT(*) AS total_students

FROM students

GROUP BY department_id;
```

A database design optimised for one workload may not be ideal for another.

## 9.3 Workload classification

Before benchmarking, ask:

1. Is the workload read-heavy?
2. Is it write-heavy?
3. Does it contain many joins?
4. Does it contain long transactions?
5. Is concurrency high?
6. Are queries latency-sensitive?
7. Is data growth predictable?

Without workload understanding, performance testing becomes guesswork.

---

# 10. Benchmarking — How Do We Measure a Database Properly? 📊

Benchmarking means running a defined workload under controlled conditions and measuring system behaviour.

A benchmark should be repeatable.

## 10.1 Important benchmark metrics

| Metric | What it measures |
|---|---|
| Throughput | Completed work per unit time |
| p50 latency | Median response time |
| p95 latency | High-percentile response time |
| p99 latency | Tail response time |
| CPU usage | Processor consumption |
| Memory usage | RAM consumption |
| Disk I/O | Storage activity |
| Error rate | Failed operations |
| Lock waits | Transaction contention |
| Connection count | Database session usage |

## 10.2 Benchmarking tools

### MySQL Benchmark Tool

`mysqlslap` can simulate concurrent clients and generate workloads.

Example:

```bash
mysqlslap \
  --host=127.0.0.1 \
  --user=benchmark_user \
  --password \
  --concurrency=10 \
  --iterations=3 \
  --number-of-queries=1000 \
  --auto-generate-sql
```

This is a basic demonstration.

The generated workload may not resemble your application.

### Sysbench

Sysbench is useful for CPU, memory, file I/O and database workload testing.

It supports MySQL-oriented benchmarking workflows.

### pgbench

This tool is PostgreSQL-specific, so it is not our primary MySQL benchmarking tool.

### Custom application benchmarks

A realistic application benchmark may be more valuable than a generic database test.

For DHritii, we should eventually benchmark real API operations and transaction flows.

---

# 11. Controlled Experiments — Change One Thing at a Time 🧪

Imagine you change:

- Buffer-pool size.
- Index structure.
- Connection count.
- Query.
- Transaction isolation.
- Storage configuration.

All at once.

Performance improves.

But what caused the improvement?

You cannot know.

This is why controlled experiments matter.

## 11.1 Baseline

Measure the original system.

Record all relevant settings.

## 11.2 Hypothesis

Predict what should happen after the change.

Example:

"Adding an index on department_id will reduce rows examined by the student-search query."

## 11.3 Independent variable

The variable deliberately changed.

Example:

Index added or removed.

## 11.4 Dependent variables

The values being measured.

Example:

- Query latency.
- Rows examined.
- CPU consumption.
- Write throughput.

## 11.5 Control variables

Keep other important conditions stable.

Examples:

- Same dataset.
- Same query parameters.
- Same concurrency.
- Same hardware.
- Same MySQL configuration.
- Similar cache state.

## 11.6 Experiment structure

```text
             BASELINE
                |
                v
        RECORD METRICS
                |
                v
        FORM HYPOTHESIS
                |
                v
       CHANGE ONE VARIABLE
                |
                v
        REPEAT WORKLOAD
                |
                v
        RECORD NEW METRICS
                |
                v
          COMPARE DATA
                |
          +-----+-----+
          |           |
          v           v
       IMPROVED    REGRESSED
          |           |
          v           v
      ACCEPT?      REVERT
```

## 11.7 Repeat experiments

One execution is not enough.

Results can vary because of:

- Cache state.
- Background tasks.
- Operating-system scheduling.
- Storage behaviour.
- Network variation.
- Concurrent workload.

Repeat measurements and report the methodology.

---

# 12. Benchmarking Errors — How Engineers Accidentally Fool Themselves 😵

## Error 1: Comparing different datasets

A query over 1,000 rows cannot fairly represent a query over 10 million rows.

## Error 2: Comparing different workloads

A read-only benchmark and a mixed read/write benchmark are different experiments.

## Error 3: Measuring only averages

Averages may hide tail-latency problems.

## Error 4: Ignoring warm-up

The first executions may behave differently because caches and internal structures are not warmed up.

## Error 5: Ignoring background workload

Checkpointing, flushing and other operations may affect results.

## Error 6: Using too few repetitions

Small samples can produce misleading conclusions.

## Error 7: Ignoring errors

A benchmark that becomes faster by rejecting requests is not a successful optimisation.

## Error 8: Ignoring data correctness

A faster transaction that produces incorrect data is a failed engineering result.

## Error 9: Ignoring write amplification

An index may improve reads but make writes slower.

## Error 10: Ignoring the environment

CPU, RAM, SSD, operating system and MySQL configuration all influence results.

---

# 13. Cache Engineering — Why Does the Second Query Feel Faster? 🧠

Imagine reading a textbook.

The first time, you search through the entire book.

The second time, you remember where the information is.

Databases also use caching.

InnoDB's buffer pool stores frequently accessed database pages in memory.

## 13.1 Simplified page-read behaviour

```text
            QUERY NEEDS PAGE
                   |
                   v
           CHECK BUFFER POOL
              /         \
             /           \
            v             v
          FOUND         NOT FOUND
            |              |
            v              v
       READ FROM       READ FROM
        MEMORY          STORAGE
            |              |
            +------+-------+
                   |
                   v
             RETURN PAGE
```

## 13.2 Cache hit

The required page is already in memory.

## 13.3 Cache miss

The required page must be fetched from storage.

## 13.4 Why cache state matters in benchmarks

A warm-cache benchmark and cold-cache benchmark may produce different results.

Therefore, always document the cache methodology.

Do not restart MySQL between every test unless restarting is part of the intended experiment.

Do not flush production caches simply to obtain a cleaner benchmark.

---

# 14. Capacity Planning — How Much Can Our Database Handle? 📈

Capacity planning estimates the resources needed to support future workloads.

Imagine DHritii currently has 1,000 students.

Next year, it may have 10,000.

Later, it may have 100,000.

The database must evolve with demand.

## 14.1 Important capacity dimensions

- Data size.
- Index size.
- Transaction rate.
- Concurrent connections.
- Query complexity.
- Storage throughput.
- CPU demand.
- Memory demand.
- Network throughput.
- Backup storage.
- Replication workload.

## 14.2 Storage estimation

Suppose:

- 100,000 users.
- Average logical record size = 2 KB.

Approximate logical record storage:

\[
100000 \times 2KB = 200000KB
\]

Approximately 200 MB using decimal KB.

But this is not the complete physical database size.

Actual storage also includes:

- Indexes.
- Page overhead.
- Metadata.
- Undo and redo-related storage.
- Temporary structures.
- Binary logs.
- Backups.

The calculation is a starting estimate, not a production capacity forecast.

## 14.3 Growth estimation

If a database grows by 5 GB per month:

\[
Annual\ Growth = 5 \times 12
\]

\[
Annual\ Growth = 60GB
\]

This assumes the monthly growth rate remains constant.

Real workloads may grow unevenly.

## 14.4 Capacity-planning questions

1. What is the current data size?
2. How quickly is it growing?
3. What is the write rate?
4. What is peak concurrency?
5. What is the storage growth rate?
6. How much headroom is available?
7. What happens during a traffic spike?
8. How much capacity is required for backups and recovery?

---

# 15. Performance Under Load — Find the Performance Knee 📉

A database may handle increasing concurrency efficiently up to a certain point.

After that, additional load produces progressively worse latency.

This transition is sometimes called the performance knee.

### Conceptual illustration

```text
LATENCY
  ^
  |
  |                          /
  |                       /
  |                    /
  |                 /
  |___________ ___/________________> LOAD
              ^
              |
        PERFORMANCE KNEE
```

This diagram is conceptual, not measured benchmark data.

Before the knee:

- Throughput may increase.
- Latency may remain relatively stable.

After the knee:

- Queues may grow.
- Lock waits may increase.
- CPU may saturate.
- Storage may become overloaded.
- Tail latency may rise sharply.

The performance knee is workload- and environment-dependent.

The objective is to understand the sustainable operating region rather than maximise load at any cost.

---

# 16. Reliability Engineering — Performance Is Not Enough 🛡️

A fast database that frequently fails is not a good database.

Reliability engineering focuses on the system's ability to perform its required function over time.

Important properties include:

- Availability.
- Correctness.
- Recoverability.
- Durability.
- Fault tolerance.
- Maintainability.
- Observability.

## 16.1 Availability

Availability describes whether a service is accessible when required.

A database can have excellent query speed but poor availability.

## 16.2 Reliability

Reliability concerns the probability that a system performs correctly over a specified period under stated conditions.

## 16.3 Recoverability

Recoverability is the ability to restore service and data after a failure.

## 16.4 Durability

Durability means committed data survives the failures covered by the database's durability guarantees and configuration.

Actual guarantees depend on configuration, operating system, filesystem and storage hardware.

---

# 17. SLA, SLI and SLO — The Language of Production Reliability 📘

These terms are common in production engineering.

## SLI — Service Level Indicator

A measured service property.

Examples:

- Request success rate.
- Database query latency.
- Service availability.
- Error rate.

## SLO — Service Level Objective

A target for an SLI.

Example:

"99.9% of eligible requests should succeed over the defined measurement window."

This is an illustrative target.

## SLA — Service Level Agreement

An agreement defining service commitments, responsibilities and sometimes consequences for failing to meet them.

### Relationship

```text
             SLI
        MEASURED VALUE
              |
              v
             SLO
         INTERNAL TARGET
              |
              v
             SLA
       EXTERNAL COMMITMENT
```

An SLO is not automatically an SLA.

---

# 18. Error Budgets — How Much Failure Can We Tolerate? 🎯

Suppose an application has a hypothetical availability target of 99.9%.

The remaining 0.1% is the error budget.

For a 30-day period:

\[
30 \times 24 \times 60 = 43200\ minutes
\]

Error budget:

\[
43200 \times 0.001 = 43.2\ minutes
\]

This means approximately 43.2 minutes of unavailability within that measurement window, assuming the availability definition counts downtime in this way.

Error budgets help teams balance:

- New feature delivery.
- Deployment frequency.
- Reliability improvements.
- Operational risk.

They are not permission to ignore incidents.

---

# 19. Reliability Patterns for Database Applications 🏗️

A reliable application must account for database failures.

## 19.1 Timeouts

Never allow database requests to wait indefinitely.

Use suitable:

- Connection timeouts.
- Query timeouts.
- Transaction timeouts.
- Application request deadlines.

## 19.2 Bounded retries

Retry transient failures when safe.

Do not retry indefinitely.

Use:

- Maximum attempts.
- Backoff.
- Jitter.
- Error classification.

## 19.3 Idempotency

An operation is idempotent when repeating it produces the same intended final effect as performing it once.

Example:

A payment request should not charge a customer twice merely because an application retries after a network timeout.

Use idempotency keys and appropriate database constraints where applicable.

## 19.4 Circuit breakers

A circuit breaker temporarily prevents repeated calls to a failing dependency.

It can reduce pressure on an unhealthy database.

## 19.5 Graceful degradation

If a noncritical database feature is unavailable, the application may continue providing essential functions.

Example:

A learning application might temporarily disable recommendations while preserving login and course access.

---

# 20. Reliability Testing — Can the System Survive Failure? 🧪

Performance testing asks:

"How fast can the system work?"

Reliability testing also asks:

"What happens when something goes wrong?"

Possible tests include:

- Database process interruption in a disposable environment.
- Network interruption simulation.
- Storage pressure simulation.
- Connection exhaustion testing.
- Long transaction testing.
- Replica interruption.
- Backup restoration testing.

Never perform destructive failure testing on a production database without an approved procedure and safeguards.

## 20.1 Failure-injection workflow

```text
        DEFINE FAILURE SCENARIO
                  |
                  v
        PREPARE TEST ENVIRONMENT
                  |
                  v
        DEFINE SAFETY BOUNDARIES
                  |
                  v
        INJECT CONTROLLED FAILURE
                  |
                  v
        OBSERVE SYSTEM BEHAVIOUR
                  |
                  v
        RESTORE NORMAL OPERATION
                  |
                  v
        VERIFY DATA CORRECTNESS
                  |
                  v
        DOCUMENT FINDINGS
```

---

# 21. Benchmark Reproducibility — Make Your Results Trustworthy 🧾

A benchmark result should be reproducible.

Record the following information:

| Category | Required details |
|---|---|
| Hardware | CPU, RAM, storage |
| Operating system | Distribution and version |
| MySQL | Exact server version |
| Configuration | Relevant server settings |
| Dataset | Size and generation method |
| Workload | Query types and proportions |
| Concurrency | Number of clients |
| Duration | Test duration |
| Cache state | Warm, cold or uncontrolled |
| Metrics | Latency, throughput, errors |
| Repetitions | Number of runs |
| Changes | Exact modifications |
| Result | Observed differences |

## 21.1 Why version information matters

MySQL behaviour changes across releases.

Optimiser capabilities, configuration options, instrumentation and replication features may differ.

Always record:

```sql
SELECT VERSION();
```

And relevant configuration:

```sql
SHOW VARIABLES;
```

Do not compare two environments without documenting their differences.

---

# 22. Performance Engineering with DHritii — Real Project Context 🧩

Now we apply these concepts to the long-term project.

Imagine DHritii provides:

- Student profiles.
- Course catalogues.
- Learning progress.
- Quiz results.
- Course enrolments.
- User activity.
- Notifications.

The database workload includes reads and writes.

## 22.1 Example workload

| Feature | Database behaviour |
|---|---|
| Login | User lookup |
| Course catalogue | Read-heavy |
| Enrolment | Transactional write |
| Quiz submission | Transactional write |
| Progress dashboard | Aggregation |
| Notifications | Insert and read |
| Analytics | Reporting queries |

## 22.2 Engineering questions

For login:

- Is the email lookup indexed?
- Are authentication queries parameterised?
- Is the connection pool bounded?

For enrolment:

- Is duplicate enrolment prevented?
- Is the transaction atomic?
- Are concurrent requests safe?

For dashboards:

- Are expensive aggregations repeated?
- Would caching help?
- Is the query returning unnecessary columns?

For analytics:

- Should reporting queries run against the transactional database?
- Is a separate analytical system justified?

## 22.3 Example index

```sql
CREATE INDEX idx_enrolments_student_created
ON enrolments(student_id, created_at);
```

This may help suitable queries filtering by student and date.

Its actual benefit must be measured.

## 22.4 Example integrity constraint

```sql
ALTER TABLE enrolments
ADD CONSTRAINT uq_student_course
UNIQUE(student_id, course_id);
```

This prevents duplicate student-course combinations, assuming that is the intended business rule.

The constraint may also affect application behaviour and error handling.

---

# 23. Capstone Project — DHritii Database Performance and Reliability Observatory 🛰️

This is the main practical project for MySQL L3.

## 23.1 Project objective

Build a local engineering toolkit that measures database behaviour and produces evidence-based performance and reliability reports.

## 23.2 Architecture

```text
                  MYSQL
                    |
       +------------+------------+
       |            |            |
       v            v            v
   STATEMENTS    TRANSACTIONS   STATUS
       |            |            |
       +------------+------------+
                    |
                    v
             PYTHON COLLECTOR
                    |
                    v
            METRIC PROCESSING
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
     LATENCY     RESOURCE     ERRORS
        |           |           |
        +-----------+-----------+
                    |
                    v
             REPORT GENERATOR
                    |
                    v
            PERFORMANCE REPORT
```

## 23.3 Required modules

### Module A — Environment Inspector

Collect:

- MySQL version.
- Operating-system information.
- Hardware information.
- Important configuration values.

### Module B — Connection Monitor

Collect:

- Current connections.
- Maximum observed connections.
- Connection errors where available.
- Connection usage trends.

### Module C — Query Observatory

Collect:

- Statement digests.
- Execution counts.
- Total execution time.
- Average execution time.
- Available row-examination statistics.

### Module D — Transaction Observatory

Collect:

- Active transactions.
- Transaction duration.
- Lock waits.
- Deadlock evidence where available.

### Module E — Resource Monitor

Collect:

- CPU.
- Memory.
- Storage utilisation.
- Storage I/O.
- Database directory size.

### Module F — Benchmark Runner

Run controlled workloads.

Record:

- Throughput.
- Latency.
- Percentiles.
- Error rate.
- Concurrency.

### Module G — Report Generator

Generate:

- Baseline report.
- Experiment report.
- Before/after comparison.
- Bottleneck hypothesis.
- Evidence.
- Recommendations.

## 23.4 Suggested technology stack

| Component | Technology |
|---|---|
| Database | MySQL |
| Collector | Python |
| Database driver | MySQL Connector/Python |
| Metrics processing | Python |
| System monitoring | psutil |
| Benchmarking | Sysbench / mysqlslap |
| Reports | Markdown / JSON |
| Visualisation | React + Vite, optional |

Keep the first implementation simple.

A local command-line tool is enough to begin.

## 23.5 Project milestones

**Milestone 1:** Connect to MySQL and collect server information.

**Milestone 2:** Collect connection and transaction metrics.

**Milestone 3:** Collect statement-digest information.

**Milestone 4:** Run a repeatable benchmark.

**Milestone 5:** Compare baseline and modified configurations.

**Milestone 6:** Generate a structured engineering report.

**Milestone 7:** Simulate a controlled incident in a disposable environment.

**Milestone 8:** Document the final engineering findings.

---

# 24. Advanced Challenges — Think Like a Database Engineer 🧠

### Challenge 1 — The fast query problem

A query becomes faster after adding an index.

But INSERT operations become slower.

Explain why this can happen.

### Challenge 2 — The connection paradox

The application increases its connection pool from 20 to 200.

Throughput decreases.

Explain possible reasons.

### Challenge 3 — The benchmark mystery

The same query produces different results in two test runs.

List at least five possible causes.

### Challenge 4 — The storage problem

CPU usage is low, but query latency is high.

What evidence would you collect?

### Challenge 5 — The cache problem

A query is fast after the first execution but slower after restarting MySQL.

Explain the likely role of cache state.

### Challenge 6 — The tail-latency problem

Average latency is 25 ms, but p99 latency is 800 ms.

Why might this be a serious user-experience problem?

### Challenge 7 — The reliability problem

A database has excellent throughput but frequent outages.

Why is it not production-ready?

### Challenge 8 — The scaling problem

A database performs well at 50 concurrent clients but poorly at 500.

What measurements would help identify the performance knee?

---

# 25. AKTU and GATE Preparation 🎓

## Important conceptual questions

1. Define database performance engineering.
2. Differentiate latency and throughput.
3. Explain p50, p95 and p99 latency.
4. Differentiate concurrency and parallelism.
5. State Little's Law.
6. Explain CPU, memory and I/O bottlenecks.
7. What is workload modelling?
8. Differentiate OLTP and analytical workloads.
9. Explain database benchmarking.
10. Why are controlled experiments important?
11. Explain the effect of indexes on read and write performance.
12. What is capacity planning?
13. Explain the performance knee.
14. Differentiate reliability and availability.
15. Explain SLI, SLO and SLA.
16. What is an error budget?
17. Explain idempotency.
18. Why is failure testing important?
19. Explain benchmark reproducibility.
20. Why must performance changes be validated against data correctness?

## Numerical practice

A database completes 1,200 transactions in 20 seconds.

Calculate throughput.

\[
Throughput = \frac{1200}{20}
\]

\[
=60\ transactions/second
\]

Another system processes 200 requests per second with an average response time of 0.1 seconds.

Using Little's Law:

\[
L=200 \times 0.1
\]

\[
L=20
\]

The average number of requests in the system is 20.

---

# 26. L3 Final Assessment — Prove Your Engineering Skills 🏆

You have completed the five learning modules.

But before claiming L3 mastery, demonstrate the following competencies.

## Internals

- [ ] Explain InnoDB storage architecture.
- [ ] Explain clustered and secondary indexes.
- [ ] Understand buffer-pool behaviour.
- [ ] Explain redo and undo.
- [ ] Understand MVCC.

## Query Engineering

- [ ] Interpret EXPLAIN output.
- [ ] Investigate expensive queries.
- [ ] Design composite indexes.
- [ ] Understand optimiser decisions.
- [ ] Measure query improvements.

## Concurrency

- [ ] Investigate lock waits.
- [ ] Explain isolation levels.
- [ ] Reproduce a deadlock safely.
- [ ] Understand transaction anomalies.
- [ ] Design bounded retry mechanisms.

## Debugging

- [ ] Investigate connection failures.
- [ ] Inspect error logs.
- [ ] Diagnose resource pressure.
- [ ] Investigate startup failures.
- [ ] Perform root-cause analysis.

## Performance and Reliability

- [ ] Model a workload.
- [ ] Measure throughput.
- [ ] Measure latency percentiles.
- [ ] Conduct controlled experiments.
- [ ] Investigate bottlenecks.
- [ ] Estimate capacity.
- [ ] Understand reliability objectives.
- [ ] Build the Observatory capstone.
- [ ] Produce reproducible engineering reports.

---

# 27. L3 Completion Standard — What Does Engineer-Level Mean? 🎯

You should be able to receive an unfamiliar MySQL performance or reliability problem and independently:

1. Understand the workload.
2. Identify relevant database internals.
3. Collect meaningful evidence.
4. Form multiple hypotheses.
5. Design a safe experiment.
6. Interpret actual measurements.
7. Identify the bottleneck.
8. Implement an appropriate solution.
9. Verify performance and correctness.
10. Document the engineering decision.

A completed Markdown lesson does not automatically establish practical competency.

You must demonstrate the skills through labs, experiments and the capstone.

---

# 28. Transition to L4 — Evaluate 🧭

Congratulations! 🎉

You have completed the learning roadmap for MySQL L3 — Engineer.

Your next challenge is not merely to make MySQL work better.

It is to decide whether MySQL is the correct database for a particular problem in the first place.

That requires a different mindset.

You will compare database systems using:

- Workload requirements.
- Data models.
- Consistency requirements.
- Scalability.
- Performance.
- Reliability.
- Operational complexity.
- Cost.
- Security.
- Long-term maintainability.

## Your next level

**MySQL L4 — Evaluate**

The next level will contain exactly five comprehensive modules.

The objective is to become capable of evaluating database technologies, comparing trade-offs and justifying architecture decisions with evidence.

---

# 29. Final Thought — Performance Engineering Is Science, Not Magic 🧪

A database engineer should never say:

"I think this configuration is faster."

They should say:

"I measured the baseline, defined the workload, changed a controlled variable, repeated the experiment, compared latency and throughput, checked resource utilisation and verified correctness."

That difference separates random optimisation from professional engineering.

**MySQL L3 — Engineer: Learning roadmap complete.** 🏁

**Practical mastery: pending successful completion of the laboratories, controlled experiments and capstone.** 🚀
