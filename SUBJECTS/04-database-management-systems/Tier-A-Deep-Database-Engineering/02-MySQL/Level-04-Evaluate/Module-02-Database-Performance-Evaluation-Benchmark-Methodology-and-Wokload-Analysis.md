# MySQL L4 — Module 02 📊
# Database Performance Evaluation, Benchmark Methodology and Workload Analysis

> 🏛️ Tier: A — Deep Database Engineering  
>
> 🎯 Mastery Level: L4 — Evaluate  
>
> 📚 Module: 02 of 05  
>
> 🗄️ Primary Database: MySQL  
>
> 🔬 Comparison Targets: PostgreSQL and other relevant database systems  
>
> 🧠 Mission: Learn to design fair database benchmarks, analyse workload behaviour, interpret performance measurements and make evidence-based technology comparisons.

---

# 1. Welcome to the Database Performance Laboratory 🔬

Imagine two database engineers.

👨‍💻 Engineer A says:

"MySQL is faster than PostgreSQL."

👨‍🔬 Engineer B says:

"Under our tested read-heavy workload, MySQL achieved higher throughput, but PostgreSQL had lower p99 latency under a different concurrency level. We need to evaluate the complete workload before choosing."

Who sounds more professional?

Engineer B, obviously. 😎

Why?

Because Engineer A has made a general claim without defining the conditions.

Engineer B has described measurable evidence.

This is the foundation of database performance evaluation.

## 1.1 What is database performance evaluation?

Database performance evaluation is the systematic process of measuring and analysing how a database system behaves under a defined workload.

It helps us understand:

- How quickly queries execute.
- How many transactions complete.
- How performance changes with concurrency.
- How much CPU and memory are consumed.
- How storage affects execution.
- How latency changes under load.
- How performance changes when the dataset grows.
- How a database behaves when resources become constrained.

## 1.2 Our laboratory objective

We will answer five important questions:

1. What exactly are we measuring?
2. How should we design the workload?
3. How do we conduct a fair experiment?
4. How should we interpret the results?
5. How can we use evidence to compare databases?

---

# 2. First Understand: Performance Is Not One Number 🧠

Imagine a restaurant.

You want to evaluate its performance.

Would you measure only how quickly one customer receives food?

No.

You might also measure:

- How many customers are served per hour.
- How long customers wait.
- How many orders fail.
- How much staff is required.
- How the restaurant performs during peak hours.

A database is similar.

It has multiple performance dimensions.

## 2.1 The five major performance dimensions

| Dimension | Meaning |
|---|---|
| Latency | How long an operation takes |
| Throughput | How much work completes per unit of time |
| Concurrency | How many operations overlap |
| Resource consumption | How much CPU, RAM and storage are used |
| Reliability under load | Whether operations continue completing correctly |

A database cannot be evaluated fairly using only one of these dimensions.

---

# 3. Latency — How Long Does One Operation Take? ⏱️

Latency is the time between an operation being initiated and its completion, measured at a defined observation boundary.

Imagine sending a query to MySQL.

```text
APPLICATION
     |
     | Send query
     v
MYSQL SERVER
     |
     | Process query
     |
     | Read required data
     |
     | Execute operation
     v
RESULT RETURNED
```

The elapsed time is the observed latency.

## 3.1 Example

Suppose a query takes 25 milliseconds.

Then:

\[
Latency = 25ms
\]

This is the measured response time for that operation.

## 3.2 Units of latency

| Unit | Equivalent |
|---|---:|
| 1 second | 1000 milliseconds |
| 1 millisecond | 1000 microseconds |
| 1 microsecond | 1000 nanoseconds |

## 3.3 Why latency matters

Imagine a learning application.

A student clicks "Open Course".

If the request takes:

- 20 ms: Very fast database-side response.
- 100 ms: May be acceptable depending on the complete application path.
- 2 seconds: Potentially noticeable delay.
- 10 seconds: Likely a serious user-experience problem.

These are illustrative values, not universal performance targets.

The acceptable latency depends on the operation and the complete request path.

## 3.4 Important distinction

Database execution time is not necessarily the same as complete application response time.

Application response time may include:

- Network delay.
- Authentication.
- Application processing.
- Connection-pool waiting.
- Database execution.
- Result serialisation.
- Other service calls.

Always define what your benchmark measures.

---

# 4. Throughput — How Much Work Can the Database Complete? 🚀

Throughput measures the number of completed operations per unit of time.

Formula:

\[
Throughput = \frac{Completed\ Operations}{Elapsed\ Time}
\]

### Example

Suppose MySQL completes 1,000 transactions in 10 seconds.

\[
Throughput = \frac{1000}{10}
\]

\[
Throughput = 100\ transactions/second
\]

Therefore, throughput is 100 transactions per second.

## 4.1 Common throughput measurements

- Queries per second.
- Transactions per second.
- Requests per second.
- Rows processed per second.
- Bytes transferred per second.

## 4.2 Why throughput matters

Imagine an application with 10,000 users.

It must process:

- Login requests.
- Course registrations.
- Quiz submissions.
- Learning-progress updates.

A database that can complete only a small number of operations per second may become a bottleneck.

However, throughput must be considered alongside latency and correctness.

A system that completes many operations but produces excessive failures is not performing well.

---

# 5. Latency Versus Throughput — The Restaurant Analogy 🍕

Imagine a restaurant.

- Latency = How long one customer waits for an order.
- Throughput = How many orders the restaurant completes per minute.

A restaurant might serve many orders per minute but still make some customers wait a long time.

Likewise, a database may achieve high throughput while individual requests experience poor latency.

## Visual comparison

```text
                  DATABASE
                     |
           +---------+---------+
           |                   |
           v                   v
         LATENCY            THROUGHPUT
           |                   |
           v                   v
      TIME PER ONE        COMPLETED WORK
       OPERATION           PER SECOND
```

## Example

| Database | Average latency | Throughput |
|---|---:|---:|
| A | 10 ms | 500 transactions/s |
| B | 20 ms | 900 transactions/s |

Database A has lower average latency.

Database B has higher throughput.

Which is better?

It depends on the application requirements.

For a latency-sensitive request, A might be preferable.

For a workload prioritising aggregate transaction processing, B might be preferable.

But we still need to investigate errors, tail latency, resource usage and workload equivalence.

---

# 6. Percentiles — Why Average Latency Can Hide Problems 📊

Suppose an application processes 100 requests.

Ninety requests finish in 20 milliseconds.

Ten requests take 500 milliseconds.

The average does not fully communicate how slow some users experienced the system.

This is why performance engineers use percentiles.

## 6.1 Median and p50

The 50th percentile, commonly called p50, is the median.

Approximately half the observed requests finish at or below this latency.

## 6.2 p90

Approximately 90% of observed requests finish at or below this value.

## 6.3 p95

Approximately 95% of observed requests finish at or below this value.

## 6.4 p99

Approximately 99% of observed requests finish at or below this value.

## 6.5 p99.9

Approximately 99.9% of observed requests finish at or below this value.

Percentile calculations depend on the estimator used and the sample size.

They are descriptive measurements, not guarantees about future requests.

### Example

| Metric | Observed latency |
|---|---:|
| p50 | 15 ms |
| p90 | 40 ms |
| p95 | 70 ms |
| p99 | 250 ms |
| Maximum | 900 ms |

Interpretation:

- Half of the requests finish within approximately 15 ms.
- Most requests finish relatively quickly.
- A small percentage experience much higher latency.
- Some requests are extremely slow.

## 6.6 Tail latency

Tail latency describes the slow end of the response-time distribution.

```text
REQUEST DISTRIBUTION

FAST REQUESTS
[15] [16] [17] [18] [19] [20] [22]

MODERATE REQUESTS
[40] [45] [55] [70]

SLOW REQUESTS
[120] [180] [250]

VERY SLOW REQUEST
[900]
```

Tail latency matters because a small number of slow operations can significantly affect user experience.

It is especially important in:

- Payment processing.
- Authentication.
- API gateways.
- Distributed applications.
- Interactive dashboards.
- Systems that combine multiple service calls.

---

# 7. Concurrency — How Many Operations Can Overlap? 👥

Imagine one student using a database.

Now imagine 100 students using it simultaneously.

The database must coordinate many operations.

This is concurrency.

## 7.1 Concurrency versus parallelism

**Concurrency:** Multiple operations make progress during overlapping periods.

**Parallelism:** Multiple operations execute simultaneously.

A database may process concurrent transactions even when some transactions are waiting for locks or storage operations.

## 7.2 Concurrency diagram

```text
TIME -------------------------------------->

Client A: [READ] [UPDATE] [COMMIT]

Client B:      [READ] [UPDATE] [COMMIT]

Client C:           [READ] [COMMIT]

Client D:                [INSERT] [COMMIT]
```

These operations overlap.

The database must coordinate:

- CPU scheduling.
- Memory.
- Locks.
- Transactions.
- Storage.
- Network connections.

## 7.3 Why more concurrency is not always better

Imagine a small classroom.

Ten students can comfortably use ten computers.

Now imagine 500 students trying to share the same ten computers.

Adding more users does not automatically increase completed work.

Similarly, excessive database concurrency can increase:

- Lock contention.
- Connection overhead.
- Memory consumption.
- CPU scheduling overhead.
- Queueing.
- Tail latency.

The objective is sustainable throughput with acceptable latency and correctness.

---

# 8. Little's Law — Understanding Workload Queues 🧮

Little's Law is an important relationship in queueing theory.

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

- Throughput = 200 requests per second.
- Average response time = 0.1 seconds.

Then:

\[
L = 200 \times 0.1
\]

\[
L = 20
\]

Approximately 20 requests are present in the system on average.

## 8.1 Why this is useful

Little's Law helps us reason about:

- Connection pools.
- Request queues.
- Application concurrency.
- Database capacity.
- Response-time changes.

It does not mean increasing concurrency will automatically increase throughput.

When a database reaches its capacity limit, more requests may simply wait longer.

---

# 9. Workload Modelling — What Are We Actually Testing? 🧩

Before benchmarking a database, understand its workload.

A workload describes the operations performed against the database.

Imagine two applications.

### Application A

- 90% SELECT.
- 5% INSERT.
- 5% UPDATE.

### Application B

- 30% SELECT.
- 40% INSERT.
- 30% UPDATE.

Both use MySQL.

But they are very different workloads.

Application A is read-heavy.

Application B is write-intensive.

A database configuration or index design that works well for A may not work equally well for B.

## 9.1 Workload dimensions

A proper workload description should include:

| Dimension | What to identify |
|---|---|
| Operation mix | SELECT, INSERT, UPDATE, DELETE |
| Query complexity | Simple or complex |
| Data size | Dataset volume |
| Working set | Frequently accessed data |
| Concurrency | Number of simultaneous clients |
| Transaction size | Operations per transaction |
| Access distribution | Uniform or skewed |
| Request rate | Incoming operations per second |
| Result size | Rows and bytes returned |
| Consistency | Required correctness guarantees |

## 9.2 Read-heavy workload

A workload where reads dominate.

Example:

- Course catalogue browsing.
- User profile retrieval.
- Content browsing.

## 9.3 Write-heavy workload

A workload where writes dominate.

Example:

- Event ingestion.
- Activity recording.
- High-volume telemetry.

## 9.4 Mixed workload

A workload with substantial reads and writes.

Example:

- E-commerce orders.
- University enrolment.
- Learning progress updates.

## 9.5 Analytical workload

A workload that performs large scans and aggregations.

Example:

```sql
SELECT
    department_id,
    COUNT(*) AS total_students,
    AVG(marks) AS average_marks

FROM student_results

GROUP BY department_id;
```

## 9.6 Access distribution

Not all records are accessed equally.

For example:

- A few courses may receive most requests.
- A few users may generate most activity.
- Recent records may be accessed more frequently.

This can create hot records or hot partitions.

A benchmark that uses uniform access may fail to represent a real application with highly skewed access patterns.

---

# 10. Benchmarking — What Does It Mean? 🧪

Benchmarking means running a defined workload under documented conditions and measuring system behaviour.

A benchmark should be:

- Repeatable.
- Measurable.
- Representative.
- Controlled.
- Documented.

## 10.1 The benchmark lifecycle

```text
              DEFINE OBJECTIVE
                     |
                     v
             DEFINE WORKLOAD
                     |
                     v
            PREPARE DATASET
                     |
                     v
            CONFIGURE DATABASE
                     |
                     v
             WARM-UP IF NEEDED
                     |
                     v
              RUN BENCHMARK
                     |
                     v
              COLLECT METRICS
                     |
                     v
              REPEAT RUNS
                     |
                     v
             ANALYSE RESULTS
                     |
                     v
             WRITE CONCLUSION
```

## 10.2 What should we benchmark?

Examples:

- Point lookups.
- Range queries.
- Inserts.
- Updates.
- Deletes.
- Joins.
- Aggregations.
- Mixed transactions.
- Concurrent workloads.

Do not assume one benchmark represents all database performance.

---

# 11. Benchmarking Tools — Your Laboratory Equipment 🧰

We will use several tools.

## 11.1 Sysbench

Sysbench

Sysbench is a versatile benchmarking utility.

It can test:

- CPU.
- Memory.
- File I/O.
- Database workloads.

It is useful for controlled MySQL-oriented experiments.

Official project:

[Sysbench GitHub repository](https://github.com/akopytov/sysbench?utm_source=chatgpt.com)

## 11.2 mysqlslap

`mysqlslap` is a MySQL-provided benchmarking utility.

It can generate test workloads and simulate concurrent clients.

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

The generated SQL is useful for basic experiments.

It may not resemble your actual application workload.

## 11.3 YCSB

Yahoo Cloud Serving Benchmark

YCSB is a benchmarking framework commonly used to evaluate cloud-serving and database workloads.

It provides workload patterns such as:

- Read-heavy.
- Update-heavy.
- Read-modify-write.
- Mixed operations.

Official project:

[YCSB GitHub repository](https://github.com/brianfrankcooper/YCSB?utm_source=chatgpt.com)

## 11.4 Custom application benchmark

Sometimes the best benchmark is one that reproduces actual application behaviour.

For DHritii, this could simulate:

- Login.
- Course retrieval.
- Enrolment.
- Quiz submission.
- Learning-progress updates.

A realistic benchmark can reveal issues that generic database tests miss.

---

# 12. Setting Up a MySQL Benchmark Environment 💻

We will start with a controlled local environment.

## 12.1 Record MySQL version

```sql
SELECT VERSION();
```

## 12.2 Record important configuration

```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';

SHOW VARIABLES LIKE 'max_connections';

SHOW VARIABLES LIKE 'transaction_isolation';

SHOW VARIABLES LIKE 'autocommit';
```

## 12.3 Inspect hardware

Linux:

```bash
lscpu
```

```bash
free -h
```

```bash
lsblk
```

```bash
df -h
```

Windows PowerShell:

```powershell
Get-CimInstance Win32_Processor |
    Select-Object Name, NumberOfCores, NumberOfLogicalProcessors
```

```powershell
Get-CimInstance Win32_ComputerSystem |
    Select-Object TotalPhysicalMemory
```

## 12.4 Record environment information

Your report should identify:

- CPU model.
- RAM.
- Storage type.
- Operating system.
- MySQL version.
- Database configuration.
- Dataset size.

Without this information, comparing benchmark results becomes difficult.

---

# 13. Preparing a Representative Dataset 📦

A benchmark using ten records tells us very little about a large database workload.

We need representative data.

## 13.1 Create a benchmark database

```sql
CREATE DATABASE benchmark_lab;

USE benchmark_lab;
```

## 13.2 Create a table

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    email VARCHAR(150) NOT NULL,
    created_at DATETIME NOT NULL
);
```

## 13.3 Data-generation requirements

Your dataset should represent:

- Realistic record sizes.
- Expected column distributions.
- Realistic index cardinality.
- Expected data volume.
- Common access patterns.

Avoid using only repeated identical values.

That can produce unrealistic index selectivity and access behaviour.

## 13.4 Dataset sizes

You may test:

- Small dataset.
- Medium dataset.
- Larger dataset.

The exact sizes should fit available hardware.

On a modest laptop, start small and increase gradually.

Never assume a database needs millions of records for every useful experiment.

---

# 14. Controlled Experiments — Change One Variable at a Time 🧪

Suppose you want to evaluate whether an index improves a query.

You should not simultaneously change:

- Buffer-pool size.
- Storage configuration.
- Index design.
- Query structure.
- Connection count.

Otherwise, you cannot determine which change caused the result.

## 14.1 Establish a baseline

Record performance before the change.

## 14.2 Form a hypothesis

Example:

"An index on department_id will reduce the number of rows examined by the student lookup query."

## 14.3 Change one variable

```sql
CREATE INDEX idx_students_department
ON students(department_id);
```

## 14.4 Run the same workload

Keep the dataset and test conditions equivalent.

## 14.5 Compare results

Evaluate:

- Latency.
- Throughput.
- Rows examined.
- Query plan.
- CPU usage.
- Storage activity.
- Write overhead.

## 14.6 Interpret the outcome

Possible result:

- Read performance improved.
- Write performance became slower.
- Index storage increased.
- Overall application performance improved for a read-heavy workload.

This may be an acceptable trade-off.

The final decision depends on the target workload.

---

# 15. Warm Cache and Cold Cache — The Hidden Benchmark Variable 🧠

Imagine opening a book for the first time.

It takes time to find the page.

Later, you remember exactly where it is.

Database caching creates a similar effect.

InnoDB uses the buffer pool to cache frequently accessed database pages.

## 15.1 Warm-cache behaviour

The required pages are already present in memory.

## 15.2 Cold-cache behaviour

Required pages must be fetched from storage.

## 15.3 Conceptual flow

```text
               QUERY
                 |
                 v
           BUFFER POOL
            /       \
           /         \
          v           v
       PAGE HIT    PAGE MISS
          |           |
          v           v
       MEMORY      STORAGE
          |           |
          +-----+-----+
                |
                v
             RESULT
```

## 15.4 Why this matters

The same query may produce different latency under different cache states.

A benchmark must document whether it measures:

- Warm-cache behaviour.
- Cold-cache behaviour.
- A mixed production-like cache state.

Do not clear caches or restart production systems simply to create a benchmark condition.

For cold-cache experiments, use a disposable environment and a documented procedure.

---

# 16. Benchmark Validity — Avoid Fooling Yourself! 😵

A benchmark can be technically correct but still misleading.

Let's understand common mistakes.

## Mistake 1 — Different datasets

Comparing MySQL with 100,000 records against PostgreSQL with 10,000 records is not a fair comparison.

## Mistake 2 — Different workloads

A read-only benchmark cannot represent a mixed read/write application.

## Mistake 3 — Different hardware

A faster CPU or SSD can influence the outcome.

## Mistake 4 — Ignoring warm-up

The first run may behave differently from subsequent runs.

## Mistake 5 — Measuring only averages

Tail latency may reveal important problems.

## Mistake 6 — Too few repetitions

One run may be affected by background activity or random variation.

## Mistake 7 — Ignoring failed requests

A benchmark with many failed operations must not be presented as successful merely because successful operations were fast.

## Mistake 8 — Ignoring correctness

A database that returns incorrect results is not a performance winner.

## Mistake 9 — Comparing incompatible configurations

Database durability, isolation and replication settings can affect both performance and correctness.

## Mistake 10 — Ignoring the complete application path

The database may not be the actual bottleneck.

---

# 17. Performance Statistics — How Should We Interpret Results? 📈

Suppose you run a benchmark five times.

You obtain:

```text
RUN 1 = 1000 transactions/s
RUN 2 = 1050 transactions/s
RUN 3 = 980 transactions/s
RUN 4 = 1020 transactions/s
RUN 5 = 1010 transactions/s
```

The results vary.

This is normal in many real systems.

## 17.1 Arithmetic mean

Formula:

\[
Mean = \frac{\sum x_i}{n}
\]

For our example:

\[
Mean = \frac{1000+1050+980+1020+1010}{5}
\]

\[
Mean = 1012
\]

Average throughput is 1,012 transactions per second.

## 17.2 Median

Sort the observations:

```text
980, 1000, 1010, 1020, 1050
```

The middle value is:

\[
Median = 1010
\]

## 17.3 Standard deviation

Standard deviation describes how dispersed the measurements are around the mean.

A high standard deviation may indicate significant variability.

However, do not use standard deviation alone to judge benchmark quality.

Inspect the distribution and the underlying system behaviour.

## 17.4 Confidence and uncertainty

A benchmark result is an estimate based on observations.

Its uncertainty depends on:

- Sample size.
- Variability.
- Experimental design.
- Measurement accuracy.
- System stability.

Do not report a tiny performance improvement as conclusive if the measurement noise is larger than the observed difference.

---

# 18. Coordinated Omission — A Subtle Benchmarking Problem ⚠️

This is an important advanced concept.

Imagine that your benchmark tool sends a request.

The database becomes slow.

The benchmark tool waits for the response before sending another request.

During the slowdown, fewer requests are generated.

The benchmark may fail to capture the latency that a continuously arriving production workload would experience.

This can understate tail latency.

This issue is called coordinated omission.

## Conceptual illustration

```text
CONTINUOUS ARRIVAL MODEL

Request 1 ---->
Request 2 ---->
Request 3 ---->
Request 4 ---->
Request 5 ---->


WAIT-THEN-SEND MODEL

Request 1 ---->
       WAIT FOR RESPONSE
                 |
                 v
             Request 2
                 |
                 v
             Request 3
```

Benchmarking tools and workload models must be understood before interpreting their results.

Not every benchmark uses the same request-generation model.

---

# 19. Resource Analysis — Understand Why Performance Changes 🔬

A benchmark tells us what happened.

Resource analysis helps explain why.

## 19.1 CPU

Inspect CPU usage.

Linux:

```bash
top
```

Or:

```bash
htop
```

Questions:

- Is CPU saturated?
- Are expensive queries consuming CPU?
- Is concurrency creating contention?
- Are other processes competing for resources?

## 19.2 Memory

```bash
free -h
```

Investigate:

- Available memory.
- Swap usage.
- Memory pressure.
- Buffer-pool configuration.

## 19.3 Storage

```bash
iostat -xz 1
```

Investigate:

- Read latency.
- Write latency.
- Utilisation.
- Queue behaviour.
- Throughput.

## 19.4 Database status

```sql
SHOW GLOBAL STATUS;
```

Useful examples:

```sql
SHOW GLOBAL STATUS LIKE 'Threads_connected';

SHOW GLOBAL STATUS LIKE 'Threads_running';

SHOW GLOBAL STATUS LIKE 'Innodb_buffer_pool_reads';

SHOW GLOBAL STATUS LIKE 'Innodb_buffer_pool_read_requests';
```

These measurements provide clues about workload behaviour.

## 19.5 Important principle

A high resource utilisation number does not automatically mean a bottleneck.

You must connect the resource measurement to the observed workload and performance.

---

# 20. Query Plan Comparison — Understand What the Optimiser Chose 🔍

Suppose two database systems execute the same logical query.

Their optimisers may select different execution plans.

MySQL:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 10;
```

PostgreSQL:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 10;
```

The output formats differ.

The optimisers may choose different:

- Access paths.
- Join algorithms.
- Join orders.
- Index strategies.
- Aggregation strategies.

## 20.1 What should you compare?

- Estimated rows.
- Actual rows, when execution analysis is available.
- Index usage.
- Scan type.
- Join method.
- Sorting.
- Temporary structures.
- Execution time.

## 20.2 Important warning

Do not assume that an index must always be used.

A full table scan can be optimal when:

- The table is small.
- A large percentage of rows is required.
- Random index lookups are more expensive.
- Statistics indicate a scan is cheaper.

The goal is not maximum index usage.

The goal is an efficient execution plan for the actual workload.

---

# 21. Comparing MySQL and PostgreSQL Fairly ⚖️

Now we are ready to conduct an actual technology comparison.

## 21.1 Define the question

Bad question:

"Which database is faster?"

Better question:

"How do MySQL and PostgreSQL perform under our defined student-management workload with the same dataset, hardware and concurrency conditions?"

## 21.2 Define workload

Example:

| Operation | Workload share |
|---|---:|
| SELECT | 70% |
| INSERT | 15% |
| UPDATE | 10% |
| DELETE | 5% |

These are illustrative test proportions.

## 21.3 Define constraints

Both databases should use:

- Equivalent logical schema.
- Equivalent data volume.
- Equivalent hardware.
- Equivalent workload.
- Comparable durability requirements.
- Comparable transaction requirements.

Database-specific tuning may be necessary, but it must be documented.

## 21.4 Record measurements

| Metric | MySQL | PostgreSQL |
|---|---|---|
| Throughput | Measure | Measure |
| p50 latency | Measure | Measure |
| p95 latency | Measure | Measure |
| p99 latency | Measure | Measure |
| CPU usage | Measure | Measure |
| Memory usage | Measure | Measure |
| Storage activity | Measure | Measure |
| Error rate | Measure | Measure |

No performance result should be filled in until the experiment has actually been run.

## 21.5 Interpret the evidence

Possible conclusions:

- One system handles the target workload with lower latency.
- Another provides higher throughput.
- One requires more memory.
- One has better operational fit for the team.
- Performance is effectively equivalent within measurement uncertainty.

The winning technology depends on the actual requirements.

---

# 22. Benchmarking a Read-Heavy Workload 🟢

Consider a course catalogue.

Users frequently retrieve course information.

A simplified query:

```sql
SELECT
    course_id,
    course_name,
    category

FROM courses

WHERE category = 'CSE';
```

Measure:

- Query latency.
- Throughput.
- Rows examined.
- Index effectiveness.
- Cache behaviour.

Then test increasing concurrency.

Example test levels:

```text
10 clients
20 clients
40 clients
60 clients
80 clients
```

These are possible experimental levels, not recommended production settings.

Observe when latency begins increasing significantly.

---

# 23. Benchmarking a Write-Heavy Workload 🔴

Now consider student activity recording.

Every learning event generates a database write.

Example:

```sql
INSERT INTO student_activity (
    student_id,
    activity_type,
    created_at
)
VALUES (
    101,
    'LESSON_COMPLETED',
    CURRENT_TIMESTAMP
);
```

Measure:

- Insert throughput.
- Transaction latency.
- Commit behaviour.
- Index maintenance.
- Redo-log activity.
- Storage I/O.
- Error rate.

Then compare:

- Single-row inserts.
- Batch inserts.
- Different transaction sizes.

Be careful: batching changes transaction boundaries and can change durability and failure behaviour.

Compare equivalent correctness requirements.

---

# 24. Benchmarking Mixed Workloads 🟣

Real applications often combine operations.

Example:

```text
70% READ
15% INSERT
10% UPDATE
 5% DELETE
```

A mixed workload can reveal interactions that isolated tests miss.

For example:

- Reads may compete with writes for CPU.
- Index maintenance may affect write latency.
- Long transactions may increase lock contention.
- Storage activity may affect unrelated queries.

A database that performs well in a read-only benchmark may behave differently under a mixed workload.

---

# 25. Benchmark Results — Build an Evidence Report 🧾

Every experiment should produce a report.

## Recommended structure

### 1. Experiment identity

- Experiment name.
- Date.
- Database version.
- Hardware.
- Operating system.

### 2. Objective

What are you trying to determine?

### 3. Hypothesis

What do you expect to happen?

### 4. Workload

- Query types.
- Read/write ratio.
- Dataset.
- Concurrency.
- Duration.

### 5. Configuration

Document relevant database settings.

### 6. Measurements

- Throughput.
- Latency percentiles.
- Error rate.
- CPU.
- Memory.
- Storage.

### 7. Observations

Describe what actually happened.

### 8. Limitations

Identify what the experiment does not prove.

### 9. Conclusion

Explain whether the hypothesis was supported.

### 10. Next experiment

Identify the next useful investigation.

---

# 26. Practical Lab 01 — MySQL Baseline Benchmark 🧪

## Objective

Establish a reproducible performance baseline.

### Step 1

Record MySQL version:

```sql
SELECT VERSION();
```

### Step 2

Record hardware and operating-system information.

### Step 3

Create a representative test dataset.

### Step 4

Define a workload.

### Step 5

Run the benchmark.

Example:

```bash
mysqlslap \
  --host=127.0.0.1 \
  --user=benchmark_user \
  --password \
  --concurrency=5 \
  --iterations=3 \
  --number-of-queries=500 \
  --auto-generate-sql
```

### Step 6

Record:

- Execution time.
- Concurrency.
- Query count.
- Errors.
- System resource usage.

### Step 7

Repeat the test.

Compare variation between runs.

### Expected result

A documented MySQL baseline.

---

# 27. Practical Lab 02 — Index Performance Comparison 🧪

## Objective

Measure the effect of a suitable index.

### Step 1 — Create table

```sql
CREATE TABLE benchmark_students (
    student_id BIGINT PRIMARY KEY,
    department_id INT NOT NULL,
    student_name VARCHAR(100)
);
```

### Step 2 — Populate realistic test data

Use a reproducible generator.

### Step 3 — Run query without secondary index

```sql
EXPLAIN ANALYZE
SELECT *
FROM benchmark_students
WHERE department_id = 10;
```

### Step 4 — Add index

```sql
CREATE INDEX idx_department
ON benchmark_students(department_id);
```

### Step 5 — Repeat query

```sql
EXPLAIN ANALYZE
SELECT *
FROM benchmark_students
WHERE department_id = 10;
```

### Step 6 — Compare

- Actual time.
- Rows examined.
- Access path.
- Index usage.

Also evaluate the effect of index maintenance on INSERT and UPDATE workloads.

### Expected result

A measured index trade-off report.

---

# 28. Practical Lab 03 — Concurrency Scaling Experiment 🧪

## Objective

Observe how performance changes as concurrent clients increase.

Use a disposable test database.

Possible concurrency levels:

```text
5 clients
10 clients
20 clients
40 clients
```

Run equivalent workloads at each level.

Record:

- Throughput.
- Average latency.
- p95 latency.
- p99 latency.
- Error rate.
- CPU.
- Memory.
- Storage activity.

Create a graph showing concurrency against latency and throughput.

### Expected result

Identify the approximate region where increasing concurrency stops producing useful throughput gains or causes unacceptable latency.

---

# 29. Practical Lab 04 — Read versus Write Workload 🧪

Run two experiments.

### Experiment A

Read-heavy workload.

### Experiment B

Write-heavy workload.

Keep the dataset and hardware consistent.

Compare:

- Throughput.
- Latency.
- CPU.
- Storage writes.
- Index maintenance.
- Transaction behaviour.

Explain why the results differ.

### Expected result

A workload-specific performance comparison.

---

# 30. Practical Lab 05 — MySQL versus PostgreSQL Comparison 🧪

## Objective

Build a fair relational database comparison.

### Requirements

- Same logical dataset.
- Same hardware.
- Equivalent schema.
- Equivalent query semantics.
- Equivalent durability expectations.
- Same concurrency levels.
- Repeated benchmark runs.

### Measure

| Category | Measurement |
|---|---|
| Throughput | Transactions per second |
| Latency | p50, p95, p99 |
| Errors | Failed operations |
| CPU | Processor consumption |
| Memory | RAM usage |
| Storage | I/O activity |
| Correctness | Result validation |

### Final question

Which database better satisfies the defined workload and operational requirements?

Do not answer until the evidence has been collected.

---

# 31. Advanced Engineering Challenge — The Benchmark Detective 🕵️‍♂️

A team provides the following hypothetical report:

```text
DATABASE A

Average latency: 20 ms
Throughput: 800 transactions/s

DATABASE B

Average latency: 30 ms
Throughput: 1100 transactions/s
```

They conclude that Database B is better.

Your task is to challenge that conclusion.

Ask:

1. Were both databases tested with the same workload?
2. Was concurrency equivalent?
3. Were datasets equivalent?
4. Were durability settings comparable?
5. What were the p95 and p99 values?
6. What was the error rate?
7. How much CPU and memory were consumed?
8. Were the measurements repeated?
9. Were the systems equally tuned?
10. Did both databases return correct results?

The numbers are illustrative.

They are not real measurements.

The goal is to recognise missing evidence.

---

# 32. DHritii Performance Evaluation Case Study 🧩

Let's imagine DHritii receives growing usage.

It must support:

- Login.
- Course retrieval.
- Quiz submission.
- Learning progress.
- Semantic search.
- Analytics.

We need to evaluate its data infrastructure.

## Step 1 — Define workload

Separate the operations.

| Feature | Workload type |
|---|---|
| Login | Read-heavy transactional |
| Course retrieval | Read-heavy |
| Quiz submission | Transactional write |
| Progress updates | Mixed transactional |
| Semantic search | Vector retrieval |
| Analytics | Analytical |

## Step 2 — Define performance objectives

Possible objectives:

- Interactive API latency.
- Transaction throughput.
- Search response time.
- Analytical query duration.
- Acceptable error rate.

Actual target values must be established from product requirements.

## Step 3 — Design experiments

Test:

- MySQL transactional workloads.
- Redis caching where justified.
- PostgreSQL vector search versus Qdrant where relevant.
- Analytical workloads using appropriate candidates.

## Step 4 — Collect evidence

Record:

- Latency.
- Throughput.
- Resource consumption.
- Correctness.
- Operational complexity.

## Step 5 — Make architecture decisions

Choose technologies based on evidence and requirements.

Do not introduce specialised databases just because they exist.

---

# 33. Common Benchmarking Mistakes 🚨

| Mistake | Better engineering approach |
|---|---|
| Testing only one query | Test representative workload patterns |
| Measuring only averages | Include latency percentiles |
| Ignoring errors | Record success and failure rates |
| Using tiny datasets | Use representative data volumes |
| Changing multiple settings | Change controlled variables |
| Ignoring cache state | Document cache conditions |
| Running one test | Repeat measurements |
| Comparing different hardware | Use equivalent environments |
| Ignoring resource usage | Collect CPU, RAM and I/O |
| Ignoring correctness | Validate results |
| Trusting marketing benchmarks | Reproduce relevant tests |
| Treating synthetic workloads as production | Validate against application behaviour |

---

# 34. AKTU and GATE Preparation 🎓

## Important conceptual questions

1. Define database performance evaluation.
2. Differentiate latency and throughput.
3. Explain p50, p95 and p99.
4. Differentiate concurrency and parallelism.
5. State Little's Law.
6. Explain workload modelling.
7. Differentiate read-heavy and write-heavy workloads.
8. What is database benchmarking?
9. Explain controlled experiments.
10. Why are representative datasets important?
11. Explain warm-cache and cold-cache behaviour.
12. What is coordinated omission?
13. Why is benchmark repetition important?
14. Explain the role of EXPLAIN in query evaluation.
15. Why must correctness be verified during benchmarking?
16. Explain resource bottleneck analysis.
17. Differentiate OLTP and OLAP workloads.
18. Why can more concurrency reduce performance?

## Numerical practice

### Question 1

A database completes 2,000 transactions in 20 seconds.

Calculate throughput.

\[
Throughput = \frac{2000}{20}
\]

\[
=100\ transactions/second
\]

### Question 2

A system completes 500 requests per second with an average response time of 0.2 seconds.

Using Little's Law:

\[
L = 500 \times 0.2
\]

\[
L=100
\]

Average concurrency is 100 requests.

### Question 3

Five benchmark runs produce:

```text
100, 110, 90, 105, 95
```

Calculate the mean.

\[
Mean = \frac{100+110+90+105+95}{5}
\]

\[
Mean = 100
\]

The average result is 100 in the measured throughput unit.

---

# 35. Module 02 Mastery Checklist 🏆

## Performance foundations

- [ ] Explain latency.
- [ ] Explain throughput.
- [ ] Explain concurrency.
- [ ] Understand parallelism.
- [ ] Apply Little's Law.
- [ ] Explain tail latency.
- [ ] Interpret p50, p95 and p99.

## Workload modelling

- [ ] Identify read-heavy workloads.
- [ ] Identify write-heavy workloads.
- [ ] Identify mixed workloads.
- [ ] Understand OLTP and OLAP.
- [ ] Understand access distribution.
- [ ] Define representative datasets.

## Benchmarking

- [ ] Understand benchmark design.
- [ ] Use mysqlslap.
- [ ] Understand Sysbench.
- [ ] Understand YCSB.
- [ ] Establish a baseline.
- [ ] Repeat experiments.
- [ ] Record benchmark conditions.
- [ ] Understand coordinated omission.

## Resource analysis

- [ ] Inspect CPU.
- [ ] Inspect memory.
- [ ] Inspect storage I/O.
- [ ] Interpret MySQL status.
- [ ] Understand buffer-pool effects.
- [ ] Interpret query plans.

## Comparative evaluation

- [ ] Compare MySQL and PostgreSQL fairly.
- [ ] Compare read and write workloads.
- [ ] Evaluate concurrency scaling.
- [ ] Identify performance trade-offs.
- [ ] Distinguish measured results from assumptions.
- [ ] Prepare a benchmark report.

## Capstone preparation

- [ ] Define a DHritii workload.
- [ ] Establish performance objectives.
- [ ] Design representative experiments.
- [ ] Collect evidence.
- [ ] Interpret results.
- [ ] Document limitations.

---

# 36. Knowledge Bridge — Module 03 Is Next 🌉

We have learned how to measure performance.

We can now define workloads, establish baselines, conduct benchmarks and compare results.

But performance is only one part of database evaluation.

Imagine two database systems.

One gives you extremely low latency.

The other provides stronger consistency guarantees for your particular workload.

Which one should you choose?

That question takes us into distributed database engineering.

Our next module will examine:

- Transactions.
- Consistency models.
- Replication.
- Sharding.
- Distributed systems.
- CAP theorem.
- PACELC.
- Distributed transactions.
- Scalability.
- Failure trade-offs.

## Next Module

**MySQL L4 — Module 03: Consistency, Transactions, Scalability and Distributed Database Trade-offs.**

---

# 37. Final Engineering Lesson 💡

A benchmark is not a competition to produce the biggest number.

It is an experiment designed to answer a specific engineering question.

A trustworthy engineer defines the workload, controls the conditions, measures the system, repeats the experiment, validates correctness and reports limitations honestly.

**Never confuse a benchmark result with universal database superiority.** 🧠

**MySQL L4 — Module 02: Learning material complete.** 🏁

Practical mastery remains pending completion of the benchmarking laboratories and a reproducible comparative evaluation report.
