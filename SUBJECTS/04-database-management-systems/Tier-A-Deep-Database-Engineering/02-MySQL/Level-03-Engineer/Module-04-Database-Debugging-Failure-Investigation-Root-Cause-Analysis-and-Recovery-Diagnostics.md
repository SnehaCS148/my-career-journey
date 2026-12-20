# MySQL L3 — Module 04
# Database Debugging, Failure Investigation, Root-Cause Analysis and Recovery Diagnostics

> 🔬 Tier: A — Deep Database Engineering  
>
> 🎯 Mastery Level: L3 — Engineer  
>
> 📚 Module: 04 of 05  
>
> 🗄️ Database: MySQL with InnoDB  
>
> 🧠 Mission: Independently investigate database failures, collect diagnostic evidence, identify root causes, restore service safely and prevent recurring incidents.

---

# 1. Welcome to the Database Investigation Room 🕵️‍♂️

Imagine that you are working as a database engineer at a company.

At 10:00 AM, everything is normal.

At 10:05 AM, users begin reporting:

- Login requests are taking too long.
- Dashboard pages are not loading.
- Course registrations are failing.
- Some API requests return database errors.
- Database CPU usage is increasing.
- The application is becoming unresponsive.

Your monitoring system reports:

```text
DATABASE STATUS: DEGRADED

Connection usage: HIGH
Query latency: INCREASING
Lock waits: DETECTED
Disk usage: INCREASING
Application errors: INCREASING
```

What will you do?

A beginner might immediately restart MySQL.

An engineer does something different.

They investigate.

## 1.1 The incident investigation mindset

Every production failure should be approached through five questions:

1. What exactly is failing?
2. When did the failure begin?
3. Which component is affected?
4. What evidence supports the suspected cause?
5. How can we restore service without making the situation worse?

### The investigation pipeline

```text
              INCIDENT
                 |
                 v
         OBSERVE SYMPTOMS
                 |
                 v
         COLLECT EVIDENCE
                 |
                 v
         FORM HYPOTHESES
                 |
                 v
          TEST HYPOTHESES
                 |
                 v
          FIND ROOT CAUSE
                 |
                 v
         RESTORE SERVICE
                 |
                 v
       PREVENT RECURRENCE
```

This is the foundation of database troubleshooting.

---

# 2. What Is Database Troubleshooting? 🔧

Database troubleshooting is the systematic process of identifying, diagnosing and resolving problems affecting database correctness, availability, performance or reliability.

It includes:

- Query failures.
- Connection failures.
- Transaction failures.
- Lock contention.
- Deadlocks.
- Storage problems.
- Memory pressure.
- CPU saturation.
- Replication failures.
- Data corruption.
- Backup and recovery problems.
- Authentication and permission failures.

A database engineer must distinguish between a symptom and its underlying cause.

## 2.1 Symptom versus root cause

Suppose users report that a dashboard is slow.

That is a symptom.

Possible causes include:

| Symptom | Possible underlying cause |
|---|---|
| Slow dashboard | Expensive SQL query |
| Slow dashboard | Database lock contention |
| Slow dashboard | Application connection pool exhausted |
| Slow dashboard | Database CPU saturation |
| Slow dashboard | Storage I/O latency |
| Slow dashboard | Network delay |
| Failed login | Authentication configuration |
| Failed INSERT | Constraint violation |
| Database unavailable | Server process failure |
| Disk full | Excessive data or log growth |

One symptom can have several possible explanations.

Therefore, never conclude that a query is poorly indexed simply because an application endpoint is slow.

---

# 3. The Database Diagnostic Framework — SCOPE 🔬

We will use a structured investigation framework called SCOPE.

```text
S — Symptoms
C — Context
O — Observations
P — Possible Causes
E — Evidence-based Resolution
```

This is a learning framework, not a formal MySQL feature.

## S — Symptoms

Identify what users and systems are experiencing.

Examples:

- Error 1045.
- Error 1040.
- Error 1205.
- Error 1213.
- High query latency.
- Server unavailable.

## C — Context

Collect relevant information:

- MySQL version.
- Recent deployments.
- Configuration changes.
- Application changes.
- Workload changes.
- Hardware changes.
- Traffic patterns.

## O — Observations

Collect actual evidence:

- MySQL error log.
- Slow query log.
- Performance Schema.
- InnoDB status.
- Operating-system metrics.
- Active sessions.
- Storage utilisation.

## P — Possible causes

Create multiple hypotheses.

Example:

```text
DASHBOARD SLOW
      |
      +--> Expensive SQL
      |
      +--> Lock contention
      |
      +--> CPU saturation
      |
      +--> Disk I/O pressure
      |
      +--> Connection exhaustion
```

## E — Evidence-based resolution

Choose a fix supported by the investigation.

Then:

1. Apply the fix safely.
2. Verify service recovery.
3. Check data correctness.
4. Document the incident.
5. Prevent recurrence.

---

# 4. First Response — Is MySQL Actually Running? 🟢

Before investigating advanced database internals, check whether the server is running.

On Linux systems using systemd:

```bash
sudo systemctl status mysqld
```

Depending on the distribution and package, the service may instead be named:

```bash
sudo systemctl status mysql
```

To start:

```bash
sudo systemctl start mysqld
```

To stop:

```bash
sudo systemctl stop mysqld
```

To restart:

```bash
sudo systemctl restart mysqld
```

To inspect recent service logs:

```bash
sudo journalctl -u mysqld -n 100 --no-pager
```

On systems using the `mysql` service name:

```bash
sudo journalctl -u mysql -n 100 --no-pager
```

On Windows, inspect the MySQL service using PowerShell:

```powershell
Get-Service *mysql*
```

Start a service:

```powershell
Start-Service MySQL80
```

The actual service name depends on the installation.

## Important engineering rule

Do not restart a production database simply because one query is slow.

A restart may:

- Interrupt active transactions.
- Disconnect applications.
- Trigger crash recovery.
- Hide useful diagnostic evidence.
- Cause additional service disruption.

Restart only when justified by the incident response procedure.

---

# 5. MySQL Error Logs — The Database's Incident Diary 📖

Imagine that something goes wrong in your college.

The administration checks the incident register to understand what happened.

MySQL's error log serves a related purpose.

It records important server events.

Examples include:

- Startup and shutdown messages.
- Errors.
- Warnings.
- InnoDB initialisation information.
- Recovery messages.
- Some operational events.

## 5.1 Find the error-log location

```sql
SHOW VARIABLES LIKE 'log_error';
```

You may receive a filesystem path.

The exact location depends on configuration and platform.

## 5.2 Inspect the error log on Linux

```bash
sudo tail -n 100 /path/to/mysql-error.log
```

Follow new entries:

```bash
sudo tail -f /path/to/mysql-error.log
```

Search for errors:

```bash
sudo grep -i "error" /path/to/mysql-error.log
```

Search for InnoDB messages:

```bash
sudo grep -i "innodb" /path/to/mysql-error.log
```

## 5.3 What should you look for?

| Message category | What it may indicate |
|---|---|
| Access denied | Authentication or permission issue |
| InnoDB initialization failure | Storage-engine startup issue |
| Disk or filesystem error | Storage problem |
| Address already in use | Port conflict |
| Out of memory | Memory pressure |
| Corruption warning | Possible storage integrity problem |
| Recovery messages | Crash recovery activity |

Do not assume every warning represents a critical failure.

Interpret messages in context.

---

# 6. Error Codes — Learn to Read MySQL Failures 🧠

MySQL provides error codes that help classify failures.

Some important examples:

| Error | Meaning |
|---|---|
| 1045 | Access denied |
| 1049 | Unknown database |
| 1054 | Unknown column |
| 1062 | Duplicate entry |
| 1146 | Table does not exist |
| 1205 | Lock wait timeout |
| 1213 | Deadlock detected |
| 1040 | Too many connections |
| 2002 | Connection-related failure, often involving socket or connection establishment |
| 2003 | Cannot connect to MySQL server |

The exact message and context matter.

An error number alone is not always enough to identify the root cause.

## 6.1 Error investigation workflow

Suppose you receive:

```text
ERROR 1045 (28000):
Access denied for user 'app_user'@'localhost'
```

Investigate:

1. Does the account exist?
2. Is the account defined for the correct host?
3. Is the password correct?
4. Is the authentication plugin supported?
5. Is the account locked?
6. Does the application connect from the expected host?
7. Is the server using the expected authentication configuration?

Do not immediately reset every database user's password.

---

# 7. Connection Failures — Why Can't Applications Reach MySQL? 🔌

Imagine that your application sends a request to MySQL.

But MySQL does not accept the connection.

Possible causes:

- Server process is stopped.
- Incorrect hostname.
- Incorrect port.
- Firewall restrictions.
- Incorrect credentials.
- Authentication failure.
- Socket path mismatch.
- Too many connections.
- Network routing issue.

## 7.1 Check MySQL port

```sql
SHOW VARIABLES LIKE 'port';
```

The common default is TCP port 3306, but it can be configured differently.

## 7.2 Check listening ports on Linux

```bash
sudo ss -lntp | grep 3306
```

## 7.3 Check network reachability

```bash
nc -vz 127.0.0.1 3306
```

This checks whether a TCP connection can be established to the specified host and port.

It does not prove that authentication or SQL execution will succeed.

## 7.4 Test database connectivity

```bash
mysql -h 127.0.0.1 -P 3306 -u app_user -p
```

This helps distinguish connection establishment problems from application-specific failures.

---

# 8. Connection Exhaustion — Too Many Connections! 😵

Imagine a college auditorium with 100 seats.

Exactly 100 people enter.

Another student arrives.

There is no available seat.

A similar situation can happen when the MySQL server reaches its connection limit.

MySQL exposes a maximum connection setting.

Inspect:

```sql
SHOW VARIABLES LIKE 'max_connections';
```

Inspect current connection count:

```sql
SHOW STATUS LIKE 'Threads_connected';
```

Inspect the historical maximum:

```sql
SHOW STATUS LIKE 'Max_used_connections';
```

Inspect active sessions:

```sql
SHOW FULL PROCESSLIST;
```

## 8.1 Why does connection exhaustion happen?

Possible causes:

- Application connection pool too large.
- Connections not being closed.
- Long-running queries.
- Many idle connections.
- Traffic spikes.
- Connection leaks.
- Too many application instances.

## 8.2 Connection pooling

Instead of creating a new database connection for every request, applications can reuse a managed pool.

```text
            APPLICATION
                 |
                 v
          CONNECTION POOL
          /      |      \
         v       v       v
       CONN 1  CONN 2  CONN 3
         |       |       |
         +-------+-------+
                 |
                 v
             MYSQL
```

A pool should have:

- Maximum size.
- Connection timeout.
- Idle timeout.
- Connection validation.
- Appropriate retry behaviour.

A larger pool is not automatically better.

Too many concurrent connections can increase server contention and memory usage.

## 8.3 Find long-running sessions

```sql
SHOW FULL PROCESSLIST;
```

Look for:

- Long-running statements.
- Sessions in lock-wait states.
- Unexpected idle transactions.
- Abnormally high session counts.

Do not terminate sessions randomly.

First understand what they are doing and whether termination is safe.

---

# 9. CPU Saturation — When the Processor Becomes the Bottleneck 🔥

Imagine your database receives thousands of complex calculations.

The CPU becomes overloaded.

Queries may become slower even if storage is fast.

## 9.1 Symptoms

- High CPU utilisation.
- Increased query latency.
- Slow execution of multiple unrelated queries.
- High system load.
- Large amounts of expensive SQL processing.

## 9.2 Investigate on Linux

```bash
top
```

Or:

```bash
htop
```

Inspect processes:

```bash
ps aux | grep mysqld
```

## 9.3 Investigate expensive query patterns

```sql
SELECT
    DIGEST_TEXT,
    COUNT_STAR,
    SUM_TIMER_WAIT,
    AVG_TIMER_WAIT

FROM performance_schema.events_statements_summary_by_digest

ORDER BY SUM_TIMER_WAIT DESC

LIMIT 10;
```

This can identify statement patterns consuming substantial cumulative execution time.

Instrumentation availability and collected data depend on configuration.

## 9.4 Possible causes

- Missing indexes.
- Expensive joins.
- Large sorting operations.
- Excessive query concurrency.
- Inefficient application-generated SQL.
- Large aggregations.
- Poorly selective predicates.

## 9.5 Resolution

Do not blindly increase CPU allocation.

Investigate the queries and workload first.

---

# 10. Memory Pressure — Why Is MySQL Running Out of RAM? 🧠

InnoDB uses the buffer pool for caching database pages.

But the server needs memory for more than the buffer pool.

Other memory consumers include:

- Connection-related memory.
- Sort buffers.
- Join buffers.
- Temporary tables.
- Internal execution structures.
- Operating-system cache.
- Other running processes.

## 10.1 Inspect buffer-pool size

```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';
```

## 10.2 Inspect memory-related status

```sql
SHOW GLOBAL STATUS LIKE 'Innodb_buffer_pool_pages%';
```

## 10.3 Investigate operating-system memory

Linux:

```bash
free -h
```

```bash
vmstat 1
```

## 10.4 Signs of memory pressure

- Heavy swapping.
- Increasing query latency.
- Process termination by the operating system.
- Out-of-memory messages.
- Reduced cache effectiveness.
- Memory growth under high connection counts.

## 10.5 Engineering response

- Check actual memory utilisation.
- Inspect connection counts.
- Investigate memory-heavy queries.
- Review buffer-pool sizing.
- Examine temporary-table behaviour.
- Check for memory leaks in applications.
- Leave memory for the operating system.

Do not allocate all physical RAM to the buffer pool.

---

# 11. Disk I/O Bottlenecks — When Storage Cannot Keep Up 💽

Imagine a library where thousands of people request books, but only one worker can retrieve them.

Requests begin to queue.

A database can experience a similar problem when storage I/O becomes a bottleneck.

## 11.1 Symptoms

- High storage latency.
- Increasing query execution time.
- Slow page reads.
- Dirty pages accumulating.
- Heavy flushing activity.
- Storage queue depth increasing.

## 11.2 Investigate storage on Linux

```bash
iostat -xz 1
```

This command is available through the `sysstat` package on many Linux distributions.

Inspect disk space:

```bash
df -h
```

Inspect directory usage:

```bash
sudo du -sh /var/lib/mysql
```

The MySQL data directory can be different on your system.

## 11.3 What can cause high I/O?

- Full table scans.
- Poor index design.
- Large write workloads.
- Insufficient memory for the working set.
- Excessive temporary-table activity.
- Redo-log pressure.
- Background flushing.
- Slow storage hardware.

## 11.4 Important distinction

A high disk-utilisation metric alone does not prove that the database is suffering.

Investigate latency, queue depth, workload and throughput together.

---

# 12. Disk Full — One of the Most Dangerous Operational Problems 🚨

Imagine MySQL needs to write an important file.

But the filesystem has no available space.

The operation may fail.

Depending on what is full, this can affect:

- Data files.
- Redo logs.
- Undo storage.
- Binary logs.
- Temporary files.
- Error logs.

## 12.1 Inspect free space

```bash
df -h
```

Inspect the MySQL data directory:

```bash
sudo du -sh /var/lib/mysql
```

Find large files:

```bash
sudo du -ah /var/lib/mysql | sort -h | tail -20
```

## 12.2 What should you never do?

Never manually delete random files from the MySQL data directory to free space.

Deleting active database files can destroy database integrity.

Especially avoid manually deleting:

- InnoDB data files.
- Active redo logs.
- Undo files.
- Files whose role you do not understand.

## 12.3 Safer investigation

Identify what is consuming storage.

Check:

- Binary-log retention.
- Backup accumulation.
- Temporary files.
- Unnecessary application logs.
- Unexpected data growth.

Use supported MySQL administration procedures to manage database files.

---

# 13. Binary Log Growth — Why Is the Disk Filling? 📈

Binary logs record database changes for replication and point-in-time recovery.

If they are not managed properly, they can consume significant disk space.

Inspect:

```sql
SHOW BINARY LOGS;
```

Inspect binary logging:

```sql
SHOW VARIABLES LIKE 'log_bin';
```

Inspect retention settings supported by your MySQL version:

```sql
SHOW VARIABLES LIKE 'binlog_expire_logs_seconds';
```

Older releases may expose different configuration variables.

## 13.1 Safe retention management

MySQL provides supported binary-log expiration and purge mechanisms.

Example:

```sql
PURGE BINARY LOGS BEFORE '2026-12-01 00:00:00';
```

This is an illustrative command.

Before purging, verify:

- Replica requirements.
- Backup requirements.
- Recovery requirements.
- Whether the logs are still needed.

Do not purge binary logs simply because they consume space.

You may destroy the ability to perform required recovery or support replicas.

---

# 14. InnoDB Status — Your Most Important Internal Diagnostic Window 🔬

One of the most useful commands in MySQL troubleshooting is:

```sql
SHOW ENGINE INNODB STATUS;
```

It provides internal information about InnoDB.

The output includes several sections.

Important sections include:

- SEMAPHORES.
- LATEST DETECTED DEADLOCK.
- TRANSACTIONS.
- FILE I/O.
- INSERT BUFFER AND ADAPTIVE HASH INDEX.
- LOG.
- BUFFER POOL AND MEMORY.
- ROW OPERATIONS.

Exact output depends on MySQL version and activity.

## 14.1 TRANSACTIONS section

Useful for understanding:

- Active transactions.
- Transaction age.
- Lock waits.
- Rows locked.
- Rows modified.

## 14.2 FILE I/O section

Provides information about InnoDB file I/O activity.

Useful when investigating storage-related behaviour.

## 14.3 LOG section

Provides redo-log and related information.

Useful for investigating log activity and checkpoint-related conditions.

## 14.4 BUFFER POOL AND MEMORY

Provides information about:

- Buffer-pool usage.
- Pages.
- Reads.
- Writes.
- Memory-related state.

## 14.5 SEMAPHORES

Contains information about internal synchronization activity.

Repeated severe contention patterns may indicate internal concurrency pressure.

Interpret this section carefully and in context.

---

# 15. Transaction Incidents — When Queries Are Waiting for Each Other 🔒

Imagine that an application request has been running for five minutes.

The query plan looks reasonable.

But the query is waiting for another transaction.

This is a lock-contention incident.

## 15.1 Inspect active transactions

```sql
SELECT
    trx_id,
    trx_state,
    trx_started,
    trx_wait_started,
    trx_rows_locked,
    trx_rows_modified,
    trx_query

FROM information_schema.innodb_trx;
```

## 15.2 Inspect locks

```sql
SELECT *
FROM performance_schema.data_locks;
```

## 15.3 Inspect lock waits

```sql
SELECT *
FROM performance_schema.data_lock_waits;
```

## 15.4 Investigate the blocking transaction

Ask:

1. Which transaction is waiting?
2. Which transaction holds the conflicting lock?
3. How long has the blocker been active?
4. What statement acquired the lock?
5. Is the transaction idle but uncommitted?
6. Can the application safely finish or roll back?

## 15.5 Kill a session only when justified

Example:

```sql
KILL 123;
```

This terminates the connection identified by the process-list ID.

It may cause an active transaction to roll back.

Before doing this, verify:

- The correct connection ID.
- The session owner.
- The transaction's purpose.
- The effect on the application.
- Whether rollback may be expensive.

Never kill sessions based only on an unfamiliar process-list entry.

---

# 16. Deadlock Investigation — What Actually Happened? 😵

A deadlock means transactions have formed a circular dependency.

Example:

```text
Transaction A holds lock 1
Transaction B holds lock 2

Transaction A waits for lock 2
Transaction B waits for lock 1
```

InnoDB detects the deadlock and chooses a victim transaction.

## 16.1 Inspect latest deadlock

```sql
SHOW ENGINE INNODB STATUS;
```

Look for:

```text
LATEST DETECTED DEADLOCK
```

## 16.2 What should you record?

- Transaction IDs.
- SQL statements.
- Locks held.
- Locks requested.
- Tables and indexes involved.
- Transaction victim.
- Application request identifiers.

## 16.3 How do you prevent recurrence?

- Standardise lock acquisition order.
- Keep transactions short.
- Add appropriate indexes.
- Reduce unnecessary modifications.
- Avoid external calls inside transactions.
- Implement bounded retries.
- Test concurrent workflows.

A deadlock is not necessarily evidence of a database bug.

It may be a design issue in the application transaction flow.

---

# 17. Query Failure Investigation — Why Did This SQL Statement Fail? 🧩

Suppose an application reports:

```text
ERROR 1062: Duplicate entry
```

Do not immediately delete the existing record.

First investigate the constraint.

Example:

```sql
SHOW CREATE TABLE students;
```

Inspect the data:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

Check unique indexes:

```sql
SHOW INDEX FROM students;
```

Then determine whether the duplicate indicates:

- A legitimate duplicate request.
- An application retry bug.
- Incorrect identifier generation.
- Missing idempotency handling.
- A business-rule violation.

## 17.1 Other common failures

### Unknown column

```text
ERROR 1054
```

Possible causes:

- Incorrect column name.
- Schema migration mismatch.
- Application using outdated SQL.
- Wrong database selected.

### Table does not exist

```text
ERROR 1146
```

Possible causes:

- Incorrect database.
- Missing migration.
- Wrong table name.
- Deployment mismatch.

### Permission denied

Possible causes:

- Missing privilege.
- Incorrect account host.
- Wrong role activation.
- Authentication issue.

The correct fix depends on evidence.

---

# 18. Schema Migration Incidents — When a Database Change Gets Stuck 🏗️

Imagine that a deployment runs:

```sql
ALTER TABLE students
ADD COLUMN phone VARCHAR(20);
```

But the operation takes much longer than expected.

Possible causes:

- Metadata-lock waiting.
- Table size.
- Storage I/O.
- Table rebuild.
- Algorithm limitations.
- Concurrent workload.

## 18.1 Investigate metadata locks

Performance Schema provides metadata-lock instrumentation.

Example:

```sql
SELECT *
FROM performance_schema.metadata_locks;
```

Availability and useful columns depend on MySQL version and instrumentation.

## 18.2 Why does this matter?

A long-running transaction may hold metadata locks.

A schema change may wait for those locks to be released.

A deployment that appears to be stuck may actually be waiting for an application transaction.

## 18.3 Engineering solution

- Inspect the active transaction.
- Identify the blocker.
- Check the DDL operation's expected impact.
- Schedule risky migrations appropriately.
- Use supported online DDL capabilities where suitable.
- Test migration behaviour on representative data.
- Maintain a rollback or forward-fix plan.

---

# 19. Database Startup Failure — Why Won't MySQL Start? 🚨

Imagine MySQL was working yesterday.

Today, the service refuses to start.

Possible causes include:

- Invalid configuration.
- Port conflict.
- Permission problems.
- Missing storage files.
- Full filesystem.
- Unsupported configuration value.
- InnoDB startup or recovery failure.
- Hardware or filesystem problems.

## 19.1 Investigation order

```text
MYSQL STARTUP FAILURE
        |
        v
CHECK SERVICE STATUS
        |
        v
CHECK ERROR LOG
        |
        v
CHECK DISK SPACE
        |
        v
CHECK CONFIGURATION
        |
        v
CHECK FILE PERMISSIONS
        |
        v
CHECK INNODB MESSAGES
        |
        v
IDENTIFY ROOT CAUSE
```

## 19.2 Check configuration

The MySQL server may use configuration files such as:

```text
/etc/my.cnf
/etc/mysql/my.cnf
/etc/mysql/mysql.conf.d/mysqld.cnf
```

Actual locations depend on the operating system and installation.

Inspect the effective configuration and startup command rather than assuming one path.

## 19.3 Validate configuration changes carefully

A typo or unsupported variable can prevent startup.

Do not copy configuration settings from a different MySQL release without verifying compatibility.

---

# 20. Crash Recovery — What Happens After an Unexpected Shutdown? 🔄

Imagine the database process suddenly stops.

Some data pages may have been modified in memory but not yet written to their final tablespace locations.

After restart, InnoDB must recover to a consistent state.

## 20.1 Simplified recovery process

```text
       UNEXPECTED SHUTDOWN
                |
                v
           SERVER START
                |
                v
       INNODB RECOVERY
                |
          +-----+-----+
          |           |
          v           v
        REDO        UNDO
          |           |
          v           v
      RECOVER      ROLLBACK
      REQUIRED     INCOMPLETE
      CHANGES      TRANSACTIONS
          |           |
          +-----+-----+
                |
                v
        DATABASE AVAILABLE
```

This is a conceptual overview.

Actual recovery involves detailed redo processing, transaction rollback and storage-engine state management.

## 20.2 Recovery duration

Recovery may take time depending on:

- Amount of pending redo.
- Number of incomplete transactions.
- Storage speed.
- Database size.
- Hardware resources.

Do not repeatedly kill the server because startup is taking longer than expected.

First inspect logs and determine whether recovery is progressing.

---

# 21. Data Corruption — When Database Storage Is Damaged 🧨

Data corruption means stored information or structures have become invalid or inconsistent.

Possible causes include:

- Hardware failure.
- Filesystem problems.
- Storage-controller issues.
- Software defects.
- Improper shutdown behaviour.
- Unsupported file manipulation.
- Memory or hardware faults.

Not every database error indicates corruption.

For example, an incorrect SQL query is not a storage-corruption incident.

## 21.1 First response to suspected corruption

1. Stop unnecessary writes if safe and operationally appropriate.
2. Preserve diagnostic logs.
3. Identify the affected tables or files.
4. Check storage and filesystem health.
5. Review recent shutdown and recovery messages.
6. Verify backups.
7. Consult supported recovery procedures.

## 21.2 Important warning

Never manually edit InnoDB data files.

Never delete files from the MySQL data directory to force a successful startup.

Never assume that deleting redo or undo files will repair corruption.

These actions can make the situation worse.

## 21.3 CHECK TABLE

For supported table and engine combinations:

```sql
CHECK TABLE students;
```

This is not a universal repair mechanism.

It cannot guarantee detection or repair of every possible InnoDB storage problem.

Use official engine-specific recovery guidance for serious corruption.

---

# 22. InnoDB Forced Recovery — An Emergency Diagnostic Mechanism ⚠️

MySQL provides:

```text
innodb_force_recovery
```

This setting is intended for exceptional recovery situations.

It can allow a severely damaged InnoDB environment to start in restricted modes so that data may be extracted.

It is not a normal database repair setting.

## Critical safety rules

- Do not enable it casually.
- Do not use it as a routine performance fix.
- Do not increase its value blindly.
- Higher settings can disable more normal InnoDB behaviour.
- Some recovery modes can prevent modifications.
- Recover important data using a safe supported procedure.
- Rebuild a clean instance after successful extraction when required.

A typical emergency workflow is:

```text
SUSPECTED INNODB CORRUPTION
           |
           v
PRESERVE ORIGINAL DATA
           |
           v
REVIEW OFFICIAL RECOVERY GUIDANCE
           |
           v
ATTEMPT SUPPORTED RECOVERY
           |
           v
EXTRACT IMPORTANT DATA
           |
           v
RESTORE / REBUILD CLEAN INSTANCE
           |
           v
VALIDATE DATA
```

Do not experiment with forced recovery on your only copy of important data.

---

# 23. Replication Incidents — Why Is the Replica Behind? 🔄

In replicated environments, a source database sends changes to replica servers.

Sometimes the replica falls behind.

This is replication lag.

Possible causes:

- Slow replica storage.
- High write volume.
- Long-running transactions.
- Network interruptions.
- Replica SQL-thread bottlenecks.
- Configuration differences.
- Resource contention.

## 23.1 Inspect replica status

On supported MySQL versions:

```sql
SHOW REPLICA STATUS\G
```

Older versions may use:

```sql
SHOW SLAVE STATUS\G
```

Inspect fields such as:

- Replica I/O thread status.
- Replica SQL thread status.
- Last error.
- Replication delay indicators.
- GTID information.

Exact fields depend on MySQL release and replication configuration.

## 23.2 What should you investigate?

- Is the receiver thread running?
- Is the applier thread running?
- Are there replication errors?
- Is the network healthy?
- Is the replica CPU saturated?
- Is the replica storage slow?
- Is the workload too large for the replica?

Do not assume that restarting replication is always the correct fix.

---

# 24. Backup and Recovery Diagnostics — Can We Actually Restore? 💾

A backup is useful only if it can be restored successfully.

Imagine that your organisation has a backup file.

But during a disaster, the restore process fails.

The existence of a backup did not guarantee recoverability.

## 24.1 Verify backup files

For a logical SQL dump:

```bash
ls -lh backup.sql
```

Inspect its contents:

```bash
head -n 30 backup.sql
```

Check a file hash:

```bash
sha256sum backup.sql
```

This helps identify whether the file has changed relative to a previously recorded checksum.

A matching checksum does not prove that the SQL dump is logically valid.

## 24.2 Restore into a disposable database

```bash
mysql -u root -p restored_database < backup.sql
```

The destination database must exist unless the dump itself creates it.

## 24.3 Validate restored data

```sql
SELECT COUNT(*)
FROM students;
```

Check constraints, relationships and important business records.

## 24.4 Recovery objectives

Two important terms:

**RPO — Recovery Point Objective**

How much data loss, measured in time, can the organisation tolerate?

**RTO — Recovery Time Objective**

How long can the service remain unavailable before recovery must be completed?

Example:

```text
RPO = 15 minutes
RTO = 60 minutes
```

These are example targets, not measured guarantees.

Your backup and recovery architecture must demonstrate that it can meet the defined objectives.

---

# 25. Incident Response — What Should an Engineer Do During an Outage? 🚨

Let's create a professional incident workflow.

## Phase 1 — Detect

Identify the incident through:

- Monitoring alerts.
- User reports.
- Application errors.
- Database metrics.
- Infrastructure alerts.

## Phase 2 — Assess severity

Determine:

- Is the database unavailable?
- Is data correctness affected?
- How many users are impacted?
- Is the problem growing?
- Is there a security concern?

## Phase 3 — Stabilise

Take actions that reduce immediate harm.

Examples:

- Stop an abusive workload.
- Reduce unnecessary request traffic.
- Restore connection availability.
- Pause a problematic deployment.
- Protect data integrity.

## Phase 4 — Diagnose

Collect logs and metrics.

Form hypotheses.

Test them safely.

## Phase 5 — Recover

Apply the safest effective fix.

Verify:

- Database availability.
- Application connectivity.
- Transaction correctness.
- Important business workflows.

## Phase 6 — Learn

Create a post-incident report.

Identify preventive improvements.

---

# 26. Root-Cause Analysis — Find the Real Reason 🧠

Suppose the application became unavailable.

The immediate cause was:

```text
MySQL rejected new connections.
```

But why?

The maximum connection limit had been reached.

Why?

The application created new connections without correctly returning them to the pool.

Why?

A recent backend change bypassed the connection-pool lifecycle.

Why?

The application integration tests did not test connection cleanup.

Now we have a much deeper explanation.

## 26.1 Five Whys technique

```text
WHY 1?
Why was the database rejecting connections?

        |
        v

WHY 2?
Why were all connection slots occupied?

        |
        v

WHY 3?
Why were connections not being reused?

        |
        v

WHY 4?
Why was connection cleanup missing?

        |
        v

WHY 5?
Why did tests fail to detect it?
```

Five Whys is a simple root-cause analysis technique.

Do not force every incident into exactly five questions.

The goal is to reach an actionable underlying cause.

## 26.2 Root cause versus contributing factors

Example:

**Root cause:** Application connection handling leaked database connections.

**Contributing factors:**

- No connection-pool metrics.
- Insufficient integration testing.
- High traffic.
- No alert for abnormal connection growth.

A good incident report distinguishes them.

---

# 27. Evidence Collection — What Should Be Recorded? 📋

During an incident, preserve evidence.

A useful incident record includes:

| Field | Information |
|---|---|
| Incident ID | Unique identifier |
| Start time | When the incident began |
| Detection time | When it was identified |
| Affected services | Database and application components |
| Symptoms | User-visible problems |
| Error messages | Actual logs and error codes |
| Metrics | CPU, memory, connections, latency, disk |
| Recent changes | Deployments and configuration changes |
| Hypotheses | Possible explanations |
| Confirmed cause | Evidence-supported root cause |
| Resolution | Actions taken |
| Recovery time | When service returned |
| Prevention | Long-term improvements |

Use timestamps consistently.

For distributed systems, record time zones and ensure system clocks are synchronised.

---

# 28. Observability — How Do We Know the Database Is Healthy? 📡

Observability means being able to understand the internal state of a system from its external outputs.

Three important pillars are:

1. Logs.
2. Metrics.
3. Traces.

## 28.1 Logs

Logs describe events.

Examples:

- Authentication failures.
- SQL errors.
- Startup failures.
- Deadlocks.
- Replication errors.

## 28.2 Metrics

Metrics measure system behaviour over time.

Examples:

- Active connections.
- Query latency.
- Throughput.
- CPU usage.
- Buffer-pool reads.
- Disk utilisation.
- Replication lag.

## 28.3 Traces

Traces follow a request across multiple components.

Example:

```text
USER REQUEST
     |
     v
FASTAPI
     |
     v
DATABASE QUERY
     |
     v
MYSQL
     |
     v
RESULT
```

A distributed trace helps identify where request time is being spent.

For a DHritii backend, tracing can connect an API request with its database operations.

---

# 29. Practical Monitoring Commands — Your Diagnostic Toolkit 🧰

## Server status

```sql
SHOW GLOBAL STATUS;
```

## Connection count

```sql
SHOW STATUS LIKE 'Threads_connected';
```

## Running sessions

```sql
SHOW FULL PROCESSLIST;
```

## Active transactions

```sql
SELECT *
FROM information_schema.innodb_trx;
```

## InnoDB internals

```sql
SHOW ENGINE INNODB STATUS;
```

## Slow query configuration

```sql
SHOW VARIABLES LIKE 'slow_query_log';
```

## Buffer-pool configuration

```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';
```

## Server version

```sql
SELECT VERSION();
```

## Disk utilisation on Linux

```bash
df -h
```

## Memory utilisation

```bash
free -h
```

## CPU and process activity

```bash
top
```

## Storage activity

```bash
iostat -xz 1
```

These commands provide different kinds of evidence.

No single command provides a complete diagnosis.

---

# 30. Laboratory 01 — Connection Exhaustion Investigation 🧪

## Objective

Understand what happens when MySQL approaches its connection limit.

### Step 1 — Inspect configuration

```sql
SHOW VARIABLES LIKE 'max_connections';
```

### Step 2 — Inspect current connections

```sql
SHOW STATUS LIKE 'Threads_connected';
```

### Step 3 — Inspect historical maximum

```sql
SHOW STATUS LIKE 'Max_used_connections';
```

### Step 4 — Inspect sessions

```sql
SHOW FULL PROCESSLIST;
```

### Step 5 — Investigate application pooling

Record:

- Pool maximum size.
- Number of application instances.
- Connection timeout.
- Idle connection policy.
- Whether connections are returned after requests.

### Step 6 — Write a report

Explain whether connection usage is caused by:

- Legitimate concurrency.
- Excessive pool size.
- Connection leakage.
- Long-running transactions.
- Unexpected traffic.

Do not intentionally exhaust your primary database's connection capacity.

Use a disposable local environment for load experiments.

---

# 31. Laboratory 02 — Slow Query Investigation 🔍

Create a test query:

```sql
SELECT *
FROM students
WHERE department_id = 5;
```

Inspect:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 5;
```

Then:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 5;
```

Collect:

- Estimated rows.
- Actual rows.
- Access method.
- Selected index.
- Execution timing.

Next, inspect the slow query log.

Compare query-plan evidence with logged performance information.

Write a hypothesis explaining the bottleneck.

---

# 32. Laboratory 03 — Lock Contention Investigation 🔒

Open two sessions.

### Session A

```sql
START TRANSACTION;

SELECT *
FROM students
WHERE student_id = 101
FOR UPDATE;
```

Keep the transaction open.

### Session B

```sql
UPDATE students
SET student_name = 'Updated Name'
WHERE student_id = 101;
```

Observe whether Session B waits.

Now inspect:

```sql
SELECT *
FROM information_schema.innodb_trx;
```

And:

```sql
SELECT *
FROM performance_schema.data_lock_waits;
```

Finally, commit Session A:

```sql
COMMIT;
```

Observe what happens to Session B.

Record:

- Waiting transaction.
- Blocking transaction.
- Wait duration.
- Relevant locks.
- Final outcome.

---

# 33. Laboratory 04 — Disk-Space Investigation 💽

On your Linux development machine:

```bash
df -h
```

Inspect MySQL directory usage:

```bash
sudo du -sh /var/lib/mysql
```

Inspect large files:

```bash
sudo du -ah /var/lib/mysql | sort -h | tail -20
```

Inspect binary logs from MySQL:

```sql
SHOW BINARY LOGS;
```

Explain:

1. Which filesystem contains MySQL data?
2. How much free space remains?
3. Are binary logs consuming substantial space?
4. What retention policy is configured?
5. What must be checked before purging logs?

Never delete MySQL data files manually during this laboratory.

---

# 34. Laboratory 05 — Root-Cause Analysis Simulation 🧠

### Incident

A DHritii API endpoint becomes extremely slow.

The following observations are collected:

```text
Application response time: HIGH
Database connection count: HIGH
Active transactions: MANY
Some transactions: LONG RUNNING
Database CPU: MODERATE
Storage utilisation: MODERATE
```

Your task:

1. List at least five hypotheses.
2. Identify additional metrics you need.
3. Determine whether the issue is more likely connection-related, lock-related or query-related.
4. Create a safe investigation sequence.
5. Propose a temporary mitigation.
6. Propose a permanent fix.
7. Define how you will verify recovery.

Do not invent a root cause without sufficient evidence.

---

# 35. Industry Case Study — The Midnight Database Outage 🌙

Imagine a production application suddenly becomes unavailable.

The error log shows that new connections are being rejected.

The database itself is still running.

Investigation reveals:

- Connection usage is near the configured limit.
- Several sessions are idle.
- Some application requests are taking unusually long.
- A recent deployment changed database connection handling.

### Step 1 — Initial mitigation

Reduce unnecessary incoming database work.

### Step 2 — Evidence

Collect process-list information and connection metrics.

### Step 3 — Root cause

Investigate whether application connections are being returned to the pool.

### Step 4 — Recovery

Correct the connection-management problem.

Safely restore normal application traffic.

### Step 5 — Prevention

Introduce:

- Connection-pool monitoring.
- Connection-leak detection.
- Request timeouts.
- Integration tests.
- Alerts for abnormal connection growth.

### Step 6 — Postmortem

Document the incident without blaming individuals.

Focus on the technical and process improvements required.

---

# 36. Production Troubleshooting Runbook Template 📘

Use the following structure when documenting a real incident.

## Incident title

Give the incident a concise descriptive title.

## Impact

Explain affected users, services and business operations.

## Detection

Describe how the incident was discovered.

## Timeline

Record important events chronologically.

## Evidence

Include:

- Error messages.
- Logs.
- SQL statements.
- Metrics.
- Relevant configuration.

## Hypotheses

List possible causes and supporting or contradicting evidence.

## Root cause

Describe the confirmed underlying cause.

## Resolution

Document immediate recovery actions.

## Validation

Explain how service and data correctness were verified.

## Preventive actions

List engineering changes to prevent recurrence.

---

# 37. Common Troubleshooting Mistakes 🚨

| Mistake | Better approach |
|---|---|
| Restarting MySQL immediately | Collect evidence first |
| Killing random sessions | Identify the blocker and transaction purpose |
| Deleting database files manually | Use supported storage and recovery procedures |
| Purging binary logs blindly | Verify replication and recovery requirements |
| Increasing max_connections without investigation | Find why connections are accumulating |
| Increasing buffer-pool size automatically | Measure memory and workload behaviour |
| Assuming every slow query needs an index | Investigate CPU, locks, I/O and network |
| Treating every warning as corruption | Interpret messages in context |
| Using forced recovery casually | Reserve it for exceptional recovery scenarios |
| Restoring backups without validation | Test restore and data correctness |
| Fixing symptoms only | Perform root-cause analysis |
| Changing many settings simultaneously | Use controlled experiments |

---

# 38. Advanced Engineering Challenge — Build a Database Incident Investigator 🛰️

## Project: DHritii MySQL Incident Observatory

Build a small local tool that collects diagnostic information from MySQL.

### Architecture

```text
              MYSQL SERVER
                   |
         +---------+---------+
         |         |         |
         v         v         v
       STATUS    LOGS     PERFORMANCE
         |         |         |
         +---------+---------+
                   |
                   v
           PYTHON COLLECTOR
                   |
                   v
           DIAGNOSTIC ENGINE
                   |
          +--------+--------+
          |        |        |
          v        v        v
       ALERTS    REPORTS  HISTORY
          |        |        |
          +--------+--------+
                   |
                   v
           INCIDENT DASHBOARD
```

### Required features

#### Feature 1 — Connection monitoring

Collect current and maximum observed connection counts.

#### Feature 2 — Transaction monitoring

Collect visible active transaction information.

#### Feature 3 — Query monitoring

Collect available statement-digest summaries.

#### Feature 4 — Lock monitoring

Collect available lock and lock-wait information.

#### Feature 5 — Storage monitoring

Record filesystem usage and database directory size.

#### Feature 6 — Incident reporting

Generate a structured report with:

- Observation.
- Possible cause.
- Supporting evidence.
- Recommended investigation.
- Resolution status.

### Important engineering boundary

The tool should identify suspicious conditions and recommend investigations.

It should not automatically kill sessions, delete logs or modify production configuration.

Destructive recovery operations require deliberate human approval.

---

# 39. AKTU and GATE Preparation 🎓

## Question 1

What is database troubleshooting?

## Question 2

Differentiate between a symptom and root cause.

## Question 3

Explain the purpose of MySQL error logs.

## Question 4

What is connection exhaustion?

## Question 5

Explain how connection pooling works.

## Question 6

What are common causes of disk I/O bottlenecks?

## Question 7

Explain the purpose of `SHOW ENGINE INNODB STATUS`.

## Question 8

Differentiate between a lock wait and a deadlock.

## Question 9

What is crash recovery?

## Question 10

Explain RPO and RTO.

## Question 11

What is root-cause analysis?

## Question 12

Explain the three pillars of observability.

## Question 13

Why should database files never be manually deleted during troubleshooting?

## Question 14

What is replication lag?

## Question 15

Why is backup restoration testing important?

---

# 40. Mastery Checklist — Are You Ready for Module 05? 🏆

## Incident Investigation

- [ ] Explain symptom versus root cause.
- [ ] Use the SCOPE framework.
- [ ] Collect diagnostic evidence.
- [ ] Build testable hypotheses.
- [ ] Document incident timelines.

## Logs and Errors

- [ ] Locate MySQL error logs.
- [ ] Interpret common error codes.
- [ ] Investigate startup failures.
- [ ] Investigate authentication failures.
- [ ] Investigate query errors.

## Resource Diagnostics

- [ ] Investigate connection exhaustion.
- [ ] Investigate CPU saturation.
- [ ] Investigate memory pressure.
- [ ] Investigate storage I/O.
- [ ] Investigate disk-space problems.

## InnoDB Diagnostics

- [ ] Interpret major InnoDB status sections.
- [ ] Inspect active transactions.
- [ ] Investigate lock waits.
- [ ] Investigate deadlocks.
- [ ] Understand undo and redo recovery.
- [ ] Understand purge-related problems.

## Recovery

- [ ] Understand crash recovery.
- [ ] Investigate startup failures.
- [ ] Understand corruption precautions.
- [ ] Understand forced-recovery risks.
- [ ] Verify backup restoration.
- [ ] Investigate replication problems.

## Professional Engineering

- [ ] Perform root-cause analysis.
- [ ] Write an incident report.
- [ ] Create a troubleshooting runbook.
- [ ] Build the Incident Observatory prototype.
- [ ] Verify service recovery.
- [ ] Propose preventive engineering improvements.

---

# 41. Knowledge Bridge — Module 05 Is Next 🌉

We have learned to investigate database failures.

We can identify bottlenecks, examine transactions, inspect logs and diagnose operational incidents.

But an engineer must go one step further.

How do we ensure that a database continues performing reliably as workloads grow?

How do we measure system capacity?

How do we evaluate reliability?

How do we build repeatable experiments?

How do we prove that an improvement is actually beneficial?

These are the questions of performance and reliability engineering.

## Next module

**MySQL L3 — Module 05: Performance and Reliability Engineering, Controlled Experiments and Engineering Capstone.**

We will bring together:

- Query optimisation.
- Storage behaviour.
- Transaction performance.
- Benchmarking.
- Workload modelling.
- Capacity planning.
- Reliability measurement.
- Failure testing.
- Engineering documentation.
- A complete MySQL L3 capstone.

---

# 42. Final Engineering Thought 💡

A production database does not become reliable merely because its SQL queries are correct.

It must also be observable, recoverable, maintainable and resilient.

When something breaks, an engineer should not panic and randomly change configuration.

They should collect evidence, understand the mechanism, test a hypothesis and choose a safe resolution.

**Debugging is not guessing with commands. It is scientific investigation applied to software systems.** 🔬

**MySQL L3 — Module 04: Learning material complete.** 🏁

Practical mastery remains to be demonstrated through the investigation laboratories, diagnostic reports and incident simulations in this module.
