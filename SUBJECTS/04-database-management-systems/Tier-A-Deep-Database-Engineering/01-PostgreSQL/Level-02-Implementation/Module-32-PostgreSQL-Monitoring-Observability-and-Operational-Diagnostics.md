# 📊 Module 32 — PostgreSQL Monitoring, Observability and Operational Diagnostics

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `32-postgresql-monitoring-observability-and-operational-diagnostics.md`

---

# 🎯 1. Mission Brief — Become the Database Doctor

Imagine DHritii has 10,000 active learners. 🚀

Students are opening lessons, submitting coding challenges, watching learning videos and updating their progress simultaneously.

Suddenly:

- The dashboard takes 8 seconds to load. 🐌
- Login requests start timing out. ⏳
- PostgreSQL connections increase rapidly. 📈
- CPU utilisation becomes unusually high. 🔥
- Some queries take 5 seconds instead of 50 milliseconds. 😵
- Replication starts falling behind. 📉
- Disk space keeps decreasing. 💾

What should an engineer do?

Blindly restart PostgreSQL?

Increase RAM?

Create random indexes?

Or investigate the actual cause?

Obviously, we investigate first. 😂

## 🧠 Our mission

By completing this module, you should be able to:

- Understand database monitoring and observability.
- Understand PostgreSQL statistics architecture.
- Inspect active sessions.
- Monitor database connections.
- Detect slow queries.
- Analyse query statistics.
- Monitor tables and indexes.
- Investigate locks and blocking sessions.
- Monitor transactions and dead tuples.
- Observe WAL and checkpoints.
- Monitor replication health.
- Understand cache-hit ratios.
- Monitor storage growth.
- Understand autovacuum activity.
- Design useful alerts.
- Build a PostgreSQL monitoring dashboard.
- Investigate production-like database incidents.

---

# 🏥 2. First Concept — What Is Database Monitoring?

Imagine a human body.

You cannot understand someone's health just by looking at their face.

Doctors use:

- Heart rate.
- Blood pressure.
- Body temperature.
- Blood oxygen.
- Blood tests.
- Medical history.

A database is similar.

You cannot understand PostgreSQL health just by checking whether the server process is running.

You need measurable signals.

### Database monitoring means

**Continuously collecting, observing and evaluating database metrics and events to understand database health, performance and operational behaviour.**

### Visualisation — PostgreSQL Health Monitor

```text
                 POSTGRESQL
                      |
       ┌──────────────┼──────────────┐
       |              |              |
       v              v              v
   CONNECTIONS      QUERIES        STORAGE
       |              |              |
       v              v              v
   Active users    Slow SQL       Disk usage
   Idle sessions   Query time     Table growth
   Pool usage      Query plans    Index size
       |              |              |
       └──────────────┼──────────────┘
                      |
                      v
               HEALTH ANALYSIS
                      |
                      v
                 ALERT SYSTEM
                      |
                      v
                ENGINEER ACTION
```

Monitoring gives us visibility into what the database is doing.

But there is another concept we need to understand.

---

# 🔬 3. Monitoring vs Observability

These terms are related, but they are not identical.

## 3.1 Monitoring

Monitoring answers questions such as:

- Is PostgreSQL running?
- How many connections are active?
- How much disk space is used?
- How many queries are slow?
- Is replication lag increasing?

Monitoring is often based on predefined metrics and conditions.

Example:

```text
IF active_connections > configured_limit:
    trigger_alert()
```

## 3.2 Observability

Observability is the ability to understand the internal state of a system by examining the outputs it produces.

Imagine someone tells you:

> DHritii is slow.

Monitoring might tell you that average API response time increased.

Observability helps investigate why:

- Is the API waiting for a database connection?
- Is PostgreSQL waiting for a lock?
- Is a query performing a sequential scan?
- Is the query returning too many rows?
- Is the application waiting for an external service?
- Is the database storage saturated?

### Three important observability signals

| Signal | Meaning | Example |
|---|---|---|
| Metrics | Numeric measurements | Active connections |
| Logs | Recorded events | Authentication failure |
| Traces | Request journey across components | API → DB → external service |

### Visualisation — The Three Observation Windows

```text
              SYSTEM HEALTH
                    |
        ┌───────────┼───────────┐
        |           |           |
        v           v           v
      METRICS      LOGS       TRACES
        |           |           |
        v           v           v
     WHAT IS     WHAT          WHERE
     HAPPENING?  HAPPENED?     TIME WENT?
```

### Example

A student clicks the Submit button.

```text
Browser
   |
   v
Frontend
   |
   v
Backend API
   |
   v
Connection Pool
   |
   v
PostgreSQL
   |
   v
Response
```

Metrics might show high database latency.

Logs might show a lock timeout.

A distributed trace might reveal that the request spent 4 seconds waiting for a database connection before executing SQL.

All three provide different pieces of the same investigation.

---

# 🧠 4. Understand the Difference Between Metric, Measurement and Alert

These concepts are frequently confused.

### Metric

A metric is a named measurement describing a system property.

Examples:

- `database_connections_active`
- `database_query_duration_seconds`
- `database_disk_bytes`
- `database_replication_lag_bytes`

### Measurement

A measurement is the observed value of a metric at a particular time.

Example:

```text
database_connections_active = 42
```

### Alert

An alert is a notification generated when a defined condition or rule is met.

Example:

```text
IF available_disk_space < 10 GB:
    ALERT("Database storage is running low")
```

### Remember

A metric is not automatically an alert.

An alert is not automatically an incident.

An incident requires investigation and an appropriate response.

---

# 🐘 5. PostgreSQL Monitoring Architecture

PostgreSQL exposes information about its own activity.

Much of this information is available through:

- System catalogues.
- Statistics views.
- Activity views.
- Logging.
- Operating-system metrics.
- Extension-provided monitoring features.

### Visualisation

```text
                 POSTGRESQL SERVER
                        |
          ┌─────────────┼─────────────┐
          |             |             |
          v             v             v
     STATISTICS      ACTIVITY       SYSTEM
       VIEWS          VIEWS        CATALOGUES
          |             |             |
          └─────────────┼─────────────┘
                        |
                        v
                 SQL MONITORING
                        |
                        v
                METRICS COLLECTION
                        |
                        v
                DASHBOARD / ALERTS
```

Some important PostgreSQL views include:

| View | Purpose |
|---|---|
| `pg_stat_activity` | Current session activity |
| `pg_stat_database` | Database-level statistics |
| `pg_stat_user_tables` | User-table statistics |
| `pg_stat_user_indexes` | User-index statistics |
| `pg_stat_replication` | Primary-side replication status |
| `pg_stat_wal` | WAL statistics on supported versions |
| `pg_stat_archiver` | WAL archiving statistics |
| `pg_locks` | Lock information |
| `pg_stat_bgwriter` | Background-writer statistics |
| `pg_stat_checkpointer` | Checkpoint statistics on PostgreSQL 17+ |

**Version warning:** PostgreSQL statistics views change between major releases, including changes to columns and responsibilities. 🧩

Always check the documentation for your installed major version before copying a monitoring query into production.

---

# 🔍 6. Monitoring Active Database Sessions

Our first important tool is:

```sql
pg_stat_activity
```

Think of it as a live visitor register for PostgreSQL.

It tells us which sessions are connected and what they are doing.

## 6.1 Inspect active sessions

```sql
SELECT
    pid,
    usename,
    datname,
    application_name,
    client_addr,
    state
FROM pg_stat_activity
ORDER BY pid;
```

### Understand the columns

| Column | Meaning |
|---|---|
| `pid` | Backend process ID |
| `usename` | Connected database role |
| `datname` | Connected database |
| `application_name` | Client-provided application name |
| `client_addr` | Client network address |
| `state` | Session activity state |

## 6.2 Understand session states

Common states include:

| State | Meaning |
|---|---|
| `active` | A query is executing |
| `idle` | Session is waiting for another command |
| `idle in transaction` | Transaction is open but no command is currently executing |
| `idle in transaction (aborted)` | Transaction is idle after an error and remains aborted |
| `fastpath function call` | Session is executing a fast-path function call |
| `disabled` | Activity tracking is disabled for that session |

### Important

An `idle` session is not automatically a problem.

Applications often maintain idle connections in a connection pool for reuse.

However, `idle in transaction` deserves attention because an open transaction may retain locks and an old MVCC snapshot.

## 6.3 Count sessions by state

```sql
SELECT
    state,
    COUNT(*) AS session_count
FROM pg_stat_activity
GROUP BY state
ORDER BY session_count DESC;
```

This gives us a quick picture of database activity.

## 6.4 Find active queries

```sql
SELECT
    pid,
    usename,
    datname,
    now() - query_start AS query_duration,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE state = 'active'
  AND query_start IS NOT NULL
ORDER BY query_duration DESC;
```

### What are wait events?

A query may be active without continuously using the CPU.

It might be waiting for:

- A lock.
- A disk operation.
- Network communication.
- Another internal PostgreSQL resource.

The `wait_event_type` and `wait_event` columns help explain what a backend is waiting for.

A query waiting for a lock needs a different investigation from a query consuming CPU.

---

# 🚦 7. Connection Monitoring and Connection Exhaustion

PostgreSQL accepts a limited number of concurrent connections according to its configuration and available resources.

Inspect the limit:

```sql
SHOW max_connections;
```

Inspect current connections:

```sql
SELECT COUNT(*) AS current_connections
FROM pg_stat_activity;
```

Inspect connection distribution:

```sql
SELECT
    datname,
    usename,
    application_name,
    state,
    COUNT(*) AS connections
FROM pg_stat_activity
GROUP BY
    datname,
    usename,
    application_name,
    state
ORDER BY connections DESC;
```

## 7.1 What is connection exhaustion?

Imagine a classroom has 50 seats.

If 50 students occupy all the seats, student number 51 must wait for a seat to become available.

PostgreSQL connections work in a similar way.

If the server cannot accept another normal client connection because its available connection capacity is exhausted, new connection attempts may fail.

### Common causes

- Application opens too many connections.
- Connection pooling is missing or misconfigured.
- Connections are not closed correctly.
- Long-running transactions retain sessions.
- Background workers consume connection capacity.
- Traffic increases unexpectedly.

## 7.2 Why connection pooling matters

Opening a new database connection has overhead.

Connection pooling allows applications to reuse established connections.

### Visualisation

Without pooling:

```text
100 API REQUESTS
       |
       v
100 DATABASE CONNECTIONS
       |
       v
POSTGRESQL
```

With pooling:

```text
100 API REQUESTS
       |
       v
APPLICATION POOL
       |
       v
10 REUSABLE CONNECTIONS
       |
       v
POSTGRESQL
```

These numbers are illustrative, not recommended universal settings.

A pooler can improve connection management, but pool size must be selected according to workload and database capacity.

Tools such as PgBouncer can provide connection pooling.

**Important:** Transaction pooling changes connection semantics and can affect session-level features such as temporary tables, session state and prepared statements depending on configuration.

Do not assume every application works identically under every pooling mode.

---

# ⏳ 8. Detect Long-Running Queries

Imagine a dashboard query has been executing for 90 seconds.

We need to identify it.

```sql
SELECT
    pid,
    usename,
    application_name,
    now() - query_start AS duration,
    state,
    wait_event_type,
    wait_event,
    LEFT(query, 300) AS query_preview
FROM pg_stat_activity
WHERE state = 'active'
  AND query_start IS NOT NULL
ORDER BY duration DESC;
```

### Why can a query run for a long time?

Possible reasons:

1. Missing or unsuitable indexes.
2. Large table scans.
3. Expensive joins.
4. Sorting large result sets.
5. Aggregation over large datasets.
6. Lock waits.
7. Poor query plans.
8. Data skew.
9. Storage or CPU pressure.
10. Excessively large result sets.

### Important distinction

A long-running query is not automatically an inefficient query.

A report processing 100 million rows may legitimately take longer than a small lookup.

Compare the query with its expected workload and service-level objectives.

---

# 📈 9. Database-Level Statistics — pg_stat_database

Now let's observe database-level activity.

The important view is:

```sql
pg_stat_database
```

Example:

```sql
SELECT
    datname,
    numbackends,
    xact_commit,
    xact_rollback,
    blks_read,
    blks_hit,
    tup_returned,
    tup_fetched,
    tup_inserted,
    tup_updated,
    tup_deleted
FROM pg_stat_database
WHERE datname IS NOT NULL;
```

### Understand the columns

| Column | Meaning |
|---|---|
| `numbackends` | Current connected backends for the database |
| `xact_commit` | Committed transactions |
| `xact_rollback` | Rolled-back transactions |
| `blks_read` | Disk-block read requests recorded by PostgreSQL statistics |
| `blks_hit` | Blocks found in PostgreSQL shared buffers |
| `tup_returned` | Rows returned by sequential scans |
| `tup_fetched` | Rows fetched by index scans |
| `tup_inserted` | Rows inserted |
| `tup_updated` | Rows updated |
| `tup_deleted` | Rows deleted |

### Important warning

These are cumulative statistics, not necessarily measurements from the current second.

To understand rates, collect values at two different times and calculate the difference.

For example:

```text
Initial xact_commit = 10,000
Later xact_commit   = 10,500

Committed transactions during interval = 500
```

If the interval was 10 seconds:

```text
Approximate commit rate = 500 / 10

                         = 50 commits/second
```

This is how engineers convert cumulative counters into operational rates.

### Reset considerations

PostgreSQL statistics can reset because of server restarts, explicit resets and other version/configuration-dependent events.

A monitoring system must detect counter resets rather than interpreting a lower counter as negative workload.

---

# 💾 10. Shared Buffer Cache Monitoring

This is an important performance concept.

PostgreSQL uses shared buffers to cache data pages in memory.

Imagine a library.

A student requests a book.

If the book is already on the librarian's desk, the librarian can provide it quickly.

If it is stored in the warehouse, someone may need to retrieve it.

Shared buffers behave somewhat like the librarian's desk.

## 10.1 Cache hit

A required block is found in PostgreSQL shared buffers.

## 10.2 Block read

PostgreSQL needs to read the block into its shared-buffer cache.

### Calculate the shared-buffer hit ratio

```sql
SELECT
    datname,
    blks_hit,
    blks_read,
    ROUND(
        100.0 * blks_hit /
        NULLIF(blks_hit + blks_read, 0),
        2
    ) AS shared_buffer_hit_percentage
FROM pg_stat_database
WHERE datname IS NOT NULL;
```

### Example

Suppose:

```text
blks_hit  = 9,000
blks_read = 1,000
```

Then:

```text
Hit ratio = 9000 / (9000 + 1000) × 100

          = 90%
```

### Very important caveat

`blks_read` does not necessarily mean a physical disk read.

The operating-system filesystem cache may satisfy the read.

Similarly, a high shared-buffer hit ratio does not guarantee good application performance.

A query can have a high hit ratio and still perform badly because it scans too many blocks or processes too many rows.

### Engineering lesson

Use the hit ratio as one diagnostic signal, not as a universal performance score.

---

# 🧱 11. Table Statistics — Understand Table Behaviour

PostgreSQL exposes user-table statistics through:

```sql
pg_stat_user_tables
```

Inspect them:

```sql
SELECT
    schemaname,
    relname,
    seq_scan,
    seq_tup_read,
    idx_scan,
    idx_tup_fetch,
    n_live_tup,
    n_dead_tup,
    n_tup_ins,
    n_tup_upd,
    n_tup_del,
    last_analyze,
    last_autoanalyze,
    last_vacuum,
    last_autovacuum
FROM pg_stat_user_tables
ORDER BY seq_scan DESC;
```

### Important columns

| Column | Meaning |
|---|---|
| `seq_scan` | Sequential scan count |
| `seq_tup_read` | Tuples read by sequential scans |
| `idx_scan` | Index scan count |
| `idx_tup_fetch` | Tuples fetched by index scans |
| `n_live_tup` | Estimated live tuples |
| `n_dead_tup` | Estimated dead tuples |
| `n_tup_ins` | Inserted tuples |
| `n_tup_upd` | Updated tuples |
| `n_tup_del` | Deleted tuples |
| `last_analyze` | Last manual ANALYZE time |
| `last_autoanalyze` | Last automatic ANALYZE time |
| `last_vacuum` | Last manual VACUUM time |
| `last_autovacuum` | Last automatic VACUUM time |

### Sequential scan is not always bad

A sequential scan reads a table's pages in sequence.

For a small table, reading the entire table can be cheaper than using an index.

For a large table where only a few rows are needed, a suitable index may be beneficial.

Never create indexes simply because `seq_scan` is nonzero.

---

# 📚 12. Index Monitoring

Indexes improve access to data for suitable queries.

But indexes also have costs:

- Storage.
- Insert overhead.
- Update overhead.
- Delete overhead.
- Vacuum maintenance.
- Cache pressure.

We need to monitor their behaviour.

Use:

```sql
pg_stat_user_indexes
```

Example:

```sql
SELECT
    schemaname,
    relname AS table_name,
    indexrelname AS index_name,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch
FROM pg_stat_user_indexes
ORDER BY idx_scan ASC;
```

### Understand the columns

| Column | Meaning |
|---|---|
| `idx_scan` | Number of index scans |
| `idx_tup_read` | Index entries returned by index scans |
| `idx_tup_fetch` | Live table rows fetched by simple index scans |

### Find index sizes

```sql
SELECT
    schemaname,
    relname AS table_name,
    indexrelname AS index_name,
    pg_size_pretty(
        pg_relation_size(indexrelid)
    ) AS index_size
FROM pg_stat_user_indexes
ORDER BY pg_relation_size(indexrelid) DESC;
```

### Important warning

An index with zero scans is not automatically safe to remove.

Possible reasons include:

- Statistics were recently reset.
- The index supports a UNIQUE constraint.
- The index supports a PRIMARY KEY.
- The index is used by rare but important queries.
- The workload has not exercised the relevant code path.
- The index supports foreign-key or other integrity requirements.

Always inspect constraints, query plans and workload history before removing an index.

---

# 🧠 13. Query-Level Monitoring with pg_stat_statements

This is one of the most useful PostgreSQL monitoring extensions.

Imagine a database executes these queries:

```sql
SELECT * FROM students WHERE student_id = 1;

SELECT * FROM students WHERE student_id = 2;

SELECT * FROM students WHERE student_id = 3;
```

These are different literal SQL strings.

However, they represent the same general query pattern.

`pg_stat_statements` groups statistics for normalised query identities.

It helps us understand which query patterns consume the most database resources.

## 13.1 Check availability

```sql
SELECT *
FROM pg_available_extensions
WHERE name = 'pg_stat_statements';
```

## 13.2 Configure shared preload

In `postgresql.conf`:

```conf
shared_preload_libraries = 'pg_stat_statements'
```

If other libraries are already configured, preserve them rather than replacing the list.

Example:

```conf
shared_preload_libraries = 'pg_stat_statements,pgaudit'
```

The actual list depends on installed extensions and deployment requirements.

**Important:** `shared_preload_libraries` requires a PostgreSQL restart.

## 13.3 Create the extension

Connect to the database where you want the extension's statistics view available:

```sql
CREATE EXTENSION pg_stat_statements;
```

The extension package must already be installed for the PostgreSQL server.

## 13.4 Inspect query statistics

```sql
SELECT
    queryid,
    calls,
    total_exec_time,
    mean_exec_time,
    rows,
    LEFT(query, 250) AS query_preview
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 20;
```

### Understand important columns

| Column | Meaning |
|---|---|
| `queryid` | Identifier for the normalised query |
| `calls` | Number of executions |
| `total_exec_time` | Total execution time across calls |
| `mean_exec_time` | Average execution time |
| `rows` | Total rows retrieved or affected across calls |
| `query` | Representative query text |

The exact available columns depend on extension and PostgreSQL version.

### Example interpretation

| Query pattern | Calls | Average time |
|---|---:|---:|
| Student lookup | 10,000 | 2 ms |
| Course dashboard | 500 | 80 ms |
| Learning report | 20 | 2,000 ms |

Which query deserves attention?

It depends on the workload.

The learning report is slow individually.

But the student lookup runs much more frequently.

We should consider both individual latency and cumulative workload cost.

### A useful investigation query

```sql
SELECT
    calls,
    total_exec_time,
    mean_exec_time,
    rows,
    LEFT(query, 200) AS query_preview
FROM pg_stat_statements
WHERE calls > 0
ORDER BY total_exec_time DESC
LIMIT 10;
```

### Important caveats

- `pg_stat_statements` requires shared preload configuration.
- Restart is required after changing that configuration.
- Query statistics may be reset.
- Statistics are aggregated, not a complete execution trace.
- Query text can contain sensitive information depending on the query and settings.
- Normalisation and query identifiers have version-dependent details.
- Execution statistics do not automatically include every part of application request latency.

---

# 🔒 14. Lock Monitoring — Find Who Is Blocking Whom

Imagine two students want to edit the same document.

Student A locks the document.

Student B must wait until Student A finishes.

Database transactions can create similar waiting situations.

PostgreSQL uses locks to coordinate concurrent access.

The important monitoring view is:

```sql
pg_locks
```

## 14.1 Inspect lock information

```sql
SELECT
    pid,
    locktype,
    mode,
    granted,
    relation
FROM pg_locks
ORDER BY pid;
```

### Understand `granted`

- `true`: The lock has been granted.
- `false`: The process is waiting for the lock.

### Find blocked sessions

```sql
SELECT
    blocked.pid AS blocked_pid,
    blocked.usename AS blocked_user,
    blocking.pid AS blocking_pid,
    blocking.usename AS blocking_user,
    blocked.query AS blocked_query,
    blocking.query AS blocking_query
FROM pg_stat_activity AS blocked
JOIN pg_stat_activity AS blocking
    ON blocking.pid = ANY(
        pg_blocking_pids(blocked.pid)
    );
```

This query helps identify the relationship between blocked and blocking sessions.

### Visualisation

```text
          TRANSACTION A
                |
                v
          ACQUIRES LOCK
                |
                v
          HOLDS RESOURCE
                |
                |
                v
          TRANSACTION B
                |
                v
          REQUESTS LOCK
                |
                v
            BLOCKED
```

### Common causes of blocking

- Long-running transactions.
- Uncommitted updates.
- DDL operations.
- Conflicting row-level locks.
- Poor transaction design.
- Application code that forgets to commit or roll back.

### Important distinction

A blocked query is not necessarily a deadlock.

Blocking may resolve normally when the blocking transaction completes.

A deadlock occurs when transactions form a cycle of dependencies that cannot all proceed.

PostgreSQL detects deadlocks and aborts one transaction to break the cycle.

---

# ⏱️ 15. Transaction Monitoring

Long transactions can create serious operational problems.

Inspect transaction age:

```sql
SELECT
    pid,
    usename,
    application_name,
    state,
    now() - xact_start AS transaction_age,
    now() - state_change AS state_duration
FROM pg_stat_activity
WHERE xact_start IS NOT NULL
ORDER BY transaction_age DESC;
```

### Why does transaction age matter?

A long-running transaction may:

- Hold locks.
- Retain an old snapshot.
- Delay removal of dead tuples.
- Increase vacuum pressure.
- Increase operational risk.

### Find old idle transactions

```sql
SELECT
    pid,
    usename,
    application_name,
    now() - xact_start AS transaction_age,
    state
FROM pg_stat_activity
WHERE state LIKE 'idle in transaction%'
ORDER BY xact_start;
```

### Example incident

An application opens a transaction.

It performs an UPDATE.

Then it waits for a slow external API call before committing.

The database transaction remains open while the external API responds.

This is a poor design.

Prefer short database transactions and avoid holding locks while waiting for unrelated external services.

---

# 🧹 16. Vacuum and Dead-Tuple Monitoring

Remember MVCC?

PostgreSQL does not normally overwrite an existing row version in place for every UPDATE.

It creates a new row version.

Old versions eventually become eligible for cleanup.

These obsolete row versions are commonly called dead tuples.

### Visualisation

```text
          TABLE STORAGE
                |
      ┌─────────┼─────────┐
      |         |         |
      v         v         v
    LIVE      DEAD      LIVE
    ROW       ROW       ROW
      |         |         |
      |         v         |
      |      VACUUM       |
      |         |         |
      └─────────┴─────────┘
                |
                v
         REUSABLE SPACE
```

Inspect dead tuples:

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
ORDER BY n_dead_tup DESC;
```

### What should we investigate?

- Is dead-tuple estimation increasing?
- Has autovacuum run recently?
- Is a long-running transaction retaining an old snapshot?
- Is the table experiencing heavy updates?
- Are vacuum thresholds appropriate for the table's workload?

### Important warning

`n_dead_tup` is an estimate, not an exact count of removable rows.

A large value is a diagnostic signal, not an automatic instruction to run `VACUUM FULL`.

`VACUUM FULL` rewrites the table and requires a strong lock, so it can cause substantial operational disruption.

---

# 🧹 17. Monitor Autovacuum

Autovacuum helps maintain PostgreSQL tables by performing automatic vacuum and analysis operations.

It is important for:

- Reclaiming reusable space.
- Maintaining visibility information.
- Preventing transaction ID wraparound.
- Keeping planner statistics current through automatic analysis.

Inspect active vacuum operations:

```sql
SELECT
    pid,
    datname,
    relid::regclass AS table_name,
    phase,
    heap_blks_total,
    heap_blks_scanned,
    heap_blks_vacuumed,
    index_vacuum_count
FROM pg_stat_progress_vacuum;
```

### What does this show?

It reports progress for currently running vacuum operations.

It does not provide a complete historical record of every autovacuum run.

### Inspect autovacuum configuration

```sql
SHOW autovacuum;

SHOW autovacuum_vacuum_threshold;

SHOW autovacuum_vacuum_scale_factor;

SHOW autovacuum_analyze_threshold;

SHOW autovacuum_analyze_scale_factor;
```

### Engineering lesson

Autovacuum is not a background process you should disable casually.

If it cannot keep up with table churn, investigate the workload, thresholds, transaction age, storage pressure and vacuum configuration.

---

# 📝 18. WAL and Checkpoint Monitoring

Write-Ahead Logging is essential for PostgreSQL durability and recovery.

Now we need to monitor it.

Useful observations include:

- WAL generation.
- Checkpoint frequency.
- Checkpoint duration.
- WAL archiving.
- WAL retention.
- Replication-slot retention.

## 18.1 Inspect WAL statistics

On supported PostgreSQL versions:

```sql
SELECT *
FROM pg_stat_wal;
```

The exact columns depend on the PostgreSQL version.

## 18.2 Inspect archiving statistics

```sql
SELECT *
FROM pg_stat_archiver;
```

Important information can include:

- Successfully archived WAL files.
- Failed archive attempts.
- Last successful archive time.
- Last failed archive time.

## 18.3 Inspect replication slots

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

### Why monitor replication slots?

Replication slots can retain WAL files until the consumer advances sufficiently.

If a slot becomes inactive and retains substantial WAL, disk usage can grow.

Never manually delete files from `pg_wal` as a cleanup shortcut.

Investigate the slot and its consumer first.

## 18.4 Check checkpoint activity

Checkpoint statistics are exposed through version-dependent statistics views.

On PostgreSQL 17 and later, inspect:

```sql
SELECT *
FROM pg_stat_checkpointer;
```

On older versions, relevant checkpoint and background-writer statistics are exposed differently.

Always verify the appropriate view for the installed version.

---

# 🔁 19. Replication Monitoring

Remember Modules 21 and 22?

We learned physical and logical replication.

Now we need to verify that replication is actually healthy.

## 19.1 On the primary server

```sql
SELECT
    application_name,
    client_addr,
    state,
    sync_state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn
FROM pg_stat_replication;
```

### Understand the LSN stages

| Field | Meaning |
|---|---|
| `sent_lsn` | WAL position sent to the standby |
| `write_lsn` | WAL position written by the standby |
| `flush_lsn` | WAL position flushed by the standby |
| `replay_lsn` | WAL position replayed by the standby |

### Visualisation

```text
PRIMARY
   |
   v
WAL GENERATED
   |
   v
SENT
   |
   v
RECEIVED / WRITTEN
   |
   v
FLUSHED
   |
   v
REPLAYED
   |
   v
STANDBY DATA UPDATED
```

The stages help identify where replication progress may be delayed.

## 19.2 On the standby server

```sql
SELECT
    status,
    receive_start_lsn,
    written_lsn,
    flushed_lsn,
    latest_end_lsn,
    latest_end_time
FROM pg_stat_wal_receiver;
```

This view is useful for examining the WAL receiver state.

## 19.3 Calculate byte differences

On the primary, where the relevant LSN fields are available:

```sql
SELECT
    application_name,
    pg_wal_lsn_diff(sent_lsn, replay_lsn)
        AS bytes_not_yet_replayed
FROM pg_stat_replication;
```

This measures the byte difference between the reported sent and replay positions.

### Important warning

Bytes behind are not the same thing as seconds behind.

A high WAL generation rate can make the same byte difference represent a different time interval.

Similarly, `pg_last_xact_replay_timestamp()` can be misleading on an idle primary because the last transaction may have occurred a long time ago.

Use multiple signals to understand replication health.

---

# 💾 20. Storage Monitoring

Database storage growth can become a production incident.

PostgreSQL provides useful size functions.

## 20.1 Database size

```sql
SELECT
    datname,
    pg_size_pretty(
        pg_database_size(datname)
    ) AS database_size
FROM pg_database
ORDER BY pg_database_size(datname) DESC;
```

## 20.2 Table size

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
) DESC;
```

For production scripts, prefer safely resolved relation identifiers and catalogue-based joins rather than constructing names from unquoted strings.

## 20.3 Table storage components

PostgreSQL provides functions such as:

- `pg_relation_size()`
- `pg_table_size()`
- `pg_indexes_size()`
- `pg_total_relation_size()`

Understand their differences:

| Function | Meaning |
|---|---|
| `pg_relation_size()` | Size of a specified relation fork |
| `pg_table_size()` | Table storage including associated TOAST and related storage, excluding indexes |
| `pg_indexes_size()` | Total size of indexes attached to a table |
| `pg_total_relation_size()` | Table plus indexes and associated storage |

### Important lesson

Database-level size is not the same as available filesystem space.

A complete storage monitor must also inspect the operating-system or storage-platform filesystem metrics.

Monitor:

- Free disk space.
- Disk utilisation.
- Disk latency.
- I/O throughput.
- WAL storage.
- Backup storage.
- Temporary-file growth.

---

# ⚙️ 21. CPU, Memory and Operating-System Monitoring

PostgreSQL statistics cannot explain every performance problem.

We also need operating-system information.

Important metrics include:

| Metric | Why it matters |
|---|---|
| CPU utilisation | Detects CPU saturation |
| Memory utilisation | Detects memory pressure |
| Swap activity | May indicate memory pressure |
| Disk IOPS | Measures storage operation rate |
| Disk latency | Reveals slow storage |
| Network throughput | Helps diagnose communication bottlenecks |
| Filesystem usage | Prevents disk exhaustion |
| Process count | Helps understand server resource use |

### Why not just inspect PostgreSQL?

Imagine PostgreSQL executes a query efficiently, but the storage device is extremely slow.

The query can still have poor latency.

Similarly, a database may be healthy while the application server is overloaded.

A good diagnosis considers the entire system.

### Visualisation — The Five-Layer Investigation

```text
             USER REQUEST
                  |
                  v
            APPLICATION
                  |
                  v
             CONNECTION
                  |
                  v
             POSTGRESQL
                  |
                  v
          OPERATING SYSTEM
                  |
                  v
             HARDWARE
```

Investigate the layer where the delay or resource bottleneck actually occurs.

---

# 🧪 22. Build a Practical Monitoring Dataset

Let's create a disposable workload.

The goal is to observe real statistics rather than merely read SQL examples.

Create a practice table:

```sql
CREATE TABLE monitoring_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    student_name TEXT NOT NULL,

    department TEXT NOT NULL,

    marks NUMERIC(5, 2) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

Insert sample data:

```sql
INSERT INTO monitoring_students (
    student_name,
    department,
    marks
)
SELECT
    'Student ' || n,
    CASE
        WHEN n % 3 = 0 THEN 'CSE'
        WHEN n % 3 = 1 THEN 'ECE'
        ELSE 'IT'
    END,
    (n % 101)::NUMERIC(5, 2)
FROM generate_series(1, 100000) AS n;
```

Now update some rows:

```sql
UPDATE monitoring_students
SET marks = marks + 1
WHERE student_id % 10 = 0;
```

Delete some rows:

```sql
DELETE FROM monitoring_students
WHERE student_id % 20 = 0;
```

Collect statistics:

```sql
ANALYZE monitoring_students;
```

Inspect the table:

```sql
SELECT
    relname,
    seq_scan,
    idx_scan,
    n_live_tup,
    n_dead_tup,
    last_analyze
FROM pg_stat_user_tables
WHERE relname = 'monitoring_students';
```

### What should you observe?

- Inserts increase tuple-insert statistics.
- Updates increase tuple-update statistics.
- Deletes increase tuple-delete statistics.
- Dead-tuple estimates may increase.
- Sequential scans and index scans depend on the queries executed.
- ANALYZE updates planner statistics.

Statistics may update asynchronously or be affected by configuration and reset behaviour.

Do not expect every counter to change instantly in every environment.

---

# 🧪 23. Lab — Diagnose a Slow Query

Let's create a query that filters by department and marks.

```sql
SELECT
    student_id,
    student_name,
    marks
FROM monitoring_students
WHERE department = 'CSE'
  AND marks >= 70
ORDER BY marks DESC;
```

Inspect its execution plan:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    student_id,
    student_name,
    marks
FROM monitoring_students
WHERE department = 'CSE'
  AND marks >= 70
ORDER BY marks DESC;
```

Now create a possible index:

```sql
CREATE INDEX idx_monitoring_students_department_marks
ON monitoring_students (
    department,
    marks DESC
);
```

Run the plan again:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    student_id,
    student_name,
    marks
FROM monitoring_students
WHERE department = 'CSE'
  AND marks >= 70
ORDER BY marks DESC;
```

### Compare

- Execution time.
- Estimated rows.
- Actual rows.
- Shared buffer hits.
- Shared buffer reads.
- Scan type.
- Sort operations.

### Important

The planner may choose a sequential scan even after index creation.

That does not automatically mean the index is broken.

The decision depends on table size, selectivity, statistics, data distribution and estimated cost.

---

# 🚨 24. Alert Engineering — When Should the Database Notify Us?

A monitoring dashboard is useful.

But an engineer cannot stare at it 24 hours a day.

We need alerts.

### Example alert categories

| Alert | What it detects |
|---|---|
| Connection saturation | Connection capacity is approaching exhaustion |
| Disk pressure | Available storage is becoming dangerously low |
| Slow-query increase | Query latency is degrading |
| Replication lag | Standby is falling behind |
| WAL archive failure | WAL archiving is not succeeding |
| Long transaction | Transaction remains open unusually long |
| Lock contention | Sessions are blocked |
| Autovacuum delay | Maintenance is not keeping up |
| Database unavailable | Health check fails |
| Backup failure | Recovery protection may be compromised |

### Good alert design

A useful alert should include:

1. What happened?
2. Which database or service is affected?
3. When did it begin?
4. How severe is it?
5. What evidence triggered it?
6. What should the engineer inspect?

### Example alert

```text
ALERT: PostgreSQL connection pressure

Database: dhritii_data_lab

Observed active connections: 85

Configured max_connections: 100

Severity: Warning

Suggested investigation:
- Inspect pg_stat_activity.
- Group connections by application_name.
- Check connection-pool utilisation.
- Identify idle-in-transaction sessions.
```

The threshold is illustrative, not a universal production recommendation.

### Avoid alert fatigue

If an alert fires every minute without actionable information, engineers eventually stop trusting it.

Prefer meaningful thresholds, duration conditions, severity levels and alert grouping.

---

# 🧰 25. PostgreSQL Monitoring Tools

Monitoring can be performed through SQL, operating-system tools and external platforms.

## 25.1 Built-in PostgreSQL tools

| Tool | Purpose |
|---|---|
| `psql` | Execute monitoring SQL |
| `pg_stat_activity` | Inspect sessions |
| `pg_stat_database` | Database statistics |
| `pg_locks` | Lock inspection |
| `EXPLAIN` | Inspect query plans |
| `EXPLAIN ANALYZE` | Execute and analyse queries |
| `pg_stat_statements` | Aggregate query statistics |
| `pg_stat_progress_vacuum` | Vacuum progress |

## 25.2 External monitoring ecosystem

Examples include:

- Prometheus.
- Grafana.
- postgres_exporter.
- pgBadger.
- Datadog.
- New Relic.
- OpenTelemetry-compatible observability systems.

These tools have different deployment models and feature sets.

A typical architecture is:

```text
             POSTGRESQL
                  |
                  v
          METRICS EXPORTER
                  |
                  v
             PROMETHEUS
                  |
                  v
              GRAFANA
                  |
         ┌────────┴────────┐
         |                 |
         v                 v
      DASHBOARD          ALERTS
```

### What does each component do?

**PostgreSQL:** Produces statistics and activity information.

**Exporter:** Collects selected database and server metrics and exposes them in a scrape-friendly format.

**Prometheus:** Collects and stores time-series metrics.

**Grafana:** Visualises metrics in dashboards.

**Alerting system:** Notifies engineers when configured conditions are met.

### Security considerations

Monitoring credentials should have only the privileges required to collect their intended metrics.

Avoid exposing monitoring endpoints publicly without appropriate network and authentication controls.

---

# 🏗️ 26. Build the DHritii PostgreSQL Monitoring Dashboard

Now let's design a practical dashboard.

## Dashboard section 1 — Database Overview

Display:

- Database availability.
- Server version.
- Database size.
- Current connections.
- Maximum connections.
- Transaction rate.
- Uptime.

## Dashboard section 2 — Query Performance

Display:

- Top queries by total execution time.
- Slowest average query patterns.
- Query execution count.
- Query throughput.
- Query latency trends.
- Temporary-file activity where available.

## Dashboard section 3 — Connection Health

Display:

- Active sessions.
- Idle sessions.
- Idle-in-transaction sessions.
- Connections by application.
- Connections by database.
- Connection-pool utilisation.

## Dashboard section 4 — Storage Health

Display:

- Database size.
- Largest tables.
- Largest indexes.
- Filesystem utilisation.
- WAL directory usage.
- Backup storage usage.

## Dashboard section 5 — Maintenance Health

Display:

- Dead-tuple estimates.
- Last vacuum.
- Last analyze.
- Active autovacuum.
- Long-running transactions.
- Transaction ID age monitoring.

## Dashboard section 6 — Replication Health

Display:

- Connected standbys.
- Replication state.
- Sent/write/flush/replay positions.
- Byte lag.
- WAL receiver status.
- Replication-slot retention.

### Visualisation — Dashboard Layout

```text
┌───────────────────────────────────────────────┐
│         DHritii Database Control Room         │
├───────────────────────┬───────────────────────┤
│ Database Availability │ Connection Health     │
├───────────────────────┼───────────────────────┤
│ Query Performance     │ Storage Health        │
├───────────────────────┼───────────────────────┤
│ Vacuum / Maintenance  │ Replication Health    │
├───────────────────────┴───────────────────────┤
│              Active Alerts                    │
├───────────────────────────────────────────────┤
│              Recent Incidents                 │
└───────────────────────────────────────────────┘
```

---

# 🧠 27. Industry Case Study — DHritii Dashboard Becomes Slow

Imagine users report that the DHritii learning dashboard is taking 6 seconds to load.

The engineering team investigates.

### Initial observation

```text
API latency: 6 seconds
Database availability: Healthy
CPU utilisation: Moderate
Disk utilisation: Normal
```

The database process is running.

But that does not prove the database is healthy.

### Step 1 — Inspect active queries

```sql
SELECT
    pid,
    now() - query_start AS duration,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE state = 'active'
ORDER BY query_start;
```

### Step 2 — Inspect blocking sessions

```sql
SELECT
    pid,
    pg_blocking_pids(pid) AS blocking_pids,
    query
FROM pg_stat_activity
WHERE cardinality(
    pg_blocking_pids(pid)
) > 0;
```

### Step 3 — Inspect query statistics

```sql
SELECT
    calls,
    total_exec_time,
    mean_exec_time,
    LEFT(query, 200)
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```

### Step 4 — Inspect the execution plan

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    student_id,
    COUNT(*) AS completed_lessons
FROM lesson_progress
WHERE completed = TRUE
GROUP BY student_id;
```

### Step 5 — Investigate the cause

Suppose the query processes a very large number of rows because the application requests the entire learning history instead of only the current student's required summary.

The query may be logically correct but operationally inefficient.

### Step 6 — Improve the design

Possible approaches:

- Filter by the required student.
- Retrieve only required columns.
- Add a suitable index if the workload justifies it.
- Consider preaggregation for frequently requested summaries.
- Introduce caching where appropriate.
- Avoid unnecessary repeated requests.

### Step 7 — Verify

Run the same workload again.

Compare:

- Execution time.
- Rows scanned.
- Buffer activity.
- Application response time.
- Database resource usage.

### Engineering lesson

Never optimise a query just because it looks complicated.

Measure the workload, identify the bottleneck, make one controlled change and verify the result.

---

# 🧯 28. Troubleshooting Playbook

| Symptom | Possible cause | Investigation |
|---|---|---|
| Connection failures | Connection exhaustion | Inspect `pg_stat_activity` |
| Slow API requests | Slow SQL or pool wait | Correlate traces and query statistics |
| High CPU | Expensive queries or workload growth | Inspect top query patterns |
| High disk usage | Table growth or WAL retention | Inspect relation sizes and replication slots |
| High dead tuples | Update/delete churn or delayed vacuum | Inspect table statistics and transactions |
| Queries waiting | Lock contention | Inspect `pg_locks` and blocking PIDs |
| Replication delay | Network, standby load or WAL replay | Inspect replication views |
| Slow reports | Large scans or aggregation | Inspect `EXPLAIN ANALYZE` |
| Temporary-file growth | Large sorts or hashes spilling to disk | Inspect plans and logging/statistics |
| Frequent checkpoint pressure | WAL generation and checkpoint configuration | Inspect checkpoint and WAL statistics |
| Authentication errors | Credentials or HBA rules | Inspect PostgreSQL logs and `pg_hba.conf` |
| Backup failures | Storage, permissions or archive issues | Inspect backup logs and `pg_stat_archiver` |

### Golden troubleshooting rule

A symptom is not the same as a root cause.

For example, high CPU may be caused by a query, an application retry storm, a reporting workload or another process on the same machine.

Investigate before changing configuration.

---

# 🧪 29. Complete Practical Lab — PostgreSQL Operational Monitoring

Use your disposable `database_engineering_lab` database.

## Lab A — Connection health

```sql
SELECT
    state,
    COUNT(*) AS connections
FROM pg_stat_activity
GROUP BY state;
```

**Goal:** Understand active and idle sessions.

## Lab B — Database statistics

```sql
SELECT
    datname,
    xact_commit,
    xact_rollback,
    blks_hit,
    blks_read
FROM pg_stat_database
WHERE datname = current_database();
```

**Goal:** Observe cumulative database activity.

## Lab C — Table statistics

```sql
SELECT
    relname,
    seq_scan,
    idx_scan,
    n_live_tup,
    n_dead_tup
FROM pg_stat_user_tables
ORDER BY seq_scan DESC;
```

**Goal:** Observe table access patterns.

## Lab D — Index statistics

```sql
SELECT
    relname,
    indexrelname,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch
FROM pg_stat_user_indexes;
```

**Goal:** Understand index usage statistics.

## Lab E — Lock monitoring

```sql
SELECT
    pid,
    locktype,
    mode,
    granted
FROM pg_locks
ORDER BY pid;
```

**Goal:** Inspect lock states.

## Lab F — Long-running transactions

```sql
SELECT
    pid,
    usename,
    state,
    now() - xact_start AS transaction_age
FROM pg_stat_activity
WHERE xact_start IS NOT NULL
ORDER BY transaction_age DESC;
```

**Goal:** Identify old transactions.

## Lab G — Storage analysis

```sql
SELECT
    datname,
    pg_size_pretty(
        pg_database_size(datname)
    ) AS size
FROM pg_database
ORDER BY pg_database_size(datname) DESC;
```

**Goal:** Compare database sizes.

## Lab H — Replication health

On a primary with configured physical standbys:

```sql
SELECT
    application_name,
    state,
    sync_state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn
FROM pg_stat_replication;
```

**Goal:** Inspect replication progress.

## Lab I — Query performance

If `pg_stat_statements` is installed and configured:

```sql
SELECT
    calls,
    total_exec_time,
    mean_exec_time,
    rows,
    LEFT(query, 200)
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```

**Goal:** Identify expensive query patterns.

---

# ⚠️ 30. Common Monitoring Mistakes

| Mistake | Why it is wrong | Better approach |
|---|---|---|
| Assuming `idle` means unhealthy | Connection pools maintain idle sessions | Interpret state in context |
| Treating every sequential scan as bad | Small tables may scan faster | Inspect plans and workload |
| Trusting cache-hit ratio alone | High hit ratio can coexist with poor performance | Use multiple signals |
| Treating cumulative counters as rates | Counters increase over time | Calculate interval differences |
| Assuming `blks_read` means physical disk reads | OS cache may satisfy reads | Correlate with OS metrics |
| Killing sessions without investigation | Can interrupt legitimate operations | Identify blockers and impact |
| Removing unused indexes blindly | Indexes may enforce constraints | Inspect dependencies and workload |
| Ignoring long transactions | Can delay cleanup and retain locks | Monitor transaction age |
| Ignoring replication slots | Can cause WAL retention and disk pressure | Monitor slot activity and retained WAL |
| Alerting on every metric | Creates alert fatigue | Alert on actionable conditions |
| Looking only at PostgreSQL | The bottleneck may be outside the database | Correlate application, database and OS signals |
| Assuming monitoring means observability | Metrics alone may not explain request paths | Combine metrics, logs and traces |

---

# 📝 31. AKTU Examination Preparation

## Important theory questions

**Q1. Define database monitoring.**

Database monitoring is the continuous collection and analysis of database performance, activity and health information.

**Q2. Differentiate monitoring and observability.**

Monitoring tracks predefined metrics and conditions, while observability helps explain internal system behaviour using outputs such as metrics, logs and traces.

**Q3. What is `pg_stat_activity`?**

It is a PostgreSQL statistics view that exposes information about current server sessions and their activity.

**Q4. What is connection exhaustion?**

It occurs when available connection capacity is consumed, preventing additional normal client connections.

**Q5. What is a shared-buffer cache hit?**

It occurs when PostgreSQL finds a required data block in its shared-buffer cache.

**Q6. What is `pg_stat_statements`?**

It is a PostgreSQL extension that tracks aggregated execution statistics for normalised query identities.

**Q7. What is lock contention?**

It occurs when concurrent operations compete for incompatible locks, causing one or more operations to wait.

**Q8. What are dead tuples?**

Dead tuples are obsolete row versions that are no longer needed by active snapshots and can eventually be cleaned up.

**Q9. Why is autovacuum monitoring important?**

It helps ensure that dead-tuple cleanup, visibility maintenance and automatic statistics collection are keeping up with database activity.

**Q10. What is replication lag?**

It describes the difference between the progress of WAL generation on a primary and the corresponding progress of a standby.

**Q11. What is the purpose of `pg_stat_database`?**

It provides cumulative statistics about database activity.

**Q12. Why should monitoring counters be interpreted over time?**

Because many counters are cumulative and do not directly represent current workload rates.

---

# 🧠 32. GATE-Style Conceptual Questions

**Q1.** Which PostgreSQL view shows current session activity?

Answer: `pg_stat_activity`.

**Q2.** Which view provides database-level statistics?

Answer: `pg_stat_database`.

**Q3.** Which view provides user-table statistics?

Answer: `pg_stat_user_tables`.

**Q4.** Which extension aggregates query execution statistics?

Answer: `pg_stat_statements`.

**Q5.** Does an `idle` connection necessarily indicate a problem?

Answer: No.

**Q6.** Does a sequential scan always indicate inefficient query execution?

Answer: No.

**Q7.** Which view exposes PostgreSQL lock information?

Answer: `pg_locks`.

**Q8.** What does `pg_blocking_pids()` return?

Answer: Process IDs of sessions blocking the specified backend.

**Q9.** Does a high shared-buffer hit ratio guarantee good performance?

Answer: No.

**Q10.** What does `n_dead_tup` represent?

Answer: An estimated number of dead tuples in a table.

**Q11.** Can an inactive replication slot contribute to WAL retention?

Answer: Yes.

**Q12.** What are the three commonly discussed observability signals?

Answer: Metrics, logs and traces.

---

# 🧩 33. Knowledge Check

### Question 1

Which PostgreSQL view displays current session activity?

A. `pg_stat_activity`  
B. `pg_database_size`  
C. `pg_indexes`  
D. `pg_tables`

### Question 2

Which extension provides aggregated query statistics?

A. PostGIS  
B. pg_trgm  
C. pg_stat_statements  
D. pgcrypto

### Question 3

What does `pg_locks` help inspect?

A. Passwords  
B. Locks  
C. Database size  
D. Table definitions

### Question 4

Which condition can contribute to connection exhaustion?

A. Too many concurrent connections  
B. Too few database columns  
C. A missing SQL alias  
D. A small table

### Question 5

Which of these is not one of the three common observability signals?

A. Metrics  
B. Logs  
C. Traces  
D. Normalisation

### Question 6

Does a high buffer hit ratio guarantee low query latency?

A. Yes  
B. No

### Question 7

What does autovacuum help maintain?

A. Dead-tuple cleanup and planner statistics  
B. Frontend styling  
C. Application passwords  
D. HTTP routing

### Question 8

Which PostgreSQL function helps identify blocking process IDs?

A. `pg_blocking_pids()`  
B. `pg_size_pretty()`  
C. `pg_reload_conf()`  
D. `pg_database_size()`

### Question 9

What can an inactive replication slot cause?

A. WAL retention  
B. Automatic table deletion  
C. Password rotation  
D. Query normalisation

### Question 10

What is a trace especially useful for understanding?

A. The path and timing of a request across services  
B. Table constraints  
C. SQL syntax  
D. Database encoding

**Answer key:** 1-A, 2-C, 3-B, 4-A, 5-D, 6-B, 7-A, 8-A, 9-A, 10-A.

---

# 🏆 34. Independent Engineering Challenges

## Beginner Challenges

1. Explain monitoring and observability.
2. Identify the three observability signals.
3. Inspect PostgreSQL sessions.
4. Count connections by state.
5. Find active queries.
6. Inspect database statistics.
7. Calculate shared-buffer hit percentage.
8. Inspect table statistics.
9. Inspect index statistics.
10. Calculate database size.

## Intermediate Challenges

11. Configure `pg_stat_statements`.
12. Find expensive query patterns.
13. Detect long-running transactions.
14. Find blocked sessions.
15. Identify blocking PIDs.
16. Inspect dead-tuple estimates.
17. Monitor vacuum progress.
18. Inspect WAL statistics.
19. Monitor replication positions.
20. Identify potential WAL retention risks.

## Advanced Challenges

21. Build a PostgreSQL metrics exporter.
22. Create a Grafana monitoring dashboard.
23. Configure meaningful connection alerts.
24. Build slow-query monitoring.
25. Design a replication-health dashboard.
26. Create a database-storage growth report.
27. Correlate application traces with database activity.
28. Design a monitoring retention strategy.
29. Create an operational incident runbook.
30. Investigate a simulated database performance incident.

## Professional Challenge — DHritii Database Control Room

Build an operational monitoring system for DHritii.

### Required features

- Database availability monitoring.
- Connection monitoring.
- Query-performance monitoring.
- Lock and blocking detection.
- Transaction-age monitoring.
- Table and index statistics.
- Autovacuum monitoring.
- WAL and checkpoint monitoring.
- Replication monitoring.
- Database and filesystem storage monitoring.
- Alerting.
- Dashboard.
- Incident documentation.

### Required evidence

- Monitoring SQL scripts.
- Metrics collection configuration.
- Dashboard screenshots or exported configuration.
- Alert definitions.
- Sample slow-query investigation.
- Sample blocking-session investigation.
- Replication-health report.
- Storage-growth report.
- Operational runbook.
- Performance investigation report.

---

# 📋 35. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Monitoring | Explain database monitoring |
| Observability | Explain metrics, logs and traces |
| Session monitoring | Inspect `pg_stat_activity` |
| Connection monitoring | Detect connection pressure |
| Query monitoring | Identify expensive query patterns |
| Database statistics | Interpret `pg_stat_database` |
| Buffer monitoring | Calculate hit percentage correctly |
| Table monitoring | Interpret table statistics |
| Index monitoring | Investigate index usage |
| Lock monitoring | Identify blocking sessions |
| Transaction monitoring | Detect long-running transactions |
| Vacuum monitoring | Inspect dead-tuple estimates and progress |
| WAL monitoring | Inspect WAL and archiver statistics |
| Replication monitoring | Inspect primary and standby progress |
| Storage monitoring | Identify large relations |
| Alert engineering | Design actionable alerts |
| Operational diagnosis | Investigate a real bottleneck |

### L2 completion standard

You should be able to inspect a PostgreSQL system, collect meaningful operational evidence, identify suspicious behaviour and perform a structured initial diagnosis without randomly changing configuration.

---

# 🔗 36. Knowledge Bridge — Module 33

Congratulations! 🎉

You can now observe PostgreSQL's internal behaviour through statistics, activity views, logs and monitoring tools. 📊

But there is an important engineering challenge remaining.

Imagine DHritii grows from 10,000 learners to 1 million learners.

Its database starts growing rapidly.

Queries become more complex.

New application features require new columns and tables.

Developers deploy changes several times a week.

How do we safely evolve the database without breaking the application? 🤔

We need a reliable schema migration strategy.

## 🚀 Next Module 33 — Database Schema Migrations and Evolution Engineering

We will explore:

- Why database schemas evolve.
- What database migrations are.
- Migration versioning.
- Migration history tables.
- Alembic architecture.
- SQL migration scripts.
- Forward and rollback migrations.
- Expand-and-contract deployment.
- Zero-downtime migration principles.
- Data backfills.
- Large-table migration risks.
- Locking during DDL.
- Migration testing.
- Multi-environment migration workflows.
- Migration failure recovery.
- CI/CD integration.
- DHritii database migration architecture.

---

# ❤️ Final Engineering Reminder

A database that is running is not necessarily a healthy database. 🧠

Remember these principles:

1. **Monitoring tells us what is happening.** 👀
2. **Observability helps us understand why.** 🔬
3. **Metrics measure system behaviour.** 📈
4. **Logs record events.** 📜
5. **Traces reveal request journeys.** 🧭
6. **`pg_stat_activity` exposes current sessions.** 🐘
7. **`pg_stat_statements` helps identify expensive query patterns.** ⚡
8. **`pg_locks` helps investigate lock contention.** 🔒
9. **Autovacuum statistics help reveal maintenance problems.** 🧹
10. **Replication monitoring helps detect standby delays.** 🔁
11. **Storage monitoring helps prevent disk exhaustion.** 💾
12. **Alerts should be actionable, not noisy.** 🚨

And remember one thing, engineer:

**If your only monitoring strategy is waiting for a user to say "Bhai, website slow hai", you don't have monitoring — you have a complaint collection system.** 😂❤️
