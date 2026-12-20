# MySQL L2 — Module 05
# Testing, Performance, Backup, Recovery, Replication and Deployment Capstone

> 🎯 **Mastery Level:** L2 — Implement  
>
> 🗄️ **Technology:** MySQL with InnoDB  
>
> 🧠 **Core Mission:** Build a reliable MySQL-backed application, test its correctness, understand performance, protect data through backups, practise recovery, explore replication and prepare a deployment-ready database system.

---

# 1. Welcome to the Final MySQL L2 Engineering Mission 🚀

Imagine that you have successfully developed a university management application. 🏫

Students can register, teachers can manage courses, marks can be stored and administrators can generate reports.

Everything works perfectly on your laptop. 😎

Then you deploy it, and reality starts testing your engineering skills. 😭

- A user reports that their registration disappeared.
- A query takes 12 seconds instead of 100 milliseconds.
- The database server unexpectedly stops.
- Your application cannot establish database connections.
- A developer accidentally deletes important records.
- Your database disk becomes full.
- Your application receives hundreds of simultaneous requests.

Welcome to real database engineering. 🌍

A database engineer must care about more than SQL syntax.

A reliable database system needs:

| Engineering responsibility | Main question |
|---|---|
| Correctness | Does the database store the right information? |
| Testing | Can we prove that it behaves correctly? |
| Performance | Does it respond efficiently? |
| Backup | Can we preserve data safely? |
| Recovery | Can we restore service after failure? |
| Replication | Can data be maintained across multiple servers? |
| Security | Can unauthorised users access or damage data? |
| Deployment | Can the system run reliably outside our laptop? |
| Observability | Can we understand what is happening inside it? |

Our mission is to connect these responsibilities into one working system. 🧩

---

# 2. The Reliability Architecture — Understand the Big Picture 🧠

Before learning individual concepts, understand how they fit together.

```text
                 USERS
                   |
                   v
             APPLICATION
                   |
                   v
             DATABASE API
                   |
                   v
              MYSQL DB
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
    TESTING    PERFORMANCE   SECURITY
       |           |           |
       +-----------+-----------+
                   |
                   v
            DATA PROTECTION
                   |
             +-----+-----+
             |           |
             v           v
          BACKUP      REPLICATION
             |           |
             v           v
          RECOVERY    AVAILABILITY
             |           |
             +-----+-----+
                   |
                   v
              DEPLOYMENT
                   |
                   v
          PRODUCTION SYSTEM
```

Think of this as a building. 🏢

- Testing checks whether the building is structurally correct.
- Performance ensures people can move around efficiently.
- Backup preserves important records.
- Recovery helps rebuild after damage.
- Replication maintains additional copies.
- Deployment puts the building into actual use.

**Reliability is not one feature. It is the result of multiple engineering practices working together.** 💡

---

# 3. Database Testing — How Do We Know Our Database Works? 🧪

Imagine that you build a calculator.

You test:

```text
2 + 2 = 4
```

But what about:

```text
0 / 0
-10 + 5
999999999 × 999999999
```

Testing only one normal case is not enough.

The same principle applies to databases.

A database might work with normal records but fail when:

- A duplicate value is inserted.
- A required field is missing.
- A foreign key references a nonexistent record.
- Two transactions update the same data.
- A very large dataset is inserted.
- An unexpected application error occurs.

We need systematic testing. 🔬

## 3.1 What is database testing?

Database testing verifies that database structures, constraints, queries, transactions and application interactions behave according to their requirements.

It checks:

1. Schema correctness.
2. Data integrity.
3. Query correctness.
4. Transaction behaviour.
5. Security and permissions.
6. Performance expectations.
7. Recovery behaviour.

## 3.2 Types of database testing

| Testing type | Purpose |
|---|---|
| Schema testing | Verify tables, columns, keys and constraints |
| CRUD testing | Verify INSERT, SELECT, UPDATE and DELETE |
| Constraint testing | Verify invalid data is rejected |
| Integration testing | Verify application-database communication |
| Transaction testing | Verify COMMIT and ROLLBACK behaviour |
| Concurrency testing | Verify simultaneous operations |
| Performance testing | Measure query and transaction performance |
| Security testing | Verify authentication and authorisation |
| Recovery testing | Verify backup restoration and recovery |

## 3.3 Schema testing

Suppose the university database requires every student to have a name.

The table definition is:

```sql
CREATE TABLE test_students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE
);
```

Valid insertion:

```sql
INSERT INTO test_students (
    student_name,
    email
)
VALUES (
    'Aarav',
    'aarav@example.com'
);
```

Invalid insertion:

```sql
INSERT INTO test_students (
    student_name,
    email
)
VALUES (
    NULL,
    'invalid@example.com'
);
```

Expected behaviour:

```text
INSERT REQUEST
      |
      v
NOT NULL CONSTRAINT
      |
      v
VALUE = NULL?
      |
      v
     YES
      |
      v
REJECT INSERTION
```

The database protects itself from invalid data. 🛡️

## 3.4 Test UNIQUE constraints

```sql
INSERT INTO test_students (
    student_name,
    email
)
VALUES (
    'Riya',
    'riya@example.com'
);
```

Now attempt to insert another student using the same email:

```sql
INSERT INTO test_students (
    student_name,
    email
)
VALUES (
    'Ananya',
    'riya@example.com'
);
```

Expected result: duplicate-key error.

The UNIQUE constraint prevents duplicate non-NULL email values.

Remember that MySQL UNIQUE indexes generally permit multiple NULL values.

## 3.5 Test foreign keys

Suppose a student references department ID 99, but department 99 does not exist.

```sql
INSERT INTO students (
    student_name,
    department_id
)
VALUES (
    'Invalid Student',
    99
);
```

If the foreign key is active and enforced, MySQL rejects this insertion.

Why?

Because the referenced department does not exist.

This protects referential integrity.

---

# 4. Test Data Integrity — Protect the Meaning of Information 🔐

Data integrity means that stored information remains accurate, valid and consistent according to the database rules.

Imagine this situation:

```text
Student ID: 101
Department ID: 5
```

But department 5 does not exist.

The record may technically contain numbers, but its relationship is invalid.

This is why constraints matter.

## 4.1 Integrity categories

| Integrity type | Meaning | Example |
|---|---|---|
| Entity integrity | Every row has a valid identity | Primary key |
| Referential integrity | References point to valid records | Foreign key |
| Domain integrity | Values follow allowed rules | CHECK, data type |
| User-defined integrity | Business-specific rules are enforced | Valid academic marks |

## 4.2 Test domain constraints

```sql
CREATE TABLE examination_results (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    marks DECIMAL(5,2) NOT NULL,

    CHECK (marks BETWEEN 0 AND 100)
);
```

Valid:

```sql
INSERT INTO examination_results
(student_id, marks)
VALUES
(1, 85.50);
```

Invalid:

```sql
INSERT INTO examination_results
(student_id, marks)
VALUES
(2, 150.00);
```

MySQL should reject the invalid value when CHECK enforcement is supported by the server version.

## 4.3 Test business rules

Suppose a university allows only one enrolment per student in a particular course.

```sql
ALTER TABLE enrollments
ADD CONSTRAINT unique_student_course
UNIQUE (student_id, course_id);
```

Now duplicate enrolments are rejected.

### Engineering lesson

Do not depend entirely on frontend validation.

A malicious client, buggy API or unexpected application path may bypass frontend checks.

Important integrity rules should be enforced as close to the data as practical. 🛡️

---

# 5. Automated Database Testing — Stop Testing Everything Manually 🤖

Imagine testing 200 database operations manually after every code change.

That would be exhausting. 😵‍💫

Automation solves this problem.

Automated tests execute predefined checks repeatedly and report whether the expected behaviour still holds.

## 5.1 Testing pyramid

```text
                 /\
                /  \
               / E2E\
              /------\
             / INTEG. \
            /----------\
           /   UNIT     \
          /--------------\
```

### Unit tests

Test individual functions or small components.

Example:

- Does a grade-calculation function return the correct grade?
- Does a validation function reject invalid marks?

### Integration tests

Test interactions between components.

Example:

- Can the backend insert a student into MySQL?
- Does the repository correctly retrieve the inserted record?

### End-to-end tests

Test complete user workflows.

Example:

```text
REGISTER STUDENT
       |
       v
CREATE ACCOUNT
       |
       v
ENROL IN COURSE
       |
       v
STORE MARKS
       |
       v
GENERATE REPORT
```

## 5.2 Python database testing with pytest

Install dependencies:

```bash
pip install pytest mysql-connector-python
```

Example test:

```python
import mysql.connector

def test_database_connection():
    connection = mysql.connector.connect(
        host="localhost",
        user="test_user",
        password="test_password",
        database="university_db_test"
    )

    assert connection.is_connected()

    connection.close()
```

Run:

```bash
pytest
```

Expected result:

```text
1 passed
```

This tests connectivity, not complete database correctness.

## 5.3 Test CRUD behaviour

```python
def test_student_insert_and_read(connection):
    cursor = connection.cursor()

    cursor.execute(
        """
        INSERT INTO students
        (student_name, email, department_id)
        VALUES (%s, %s, %s)
        """,
        ("Test Student", "test@example.com", 1)
    )

    student_id = cursor.lastrowid

    cursor.execute(
        """
        SELECT student_name
        FROM students
        WHERE student_id = %s
        """,
        (student_id,)
    )

    result = cursor.fetchone()

    assert result[0] == "Test Student"

    connection.rollback()
    cursor.close()
```

The test uses rollback to avoid permanently retaining test data, assuming the relevant table is transactional and the connection is configured appropriately.

## 5.4 Important testing practices

- Use a separate test database.
- Never run destructive tests against production data.
- Create predictable test fixtures.
- Test invalid inputs.
- Test boundary values.
- Clean up test data.
- Avoid tests depending on execution order.
- Test concurrency-sensitive behaviour separately.
- Test migrations against realistic schema states.

---

# 6. Database Migrations — How Do We Change a Database Safely? 🔄

Imagine that your application originally contains:

```text
students
-------
student_id
student_name
email
```

Later, you need to add:

```text
phone_number
```

You cannot simply assume that changing your development database will update every other environment.

You need a controlled schema migration.

## 6.1 What is a migration?

A migration is a version-controlled change to the database structure or sometimes its data.

Example:

```sql
ALTER TABLE students
ADD COLUMN phone_number VARCHAR(20);
```

A migration system records which changes have been applied.

## 6.2 Migration lifecycle

```text
DEVELOPER CHANGES SCHEMA
          |
          v
CREATE MIGRATION
          |
          v
REVIEW MIGRATION
          |
          v
TEST ON TEST DATABASE
          |
          v
APPLY TO STAGING
          |
          v
VERIFY RESULTS
          |
          v
APPLY TO PRODUCTION
```

## 6.3 Why migration ordering matters

Imagine two developers:

- Developer A adds a phone number.
- Developer B creates an index using the phone number.

If B's migration runs first, it may fail because the column does not exist yet.

Migration ordering and dependencies matter.

## 6.4 Migration tools

Common options include:

- Alembic for SQLAlchemy-based Python applications.
- Flyway for database migration workflows.
- Liquibase for database change management.
- Framework-specific migration systems.

For a FastAPI project, Alembic can be useful when working with SQLAlchemy models.

Official project: [Alembic documentation](https://alembic.sqlalchemy.org/?utm_source=chatgpt.com)

## 6.5 Safe migration principles

1. Review every schema change.
2. Test migrations against realistic data.
3. Consider metadata locks and table rebuilds.
4. Avoid long-running destructive operations during peak traffic.
5. Make application compatibility explicit.
6. Back up important data before risky changes.
7. Plan how to recover from an unsuccessful deployment.

### Expand-and-contract migration

A common technique for changing schemas without abruptly breaking older application versions.

```text
PHASE 1: EXPAND
Add new column or structure.
          |
          v
PHASE 2: COMPATIBILITY
Application supports old and new formats.
          |
          v
PHASE 3: MIGRATE
Move or backfill existing data.
          |
          v
PHASE 4: CONTRACT
Remove obsolete structure after verification.
```

This approach is especially useful when multiple application versions may run simultaneously.

---

# 7. Performance Engineering — Make MySQL Efficient ⚡

Now let's discuss performance.

Imagine two applications:

| Application | Response time |
|---|---:|
| Application A | 100 ms |
| Application B | 8 seconds |

Both may return correct information.

But users will usually prefer Application A.

Performance engineering aims to make database operations efficient while preserving correctness and reliability.

## 7.1 What is query latency?

Latency is the time taken to complete an operation.

Example:

```text
QUERY START
    |
    v
DATABASE PROCESSING
    |
    v
QUERY FINISH
```

If a query takes 200 milliseconds, its latency is approximately 200 ms under the measured conditions.

## 7.2 What is throughput?

Throughput measures how much work a system completes in a given period.

Example:

```text
DATABASE A
100 queries per second

DATABASE B
500 queries per second
```

Database B has higher throughput in this example.

However, throughput alone does not prove that B is better.

We must also consider latency, correctness, resource consumption and workload characteristics.

## 7.3 Important performance metrics

| Metric | Meaning |
|---|---|
| Latency | Time taken by an operation |
| Throughput | Operations completed per unit time |
| QPS | Queries per second |
| TPS | Transactions per second |
| CPU usage | Processor consumption |
| Memory usage | RAM consumption |
| Disk I/O | Storage read/write activity |
| Connection count | Active database connections |
| Lock wait | Time spent waiting for locks |
| Error rate | Proportion of failed operations |

## 7.4 Understand percentiles

Imagine measuring 1,000 API requests.

Their response times are different.

The average might be 100 ms, but a small group of users might experience 2-second delays.

This is why engineers inspect percentiles.

| Metric | Meaning |
|---|---|
| p50 | Median latency |
| p90 | 90% of requests finish within this latency |
| p95 | 95% finish within this latency |
| p99 | 99% finish within this latency |

A high p99 may indicate that some users experience very slow responses even when the average looks acceptable.

---

# 8. Query Optimisation — Understand Before You Change Anything 🔬

Never blindly add indexes or rewrite SQL.

First investigate.

## 8.1 EXPLAIN

Consider:

```sql
SELECT *
FROM students
WHERE department_id = 1;
```

Inspect:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 1;
```

MySQL displays information about its chosen execution plan.

Important columns may include:

| Column | Meaning |
|---|---|
| id | Query block identifier |
| select_type | Query block type |
| table | Table being accessed |
| type | Access method |
| possible_keys | Potential indexes |
| key | Selected index |
| rows | Estimated rows examined |
| filtered | Estimated percentage surviving conditions |
| Extra | Additional execution information |

## 8.2 Understand access types

Some commonly encountered access types:

| Access type | General interpretation |
|---|---|
| system | Very small system table access |
| const | At most one matching row through a constant lookup |
| eq_ref | One matching row for each preceding row using a unique key |
| ref | Nonunique index lookup |
| range | Index range access |
| index | Index scan |
| ALL | Full table scan |

A full table scan is not automatically bad.

If a table contains 10 rows, scanning all 10 rows may be cheaper than using an index.

**The objective is not to eliminate every table scan. The objective is to select an efficient access strategy for the workload.** 🧠

## 8.3 Create an index

```sql
CREATE INDEX idx_students_department
ON students(department_id);
```

Now inspect the query plan again:

```sql
EXPLAIN
SELECT
    student_id,
    student_name
FROM students
WHERE department_id = 1;
```

Compare the plans.

The optimizer may choose the new index, but this is not guaranteed.

Its decision depends on table size, selectivity, statistics and estimated costs.

## 8.4 Composite indexes

Suppose the query is:

```sql
SELECT *
FROM students
WHERE department_id = 1
AND admission_year = 2024;
```

A composite index may help:

```sql
CREATE INDEX idx_department_admission
ON students(department_id, admission_year);
```

The index order matters.

For a composite index:

```text
(department_id, admission_year)
```

The leftmost-prefix principle means it can support lookups using:

```text
department_id
department_id + admission_year
```

It is not generally equivalent to an index beginning with admission_year.

## 8.5 Covering indexes

An index is covering for a query when it contains all columns needed to satisfy that query, allowing MySQL to avoid fetching additional table records in suitable execution plans.

Example:

```sql
CREATE INDEX idx_student_department_name
ON students(department_id, student_name);
```

Query:

```sql
SELECT student_name
FROM students
WHERE department_id = 1;
```

The index may cover this query.

## 8.6 Index costs

Indexes are not free.

They consume:

- Storage space.
- Memory when cached.
- CPU during maintenance.
- Additional work during INSERT, UPDATE and DELETE.

Too many indexes can reduce write performance.

### Engineering decision

Create indexes based on real workload patterns, not because an index sounds impressive.

---

# 9. Slow Query Investigation — Become a Database Detective 🕵️

Suppose a reporting query takes 10 seconds.

What should you do?

Do not immediately blame MySQL.

Follow a structured investigation.

## 9.1 Investigation workflow

```text
          SLOW QUERY
              |
              v
       REPRODUCE ISSUE
              |
              v
        IDENTIFY QUERY
              |
              v
       RUN EXPLAIN
              |
              v
    INSPECT INDEXES AND DATA
              |
              v
     CHECK LOCKS AND WAITS
              |
              v
     MEASURE ACTUAL EXECUTION
              |
              v
       APPLY IMPROVEMENT
              |
              v
        VERIFY RESULTS
```

## 9.2 Slow query log

MySQL provides a slow query log to record queries that exceed configured execution-time criteria.

Inspect settings:

```sql
SHOW VARIABLES LIKE 'slow_query_log';
```

```sql
SHOW VARIABLES LIKE 'long_query_time';
```

Enable for the current server runtime, where permitted:

```sql
SET GLOBAL slow_query_log = ON;
```

Configure a threshold:

```sql
SET GLOBAL long_query_time = 1;
```

This sets a one-second threshold for qualifying slow queries.

⚠️ Global variable changes may not survive a restart unless configured persistently.

Check the actual slow log file location:

```sql
SHOW VARIABLES LIKE 'slow_query_log_file';
```

## 9.3 Performance Schema

Performance Schema provides instrumentation for observing server activity.

It can help investigate:

- Statement execution.
- Wait events.
- Locks.
- Connections.
- Stage activity.
- Resource behaviour.

Check whether it is enabled:

```sql
SHOW VARIABLES LIKE 'performance_schema';
```

Example statement summary:

```sql
SELECT
    DIGEST_TEXT,
    COUNT_STAR,
    AVG_TIMER_WAIT,
    SUM_ROWS_EXAMINED

FROM performance_schema.events_statements_summary_by_digest

ORDER BY SUM_TIMER_WAIT DESC

LIMIT 10;
```

This can help identify expensive statement patterns.

Actual availability and collected information depend on server configuration and instrumentation settings.

---

# 10. Benchmarking — Measure Instead of Guessing 📏

Imagine you claim:

"My new index made the query 10 times faster."

How do you prove it?

You need measurements.

Benchmarking is the controlled measurement of system behaviour under a defined workload.

## 10.1 Basic benchmark process

```text
DEFINE WORKLOAD
      |
      v
PREPARE TEST DATA
      |
      v
ESTABLISH BASELINE
      |
      v
RUN BASELINE TEST
      |
      v
CHANGE ONE VARIABLE
      |
      v
RUN TEST AGAIN
      |
      v
COMPARE RESULTS
      |
      v
DOCUMENT FINDINGS
```

## 10.2 Important benchmark rules

1. Use representative data.
2. Use a repeatable workload.
3. Record hardware and software configuration.
4. Measure multiple runs.
5. Separate cold-cache and warm-cache experiments where relevant.
6. Measure latency percentiles.
7. Monitor CPU, memory and disk I/O.
8. Avoid changing many variables simultaneously.
9. Verify query results remain correct.

## 10.3 Useful benchmark tools

### mysqlslap

MySQL provides a benchmarking utility called `mysqlslap`.

Example:

```bash
mysqlslap \
  --host=127.0.0.1 \
  --user=benchmark_user \
  --password \
  --concurrency=10 \
  --iterations=3 \
  --number-of-queries=100 \
  --create-schema=university_db \
  --query="SELECT * FROM students WHERE department_id = 1"
```

This is a basic demonstration, not a complete production benchmark.

### sysbench

`sysbench` can generate database workloads and measure system behaviour.

Official project: [sysbench GitHub repository](https://github.com/akopytov/sysbench?utm_source=chatgpt.com)

### Performance testing caution

A benchmark result is meaningful only in the context of:

- Hardware.
- MySQL version.
- Configuration.
- Dataset size.
- Cache state.
- Concurrency.
- Query mix.
- Network conditions.

Never present an isolated benchmark number as universal truth.

---

# 11. Backup — Protect Data Before Something Goes Wrong 🛡️

Now comes one of the most important database responsibilities.

Imagine that your university database contains:

- 20,000 student records.
- 2,000 course records.
- Examination results.
- Attendance history.
- Payment records.

A developer accidentally drops an important table.

What happens?

Without a backup or another recovery mechanism, your data may be permanently lost.

A backup is a recoverable copy of data or database state.

## 11.1 Why backups matter

Data loss can happen because of:

- Accidental deletion.
- Application bugs.
- Hardware failure.
- Filesystem corruption.
- Ransomware.
- Human error.
- Failed upgrades.
- Infrastructure incidents.

A reliable database system must plan for these failures.

## 11.2 Backup categories

| Backup type | Meaning |
|---|---|
| Logical backup | Exports database objects and data as logical statements or records |
| Physical backup | Copies database storage files or physical representations |
| Full backup | Captures the complete selected backup scope |
| Incremental backup | Captures changes since an appropriate previous backup |
| Differential backup | Captures changes since the last full backup in backup systems that support this model |

Important: these categories describe different backup dimensions and methods. A logical backup can be full or selective, while physical backup strategies can be full or incremental.

## 11.3 Logical backup with mysqldump

`mysqldump` is a commonly used MySQL logical backup utility.

Backup a database:

```bash
mysqldump \
  -u backup_user \
  -p \
  university_db \
  > university_db_backup.sql
```

It exports SQL statements that can be used to recreate database objects and data.

## 11.4 Backup a specific table

```bash
mysqldump \
  -u backup_user \
  -p \
  university_db \
  students \
  > students_backup.sql
```

## 11.5 Backup all databases

```bash
mysqldump \
  -u backup_user \
  -p \
  --all-databases \
  > all_databases_backup.sql
```

This may require elevated privileges and appropriate consideration of system databases.

## 11.6 Restore a logical backup

Create or select the destination database:

```sql
CREATE DATABASE university_db_restore;
```

Restore:

```bash
mysql \
  -u restore_user \
  -p \
  university_db_restore \
  < university_db_backup.sql
```

Important: the dump file must contain compatible statements for the restore destination. Inspect the dump before using this command in an existing environment.

## 11.7 Consistent logical backups

For transactional InnoDB tables, `mysqldump` commonly uses:

```bash
mysqldump \
  -u backup_user \
  -p \
  --single-transaction \
  university_db \
  > university_db_consistent.sql
```

This requests a consistent transactional snapshot without locking all InnoDB tables for the duration of the dump.

However:

- It does not guarantee a consistent snapshot for nontransactional tables.
- Concurrent DDL operations can interfere with consistency.
- Long-running dumps may affect undo-history retention and operational load.

Plan accordingly.

## 11.8 Physical backup

Physical backup preserves database files or storage-level representations.

It can be useful for larger databases and recovery workflows.

Examples of tools and approaches include:

- MySQL Enterprise Backup.
- Percona XtraBackup for supported MySQL-compatible environments.
- Storage snapshots when coordinated correctly with database consistency requirements.

Physical backups are version-sensitive and require careful handling of database files, redo logs and backup metadata.

Never copy a live database directory casually and assume that the result is a valid backup.

---

# 12. Backup Strategy — How Often Should We Back Up? 📅

A backup strategy must consider two important concepts:

## 12.1 RPO — Recovery Point Objective

RPO asks:

**How much data loss can the business tolerate?**

Suppose the database is backed up every 24 hours.

If the database fails just before the next backup, some recent data may be lost.

The RPO may be up to approximately 24 hours for that backup schedule, depending on the recovery mechanism.

## 12.2 RTO — Recovery Time Objective

RTO asks:

**How long can the business tolerate the service being unavailable?**

Suppose recovery takes 3 hours.

Then the system's recovery time is approximately 3 hours.

### Visual comparison

```text
              FAILURE
                 |
       +---------+---------+
       |                   |
       v                   v
      RPO                 RTO
       |                   |
 How much data       How long can
 can we lose?        we be offline?
```

## 12.3 Example backup plan

For a small university application, an illustrative policy might be:

| Activity | Example schedule |
|---|---|
| Logical backup | Daily |
| Backup verification | After each backup |
| Restore test | Weekly |
| Off-site backup copy | Daily |
| Backup retention | 30 days |
| Recovery exercise | Monthly |

These are example values, not universal recommendations.

Your actual schedule must follow business requirements, database size, recovery capabilities and available infrastructure.

## 12.4 The 3-2-1 backup principle

A popular data-protection strategy:

- 3 copies of important data.
- 2 different storage media or storage systems.
- 1 copy off-site.

```text
            ORIGINAL DATA
                 |
        +--------+--------+
        |                 |
        v                 v
   LOCAL BACKUP       SECOND COPY
        |                 |
        v                 v
   DIFFERENT          OFF-SITE
   STORAGE            STORAGE
```

This reduces the risk of losing every copy in one incident.

For critical systems, consider immutable or otherwise protected backup copies to reduce ransomware and accidental-deletion risk.

---

# 13. Binary Logs — Understand How MySQL Records Changes 📜

MySQL binary logs are important for replication and point-in-time recovery.

They record database changes in a format that can be replayed.

Depending on the binary logging format, events represent statements or row changes.

## 13.1 Why binary logs matter

Imagine:

```text
10:00 AM  Full backup
11:00 AM  Student registered
12:00 PM  Marks updated
01:00 PM  Payment recorded
02:00 PM  Accidental deletion
```

A backup from 10:00 AM does not contain the later operations.

Binary logs can help replay changes after the backup to reach a desired point before the accidental deletion.

## 13.2 Inspect binary logging

```sql
SHOW VARIABLES LIKE 'log_bin';
```

Inspect current binary log:

```sql
SHOW MASTER STATUS;
```

Depending on the MySQL release, newer terminology and commands may be available, so check your version's documentation.

List binary logs:

```sql
SHOW BINARY LOGS;
```

## 13.3 Binary log formats

| Format | General idea |
|---|---|
| STATEMENT | Logs SQL statements |
| ROW | Logs row-level changes |
| MIXED | Uses a combination of formats |

ROW-based logging is commonly used in modern MySQL configurations.

The choice affects replication behaviour, log volume and determinism.

## 13.4 Inspect binary log events

```bash
mysqlbinlog binlog.000001
```

This utility can display the contents of a binary log.

Use the correct binary log file and version-compatible utility.

---

# 14. Point-in-Time Recovery — Recover to a Specific Moment ⏱️

Point-in-time recovery, or PITR, uses a suitable backup plus subsequent binary log events to restore data to a selected time or position.

Imagine:

```text
10:00  Backup
11:00  INSERT student
12:00  UPDATE marks
13:00  DELETE students
14:00  Failure discovered
```

You want to restore the database to 12:59, before the deletion.

The recovery process is conceptually:

```text
FULL BACKUP
     |
     v
RESTORE BACKUP
     |
     v
REPLAY BINARY LOGS
     |
     v
STOP BEFORE BAD OPERATION
     |
     v
VERIFY DATABASE
     |
     v
RETURN TO SERVICE
```

## 14.1 Example command concept

After restoring the base backup, binary log events can be replayed using `mysqlbinlog`.

A simplified example:

```bash
mysqlbinlog \
  --stop-datetime="2026-12-20 12:59:59" \
  binlog.000001 \
  | mysql -u restore_user -p
```

⚠️ This command is illustrative.

Real recovery may involve multiple binary log files, correct event ordering, GTIDs, transaction boundaries, time-zone considerations and avoiding accidental replay of unwanted operations.

Do not experiment on your only backup.

## 14.2 Recovery verification

After restoration:

```sql
SELECT COUNT(*) FROM students;
```

```sql
SELECT *
FROM students
ORDER BY student_id;
```

Also verify:

- Foreign key relationships.
- Important business records.
- Expected transaction results.
- Application connectivity.
- Data consistency.
- Recovery target time.

**A backup is not proven useful until restoration has been tested.** 🧠

---

# 15. Replication — Maintain Data Across Multiple MySQL Servers 🌐

Imagine that your university application becomes popular.

Thousands of students access it simultaneously.

One database server may become a bottleneck.

Replication allows database changes to be copied from one MySQL server to another.

## 15.1 Basic replication architecture

```text
               APPLICATION
                    |
                    v
              PRIMARY SERVER
                    |
             Binary Log Events
                    |
                    v
              REPLICA SERVER
                    |
                    v
            REPLICA DATA COPY
```

A primary server handles the source-side changes.

A replica receives and applies replicated changes.

## 15.2 Why use replication?

Common reasons:

- Read scaling.
- Additional copies of data.
- Reporting workloads.
- Disaster-recovery support.
- Geographic distribution in appropriate architectures.

Replication alone does not automatically provide complete disaster recovery.

You still need backups, recovery procedures and operational testing.

## 15.3 Replication terminology

| Term | Meaning |
|---|---|
| Source | Server from which changes are replicated |
| Replica | Server that receives and applies changes |
| Binary log | Records source-side changes |
| Relay log | Stores replication events received by a replica |
| Replication channel | Logical replication connection |
| GTID | Global Transaction Identifier |
| Replication lag | Delay between source changes and replica application |

## 15.4 GTID

GTID means Global Transaction Identifier.

It provides an identifier for a transaction in a replication topology.

A GTID can help MySQL track which transactions have been executed.

Conceptually:

```text
TRANSACTION A
      |
      v
GTID IDENTIFIER
      |
      v
REPLICATED TO REPLICA
      |
      v
REPLICA TRACKS EXECUTION
```

GTID-based replication can simplify some replication administration and failover operations.

## 15.5 Replication lag

Imagine:

```text
PRIMARY:
Transaction 100 committed.

REPLICA:
Transaction 98 applied.
```

The replica is behind.

This delay is replication lag.

It can happen because of:

- Network delay.
- Replica CPU limitations.
- Disk I/O limitations.
- Large transactions.
- Single-threaded or insufficient parallel apply capacity.
- Workload differences.

## 15.6 Read scaling

A common architecture:

```text
             APPLICATION
                  |
          +-------+-------+
          |               |
          v               v
       WRITES           READS
          |               |
          v               v
       PRIMARY          REPLICA
```

However, this introduces a consistency consideration.

If an application writes to the primary and immediately reads from a lagging replica, it may not see its own recent update.

Applications must handle read-after-write consistency requirements.

## 15.7 Replication is not a backup

This is extremely important.

Imagine an accidental deletion on the primary.

The deletion may also be replicated to the replica.

```text
PRIMARY
DELETE IMPORTANT DATA
       |
       v
REPLICATION
       |
       v
REPLICA
DELETE IMPORTANT DATA
```

Both servers can now contain the same mistake.

Replication improves data availability and distribution, but it does not replace independent backups.

---

# 16. High Availability — Reduce Service Downtime 🛡️

High availability, or HA, aims to keep a service operational despite certain failures.

A single database server creates a single point of failure.

```text
          APPLICATION
               |
               v
         ONE MYSQL SERVER
               |
               v
          SERVER FAILURE
               |
               v
         SERVICE UNAVAILABLE
```

An HA architecture attempts to reduce this risk.

## 16.1 Basic HA architecture

```text
              APPLICATION
                   |
                   v
             ROUTING LAYER
                   |
             +-----+-----+
             |           |
             v           v
          PRIMARY      REPLICA
             |           |
             +-----+-----+
                   |
             MONITORING
                   |
             FAILOVER LOGIC
```

## 16.2 What is failover?

Failover means moving service responsibility from a failed or unavailable component to another component.

Example:

```text
PRIMARY HEALTHY
       |
       v
PRIMARY FAILURE
       |
       v
FAILURE DETECTED
       |
       v
REPLICA ELIGIBLE?
       |
       v
PROMOTE REPLICA
       |
       v
UPDATE ROUTING
       |
       v
APPLICATION RESUMES
```

This is a conceptual sequence.

Real failover requires safeguards against:

- Data loss.
- Split-brain conditions.
- Incorrect promotion.
- Stale replicas.
- Old-primary rejoining.
- Routing inconsistency.

## 16.3 MySQL HA options

Depending on requirements, MySQL environments may use:

- Traditional source-replica replication.
- Group Replication.
- InnoDB Cluster.
- MySQL Router.
- Managed database services with HA features.

Official documentation: [MySQL InnoDB Cluster documentation](https://dev.mysql.com/doc/mysql-shell/8.4/en/mysql-innodb-cluster.html?utm_source=chatgpt.com)

For L2, understand the architecture and basic replication concepts.

Detailed failover engineering belongs to L5.

---

# 17. Database Security — Protect the Data 🔐

A database contains valuable information.

Security must be designed rather than added as an afterthought.

## 17.1 Authentication

Authentication answers:

**Who are you?**

Example:

```text
Username: app_user
Password: ********
```

## 17.2 Authorisation

Authorisation answers:

**What are you allowed to do?**

Example:

```sql
GRANT SELECT, INSERT, UPDATE
ON university_db.*
TO 'app_user'@'localhost';
```

The account can perform only the granted operations within the specified scope.

## 17.3 Least privilege

Give each account only the permissions it needs.

Example:

| Account | Required access |
|---|---|
| Application account | Required application CRUD operations |
| Reporting account | SELECT on reporting data |
| Migration account | Controlled schema changes |
| Backup account | Required backup privileges |
| Administrator | Administrative operations |

Avoid using the root account inside normal application code.

## 17.4 TLS

TLS protects communication between the application and database server against eavesdropping and tampering when correctly configured and verified.

For remote database connections, configure TLS according to your deployment requirements.

## 17.5 Security checklist

- [ ] Use unique database accounts.
- [ ] Use strong authentication.
- [ ] Apply least privilege.
- [ ] Use TLS for network connections where appropriate.
- [ ] Protect database credentials.
- [ ] Restrict network access.
- [ ] Keep MySQL and dependencies updated.
- [ ] Review database privileges regularly.
- [ ] Protect backups.
- [ ] Monitor suspicious activity.

---

# 18. Deployment — Move MySQL Beyond Your Laptop 🚀

Until now, you have mainly worked with a local database.

Production deployment introduces additional responsibilities.

## 18.1 Development vs production

| Development | Production |
|---|---|
| Local machine | Real infrastructure |
| Test data | Real user data |
| Relaxed configuration | Controlled configuration |
| Debug output | Controlled logging |
| Experimental changes | Reviewed migrations |
| Manual testing | Automated verification |
| Local credentials | Managed secrets |
| Temporary backups | Defined recovery strategy |

Never treat production like a playground.

## 18.2 Deployment architecture

```text
               USERS
                 |
                 v
             INTERNET
                 |
                 v
             BACKEND API
                 |
                 v
           PRIVATE NETWORK
                 |
                 v
             MYSQL DB
                 |
         +-------+-------+
         |               |
         v               v
      BACKUPS         MONITORING
```

The database should generally not be exposed directly to the public internet without a carefully justified and secured architecture.

## 18.3 Environment variables

Do not hardcode credentials.

Unsafe:

```python
password = "my_database_password"
```

Better:

```python
import os

DB_PASSWORD = os.environ["DB_PASSWORD"]
```

Example environment configuration:

```env
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=app_user
DB_NAME=university_db
DB_PASSWORD=replace_with_secure_secret
```

Never commit real secrets to GitHub.

Add local environment files to `.gitignore`.

## 18.4 Production readiness checklist

Before deployment:

- Verify schema.
- Verify migrations.
- Verify database accounts.
- Verify network restrictions.
- Verify TLS requirements.
- Verify backup jobs.
- Verify restoration procedures.
- Verify monitoring.
- Verify connection limits.
- Verify application configuration.
- Verify failure handling.
- Verify database version compatibility.

---

# 19. Docker — Run MySQL in a Controlled Environment 🐳

Docker can help create repeatable development and testing environments.

## 19.1 Why Docker?

Without containers:

```text
Developer A:
MySQL version 8.x

Developer B:
Different MySQL version

Testing:
Unexpected differences
```

With a controlled container configuration:

```text
DEVELOPER A
     |
     v
MYSQL CONTAINER CONFIG
     |
     v
DEVELOPER B
     |
     v
MORE REPRODUCIBLE ENVIRONMENT
```

Docker does not make environments automatically identical, but version-pinned images and controlled configuration improve reproducibility.

## 19.2 Example Docker command

```bash
docker run \
  --name mysql-lab \
  -e MYSQL_ROOT_PASSWORD=change_this_password \
  -e MYSQL_DATABASE=university_db \
  -p 127.0.0.1:3306:3306 \
  -v mysql-lab-data:/var/lib/mysql \
  -d mysql:8.4
```

This creates a MySQL 8.4 container and stores database files in a named volume.

⚠️ This is a local development example.

Do not use the demonstration password in a real deployment.

Binding to `127.0.0.1` restricts the published port to local host access in the usual Docker setup.

## 19.3 Connect to the container

```bash
docker exec -it mysql-lab mysql -uroot -p
```

## 19.4 Inspect container

```bash
docker ps
```

Inspect logs:

```bash
docker logs mysql-lab
```

Stop:

```bash
docker stop mysql-lab
```

Start:

```bash
docker start mysql-lab
```

## 19.5 Important storage concept

A container and its database data are different things.

```text
MYSQL CONTAINER
      |
      v
MYSQL SERVER PROCESS
      |
      v
NAMED VOLUME
      |
      v
PERSISTENT DATABASE FILES
```

Removing a container does not necessarily remove a named volume.

However, deleting the volume can permanently delete the stored database data.

Always understand which storage layer contains your data.

---

# 20. Docker Compose — Manage the Application and Database Together 🧩

A real application usually contains more than one service.

For example:

- Backend API.
- MySQL.
- Optional cache.
- Monitoring components.

Docker Compose helps define and run these services together.

Example `compose.yaml`:

```yaml
services:
  mysql:
    image: mysql:8.4
    container_name: university-mysql

    environment:
      MYSQL_ROOT_PASSWORD: ${MYSQL_ROOT_PASSWORD}
      MYSQL_DATABASE: university_db
      MYSQL_USER: app_user
      MYSQL_PASSWORD: ${MYSQL_APP_PASSWORD}

    ports:
      - "127.0.0.1:3306:3306"

    volumes:
      - mysql_data:/var/lib/mysql

    healthcheck:
      test:
        [
          "CMD",
          "mysqladmin",
          "ping",
          "-h",
          "127.0.0.1",
          "-uroot",
          "-p${MYSQL_ROOT_PASSWORD}"
        ]

      interval: 10s
      timeout: 5s
      retries: 10

volumes:
  mysql_data:
```

Create a `.env` file locally:

```env
MYSQL_ROOT_PASSWORD=replace_with_secure_root_password
MYSQL_APP_PASSWORD=replace_with_secure_app_password
```

Start:

```bash
docker compose up -d
```

Check:

```bash
docker compose ps
```

View logs:

```bash
docker compose logs mysql
```

Stop:

```bash
docker compose down
```

The named volume remains unless you explicitly remove it.

⚠️ `docker compose down -v` removes declared named volumes and can delete database data. Never execute it casually.

### Important production note

This Compose configuration is a development-oriented example, not a complete production security design.

Production systems need carefully managed secrets, network policies, TLS, backup automation, resource limits, monitoring and tested recovery procedures.

---

# 21. Database Monitoring — Observe What Is Happening 👀

Imagine driving a car without a speedometer, fuel gauge or warning lights.

You might reach your destination, but you would have no idea when something was going wrong.

Database monitoring provides similar visibility.

## 21.1 What should we monitor?

| Area | Examples |
|---|---|
| Availability | Is the database responding? |
| Connections | Current and maximum connections |
| Query performance | Slow statements and latency |
| CPU | Processor utilisation |
| Memory | Buffer pool and system memory |
| Disk | Available space and I/O |
| Locks | Lock waits and deadlocks |
| Replication | Replica lag and errors |
| Backups | Last successful backup |
| Errors | Database and application failures |

## 21.2 Inspect connections

```sql
SHOW STATUS LIKE 'Threads_connected';
```

Inspect maximum configured connections:

```sql
SHOW VARIABLES LIKE 'max_connections';
```

Inspect active sessions:

```sql
SHOW FULL PROCESSLIST;
```

## 21.3 Inspect InnoDB status

```sql
SHOW ENGINE INNODB STATUS;
```

This provides information about:

- Transactions.
- Deadlocks.
- Lock waits.
- Buffer pool.
- I/O.
- Other InnoDB internals.

## 21.4 Inspect database size

Example query:

```sql
SELECT
    table_schema,
    SUM(data_length + index_length) AS total_bytes

FROM information_schema.tables

WHERE table_schema = 'university_db'

GROUP BY table_schema;
```

This reports estimated table data and index storage sizes from metadata.

It is not a complete measurement of every storage file, log or filesystem allocation.

## 21.5 Monitoring tools

Examples:

- MySQL Performance Schema.
- MySQL Enterprise Monitor.
- Prometheus with a MySQL exporter.
- Grafana.
- Cloud provider monitoring services.

Monitoring should lead to actionable alerts rather than overwhelming engineers with meaningless notifications.

---

# 22. Capacity Planning — Will the Database Handle Future Growth? 📈

Imagine your application starts with 100 students.

A year later:

- 50,000 students.
- 10,000 courses and course instances.
- Millions of marks and activity records.
- Hundreds of simultaneous users.

Will your original database configuration still be sufficient?

This is a capacity-planning problem.

## 22.1 What is capacity planning?

Capacity planning estimates the resources needed to support expected workload growth.

Important resources:

- CPU.
- RAM.
- Disk.
- Network.
- Connections.
- IOPS.
- Database storage.
- Backup storage.

## 22.2 Example growth estimation

Suppose your database currently stores 100,000 student records.

Average logical storage per record is estimated at 2 KB.

Approximate logical data:

```text
100,000 × 2 KB

= 200,000 KB

≈ 200 MB
```

If records grow to 1,000,000:

```text
1,000,000 × 2 KB

= 2,000,000 KB

≈ 2 GB
```

This is a simplified estimate.

Real storage also includes:

- Indexes.
- Page overhead.
- Record metadata.
- Undo and redo.
- Binary logs.
- Temporary data.
- Fragmentation and free space.

## 22.3 Monitor trends

Do not wait until disk space reaches 100%.

Observe:

- Daily storage growth.
- Peak connection count.
- Query latency trends.
- CPU utilisation.
- Backup duration.
- Replication lag.
- Workload growth.

Capacity planning is about identifying future bottlenecks before they become incidents.

---

# 23. Common Production Failures — Learn to Think Like an Engineer 🚨

## Scenario 1 — Too many connections

Problem:

```text
Too many connections
```

Possible causes:

- Application connection leak.
- Connection pool misconfiguration.
- Sudden traffic increase.
- Long-running sessions.
- Too-low connection limit.

Investigation:

```sql
SHOW FULL PROCESSLIST;
```

```sql
SHOW STATUS LIKE 'Threads_connected';
```

Solutions may include:

- Fixing connection leaks.
- Proper connection pooling.
- Setting appropriate timeouts.
- Adjusting limits after capacity analysis.

Do not blindly increase `max_connections`; each connection consumes resources.

## Scenario 2 — Database disk full

Symptoms:

- Failed writes.
- Database errors.
- Replication issues.
- Backup failures.

Investigate:

- Data directory usage.
- Binary log growth.
- Temporary files.
- Backup storage.
- System filesystem capacity.

Never delete database files manually to free space.

Use controlled database-aware cleanup procedures.

## Scenario 3 — Slow queries

Investigate:

- Query plans.
- Indexes.
- Table statistics.
- Lock waits.
- Data volume.
- Resource saturation.

## Scenario 4 — Failed backup

Possible causes:

- Insufficient disk space.
- Incorrect privileges.
- Broken backup script.
- Network failure.
- Storage service failure.

Solution:

- Alert on failure.
- Verify backup completion.
- Test restoration.
- Maintain independent backup copies.

## Scenario 5 — Replication failure

Possible causes:

- Network interruption.
- Authentication problem.
- Missing required data.
- Replication configuration issue.
- SQL apply error.

Do not blindly skip replication errors.

Investigate the actual cause and understand the consistency implications before changing replication state.

---

# 24. Incident Response — What Should an Engineer Do During a Database Failure? 🧯

A production incident is not the right time to invent a random troubleshooting process.

Use a repeatable method.

## 24.1 Incident response lifecycle

```text
           INCIDENT
               |
               v
          DETECTION
               |
               v
          ASSESSMENT
               |
               v
       CONTAINMENT / MITIGATION
               |
               v
          INVESTIGATION
               |
               v
           RECOVERY
               |
               v
          VERIFICATION
               |
               v
         POSTMORTEM
```

## 24.2 Example incident

Situation:

Your university application cannot retrieve student records.

### Step 1 — Confirm the issue

Check:

- Is MySQL running?
- Is the backend running?
- Can the backend connect?
- Are database errors being logged?

### Step 2 — Inspect the database

```sql
SELECT 1;
```

Check connections:

```sql
SHOW STATUS LIKE 'Threads_connected';
```

Check server sessions:

```sql
SHOW FULL PROCESSLIST;
```

### Step 3 — Check system resources

Inspect:

- CPU.
- Memory.
- Disk.
- Network.
- Database logs.

### Step 4 — Identify the cause

Do not assume the database is responsible.

The problem may be:

- Application configuration.
- Network failure.
- Authentication.
- Connection exhaustion.
- Database crash.
- Storage failure.

### Step 5 — Restore service safely

Apply a verified fix or recovery procedure.

### Step 6 — Verify

Check:

- Database connectivity.
- Critical queries.
- Application workflows.
- Data integrity.
- Error rates.

### Step 7 — Document

Write a postmortem explaining:

- What happened.
- What users experienced.
- Root cause.
- Resolution.
- Preventive actions.

The goal is learning and prevention, not blaming individuals.

---

# 25. Final Capstone — Build a Production-Ready Academic Database System 🏗️

Now we combine everything from MySQL L2.

Your final project:

**DHritii Academic Database Infrastructure**

This is not just a CRUD application.

It is a database engineering project.

## 25.1 Project objective

Build a MySQL-backed academic system with:

- Student management.
- Department management.
- Course management.
- Enrolment.
- Marks and grades.
- Reporting.
- Database tests.
- Performance investigation.
- Backup and restore.
- Monitoring.
- Deployment configuration.

## 25.2 Final architecture

```text
                   USERS
                     |
                     v
                FRONTEND
                     |
                     v
                 BACKEND
                     |
             +-------+-------+
             |               |
             v               v
          SERVICES        VALIDATION
             |               |
             +-------+-------+
                     |
                     v
                REPOSITORY
                     |
                     v
              MYSQL CONNECTION
                     |
                     v
                MYSQL PRIMARY
                     |
          +----------+----------+
          |                     |
          v                     v
       BACKUP                REPLICA
          |                     |
          v                     v
       RECOVERY              READS
                     |
                     v
                 MONITORING
```

This is a learning architecture, not a mandatory topology for every deployment.

## 25.3 Required modules

### Module A — Database foundation

- Create database.
- Create tables.
- Define keys.
- Define constraints.
- Create indexes.
- Add seed data.

### Module B — Backend integration

- Configure database driver.
- Use parameterised queries.
- Implement CRUD.
- Implement transactions.
- Handle errors.
- Use connection pooling.

### Module C — Automated testing

- Test schema.
- Test CRUD.
- Test constraints.
- Test transactions.
- Test application integration.
- Test invalid inputs.

### Module D — Performance

- Inspect EXPLAIN.
- Identify inefficient queries.
- Create justified indexes.
- Measure query latency.
- Benchmark representative workloads.

### Module E — Data protection

- Create logical backup.
- Restore backup.
- Verify restored data.
- Document RPO and RTO.
- Understand binary logs and PITR.

### Module F — Replication awareness

- Understand source-replica architecture.
- Understand GTID.
- Inspect replication status in a suitable lab.
- Understand replication lag.
- Explain why replication is not backup.

### Module G — Deployment

- Create Docker environment.
- Configure application variables.
- Protect credentials.
- Configure persistence.
- Verify connectivity.
- Document deployment.

### Module H — Operations

- Monitor connections.
- Inspect query performance.
- Inspect InnoDB status.
- Review errors.
- Document incident response.

---

# 26. Suggested Project Repository Structure 📁

```text
dhritii-academic-database/
│
├── backend/
│   ├── app/
│   │   ├── api/
│   │   ├── services/
│   │   ├── repositories/
│   │   ├── models/
│   │   └── database/
│   │
│   ├── tests/
│   │   ├── test_students.py
│   │   ├── test_courses.py
│   │   ├── test_enrollments.py
│   │   ├── test_transactions.py
│   │   └── test_database_integrity.py
│   │
│   └── requirements.txt
│
├── database/
│   ├── schema/
│   ├── migrations/
│   ├── seed/
│   ├── queries/
│   ├── routines/
│   └── reports/
│
├── backup/
│   ├── scripts/
│   └── documentation/
│
├── deployment/
│   ├── compose.yaml
│   └── configuration/
│
├── monitoring/
│   └── database-monitoring.md
│
├── docs/
│   ├── architecture.md
│   ├── database-design.md
│   ├── backup-recovery-plan.md
│   ├── deployment-guide.md
│   └── incident-response.md
│
└── README.md
```

---

# 27. Practical Laboratory Exercises 🧪

Complete these in your own environment.

## Lab 1 — Database integrity

1. Create a test database.
2. Create tables with primary keys.
3. Add foreign keys.
4. Add UNIQUE constraints.
5. Add CHECK constraints.
6. Attempt invalid insertions.
7. Record expected and actual results.

## Lab 2 — Automated testing

1. Install pytest.
2. Create database test fixtures.
3. Test student insertion.
4. Test student retrieval.
5. Test duplicate email rejection.
6. Test invalid department references.
7. Test transaction rollback.

## Lab 3 — Performance analysis

1. Insert representative test data.
2. Run a filtering query.
3. Record the initial execution plan.
4. Create a justified index.
5. Run the query again.
6. Compare the execution plans.
7. Record measured results.

Do not invent performance improvements if your test does not show them.

## Lab 4 — Backup and restore

1. Create a logical backup.
2. Verify the dump file exists.
3. Create a separate restore database.
4. Restore the backup.
5. Compare record counts.
6. Verify important relationships.
7. Document the recovery procedure.

## Lab 5 — Docker deployment

1. Install Docker.
2. Create the MySQL container.
3. Create a persistent volume.
4. Connect using a MySQL client.
5. Create the university database.
6. Restart the container.
7. Verify that the database remains available.

## Lab 6 — Monitoring

1. Inspect active connections.
2. Inspect process list.
3. Inspect database size.
4. Inspect InnoDB status.
5. Inspect slow query configuration.
6. Document findings.

---

# 28. AKTU Semester Examination Preparation 🎓

## Short-answer questions

1. Define database testing.
2. What is data integrity?
3. What is a database migration?
4. Define query latency.
5. What is throughput?
6. What is database backup?
7. Differentiate logical and physical backup.
8. Define point-in-time recovery.
9. What is database replication?
10. Define replication lag.
11. What is high availability?
12. What is failover?
13. Define RPO and RTO.
14. What is connection pooling?
15. What is database monitoring?

## Long-answer questions

1. Explain different types of database testing.
2. Explain the importance of database constraints in data integrity.
3. Explain database migration and its lifecycle.
4. Explain query performance metrics.
5. Explain EXPLAIN and its importance in query optimisation.
6. Explain logical and physical database backups.
7. Explain point-in-time recovery using binary logs.
8. Explain MySQL source-replica replication.
9. Explain the difference between backup and replication.
10. Explain high availability and failover.
11. Explain database deployment using Docker.
12. Explain database monitoring and capacity planning.

## Practical SQL and administration questions

### Q1. Display current MySQL connections.

```sql
SHOW STATUS LIKE 'Threads_connected';
```

### Q2. Display the maximum connection limit.

```sql
SHOW VARIABLES LIKE 'max_connections';
```

### Q3. Inspect an execution plan.

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 1;
```

### Q4. Inspect InnoDB status.

```sql
SHOW ENGINE INNODB STATUS;
```

### Q5. Display database storage estimates.

```sql
SELECT
    table_name,
    data_length,
    index_length

FROM information_schema.tables

WHERE table_schema = 'university_db';
```

---

# 29. GATE-Oriented Concept Preparation 🧠

GATE preparation should focus on underlying concepts rather than memorising administration commands.

Important concepts:

| Topic | What to understand |
|---|---|
| ACID | Atomicity, consistency, isolation and durability |
| Transactions | COMMIT and ROLLBACK |
| Concurrency | Conflicting operations |
| Serializability | Correct concurrent execution |
| Indexing | Search and access efficiency |
| B+Trees | Ordered index structure |
| Query processing | Execution strategy |
| Relational algebra | Query representation |
| Integrity | Keys and constraints |
| Recovery | Restoring a consistent database state |
| Replication | Maintaining copies across servers |

## Conceptual question 1

Why is replication not a substitute for backup?

**Answer:** Replication may copy accidental or malicious changes to replicas. An independent backup provides a separate recovery point.

## Conceptual question 2

What is the difference between RPO and RTO?

**Answer:**

- RPO describes the acceptable amount of data loss measured in time.
- RTO describes the acceptable time required to restore service.

## Conceptual question 3

Why is EXPLAIN useful?

**Answer:** It helps inspect the execution plan selected by the database optimizer and understand access paths, joins and estimated work.

## Conceptual question 4

Why should backups be restored during testing?

**Answer:** A backup file existing on disk does not prove that it can be restored successfully or that the restored database is usable.

---

# 30. Common Engineering Mistakes — Learn Before Production Teaches You the Hard Way 😭

| Mistake | Consequence | Better practice |
|---|---|---|
| Never testing constraints | Invalid data | Automated integrity tests |
| Using production for experiments | Data loss | Separate test environment |
| Backing up without restoration tests | Unusable backup discovered too late | Regular restore exercises |
| Treating replication as backup | Accidental changes propagate | Independent backups |
| Adding every possible index | Slow writes and storage growth | Workload-driven indexing |
| Increasing connections blindly | Resource exhaustion | Diagnose connection behaviour |
| Committing credentials | Security compromise | Secret management |
| Ignoring slow queries | Performance degradation | Monitoring and EXPLAIN |
| Changing schemas manually | Environment inconsistency | Version-controlled migrations |
| Deleting database files manually | Data corruption | Database-aware operations |
| Ignoring replication lag | Stale reads | Monitor lag and consistency |
| No recovery documentation | Slow incident response | Tested runbooks |

---

# 31. MySQL L2 Final Assessment — Prove Your Engineering Skills 🏆

Reading all five modules is not the same as completing L2.

You must demonstrate working capabilities.

## Competency assessment

| Competency | Required evidence |
|---|---|
| Installation | Working MySQL environment |
| Administration | Users, roles and privileges configured |
| Schema implementation | Tables, keys and constraints created |
| SQL implementation | Working CRUD and advanced queries |
| Database programming | Procedures, functions and triggers |
| Application integration | Backend connected through parameterised queries |
| Testing | Automated tests passing |
| Performance | Query plans inspected and benchmark documented |
| Backup | Logical backup successfully generated |
| Recovery | Backup successfully restored |
| Replication | Architecture understood and basic lab completed where feasible |
| Deployment | Repeatable local deployment configuration |
| Monitoring | Basic operational checks documented |

## Assessment scoring

| Area | Weight |
|---|---:|
| Database implementation | 15% |
| SQL and database programming | 15% |
| Application integration | 15% |
| Testing and integrity | 15% |
| Performance investigation | 10% |
| Backup and recovery | 15% |
| Deployment and security | 10% |
| Documentation | 5% |
| **Total** | **100%** |

Suggested mastery threshold: 75%, with backup restoration and data-integrity tests treated as mandatory requirements regardless of total score.

## Final checklist

- [ ] MySQL installed and verified.
- [ ] Database and schema implemented.
- [ ] Database accounts configured securely.
- [ ] CRUD operations implemented.
- [ ] Advanced SQL queries implemented.
- [ ] Stored routines and triggers tested.
- [ ] Backend integration working.
- [ ] Parameterised queries used.
- [ ] Automated tests passing.
- [ ] Constraint violations tested.
- [ ] Query plans inspected.
- [ ] Performance measurements documented.
- [ ] Logical backup created.
- [ ] Backup restored successfully.
- [ ] RPO and RTO documented.
- [ ] Replication architecture understood.
- [ ] Docker environment configured.
- [ ] Monitoring checks documented.
- [ ] Project README and technical documentation completed.

---

# 32. What Have You Actually Learned? 🧠

Let's connect the entire MySQL L2 journey.

```text
              MYSQL L2
                  |
      +-----------+-----------+
      |           |           |
      v           v           v
   MODULE 01   MODULE 02   MODULE 03
  Environment  Admin       Schema
      |           |           |
      +-----------+-----------+
                  |
                  v
              MODULE 04
           SQL ENGINEERING
                  |
                  v
              MODULE 05
       RELIABILITY ENGINEERING
                  |
      +-----------+-----------+
      |           |           |
      v           v           v
    TESTING   PERFORMANCE   BACKUP
      |           |           |
      +-----------+-----------+
                  |
                  v
       RECOVERY + REPLICATION
                  |
                  v
              DEPLOYMENT
                  |
                  v
          WORKING DATABASE
             APPLICATION
```

You have moved through:

1. Understanding database architecture.
2. Implementing MySQL environments.
3. Administering users and permissions.
4. Building relational schemas.
5. Writing advanced SQL.
6. Integrating MySQL with applications.
7. Testing data integrity.
8. Investigating performance.
9. Protecting data through backups.
10. Practising recovery.
11. Understanding replication.
12. Preparing a deployment environment.

That is a meaningful foundation in database implementation engineering. 🚀

---

# 33. Bridge to MySQL L3 — Engineer 🔬

L2 taught you how to implement a working MySQL system.

L3 will ask a harder question:

**Can you investigate and solve problems when the database does not behave as expected?** 🧠

In L3, the emphasis moves from implementation to diagnosis, internal behaviour and engineering problem-solving.

The next level will investigate areas such as:

- MySQL storage internals.
- InnoDB architecture and page behaviour.
- Buffer pool internals.
- Redo and undo mechanisms.
- MVCC and transaction internals.
- Query optimizer behaviour.
- Index performance.
- Locking and deadlocks.
- Concurrency diagnosis.
- Failure analysis.
- Root-cause investigation.
- Performance engineering.

You will not merely learn which command to execute.

You will learn why a problem happens, how to reproduce it, how to gather evidence and how to design a reliable solution.

---

# 34. Final Message — L2 Complete 🎉

Remember this:

A beginner asks:

**"How do I create a database?"** 🧑‍💻

An implementation engineer asks:

**"How do I build an application that uses a database correctly, securely and reliably?"** 🔧

A database engineer goes further:

**"How do I understand the system's behaviour, identify its bottlenecks, recover from failures and improve its architecture?"** 🔬

That progression is what we are building.

**MySQL L2 — Implement: Learning curriculum complete.** 🎓

Practical mastery remains to be demonstrated through the implementation, testing, backup, restoration and deployment exercises.

**End of MySQL L2 — Module 05.** 🏁
