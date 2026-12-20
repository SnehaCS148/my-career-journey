# Module 03 — Monitoring, Capacity Planning, Incident Response and Operational Automation

**Subject:** Database Management Systems & Database Engineering  
**Technology:** PostgreSQL  
**Tier:** A — Deep Engineering  
**Mastery Level:** L5 — Operate  
**Module:** 03 of 03  
**Filename:** `03-monitoring-capacity-planning-incident-response-and-operational-automation.md`

---

# 1. Welcome to the Database Control Room! 🚀

Imagine that you are operating an online university platform. 🎓

At the beginning, everything is peaceful:

- 100 students are using the platform.
- Students are watching lessons.
- Teachers are uploading assignments.
- The database is processing registrations.
- Your application is responding quickly.

Then your platform becomes popular. 📈

Suddenly:

- 10,000 students log in.
- 2,000 students submit assignments simultaneously.
- Database queries become slower.
- Connections start accumulating.
- Disk usage increases.
- Background maintenance falls behind.
- Some users receive errors.

Your database server is still running, but your application is becoming unusable. 😵‍💫

**This is where database operations engineering begins.**

A database engineer must answer questions such as:

1. What exactly is becoming slow?
2. Is the problem CPU, RAM, storage, network or database contention?
3. Which queries are responsible?
4. Are transactions blocking one another?
5. Is the database running out of connections?
6. Is autovacuum keeping up?
7. Is replication healthy?
8. How much storage will we need next month?
9. What should happen when an alert fires?
10. How can we prevent the same incident from happening again?

Our mission is to build the ability to answer these questions using evidence rather than guesses. 🔬

## The database engineer's control room

```text
                 ┌────────────────────────────┐
                 │       APPLICATION          │
                 │ Users • APIs • Services    │
                 └──────────────┬─────────────┘
                                │
                                ▼
                 ┌────────────────────────────┐
                 │       POSTGRESQL           │
                 │ Queries • Transactions     │
                 │ Storage • WAL • Vacuum     │
                 └──────────────┬─────────────┘
                                │
             ┌──────────────────┼──────────────────┐
             ▼                  ▼                  ▼
      ┌────────────┐     ┌────────────┐     ┌────────────┐
      │   METRICS  │     │    LOGS    │     │   TRACES   │
      │ Numbers    │     │ Events     │     │ Journeys   │
      └──────┬─────┘     └──────┬─────┘     └──────┬─────┘
             └──────────────────┼──────────────────┘
                                ▼
                 ┌────────────────────────────┐
                 │     OBSERVABILITY          │
                 │ Understand system behaviour│
                 └──────────────┬─────────────┘
                                ▼
                 ┌────────────────────────────┐
                 │      ALERTING              │
                 │ Detect abnormal behaviour  │
                 └──────────────┬─────────────┘
                                ▼
                 ┌────────────────────────────┐
                 │      ENGINEER              │
                 │ Diagnose • Fix • Prevent   │
                 └────────────────────────────┘
```

Think of this as a hospital control room: monitoring tells you the patient's condition, observability helps identify the underlying problem, and incident response is the treatment process. 🏥

---

# 2. Monitoring, Observability and Alerting Are Different Things 🧠

These three concepts are related, but they are not interchangeable.

## 2.1 Monitoring

Monitoring means continuously collecting and examining known system measurements.

Examples:

- CPU utilisation.
- Memory consumption.
- Active database connections.
- Database size.
- Query execution time.
- Disk utilisation.
- Replication lag.
- Deadlock count.

Imagine checking your laptop's battery percentage every few minutes. 🔋

That is monitoring: observing predefined measurements.

## 2.2 Observability

Observability means being able to understand a system's internal behaviour using the information it exposes.

Suppose a student complains:

"My assignment submission is taking 12 seconds."

Monitoring might show:

```text
Average API latency: 12 seconds
Database CPU: 35%
Memory usage: 65%
Disk usage: 70%
```

These numbers tell us something is wrong, but not necessarily why.

Observability lets us investigate:

```text
API request
    │
    ▼
Authentication: 20 ms
    │
    ▼
Application logic: 30 ms
    │
    ▼
Database query: 11,800 ms
    │
    ▼
Response generation: 150 ms
```

Now we have narrowed the problem to database execution or waiting.

We can investigate the query, its execution plan, lock waits, and resource consumption. 🔍

## 2.3 Alerting

Alerting means notifying the responsible people or systems when a condition requires attention.

Examples:

- Disk space is critically low.
- Database connections are exhausted.
- WAL archive failures are increasing.
- A replication standby is significantly behind.
- A query is blocked for too long.
- A backup verification job has failed.

### Comparison

| Concept | Main question | Example |
|---|---|---|
| Monitoring | What is happening? | CPU is 90% |
| Observability | Why is it happening? | A query is consuming excessive CPU |
| Alerting | Who needs to act? | Notify the database operator |

**Remember:** Monitoring without investigation gives numbers, while observability without action can become an expensive collection of dashboards. 😄

---

# 3. The Three Pillars of Observability 📊

A production system exposes three important categories of operational information.

## 3.1 Metrics — The Numbers

Metrics are numerical measurements collected over time.

Example:

```text
database_connections = 85
database_size_bytes = 4294967296
deadlocks_total = 3
query_duration_seconds = 1.8
```

Metrics are useful for:

- Trend analysis.
- Threshold detection.
- Capacity planning.
- Performance comparison.
- Alert generation.

Think of metrics as a patient's vital signs. ❤️

## 3.2 Logs — The Events

Logs record events that happened inside the system.

Example:

```text
2026-12-20 10:32:11 UTC
ERROR: duplicate key value violates unique constraint
DETAIL: Key (email)=(student@example.com) already exists.
```

Logs help investigate:

- Failed transactions.
- Authentication failures.
- Database errors.
- Application exceptions.
- Configuration problems.
- Operational incidents.

Metrics might tell you that errors increased, while logs help explain what those errors were.

## 3.3 Traces — The Journey

Distributed tracing follows a request across multiple components.

Imagine a student opening a course page:

```text
Browser
   │
   ▼
Frontend API
   │
   ▼
Authentication Service
   │
   ▼
Course Service
   │
   ▼
PostgreSQL
   │
   ▼
Response
```

A trace can reveal how much time each component consumed.

Example:

| Component | Duration |
|---|---:|
| API Gateway | 15 ms |
| Authentication | 25 ms |
| Course Service | 40 ms |
| PostgreSQL | 1,200 ms |
| Response processing | 20 ms |

The database is the largest contributor in this example.

However, a slow database span does not automatically mean PostgreSQL is executing slowly: the application may be waiting for a connection, network transfer, or lock.

### The memory trick

- Metrics = How much?
- Logs = What happened?
- Traces = Where did the request spend its time?

Together, these provide a much stronger picture than any one source alone. 🧩

---

# 4. PostgreSQL's Internal Monitoring System 🔬

PostgreSQL already provides many monitoring interfaces.

You do not need to install a monitoring platform before learning how to investigate your database.

A large amount of useful information is available through:

- System catalogues.
- Statistics views.
- Activity views.
- Lock views.
- Configuration views.
- Server logs.

## 4.1 Understanding cumulative statistics

Imagine that your database has processed 1 million queries since it started.

PostgreSQL maintains counters and statistics that help describe its activity.

For example:

```text
Database transactions committed: 800,000
Database transactions rolled back: 20,000
Blocks read: 500,000
Blocks hit in shared buffers: 8,000,000
```

These values are useful, but there is an important concept:

**A cumulative counter is not necessarily a measurement of what is happening right now.**

Suppose a query counter changes like this:

```text
10:00 AM → 100,000 queries
10:05 AM → 110,000 queries
```

The difference is:

```text
110,000 - 100,000 = 10,000 queries
```

During five minutes, the system processed 10,000 queries according to that counter.

The approximate rate is:

```text
10,000 / 300 seconds = 33.33 queries per second
```

This technique is called calculating a rate from counter deltas.

### Important warning

Statistics can reset, counters can wrap, and views may expose different semantics depending on PostgreSQL version.

Always inspect the relevant reset timestamps and handle resets when calculating rates.

---

# 5. Monitoring Active Database Connections 🔌

A connection represents a client session communicating with PostgreSQL.

Remember the client-server architecture from L2:

```text
Application
    │
    ▼
Connection Pool
    │
    ├── Connection 1 ──► PostgreSQL Backend
    ├── Connection 2 ──► PostgreSQL Backend
    ├── Connection 3 ──► PostgreSQL Backend
    └── Connection N ──► PostgreSQL Backend
```

Too many connections can consume memory and other server resources.

## 5.1 Inspect the current connection count

```sql
SELECT
    COUNT(*) AS total_connections
FROM pg_stat_activity;
```

## 5.2 Group connections by state

```sql
SELECT
    state,
    COUNT(*) AS connection_count
FROM pg_stat_activity
GROUP BY state
ORDER BY connection_count DESC;
```

Common states include:

| State | Meaning |
|---|---|
| active | Currently executing a query |
| idle | Waiting for the client to send another query |
| idle in transaction | Inside a transaction but currently not executing a query |
| idle in transaction (aborted) | Transaction has encountered an error |
| disabled | Statistics collection is disabled for that backend |

Some states can be NULL, so do not assume every session belongs to a named state.

## 5.3 Find connections by application

```sql
SELECT
    application_name,
    state,
    COUNT(*) AS connections
FROM pg_stat_activity
GROUP BY application_name, state
ORDER BY connections DESC;
```

This can help identify whether one application service is opening too many connections.

## 5.4 Check the configured connection limit

```sql
SHOW max_connections;
```

Compare the configured limit with the current connection count:

```sql
SELECT
    current_setting('max_connections')::INTEGER AS max_connections,
    COUNT(*) AS current_connections,
    ROUND(
        100.0 * COUNT(*) /
        NULLIF(
            current_setting('max_connections')::INTEGER,
            0
        ),
        2
    ) AS percentage_used
FROM pg_stat_activity;
```

This is a simple estimate, not a complete model of every reserved or privileged connection slot.

## 5.5 Find long-running queries

```sql
SELECT
    pid,
    usename,
    application_name,
    state,
    NOW() - query_start AS query_duration,
    LEFT(query, 200) AS query_preview
FROM pg_stat_activity
WHERE state = 'active'
  AND query_start IS NOT NULL
ORDER BY query_start ASC;
```

This helps identify queries that have been active for unusually long periods.

But remember:

A query running for 30 seconds is not automatically a bad query.

It might be a legitimate analytical report, a large export, or a maintenance operation.

You need workload context before deciding whether to intervene. 🧠

## 5.6 Find idle transactions

```sql
SELECT
    pid,
    usename,
    application_name,
    NOW() - xact_start AS transaction_age,
    state,
    LEFT(query, 200) AS last_query
FROM pg_stat_activity
WHERE state LIKE 'idle in transaction%'
ORDER BY xact_start;
```

Why does this matter?

Long-running transactions can:

- Hold locks.
- Retain old snapshots.
- Delay removal of obsolete row versions.
- Increase vacuum pressure.
- Contribute to transaction ID wraparound risk.

An idle connection is not necessarily dangerous.

An idle connection that has kept a transaction open for a long time deserves investigation.

---

# 6. Monitoring Database Activity and Transaction Health 📈

PostgreSQL provides `pg_stat_database`.

Let's inspect it:

```sql
SELECT
    datname,
    numbackends,
    xact_commit,
    xact_rollback,
    blks_read,
    blks_hit,
    deadlocks,
    temp_files,
    temp_bytes
FROM pg_stat_database
WHERE datname IS NOT NULL;
```

Understand the columns:

| Column | Meaning |
|---|---|
| datname | Database name |
| numbackends | Current connected backends associated with the database |
| xact_commit | Committed transactions |
| xact_rollback | Rolled-back transactions |
| blks_read | Blocks read by the database |
| blks_hit | Blocks found in shared buffers |
| deadlocks | Detected deadlocks |
| temp_files | Temporary files created |
| temp_bytes | Total temporary file bytes written |

## 6.1 Buffer cache hit ratio

A simplified cache hit ratio is:

```text
Hit Ratio =
    blks_hit / (blks_hit + blks_read) × 100
```

SQL:

```sql
SELECT
    datname,
    ROUND(
        100.0 * blks_hit /
        NULLIF(blks_hit + blks_read, 0),
        2
    ) AS shared_buffer_hit_ratio
FROM pg_stat_database
WHERE datname IS NOT NULL;
```

### What does this tell us?

A block hit means PostgreSQL found the required block in its shared buffer cache.

A block read means PostgreSQL had to read a block into shared buffers.

But a database block read does not necessarily mean a physical disk read.

The operating system may have served the data from its filesystem cache.

### A common beginner mistake

"Hit ratio is 99%, so the database is definitely healthy."

Nope. 😄

A high hit ratio does not guarantee:

- Low query latency.
- Good indexes.
- Absence of locks.
- Efficient CPU usage.
- Healthy storage.
- Good application response times.

Always combine cache statistics with actual workload behaviour.

---

# 7. Query Monitoring with pg_stat_statements 🔍

Imagine that your application executes this query 100,000 times:

```sql
SELECT *
FROM students
WHERE email = 'student1@example.com';
```

Another query executes only twice but takes 20 seconds each time.

Which query should you optimise first?

It depends on total workload impact.

A query executed 100,000 times with a small delay may consume more total database time than a query executed twice.

This is why query statistics are important.

## 7.1 What is pg_stat_statements?

`pg_stat_statements` is a PostgreSQL extension that tracks planning and execution statistics for SQL statements.

It can help identify:

- Frequently executed queries.
- Total execution time.
- Mean execution time.
- Maximum execution time.
- Rows returned.
- Shared blocks hit or read.
- Temporary block activity.
- Planning overhead, when planning tracking is enabled.

## 7.2 Enable the extension

First inspect the current preload configuration:

```sql
SHOW shared_preload_libraries;
```

If the extension is not preloaded, configuration may require adding it to `postgresql.conf`:

```conf
shared_preload_libraries = 'pg_stat_statements'
```

If other preload libraries already exist, preserve them rather than replacing the complete list.

A restart is required after changing `shared_preload_libraries`.

Then connect to the target database:

```sql
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
```

## 7.3 Inspect expensive queries

```sql
SELECT
    queryid,
    calls,
    ROUND(total_exec_time::NUMERIC, 2) AS total_time_ms,
    ROUND(mean_exec_time::NUMERIC, 2) AS mean_time_ms,
    ROUND(max_exec_time::NUMERIC, 2) AS max_time_ms,
    rows,
    LEFT(query, 150) AS query_preview
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 20;
```

Column availability and exact statistics depend on PostgreSQL version and extension configuration.

## 7.4 Two different optimisation priorities

### Priority A: Highest total time

```sql
ORDER BY total_exec_time DESC;
```

Finds statements consuming the largest accumulated execution time.

### Priority B: Highest average time

```sql
ORDER BY mean_exec_time DESC;
```

Finds statements with high average execution latency.

Neither list should be followed blindly.

A query with high average time but one execution may be less important than a moderately slow query executed thousands of times.

### Engineering principle

Optimisation should consider:

```text
Impact =
    Frequency
    × Latency
    × Workload importance
```

This is a useful prioritisation model, not a formal PostgreSQL cost equation.

---

# 8. Lock Monitoring and Blocking Investigation 🔒

Remember Module 18?

Transactions can block other transactions.

Let's visualise:

```text
Transaction A
     │
     ▼
Locks a row
     │
     ▼
Transaction B requests conflicting lock
     │
     ▼
Transaction B waits
     │
     ▼
Application response becomes slow
```

The database may have plenty of CPU and memory while requests are still delayed by lock contention.

## 8.1 Find blocked sessions

PostgreSQL provides `pg_blocking_pids()`.

```sql
SELECT
    blocked.pid AS blocked_pid,
    blocked.usename AS blocked_user,
    blocked.wait_event_type,
    blocked.wait_event,
    blocker.pid AS blocking_pid,
    blocker.usename AS blocking_user,
    NOW() - blocked.query_start AS blocked_duration,
    LEFT(blocked.query, 150) AS blocked_query,
    LEFT(blocker.query, 150) AS blocking_query
FROM pg_stat_activity AS blocked
CROSS JOIN LATERAL
    unnest(pg_blocking_pids(blocked.pid)) AS blocker_pid
JOIN pg_stat_activity AS blocker
    ON blocker.pid = blocker_pid
ORDER BY blocked.query_start;
```

This query helps connect waiting sessions to the sessions blocking them.

## 8.2 Understand wait events

PostgreSQL exposes:

- `wait_event_type`
- `wait_event`

These indicate what a backend is waiting for.

Examples of wait categories include:

| Wait category | General meaning |
|---|---|
| Lock | Waiting for a lock |
| IO | Waiting for an input/output operation |
| Client | Waiting for client communication |
| LWLock | Waiting for an internal lightweight lock |
| BufferPin | Waiting for a buffer pin |
| Activity | Waiting for an internal activity event |

The exact event names and availability vary by version.

## 8.3 Investigate locks

```sql
SELECT
    locktype,
    mode,
    granted,
    COUNT(*) AS lock_count
FROM pg_locks
GROUP BY locktype, mode, granted
ORDER BY lock_count DESC;
```

A lock that is not granted may indicate a waiting session.

However, the existence of locks is normal.

PostgreSQL uses locks to protect data and coordinate concurrent work.

**Do not treat every lock as an incident.** 🚨

Investigate duration, conflicts, blocking relationships and application impact.

---

# 9. Vacuum and Autovacuum Health 🧹

PostgreSQL uses MVCC.

When rows are updated or deleted, old row versions may remain physically present until they are no longer needed and can be cleaned up.

Remember:

```text
UPDATE / DELETE
       │
       ▼
New row versions / obsolete versions
       │
       ▼
Dead tuples may accumulate
       │
       ▼
VACUUM cleans reclaimable versions
       │
       ▼
Reusable space becomes available
```

Autovacuum automates important maintenance tasks.

But automation does not mean maintenance can never fall behind.

## 9.1 Inspect table-level statistics

```sql
SELECT
    schemaname,
    relname,
    n_live_tup,
    n_dead_tup,
    last_vacuum,
    last_autovacuum,
    last_analyze,
    last_autoanalyze
FROM pg_stat_user_tables
ORDER BY n_dead_tup DESC
LIMIT 20;
```

Important fields:

| Field | Meaning |
|---|---|
| n_live_tup | Estimated live tuple count |
| n_dead_tup | Estimated dead tuple count |
| last_vacuum | Last manual vacuum |
| last_autovacuum | Last automatic vacuum |
| last_analyze | Last manual ANALYZE |
| last_autoanalyze | Last automatic ANALYZE |

These are statistics estimates, not perfect physical row counts.

## 9.2 Inspect autovacuum configuration

```sql
SHOW autovacuum;
SHOW autovacuum_vacuum_threshold;
SHOW autovacuum_vacuum_scale_factor;
SHOW autovacuum_analyze_threshold;
SHOW autovacuum_analyze_scale_factor;
```

Autovacuum thresholds and scale factors help determine when maintenance should be triggered.

For large tables, default scale factors may result in substantial dead-tuple accumulation before maintenance begins.

But lowering values everywhere without understanding the workload can create excessive maintenance activity.

## 9.3 Why is vacuum falling behind?

Possible reasons:

1. Long-running transactions retain old snapshots.
2. Replication slots retain old horizons or WAL.
3. Heavy UPDATE and DELETE workloads create dead tuples rapidly.
4. Maintenance workers lack sufficient resources.
5. Tables are extremely large.
6. Maintenance settings are inappropriate.
7. Storage or I/O is already saturated.

## 9.4 Transaction ID wraparound

PostgreSQL uses transaction IDs.

Because transaction IDs have a finite range, the database must prevent old transaction IDs from becoming unsafe to interpret.

Vacuum performs essential freezing work to protect against transaction ID wraparound.

This is not merely a performance optimisation.

It is a database correctness and availability requirement.

Monitor transaction ID age using appropriate database and system-catalogue information, and treat wraparound warnings as serious operational signals.

Never disable autovacuum casually.

Never respond to a wraparound warning by randomly deleting files or terminating sessions without diagnosis.

---

# 10. WAL, Checkpoint and Archiving Monitoring 💾

WAL means Write-Ahead Logging.

It records changes needed for crash recovery and supports replication and point-in-time recovery.

Operationally, WAL requires monitoring because retained WAL can consume substantial disk space.

## 10.1 Inspect WAL statistics

On PostgreSQL versions that expose `pg_stat_wal`:

```sql
SELECT *
FROM pg_stat_wal;
```

This view exposes WAL generation and related statistics.

Inspect the available columns for your installed version.

## 10.2 Inspect WAL archiving

```sql
SELECT *
FROM pg_stat_archiver;
```

Useful fields include:

- Archived WAL count.
- Failed archive count.
- Last archived WAL.
- Last archive timestamp.
- Last failed archive timestamp.
- Current archived WAL status.

A growing archive failure count deserves investigation.

## 10.3 Inspect replication slots

```sql
SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn,
    confirmed_flush_lsn,
    wal_status
FROM pg_replication_slots;
```

Some columns are version-dependent.

A replication slot may retain WAL that PostgreSQL cannot yet recycle.

If a consumer disappears and its slot remains inactive, disk usage can grow.

This can eventually threaten database availability.

Never manually delete files from `pg_wal`.

Investigate the slot, its consumer, retention requirements and recovery strategy.

## 10.4 Inspect checkpoint and background writer statistics

PostgreSQL versions differ in how checkpoint statistics are exposed.

For example, PostgreSQL 17 introduced `pg_stat_checkpointer` and changed the organisation of some statistics previously associated with `pg_stat_bgwriter`.

Always inspect the views available on the installed version:

```sql
SELECT
    schemaname,
    viewname
FROM pg_catalog.pg_views
WHERE schemaname = 'pg_catalog'
  AND viewname LIKE 'pg_stat%';
```

Do not copy monitoring SQL from another PostgreSQL version without verifying its columns.

---

# 11. Storage Monitoring and Database Growth 📦

A database can be healthy today and run out of disk space tomorrow.

Storage monitoring must cover more than the main database size.

Consider:

```text
Total Storage Requirement
    │
    ├── Database relation files
    ├── Index files
    ├── WAL
    ├── Temporary files
    ├── Archived WAL
    ├── Logs
    ├── Backup files
    └── Operating system overhead
```

## 11.1 Inspect database sizes

```sql
SELECT
    datname,
    pg_size_pretty(
        pg_database_size(datname)
    ) AS database_size
FROM pg_database
ORDER BY pg_database_size(datname) DESC;
```

## 11.2 Inspect table sizes

```sql
SELECT
    schemaname,
    relname,
    pg_size_pretty(
        pg_total_relation_size(
            schemaname || '.' || relname
        )
    ) AS total_size
FROM pg_stat_user_tables
ORDER BY pg_total_relation_size(
    schemaname || '.' || relname
) DESC
LIMIT 20;
```

`pg_total_relation_size()` includes the table, indexes and associated TOAST storage.

## 11.3 Inspect index sizes

```sql
SELECT
    schemaname,
    relname,
    indexrelname,
    pg_size_pretty(
        pg_relation_size(indexrelid)
    ) AS index_size
FROM pg_stat_user_indexes
ORDER BY pg_relation_size(indexrelid) DESC
LIMIT 20;
```

An index consumes disk and adds work to data modifications.

A large index is not automatically unnecessary.

It may enforce a UNIQUE or PRIMARY KEY constraint.

Never drop indexes purely because they are large.

## 11.4 Monitor filesystem space

Database size queries cannot tell you everything about filesystem availability.

You must also inspect the operating system.

On Arch Linux:

```bash
df -h
```

To inspect directory sizes:

```bash
du -sh /var/lib/postgres
```

Use the actual data directory configured on your machine.

On Windows PowerShell:

```powershell
Get-Volume
```

And:

```powershell
Get-PSDrive -PSProvider FileSystem
```

Remember that database data, WAL and backups may live on different filesystems.

Monitor each relevant mount point independently.

---

# 12. Operating-System Monitoring 🖥️

PostgreSQL runs on an operating system.

A database dashboard alone cannot explain every performance problem.

You must understand the relationship between database activity and OS resource consumption.

## 12.1 CPU

CPU monitoring helps detect:

- Expensive query execution.
- Excessive parallel work.
- Inefficient application workloads.
- Background maintenance pressure.
- Context switching.
- CPU saturation.

On Linux:

```bash
top
```

Or:

```bash
htop
```

## 12.2 Memory

Inspect:

- Total RAM.
- Available RAM.
- Swap activity.
- PostgreSQL shared memory.
- Operating-system cache.
- Process memory.

On Linux:

```bash
free -h
```

Important distinction:

`work_mem` is not the total memory allocated to PostgreSQL.

Multiple operations across multiple sessions can each consume memory.

## 12.3 Disk I/O

Slow storage can affect:

- Query execution.
- WAL writes.
- Checkpoints.
- Vacuum.
- Backup operations.
- Temporary-file activity.

On Linux, where installed:

```bash
iostat -xz 1
```

Look at:

- Read/write throughput.
- I/O operations per second.
- Average request latency.
- Queue depth.
- Device utilisation.

A high device utilisation value alone does not fully describe whether the device is a bottleneck.

## 12.4 Network

Monitor:

- Network throughput.
- Packet loss.
- Latency.
- Connection failures.
- Replication traffic.
- Client connection behaviour.

A database query can execute quickly but still produce a slow application response because of network transfer or application-side processing.

### The complete performance equation

```text
Application Response Time
    =
    Application Processing
    +
    Connection Acquisition
    +
    Network Communication
    +
    Database Execution / Waiting
    +
    Response Transfer
```

This is a simplified conceptual model; real requests can overlap activities and execute multiple database operations.

The important lesson is that database latency is only one component of application latency.

---

# 13. Building a Monitoring Stack 🛠️

Now let's move from manual SQL investigation to an actual monitoring platform.

A common architecture looks like this:

```text
              ┌──────────────────────┐
              │      PostgreSQL      │
              └──────────┬───────────┘
                         │
                         ▼
              ┌──────────────────────┐
              │  postgres_exporter   │
              │ Exposes DB metrics   │
              └──────────┬───────────┘
                         │
                         ▼
              ┌──────────────────────┐
              │     Prometheus       │
              │ Collects time series │
              └──────────┬───────────┘
                         │
               ┌─────────┴─────────┐
               ▼                   ▼
      ┌────────────────┐   ┌────────────────┐
      │    Grafana     │   │ Alertmanager   │
      │ Dashboards     │   │ Notifications  │
      └────────────────┘   └────────────────┘
```

## 13.1 Prometheus

Prometheus collects and stores time-series metrics.

A time series is a sequence of measurements over time.

Example:

```text
database_connections{state="active"} 12
database_connections{state="idle"} 35
database_connections{state="idle_in_transaction"} 2
```

Prometheus supports queries through PromQL.

## 13.2 postgres_exporter

A PostgreSQL exporter exposes database metrics in a format that Prometheus can collect.

It commonly provides information about:

- Database statistics.
- Connections.
- Locks.
- Replication.
- Transactions.
- Database sizes.
- Custom SQL queries, depending on configuration.

It requires carefully configured credentials and permissions.

Never expose a privileged PostgreSQL account merely to make monitoring easier.

## 13.3 Grafana

Grafana turns metrics into dashboards.

Useful dashboard panels include:

| Panel | Purpose |
|---|---|
| Connections | Connection consumption |
| Query throughput | Database workload |
| Query latency | Response behaviour |
| CPU | Compute pressure |
| Memory | Memory pressure |
| Disk | Storage availability |
| WAL generation | Write activity |
| Replication lag | Standby health |
| Dead tuples | Maintenance pressure |
| Database size | Capacity planning |

## 13.4 Alertmanager

Alertmanager handles Prometheus alerts and routes notifications.

Examples:

- Database disk nearly full.
- Replication unhealthy.
- Backup job failed.
- Connection usage approaching a dangerous level.
- Database unavailable.

## 13.5 pgBadger

pgBadger analyses PostgreSQL logs and generates reports.

It can help investigate:

- Slow queries.
- Frequent statements.
- Errors.
- Connection activity.
- Temporary-file usage.
- Checkpoints and other logged events.

Its usefulness depends on the logging configuration and information available in the logs.

---

# 14. Designing Useful Alerts 🚨

An alert should tell an engineer that something needs attention.

A bad alert:

```text
CPU = 80%
```

Why is this incomplete?

Because 80% CPU might be perfectly normal during a planned workload.

A better alert considers:

- The metric.
- The threshold.
- The duration.
- The workload.
- The user impact.
- The expected response.

## 14.1 Threshold-based alerts

Illustrative examples:

| Signal | Example condition |
|---|---|
| Disk space | Less than 15% available for 10 minutes |
| Connections | More than 85% of usable capacity |
| Replication | Lag exceeds an agreed workload-specific limit |
| Backup | Scheduled backup verification fails |
| Query latency | p95 exceeds the service objective |
| WAL archiving | Repeated archive failures |
| Database availability | Health check fails repeatedly |

These are examples, not universal production thresholds.

Actual thresholds must be derived from system capacity, business requirements and historical workload.

## 14.2 Avoid alert fatigue

Imagine receiving 500 notifications every hour.

Eventually, you start ignoring them.

That is alert fatigue.

A good alert should be:

- Actionable.
- Relevant.
- Specific.
- Prioritised.
- Routed to the correct owner.
- Supported by a runbook.

## 14.3 Severity levels

| Severity | Meaning | Example |
|---|---|---|
| SEV-1 | Critical outage | Production database unavailable |
| SEV-2 | Major degradation | Core service severely affected |
| SEV-3 | Limited degradation | One important workload is slow |
| SEV-4 | Informational | Capacity trend requires review |

Severity definitions should be standardised by the organisation.

---

# 15. SLI, SLO and SLA — Measuring Reliability 🎯

These concepts are important in modern site reliability engineering.

## 15.1 SLI — Service Level Indicator

An SLI is a measurement of service performance.

Examples:

- Request success rate.
- API latency.
- Database availability.
- Successful transaction rate.

## 15.2 SLO — Service Level Objective

An SLO is a target for an SLI.

Example:

```text
99.9% of eligible API requests
must complete successfully
within the agreed latency objective.
```

The exact measurement window and latency boundary must be explicitly defined.

## 15.3 SLA — Service Level Agreement

An SLA is a formal agreement defining service commitments and consequences when those commitments are not met.

### Relationship

```text
SLI = What we measure
SLO = What we aim to achieve
SLA = What we formally promise
```

## 15.4 Error budgets

An error budget represents the amount of unreliability permitted by an SLO.

For a hypothetical 99.9% availability objective:

```text
Allowed unavailability = 0.1%
```

For a 30-day period:

```text
30 × 24 × 60 × 0.001
= 43.2 minutes
```

This is a simplified calculation assuming a continuous 30-day window and an availability-based SLO.

Error budgets help teams balance feature delivery and reliability work.

---

# 16. Capacity Planning — Predicting Tomorrow's Problems Today 📈

Capacity planning means estimating whether the current infrastructure can handle future demand.

Imagine your learning platform currently stores 100 GB of data.

If storage grows by 20 GB every month, how much will it need after six months?

```text
Current storage = 100 GB
Monthly growth = 20 GB
Time = 6 months

Projected storage = 100 + (20 × 6)

Projected storage = 220 GB
```

This is linear growth estimation.

Real workloads may grow non-linearly, so this simple model is only a starting point.

## 16.1 The five capacity dimensions

### A. CPU capacity

Ask:

- How many queries execute concurrently?
- Are queries CPU-intensive?
- Is parallel execution helping?
- Is CPU usage growing with traffic?
- Are background tasks competing with application workloads?

### B. Memory capacity

Ask:

- How much RAM is available?
- How much memory is used by shared buffers?
- How much memory may be consumed by active query operations?
- Is the operating system swapping?
- Are connections consuming excessive resources?

### C. Storage capacity

Ask:

- How quickly is database size growing?
- How quickly is WAL being generated?
- How much space do backups need?
- Are temporary files growing?
- Is there enough room for maintenance and recovery operations?

### D. I/O capacity

Ask:

- How many reads and writes occur?
- What is storage latency?
- Are checkpoints creating pressure?
- Are queries performing excessive random reads?
- Can the storage handle backup and application workloads simultaneously?

### E. Connection capacity

Ask:

- How many application instances exist?
- How many connections can each instance open?
- How many connections are available to administrative tasks?
- Is a connection pool required?
- What is the expected peak concurrency?

---

# 17. Connection Budget Engineering 🔌

Suppose your application has:

```text
Application instances = 4
Maximum pool size per instance = 20
```

The application's theoretical pool capacity is:

```text
4 × 20 = 80 connections
```

But PostgreSQL also needs room for:

- Monitoring.
- Administrative sessions.
- Migrations.
- Maintenance.
- Other services.
- Reserved connection capacity.

A safer connection budget might look like:

| Consumer | Planned connections |
|---|---:|
| Application pools | 80 |
| Monitoring | 3 |
| Background workers | 5 |
| Administration | 5 |
| Operational headroom | 10 |
| Total planned budget | 103 |

These values are illustrative.

The actual configuration must account for PostgreSQL's connection limits and reserved slots.

## 17.1 Why connection pooling matters

Creating and destroying database connections repeatedly adds overhead.

A connection pool reuses existing connections.

Conceptually:

```text
1000 Application Requests
          │
          ▼
    Connection Pool
          │
          ├── Connection 1
          ├── Connection 2
          ├── Connection 3
          ├── Connection 4
          └── Connection 5
                  │
                  ▼
              PostgreSQL
```

A pool does not make unlimited concurrency safe.

It controls how many database connections are used and how requests wait for them.

## 17.2 PgBouncer

PgBouncer is a lightweight connection pooler for PostgreSQL.

Common pooling modes include:

- Session pooling.
- Transaction pooling.
- Statement pooling.

Transaction pooling can improve connection efficiency, but it changes session semantics.

Features relying on persistent session state may not work as expected.

Examples include some uses of:

- Session-level temporary tables.
- Session-level advisory locks.
- Session-level `SET` values.
- Certain prepared-statement behaviours, depending on configuration and version.

Always validate application compatibility before changing pooling mode.

---

# 18. Memory Capacity Planning 🧠

A common mistake is to think:

```text
RAM = shared_buffers + work_mem
```

This is incomplete.

PostgreSQL memory consumption also depends on:

- Backend processes.
- Maintenance operations.
- Query execution.
- Parallel workers.
- Extensions.
- Operating-system caching.
- Other applications on the same machine.

## 18.1 Understand shared_buffers

`shared_buffers` configures PostgreSQL's shared buffer cache.

It is shared across database processes.

## 18.2 Understand work_mem

`work_mem` is available to eligible query operations such as sorts and hash operations.

It is not one global memory pool shared by every query.

A single query may use multiple eligible operations, and multiple sessions may execute those operations concurrently.

## 18.3 A conceptual memory budget

```text
Physical RAM
    │
    ├── Operating System
    ├── PostgreSQL Shared Buffers
    ├── Backend Processes
    ├── Query Operation Memory
    ├── Maintenance Operations
    ├── Other Applications
    └── Safety Headroom
```

Do not increase `work_mem` globally just because one query spills to disk.

First investigate the query plan, concurrency and workload.

---

# 19. Storage Forecasting and Growth Models 📦

Suppose a platform has the following hypothetical growth:

| Component | Current size | Monthly growth |
|---|---:|---:|
| Tables | 80 GB | 12 GB |
| Indexes | 25 GB | 3 GB |
| WAL archive | 40 GB | 8 GB |
| Logs | 5 GB | 1 GB |
| Backup repository | 200 GB | 20 GB |

The database itself is not the only storage requirement.

A storage forecast must include all components and their retention policies.

## 19.1 Linear forecast

```text
Future Size = Current Size + (Monthly Growth × Months)
```

## 19.2 Growth rate

```text
Growth Rate =
    (New Size - Old Size) / Old Size × 100
```

## 19.3 Add operational headroom

Never plan to fill the filesystem to 100%.

Headroom is needed for:

- WAL generation.
- Temporary files.
- Maintenance.
- Backups.
- Recovery.
- Unexpected traffic.
- Growth uncertainty.

The required headroom depends on workload and recovery design.

## 19.4 Capacity planning is not just arithmetic

A database can run out of usable capacity before its disk is full.

For example:

- CPU reaches saturation.
- Storage latency becomes unacceptable.
- Connection acquisition becomes slow.
- Memory pressure causes swapping.
- Maintenance falls behind.
- Replication cannot keep up.

Capacity planning must therefore consider performance limits as well as physical resource limits.

---

# 20. Incident Response Engineering 🚑

Now we reach one of the most important parts of L5.

An incident is an event that disrupts or threatens normal service operation.

Examples:

- Database unavailable.
- Production API timing out.
- Disk almost full.
- Replication stopped.
- Backups failing.
- Connection exhaustion.
- Severe query latency.

A professional engineer must respond systematically.

## 20.1 The incident lifecycle

```text
       ┌────────────────────┐
       │      DETECT        │
       │ Alert or report    │
       └─────────┬──────────┘
                 ▼
       ┌────────────────────┐
       │      TRIAGE        │
       │ Assess severity    │
       └─────────┬──────────┘
                 ▼
       ┌────────────────────┐
       │      STABILISE     │
       │ Limit further harm │
       └─────────┬──────────┘
                 ▼
       ┌────────────────────┐
       │    INVESTIGATE     │
       │ Find evidence      │
       └─────────┬──────────┘
                 ▼
       ┌────────────────────┐
       │      MITIGATE      │
       │ Restore service    │
       └─────────┬──────────┘
                 ▼
       ┌────────────────────┐
       │      VALIDATE      │
       │ Verify recovery    │
       └─────────┬──────────┘
                 ▼
       ┌────────────────────┐
       │   POSTMORTEM       │
       │ Prevent recurrence │
       └────────────────────┘
```

## 20.2 Step 1 — Detect

An alert fires:

```text
Production database connections: 98% of usable capacity
```

First establish:

- Is the alert real?
- Is the database accepting connections?
- Are users affected?
- Is this a sudden change?
- Is the issue isolated to one service?

## 20.3 Step 2 — Triage

Determine:

- Severity.
- Business impact.
- Affected components.
- Start time.
- Current availability.
- Whether data integrity is at risk.

Do not start changing configuration before understanding the impact.

## 20.4 Step 3 — Stabilise

The first priority is to stop the incident from becoming worse.

Possible actions, depending on evidence:

- Stop a malfunctioning job.
- Prevent unnecessary retries.
- Reduce incoming workload.
- Pause a risky deployment.
- Restore sufficient disk headroom through an approved cleanup procedure.
- Scale an application pool down if it is overwhelming the database.

Do not casually delete data, WAL, or terminate unknown sessions.

## 20.5 Step 4 — Investigate

Collect evidence:

```sql
SELECT
    NOW(),
    pid,
    usename,
    application_name,
    state,
    wait_event_type,
    wait_event,
    query_start,
    LEFT(query, 200) AS query_preview
FROM pg_stat_activity
ORDER BY query_start NULLS LAST;
```

Inspect:

- Connection distribution.
- Active queries.
- Blocking sessions.
- Database logs.
- OS CPU and memory.
- Disk availability.
- Replication state.
- Recent deployments.
- Application errors.

## 20.6 Step 5 — Mitigate

Apply the smallest safe intervention that addresses the confirmed problem.

Examples:

- Correct an application connection leak.
- Stop an unintended workload.
- Add a missing index after evaluating its impact.
- Increase available storage through an approved procedure.
- Repair a failed replication consumer.
- Adjust an unsafe connection pool configuration.

Some fixes require a maintenance window or a controlled rollout.

## 20.7 Step 6 — Validate

After applying a fix, verify:

- The database is available.
- The application can authenticate.
- Critical transactions succeed.
- Query latency has recovered.
- Error rates have returned to acceptable levels.
- Replication is healthy.
- Backups remain operational.
- No new integrity issue was introduced.

A green dashboard alone is not proof that the service has recovered.

## 20.8 Step 7 — Postmortem

A postmortem documents:

- What happened.
- When it happened.
- Who or what was affected.
- How it was detected.
- What caused it.
- How it was mitigated.
- What went well.
- What failed.
- What will prevent recurrence.

A good postmortem focuses on improving the system rather than blaming an individual.

---

# 21. Real Incident Simulation — Connection Exhaustion 😵

Let's investigate a realistic example.

## Situation

Your learning platform suddenly reports:

```text
FATAL: remaining connection slots are reserved
```

Students cannot log in.

## Hypothesis 1 — Application connection leak

Inspect:

```sql
SELECT
    application_name,
    state,
    COUNT(*) AS connections
FROM pg_stat_activity
GROUP BY application_name, state
ORDER BY connections DESC;
```

Suppose the result shows:

```text
Application       idle       90
Application       active      5
Monitoring        idle        2
```

The application has accumulated many idle sessions.

This is evidence worth investigating, but it does not yet prove a connection leak.

## Hypothesis 2 — Connection pool configuration

Inspect application settings:

```text
Application instances = 10
Pool size per instance = 20
```

The theoretical pool capacity is:

```text
10 × 20 = 200
```

If the database has a smaller connection budget, the application may be configured to exceed it.

## Hypothesis 3 — Retry storm

If the database becomes slow, the application may retry failed requests aggressively.

This can create more connection demand and worsen the original problem.

## Investigation result

Suppose the evidence confirms:

- The application pool is oversized.
- Several instances have idle connections.
- Retry behaviour is too aggressive.
- Database connections are exhausted.

## Corrective plan

1. Reduce pool size to an appropriate value.
2. Configure bounded connection acquisition timeouts.
3. Add controlled retry behaviour with backoff.
4. Monitor pool utilisation.
5. Load-test the revised configuration.
6. Define a connection budget.
7. Add an alert for approaching connection exhaustion.

### What did we learn?

The root cause was not necessarily a PostgreSQL bug.

The incident resulted from application and database capacity planning being disconnected.

This is a common engineering reality: production problems often occur at the boundaries between systems.

---

# 22. Operational Automation — Let Repetitive Work Be Done Safely 🤖

Imagine checking these things manually every morning:

- Database availability.
- Disk space.
- Connection count.
- Backup status.
- Replication status.
- WAL archiving.
- Long-running queries.

That becomes repetitive.

Operational automation turns repeatable checks into controlled, reliable workflows.

## 22.1 Types of operational automation

| Automation | Purpose |
|---|---|
| Health checks | Detect service availability |
| Backup verification | Detect backup failures |
| Disk alerts | Prevent storage exhaustion |
| Connection checks | Detect connection pressure |
| Replication checks | Detect standby problems |
| Migration checks | Validate schema changes |
| Log analysis | Find errors and unusual patterns |
| Capacity reports | Track resource growth |
| Maintenance scheduling | Coordinate operational work |

## 22.2 Health-check SQL

A basic database query:

```sql
SELECT
    NOW() AS checked_at,
    current_database() AS database_name,
    current_user AS database_user,
    version() AS database_version;
```

This proves that the SQL query executed successfully in the current session.

It does not prove that every application feature is working.

## 22.3 Automated disk checks on Linux

Example shell script:

```bash
#!/usr/bin/env bash

set -euo pipefail

MOUNT_POINT="/var/lib/postgres"

if ! df -P "$MOUNT_POINT" >/dev/null 2>&1; then
    echo "ERROR: Unable to inspect filesystem"
    exit 1
fi

USAGE=$(df -P "$MOUNT_POINT" | awk 'NR==2 {gsub("%","",$5); print $5}')

if [[ -z "$USAGE" ]]; then
    echo "ERROR: Could not determine filesystem usage"
    exit 1
fi

if (( USAGE >= 85 )); then
    echo "WARNING: PostgreSQL filesystem usage is ${USAGE}%"
    exit 2
fi

echo "OK: PostgreSQL filesystem usage is ${USAGE}%"
```

This example checks a filesystem path and reports a warning.

It does not delete files or automatically alter the database.

Adjust the mount point to your actual deployment.

## 22.4 Automation safety principles

Every operational script should consider:

1. Idempotency.
2. Error handling.
3. Logging.
4. Permissions.
5. Timeouts.
6. Retries.
7. Dry-run behaviour.
8. Monitoring.
9. Recovery.
10. Human approval for destructive operations.

### What is idempotency?

An operation is idempotent when repeating it produces the same intended final state rather than repeatedly causing additional changes.

For example:

```sql
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
```

This is designed to be safe to repeat when the extension already exists.

But not every SQL command is idempotent.

For example:

```sql
UPDATE accounts
SET balance = balance - 100;
```

Repeating this command subtracts another 100.

Automation must understand the effect of repeated execution.

---

# 23. Runbooks — Instructions for Real Incidents 📘

A runbook is a documented procedure for handling a known operational situation.

Imagine an engineer receives an alert at 3 AM.

They should not have to search through random chat messages to figure out what to do.

A runbook provides an organised response.

## Example: PostgreSQL disk usage warning

### Alert

```text
PostgreSQL filesystem usage exceeded the warning threshold.
```

### Step 1 — Confirm the filesystem

```bash
df -h
```

### Step 2 — Identify large directories

```bash
du -sh /var/lib/postgres/*
```

Only inspect paths that actually exist in your deployment.

### Step 3 — Inspect database sizes

```sql
SELECT
    datname,
    pg_size_pretty(
        pg_database_size(datname)
    )
FROM pg_database;
```

### Step 4 — Inspect WAL retention

```sql
SELECT
    slot_name,
    active,
    restart_lsn,
    wal_status
FROM pg_replication_slots;
```

### Step 5 — Inspect archiving

```sql
SELECT *
FROM pg_stat_archiver;
```

### Step 6 — Determine the cause

Possible causes include:

- Database growth.
- WAL retention.
- Failed archiving.
- Excessive temporary files.
- Backup accumulation.
- Log accumulation.

### Step 7 — Apply an approved corrective action

Do not manually delete files from the PostgreSQL data directory or `pg_wal`.

Choose a correction based on the confirmed cause.

### Step 8 — Verify recovery

Check filesystem usage, database availability, WAL behaviour, archiving and application health.

### Step 9 — Record the incident

Document the cause, actions and preventive measures.

---

# 24. Security of Monitoring and Operational Tools 🔐

Monitoring systems often have access to sensitive operational information.

They may reveal:

- Query text.
- Database names.
- Usernames.
- Application names.
- Internal network addresses.
- Performance behaviour.
- Business activity.

Therefore, monitoring must be secured.

## Essential rules

1. Use dedicated monitoring roles.
2. Grant only required permissions.
3. Avoid using SUPERUSER for exporters.
4. Protect credentials.
5. Restrict monitoring endpoints.
6. Use TLS where appropriate.
7. Rotate credentials according to policy.
8. Protect dashboards and alert channels.
9. Avoid exposing sensitive query parameters in logs.
10. Audit access to operational systems.

A monitoring dashboard is not harmless merely because it is read-only.

Operational metadata can be sensitive too.

---

# 25. DHritii Companion OS — Operational Monitoring Architecture 🌸

Now let's connect everything to our long-term engineering project.

DHritii Companion OS contains multiple interacting services:

- React frontend.
- FastAPI backend.
- PostgreSQL database.
- Background processing.
- Authentication and device pairing.
- Learning services.
- Memory and retrieval components.
- External integrations.

A failure in one component can affect several others.

We need a unified operational view.

## 25.1 Proposed monitoring architecture

```text
                  DHritii Users
                       │
                       ▼
              ┌─────────────────┐
              │ React Frontend  │
              └────────┬────────┘
                       │
                       ▼
              ┌─────────────────┐
              │ FastAPI Backend │
              └────────┬────────┘
                       │
          ┌────────────┼─────────────┐
          ▼            ▼             ▼
     PostgreSQL     Workers       Integrations
          │            │             │
          └────────────┼─────────────┘
                       ▼
              Observability Layer
                       │
          ┌────────────┼─────────────┐
          ▼            ▼             ▼
       Metrics        Logs         Traces
          │            │             │
          └────────────┼─────────────┘
                       ▼
              Monitoring Platform
                       │
          ┌────────────┼─────────────┐
          ▼            ▼             ▼
       Dashboards     Alerts      Reports
```

This is a proposed architecture, not a claim that all components are already implemented.

## 25.2 DHritii operational indicators

| Area | Example indicators |
|---|---|
| API | Request rate, latency, error rate |
| PostgreSQL | Connections, query latency, locks |
| Authentication | Login success and failure rates |
| Pairing | Pairing completion and failure rates |
| Learning | Course access and submission success |
| Background workers | Queue depth and job failures |
| Memory retrieval | Retrieval latency and failure rate |
| Storage | Database growth and filesystem usage |
| Recovery | Backup success and restore-test status |

## 25.3 DHritii reliability toolkit project

Build a small operational toolkit containing:

```text
dhritii-operations/
│
├── README.md
│
├── monitoring/
│   ├── postgres/
│   ├── api/
│   └── system/
│
├── dashboards/
│
├── alerts/
│
├── runbooks/
│   ├── database-unavailable.md
│   ├── disk-space-warning.md
│   ├── connection-exhaustion.md
│   ├── replication-failure.md
│   └── backup-failure.md
│
├── scripts/
│   ├── database-health.sh
│   ├── disk-health.sh
│   └── backup-verification.sh
│
├── reports/
│
└── incident-records/
```

The toolkit should evolve alongside the actual architecture.

Do not create dashboards that display imaginary metrics or claim that a check exists when it has not been implemented.

---

# 26. Practical Laboratory — Build Your Own Database Operations Console 🧪

We will build a local monitoring exercise using PostgreSQL.

Your laptop has limited hardware, so these labs are deliberately designed to run on a modest development machine.

You do not need a production cluster, Kubernetes or expensive cloud infrastructure.

## Lab 1 — Database Health Snapshot

Run:

```sql
SELECT
    NOW() AS timestamp,
    current_database() AS database_name,
    current_user AS connected_user,
    version() AS postgres_version;
```

Then inspect:

```sql
SELECT
    state,
    COUNT(*)
FROM pg_stat_activity
GROUP BY state;
```

**Objective:** Understand the current database session state.

## Lab 2 — Database Size Report

```sql
SELECT
    datname,
    pg_size_pretty(
        pg_database_size(datname)
    ) AS size
FROM pg_database
ORDER BY pg_database_size(datname) DESC;
```

**Objective:** Identify the largest databases.

## Lab 3 — Long-Running Query Investigation

```sql
SELECT
    pid,
    usename,
    state,
    NOW() - query_start AS duration,
    LEFT(query, 200)
FROM pg_stat_activity
WHERE state = 'active'
  AND query_start IS NOT NULL
ORDER BY query_start;
```

**Objective:** Identify active queries that deserve investigation.

## Lab 4 — Lock Investigation

```sql
SELECT
    pid,
    locktype,
    mode,
    granted,
    relation::regclass AS relation_name
FROM pg_locks
ORDER BY granted, pid;
```

**Objective:** Understand granted and waiting locks.

A NULL relation is possible for lock types that do not identify a relation.

## Lab 5 — Table Maintenance Report

```sql
SELECT
    schemaname,
    relname,
    n_live_tup,
    n_dead_tup,
    last_autovacuum,
    last_autoanalyze
FROM pg_stat_user_tables
ORDER BY n_dead_tup DESC;
```

**Objective:** Inspect estimated dead tuples and maintenance history.

## Lab 6 — Query Statistics

After enabling `pg_stat_statements`:

```sql
SELECT
    calls,
    ROUND(mean_exec_time::NUMERIC, 2) AS average_ms,
    ROUND(total_exec_time::NUMERIC, 2) AS total_ms,
    LEFT(query, 150)
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```

**Objective:** Find statements that consume significant execution time.

## Lab 7 — Build a Health Report

Combine the results into a report:

```text
DATABASE HEALTH REPORT
======================

1. Database availability
2. PostgreSQL version
3. Active connections
4. Idle connections
5. Long-running queries
6. Blocking sessions
7. Largest databases
8. Largest tables
9. Dead tuple estimates
10. WAL archiving health
11. Replication status
12. Filesystem availability
```

Not every item can be verified through one SQL connection.

For example, filesystem availability requires operating-system inspection, while replication health requires an appropriately configured replication environment.

Your report must distinguish:

- PASS
- WARNING
- CRITICAL
- NOT CONFIGURED
- NOT VERIFIED

This is important because missing evidence must not be represented as a successful health check.

---

# 27. Advanced Practical Challenge — Simulate a Production Incident 🧠

You are now the database operations engineer for a fictional learning platform.

The following conditions occur:

```text
API latency:              8 seconds
Database CPU:             45%
Database connections:     95% of usable capacity
Disk availability:        12%
Replication:               2 minutes behind
Autovacuum:                Falling behind
Application errors:        Increasing
```

Your mission is to prepare an incident investigation.

Answer these questions:

### Part A — Detection

1. Which signals indicate immediate operational risk?
2. Which conditions could threaten availability?
3. Which indicators require further investigation?

### Part B — Diagnosis

4. How would you investigate connection pressure?
5. How would you identify blocking sessions?
6. How would you inspect WAL retention?
7. How would you identify large tables and dead tuples?
8. How would you investigate replication lag?

### Part C — Stabilisation

9. Which actions could reduce further damage?
10. Which actions could accidentally make the incident worse?
11. Why must you avoid manually deleting WAL files?

### Part D — Recovery

12. How would you verify that the database has recovered?
13. How would you validate the application?
14. How would you verify backup and replication health?

### Part E — Prevention

15. Which alerts should be created?
16. Which capacity assumptions should be reviewed?
17. Which runbooks should be written?
18. Which automation could reduce the chance of recurrence?

**Important:** There is no single safe corrective command for this scenario.

The conditions may have multiple causes, and some symptoms may be related.

Your task is to establish causality before selecting interventions.

---

# 28. Industry Engineering Practices — What Professionals Actually Do 🏢

Production database engineering requires more than knowing SQL.

A professional operational workflow usually includes:

| Engineering activity | Expected evidence |
|---|---|
| Monitoring | Reliable metrics and dashboards |
| Alerting | Actionable alerts with ownership |
| Performance investigation | Query plans and workload evidence |
| Capacity planning | Growth forecasts and resource budgets |
| Backup management | Successful restore tests |
| Incident response | Documented investigation and mitigation |
| Change management | Reviewed configuration and migration changes |
| Security | Least-privilege access and protected credentials |
| Automation | Tested, repeatable operational procedures |
| Reliability improvement | Postmortems and preventive actions |

## 28.1 Operational change management

Before changing production configuration:

1. Identify the problem.
2. Understand the proposed change.
3. Evaluate possible side effects.
4. Test in a suitable environment.
5. Define a rollback or recovery strategy.
6. Schedule the change when appropriate.
7. Apply it using controlled procedures.
8. Validate the result.
9. Document the change.

Not every change is reversible.

A rollback plan must therefore describe recovery, not simply assume that every operation can be undone.

## 28.2 Blameless postmortems

Suppose an engineer accidentally deploys a migration that causes a performance problem.

A weak organisation asks:

"Who made this mistake?"

A stronger engineering organisation asks:

- Why did the migration pass review?
- Were performance tests available?
- Did staging represent production data volume?
- Was there an alert?
- Was rollback possible?
- Did the deployment process expose the risk?
- What system change will prevent recurrence?

The objective is to improve engineering reliability, not to find someone to blame.

---

# 29. AKTU Semester 3 and GATE Preparation 🎓

Operational engineering is more practical than some traditional DBMS examination topics, but its fundamentals connect directly to academic concepts.

## 29.1 AKTU-oriented questions

**Q1. Define database monitoring.**

Database monitoring is the continuous observation of database activity, performance, availability and resource utilisation using metrics, logs and other operational information.

**Q2. Differentiate monitoring and observability.**

Monitoring tracks predefined measurements, while observability helps investigate internal system behaviour using available telemetry.

**Q3. What is `pg_stat_activity`?**

It is a PostgreSQL statistics view that provides information about server processes and database sessions.

**Q4. What is a database connection pool?**

A connection pool manages and reuses a limited number of database connections to reduce connection overhead and control concurrency.

**Q5. What is capacity planning?**

Capacity planning estimates future resource requirements based on current usage, workload characteristics and expected growth.

**Q6. Define incident response.**

Incident response is a structured process of detecting, investigating, mitigating and recovering from events that affect system reliability or availability.

**Q7. What is a runbook?**

A runbook is a documented procedure for performing a known operational task or responding to a specific incident.

**Q8. What is a deadlock?**

A deadlock occurs when transactions wait for one another in a circular dependency, preventing progress until the database detects and resolves the deadlock.

**Q9. Differentiate SLI, SLO and SLA.**

- SLI: A measured service indicator.
- SLO: A target for that indicator.
- SLA: A formal service commitment.

**Q10. Why is autovacuum important?**

Autovacuum automates maintenance operations, including removal of reclaimable dead tuples and statistics updates, while supporting transaction ID freezing requirements.

## 29.2 GATE-oriented conceptual questions

**Q1.** A database has 90,000 buffer hits and 10,000 block reads. What is the simplified shared-buffer hit ratio?

```text
90,000 / (90,000 + 10,000) × 100
= 90%
```

**Q2.** A query takes 200 ms and executes 500 times. What is its total execution time if each execution has the same duration?

```text
200 × 500 = 100,000 ms
                 = 100 seconds
```

**Q3.** A database grows from 100 GB to 130 GB. Calculate the growth percentage.

```text
((130 - 100) / 100) × 100
= 30%
```

**Q4.** A service has a 99.9% availability target over a 30-day period. What is the approximate error budget?

```text
30 × 24 × 60 × 0.001
= 43.2 minutes
```

**Q5.** Why is a high cache hit ratio insufficient to prove that a database is healthy?

Because it does not establish that queries are efficient, locks are absent, CPU is available, storage is healthy or application latency is acceptable.

**Q6.** Why can a replication slot cause storage exhaustion?

Because a slot can retain WAL required by a consumer that has not advanced sufficiently.

---

# 30. Knowledge Check — Are You Thinking Like an Operator? 🧩

Answer these without looking at the previous sections.

1. What is the difference between metrics, logs and traces?
2. Why can an idle transaction be dangerous?
3. What information does `pg_stat_activity` provide?
4. What is the purpose of `pg_stat_statements`?
5. Why is `EXPLAIN ANALYZE` useful during query investigation?
6. What is the difference between a lock and a deadlock?
7. Why is autovacuum essential?
8. Why should replication slots be monitored?
9. Why is database size different from filesystem usage?
10. What is connection pooling?
11. Why can increasing `max_connections` make resource pressure worse?
12. What is an error budget?
13. Why are actionable alerts better than raw threshold alerts?
14. What is the purpose of a runbook?
15. Why must operational automation be idempotent?
16. What is the difference between stabilisation and mitigation?
17. Why should a postmortem be blameless?
18. What is the difference between a backup and a replication standby?
19. Why must backup restoration be tested?
20. What evidence would you collect before changing production configuration?

---

# 31. Module Mastery Checklist ✅

Reading this module is not sufficient for L5 completion.

You must demonstrate the following capabilities.

## Monitoring

- [ ] Explain metrics, logs and traces.
- [ ] Inspect PostgreSQL activity.
- [ ] Investigate connections.
- [ ] Identify long-running queries.
- [ ] Inspect blocking sessions.
- [ ] Read database statistics.
- [ ] Inspect query statistics.
- [ ] Inspect vacuum statistics.
- [ ] Inspect WAL and replication information.

## Capacity planning

- [ ] Calculate database growth.
- [ ] Estimate connection requirements.
- [ ] Explain memory budgeting.
- [ ] Understand storage and I/O capacity.
- [ ] Identify workload bottlenecks.
- [ ] Define operational headroom.

## Incident response

- [ ] Classify an incident.
- [ ] Collect diagnostic evidence.
- [ ] Identify likely causes.
- [ ] Stabilise the system safely.
- [ ] Apply an evidence-based correction.
- [ ] Validate recovery.
- [ ] Write a postmortem.

## Automation

- [ ] Create a database health report.
- [ ] Write a filesystem health check.
- [ ] Document a runbook.
- [ ] Implement safe monitoring scripts.
- [ ] Handle errors and timeouts.
- [ ] Avoid destructive automation.
- [ ] Explain idempotency.

## Professional readiness

- [ ] Understand SLI, SLO and SLA.
- [ ] Design actionable alerts.
- [ ] Explain error budgets.
- [ ] Understand monitoring security.
- [ ] Document operational changes.
- [ ] Build a basic operational dashboard.

---

# 32. L5 Final Project — PostgreSQL Production Operations Toolkit 🏆

You will now combine all three L5 modules into one project.

**Project name:** PostgreSQL Production Operations Toolkit

## Project objective

Build a small but practical toolkit that helps an engineer observe, diagnose and operate a PostgreSQL database.

## Required components

### Component 1 — Infrastructure

Demonstrate:

- PostgreSQL installation and configuration.
- Dedicated application and monitoring roles.
- Network access configuration.
- TLS concepts.
- Deployment documentation.
- Operational readiness checks.

### Component 2 — Recovery

Demonstrate:

- Logical backup.
- Physical backup concepts.
- Restore procedure.
- WAL archiving concepts.
- Recovery objectives.
- Backup verification.
- Replication monitoring where infrastructure permits.

### Component 3 — Monitoring

Demonstrate:

- Connection monitoring.
- Query statistics.
- Lock investigation.
- Database growth.
- Vacuum statistics.
- Filesystem monitoring.
- Basic dashboard or structured health report.

### Component 4 — Incident response

Prepare runbooks for:

- Database unavailable.
- Connection exhaustion.
- Disk-space warning.
- Slow query.
- Replication failure.
- Backup failure.

### Component 5 — Automation

Create safe scripts for:

- Database health checks.
- Filesystem checks.
- Backup verification.
- Operational reporting.

### Component 6 — Documentation

Document:

- Architecture.
- Configuration.
- Security.
- Monitoring.
- Recovery.
- Known limitations.
- Incident procedures.
- Validation evidence.

## Suggested project repository

```text
postgresql-production-operations-toolkit/
│
├── README.md
│
├── infrastructure/
│
├── security/
│
├── backup-recovery/
│
├── monitoring/
│
├── dashboards/
│
├── alerts/
│
├── automation/
│
├── runbooks/
│
├── incident-simulations/
│
├── reports/
│
└── docs/
```

## Evaluation rubric

| Category | Weight |
|---|---:|
| Infrastructure and configuration | 15% |
| Security and access control | 15% |
| Backup and recovery | 20% |
| Monitoring and observability | 20% |
| Incident response | 15% |
| Automation and documentation | 15% |
| **Total** | **100%** |

The project must be evaluated using working evidence, not just screenshots or written claims.

---

# 33. Final L5 Assessment — Operate Independently 🎯

You have reached the end of PostgreSQL L5.

But before declaring mastery, demonstrate that you can independently answer these operational questions:

1. Can you deploy a PostgreSQL environment safely?
2. Can you configure users, permissions and network access?
3. Can you explain how production configuration affects resource consumption?
4. Can you monitor database health?
5. Can you identify query and connection problems?
6. Can you investigate lock contention?
7. Can you monitor WAL and replication?
8. Can you design a backup and recovery strategy?
9. Can you estimate future resource requirements?
10. Can you respond to a production incident?
11. Can you write a useful runbook?
12. Can you automate repetitive operational checks safely?
13. Can you explain the operational trade-offs behind your decisions?
14. Can you verify that a recovery procedure actually works?

If you can demonstrate these capabilities, you have developed meaningful operational engineering competence.

You are no longer just someone who knows PostgreSQL commands.

You are becoming someone who can take responsibility for a database service. 🫡

---

# 34. L5 Completion — What Have We Achieved? 🎉

Let's review the three L5 modules.

| Module | Engineering capability |
|---|---|
| 01 — Production Infrastructure, Security, Deployment and High Availability | Build and configure production infrastructure |
| 02 — Backup, Disaster Recovery, Replication and Business Continuity | Protect data and recover from failures |
| 03 — Monitoring, Capacity Planning, Incident Response and Operational Automation | Observe, diagnose and operate the system |

The three modules form a complete operational lifecycle:

```text
         BUILD
           │
           ▼
         SECURE
           │
           ▼
         DEPLOY
           │
           ▼
         MONITOR
           │
           ▼
         OPERATE
           │
           ▼
         RECOVER
           │
           ▼
         IMPROVE
```

L5 teaches you how to keep a database system reliable in real operating conditions.

But there is one more level.

---

# 35. Next Destination — L6: Innovate 🔬

At L5, you learned to operate PostgreSQL.

At L6, we will explore how PostgreSQL itself is engineered, tested, improved and extended.

We will move from using the database engine to investigating its implementation.

## L6 — Innovate

Three compact but deep modules:

### Module 01 — PostgreSQL Source-Code Architecture and Research Exploration

You will explore:

- PostgreSQL source repository.
- Source-code organisation.
- Backend architecture.
- Query parser and analyser.
- Planner and executor.
- Storage manager.
- Buffer manager.
- WAL implementation.
- Transaction and concurrency internals.
- Source-code navigation.
- Research and technical documentation.

### Module 02 — Bug Reproduction, Regression Testing, Benchmarking and Patch Development

You will learn:

- Reproducing defects.
- Building minimal test cases.
- Understanding regression tests.
- Using PostgreSQL's test infrastructure.
- Investigating failures.
- Comparing expected and actual behaviour.
- Benchmarking before and after changes.
- Developing small patches.
- Reviewing correctness and performance impact.

### Module 03 — Open-Source Contribution, Pull Requests, Code Review and Independent Engineering Research

You will practise:

- Finding suitable issues.
- Understanding contribution guidelines.
- Preparing development environments.
- Writing focused patches.
- Adding tests.
- Submitting pull requests.
- Responding to review feedback.
- Writing technical proposals.
- Conducting independent engineering research.
- Building a credible open-source contribution record.

## Your final transformation

```text
L1 — UNDERSTAND
       │
       ▼
L2 — IMPLEMENT
       │
       ▼
L3 — ENGINEER
       │
       ▼
L4 — EVALUATE
       │
       ▼
L5 — OPERATE
       │
       ▼
L6 — INNOVATE
```

The destination is not simply memorising PostgreSQL.

It is developing the ability to understand a complex system, build with it, diagnose it, evaluate its trade-offs, operate it reliably and contribute improvements to the technology itself.

**That's database engineering. That's systems thinking. That's the journey.** 🚀🧠

---

**End of PostgreSQL L5 — Module 03.** 🎓

**L5 Status:** Complete after practical assessment and project evidence.  
**Next module:** PostgreSQL L6 — Module 01: Source-Code Architecture and Research Exploration.
