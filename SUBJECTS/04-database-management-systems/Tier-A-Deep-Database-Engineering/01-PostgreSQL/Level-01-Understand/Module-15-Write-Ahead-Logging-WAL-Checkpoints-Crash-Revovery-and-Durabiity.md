# PostgreSQL L1 — Module 15: Write-Ahead Logging (WAL), Checkpoints, Crash Recovery and Durability ⚡

> **Tier:** A — Deep Engineering  
> **Mastery level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous module:** Module 14 — Locking Architecture, Lock Modes, Deadlocks and Concurrency Diagnostics  
> **Next module:** Module 16 — PostgreSQL MVCC Maintenance, VACUUM, ANALYZE and Autovacuum Engineering

---

# 🎯 1. Learning Mission — The Day the Database Lost Power

Imagine tum ek online banking application's database engineer ho. 🏦

A customer transfers ₹5,000 from Account A to Account B.

The database processes the transaction:

```text
ACCOUNT A = ₹20,000
ACCOUNT B = ₹10,000

TRANSFER = ₹5,000

ACCOUNT A = ₹15,000
ACCOUNT B = ₹15,000
```

PostgreSQL successfully commits the transaction. ✅

The application receives a successful response. 📩

But suddenly...

**BOOM! ⚡**

The server loses power.

The database process stops.

The operating system shuts down unexpectedly.

When the server starts again, an important question appears:

**How does PostgreSQL know which transactions were committed before the crash?** 🤔

It must distinguish between:

- Changes that were committed successfully. ✅
- Changes that were not committed. ❌
- Changes that may have reached data files only partially. ⚠️
- Changes that must be recovered before the database becomes available. 🔧

Without a reliable recovery mechanism, a database could lose committed transactions or expose inconsistent data after a crash.

This is where PostgreSQL's **Write-Ahead Logging (WAL)** becomes essential. 🛡️

## 1.1 Learning Targets

By the end of this module, you should be able to:

1. Explain why databases need crash recovery. 🧠
2. Define Write-Ahead Logging. 📝
3. Explain the WAL-before-data rule. 🔐
4. Understand WAL records and WAL segments. 📦
5. Explain how PostgreSQL commits transactions using WAL. ✅
6. Understand checkpoints and their purpose. 🎯
7. Explain crash recovery at a conceptual level. 🔄
8. Understand redo and recovery concepts. 🛠️
9. Locate and inspect PostgreSQL WAL information. 🔍
10. Understand full-page images. 🖼️
11. Explain WAL retention and disk-space concerns. 💾
12. Connect WAL to ACID durability. 🛡️

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Let's connect our previous learning before entering WAL. 🔗

| Previous module | What we learned | Connection to WAL |
|---|---|---|
| Module 09 | Constraints and integrity | Recovered data must preserve database integrity |
| Module 10 | Transactions and ACID | WAL helps implement durability |
| Module 11 | MVCC and concurrency | WAL records support recovery of database changes |
| Module 12 | Serializability and schedules | Correct transaction outcomes must survive recovery |
| Module 13 | Isolation anomalies | Recovery must not expose partially committed transactions |
| Module 14 | Locking | Locks coordinate transactions; WAL protects recovery |

Remember these three separate responsibilities:

- **Locks:** Coordinate conflicting operations. 🔐
- **MVCC:** Determine which row versions transactions can see. 👁️
- **WAL:** Help recover database changes after failures. ⚡

They work together, but they are not interchangeable.

---

# 🧩 3. What Is Database Crash Recovery?

First, understand the problem.

A database stores information on persistent storage, usually SSDs or HDDs.

But database operations are performed using memory, CPU instructions and storage I/O.

These components do not all behave in the same way.

## 3.1 Memory vs Persistent Storage

Imagine your database has this architecture:

```text
              APPLICATION
                   |
                   v
             POSTGRESQL
                   |
          +--------+--------+
          |                 |
          v                 v
     MAIN MEMORY       PERSISTENT STORAGE
          |                 |
          v                 v
    Shared Buffers       Data Files
          |                 |
          v                 v
    Modified Pages       Stored Pages
```

When PostgreSQL modifies a row, it does not necessarily write the corresponding data page to the database files immediately.

The modified page can remain in shared memory for some time.

This creates a problem.

### Imagine This Situation

1. PostgreSQL reads a data page into memory. 📖
2. A transaction modifies a row. ✏️
3. The corresponding memory page becomes dirty. 📝
4. PostgreSQL has not yet written that data page to persistent storage. ⏳
5. The computer suddenly loses power. ⚡

What happens to the modification?

If PostgreSQL had no recovery mechanism, the change could disappear.

This is one reason databases need logging.

---

# 📝 4. What Is Write-Ahead Logging?

**Write-Ahead Logging (WAL) is a database recovery technique in which information describing changes is written to a log before the corresponding modified data pages are written to their normal data files.**

Let's simplify that.

Imagine you are maintaining a school accounting register.

Whenever a student pays fees, you first write the transaction in a permanent journal.

Later, you update the main account register.

If the main register is damaged, the journal helps you reconstruct the missing changes.

The WAL system follows a similar principle.

## 4.1 The Central Rule

### WAL-Before-Data Rule

**PostgreSQL must ensure that the relevant WAL information is safely written to persistent storage before a modified data page is written to persistent storage.**

Visualise it:

```text
          TRANSACTION MODIFIES DATA
                    |
                    v
            DATABASE PAGE CHANGES
                    |
                    v
              WAL RECORD CREATED
                    |
                    v
             WAL WRITTEN FIRST
                    |
                    v
         WAL DURABLY FLUSHED AS REQUIRED
                    |
                    v
        DATA PAGE CAN BE WRITTEN LATER
```

This is the most important idea in this module.

### Why Does This Rule Matter?

Suppose the database data page reaches storage, but the corresponding WAL information does not.

A crash could leave PostgreSQL without the necessary recovery information.

The WAL-before-data rule prevents this unsafe ordering.

It ensures the recovery log is ahead of the data pages it describes.

---

# 🧠 5. WAL Is Not a Second Copy of the Database

This is a very important distinction.

A beginner may imagine that PostgreSQL stores two complete copies:

```text
COPY A = DATABASE
COPY B = WAL
```

That is not the correct mental model.

WAL is a sequential log of database changes and related recovery information.

It contains records that PostgreSQL can use to redo operations during recovery.

It is not simply another complete database file.

## 5.1 Data Files vs WAL

| Property | Database data files | WAL |
|---|---|---|
| Main purpose | Store database pages | Record changes for recovery |
| Organisation | Database relations and pages | Sequential log records |
| Typical writing pattern | Pages may be written at different times | Log records are appended in sequence |
| Recovery role | Current stored database state | Supports redo after failures |
| Main storage location | PostgreSQL data directory | `pg_wal` directory |

### Remember This

Data files contain database pages.

WAL contains recovery information describing changes.

Both are essential to PostgreSQL's durability architecture.

---

# 🏗️ 6. PostgreSQL WAL Architecture

Let's understand the major components.

```text
                 CLIENT TRANSACTION
                         |
                         v
                  SQL EXECUTION
                         |
                         v
                 DATA MODIFICATION
                         |
             +-----------+-----------+
             |                       |
             v                       v
        SHARED BUFFERS          WAL RECORDS
             |                       |
             v                       v
        DIRTY PAGES              WAL BUFFERS
             |                       |
             |                       v
             |                  WAL WRITER /
             |                 BACKEND FLUSH
             |                       |
             |                       v
             |                  WAL SEGMENTS
             |                       |
             |                       v
             |                 PERSISTENT STORAGE
             |                       |
             +-----------------------+
                         |
                         v
                   CHECKPOINTS
                         |
                         v
                 CRASH RECOVERY
```

This is a conceptual diagram rather than a complete internal process diagram.

Let's understand the main components individually.

## 6.1 Shared Buffers

Shared buffers are PostgreSQL's main shared-memory cache for database pages.

When PostgreSQL reads or modifies table and index pages, these pages are commonly managed through shared buffers.

A modified page is called a **dirty page**.

A dirty page is not necessarily written to disk immediately.

## 6.2 WAL Records

WAL records describe database changes and recovery-related information.

For example, an UPDATE operation may generate WAL information describing the relevant changes to a database page.

WAL records are generated by PostgreSQL's storage and transaction machinery.

You should not assume that every SQL statement corresponds to exactly one WAL record.

A single SQL statement can generate multiple records, and some operations may generate different kinds of WAL information.

## 6.3 WAL Buffers

WAL records are first assembled and buffered in memory.

PostgreSQL maintains WAL buffers to temporarily hold WAL information before it is written out.

The configuration parameter:

```sql
SHOW wal_buffers;
```

shows the configured WAL buffer size.

## 6.4 WAL Writer

PostgreSQL has a background process called the WAL writer.

It writes WAL buffers to WAL files.

However, transaction commits can also trigger WAL flushing directly through backend processes.

Do not assume the WAL writer alone is responsible for every commit flush.

## 6.5 WAL Segments

WAL is stored in segment files inside the PostgreSQL `pg_wal` directory.

A segment is a fixed-size file used to store a portion of the WAL stream.

The default segment size is commonly 16 MB, but the segment size is determined when PostgreSQL is built and can vary.

You should inspect your own installation rather than assuming every PostgreSQL build uses the same value.

---

# 📦 7. Understanding WAL Records and Log Sequence Numbers

Now let's explore two important terms:

- WAL record.
- Log Sequence Number (LSN).

## 7.1 What Is a WAL Record?

A WAL record is a unit of information in the write-ahead log.

It contains information necessary for PostgreSQL's recovery and other WAL-related operations.

Different database operations can generate different kinds of WAL records.

For example:

- Heap-page changes.
- Index-page changes.
- Transaction commit information.
- Transaction abort information.
- Checkpoint-related information.
- Other storage and recovery operations.

Do not assume that every WAL record contains a complete copy of an entire row.

The exact contents depend on the operation and PostgreSQL's internal implementation.

## 7.2 What Is an LSN?

An **LSN (Log Sequence Number)** identifies a position in the WAL stream.

Think of it as an address in a long sequential journal.

```text
WAL STREAM
-------------------------------------------------

LSN 0/00001000  -> WAL RECORD A
LSN 0/000010A0  -> WAL RECORD B
LSN 0/00001140  -> WAL RECORD C
LSN 0/00001200  -> WAL RECORD D
LSN 0/00001300  -> WAL RECORD E

-------------------------------------------------
```

The values above are illustrative.

LSNs are represented using PostgreSQL's hexadecimal notation.

An LSN helps PostgreSQL identify positions in the WAL stream.

## 7.3 Why Are LSNs Important?

LSNs are useful for:

- Tracking WAL progress.
- Understanding checkpoint positions.
- Replication progress.
- Recovery.
- Monitoring WAL generation.
- Investigating database behaviour.

Inspect the current WAL position:

```sql
SELECT pg_current_wal_lsn();
```

This returns the current WAL insertion position.

Inspect the last WAL location flushed to storage:

```sql
SELECT pg_current_wal_flush_lsn();
```

These positions help you understand the relationship between WAL generation and flushing.

---

# 💳 8. How PostgreSQL Commits a Transaction Using WAL

This is the most important practical section.

Let's imagine a banking transaction.

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 5000
WHERE account_id = 102;

COMMIT;
```

What happens conceptually?

## 8.1 Step-by-Step Transaction Journey

### Step 1 — Begin Transaction

The application sends:

```sql
BEGIN;
```

PostgreSQL begins transaction processing.

### Step 2 — Modify Database Pages

The transaction updates the relevant account rows.

The corresponding database pages are modified in shared buffers.

Those pages become dirty.

### Step 3 — Generate WAL Records

PostgreSQL generates WAL records describing the necessary changes.

The records are placed into the WAL stream.

### Step 4 — Generate Commit Information

When the application requests:

```sql
COMMIT;
```

PostgreSQL processes the commit.

A commit record is generated in WAL.

### Step 5 — Flush WAL as Required

Under the normal durable-commit configuration, PostgreSQL ensures that WAL containing the transaction's commit record is flushed to persistent storage before reporting successful commit.

This is the critical durability guarantee.

### Step 6 — Return Success

PostgreSQL reports successful commit to the client.

The modified table pages do not all need to have been written to their final data-file locations before the transaction can commit successfully.

### Step 7 — Write Dirty Pages Later

Background processes and other database activity can write modified data pages to their normal storage locations later.

This is safe because the WAL information needed for recovery has already been persisted as required.

## 8.2 Visualising the Commit

```text
APPLICATION
    |
    v
BEGIN
    |
    v
UPDATE ROWS
    |
    v
DIRTY PAGES IN MEMORY
    |
    v
WAL RECORDS GENERATED
    |
    v
COMMIT REQUEST
    |
    v
COMMIT RECORD GENERATED
    |
    v
WAL FLUSHED AS REQUIRED
    |
    v
SUCCESS RETURNED TO CLIENT
    |
    v
DATA PAGES WRITTEN LATER
```

### Important Concept

A successful durable commit does not require every modified table page to have already been written to its final data-file location.

That is one of the major benefits of WAL.

---

# 🛡️ 9. WAL and the ACID Durability Property

Remember ACID from Module 10.

| Property | Meaning |
|---|---|
| Atomicity | A transaction happens completely or not at all |
| Consistency | Database rules remain satisfied |
| Isolation | Concurrent transactions are coordinated |
| Durability | Committed changes survive failures covered by the durability guarantees |

WAL is central to PostgreSQL's crash-recovery and durability mechanism.

## 9.1 What Does Durability Mean?

Suppose:

1. A transaction commits successfully.
2. PostgreSQL confirms the commit.
3. The machine loses power.
4. PostgreSQL restarts.

Under the normal durable-commit configuration and assuming the storage system honours the required flush guarantees, PostgreSQL can recover the committed transaction.

That is the practical meaning of durability.

## 9.2 Important Configuration: synchronous_commit

Inspect:

```sql
SHOW synchronous_commit;
```

Normally, this setting is enabled.

With the usual `synchronous_commit = on` behaviour for local commits, PostgreSQL waits for the relevant WAL to be flushed to durable storage before reporting commit success.

If it is disabled, PostgreSQL may report success before the transaction's WAL is durably flushed.

This can improve performance, but recently acknowledged transactions may be lost after a crash.

### Important Warning

Disabling synchronous commit does not mean PostgreSQL abandons WAL.

It changes the timing of the durability acknowledgement.

The exact behaviour also depends on replication configuration when synchronous replication is involved.

---

# 🎯 10. What Is a Checkpoint?

Now imagine the WAL journal grows continuously.

PostgreSQL keeps generating new WAL records.

At some point, it needs a recovery reference point.

That is where checkpoints become important.

**A checkpoint is a process that establishes a recovery point by ensuring that required dirty data pages have been written to storage and recording the corresponding checkpoint information in WAL.**

Let's simplify.

Imagine you are maintaining a huge notebook.

You write every change in a journal.

Instead of replaying the entire journal from the beginning after every failure, you periodically create a reliable checkpoint.

The checkpoint helps recovery start from a more recent position.

## 10.1 Why Are Checkpoints Needed?

Without checkpoints, crash recovery might need to process a much longer WAL history.

Checkpoints help bound the amount of WAL that normally needs to be considered for crash recovery.

They also participate in WAL recycling and retention decisions.

## 10.2 Checkpoint Visualisation

```text
WAL STREAM
---------------------------------------------------

WAL A ---- WAL B ---- WAL C ---- WAL D ---- WAL E
                       |
                       v
                  CHECKPOINT
                       |
                       v
            REQUIRED DIRTY PAGES
              WRITTEN TO STORAGE

---------------------------------------------------
```

This is a simplified conceptual diagram.

A checkpoint is not merely a marker inserted into a log.

It is associated with database page-writing and recovery coordination.

## 10.3 What Happens During a Checkpoint?

At a high level:

1. PostgreSQL establishes checkpoint-related WAL information.
2. It ensures required dirty buffers are written to data files.
3. It records checkpoint completion information.
4. It updates the checkpoint state used during recovery.

The exact internal sequence involves coordination among PostgreSQL processes and storage operations.

---

# ⏱️ 11. Checkpoint Frequency and Performance

PostgreSQL has configuration parameters that influence checkpoint behaviour.

Inspect them:

```sql
SHOW checkpoint_timeout;
SHOW max_wal_size;
SHOW checkpoint_completion_target;
```

## 11.1 checkpoint_timeout

Controls the maximum time between automatic checkpoints under normal operation.

It is not the only reason a checkpoint may occur.

WAL volume can also trigger checkpoint activity.

## 11.2 max_wal_size

This parameter influences when PostgreSQL requests a checkpoint based on WAL accumulation.

It is not a strict upper bound on total WAL disk usage.

Actual disk usage can exceed it due to factors such as replication slots, archiving delays and other retention requirements.

## 11.3 checkpoint_completion_target

Controls how PostgreSQL spreads checkpoint writing over the checkpoint interval.

The objective is to avoid concentrating too much write activity into a very short period.

## 11.4 Why Can Checkpoints Affect Performance?

Imagine a database suddenly writes a large number of dirty pages.

This can create storage pressure.

Potential consequences include:

- Increased disk I/O.
- Higher query latency.
- Storage contention.
- Performance fluctuations.
- More write activity during checkpoint periods.

PostgreSQL uses checkpoint tuning and background writing to manage this workload.

Do not tune these parameters blindly.

First measure the workload and inspect checkpoint behaviour.

---

# ⚡ 12. Crash Recovery — What Happens After a Database Crash?

Now comes the central question.

The computer has restarted.

PostgreSQL starts.

How does it restore the database to a consistent state?

The answer is crash recovery using WAL.

## 12.1 The Recovery Journey

```text
             DATABASE SERVER CRASH
                       |
                       v
              POSTGRESQL RESTARTS
                       |
                       v
              READ RECOVERY STATE
                       |
                       v
              IDENTIFY WAL POSITION
                       |
                       v
              READ REQUIRED WAL
                       |
                       v
             REPLAY REQUIRED CHANGES
                       |
                       v
             RESTORE CONSISTENCY
                       |
                       v
              DATABASE AVAILABLE
```

This is a conceptual overview.

The actual recovery implementation includes detailed rules for checkpoints, record validity, transaction state, page consistency and other internal metadata.

## 12.2 Why Does PostgreSQL Replay WAL?

Imagine a committed transaction generated WAL records.

The transaction committed successfully.

However, its modified data page had not yet been written to the normal data file when the crash happened.

After restart, PostgreSQL needs to reproduce the necessary changes.

It uses WAL records to redo changes.

This is called **redo recovery**.

## 12.3 What About an Uncommitted Transaction?

Imagine another transaction modified data but crashed before committing.

Its changes may have reached some database pages.

PostgreSQL must ensure that an incomplete transaction is not treated as committed.

MVCC and transaction-status mechanisms help PostgreSQL determine which changes are visible after recovery.

A key conceptual distinction:

- WAL replay restores physical database changes.
- Transaction visibility rules determine whether changes from a transaction should be visible.

Do not assume that replaying a WAL record automatically means the transaction is committed.

---

# 🔁 13. Redo and Undo — An Important Database Concept

In database recovery theory, two familiar terms are:

- Redo.
- Undo.

## 13.1 Redo

Redo means repeating changes recorded in the recovery log.

Example:

```text
BEFORE CRASH

WAL says:
Account 101 balance changed to 15000.

Data page:
Still contains old balance.

AFTER RECOVERY

PostgreSQL replays the required change.
```

Redo helps reconstruct changes that were not fully reflected in the data files before the crash.

## 13.2 Undo

Undo means reversing changes from incomplete transactions.

Some database systems use explicit undo logging.

PostgreSQL's recovery architecture is different.

PostgreSQL uses WAL-based redo recovery and MVCC transaction visibility rather than a traditional general-purpose undo-log architecture that reverses every uncommitted page modification during crash recovery.

This is an important distinction.

### How Does PostgreSQL Handle Incomplete Transactions?

PostgreSQL can replay WAL records even when the associated transaction did not commit.

However, transaction-status information ensures that incomplete transaction changes are not treated as committed and visible.

Obsolete tuple versions can subsequently be cleaned up through VACUUM.

We will study that process in Module 16.

---

# 🧱 14. Full-Page Images — Protecting Against Partial Page Writes

Now let's explore a more advanced but important concept.

Imagine a PostgreSQL data page is 8 KB.

PostgreSQL wants to write the page to storage.

But suddenly, the system loses power during the write.

What if only part of the page reaches storage?

This is called a partial page write or torn-page problem.

The result may be a page containing a mixture of old and new data.

That is dangerous.

## 14.1 What Is a Full-Page Image?

PostgreSQL can record a full-page image (FPI) of a data page in WAL.

A full-page image provides a complete page image that recovery can use when necessary.

This helps protect against torn-page corruption during recovery.

## 14.2 When Are Full-Page Images Generated?

With the normal `full_page_writes` setting enabled, PostgreSQL generally emits a full-page image the first time a page is modified after a checkpoint.

The exact behaviour depends on page and WAL implementation details.

Inspect:

```sql
SHOW full_page_writes;
```

Normally, this setting is enabled.

## 14.3 Why Is It Important?

```text
NORMAL PAGE
     |
     v
DATABASE PAGE MODIFIED
     |
     v
CHECKPOINT OCCURS
     |
     v
PAGE MODIFIED AGAIN
     |
     v
FULL-PAGE IMAGE MAY BE WRITTEN TO WAL
     |
     v
RECOVERY CAN RESTORE A COMPLETE PAGE IMAGE
```

The full-page image helps recovery establish a valid page before applying later WAL changes.

### Important Distinction

An FPI is not a complete backup of the database.

It is recovery information for a particular page at a particular point in the WAL stream.

---

# 💾 15. WAL Segments and the pg_wal Directory

Now let's inspect where PostgreSQL stores WAL files.

Inside the PostgreSQL data directory, you will find:

```text
PGDATA/
│
├── base/
├── global/
├── pg_commit_ts/
├── pg_multixact/
├── pg_subtrans/
├── pg_tblspc/
├── pg_twophase/
├── pg_wal/
├── pg_xact/
└── postgresql.conf
```

The exact directory contents can vary by PostgreSQL version and configuration.

The important directory for this module is:

```text
pg_wal/
```

It contains WAL segment files and related WAL storage information.

## 15.1 Why Are WAL Segments Needed?

The WAL stream can grow very large.

Instead of storing everything in one unlimited file, PostgreSQL organises WAL into segments.

Conceptually:

```text
pg_wal/
│
├── 000000010000000000000001
├── 000000010000000000000002
├── 000000010000000000000003
└── ...
```

The names are illustrative.

Each segment represents a portion of the WAL stream.

## 15.2 WAL Segment Size

A common default segment size is 16 MB.

However, segment size is a build-time property and can vary.

You can inspect it with:

```sql
SELECT pg_size_bytes(current_setting('wal_segment_size'));
```

## 15.3 Can We Delete WAL Files Manually?

**No. Never manually delete PostgreSQL WAL files from `pg_wal` while the server is managing that data directory.** 🚨

WAL files may be required for:

- Crash recovery.
- Replication.
- Archiving.
- Recovery points.
- Replication slots.

Manual deletion can make the database unrecoverable or break replication.

Use PostgreSQL's supported management mechanisms instead.

---

# 📊 16. Monitoring WAL Generation

Database engineers need to monitor how quickly WAL is being generated.

A workload that generates large amounts of WAL can affect:

- Storage consumption.
- Replication lag.
- Archiving.
- Checkpoint frequency.
- Backup requirements.
- Recovery time.

## 16.1 Current WAL Position

```sql
SELECT pg_current_wal_lsn();
```

This reports the current WAL insertion position.

## 16.2 Current WAL Flush Position

```sql
SELECT pg_current_wal_flush_lsn();
```

This reports the WAL flush position.

## 16.3 WAL Statistics

Inspect:

```sql
SELECT *
FROM pg_stat_wal;
```

This statistics view provides WAL-related counters.

Depending on PostgreSQL version, it includes information such as:

- WAL records.
- WAL full-page images.
- WAL bytes.
- WAL buffers full.
- WAL write activity.
- WAL sync activity.
- Write and sync timing when the relevant tracking is enabled.

Do not assume the exact columns are identical across every PostgreSQL release.

## 16.4 Inspect the WAL Directory

On Linux, after identifying the correct PostgreSQL data directory:

```bash
sudo du -sh /var/lib/postgres/data/pg_wal
```

The path is installation-dependent.

Do not assume that every Linux distribution stores PostgreSQL data in the same directory.

On Windows, locate the actual data directory from the PostgreSQL service configuration or server settings before inspecting its `pg_wal` folder.

---

# 🔬 17. Reading WAL Records with pg_waldump

PostgreSQL provides a utility called:

```text
pg_waldump
```

It can inspect and display WAL records.

This is useful for understanding how database operations generate WAL information.

It is an advanced diagnostic and learning tool.

## 17.1 Locate the Tool

On Linux:

```bash
which pg_waldump
```

On Windows, look inside the PostgreSQL installation's `bin` directory.

## 17.2 Inspect WAL Information

The utility can be run against WAL files or a WAL directory, depending on the command options and available files.

For example:

```bash
pg_waldump --help
```

Read the help output for your installed version before choosing the relevant options.

## 17.3 What Can You Learn?

You may encounter information about:

- Resource managers.
- WAL record types.
- Transaction IDs.
- Relation identifiers.
- Block references.
- Record positions.
- Full-page images.

### Important Safety Rule

Do not experiment by modifying WAL files.

Use the utility only to inspect WAL information.

Also remember that WAL decoding is an implementation-level activity; its output is not a replacement for logical database auditing.

---

# 🧪 18. Practical Laboratory — Observe WAL Generation

Now let's perform an experiment.

We will create a table, insert data and inspect WAL positions.

## 18.1 Create a Laboratory Database

```sql
CREATE DATABASE wal_lab;
```

Connect to it:

```sql
\c wal_lab
```

## 18.2 Create a Table

```sql
CREATE TABLE wal_students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    marks INTEGER NOT NULL
);
```

## 18.3 Record the Current WAL Position

```sql
SELECT pg_current_wal_lsn();
```

Record the result.

## 18.4 Insert Some Data

```sql
INSERT INTO wal_students
VALUES
(1, 'Aman', 85),
(2, 'Riya', 92),
(3, 'Arjun', 78);
```

## 18.5 Inspect the WAL Position Again

```sql
SELECT pg_current_wal_lsn();
```

Compare the two positions.

The WAL stream should have advanced because the database generated WAL records.

Do not expect a fixed amount of WAL for every INSERT.

The amount depends on the operation, indexes, page state, configuration and other implementation details.

## 18.6 Update a Row

```sql
UPDATE wal_students
SET marks = 95
WHERE student_id = 2;
```

Inspect the WAL position again:

```sql
SELECT pg_current_wal_lsn();
```

Observe the change.

## 18.7 Inspect WAL Statistics

```sql
SELECT
    wal_records,
    wal_fpi,
    wal_bytes,
    wal_buffers_full
FROM pg_stat_wal;
```

Take a snapshot of the statistics.

Run additional insert and update operations.

Inspect the statistics again.

Remember that `pg_stat_wal` contains cumulative statistics, so other database activity can also contribute to the counters.

---

# 🔥 19. Practical Laboratory — Understand Checkpoints

Let's inspect checkpoint-related configuration.

```sql
SHOW checkpoint_timeout;
SHOW max_wal_size;
SHOW checkpoint_completion_target;
```

Now inspect checkpoint statistics:

```sql
SELECT *
FROM pg_stat_checkpointer;
```

The exact statistics columns depend on the installed PostgreSQL version.

On versions where the checkpointer statistics are exposed through this view, you can examine checkpoint activity and related information.

## 19.1 What Should You Observe?

Look for:

- Number of requested checkpoints.
- Number of timed checkpoints.
- Checkpoint write activity.
- Checkpoint synchronization activity.
- Checkpoint timing.

Do not force frequent checkpoints on a production system just to observe their behaviour.

For learning, use a disposable database environment.

---

# 🧯 20. What Happens When the Server Crashes?

This section requires an important safety distinction.

A crash-recovery exercise should use an isolated, disposable PostgreSQL environment.

Do not intentionally terminate your primary database server or damage your actual data directory for this experiment.

## 20.1 Conceptual Crash Scenario

Suppose:

1. A transaction modifies a table.
2. PostgreSQL generates WAL.
3. The transaction commits successfully.
4. Its data page has not yet been written to the normal data file.
5. The server crashes.

When PostgreSQL restarts, it reads recovery information and replays the required WAL changes.

The committed transaction's effects can therefore be recovered.

## 20.2 What About an Incomplete Transaction?

Suppose another transaction modifies data but crashes before committing.

Recovery may replay WAL records generated by that transaction.

However, transaction-status and MVCC visibility mechanisms ensure that its incomplete changes are not treated as committed data.

This is why WAL replay and transaction visibility must be understood separately.

## 20.3 What Should You Never Do?

Never:

- Delete files from `pg_wal`.
- Modify files inside the PostgreSQL data directory manually.
- Run `initdb` over an existing valuable cluster.
- Test crash recovery on your primary database.
- Assume that copying a live data directory with ordinary file-copy commands creates a valid backup.

---

# 🔄 21. WAL, Checkpoints and Backups — How Are They Connected?

WAL is also important for backup and point-in-time recovery.

Let's understand the relationship.

## 21.1 What Is a Backup?

A backup is a copy of database data that can be used to restore the database after data loss or corruption.

PostgreSQL supports different backup approaches.

For example:

- Logical backups using `pg_dump`.
- Physical backups using supported physical backup procedures.
- Continuous archiving of WAL for point-in-time recovery.

## 21.2 What Is Continuous WAL Archiving?

PostgreSQL can archive completed WAL segments to another storage location.

This can help recover the database to a particular point in time when combined with a suitable base backup.

Conceptually:

```text
             BASE BACKUP
                  |
                  v
          INITIAL DATABASE STATE
                  |
                  v
             WAL ARCHIVING
                  |
          +-------+-------+
          |       |       |
          v       v       v
        WAL A   WAL B   WAL C
          |       |       |
          +-------+-------+
                  |
                  v
           RECOVERY PROCESS
                  |
                  v
          TARGET RECOVERY TIME
```

This is the foundation of point-in-time recovery.

## 21.3 What Is Point-in-Time Recovery?

Point-in-time recovery (PITR) allows a database to be restored to a selected point in time using a base backup and the necessary archived WAL.

For example:

A developer accidentally deletes important records at 2:30 PM.

If the system has an appropriate base backup and a complete archived WAL chain, the database may be restored to a point before the accidental deletion.

This is a powerful operational capability.

### Important Distinction

WAL alone is not a complete replacement for a base backup.

A suitable base backup and the required WAL history are needed for this recovery strategy.

---

# 📡 22. WAL and Replication

WAL is not only used for crash recovery.

It is also central to PostgreSQL physical replication.

## 22.1 What Is Replication?

Replication means maintaining another database instance with changes from a primary database.

For example:

```text
               PRIMARY DATABASE
                       |
                       v
                   WAL STREAM
                       |
             +---------+---------+
             |                   |
             v                   v
         STANDBY A           STANDBY B
             |                   |
             v                   v
         REPLICA COPY        REPLICA COPY
```

In physical streaming replication, WAL changes from the primary are transmitted to standby servers.

The standby replays WAL to maintain a corresponding physical database state.

## 22.2 Why Is WAL Important?

WAL allows PostgreSQL to communicate database changes efficiently without sending every complete table to the standby after every transaction.

It is a sequential stream of recovery information.

## 22.3 Replication Lag

A standby may not have replayed all WAL generated by the primary.

This creates replication lag.

An engineer must distinguish:

- WAL generated on the primary.
- WAL written or flushed.
- WAL received by the standby.
- WAL replayed by the standby.

These positions are related but not identical.

We will study replication more deeply in a later engineering level.

---

# ⚠️ 23. WAL Retention and Disk-Space Problems

WAL files consume disk space.

If PostgreSQL cannot recycle or remove old WAL segments when appropriate, disk usage can grow significantly.

## 23.1 Common Causes

- Replication slots retaining WAL.
- Standby servers falling behind.
- WAL archiving failures.
- Long-running replication requirements.
- Backup processes not completing.
- Excessive WAL generation.
- Misconfigured retention policies.

## 23.2 Why Are Replication Slots Important?

A replication slot can retain WAL needed by a consumer.

This prevents PostgreSQL from recycling WAL that the consumer has not yet received.

However, if a consumer stops working, retained WAL can accumulate.

## 23.3 What Happens If pg_wal Fills the Disk?

Possible consequences include:

- Transactions failing.
- Database operations becoming unavailable.
- Replication problems.
- Checkpoint-related pressure.
- Storage exhaustion.
- Database downtime.

This is a serious production incident.

## 23.4 Engineering Response

A database engineer should:

1. Check available disk space.
2. Inspect WAL directory usage.
3. Check replication slots.
4. Inspect WAL archiving status.
5. Investigate standby lag.
6. Identify the source of WAL retention.
7. Correct the underlying issue.
8. Never manually delete active WAL files.

Useful inspection commands include:

```sql
SELECT *
FROM pg_replication_slots;
```

And:

```sql
SELECT *
FROM pg_stat_archiver;
```

These views provide information about replication slots and WAL archiving.

---

# 🧠 24. Important WAL Configuration Parameters

Here is a practical configuration reference.

| Parameter | Purpose |
|---|---|
| `wal_level` | Controls the amount of information written to WAL for features such as replication |
| `wal_buffers` | Memory allocated for WAL buffering |
| `synchronous_commit` | Controls commit acknowledgement relative to WAL durability |
| `full_page_writes` | Controls full-page image protection |
| `checkpoint_timeout` | Maximum time between automatic checkpoints under normal operation |
| `max_wal_size` | Influences checkpoint triggering based on WAL volume |
| `min_wal_size` | Minimum WAL storage PostgreSQL aims to keep available for reuse |
| `checkpoint_completion_target` | Controls how checkpoint writing is spread over time |
| `archive_mode` | Enables WAL archiving |
| `archive_command` | Command used to archive completed WAL segments |
| `wal_keep_size` | Minimum WAL retention for standby needs, subject to other retention mechanisms |
| `max_slot_wal_keep_size` | Limits WAL retention attributable to replication slots when configured |

Inspect important settings:

```sql
SHOW wal_level;
SHOW wal_buffers;
SHOW synchronous_commit;
SHOW full_page_writes;
SHOW checkpoint_timeout;
SHOW max_wal_size;
SHOW archive_mode;
```

Some settings require a server restart, while others can be changed through reload or session-level configuration.

Always check the setting's context and documentation for your PostgreSQL version before modifying it.

---

# 🏢 25. Industry Case Study — E-Commerce Order Durability

Imagine an e-commerce platform processes 10,000 orders per hour.

A customer places an order.

The database transaction:

1. Creates the order.
2. Updates inventory.
3. Creates a payment-attempt record.
4. Commits the transaction.

Now imagine the server crashes immediately after the commit acknowledgement.

What should happen after recovery?

The committed database changes must remain available.

## 25.1 Where Does WAL Help?

WAL protects the database's ability to recover the committed database changes.

The relevant commit record is persisted according to the configured durability behaviour.

If the modified data pages were not written before the crash, recovery can replay the required WAL.

## 25.2 What Does WAL Not Guarantee?

WAL does not automatically guarantee that an external payment provider has completed the payment.

It does not automatically guarantee that an email has been sent.

It does not automatically guarantee that a third-party shipping API has received an order.

Those operations require application-level reliability patterns.

For example:

- Transactional outbox.
- Idempotency keys.
- Retry mechanisms.
- Reconciliation.
- Durable workflow state.

A reliable distributed application combines database durability with correct external-system coordination.

---

# 🧰 26. Common WAL Misunderstandings

| Misunderstanding | Correct understanding |
|---|---|
| WAL is a second complete database copy | WAL is a sequential recovery log |
| Every data page is written during COMMIT | Modified data pages can be written later |
| WAL writer alone flushes every commit | Backends can also perform WAL flushes |
| Checkpoint means backup | A checkpoint is a recovery and page-writing mechanism |
| WAL replay means every transaction committed | Transaction visibility and commit state matter |
| WAL alone can restore an empty database | PITR requires a suitable base backup and WAL history |
| Deleting old WAL manually is safe | PostgreSQL must manage WAL retention |
| `max_wal_size` is an absolute disk limit | Actual WAL usage can exceed it |
| Full-page images are full database backups | They protect individual pages in recovery contexts |
| Disabling synchronous commit removes WAL | It changes commit durability acknowledgement timing |

---

# 🧪 27. Independent Engineering Laboratory

Now it's your turn to become the database recovery engineer. 🧑‍💻

## Lab A — WAL Position Investigation

1. Create a disposable database.
2. Create a table.
3. Record `pg_current_wal_lsn()`.
4. Insert several rows.
5. Record the LSN again.
6. Update a row.
7. Record the LSN again.
8. Explain why WAL position advanced.

**Deliverable:** A short report showing the observations and your explanation.

## Lab B — WAL Statistics

1. Query `pg_stat_wal`.
2. Record the counters.
3. Insert a large number of rows in a controlled experiment.
4. Query the statistics again.
5. Compare WAL records, bytes and full-page images.
6. Explain why the counters may not correspond only to your experiment.

**Deliverable:** A before-and-after statistics comparison.

## Lab C — Checkpoint Investigation

1. Inspect `checkpoint_timeout`.
2. Inspect `max_wal_size`.
3. Inspect `checkpoint_completion_target`.
4. Query checkpoint statistics.
5. Explain the relationship between WAL generation and checkpoints.

**Deliverable:** A checkpoint architecture explanation.

## Lab D — WAL Segment Inspection

1. Locate the PostgreSQL data directory.
2. Locate its `pg_wal` directory.
3. Inspect the segment files.
4. Identify the segment size using PostgreSQL settings.
5. Use `pg_waldump --help`.
6. Explain the difference between a WAL record and a WAL segment.

**Deliverable:** A short WAL storage report.

## Lab E — Crash Recovery Theory

1. Draw a transaction that commits.
2. Show its WAL generation.
3. Show its commit record.
4. Show the possibility that its data page has not yet been written.
5. Introduce a crash.
6. Draw recovery using WAL replay.
7. Explain why the committed transaction can survive.

**Deliverable:** A labelled crash-recovery diagram.

## Lab F — WAL Retention Investigation

1. Inspect `pg_replication_slots`.
2. Inspect `pg_stat_archiver`.
3. Inspect `pg_wal` disk usage.
4. Explain how a stalled replication slot can retain WAL.
5. Write a safe investigation plan.

**Deliverable:** A simulated WAL disk-pressure incident report.

---

# 🎓 28. AKTU Semester Examination Preparation

These are the important theory concepts to remember. 📚

## Important Definitions

**1. Write-Ahead Logging**

A recovery technique in which log information is written to persistent storage before corresponding modified data pages are written to their normal data files.

**2. WAL Record**

A unit of information describing a database change or recovery-related event.

**3. Log Sequence Number**

An identifier representing a position in the WAL stream.

**4. WAL Segment**

A file containing a portion of the sequential WAL stream.

**5. Checkpoint**

A recovery coordination process that ensures required dirty pages are written and records checkpoint information in WAL.

**6. Crash Recovery**

The process of restoring a database to a consistent state after an unexpected failure.

**7. Redo**

Reapplying logged changes during recovery.

**8. Full-Page Image**

A WAL representation of a complete database page used to protect against partial page writes during recovery.

**9. Point-in-Time Recovery**

Restoring a database to a selected point in time using an appropriate base backup and WAL history.

**10. Durability**

The ACID property ensuring committed changes survive failures covered by the database's durability guarantees.

## Important Questions

1. Explain Write-Ahead Logging.
2. Explain the WAL-before-data rule.
3. Explain the architecture of PostgreSQL WAL.
4. Differentiate WAL records and WAL segments.
5. Explain the role of LSN.
6. Explain how PostgreSQL commits a transaction using WAL.
7. Explain the relationship between WAL and ACID durability.
8. What is a checkpoint and why is it needed?
9. Explain PostgreSQL crash recovery.
10. Differentiate redo and undo.
11. Explain full-page images.
12. Explain WAL archiving.
13. Explain point-in-time recovery.
14. Explain the role of WAL in physical replication.
15. Discuss WAL retention and disk-space problems.

## Diagram Practice

Practise drawing:

- WAL architecture.
- WAL-before-data sequence.
- Transaction commit using WAL.
- Checkpoint process.
- Crash-recovery process.
- Full-page image mechanism.
- WAL segment organisation.
- WAL archiving and PITR.
- WAL-based physical replication.

---

# 🧠 29. GATE Preparation — Conceptual Reasoning

Focus on these important reasoning patterns. 🎯

| Question pattern | Concept |
|---|---|
| Data page not written before crash | WAL can redo the change |
| Commit acknowledged under normal durable settings | Relevant commit WAL was flushed |
| WAL position increases | WAL stream advances |
| Checkpoint occurs | Required dirty-page writing and recovery coordination |
| Transaction crashes before commit | Its changes must not become committed-visible |
| Partial page write | Full-page image can help recovery |
| Standby needs changes | WAL streaming and replay |
| WAL files accumulate | Investigate retention and archiving |
| Database restored to an earlier time | Base backup plus WAL-based PITR |

### Question 1

What is the main purpose of the WAL-before-data rule?

**Answer:** It ensures that the recovery information is persisted before the corresponding modified data page is written to persistent storage.

### Question 2

Does PostgreSQL need to write every modified table page before acknowledging a normal durable COMMIT?

**Answer:** No, the required WAL durability is sufficient; modified data pages can be written later.

### Question 3

What does an LSN represent?

**Answer:** A position in the WAL stream.

### Question 4

Is a checkpoint the same as a database backup?

**Answer:** No, a checkpoint is part of database recovery coordination.

### Question 5

Can WAL alone restore an empty database to a previous state?

**Answer:** No, point-in-time recovery requires a suitable base backup and the necessary WAL history.

### Question 6

What is the purpose of a full-page image?

**Answer:** It helps recovery protect against partial page writes.

---

# 🏆 30. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Crash recovery | Explain why a database needs recovery |
| WAL fundamentals | Define WAL accurately |
| WAL-before-data | Explain the ordering guarantee |
| WAL architecture | Identify major components |
| WAL records | Explain their purpose |
| LSN | Read and interpret WAL positions |
| Commit process | Explain WAL-based commit durability |
| Checkpoints | Explain their purpose and operation |
| Redo recovery | Explain replay of logged changes |
| Transaction state | Distinguish replay from commit visibility |
| Full-page images | Explain their recovery role |
| WAL segments | Locate and understand segment files |
| Monitoring | Inspect WAL statistics |
| WAL inspection | Understand the purpose of `pg_waldump` |
| Archiving | Explain WAL archiving |
| PITR | Explain backup and WAL recovery requirements |
| Replication | Explain WAL's role in physical replication |
| Retention | Investigate WAL disk-space pressure |

**Mastery rule:** You should be able to explain how a transaction can commit successfully, remain durable even when its modified data page has not yet reached its normal data file, and be recovered after a crash. 🧠

---

# 🔗 31. Knowledge Bridge — What Comes Next?

We have now learned how PostgreSQL protects database changes through WAL and crash recovery. ⚡

But there is another problem hiding inside our database.

Remember MVCC from Module 11? 👀

Whenever PostgreSQL updates a row, it commonly creates a new row version rather than simply overwriting the old version in place.

This means old row versions can remain in database pages even after they are no longer needed by active transactions.

Imagine a school notice board where every corrected notice remains pinned forever.

Eventually, the board becomes overcrowded. 😭

PostgreSQL needs a mechanism to identify and clean up obsolete row versions.

That mechanism is **VACUUM**.

## Next Module 16

**PostgreSQL MVCC Maintenance, VACUUM, ANALYZE and Autovacuum Engineering**

We will explore:

1. Why PostgreSQL creates obsolete tuple versions.
2. Dead tuples and tuple visibility.
3. VACUUM.
4. VACUUM FULL.
5. ANALYZE and planner statistics.
6. Autovacuum architecture.
7. Vacuum thresholds.
8. Transaction ID wraparound.
9. Freeze operations.
10. Table and index bloat.
11. Long-running transactions and vacuum delays.
12. Monitoring vacuum activity.
13. Practical maintenance and troubleshooting.

---

# ❤️ Final Thought — WAL Is PostgreSQL's Recovery Journal

Imagine PostgreSQL as a bank. 🏦

- Transactions represent financial operations. 💳
- Data pages represent account records. 📒
- WAL represents the recovery journal. 📝
- Checkpoints represent recovery reference points. 🎯
- Crash recovery represents reconstructing the reliable database state. 🔄
- Backups and archived WAL provide a broader disaster-recovery strategy. 🛡️

The most important lesson is this:

**PostgreSQL does not need to immediately write every modified data page to make a transaction durable; it needs to persist the appropriate WAL information according to its durability rules.** ⚡

Once you understand this principle, PostgreSQL's commit process, checkpoints, crash recovery and replication architecture become much easier to reason about. 🚀
