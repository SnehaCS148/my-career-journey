# 💾 Module 19 — WAL, Checkpoints and Crash Recovery Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `19-wal-checkpoints-and-crash-recovery-engineering.md`

---

# 🎯 1. Mission Brief — What Happens When the Database Crashes?

Imagine DHritii University is processing examination registrations.

At 10:00 AM:

- 5,000 students are using the application.
- 500 registration transactions are being processed.
- Hundreds of records are being updated.
- PostgreSQL is writing data to its storage system.

Suddenly...

```text
        DATABASE SERVER
               |
               v
       PROCESSING TRANSACTIONS
               |
               v
       ⚡ POWER FAILURE ⚡
               |
               v
          SERVER OFF
```

Everything stops. 😭

Now the big question:

**When PostgreSQL starts again, how does it know which transactions were committed and which changes must be recovered?**

Does it read every table from the beginning?

Does it remember everything in RAM?

Does it simply trust whatever data happens to be on disk?

No. PostgreSQL uses a mechanism called **Write-Ahead Logging (WAL)**.

WAL is one of the most important foundations of PostgreSQL reliability.

### 🎮 Our mission

By the end of this module, you should be able to:

1. Understand why databases need recovery mechanisms.
2. Explain Write-Ahead Logging.
3. Understand WAL records and WAL segments.
4. Understand WAL buffers and WAL flushing.
5. Explain the WAL-before-data rule.
6. Understand transaction commit durability.
7. Understand checkpoints.
8. Explain dirty pages.
9. Understand background writer and checkpointer.
10. Understand crash recovery and REDO.
11. Understand full-page writes.
12. Inspect WAL-related configuration.
13. Inspect checkpoint statistics.
14. Understand WAL archiving.
15. Understand Point-in-Time Recovery.
16. Understand replication's relationship with WAL.
17. Investigate WAL storage growth.
18. Build a practical PostgreSQL recovery laboratory.

---

# 🧠 2. First Understand the Problem — RAM Is Not Permanent Storage

A database server uses memory and persistent storage.

Let's simplify the architecture.

```text
             APPLICATION
                  |
                  v
            POSTGRESQL
                  |
        ┌─────────┴─────────┐
        |                   |
        v                   v
      MEMORY              STORAGE
        |                   |
        v                   v
   FAST ACCESS         PERSISTENT DATA
```

Memory is much faster than storage.

But RAM is volatile.

If the computer loses power, information that existed only in RAM can disappear.

Storage devices such as SSDs are designed to retain data across normal power loss, although their reliability and durability also depend on hardware, firmware and configuration.

### Imagine this situation

A student updates their examination result.

```text
OLD MARKS = 75
NEW MARKS = 90
```

PostgreSQL modifies the relevant in-memory page.

But the modified page has not yet been written to the main table file.

Then the server crashes.

What happens?

Without an appropriate recovery mechanism, PostgreSQL could lose a committed change.

This is exactly the problem WAL helps solve.

---

# 📝 3. What Is Write-Ahead Logging?

**WAL stands for Write-Ahead Logging.**

It is a mechanism in which PostgreSQL records changes in a sequential log before the corresponding modified data pages are allowed to be written to their permanent data files.

Let's break down the name.

| Word | Meaning |
|---|---|
| Write | Record information about database changes |
| Ahead | Record it before the corresponding data page is written |
| Logging | Maintain an ordered log of database changes |

### The golden rule

**The WAL record describing a change must be safely flushed to the required durable storage before the corresponding modified data page is written to its data file.**

This is called the WAL-before-data rule.

### Visualisation — The security guard

Imagine WAL is a security guard at a bank.

Before the bank is allowed to permanently update its account records, the guard first records the transaction in an official register.

```text
        UPDATE ACCOUNT
               |
               v
        CREATE WAL RECORD
               |
               v
        FLUSH WAL RECORD
               |
               v
        DATA PAGE CAN BE
        WRITTEN LATER
```

If the system crashes, PostgreSQL can use the WAL records to recover changes.

### Why not write the entire table immediately?

Because writing database pages directly for every small transaction would be expensive.

WAL provides an efficient sequential logging mechanism, while data pages can be written later.

---

# 🏗️ 4. Understand PostgreSQL's Storage Architecture

Before exploring WAL internally, let's understand where database information lives.

A PostgreSQL cluster contains several directories and files.

A simplified structure:

```text
POSTGRESQL DATA DIRECTORY
│
├── base/
│   └── DATABASE STORAGE
│
├── global/
│   └── CLUSTER-WIDE DATA
│
├── pg_wal/
│   └── WRITE-AHEAD LOG
│
├── pg_xact/
│   └── TRANSACTION COMMIT STATUS
│
├── pg_multixact/
│   └── MULTI-TRANSACTION INFORMATION
│
├── pg_subtrans/
│   └── SUBTRANSACTION INFORMATION
│
└── postgresql.conf
```

The exact internal directory structure can vary by PostgreSQL version and configuration.

### Important directories

| Directory | Purpose |
|---|---|
| `base/` | Database relation files |
| `global/` | Cluster-wide shared catalog storage |
| `pg_wal/` | WAL segment files |
| `pg_xact/` | Transaction commit-status information |
| `pg_multixact/` | Multi-transaction information |
| `pg_subtrans/` | Subtransaction information |

### Important distinction

WAL is not the same thing as the actual database table files.

Think of them as two different forms of information:

```text
TABLE STORAGE
    |
    v
CURRENT DATABASE PAGES


WAL STORAGE
    |
    v
ORDERED CHANGE HISTORY
```

WAL supports recovery and other capabilities.

It is not simply a permanent backup copy of every table.

---

# 🧩 5. What Is a Data Page?

PostgreSQL stores table and index data in fixed-size pages.

A common PostgreSQL build uses an 8 KB database block size.

The actual block size is determined at build time.

Check it:

```sql
SHOW block_size;
```

Example:

```text
 block_size
------------
 8192
```

That means one database block contains 8,192 bytes.

### Visualise a page

```text
        DATABASE PAGE
   ┌──────────────────────┐
   │ PAGE HEADER          │
   ├──────────────────────┤
   │ ITEM POINTERS        │
   ├──────────────────────┤
   │                      │
   │     ROW DATA         │
   │                      │
   │                      │
   ├──────────────────────┤
   │ FREE SPACE           │
   └──────────────────────┘
```

A data page may contain multiple tuples.

When PostgreSQL modifies a tuple, the corresponding page becomes dirty in shared memory.

### What is a dirty page?

A dirty page is a page in shared buffers that has been modified but whose latest contents have not yet been written to its permanent data file.

Example:

```text
DISK PAGE
MARKS = 75
    |
    v
UPDATE
    |
    v
SHARED BUFFER PAGE
MARKS = 90
    |
    v
DIRTY PAGE
    |
    v
WRITE TO DATA FILE LATER
```

This is why PostgreSQL needs WAL.

---

# 🔬 6. What Is a WAL Record?

A WAL record describes a database operation or a change relevant to recovery.

Examples include information related to:

- Heap modifications.
- Index modifications.
- Transaction commit.
- Transaction abort.
- Checkpoints.
- Page-related operations.
- Other internal database operations.

A WAL record is not necessarily a complete SQL statement.

For example, PostgreSQL does not simply store:

```sql
UPDATE students
SET marks = 90
WHERE student_id = 100;
```

as its complete recovery representation.

Instead, PostgreSQL generates internal WAL records that describe the relevant low-level changes.

### Visualisation

```text
SQL STATEMENT
     |
     v
POSTGRESQL EXECUTION
     |
     v
INTERNAL DATA CHANGES
     |
     v
WAL RECORD GENERATION
     |
     v
WAL STREAM
```

### Important distinction

WAL records are internal binary structures.

They are not designed to be read like ordinary SQL logs.

---

# 📦 7. WAL Segments — How PostgreSQL Stores the Log

WAL is stored in segment files inside:

```text
pg_wal/
```

The default WAL segment size in a standard PostgreSQL build is commonly 16 MB, although it can be selected at build time.

Check the segment size:

```sql
SHOW wal_segment_size;
```

### Example

```text
postgres=# SHOW wal_segment_size;

 wal_segment_size
------------------
 16MB
```

### Visualisation

Imagine WAL as a continuously written railway track.

```text
WAL STREAM
    |
    v
┌─────────────┐
│ SEGMENT 001 │
└─────────────┘
       |
       v
┌─────────────┐
│ SEGMENT 002 │
└─────────────┘
       |
       v
┌─────────────┐
│ SEGMENT 003 │
└─────────────┘
       |
       v
┌─────────────┐
│ SEGMENT 004 │
└─────────────┘
```

As PostgreSQL generates more WAL, it advances through the WAL stream.

Segments can be recycled or removed when they are no longer needed and no retention requirement prevents their removal.

### Important terminology

A WAL segment is a physical file.

A WAL record is an individual record within the WAL stream.

Do not confuse them.

---

# 🧠 8. WAL Buffers — Temporary Holding Area

PostgreSQL does not need to write every individual WAL record directly to disk immediately.

It first uses shared memory called WAL buffers.

The relevant setting is:

```sql
SHOW wal_buffers;
```

### Simplified architecture

```text
        DATABASE CHANGE
               |
               v
         WAL RECORD
               |
               v
          WAL BUFFERS
               |
               v
         WAL WRITER /
        COMMIT FLUSH
               |
               v
           PG_WAL
```

### Why use WAL buffers?

They help PostgreSQL collect and manage WAL records efficiently before writing them to the WAL files.

### Important distinction

WAL buffers are different from shared buffers.

| Memory area | Purpose |
|---|---|
| Shared buffers | Cache database table and index pages |
| WAL buffers | Hold WAL records before they are written |

### Inspect configuration

```sql
SHOW shared_buffers;
SHOW wal_buffers;
```

Do not confuse these settings.

---

# ⚡ 9. The WAL-Before-Data Rule

This is the most important rule in this module.

Suppose PostgreSQL updates a student record.

```sql
UPDATE students
SET marks = 95
WHERE student_id = 100;
```

The operation modifies a page in shared buffers.

But PostgreSQL must ensure that the WAL information needed to recover that page is durable before the modified page is written to its data file.

### Visualisation

```text
         MODIFY DATA PAGE
                |
                v
          PAGE BECOMES DIRTY
                |
                v
         GENERATE WAL RECORD
                |
                v
          WAL ENTERS BUFFER
                |
                v
           FLUSH WAL
                |
                v
       WAL IS DURABLE AS REQUIRED
                |
                v
        DATA PAGE MAY BE WRITTEN
```

### Why is this rule essential?

Imagine the reverse order:

```text
WRITE DATA PAGE
       |
       v
POWER FAILURE
       |
       v
WAL NEVER BECAME DURABLE
```

Now recovery may not have the required log information to repair an interrupted page write.

WAL-before-data prevents this dangerous ordering.

---

# 💳 10. What Happens During COMMIT?

Consider:

```sql
BEGIN;

UPDATE bank_accounts
SET balance = balance - 100
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 2;

COMMIT;
```

What happens internally?

Let's simplify the process.

```text
          BEGIN
            |
            v
       MODIFY ROWS
            |
            v
       GENERATE WAL
            |
            v
      COMMIT REQUEST
            |
            v
      COMMIT WAL RECORD
            |
            v
      REQUIRED WAL FLUSH
            |
            v
       COMMIT SUCCESS
```

Under the normal synchronous commit configuration, PostgreSQL waits for the required local WAL durability before reporting successful commit.

### Important setting — synchronous_commit

Inspect:

```sql
SHOW synchronous_commit;
```

The common default is:

```text
on
```

With synchronous_commit enabled, PostgreSQL waits for local WAL flush before reporting transaction success.

With certain other settings, PostgreSQL may acknowledge commit before the relevant WAL is durably flushed.

That can improve performance but introduces a risk of losing recently acknowledged transactions after a crash.

### Important distinction

WAL durability and data-page writing are separate.

A transaction can be safely committed even though the corresponding modified table pages have not yet been written to their main data files.

That is exactly why WAL exists.

---

# 🧠 11. WAL Writer — The Background Worker

PostgreSQL includes a background process called the WAL writer.

Its responsibility includes writing WAL data from shared WAL buffers to WAL files.

It helps reduce pressure on backend processes.

### Simplified architecture

```text
           BACKENDS
              |
              v
         WAL BUFFERS
              |
              v
          WAL WRITER
              |
              v
            PG_WAL
```

However, do not assume the WAL writer is the only process capable of flushing WAL.

A backend performing a commit may itself participate in WAL flushing when required.

### Inspect related settings

```sql
SHOW wal_writer_delay;
SHOW wal_writer_flush_after;
```

These settings influence WAL writer behaviour.

They are not universal performance tuning switches.

---

# 🧱 12. What Is a Checkpoint?

Now imagine PostgreSQL has been running for several hours.

Thousands of data pages have been modified.

WAL has recorded the changes.

If PostgreSQL crashes, it may need to replay a large amount of WAL during recovery.

This is where checkpoints help.

**A checkpoint is a recovery-related operation that establishes a known point in the WAL stream and ensures the required dirty data pages have been written to their data files.**

A checkpoint reduces how far PostgreSQL normally needs to scan back through WAL during crash recovery.

### Visualisation — Database progress marker

```text
WAL HISTORY

|----|----|----|----|----|----|----|
     ^              ^              ^
     |              |              |
  CHECKPOINT     CHANGES         CURRENT
```

A checkpoint establishes a recovery starting point.

It does not delete all WAL records immediately.

Some WAL may still be needed for:

- Crash recovery.
- Replication.
- Archiving.
- Backup recovery.
- Other retention requirements.

### Simple analogy

Imagine writing a long school notebook.

You have a backup of your work and periodically save a complete progress point.

If your laptop crashes, you do not need to reconstruct everything from the very beginning.

A checkpoint provides a similar recovery aid.

---

# 🔄 13. What Happens During a Checkpoint?

A simplified checkpoint involves:

1. Establishing checkpoint-related WAL information.
2. Ensuring required WAL is flushed.
3. Writing dirty data pages as required.
4. Recording checkpoint completion information.
5. Making the checkpoint available as a recovery reference.

### Visualisation

```text
          CHECKPOINT REQUEST
                  |
                  v
          CHECKPOINT START
                  |
                  v
        ESTABLISH WAL POSITION
                  |
                  v
          FLUSH REQUIRED WAL
                  |
                  v
          WRITE DIRTY PAGES
                  |
                  v
        CHECKPOINT COMPLETION
                  |
                  v
          RECOVERY REFERENCE
```

The actual implementation involves more internal details and coordination than this simplified diagram.

### Important point

A checkpoint is not the same as a backup.

A checkpoint helps crash recovery.

A backup is a separate recoverable copy of database state.

---

# ⏰ 14. Checkpoint Configuration

PostgreSQL provides several checkpoint-related settings.

Inspect:

```sql
SHOW checkpoint_timeout;
SHOW max_wal_size;
SHOW min_wal_size;
SHOW checkpoint_completion_target;
```

Let's understand them.

| Parameter | Meaning |
|---|---|
| `checkpoint_timeout` | Maximum time between automatic checkpoints under normal scheduling |
| `max_wal_size` | WAL-size threshold influencing checkpoint scheduling |
| `min_wal_size` | Minimum WAL storage PostgreSQL attempts to retain for reuse |
| `checkpoint_completion_target` | Target fraction of the checkpoint interval over which checkpoint work is spread |

### Example

```sql
SHOW checkpoint_timeout;
```

Possible result:

```text
5min
```

This is a common default, but actual settings depend on the installed PostgreSQL version and configuration.

### What does max_wal_size mean?

It is a soft checkpoint scheduling threshold, not a strict maximum size for the `pg_wal` directory.

WAL storage can exceed it due to:

- Heavy WAL generation.
- Replication slots.
- Archiving delays.
- Backup retention.
- Other WAL retention requirements.

### Important warning

Increasing `max_wal_size` can reduce checkpoint frequency in some workloads, but it may also increase the amount of WAL that needs to be processed during recovery.

Never tune checkpoint settings without measuring the workload.

---

# 🧹 15. Background Writer vs Checkpointer

These two PostgreSQL processes are easy to confuse.

Let's separate their responsibilities.

## Background Writer

The background writer writes dirty shared-buffer pages opportunistically.

It helps maintain available clean buffers so backend processes do not need to perform as many writes themselves.

## Checkpointer

The checkpointer performs checkpoint-related work and ensures required dirty pages are written as part of checkpoint completion.

### Comparison

| Background Writer | Checkpointer |
|---|---|
| Writes dirty buffers opportunistically | Performs checkpoint-related page writes |
| Helps maintain clean buffer availability | Helps establish recovery checkpoints |
| Runs continuously according to its scheduling | Works during checkpoint operations |

### Visualisation

```text
             DIRTY PAGES
                  |
          ┌───────┴────────┐
          |                |
          v                v
   BACKGROUND WRITER   CHECKPOINTER
          |                |
          v                v
   OPPORTUNISTIC       CHECKPOINT-
       WRITES           RELATED WRITES
          |                |
          └───────┬────────┘
                  |
                  v
              DATA FILES
```

### Inspect settings

```sql
SHOW bgwriter_delay;
SHOW bgwriter_lru_maxpages;
SHOW bgwriter_lru_multiplier;
```

These control aspects of background writer behaviour.

---

# 💥 16. Crash Recovery — The Real Magic

Now let's simulate a database crash conceptually.

Suppose:

1. A transaction updates a student's marks.
2. WAL records the change.
3. The transaction commits.
4. The required WAL is flushed.
5. The modified data page is still dirty in shared memory.
6. The operating system crashes.

After restart, the memory contents are lost.

But the durable WAL is available.

PostgreSQL performs crash recovery.

### Visualisation

```text
BEFORE CRASH

WAL ON STORAGE
      |
      v
COMMITTED CHANGE RECORDED

DATA PAGE
      |
      v
OLD OR NOT-YET-WRITTEN VERSION


        ⚡ CRASH ⚡


AFTER RESTART

READ RECOVERY INFORMATION
      |
      v
FIND REQUIRED WAL
      |
      v
REPLAY REDO INFORMATION
      |
      v
RESTORE REQUIRED CHANGES
      |
      v
DATABASE BECOMES AVAILABLE
```

### What is REDO?

REDO means reapplying logged changes during recovery to bring database pages into the required state.

PostgreSQL uses WAL records to perform crash recovery.

### Important distinction

Crash recovery is not simply replaying every SQL statement from the beginning.

It is a low-level recovery process driven by WAL information and recovery metadata.

---

# 🧠 17. Does PostgreSQL Undo Uncommitted Transactions During Recovery?

This is an important question.

Suppose:

```text
TRANSACTION A → COMMITTED
TRANSACTION B → NOT COMMITTED
```

A crash occurs.

What happens?

PostgreSQL uses its transaction visibility and recovery mechanisms to ensure that incomplete transactions do not become visible as committed transactions.

Unlike some database systems that rely on a traditional physical undo log for crash rollback, PostgreSQL's ordinary MVCC architecture handles transaction visibility through tuple metadata and transaction status.

### Simplified understanding

```text
          DATABASE CRASH
                |
                v
           RECOVERY
                |
        ┌───────┴────────┐
        |                |
        v                v
   COMMITTED         UNCOMMITTED
   TRANSACTIONS      TRANSACTIONS
        |                |
        v                v
  RECOVER REQUIRED   NOT VISIBLE AS
  DURABLE CHANGES    COMMITTED DATA
```

### Important technical distinction

PostgreSQL uses WAL-based REDO for crash recovery.

It does not use a conventional general-purpose physical undo log to reverse every uncommitted heap update during crash recovery.

Old tuple versions are handled through MVCC visibility and later cleanup.

---

# 🛡️ 18. Full-Page Writes — Protecting Against Torn Pages

Now consider a dangerous situation.

PostgreSQL database pages may be 8 KB.

Suppose a storage write is interrupted halfway.

```text
EXPECTED PAGE

┌─────────────────────┐
│ HEADER              │
├─────────────────────┤
│ ROW DATA            │
├─────────────────────┤
│ INDEX INFORMATION  │
└─────────────────────┘
```

After an interrupted write:

```text
POSSIBLE TORN PAGE

┌─────────────────────┐
│ NEW PAGE CONTENT    │
├─────────────────────┤
│ OLD PAGE CONTENT    │
├─────────────────────┤
│ INCONSISTENT DATA   │
└─────────────────────┘
```

This is called a torn-page problem.

PostgreSQL uses full-page writes to protect against this class of failure.

### What are full-page writes?

When enabled, PostgreSQL writes a full-page image into WAL on the first modification of a page after a checkpoint.

If a torn page is detected or must be reconstructed during recovery, the full-page image can be used as a recovery source.

### Inspect setting

```sql
SHOW full_page_writes;
```

A common default is:

```text
on
```

### Visualisation

```text
        CHECKPOINT
             |
             v
      FIRST PAGE UPDATE
             |
             v
      FULL PAGE IMAGE
             |
             v
          WAL LOG
             |
             v
       PAGE MODIFICATIONS
             |
             v
       POSSIBLE RECOVERY
```

### Important detail

Full-page writes can increase WAL volume.

Their behaviour interacts with checkpoints and storage reliability.

Do not disable this setting casually.

---

# 📊 19. Inspect WAL Configuration

Let's inspect the current server.

Run:

```sql
SHOW wal_level;
SHOW wal_buffers;
SHOW wal_writer_delay;
SHOW synchronous_commit;
SHOW full_page_writes;
SHOW wal_compression;
SHOW checkpoint_timeout;
SHOW max_wal_size;
SHOW min_wal_size;
```

### Important settings

| Setting | Purpose |
|---|---|
| `wal_level` | Controls the amount of information written to WAL for required features |
| `wal_buffers` | WAL buffer memory |
| `wal_writer_delay` | WAL writer scheduling interval |
| `synchronous_commit` | Commit acknowledgement durability behaviour |
| `full_page_writes` | Full-page image protection |
| `wal_compression` | Compression of full-page images where supported |
| `checkpoint_timeout` | Checkpoint scheduling interval |
| `max_wal_size` | WAL-based checkpoint scheduling threshold |
| `min_wal_size` | Minimum WAL size retained for reuse |

### wal_level

Common levels include:

- `minimal`
- `replica`
- `logical`

The appropriate level depends on the database features required.

For example:

- Physical replication requires an appropriate WAL level.
- Logical decoding and logical replication require `logical`.

### Important caution

Do not change `wal_level` or other WAL settings without understanding their restart requirements and feature implications.

---

# 📍 20. WAL Position — LSN

PostgreSQL tracks positions in the WAL stream using Log Sequence Numbers.

**LSN stands for Log Sequence Number.**

An LSN identifies a position in the WAL stream.

Example:

```sql
SELECT pg_current_wal_lsn();
```

Possible output:

```text
0/16B6C50
```

This value is not a timestamp.

It is a WAL position.

### Useful functions

```sql
SELECT pg_current_wal_lsn();
```

Returns the current WAL write position.

```sql
SELECT pg_current_wal_insert_lsn();
```

Returns the current WAL insertion position.

```sql
SELECT pg_current_wal_flush_lsn();
```

Returns the WAL flush position.

### Visualisation

```text
WAL STREAM

0/00000000
     |
     v
0/10000000
     |
     v
0/20000000
     |
     v
0/30000000
     |
     v
CURRENT LSN
```

The LSN allows PostgreSQL and administrators to reason about WAL progress.

### Compare positions

PostgreSQL provides:

```sql
SELECT
    pg_current_wal_insert_lsn(),
    pg_current_wal_write_lsn(),
    pg_current_wal_flush_lsn();
```

These positions can differ because insertion, writing and flushing are separate stages.

---

# 🧪 21. Practical WAL Observation

Let's generate some database activity.

Create a test table:

```sql
CREATE TABLE wal_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

Record the WAL position:

```sql
SELECT pg_current_wal_lsn();
```

Insert rows:

```sql
INSERT INTO wal_lab(message)
SELECT
    'WAL experiment ' || n
FROM generate_series(1, 10000) AS n;
```

Record the new WAL position:

```sql
SELECT pg_current_wal_lsn();
```

Compare the two values.

The WAL position should advance because the operation generated WAL.

### Check WAL directory size

On a Linux server, use an operating-system command:

```bash
du -sh "$PGDATA/pg_wal"
```

On Windows PowerShell, first identify the actual PostgreSQL data directory:

```sql
SHOW data_directory;
```

Then inspect the corresponding `pg_wal` directory.

### Important warning

Do not manually delete files from `pg_wal`.

Removing WAL files outside PostgreSQL's management can destroy the database's ability to recover.

---

# 🔍 22. Inspect Checkpoint Statistics

PostgreSQL exposes checkpoint and background writer statistics.

Depending on PostgreSQL version, the relevant view includes:

```sql
SELECT *
FROM pg_stat_checkpointer;
```

Newer PostgreSQL releases expose checkpointer statistics separately from background writer statistics.

You can inspect:

```sql
SELECT *
FROM pg_stat_bgwriter;
```

The exact columns and responsibilities of these views differ across PostgreSQL versions.

### Useful checkpoint statistics

Depending on version, inspect:

- Number of requested checkpoints.
- Number of timed checkpoints.
- Checkpoint write time.
- Checkpoint sync time.
- Buffers written during checkpoints.
- Buffers written by background writer.

### Why monitor them?

A large number of requested checkpoints may indicate WAL generation is reaching checkpoint thresholds frequently.

High checkpoint activity can affect I/O performance.

### Important caution

Statistics are cumulative since the last reset or server statistics initialization.

Always consider the observation period before drawing conclusions.

---

# 📦 23. WAL Archiving — Preserve WAL Outside the Main Cluster

WAL files inside `pg_wal` are managed by PostgreSQL.

But what if we want to retain WAL segments outside the main database directory?

This is where WAL archiving becomes useful.

WAL archiving copies completed WAL segments to an external archive destination.

### Why archive WAL?

It supports:

- Point-in-Time Recovery.
- Backup recovery.
- Historical recovery workflows.
- Certain replication and disaster-recovery architectures.

### Visualisation

```text
           POSTGRESQL
                |
                v
             PG_WAL
                |
                v
        COMPLETED WAL SEGMENT
                |
                v
          ARCHIVE PROCESS
                |
                v
        EXTERNAL WAL ARCHIVE
                |
                v
       RECOVERY CAPABILITY
```

### Configuration

Inspect:

```sql
SHOW archive_mode;
SHOW archive_command;
SHOW archive_timeout;
```

### Example configuration

A simplified Linux configuration might use:

```conf
archive_mode = on
archive_command = 'test ! -f /var/lib/postgresql/wal_archive/%f && cp %p /var/lib/postgresql/wal_archive/%f'
```

This is only an illustrative example.

Before using it:

- Create the archive directory.
- Ensure the PostgreSQL service account has appropriate permissions.
- Ensure the destination has sufficient storage.
- Monitor archive failures.
- Use a reliable backup and retention strategy.

### Important rule

An archive command should not report success until the archive operation has safely completed.

If archiving fails, PostgreSQL may retain WAL files that it cannot yet recycle.

This can eventually fill the disk.

---

# ⏪ 24. Point-in-Time Recovery — Travel Back to a Specific Moment

Imagine DHritii University accidentally deletes examination results.

The mistake is discovered at 11:30 AM.

A full backup from midnight exists.

Can we recover the database to 11:29 AM?

Yes, if the required base backup and continuous WAL archive are available and valid.

This is called **Point-in-Time Recovery (PITR)**.

### Basic idea

A base backup establishes a recovery starting point.

Archived WAL provides the changes needed to advance the database.

A recovery target identifies where recovery should stop.

### Visualisation

```text
00:00
  |
  v
BASE BACKUP
  |
  v
WAL RECORDS
  |
  v
DATABASE CHANGES
  |
  v
DATABASE CHANGES
  |
  v
11:20 → ACCIDENTAL DELETION
  |
  v
11:30 → PROBLEM DISCOVERED
```

Instead of recovering to the latest available state, we can configure recovery to stop before the accidental deletion.

### Recovery target example

A modern PostgreSQL recovery configuration can include:

```conf
recovery_target_time = '2026-12-20 11:29:00+05:30'
recovery_target_action = 'promote'
```

This is illustrative.

The actual recovery process requires:

- A valid base backup.
- All required WAL segments.
- Correct archive retrieval configuration.
- A recovery environment.
- Appropriate PostgreSQL recovery settings.

### Important detail

PITR does not mean PostgreSQL can recover to an arbitrary time without the necessary backup and WAL history.

The target must be covered by the available recovery chain.

---

# 🔄 25. WAL and Replication

Remember physical replication?

A PostgreSQL primary server generates WAL.

A standby server receives WAL and replays it.

### Visualisation

```text
          PRIMARY SERVER
                |
                v
          GENERATE WAL
                |
                v
         SEND WAL STREAM
                |
                v
         STANDBY SERVER
                |
                v
          RECEIVE WAL
                |
                v
           REPLAY WAL
                |
                v
         UPDATED STANDBY
```

This is a major reason WAL is important beyond crash recovery.

### Physical replication

Physical replication transfers WAL-level changes to a standby.

### Logical replication

Logical replication uses logical change information to replicate selected database changes.

### Important distinction

WAL archiving, physical replication and logical replication are related but different mechanisms.

| Mechanism | Primary purpose |
|---|---|
| WAL archiving | Preserve WAL for recovery |
| Physical replication | Maintain a physical standby |
| Logical replication | Replicate logical row changes |
| Base backup | Establish a recoverable database starting point |

### Important warning

Replication is not a substitute for backups.

An accidental deletion can also be replicated to a standby.

A backup and recovery strategy remains essential.

---

# 🧯 26. WAL Retention — Why Is pg_wal Becoming Huge?

Imagine your PostgreSQL directory suddenly consumes hundreds of gigabytes.

You inspect:

```text
PGDATA/pg_wal/
```

And discover many WAL segments.

Why?

Possible reasons include:

1. Replication slot retention.
2. Archive failures.
3. Long-running replication lag.
4. Backup or recovery retention requirements.
5. Heavy write workloads.
6. Checkpoint scheduling.
7. Other WAL consumers.

### Inspect replication slots

```sql
SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn,
    confirmed_flush_lsn,
    wal_status,
    safe_wal_size
FROM pg_replication_slots;
```

Some columns depend on PostgreSQL version and slot type.

### Inspect archive status

```sql
SELECT *
FROM pg_stat_archiver;
```

Useful information includes:

- Archived WAL count.
- Failed archive attempts.
- Last archived WAL.
- Last failed WAL.
- Last failure time.

### Important lesson

A replication slot can retain WAL even when the corresponding consumer is inactive.

An abandoned slot can therefore cause significant storage growth.

Do not drop replication slots blindly.

First identify which replication consumer or recovery workflow depends on them.

---

# 🏭 27. Industry Case Study — University Database Crash

Imagine DHritii processes 2,000 registration transactions.

The server crashes unexpectedly.

We need to investigate.

### Step 1 — Understand the failure

Check:

- PostgreSQL service status.
- Operating-system logs.
- PostgreSQL logs.
- Storage health.
- Available disk space.

### Step 2 — Restart PostgreSQL safely

Use the normal service manager or platform-specific service controls.

Do not manually modify internal database files.

### Step 3 — Observe recovery

PostgreSQL examines the available recovery information and performs crash recovery as required.

### Step 4 — Validate the database

Check:

```sql
SELECT COUNT(*)
FROM course_registrations;
```

Inspect relevant business constraints and transaction outcomes.

### Step 5 — Validate replication

If a standby exists, inspect replication status.

### Step 6 — Review WAL retention

Inspect:

```sql
SELECT *
FROM pg_stat_archiver;
```

And:

```sql
SELECT *
FROM pg_replication_slots;
```

### Step 7 — Review operational design

Ask:

- Was synchronous_commit configured appropriately?
- Were backups available?
- Was WAL archiving healthy?
- Were replication slots monitored?
- Was disk space sufficient?
- Were checkpoint settings reasonable?
- Was recovery tested?

### Engineering conclusion

Database reliability is not established merely because PostgreSQL can restart.

Reliability requires tested recovery procedures, backups, WAL management, monitoring and operational discipline.

---

# 🧪 28. Practical Laboratory — WAL and Checkpoint Engineering

This laboratory uses a disposable development database.

Never perform destructive recovery experiments on your only copy of valuable data.

## Lab A — Inspect WAL configuration

Run:

```sql
SHOW wal_level;
SHOW wal_buffers;
SHOW wal_writer_delay;
SHOW synchronous_commit;
SHOW full_page_writes;
SHOW wal_segment_size;
SHOW checkpoint_timeout;
SHOW max_wal_size;
SHOW min_wal_size;
```

Document each value.

## Lab B — Observe WAL position

Before inserting:

```sql
SELECT pg_current_wal_lsn();
```

Generate data:

```sql
INSERT INTO wal_lab(message)
SELECT
    'Checkpoint test ' || n
FROM generate_series(1, 50000) AS n;
```

After inserting:

```sql
SELECT pg_current_wal_lsn();
```

Compare the positions.

## Lab C — Observe transaction commit

```sql
BEGIN;

INSERT INTO wal_lab(message)
VALUES ('Committed WAL test');

COMMIT;
```

Inspect the table.

## Lab D — Observe rollback

```sql
BEGIN;

INSERT INTO wal_lab(message)
VALUES ('Rolled back WAL test');

ROLLBACK;
```

Verify that the inserted row is not visible as a committed row.

Remember that rollback itself may generate WAL.

## Lab E — Request a checkpoint

In a controlled test environment:

```sql
CHECKPOINT;
```

Then inspect checkpoint statistics:

```sql
SELECT *
FROM pg_stat_checkpointer;
```

Use the statistics view available in your PostgreSQL version.

## Lab F — Inspect WAL directory

Find:

```sql
SHOW data_directory;
```

Inspect the corresponding:

```text
pg_wal/
```

directory using operating-system tools.

Do not modify its contents manually.

## Lab G — Inspect archive statistics

```sql
SELECT *
FROM pg_stat_archiver;
```

If archiving is not enabled, document that fact rather than changing production configuration.

## Lab H — Inspect replication slots

```sql
SELECT *
FROM pg_replication_slots;
```

If there are no slots, record that result.

## Lab I — Recovery planning exercise

Design a recovery plan for:

- Midnight base backup.
- Continuous WAL archiving.
- Accidental deletion at 11:20 AM.
- Failure discovered at 11:30 AM.

Document:

1. Required backup.
2. Required WAL range.
3. Recovery target.
4. Recovery environment.
5. Validation procedure.
6. Cutover procedure.

---

# 🛠️ 29. Troubleshooting Laboratory

## Problem A — pg_wal is consuming too much disk

Investigate:

```sql
SELECT *
FROM pg_stat_archiver;
```

Then:

```sql
SELECT *
FROM pg_replication_slots;
```

Possible causes include archive failure or retained WAL.

Do not manually delete WAL segments.

## Problem B — Archive command is failing

Inspect:

```sql
SELECT *
FROM pg_stat_archiver;
```

Check:

- Archive destination permissions.
- Available disk space.
- Command correctness.
- File ownership.
- Operating-system logs.

## Problem C — Frequent checkpoints

Inspect checkpoint statistics and current settings.

Investigate:

- WAL generation rate.
- `max_wal_size`.
- `checkpoint_timeout`.
- Write workload.
- Checkpoint write and sync times.

## Problem D — Recovery takes too long

Investigate:

- Amount of WAL requiring replay.
- Storage throughput.
- WAL generation rate.
- Recovery configuration.
- Backup quality.
- Checkpoint behaviour.

## Problem E — Committed transactions appear missing after a crash

Investigate:

- `synchronous_commit`.
- Storage reliability.
- PostgreSQL logs.
- WAL durability.
- Recovery completion.
- Whether the transaction was actually committed.
- Whether an external application acknowledged an operation prematurely.

Never assume that every application success message proves a durable database commit.

---

# 🔐 30. Production Recovery Checklist

Before deploying a PostgreSQL system, verify the following.

| Area | Verification |
|---|---|
| WAL | WAL generation and storage monitored |
| Commit durability | synchronous_commit understood |
| Full-page writes | Correctly configured |
| Checkpoints | Checkpoint activity monitored |
| Storage | Adequate disk capacity |
| Archiving | Archive command tested |
| Backups | Base backups completed |
| PITR | Recovery target tested |
| Replication | Standby health monitored |
| Replication slots | WAL retention monitored |
| Monitoring | WAL and archive failures alerted |
| Recovery | Written recovery runbook |
| Testing | Periodic restore exercises |

### One very important rule

A backup that has never been restored is an assumption, not proven recovery capability.

Test restoration regularly.

---

# 📝 31. AKTU Examination Preparation

## Important theory questions

### Q1. What is WAL?

Write-Ahead Logging is a mechanism in which PostgreSQL records changes in a sequential log before corresponding modified data pages are written to their permanent data files.

### Q2. Explain the WAL-before-data rule.

The WAL information required to recover a modified page must be flushed to durable storage before that page is written to its data file.

### Q3. What is a WAL segment?

A WAL segment is a physical file containing part of PostgreSQL's WAL stream.

### Q4. What is a checkpoint?

A checkpoint is a recovery-related operation that establishes a known WAL position and ensures the required dirty data pages have been written to their data files.

### Q5. What is a dirty page?

A dirty page is a modified shared-buffer page whose latest contents have not yet been written to its permanent data file.

### Q6. What is crash recovery?

Crash recovery is the process by which PostgreSQL restores a consistent database state after an unexpected shutdown using WAL and recovery metadata.

### Q7. What is REDO?

REDO is the process of reapplying logged changes during recovery.

### Q8. What are full-page writes?

Full-page writes record full-page images in WAL on the first modification of a page after a checkpoint, helping protect against torn-page problems.

### Q9. What is WAL archiving?

WAL archiving preserves completed WAL segments outside the main WAL directory for recovery and related purposes.

### Q10. What is PITR?

Point-in-Time Recovery restores a database to a selected point in time using a suitable base backup and the required WAL history.

---

# 🧠 32. GATE-Style Conceptual Questions

**Q1.** What is the full form of WAL?

**Answer:** Write-Ahead Logging.

**Q2.** Which must be durably flushed first: required WAL or the corresponding modified data page?

**Answer:** Required WAL.

**Q3.** What does LSN stand for?

**Answer:** Log Sequence Number.

**Q4.** What is the purpose of a checkpoint?

**Answer:** To establish a recovery reference and ensure required dirty pages are written.

**Q5.** Is a checkpoint the same as a backup?

**Answer:** No.

**Q6.** Which directory contains active PostgreSQL WAL segment files?

**Answer:** `pg_wal`.

**Q7.** What is a dirty page?

**Answer:** A modified shared-buffer page not yet written with its latest contents to the data file.

**Q8.** What is the purpose of full-page writes?

**Answer:** To help recover from torn-page problems.

**Q9.** Does WAL archiving replace a base backup?

**Answer:** No.

**Q10.** Does replication replace backup?

**Answer:** No.

---

# 🧠 33. Knowledge Check

Try these before looking at the answers. 😈

### Question 1

What does WAL stand for?

A. Write Access Logging  
B. Write-Ahead Logging  
C. Working Allocation Layer  
D. Write Analysis Log

### Question 2

Which rule ensures WAL is durable before the corresponding dirty page is written?

A. Data-before-WAL  
B. WAL-before-data  
C. Read-before-write  
D. Commit-before-BEGIN

### Question 3

Which directory contains WAL segments?

A. base  
B. global  
C. pg_wal  
D. pg_xact

### Question 4

What is an LSN?

A. Log Sequence Number  
B. Local Storage Node  
C. Logical SQL Name  
D. Lock Sequence Network

### Question 5

What is a checkpoint?

A. A backup of the entire server  
B. A recovery-related reference point  
C. A SQL constraint  
D. A database user

### Question 6

What is a dirty page?

A. A corrupted table  
B. A modified buffer page not yet written to its data file  
C. A deleted database  
D. An invalid SQL statement

### Question 7

What protects against certain torn-page failures?

A. Full-page writes  
B. SELECT DISTINCT  
C. VACUUM FULL  
D. CREATE INDEX

### Question 8

What is required for normal PITR?

A. Only a database username  
B. A suitable base backup and required WAL history  
C. Only a checkpoint  
D. Only a replication slot

### Question 9

Can WAL storage grow because a replication slot retains old WAL?

A. Yes  
B. No

### Question 10

Does a checkpoint replace a backup?

A. Yes  
B. No

**Answer key:** 1-B, 2-B, 3-C, 4-A, 5-B, 6-B, 7-A, 8-B, 9-A, 10-B.

---

# 🧪 34. Independent Engineering Challenges

## Beginner Challenges

1. Inspect WAL-related PostgreSQL settings.
2. Record WAL segment size.
3. Compare WAL LSN before and after an INSERT workload.
4. Create a dirty-page explanation diagram.
5. Explain the WAL-before-data rule.
6. Execute CHECKPOINT in a test environment.
7. Inspect checkpoint statistics.
8. Inspect WAL archive statistics.

## Intermediate Challenges

9. Configure WAL archiving in a disposable PostgreSQL instance.
10. Generate enough writes to produce multiple WAL segments.
11. Monitor WAL directory growth.
12. Inspect replication slots.
13. Investigate an archive failure.
14. Compare WAL insertion, write and flush positions.
15. Explain full-page writes.
16. Investigate checkpoint frequency.

## Advanced Challenges

17. Create a physical base backup.
18. Configure continuous WAL archiving.
19. Restore a disposable instance from backup.
20. Perform a PITR exercise.
21. Investigate a retained-WAL scenario.
22. Build a recovery runbook.
23. Measure recovery time.
24. Design WAL monitoring and alerting.

## Professional Challenge — DHritii Database Disaster Recovery Lab

Design a recovery system for a university database.

### Requirements

- PostgreSQL primary database.
- Periodic base backups.
- Continuous WAL archiving.
- Recovery environment.
- PITR capability.
- Replication monitoring.
- WAL retention monitoring.
- Recovery documentation.

### Simulated incidents

1. Unexpected server crash.
2. Accidental deletion.
3. Archive destination unavailable.
4. Replication slot retaining WAL.
5. Storage capacity approaching exhaustion.

### Required deliverables

- Architecture diagram.
- PostgreSQL configuration.
- Backup procedure.
- WAL archive procedure.
- Recovery procedure.
- Monitoring queries.
- Recovery test evidence.
- Incident response documentation.

### Success criteria

Your recovery system must demonstrate that it can restore a disposable database to a selected recovery point using the appropriate backup and WAL history.

---

# 🏆 35. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| WAL fundamentals | Explain Write-Ahead Logging |
| Data pages | Explain database page structure |
| Dirty pages | Explain shared-buffer modifications |
| WAL records | Explain their recovery purpose |
| WAL segments | Identify segment storage |
| WAL buffers | Distinguish from shared buffers |
| WAL-before-data | Explain durability ordering |
| Commit durability | Explain synchronous_commit |
| Checkpoints | Explain recovery reference points |
| Background writer | Explain its responsibilities |
| Checkpointer | Explain checkpoint-related work |
| Crash recovery | Explain recovery sequence |
| REDO | Explain replayed changes |
| Full-page writes | Explain torn-page protection |
| LSN | Inspect WAL positions |
| WAL archiving | Configure and monitor archives |
| PITR | Design a point-in-time restore |
| Replication | Explain WAL streaming |
| WAL retention | Investigate storage growth |
| Disaster recovery | Produce a tested runbook |

### Mastery levels

- **Level 1 — Understand:** Explain WAL, checkpoints and crash recovery.
- **Level 2 — Implement:** Inspect WAL, execute checkpoints and configure a test archive.
- **Level 3 — Engineer:** Diagnose WAL retention and recovery problems.
- **Level 4 — Professional readiness:** Perform and document a tested recovery procedure.

---

# 🔗 36. Knowledge Bridge — Module 20

Congratulations! 🎉

You now understand how PostgreSQL protects committed changes and recovers after unexpected failures.

But consider a larger problem.

Your university database contains 500 GB of data.

You need to:

- Create backups.
- Restore a database after accidental deletion.
- Migrate data to another server.
- Recover only selected objects.
- Maintain disaster recovery capability.
- Avoid losing valuable records.

WAL alone does not solve every backup problem.

We need a proper backup and restore engineering strategy.

## Next Module 20 — PostgreSQL Backup, Restore and Disaster Recovery Engineering

We'll explore:

- Logical backups.
- Physical backups.
- pg_dump.
- pg_dumpall.
- pg_restore.
- pg_basebackup.
- Custom and directory archive formats.
- Plain SQL dumps.
- Full and incremental backup concepts.
- Backup consistency.
- Restore workflows.
- Backup verification.
- Recovery testing.
- PITR integration.
- Backup retention.
- Encryption.
- Off-site storage.
- Disaster recovery planning.
- RTO and RPO.
- Practical backup and restore laboratories.

---

# ❤️ Final Engineering Reminder

PostgreSQL reliability is not magic. 🧠

It comes from carefully designed mechanisms that protect data during normal execution and unexpected failures.

Remember these principles:

**1. WAL records changes before corresponding modified data pages are written.** 📝

**2. Checkpoints establish recovery reference points.** 📍

**3. Committed transactions depend on appropriate WAL durability.** 🔐

**4. Full-page writes help protect against torn-page failures.** 🛡️

**5. WAL archiving supports recovery but does not replace base backups.** 💾

**6. Replication is not a backup strategy.** 🔄

**7. Recovery must be tested, not merely documented.** 🧪

Your goal is no longer just to build a database that works.

Your goal is to build a database that can survive failure, recover correctly and protect valuable information. 🚀
