# 💾 PostgreSQL L5 — Module 02
# Backup, Disaster Recovery, Replication and Business Continuity Engineering

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L5 — Operate  
**Module:** 02 of 03  
**Previous Module:** Production Infrastructure, Security, Deployment and High Availability  
**Next Module:** Monitoring, Capacity Planning, Incident Response and Operational Automation

**Suggested file path:**

`SUBJECTS/04-database-management-systems/01-tier-a-deep-engineering/01-postgresql/05-operate/02-backup-disaster-recovery-replication-and-business-continuity.md`

---

# 🌟 1. Welcome to the Data Protection Engineering Room

Imagine you are managing a university database. 🎓

It contains:

- 50,000 student records.
- Course registrations.
- Examination results.
- Attendance records.
- Fee information.
- Learning progress.
- Important administrative information.

One day, somebody executes:

```sql
DELETE FROM students;
```

And forgets to add `WHERE`.

💀 Congratulations, the entire table has been deleted.

Now imagine something worse:

- The database server's storage device fails.
- The production machine becomes inaccessible.
- A software defect corrupts important information.
- A ransomware incident affects database files.
- A deployment accidentally removes important records.
- A cloud region becomes unavailable.

What will you do?

Will you say:

"Bro, database toh gaya." 😭

No.

A database engineer must have a recovery strategy.

## 🧠 The fundamental idea

```text
                 IMPORTANT DATA
                       |
                       v
                 PROTECTION PLAN
                       |
          +------------+------------+
          |            |            |
          v            v            v
        BACKUP      REPLICATION   WAL ARCHIVE
          |            |            |
          +------------+------------+
                       |
                       v
                RECOVERY STRATEGY
                       |
                       v
                RESTORED DATABASE
                       |
                       v
                VERIFIED SERVICE
```

This is the foundation of database protection engineering.

## 🎯 What you will learn

By completing this module, you should be able to:

1. Explain why database backups are necessary.
2. Differentiate logical and physical backups.
3. Understand full, incremental and differential backup concepts.
4. Use PostgreSQL backup utilities.
5. Restore logical and physical backups.
6. Understand WAL archiving.
7. Understand Point-in-Time Recovery.
8. Validate backup integrity.
9. Monitor replication health.
10. Investigate replication failures.
11. Define RPO and RTO.
12. Design disaster recovery strategies.
13. Prepare business continuity plans.
14. Perform controlled recovery exercises.

---

# 🧠 2. First Understand: What Is a Backup?

Imagine you are studying for an examination.

You have written all your notes in one notebook.

Now suppose the notebook gets damaged.

What happens?

You lose your preparation material.

But if you also maintained a second copy in another safe location, you could recover your work.

That second copy is similar to a backup.

A database backup is a recoverable copy of database information, created so that data can be restored after an unwanted event.

## 2.1 Why Do We Need Backups?

Backups protect against multiple failure categories.

| Failure | Example |
|---|---|
| Human error | Accidental DELETE |
| Application error | Incorrect update logic |
| Hardware failure | Storage device failure |
| Software failure | Database or operating-system defect |
| Security incident | Ransomware or unauthorised modification |
| Infrastructure failure | Server or region outage |
| Operational mistake | Incorrect migration |
| Data corruption | Damaged or inconsistent stored data |

A backup is not only for hardware failure.

It is also protection against mistakes.

## 2.2 Backup vs Replication vs WAL Archiving

These three concepts are related, but they are not interchangeable.

### Backup

Creates a recoverable copy of data.

### Replication

Maintains another database system using changes received from a source.

### WAL Archiving

Preserves PostgreSQL write-ahead log segments so they can be used for recovery, including Point-in-Time Recovery.

### Visual comparison

```text
                    PRIMARY DATABASE
                           |
          +----------------+----------------+
          |                |                |
          v                v                v
       BACKUP          REPLICATION       WAL ARCHIVE
          |                |                |
          v                v                v
      STORED COPY      STANDBY DB       WAL SEGMENTS
          |                |                |
          v                v                v
       RESTORE          FAILOVER          PITR
```

### Critical distinction

Suppose a developer accidentally deletes all student records.

The deletion is committed.

What happens?

- A physical standby may replay the deletion.
- A logical subscriber may receive the deletion if it is published.
- A backup created before the deletion may still contain the old records.
- WAL archiving may allow recovery to a point before the deletion.

**Replication copies changes; it does not automatically protect you from incorrect changes.** ⚠️

---

# 🗂️ 3. Understanding the Two Main Backup Categories

PostgreSQL provides two major backup approaches:

1. Logical backup.
2. Physical backup.

Let's understand them using a simple analogy.

Imagine you own a library.

### Logical backup

You create an organised inventory of books and their contents.

It describes the logical database objects and data.

### Physical backup

You preserve the actual database storage files and required supporting information.

These approaches solve different problems.

## 3.1 Logical Backup

A logical backup represents database contents using logical database objects and data.

It can include:

- Schemas.
- Tables.
- Rows.
- Index definitions.
- Constraints.
- Views.
- Functions.
- Other database objects.

The output may be SQL text or a PostgreSQL archive format.

### Architecture

```text
              POSTGRESQL DATABASE
                       |
                       v
                  LOGICAL EXPORT
                       |
          +------------+------------+
          |                         |
          v                         v
       SCHEMA                      DATA
          |                         |
          +------------+------------+
                       |
                       v
                 BACKUP FILE
                       |
                       v
                  RESTORE
```

### Advantages

- Portable logical representation.
- Useful for selective restoration.
- Useful for migrations.
- Can restore into a separately created database.
- Can move data between compatible PostgreSQL environments.

### Limitations

- Restore may take considerable time for large databases.
- It does not preserve physical database layout.
- It does not by itself capture every cluster-wide configuration detail.
- It is not a complete physical cluster backup.

## 3.2 Physical Backup

A physical backup preserves the PostgreSQL database cluster's physical files and required supporting information.

It is used for recovery of a compatible physical PostgreSQL environment.

### Architecture

```text
             POSTGRESQL CLUSTER
                     |
                     v
              PHYSICAL BACKUP
                     |
          +----------+----------+
          |                     |
          v                     v
       DATA FILES             METADATA
          |                     |
          +----------+----------+
                     |
                     v
               BACKUP STORAGE
                     |
                     v
             PHYSICAL RESTORE
                     |
                     v
               RECOVER CLUSTER
```

### Advantages

- Suitable for large physical databases.
- Supports physical recovery workflows.
- Works with WAL-based recovery.
- Can be used as the starting point for PITR.
- Suitable for physical standby provisioning.

### Limitations

- More closely tied to PostgreSQL cluster and version compatibility.
- Less convenient for restoring a single table.
- Requires careful handling of cluster files.
- Recovery procedures are more infrastructure-dependent.

## 3.3 Logical vs Physical Backup

| Property | Logical Backup | Physical Backup |
|---|---|---|
| Representation | Logical objects and data | Physical cluster files |
| Main tools | `pg_dump`, `pg_dumpall` | `pg_basebackup` |
| Selective restore | Convenient | Generally less convenient |
| Cluster-level recovery | Not by itself | Suitable |
| Migration use | Often useful | More constrained |
| PITR | Not directly from dump alone | Base backup plus WAL |
| Restore process | SQL execution or archive restore | Physical recovery |

Neither approach universally replaces the other.

Many production systems use both.

---

# 🧰 4. PostgreSQL Logical Backup Tools

Let's meet the main tools.

## 4.1 pg_dump

`pg_dump` creates a logical backup of a single PostgreSQL database.

It can produce:

- Plain SQL format.
- Custom archive format.
- Directory archive format.
- Tar archive format.

### Basic syntax

```bash
pg_dump [connection-options] [database]
```

### Example: Plain SQL backup

```bash
pg_dump -U postgres -d learning_lab \
    -F p \
    -f learning_lab.sql
```

Explanation:

| Option | Meaning |
|---|---|
| `-U` | Database role |
| `-d` | Database |
| `-F p` | Plain SQL format |
| `-f` | Output file |

The resulting file contains SQL statements representing the database.

### Inspect the backup

```bash
head -n 30 learning_lab.sql
```

You will see SQL statements and dump metadata.

## 4.2 Custom Format Backup

Custom format is especially useful because it supports flexible restoration using `pg_restore`.

```bash
pg_dump -U postgres -d learning_lab \
    -F c \
    -f learning_lab.dump
```

The `-F c` option selects custom archive format.

### Why use custom format?

It supports selective restoration.

For example, you may restore:

- Only one schema.
- Only selected tables.
- Only data.
- Only schema definitions.

It also supports parallel restoration through `pg_restore`.

## 4.3 Directory Format

```bash
pg_dump -U postgres -d learning_lab \
    -F d \
    -j 4 \
    -f learning_lab_backup
```

Directory format stores the archive as a directory containing multiple files.

It supports parallel dumping and parallel restoration.

## 4.4 Tar Format

```bash
pg_dump -U postgres -d learning_lab \
    -F t \
    -f learning_lab.tar
```

Tar format stores the dump in a tar archive.

It can be restored using `pg_restore`.

## 4.5 Backup Format Comparison

| Format | Parallel dump | Parallel restore | Restore utility |
|---|---|---|---|
| Plain | No | No | `psql` |
| Custom | No | Yes | `pg_restore` |
| Directory | Yes | Yes | `pg_restore` |
| Tar | No | No | `pg_restore` |

---

# 💾 5. Practical Lab 01 — Create Your First Logical Backup

## Objective

Create a database, insert data and produce a recoverable logical backup.

### Step 1 — Create a practice database

```sql
CREATE DATABASE backup_lab;
```

Connect:

```bash
psql -U postgres -d backup_lab
```

### Step 2 — Create a table

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks NUMERIC(5,2)
);
```

### Step 3 — Insert sample records

```sql
INSERT INTO students (
    student_name,
    department,
    marks
)
VALUES
    ('Aarav', 'CSE', 88.50),
    ('Meera', 'IT', 91.00),
    ('Kabir', 'ECE', 79.50);
```

### Step 4 — Verify records

```sql
SELECT * FROM students;
```

### Step 5 — Create a custom-format backup

Exit `psql` and execute:

```bash
pg_dump -U postgres -d backup_lab \
    -F c \
    -f backup_lab.dump
```

### Step 6 — Inspect archive contents

```bash
pg_restore -l backup_lab.dump
```

You should see the archive's table of contents.

### Step 7 — Record backup metadata

Record:

- Backup filename.
- Database name.
- PostgreSQL version.
- Backup creation time.
- Backup format.
- File size.
- Backup location.

Create:

`backup-lab-report.md`

---

# 🔄 6. Restoring Logical Backups

A backup is useful only if it can be restored.

Let's restore the previous backup into another database.

## 6.1 Restore Plain SQL Format

Create a new database:

```sql
CREATE DATABASE restored_lab;
```

Restore:

```bash
psql -U postgres -d restored_lab \
    -f learning_lab.sql
```

`psql` executes the SQL statements contained in the plain dump.

## 6.2 Restore Custom Format

Create a destination database:

```sql
CREATE DATABASE restored_lab;
```

Restore:

```bash
pg_restore \
    -U postgres \
    -d restored_lab \
    backup_lab.dump
```

## 6.3 Restore Directory Format

```bash
pg_restore \
    -U postgres \
    -d restored_lab \
    -j 4 \
    learning_lab_backup
```

The destination database must already exist unless you use the appropriate database-creation options.

## 6.4 Restore with Database Creation

For an archive containing the necessary database creation information:

```bash
pg_restore \
    -U postgres \
    -C \
    -d postgres \
    backup_lab.dump
```

The `-C` option requests database creation.

The `-d` connection target is the database used to execute the creation operation.

## 6.5 Verify Restored Data

Connect:

```bash
psql -U postgres -d restored_lab
```

Run:

```sql
SELECT COUNT(*) FROM students;
```

Run:

```sql
SELECT *
FROM students
ORDER BY student_id;
```

Compare the result with the original database.

### 🧠 Important

A restore command returning successfully is not the entire validation process.

You must also verify:

- Required tables exist.
- Expected records exist.
- Constraints exist.
- Indexes exist.
- Sequences and identity behaviour work.
- Application queries work.
- Important permissions are correct.

---

# 🌍 7. Cluster-Wide Logical Backup — pg_dumpall

So far, we have used `pg_dump`.

But PostgreSQL roles and tablespaces exist at the cluster level.

A normal `pg_dump` backs up one database.

It does not provide a complete cluster-wide logical export of all databases and global objects.

That is where `pg_dumpall` becomes useful.

## 7.1 What Is pg_dumpall?

`pg_dumpall` produces a SQL script for a PostgreSQL cluster.

It can include:

- Multiple databases.
- Global role definitions.
- Tablespace definitions.

Example:

```bash
pg_dumpall -U postgres \
    -f cluster_backup.sql
```

Restore:

```bash
psql -U postgres \
    -d postgres \
    -f cluster_backup.sql
```

The restoration may require suitable privileges and compatible target infrastructure.

### Visualisation

```text
                POSTGRES CLUSTER
                       |
        +--------------+--------------+
        |              |              |
        v              v              v
      DB ONE         DB TWO         DB THREE
        |              |              |
        +--------------+--------------+
                       |
                       v
                   PG_DUMPALL
                       |
                       v
                CLUSTER SQL EXPORT
```

### Important distinction

`pg_dumpall` is a logical export.

It is not the same as copying the physical PostgreSQL data directory.

---

# 📦 8. Selective Backup and Restore

Sometimes you do not need the entire database.

Suppose a university application has:

- Students.
- Teachers.
- Courses.
- Enrolments.
- Results.
- Attendance.

You may need to export only the `students` table.

## 8.1 Backup a Specific Table

```bash
pg_dump \
    -U postgres \
    -d backup_lab \
    -t public.students \
    -F c \
    -f students.dump
```

## 8.2 Backup a Specific Schema

```bash
pg_dump \
    -U postgres \
    -d backup_lab \
    -n public \
    -F c \
    -f public_schema.dump
```

## 8.3 Schema-Only Backup

```bash
pg_dump \
    -U postgres \
    -d backup_lab \
    --schema-only \
    -f schema.sql
```

This captures schema definitions without ordinary table data.

## 8.4 Data-Only Backup

```bash
pg_dump \
    -U postgres \
    -d backup_lab \
    --data-only \
    -f data.sql
```

This exports data without the normal schema definitions.

## 8.5 Important Dependency Warning

A table may depend on:

- Types.
- Sequences.
- Functions.
- Other tables.
- Extensions.
- Schemas.

Restoring one selected table may fail if its required dependencies are absent.

Selective backup is useful, but dependency planning is essential.

---

# 🏗️ 9. Physical Backup Engineering — pg_basebackup

Now let's move from logical backup to physical backup.

Imagine you want to recreate a complete database environment rather than rebuilding individual objects from SQL.

This is the purpose of a physical backup workflow.

## 9.1 What Is pg_basebackup?

`pg_basebackup` creates a physical base backup of a PostgreSQL cluster.

It connects to a running PostgreSQL server using the replication protocol.

It copies the database cluster's physical data.

## 9.2 Basic Architecture

```text
                  PRIMARY SERVER
                        |
                        v
                   WAL SENDER
                        |
                        v
                  PG_BASEBACKUP
                        |
                        v
                  BACKUP STORAGE
                        |
                        v
                PHYSICAL BACKUP
```

## 9.3 Prepare a Replication Role

On the source server:

```sql
CREATE ROLE backup_user
WITH LOGIN REPLICATION
PASSWORD 'replace_with_a_secret';
```

The role needs suitable authentication rules and network access.

The password is illustrative; production credentials should be managed securely.

## 9.4 Basic Physical Backup

Example:

```bash
pg_basebackup \
    -h 127.0.0.1 \
    -p 5432 \
    -U backup_user \
    -D /backup/postgres/base \
    -Fp \
    -Xs \
    -P
```

Explanation:

| Option | Meaning |
|---|---|
| `-h` | Server hostname |
| `-p` | Server port |
| `-U` | Replication role |
| `-D` | Destination directory |
| `-Fp` | Plain physical format |
| `-Xs` | Stream WAL during backup |
| `-P` | Show progress |

The destination must be appropriate for the backup workflow.

Do not run this against an arbitrary existing directory containing valuable files.

## 9.5 Why Is WAL Needed During Physical Backup?

Imagine copying a database while users continue changing records.

If you simply copy files at different times, the resulting collection may represent inconsistent moments.

WAL provides the recovery information needed to bring the physical backup to a consistent state.

The backup process coordinates with PostgreSQL to create a valid physical backup.

## 9.6 Backup Manifests and Verification

Modern PostgreSQL physical backup workflows can generate a backup manifest.

The manifest records backup-file information that can be checked using `pg_verifybackup` when supported.

Example:

```bash
pg_verifybackup /backup/postgres/base
```

This helps detect certain backup problems.

However:

**Manifest verification is not a substitute for an actual restore test.**

A successful verification does not prove that your application can operate correctly after restoration.

---

# 🧩 10. Full, Incremental and Differential Backup Concepts

Let's understand three common backup strategies.

## 10.1 Full Backup

A full backup copies the complete selected backup scope.

```text
DAY 1
  |
  v
FULL BACKUP
```

Advantages:

- Straightforward recovery chain.
- Easier conceptual understanding.
- Independent starting point for supported restore workflows.

Limitations:

- Can require significant storage.
- Can take considerable time.

## 10.2 Incremental Backup

An incremental backup stores changes since a previous backup in the chain.

```text
FULL BACKUP
     |
     v
INCREMENTAL 1
     |
     v
INCREMENTAL 2
     |
     v
INCREMENTAL 3
```

Recovery may require the base backup and the relevant incremental chain.

## 10.3 Differential Backup

A differential backup generally stores changes since the most recent full backup.

```text
FULL BACKUP
     |
     +----------+
     |          |
     v          v
  DIFF 1      DIFF 2
```

The latest differential backup is usually restored with its corresponding full backup in systems implementing this strategy.

## 10.4 Comparison

| Property | Full | Incremental | Differential |
|---|---|---|---|
| Backup scope | Complete | Changes since previous backup | Changes since full backup |
| Storage use | Usually highest | Often lower | Often grows between full backups |
| Restore chain | Simpler | May require multiple backups | Usually full plus latest differential |
| Management | Simpler | More complex | Moderate |

These are general backup concepts.

They are not interchangeable PostgreSQL command options.

## 10.5 PostgreSQL Incremental Physical Backup

Modern PostgreSQL versions support incremental physical backup workflows through `pg_basebackup` and `pg_combinebackup`.

The exact command options and requirements depend on the PostgreSQL version.

The basic conceptual process is:

```text
               FULL BASE BACKUP
                       |
                       v
                INCREMENTAL BACKUP
                       |
                       v
                INCREMENTAL BACKUP
                       |
                       v
                 PG_COMBINEBACKUP
                       |
                       v
                COMBINED BACKUP
                       |
                       v
                 RECOVERY WORKFLOW
```

Do not assume that incremental physical backups work like a generic filesystem incremental copy.

Use the version-specific PostgreSQL documentation and test the complete restore process.

---

# 🧠 11. Understanding WAL Archiving

Now we reach one of the most important PostgreSQL recovery concepts.

WAL stands for Write-Ahead Log.

You already studied it in L1.

Let's connect that knowledge to production recovery.

## 11.1 What Does WAL Do?

PostgreSQL records changes in WAL before the corresponding data pages are written to durable storage.

WAL supports:

- Crash recovery.
- Physical replication.
- Point-in-Time Recovery.
- Durability mechanisms.

WAL is not simply a text file containing SQL statements.

It contains low-level information used by PostgreSQL to recover database state.

## 11.2 WAL Segment Files

PostgreSQL stores WAL in the `pg_wal` directory.

WAL is divided into segment files.

The default segment size is commonly 16 MB, but the size is determined at PostgreSQL build time and should not be treated as universal.

## 11.3 Why Archive WAL?

Suppose you have a base backup from Monday.

On Tuesday, the database changes thousands of records.

On Wednesday, an accidental deletion occurs.

Can you recover to Tuesday afternoon?

A base backup alone may not contain all the changes needed to reach that exact time.

Archived WAL segments provide the additional change history needed for supported recovery workflows.

### Visualisation

```text
               BASE BACKUP
                    |
                    v
                MONDAY
                    |
                    v
                WAL 001
                    |
                    v
                WAL 002
                    |
                    v
                WAL 003
                    |
                    v
                WAL 004
                    |
                    v
                RECOVERY
                    |
                    v
              TARGET TIME
```

The base backup and required WAL history work together.

## 11.4 WAL Archiving Configuration

Important PostgreSQL settings include:

- `archive_mode`.
- `archive_command`.
- `archive_library`, where applicable.
- `archive_timeout`.

Inspect:

```sql
SHOW archive_mode;
```

```sql
SHOW archive_command;
```

```sql
SHOW archive_timeout;
```

`archive_mode` generally requires a server restart when changed.

## 11.5 Archive Command

An illustrative configuration might look like:

```conf
archive_mode = on
archive_command = 'test ! -f /backup/wal/%f && cp %p /backup/wal/%f'
```

This is a simplified local-filesystem example.

A production archive process needs:

- Secure destination storage.
- Correct permissions.
- Reliable transfer.
- Duplicate handling.
- Error reporting.
- Monitoring.
- Capacity management.
- Protection against accidental deletion.

The archive command must return success only when the segment has been safely archived.

If archiving fails, PostgreSQL retries the archive operation.

Persistent archive failure can cause WAL accumulation.

## 11.6 archive_timeout

`archive_timeout` can force a WAL segment switch after a configured period.

It does not guarantee that archive files will appear at exact regular intervals.

The actual behaviour depends on workload and segment switching.

## 11.7 Monitor WAL Archiving

```sql
SELECT
    archived_count,
    last_archived_wal,
    last_archived_time,
    failed_count,
    last_failed_wal,
    last_failed_time
FROM pg_stat_archiver;
```

Interpret:

- `archived_count`: successfully archived segments.
- `failed_count`: failed archive attempts.
- `last_archived_time`: last successful archive timestamp.
- `last_failed_time`: last failed archive timestamp.

These counters are cumulative since statistics reset.

A zero failure count does not prove that your archive destination is currently reachable.

Check actual archive delivery and recovery readiness.

---

# ⏪ 12. Point-in-Time Recovery — PITR

Now imagine an important event.

Your database is working correctly at 10:00 AM.

At 10:30 AM, a developer accidentally deletes important records.

The transaction commits.

At 10:31 AM, the team notices.

Can you recover the database to 10:29 AM?

This is Point-in-Time Recovery.

## 12.1 What Is PITR?

PITR restores a PostgreSQL database cluster from a physical base backup and replays WAL until a selected recovery target.

The recovery target can be based on:

- Time.
- Transaction ID.
- Named restore point.
- Other supported recovery target criteria.

### PITR architecture

```text
                PHYSICAL BASE BACKUP
                         |
                         v
                  RESTORE DATA FILES
                         |
                         v
                  START RECOVERY
                         |
                         v
                   READ WAL FILES
                         |
                         v
                  REPLAY DATABASE
                         |
                         v
                 REACH TARGET POINT
                         |
                         v
                 PROMOTE / COMPLETE
                         |
                         v
                 VALIDATE DATABASE
```

## 12.2 What Do You Need?

For a successful PITR workflow, you generally need:

1. A valid physical base backup.
2. All required WAL segments from the backup's recovery starting point through the target.
3. Appropriate timeline history files when relevant.
4. Correct recovery configuration.
5. A suitable recovery environment.
6. Verification after recovery.

If required WAL segments are missing, the target may be unreachable.

## 12.3 Recovery Target Time

Imagine:

```text
10:00:00  Base backup point
10:10:00  Student enrolment
10:20:00  Quiz submission
10:29:00  Course completion
10:30:00  Accidental deletion
10:35:00  Incident detected
```

If the goal is to recover to before the deletion, select a recovery target before the destructive transaction.

The exact target must be based on reliable evidence and the transaction timeline.

## 12.4 Recovery Configuration

Modern PostgreSQL uses recovery-related settings in its configuration and signal files.

For example, a physical recovery setup may use:

- `restore_command`.
- `recovery_target_time`.
- `recovery_target_action`.
- `recovery_target_timeline`.
- `recovery.signal`.

PostgreSQL 12 and later use `recovery.signal` for archive recovery.

Older versions used different recovery configuration mechanisms.

Do not use obsolete `recovery.conf` instructions for modern PostgreSQL versions.

## 12.5 Conceptual Recovery Configuration

```conf
restore_command = 'cp /backup/wal/%f %p'

recovery_target_time = '2026-12-20 10:29:59+05:30'

recovery_target_action = 'pause'
```

The timestamp is illustrative.

The actual recovery configuration must match the backup, WAL archive, server version and intended target.

`pause` allows inspection at the target before completing recovery.

Other recovery actions include `promote` and `shutdown`, with version-specific behaviour and operational implications.

## 12.6 Timeline Concept

PostgreSQL can create new timelines when recovery is completed and a server begins a new history branch.

Imagine two possible database histories:

```text
                  TIMELINE 1
                       |
             +---------+---------+
             |                   |
             v                   v
          RECOVERY A          RECOVERY B
             |                   |
             v                   v
        TIMELINE 2          TIMELINE 3
```

Timeline history helps PostgreSQL understand which WAL history belongs to which recovery branch.

Do not casually mix WAL files from different histories.

---

# 🧪 13. Practical Lab 02 — Safe PITR Exercise

## ⚠️ Safety Requirements

This exercise must use a disposable PostgreSQL cluster.

Do not attempt PITR on your normal development or production database.

Use a separate test instance with enough storage.

## Objective

Create a physical base backup, archive WAL, introduce a controlled destructive event and recover to an earlier point.

## Step 1 — Prepare a disposable cluster

Configure a separate PostgreSQL instance with:

- Physical backup support.
- WAL archiving.
- Recovery storage.
- A test database.

## Step 2 — Create a test database

```sql
CREATE DATABASE pitr_lab;
```

Connect:

```sql
\c pitr_lab
```

## Step 3 — Create sample records

```sql
CREATE TABLE recovery_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    marks INTEGER
);
```

```sql
INSERT INTO recovery_students (
    student_name,
    marks
)
VALUES
    ('Aarav', 85),
    ('Meera', 92),
    ('Kabir', 78);
```

## Step 4 — Create a named restore point

```sql
SELECT pg_create_restore_point('before_delete');
```

Record the returned LSN and timestamp.

## Step 5 — Create a valid physical base backup

Use the configured backup procedure.

Ensure the backup has completed successfully.

## Step 6 — Generate additional WAL activity

```sql
INSERT INTO recovery_students (
    student_name,
    marks
)
VALUES
    ('Riya', 89);
```

## Step 7 — Introduce a controlled failure

In this disposable environment only:

```sql
DELETE FROM recovery_students;
```

Do not use this command on a valuable database.

## Step 8 — Confirm the destructive event

```sql
SELECT COUNT(*) FROM recovery_students;
```

The result should be zero.

## Step 9 — Restore into a separate recovery environment

Use the base backup and required WAL archive.

Configure recovery to stop at the named restore point or an appropriate target before the deletion.

## Step 10 — Validate

Check:

```sql
SELECT *
FROM recovery_students
ORDER BY student_id;
```

Verify that the records from before the deletion are present.

### Deliverable

`pitr-recovery-exercise.md`

Document:

- Backup location.
- Backup completion status.
- WAL archive continuity.
- Recovery target.
- Recovery logs.
- Restored data.
- Validation results.
- Recovery duration.

---

# 🔍 14. Backup Validation — Proving Your Backup Is Usable

Let's understand an important distinction.

Suppose your backup process reports:

```text
Backup completed successfully.
```

Does that prove recovery will work?

No.

The backup may still be:

- Incomplete.
- Corrupted.
- Missing dependencies.
- Missing required WAL.
- Encrypted with an unavailable key.
- Stored on an inaccessible system.
- Incompatible with the intended restore environment.

## 14.1 Backup Validation Layers

```text
               BACKUP FILE
                    |
                    v
               FILE EXISTS?
                    |
                    v
               FORMAT VALID?
                    |
                    v
               INTEGRITY CHECK?
                    |
                    v
                RESTORE TEST
                    |
                    v
               DATA VALIDATION
                    |
                    v
              APPLICATION TEST
                    |
                    v
              RECOVERY VERIFIED
```

## 14.2 Validation Techniques

### File-level checks

- File exists.
- Expected size.
- Correct permissions.
- Expected checksum.

### Archive-level checks

For a custom-format dump:

```bash
pg_restore -l backup_lab.dump
```

This verifies that the archive can be inspected.

### Physical backup verification

Where supported:

```bash
pg_verifybackup /backup/postgres/base
```

### Restore testing

Restore into a separate environment.

### Application validation

Test:

- Login-related queries.
- Important table access.
- Referential integrity.
- Critical workflows.
- Application compatibility.

## 14.3 Checksum Example

On Linux:

```bash
sha256sum backup_lab.dump
```

On Windows PowerShell:

```powershell
Get-FileHash .\backup_lab.dump -Algorithm SHA256
```

Checksums help detect unexpected file changes.

A checksum alone does not prove that a backup is semantically correct or restorable.

---

# 🔐 15. Backup Security Engineering

Backups may contain nearly all the sensitive information stored in the database.

Therefore, backup files must be treated as protected data.

## 15.1 Common Backup Risks

- Publicly accessible storage.
- Weak permissions.
- Unencrypted archives.
- Exposed credentials.
- Missing encryption keys.
- Backups stored on the same failed machine.
- Backups overwritten by ransomware.
- Inadequate retention.

## 15.2 Encryption

A logical backup can be encrypted using an appropriate external encryption tool.

For example, GPG can encrypt a file for a recipient whose public key is available.

```bash
gpg --encrypt \
    --recipient backup@example.com \
    backup_lab.dump
```

This is an illustrative command.

Production use requires secure key management and a tested decryption/recovery process.

## 15.3 Backup Storage Separation

A sensible architecture avoids keeping the only backup on the same storage system as the database.

```text
                PRIMARY DATABASE
                       |
                       v
                    BACKUP
                       |
          +------------+------------+
          |                         |
          v                         v
      LOCAL COPY                REMOTE COPY
          |                         |
          v                         v
     FAST ACCESS               FAILURE ISOLATION
```

Consider:

- Separate credentials.
- Separate storage accounts.
- Immutable retention where available.
- Off-site or geographically separated copies.
- Encryption.
- Restore testing.

---

# 📅 16. Backup Scheduling and Retention

A production database needs a backup policy.

A backup policy defines:

- What gets backed up.
- How often.
- Where backups are stored.
- How long they are retained.
- How backups are verified.
- How restoration is tested.
- Who is responsible.

## 16.1 Example Backup Schedule

The following schedule is illustrative, not a universal recommendation.

| Activity | Example schedule |
|---|---|
| Logical backup | Daily |
| Physical base backup | Weekly |
| WAL archiving | Continuous |
| Backup verification | After each backup |
| Restore test | Monthly |
| Disaster recovery exercise | Quarterly |

Actual schedules must be designed around RPO, RTO, workload, storage and business requirements.

## 16.2 Retention Policy

Suppose you retain:

- 7 daily backups.
- 4 weekly backups.
- 12 monthly backups.

This is one possible retention strategy.

But retention must also preserve required WAL and dependencies for the recovery targets you promise.

Do not delete WAL merely because it appears old.

## 16.3 The 3-2-1 Backup Principle

A widely used backup strategy is:

- 3 copies of important data.
- 2 different storage types or media.
- 1 copy off-site.

Some organisations strengthen this further with immutable or offline copies.

### Visualisation

```text
                IMPORTANT DATA
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        COPY 1      COPY 2      COPY 3
        PRIMARY     LOCAL       OFF-SITE
                    BACKUP
```

The exact implementation depends on recovery requirements and threat models.

---

# 🔄 17. Replication Operations — Beyond Basic Configuration

You already studied replication in earlier PostgreSQL modules.

Now let's operate replication as a production responsibility.

## 17.1 Physical Replication

Physical replication transfers WAL-level changes to a compatible standby cluster.

It maintains a physical copy of the database cluster.

## 17.2 Logical Replication

Logical replication publishes selected row-level changes to subscribers.

It allows selective table-level data distribution.

### Comparison

| Property | Physical | Logical |
|---|---|---|
| Replication level | Physical WAL | Logical changes |
| Scope | Cluster-level | Selected database objects |
| Schema changes | Physical changes follow WAL | DDL is not automatically replicated |
| Version flexibility | Tighter compatibility requirements | Can support certain cross-version use cases |
| Selectivity | Whole physical cluster | Publications and tables |
| Use cases | HA and standby | Data distribution and integration |

## 17.3 Inspect Physical Replication

On the primary:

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

On the standby:

```sql
SELECT
    status,
    sender_host,
    sender_port,
    latest_end_lsn,
    latest_end_time
FROM pg_stat_wal_receiver;
```

The exact columns vary by PostgreSQL version.

## 17.4 Understand LSN Positions

LSN means Log Sequence Number.

It identifies a position in WAL.

Replication progresses through several stages.

```text
PRIMARY WAL
    |
    v
 SENT
    |
    v
 WRITTEN
    |
    v
 FLUSHED
    |
    v
 REPLAYED
```

### Meaning

- Sent: WAL has been sent by the primary.
- Written: WAL has been written by the standby.
- Flushed: WAL has been flushed to durable storage on the standby.
- Replayed: WAL changes have been applied to the standby database state.

These positions help diagnose where replication is delayed.

## 17.5 Calculate Approximate Byte Difference

Example:

```sql
SELECT
    pg_size_pretty(
        pg_wal_lsn_diff(
            sent_lsn,
            replay_lsn
        )::BIGINT
    ) AS approximate_replay_gap
FROM pg_stat_replication;
```

This calculates an LSN distance.

It is a byte-distance estimate, not a direct time-lag measurement.

## 17.6 Why Timestamp-Based Lag Can Mislead

A commonly used expression is:

```sql
SELECT
    now() - pg_last_xact_replay_timestamp();
```

This can provide useful context.

However, if the primary is idle, the last replayed transaction timestamp may become old even though the standby is fully caught up.

Therefore, do not use this measurement alone as a universal replication-lag indicator.

---

# 🚨 18. Replication Slot Engineering

Replication slots help prevent required WAL from being removed before a consumer has received it.

But they introduce an operational risk.

Imagine a standby becomes disconnected.

The primary retains WAL because the replication slot indicates that the consumer still needs it.

If the consumer remains disconnected for a long time, WAL storage can grow significantly.

## 18.1 Architecture

```text
               PRIMARY
                  |
                  v
            REPLICATION SLOT
                  |
                  v
              REQUIRED WAL
                  |
                  v
             STANDBY OFFLINE
                  |
                  v
              WAL RETENTION
                  |
                  v
             DISK PRESSURE
```

## 18.2 Inspect Replication Slots

```sql
SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn,
    confirmed_flush_lsn
FROM pg_replication_slots;
```

Some columns are relevant only to particular slot types and PostgreSQL versions.

## 18.3 Inspect Retained WAL Distance

```sql
SELECT
    slot_name,
    active,
    pg_size_pretty(
        pg_wal_lsn_diff(
            pg_current_wal_lsn(),
            restart_lsn
        )::BIGINT
    ) AS approximate_retained_wal_distance
FROM pg_replication_slots
WHERE restart_lsn IS NOT NULL;
```

This is an approximate LSN distance, not necessarily the exact number of bytes physically occupying `pg_wal`.

Actual disk usage must be inspected separately.

## 18.4 Operational Rules

- Monitor inactive slots.
- Monitor WAL retention.
- Investigate disconnected consumers.
- Review slot retention limits where supported.
- Understand the consequences before dropping a slot.
- Never manually delete files from `pg_wal`.

Dropping an unnecessary slot can allow WAL recycling, but may make a disconnected standby or logical consumer require reinitialisation.

---

# 🧯 19. Replication Failure Investigation

Suppose the standby is not receiving WAL.

What should you investigate?

Use a structured workflow.

## 19.1 Step 1 — Check Primary Availability

Can the standby reach the primary?

Test the network path and PostgreSQL port.

## 19.2 Step 2 — Check Replication Authentication

Inspect:

- Replication role.
- Password.
- `pg_hba.conf`.
- Connection permissions.

## 19.3 Step 3 — Check WAL Sender Capacity

Inspect:

```sql
SHOW max_wal_senders;
```

Check current replication connections:

```sql
SELECT COUNT(*)
FROM pg_stat_replication;
```

## 19.4 Step 4 — Check Replication Slot

```sql
SELECT *
FROM pg_replication_slots;
```

Look for inactive slots and retention risks.

## 19.5 Step 5 — Check Standby Receiver

```sql
SELECT *
FROM pg_stat_wal_receiver;
```

## 19.6 Step 6 — Inspect Logs

Check PostgreSQL logs on both primary and standby.

## 19.7 Step 7 — Check Storage

Inspect filesystem capacity.

A full disk can interrupt WAL operations and replication.

## 19.8 Step 8 — Recovery Plan

Depending on the cause:

- Restore network connectivity.
- Correct authentication.
- Fix capacity limits.
- Repair archive availability.
- Reinitialise the standby if required.
- Use `pg_rewind` only when its prerequisites and recovery conditions are satisfied.

Do not perform a rebuild until you understand the failure and preserve required evidence.

---

# 📊 20. RPO and RTO — Designing Recovery Objectives

Now let's understand the business side of recovery.

Imagine two applications.

### Application A

A personal learning notes application.

Losing a few minutes of data may be tolerable.

### Application B

A financial transaction platform.

Losing even a small amount of committed transaction data may be unacceptable.

Both applications need recovery strategies, but their requirements differ.

## 20.1 RPO — Recovery Point Objective

RPO measures the maximum acceptable amount of data loss in time.

Example:

RPO = 10 minutes.

The recovery design should aim to ensure that no more than the agreed 10 minutes of data is lost.

## 20.2 RTO — Recovery Time Objective

RTO measures the maximum acceptable time to restore service.

Example:

RTO = 30 minutes.

The recovery design should aim to restore service within 30 minutes.

## 20.3 Visual Timeline

```text
                 FAILURE
                    |
                    v
      <-------------+-------------->
      |                          |
      v                          v
 LAST RECOVERABLE             SERVICE
 DATA POINT                   RESTORED
      |                          |
      +---------- RTO? ----------+
```

More precisely:

- RPO is the time difference between the failure and the last recoverable point.
- RTO is the elapsed time from service interruption until service is restored.

## 20.4 Example Recovery Objectives

These are hypothetical planning targets.

| System | Example RPO | Example RTO |
|---|---:|---:|
| Personal notes | 24 hours | 8 hours |
| Learning platform | 15 minutes | 1 hour |
| Payment system | 1 minute | 15 minutes |

Actual targets must be agreed with stakeholders and supported by tested infrastructure.

Do not promise an RPO or RTO simply because the technology theoretically supports it.

## 20.5 What Influences RPO?

- Backup frequency.
- WAL archive frequency and continuity.
- Replication mode.
- Commit durability.
- Failure type.
- Storage reliability.

## 20.6 What Influences RTO?

- Backup size.
- Restore throughput.
- WAL replay volume.
- Infrastructure provisioning.
- DNS and network changes.
- Application startup.
- Validation.
- Human decision time.

---

# 🏢 21. Disaster Recovery Architecture

Disaster recovery is the process of restoring database services and data after a major disruptive event.

A disaster may involve:

- Database corruption.
- Server destruction.
- Storage failure.
- Network-region failure.
- Ransomware.
- Cloud provider outage.
- Human error.

## 21.1 Recovery Architecture

```text
              PRIMARY REGION
                    |
                    v
                DATABASE
                    |
          +---------+---------+
          |                   |
          v                   v
       BACKUP              WAL ARCHIVE
          |                   |
          +---------+---------+
                    |
                    v
              REMOTE STORAGE
                    |
                    v
             RECOVERY REGION
                    |
                    v
             RESTORE CLUSTER
                    |
                    v
             VALIDATE DATABASE
                    |
                    v
             RESTORE APPLICATION
                    |
                    v
               SERVICE ONLINE
```

## 21.2 Disaster Recovery Strategies

### Backup and Restore

Recover using backups and required WAL.

Advantages:

- Can be cost-effective.
- Suitable for many workloads.
- Supports historical recovery.

Limitations:

- Restore may take time.
- Recovery depends on backup availability and completeness.

### Warm Standby

A standby is maintained and can be promoted after validation.

Advantages:

- Faster recovery than rebuilding from scratch in many cases.
- WAL replication keeps it relatively current.

Limitations:

- Infrastructure cost.
- Replication lag.
- Failover complexity.
- Split-brain risk.

### Hot Standby / Hot DR

A continuously running standby may be available for read-only queries and potential promotion.

The exact recovery process still requires coordination and verification.

## 21.3 Recovery Strategy Comparison

| Strategy | Recovery speed | Complexity | Infrastructure cost |
|---|---|---|---|
| Backup and restore | Often slower | Moderate | Often lower |
| Warm standby | Faster in many cases | Higher | Higher |
| Hot standby | Potentially fastest | Higher | Higher |

These are qualitative tendencies, not guaranteed recovery times.

---

# ❤️ 22. Business Continuity — Recovery Beyond PostgreSQL

Imagine PostgreSQL has been successfully restored.

But:

- The backend cannot connect.
- DNS still points to the old server.
- Encryption keys are unavailable.
- The application cannot authenticate.
- Required external services are offline.

Is the business recovered?

No.

Business continuity considers the complete service.

## 22.1 Business Continuity Components

- Database recovery.
- Application recovery.
- Network recovery.
- DNS and routing.
- Identity and authentication.
- Secret availability.
- Encryption key recovery.
- External service dependencies.
- Communication.
- Staff responsibilities.
- User impact management.

### Visualisation

```text
                 BUSINESS SERVICE
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
    DATABASE         APPLICATION       NETWORK
       |                |                |
       +----------------+----------------+
                        |
                        v
                SUPPORTING SERVICES
                        |
                        v
                BUSINESS RESTORED
```

## 22.2 Business Continuity Plan

A business continuity plan should document:

1. Critical systems.
2. Recovery priorities.
3. RPO and RTO.
4. Recovery responsibilities.
5. Communication channels.
6. Infrastructure dependencies.
7. Recovery procedures.
8. Validation requirements.
9. Escalation contacts.
10. Post-recovery review.

## 22.3 Recovery Priorities

A university platform might prioritise:

1. Identity and authentication.
2. Core database.
3. Course and enrolment services.
4. Assessment submissions.
5. Learning progress.
6. Analytics and historical reporting.

This is only an example.

Actual priorities should be established through business impact analysis.

---

# 🧪 23. Practical Laboratory 03 — Design a Backup Policy

## Objective

Create a backup policy for a learning platform.

Assume:

- Database size: 100 GB.
- Business operation: 24/7.
- Example RPO: 15 minutes.
- Example RTO: 60 minutes.

These values are hypothetical planning inputs.

## Tasks

### Task 1 — Choose Backup Methods

Evaluate:

- Logical backup.
- Physical base backup.
- WAL archiving.
- Replication.

### Task 2 — Design Schedule

Specify:

- Full backup frequency.
- Incremental backup strategy if supported.
- WAL archive requirements.
- Retention.
- Verification.

### Task 3 — Design Storage

Specify:

- Primary backup destination.
- Secondary destination.
- Off-site copy.
- Encryption.
- Access control.

### Task 4 — Design Recovery

Explain how the database would be restored after:

- Accidental table deletion.
- Server failure.
- Storage loss.
- Region failure.

### Task 5 — Validate RPO and RTO

Explain how you will measure whether the targets are actually achievable.

### Deliverable

`backup-policy-and-recovery-design.md`

---

# 🧪 24. Practical Laboratory 04 — Backup Restoration Validation

## Objective

Prove that your logical backup can be restored.

### Step 1

Create a test database.

### Step 2

Insert known records.

### Step 3

Create a custom-format dump.

### Step 4

Create a separate restore database.

### Step 5

Restore the backup.

### Step 6

Compare row counts.

### Step 7

Compare selected data.

### Step 8

Verify constraints and indexes.

### Step 9

Run application-level test queries.

### Step 10

Record recovery duration.

### Deliverable

`backup-restore-validation-report.md`

Include:

- Source database.
- Backup filename.
- Backup creation time.
- Restore destination.
- Restore duration.
- Validation queries.
- Expected results.
- Actual results.
- Issues encountered.

---

# 🧪 25. Practical Laboratory 05 — Replication Health Investigation

## Objective

Investigate a PostgreSQL primary and standby.

### On primary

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

### On standby

```sql
SELECT pg_is_in_recovery();
```

```sql
SELECT *
FROM pg_stat_wal_receiver;
```

### Investigate

1. Is the standby connected?
2. Is WAL being received?
3. Is WAL being replayed?
4. Is the standby synchronous or asynchronous?
5. Are there replication slots?
6. Is WAL retention increasing?
7. Is the standby sufficiently current?

### Deliverable

`replication-health-investigation.md`

---

# 🚨 26. Practical Laboratory 06 — Disaster Recovery Simulation

## Safety Requirements

Use a disposable environment.

Do not shut down or damage your normal database to simulate disaster.

Do not delete WAL files.

Do not modify valuable database directories.

## Scenario

A learning platform's primary database has become unavailable.

You must recover from the prepared backup and WAL archive.

### Phase 1 — Incident Assessment

Document:

- Failure symptoms.
- Affected services.
- Available backups.
- Available WAL.
- Recovery environment.

### Phase 2 — Recovery Planning

Choose:

- Backup to restore.
- Recovery target.
- Target infrastructure.
- Expected RPO.
- Expected RTO.

### Phase 3 — Recovery

Execute the documented restoration process.

### Phase 4 — Verification

Verify:

- Database startup.
- Required tables.
- Important records.
- Constraints.
- Indexes.
- Application connectivity.
- Critical workflows.

### Phase 5 — Recovery Review

Compare actual recovery time with the target.

Record:

- What worked.
- What failed.
- Missing documentation.
- Missing dependencies.
- Performance limitations.
- Improvements required.

### Deliverable

`disaster-recovery-simulation-report.md`

---

# 🧠 27. Common Backup and Recovery Mistakes

| Mistake | Consequence |
|---|---|
| Treating replication as backup | Accidental changes may propagate |
| Never testing restoration | Backup may be unusable |
| Keeping backup on same disk | Disk failure may destroy both |
| Deleting WAL manually | Recovery and replication may break |
| Ignoring replication slots | WAL storage may grow |
| Ignoring encryption keys | Encrypted backup may become unrecoverable |
| Incorrect retention policy | Required recovery history may disappear |
| Assuming pg_dump backs up entire cluster | Roles and tablespaces may be missing |
| Assuming a backup is always compatible | Restore may fail |
| Ignoring application recovery | Database may recover while service remains unavailable |
| Ignoring RPO and RTO | Recovery design may not meet business needs |

---

# 📚 28. AKTU Examination Preparation

## Short-Answer Questions

1. Define database backup.
2. What is a logical backup?
3. What is a physical backup?
4. Define WAL archiving.
5. What is Point-in-Time Recovery?
6. Define `pg_dump`.
7. What is the purpose of `pg_restore`?
8. What is `pg_basebackup`?
9. Define RPO.
10. Define RTO.
11. What is a replication slot?
12. What is disaster recovery?
13. What is business continuity?
14. Differentiate backup and replication.
15. What is backup validation?

## Long-Answer Questions

1. Explain logical and physical PostgreSQL backups.
2. Discuss PostgreSQL backup and restore utilities.
3. Explain the role of WAL in recovery.
4. Describe Point-in-Time Recovery.
5. Explain backup validation methods.
6. Differentiate full, incremental and differential backup strategies.
7. Explain PostgreSQL physical replication monitoring.
8. Discuss replication slot management.
9. Explain RPO and RTO with examples.
10. Design a disaster recovery architecture for an online learning platform.

## GATE-Style Questions

### Question 1

Which utility is commonly used for logical backup of one PostgreSQL database?

A. `pg_ctl`  
B. `pg_dump`  
C. `pg_isready`  
D. `pg_waldump`

**Answer:** B.

### Question 2

Which combination is required for a conventional PostgreSQL PITR workflow?

A. Only a CSV export.  
B. A physical base backup and required WAL history.  
C. Only a replication slot.  
D. Only a materialised view.

**Answer:** B.

### Question 3

What does RPO represent?

A. Maximum acceptable recovery duration.  
B. Maximum acceptable data-loss interval.  
C. Database query latency.  
D. Replication worker count.

**Answer:** B.

### Question 4

What does `pg_basebackup` create?

A. A physical base backup.  
B. A SQL query plan.  
C. A database index.  
D. A logical publication.

**Answer:** A.

### Question 5

Which statement is correct?

A. Replication always replaces backups.  
B. WAL archiving can support PITR.  
C. Logical dumps always preserve physical storage layout.  
D. Backup verification guarantees application correctness.

**Answer:** B.

---

# 🧠 29. Deep Understanding Challenge

Try answering without looking at the explanations.

1. Why are logical and physical backups different?
2. Why does `pg_dump` not automatically back up cluster-wide roles?
3. Why is a physical backup useful for PITR?
4. Why is WAL required during physical recovery?
5. Why is a backup taken before an accidental deletion valuable?
6. Why might a standby contain an accidental deletion?
7. What is the difference between backup and replication?
8. Why must backup files be stored separately from the primary database?
9. Why is backup verification different from restore testing?
10. What happens if required WAL segments are missing?
11. Why can inactive replication slots cause storage problems?
12. Why is LSN distance not the same as time lag?
13. Why is `pg_last_xact_replay_timestamp()` potentially misleading?
14. How do RPO and RTO influence backup design?
15. Why is database restoration not the same as business recovery?

---

# 🏆 30. Module 02 Mastery Checklist

## Backup Fundamentals

- [ ] I understand why backups are necessary.
- [ ] I can differentiate logical and physical backups.
- [ ] I understand full backups.
- [ ] I understand incremental backups.
- [ ] I understand differential backups.
- [ ] I understand backup retention.
- [ ] I understand backup security.

## PostgreSQL Tools

- [ ] I can create a `pg_dump` backup.
- [ ] I can create a custom-format backup.
- [ ] I can inspect an archive using `pg_restore -l`.
- [ ] I can restore a logical backup.
- [ ] I understand `pg_dumpall`.
- [ ] I understand `pg_basebackup`.
- [ ] I understand `pg_verifybackup`.
- [ ] I understand incremental physical backup concepts.

## WAL and Recovery

- [ ] I understand WAL.
- [ ] I understand WAL archiving.
- [ ] I understand archive configuration.
- [ ] I can inspect `pg_stat_archiver`.
- [ ] I understand PITR.
- [ ] I understand recovery targets.
- [ ] I understand recovery timelines.
- [ ] I can plan a controlled recovery exercise.

## Replication Operations

- [ ] I understand physical replication.
- [ ] I understand logical replication.
- [ ] I can inspect replication health.
- [ ] I understand LSN positions.
- [ ] I understand replication slots.
- [ ] I can investigate replication lag.
- [ ] I understand WAL retention risks.

## Business Continuity

- [ ] I can explain RPO.
- [ ] I can explain RTO.
- [ ] I can design a recovery strategy.
- [ ] I understand disaster recovery.
- [ ] I understand business continuity.
- [ ] I can prepare a recovery report.

## Practical Evidence

- [ ] Logical backup completed.
- [ ] Logical restore completed.
- [ ] Physical backup workflow studied.
- [ ] Backup validation completed.
- [ ] WAL archive workflow documented.
- [ ] PITR exercise completed.
- [ ] Replication health investigation completed.
- [ ] Recovery objectives documented.
- [ ] Disaster recovery plan completed.

---

# 📊 31. Module 02 Assessment Rubric

| Competency | Beginner | Practitioner | Independent |
|---|---|---|---|
| Logical backup | Understands tools | Creates and restores dumps | Designs selective backup workflows |
| Physical backup | Understands concept | Creates base backups | Plans physical recovery |
| WAL archiving | Understands WAL | Configures archive workflow | Diagnoses archive failures |
| PITR | Understands recovery | Performs guided recovery | Plans and validates recovery targets |
| Replication | Understands topology | Inspects replication | Investigates operational failures |
| Disaster recovery | Understands RPO/RTO | Prepares a plan | Validates complete recovery |

Your goal is independent competency supported by practical evidence.

---

# 🎉 32. Module Completion — What Comes Next?

You have now completed the learning roadmap for:

**PostgreSQL L5 — Module 02: Backup, Disaster Recovery, Replication and Business Continuity Engineering.** 🏆

You have learned that protecting data requires more than creating a backup file.

A reliable recovery strategy needs:

- Appropriate backup methods.
- Valid physical or logical backups.
- Continuous WAL availability where required.
- Secure backup storage.
- Tested restoration.
- Replication monitoring.
- Recovery objectives.
- Disaster recovery procedures.
- Application-level validation.

But L5 still has one final module.

## 🚀 Next: L5 Module 03

**Monitoring, Capacity Planning, Incident Response and Operational Automation**

We will study:

1. Database monitoring.
2. Observability.
3. PostgreSQL statistics.
4. Infrastructure monitoring.
5. Connection monitoring.
6. Query and lock diagnostics.
7. Replication and WAL monitoring.
8. Capacity planning.
9. Incident response.
10. Operational runbooks.
11. Automation.
12. Reliability engineering.

---

# ❤️ Final Engineering Lesson

A beginner asks:

"How do I create a database backup?" 😎

A database developer asks:

"How do I restore my database?" 🧑‍💻

A database operator asks:

"Can I recover the database within our required RPO and RTO?" 🛡️

And a reliability engineer asks:

"What if the primary server, backup destination and replication standby are affected by the same infrastructure failure?" 😭

That last question is why recovery architecture must account for failure domains, independent storage, recovery dependencies and tested procedures.

**Never trust a backup merely because it exists. Trust a recovery procedure only after it has been successfully tested.** 💾🐘
