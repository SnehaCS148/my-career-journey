# SQLite L6 — Innovate 🧬
## Module 03 — Performance Research, Benchmarking and Experimental Engineering 📊

**Suggested filename:** `03-performance-research-benchmarking-and-experimental-engineering.md` 📄

**Learning tier:** Tier A — Deep Engineering 🏆  
**Mastery level:** L6 — Innovate 🧬  
**Technology:** SQLite 🗄️  
**Module:** 03 of 05 🎯  
**Prerequisites:** SQLite L1–L5, SQLite L6 Modules 01–02, SQL, C programming, data structures and basic statistics 📚

---

# 1. Welcome to the Database Performance Laboratory! 🧪

Imagine karo tum ek application develop kar rahe ho. 📱

Application SQLite database use karti hai.

Initially everything works smoothly.

But jaise-jaise data increase hota hai, application slow hone lagti hai. 😵‍💫

For example:

```text
INITIAL APPLICATION

Database records: 1,000
Query response: Fast
User experience: Smooth


AFTER DATA GROWTH

Database records: 500,000
Query response: Slower
User experience: Laggy
```

Ab team tumse poochti hai:

**Can you investigate the performance problem and prove which change improves it?** 🔬

Yahi professional performance engineering ka kaam hai.

Tumhe sirf query fast nahi karni.

Tumhe understand karna hai:

- Database slow kyun hua? 🤔
- Actual bottleneck kya hai? 🔍
- Index add karne se improvement hui ya nahi? 🌳
- Memory usage kitni change hui? 🧠
- Disk I/O kitna hua? 💾
- Concurrent workloads par kya effect hua? 🔄
- Performance improvement repeatable hai ya accidental? 📊

Aaj hum in questions ko scientifically investigate karenge.

---

# 2. What Is Database Performance? ⚡

Database performance describes how effectively a database system completes operations using available resources.

Simple language mein:

**Database kitni jaldi aur kitne efficiently requested work complete karta hai.** 🚀

But performance sirf speed nahi hoti.

It has multiple dimensions.

## 2.1 Five Important Performance Dimensions

| Dimension | Meaning | Example |
|---|---|---|
| Latency | One operation takes how much time | Query takes 20 ms |
| Throughput | How much work completes per unit time | 500 operations/second |
| Resource usage | CPU, memory, disk consumption | CPU usage increases |
| Scalability | Behaviour as workload grows | More records, more requests |
| Stability | Consistency under changing conditions | Predictable response times |

## 2.2 Visualising Performance

Imagine ek restaurant hai. 🍽️

- Latency = Ek customer ka order complete hone ka time.
- Throughput = Ek minute mein kitne orders complete hue.
- Resource usage = Kitchen staff, equipment and electricity.
- Scalability = More customers aane par restaurant ka behaviour.
- Stability = Busy hours mein service predictable rehna.

A restaurant that serves one customer extremely fast but cannot handle ten customers may not be a good restaurant.

Similarly, a database that performs one query quickly may still perform poorly under a realistic workload.

---

# 3. Latency — How Long Does One Operation Take? ⏱️

Latency is the time required to complete an operation.

Suppose:

```text
Query A: 10 ms
Query B: 20 ms
Query C: 50 ms
```

Query A has lower latency than Query C.

## 3.1 Latency Units

| Unit | Relationship |
|---|---|
| Second | Base unit |
| Millisecond (ms) | 1/1,000 second |
| Microsecond (µs) | 1/1,000,000 second |
| Nanosecond (ns) | 1/1,000,000,000 second |

Database performance measurements often use milliseconds and microseconds.

## 3.2 Average Latency

Suppose five queries take:

```text
10 ms
20 ms
15 ms
25 ms
30 ms
```

Average latency:

\[
Average = \frac{10+20+15+25+30}{5}
\]

\[
Average = 20\ ms
\]

Python:

```python
times = [10, 20, 15, 25, 30]

average = sum(times) / len(times)

print("Average latency:", average, "ms")
```

Output:

```text
Average latency: 20.0 ms
```

But there is a problem.

An average does not show how slow the worst experiences were.

That's why we need percentiles.

---

# 4. Understanding p50, p95 and p99 📈

Imagine 100 users execute a database query.

Their response times are different.

Some users get results quickly.

Others experience delays.

A percentile helps describe the distribution.

## 4.1 p50 — Median Latency

p50 is the 50th percentile.

Approximately half the observations are at or below this value.

It represents the median response time.

## 4.2 p95 — 95th Percentile

p95 is the value at or below which approximately 95% of observations fall.

It helps understand slower experiences near the tail of the distribution.

## 4.3 p99 — 99th Percentile

p99 is the value at or below which approximately 99% of observations fall.

It is useful when investigating tail latency.

### Example

Illustrative benchmark results:

| Metric | Latency |
|---|---:|
| p50 | 5 ms |
| p95 | 20 ms |
| p99 | 80 ms |

Interpretation:

- Typical requests are relatively fast.
- Some slower requests take considerably longer.
- The tail deserves investigation.

**Important:** Percentile definitions and interpolation methods can differ between measurement tools, especially for small datasets.

## 4.4 Visualise the Distribution

```text
FAST REQUESTS                      SLOW REQUESTS
     |                                  |
     v                                  v

  5ms  8ms  10ms  12ms  20ms  40ms  80ms
   |----|-----|-----|-----|-----|-----|
   |
  p50                    p95          p99
```

This is a conceptual illustration, not a measured distribution.

### Engineering Lesson

Never publish only average latency when tail latency matters.

A database may have an attractive average but still create frustrating user experiences.

---

# 5. Throughput — How Much Work Can Be Completed? 🚀

Throughput measures completed operations per unit of time.

Suppose SQLite completes 1,000 database operations in 10 seconds.

\[
Throughput = \frac{1000}{10}
\]

\[
Throughput = 100\ operations/second
\]

Python:

```python
operations = 1000
duration = 10

throughput = operations / duration

print("Throughput:", throughput, "ops/sec")
```

## 5.1 Latency vs Throughput

| Latency | Throughput |
|---|---|
| Time per operation | Operations per unit time |
| Lower is often better | Higher is often better |
| Measured in ms or µs | Measured in operations/sec |

These metrics are related, but they are not interchangeable.

A system can increase throughput while individual requests experience higher latency.

## 5.2 Little's Law

A useful relationship in systems engineering is Little's Law.

\[
L = \lambda W
\]

Where:

- \(L\) = Average number of operations in the system.
- \(\lambda\) = Average throughput.
- \(W\) = Average time spent in the system.

Example:

If a system completes 100 operations per second and each operation spends an average of 0.02 seconds in the system:

\[
L = 100 \times 0.02
\]

\[
L = 2
\]

On average, approximately two operations are in the system.

This law is useful when understanding queueing and workload behaviour.

---

# 6. What Is a Benchmark? 🏁

A benchmark is a controlled measurement process used to evaluate system performance.

Think of a racing competition. 🏎️

You cannot fairly compare two cars if:

- One uses a different track.
- One carries additional weight.
- One starts with a full tank.
- One drives in different weather.

Database benchmarking has similar requirements.

## 6.1 Database Benchmarking

A database benchmark may measure:

- Query latency.
- Transaction throughput.
- CPU consumption.
- Memory usage.
- Database file size.
- WAL growth.
- Read/write performance.
- Performance under concurrency.

## 6.2 Why Benchmarking Is Necessary

Suppose someone says:

> Adding an index made my query faster.

How do you verify this claim?

You need:

1. A baseline.
2. A defined workload.
3. Controlled configuration.
4. Repeatable execution.
5. Measured results.
6. A comparison.
7. An explanation.

Without these, the claim is merely an observation.

---

# 7. Types of Database Benchmarks 🧩

Different workloads reveal different system characteristics.

## 7.1 Microbenchmark

Measures a small operation.

Examples:

- Single-row lookup.
- Insert operation.
- Index lookup.
- Statement preparation.

Useful when studying one specific component.

## 7.2 Macrobenchmark

Measures a larger system workflow.

Example:

```text
User Request
    |
Application Logic
    |
SQLite Transaction
    |
Database Query
    |
Response
```

This measures a broader operation.

## 7.3 Read-Heavy Benchmark

Most operations read data.

Example:

```text
100 operations:

90 reads
10 writes
```

Useful for investigating read-intensive applications.

## 7.4 Write-Heavy Benchmark

Most operations modify data.

Example:

```text
100 operations:

20 reads
80 writes
```

Useful for studying write contention and transaction overhead.

## 7.5 Mixed Workload

Combines different operations.

Example:

```text
100 operations:

60 reads
30 inserts
10 updates
```

Often more representative of real applications.

## 7.6 Cold vs Warm Cache

A cold-cache experiment attempts to measure behaviour without the same useful cached state as a warmed-up run.

A warm-cache experiment measures behaviour after relevant data or metadata may already be cached.

Important distinction:

Clearing an application's cache does not necessarily clear the operating system's filesystem cache.

Therefore, do not claim that a benchmark is a true cold-storage test merely because the application restarted.

---

# 8. Benchmark Design — The Foundation of Trustworthy Results 🧠

A benchmark is only useful when its experimental design is sound.

## 8.1 Define the Research Question

Bad question:

> Is SQLite fast?

Too broad.

Better question:

> How does adding an index on `email` affect lookup latency for a table containing 100,000 records?

Now you have a measurable research question.

## 8.2 Define the Hypothesis

Example:

> Adding an index on `email` will reduce lookup latency for selective equality queries, at the cost of additional storage and write-maintenance work.

This hypothesis includes both expected benefits and trade-offs.

## 8.3 Define Independent and Dependent Variables

Independent variable:

The condition you intentionally change.

Example:

```text
Index:
OFF
ON
```

Dependent variables:

What you measure.

```text
Query latency
CPU usage
Database file size
Insert performance
```

## 8.4 Control Variables

Variables that should remain constant include:

- SQLite version.
- Database schema.
- Dataset.
- Hardware.
- Operating system.
- Journal mode.
- Synchronous setting.
- Query text.
- Connection configuration.
- Measurement procedure.

Not every experiment can control every environmental factor, but important differences must be documented.

## 8.5 Experimental Structure

```text
           RESEARCH QUESTION
                    |
                    v
               HYPOTHESIS
                    |
                    v
           DEFINE VARIABLES
                    |
                    v
           BUILD TEST DATASET
                    |
                    v
             BASELINE RUN
                    |
                    v
             CHANGE ONE THING
                    |
                    v
              TEST RUN
                    |
                    v
           ANALYSE DIFFERENCE
                    |
                    v
            DRAW CONCLUSION
```

---

# 9. Understanding the Database Performance Bottleneck 🔍

A bottleneck is a component or resource that limits overall system performance.

Imagine water flowing through pipes.

```text
LARGE PIPE
    |
    v
LARGE PIPE
    |
    v
SMALL PIPE
    |
    v
LARGE PIPE
```

The small pipe restricts the total flow.

Database systems have similar limitations.

## 9.1 Common Bottlenecks

| Bottleneck | Possible symptom |
|---|---|
| CPU | High processing utilisation |
| Disk I/O | Slow reads or writes |
| Memory | Cache pressure or memory exhaustion |
| Lock contention | Operations waiting for access |
| Poor query plan | Excessive scans or sorting |
| Missing index | Unnecessary record examination |
| Large transactions | Long-held write transactions |
| Application overhead | Time spent outside SQLite |
| Network overhead | Delay in remote application layers |

Remember: SQLite is embedded, but an application using SQLite may still communicate with remote services.

## 9.2 How to Investigate

Do not assume a slow query is caused by missing indexes.

Measure the relevant parts of the system.

Ask:

- Is the query actually slow?
- Is SQL execution responsible for most of the delay?
- Is the application waiting on another operation?
- Is there a lock conflict?
- Is the storage device busy?
- Is the query performing unnecessary work?

Performance engineering starts with measurement, not random optimisation.

---

# 10. SQLite Query Plan Research 🌳

You already learned about query planning in earlier levels.

Now we will use it for performance research.

Consider:

```sql
CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT,
    category TEXT,
    price REAL
);
```

Query:

```sql
SELECT *
FROM products
WHERE category = 'Electronics';
```

Inspect:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM products
WHERE category = 'Electronics';
```

## 10.1 Before an Index

The planner may choose a table scan.

Conceptual output:

```text
SCAN products
```

## 10.2 After an Index

```sql
CREATE INDEX idx_products_category
ON products(category);
```

Run again:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM products
WHERE category = 'Electronics';
```

The planner may now choose an index-based search.

Conceptual output:

```text
SEARCH products USING INDEX ...
```

The exact plan depends on data distribution, statistics, table size, selectivity, available indexes and SQLite version.

## 10.3 Important Lesson

`SCAN` does not automatically mean bad performance.

`SEARCH` does not automatically mean excellent performance.

A table scan can be optimal for a small table or a query retrieving a large portion of the data.

An index may introduce extra storage and write costs.

The execution plan must be interpreted in context.

---

# 11. Index Performance Experiments 🌲

Indexes can improve reads but add maintenance overhead.

Let's investigate both sides.

## 11.1 Create a Dataset

```sql
CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT NOT NULL,
    salary INTEGER NOT NULL
);
```

Populate the table with a reproducible dataset.

For a benchmark, avoid manually inserting a tiny number of records and drawing conclusions about large-scale performance.

## 11.2 Baseline Query

```sql
SELECT *
FROM employees
WHERE department = 'Engineering';
```

Record:

- Query-plan output.
- Execution time.
- Database file size.

## 11.3 Add Index

```sql
CREATE INDEX idx_employees_department
ON employees(department);
```

Repeat the same measurements.

## 11.4 Compare Write Performance

Now measure inserts with and without the index.

Why?

Because every relevant insert or update may require index maintenance.

### Expected Engineering Trade-Off

| Metric | Possible index effect |
|---|---|
| Selective read | Faster |
| Insert | Additional work |
| Update indexed column | Additional work |
| Database size | Usually larger |
| Maintenance | More complexity |

The actual result depends on workload and data.

---

# 12. Designing a Reproducible SQLite Benchmark 📊

Let's build a small benchmark.

## 12.1 Benchmark Objective

Compare a lookup workload before and after adding an index.

## 12.2 Python Benchmark Program

```python
import sqlite3
import time
import statistics
import random


DATABASE = "benchmark.db"
RECORDS = 100_000
QUERIES = 5_000


def create_database():
    connection = sqlite3.connect(DATABASE)

    connection.execute("DROP TABLE IF EXISTS users")

    connection.execute("""
        CREATE TABLE users (
            id INTEGER PRIMARY KEY,
            email TEXT NOT NULL,
            name TEXT NOT NULL
        )
    """)

    connection.executemany(
        """
        INSERT INTO users (email, name)
        VALUES (?, ?)
        """,
        [
            (
                f"user{i}@example.com",
                f"User {i}"
            )
            for i in range(RECORDS)
        ]
    )

    connection.commit()
    connection.close()


def benchmark(index_enabled):
    connection = sqlite3.connect(DATABASE)

    if index_enabled:
        connection.execute("""
            CREATE INDEX IF NOT EXISTS idx_users_email
            ON users(email)
        """)
    else:
        connection.execute("""
            DROP INDEX IF EXISTS idx_users_email
        """)

    connection.commit()

    ids = [
        random.randrange(RECORDS)
        for _ in range(QUERIES)
    ]

    durations = []

    for record_id in ids:
        email = f"user{record_id}@example.com"

        start = time.perf_counter()

        connection.execute(
            """
            SELECT name
            FROM users
            WHERE email = ?
            """,
            (email,)
        ).fetchone()

        end = time.perf_counter()

        durations.append(
            (end - start) * 1000
        )

    connection.close()

    return durations


def report(label, durations):
    ordered = sorted(durations)

    p50 = statistics.median(ordered)

    p95 = ordered[
        min(len(ordered) - 1, int(len(ordered) * 0.95))
    ]

    p99 = ordered[
        min(len(ordered) - 1, int(len(ordered) * 0.99))
    ]

    average = statistics.mean(ordered)

    print(f"\n{label}")
    print("Average:", round(average, 4), "ms")
    print("p50:", round(p50, 4), "ms")
    print("p95:", round(p95, 4), "ms")
    print("p99:", round(p99, 4), "ms")


create_database()

without_index = benchmark(False)
with_index = benchmark(True)

report("WITHOUT INDEX", without_index)
report("WITH INDEX", with_index)
```

## 12.3 What Does This Program Do?

1. Creates a database.
2. Inserts a reproducible dataset.
3. Runs lookup queries without an index.
4. Measures individual query durations.
5. Creates an index.
6. Repeats the lookup workload.
7. Calculates latency statistics.
8. Reports the comparison.

## 12.4 Important Benchmark Limitations

This is an educational microbenchmark, not a production-grade benchmark.

It has limitations:

- The database may remain in the operating system's cache.
- The first run may include warm-up effects.
- Timing includes Python and API overhead.
- Query execution is measured individually.
- The experiment does not model concurrent users.
- Index creation time is not included in lookup latency.
- The dataset uses predictable sequential identifiers.
- The percentile calculation is a simple educational approximation.
- Only one experiment sequence is performed.

A professional benchmark should address these limitations before publishing results.

---

# 13. Benchmark Fairness — Avoiding Misleading Results ⚖️

Imagine two database experiments.

Experiment A:

```text
Dataset: 10,000 records
Index: Enabled
```

Experiment B:

```text
Dataset: 1,000,000 records
Index: Disabled
```

Can you directly compare them?

No.

Too many variables changed.

## 13.1 Fair Comparison Rules

1. Use the same dataset.
2. Use the same query workload.
3. Use the same hardware.
4. Use the same SQLite version.
5. Use equivalent configuration.
6. Repeat experiments.
7. Record environmental conditions.
8. Explain differences.
9. Avoid selective reporting.
10. Preserve raw measurements.

## 13.2 One Variable at a Time

For the first experiment, change only index configuration.

For the second experiment, change journal mode.

For the third experiment, change cache configuration.

This helps isolate cause and effect.

However, when investigating interactions between multiple variables, controlled factorial experiments can be more informative than changing only one variable at a time.

---

# 14. Understanding Warm-Up and Measurement Noise 🌡️

Computer performance measurements are not perfectly stable.

Possible influences include:

- CPU frequency changes.
- Background processes.
- Thermal throttling.
- Filesystem caching.
- Memory pressure.
- Operating-system scheduling.
- Storage activity.

## 14.1 Warm-Up Runs

Before recording measurements, execute a few preliminary runs.

These help reduce the influence of initial setup effects.

But warm-up changes the cache state.

Therefore, clearly state whether your benchmark is intended to measure warmed-up or cold-like behaviour.

## 14.2 Repeated Runs

Suppose you run the same benchmark five times.

```text
Run 1: 100 ms
Run 2: 95 ms
Run 3: 98 ms
Run 4: 102 ms
Run 5: 97 ms
```

The variation is normal.

You should report the distribution rather than selecting only the fastest result.

## 14.3 Measurement Noise

Noise is variation caused by factors unrelated to the variable you are trying to study.

For example, a background software update may consume CPU resources during a benchmark.

Document relevant environmental events.

---

# 15. Coordinated Omission — A Serious Benchmarking Trap ⚠️

This is an advanced concept worth understanding.

Suppose a benchmark sends requests only after the previous request finishes.

If one request takes a long time, the benchmark stops generating new requests during that delay.

This can hide the impact of slow periods.

This problem is known as coordinated omission.

## 15.1 Simplified Example

```text
TIME
 |
 v

Request 1 ---- 5 ms
Request 2 ---- 5 ms
Request 3 ---------------- 500 ms
Request 4 ---- 5 ms
```

If the benchmark waits for each request before scheduling the next, it may fail to represent the arrival pattern of a real system.

The observed latency distribution can become misleading.

## 15.2 Better Approach

For workloads that require controlled request arrival:

- Define the arrival process.
- Record scheduled and actual start times.
- Record completion times.
- Account for delayed or missed arrivals.
- Use a benchmark tool appropriate for the workload.

For SQLite's embedded architecture, also distinguish between application-level request scheduling and actual database operations.

---

# 16. SQLite Transaction Performance Research 🔄

SQLite transactions influence performance significantly.

Consider:

```sql
INSERT INTO logs(message)
VALUES ('Event A');

INSERT INTO logs(message)
VALUES ('Event B');

INSERT INTO logs(message)
VALUES ('Event C');
```

Now compare this with:

```sql
BEGIN;

INSERT INTO logs(message)
VALUES ('Event A');

INSERT INTO logs(message)
VALUES ('Event B');

INSERT INTO logs(message)
VALUES ('Event C');

COMMIT;
```

These are different transaction patterns.

Grouping related writes into a transaction can reduce repeated transaction overhead.

But larger transactions may hold write access longer.

## 16.1 Transaction Size Experiment

Compare:

- One transaction per insert.
- Ten inserts per transaction.
- One hundred inserts per transaction.

Measure:

- Total completion time.
- Throughput.
- Write-lock duration.
- Database file growth.
- WAL growth when WAL mode is used.

## 16.2 Why This Matters

SQLite allows only one active writer per database file at a time.

Therefore, transaction duration and write patterns affect how other writers experience contention.

Do not assume larger batches are always better.

There is a trade-off between transaction overhead, lock duration, memory usage and application requirements.

---

# 17. Journal Mode Performance Experiments 💾

SQLite supports different journal modes.

Two important modes are:

- Rollback journal.
- Write-Ahead Logging (WAL).

## 17.1 WAL Mode

Enable WAL:

```sql
PRAGMA journal_mode = WAL;
```

Inspect:

```sql
PRAGMA journal_mode;
```

WAL can improve reader/writer coexistence for suitable workloads.

But remember:

**WAL does not allow multiple simultaneous writers to the same database file.**

## 17.2 Benchmark Different Journal Modes

Create a controlled experiment.

Compare:

```sql
PRAGMA journal_mode = DELETE;
```

and:

```sql
PRAGMA journal_mode = WAL;
```

Keep the remaining important conditions constant.

Measure:

- Read latency.
- Write latency.
- Transaction throughput.
- Lock conflicts.
- WAL file growth.
- Checkpoint behaviour.

## 17.3 Important Caveats

Journal mode performance depends on:

- Filesystem.
- Storage device.
- Transaction size.
- Read/write pattern.
- Synchronisation settings.
- Connection behaviour.
- Checkpoint frequency.

Do not declare WAL universally faster.

---

# 18. Checkpoint and WAL Growth Research 📚

In WAL mode, changes are initially recorded in the WAL file.

A checkpoint transfers eligible content back into the main database file.

Conceptual flow:

```text
          TRANSACTION
               |
               v
           WAL FILE
               |
               v
           CHECKPOINT
               |
               v
        MAIN DATABASE FILE
```

## 18.1 Why WAL Growth Matters

Long-running readers may prevent certain checkpoint progress.

This can contribute to WAL file growth.

## 18.2 Research Questions

- How large does the WAL file become?
- How frequently do checkpoints occur?
- Are readers remaining active for long periods?
- Are transactions unnecessarily long?
- Which checkpoint mode is being used?
- Is checkpointing affecting latency?

## 18.3 Useful PRAGMA

```sql
PRAGMA wal_checkpoint(PASSIVE);
```

SQLite provides different checkpoint modes.

Study their behaviour before using aggressive checkpoint strategies.

Do not manually delete an active WAL file.

---

# 19. Memory and Cache Performance 🧠

SQLite uses page caching to reduce repeated storage access.

A database workload that repeatedly accesses the same pages may benefit from caching.

## 19.1 Cache Size

You can inspect:

```sql
PRAGMA cache_size;
```

You can configure it using a positive page count:

```sql
PRAGMA cache_size = 2000;
```

Or a negative value representing an approximate cache size in kibibytes:

```sql
PRAGMA cache_size = -8192;
```

The exact interpretation and effective memory usage depend on SQLite configuration and implementation details.

## 19.2 Important Experiment

Compare a workload with different cache configurations.

Measure:

- Query latency.
- Memory consumption.
- Repeated-read performance.
- Behaviour under memory pressure.

Do not assume that increasing cache size always improves performance.

A larger cache consumes more memory and may provide little benefit for some workloads.

---

# 20. Storage Performance and Database File Size 💽

A database file is not just a collection of records.

It also contains storage structures and metadata.

Its size can be influenced by:

- Table records.
- Index pages.
- Overflow pages.
- Free pages.
- Page size.
- Fragmentation.
- Deleted records.
- Schema structures.

## 20.1 Useful PRAGMAs

```sql
PRAGMA page_size;
PRAGMA page_count;
PRAGMA freelist_count;
```

These provide useful storage information.

## 20.2 File Size vs Logical Data Size

A database file may be larger than the total logical data stored by the application.

Why?

Because the database needs structural overhead and may retain reusable pages.

Therefore:

```text
Database File Size
        |
        +---- Table Pages
        |
        +---- Index Pages
        |
        +---- Overflow Pages
        |
        +---- Free Pages
        |
        +---- Structural Overhead
```

This is a conceptual breakdown; exact storage allocation depends on the database structure.

---

# 21. Performance Tools and Research Utilities 🧰

Use tools appropriate to the measurement question.

| Tool | Purpose |
|---|---|
| SQLite CLI | Execute SQL and inspect plans |
| `EXPLAIN QUERY PLAN` | Inspect high-level query plans |
| `EXPLAIN` | Inspect VDBE bytecode |
| Python `time.perf_counter()` | Measure elapsed time |
| GDB | Debug native code |
| `perf` | Investigate CPU performance on supported Linux systems |
| Valgrind | Investigate memory behaviour |
| AddressSanitizer | Detect memory-safety problems |
| `PRAGMA page_count` | Inspect database page count |
| `PRAGMA cache_size` | Inspect/configure cache setting |
| `PRAGMA wal_checkpoint` | Inspect and control checkpoint operations |

## 21.1 Linux Resource Monitoring

On Linux:

```bash
top
```

Or:

```bash
htop
```

For filesystem usage:

```bash
du -h benchmark.db
```

For process-level information, tools such as `pidstat` may also help.

Remember that an embedded SQLite engine runs inside the host application process.

Therefore, process-level resource measurements include more than SQLite alone.

---

# 22. Statistical Interpretation of Benchmark Results 📊

A benchmark is an experiment.

Statistics help you interpret its results.

## 22.1 Mean

Arithmetic average.

\[
Mean = \frac{\sum x_i}{n}
\]

## 22.2 Median

The middle value after sorting observations.

For an even number of observations, it is commonly calculated as the average of the two middle values.

## 22.3 Range

\[
Range = Maximum - Minimum
\]

## 22.4 Standard Deviation

Measures how spread out observations are around the mean.

A higher standard deviation generally indicates more variability.

Python:

```python
import statistics

measurements = [10, 12, 11, 9, 13]

print("Mean:", statistics.mean(measurements))
print("Median:", statistics.median(measurements))
print("Standard deviation:", statistics.stdev(measurements))
```

## 22.5 Why Statistical Thinking Matters

Suppose:

```text
Experiment A: 10 ms
Experiment B: 9.8 ms
```

Is B definitely faster?

Not necessarily.

The difference might be ordinary measurement variation.

You need repeated observations and a suitable analysis before claiming an improvement.

---

# 23. Performance Improvement vs Performance Regression 🔄

A performance improvement means a relevant metric moves in a favourable direction.

A performance regression means a change causes performance to become worse.

Example:

| Metric | Before | After |
|---|---:|---:|
| Median latency | 20 ms | 12 ms |
| p95 latency | 60 ms | 40 ms |
| Database size | 10 MB | 15 MB |

This example illustrates a possible trade-off.

The query became faster, but database storage increased.

## 23.1 Percentage Improvement

For latency reduction:

\[
Improvement(\%) =
\frac{Old-New}{Old}\times100
\]

Using the illustrative median:

\[
\frac{20-12}{20}\times100 = 40\%
\]

This is a 40% reduction in median latency.

Do not confuse percentage reduction in latency with percentage increase in throughput.

They are different measurements.

## 23.2 Performance Research Must Include Trade-Offs

A change may:

- Improve reads.
- Slow writes.
- Increase memory usage.
- Increase database size.
- Change recovery behaviour.
- Increase operational complexity.

Professional engineering evaluates the whole system, not just one attractive metric.

---

# 24. Benchmark Reproducibility and Research Integrity 🧾

A result that cannot be reproduced is difficult to trust.

Every benchmark report should include:

### Environment

- CPU.
- RAM.
- Storage type.
- Operating system.
- Kernel version where relevant.
- SQLite version.
- Compiler version for native builds.

### Configuration

- Journal mode.
- Synchronous setting.
- Page size.
- Cache configuration.
- Relevant compile options.
- Database schema.

### Workload

- Dataset size.
- Read/write ratio.
- SQL statements.
- Transaction pattern.
- Concurrency level.
- Duration.

### Measurement

- Number of repetitions.
- Warm-up method.
- Latency measurement method.
- Percentile calculation.
- Raw results.
- Known limitations.

### Interpretation

- Observed differences.
- Possible causes.
- Confirmed causes.
- Unresolved questions.
- Conclusion.

Never invent benchmark numbers.

If measurements are illustrative, label them as illustrative.

---

# 25. Practical Lab 01 — Create a Benchmark Research Environment 🧪

## Objective

Build a reproducible environment for SQLite performance experiments.

Create:

```text
sqlite-performance-lab/
|
+-- benchmarks/
|
+-- datasets/
|
+-- scripts/
|
+-- results/
|
+-- reports/
|
+-- environment/
|
+-- README.md
```

Record:

```bash
python --version
gcc --version
sqlite3 --version
uname -a
```

Also record:

```sql
SELECT sqlite_version();
PRAGMA compile_options;
```

Your first deliverable is an environment report.

---

# 26. Practical Lab 02 — Read Performance Experiment 🌳

## Objective

Measure the effect of an index on a selective lookup workload.

Steps:

1. Create a dataset.
2. Run a baseline query.
3. Record query-plan information.
4. Measure repeated execution.
5. Add an index.
6. Repeat the workload.
7. Compare latency distributions.
8. Measure database file size.
9. Interpret the results.

Your report must distinguish:

- Observed improvement.
- Possible explanation.
- Verified explanation.

---

# 27. Practical Lab 03 — Write Performance Experiment ✍️

## Objective

Measure the impact of index maintenance on write workloads.

Compare:

```text
Scenario A
No secondary index
```

```text
Scenario B
One secondary index
```

Use the same dataset and insert workload.

Measure:

- Total insert time.
- Operations per second.
- Database file size.
- CPU usage if available.

Repeat the experiment.

Explain why an index can improve reads but introduce additional write work.

---

# 28. Practical Lab 04 — Transaction Batch Experiment 🔄

Compare three transaction strategies:

```text
Strategy A
One transaction per row
```

```text
Strategy B
One transaction per 10 rows
```

```text
Strategy C
One transaction per 100 rows
```

Measure:

- Total execution time.
- Throughput.
- Transaction duration.
- Behaviour under a competing reader or writer.

Explain the trade-offs.

Remember that SQLite serialises writes per database file.

---

# 29. Practical Lab 05 — WAL Research Experiment 💾

Enable WAL:

```sql
PRAGMA journal_mode = WAL;
```

Then:

1. Perform repeated writes.
2. Observe the WAL file.
3. Keep a reader active in a controlled experiment.
4. Observe checkpoint behaviour.
5. Release the reader.
6. Observe subsequent checkpoint progress.
7. Record file-size changes.

Do not delete sidecar files manually.

Your report should explain how reader lifetime can affect checkpoint progress and WAL growth.

---

# 30. Industry Case Study — DHritii Companion OS 📱

Imagine DHritii stores:

- Learning progress.
- Local preferences.
- Offline tasks.
- Conversation metadata.
- Local activity records.

As the application grows, some database operations become slower.

Your job is to investigate.

## Research Questions

1. Which operations dominate the workload?
2. Are slow queries using suitable indexes?
3. Are transactions unnecessarily long?
4. Are writes being grouped appropriately?
5. Is WAL growing unexpectedly?
6. Are large queries retrieving unnecessary columns?
7. Is application processing dominating database execution time?
8. Is local caching useful for the actual access pattern?

## Proposed Experiment

Compare two strategies for learning-progress retrieval:

**Strategy A:** Retrieve records using an unindexed filter.

**Strategy B:** Add an index based on the actual lookup pattern.

Measure:

- Median latency.
- p95 latency.
- Database file size.
- Update performance.
- Application-level response time.

This helps evaluate both database performance and the complete application experience.

---

# 31. Common Benchmarking Mistakes 🚨

| Mistake | Why it is harmful |
|---|---|
| Measuring only once | Results may be noisy |
| Comparing different datasets | Comparison becomes unfair |
| Ignoring warm-up | Initial effects may distort results |
| Reporting only averages | Tail latency remains hidden |
| Changing many variables | Cause becomes unclear |
| Ignoring write costs | Index benefits may be overstated |
| Ignoring cache state | Experiments may not be comparable |
| Publishing invented results | Research becomes misleading |
| Ignoring application overhead | Database performance may be misdiagnosed |
| Treating correlation as causation | Conclusions may be incorrect |

---

# 32. AKTU and GATE Knowledge Bridge 🎓

## Important Questions

1. Define database performance.
2. Differentiate latency and throughput.
3. Explain p50, p95 and p99.
4. What is database benchmarking?
5. Differentiate microbenchmark and macrobenchmark.
6. Explain read-heavy and write-heavy workloads.
7. What is a performance bottleneck?
8. What is an index?
9. Explain the role of query-plan inspection.
10. What is transaction batching?
11. Explain WAL checkpointing.
12. What is cache locality?
13. What is measurement noise?
14. Define coordinated omission.
15. Why is benchmark reproducibility important?

## Numerical Practice

A benchmark completes 2,400 operations in 12 seconds.

Calculate throughput.

\[
Throughput = \frac{2400}{12}
\]

\[
Throughput = 200\ operations/second
\]

Another experiment records:

```text
Old latency: 50 ms
New latency: 35 ms
```

Calculate latency reduction.

\[
\frac{50-35}{50}\times100 = 30\%
\]

Therefore, latency decreased by 30%.

---

# 33. Module 03 Knowledge Check 🧠

### Question 1

What does latency measure?

A. Database file size  
B. Time taken by an operation  
C. Number of indexes  
D. Memory capacity  

**Answer: B.** ⏱️

### Question 2

What does throughput measure?

A. Completed operations per unit time  
B. Total table columns  
C. Number of database files  
D. SQL statement length  

**Answer: A.** 🚀

### Question 3

What does p99 represent?

A. Average latency  
B. Minimum latency  
C. 99th percentile latency  
D. Maximum database size  

**Answer: C.** 📈

### Question 4

Why can indexes slow down writes?

A. They remove all records  
B. They require additional index maintenance  
C. They disable transactions  
D. They remove database pages  

**Answer: B.** 🌳

### Question 5

What is the purpose of a baseline?

A. Provide a reference for comparison  
B. Delete old measurements  
C. Increase query complexity  
D. Disable database caching  

**Answer: A.** 🏁

---

# 34. Final Engineering Assignment 🏆

## Project: SQLite Performance Research and Benchmarking Toolkit

### Objective

Create a small research toolkit that evaluates SQLite performance under different controlled workloads.

### Required Components

| Component | Responsibility |
|---|---|
| Dataset generator | Create reproducible test data |
| Read benchmark | Measure lookup performance |
| Write benchmark | Measure insertion/update performance |
| Transaction benchmark | Compare transaction strategies |
| Index benchmark | Evaluate indexing trade-offs |
| WAL experiment | Investigate checkpoint and file growth |
| Statistics module | Calculate latency distributions |
| Report generator | Document findings |

### Required Research Reports

1. Index performance report.
2. Read/write workload report.
3. Transaction batching report.
4. WAL behaviour report.
5. Overall engineering evaluation.

### Assessment Rubric

| Area | Weight |
|---|---:|
| Benchmark design | 20% |
| Measurement correctness | 20% |
| Experimental reproducibility | 15% |
| Statistical analysis | 15% |
| SQLite internals understanding | 15% |
| Documentation | 10% |
| Independent reasoning | 5% |
| **Total** | **100%** |

---

# 35. Module 03 Mastery Checklist 🏅

- [ ] Explain database performance dimensions.
- [ ] Differentiate latency and throughput.
- [ ] Calculate average latency.
- [ ] Understand p50, p95 and p99.
- [ ] Understand Little's Law.
- [ ] Explain benchmark types.
- [ ] Design a controlled experiment.
- [ ] Identify independent and dependent variables.
- [ ] Understand measurement noise.
- [ ] Explain coordinated omission.
- [ ] Investigate query plans.
- [ ] Measure index trade-offs.
- [ ] Investigate transaction batching.
- [ ] Compare journal modes.
- [ ] Understand WAL checkpoint behaviour.
- [ ] Investigate memory and cache settings.
- [ ] Measure database file growth.
- [ ] Calculate performance improvement.
- [ ] Preserve raw benchmark data.
- [ ] Write a reproducible research report.

---

# 36. Knowledge Bridge to Module 04 🛡️

Bhai, ab tumne performance research ka foundation build kar liya hai. 🥹

Tum samajh chuke ho ki:

- Fast query aur fast system same thing nahi hain.
- Indexing has trade-offs.
- Transactions affect performance.
- Cache affects measurements.
- WAL behaviour needs investigation.
- Benchmark results need scientific validation.

But there is another important question.

**What if your database is fast, but it is not reliable or secure enough for production?** 🤔

For example:

- Database file gets corrupted.
- Application crashes during an update.
- Backup is incomplete.
- Sensitive data is exposed.
- A storage device fails.
- Recovery takes too long.

A professional engineer must evaluate more than performance.

## Next Module

**SQLite L6 — Module 04: Open-Source Contribution, Code Review and Engineering Collaboration** 🤝

We will explore:

1. SQLite's contribution ecosystem.
2. Fossil repository workflow.
3. Technical communication.
4. Source patches.
5. Code review.
6. Test evidence.
7. Maintainer collaboration.
8. Contribution portfolio.

---

# FINAL MESSAGE ❤️

Bhai, performance engineering ka golden rule yaad rakhna:

**Never say a system is faster merely because it feels faster. Measure it, repeat it, compare it and explain why.** 🧠

A good engineer improves performance.

A great engineer can prove that the improvement is real, reproducible and worth its trade-offs. 🔬

Aur haan, benchmark chalate waqt background mein 50 Chrome tabs mat khol dena. 😂💻

**Define → Measure → Compare → Analyse → Verify → Document.** 🚀

## SQLITE L6 — MODULE 03 LEARNING MATERIAL COMPLETE 🎉
