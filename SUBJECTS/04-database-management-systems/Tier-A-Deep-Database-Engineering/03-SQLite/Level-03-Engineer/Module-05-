# SQLite L3 — Engineer 🛠️
## Module 05 — Production Troubleshooting, Root-Cause Analysis and Engineering Capstone 🚨

**Suggested filename:** `05-production-troubleshooting-root-cause-analysis-and-engineering-capstone.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L3 — Engineer 🔬  
**Technology:** SQLite 🗄️

---

# 1. Welcome to the Database Incident Command Centre 🚨

Imagine you are working as a database engineer for a technology company. 🏢

Your company operates an application powered by SQLite.

One morning, the support team sends you this message:

```text
INCIDENT: DB-2026-014

Application: DHritii Desktop
Severity: High

Reported problems:
- Application startup is slow.
- Some requests fail with database locked errors.
- Local synchronisation is delayed.
- Database file size has increased.
- Users report delayed responses.

Status: Investigation required.
```

You open the application logs.

You discover:

```text
SQLITE_BUSY
SQLITE_BUSY
SQLITE_BUSY
```

You inspect the database directory:

```text
dhritii_local.db
dhritii_local.db-wal
dhritii_local.db-shm
```

The WAL file is larger than expected.

Now what?

Do you immediately run `VACUUM`?

Do you delete the WAL file?

Do you increase the busy timeout to 60 seconds?

Do you add more database connections?

**NO.** 😭

Those are possible actions, but you do not yet have evidence that any of them addresses the actual cause.

Professional troubleshooting starts with investigation, not random configuration changes.

## Our Mission 🎯

By the end of this module, you should be able to:

1. Understand production database incidents.
2. Classify database failures.
3. Collect useful diagnostic evidence.
4. Investigate slow queries.
5. Investigate database locking.
6. Investigate WAL growth.
7. Identify storage and integrity problems.
8. Perform root-cause analysis.
9. Design useful monitoring.
10. Document engineering incidents.
11. Build an integrated SQLite reliability toolkit.

This is the final module of SQLite L3.

---

# 2. What Is Production Troubleshooting? 🧠

Production troubleshooting means investigating an actual or simulated system problem to identify its cause and restore correct operation.

Imagine a car stops working.

A mechanic does not immediately replace the engine.

They inspect:

- Fuel.
- Battery.
- Electrical system.
- Engine condition.
- Sensors.
- Error indicators.

Database troubleshooting follows the same principle.

```text
             SYSTEM PROBLEM
                   |
                   v
             OBSERVE SYMPTOM
                   |
                   v
            COLLECT EVIDENCE
                   |
                   v
            FORM HYPOTHESIS
                   |
                   v
              TEST CAUSE
                   |
                   v
            IMPLEMENT FIX
                   |
                   v
           VERIFY THE RESULT
```

## 2.1 Symptom vs Cause

These two concepts must never be confused.

Suppose the application reports:

```text
database is locked
```

That is a symptom.

Possible causes include:

- Another connection holds a write transaction.
- A transaction remains open too long.
- Multiple workers compete for write access.
- A reader-to-writer upgrade fails.
- Application connection ownership is incorrect.

The error message tells you what happened at the database interface.

It does not automatically explain why it happened.

## 2.2 Example

| Symptom | Possible underlying cause |
|---|---|
| Slow SELECT | Missing index or inefficient query |
| SQLITE_BUSY | Conflicting write transaction |
| Large WAL | Checkpoint progress blocked or writes accumulating |
| High database latency | Storage, query, lock or application bottleneck |
| Database corruption error | Damaged database structure or underlying storage issue |
| Application startup delay | Expensive migration, integrity scan or connection initialisation |

One symptom can have multiple possible causes.

That is why evidence matters.

---

# 3. Incident Classification — Understand the Severity 🚦

Not every database problem deserves the same response.

Suppose three incidents happen:

- One report query takes two seconds instead of one.
- Synchronisation fails for some users.
- The entire database becomes inaccessible.

These incidents have different impacts.

## 3.1 Severity Levels

| Severity | General meaning | Example |
|---|---|---|
| SEV-1 | Critical service failure | Important application data inaccessible |
| SEV-2 | Major degradation | Core workflows failing for many users |
| SEV-3 | Limited degradation | One feature experiencing delays |
| SEV-4 | Minor issue | Non-critical performance warning |

These are illustrative severity categories.

Actual definitions should follow an organisation's incident-management policy.

## 3.2 Impact and Urgency

Incident severity should consider:

- Number of affected users.
- Importance of affected functionality.
- Data-loss risk.
- Security implications.
- Duration.
- Availability of workarounds.

A small database error involving payment records may deserve more attention than a larger performance issue involving an optional report.

## 3.3 Incident Response Timeline

```text
T0       INCIDENT DETECTED
 |
 v
T1       IMPACT ASSESSED
 |
 v
T2       EVIDENCE COLLECTED
 |
 v
T3       MITIGATION APPLIED
 |
 v
T4       SERVICE RESTORED
 |
 v
T5       ROOT CAUSE IDENTIFIED
 |
 v
T6       PREVENTIVE FIX VERIFIED
```

Restoring service and finding the root cause are related but separate tasks.

You may mitigate an incident before its complete root cause is known.

Document uncertainty honestly.

---

# 4. The SCOPE Investigation Framework 🕵️

We will use a repeatable investigation framework called SCOPE.

| Letter | Stage | Purpose |
|---|---|---|
| S | Symptom | Understand what is failing |
| C | Context | Understand the system environment |
| O | Observation | Collect evidence |
| P | Proof | Reproduce and verify the hypothesis |
| E | Engineering | Implement and validate the fix |

Let's understand each stage.

## 4.1 S — Symptom

Ask:

- What exactly is failing?
- What error is reported?
- When did it begin?
- Is the problem continuous or intermittent?
- Which users are affected?
- Which application features are affected?

Bad incident description:

```text
Database is not working.
```

Better incident description:

```text
Database writes fail intermittently
when the background synchronisation worker
runs alongside interactive user operations.
```

The second description is more useful because it identifies a reproducible situation.

## 4.2 C — Context

Understand the environment.

Collect:

- SQLite version.
- Operating system.
- Database location.
- Journal mode.
- Synchronous setting.
- Application version.
- Number of connections.
- Number of worker processes.
- Transaction patterns.
- Database size.
- Storage availability.

Without context, your investigation may be misleading.

## 4.3 O — Observation

Collect measurable evidence.

Examples:

```text
Database size:          120 MB
WAL size:                85 MB
Journal mode:            wal
Busy errors:             42
Average query latency:   180 ms
Longest transaction:     12 seconds
```

These values are illustrative.

Your actual investigation must collect real measurements.

## 4.4 P — Proof

Now test your hypothesis.

Suppose you suspect long-running write transactions.

You can:

1. Identify transaction boundaries.
2. Record transaction duration.
3. Reproduce concurrent write activity.
4. Compare error frequency.
5. Shorten the transaction.
6. Repeat the experiment.

If the evidence supports the hypothesis, you have a stronger root-cause explanation.

## 4.5 E — Engineering

Implement the fix.

Examples:

- Shorten transaction duration.
- Correct connection ownership.
- Implement bounded retries.
- Add a suitable index.
- Improve checkpoint management.
- Fix an unsafe migration.
- Improve backup procedures.

Then verify the result.

A fix is not complete merely because the error disappears once.

---

# 5. Observability — Make the Invisible Visible 👀

Imagine driving a car without:

- Speedometer.
- Fuel gauge.
- Temperature indicator.
- Warning lights.

You could drive, but understanding problems would be difficult.

Observability provides visibility into system behaviour.

For a database-backed application, useful observability includes:

1. Logs.
2. Metrics.
3. Traces.
4. Diagnostic reports.

These are related but distinct.

## 5.1 Logs

Logs describe events.

Example:

```text
2026-12-20 10:15:20
Database connection opened.

2026-12-20 10:15:21
Transaction started.

2026-12-20 10:15:23
SQLITE_BUSY encountered.

2026-12-20 10:15:24
Transaction rolled back.
```

Logs help reconstruct what happened.

## 5.2 Metrics

Metrics represent measurable values over time.

Examples:

- Query duration.
- Database size.
- WAL size.
- Busy-error count.
- Transaction duration.
- Backup duration.
- Backup success rate.

Metrics help identify trends.

## 5.3 Traces

A trace follows one operation through multiple application components.

Imagine a synchronisation operation:

```text
USER ACTION
    |
    v
SYNC SERVICE
    |
    v
DATABASE REPOSITORY
    |
    v
SQLITE TRANSACTION
    |
    v
RESULT
```

A trace helps identify which component consumed the time.

SQLite itself does not provide a complete distributed tracing platform.

Tracing is usually implemented through the surrounding application architecture.

---

# 6. Logging SQLite Operations Properly 📝

Python provides logging facilities.

Use them instead of relying only on `print()`.

Create:

`database_logger.py`

```python
import logging


def create_logger():
    logger = logging.getLogger(
        "sqlite_engine"
    )

    logger.setLevel(logging.INFO)

    if not logger.handlers:
        handler = logging.FileHandler(
            "database.log"
        )

        formatter = logging.Formatter(
            "%(asctime)s | %(levelname)s | %(message)s"
        )

        handler.setFormatter(formatter)

        logger.addHandler(handler)

    return logger


logger = create_logger()

logger.info("Database subsystem started")
logger.warning("Database operation delayed")
logger.error("Database operation failed")
```

## 6.1 Log Useful Information

A database incident log should ideally include:

- Timestamp.
- Operation name.
- Database identifier.
- Application request identifier.
- Error code.
- Transaction duration.
- Retry count.
- Relevant context.

## 6.2 Never Log Sensitive Data Carelessly

Avoid writing:

- Passwords.
- Authentication tokens.
- Encryption keys.
- Complete private messages.
- Sensitive personal information.
- Unnecessary database contents.

Logs can become a security vulnerability if they contain sensitive data.

---

# 7. SQLite Metrics — What Should We Monitor? 📊

SQLite is embedded, so some monitoring must be implemented by the application.

Let's identify useful metrics.

## 7.1 Database Size

Measure the database file:

```python
from pathlib import Path


database = Path("college.db")

size = database.stat().st_size

print("Database size:", size)
```

## 7.2 WAL Size

```python
from pathlib import Path


wal_file = Path("college.db-wal")

if wal_file.exists():
    print(
        "WAL size:",
        wal_file.stat().st_size
    )
```

## 7.3 Page Count and Page Size

```sql
PRAGMA page_count;
```

```sql
PRAGMA page_size;
```

Approximate database page allocation can be calculated as:

```text
Allocated page bytes =
page_count × page_size
```

This is not necessarily the same as the physical file size in every circumstance.

## 7.4 Free-list Count

```sql
PRAGMA freelist_count;
```

This reports the number of unused pages currently available for reuse.

## 7.5 Busy Errors

Track:

- Number of busy errors.
- Error frequency.
- Which operations encounter them.
- Retry success rate.
- Total waiting time.

## 7.6 Transaction Duration

Long-running transactions are important operational signals.

Record:

```text
Transaction ID
Start time
End time
Duration
Operation type
Outcome
```

## 7.7 Suggested Metrics Dashboard

| Metric | Why it matters |
|---|---|
| Database file size | Storage growth |
| WAL size | Checkpoint and write activity |
| Busy errors | Write contention |
| Query latency | Performance |
| Transaction duration | Lock-holding behaviour |
| Backup duration | Recovery readiness |
| Backup success | Backup reliability |
| Integrity-check result | Structural health |
| Available disk space | Storage risk |

Do not alert on every metric using arbitrary thresholds.

Define thresholds according to application behaviour and operational requirements.

---

# 8. Performance Incident Investigation 🔬

Let's investigate a slow query.

Incident:

```text
Users report slow student search.
```

Query:

```sql
SELECT id, name, department
FROM students
WHERE department = 'CSE';
```

## 8.1 Step 1 — Establish Baseline

Measure the query under a documented workload.

Record:

- Dataset size.
- SQLite version.
- Existing indexes.
- Number of returned rows.
- Median latency.
- Measurement conditions.

## 8.2 Step 2 — Inspect the Query Plan

```sql
EXPLAIN QUERY PLAN
SELECT id, name, department
FROM students
WHERE department = 'CSE';
```

Investigate whether the planner uses:

- Table scan.
- Index search.
- Covering index.
- Temporary structures.

## 8.3 Step 3 — Check Existing Indexes

```sql
PRAGMA index_list('students');
```

Inspect a particular index:

```sql
PRAGMA index_info('idx_students_department');
```

## 8.4 Step 4 — Test an Index

```sql
CREATE INDEX idx_students_department
ON students(department);
```

## 8.5 Step 5 — Measure Again

Repeat the same workload.

Compare:

- Query plan.
- Median latency.
- Write cost.
- Database size.
- Correctness.

## 8.6 Step 6 — Decide

If the change improves the complete workload without unacceptable trade-offs, retain it.

If it does not, investigate further.

**Never treat a visually attractive query plan as proof of better application performance.** 🧠

---

# 9. Locking Incident Investigation 🚦

Incident:

```text
Application periodically reports SQLITE_BUSY.
```

Let's investigate.

## 9.1 Potential Cause A — Long Transaction

Example:

```python
connection.execute("BEGIN IMMEDIATE")

connection.execute(
    "UPDATE students SET marks = 90 WHERE id = 1"
)

perform_unrelated_work()

connection.commit()
```

If `perform_unrelated_work()` takes a long time, the transaction holds write access unnecessarily.

## 9.2 Potential Cause B — Multiple Writers

Imagine:

```text
Worker A ----+
             |
Worker B ----+----> SQLite
             |
Worker C ----+
```

All workers attempt writes.

SQLite serialises write transactions.

Contention may occur.

## 9.3 Potential Cause C — Read-to-Write Upgrade

A connection begins reading, another connection commits changes, and the first connection attempts to upgrade its old snapshot.

In WAL mode, this can produce `SQLITE_BUSY_SNAPSHOT`.

## 9.4 Investigation Procedure

1. Record the SQLite error code.
2. Identify the connection.
3. Identify the operation.
4. Record transaction duration.
5. Record journal mode.
6. Reproduce the concurrency pattern.
7. Test a corrected transaction design.
8. Compare error frequency.

## 9.5 Potential Engineering Fixes

- Shorter transactions.
- Earlier write-transaction acquisition where appropriate.
- Bounded retry.
- Idempotent operations.
- Controlled write scheduling.
- Better connection ownership.

Do not assume increasing the timeout solves the underlying design problem.

---

# 10. WAL Growth Incident Investigation 📈

Incident:

```text
Database WAL file is growing continuously.
```

First, remember:

A large WAL file is not automatically database corruption.

Possible causes:

- Frequent write activity.
- Checkpointing cannot keep up.
- Long-running readers.
- Checkpoint configuration.
- Active transactions preventing progress.

## 10.1 Inspect Journal Mode

```sql
PRAGMA journal_mode;
```

## 10.2 Inspect Checkpoint State

```sql
PRAGMA wal_checkpoint(PASSIVE);
```

The result provides checkpoint-related information.

Interpret it according to the SQLite documentation and the active workload.

## 10.3 Investigate Long-Running Readers

Check application code for:

- Read transactions left open.
- Cursors not exhausted or closed.
- Long-running reporting operations.
- Background tasks holding snapshots.

## 10.4 Investigate Checkpoint Behaviour

SQLite can perform automatic checkpoints, and applications can also request explicit checkpoints.

Do not run aggressive checkpoint commands blindly during peak workloads.

## 10.5 Engineering Fix

Potential changes:

- Close read transactions promptly.
- Avoid long-running snapshots.
- Improve transaction lifecycle management.
- Monitor WAL growth.
- Adjust checkpoint strategy when evidence supports it.

---

# 11. Storage and Integrity Incident Investigation 💾

Incident:

```text
Database startup fails.
Storage usage is unexpectedly high.
```

Investigate multiple possibilities.

## 11.1 Storage Availability

Check available filesystem space.

Python example:

```python
import shutil


usage = shutil.disk_usage(".")

print("Total:", usage.total)
print("Used:", usage.used)
print("Free:", usage.free)
```

A database operation may fail if the system cannot allocate required storage.

## 11.2 Database File State

Inspect:

- File existence.
- File size.
- File permissions.
- Directory permissions.
- WAL and journal sidecars.
- File ownership.

## 11.3 Structural Integrity

Run an appropriate check on a preserved or safely accessed database:

```sql
PRAGMA integrity_check;
```

## 11.4 Foreign-Key Integrity

```sql
PRAGMA foreign_key_check;
```

## 11.5 Business Integrity

Run application-specific checks.

Example:

```sql
SELECT COUNT(*)
FROM students
WHERE marks < 0
   OR marks > 100;
```

A zero result means no rows violate this particular condition.

It does not prove all business rules are correct.

---

# 12. Root-Cause Analysis — Find the Real Problem 🧠

Now comes the most important professional skill.

Root-cause analysis, or RCA, is a structured method for identifying why an incident occurred.

A weak engineer fixes the visible symptom.

A strong engineer investigates the underlying failure mechanism.

## 12.1 Example Incident

```text
Incident:
Intermittent database busy errors.
```

Initial hypothesis:

```text
SQLite is too slow.
```

But is that actually true?

Let's investigate.

## 12.2 Five Whys Technique

The Five Whys method repeatedly asks why a failure occurred.

### Why 1

Why did database writes fail?

Because the application encountered `SQLITE_BUSY`.

### Why 2

Why was the database busy?

Because another connection held an active write transaction.

### Why 3

Why did the transaction remain active?

Because the application performed unrelated processing before committing.

### Why 4

Why was unrelated processing inside the transaction?

Because transaction boundaries were designed around the entire service function.

### Why 5

Why was the transaction boundary designed that way?

Because the application architecture did not separate external work from database operations.

### Root-Cause Statement

```text
The application held SQLite write transactions
during unrelated processing, increasing lock
duration and creating avoidable write contention.
```

This is much more useful than saying:

```text
SQLite is slow.
```

## 12.3 Five Whys Is Not Always Enough

Some incidents have multiple contributing causes.

Use additional techniques when appropriate:

- Fault-tree analysis.
- Timeline analysis.
- Dependency analysis.
- Resource analysis.
- Controlled reproduction.
- Code-path inspection.

Do not force every incident into exactly five questions.

---

# 13. Fault-Tree Analysis — Break Down the Failure 🌳

Suppose the top-level failure is:

```text
DATABASE WRITE FAILED
```

Possible causes:

```text
                 DATABASE WRITE FAILED
                          |
             +------------+------------+
             |            |            |
             v            v            v
          LOCKING       STORAGE       LOGIC
          FAILURE       FAILURE       FAILURE
             |            |            |
       +-----+----+       |       +----+----+
       |          |       |       |         |
       v          v       v       v         v
   LONG TXN    OTHER    DISK    INVALID   WRONG
              WRITER    FULL    INPUT     STATE
```

This is a simplified fault tree.

It helps organise possible causes.

An actual fault-tree analysis should distinguish AND and OR relationships and document assumptions.

## Why Is This Useful?

It prevents you from investigating only the first obvious possibility.

For example, a database write failure may result from:

- Lock contention.
- Storage exhaustion.
- Permission problems.
- Invalid SQL.
- Constraint violations.
- I/O errors.

Different failures require different solutions.

---

# 14. Root Cause vs Contributing Factor vs Trigger 🧩

These terms are useful in incident reports.

### Trigger

The event that immediately preceded the failure.

Example:

A background synchronisation task started.

### Contributing Factor

A condition that increased the likelihood or severity.

Example:

A long-running write transaction was already active.

### Root Cause

The underlying design or implementation weakness that allowed the incident.

Example:

Transaction boundaries included unrelated processing, unnecessarily extending write-lock duration.

This distinction makes incident documentation more precise.

---

# 15. Incident Mitigation vs Permanent Fix 🛠️

Imagine your application is experiencing write contention.

You increase the busy timeout.

The application stops failing as frequently.

Is the problem solved?

Not necessarily.

Increasing the timeout may be a mitigation.

The underlying long-transaction problem may remain.

## 15.1 Mitigation

A mitigation reduces immediate impact.

Examples:

- Temporarily reduce background write activity.
- Restart a stuck worker after safely evaluating its state.
- Increase an appropriate timeout.
- Disable a non-critical workload.

## 15.2 Permanent Fix

A permanent fix addresses the underlying cause.

Examples:

- Correct transaction boundaries.
- Implement a controlled write queue.
- Fix connection lifecycle management.
- Make retry operations idempotent.
- Improve application concurrency design.

## 15.3 Comparison

| Mitigation | Permanent fix |
|---|---|
| Reduces immediate impact | Addresses underlying cause |
| May be temporary | Intended to prevent recurrence |
| Often applied during incident response | Usually follows investigation |
| Requires monitoring | Requires verification and regression testing |

---

# 16. Engineering Change Validation — Prove Your Fix 🧪

A fix must be tested.

Suppose you shorten a transaction.

You should compare the system before and after the change.

## 16.1 Before the Fix

Record:

```text
Transaction duration:
Busy-error count:
Query latency:
WAL size:
Write throughput:
```

## 16.2 After the Fix

Record the same metrics.

## 16.3 Compare

| Metric | Before | After |
|---|---|---|
| Transaction duration | Measure | Measure |
| Busy errors | Measure | Measure |
| Median query latency | Measure | Measure |
| WAL size | Measure | Measure |
| Write throughput | Measure | Measure |

Do not insert invented numbers.

Use actual observations.

## 16.4 Correctness Testing

Also verify:

- No records are lost.
- No duplicate events appear.
- Transaction atomicity is preserved.
- Constraints remain enforced.
- Application behaviour remains correct.
- Recovery remains possible.

A performance improvement that breaks correctness is a failed engineering change.

---

# 17. Regression Testing — Prevent Old Problems from Returning 🔁

A regression occurs when a change reintroduces an existing problem or breaks previously working behaviour.

Suppose you improve transaction handling.

You should test:

1. Normal writes.
2. Failed writes.
3. Concurrent writes.
4. Repeated requests.
5. Interrupted operations.
6. Backup and restore.
7. Migration behaviour.

## 17.1 Example Test

```python
import sqlite3


def test_transaction_rollback(tmp_path):
    database = tmp_path / "test.db"

    connection = sqlite3.connect(database)

    connection.execute("""
    CREATE TABLE accounts (
        id INTEGER PRIMARY KEY,
        balance INTEGER NOT NULL
    )
    """)

    connection.execute(
        "INSERT INTO accounts VALUES (1, 1000)"
    )

    connection.commit()

    try:
        connection.execute("BEGIN")

        connection.execute("""
        UPDATE accounts
        SET balance = balance - 500
        WHERE id = 1
        """)

        raise RuntimeError("Simulated failure")

    except RuntimeError:
        connection.rollback()

    balance = connection.execute("""
    SELECT balance
    FROM accounts
    WHERE id = 1
    """).fetchone()[0]

    assert balance == 1000

    connection.close()
```

This verifies that an uncommitted update is rolled back after a simulated application failure.

---

# 18. Build the SQLite Engineering Reliability Lab 🏗️

Now we combine everything from SQLite L3.

This is your final L3 engineering capstone.

## 18.1 Project Name

**SQLite Engineering Reliability Lab**

## 18.2 Objective

Build a diagnostic application that can inspect an SQLite database, investigate common performance and reliability problems, and produce engineering reports.

## 18.3 Core Architecture

```text
              SQLITE RELIABILITY LAB
                         |
        +----------------+----------------+
        |                |                |
        v                v                v
   HEALTH ENGINE    PERFORMANCE       INCIDENT
                    ENGINE            ENGINE
        |                |                |
        v                v                v
  INTEGRITY CHECK    QUERY PLAN       ERROR ANALYSIS
  FOREIGN KEYS       INDEX REVIEW     FAILURE LOGS
  STORAGE REPORT     BENCHMARKS       ROOT CAUSE
        |                |                |
        +----------------+----------------+
                         |
                         v
                  RECOVERY ENGINE
                         |
             +-----------+-----------+
             |           |           |
             v           v           v
           BACKUP      RESTORE    VALIDATION
             |           |           |
             +-----------+-----------+
                         |
                         v
                   REPORT ENGINE
                         |
                         v
                  ENGINEERING REPORT
```

## 18.4 Suggested Repository Structure

```text
sqlite-engineering-reliability-lab/
│
├── README.md
├── pyproject.toml
│
├── src/
│   └── reliability_lab/
│       ├── __init__.py
│       ├── main.py
│       ├── database.py
│       ├── health.py
│       ├── integrity.py
│       ├── performance.py
│       ├── query_plan.py
│       ├── index_analyzer.py
│       ├── concurrency.py
│       ├── backup.py
│       ├── restore.py
│       ├── storage.py
│       ├── incident.py
│       └── report.py
│
├── tests/
│   ├── test_health.py
│   ├── test_integrity.py
│   ├── test_performance.py
│   ├── test_backup.py
│   ├── test_restore.py
│   └── test_concurrency.py
│
├── databases/
│
├── backups/
│
├── reports/
│
└── docs/
    ├── architecture.md
    ├── incident-response.md
    ├── benchmark-methodology.md
    └── recovery-runbook.md
```

## 18.5 Required Features

### Feature A — Database Health Inspection

- Database file existence.
- SQLite version.
- Page size.
- Page count.
- Freelist count.
- Journal mode.
- Integrity check.
- Foreign-key check.

### Feature B — Query Diagnostics

- Accept a read-only diagnostic query.
- Run `EXPLAIN QUERY PLAN`.
- Display plan information.
- Identify scans and searches.
- Show relevant indexes.

For safety, do not allow arbitrary destructive SQL through the diagnostic interface.

### Feature C — Performance Benchmarking

- Repeated query execution.
- Median latency.
- Minimum and maximum latency.
- Dataset metadata.
- Benchmark configuration.

### Feature D — Concurrency Investigation

- Reproduce write contention.
- Record error codes.
- Record retry attempts.
- Record transaction duration.

### Feature E — Backup and Recovery

- Online Backup API.
- Restore into a separate file.
- Integrity verification.
- Backup metadata.

### Feature F — Storage Investigation

- Database file size.
- WAL size.
- SHM size.
- Journal size.
- Page count.
- Freelist count.

### Feature G — Incident Reporting

Generate a report containing:

- Incident identifier.
- Timestamp.
- Environment.
- Symptoms.
- Evidence.
- Hypothesis.
- Root cause.
- Mitigation.
- Permanent fix.
- Verification results.

---

# 19. A Production-Style Incident Runbook 📋

A runbook is a documented procedure used during operational incidents.

Create:

`docs/incident-response.md`

Use the following sequence.

## Step 1 — Identify

- Record the incident.
- Determine affected functionality.
- Assess severity.
- Identify data-loss risk.

## Step 2 — Stabilise

- Prevent unsafe additional writes if necessary.
- Preserve the database and relevant sidecar files.
- Avoid destructive recovery actions.
- Keep the application in a known state.

## Step 3 — Investigate

- Collect logs.
- Inspect error codes.
- Inspect database configuration.
- Check available storage.
- Inspect transaction behaviour.
- Review query plans.
- Check structural integrity where appropriate.

## Step 4 — Mitigate

- Apply the safest available mitigation.
- Document every operational change.
- Monitor system behaviour.

## Step 5 — Recover

- Restore from a verified backup if necessary.
- Validate restored data.
- Check application-level correctness.

## Step 6 — Verify

- Run regression tests.
- Validate critical workflows.
- Monitor error rates.
- Confirm service health.

## Step 7 — Learn

- Complete root-cause analysis.
- Document contributing factors.
- Add regression tests.
- Improve monitoring.
- Update the runbook.

---

# 20. Incident Report Template 📝

Every significant incident should have a documented report.

Use this structure:

```text
INCIDENT REPORT

Incident ID:
Date:
Application:
Database:
Severity:

1. SUMMARY

What happened?

2. IMPACT

Which users and features were affected?

3. TIMELINE

When was the issue detected?
When was it mitigated?
When was service restored?

4. SYMPTOMS

What errors and abnormal behaviours occurred?

5. EVIDENCE

What logs, metrics and database observations were collected?

6. ROOT CAUSE

What underlying problem caused the incident?

7. CONTRIBUTING FACTORS

Which conditions made the incident more likely?

8. MITIGATION

What temporary action reduced the impact?

9. PERMANENT FIX

What engineering change addressed the cause?

10. VERIFICATION

Which tests and measurements confirmed the fix?

11. PREVENTION

What monitoring, tests or design changes will prevent recurrence?
```

A good incident report is factual.

Avoid blaming individuals.

Focus on systems, processes and engineering improvements.

---

# 21. Engineering Research — How to Investigate Unknown Behaviour 🔬

Professional engineers frequently encounter problems not covered by tutorials.

Suppose you observe that a query plan changes after a database migration.

You should investigate systematically.

## Research Workflow

```text
OBSERVATION
     |
     v
FORM QUESTION
     |
     v
READ OFFICIAL DOCUMENTATION
     |
     v
BUILD MINIMAL REPRODUCTION
     |
     v
COLLECT EVIDENCE
     |
     v
COMPARE RESULTS
     |
     v
WRITE TECHNICAL FINDINGS
```

## Useful Research Questions

- Why does a query use a table scan?
- Why did a composite index stop being useful?
- Why does a long-running reader delay checkpoint progress?
- Why does a transaction encounter `SQLITE_BUSY_SNAPSHOT`?
- Why does a restored database have a different file size?
- Why does a migration behave differently across SQLite versions?

## Documentation Sources

Use authoritative resources:

- [SQLite Official Documentation](https://www.sqlite.org/docs.html?utm_source=chatgpt.com)
- [SQLite File Format](https://www.sqlite.org/fileformat.html?utm_source=chatgpt.com)
- [SQLite WAL Documentation](https://www.sqlite.org/wal.html?utm_source=chatgpt.com)
- [SQLite Backup API](https://www.sqlite.org/backup.html?utm_source=chatgpt.com)
- [SQLite Query Planner Documentation](https://www.sqlite.org/queryplanner.html?utm_source=chatgpt.com)

For version-sensitive behaviour, verify the documentation corresponding to the deployed SQLite version.

---

# 22. Engineering Standards — What Makes a Good Database Engineer? 🧠

A good database engineer should demonstrate the following behaviours.

## 22.1 Evidence-Based Decisions

Do not change configuration without understanding the reason.

## 22.2 Reproducible Experiments

A problem should be reproducible where possible.

## 22.3 Correctness First

Never sacrifice data correctness for an unverified performance improvement.

## 22.4 Safe Recovery

Preserve original evidence and avoid destructive actions.

## 22.5 Clear Documentation

Record the reason for important engineering decisions.

## 22.6 Continuous Verification

Test the fix after implementation.

## 22.7 Operational Awareness

Understand the relationship between database behaviour, application architecture and operating-system resources.

---

# 23. Advanced Challenge — The Multi-Symptom Incident 🧩

Now let's test your engineering thinking.

You receive this incident:

```text
INCIDENT ID: DB-ADV-001

Application:
Local Learning Platform

Symptoms:
1. Search operations are slow.
2. Database busy errors occur.
3. WAL size increases.
4. Application startup takes longer.
5. Some background jobs are delayed.
```

You are not given the root cause.

Your job is to investigate.

## Investigation Tasks

### Task A — Query Performance

Inspect query plans and identify expensive query patterns.

### Task B — Concurrency

Record write-transaction durations and busy-error frequency.

### Task C — WAL

Inspect WAL growth and checkpoint behaviour.

### Task D — Startup

Investigate database initialisation and migration operations.

### Task E — Storage

Inspect database size, page count and available disk space.

### Task F — Root Cause

Identify whether:

- One cause explains several symptoms.
- Multiple independent causes exist.
- One symptom is merely a consequence of another.

### Task G — Engineering Fix

Implement changes and compare before/after evidence.

## Important Rule

Do not assume every symptom shares the same root cause.

A production incident can contain multiple interacting problems.

Your report must distinguish confirmed findings from hypotheses.

---

# 24. AKTU Examination Preparation 🎓

## Short Questions

1. Define production troubleshooting.
2. What is an incident?
3. Define observability.
4. Differentiate logs and metrics.
5. What is root-cause analysis?
6. Explain the Five Whys technique.
7. What is fault-tree analysis?
8. Define regression testing.
9. What is an incident runbook?
10. What is the purpose of database monitoring?

## Long Questions

### Q1. Explain the database troubleshooting process.

Include:

- Symptom identification.
- Context collection.
- Evidence collection.
- Reproduction.
- Root-cause analysis.
- Fix verification.

### Q2. Explain observability in database systems.

Include:

- Logs.
- Metrics.
- Traces.
- Diagnostic information.
- Monitoring.

### Q3. Explain root-cause analysis with an example.

Include:

- Incident description.
- Five Whys.
- Root cause.
- Contributing factors.
- Corrective action.

### Q4. Design an SQLite database reliability monitoring system.

Include:

- Health checks.
- Query diagnostics.
- WAL monitoring.
- Storage monitoring.
- Backup verification.
- Incident reporting.

---

# 25. GATE-Oriented Concept Checks 🧠

### Question 1

A database query is slow.

What should be the first engineering action?

A. Delete the database.  
B. Add ten indexes.  
C. Collect evidence and inspect the workload.  
D. Disable all constraints.

**Answer:** C.

### Question 2

Which technique repeatedly asks why a failure occurred?

A. Five Whys.  
B. Binary search.  
C. Normalisation.  
D. Hashing.

**Answer:** A.

### Question 3

Which is an example of a metric?

A. A paragraph explaining a failure.  
B. Number of SQLITE_BUSY errors per hour.  
C. A source-code comment.  
D. A database table name.

**Answer:** B.

### Question 4

A temporary action reduces incident impact but does not address the underlying cause.

What is it called?

A. Permanent fix.  
B. Mitigation.  
C. Normalisation.  
D. Indexing.

**Answer:** B.

### Question 5

Why is regression testing necessary after a database fix?

A. To increase file size.  
B. To ensure previously working behaviour has not broken.  
C. To delete old records.  
D. To disable transaction management.

**Answer:** B.

---

# 26. Knowledge Check — Can You Command the Incident Room? 🎯

Answer without reading the lesson.

1. What is production troubleshooting?
2. What is the difference between a symptom and a root cause?
3. Why is incident classification important?
4. Explain the SCOPE framework.
5. What is observability?
6. Differentiate logs, metrics and traces.
7. Which SQLite metrics would you monitor?
8. How would you investigate slow queries?
9. How would you investigate `SQLITE_BUSY`?
10. Why can WAL growth occur?
11. What is root-cause analysis?
12. Explain the Five Whys method.
13. What is fault-tree analysis?
14. Differentiate trigger and root cause.
15. What is the difference between mitigation and permanent fix?
16. Why is regression testing important?
17. What should an incident report contain?
18. Why must recovery actions preserve evidence?
19. Why should engineering changes be measured?
20. How would you investigate an incident involving multiple symptoms?

---

# 27. SQLite L3 — Final Mastery Assessment 🏆

You have now completed the five-module learning roadmap for SQLite L3.

Let's verify the complete skill set.

| Module | Engineering competency |
|---|---|
| M01 | Internals, storage engine and execution diagnostics |
| M02 | Query performance and index engineering |
| M03 | Transactions, locking, WAL and concurrency |
| M04 | Integrity, backup and recovery |
| M05 | Troubleshooting, RCA and engineering capstone |

## Final Practical Examination

Complete these tasks independently:

1. Inspect SQLite's internal architecture.
2. Explain database page structures.
3. Interpret a query execution plan.
4. Design suitable indexes.
5. Benchmark query performance.
6. Reproduce a write-contention problem.
7. Explain WAL reader snapshots.
8. Investigate checkpoint behaviour.
9. Implement bounded retry logic.
10. Create a consistent backup.
11. Restore a backup to a separate database.
12. Validate structural integrity.
13. Validate application-level invariants.
14. Investigate a simulated database incident.
15. Write a root-cause report.
16. Demonstrate that your permanent fix works.

## Suggested Assessment Distribution

| Area | Weight |
|---|---:|
| Internals and diagnostics | 15% |
| Query and index engineering | 20% |
| Transactions and concurrency | 20% |
| Integrity and recovery | 20% |
| Incident investigation and capstone | 25% |
| **Total** | **100%** |

These are suggested curriculum weights, not an official AKTU or GATE marking scheme.

## What Counts as Mastery?

You should be able to:

- Explain the mechanism.
- Reproduce the behaviour.
- Diagnose the failure.
- Implement a correction.
- Measure the result.
- Preserve correctness.
- Document the evidence.

Reading this module is not equivalent to passing the practical examination.

---

# 28. Final SQLite L3 Engineering Map 🗺️

Let's visualise your complete journey.

```text
                 SQLITE L3
              ENGINEERING LEVEL
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
     M01           M02           M03
   INTERNALS     PERFORMANCE   CONCURRENCY
       |             |             |
       v             v             v
   STORAGE        INDEXES        LOCKING
   EXECUTION      QUERY PLAN     WAL
   DIAGNOSTICS    BENCHMARKS     TRANSACTIONS
       |             |             |
       +-------------+-------------+
                     |
                     v
                    M04
                 RELIABILITY
                     |
          +----------+----------+
          |          |          |
          v          v          v
       INTEGRITY   BACKUP    RECOVERY
          |          |          |
          +----------+----------+
                     |
                     v
                    M05
              INCIDENT ENGINEERING
                     |
          +----------+----------+
          |          |          |
          v          v          v
       OBSERVE      RCA       VERIFY
          |          |          |
          +----------+----------+
                     |
                     v
           SQLITE ENGINEERING
             RELIABILITY LAB
```

---

# 29. What Comes After SQLite L3? 🚀

Your next mastery level is:

**SQLite L4 — Evaluate.** 🧠

At L4, we will move from investigating one SQLite system to evaluating database architecture and making engineering decisions.

You will learn to compare SQLite with other database systems using workload evidence rather than popularity.

The five-module structure will be:

1. Database Workload Analysis, Requirements Engineering and Evaluation Foundations.
2. SQLite vs PostgreSQL vs MySQL — Architecture and Workload Comparison.
3. Benchmark Engineering, Performance Evaluation and Scalability Analysis.
4. Reliability, Consistency, Security, Cost and Operational Trade-off Evaluation.
5. Database Selection, Architecture Decision Records and Evaluation Capstone.

The objective is not to prove SQLite is better than PostgreSQL or PostgreSQL is better than MySQL.

The objective is to determine which system is appropriate for a particular workload.

That is what database architects and senior engineers do.

---

# 30. Final Words — From Student to Database Engineer ❤️

Bhai, ek second ruk kar dekho. 🥹

We started with a simple question:

**What is a database?**

Then we explored:

- How SQLite stores information.
- How queries are executed.
- How indexes improve access.
- How transactions protect changes.
- How WAL coordinates readers and writers.
- How integrity checks detect structural problems.
- How backups preserve recoverable data.
- How engineers investigate production incidents.

And now you have a complete SQLite L3 engineering learning roadmap.

Remember this principle:

```text
A STUDENT
    |
    v
UNDERSTANDS THE DATABASE
    |
    v
AN ENGINEER
    |
    v
IMPLEMENTS THE DATABASE
    |
    v
A STRONG ENGINEER
    |
    v
DIAGNOSES AND FIXES FAILURES
    |
    v
A DATABASE ARCHITECT
    |
    v
MAKES EVIDENCE-BASED SYSTEM DECISIONS
```

**Your goal is not to memorise SQLite commands. Your goal is to understand database behaviour well enough to solve problems you have never encountered before.** 🧠🔥

SQLite L3 learning material is now complete. 🎉

Your next challenge is to turn these concepts into working tools, reproducible experiments and engineering evidence. 🚀
