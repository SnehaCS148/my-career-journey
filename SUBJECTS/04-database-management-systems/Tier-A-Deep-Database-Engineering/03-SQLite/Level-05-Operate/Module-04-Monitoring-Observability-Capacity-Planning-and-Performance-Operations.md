# SQLite L5 — Operate 📊
## Module 04 — Monitoring, Observability, Capacity Planning and Performance Operations 🔍

**Suggested filename:** `04-monitoring-observability-capacity-planning-and-performance-operations.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L5 — Operate ⚙️  
**Technology:** SQLite 🗄️  
**Prerequisites:** SQLite L1–L4 and SQLite L5 Modules 01–03 📚

---

# 1. Welcome to Database Monitoring! 🧠

Imagine that you developed a learning application called LearnSphere. 🎓

Initially, everything works perfectly.

- Students can register. 👨‍🎓
- Notes load quickly. 📚
- Quizzes work correctly. 📝
- Learning progress is saved. 📊

But after a few months, problems start appearing.

Users report:

- Pages are loading slowly.
- Saving notes sometimes takes longer.
- The database file is growing.
- Application memory consumption is increasing.
- Some requests fail with database-lock errors.

You investigate the code.

Everything looks normal.

Now comes the important question:

**How do you know what is actually happening inside your running system?** 🤔

This is where monitoring and observability become essential.

## 1.1 What Is Database Monitoring? 🔍

Database monitoring is the continuous or periodic collection and evaluation of information about database health, performance, resource usage and operational behaviour.

In simple words:

**Monitoring means checking whether your database is behaving as expected.** 😎

## 1.2 What Is Observability? 🧩

Observability is the ability to understand a system's internal behaviour using information produced by that system.

Imagine a doctor examining a patient.

The doctor may check:

- Temperature.
- Heart rate.
- Blood pressure.
- Oxygen level.

These measurements help identify possible problems.

Database observability works similarly.

| Human body | Database system |
|---|---|
| Heart rate | Transaction activity |
| Temperature | Resource pressure |
| Blood pressure | Operational workload |
| Breathing | Application responsiveness |
| Medical examination | Database diagnostics |

A single metric rarely explains the entire problem.

We need multiple signals.

---

# 2. Monitoring vs Observability vs Logging 📡

These three concepts are related but different.

## 2.1 Monitoring

Monitoring answers:

> Is the system healthy?

Examples:

- Is the database accessible?
- Is storage almost full?
- Are database operations failing?
- Is the WAL growing continuously?

## 2.2 Logging

Logging records individual events.

Example:

```text id="5qahz3"
2026-12-20 10:15:20
INFO: Database connection established

2026-12-20 10:15:25
INFO: Student record inserted

2026-12-20 10:15:30
WARNING: Database busy error detected
```

Logs provide historical details about what happened.

## 2.3 Observability

Observability combines different signals to help explain why something happened.

For example:

- Logs show a database-busy error.
- Metrics show increased write activity.
- Traces show a request waiting for a transaction.
- Application context reveals a long-running operation.

Together, these signals provide a stronger explanation.

## 2.4 Visual Comparison

```text id="wkkzmd"
                 DATABASE SYSTEM
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       METRICS         LOGS         TRACES
          |             |             |
          v             v             v
       Numbers        Events       Request path
          |             |             |
          +-------------+-------------+
                        |
                        v
                  OBSERVABILITY
                        |
                        v
                 ROOT-CAUSE ANALYSIS
```

---

# 3. The Four Golden Signals of Monitoring 📊

A useful monitoring foundation comes from four important signals.

1. Latency.
2. Traffic.
3. Errors.
4. Saturation.

Let's understand them using an application example.

## 3.1 Latency ⏱️

Latency measures how long an operation takes.

Suppose a student opens their notes.

The application takes 200 milliseconds to return the result.

That duration is the request latency.

Example:

| Operation | Illustrative latency |
|---|---:|
| Read student profile | 10 ms |
| Load notes | 35 ms |
| Search course records | 80 ms |
| Complex report | 250 ms |

These are illustrative values, not SQLite performance guarantees.

### Important Percentiles

Average latency does not tell the whole story.

Consider:

```text id="scd2r7"
REQUEST TIMES

10 ms
12 ms
11 ms
15 ms
13 ms
14 ms
900 ms
```

Most requests are fast, but one request is extremely slow.

This is why percentiles matter.

| Metric | Meaning |
|---|---|
| p50 | Median request latency |
| p95 | 95% of observations are at or below this value |
| p99 | 99% of observations are at or below this value |

If p99 increases significantly, some users may be experiencing very slow operations even when average latency looks acceptable.

## 3.2 Traffic 🚦

Traffic measures how much work the application is receiving.

Examples:

- Requests per second.
- Database operations per second.
- Transactions per minute.
- Number of active connections.

For SQLite, remember that the number of connections is not the same as the number of concurrent writers.

SQLite permits multiple readers in supported configurations but serialises writes to a database file.

## 3.3 Errors 🚨

Error monitoring identifies failed operations.

Examples:

- `SQLITE_BUSY`.
- `SQLITE_LOCKED`.
- `SQLITE_FULL`.
- `SQLITE_IOERR`.
- `SQLITE_CORRUPT`.

These errors indicate different situations.

Do not treat every database error as the same problem.

## 3.4 Saturation 🔥

Saturation indicates how close a resource is to its practical capacity.

Examples:

- CPU pressure.
- Memory pressure.
- Disk space consumption.
- Storage I/O pressure.
- Connection or worker exhaustion.

A database can become slow because the surrounding machine is overloaded.

The query itself may not be the only problem.

## 3.5 Golden Signals Dashboard

```text id="h8g2a1"
          DATABASE HEALTH
                 |
      +----------+----------+
      |          |          |
      v          v          v
   LATENCY     TRAFFIC    ERRORS
      |          |          |
      +----------+----------+
                 |
                 v
             SATURATION
                 |
                 v
          OPERATIONAL ALERTS
```

---

# 4. Understanding SQLite's Monitoring Architecture 🧩

SQLite is embedded.

That means its monitoring model is different from a traditional database server.

A PostgreSQL deployment may expose server-wide statistics through built-in system views.

SQLite does not provide an equivalent central database-server monitoring process in its ordinary embedded architecture.

Most operational monitoring is implemented through:

- Application instrumentation.
- SQLite PRAGMA inspection.
- Query timing.
- Operating-system metrics.
- File-system monitoring.
- Application logs.
- Backup job records.

## 4.1 Monitoring Architecture

```text id="0fwj71"
             APPLICATION
                  |
          +-------+-------+
          |       |       |
          v       v       v
       SQLITE   LOGS    METRICS
          |       |       |
          v       v       v
      PRAGMAS  EVENTS  MEASUREMENTS
          |       |       |
          +-------+-------+
                  |
                  v
          MONITORING ENGINE
                  |
                  v
           ALERTING SYSTEM
                  |
                  v
         ENGINEERING DASHBOARD
```

This architecture is a proposed application-level monitoring design.

---

# 5. Monitoring Database Health 🩺

Before measuring performance, determine whether the database is healthy.

## 5.1 Basic Health Checks

Important checks include:

1. Can the application open the database?
2. Is the expected schema present?
3. Is the database writable when required?
4. Are foreign keys enabled?
5. Is the journal mode correct?
6. Is sufficient disk space available?
7. Is the database structurally consistent?

## 5.2 Inspect SQLite Version

```sql id="c8d0sx"
SELECT sqlite_version();
```

This matters because the application may behave differently across SQLite versions.

## 5.3 Inspect Important PRAGMAs

```sql id="e6m8zv"
PRAGMA journal_mode;
PRAGMA synchronous;
PRAGMA foreign_keys;
PRAGMA busy_timeout;
PRAGMA page_size;
PRAGMA cache_size;
```

These help inspect configuration.

Remember that some PRAGMA values are connection-specific while others are associated with the database file or runtime configuration.

## 5.4 Database Integrity Check

```sql id="7zq6bi"
PRAGMA quick_check;
```

For a more comprehensive structural check:

```sql id="8y9m4x"
PRAGMA integrity_check;
```

The full integrity check may be expensive on a large database.

Do not automatically run it on every application request or every lightweight health probe.

## 5.5 Health Check vs Deep Diagnostic

| Health check | Deep diagnostic |
|---|---|
| Lightweight | Potentially expensive |
| Frequent | Scheduled or incident-driven |
| Checks availability | Investigates structural and operational conditions |
| Suitable for readiness | Suitable for maintenance and investigation |

---

# 6. Measuring Query Performance ⏱️

Now let's measure actual database operations.

A common beginner mistake is assuming that a query is fast because it looks simple.

Never judge performance only by reading SQL.

Measure it.

## 6.1 Basic Python Timing

```python id="9nq2zr"
import sqlite3
import time


connection = sqlite3.connect("learnsphere.db")


start = time.perf_counter()

connection.execute(
    "SELECT * FROM students WHERE id = ?",
    (10,)
).fetchone()

end = time.perf_counter()

duration = end - start

print("Query duration:", duration)
```

`time.perf_counter()` is useful for measuring elapsed time.

## 6.2 What Does This Measurement Include?

Depending on where timing begins and ends, the result may include:

- Python execution overhead.
- Driver overhead.
- SQLite execution.
- File access.
- Result fetching.

It is not necessarily a pure measurement of SQLite's internal query execution time.

## 6.3 Measure Different Operations Separately

Do not combine everything into one number.

Measure:

- Connection creation.
- Query execution.
- Result fetching.
- Transaction commit.
- Backup creation.

This makes bottleneck identification easier.

---

# 7. Query Plan Monitoring 🔬

SQLite provides tools to inspect how queries are planned.

The most useful beginner-facing command is:

```sql id="1zkv1d"
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

It can provide information about:

- Table scans.
- Index searches.
- Index usage.
- Temporary sorting structures.
- Join access patterns.

## 7.1 SCAN vs SEARCH

A simplified interpretation:

```text id="3w2ak5"
SCAN
 |
 v
Visit table entries
to evaluate the query


SEARCH
 |
 v
Use an access path
to locate matching entries
```

A `SCAN` is not automatically bad.

For a small table, scanning everything may be perfectly reasonable.

A `SEARCH` is not automatically fast.

Performance depends on data size, selectivity, page access, cache state and other factors.

## 7.2 Example

Without an index:

```sql id="4mwx6v"
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

With an index:

```sql id="n4x6md"
CREATE INDEX idx_students_email
ON students(email);
```

Inspect the plan again:

```sql id="6tybcn"
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

The planner may now choose an index-based search.

## 7.3 Important Engineering Rule

An index is not free.

It consumes:

- Storage.
- Write-maintenance work.
- Additional cache resources.

Create indexes based on observed workloads.

---

# 8. Monitoring Database Size and Storage Growth 📦

Database growth is an important operational signal.

Imagine your application starts with a small database.

After several months, users upload more notes and create more records.

The database grows.

If storage capacity is not monitored, the application may eventually fail.

## 8.1 Inspect Database File Size

Python example:

```python id="m0v8ad"
from pathlib import Path

database_path = Path("learnsphere.db")

if database_path.exists():
    size = database_path.stat().st_size

    print("Database size:", size, "bytes")
```

## 8.2 Inspect Page Information

```sql id="8o3qvp"
PRAGMA page_size;
PRAGMA page_count;
PRAGMA freelist_count;
```

These provide useful information about the database's page structure.

A rough database page-space calculation is:

\[
\text{Page Space} =
\text{page\_size} \times \text{page\_count}
\]

For example, if:

- Page size = 4096 bytes.
- Page count = 1000.

Then:

\[
4096 \times 1000 = 4,096,000 \text{ bytes}
\]

This estimates the database's page-based file size.

## 8.3 What Is `freelist_count`?

SQLite maintains a freelist of unused pages.

These pages may be reused by future database operations.

A high freelist count does not automatically mean corruption or a problem.

It indicates that the database currently has unused pages available for reuse.

---

# 9. Monitoring WAL Growth 🔄

WAL monitoring is particularly important.

Recall:

```text id="o9b4kz"
          MAIN DATABASE
                 |
                 |
             WAL FILE
                 |
                 v
         COMMITTED CHANGES
                 |
                 v
          CHECKPOINT LATER
```

A WAL file may grow when checkpointing cannot fully advance.

One possible reason is a long-running reader retaining an older snapshot.

## 9.1 Inspect WAL File Size

```python id="k5p2sd"
from pathlib import Path


database = Path("learnsphere.db")
wal = Path(str(database) + "-wal")


if wal.exists():
    print("WAL bytes:", wal.stat().st_size)
else:
    print("WAL file not present")
```

The absence of a WAL file at a particular moment is not necessarily a problem.

## 9.2 Inspect Checkpoint Status

```sql id="h1u7sm"
PRAGMA wal_checkpoint(PASSIVE);
```

This command can provide checkpoint status information.

Understand its result before drawing conclusions.

## 9.3 Common WAL Growth Causes

- Long-running read transactions.
- Frequent write activity.
- Checkpoint delays.
- Readers retaining old snapshots.
- Operational misconfiguration.

## 9.4 WAL Monitoring Strategy

Monitor:

- WAL file size.
- Checkpoint results.
- Long-running transactions.
- Write activity.
- Storage availability.

Do not automatically run `TRUNCATE` checkpoints simply because the WAL file appears large.

Investigate why it is growing.

---

# 10. Application-Level Metrics 📈

Because SQLite is embedded, application-level metrics are extremely important.

Let's design useful metrics.

| Metric | Meaning |
|---|---|
| `db_query_duration_seconds` | Query execution duration |
| `db_transaction_duration_seconds` | Transaction duration |
| `db_operation_total` | Total database operations |
| `db_error_total` | Total database errors |
| `db_busy_total` | Busy errors |
| `db_database_size_bytes` | Main database file size |
| `db_wal_size_bytes` | WAL file size |
| `db_backup_age_seconds` | Age of latest successful backup |

These are proposed metric names, not built-in SQLite metrics.

## 10.1 Why Transaction Duration Matters

Imagine a transaction:

```text id="n8q1rb"
BEGIN
  |
  v
READ DATA
  |
  v
PERFORM WORK
  |
  v
WAIT FOR NETWORK
  |
  v
UPDATE DATA
  |
  v
COMMIT
```

The network wait is unnecessary inside the database transaction.

A long transaction may hold resources and increase contention.

Prefer:

```text id="2uywke"
PERFORM EXTERNAL WORK
        |
        v
BEGIN SHORT TRANSACTION
        |
        v
READ / UPDATE
        |
        v
COMMIT
```

Keep transactions as short as practical.

---

# 11. Error Monitoring and Classification 🚨

Not all SQLite errors mean the same thing.

Let's examine important error classes.

| Error | Possible meaning |
|---|---|
| `SQLITE_BUSY` | Database locking contention |
| `SQLITE_LOCKED` | Locking conflict, often involving connection or shared-cache behaviour |
| `SQLITE_FULL` | Storage capacity exhausted |
| `SQLITE_IOERR` | Input/output failure |
| `SQLITE_CORRUPT` | Database structure corruption detected |
| `SQLITE_READONLY` | Write attempted against a read-only database |

## 11.1 Why Classification Matters

Imagine an application repeatedly encounters `SQLITE_FULL`.

Increasing the busy timeout will not solve the problem.

The actual issue is storage capacity.

Similarly, if `SQLITE_BUSY` occurs frequently, you should investigate transaction duration and write contention.

## 11.2 Example Error Logging

```python id="8v7q4x"
import sqlite3
import logging


logging.basicConfig(
    level=logging.INFO
)


def execute_query(connection, query, parameters=()):
    try:
        return connection.execute(
            query,
            parameters
        )

    except sqlite3.Error as error:
        logging.exception(
            "Database operation failed"
        )

        raise
```

Avoid logging passwords, access tokens, private notes or encryption keys.

Also avoid treating every SQLite exception as a retryable error.

---

# 12. Capacity Planning — Understanding Future Resource Needs 🏗️

Now we reach one of the most important operational concepts.

Capacity planning means estimating the resources a system will need to continue operating within acceptable limits as workload and data grow.

In simple words:

**Capacity planning means preparing for tomorrow's workload before tomorrow arrives.** 🧠

## 12.1 Imagine Database Growth

Suppose your application stores student records.

Initially:

```text id="n6n8xm"
MONTH 1
Database: Small
Users: Few
Operations: Low
```

After several months:

```text id="m1g8cp"
MONTH 6
Database: Larger
Users: More
Operations: Higher
```

After a year:

```text id="a3c7vd"
MONTH 12
Database: Much larger
Users: More concurrent activity
Storage: Increasing
```

If your architecture does not account for growth, performance and reliability may degrade.

## 12.2 Important Capacity Dimensions

| Resource | What to monitor |
|---|---|
| Disk | Available and consumed space |
| Memory | Application and SQLite cache usage |
| CPU | Processing pressure |
| I/O | Read/write latency and throughput |
| Database | File growth and page count |
| Workload | Read/write activity |
| Concurrency | Active operations and write contention |

## 12.3 Estimate Database Growth

Suppose your database currently contains:

- 100,000 records.
- Average stored record footprint of 500 bytes.

A simplified estimate:

\[
100000 \times 500 = 50,000,000 \text{ bytes}
\]

That is approximately 50 MB in decimal units.

However, actual database size includes:

- Page overhead.
- Indexes.
- Record headers.
- Free pages.
- Overflow pages.
- Metadata.

Therefore, record-size multiplication is only a rough estimate.

---

# 13. Storage Capacity Forecasting 📦

Let's build a simple capacity model.

Suppose:

- Current database size = 500 MB.
- Monthly growth = 50 MB.

After six months:

\[
500 + (50 \times 6) = 800 \text{ MB}
\]

This is a linear-growth estimate.

Actual growth may be non-linear.

## 13.1 Python Capacity Calculator

```python id="w4n9hs"
current_size_mb = 500
monthly_growth_mb = 50
months = 6

future_size_mb = (
    current_size_mb +
    monthly_growth_mb * months
)

print("Estimated future size:", future_size_mb, "MB")
```

Output:

```text id="f0n9ap"
Estimated future size: 800 MB
```

The result is illustrative.

A real forecast should use measured historical growth and account for workload changes.

## 13.2 Why Leave Free Space?

Do not plan to consume every available byte.

Database operations may need temporary space for:

- Journal files.
- WAL files.
- Temporary sorting.
- Index creation.
- VACUUM.
- Backup creation.

Storage planning must include operational headroom.

---

# 14. Memory and Cache Monitoring 🧠

SQLite uses an internal page cache.

The cache helps reduce repeated disk reads.

But cache memory is not unlimited.

## 14.1 What Is a Page Cache?

Imagine a library.

Instead of visiting the storage room every time you need a book, you keep frequently used books nearby.

The page cache works similarly.

```text id="7m8q2s"
            QUERY REQUEST
                  |
                  v
             PAGE NEEDED
                  |
                  v
            CHECK CACHE
                  |
             +----+----+
             |         |
           FOUND     NOT FOUND
             |         |
             v         v
          CACHE      STORAGE
             |         |
             +----+----+
                  |
                  v
             QUERY CONTINUES
```

## 14.2 Inspect Cache Configuration

```sql id="9p6j1z"
PRAGMA cache_size;
```

Remember that `cache_size` is a configuration value, not a complete measurement of actual process memory consumption.

Use operating-system or application-level memory metrics for real memory monitoring.

## 14.3 Why Excessive Cache Configuration Is Dangerous

If an application uses too much memory:

- Other processes may struggle.
- The operating system may swap.
- Application responsiveness may decrease.
- Memory pressure may cause failures.

Choose cache settings based on the overall memory budget.

---

# 15. Performance Operations and Maintenance 🔧

Monitoring identifies problems.

Performance operations address them.

Let's examine important SQLite maintenance activities.

## 15.1 ANALYZE

The `ANALYZE` command gathers statistics that can help SQLite's query planner make better decisions.

```sql id="h7w3nf"
ANALYZE;
```

These statistics help the query planner estimate the characteristics of data.

## 15.2 PRAGMA optimize

SQLite provides:

```sql id="s5u9xb"
PRAGMA optimize;
```

It can perform useful optimisation-related maintenance based on available information.

Its behaviour has evolved across SQLite versions.

Use guidance appropriate to your deployed version.

## 15.3 VACUUM

`VACUUM` rebuilds the database and can reclaim unused space.

```sql id="z8m2wd"
VACUUM;
```

However, it may:

- Consume significant I/O.
- Require additional temporary disk space.
- Take time.
- Interact with concurrent database activity.

Do not run it blindly during peak workload.

## 15.4 WAL Checkpointing

```sql id="q2y7mn"
PRAGMA wal_checkpoint(PASSIVE);
```

Checkpointing moves eligible WAL content into the main database.

Checkpoint policy should account for reader activity and application workload.

## 15.5 Maintenance Decision Table

| Operation | Main purpose | Operational concern |
|---|---|---|
| ANALYZE | Refresh planner statistics | Workload and maintenance cost |
| PRAGMA optimize | Perform appropriate optimisation work | Version-specific behaviour |
| VACUUM | Rebuild and reclaim space | I/O and temporary space |
| WAL checkpoint | Transfer WAL content | Reader and writer activity |

---

# 16. Alerting — Knowing When Something Is Wrong 🚨

Monitoring becomes more useful when it can alert engineers.

An alert is a notification that a measured condition requires attention.

Examples:

- Database file is approaching a storage limit.
- Backup is overdue.
- WAL size is growing unexpectedly.
- Database-busy errors are increasing.
- Query latency is exceeding the service objective.

## 16.1 Example Alert Rules

These are illustrative policies, not universal thresholds.

| Condition | Example response |
|---|---|
| Disk usage above 85% | Storage warning |
| Backup age exceeds policy | Backup alert |
| Repeated `SQLITE_FULL` | Critical incident |
| p99 latency increases sharply | Performance investigation |
| WAL growth remains abnormal | Checkpoint investigation |
| Integrity check fails | Recovery incident |

## 16.2 Alert Quality

A good alert should answer:

1. What happened?
2. How serious is it?
3. Which component is affected?
4. When did it begin?
5. What should the engineer investigate?

Avoid alerts that simply say:

```text id="z0p3vl"
Something went wrong.
```

That is not very helpful. 😂

---

# 17. Monitoring Dashboard Design 📊

Let's design an operational dashboard.

```text id="b3q1rt"
+------------------------------------------+
|          SQLITE OPERATIONS               |
+------------------------------------------+
|                                          |
| DATABASE HEALTH         HEALTHY          |
|                                          |
| DATABASE SIZE           420 MB           |
| WAL SIZE                 8 MB            |
|                                          |
| QUERY P95               35 ms            |
| QUERY P99               90 ms            |
|                                          |
| DATABASE ERRORS         2                |
| BACKUP AGE              3 hours          |
|                                          |
| DISK USAGE              62%              |
|                                          |
| LAST BACKUP             SUCCESS          |
|                                          |
+------------------------------------------+
```

The displayed values are illustrative.

A real dashboard should obtain its values from actual application metrics and system measurements.

## 17.1 Dashboard Categories

### Health

- Database accessibility.
- Schema verification.
- Structural check status.

### Performance

- Query latency.
- Transaction latency.
- Error frequency.

### Storage

- Main database size.
- WAL size.
- Free disk space.

### Reliability

- Backup age.
- Backup success.
- Restore-test status.

### Workload

- Read operations.
- Write operations.
- Active connections.
- Transaction duration.

---

# 18. Building a SQLite Monitoring Engine 🛠️

Now let's create a small monitoring component.

Create:

`sqlite_monitor.py`

```python id="u5c3rh"
import sqlite3
from pathlib import Path
import time


DATABASE = Path("learnsphere.db")


def collect_metrics():
    if not DATABASE.exists():
        raise FileNotFoundError(
            "Database not found"
        )

    connection = sqlite3.connect(
        DATABASE,
        timeout=5
    )

    try:
        start = time.perf_counter()

        connection.execute(
            "SELECT 1"
        ).fetchone()

        query_duration = (
            time.perf_counter() - start
        )

        page_size = connection.execute(
            "PRAGMA page_size"
        ).fetchone()[0]

        page_count = connection.execute(
            "PRAGMA page_count"
        ).fetchone()[0]

        database_size = DATABASE.stat().st_size

        wal_path = Path(
            str(DATABASE) + "-wal"
        )

        wal_size = (
            wal_path.stat().st_size
            if wal_path.exists()
            else 0
        )

        return {
            "query_duration_seconds": query_duration,
            "page_size": page_size,
            "page_count": page_count,
            "database_size_bytes": database_size,
            "wal_size_bytes": wal_size,
        }

    finally:
        connection.close()


if __name__ == "__main__":
    print(collect_metrics())
```

## 18.1 What Does This Monitor?

- Database accessibility.
- A simple query's elapsed time.
- Page size.
- Page count.
- Main database file size.
- WAL file size.

## 18.2 What Does It Not Monitor?

It does not provide a complete monitoring solution.

It does not directly measure:

- Actual SQLite internal cache utilisation.
- All query execution times.
- Historical trends.
- System-wide disk latency.
- Every active transaction.
- Full database health.

This distinction matters.

A monitoring script should never claim to measure something it does not actually observe.

---

# 19. Historical Metrics and Trend Analysis 📈

One measurement tells you the current state.

Historical measurements tell you how the system is changing.

Suppose database size is measured every day.

```text id="a7w4pd"
DAY 1     100 MB
DAY 2     110 MB
DAY 3     120 MB
DAY 4     130 MB
DAY 5     140 MB
```

This shows consistent growth.

But suppose:

```text id="q9c1zm"
DAY 1     100 MB
DAY 2     102 MB
DAY 3     105 MB
DAY 4     200 MB
DAY 5     205 MB
```

The sudden increase deserves investigation.

Possible causes:

- Bulk data import.
- Unexpected logging.
- Index creation.
- Application bug.
- Large user uploads.

## 19.1 Store Historical Measurements

A simple monitoring table:

```sql id="f4n2sw"
CREATE TABLE monitoring_metrics (
    id INTEGER PRIMARY KEY,
    metric_name TEXT NOT NULL,
    metric_value REAL NOT NULL,
    recorded_at TEXT NOT NULL
);
```

Example insertion:

```sql id="w9j7ck"
INSERT INTO monitoring_metrics (
    metric_name,
    metric_value,
    recorded_at
)
VALUES (
    'database_size_bytes',
    5000000,
    CURRENT_TIMESTAMP
);
```

For a production monitoring system, consider the overhead of storing metrics in the same SQLite database being monitored.

A separate monitoring store or external metrics system may be more appropriate for larger deployments.

---

# 20. Little's Law and Operational Capacity 🧮

Little's Law connects:

- Average number of items in a system.
- Arrival rate.
- Average time spent in the system.

Formula:

\[
L = \lambda W
\]

Where:

- \(L\) = Average number of items in the system.
- \(\lambda\) = Average arrival rate.
- \(W\) = Average time spent in the system.

## Example

Suppose:

- Average request arrival rate = 20 requests per second.
- Average request duration = 0.1 seconds.

Then:

\[
L = 20 \times 0.1
\]

\[
L = 2
\]

The average number of requests in the system is approximately 2 under the model's assumptions.

This does not mean SQLite can support only two connections or two users.

It describes average in-system work, not SQLite's writer capacity.

Remember:

**SQLite's single-writer model remains an important concurrency constraint regardless of Little's Law.** 🧠

---

# 21. SQLite Capacity Limits and Scaling Decisions 🚀

SQLite is excellent for many embedded and local-first workloads.

However, operational monitoring may reveal that the workload is no longer a good fit.

Possible warning signs:

- Frequent write contention.
- Increasing write latency.
- Many independent application instances needing shared writes.
- Multi-host shared-database requirements.
- Growing operational complexity.

## 21.1 When to Reconsider the Architecture

```text id="r3zq1a"
          SQLITE WORKLOAD
                 |
                 v
          MONITOR METRICS
                 |
                 v
       ARE REQUIREMENTS SATISFIED?
                 |
          +------+------+
          |             |
         YES            NO
          |             |
          v             v
      CONTINUE       INVESTIGATE
                         |
                         v
                ARCHITECTURE REVIEW
                         |
                         v
                CONSIDER ALTERNATIVES
```

Potential alternatives include:

- PostgreSQL.
- MySQL.
- A service-based database architecture.

But do not migrate just because a database file becomes large.

Choose based on actual workload, concurrency, availability and operational requirements.

---

# 22. DHritii Companion OS — Monitoring Architecture 🧠

Let's apply these ideas to our long-term project.

Consider a proposed local-first DHritii deployment.

SQLite stores device-local information.

A cloud service may handle shared information.

## 22.1 Proposed Architecture

```text id="5r8m2d"
              DHRITII CLIENT
                    |
                    v
              LOCAL SERVICES
                    |
                    v
              SQLITE DATABASE
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
     METRICS      LOGS       BACKUPS
        |           |           |
        +-----------+-----------+
                    |
                    v
             LOCAL MONITOR
                    |
                    v
             HEALTH REPORT
                    |
                    v
             CLOUD SYNC API
```

## 22.2 Important Metrics

| Area | Example signal |
|---|---|
| Local storage | Database size |
| Concurrency | Busy errors |
| Performance | Query latency |
| Reliability | Backup age |
| Recovery | Restore-test result |
| Synchronisation | Pending outbox items |
| Availability | Database accessibility |

## 22.3 Architecture Questions

1. How frequently should local metrics be collected?
2. Should sensitive metrics be synchronised to the cloud?
3. How should offline monitoring work?
4. How should monitoring behave when the device is low on storage?
5. How should users be notified about failed backups?
6. Should database diagnostics be included in support reports?

These decisions should be based on privacy, reliability and operational requirements.

---

# 23. Practical Assignment — SQLite Operations Dashboard 🏆

Build:

**SQLite Monitoring and Capacity Planning Dashboard** 📊

## Required Features

### Feature 01 — Database Health

- Verify database accessibility.
- Inspect SQLite version.
- Check expected schema.
- Inspect important PRAGMAs.

### Feature 02 — Performance

- Measure query latency.
- Measure transaction duration.
- Record operation counts.
- Track database errors.

### Feature 03 — Storage

- Monitor database file size.
- Monitor WAL size.
- Inspect page count.
- Inspect free disk space.

### Feature 04 — Reliability

- Track latest backup.
- Track backup age.
- Track backup success.
- Track restore-test status.

### Feature 05 — Capacity Planning

- Estimate future database growth.
- Track historical size.
- Identify unusual growth.
- Report storage headroom.

### Feature 06 — Alerting

- Alert when backup is overdue.
- Alert when disk space is low.
- Alert on repeated database errors.
- Alert on abnormal WAL growth.

## Example Report

```text id="j7v4cn"
SQLITE OPERATIONS REPORT

Database:
learnsphere.db

SQLite version:
DETECTED

Database health:
HEALTHY

Database size:
420 MB

WAL size:
8 MB

Query p95:
MEASURED VALUE

Busy errors:
MEASURED COUNT

Backup age:
MEASURED VALUE

Storage headroom:
MEASURED VALUE

Capacity status:
NORMAL / WARNING / CRITICAL
```

Do not hard-code measurement results into your report.

Every metric should come from an actual measurement.

---

# 24. AKTU Examination Preparation 🎓

## Short Questions

1. Define database monitoring.
2. Define observability.
3. Differentiate monitoring and logging.
4. Explain latency.
5. What is throughput?
6. What are p95 and p99?
7. Define saturation.
8. What is query-plan monitoring?
9. What is `EXPLAIN QUERY PLAN`?
10. What is `PRAGMA page_count`?
11. What is `PRAGMA freelist_count`?
12. What is WAL monitoring?
13. Define capacity planning.
14. What is database growth forecasting?
15. What is a monitoring alert?

## Long Questions

### Q1. Explain database monitoring and observability.

Include:

- Metrics.
- Logs.
- Traces.
- Health checks.
- Error monitoring.
- Alerting.

### Q2. Explain important database performance metrics.

Include:

- Latency.
- Throughput.
- p95.
- p99.
- Error rate.
- Resource saturation.

### Q3. Explain SQLite database storage monitoring.

Include:

- Page size.
- Page count.
- Freelist count.
- Database file size.
- WAL size.
- Disk capacity.

### Q4. Explain database capacity planning.

Include:

- Workload analysis.
- Growth forecasting.
- Storage headroom.
- Memory.
- CPU.
- I/O.
- Scaling decisions.

### Q5. Explain SQLite operational maintenance.

Include:

- ANALYZE.
- PRAGMA optimize.
- VACUUM.
- WAL checkpointing.
- Performance investigation.

---

# 25. GATE-Oriented Concept Checks 🧠

### Question 1

Which of the following is a latency percentile?

A. p95  
B. Database page size  
C. WAL frame count  
D. Foreign-key count

**Answer: A.**

### Question 2

Which command provides information about SQLite's database page count?

A. `PRAGMA page_count`  
B. `PRAGMA foreign_keys`  
C. `PRAGMA journal_mode`  
D. `PRAGMA synchronous`

**Answer: A.**

### Question 3

Which of the following is one of the four golden monitoring signals?

A. Saturation  
B. Normalisation  
C. Decomposition  
D. Referential integrity

**Answer: A.**

### Question 4

What does Little's Law describe?

A. Relationship between average system population, arrival rate and time in system.  
B. Database encryption strength.  
C. SQL query syntax.  
D. B-tree node splitting.

**Answer: A.**

### Question 5

Which statement about `EXPLAIN QUERY PLAN` is correct?

A. It provides information about query planning.  
B. It guarantees exact execution time.  
C. It automatically creates every required index.  
D. It performs database backup.

**Answer: A.**

---

# 26. Knowledge Check — Operations Engineer Mode 🧩

Try answering these without reading the module again.

1. What is database monitoring?
2. What is observability?
3. Differentiate logs, metrics and traces.
4. Explain the four golden signals.
5. What is latency?
6. What do p95 and p99 represent?
7. What is traffic?
8. What is saturation?
9. Why is application-level monitoring important for SQLite?
10. How can database health be checked?
11. What is `EXPLAIN QUERY PLAN`?
12. What does `SCAN` mean?
13. What does `SEARCH` mean?
14. What is the purpose of `page_count`?
15. What does `freelist_count` indicate?
16. Why should WAL growth be monitored?
17. How can long-running readers affect checkpointing?
18. What is capacity planning?
19. How can database growth be estimated?
20. Why should storage headroom be maintained?
21. What is the role of `ANALYZE`?
22. What does `PRAGMA optimize` do?
23. What are the operational risks of VACUUM?
24. Explain Little's Law.
25. When should a database architecture be reconsidered?

---

# 27. Module 04 Mastery Checklist 🏅

You should independently be able to:

- [ ] Explain monitoring and observability.
- [ ] Differentiate metrics, logs and traces.
- [ ] Understand the four golden signals.
- [ ] Measure query latency.
- [ ] Interpret p95 and p99.
- [ ] Monitor SQLite errors.
- [ ] Inspect database health.
- [ ] Use `EXPLAIN QUERY PLAN`.
- [ ] Monitor database file size.
- [ ] Inspect page count and freelist count.
- [ ] Monitor WAL growth.
- [ ] Understand cache configuration.
- [ ] Estimate database growth.
- [ ] Plan storage capacity.
- [ ] Apply operational maintenance.
- [ ] Design useful alerts.
- [ ] Build a monitoring dashboard.
- [ ] Investigate performance degradation.
- [ ] Identify when architecture changes may be needed.

---

# 28. Knowledge Bridge — Module 05 Is Next 🌉

We have learned how to observe the database, collect metrics, investigate performance and plan future capacity. 📊

But there is one final operational challenge.

Imagine:

- The database becomes unavailable.
- Backups stop working.
- Disk usage suddenly reaches 100%.
- Users report failed transactions.
- A deployment introduces a schema problem.

Who responds?

What should happen first?

How do we avoid making the incident worse?

This brings us to the final SQLite L5 module.

## Module 05 — Incident Response, Maintenance Automation and Production Operations Capstone 🚨

We will combine everything:

- Incident classification.
- Operational runbooks.
- Root-cause investigation.
- Recovery coordination.
- Maintenance automation.
- Deployment operations.
- Alert handling.
- Reliability reporting.
- Complete production operations capstone.

---

# FINAL MESSAGE ❤️

Bhai, ek line yaad rakhna. 🥹

**If you cannot observe a system, you cannot reliably understand or operate it.** 🧠

Production engineering is not about waiting for users to report problems.

It is about detecting abnormal behaviour, understanding its cause and responding before it becomes a major incident. 🛡️

Aur haan, database ko monitor nahi karoge toh ek din database tumhe monitor karne lagega — error messages ke through. 😂📉

**Measure → Observe → Analyse → Alert → Investigate → Improve.** 🚀
