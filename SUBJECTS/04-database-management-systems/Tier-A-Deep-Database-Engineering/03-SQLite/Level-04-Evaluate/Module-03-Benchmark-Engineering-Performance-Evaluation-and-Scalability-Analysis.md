# SQLite L4 — Evaluate ⚖️
## Module 03 — Benchmark Engineering, Performance Evaluation and Scalability Analysis 📊

**Suggested filename:** `03-benchmark-engineering-performance-evaluation-and-scalability-analysis.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L4 — Evaluate ⚖️  
**Technologies:** SQLite, PostgreSQL and MySQL 🗄️  
**Prerequisites:** SQLite L1–L3 and SQLite L4 Modules 01–02 📚

---

# 1. Welcome to the Database Performance Laboratory 🔬

Imagine three database companies make the following claims. 😎

```text
DATABASE A:
Our database is extremely fast!

DATABASE B:
Our database handles millions of operations!

DATABASE C:
Our database has industry-leading performance!
```

All three sound impressive. 😂

But you are an engineer.

You ask:

- Which workload was tested?
- What hardware was used?
- How large was the dataset?
- How many concurrent clients participated?
- Was the database using indexes?
- Was the data already cached?
- Was the test repeated?
- What were the p95 and p99 latencies?
- Were failures counted?
- Were results reproducible?

Without these answers, performance claims are incomplete.

**Benchmark engineering is the discipline of measuring system performance under controlled, documented and representative workloads.** 🧠

## Our Mission 🎯

By the end of this module, you should be able to:

1. Understand database benchmarking.
2. Distinguish latency and throughput.
3. Understand performance percentiles.
4. Design representative workloads.
5. Measure read and write performance.
6. Measure transaction performance.
7. Compare database configurations.
8. Identify performance bottlenecks.
9. Evaluate scalability.
10. Build a practical database benchmarking framework.

---

# 2. What Is a Benchmark? 🧪

A benchmark is a controlled experiment used to measure and compare the performance of a system.

Imagine two students run 100 metres. 🏃

Student A finishes in 14 seconds.

Student B finishes in 12 seconds.

Who is faster?

Student B.

But suppose Student A ran on a muddy track and Student B ran on a smooth track.

Now the comparison is not fair.

Database benchmarking has the same problem.

If two databases are tested using different hardware, different datasets and different workloads, the results may not be directly comparable.

## 2.1 Benchmarking Visualisation

```text
              PERFORMANCE QUESTION
                       |
                       v
                DESIGN EXPERIMENT
                       |
                       v
                CONTROL VARIABLES
                       |
                       v
                RUN WORKLOAD
                       |
                       v
                COLLECT METRICS
                       |
                       v
                ANALYSE RESULTS
                       |
                       v
               ENGINEERING DECISION
```

## 2.2 Example

Suppose we want to compare SQLite and PostgreSQL for student-record retrieval.

We should try to keep these factors controlled:

- Same logical dataset.
- Same query semantics.
- Same result correctness.
- Same hardware.
- Comparable index design.
- Documented database configurations.
- Comparable measurement methodology.

The goal is not to make the databases internally identical.

The goal is to create a fair experiment that reflects the actual application requirement.

---

# 3. Three Types of Benchmarking 🎯

Not every benchmark measures the same thing.

Let's understand three important categories.

## 3.1 Microbenchmarking 🔬

A microbenchmark measures a small operation.

Examples:

- One indexed lookup.
- One INSERT.
- One UPDATE.
- One transaction commit.

Imagine testing the time required to insert one record.

```sql
INSERT INTO students(name)
VALUES ('Aman');
```

A microbenchmark helps investigate a specific operation.

However, it may not represent complete application performance.

## 3.2 Macrobenchmarking 🏗️

A macrobenchmark evaluates a larger system behaviour.

Examples:

- Complete student registration.
- User login and profile retrieval.
- Course enrolment.
- Application startup.
- Backup and restore.

It measures more of the actual application workflow.

## 3.3 Application-Level Benchmarking 🌐

This evaluates database performance through the application.

For example:

```text
USER REQUEST
     |
     v
APPLICATION API
     |
     v
BUSINESS LOGIC
     |
     v
DATABASE DRIVER
     |
     v
DATABASE
     |
     v
RESULT
```

This measures the complete request path.

It may include:

- Application processing.
- Network communication.
- Connection management.
- SQL execution.
- Result conversion.

Therefore, application-level latency is not identical to database-engine execution time.

## Comparison

| Benchmark type | What it measures | Example |
|---|---|---|
| Microbenchmark | Small operation | Single INSERT |
| Macrobenchmark | Larger workflow | Complete registration |
| Application-level | Full request path | HTTP request to database response |

---

# 4. The Five Important Performance Metrics 📊

We will now understand the measurements used throughout this module.

## 4.1 Latency — How Long Did One Operation Take? ⏱️

Latency is the time taken by an operation to complete.

Imagine you click a button.

The request starts at:

```text
10:00:00.000
```

It finishes at:

```text
10:00:00.050
```

Latency:

```text
50 milliseconds
```

Lower latency generally means faster individual responses.

### Important Units

| Unit | Meaning |
|---|---|
| ns | Nanosecond |
| µs | Microsecond |
| ms | Millisecond |
| s | Second |

Conversion:

```text
1 second = 1,000 milliseconds

1 millisecond = 1,000 microseconds

1 microsecond = 1,000 nanoseconds
```

## 4.2 Throughput — How Much Work Is Completed? 🚀

Throughput measures completed work per unit of time.

Example:

```text
Database completes 500 operations
in one second.
```

Throughput:

```text
500 operations/second
```

Another example:

A database completes 10,000 transactions in 20 seconds.

```text
Throughput =
10,000 / 20

= 500 transactions/second
```

Remember:

Operations and transactions are not necessarily the same thing.

A transaction may contain multiple SQL statements.

## 4.3 Average Latency

Suppose five queries take:

```text
10 ms
20 ms
30 ms
40 ms
100 ms
```

Average:

```text
(10 + 20 + 30 + 40 + 100) / 5

= 40 ms
```

Average is useful, but it can hide unusually slow requests.

## 4.4 Median Latency — p50

Sort the measurements:

```text
10, 20, 30, 40, 100
```

The middle value is:

```text
p50 = 30 ms
```

The median represents the central observation.

## 4.5 p95 and p99 Latency

These percentiles help us understand slow requests.

- p95: approximately 95% of observations are at or below this latency.
- p99: approximately 99% of observations are at or below this latency.

Example:

```text
p50 = 20 ms
p95 = 80 ms
p99 = 300 ms
```

Most requests are relatively fast, but the slowest fraction takes significantly longer.

This is called tail latency.

### Visualisation

```text
FASTEST                                  SLOWEST
   |                                        |
   v                                        v

10ms ---- 20ms ---- 40ms ---- 80ms ---- 300ms
            |                    |          |
           p50                  p95        p99
```

Percentiles must be calculated using a documented method, especially when sample counts are small.

## 4.6 CPU and Memory Utilisation

A database may be slow because it is waiting for storage, but it may also be limited by CPU or memory.

Monitor:

- CPU utilisation.
- Resident memory.
- Buffer-cache behaviour.
- Disk reads.
- Disk writes.
- Context switches.

## 4.7 Storage I/O

Database performance is affected by storage activity.

Measure:

- Read operations.
- Write operations.
- Bytes read.
- Bytes written.
- I/O latency.
- Synchronisation behaviour.

A database that frequently reads from slow storage may behave differently from one whose working set fits in memory.

---

# 5. Latency vs Throughput — Understand the Difference ⚖️

This is one of the most commonly misunderstood concepts.

Imagine a restaurant. 🍕

### Latency

How long does one customer wait for their pizza?

### Throughput

How many pizzas can the restaurant complete per hour?

A restaurant may prepare many pizzas per hour but still make individual customers wait.

Database systems can behave similarly.

| Scenario | Latency | Throughput |
|---|---|---|
| One fast request | Low | May be low overall |
| Many requests completed efficiently | Potentially low | High |
| Overloaded system | Often high | May stop increasing |
| Excessive contention | High | May decrease |

## Little's Law

Little's Law relates:

- Average number of requests in the system.
- Throughput.
- Average time spent in the system.

Formula:

```text
L = λ × W
```

Where:

- L = Average number of items in the system.
- λ = Average arrival/completion rate under stable conditions.
- W = Average time in the system.

Example:

Suppose a stable system completes 100 requests per second.

Average time in the system is 0.2 seconds.

```text
L = 100 × 0.2

L = 20
```

Approximately 20 requests are in the system on average.

Little's Law is useful for understanding queueing and concurrency.

It does not independently predict maximum database capacity.

---

# 6. Designing a Fair Benchmark ⚖️

Now let's design a proper database experiment.

Imagine we want to compare SQLite, PostgreSQL and MySQL.

We need a consistent process.

## 6.1 Define the Objective

Bad objective:

```text
Find the fastest database.
```

Better objective:

```text
Compare transaction latency and throughput
for a student-record workload under
documented concurrency conditions.
```

The second objective is measurable.

## 6.2 Define the Workload

Specify:

- Dataset size.
- Read/write ratio.
- Query types.
- Transaction boundaries.
- Number of clients.
- Operation frequency.
- Expected results.

## 6.3 Control the Environment

Record:

- CPU.
- RAM.
- Storage device.
- Operating system.
- Database version.
- Driver version.
- Database configuration.
- Background processes.

## 6.4 Warm-Up

Before collecting official measurements, execute representative operations to allow the application and database to reach a more stable state.

Warm-up can influence:

- Operating-system caches.
- Database caches.
- Query-plan preparation.
- Connection setup.
- Filesystem behaviour.

Do not confuse warm-cache and cold-cache tests.

## 6.5 Repeat Experiments

One measurement is not enough.

Perform repeated runs.

Calculate:

- Median.
- Percentiles.
- Average.
- Variability.

Record outliers rather than silently removing inconvenient measurements.

## 6.6 Verify Correctness

A benchmark that produces incorrect results is not a successful benchmark.

Check:

- Record counts.
- Data integrity.
- Transaction completion.
- Duplicate records.
- Failed operations.
- Expected final state.

---

# 7. Benchmark Types for Database Systems 🧪

## 7.1 Read Benchmark 📖

Measures data retrieval performance.

Example:

```sql
SELECT *
FROM students
WHERE id = 101;
```

Important measurements:

- Query latency.
- Throughput.
- CPU usage.
- Cache behaviour.

## 7.2 Write Benchmark ✍️

Measures insertion and update performance.

Example:

```sql
INSERT INTO students(name, department)
VALUES ('Aman', 'CSE');
```

Important measurements:

- Write latency.
- Commit latency.
- Throughput.
- Storage I/O.
- Lock contention.

## 7.3 Transaction Benchmark 🔐

Measures complete transaction execution.

Example:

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

Measure the complete transaction, not only the two UPDATE statements.

## 7.4 Mixed Workload Benchmark 🔄

Combines read and write operations.

Example:

```text
80% reads
20% writes
```

This is an illustrative workload.

The ratio should reflect the actual application.

## 7.5 Concurrency Benchmark 👥

Tests how a database behaves when several clients operate concurrently.

Important measurements:

- Throughput.
- Latency.
- Error rate.
- Lock waits.
- Transaction duration.

For SQLite, concurrency experiments must account for its single-writer-per-database-file model.

## 7.6 Recovery Benchmark 🛡️

Measures recovery-related operations.

Examples:

- Backup duration.
- Restore duration.
- Integrity-check duration.
- Recovery time after simulated failure.

These measurements are different from ordinary query benchmarks.

---

# 8. Building Our First Benchmarking Tool with Python 🐍

Let's implement a simple benchmarking utility.

We will use SQLite first because it is easy to run locally.

Later, the same benchmarking methodology can be adapted to PostgreSQL and MySQL.

## 8.1 Project Setup

Create:

```text
sqlite-benchmark-lab/
│
├── benchmark.py
├── database.py
└── benchmark-results/
```

## 8.2 Create the Database

Create `database.py`.

```python
import sqlite3


def create_database(path="benchmark.db"):
    connection = sqlite3.connect(path)

    connection.execute("""
    CREATE TABLE IF NOT EXISTS students (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        department TEXT NOT NULL
    )
    """)

    connection.commit()
    connection.close()


if __name__ == "__main__":
    create_database()
```

## 8.3 Build the Benchmark Utility

Create `benchmark.py`.

```python
import sqlite3
import time
import statistics
from pathlib import Path


DATABASE = Path("benchmark.db")


def setup_database():
    connection = sqlite3.connect(DATABASE)

    connection.execute("""
    CREATE TABLE IF NOT EXISTS students (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        department TEXT NOT NULL
    )
    """)

    connection.commit()

    connection.close()


def benchmark_reads(iterations=1000):
    connection = sqlite3.connect(DATABASE)

    samples = []

    for student_id in range(1, iterations + 1):
        start = time.perf_counter_ns()

        connection.execute(
            "SELECT id, name FROM students WHERE id = ?",
            (student_id,)
        ).fetchone()

        end = time.perf_counter_ns()

        samples.append(end - start)

    connection.close()

    samples_ms = [
        value / 1_000_000
        for value in samples
    ]

    return {
        "operations": iterations,
        "median_ms": statistics.median(samples_ms),
        "mean_ms": statistics.mean(samples_ms),
        "min_ms": min(samples_ms),
        "max_ms": max(samples_ms),
    }


if __name__ == "__main__":
    setup_database()

    results = benchmark_reads()

    for name, value in results.items():
        print(name, value)
```

This is a basic educational benchmark.

Because the example does not populate the database, most queries may return no rows.

Before treating it as a meaningful database benchmark, populate representative data and verify the expected result for each query.

Also note that measured time includes Python and driver overhead.

## 8.4 Why Use `perf_counter_ns()`?

Python offers different timing functions.

`time.perf_counter_ns()` provides a high-resolution monotonic performance counter.

It is suitable for measuring elapsed durations.

A monotonic clock does not move backwards due to normal system-clock adjustments.

---

# 9. Improve the Benchmark — Add Representative Data 🧪

A benchmark without realistic data can be misleading.

Let's insert sample records.

```python
import sqlite3


def populate_database(path="benchmark.db"):
    connection = sqlite3.connect(path)

    rows = [
        (
            f"Student {student_id}",
            "CSE" if student_id % 2 == 0 else "IT"
        )
        for student_id in range(1, 10001)
    ]

    connection.executemany("""
    INSERT OR REPLACE INTO students(
        id,
        name,
        department
    )
    VALUES (?, ?, ?)
    """, [
        (student_id, name, department)
        for student_id, (name, department)
        in enumerate(rows, start=1)
    ])

    connection.commit()
    connection.close()


if __name__ == "__main__":
    populate_database()
```

Now the benchmark can query actual rows.

However, remember that a 10,000-record dataset is only one workload size.

You should also test larger datasets if the application requires them.

---

# 10. Measuring Percentiles Correctly 📊

Let's calculate p50, p95 and p99.

Python provides percentile calculations through several libraries.

For a simple educational implementation:

```python
import math


def percentile(values, percentile_value):
    if not values:
        raise ValueError("No measurements")

    ordered = sorted(values)

    position = (
        percentile_value / 100
    ) * (len(ordered) - 1)

    lower = math.floor(position)
    upper = math.ceil(position)

    if lower == upper:
        return ordered[lower]

    fraction = position - lower

    return (
        ordered[lower] * (1 - fraction)
        + ordered[upper] * fraction
    )


samples = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100]

print("p50:", percentile(samples, 50))
print("p95:", percentile(samples, 95))
print("p99:", percentile(samples, 99))
```

This uses linear interpolation between adjacent sorted observations.

Different benchmarking tools may use different percentile definitions.

Always document the method.

---

# 11. Database Index Benchmarking 🔎

Indexes can dramatically change query behaviour.

Let's test two conditions.

### Condition A — No Index

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

### Condition B — Index Created

```sql
CREATE INDEX idx_students_department
ON students(department);
```

Then repeat the query.

Inspect SQLite's plan:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

Compare:

- Query plan.
- Execution time.
- Database size.
- Insert performance.

## Important Lesson

An index may improve reads but add overhead to writes.

Therefore, a proper benchmark should include both read and write effects.

Do not measure only the query that benefits from the index.

---

# 12. Transaction Batching Benchmark 🔐

Consider two approaches.

## Approach A — Individual Transactions

```python
for student in students:
    connection.execute(
        "INSERT INTO students(name, department) VALUES (?, ?)",
        student
    )
    connection.commit()
```

## Approach B — Batched Transaction

```python
connection.execute("BEGIN")

for student in students:
    connection.execute(
        "INSERT INTO students(name, department) VALUES (?, ?)",
        student
    )

connection.commit()
```

The second approach reduces the number of transaction commits.

This can improve performance in many workloads.

But it changes transaction size and failure behaviour.

If a large batch fails, the entire transaction may need to be retried.

For production systems, choose batch size according to:

- Memory.
- Transaction duration.
- Lock contention.
- Failure recovery.
- Data integrity.

---

# 13. Benchmarking SQLite WAL vs Rollback Journal 🔄

SQLite supports different journal modes.

Two important modes are:

- DELETE journal mode.
- WAL mode.

You can inspect the current mode:

```sql
PRAGMA journal_mode;
```

Set rollback-journal mode:

```sql
PRAGMA journal_mode = DELETE;
```

Set WAL mode:

```sql
PRAGMA journal_mode = WAL;
```

Now benchmark:

- Read performance.
- Write performance.
- Concurrent reader behaviour.
- Write contention.
- Checkpoint activity.
- WAL growth.

Do not assume WAL is faster for every workload.

Its benefits and costs depend on the access pattern, storage and configuration.

---

# 14. Comparing SQLite, PostgreSQL and MySQL Benchmarks ⚔️

Now we move to cross-database evaluation.

Use the same logical application workload.

Example:

```text
Workload:
Student management.

Dataset:
100,000 student records.

Operations:
80% reads.
20% writes.

Queries:
Primary-key lookup.
Department lookup.
Record insertion.
Record update.

Environment:
Same physical machine.
Documented database versions.
Documented configurations.
```

The dataset size and ratios are illustrative benchmark inputs.

## Tools

### SQLite

- Python `sqlite3`.
- SQLite CLI.
- `EXPLAIN QUERY PLAN`.
- Application-level benchmark scripts.

### PostgreSQL

- `pgbench`.
- `EXPLAIN ANALYZE`.
- Application-level benchmark scripts.

### MySQL

- `sysbench`.
- `EXPLAIN ANALYZE` in supported versions.
- Application-level benchmark scripts.

## Important Comparability Rules

1. Use equivalent logical data.
2. Compare equivalent transaction semantics.
3. Document durability settings.
4. Document indexes.
5. Document connection management.
6. Record the exact database versions.
7. Separate database-only and application-level measurements.
8. Verify result correctness.
9. Repeat tests.
10. Report all relevant failures.

A benchmark that disables durability for one database but not another is not a fair comparison for a durability-sensitive workload.

---

# 15. Scalability — What Happens When the Workload Grows? 📈

Now imagine your application starts with 100 users.

Later it grows to 10,000 users.

Will performance remain the same?

Not necessarily.

Scalability analysis studies how system behaviour changes as workload or resource demand increases.

## 15.1 Dataset Scalability

Test different dataset sizes:

```text
10,000 records
100,000 records
1,000,000 records
```

Observe:

- Query latency.
- Storage consumption.
- Index size.
- Memory usage.
- Write performance.

## 15.2 Concurrency Scalability

Increase simultaneous clients:

```text
1 client
2 clients
4 clients
8 clients
16 clients
```

Measure:

- Throughput.
- Latency.
- Errors.
- Lock waits.
- Resource utilisation.

For SQLite, increasing concurrent writers may expose contention because only one write transaction can proceed at a time per database file.

## 15.3 Workload Scalability

Increase the operation rate.

Example:

```text
100 operations/sec
200 operations/sec
400 operations/sec
800 operations/sec
```

Observe whether throughput increases proportionally.

If latency grows rapidly while throughput stops improving, the system may be approaching a capacity bottleneck.

---

# 16. The Performance Knee — When Growth Stops Helping 📉

Imagine increasing the number of concurrent clients.

At first, throughput increases.

Eventually, resources become saturated.

Throughput may stop increasing, while latency rises.

This transition is often called the performance knee.

```text
THROUGHPUT
    ^
    |
    |             ___________
    |          __/
    |       __/
    |    __/
    | __/
    +--------------------------> LOAD
                  ^
                  |
             PERFORMANCE KNEE
```

This is a conceptual illustration, not measured benchmark data.

The performance knee can indicate that the system is approaching a bottleneck.

Potential causes:

- CPU saturation.
- Disk I/O saturation.
- Lock contention.
- Connection limits.
- Memory pressure.
- Query-plan inefficiency.

---

# 17. Benchmarking and Bottleneck Identification 🔍

A bottleneck is a resource or component that limits overall performance.

Imagine a road with five lanes narrowing into one lane.

Even if the first four lanes are wide, traffic slows at the narrow point.

Database systems have similar bottlenecks.

## 17.1 CPU Bottleneck

Possible indicators:

- High CPU utilisation.
- Expensive expressions.
- Complex queries.
- Inefficient joins.
- Excessive application processing.

## 17.2 Memory Bottleneck

Possible indicators:

- Memory pressure.
- Frequent cache misses.
- Large working sets.
- Excessive temporary memory requirements.

## 17.3 Storage Bottleneck

Possible indicators:

- High I/O latency.
- Frequent physical reads.
- Slow synchronisation.
- Storage saturation.

## 17.4 Locking Bottleneck

Possible indicators:

- Busy errors.
- Lock waits.
- Long transactions.
- Deadlocks in systems that support such behaviour.

## 17.5 Network Bottleneck

Especially relevant to client-server databases.

Possible indicators:

- High network latency.
- Connection delays.
- Large result transfers.
- Network congestion.

---

# 18. Coordinated Omission — A Subtle Benchmarking Problem 🧠

This is an advanced concept.

Imagine a benchmark client sends requests one after another.

A request takes one second instead of ten milliseconds.

The client waits for that request to finish before sending the next.

During that slow period, no additional requests are generated.

The benchmark may fail to represent the latency that users would experience under a continuously arriving workload.

This measurement distortion is related to coordinated omission.

## Simple Visualisation

```text
EXPECTED ARRIVALS:

R1 ---- R2 ---- R3 ---- R4 ---- R5
          |
          v
       SLOW R2
          |
          v
     QUEUE BUILDS UP


CLOSED-LOOP BENCHMARK:

R1
 |
 v
R2
 |
 v
R3
```

A closed-loop benchmark waits for responses before issuing further work.

An open-loop benchmark schedules arrivals independently of completion, which can reveal queueing and tail-latency behaviour under sustained arrival rates.

Neither method is automatically correct for every workload.

Choose a model that represents the application.

---

# 19. Benchmark Reproducibility — Can Someone Repeat Your Results? 🔁

A good benchmark should be reproducible.

Another engineer should be able to understand how you produced the results.

Record:

```text
Benchmark ID:
Date:
Operating system:
CPU:
RAM:
Storage:
Database version:
Driver version:
Dataset size:
Read/write ratio:
Concurrency:
Journal mode:
Durability settings:
Index configuration:
Warm-up procedure:
Measurement duration:
Number of repetitions:
Percentile method:
```

Also preserve:

- Benchmark scripts.
- Configuration files.
- Raw measurements.
- Logs.
- Database schema.
- Dataset-generation procedure.

Do not publish only the final chart.

Preserve the evidence behind it.

---

# 20. Practical Capstone — Database Benchmark Engineering Lab 🏗️

Now we build the integrated project.

## Project Name

**Database Benchmark and Scalability Evaluation Lab**

## Objective

Create a reusable benchmarking framework that evaluates database performance under documented workloads.

## Architecture

```text
             DATABASE BENCHMARK LAB
                       |
          +------------+------------+
          |            |            |
          v            v            v
       DATASET      WORKLOAD     DATABASE
      GENERATOR     GENERATOR    CONNECTORS
          |            |            |
          +------------+------------+
                       |
                       v
                 BENCHMARK RUNNER
                       |
                       v
                METRICS COLLECTOR
                       |
             +---------+---------+
             |         |         |
             v         v         v
           LATENCY  THROUGHPUT  ERRORS
             |         |         |
             +---------+---------+
                       |
                       v
                RESULT ANALYSER
                       |
                       v
                REPORT GENERATOR
```

## 20.1 Suggested Repository Structure

```text
database-benchmark-lab/
│
├── README.md
├── pyproject.toml
│
├── config/
│   ├── sqlite.yaml
│   ├── postgresql.yaml
│   └── mysql.yaml
│
├── datasets/
│   ├── generate_students.py
│   └── schema.sql
│
├── workloads/
│   ├── read_workload.py
│   ├── write_workload.py
│   ├── mixed_workload.py
│   └── transaction_workload.py
│
├── benchmarks/
│   ├── runner.py
│   ├── timing.py
│   ├── statistics.py
│   └── concurrency.py
│
├── connectors/
│   ├── sqlite_connector.py
│   ├── postgres_connector.py
│   └── mysql_connector.py
│
├── analysis/
│   ├── latency.py
│   ├── throughput.py
│   ├── scalability.py
│   └── bottlenecks.py
│
├── results/
│
├── reports/
│
└── tests/
```

## 20.2 Required Features

### Feature A — Dataset Generator

Generate repeatable datasets.

Support:

- Student records.
- Course records.
- Attendance records.
- Examination results.

### Feature B — Workload Generator

Support:

- Read workloads.
- Write workloads.
- Mixed workloads.
- Transaction workloads.

### Feature C — Timing Engine

Collect:

- Operation duration.
- Transaction duration.
- Total benchmark duration.

### Feature D — Statistics Engine

Calculate:

- Minimum.
- Maximum.
- Mean.
- Median.
- p95.
- p99.

### Feature E — Throughput Engine

Calculate:

- Operations per second.
- Transactions per second.
- Successful operations.
- Failed operations.

### Feature F — Scalability Engine

Run tests with different:

- Dataset sizes.
- Concurrency levels.
- Workload intensities.

### Feature G — Report Generator

Produce a report containing:

- Hardware.
- Software versions.
- Configuration.
- Workload.
- Results.
- Charts.
- Limitations.
- Engineering observations.

---

# 21. Performance Evaluation Report Template 📄

Create:

`reports/performance-evaluation-report.md`

```text
DATABASE PERFORMANCE EVALUATION

1. OBJECTIVE

What are we trying to measure?

2. ENVIRONMENT

CPU:
RAM:
Storage:
Operating system:

3. DATABASE DETAILS

Database:
Version:
Driver:
Configuration:

4. DATASET

Record count:
Dataset size:
Index configuration:

5. WORKLOAD

Read percentage:
Write percentage:
Transaction pattern:
Concurrency:

6. METHODOLOGY

Warm-up:
Measurement duration:
Repetitions:
Timing method:

7. RESULTS

Mean latency:
Median latency:
p95:
p99:
Throughput:
Error count:

8. RESOURCE UTILISATION

CPU:
Memory:
Disk I/O:

9. OBSERVATIONS

What happened?

10. LIMITATIONS

What could affect interpretation?

11. CONCLUSION

What does the evidence support?
```

---

# 22. Industry Benchmarking Mistakes 🚫

| Mistake | Why it is problematic |
|---|---|
| Testing different datasets | Results may not be comparable |
| Measuring only one query | Does not represent the complete workload |
| Ignoring failed operations | Makes performance look better than it is |
| Using only average latency | Hides tail latency |
| Ignoring warm-up | Can distort early measurements |
| Testing only warm cache | May not represent cold-start behaviour |
| Disabling durability without disclosure | Changes the meaning of the comparison |
| Using too few repetitions | Makes results less reliable |
| Ignoring background load | Adds uncontrolled variation |
| Comparing different hardware | Makes interpretation difficult |
| Ignoring correctness | Fast but incorrect results are useless |
| Reporting only best results | Creates misleading conclusions |

---

# 23. AKTU Examination Preparation 🎓

## Short Questions

1. Define database benchmarking.
2. What is microbenchmarking?
3. What is macrobenchmarking?
4. Define latency.
5. Define throughput.
6. What is p50 latency?
7. What is p95 latency?
8. What is p99 latency?
9. Define database scalability.
10. What is a performance bottleneck?
11. What is a warm-up phase?
12. What is coordinated omission?
13. Define benchmark reproducibility.
14. What is transaction throughput?
15. What is Little's Law?

## Long Questions

### Q1. Explain database benchmarking methodology.

Include:

- Objective.
- Workload.
- Environment.
- Warm-up.
- Measurement.
- Repetition.
- Result analysis.

### Q2. Differentiate latency and throughput.

Include:

- Definitions.
- Examples.
- Measurement.
- Practical importance.

### Q3. Explain database performance metrics.

Include:

- Average latency.
- Median latency.
- p95.
- p99.
- Throughput.
- Resource utilisation.

### Q4. Explain database scalability testing.

Include:

- Dataset scaling.
- Concurrency scaling.
- Workload scaling.
- Bottleneck identification.

### Q5. Explain common benchmarking mistakes.

Include:

- Uncontrolled environment.
- Unrepresentative workload.
- Incorrect measurement.
- Insufficient repetition.
- Ignoring correctness.

---

# 24. GATE-Oriented Concept Checks 🧠

### Question 1

A database completes 5,000 transactions in 10 seconds.

What is its throughput?

A. 50 transactions/s  
B. 100 transactions/s  
C. 500 transactions/s  
D. 5,000 transactions/s

**Answer: C — 500 transactions/s.**

### Question 2

Which metric describes the 95th percentile of request latency?

A. Mean  
B. p50  
C. p95  
D. Throughput

**Answer: C.**

### Question 3

Which technique is useful for evaluating a small isolated database operation?

A. Microbenchmarking  
B. Macrobenchmarking  
C. Disaster recovery  
D. Replication

**Answer: A.**

### Question 4

Which condition can indicate that a database is approaching a capacity bottleneck?

A. Throughput keeps increasing without limit.  
B. Latency rises while throughput stops increasing.  
C. All queries return zero rows.  
D. Database file size becomes zero.

**Answer: B.**

### Question 5

Little's Law is represented by:

A. L = λ × W  
B. L = λ / W  
C. L = λ + W  
D. L = λ − W

**Answer: A.**

---

# 25. Knowledge Check — Benchmark Engineer Mode 🧩

Answer these without looking at the explanations.

1. What is a database benchmark?
2. Why must benchmark conditions be controlled?
3. Differentiate microbenchmarking and macrobenchmarking.
4. What is application-level benchmarking?
5. Differentiate latency and throughput.
6. Calculate throughput from completed operations and elapsed time.
7. What is median latency?
8. Explain p95 and p99.
9. Why can average latency be misleading?
10. What is a read benchmark?
11. What is a write benchmark?
12. Why should transaction duration be measured separately?
13. What is a mixed workload?
14. Why is warm-up important?
15. What is the difference between open-loop and closed-loop testing?
16. Explain coordinated omission.
17. What is a performance knee?
18. How do you identify a storage bottleneck?
19. Why do indexes influence write performance?
20. Why is reproducibility important?
21. Why must database correctness be verified during benchmarking?
22. Why is SQLite writer contention relevant to scalability tests?
23. Why should durability settings be documented?
24. What is the difference between database-only and application-level latency?
25. How would you design a fair three-database comparison?

---

# 26. Final Practical Assignment — Benchmark Three Database Systems 🏆

Build a benchmark suite for SQLite, PostgreSQL and MySQL.

## Required Workloads

1. Primary-key reads.
2. Indexed reads.
3. Unindexed reads.
4. Individual inserts.
5. Batched inserts.
6. Updates.
7. Transaction commits.
8. Mixed read/write workloads.
9. Concurrent read workloads.
10. Concurrent write workloads.

## Required Evidence

```text
benchmark-project/
│
├── README.md
│
├── environment.md
│
├── workload-specification.md
│
├── dataset-specification.md
│
├── benchmark-scripts/
│
├── raw-results/
│
├── analysis/
│
└── reports/
```

## Acceptance Criteria

- [ ] Workloads are documented.
- [ ] Dataset generation is reproducible.
- [ ] Database versions are recorded.
- [ ] Hardware is documented.
- [ ] Configurations are recorded.
- [ ] Warm-up is defined.
- [ ] Measurements are repeated.
- [ ] Percentiles are calculated.
- [ ] Throughput is calculated.
- [ ] Failed operations are counted.
- [ ] Data correctness is verified.
- [ ] Results are compared fairly.
- [ ] Limitations are documented.

---

# 27. Module 03 — Mastery Checklist 🏅

You should be able to independently:

- [ ] Explain database benchmarking.
- [ ] Differentiate micro and macro benchmarks.
- [ ] Design a benchmark objective.
- [ ] Build representative datasets.
- [ ] Generate read workloads.
- [ ] Generate write workloads.
- [ ] Measure transaction performance.
- [ ] Measure latency.
- [ ] Calculate throughput.
- [ ] Calculate p50, p95 and p99.
- [ ] Understand Little's Law.
- [ ] Understand open-loop and closed-loop workloads.
- [ ] Explain coordinated omission.
- [ ] Benchmark index effects.
- [ ] Benchmark transaction batching.
- [ ] Compare SQLite journal modes.
- [ ] Investigate concurrency.
- [ ] Perform scalability experiments.
- [ ] Identify performance bottlenecks.
- [ ] Produce reproducible reports.
- [ ] Explain limitations of benchmark results.

---

# 28. Knowledge Bridge — Module 04 Is Next 🌉

We now know how to evaluate database performance.

But performance is only one part of database architecture.

Imagine a database is extremely fast, but:

- Its backup process is unreliable.
- Its recovery time is too long.
- Its security model does not satisfy requirements.
- Its operational cost is excessive.
- Its consistency guarantees do not fit the application.

Would it still be the right database?

Not necessarily. 🤔

That brings us to:

## Module 04 — Reliability, Consistency, Security, Cost and Operational Trade-Off Evaluation 🛡️

We will evaluate the qualities that determine whether a database architecture is dependable, secure, affordable and operationally suitable.

---

# FINAL MESSAGE ❤️

Bhai, aaj ek important engineering transformation hui. 🥹

Pehle hum database performance ko sirf "fast" ya "slow" bolte the.

Ab hum jaante hain ki performance ko measure karne ke liye:

- Latency chahiye.
- Throughput chahiye.
- Percentiles chahiye.
- Representative workloads chahiye.
- Controlled experiments chahiye.
- Reproducible evidence chahiye.

Aur sabse important:

**A benchmark is not a competition to produce the biggest number. It is an experiment designed to answer a real engineering question.** 🧠🔥

Measure first, understand second, recommend last. 🚀
