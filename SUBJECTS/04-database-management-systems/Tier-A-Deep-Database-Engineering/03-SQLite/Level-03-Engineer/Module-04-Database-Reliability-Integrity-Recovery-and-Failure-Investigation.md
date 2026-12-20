# SQLite L3 — Engineer 🛠️
## Module 04 — Database Reliability, Integrity, Recovery and Failure Investigation 🛡️

**Suggested filename:** `04-database-reliability-integrity-recovery-and-failure-investigation.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L3 — Engineer 🔬  
**Technology:** SQLite 🗄️

---

# 1. Welcome to the Database Emergency Response Lab 🚨

Imagine you are developing a college management application. 🎓

Your SQLite database contains:

- 50,000 student records.
- 200,000 attendance records.
- 100,000 examination records.
- Student fee information.
- Important administrative records.

Everything works normally.

Then one morning:

```text
APPLICATION ERROR

Unable to open database file.
```

You restart the application.

The problem remains.

You inspect the database directory:

```text
college.db
college.db-wal
college.db-shm
```

You are unsure what happened.

Your first reaction:

**"Bhai, database gaya kya? 😭"**

Relax. 😎

A database failure does not automatically mean all data is lost.

But your next actions matter enormously.

An incorrect recovery attempt can make a recoverable situation worse.

This module teaches you how to investigate database failures systematically.

## Our Mission 🎯

By the end of this module, you should understand:

1. What database reliability means.
2. How database integrity differs from application correctness.
3. How SQLite protects data during transactions.
4. How crash recovery works.
5. How to identify possible corruption.
6. How to create safe backups.
7. How to restore databases.
8. How to investigate database growth.
9. How to understand RPO and RTO.
10. How to build a practical database recovery toolkit.

---

# 2. Database Reliability — What Does It Actually Mean? 🧠

Imagine a bank stores customer balances.

A database that works only when everything is perfect is not a reliable database.

A reliable database should behave predictably when:

- The application crashes.
- The operating system restarts.
- Power is interrupted.
- Storage becomes unavailable.
- A transaction fails.
- Multiple connections compete.
- An application performs an incorrect operation.
- A database needs restoration.

**Database reliability is the ability of a database system to preserve and provide correct data under expected operating conditions and recover appropriately from failures.** 🛡️

## 2.1 Five Dimensions of Reliability

| Dimension | Meaning |
|---|---|
| Availability | Database is accessible when required |
| Integrity | Data and database structures remain valid |
| Durability | Committed data survives failures according to configured guarantees |
| Recoverability | Database can be restored after failure |
| Consistency | Database rules and application invariants remain satisfied |

These dimensions are related, but they are not identical.

A database can be structurally valid while containing incorrect business data.

A database can be healthy but temporarily unavailable.

A database can be available but lack a recent backup.

Professional engineering must consider all of these.

---

# 3. Database Integrity vs Data Correctness 🔍

This distinction is extremely important.

Suppose a university database contains:

```text
Student ID: 101
Student Name: Aman
Marks: 150
```

Assume the examination system permits marks only between 0 and 100.

The database file may be structurally healthy.

But the marks are logically invalid.

This gives us two different concepts.

## 3.1 Structural Integrity

Structural integrity concerns the correctness of the database's internal organisation.

Examples:

- Database pages are structurally valid.
- B-tree structures are consistent.
- Database records can be interpreted.
- Internal references are valid.
- Database-file structures are not corrupted.

## 3.2 Logical Integrity

Logical integrity concerns whether the stored information satisfies the intended rules.

Examples:

- Student marks are within the valid range.
- Every attendance record belongs to an existing student.
- Payment records follow application rules.
- Required fields are present.
- Business identifiers are unique.

## 3.3 Visual Comparison

```text
              DATABASE HEALTH
                    |
          +---------+---------+
          |                   |
          v                   v
    STRUCTURAL             LOGICAL
     INTEGRITY             INTEGRITY
          |                   |
          v                   v
    FILE STRUCTURE       BUSINESS RULES
    B-TREE PAGES         VALID RELATIONSHIPS
    RECORD FORMAT        CORRECT VALUES
    STORAGE METADATA     APPLICATION RULES
```

A successful structural integrity check does not prove that every business rule has been followed.

Remember this throughout your engineering journey.

---

# 4. SQLite Integrity-Checking Tools 🔬

SQLite provides useful mechanisms for investigating database structure.

Let's examine them.

## 4.1 PRAGMA integrity_check

```sql
PRAGMA integrity_check;
```

This performs a comprehensive structural consistency check.

It examines database structures and reports detected problems.

A healthy database commonly returns:

```text
ok
```

But do not interpret `ok` as:

- Every application record is correct.
- Every payment is valid.
- Every business rule has been followed.
- Every external file exists.
- Every backup is recoverable.

It means the checks performed by SQLite did not report structural problems.

## 4.2 PRAGMA quick_check

```sql
PRAGMA quick_check;
```

This performs a faster, less comprehensive integrity check.

It is useful for certain routine validation workflows.

However, it is not a replacement for a complete integrity investigation when serious corruption is suspected.

## 4.3 Foreign Key Integrity

SQLite has a separate foreign-key validation command:

```sql
PRAGMA foreign_key_check;
```

This checks for foreign-key violations.

Example:

```sql
CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER,
    FOREIGN KEY (department_id)
        REFERENCES departments(id)
);
```

If a student refers to a non-existent department, a foreign-key violation may exist.

Remember that SQLite foreign-key enforcement must be enabled on the relevant connection:

```sql
PRAGMA foreign_keys = ON;
```

This setting is connection-specific.

Also remember that a foreign-key check and a complete business-rule audit are different operations.

## 4.4 Comparison

| Command | Purpose |
|---|---|
| `integrity_check` | Comprehensive structural consistency checking |
| `quick_check` | Faster, less comprehensive structural checking |
| `foreign_key_check` | Check foreign-key violations |

---

# 5. Build a Database Health Inspector 🩺

Let's build a Python utility.

Create:

`sqlite_health_inspector.py`

```python
import sqlite3
from pathlib import Path


def inspect_database(database_path):
    path = Path(database_path)

    if not path.exists():
        print("Database file does not exist.")
        return

    connection = sqlite3.connect(
        database_path
    )

    try:
        print("DATABASE HEALTH REPORT")
        print("======================")

        print(
            "SQLite version:",
            sqlite3.sqlite_version
        )

        print(
            "Page size:",
            connection.execute(
                "PRAGMA page_size"
            ).fetchone()[0]
        )

        print(
            "Page count:",
            connection.execute(
                "PRAGMA page_count"
            ).fetchone()[0]
        )

        print(
            "Freelist count:",
            connection.execute(
                "PRAGMA freelist_count"
            ).fetchone()[0]
        )

        print(
            "Journal mode:",
            connection.execute(
                "PRAGMA journal_mode"
            ).fetchone()[0]
        )

        print("\nIntegrity check:")

        for row in connection.execute(
            "PRAGMA integrity_check"
        ):
            print(row[0])

        print("\nForeign key check:")

        foreign_key_errors = connection.execute(
            "PRAGMA foreign_key_check"
        ).fetchall()

        if foreign_key_errors:
            for error in foreign_key_errors:
                print(error)
        else:
            print("No foreign-key violations reported.")

    finally:
        connection.close()


if __name__ == "__main__":
    inspect_database(
        "engineering_lab.db"
    )
```

## What Does This Tool Tell Us? 📊

It gives us an initial view of:

- SQLite version.
- Page size.
- Page count.
- Free-list allocation.
- Journal mode.
- Structural integrity.
- Foreign-key violations.

This is a basic diagnostic tool.

It does not establish full application correctness or guarantee that the database is available to every application process.

---

# 6. What Is Database Corruption? 💔

Database corruption occurs when database content or internal structures become invalid in a way that prevents normal database operations or violates expected storage consistency.

Imagine a library where:

- Shelf numbers are damaged.
- Book pages are missing.
- The catalogue points to non-existent shelves.
- A book's internal organisation is broken.

A database can experience similar problems.

## 6.1 Possible Symptoms

You might encounter:

```text
database disk image is malformed
```

Other symptoms can include:

- Queries failing unexpectedly.
- Integrity-check errors.
- Database-open failures.
- Missing or invalid records.
- Unexpected database behaviour.
- I/O errors.
- Malformed B-tree structures.

Not every database error indicates corruption.

For example, `SQLITE_BUSY` is normally a concurrency issue, not proof of corruption.

## 6.2 Common Causes

| Cause | Explanation |
|---|---|
| Storage hardware failure | Underlying storage may return damaged or incomplete data |
| Filesystem problems | File operations may not behave as expected |
| Unsafe file manipulation | Journal or WAL files may be mishandled |
| Application defects | Incorrect application-level file operations may damage data |
| Incomplete or unsafe backup | Backup may not represent a consistent database state |
| Operating-system or hardware failure | Interrupted writes or violated storage assumptions can contribute |

## 6.3 Important Warning ⚠️

Never assume that deleting these files will fix a problem:

```text
college.db-wal
college.db-shm
college.db-journal
```

These files may contain important recovery or coordination information.

Do not manually delete them while diagnosing a database.

---

# 7. SQLite Crash Recovery — What Happens After a Failure? 🧯

This is one of the most important concepts in database reliability.

Imagine a transaction is modifying database pages.

The application suddenly crashes.

What happens when the database is opened again?

SQLite uses journaling mechanisms to recover a consistent database state.

The exact recovery process depends on the active journal mode.

## 7.1 Crash Recovery in Rollback-Journal Mode

Recall from Module 03 that SQLite can use a rollback journal.

Before modifying database pages, SQLite preserves original page information in the journal.

If a crash occurs at an unfortunate point, the journal may be used during recovery.

### Visual Timeline

```text
TIME
 |
 v

BEGIN TRANSACTION
       |
       v
SAVE ORIGINAL PAGE
       |
       v
WRITE JOURNAL
       |
       v
MODIFY DATABASE PAGE
       |
       v
    CRASH
       |
       v
REOPEN DATABASE
       |
       v
DETECT HOT JOURNAL
       |
       v
RECOVERY PROCESS
       |
       v
RESTORE CONSISTENT STATE
```

A hot journal is a rollback journal that indicates an interrupted transaction may require recovery.

SQLite determines whether recovery is required using the journal's state and locking information.

Do not manually decide that every journal file is disposable.

## 7.2 Crash Recovery in WAL Mode

WAL mode uses a different strategy.

Committed transaction changes are recorded in the WAL.

After a crash, SQLite can examine the WAL and identify committed transactions.

The main database file may not yet contain every committed change because checkpointing may not have copied those changes into the main file.

### Visual Timeline

```text
DATABASE FILE
      |
      v
TRANSACTION WRITES TO WAL
      |
      v
COMMIT RECORD WRITTEN
      |
      v
APPLICATION CRASH
      |
      v
DATABASE REOPENED
      |
      v
WAL RECOVERY
      |
      v
COMMITTED CHANGES RECOGNISED
      |
      v
DATABASE AVAILABLE
```

The WAL can therefore contain committed changes that have not yet been checkpointed.

This is why manually deleting the WAL file can be dangerous.

## 7.3 Crash Recovery Does Not Replace Backups

Crash recovery handles certain interrupted transaction scenarios.

It does not protect you from every disaster.

For example:

- Accidental deletion committed successfully.
- Hardware destroys the database file.
- An attacker deletes database files.
- Application logic corrupts business data.
- Storage is permanently lost.

These situations require other recovery mechanisms.

---

# 8. Durability — How Safe Is a Committed Transaction? 🛡️

SQLite provides durability mechanisms, but durability depends on configuration and storage behaviour.

Let's understand an important PRAGMA:

```sql
PRAGMA synchronous;
```

SQLite supports several synchronous settings.

## 8.1 OFF

```sql
PRAGMA synchronous = OFF;
```

This reduces synchronisation work.

It can improve performance but weakens protection against certain power-loss or operating-system failure scenarios.

It should not be chosen casually for important data.

## 8.2 NORMAL

```sql
PRAGMA synchronous = NORMAL;
```

This provides a performance/durability trade-off.

The precise durability implications depend on journal mode.

## 8.3 FULL

```sql
PRAGMA synchronous = FULL;
```

This requests stronger synchronisation behaviour.

In WAL mode, FULL includes synchronising the WAL at each transaction commit.

## 8.4 EXTRA

```sql
PRAGMA synchronous = EXTRA;
```

In applicable rollback-journal configurations, EXTRA provides additional directory synchronisation behaviour beyond FULL.

The precise behaviour is journal-mode-dependent.

## 8.5 Comparison

| Setting | General interpretation |
|---|---|
| OFF | Less synchronisation, weaker protection |
| NORMAL | Balanced synchronisation behaviour |
| FULL | Stronger commit durability behaviour |
| EXTRA | Additional protection in applicable rollback-journal situations |

Do not memorise this table as a universal hardware guarantee.

The filesystem, operating system and storage device must honour the relevant operations.

## 8.6 Engineering Decision

For important application data:

- Understand the default configuration.
- Understand the journal mode.
- Understand the durability requirements.
- Test the deployment environment.
- Never trade away durability without an explicit reason.

---

# 9. Backup Engineering — The Most Important Recovery Skill 💾

Let's imagine a user accidentally deletes 5,000 important records.

The database is still structurally healthy.

`integrity_check` returns `ok`.

But the information is gone.

Can SQLite automatically restore it?

No.

This is why backups matter.

A backup is a recoverable copy of data maintained separately from the active database state.

## 9.1 Why Backups Are Necessary

Backups protect against scenarios such as:

- Accidental deletion.
- Application bugs.
- Hardware failure.
- File loss.
- Security incidents.
- Incorrect migrations.
- Unwanted data modifications.

## 9.2 Important Backup Principle

**A backup that has never been restored is an unverified assumption.**

You must test restoration.

A backup file existing on disk does not prove that it is usable.

---

# 10. SQLite Backup Methods 🧰

SQLite provides several useful backup mechanisms.

We will study three:

1. Online Backup API.
2. `VACUUM INTO`.
3. Controlled filesystem-level copies.

## 10.1 Online Backup API

SQLite provides an Online Backup API.

Python's `sqlite3` module exposes it through the connection's `backup()` method.

Example:

```python
import sqlite3


source = sqlite3.connect(
    "college.db"
)

destination = sqlite3.connect(
    "college_backup.db"
)

try:
    source.backup(destination)

finally:
    destination.close()
    source.close()
```

### Why Is This Useful?

It can create a consistent backup while the source database is being used.

It is generally a suitable method for live SQLite database backup workflows.

The API also supports incremental backup operations through its additional parameters.

## 10.2 VACUUM INTO

SQLite also supports:

```sql
VACUUM INTO 'college_backup.db';
```

This creates a new database file containing a rebuilt copy of the database.

It can be useful for creating a compact copy.

Important:

- The destination must not already exist as an ordinary database file.
- The operation can require additional time and temporary storage.
- It should be planned carefully for production workloads.
- The source database must be in an appropriate state for the operation.

## 10.3 Filesystem-Level Copy

Copying the main database file alone is not always safe while the database is active.

Why?

In WAL mode, committed data may still exist in the WAL and may not yet have been checkpointed into the main database file.

A naive copy of only the main database file can therefore miss committed changes.

A safe filesystem-level backup requires an appropriate coordinated snapshot or quiesced database state.

Prefer the Online Backup API for ordinary live backup workflows.

---

# 11. Build a SQLite Backup Utility 🛠️

Create:

`sqlite_backup.py`

```python
import sqlite3
from pathlib import Path


def create_backup(
    source_path,
    destination_path
):
    source = Path(source_path)
    destination = Path(destination_path)

    if not source.exists():
        raise FileNotFoundError(source)

    if destination.exists():
        raise FileExistsError(destination)

    source_connection = sqlite3.connect(
        str(source)
    )

    destination_connection = sqlite3.connect(
        str(destination)
    )

    try:
        source_connection.backup(
            destination_connection
        )

    finally:
        destination_connection.close()
        source_connection.close()

    print("Backup created:", destination)


if __name__ == "__main__":
    create_backup(
        "college.db",
        "college_backup.db"
    )
```

This utility creates a backup using SQLite's Backup API.

A production backup system should additionally implement:

- Backup naming.
- Retention policies.
- Backup metadata.
- Error logging.
- Integrity verification.
- Restore testing.
- Encryption where required.
- Off-device storage.
- Monitoring and alerting.

---

# 12. Restore Engineering — A Backup Is Only Half the Story 🔄

Suppose the original database is damaged.

You have a known-good backup.

How do you restore it?

## 12.1 Basic Restoration

First stop application access to the database.

Then preserve the damaged database for investigation.

Do not overwrite the only copy of the damaged database.

A safe high-level process:

```text
           DATABASE FAILURE
                   |
                   v
           STOP APPLICATION
                   |
                   v
          PRESERVE ORIGINAL FILES
                   |
                   v
           SELECT VERIFIED BACKUP
                   |
                   v
          RESTORE TO NEW LOCATION
                   |
                   v
           RUN INTEGRITY CHECK
                   |
                   v
          VALIDATE BUSINESS DATA
                   |
                   v
            TEST APPLICATION
                   |
                   v
             RESUME SERVICE
```

## 12.2 Example Restore Copy

```python
import sqlite3
from pathlib import Path


backup_path = Path(
    "college_backup.db"
)

restore_path = Path(
    "college_restored.db"
)

if not backup_path.exists():
    raise FileNotFoundError(backup_path)

if restore_path.exists():
    raise FileExistsError(restore_path)

source = sqlite3.connect(
    str(backup_path)
)

destination = sqlite3.connect(
    str(restore_path)
)

try:
    source.backup(destination)

finally:
    destination.close()
    source.close()
```

This uses the Backup API to copy the backup into a new destination database.

## 12.3 Validate the Restored Database

```python
import sqlite3


connection = sqlite3.connect(
    "college_restored.db"
)

try:
    result = connection.execute(
        "PRAGMA integrity_check"
    ).fetchall()

    print(result)

finally:
    connection.close()
```

Then verify application-level requirements.

For example:

```sql
SELECT COUNT(*)
FROM students;
```

```sql
SELECT COUNT(*)
FROM attendance;
```

Compare these values with expected backup metadata or trusted records.

A structural check alone is not enough.

---

# 13. Backup Strategy — Think Like a Production Engineer 🏢

Backups should be planned.

Not performed randomly when someone remembers.

## 13.1 Backup Frequency

Consider:

- How frequently data changes.
- How much data loss is acceptable.
- How quickly the application must recover.
- How expensive backup operations are.
- Storage capacity.
- Regulatory or business requirements.

## 13.2 Backup Retention

Suppose you create backups every day.

Do you need to keep every backup forever?

Usually not.

A retention policy determines how long backups are kept.

Example policy:

```text
Daily backups:    Keep 7 days
Weekly backups:   Keep 4 weeks
Monthly backups:  Keep 12 months
```

This is an illustrative policy, not a universal recommendation.

## 13.3 The 3-2-1 Backup Principle

A common backup strategy is:

- Keep 3 copies of important data.
- Store them on 2 different types of storage.
- Keep 1 copy off-site.

Example:

```text
             ORIGINAL DATABASE
                    |
          +---------+---------+
          |         |         |
          v         v         v
       PRIMARY   LOCAL     OFF-SITE
        COPY     BACKUP     BACKUP
```

This reduces the risk that one incident destroys every copy.

## 13.4 Backup Security

Backups may contain sensitive information.

Protect them using:

- Appropriate file permissions.
- Encryption at rest.
- Secure transfer.
- Access controls.
- Retention policies.
- Secure deletion when retention ends.

Standard SQLite database files are not automatically encrypted by default.

SQLite SEE and SQLCipher are separate encryption solutions, not default built-in database encryption.

---

# 14. RPO and RTO — How Much Loss and Downtime Can You Accept? ⏱️

These two concepts are extremely important in reliability engineering.

## 14.1 RPO — Recovery Point Objective

RPO means the maximum acceptable amount of data loss measured in time.

Example:

Your organisation sets:

```text
RPO = 1 hour
```

This means the recovery strategy should limit data loss to approximately one hour of changes under the defined failure scenario.

It does not mean every backup must necessarily run once per hour.

Other recovery mechanisms may contribute to meeting the objective.

## 14.2 RTO — Recovery Time Objective

RTO means the target maximum time required to restore service after a failure.

Example:

```text
RTO = 30 minutes
```

The recovery process should aim to restore service within that period.

## 14.3 Visualise the Difference

```text
             FAILURE OCCURS
                    |
                    v
         +----------+----------+
         |                     |
         v                     v
        RPO                   RTO
         |                     |
         v                     v
   HOW MUCH DATA          HOW LONG TO
   CAN BE LOST?           RESTORE SERVICE?
```

### Example

Suppose:

- Last verified backup: 10:00 AM.
- Failure: 10:40 AM.
- Recovery completed: 11:05 AM.

Potential recovery characteristics:

- Data-loss window: up to 40 minutes, depending on the backup and any other recovery mechanisms.
- Recovery time: 25 minutes from failure to restored service.

These values are illustrative.

## 14.4 Why Are RPO and RTO Different?

A system can restore very quickly from an old backup but lose a large amount of recent data.

Another system may preserve almost all data but take hours to restore.

These are separate objectives.

---

# 15. Database Growth and Storage Maintenance 📈

Database files can grow over time.

Sometimes the growth is expected.

Sometimes it indicates inefficient storage usage.

## 15.1 Why Does SQLite Database Size Increase?

Possible reasons:

- More records.
- More indexes.
- Larger TEXT or BLOB values.
- Overflow pages.
- Page allocation.
- Schema changes.
- Temporary storage operations.

## 15.2 Inspect Database Size

```python
from pathlib import Path

database_path = Path("college.db")

if database_path.exists():
    print(
        "Database size:",
        database_path.stat().st_size,
        "bytes"
    )
```

For WAL-mode databases, also inspect sidecar files:

```python
for suffix in ["-wal", "-shm", "-journal"]:
    sidecar = Path(
        str(database_path) + suffix
    )

    if sidecar.exists():
        print(
            sidecar.name,
            sidecar.stat().st_size,
            "bytes"
        )
```

Remember that the presence and size of sidecar files depend on database state and journal mode.

## 15.3 Free List

Inspect:

```sql
PRAGMA freelist_count;
```

This reports the number of unused pages currently on the freelist.

Freed pages may be reused by future database operations.

Deleting records does not necessarily shrink the database file.

## 15.4 VACUUM

SQLite supports:

```sql
VACUUM;
```

VACUUM rebuilds the database to reclaim unused space and defragment storage.

It can reduce database-file size.

But it has costs:

- Requires additional time.
- Can require substantial temporary disk space.
- May be blocked by active database operations.
- Can be expensive on large databases.

Do not run it casually during peak application activity.

## 15.5 auto_vacuum

SQLite also supports auto-vacuum modes.

Inspect:

```sql
PRAGMA auto_vacuum;
```

The modes include:

- NONE.
- FULL.
- INCREMENTAL.

The choice affects how freed pages are handled.

Changing auto-vacuum behaviour on an existing database can require additional preparation, including VACUUM in relevant cases.

## 15.6 VACUUM vs Auto-Vacuum

| VACUUM | auto_vacuum |
|---|---|
| Rebuilds the database | Changes how freed pages are managed |
| Can reclaim space in a rebuild | Can reclaim or relocate pages according to mode |
| Explicit operation | Database configuration |
| Can be resource-intensive | Has ongoing operational trade-offs |

---

# 16. Database Migrations and Reliability 🧬

Imagine your application has this schema:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

Later, you want to add:

```text
email
```

You perform a schema migration.

But what happens if the migration fails halfway through?

This is a reliability concern.

## 16.1 Migration Risks

- Application crashes during migration.
- Schema changes partially apply.
- Data transformation fails.
- Old application code expects old schema.
- New application code expects new schema.
- A migration is accidentally executed twice.

## 16.2 Use Versioned Migrations

SQLite provides:

```sql
PRAGMA user_version;
```

This is an application-managed integer field.

You can use it to record a schema version.

Example:

```sql
PRAGMA user_version = 2;
```

A migration framework can compare the current version with the target version.

## 16.3 Example Migration

Suppose version 1 contains:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

Version 2 adds email:

```sql
ALTER TABLE students
ADD COLUMN email TEXT;
```

The application should update the schema version only after the migration succeeds.

A robust migration process should:

1. Check the current schema version.
2. Verify migration prerequisites.
3. Start an appropriate transaction.
4. Apply changes.
5. Validate expected schema state.
6. Update the version.
7. Commit.
8. Record migration metadata.

Not every SQLite DDL operation has identical transactional behaviour across every version and configuration, so test the actual migration path.

---

# 17. Recovery from Accidental Data Deletion 😭

Imagine a developer accidentally executes:

```sql
DELETE FROM students;
```

And then commits.

The database is structurally valid.

But student records are gone.

Can `integrity_check` recover them?

No.

Can WAL automatically undo the committed transaction?

No.

A committed deletion is a valid database change from SQLite's perspective.

## Correct Response

1. Stop unnecessary database writes.
2. Preserve the current database and sidecar files.
3. Identify the last known-good backup.
4. Restore the backup to a separate location.
5. Verify structural integrity.
6. Validate application data.
7. Determine whether newer records must be reconciled.
8. Restore service using a controlled procedure.

## Important Lesson

**Crash recovery protects against interrupted transactions; backups protect against many kinds of historical data loss.**

They solve different problems.

---

# 18. Corruption Investigation — The Emergency Playbook 🧯

Suppose you encounter:

```text
database disk image is malformed
```

Do not immediately attempt random repairs.

Follow a disciplined procedure.

## Stage 1 — Preserve Evidence

- Stop application writes.
- Preserve the database file.
- Preserve WAL and journal files.
- Record file sizes and timestamps.
- Preserve logs.
- Avoid modifying the original evidence.

## Stage 2 — Work on a Copy

Create a working copy through an appropriate safe procedure.

If the database is actively used or has sidecar files, coordinate access and preservation carefully.

Do not make an unsafe main-file-only copy of an active WAL database.

## Stage 3 — Diagnose

On the preserved or working copy, investigate:

```sql
PRAGMA integrity_check;
```

```sql
PRAGMA quick_check;
```

```sql
PRAGMA foreign_key_check;
```

Record the exact output.

## Stage 4 — Restore

If structural corruption is confirmed, restoration from a known-good backup is often safer than attempting to repair the only copy.

SQLite's `.recover` functionality in the SQLite command-line shell may help recover salvageable data in some corruption scenarios.

However:

- Recovered data may be incomplete.
- Relationships may be lost.
- Constraints may not be preserved.
- The recovered database requires careful validation.

Treat recovery output as untrusted until validated.

## Stage 5 — Verify

Verify:

- Structural integrity.
- Row counts.
- Critical business records.
- Foreign-key relationships.
- Application-level invariants.
- Application functionality.

## Stage 6 — Root Cause

Investigate why corruption occurred.

A successful restore without root-cause analysis leaves the original risk unresolved.

---

# 19. Production Reliability Case Study — DHritii Local Database 🤖

Imagine DHritii stores local conversation metadata and pending synchronisation events.

Database:

```text
dhritii_local.db
```

A device experiences an unexpected shutdown.

On restart, the application should:

1. Open the database.
2. Allow SQLite to perform required recovery.
3. Validate database accessibility.
4. Check important application invariants.
5. Load local state.
6. Resume pending synchronisation safely.

## 19.1 Suggested Reliability Architecture

```text
             DHritii APPLICATION
                      |
                      v
              DATABASE MANAGER
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       OPEN DB     BACKUP      HEALTH CHECK
          |           |           |
          +-----------+-----------+
                      |
                      v
                SQLITE ENGINE
                      |
                      v
                LOCAL STORAGE
```

## 19.2 Important Design Requirements

### Local Backup

Create backups through SQLite's Online Backup API or another verified safe mechanism.

### Transaction Safety

Keep local state changes transactional.

### Recovery Validation

Do not rely solely on a successful database connection.

### Synchronisation Safety

Use stable event identifiers and idempotent processing.

### File Security

Restrict access to local database and backup files.

### Storage Monitoring

Monitor file growth and available disk space.

### Recovery Testing

Periodically restore a backup into a separate location and verify it.

---

# 20. Build a Mini Database Recovery Toolkit 🛠️

Let's combine our learning into a practical project.

Suggested project:

`sqlite-recovery-toolkit/`

```text
sqlite-recovery-toolkit/
│
├── main.py
├── health_check.py
├── backup.py
├── restore.py
├── storage_report.py
├── integrity.py
├── migration_check.py
│
├── backups/
│
├── reports/
│
└── tests/
    ├── test_backup.py
    ├── test_restore.py
    └── test_integrity.py
```

## Required Features

### Feature 1 — Health Inspection

Report:

- SQLite version.
- Page count.
- Page size.
- Journal mode.
- Integrity-check result.
- Foreign-key-check result.

### Feature 2 — Backup

Create a verified backup using the Online Backup API.

### Feature 3 — Restore

Restore into a new destination file.

Never silently overwrite the only existing database copy.

### Feature 4 — Storage Report

Report:

- Main database size.
- WAL size.
- SHM size.
- Journal size.
- Free-list pages.

### Feature 5 — Validation

Run:

- Structural integrity checks.
- Foreign-key checks.
- Application-specific validation queries.

### Feature 6 — Recovery Report

Generate a report containing:

- Database identity.
- Backup timestamp.
- SQLite version.
- Validation results.
- Recovery status.
- Warnings.

---

# 21. Industry Engineering Practices 🏢

Professional database reliability work requires more than a backup script.

## 21.1 Define Recovery Objectives

Know your RPO and RTO.

## 21.2 Test Backups

A backup is not verified until restoration has been tested.

## 21.3 Protect Backup Files

Use access controls and encryption where required.

## 21.4 Monitor Storage

Unexpected growth may indicate operational problems.

## 21.5 Monitor Application-Level Correctness

Structural integrity is not enough.

## 21.6 Keep Incident Evidence

Preserve logs, timestamps, database copies and relevant configuration.

## 21.7 Document Recovery Procedures

An incident is a terrible time to invent your recovery strategy.

---

# 22. Common Misconceptions ❌

| Incorrect belief | Correct understanding |
|---|---|
| `integrity_check` proves all data is correct. | It checks database structural consistency, not every business rule. |
| WAL files can be deleted after a crash. | They may contain committed data needed for recovery. |
| A database file copy is always a safe backup. | Live WAL databases require coordinated backup handling. |
| Crash recovery restores accidentally deleted records. | Committed deletion requires a suitable backup or other recovery mechanism. |
| `VACUUM` is harmless at any time. | It can require substantial resources and may be blocked by activity. |
| A backup existing means recovery is guaranteed. | Restoration must be tested. |
| SQLITE_BUSY means database corruption. | It normally indicates a concurrency conflict. |
| A successful restore means the incident is solved. | Root-cause analysis is still required. |
| SQLite encrypts every database by default. | Standard SQLite does not provide default database-file encryption. |
| RPO and RTO mean the same thing. | RPO concerns acceptable data loss; RTO concerns recovery time. |

---

# 23. AKTU Examination Preparation 🎓

## Short Questions

1. Define database integrity.
2. What is database corruption?
3. What is crash recovery?
4. Define rollback journal.
5. What is WAL recovery?
6. Explain `PRAGMA integrity_check`.
7. What is the purpose of `VACUUM`?
8. Define RPO.
9. Define RTO.
10. What is database backup?

## Long Questions

### Q1. Explain SQLite database integrity-checking mechanisms.

Include:

- `integrity_check`.
- `quick_check`.
- `foreign_key_check`.
- Structural versus logical integrity.

### Q2. Explain crash recovery in SQLite.

Include:

- Transaction interruption.
- Rollback journal.
- WAL.
- Hot journal.
- Recovery.
- Checkpointing.

### Q3. Explain backup and restoration mechanisms in SQLite.

Include:

- Online Backup API.
- `VACUUM INTO`.
- Safe filesystem copies.
- Restore verification.
- Retention.

### Q4. Explain RPO and RTO with examples.

Include:

- Recovery point.
- Recovery time.
- Data-loss window.
- Service-restoration target.

---

# 24. GATE-Oriented Concept Checks 🧠

### Question 1

Which SQLite command checks structural consistency?

A. `PRAGMA integrity_check;`  
B. `PRAGMA delete_all;`  
C. `PRAGMA reset_database;`  
D. `PRAGMA remove_pages;`

**Answer:** A.

### Question 2

Which SQLite mechanism can create a consistent backup while the database is in use?

A. Manual copying of only the main database file.  
B. Online Backup API.  
C. Deleting the WAL file.  
D. Renaming the database.

**Answer:** B.

### Question 3

RPO primarily describes:

A. Acceptable recovery time.  
B. Acceptable data-loss window.  
C. Query latency.  
D. Index size.

**Answer:** B.

### Question 4

RTO primarily describes:

A. Target recovery duration.  
B. Number of database pages.  
C. Maximum query size.  
D. Number of indexes.

**Answer:** A.

### Question 5

What is the main purpose of `VACUUM`?

A. Rebuild the database and reclaim unused space.  
B. Delete every database record.  
C. Encrypt database contents.  
D. Create user accounts.

**Answer:** A.

---

# 25. Knowledge Check — Emergency Engineer Edition 🎯

Answer these without reading the explanations.

1. What is database reliability?
2. How is structural integrity different from logical integrity?
3. What does `integrity_check` actually establish?
4. Why is `foreign_key_check` useful?
5. What happens when a crash interrupts a rollback-journal transaction?
6. How does WAL recovery work conceptually?
7. Why can committed data exist in WAL rather than the main database file?
8. What is the purpose of `synchronous`?
9. Why can storage hardware affect durability?
10. Why is copying an active WAL database's main file alone unsafe?
11. What does the Online Backup API provide?
12. What is the purpose of `VACUUM INTO`?
13. Why must backups be tested?
14. Explain RPO and RTO.
15. Why does deleting records not always shrink the database file?
16. What is the purpose of the freelist?
17. When is VACUUM useful?
18. Why are schema migrations reliability-sensitive?
19. How would you respond to a malformed database error?
20. Why should a recovery process preserve the original damaged database?

---

# 26. Module Mastery Checklist 🏆

| Competency | Required evidence |
|---|---|
| Reliability | Explain database reliability dimensions |
| Integrity | Differentiate structural and logical correctness |
| Integrity checks | Run and interpret SQLite integrity commands |
| Crash recovery | Explain rollback-journal and WAL recovery |
| Durability | Explain journal-mode and synchronous trade-offs |
| Backup | Implement Online Backup API |
| Restore | Restore into a separate destination |
| Validation | Validate structural and application-level correctness |
| RPO/RTO | Define and calculate recovery objectives |
| Storage | Investigate page count and freelist |
| Maintenance | Explain VACUUM and auto-vacuum |
| Corruption | Follow a safe investigation procedure |
| Migrations | Design versioned schema changes |
| Reliability toolkit | Build an inspection and backup utility |
| Incident response | Document evidence and recovery steps |

**Completion standard:** You must be able to create a backup, restore it, validate it and explain what happens when SQLite encounters an interrupted transaction. 🛡️

---

# 27. Final Engineering Perspective 🚀

Imagine your database is a digital library.

Transactions protect changes.

Journaling protects against interrupted operations.

Integrity checks investigate structural health.

Backups preserve recoverable copies.

Recovery procedures restore service.

Monitoring helps detect unusual behaviour.

RPO and RTO define how much data loss and downtime the organisation can tolerate.

```text
              DATABASE RELIABILITY
                       |
          +------------+------------+
          |            |            |
          v            v            v
       INTEGRITY     BACKUP       RECOVERY
          |            |            |
          v            v            v
       VALIDATE      PRESERVE     RESTORE
          |            |            |
          +------------+------------+
                       |
                       v
                OPERATIONAL TRUST
```

One important lesson to remember:

**A reliable engineer does not merely hope that a database will never fail; a reliable engineer prepares for failure, preserves evidence and proves that recovery works.** 🧠

## Bridge to Module 05 🔗

We have explored SQLite's internals, query performance, concurrency and recovery engineering. 🚀

The final module of SQLite L3 will bring all these concepts together.

In Module 05, we will investigate:

- Production troubleshooting.
- Incident classification.
- Root-cause analysis.
- Observability.
- Reliability engineering.
- Failure reproduction.
- Performance and storage investigations.
- Engineering documentation.
- Complete SQLite Engineering Reliability Lab.

Our final question will be:

**When an SQLite-backed application fails in production, how do you move from an unexplained symptom to a proven root cause and a verified engineering fix?** 🔬

That's the final step from understanding SQLite to engineering SQLite-powered systems. 😎
