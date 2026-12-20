# 🛡️ Module 20 — PostgreSQL Backup, Restore and Disaster Recovery Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `20-postgresql-backup-restore-and-disaster-recovery-engineering.md`

---

# 🎯 1. Mission Brief — What If Your Database Disappears?

Imagine DHritii University has a PostgreSQL database containing:

- 500,000 student profiles.
- 50,000 course records.
- 2 million examination results.
- 10 million attendance records.
- Payment and registration information.
- Years of academic history.

One morning, something goes terribly wrong. 😭

```text
       DHritii UNIVERSITY
               |
               v
       POSTGRESQL DATABASE
               |
               v
       IMPORTANT DATA
               |
               v
       ⚠️ DISASTER ⚠️
               |
       ┌───────┼────────┐
       |       |        |
       v       v        v
    SERVER   DELETED  CORRUPTED
    FAILURE  RECORDS  STORAGE
       |       |        |
       └───────┼────────┘
               |
               v
        CAN WE RECOVER?
```

Without a proper backup and recovery strategy, years of valuable information could be lost.

**Database backup engineering** is the process of creating, protecting, retaining, validating and restoring recoverable copies of database information.

### 🎮 Our mission

By the end of this module, you should be able to:

1. Understand why databases need backups.
2. Differentiate backup, replication and archiving.
3. Understand logical and physical backups.
4. Use `pg_dump`.
5. Use `pg_dumpall`.
6. Understand PostgreSQL archive formats.
7. Use `pg_restore`.
8. Use `pg_basebackup`.
9. Understand backup consistency.
10. Understand full, incremental and differential backup concepts.
11. Design backup retention policies.
12. Understand restore workflows.
13. Integrate backups with WAL and PITR.
14. Understand RTO and RPO.
15. Protect backups through encryption and access control.
16. Verify backup integrity.
17. Build a practical recovery laboratory.
18. Design a disaster recovery plan for a production database.

---

# 🧠 2. First Understand — What Is a Backup?

Imagine you have written a 100-page project report.

You save one copy on your laptop.

Then you make another copy on an external drive.

You also store a copy somewhere safe.

Why?

Because if your laptop breaks, your work still exists elsewhere.

A database backup follows the same principle.

A backup is a recoverable copy of database information created so that data can be restored after loss, corruption or other failures.

### 📦 Visualisation — Three layers of protection

```text
              ORIGINAL DATABASE
                      |
             ┌────────┼────────┐
             |        |        |
             v        v        v
          PRIMARY   BACKUP   OFF-SITE
          SERVER    STORAGE   STORAGE
             |        |        |
             v        v        v
           ACTIVE   RECOVERY  DISASTER
            DATA     COPY    PROTECTION
```

### Why do we need backups?

| Failure | Example | Recovery requirement |
|---|---|---|
| Accidental deletion | Student records deleted | Restore missing data |
| Human error | Incorrect bulk UPDATE | Recover earlier state |
| Hardware failure | SSD stops working | Restore on another system |
| Storage corruption | Damaged database files | Recover from valid backup |
| Ransomware | Database files encrypted | Restore isolated clean copies |
| Application bug | Incorrect data modifications | Restore or selectively recover |
| Site disaster | Server room unavailable | Recover at another location |

### Important principle

A database is not safe merely because it is running.

A database is safe when you have a tested method of recovering it.

---

# 🧩 3. Backup vs Replication vs WAL Archiving

These three concepts are related, but they solve different problems.

Imagine three protection systems.

```text
BACKUP
  |
  v
RECOVER DATABASE
FROM A SAVED COPY


REPLICATION
  |
  v
MAINTAIN ANOTHER
DATABASE SERVER


WAL ARCHIVING
  |
  v
PRESERVE DATABASE
CHANGE HISTORY
```

Let's compare them.

| Feature | Backup | Replication | WAL archiving |
|---|---|---|---|
| Main purpose | Recovery from saved state | Maintain another database copy | Preserve WAL history |
| Independent recovery point | Yes, if backup is valid | Not necessarily | Requires a suitable base backup |
| Protects from accidental deletion | Yes, if a suitable older backup exists | Usually no, deletion may replicate | Can support PITR before deletion |
| Helps server replacement | Yes | Yes, depending on architecture | Helps restore with a base backup |
| Replaces the other two | No | No | No |

### Important scenario

Suppose someone accidentally deletes 10,000 student records.

The deletion is replicated to the standby server.

```text
PRIMARY DATABASE
      |
      v
DELETE RECORDS
      |
      v
REPLICATION
      |
      v
STANDBY DATABASE
      |
      v
SAME DELETION
```

Your standby may now contain the same unwanted change.

This is why replication is not a substitute for backups.

### Remember

- Backup gives you a recoverable copy.
- Replication gives you another running database copy.
- WAL archiving provides change history that can support recovery.

All three can be part of a reliable architecture. ❤️

---

# 🏗️ 4. Two Major Backup Categories

PostgreSQL backup methods can be divided into two major categories:

1. Logical backup.
2. Physical backup.

Let's understand them with an analogy.

Imagine a university library.

A logical backup is like creating an organised export of the books' information and contents.

A physical backup is like copying the actual library storage structure.

## 4.1 Logical Backup

A logical backup exports database objects and data in a logical representation.

It can include:

- Tables.
- Rows.
- Schemas.
- Sequences.
- Functions.
- Views.
- Constraints.
- Index definitions.
- Other database objects.

Example:

```bash
pg_dump -U postgres -d university_db -f university.sql
```

The output can be a SQL script containing statements to recreate database objects and load their data.

### Visualisation

```text
       SOURCE DATABASE
              |
              v
       LOGICAL EXPORT
              |
       ┌──────┼───────┐
       |      |       |
       v      v       v
    TABLES  SCHEMAS  OBJECTS
       |      |       |
       └──────┼───────┘
              |
              v
          BACKUP FILE
```

### Advantages

- Portable across many environments.
- Can selectively restore objects.
- Useful for migrations.
- Can restore into a different database.
- Does not require copying the entire PostgreSQL data directory.

### Limitations

- Restore can take significant time for large databases.
- It is not a byte-for-byte copy of the database cluster.
- Cluster-wide roles and tablespaces are not included by an ordinary `pg_dump`.
- It does not by itself provide a physical standby or complete PITR chain.

## 4.2 Physical Backup

A physical backup copies PostgreSQL's underlying database files in a consistent recovery-capable form.

It is used for:

- Full cluster recovery.
- Large database systems.
- Physical standby setup.
- Disaster recovery.
- PITR when combined with the required WAL.

A supported PostgreSQL tool is:

```bash
pg_basebackup
```

### Visualisation

```text
       POSTGRESQL CLUSTER
               |
               v
       PHYSICAL BACKUP
               |
       ┌───────┼────────┐
       |       |        |
       v       v        v
     DATA     WAL    CONFIGURATION
     FILES   HISTORY   (AS NEEDED)
       |       |        |
       └───────┼────────┘
               |
               v
       RECOVERY-CAPABLE
          BACKUP SET
```

### Advantages

- Suitable for complete cluster recovery.
- Supports physical replication workflows.
- Efficient for large databases.
- Works naturally with WAL-based recovery.

### Limitations

- Generally tied to compatible PostgreSQL major-version and platform requirements.
- Cannot selectively restore a single table in the same way as a logical dump.
- Requires correct handling of WAL and backup consistency.
- Requires more understanding of PostgreSQL's physical storage architecture.

### Comparison

| Logical backup | Physical backup |
|---|---|
| Exports database objects and data | Copies physical database files |
| Object-level restoration possible | Cluster-level restoration |
| Useful for migrations | Useful for disaster recovery |
| Uses `pg_dump` | Uses `pg_basebackup` or other supported physical backup methods |
| More portable logically | More dependent on physical compatibility |

---

# 🧰 5. Meet the PostgreSQL Backup Toolkit

PostgreSQL provides several utilities.

Let's meet the important ones.

| Tool | Purpose |
|---|---|
| `pg_dump` | Logical backup of one database |
| `pg_dumpall` | Logical dump of an entire cluster |
| `pg_restore` | Restore non-plain-text archive formats |
| `pg_basebackup` | Create a physical base backup |
| `psql` | Execute SQL scripts and connect to databases |
| `pg_verifybackup` | Verify supported physical backup manifests |
| `pg_receivewal` | Receive and archive WAL from a PostgreSQL server |

### Important distinction

Not every tool creates the same type of backup.

For example:

- `pg_dump` creates a logical backup.
- `pg_basebackup` creates a physical backup.
- `pg_restore` restores supported archive formats.
- `psql` executes plain SQL dump files.

### Version compatibility

Always use backup utilities that are compatible with the PostgreSQL server version.

For `pg_dump`, a newer client can generally dump an older server, subject to documented compatibility limitations.

An older `pg_dump` cannot dump a newer major-version server.

Physical backup and restore have stricter version and platform requirements.

---

# 🧠 6. Understanding pg_dump

`pg_dump` is one of the most commonly used PostgreSQL utilities.

It creates a logical backup of a single database.

### Basic syntax

```bash
pg_dump -U username -d database_name -f backup_file.sql
```

Let's decode it.

| Option | Meaning |
|---|---|
| `pg_dump` | Backup utility |
| `-U` | Database username |
| `-d` | Database name |
| `-f` | Output file |

### Example

```bash
pg_dump -U postgres -d university_db -f university_backup.sql
```

This creates a plain SQL backup file.

### What happens internally?

A simplified workflow:

```text
          pg_dump
             |
             v
      CONNECT DATABASE
             |
             v
      READ DATABASE OBJECTS
             |
             v
       EXPORT SCHEMA
             |
             v
        EXPORT DATA
             |
             v
       WRITE BACKUP FILE
```

### Important consistency detail

`pg_dump` takes a consistent snapshot of the database.

The dump does not normally require the database to be shut down.

It can run while other users are accessing the database.

The snapshot provides a consistent logical view of the database during the dump.

### Important limitation

A single `pg_dump` backs up one database.

It does not include cluster-wide roles and tablespaces by default.

---

# 📦 7. pg_dump Output Formats

PostgreSQL supports several logical dump formats.

The major formats are:

1. Plain.
2. Custom.
3. Directory.
4. Tar.

Let's explore them.

## 7.1 Plain SQL Format

Example:

```bash
pg_dump -U postgres -d university_db \
    -F p \
    -f university_backup.sql
```

The `-F p` option selects plain format.

The resulting file contains SQL statements.

### Restore

Create the target database:

```bash
createdb -U postgres university_restore
```

Execute the SQL:

```bash
psql -U postgres \
    -d university_restore \
    -f university_backup.sql
```

### When is it useful?

- Human-readable logical exports.
- Simple migrations.
- SQL inspection.
- Restoring through `psql`.

### Limitation

Plain SQL dumps do not support the full selective and parallel restoration workflow offered by custom and directory archives.

## 7.2 Custom Format

Example:

```bash
pg_dump -U postgres \
    -d university_db \
    -F c \
    -f university_backup.dump
```

Custom format is PostgreSQL's flexible archive format.

### Advantages

- Selective restoration.
- Restoration ordering control.
- Compression support.
- Parallel restore support through `pg_restore`.

### Restore

```bash
createdb -U postgres university_restore
```

Then:

```bash
pg_restore -U postgres \
    -d university_restore \
    university_backup.dump
```

### Inspect contents

```bash
pg_restore -l university_backup.dump
```

This lists the archive's table of contents.

## 7.3 Directory Format

Example:

```bash
pg_dump -U postgres \
    -d university_db \
    -F d \
    -f university_backup_dir
```

Directory format creates a directory containing multiple archive files and metadata.

### Important advantage

Directory format supports parallel dump and restore.

Example:

```bash
pg_dump -U postgres \
    -d university_db \
    -F d \
    -j 4 \
    -f university_backup_dir
```

Here, four worker jobs are requested.

Parallel dump is supported with directory format.

## 7.4 Tar Format

Example:

```bash
pg_dump -U postgres \
    -d university_db \
    -F t \
    -f university_backup.tar
```

Tar format stores the archive in a tar-based structure.

It can be restored with `pg_restore`.

### Comparison

| Format | Output | Parallel dump | Parallel restore |
|---|---|---|---|
| Plain | SQL file | No | No |
| Custom | Single archive | No | Yes |
| Directory | Directory | Yes | Yes |
| Tar | Tar archive | No | No |

### Important lesson

Choose a format based on your recovery requirements, not merely file extension preferences.

---

# 🧩 8. pg_dump — Practical Backup Commands

Let's build a small command collection.

### Backup a database

```bash
pg_dump -U postgres -d university_db -f university.sql
```

### Custom archive

```bash
pg_dump -U postgres -d university_db -F c -f university.dump
```

### Directory archive

```bash
pg_dump -U postgres -d university_db -F d -f university_backup_dir
```

### Compressed plain SQL output

```bash
pg_dump -U postgres -d university_db | gzip > university.sql.gz
```

This uses an operating-system compression utility.

### Backup a specific schema

```bash
pg_dump -U postgres \
    -d university_db \
    -n public \
    -f public_schema.sql
```

### Backup selected tables

```bash
pg_dump -U postgres \
    -d university_db \
    -t students \
    -t courses \
    -f selected_tables.sql
```

### Backup schema only

```bash
pg_dump -U postgres \
    -d university_db \
    --schema-only \
    -f schema_backup.sql
```

### Backup data only

```bash
pg_dump -U postgres \
    -d university_db \
    --data-only \
    -f data_backup.sql
```

### Important warning

A selective table backup may omit dependencies required for independent restoration.

For example, a table can depend on:

- Types.
- Sequences.
- Functions.
- Schemas.
- Referenced tables.
- Extensions.

Always inspect the dump and test its restore.

---

# 🌍 9. What Is pg_dumpall?

`pg_dumpall` creates a logical dump of an entire PostgreSQL cluster.

Remember:

A PostgreSQL cluster contains multiple databases and cluster-wide objects.

```text
POSTGRESQL CLUSTER
       |
       ├── university_db
       |
       ├── learning_db
       |
       ├── analytics_db
       |
       └── SHARED ROLES
```

An ordinary `pg_dump` backs up one database.

`pg_dumpall` can dump all databases and cluster-wide objects such as roles and tablespaces.

### Basic command

```bash
pg_dumpall -U postgres -f full_cluster_backup.sql
```

### What can it include?

- Database definitions.
- Database contents.
- Roles.
- Role memberships.
- Tablespaces.
- Other cluster-wide logical information.

### Important limitation

`pg_dumpall` produces a plain SQL script.

It is not a physical backup.

It does not provide the custom archive and parallel restoration workflow of `pg_dump` custom or directory archives.

### Restore

A cluster-wide dump is generally restored through `psql` against an appropriate target cluster.

Example:

```bash
psql -U postgres -d postgres -f full_cluster_backup.sql
```

The restore target must be prepared appropriately, and permissions and ownership must be considered.

### When is pg_dumpall useful?

- Small and medium cluster migrations.
- Cluster-wide logical exports.
- Saving roles and tablespaces alongside database contents.
- Reconstructing a logical cluster.

---

# 🔄 10. Understanding pg_restore

Now imagine you created:

```text
university_backup.dump
```

using custom format.

Can you restore it using `psql`?

Not as an ordinary SQL script.

You need:

`pg_restore`

### Basic syntax

```bash
pg_restore -U postgres \
    -d university_restore \
    university_backup.dump
```

### What does pg_restore do?

It reads the archive's metadata and selected database objects, then restores them in an appropriate order.

### Visualisation

```text
       CUSTOM BACKUP
              |
              v
          PG_RESTORE
              |
       ┌──────┼───────┐
       |      |       |
       v      v       v
     SCHEMA  DATA   OBJECTS
       |      |       |
       └──────┼───────┘
              |
              v
        TARGET DATABASE
```

### Useful options

**List archive contents:**

```bash
pg_restore -l university_backup.dump
```

**Restore without ownership commands:**

```bash
pg_restore --no-owner \
    -U postgres \
    -d university_restore \
    university_backup.dump
```

**Restore without privilege commands:**

```bash
pg_restore --no-acl \
    -U postgres \
    -d university_restore \
    university_backup.dump
```

**Clean existing objects before restoration:**

```bash
pg_restore --clean \
    -U postgres \
    -d university_restore \
    university_backup.dump
```

**Parallel restore:**

```bash
pg_restore -j 4 \
    -U postgres \
    -d university_restore \
    university_backup.dump
```

### Important warning

`--clean` can drop existing objects before recreating them.

Do not use it against a valuable target database without understanding the consequences.

### Plain SQL vs archive restoration

| Backup type | Restore utility |
|---|---|
| Plain SQL | `psql` |
| Custom | `pg_restore` |
| Directory | `pg_restore` |
| Tar | `pg_restore` |

---

# 🏗️ 11. What Is a Physical Base Backup?

Logical backup is useful, but imagine the database contains 2 TB of information.

Exporting every table logically may take considerable time.

For complete cluster recovery, physical backups are often more suitable.

PostgreSQL provides:

`pg_basebackup`

It creates a physical base backup of a running PostgreSQL cluster.

### Basic command

```bash
pg_basebackup \
    -h localhost \
    -p 5432 \
    -U replication_user \
    -D /backup/postgres/base \
    -Fp \
    -Xs \
    -P
```

Let's understand the options.

| Option | Meaning |
|---|---|
| `-h` | Server hostname |
| `-p` | Server port |
| `-U` | Database role |
| `-D` | Backup destination |
| `-F p` | Plain physical backup format |
| `-X s` | Include required WAL using streaming mode |
| `-P` | Show progress |

### Important requirements

The backup role needs appropriate replication permissions.

The server must permit the required replication connection.

The backup destination must be suitable and sufficiently large.

### Visualisation

```text
         RUNNING POSTGRESQL
                 |
                 v
          PG_BASEBACKUP
                 |
          ┌──────┴──────┐
          |             |
          v             v
      DATA FILES    REQUIRED WAL
          |             |
          └──────┬──────┘
                 |
                 v
         PHYSICAL BACKUP
```

### Important detail

`pg_basebackup` is a physical backup mechanism.

It does not work like `pg_dump`.

It copies the physical database cluster in a backup-consistent form.

---

# 🔐 12. Prepare a Replication Role for pg_basebackup

In a test environment, create a dedicated role.

```sql
CREATE ROLE backup_user
WITH LOGIN REPLICATION PASSWORD 'Use-A-Strong-Test-Password';
```

The password above is an illustrative placeholder, not a production credential.

### Verify the role

```sql
SELECT
    rolname,
    rolreplication,
    rolcanlogin
FROM pg_roles
WHERE rolname = 'backup_user';
```

### Authentication configuration

The server's `pg_hba.conf` must permit the replication connection using an appropriate authentication method.

Example concept:

```conf
host replication backup_user 127.0.0.1/32 scram-sha-256
```

Reload configuration after making an appropriate change.

### Important security principles

- Use a dedicated backup role.
- Avoid superuser privileges where unnecessary.
- Use SCRAM authentication.
- Restrict allowed client addresses.
- Protect credentials.
- Use encrypted transport where appropriate.
- Protect backup files and directories.

### Credential handling

Avoid placing production passwords directly in shell command history.

Use a properly protected `.pgpass` file or an approved credential-management mechanism.

On Windows, use the appropriate PostgreSQL password-file configuration and file permissions.

---

# 🧠 13. Backup Consistency — Why Can We Back Up a Running Database?

Imagine a database is being updated while a backup is being created.

```text
BACKUP PROCESS              APPLICATION
      |                          |
      v                          v
 START BACKUP                  UPDATE A
      |                          |
      v                          v
 READ TABLE A                  UPDATE B
      |                          |
      v                          v
 READ TABLE B                  INSERT C
```

Could the backup contain an inconsistent mixture of states?

PostgreSQL backup mechanisms are designed to provide a consistent recoverable backup when used correctly.

### Logical backup consistency

`pg_dump` uses a consistent snapshot for the logical dump.

It does not normally require stopping the database.

### Physical backup consistency

`pg_basebackup` coordinates the physical backup with PostgreSQL's backup and WAL mechanisms.

The resulting backup is recoverable using the required WAL information.

### Important principle

Copying the live PostgreSQL data directory with an ordinary file-copy command is not automatically a valid backup.

Why?

Because:

- Files may change while copying.
- Different pages may be captured at different times.
- WAL consistency may not be preserved.
- The copied files may not form a recoverable database state.

Use a supported backup method or a properly coordinated filesystem snapshot procedure.

---

# 🧱 14. Full, Incremental and Differential Backups

Let's understand three backup strategies.

## 14.1 Full Backup

A full backup captures the complete required backup scope.

Example:

```text
SUNDAY
  |
  v
FULL BACKUP
  |
  v
COMPLETE BACKUP SET
```

Advantages:

- Straightforward recovery starting point.
- Easier to understand.
- Less dependency on earlier incremental backup sets.

Disadvantages:

- Can consume substantial storage.
- Can take significant time.
- Repeated full backups can create unnecessary data transfer.

## 14.2 Incremental Backup

An incremental backup captures changes since a previous relevant backup.

Conceptually:

```text
SUNDAY → FULL
MONDAY → CHANGES SINCE SUNDAY
TUESDAY → CHANGES SINCE MONDAY
WEDNESDAY → CHANGES SINCE TUESDAY
```

Restoring may require the full backup and a sequence of incremental backups.

## 14.3 Differential Backup

A differential backup captures changes since the last full backup.

```text
SUNDAY → FULL
MONDAY → CHANGES SINCE SUNDAY
TUESDAY → CHANGES SINCE SUNDAY
WEDNESDAY → CHANGES SINCE SUNDAY
```

It generally grows over time until the next full backup.

### Comparison

| Feature | Full | Incremental | Differential |
|---|---|---|---|
| Captures | Complete backup scope | Changes since previous backup | Changes since last full backup |
| Storage | Higher | Usually lower | Grows between full backups |
| Restore complexity | Lower | Higher | Moderate |
| Recovery dependencies | Full backup | Full plus required incrementals | Full plus latest differential |

### Important PostgreSQL distinction

Traditional `pg_dump` is a logical dump tool, not a native incremental physical backup system.

Modern PostgreSQL releases also provide incremental physical backup capabilities through supported `pg_basebackup` workflows, with associated backup-manifest and WAL requirements.

However, an incremental backup is not automatically equivalent to the generic backup strategy used by every other database system.

Understand the exact PostgreSQL version and recovery requirements.

---

# 🧩 15. PostgreSQL Incremental Physical Backups

Modern PostgreSQL supports incremental physical backups using `pg_basebackup` functionality.

The exact options and workflow depend on PostgreSQL version.

The process uses backup manifests and WAL-based information to identify changed blocks relative to a previous backup.

### Conceptual workflow

```text
             FULL BACKUP
                  |
                  v
          BACKUP MANIFEST
                  |
                  v
           DATABASE CHANGES
                  |
                  v
        INCREMENTAL BACKUP
                  |
                  v
        INCREMENTAL MANIFEST
```

A simplified command pattern on supported versions is:

```bash
pg_basebackup \
    -D /backup/incremental \
    -i /backup/full/backup_manifest \
    -X stream \
    -F plain
```

This is an illustrative pattern.

Use the exact options supported by your installed PostgreSQL version and follow its documented restore procedure.

### Important considerations

- The previous backup manifest is required.
- Required WAL must be available.
- The backup chain must be preserved.
- Backup verification matters.
- Restore preparation may require `pg_combinebackup` for combining incremental backup sets into a usable full backup representation.

### pg_combinebackup

PostgreSQL provides:

```bash
pg_combinebackup
```

It combines compatible incremental backup sets into a full backup representation.

### Important warning

Do not experiment with incremental backup chains using your only backup copy.

First practise the complete backup and restore workflow in a disposable environment.

---

# 🧠 16. Backup Verification — Is Your Backup Actually Usable?

Imagine you created a 100 GB backup.

The command completed successfully.

Can you confidently say that the backup is usable?

Not yet.

A successful backup command does not prove that restoration will succeed.

### Backup verification has multiple layers

```text
       BACKUP CREATED
              |
              v
       FILE EXISTS?
              |
              v
       FILE SIZE VALID?
              |
              v
       FORMAT VALID?
              |
              v
       RESTORE TEST?
              |
              v
       DATA VALIDATION?
              |
              v
       RECOVERY VERIFIED
```

### Logical archive inspection

For custom and directory archives:

```bash
pg_restore -l university_backup.dump
```

This verifies that the archive can be read sufficiently to list its contents.

It does not prove a complete restore will succeed.

### Physical backup verification

PostgreSQL provides:

```bash
pg_verifybackup
```

Example:

```bash
pg_verifybackup /backup/postgres/base
```

This checks a supported physical backup using its backup manifest and associated verification information.

### Important limitation

Manifest verification does not replace an actual restore test.

A backup may pass file verification but still encounter problems during recovery due to missing WAL, configuration problems, incompatible software or external dependencies.

### Professional rule

**The strongest practical backup verification is a successful restore into a separate test environment followed by data validation.**

---

# 🔐 17. Backup Security — Your Backup Contains Valuable Data

A backup may contain more sensitive information than the live database.

Why?

Because it may contain:

- Student personal information.
- Financial records.
- Password hashes.
- Authentication tokens.
- Business secrets.
- Application configuration.
- Historical records.

If an attacker steals the backup, the damage can be serious.

### Security requirements

1. Encrypt backup files.
2. Restrict backup access.
3. Protect backup credentials.
4. Separate backup administration from application administration.
5. Store copies outside the production environment.
6. Monitor backup access.
7. Apply retention policies.
8. Test recovery from encrypted backups.

### Example: Encrypt a backup using GPG

Create a custom archive:

```bash
pg_dump -U postgres -d university_db -F c -f university.dump
```

Encrypt:

```bash
gpg --symmetric --cipher-algo AES256 university.dump
```

This produces an encrypted output file.

Decrypt when needed:

```bash
gpg --output university_restored.dump \
    --decrypt university.dump.gpg
```

Then restore using:

```bash
pg_restore -U postgres \
    -d university_restore \
    university_restored.dump
```

### Important warning

Protect the encryption key separately from the backup.

If you lose the key, the backup may become unrecoverable.

If you store the key beside the encrypted backup with unrestricted access, encryption provides much less protection.

---

# 📆 18. Backup Retention — How Long Should Backups Be Kept?

Imagine DHritii creates a backup every day.

After one year, there may be hundreds of backup files.

Should every backup be kept forever?

Usually not.

Storage costs money, and retention must be designed according to business and compliance requirements.

### Example retention policy

```text
DAILY BACKUPS
   |
   v
KEEP 14 DAYS

WEEKLY BACKUPS
   |
   v
KEEP 8 WEEKS

MONTHLY BACKUPS
   |
   v
KEEP 12 MONTHS
```

This is only an example, not a universal retention policy.

### Consider

- Recovery requirements.
- Storage capacity.
- Legal obligations.
- Regulatory requirements.
- Backup size.
- WAL retention.
- Data sensitivity.
- Geographic separation.
- Recovery testing frequency.

### Important principle

A retention policy must preserve all backup dependencies needed for the intended recovery window.

For PITR, keeping a base backup without the required WAL history may make the desired recovery point impossible.

---

# 🧠 19. RPO and RTO — Two Extremely Important Disaster Recovery Metrics

These are industry-standard concepts.

## 19.1 RPO — Recovery Point Objective

RPO answers:

**How much data loss can the organisation tolerate, measured in time?**

Example:

A university has an RPO of 15 minutes.

That means the recovery strategy should aim to limit data loss to no more than approximately 15 minutes of changes under the defined failure scenario.

### Visualisation

```text
LAST RECOVERABLE POINT
          |
          v
      10:00 AM
          |
          | 15 MINUTES
          |
          v
       FAILURE
       10:15 AM
```

## 19.2 RTO — Recovery Time Objective

RTO answers:

**How long can the organisation tolerate the service being unavailable?**

Example:

A university has an RTO of 2 hours.

The recovery process should aim to restore the service within that period.

### Visualisation

```text
DATABASE FAILURE
       |
       v
  10:15 AM
       |
       | 2 HOURS
       |
       v
TARGET RESTORATION
  12:15 PM
```

### Comparison

| Metric | Question |
|---|---|
| RPO | How much recent data can we afford to lose? |
| RTO | How long can the service remain unavailable? |

### Important lesson

A backup strategy must be designed around business recovery objectives.

A backup that takes 24 hours to restore is not sufficient for a service with a 30-minute RTO.

---

# 🏗️ 20. Design a Backup Architecture for DHritii

Let's design a practical architecture.

Assume:

- PostgreSQL primary database.
- Daily logical backups for selected databases.
- Periodic physical base backups.
- Continuous WAL archiving.
- Separate backup storage.
- Recovery testing.

### Architecture

```text
                 APPLICATION
                      |
                      v
              POSTGRESQL PRIMARY
                      |
          ┌───────────┼───────────┐
          |           |           |
          v           v           v
      LOGICAL     PHYSICAL      WAL
      BACKUP       BACKUP     ARCHIVING
          |           |           |
          v           v           v
      ARCHIVE      BASE BACKUP  WAL STORE
          |           |           |
          └───────────┼───────────┘
                      |
                      v
             PROTECTED BACKUP
                 STORAGE
                      |
                      v
              RECOVERY SERVER
                      |
                      v
              VALIDATED DATABASE
```

### Why separate backup storage?

If the primary server fails completely, backups stored only on that server may also disappear.

Use a separate storage system or location with appropriate protection.

### A stronger design

- Primary server in one environment.
- Backup storage in another failure domain.
- Encrypted backup objects.
- Restricted write and delete permissions.
- Immutable or retention-locked backup copies where appropriate.
- Periodic recovery exercises.
- Monitoring and alerting.

### Important principle

A backup that an attacker can delete using the same compromised credentials as the primary database is not sufficiently isolated.

---

# 🧪 21. Practical Laboratory — Logical Backup and Restore

We will use a disposable development database.

Never practise destructive restoration against your only copy of valuable data.

## Step 1 — Create a database

```sql
CREATE DATABASE backup_lab;
```

Connect:

```bash
psql -U postgres -d backup_lab
```

## Step 2 — Create a table

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    marks NUMERIC(5,2) NOT NULL
        CHECK (marks BETWEEN 0 AND 100)
);
```

## Step 3 — Insert sample data

```sql
INSERT INTO students (
    student_name,
    email,
    marks
)
VALUES
    ('Aman', 'aman@example.com', 92),
    ('Riya', 'riya@example.com', 88),
    ('Rahul', 'rahul@example.com', 79);
```

Verify:

```sql
SELECT *
FROM students;
```

## Step 4 — Create a plain backup

From the operating-system terminal:

```bash
pg_dump -U postgres \
    -d backup_lab \
    -F p \
    -f backup_lab.sql
```

## Step 5 — Create a custom backup

```bash
pg_dump -U postgres \
    -d backup_lab \
    -F c \
    -f backup_lab.dump
```

## Step 6 — Inspect the custom archive

```bash
pg_restore -l backup_lab.dump
```

## Step 7 — Create a restore database

```bash
createdb -U postgres backup_lab_restore
```

## Step 8 — Restore the plain backup

Use a separate target database:

```bash
createdb -U postgres backup_lab_plain_restore
```

Restore:

```bash
psql -U postgres \
    -d backup_lab_plain_restore \
    -f backup_lab.sql
```

## Step 9 — Restore the custom archive

```bash
pg_restore -U postgres \
    -d backup_lab_restore \
    backup_lab.dump
```

## Step 10 — Verify restored data

```sql
SELECT COUNT(*)
FROM students;
```

Check:

```sql
SELECT *
FROM students
ORDER BY student_id;
```

Compare the restored results with the original database.

### Required evidence

- Original database row count.
- Backup file size.
- Archive listing.
- Restore command output.
- Restored row count.
- Data comparison.

---

# 🧪 22. Practical Laboratory — Physical Backup with pg_basebackup

This laboratory requires a properly configured PostgreSQL test server.

### Step 1 — Check replication configuration

```sql
SHOW wal_level;
SHOW max_wal_senders;
SHOW max_replication_slots;
```

### Step 2 — Create a backup role

```sql
CREATE ROLE backup_user
WITH LOGIN REPLICATION PASSWORD 'Replace-With-Strong-Test-Password';
```

### Step 3 — Configure pg_hba.conf

Add a suitable replication authentication rule for your test environment.

Example:

```conf
host replication backup_user 127.0.0.1/32 scram-sha-256
```

Reload PostgreSQL configuration.

### Step 4 — Create a backup directory

On Linux:

```bash
mkdir -p /backup/postgres/base
```

Ensure the directory has appropriate permissions.

### Step 5 — Execute the physical backup

```bash
pg_basebackup \
    -h localhost \
    -p 5432 \
    -U backup_user \
    -D /backup/postgres/base \
    -F p \
    -X stream \
    -P
```

### Step 6 — Verify the backup

```bash
pg_verifybackup /backup/postgres/base
```

### Step 7 — Inspect the backup

Review the generated backup files and manifest.

Do not modify the backup contents manually.

### Important note

On Windows, use a suitable backup directory and PowerShell paths.

The replication role, authentication configuration and backup permissions must still be correct.

---

# ⏪ 23. Practical Laboratory — Restore a Physical Backup

This is a controlled recovery exercise.

Use a separate disposable PostgreSQL instance.

Do not overwrite your active production data directory.

### Step 1 — Stop the test PostgreSQL instance

Use the appropriate service manager.

### Step 2 — Prepare an empty recovery data directory

The destination must be appropriate for PostgreSQL restoration.

Do not copy a backup over an existing active data directory.

### Step 3 — Restore or place the physical backup

Use the validated backup contents and appropriate file permissions.

### Step 4 — Configure recovery

If restoring for PITR, configure the appropriate recovery parameters and WAL retrieval process.

### Step 5 — Start the recovery instance

PostgreSQL performs the required recovery.

### Step 6 — Validate

Check:

```sql
SELECT current_database();
```

Check important tables and row counts.

### Step 7 — Document the result

Record:

- Backup used.
- PostgreSQL version.
- Recovery configuration.
- WAL availability.
- Startup result.
- Recovery duration.
- Data validation.

### Important warning

A physical restore is not just copying a directory and starting PostgreSQL.

The backup must be consistent, compatible, correctly configured and supplied with the required WAL.

---

# ⏪ 24. Practical Laboratory — Point-in-Time Recovery Planning

Let's combine Module 19 and Module 20.

Scenario:

- A base backup exists from midnight.
- WAL archiving has been running continuously.
- Someone deletes examination results at 11:20 AM.
- The problem is discovered at 11:30 AM.
- The desired recovery point is 11:19 AM.

### Recovery architecture

```text
00:00
  |
  v
BASE BACKUP
  |
  v
WAL ARCHIVING
  |
  v
10:00
  |
  v
11:19
  |
  v
11:20 → ACCIDENTAL DELETE
  |
  v
11:30 → PROBLEM DISCOVERED
```

### Required components

1. Valid base backup.
2. Required archived WAL.
3. Recovery server.
4. Correct WAL retrieval configuration.
5. Recovery target.
6. Validation process.

### Example recovery configuration

```conf
restore_command = 'cp /archive/%f %p'
recovery_target_time = '2026-12-20 11:19:00+05:30'
recovery_target_action = 'promote'
```

This is an illustrative Linux-style archive retrieval command.

On Windows, use the appropriate command and path syntax.

### Important detail

The recovery process requires the complete WAL history needed to reach the requested target.

A missing required WAL segment can prevent recovery to that point.

### After recovery

Validate:

- Examination records.
- Student registration counts.
- Payment records.
- Referential integrity.
- Application functionality.

Do not immediately redirect production traffic to a recovered database before validation and cutover planning.

---

# ⚠️ 25. Common Backup Mistakes

| Mistake | Why it is dangerous | Better practice |
|---|---|---|
| Never testing restoration | Backup may be unusable | Run restore drills |
| Storing backups on the same disk | Disk failure can destroy both | Use separate storage |
| No WAL archive monitoring | PITR chain may be incomplete | Monitor archive status |
| Confusing replication with backup | Accidental deletion can replicate | Maintain independent backups |
| Using an incompatible restore tool | Restore can fail | Verify versions |
| Exposing backup files | Sensitive data can leak | Encrypt and restrict access |
| Deleting old backups carelessly | Recovery chain may break | Use dependency-aware retention |
| Running backups without monitoring | Failures may go unnoticed | Alert on backup status |
| No recovery documentation | Incident response becomes chaotic | Maintain runbooks |
| Assuming file existence proves validity | Backup may be incomplete or corrupt | Verify and restore-test |

---

# 🧯 26. Troubleshooting Laboratory

## Problem A — pg_dump authentication fails

Investigate:

- Username.
- Password.
- Host.
- Port.
- Database name.
- `pg_hba.conf`.
- Authentication method.

Test connection:

```bash
psql -U postgres -d university_db -h localhost
```

## Problem B — pg_restore reports missing objects

Possible reasons:

- Required schema not restored.
- Dependencies omitted from a selective dump.
- Incorrect restore order.
- Extension unavailable.
- Insufficient privileges.

Inspect archive:

```bash
pg_restore -l university_backup.dump
```

## Problem C — pg_basebackup fails

Investigate:

- Replication role permissions.
- `pg_hba.conf`.
- `wal_level`.
- Available WAL senders.
- Backup destination permissions.
- Network connectivity.
- Server logs.

## Problem D — Backup storage is full

Investigate:

- Backup retention.
- WAL archive size.
- Old backup copies.
- Duplicate backups.
- Failed cleanup jobs.
- Replication slot retention.

Never delete WAL files manually as a disk-space shortcut.

## Problem E — Physical backup fails verification

Investigate:

- Incomplete backup.
- Missing files.
- Manifest mismatch.
- File corruption.
- Backup-copy process errors.
- Incorrect backup handling.

Repeat the backup using a supported procedure if necessary.

## Problem F — Restore succeeds but the application fails

Investigate:

- Roles and permissions.
- Missing extensions.
- Application connection configuration.
- Database-specific settings.
- External dependencies.
- Schema and migration compatibility.
- Data consistency.

A database restore is not automatically a complete application recovery.

---

# 🏭 27. Industry Case Study — DHritii Disaster Recovery Design

Let's design a practical recovery policy for a learning platform.

### Business requirements

Assume:

- RPO: 15 minutes.
- RTO: 2 hours.
- Database size: 500 GB.
- High availability required.
- Daily growth: 5 GB.

These are hypothetical engineering requirements.

### Proposed architecture

```text
                 APPLICATION
                      |
                      v
               POSTGRESQL PRIMARY
                      |
          ┌───────────┼────────────┐
          |           |            |
          v           v            v
      PHYSICAL     WAL ARCHIVE   LOGICAL
       BACKUP       STREAM       EXPORT
          |           |            |
          v           v            v
       BACKUP       OBJECT       SELECTIVE
       STORAGE      STORAGE      RECOVERY
          |           |            |
          └───────────┼────────────┘
                      |
                      v
               RECOVERY REGION
                      |
                      v
              VALIDATED DATABASE
```

### Backup schedule example

| Operation | Example frequency |
|---|---|
| Physical base backup | Daily |
| WAL archiving | Continuous |
| Logical export of selected databases | Daily |
| Restore verification | Weekly |
| Full disaster recovery exercise | Monthly |
| Retention review | Monthly |

This schedule is illustrative.

The actual schedule must be validated against the RPO, RTO, backup size, write rate and infrastructure.

### Recovery procedure

1. Detect failure.
2. Declare recovery incident.
3. Identify the latest valid recovery point.
4. Provision recovery infrastructure.
5. Restore the physical base backup.
6. Retrieve required WAL.
7. Recover to the intended point.
8. Validate database integrity and business records.
9. Validate application connectivity.
10. Approve service restoration.
11. Redirect application traffic.
12. Monitor post-recovery operation.

### Engineering lesson

Disaster recovery is an operational process, not just a SQL command.

---

# 📊 28. Backup Monitoring and Reporting

A production backup system should report its health.

Useful monitoring information includes:

- Last successful backup.
- Backup duration.
- Backup size.
- Backup verification result.
- WAL archive success.
- WAL archive failure count.
- Backup storage capacity.
- Retention status.
- Last successful restore test.
- Estimated recovery time.

### Inspect archive statistics

```sql
SELECT
    archived_count,
    failed_count,
    last_archived_wal,
    last_archived_time,
    last_failed_wal,
    last_failed_time
FROM pg_stat_archiver;
```

### Monitor replication slots

```sql
SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn
FROM pg_replication_slots;
```

### Example backup report

| Metric | Status |
|---|---|
| Last physical backup | Successful |
| Last logical backup | Successful |
| WAL archiving | Healthy |
| Backup verification | Passed |
| Last restore test | Passed |
| Storage capacity | Healthy |
| RPO target | Within target |
| RTO test | Within target |

### Important principle

A backup monitoring dashboard should report recovery capability, not merely backup file creation.

---

# 📝 29. AKTU Examination Preparation

## Important theory questions

### Q1. Define database backup.

A database backup is a recoverable copy of database information created to restore the database after data loss or failure.

### Q2. Differentiate logical and physical backups.

Logical backups export database objects and data in logical form, while physical backups copy the underlying database files in a recoverable form.

### Q3. What is pg_dump?

`pg_dump` is a PostgreSQL utility used to create a logical backup of a single database.

### Q4. What is pg_dumpall?

`pg_dumpall` creates a logical dump of all databases and cluster-wide objects in a PostgreSQL cluster.

### Q5. What is pg_restore?

`pg_restore` restores PostgreSQL custom, directory and tar archive formats.

### Q6. What is pg_basebackup?

`pg_basebackup` creates a physical base backup of a running PostgreSQL cluster.

### Q7. What is backup verification?

Backup verification checks whether a backup is readable, structurally valid and suitable for restoration.

### Q8. Define RPO.

Recovery Point Objective is the maximum tolerable amount of data loss, expressed as a time interval.

### Q9. Define RTO.

Recovery Time Objective is the target time within which a system should be restored after a failure.

### Q10. What is Point-in-Time Recovery?

PITR restores a database to a selected point in time using a suitable base backup and the required WAL history.

---

# 🧠 30. GATE-Style Conceptual Questions

**Q1.** Which PostgreSQL utility creates a logical backup of one database?

**Answer:** `pg_dump`.

**Q2.** Which utility creates a logical dump of an entire cluster?

**Answer:** `pg_dumpall`.

**Q3.** Which utility restores a custom-format archive?

**Answer:** `pg_restore`.

**Q4.** Which utility creates a physical base backup?

**Answer:** `pg_basebackup`.

**Q5.** Can an ordinary `pg_dump` create a complete physical cluster backup?

**Answer:** No.

**Q6.** What is the difference between RPO and RTO?

**Answer:** RPO measures tolerable data loss; RTO measures tolerable service recovery time.

**Q7.** Does replication replace backups?

**Answer:** No.

**Q8.** What is required for PITR?

**Answer:** A suitable base backup and all required WAL history.

**Q9.** Can a logical backup be restored selectively?

**Answer:** Yes, using suitable archive formats and restore options.

**Q10.** Does a successful backup command guarantee successful recovery?

**Answer:** No.

---

# 🧠 31. Knowledge Check

Try these without looking at the answers. 😈

### Question 1

Which tool creates a logical backup of a single PostgreSQL database?

A. pg_restore  
B. pg_dump  
C. pg_basebackup  
D. pg_ctl

### Question 2

Which tool restores custom-format archives?

A. psql  
B. pg_dumpall  
C. pg_restore  
D. initdb

### Question 3

Which backup format supports parallel dump and parallel restore?

A. Plain  
B. Directory  
C. Tar  
D. Plain SQL

### Question 4

Which utility creates a physical base backup?

A. pg_basebackup  
B. pg_dump  
C. pg_restore  
D. createdb

### Question 5

What does RPO measure?

A. Recovery duration  
B. Maximum tolerable data loss  
C. Database size  
D. Backup compression

### Question 6

What does RTO measure?

A. Recovery time target  
B. Maximum table size  
C. WAL segment size  
D. Query execution time

### Question 7

Does pg_dump normally require shutting down the database?

A. Yes  
B. No

### Question 8

Does an ordinary pg_dump include cluster-wide roles by default?

A. Yes  
B. No

### Question 9

What is the purpose of pg_verifybackup?

A. Verify supported physical backup manifests  
B. Create a SQL dump  
C. Create a database role  
D. Execute SQL queries

### Question 10

Does a backup file's existence prove that recovery will succeed?

A. Yes  
B. No

**Answer key:** 1-B, 2-C, 3-B, 4-A, 5-B, 6-A, 7-B, 8-B, 9-A, 10-B.

---

# 🧪 32. Independent Engineering Challenges

## Beginner Challenges

1. Create a plain SQL backup using pg_dump.
2. Create a custom-format backup.
3. Create a directory-format backup.
4. Inspect an archive using pg_restore -l.
5. Restore a plain SQL backup using psql.
6. Restore a custom archive using pg_restore.
7. Compare original and restored row counts.
8. Explain logical versus physical backups.

## Intermediate Challenges

9. Create a cluster-wide logical dump.
10. Create a physical backup using pg_basebackup.
11. Verify a physical backup using pg_verifybackup.
12. Implement backup encryption.
13. Design a backup retention policy.
14. Inspect WAL archive status.
15. Create a backup monitoring report.
16. Perform a restore into a separate database.

## Advanced Challenges

17. Configure continuous WAL archiving.
18. Design a PITR workflow.
19. Create an incremental physical backup chain on a supported PostgreSQL version.
20. Practise restoring incremental backup sets.
21. Calculate RPO and RTO for a proposed architecture.
22. Design isolated backup storage.
23. Implement a periodic restore-testing workflow.
24. Document a disaster recovery runbook.

## Professional Challenge — DHritii Database Recovery Platform

Design a backup and disaster recovery system for the DHritii learning platform.

### Requirements

- PostgreSQL primary database.
- Logical backups.
- Physical base backups.
- WAL archiving.
- Backup encryption.
- Backup storage isolation.
- Retention management.
- Backup verification.
- PITR support.
- Recovery monitoring.
- Restore testing.

### Simulated incidents

1. Accidental deletion of student records.
2. Complete primary server failure.
3. Archive storage outage.
4. Backup file corruption.
5. Ransomware affecting primary storage.
6. Failed database migration.

### Required deliverables

- Backup architecture.
- Backup commands.
- Restore commands.
- Recovery procedures.
- RPO/RTO definitions.
- Backup verification evidence.
- Recovery test results.
- Monitoring design.
- Security design.
- Incident response runbook.

### Success criteria

Your system must demonstrate successful restoration into a separate environment and validate that recovered business records match the intended recovery point.

---

# 🏆 33. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Backup fundamentals | Explain backup purpose |
| Logical backup | Create and restore pg_dump |
| Physical backup | Create pg_basebackup |
| pg_dumpall | Export cluster-wide logical objects |
| pg_restore | Restore archive formats |
| Backup formats | Compare plain, custom, directory and tar |
| Backup consistency | Explain snapshot and physical consistency |
| Incremental backups | Explain supported incremental workflows |
| Verification | Inspect and restore-test backups |
| Encryption | Protect backup files |
| Retention | Design backup lifecycle |
| WAL integration | Explain archive requirements |
| PITR | Design point-in-time recovery |
| RPO | Define tolerable data loss |
| RTO | Define recovery time |
| Disaster recovery | Produce a recovery runbook |
| Monitoring | Monitor backup and archive health |

### Mastery levels

- **Level 1 — Understand:** Explain backup categories and recovery concepts.
- **Level 2 — Implement:** Create and restore logical and physical backups.
- **Level 3 — Engineer:** Diagnose backup and recovery failures.
- **Level 4 — Professional readiness:** Design and validate disaster recovery.

---

# 🔗 34. Knowledge Bridge — Module 21

Congratulations! 🎉

You now understand how PostgreSQL databases can be backed up, restored and recovered after disasters.

But imagine the university database is running on a single server.

If that server becomes unavailable, students cannot access the application until recovery finishes.

What if we want another PostgreSQL server to remain ready?

What if the primary fails and the standby should take over?

What if reporting workloads should run separately from the primary?

This takes us into replication and high availability.

## Next Module 21 — PostgreSQL Replication and High Availability Engineering

We'll explore:

- Replication fundamentals.
- Primary and standby architecture.
- Physical streaming replication.
- WAL sender and receiver.
- Replication slots.
- Synchronous replication.
- Asynchronous replication.
- Replication lag.
- Standby recovery.
- Hot standby.
- Read-only workloads.
- Failover.
- Promotion.
- Split-brain risks.
- Failover orchestration.
- Replication monitoring.
- High-availability architecture.
- Practical two-server replication laboratory.

---

# ❤️ Final Engineering Reminder

A backup is not just a file sitting somewhere on a hard drive. 💾

It is part of a complete recovery system.

Remember these principles:

**1. Logical and physical backups solve different recovery problems.** 🧠

**2. pg_dump backs up one database logically.** 📦

**3. pg_dumpall exports cluster-wide logical information.** 🌍

**4. pg_basebackup creates a physical base backup.** 🏗️

**5. WAL archiving enables recovery beyond the base backup point.** ⏪

**6. RPO measures tolerable data loss; RTO measures recovery time.** ⏱️

**7. A backup is not proven until restoration has been tested.** 🧪

**8. Replication and backup must be designed together, not confused with each other.** 🔄

Your goal is to build a database system that does not panic when disaster happens.

The system should have a recovery plan, tested procedures and evidence that the plan actually works. 🚀
