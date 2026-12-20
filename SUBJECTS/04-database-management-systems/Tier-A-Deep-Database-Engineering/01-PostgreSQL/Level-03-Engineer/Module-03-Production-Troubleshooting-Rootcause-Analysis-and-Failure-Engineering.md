# 🚨 PostgreSQL L3 — Module 03
# Production Troubleshooting, Root-Cause Analysis and Failure Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L3 — Engineer  
**Module:** 03 of 03  
**Prerequisites:**
- L3 Module 01 — PostgreSQL Internals, MVCC, Storage, WAL and Vacuum Diagnostics.
- L3 Module 02 — Advanced Query Performance, Index Engineering, Concurrency and Lock Investigation.

---

# 🚀 1. Welcome to Production Engineering

Imagine this situation. 😨

You are working on DHritii Companion OS, and thousands of students are using its learning platform.

Suddenly, the following messages appear:

```text
[09:00] Dashboard loading slowly.
[09:02] Login requests are timing out.
[09:03] Database connection pool exhausted.
[09:05] PostgreSQL CPU usage is 95%.
[09:07] Replication lag is increasing.
[09:09] Database disk usage is 98%.
[09:10] API requests are failing.
```

Your application is becoming unavailable.

The development team is worried.

Someone suggests restarting PostgreSQL.

Another person suggests increasing `max_connections`.

Someone else suggests deleting old database files.

And one developer says:

"Let's just add another index." 😭

**STOP.** 🛑

None of these actions should be performed without understanding the incident.

A production engineer must first establish:

1. What exactly is failing?
2. When did the failure begin?
3. Which users and services are affected?
4. What changed immediately before the incident?
5. Is PostgreSQL the cause or merely the victim?
6. What evidence supports the suspected cause?
7. What is the safest recovery action?
8. How can the incident be prevented from recurring?

That is what this module teaches.

---

# 🧠 2. What Is Production Troubleshooting?

Production troubleshooting is the systematic process of identifying, investigating, resolving and preventing problems in a live system.

It combines:

- Database internals.
- Operating-system diagnostics.
- Query performance analysis.
- Concurrency investigation.
- Storage management.
- Network troubleshooting.
- Backup and recovery.
- Application architecture.
- Operational decision-making.

## 2.1 The production troubleshooting mindset

Imagine a hospital.

A patient develops a fever.

A doctor does not immediately perform surgery.

First, the doctor examines symptoms, collects measurements, investigates possible causes and chooses an appropriate treatment.

Production engineering follows the same principle.

```text
          PRODUCTION INCIDENT
                  |
                  v
             OBSERVATION
                  |
                  v
             DATA COLLECTION
                  |
                  v
          HYPOTHESIS FORMATION
                  |
                  v
            ROOT-CAUSE TEST
                  |
                  v
           SAFE MITIGATION
                  |
                  v
            SERVICE RECOVERY
                  |
                  v
          ROOT-CAUSE ANALYSIS
                  |
                  v
           PREVENTION MEASURES
```

### Golden rule

**Never confuse a symptom with a root cause.** ⚠️

For example:

| Symptom | Possible underlying causes |
|---|---|
| Slow queries | Bad plan, I/O pressure, locks, CPU saturation |
| Connection failures | Connection exhaustion, network failure, server unavailable |
| High disk usage | WAL retention, table growth, logs, temporary files |
| Replication lag | Network delay, slow replay, primary workload, standby pressure |
| Application timeout | Database delay, connection pool exhaustion, application bottleneck |
| Failed migration | Lock timeout, incompatible schema, insufficient permissions, invalid SQL |

One symptom can have multiple causes.

One root cause can also create multiple symptoms.

---

# 🗺️ 3. The Production Incident Investigation Framework

We will use a consistent framework throughout this module.

## The SCOPE Framework

```text
S — STABILISE
    Protect users and prevent further damage.

C — COLLECT
    Gather logs, metrics, query plans and system evidence.

O — OBSERVE
    Identify correlations, dependencies and unusual behaviour.

P — PROVE
    Test hypotheses and establish the root cause.

E — ELIMINATE
    Recover service, remove the underlying problem and prevent recurrence.
```

This is our learning framework, not an official PostgreSQL standard.

## 3.1 Example

Suppose PostgreSQL connections are exhausted.

### S — Stabilise

- Stop unnecessary traffic amplification.
- Prevent uncontrolled retry loops.
- Protect existing critical operations.
- Avoid restarting the database without understanding the consequences.

### C — Collect

- Connection count.
- Session states.
- Connection pool metrics.
- PostgreSQL logs.
- Application error rates.

### O — Observe

Determine whether connections are:

- Active.
- Idle.
- Idle in transaction.
- Waiting for locks.
- Running long queries.

### P — Prove

Identify whether the problem is:

- Application connection leak.
- Excessive connection pool size.
- Long-running transactions.
- Traffic spike.
- Connection storm.

### E — Eliminate

Apply an appropriate mitigation, verify recovery and introduce preventive controls.

---

# 🔍 PART A — INCIDENT DETECTION AND INITIAL DIAGNOSTICS

# 4. Understand the Production Database Environment

Before troubleshooting a production system, understand its architecture.

Consider this simplified DHritii deployment:

```text
                 USERS
                   |
                   v
             WEB / ANDROID
                   |
                   v
              API GATEWAY
                   |
                   v
             FASTAPI BACKEND
                   |
                   v
           CONNECTION POOL
                   |
                   v
           POSTGRESQL PRIMARY
                   |
          ┌────────┴────────┐
          |                 |
          v                 v
     WAL STREAMING      BACKUP SYSTEM
          |
          v
    POSTGRESQL STANDBY
```

A failure anywhere in this architecture can affect database availability.

For example:

- API workers may be blocked.
- Connection pools may be exhausted.
- PostgreSQL may be healthy but unreachable.
- The primary may be overloaded.
- The standby may be behind.
- Storage may be full.
- Backup archiving may be failing.

**Do not assume every application failure is a PostgreSQL failure.** 🧠

---

# 5. Build an Initial Incident Snapshot

When an incident begins, collect a basic snapshot.

## 5.1 Check whether PostgreSQL is accepting connections

```bash
pg_isready -h localhost -p 5432
```

Possible responses include:

```text
localhost:5432 - accepting connections
```

Or:

```text
localhost:5432 - no response
```

### Important distinction

`pg_isready` checks whether the server is accepting connection attempts.

It does not prove:

- Authentication succeeds.
- The application role has permissions.
- Queries execute successfully.
- The application connection pool works.

## 5.2 Test an actual database connection

```bash
psql -h localhost -p 5432 -U app_user -d companion_db
```

Then:

```sql
SELECT
    current_database(),
    current_user,
    version(),
    now();
```

This confirms more than readiness alone.

## 5.3 Check server uptime and database activity

```sql
SELECT
    now() AS observed_at,
    pg_postmaster_start_time() AS server_started_at,
    now() - pg_postmaster_start_time() AS server_uptime;
```

Inspect active sessions:

```sql
SELECT
    state,
    COUNT(*)
FROM pg_stat_activity
GROUP BY state
ORDER BY COUNT(*) DESC;
```

## 5.4 Create an incident evidence record

| Evidence | Value |
|---|---|
| Incident start time | Record |
| Database version | Record |
| Database host | Record |
| Affected application | Record |
| Error messages | Record |
| Active sessions | Record |
| CPU usage | Record |
| Memory usage | Record |
| Disk usage | Record |
| Recent deployments | Record |
| Recent migrations | Record |
| Replication state | Record |

This record will become the foundation of your investigation.

---

# 6. PostgreSQL Logs — Your Database's Black Box

Logs help you understand what happened before and during an incident.

PostgreSQL can log:

- Connection events.
- Authentication failures.
- Server errors.
- Checkpoints.
- Deadlocks.
- Long-running statements.
- Autovacuum activity.
- Recovery messages.
- Replication-related events.

## 6.1 Discover logging configuration

```sql
SHOW log_destination;
SHOW logging_collector;
SHOW log_directory;
SHOW log_filename;
SHOW log_min_duration_statement;
SHOW log_lock_waits;
SHOW deadlock_timeout;
```

These settings reveal how PostgreSQL logging is configured.

Actual log destinations and locations depend on configuration and operating system.

## 6.2 Enable useful diagnostic logging

For example:

```sql
ALTER SYSTEM SET log_lock_waits = 'on';
```

And:

```sql
ALTER SYSTEM SET log_min_duration_statement = '1000ms';
```

Then reload configuration where supported:

```sql
SELECT pg_reload_conf();
```

The first setting logs qualifying lock waits.

The second logs statements whose duration reaches the configured threshold.

### Production warning

Do not enable extremely verbose logging without considering:

- Disk capacity.
- Log volume.
- Sensitive information.
- Performance overhead.
- Log retention.
- Access control.

A logging configuration can itself create an operational problem.

## 6.3 Investigate Linux logs

On a system using systemd:

```bash
sudo journalctl -u postgresql
```

Follow new log entries:

```bash
sudo journalctl -u postgresql -f
```

Service names vary across distributions and installations.

For Arch Linux, verify the actual unit name before using the command.

## 6.4 Important log messages

Examples of messages worth investigating:

```text
FATAL: password authentication failed
```

```text
ERROR: deadlock detected
```

```text
WARNING: database system is not yet accepting connections
```

```text
LOG: checkpoint starting
```

```text
PANIC: could not write to file
```

The last example indicates a potentially serious failure requiring immediate investigation.

Never assume all messages with the same severity have identical operational consequences.

---

# 🚨 PART B — DATABASE AVAILABILITY AND CONNECTION INCIDENTS

# 7. Incident 01 — PostgreSQL Is Not Accepting Connections

Imagine the application suddenly reports:

```text
connection refused
```

What does this mean?

It means the client could not establish a TCP connection to the target endpoint.

It does not necessarily mean the database files are corrupted.

## 7.1 Possible causes

- PostgreSQL service stopped.
- Incorrect host or port.
- Server listening on another interface.
- Firewall rules.
- Network routing failure.
- PostgreSQL startup failure.
- Port conflict.
- Incorrect container networking.

## 7.2 Investigation on Linux

Check service status:

```bash
sudo systemctl status postgresql
```

Check listening ports:

```bash
ss -ltnp | grep 5432
```

Check PostgreSQL readiness:

```bash
pg_isready -h 127.0.0.1 -p 5432
```

Inspect logs:

```bash
sudo journalctl -u postgresql -n 100
```

## 7.3 Investigation on Windows

Check PostgreSQL services:

```powershell
Get-Service *postgres*
```

Inspect listening ports:

```powershell
Get-NetTCPConnection -LocalPort 5432 -State Listen
```

Check PostgreSQL processes:

```powershell
Get-Process postgres
```

The actual service name and executable location depend on the installed version.

## 7.4 Inspect PostgreSQL network configuration

```sql
SHOW listen_addresses;
SHOW port;
SHOW config_file;
SHOW hba_file;
```

Remember:

- `listen_addresses` controls listening interfaces.
- `port` controls the server TCP port.
- `pg_hba.conf` controls client authentication rules.

Changing `listen_addresses` generally requires a restart.

Changing `pg_hba.conf` generally requires a reload.

## 7.5 Recovery decision

Do not immediately restart the server.

First establish:

1. Whether the service is actually stopped.
2. Whether startup failed.
3. Whether storage is available.
4. Whether another process owns the port.
5. Whether configuration changed.
6. Whether the server is performing recovery.

Restarting a healthy server that is performing an important recovery operation may make the situation worse.

---

# 8. Incident 02 — Too Many Connections

A common production error is:

```text
FATAL: remaining connection slots are reserved
```

This means available connection capacity has been exhausted or ordinary application connection slots have been consumed.

## 8.1 Understand connection limits

Inspect:

```sql
SHOW max_connections;
```

Check current sessions:

```sql
SELECT
    COUNT(*) AS total_connections
FROM pg_stat_activity;
```

Break them down:

```sql
SELECT
    usename,
    application_name,
    client_addr,
    state,
    COUNT(*) AS sessions
FROM pg_stat_activity
GROUP BY
    usename,
    application_name,
    client_addr,
    state
ORDER BY sessions DESC;
```

## 8.2 Understand connection states

| State | Meaning |
|---|---|
| active | Executing a query |
| idle | Waiting for another client command |
| idle in transaction | Transaction remains open without currently executing a query |
| idle in transaction (aborted) | Transaction has encountered an error and remains unrolled back |
| disabled | Statistics collection is disabled for that backend |

A large number of idle sessions is not automatically a failure.

The important questions are:

- Are they expected?
- Are they consuming connection capacity?
- Are they holding transactions open?
- Is the application pool configured correctly?

## 8.3 Find long-running sessions

```sql
SELECT
    pid,
    usename,
    application_name,
    state,
    now() - query_start AS query_duration,
    now() - xact_start AS transaction_duration,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE datname = current_database()
ORDER BY query_start NULLS LAST;
```

### Important

`query_start` and `xact_start` represent different things.

- `query_start` indicates when the current query began, or the last query began for a non-active session.
- `xact_start` indicates when the current transaction began.

A session may have an old transaction start time even if its current query is not running.

## 8.4 Why is increasing max_connections not always the solution?

Each connection has resource and process overhead.

A very large connection count can increase:

- Memory consumption.
- Context switching.
- Lock contention.
- CPU scheduling overhead.
- Query concurrency pressure.

Instead, investigate connection pooling.

## 8.5 Connection pooling

A connection pool reuses a controlled number of database connections across many application requests.

```text
         10,000 APPLICATION REQUESTS
                    |
                    v
              CONNECTION POOL
                    |
              ┌─────┴─────┐
              |           |
              v           v
          CONNECTION 1  CONNECTION 2
              |           |
              └─────┬─────┘
                    |
                    v
                POSTGRESQL
```

Tools such as PgBouncer can provide connection pooling.

However, pooling mode matters.

Transaction pooling does not preserve all session-level assumptions.

For example, applications must be careful with:

- Session variables.
- Temporary tables.
- Session-level advisory locks.
- Prepared statements.
- Session-specific state.

## 8.6 Pool sizing

Suppose an application has:

- 4 API instances.
- 8 workers per instance.
- A maximum pool size of 10 per worker.

Potential application connections:

```text
4 × 8 × 10 = 320 connections
```

This is only the application's theoretical configured pool maximum.

Other services, migrations, monitoring and administrative sessions may require additional connections.

Pool configuration must be designed around the total database connection budget.

---

# 9. Incident 03 — Idle in Transaction Sessions

Consider this application workflow:

```text
BEGIN;

SELECT account balance;

Wait for user confirmation.

UPDATE account balance;

COMMIT;
```

The database transaction remains open while the user thinks.

That is dangerous.

Why?

An open transaction may:

- Hold locks.
- Retain an old MVCC snapshot.
- Delay vacuum cleanup.
- Increase connection occupancy.
- Create contention.

## 9.1 Find idle-in-transaction sessions

```sql
SELECT
    pid,
    usename,
    application_name,
    xact_start,
    now() - xact_start AS transaction_age,
    state,
    query
FROM pg_stat_activity
WHERE state LIKE 'idle in transaction%'
ORDER BY xact_start;
```

## 9.2 Engineering solution

Avoid holding database transactions open while waiting for external events.

A better workflow is:

1. Read required information.
2. End the transaction.
3. Wait for user interaction.
4. Start a new transaction.
5. Revalidate the relevant state.
6. Perform the update.
7. Commit.

For workflows requiring stronger coordination, use a carefully designed reservation or state-transition model.

## 9.3 Preventive configuration

PostgreSQL provides:

```sql
SHOW idle_in_transaction_session_timeout;
```

A controlled timeout may be configured:

```sql
ALTER ROLE app_user
SET idle_in_transaction_session_timeout = '60s';
```

The value is illustrative.

Choose timeouts based on application behaviour and operational requirements.

A timeout can terminate legitimate long-running workflows if configured carelessly.

---

# 💾 PART C — STORAGE, WAL AND DISK INCIDENTS

# 10. Incident 04 — PostgreSQL Disk Is Almost Full

Imagine the database server has a 100 GB storage volume.

Current usage:

```text
Total storage: 100 GB
Used storage:   98 GB
Free storage:    2 GB
```

The system is close to capacity.

Potential consequences include:

- Failed writes.
- Failed checkpoints.
- WAL growth problems.
- Failed temporary operations.
- Failed backups.
- Server instability.

**A full database disk is a serious availability risk.** 🚨

## 10.1 Check filesystem usage

Linux:

```bash
df -h
```

Check directory sizes:

```bash
sudo du -sh /var/lib/postgres
```

The actual PostgreSQL data directory varies by installation.

Discover it using:

```sql
SHOW data_directory;
```

## 10.2 Check database sizes

```sql
SELECT
    datname,
    pg_size_pretty(pg_database_size(datname)) AS database_size
FROM pg_database
ORDER BY pg_database_size(datname) DESC;
```

Check individual relations:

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

## 10.3 Understand what consumes disk space

```text
             POSTGRESQL STORAGE
                     |
       ┌─────────────┼─────────────┐
       |             |             |
       v             v             v
    TABLES         INDEXES         WAL
       |             |             |
       └─────────────┼─────────────┘
                     |
          ┌──────────┼──────────┐
          |          |          |
          v          v          v
       TEMP FILES  LOGS     BACKUPS
```

This is a conceptual breakdown.

Actual files may be stored on different filesystems or external storage systems.

## 10.4 Investigate WAL usage

Inspect:

```sql
SELECT
    pg_size_pretty(
        pg_wal_lsn_diff(
            pg_current_wal_lsn(),
            '0/0'
        )
    );
```

This is not a measurement of current WAL directory size.

Use filesystem inspection for actual directory usage.

Check replication slots:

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

Some columns vary by PostgreSQL version.

An inactive replication slot can retain WAL and contribute to disk growth.

## 10.5 Investigate archiving

```sql
SELECT *
FROM pg_stat_archiver;
```

Look for:

- Failed archive attempts.
- Increasing failure count.
- Oldest failed archive time.
- Archive success activity.

A failing archive command can cause WAL accumulation.

## 10.6 Critical safety rule

**Never manually delete files from `pg_wal` to free disk space.** 🛑

Those files may be required for crash recovery, replication or point-in-time recovery.

Manual deletion can make the database unrecoverable.

## 10.7 Safe recovery approach

1. Confirm which filesystem is full.
2. Identify the largest storage consumers.
3. Check WAL retention causes.
4. Check replication slots.
5. Check archiving failures.
6. Check temporary files and logs.
7. Expand storage if necessary.
8. Correct the retention or archival problem.
9. Verify database health.

If emergency cleanup is necessary, target only files whose ownership and retention rules are fully understood.

---

# 11. Incident 05 — WAL Growth

WAL is essential for PostgreSQL durability and recovery.

But excessive WAL retention can consume substantial disk space.

## 11.1 Possible causes

- Inactive replication slots.
- Failed WAL archiving.
- Slow or disconnected standby.
- High write activity.
- Long-running replication consumers.
- Misconfigured retention.
- Backup or replication workflows not progressing.

## 11.2 Inspect WAL statistics

On supported versions:

```sql
SELECT *
FROM pg_stat_wal;
```

Check:

```sql
SHOW wal_level;
SHOW max_wal_size;
SHOW min_wal_size;
SHOW max_slot_wal_keep_size;
```

Some settings and monitoring columns vary by PostgreSQL version.

## 11.3 Understand max_wal_size

`max_wal_size` is a soft checkpoint-related target.

It is not a strict maximum on WAL directory size.

Replication slots and archiving requirements can cause WAL to exceed the configured target.

## 11.4 Investigate replication slot retention

```sql
SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn,
    pg_size_pretty(
        pg_wal_lsn_diff(
            pg_current_wal_lsn(),
            restart_lsn
        )
    ) AS retained_wal_estimate
FROM pg_replication_slots
WHERE restart_lsn IS NOT NULL;
```

The result estimates WAL distance from the current position to the slot's restart point.

It is not an exact measurement of filesystem consumption.

## 11.5 Recovery decisions

Do not drop a replication slot merely because it is inactive.

First establish:

- Whether a standby depends on it.
- Whether a logical consumer depends on it.
- Whether the consumer can be rebuilt.
- Whether required data has been received.
- Whether the retention risk is greater than the recovery risk.

Dropping the wrong slot can break replication or logical data delivery.

---

# 12. Incident 06 — Checkpoint Pressure

A checkpoint writes dirty buffers to data files and establishes a recovery point.

Checkpoints are necessary.

But excessive checkpoint activity can increase storage pressure and write I/O.

## 12.1 Investigate checkpoint configuration

```sql
SHOW checkpoint_timeout;
SHOW checkpoint_completion_target;
SHOW max_wal_size;
SHOW checkpoint_warning;
```

Inspect available checkpoint statistics.

PostgreSQL 17 and later provide a separate `pg_stat_checkpointer` view.

Earlier versions expose relevant information through different statistics views.

Do not copy a monitoring query across versions without verifying its columns.

## 12.2 Possible symptoms

- Frequent checkpoints.
- High storage write activity.
- Increased latency during heavy writes.
- WAL generation pressure.
- Checkpoint-related log messages.

## 12.3 Engineering response

Investigate:

- WAL generation rate.
- Checkpoint frequency.
- Storage latency.
- Dirty-buffer volume.
- Write workload.
- Configuration.
- Replication and archiving retention.

Do not simply increase checkpoint settings without considering crash-recovery time and storage behaviour.

---

# 🧹 PART D — VACUUM AND TABLE HEALTH INCIDENTS

# 13. Incident 07 — Autovacuum Is Falling Behind

Remember Module 01.

PostgreSQL uses MVCC.

UPDATE and DELETE operations can leave dead tuple versions that eventually need cleanup.

VACUUM helps manage this.

If autovacuum falls behind, table and index maintenance can become problematic.

## 13.1 Symptoms

- Increasing dead tuple estimates.
- Growing table sizes.
- Increased query I/O.
- Long-running transactions.
- Transaction ID age warnings.
- Poor performance.

## 13.2 Inspect table statistics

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

Remember that `n_dead_tup` is an estimate.

It is not an exact count of all removable dead tuples.

## 13.3 Check active vacuum operations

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

Progress-view columns may vary across PostgreSQL versions.

## 13.4 Investigate long-running transactions

```sql
SELECT
    pid,
    usename,
    state,
    xact_start,
    now() - xact_start AS transaction_age,
    query
FROM pg_stat_activity
WHERE xact_start IS NOT NULL
ORDER BY xact_start;
```

An old transaction can retain an old snapshot.

This can prevent vacuum from removing tuple versions that might still be visible to that transaction.

## 13.5 Safe response

- Identify long-running transactions.
- Investigate autovacuum logs.
- Check table-specific thresholds.
- Check storage and I/O pressure.
- Run ANALYZE where statistics are stale.
- Use manual VACUUM when justified.
- Avoid VACUUM FULL as an automatic response.

### Important distinction

`VACUUM` makes reusable space available inside the relation.

It does not generally shrink the physical file.

`VACUUM FULL` rewrites the table and requires a strong lock.

It can create significant operational disruption.

---

# 14. Incident 08 — Transaction ID Wraparound Risk

PostgreSQL uses transaction IDs to track tuple visibility.

Transaction ID wraparound must be managed safely.

PostgreSQL uses freezing to prevent old transaction IDs from becoming ambiguous.

## 14.1 Inspect database transaction age

```sql
SELECT
    datname,
    age(datfrozenxid) AS transaction_id_age
FROM pg_database
ORDER BY age(datfrozenxid) DESC;
```

This is an important diagnostic metric.

A rising age can indicate that freezing and vacuum maintenance need attention.

## 14.2 Why is wraparound dangerous?

Transaction IDs have finite width.

If old tuples are not frozen before IDs wrap around, visibility interpretation could become unsafe.

PostgreSQL uses aggressive autovacuum safeguards to prevent this.

In extreme cases, PostgreSQL can restrict database writes to protect data integrity.

## 14.3 Engineering response

Investigate:

- `age(datfrozenxid)`.
- Database vacuum activity.
- Long-running transactions.
- Autovacuum settings.
- Table-level vacuum configuration.
- Disk capacity.
- Recent vacuum failures.

Never disable anti-wraparound protection as a shortcut.

Never delete internal transaction metadata to recover from wraparound warnings.

---

# 🌐 PART E — REPLICATION AND RECOVERY INCIDENTS

# 15. Incident 09 — Replication Lag Is Increasing

Imagine DHritii has a primary and a standby.

The primary is processing writes successfully.

But the standby is increasingly behind.

```text
PRIMARY
   |
   | WAL generated rapidly
   v
NETWORK / REPLICATION
   |
   | Delay
   v
STANDBY
   |
   | WAL replay falls behind
   v
STALE READS
```

## 15.1 Understand replication stages

PostgreSQL tracks different WAL positions.

Important stages include:

- Sent.
- Written.
- Flushed.
- Replayed.

These represent different progress points.

## 15.2 Inspect the primary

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

## 15.3 Inspect the standby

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

Available columns can vary by version.

## 15.4 Estimate replay distance

On the primary, for a selected standby:

```sql
SELECT
    application_name,
    pg_wal_lsn_diff(
        sent_lsn,
        replay_lsn
    ) AS replay_distance_bytes
FROM pg_stat_replication;
```

This gives a byte distance.

It does not directly give lag in seconds.

## 15.5 Possible causes

- Network congestion.
- Standby storage bottleneck.
- Heavy primary write workload.
- Slow standby replay.
- Long-running queries on standby causing replay conflicts.
- Resource saturation.
- Replication configuration issues.

## 15.6 Investigate standby replay

On the standby:

```sql
SELECT
    pg_is_in_recovery(),
    pg_last_wal_receive_lsn(),
    pg_last_wal_replay_lsn(),
    pg_last_xact_replay_timestamp();
```

A stale replay timestamp does not necessarily prove replication is broken.

If the primary has been idle, no recent transaction replay timestamp is expected.

## 15.7 Recovery strategy

1. Identify which replication stage is delayed.
2. Check network throughput and errors.
3. Inspect standby CPU and I/O.
4. Check standby query conflicts.
5. Check WAL retention and replication slots.
6. Verify replication configuration.
7. Determine whether standby reads can be temporarily redirected.
8. Restore normal replication and verify consistency.

Never promote a standby merely because replication lag exists.

Promotion is a failover decision, not a generic lag-recovery technique.

---

# 16. Incident 10 — Standby Is Disconnected

Possible error:

```text
could not receive data from WAL stream
```

Investigate:

- Network connectivity.
- Replication role.
- Authentication rules.
- `primary_conninfo`.
- Replication slot.
- WAL availability.
- Server logs.
- Timeline compatibility.

On the standby, inspect:

```sql
SHOW primary_conninfo;
```

Also inspect:

```sql
SELECT *
FROM pg_stat_wal_receiver;
```

On the primary:

```sql
SELECT *
FROM pg_stat_replication;
```

## 16.1 Rebuild or rewind?

Sometimes a standby can reconnect and catch up.

Other times it has diverged or lacks required WAL.

Possible recovery approaches include:

- Restoring the required WAL.
- Rebuilding the standby using a fresh base backup.
- Using `pg_rewind` when its prerequisites are satisfied.

Do not run `pg_rewind` blindly.

It has prerequisites involving common history, data checksums or `wal_log_hints`, and required WAL availability.

If these conditions are not met, a fresh base backup may be necessary.

---

# 🔐 PART F — SECURITY AND ACCESS INCIDENTS

# 17. Incident 11 — Authentication Suddenly Fails

Example:

```text
FATAL: password authentication failed for user "app_user"
```

Possible causes:

- Wrong password.
- Password rotation mismatch.
- Application secret not updated.
- Wrong username.
- Incorrect authentication configuration.
- Connection routed to the wrong server.
- Account expiration or role restrictions.

## 17.1 Investigate role state

```sql
SELECT
    rolname,
    rolcanlogin,
    rolvaliduntil,
    rolconnlimit
FROM pg_roles
WHERE rolname = 'app_user';
```

Avoid retrieving password hashes as part of ordinary troubleshooting.

## 17.2 Inspect authentication configuration

```sql
SHOW hba_file;
```

Then inspect the relevant `pg_hba.conf` rules.

Remember:

**The first matching authentication rule is applied.**

PostgreSQL does not simply continue to the next rule because authentication failed.

## 17.3 Password rotation incident

Imagine the database password changes, but the API still uses the old secret.

The database may be healthy.

The application is failing because its credentials are stale.

A safe rotation workflow should:

1. Coordinate database and application secret updates.
2. Verify the new credential.
3. Roll out application configuration.
4. Confirm new connections succeed.
5. Monitor old connection usage.
6. Revoke or retire old credentials when safe.

---

# 18. Incident 12 — Suspected SQL Injection

Imagine application logs show unusual query patterns.

The database receives unexpected SQL operations.

This may indicate:

- SQL injection.
- Compromised application credentials.
- Excessive database privileges.
- Malicious internal access.
- Application bugs.

## 18.1 Immediate priorities

1. Preserve logs and evidence.
2. Identify affected application identities.
3. Assess whether data was read or modified.
4. Restrict compromised credentials.
5. Contain the affected service.
6. Verify backup integrity.
7. Coordinate incident response.

## 18.2 Investigate database roles

```sql
SELECT
    rolname,
    rolsuper,
    rolcreatedb,
    rolcreaterole,
    rolreplication,
    rolcanlogin
FROM pg_roles
ORDER BY rolname;
```

## 18.3 Least privilege

A normal application account should not require SUPERUSER.

Separate responsibilities:

```text
DATABASE ADMIN
      |
      v
MIGRATION ROLE
      |
      v
APPLICATION ROLE
      |
      v
READ-ONLY REPORTING ROLE
```

Each role should have only the permissions needed for its task.

## 18.4 Important prevention

Use parameterised queries.

Never construct SQL values through unsafe string concatenation.

For example, with Psycopg:

```python
cursor.execute(
    "SELECT * FROM students WHERE student_id = %s",
    (student_id,)
)
```

Parameters protect values.

Dynamic identifiers require safe identifier-composition APIs rather than treating them as ordinary values.

---

# 🧪 PART G — CONTROLLED FAILURE INVESTIGATION

# 19. Why Do Engineers Reproduce Failures?

Imagine a user reports:

"Sometimes the application freezes when two people update the same record."

You cannot reliably fix a problem that you cannot understand.

Failure reproduction helps you:

- Understand the conditions.
- Observe the behaviour.
- Identify the root cause.
- Test a proposed fix.
- Prevent regression.

However, failure experiments must be performed safely.

## 19.1 Production versus disposable environments

```text
PRODUCTION
    |
    ├── Real users
    ├── Valuable data
    ├── Availability requirements
    └── Controlled changes only

STAGING
    |
    ├── Production-like configuration
    ├── Representative workloads
    └── Controlled testing

DISPOSABLE LAB
    |
    ├── Synthetic data
    ├── Reproducible failures
    ├── Destructive experiments allowed
    └── Easy rebuild
```

Do not reproduce destructive failures on a live database.

## 19.2 Useful failure scenarios

In a disposable environment, reproduce:

- Deadlocks.
- Lock waits.
- Connection exhaustion.
- Invalid migrations.
- Failed transactions.
- Replication interruptions.
- Insufficient storage conditions using controlled test files.
- Slow queries.
- Temporary-file-heavy operations.

Do not intentionally corrupt database files or delete WAL files.

## 19.3 Failure reproduction report

For each experiment, record:

```text
Incident ID:
Environment:
PostgreSQL Version:
Initial State:
Trigger:
Observed Behaviour:
Error Message:
Relevant Logs:
Relevant Metrics:
Root Cause:
Recovery:
Preventive Fix:
Regression Test:
```

This turns an experiment into reusable engineering knowledge.

---

# 🧰 PART H — ROOT-CAUSE ANALYSIS

# 20. What Is Root-Cause Analysis?

Root-cause analysis is the systematic investigation of why an incident occurred.

It tries to distinguish:

- Immediate trigger.
- Contributing conditions.
- Underlying design weakness.
- Missing safeguards.
- Actual root cause.

## 20.1 Example: Connection exhaustion

### Symptom

Application cannot acquire database connections.

### Immediate trigger

A sudden increase in concurrent requests.

### Contributing condition

Each application worker maintains a large connection pool.

### Root cause

The total pool capacity was not designed around the database connection budget.

### Missing safeguard

No effective connection-capacity alert existed.

### Prevention

- Set a connection budget.
- Configure appropriate pool sizes.
- Add monitoring.
- Prevent uncontrolled retries.
- Test peak concurrency.

Notice how the root cause is different from the visible symptom.

---

# 21. The Five Whys Technique

The Five Whys method repeatedly asks why an event occurred.

Example:

**Problem:** The application became unavailable.

**Why 1:** Why did requests fail?

Because the database connection pool could not provide connections.

**Why 2:** Why was the pool exhausted?

Because application workers held connections for too long.

**Why 3:** Why were connections held too long?

Because transactions remained open while external operations were running.

**Why 4:** Why did transactions remain open?

Because transaction boundaries were designed around the entire application workflow instead of the database operation.

**Why 5:** Why was this design not identified?

Because performance and concurrency testing did not include realistic external-operation delays.

### Root cause

Transaction boundaries were incorrectly designed for the application's workflow.

### Preventive action

- Shorten transaction scope.
- Add transaction-duration monitoring.
- Test delayed external operations.
- Add connection-pool alerts.
- Introduce code-review rules.

The Five Whys is a thinking technique, not proof by itself.

Validate every conclusion using logs, metrics, code and reproducible evidence.

---

# 22. Build a Timeline

A timeline helps correlate events.

Example:

| Time | Event |
|---|---|
| 09:00 | New application deployment |
| 09:02 | Database latency increases |
| 09:04 | Connection pool usage reaches 90% |
| 09:06 | API timeouts begin |
| 09:08 | Long-running transactions observed |
| 09:10 | Mitigation applied |
| 09:14 | Connection usage decreases |
| 09:18 | API latency returns to normal |

The timeline may reveal a relationship between deployment and incident onset.

But correlation alone does not prove causation.

Investigate the deployment changes and transaction behaviour.

---

# 23. Distinguish Trigger, Root Cause and Contributing Factors

| Category | Example |
|---|---|
| Trigger | Traffic spike |
| Root cause | Connection pool design unsuitable for concurrency |
| Contributing factor | Long transactions |
| Detection gap | No connection saturation alert |
| Recovery weakness | No documented pool-recovery procedure |
| Prevention | Pool budget, monitoring and load testing |

This distinction is extremely important for reliable incident reports.

---

# 24. Incident Severity and Prioritisation

Not every database problem has the same impact.

A useful severity model:

| Severity | Example |
|---|---|
| SEV-1 | Database unavailable for most users |
| SEV-2 | Major application functionality unavailable |
| SEV-3 | Significant degradation with workaround |
| SEV-4 | Limited issue or low-impact defect |

This is an illustrative model.

Actual organisations define severity according to their operational policies.

Severity should consider:

- User impact.
- Data integrity risk.
- Availability.
- Security exposure.
- Business impact.
- Recovery complexity.

---

# 🧾 PART I — PROFESSIONAL INCIDENT RESPONSE

# 25. Write an Incident Report

A good incident report should explain what happened, why it happened, how it was resolved and what will change.

## Recommended structure

```text
INCIDENT TITLE

1. Executive Summary

2. Incident Start and End Time

3. Severity

4. Affected Services

5. User Impact

6. Detection Method

7. Incident Timeline

8. Technical Symptoms

9. Root Cause

10. Contributing Factors

11. Immediate Mitigation

12. Final Recovery

13. Data Integrity Assessment

14. Preventive Actions

15. Owners and Deadlines

16. Verification Evidence
```

## 25.1 Example incident summary

**Incident:** DHritii Learning API connection exhaustion.

**Impact:** Some users experienced login and dashboard timeouts.

**Root cause:** Application workers retained database connections during long external operations.

**Contributing factor:** The aggregate connection-pool capacity exceeded the database's planned connection budget.

**Mitigation:** Application concurrency was controlled and affected workers were recycled through the approved operational procedure.

**Permanent fix:** Transaction scopes were shortened and connection-pool limits were redesigned.

**Prevention:** Added connection saturation alerts, transaction-age monitoring and concurrency tests.

## 25.2 Blameless postmortems

A good postmortem focuses on systems and processes rather than blaming an individual.

Instead of:

"The developer made a mistake."

Write:

"The deployment process did not validate aggregate connection-pool capacity before release."

This creates an environment where engineers can report problems honestly.

---

# 📊 PART J — OBSERVABILITY AND ALERTING

# 26. Monitoring versus Observability

Monitoring asks:

"Is the system healthy?"

Observability asks:

"Can we understand why the system is behaving this way?"

Three important observability pillars are:

```text
             OBSERVABILITY
                  |
       ┌──────────┼──────────┐
       |          |          |
       v          v          v
     METRICS     LOGS      TRACES
       |          |          |
       v          v          v
   NUMERICAL   EVENTS     REQUEST
   MEASUREMENTS RECORDS   JOURNEYS
```

## 26.1 Metrics

Examples:

- Active connections.
- Query latency.
- CPU utilisation.
- Disk usage.
- Replication lag.
- WAL generation.
- Dead tuple estimates.
- Checkpoint activity.

## 26.2 Logs

Examples:

- Authentication failures.
- Deadlocks.
- Server errors.
- Checkpoint messages.
- Migration failures.
- Recovery events.

## 26.3 Traces

Distributed tracing follows a request through multiple services.

Example:

```text
USER REQUEST
     |
     v
API GATEWAY       5 ms
     |
     v
FASTAPI SERVICE  10 ms
     |
     v
DATABASE QUERY  800 ms
     |
     v
RESPONSE         5 ms
```

The database query is the dominant latency contributor in this example.

Tracing helps locate the slow component within the entire request path.

---

# 27. Design Useful PostgreSQL Alerts

An alert should be actionable.

Examples:

| Signal | Possible alert |
|---|---|
| Connection utilisation | Approaching planned capacity |
| Disk free space | Below safety threshold |
| Replication lag | Exceeds workload-specific threshold |
| Transaction age | Exceeds operational limit |
| Deadlocks | Unexpected increase |
| Failed archive attempts | Repeated failures |
| Transaction ID age | Approaching configured safety thresholds |
| Query latency | p95/p99 regression |
| Autovacuum | Repeated failure or maintenance backlog |

## 27.1 Avoid noisy alerts

A monitoring system that sends hundreds of irrelevant alerts becomes ignored.

A useful alert includes:

- What happened?
- Where did it happen?
- How severe is it?
- What evidence supports it?
- What action should the on-call engineer take?

## 27.2 Alert versus dashboard

A dashboard helps humans explore system behaviour.

An alert identifies a condition that needs attention.

Not every dashboard metric should generate an alert.

---

# 🏭 PART K — INDUSTRY INCIDENT CASE STUDIES

# 28. Case Study 01 — Production Disk Exhaustion

### Situation

A PostgreSQL server suddenly runs out of disk space.

### Observations

- WAL directory has grown significantly.
- A logical replication slot is inactive.
- Archive failures have increased.
- Database writes are failing.

### Investigation

1. Check filesystem usage.
2. Inspect `pg_replication_slots`.
3. Inspect `pg_stat_archiver`.
4. Inspect PostgreSQL logs.
5. Identify the dependent replication consumer.
6. Determine whether the slot can safely be removed or must be restored.

### Root cause

A disconnected replication consumer retained WAL while archival was also failing.

### Recovery

- Restore or repair the archiving workflow.
- Re-establish the consumer if required.
- Resolve slot retention safely.
- Expand storage if necessary.
- Verify WAL usage returns to a controlled level.

### Prevention

- Alert on WAL growth.
- Monitor inactive slots.
- Monitor archive failures.
- Define replication-consumer recovery procedures.

---

# 29. Case Study 02 — Database Slow After Deployment

### Situation

A new application version is deployed.

Immediately afterwards, database latency increases.

### Possible investigation

- Compare old and new SQL statements.
- Inspect query frequency.
- Inspect query plans.
- Look for N+1 queries.
- Check transaction boundaries.
- Check new indexes and migrations.
- Review connection-pool changes.

### Root cause example

A new dashboard feature introduced one additional query per student.

The request now executes hundreds of queries instead of a small number of batch queries.

### Recovery

- Roll back or disable the affected feature.
- Correct query-loading behaviour.
- Benchmark the revised implementation.
- Deploy after validation.

### Prevention

- Add query-count testing.
- Include representative load tests.
- Monitor query frequency.
- Review database access patterns during code review.

---

# 30. Case Study 03 — Migration Blocks Production Traffic

### Situation

A migration attempts to modify a large table.

The DDL operation waits for a strong lock.

New requests begin accumulating.

### Investigation

Inspect:

```sql
SELECT
    pid,
    state,
    wait_event_type,
    wait_event,
    query,
    xact_start
FROM pg_stat_activity
WHERE datname = current_database();
```

Inspect blocking relationships:

```sql
SELECT
    pid,
    pg_blocking_pids(pid)
FROM pg_stat_activity
WHERE cardinality(pg_blocking_pids(pid)) > 0;
```

### Possible root cause

A long-running transaction prevents the migration from acquiring its required lock.

The migration waits.

Other operations may then queue behind the waiting DDL lock, increasing application latency.

### Recovery

- Identify the blocking transaction.
- Assess its business importance.
- Apply a controlled migration cancellation or transaction-resolution procedure.
- Avoid blindly terminating sessions.
- Retry the migration using an appropriate lock timeout and deployment strategy.

### Prevention

- Use expand-and-contract migrations.
- Test against production-like data volume.
- Set appropriate `lock_timeout`.
- Keep transactions short.
- Schedule risky operations carefully.

---

# 31. Case Study 04 — Replication Lag After Traffic Spike

### Situation

The primary processes a sudden write-heavy workload.

The standby begins falling behind.

### Investigation

- Compare sent, written, flushed and replayed LSNs.
- Check primary WAL generation.
- Check network performance.
- Check standby disk latency.
- Check standby CPU.
- Inspect replay conflicts.

### Possible root cause

The standby cannot replay WAL as quickly as the primary generates it.

### Recovery

- Reduce unnecessary write pressure.
- Resolve standby resource constraints.
- Restore network capacity.
- Verify replication catches up.
- Reassess read routing while lag exists.

### Prevention

- Capacity-test replication.
- Monitor replay distance.
- Monitor storage latency.
- Define acceptable stale-read behaviour.

---

# 32. Case Study 05 — Suspected Data Corruption

### Situation

An application reports inconsistent records.

Possible causes include:

- Application bug.
- Incorrect transaction logic.
- Migration error.
- Replication inconsistency.
- Storage or hardware failure.
- Actual database corruption.

### Investigation

1. Preserve relevant logs.
2. Stop harmful application writes if necessary.
3. Identify affected records.
4. Compare primary and standby carefully.
5. Validate backups.
6. Inspect database logs and available consistency evidence.
7. Involve appropriate database and infrastructure specialists.

### Important distinction

Incorrect application data does not automatically prove physical database corruption.

For example, a valid SQL UPDATE can write logically incorrect values without corrupting PostgreSQL's storage structures.

### Recovery

Recovery may involve:

- Correcting application logic.
- Reconstructing affected records.
- Restoring from a verified backup.
- Performing point-in-time recovery.
- Rebuilding a standby.
- Using specialised corruption-diagnosis procedures.

Never run destructive repair commands on the only copy of valuable data.

---

# 🧪 PART L — PRACTICAL PRODUCTION TROUBLESHOOTING LABS

# 33. Lab 01 — Build a Database Health Snapshot

### Objective

Create a repeatable SQL script that records the database's basic health state.

```sql
SELECT
    now() AS captured_at,
    current_database() AS database_name,
    current_user AS database_user,
    version() AS postgres_version;
```

Connection summary:

```sql
SELECT
    state,
    COUNT(*) AS session_count
FROM pg_stat_activity
GROUP BY state;
```

Database size:

```sql
SELECT
    datname,
    pg_size_pretty(pg_database_size(datname)) AS size
FROM pg_database
ORDER BY pg_database_size(datname) DESC;
```

Transaction age:

```sql
SELECT
    datname,
    age(datfrozenxid) AS xid_age
FROM pg_database
ORDER BY xid_age DESC;
```

### Deliverable

Create a report containing:

- Database version.
- Uptime.
- Connection count.
- Session states.
- Database sizes.
- Transaction ID age.
- Replication state, if applicable.

---

# 34. Lab 02 — Connection Exhaustion Investigation

### Objective

Understand how application connection usage can exhaust database capacity.

Use a disposable database.

1. Create a test role.
2. Configure a small connection limit for the role.
3. Open multiple test connections.
4. Observe connection failures.
5. Inspect `pg_stat_activity`.
6. Close the test connections.
7. Verify normal operation.

Example role:

```sql
CREATE ROLE connection_lab
LOGIN
CONNECTION LIMIT 3;
```

Use a disposable password and do not store it in source control.

### Questions

- What happens when the role reaches its limit?
- Does the database itself stop accepting all connections?
- How do reserved connection slots differ from role connection limits?
- How would pooling change the workload?

### Cleanup

```sql
DROP ROLE connection_lab;
```

Close its test sessions first.

---

# 35. Lab 03 — Controlled Disk Investigation

### Objective

Understand PostgreSQL storage usage without damaging a database.

Create a disposable table:

```sql
CREATE TABLE storage_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    payload TEXT NOT NULL
);
```

Insert synthetic data:

```sql
INSERT INTO storage_lab (payload)
SELECT repeat('database-engineering-', 100)
FROM generate_series(1, 10000);
```

Inspect:

```sql
SELECT
    pg_size_pretty(
        pg_relation_size('storage_lab')
    ) AS heap_size,
    pg_size_pretty(
        pg_indexes_size('storage_lab')
    ) AS indexes_size,
    pg_size_pretty(
        pg_total_relation_size('storage_lab')
    ) AS total_size;
```

Delete a subset:

```sql
DELETE FROM storage_lab
WHERE id <= 5000;
```

Then inspect table statistics:

```sql
ANALYZE storage_lab;
```

Observe the effects of:

```sql
VACUUM (VERBOSE, ANALYZE) storage_lab;
```

### Questions

- Did the physical file shrink?
- What happened to dead tuple estimates?
- Why is VACUUM different from VACUUM FULL?
- Why does storage monitoring need both database and filesystem metrics?

### Cleanup

```sql
DROP TABLE storage_lab;
```

---

# 36. Lab 04 — Build a Blocking Investigation Report

Use the lock experiment from L3 Module 02.

Your report should identify:

- Blocking PID.
- Blocked PID.
- Lock wait event.
- Blocking query.
- Transaction age.
- Recovery action.
- Final state.

Add a timeline.

### Deliverable

`blocking-investigation-report.md`

---

# 37. Lab 05 — Replication Health Investigation

If you have a primary/standby environment:

On the primary:

```sql
SELECT
    application_name,
    state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn
FROM pg_stat_replication;
```

On the standby:

```sql
SELECT
    pg_is_in_recovery(),
    pg_last_wal_receive_lsn(),
    pg_last_wal_replay_lsn();
```

Investigate:

- Whether the standby is connected.
- Whether WAL is being received.
- Whether WAL is being replayed.
- Whether replay distance is increasing.

Do not intentionally disrupt a production replication system.

### Deliverable

`replication-health-report.md`

---

# 38. Lab 06 — Root-Cause Analysis Simulation

### Scenario

DHritii's learning dashboard becomes unavailable.

Evidence:

```text
Application:
Database connection timeout.

PostgreSQL:
High connection count.

pg_stat_activity:
Many idle-in-transaction sessions.

Application logs:
External API requests taking several seconds.

Recent deployment:
New dashboard feature released 15 minutes before incident.
```

### Your task

Investigate the scenario.

Answer:

1. What is the immediate symptom?
2. What evidence is available?
3. What are the possible root causes?
4. Which hypothesis is most plausible?
5. What additional evidence is required?
6. What is the safest mitigation?
7. What permanent fix should be implemented?
8. What monitoring should be added?

### Deliverable

A complete incident report with a timeline and preventive actions.

---

# 🧠 PART M — ADVANCED TROUBLESHOOTING THINKING

# 39. Correlation Is Not Causation

Imagine:

- CPU usage rises.
- Query latency rises.
- Disk usage rises.

All three occur at the same time.

Does that prove CPU usage caused the query latency?

No.

Possible explanations include:

- A write-heavy workload increases CPU and WAL.
- A query regression increases CPU and latency.
- Storage latency causes requests to remain active longer.
- A traffic spike increases all three metrics.

You must investigate causal relationships.

Useful evidence includes:

- Timestamp correlation.
- Execution plans.
- Query statistics.
- Operating-system metrics.
- Logs.
- Controlled reproduction.
- Before-and-after experiments.

---

# 40. Build a Hypothesis Table

Suppose the database is slow.

| Hypothesis | Supporting evidence | Evidence against | Test |
|---|---|---|---|
| CPU saturation | High CPU usage | CPU mostly idle | Inspect process and system CPU |
| Lock contention | Waiting sessions | No blocking relationships | Inspect lock waits |
| Bad query plan | Unexpected scan or join | Plan appears reasonable | Compare estimates and actual rows |
| I/O pressure | High storage latency | Low I/O activity | Inspect storage metrics |
| Connection exhaustion | Pool saturation | Available sessions remain | Compare pool and DB capacity |

This prevents random configuration changes.

---

# 41. Safe Recovery Versus Permanent Fix

These are different objectives.

**Mitigation** restores service or reduces immediate impact.

**Permanent correction** removes the underlying failure mechanism.

Example:

| Problem | Mitigation | Permanent correction |
|---|---|---|
| Connection exhaustion | Reduce incoming concurrency | Correct pool and transaction design |
| Slow query | Disable affected feature temporarily | Fix query and index design |
| Disk full | Expand storage | Correct retention and growth management |
| Replication lag | Redirect stale-sensitive reads | Improve standby capacity and replication design |
| Blocking migration | Cancel or reschedule operation safely | Redesign migration strategy |

A successful mitigation does not mean the root cause has been fixed.

---

# 🛡️ PART N — PRODUCTION SAFETY RULES

# 42. Commands That Require Special Care

## 42.1 Terminating a backend

PostgreSQL provides:

```sql
SELECT pg_cancel_backend(12345);
```

This requests cancellation of the current query.

It does not terminate the session.

For a stronger action:

```sql
SELECT pg_terminate_backend(12345);
```

This terminates the backend session.

Before using either command:

- Verify the PID.
- Identify the session owner.
- Inspect the current query.
- Understand the transaction.
- Consider application impact.
- Follow the incident procedure.

Do not terminate sessions randomly.

## 42.2 Restarting PostgreSQL

Restarting can:

- Disconnect clients.
- Interrupt queries.
- Trigger recovery.
- Affect replication.
- Cause application outages.

Use a restart only when justified.

Some configuration changes require restart, while others require reload.

## 42.3 VACUUM FULL

`VACUUM FULL` rewrites the table and requires a strong lock.

It is not a casual cleanup command.

Plan its storage and availability impact.

## 42.4 Dropping replication slots

Dropping a slot can remove a WAL-retention dependency.

But it can also prevent a consumer from continuing normally.

Investigate the dependent consumer first.

## 42.5 Manual data-directory changes

Never manually modify PostgreSQL's internal data files as an ordinary troubleshooting shortcut.

Do not manually delete:

- WAL files.
- Transaction-status files.
- Relation files.
- Internal control files.

Use supported PostgreSQL administrative and recovery tools.

---

# 📚 PART O — AKTU AND GATE PREPARATION

# 43. Important Short-Answer Questions

### Q1. What is production troubleshooting?

Production troubleshooting is the systematic investigation and resolution of problems affecting a live system.

### Q2. What is root-cause analysis?

Root-cause analysis identifies the underlying reasons an incident occurred rather than merely describing its symptoms.

### Q3. What is connection exhaustion?

Connection exhaustion occurs when the database cannot provide additional connections within its configured and available connection capacity.

### Q4. What is an idle-in-transaction session?

It is a session with an open transaction that is not currently executing a query.

### Q5. Why can long-running transactions affect VACUUM?

They can retain old snapshots and prevent removal of tuple versions that may still be visible.

### Q6. What is WAL retention?

WAL retention is the preservation of WAL files because recovery, replication or archiving consumers may still require them.

### Q7. What is replication lag?

Replication lag describes how far a standby or consumer is behind the primary's WAL progress.

### Q8. What is a database incident timeline?

It is a chronological record of events, symptoms, investigation and recovery actions.

### Q9. What is a blameless postmortem?

It is an incident review focused on system weaknesses and improvements rather than assigning personal blame.

### Q10. What is the difference between mitigation and permanent correction?

Mitigation reduces immediate impact, while permanent correction removes or reduces the underlying failure mechanism.

---

# 44. AKTU Long-Answer Questions

Prepare detailed answers with diagrams for:

1. Explain the production database troubleshooting process.
2. Explain PostgreSQL connection exhaustion and its prevention.
3. Discuss idle-in-transaction sessions and their effects.
4. Explain WAL growth and replication-slot retention.
5. Explain disk-space monitoring and recovery.
6. Discuss autovacuum failure and transaction ID wraparound.
7. Explain PostgreSQL replication-lag diagnosis.
8. Discuss PostgreSQL logging and monitoring.
9. Explain root-cause analysis using the Five Whys.
10. Differentiate symptoms, triggers and root causes.
11. Explain production incident management.
12. Discuss database recovery and preventive controls.

---

# 45. GATE-Style Questions

### Question 1

A PostgreSQL backend remains idle while its transaction is open.

Which problem can result?

A. Automatic transaction completion  
B. Retention of old MVCC snapshots  
C. Automatic database restart  
D. Automatic index deletion

**Answer: B**

### Question 2

An inactive replication slot may cause:

A. WAL retention  
B. Automatic table deletion  
C. Automatic password rotation  
D. Automatic index creation

**Answer: A**

### Question 3

Which PostgreSQL view provides information about currently active sessions?

A. `pg_stat_activity`  
B. `pg_database_size`  
C. `pg_namespace`  
D. `pg_tablespace`

**Answer: A**

### Question 4

Which command requests cancellation of a running query without necessarily terminating its session?

A. `pg_terminate_backend()`  
B. `pg_cancel_backend()`  
C. `DROP DATABASE`  
D. `VACUUM FULL`

**Answer: B**

### Question 5

A standby has received WAL but has not replayed it.

Which stage is delayed?

A. WAL generation  
B. WAL replay  
C. SQL parsing  
D. Authentication

**Answer: B**

### Question 6

What is the main purpose of a blameless postmortem?

A. Identify an individual to punish  
B. Hide operational failures  
C. Identify system weaknesses and prevent recurrence  
D. Remove all monitoring

**Answer: C**

---

# 🏗️ PART P — DHritii PRODUCTION RELIABILITY PROJECT

# 46. DHritii Database Reliability and Incident Response Toolkit

Now we combine the engineering knowledge from all three L3 modules.

Your project will be a small but extensible database reliability toolkit.

## 46.1 Project objectives

Build a toolkit that helps engineers:

- Capture database health snapshots.
- Inspect connection usage.
- Detect blocking relationships.
- Identify long-running transactions.
- Monitor WAL retention.
- Inspect replication status.
- Track table maintenance.
- Record query performance.
- Produce incident reports.

## 46.2 Architecture

```text
           DHritii RELIABILITY TOOLKIT
                       |
          ┌────────────┼────────────┐
          |            |            |
          v            v            v
      HEALTH        PERFORMANCE   STORAGE
      INSPECTOR      INSPECTOR    INSPECTOR
          |            |            |
          └────────────┼────────────┘
                       |
                       v
               CONCURRENCY INSPECTOR
                       |
                       v
               REPLICATION INSPECTOR
                       |
                       v
                INCIDENT COLLECTOR
                       |
                       v
                 REPORT GENERATOR
```

## 46.3 Suggested project structure

```text
dhritii-db-reliability/
│
├── README.md
│
├── config/
│   └── settings.example.toml
│
├── sql/
│   ├── health_snapshot.sql
│   ├── connection_diagnostics.sql
│   ├── blocking_sessions.sql
│   ├── transaction_age.sql
│   ├── wal_diagnostics.sql
│   ├── replication_status.sql
│   └── vacuum_diagnostics.sql
│
├── src/
│   ├── collector/
│   ├── diagnostics/
│   ├── reporting/
│   └── validation/
│
├── reports/
│
├── tests/
│
└── docs/
    ├── incident-response.md
    ├── troubleshooting-runbook.md
    ├── root-cause-analysis.md
    └── recovery-procedures.md
```

## 46.4 Engineering requirements

- Use read-only database permissions for diagnostics wherever possible.
- Never expose passwords in logs.
- Avoid collecting sensitive query parameters unnecessarily.
- Handle PostgreSQL version differences.
- Validate every diagnostic query.
- Record timestamps and environment details.
- Distinguish estimates from exact measurements.
- Require approval for destructive actions.
- Keep incident reports reproducible.

## 46.5 Suggested implementation technologies

| Component | Technology |
|---|---|
| Backend | Python |
| Database driver | Psycopg |
| Database | PostgreSQL |
| API | FastAPI |
| Configuration | TOML or environment variables |
| Testing | Pytest |
| Reports | Markdown and JSON |
| Monitoring integration | Prometheus-compatible metrics |

Initially, build the toolkit as a command-line diagnostic application.

An interactive dashboard can come later.

---

# 🏆 PART Q — L3 FINAL MASTERY ASSESSMENT

# 47. L3 Complete Competency Checklist

## Module 01 — Internals and Diagnostics

- [ ] Understand PostgreSQL process architecture.
- [ ] Understand shared memory and backend memory.
- [ ] Explain heap pages and tuple versions.
- [ ] Explain MVCC visibility.
- [ ] Understand WAL and checkpoints.
- [ ] Diagnose VACUUM behaviour.
- [ ] Investigate transaction ID age.
- [ ] Inspect PostgreSQL system catalogues.

## Module 02 — Performance and Concurrency

- [ ] Understand cost-based planning.
- [ ] Investigate cardinality estimation.
- [ ] Compare join algorithms.
- [ ] Understand memory-intensive query operations.
- [ ] Design appropriate indexes.
- [ ] Investigate query-plan regressions.
- [ ] Analyse blocking chains.
- [ ] Reproduce deadlocks.
- [ ] Benchmark query performance.

## Module 03 — Production Troubleshooting

- [ ] Capture incident evidence.
- [ ] Investigate PostgreSQL availability.
- [ ] Diagnose connection exhaustion.
- [ ] Investigate idle-in-transaction sessions.
- [ ] Diagnose disk pressure.
- [ ] Investigate WAL growth.
- [ ] Diagnose autovacuum problems.
- [ ] Investigate transaction ID wraparound risk.
- [ ] Diagnose replication lag.
- [ ] Investigate authentication failures.
- [ ] Perform root-cause analysis.
- [ ] Write an incident report.
- [ ] Design preventive monitoring.
- [ ] Demonstrate safe recovery decisions.

---

# 48. L3 Assessment Rubric

| Assessment | Weight |
|---|---:|
| PostgreSQL internals and diagnostics | 20% |
| Query performance and index engineering | 20% |
| Concurrency and lock investigation | 15% |
| Production troubleshooting | 20% |
| Root-cause analysis | 10% |
| DHritii reliability toolkit | 15% |
| **Total** | **100%** |

### Completion standard

Reading the modules is not enough.

You must demonstrate the ability to investigate a problem using evidence, explain the underlying mechanism, test a solution and verify the result.

Your final L3 evidence package should contain:

1. PostgreSQL internals investigation report.
2. Query performance report.
3. Index evaluation report.
4. Blocking and deadlock report.
5. Production incident report.
6. DHritii reliability toolkit.
7. Final technical assessment.

---

# 🎓 49. What You Can Now Do at L3

After completing the three L3 modules and their practical assessments, you should be able to independently investigate many PostgreSQL engineering problems.

You should be able to:

- Read execution plans.
- Explain unexpected query behaviour.
- Investigate storage and vacuum problems.
- Diagnose transaction and locking issues.
- Evaluate indexes.
- Investigate connection exhaustion.
- Analyse WAL and replication problems.
- Identify root causes.
- Produce reliable incident reports.
- Recommend evidence-based corrective actions.

You will not yet be expected to independently operate every large-scale production database architecture.

That is where L5 — Operate — will take you.

---

# 🔗 50. Knowledge Bridge — L3 to L4

Congratulations! 🥳

You have reached the end of PostgreSQL L3 — Engineer.

Let's look at the journey.

```text
              L1 — UNDERSTAND
                     |
                     v
          Understand PostgreSQL internals
                     |
                     v
              L2 — IMPLEMENT
                     |
                     v
          Build working database systems
                     |
                     v
              L3 — ENGINEER
                     |
                     v
       Diagnose, debug and optimise systems
                     |
                     v
              L4 — EVALUATE
                     |
                     v
       Compare technologies and architectures
                     |
                     v
              L5 — OPERATE
                     |
                     v
       Run reliable production infrastructure
                     |
                     v
             L6 — INNOVATE
                     |
                     v
       Contribute and improve database systems
```

Now comes an important question.

**Is PostgreSQL always the correct database for every problem?** 🤔

Imagine DHritii needs:

- Relational transactions.
- Session caching.
- Vector similarity search.
- Full-text search.
- Analytics over billions of events.
- Graph traversal.
- Globally distributed transactions.

Should we force PostgreSQL to handle every workload?

Or should we evaluate other database systems?

A professional database engineer must understand workload requirements and technology trade-offs.

That is the purpose of L4.

## 🚀 Next Level — PostgreSQL L4: Evaluate

### Module 01 — Database Technology Comparison and Workload Analysis

We will investigate:

- Relational versus document databases.
- SQL versus NoSQL.
- Row-oriented versus column-oriented storage.
- OLTP versus OLAP.
- Transactional versus analytical workloads.
- Consistency models.
- CAP theorem.
- Distributed database fundamentals.
- PostgreSQL versus MySQL.
- PostgreSQL versus SQLite.
- PostgreSQL versus MongoDB.
- PostgreSQL versus Redis.
- PostgreSQL versus ClickHouse.
- PostgreSQL versus Cassandra.
- PostgreSQL versus Qdrant.
- Workload-driven technology selection.

We will not choose databases based on popularity.

We will choose them based on engineering requirements. 🧠

---

# ❤️ FINAL ENGINEERING LESSON

A beginner sees:

```text
ERROR: remaining connection slots are reserved
```

And thinks:

"Database kharab ho gaya!" 😭

An implementer checks the connection count.

An engineer investigates the connection pool, transaction boundaries, workload and database capacity.

A production engineer additionally asks:

- How many users were affected?
- When did the incident begin?
- What changed?
- How was it detected?
- What evidence proves the root cause?
- Was any data lost?
- How was service restored?
- What will prevent recurrence?

**That is the difference between fixing an error and engineering a reliable system.** 🚀

And remember:

> A reliable engineer is not someone whose systems never fail; it is someone who designs systems that can detect, withstand, recover from and learn from failure. ❤️
