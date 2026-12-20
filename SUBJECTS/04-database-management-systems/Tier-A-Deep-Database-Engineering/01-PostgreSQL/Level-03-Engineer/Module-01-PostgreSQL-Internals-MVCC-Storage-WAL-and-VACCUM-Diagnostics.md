# 🧠 PostgreSQL L3 — Module 01
# PostgreSQL Internals, MVCC, Storage, WAL and Vacuum Diagnostics

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L3 — Engineer  
**Module:** 01 of 03  
**Prerequisite:** PostgreSQL L1 — Understand and L2 — Implement

---

# 🚀 1. Welcome to PostgreSQL Internals

Imagine you are using DHritii Companion OS.

You open your learning dashboard, and it displays:

- Your enrolled courses.
- Your completed lessons.
- Your coding practice history.
- Your quiz scores.
- Your learning progress.

You click a button to complete a lesson.

The application sends a request to its backend, and the backend executes something like:

```sql
UPDATE lesson_progress
SET completed = TRUE
WHERE student_id = 101
  AND lesson_id = 205;
```

You see a simple SQL statement.

But PostgreSQL performs a much more interesting sequence of operations internally.

It must:

1. Receive the request from a client connection.
2. Process and analyse the SQL.
3. Determine how to execute it.
4. Locate the relevant table and row.
5. Check transaction visibility and permissions.
6. Create a new row version when updating data.
7. Generate appropriate WAL records.
8. Maintain transaction and storage information.
9. Make the committed change visible according to transaction rules.
10. Eventually clean up obsolete row versions when they are no longer needed.

And that is only one UPDATE statement! 😭

**Our mission is to understand these hidden operations.**

## 🎯 What will you achieve?

By the end of this module, you should be able to:

- Explain PostgreSQL's internal architecture.
- Understand how a SQL statement travels through PostgreSQL.
- Explain how PostgreSQL stores rows physically.
- Understand MVCC and tuple visibility.
- Investigate transaction IDs and freezing.
- Understand heap pages, TOAST, FSM and visibility maps.
- Explain Write-Ahead Logging.
- Investigate WAL and checkpoints.
- Understand VACUUM and autovacuum.
- Diagnose dead tuples, transaction wraparound risk and storage growth.
- Produce an evidence-based PostgreSQL internal diagnostic report.

---

# 🧩 2. The Big Picture — PostgreSQL as a Living City

Before learning individual mechanisms, imagine PostgreSQL as a large city. 🏙️

Every department has a responsibility.

| PostgreSQL component | City analogy | Responsibility |
|---|---|---|
| Client | Citizen | Requests database services |
| Postmaster | City control centre | Manages server processes |
| Backend process | Service officer | Handles a client session |
| Shared buffers | Common working area | Caches database pages |
| WAL | Official activity journal | Records changes for recovery |
| Checkpointer | Record synchronisation team | Writes dirty buffers during checkpoints |
| Background writer | Storage assistant | Writes dirty buffers opportunistically |
| Autovacuum | Cleaning and maintenance team | Maintains dead tuples and statistics |
| Heap pages | Storage rooms | Hold table tuples |
| Indexes | Location directory | Help locate rows |
| Transaction manager | Activity coordinator | Manages transaction identity and visibility |

This analogy is useful, but remember that PostgreSQL is software, not a literal city. 😄

## 🗺️ PostgreSQL internal architecture map

```text
                    APPLICATION
                         |
                         v
                  DATABASE CLIENT
                         |
                         v
               POSTMASTER / SERVER
                         |
             ┌───────────┴───────────┐
             |                       |
             v                       v
       BACKEND PROCESS          OTHER PROCESSES
             |                       |
             |                ┌──────┼──────────┐
             |                |      |          |
             |                v      v          v
             |             WAL    CHECKPOINT  AUTOVACUUM
             |             WRITER  PROCESS     WORKERS
             |
             v
       QUERY PROCESSING
             |
       ┌─────┼─────────────┐
       |     |             |
       v     v             v
     PARSER ANALYSER     REWRITER
       |     |             |
       └─────┼─────────────┘
             |
             v
          PLANNER
             |
             v
          EXECUTOR
             |
             v
       STORAGE ENGINE
             |
       ┌─────┴──────────┐
       |                |
       v                v
   SHARED BUFFERS      WAL
       |                |
       v                v
   DATA FILES       WAL FILES
```

This is a conceptual architecture map, not a complete process or memory diagram. ⚠️

---

# 🏗️ PART A — POSTGRESQL INTERNAL ARCHITECTURE

# 3. What Actually Happens When You Connect to PostgreSQL?

Let's start with a simple command:

```bash
psql -h localhost -p 5432 -U postgres -d database_engineering_lab
```

You already know how to connect to PostgreSQL.

Now we will understand what happens internally.

## 3.1 PostgreSQL Server and Client

PostgreSQL follows a client-server architecture.

There are two main sides:

**Client:**
- Sends SQL requests.
- Receives results.
- Manages its connection.
- Displays output.

**Server:**
- Authenticates the connection.
- Processes SQL.
- Manages transactions.
- Reads and modifies data.
- Returns results.

```text
┌─────────────────────┐
│      CLIENT         │
│                     │
│ psql / DBeaver      │
│ Python Application  │
│ Java Application    │
└──────────┬──────────┘
           |
           | PostgreSQL protocol
           |
           v
┌─────────────────────┐
│    POSTGRESQL       │
│       SERVER        │
│                     │
│ Authentication     │
│ Query Processing   │
│ Transaction Logic  │
│ Storage Management │
└─────────────────────┘
```

### What is the PostgreSQL protocol?

PostgreSQL uses its own client-server communication protocol.

It supports:

- Startup messages.
- Authentication messages.
- Query messages.
- Parse and Bind messages.
- Data row messages.
- Command completion messages.
- Error messages.

The protocol supports both simple-query and extended-query workflows.

For example, a driver may use the extended-query protocol to prepare and execute parameterised statements.

### Important distinction

`psql` is not PostgreSQL itself.

It is a client application communicating with the PostgreSQL server.

Similarly:

- DBeaver is a database client.
- pgAdmin is a database administration client.
- Psycopg is a Python PostgreSQL driver.
- JDBC is a Java database connectivity interface.

**The database server performs the database operations; the client communicates with it.**

---

# 4. Postmaster and Backend Processes

PostgreSQL uses a process-based architecture.

This is an important difference from systems that primarily use a thread-per-connection architecture.

## 4.1 What is the Postmaster?

The main PostgreSQL server process is commonly called the postmaster.

Its responsibilities include:

- Listening for incoming connections.
- Starting backend processes.
- Managing server-level processes.
- Coordinating server lifecycle.
- Handling certain process failures.

When a client connects, PostgreSQL generally creates a backend process to handle that session.

```text
                  POSTMASTER
                      |
        ┌─────────────┼─────────────┐
        |             |             |
        v             v             v
    BACKEND 1     BACKEND 2     BACKEND 3
        |             |             |
        v             v             v
     CLIENT A      CLIENT B      CLIENT C
```

Each backend generally handles one client session at a time.

Other PostgreSQL processes, including parallel workers, background workers and replication processes, have different responsibilities.

## 4.2 Why does PostgreSQL use separate backend processes?

A process provides an isolated execution environment.

Advantages include:

- Process-level isolation.
- Independent session execution.
- Failure containment between many sessions.
- Straightforward per-session execution architecture.

However, processes also consume resources.

For example:

- Operating-system process memory.
- Backend-local memory contexts.
- Stack and execution resources.
- Connection-related overhead.

Therefore, allowing unlimited connections is not a sensible performance strategy.

## 4.3 Inspect PostgreSQL processes

Run:

```sql
SELECT
    pid,
    backend_type,
    datname,
    usename,
    application_name,
    state
FROM pg_stat_activity
ORDER BY backend_type, pid;
```

This view helps you inspect database activity.

Example conceptual output:

| pid | backend_type | datname | state |
|---:|---|---|---|
| 4101 | client backend | database_engineering_lab | active |
| 4102 | client backend | database_engineering_lab | idle |
| 4103 | client backend | database_engineering_lab | idle in transaction |

Actual backend types and visible processes depend on PostgreSQL version and server configuration.

### Understand these states

**Active:** The backend is executing a query.

**Idle:** The backend is waiting for another client command.

**Idle in transaction:** The backend is inside an open transaction but is not currently executing a query.

An idle session is not automatically a problem.

An idle-in-transaction session deserves investigation because it may retain locks or an old transaction snapshot.

---

# 5. PostgreSQL Background Processes

PostgreSQL needs more than client backend processes.

It also has background processes that perform essential maintenance and coordination.

Let's understand the important ones.

## 5.1 Background Writer

Imagine PostgreSQL has many dirty pages in memory.

A dirty page is a page that has been modified in memory but has not yet been written to its corresponding data file.

The background writer writes some dirty shared-buffer pages to storage opportunistically.

Its purpose includes reducing the amount of work that backends may need to perform when they require reusable buffers.

It does not replace the checkpointer.

## 5.2 Checkpointer

The checkpointer coordinates checkpoint processing.

A checkpoint establishes a recovery point in the WAL sequence.

It also causes dirty shared buffers to be written to data files as part of checkpoint processing.

Think of it as a coordinated synchronisation event between the recovery log and the data files.

## 5.3 WAL Writer

The WAL writer writes WAL buffer contents to WAL files.

WAL is crucial for recovery and durability.

We will explore it deeply later in this module.

## 5.4 Autovacuum Launcher

The autovacuum launcher supervises automatic maintenance activity.

It determines when autovacuum workers should be started.

Those workers perform tasks such as:

- Vacuuming tables.
- Removing obsolete tuple versions when safe.
- Updating statistics through automatic ANALYZE.
- Freezing old transaction IDs.

## 5.5 Other important processes

| Process | Responsibility |
|---|---|
| Archiver | Archives completed WAL segments when archiving is enabled |
| WAL sender | Sends WAL to replication clients or standbys |
| WAL receiver | Receives WAL on a standby |
| Startup process | Performs recovery and standby-related work |
| Logical replication workers | Perform logical replication tasks |
| Parallel workers | Execute eligible parallel query plans |
| Statistics-related processes | Support statistics collection and reporting, depending on version |

### Visualise the maintenance team

```text
             POSTGRESQL SERVER
                     |
       ┌─────────────┼──────────────┐
       |             |              |
       v             v              v
 BACKGROUND       CHECKPOINTER    AUTOVACUUM
  WRITER              |             |
       |              |             |
       v              v             v
 Write dirty       Coordinate    Clean eligible
 buffers           checkpoint    dead tuples
       |              |             |
       v              v             v
  DATA FILES       DATA FILES     HEAP PAGES
```

These processes have different jobs; they should not be treated as interchangeable. 🧠

---

# 6. Shared Memory and Backend Memory

Now we enter an important area of PostgreSQL internals.

PostgreSQL uses memory to avoid repeatedly reading data from storage.

## 6.1 Shared Memory

Shared memory is memory accessible to multiple PostgreSQL processes.

One important component is `shared_buffers`.

It holds cached database pages.

Imagine a library.

A student repeatedly needs the same textbook.

Instead of fetching it from the warehouse every time, the library keeps frequently used books nearby.

That is the basic idea behind caching.

```text
                POSTGRESQL
                    |
                    v
             SHARED MEMORY
                    |
             ┌──────┴──────┐
             |             |
             v             v
        SHARED BUFFERS   OTHER SHARED
                         STRUCTURES
             |
             v
        DATABASE PAGES
```

Other shared structures include WAL buffers, lock-management structures and various shared-memory control structures.

## 6.2 What is a Buffer?

A buffer is a memory area used to hold a database page.

For example, suppose a table occupies 100 physical pages.

PostgreSQL does not need to load all 100 pages into memory simultaneously.

It can load relevant pages as queries access them.

A page already present in shared buffers may be reused without reading that page again from the data file.

## 6.3 Dirty Buffers

A buffer becomes dirty when its page has been modified in memory.

Example:

```sql
UPDATE students
SET marks = 90
WHERE student_id = 101;
```

The affected page may be modified in shared buffers.

That page is now dirty until the modified contents are written to the relevant data file.

However, PostgreSQL follows the WAL-before-data rule.

The required WAL records must be safely flushed before the corresponding modified data page is written.

We will examine this carefully in the WAL section.

## 6.4 Backend-Local Memory

Each backend also has its own local memory areas.

These may contain:

- Query execution state.
- Sort memory.
- Hash-operation memory.
- Executor data structures.
- Expression evaluation state.
- Memory contexts.

For example:

`work_mem` controls memory available to certain query operations such as sorts and hash operations.

It is not a fixed total memory allocation for the entire server.

A query may have multiple eligible operations, and many sessions may execute such operations concurrently.

Therefore, setting `work_mem` too high can create memory pressure.

### Memory architecture

```text
                 SYSTEM MEMORY
                       |
          ┌────────────┴────────────┐
          |                         |
          v                         v
     SHARED MEMORY             PROCESS MEMORY
          |                         |
          v                 ┌───────┼────────┐
     shared_buffers          |       |        |
     WAL buffers             v       v        v
                         Backend  Backend  Backend
                         Memory   Memory   Memory
```

This is a conceptual memory map, not an exhaustive list of allocations.

---

# 🧪 LAB 01 — Inspect PostgreSQL Architecture

## Objective

Observe PostgreSQL's internal process and memory configuration using SQL.

### Step 1 — Inspect backend processes

```sql
SELECT
    pid,
    backend_type,
    usename,
    application_name,
    state,
    wait_event_type,
    wait_event
FROM pg_stat_activity
ORDER BY pid;
```

### Step 2 — Inspect memory settings

```sql
SHOW shared_buffers;

SHOW work_mem;

SHOW maintenance_work_mem;

SHOW effective_cache_size;
```

### Step 3 — Inspect server settings

```sql
SHOW max_connections;

SHOW port;

SHOW data_directory;

SHOW config_file;
```

### Step 4 — Understand your results

Write down:

1. How many client backends are visible?
2. What is your configured `shared_buffers` value?
3. What is your `work_mem` value?
4. Why is `effective_cache_size` not the same as allocated PostgreSQL memory?
5. Why can increasing `max_connections` create additional resource pressure?

### Expected learning

You should be able to distinguish:

- Shared memory.
- Backend-local memory.
- Server processes.
- Client connections.
- Memory configuration parameters.

---

# ⚙️ PART B — QUERY EXECUTION INTERNALS

# 7. What Happens When PostgreSQL Receives SQL?

Consider:

```sql
SELECT student_name
FROM students
WHERE student_id = 101;
```

You submit this statement.

How does PostgreSQL understand it?

It does not directly jump into the table and start searching.

The SQL passes through multiple stages.

## 7.1 The Query Processing Pipeline

```text
           SQL STATEMENT
                 |
                 v
             PARSER
                 |
                 v
          PARSE TREE
                 |
                 v
             ANALYSER
                 |
                 v
         ANALYSED QUERY
                 |
                 v
             REWRITER
                 |
                 v
          REWRITTEN QUERY
                 |
                 v
              PLANNER
                 |
                 v
          EXECUTION PLAN
                 |
                 v
             EXECUTOR
                 |
                 v
            RESULT ROWS
```

Let's understand each stage.

## 7.2 Parser

The parser checks SQL syntax.

For example:

```sql
SELECT FROM students;
```

This statement is syntactically invalid because the SELECT list is missing.

The parser builds a parse tree from valid SQL syntax.

A parse tree represents the syntactic structure of the statement.

## 7.3 Analyser

The analyser performs semantic analysis.

It checks things such as:

- Whether referenced tables exist.
- Whether referenced columns exist.
- Whether functions and operators are valid.
- Whether names resolve correctly.
- Whether data types are compatible.
- Whether relevant permissions exist.

For example:

```sql
SELECT unknown_column
FROM students;
```

The SQL structure is valid, but the referenced column may not exist.

That is a semantic problem rather than a basic syntax problem.

## 7.4 Rewriter

The rewriter applies query-rewrite rules.

For example, views can be expanded into their underlying query definitions.

Rules may transform a query before planning.

Do not confuse the rewriter with the cost-based query planner.

## 7.5 Planner

The planner decides how the query should be executed.

Suppose the `students` table contains one million rows.

PostgreSQL might consider:

- Sequential scan.
- Index scan.
- Bitmap index scan.
- Different join orders.
- Different join algorithms.

It estimates the costs of possible plans and chooses one according to its cost model.

The chosen plan is not necessarily the plan with the lowest real execution time in every situation.

Planner estimates can be wrong when statistics are inaccurate or the data distribution is difficult to model.

## 7.6 Executor

The executor runs the selected plan.

It retrieves rows, applies filters, performs joins and produces results.

The executor may request pages from shared buffers.

If a required page is not already available in shared buffers, PostgreSQL may need to read it from the data files.

## 7.7 Why this pipeline matters

Suppose a query becomes slow.

Possible causes include:

- Expensive parsing or planning.
- Incorrect cardinality estimates.
- A poor join strategy.
- Inefficient index usage.
- Storage I/O.
- Memory pressure.
- Lock waiting.
- Large result sets.

A database engineer must identify which stage or resource is responsible.

---

# 🧪 LAB 02 — Observe Query Plans

Create a test table:

```sql
CREATE TABLE internals_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    marks INTEGER NOT NULL
);
```

Insert test data:

```sql
INSERT INTO internals_students (
    student_name,
    marks
)
SELECT
    'Student ' || generate_series,
    (generate_series % 101)
FROM generate_series(1, 100000);
```

Update planner statistics:

```sql
ANALYZE internals_students;
```

Now execute:

```sql
EXPLAIN
SELECT *
FROM internals_students
WHERE student_id = 50000;
```

Then:

```sql
EXPLAIN ANALYZE
SELECT *
FROM internals_students
WHERE student_id = 50000;
```

### Important distinction

`EXPLAIN` displays the planned execution strategy without executing the query.

`EXPLAIN ANALYZE` executes the query and reports observed execution information.

Never casually run `EXPLAIN ANALYZE` on destructive production statements.

---

# 🧱 PART C — PHYSICAL STORAGE ENGINEERING

# 8. How Does PostgreSQL Store a Table?

This is one of the most important concepts in this module.

At the SQL level, you see:

```sql
SELECT * FROM students;
```

You imagine rows and columns.

But PostgreSQL stores table data in physical files organised into pages.

Let's break this down.

## 8.1 Table, Relation and Heap

In PostgreSQL, the term **relation** is broader than the word table.

It can refer to database objects such as:

- Tables.
- Indexes.
- Materialized views.
- Sequences.
- Other relation-backed objects.

A normal table generally stores its rows in a heap relation.

A heap is a collection of pages that store tuples.

**Tuple** is PostgreSQL's internal term for a row-like record.

## 8.2 The Physical Storage Hierarchy

```text
             DATABASE
                 |
                 v
              RELATION
                 |
                 v
           RELATION FILE
                 |
                 v
             PAGES
                 |
                 v
             TUPLES
                 |
                 v
          COLUMN VALUES
```

This hierarchy is a conceptual representation.

## 8.3 What is a Page?

A page is a fixed-size unit of PostgreSQL storage.

The common default PostgreSQL build uses an 8 KB database block size.

However, the block size is determined at build time and should not be assumed universally.

Check your installation:

```sql
SHOW block_size;
```

Typical output:

```text
8192
```

That means 8192 bytes.

## 8.4 Why pages?

Imagine storing a million student records.

Reading individual bytes from storage for every value would be inefficient.

Instead, PostgreSQL organises data into pages.

A page can contain multiple tuples.

The database reads and manages data at page granularity.

## 8.5 Anatomy of a Heap Page

A standard PostgreSQL heap page contains several important structures.

```text
┌────────────────────────────────────┐
│           PAGE HEADER              │
├────────────────────────────────────┤
│          LINE POINTERS             │
│                                    │
│  Item 1                            │
│  Item 2                            │
│  Item 3                            │
│  Item 4                            │
│                                    │
├────────────────────────────────────┤
│                                    │
│          FREE SPACE                │
│                                    │
│                                    │
├────────────────────────────────────┤
│                                    │
│          TUPLE DATA                │
│                                    │
│   Tuple 4                          │
│   Tuple 3                          │
│   Tuple 2                          │
│   Tuple 1                          │
└────────────────────────────────────┘
```

This is a simplified conceptual diagram.

Actual PostgreSQL page structures have specific binary layouts.

### A. Page Header

The page header stores metadata such as:

- Page LSN.
- Checksum-related information where enabled.
- Page flags.
- Lower and upper boundaries.
- Special-space boundary.
- Page layout information.

### B. Line Pointers

Line pointers identify tuple locations within the page.

They are also called item identifiers.

They help PostgreSQL locate tuple data without requiring every index entry to store a direct physical byte address.

### C. Free Space

The space between the line-pointer area and tuple-data area can be available for additional allocations.

### D. Tuple Data

Tuple data stores row versions.

A heap page may contain multiple tuple versions associated with the same logical row over time.

That is where MVCC becomes important.

---

# 9. What Is CTID?

PostgreSQL exposes a system column called `ctid`.

It identifies the physical location of a particular row version within its table.

The value has two parts:

```text
(block_number, item_number)
```

For example:

```text
(12, 4)
```

This means:

- Block number 12.
- Item number 4 on that page.

Inspect it:

```sql
SELECT
    student_id,
    student_name,
    ctid
FROM internals_students
LIMIT 10;
```

## Why does CTID matter?

CTID helps us understand physical tuple location.

It is useful during:

- Storage investigation.
- Tuple-level diagnostics.
- Page inspection.
- Certain internal maintenance operations.

## ⚠️ Important warning

CTID is not a permanent row identifier.

An UPDATE can create a new tuple version at a different physical location.

VACUUM FULL, table rewrites and other physical changes can also change tuple locations.

Therefore:

**Never use CTID as an application's permanent primary key.**

Use a proper primary key.

---

# 10. What Happens When PostgreSQL Updates a Row?

This is where the storage model becomes interesting.

Consider:

```sql
UPDATE internals_students
SET marks = 95
WHERE student_id = 50000;
```

A beginner might imagine that PostgreSQL simply opens the row and replaces the old value.

But PostgreSQL's MVCC architecture generally creates a new tuple version instead.

Imagine this sequence:

```text
BEFORE UPDATE

STUDENT 50000
┌──────────────────────┐
│ marks = 75           │
│ tuple version = OLD  │
└──────────────────────┘


AFTER UPDATE

OLD VERSION                 NEW VERSION
┌──────────────────┐       ┌──────────────────┐
│ marks = 75       │       │ marks = 95       │
│ OLD tuple        │       │ NEW tuple        │
└──────────────────┘       └──────────────────┘
```

The old version may remain physically present for some time.

It cannot simply be removed while transactions may still need to see it.

This is one of the fundamental reasons PostgreSQL needs VACUUM.

---

# 11. TOAST — What Happens to Large Values?

Suppose a student uploads a very large learning document or an application stores a large JSON value.

A PostgreSQL tuple cannot always conveniently store every large value directly inside its heap page.

PostgreSQL uses a mechanism called **TOAST**.

TOAST stands for:

**The Oversized-Attribute Storage Technique.**

## 11.1 Why does TOAST exist?

A PostgreSQL heap tuple has practical size constraints related to page layout.

Large attributes can be:

- Compressed.
- Stored externally.
- Compressed and stored externally.

PostgreSQL uses TOAST when appropriate.

## 11.2 Conceptual example

Imagine a table:

```sql
CREATE TABLE learning_documents (
    document_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    document_content TEXT
);
```

Insert a large document:

```sql
INSERT INTO learning_documents (
    title,
    document_content
)
VALUES (
    'Database Internals',
    repeat('PostgreSQL storage engineering ', 5000)
);
```

PostgreSQL may store the large attribute using TOAST.

The exact storage strategy depends on tuple size, storage settings and value compressibility.

## 11.3 TOAST storage strategies

PostgreSQL supports storage strategies such as:

| Strategy | Meaning |
|---|---|
| PLAIN | No compression or out-of-line storage |
| EXTENDED | Compression and out-of-line storage allowed |
| EXTERNAL | Out-of-line storage allowed without compression |
| MAIN | Prefer compression; out-of-line storage is a later option |

For ordinary variable-length columns, the default is generally EXTENDED.

## 11.4 Inspect TOAST relationships

```sql
SELECT
    c.relname AS table_name,
    c.reltoastrelid::regclass AS toast_relation
FROM pg_class AS c
WHERE c.relname = 'learning_documents';
```

A TOAST relation is created when the table requires one.

The exact internal storage arrangement is managed by PostgreSQL.

### Industry relevance

TOAST matters when designing systems containing:

- Large JSON documents.
- Long text.
- Large arrays.
- Binary data.
- Document metadata.
- Rich application records.

It also matters when investigating unexpected storage growth and query performance.

---

# 🧪 LAB 03 — Physical Storage Investigation

## Objective

Investigate PostgreSQL's physical row locations and relation storage.

### Step 1 — Inspect table size

```sql
SELECT
    pg_size_pretty(
        pg_relation_size('internals_students')
    ) AS heap_size;
```

### Step 2 — Inspect total relation size

```sql
SELECT
    pg_size_pretty(
        pg_total_relation_size('internals_students')
    ) AS total_size;
```

### Step 3 — Inspect CTID

```sql
SELECT
    student_id,
    ctid
FROM internals_students
ORDER BY student_id
LIMIT 20;
```

### Step 4 — Update a row

```sql
UPDATE internals_students
SET marks = 99
WHERE student_id = 50000;
```

### Step 5 — Inspect CTID again

```sql
SELECT
    student_id,
    marks,
    ctid
FROM internals_students
WHERE student_id = 50000;
```

The new CTID may differ.

However, PostgreSQL can sometimes perform a HOT update, so a different CTID is not guaranteed in every update scenario.

We will study HOT updates shortly.

---

# 🔬 PART D — MVCC ENGINEERING

# 12. What Is MVCC?

MVCC means:

**Multi-Version Concurrency Control.**

It is a mechanism that allows PostgreSQL to manage concurrent transactions using multiple versions of rows.

Let's understand why it exists.

## 12.1 The Problem Without MVCC

Imagine two students using the same university portal.

Transaction A is reading a student's marks.

Transaction B is updating those marks.

If the database simply overwrites the row immediately, Transaction A may encounter inconsistent behaviour depending on timing and locking.

A database needs rules that determine which version of the row each transaction is allowed to see.

MVCC helps solve this problem.

## 12.2 The Library Book Analogy 📚

Imagine a library has an old edition of a textbook.

A new edition arrives.

A student who started reading the old edition should not suddenly find the pages replaced halfway through the reading session.

Instead:

- The old edition remains available to the existing reader.
- The new reader receives the updated edition.
- The old edition can be removed once nobody needs it.

This is a useful mental model for MVCC.

```text
                 ROW VERSION
                      |
          ┌───────────┴───────────┐
          |                       |
          v                       v
      OLD VERSION             NEW VERSION
          |                       |
          v                       v
    Older snapshot           Newer snapshot
          |                       |
          v                       v
    May see old data         May see new data
```

Actual visibility depends on transaction IDs, snapshots and tuple visibility rules.

---

# 13. PostgreSQL Tuple Header — xmin and xmax

Every ordinary heap tuple has internal metadata.

Two particularly important fields are:

- `xmin`
- `xmax`

## 13.1 xmin

`xmin` identifies the transaction that inserted the tuple version.

Example:

```text
ROW VERSION
┌─────────────────────┐
│ student_id = 101    │
│ marks = 75          │
│ xmin = 500          │
│ xmax = 0             │
└─────────────────────┘
```

The conceptual meaning is:

Transaction 500 created this tuple version.

## 13.2 xmax

`xmax` is associated with the transaction that deleted or superseded a tuple version, or with other tuple-locking states.

For a simple committed update scenario:

```text
OLD TUPLE
┌─────────────────────┐
│ marks = 75          │
│ xmin = 500          │
│ xmax = 520          │
└─────────────────────┘

NEW TUPLE
┌─────────────────────┐
│ marks = 95          │
│ xmin = 520          │
│ xmax = 0             │
└─────────────────────┘
```

Transaction 520 created the new tuple version and superseded the old version.

This is a simplified illustration.

Real tuple visibility also depends on transaction commit status, snapshots, command IDs, hint bits and tuple-header flags.

### Important warning

Do not interpret `xmax = 0` as a universal guarantee that a tuple is visible to every transaction.

Visibility is more complicated than checking two numbers.

---

# 14. Inspect xmin, xmax and ctid

PostgreSQL exposes system columns for ordinary tables.

Try:

```sql
SELECT
    student_id,
    marks,
    xmin,
    xmax,
    ctid
FROM internals_students
WHERE student_id = 50000;
```

You may observe transaction identifiers and tuple locations.

The values are internal implementation details, not permanent application identifiers.

Avoid building application logic around direct comparisons of raw `xmin` and `xmax` values.

---

# 15. What Is a Transaction ID?

PostgreSQL assigns transaction IDs to transactions that need them.

Transaction IDs are commonly represented as 32-bit transaction identifiers.

The visible `xmin` and `xmax` values expose transaction metadata associated with tuple versions.

Transaction IDs are important for determining whether a tuple version belongs to a transaction that is visible to a particular snapshot.

## 15.1 Why are transaction IDs limited?

A 32-bit unsigned transaction ID has a finite number of values.

Eventually, transaction ID values wrap around.

PostgreSQL handles this using transaction ID freezing and wraparound-prevention mechanisms.

## 15.2 Transaction ID wraparound

Imagine a clock that counts from 1 to 100 and then returns to 1.

If you only compare the numbers, you cannot reliably determine which event happened earlier.

Transaction IDs have a similar issue when their finite number space wraps.

PostgreSQL uses special rules and freezing to maintain correct visibility.

**Wraparound is not merely a performance issue; it is a data safety issue.**

---

# 16. Transaction Snapshots and Visibility

A transaction snapshot describes which transactions are considered visible or in progress for a particular visibility decision.

Consider:

- Transaction A begins reading.
- Transaction B updates a row and commits.
- Transaction A performs another read.

What Transaction A sees depends on its isolation level and snapshot rules.

## 16.1 READ COMMITTED

In PostgreSQL READ COMMITTED:

Each command generally receives a new snapshot.

Example:

```sql
BEGIN;

SELECT marks
FROM internals_students
WHERE student_id = 50000;

-- Another session updates and commits.

SELECT marks
FROM internals_students
WHERE student_id = 50000;

COMMIT;
```

The second SELECT can see the committed update because it obtains a newer command snapshot.

## 16.2 REPEATABLE READ

In PostgreSQL REPEATABLE READ:

The transaction uses a transaction-level snapshot for ordinary reads.

A later SELECT generally continues to see the same snapshot even if another transaction commits a new row version.

## 16.3 SERIALIZABLE

SERIALIZABLE adds stronger guarantees using Serializable Snapshot Isolation.

PostgreSQL may abort a transaction when necessary to prevent a serialization anomaly.

The application must be prepared to retry eligible failed transactions.

### Isolation comparison

| Isolation level | Snapshot behaviour |
|---|---|
| READ COMMITTED | New snapshot per command |
| REPEATABLE READ | Stable transaction snapshot |
| SERIALIZABLE | Snapshot-based execution with serialization checks |

PostgreSQL maps READ UNCOMMITTED to READ COMMITTED behaviour.

---

# 17. How Does PostgreSQL Decide Whether a Tuple Is Visible?

This is the heart of MVCC.

PostgreSQL considers multiple factors:

1. Which transaction inserted the tuple?
2. Did that inserting transaction commit?
3. Which transaction deleted or superseded the tuple?
4. Did that deleting transaction commit?
5. Is the relevant transaction visible to the current snapshot?
6. Is the tuple version valid for the current command?
7. Are there relevant tuple-header flags or special transaction states?

## 17.1 Simplified visibility examples

### Case A — Newly inserted committed row

```text
xmin = COMMITTED TRANSACTION
xmax = 0
```

The tuple can be visible to snapshots that include its insertion.

### Case B — Inserted by an uncommitted transaction

```text
xmin = IN-PROGRESS TRANSACTION
```

Other ordinary transactions generally cannot see the uncommitted tuple.

### Case C — Deleted by a committed transaction

```text
xmax = COMMITTED TRANSACTION
```

The old tuple version is not visible to snapshots that include the committed deletion.

However, an older snapshot may still need to see it.

### Case D — Updated row

An UPDATE generally creates a new tuple version.

Different snapshots may see different versions.

This is why PostgreSQL must preserve old versions until they are no longer needed.

---

# 18. Why Do Dead Tuples Exist?

Let's follow a row's lifecycle.

```text
       INSERT ROW
           |
           v
      LIVE TUPLE
           |
           v
       UPDATE ROW
           |
       ┌───┴────┐
       |        |
       v        v
   OLD VERSION NEW VERSION
       |        |
       v        v
   DEAD LATER   LIVE
       |
       v
  WAIT FOR OLDER
  SNAPSHOTS TO END
       |
       v
  VACUUM CAN RECLAIM
  SPACE FOR REUSE
```

A tuple version becomes removable only when PostgreSQL can determine that no relevant active snapshot needs it.

This is why deleting a row does not necessarily mean its physical bytes immediately disappear.

## 18.1 DELETE creates cleanup work

```sql
DELETE FROM internals_students
WHERE student_id = 50000;
```

The row is logically deleted.

Its old tuple version may remain physically present until vacuum can safely reclaim it.

## 18.2 UPDATE creates cleanup work

```sql
UPDATE internals_students
SET marks = 88
WHERE student_id = 50001;
```

PostgreSQL generally creates a new tuple version.

The previous version becomes obsolete when no relevant snapshot requires it.

## 18.3 What are dead tuples?

Dead tuples are obsolete tuple versions that are no longer visible to any relevant transaction snapshot.

VACUUM can reclaim their space for reuse.

Dead tuples are not automatically equivalent to permanently wasted disk space.

---

# 19. HOT Updates — Heap-Only Tuples

HOT stands for:

**Heap-Only Tuple.**

It is an optimisation that can reduce index maintenance during certain UPDATE operations.

## 19.1 Why do HOT updates exist?

Suppose a table has indexes on:

- `student_id`
- `student_email`

Now an application updates only a non-indexed column:

```sql
UPDATE students
SET marks = 90
WHERE student_id = 101;
```

If PostgreSQL can place the new tuple version on the same heap page and the update does not require index changes, a HOT update may be possible.

This can avoid creating new index entries for that update.

## 19.2 HOT update conditions

Broadly, HOT requires:

- The update does not modify columns that are relevant to ordinary indexes in a way that requires index maintenance.
- The new tuple version can fit on the same heap page.
- The update satisfies PostgreSQL's HOT eligibility rules.

Index definitions, including certain expression and partial-index dependencies, can affect HOT eligibility.

## 19.3 Why does fillfactor matter?

`fillfactor` controls the target percentage of page space filled during table creation or rewrite operations.

For example:

```sql
CREATE TABLE hot_lab (
    id BIGINT PRIMARY KEY,
    description TEXT,
    score INTEGER
)
WITH (fillfactor = 80);
```

A lower fillfactor can leave additional room on pages for future updates.

This may improve HOT opportunities for update-heavy workloads.

But it also increases initial storage consumption.

It is a workload-specific trade-off.

## 19.4 Inspect HOT statistics

```sql
SELECT
    relname,
    n_tup_upd,
    n_tup_hot_upd
FROM pg_stat_user_tables
WHERE relname = 'hot_lab';
```

The statistics are cumulative counters and should be interpreted over a time interval.

They are not a direct measurement of the HOT percentage for every individual query.

---

# 20. Visibility Map and Free Space Map

These are two important PostgreSQL storage structures.

They solve different problems.

## 20.1 Visibility Map

The visibility map records page-level visibility information.

It includes important flags such as:

- All-visible.
- All-frozen.

The all-visible bit indicates that all tuples on a page are visible to all transactions under the relevant visibility rules.

The all-frozen bit indicates a stronger freezing-related property.

The visibility map helps PostgreSQL:

- Support index-only scans.
- Avoid unnecessary visibility checks in eligible cases.
- Support vacuum decisions.

### Why does index-only scanning need it?

An index may contain the values required by a query.

However, PostgreSQL still needs to establish tuple visibility.

If the visibility map indicates that a heap page is all-visible, PostgreSQL can sometimes avoid visiting that heap page.

Without the relevant visibility information, it may need heap fetches.

## 20.2 Free Space Map

The free space map tracks approximate free-space information for relation pages.

PostgreSQL can use it to locate pages with space for new tuple versions.

Think of it as a room-availability directory.

It does not guarantee that a particular insertion will fit exactly as predicted.

## 20.3 Compare them

| Structure | Main purpose |
|---|---|
| Visibility Map | Tracks page-level visibility and freezing information |
| Free Space Map | Tracks available space in relation pages |

### Visual memory trick

```text
              HEAP PAGE
                  |
        ┌─────────┴─────────┐
        |                   |
        v                   v
  VISIBILITY MAP        FREE SPACE MAP
        |                   |
        v                   v
  Can tuples be         Where might free
  treated as visible?   space be available?
```

---

# 🧪 LAB 04 — Observe MVCC Behaviour

This laboratory uses two separate database sessions.

Use only your disposable practice database.

## Step 1 — Create a test table

```sql
CREATE TABLE mvcc_lab (
    id INTEGER PRIMARY KEY,
    balance INTEGER NOT NULL
);

INSERT INTO mvcc_lab
VALUES (1, 1000);
```

## Step 2 — Open Session A

```sql
BEGIN;

SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

SELECT *
FROM mvcc_lab
WHERE id = 1;
```

You should see:

```text
id | balance
---+--------
1  | 1000
```

## Step 3 — Open Session B

```sql
BEGIN;

UPDATE mvcc_lab
SET balance = 1200
WHERE id = 1;

COMMIT;
```

## Step 4 — Return to Session A

```sql
SELECT *
FROM mvcc_lab
WHERE id = 1;
```

The existing REPEATABLE READ transaction should continue to see its original snapshot.

Expected result:

```text
id | balance
---+--------
1  | 1000
```

## Step 5 — Commit Session A

```sql
COMMIT;
```

Now start a new transaction:

```sql
BEGIN;

SELECT *
FROM mvcc_lab
WHERE id = 1;

COMMIT;
```

Expected result:

```text
id | balance
---+--------
1  | 1200
```

## What did you learn?

You demonstrated that PostgreSQL can preserve multiple tuple versions so transactions can observe data according to their snapshots.

### Cleanup

```sql
DROP TABLE mvcc_lab;
```

---

# 🧊 PART E — TRANSACTION ID FREEZING AND WRAPAROUND

# 21. Why Does PostgreSQL Need Freezing?

PostgreSQL uses finite-width transaction identifiers.

Over time, transaction IDs advance and eventually wrap around.

Without careful maintenance, old transaction identifiers could become ambiguous relative to newer transaction IDs.

PostgreSQL prevents this by freezing sufficiently old tuple transaction metadata.

## 21.1 What is freezing?

Freezing is a process that marks old tuple versions as no longer needing ordinary transaction-ID age interpretation.

PostgreSQL has special frozen transaction semantics.

This allows old committed tuples to remain safely visible without requiring their original transaction IDs to remain within the ordinary visibility horizon forever.

## 21.2 Why is freezing important?

Imagine a university database that has been running for years.

It contains millions of old student records.

Some records may never change.

Their tuple metadata must not become unsafe simply because transaction IDs continue advancing.

Freezing protects long-lived data from transaction ID wraparound problems.

## 21.3 Transaction ID age

Inspect database-level transaction ID age:

```sql
SELECT
    datname,
    age(datfrozenxid) AS xid_age
FROM pg_database
ORDER BY xid_age DESC;
```

This gives an important maintenance signal.

It is not a complete wraparound-risk assessment by itself.

You should also investigate table-level transaction ID ages and maintenance activity.

## 21.4 Table-level transaction ID age

```sql
SELECT
    schemaname,
    relname,
    age(relfrozenxid) AS xid_age
FROM pg_stat_user_tables
ORDER BY xid_age DESC;
```

The age values are useful for identifying relations requiring attention.

System catalogues and other relation types also matter in a full operational investigation.

## 21.5 Anti-wraparound vacuum

PostgreSQL can trigger aggressive vacuum activity to protect against transaction ID wraparound.

This is safety-critical maintenance.

If a database approaches wraparound danger, PostgreSQL may increasingly restrict normal operations to protect data integrity.

**Never disable anti-wraparound protections as a performance shortcut.**

---

# 🧹 PART F — VACUUM ENGINEERING

# 22. What Is VACUUM?

VACUUM is a PostgreSQL maintenance operation that helps manage obsolete tuple versions.

Remember our earlier example:

```sql
UPDATE students
SET marks = 90
WHERE student_id = 101;
```

The old tuple version may remain in the heap.

VACUUM helps reclaim space occupied by tuple versions that are no longer needed.

## 22.1 What VACUUM does

Ordinary VACUUM can:

- Identify dead tuples.
- Reclaim their space for reuse.
- Update visibility-map information.
- Perform freezing-related maintenance.
- Help maintain healthy table storage.

It generally does not shrink the operating-system file size of the table.

That distinction is extremely important.

## 22.2 VACUUM versus VACUUM FULL

| Feature | VACUUM | VACUUM FULL |
|---|---|---|
| Reclaims dead-tuple space | Yes | Yes |
| Usually shrinks relation file | No | Yes |
| Rewrites table | No full rewrite | Yes |
| Strong table lock | Generally less restrictive | Requires ACCESS EXCLUSIVE |
| Suitable for routine maintenance | Yes | Not usually |
| Operational disruption | Generally lower | Potentially high |

VACUUM FULL rewrites the relation into a new compacted form.

It requires additional disk space during the rewrite and blocks concurrent access to the table.

Never run it blindly on a busy production table.

---

# 23. What Is Autovacuum?

Autovacuum automates important maintenance tasks.

Without automatic maintenance, applications would need to manage vacuum and statistics collection manually.

That would be a terrible plan for most production databases. 😭

## 23.1 Autovacuum components

```text
           AUTOVACUUM LAUNCHER
                    |
                    v
           CHECK TABLE ACTIVITY
                    |
                    v
          IDENTIFY MAINTENANCE NEED
                    |
                    v
           START WORKER PROCESS
                    |
          ┌─────────┴──────────┐
          |                    |
          v                    v
       VACUUM                ANALYZE
          |                    |
          v                    v
    Reclaim space        Update statistics
    Freeze tuples        Improve estimates
```

Autovacuum workers perform maintenance according to configured thresholds, cost limits and workload conditions.

## 23.2 Autovacuum thresholds

Two important parameters are:

```sql
SHOW autovacuum_vacuum_threshold;

SHOW autovacuum_vacuum_scale_factor;
```

A simplified vacuum-trigger threshold is based on:

```text
vacuum threshold
+
vacuum scale factor × estimated table tuple count
```

The actual behaviour also involves table-specific settings, insert thresholds, transaction ID age and other implementation details.

### Example

Suppose:

- Vacuum threshold = 50.
- Vacuum scale factor = 0.2.
- Estimated table size = 10,000 rows.

A simplified threshold would be:

```text
50 + (0.2 × 10,000)

= 50 + 2,000

= 2,050
```

This means the threshold calculation is approximately 2,050 dead tuples under the simplified update/delete-trigger model.

It is not a guarantee that autovacuum starts at precisely that number.

## 23.3 Important autovacuum parameters

| Parameter | Purpose |
|---|---|
| autovacuum | Enables automatic vacuuming |
| autovacuum_vacuum_threshold | Base vacuum threshold |
| autovacuum_vacuum_scale_factor | Table-size-based vacuum threshold |
| autovacuum_analyze_threshold | Base ANALYZE threshold |
| autovacuum_analyze_scale_factor | Table-size-based ANALYZE threshold |
| autovacuum_max_workers | Maximum concurrent autovacuum workers |
| autovacuum_naptime | Launcher sleep interval |
| autovacuum_vacuum_cost_limit | Cost limit for vacuum activity |
| autovacuum_vacuum_cost_delay | Cost-based vacuum delay |

Do not change these settings without understanding workload, version, available resources and actual maintenance evidence.

---

# 24. VACUUM and ANALYZE Are Not the Same

These operations are related but have different purposes.

## VACUUM

Primarily maintains tuple visibility and reclaims dead-tuple space for reuse.

It also performs freezing-related maintenance.

## ANALYZE

Collects statistics used by the query planner.

For example, PostgreSQL needs to estimate:

- How many rows match a condition.
- How values are distributed.
- How selective a predicate is.
- Whether a particular access path is likely to be efficient.

### Comparison

| Operation | Main responsibility |
|---|---|
| VACUUM | Tuple and storage maintenance |
| ANALYZE | Planner statistics collection |
| VACUUM ANALYZE | Performs both operations |

Example:

```sql
VACUUM internals_students;
```

```sql
ANALYZE internals_students;
```

```sql
VACUUM (ANALYZE) internals_students;
```

Autovacuum can automatically perform both vacuuming and statistics collection.

---

# 25. Monitor VACUUM Progress

PostgreSQL provides a progress view:

```sql
SELECT
    pid,
    relid::regclass AS relation,
    phase,
    heap_blks_total,
    heap_blks_scanned,
    heap_blks_vacuumed
FROM pg_stat_progress_vacuum;
```

This helps inspect currently running vacuum operations.

The view only shows operations that are active and represented by the relevant progress reporting.

No rows does not necessarily mean autovacuum is broken.

It may simply mean no vacuum operation is currently in progress.

## 25.1 Inspect table maintenance statistics

```sql
SELECT
    relname,
    n_live_tup,
    n_dead_tup,
    n_tup_ins,
    n_tup_upd,
    n_tup_del,
    last_vacuum,
    last_autovacuum,
    last_analyze,
    last_autoanalyze
FROM pg_stat_user_tables
ORDER BY n_dead_tup DESC;
```

Important:

- `n_live_tup` is an estimate.
- `n_dead_tup` is an estimate.
- Statistics can be delayed or reset.
- These values are not exact physical tuple counts.

Use them as diagnostic signals, not absolute truth.

---

# 26. What Is Table Bloat?

Bloat refers to storage occupied by space that is not currently useful for the intended workload.

For example:

- Dead tuple space.
- Poorly utilised pages.
- Excessively sparse storage.
- Index pages with substantial unused space.

Bloat can occur for several reasons:

- Heavy UPDATE workloads.
- Heavy DELETE workloads.
- Long-running transactions.
- Replication slots retaining old WAL.
- Inefficient fillfactor choices.
- Workload changes.
- Index maintenance patterns.

## 26.1 Why is bloat a problem?

Imagine a library where half the shelves contain obsolete books.

The library may need more rooms even though the number of useful books has not increased.

Similarly, bloat can increase:

- Storage consumption.
- Cache pressure.
- I/O requirements.
- Backup size.
- Maintenance time.

However, not every unused byte is harmful.

Some free space is useful for future updates and inserts.

## 26.2 Inspect relation sizes

```sql
SELECT
    relname,
    pg_size_pretty(
        pg_relation_size(relid)
    ) AS table_size,
    pg_size_pretty(
        pg_indexes_size(relid)
    ) AS indexes_size,
    pg_size_pretty(
        pg_total_relation_size(relid)
    ) AS total_size
FROM pg_stat_user_tables
ORDER BY pg_total_relation_size(relid) DESC;
```

This helps identify large relations.

It does not directly calculate exact bloat.

## 26.3 More advanced inspection

Two useful extensions are:

- `pgstattuple`
- `pageinspect`

`pgstattuple` can provide physical tuple and free-space statistics.

`pageinspect` allows low-level inspection of PostgreSQL page contents.

These extensions require installation and configuration appropriate to your PostgreSQL version and operating system.

They should be used carefully because low-level inspection and full-relation analysis can be resource-intensive.

---

# 🧪 LAB 05 — Dead Tuples and VACUUM

## Objective

Observe the relationship between UPDATE, DELETE, dead tuples and VACUUM.

Use a disposable practice table.

### Step 1 — Create a test table

```sql
CREATE TABLE vacuum_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    description TEXT,
    score INTEGER
);
```

### Step 2 — Insert records

```sql
INSERT INTO vacuum_lab (
    description,
    score
)
SELECT
    'Student record ' || generate_series,
    generate_series % 100
FROM generate_series(1, 50000);
```

### Step 3 — Update many records

```sql
UPDATE vacuum_lab
SET score = score + 1
WHERE id <= 20000;
```

### Step 4 — Delete some records

```sql
DELETE FROM vacuum_lab
WHERE id BETWEEN 20001 AND 25000;
```

### Step 5 — Inspect statistics

```sql
ANALYZE vacuum_lab;
```

```sql
SELECT
    relname,
    n_live_tup,
    n_dead_tup,
    last_vacuum,
    last_autovacuum
FROM pg_stat_user_tables
WHERE relname = 'vacuum_lab';
```

Statistics may not immediately show the exact changes because they are estimates and are updated through PostgreSQL's statistics mechanisms.

### Step 6 — Run VACUUM

```sql
VACUUM (VERBOSE, ANALYZE) vacuum_lab;
```

### Step 7 — Inspect again

```sql
SELECT
    relname,
    n_live_tup,
    n_dead_tup,
    last_vacuum,
    last_analyze
FROM pg_stat_user_tables
WHERE relname = 'vacuum_lab';
```

### Step 8 — Inspect size

```sql
SELECT
    pg_size_pretty(
        pg_relation_size('vacuum_lab')
    );
```

### Step 9 — Cleanup

```sql
DROP TABLE vacuum_lab;
```

## Expected learning

You should understand:

- Why UPDATE creates tuple versions.
- Why DELETE creates cleanup work.
- Why VACUUM exists.
- Why dead tuples are not immediately removed.
- Why ordinary VACUUM does not necessarily shrink the file.

---

# 📜 PART G — WRITE-AHEAD LOGGING INTERNALS

# 27. What Is WAL?

WAL stands for:

**Write-Ahead Logging.**

It is one of PostgreSQL's most important reliability mechanisms.

Imagine you are editing an important document.

You make several changes.

Before the final document is fully written to its permanent storage location, you maintain a reliable change journal.

If the system crashes, you can use the journal to reconstruct the changes that should have been applied.

That is the basic idea behind WAL.

## 27.1 Why does PostgreSQL need WAL?

Database pages may be modified in memory before being written to their final data files.

What happens if the machine crashes before all dirty pages are written?

Without a recovery mechanism, PostgreSQL could lose important changes or leave storage structures inconsistent.

WAL helps PostgreSQL recover database state after a crash.

## 27.2 The WAL-before-data rule

The central principle is:

**WAL records describing a data-page modification must reach durable storage before that modified data page is written to its data file.**

This is essential.

```text
              TRANSACTION
                   |
                   v
            MODIFY PAGE
                   |
                   v
           GENERATE WAL
                   |
                   v
          WRITE WAL RECORDS
                   |
                   v
          FLUSH REQUIRED WAL
                   |
                   v
        DATA PAGE CAN BE WRITTEN
        AFTER REQUIRED WAL IS
        DURABLY FLUSHED
```

The exact commit path and durability guarantee depend on configuration, especially `synchronous_commit` and `fsync`.

---

# 28. What Is a WAL Record?

A WAL record describes a database change or other information required for recovery.

It is not simply a text copy of the SQL statement.

For example, executing:

```sql
UPDATE students
SET marks = 95
WHERE student_id = 101;
```

does not mean WAL simply stores the exact text:

```text
UPDATE students SET marks = 95 ...
```

Instead, WAL contains low-level information needed to redo relevant changes during recovery.

This can include information about:

- Heap changes.
- Index changes.
- Transaction state.
- Page modifications.
- Structural operations.
- Other recovery-relevant events.

The precise record format depends on the operation and PostgreSQL implementation.

---

# 29. What Is LSN?

LSN means:

**Log Sequence Number.**

An LSN identifies a position in the WAL stream.

It is used to track WAL progress.

You can inspect the current WAL position:

```sql
SELECT pg_current_wal_lsn();
```

You can inspect the current WAL insertion position:

```sql
SELECT pg_current_wal_insert_lsn();
```

The insertion LSN and write/flush positions represent different stages of WAL processing.

## 29.1 Calculate WAL distance

PostgreSQL provides:

```sql
SELECT pg_wal_lsn_diff(
    pg_current_wal_lsn(),
    '0/1000000'
);
```

This calculates a byte difference between compatible LSN positions.

Use meaningful positions from the same WAL history when interpreting results.

## 29.2 Important distinction

An LSN is not:

- A transaction ID.
- A timestamp.
- A row ID.
- A physical file path.

It is a WAL position identifier.

---

# 30. WAL Buffers and WAL Writer

PostgreSQL uses shared WAL buffers to temporarily hold WAL records before they are written.

The WAL writer helps write buffered WAL to WAL files.

Transaction commits may also trigger WAL flushing as required by durability settings.

This is why WAL writing and WAL flushing are related but not identical concepts.

## 30.1 Inspect WAL settings

```sql
SHOW wal_level;

SHOW wal_buffers;

SHOW fsync;

SHOW synchronous_commit;

SHOW full_page_writes;
```

These settings influence WAL behaviour and durability.

Do not change them casually on a production database.

---

# 31. What Is a Checkpoint?

A checkpoint establishes a known recovery position.

During checkpoint processing, PostgreSQL coordinates the writing of dirty shared buffers to their corresponding data files.

It also records checkpoint information in WAL.

After a checkpoint, crash recovery generally needs to replay WAL from the relevant recovery starting point rather than from the beginning of the database's entire history.

## 31.1 Why are checkpoints important?

Without checkpoints, recovery could require processing an increasingly large WAL history.

Checkpoints limit the amount of WAL replay normally required after a crash.

However, frequent checkpoints can increase write activity.

Infrequent checkpoints can increase the amount of WAL that needs to be replayed during recovery.

Therefore, checkpoint configuration is a trade-off.

## 31.2 Important checkpoint settings

```sql
SHOW checkpoint_timeout;

SHOW max_wal_size;

SHOW min_wal_size;

SHOW checkpoint_completion_target;
```

Important details:

- `checkpoint_timeout` controls the maximum time between automatic checkpoints.
- `max_wal_size` is a soft target that can influence checkpoint triggering.
- `min_wal_size` influences WAL recycling.
- `checkpoint_completion_target` spreads checkpoint writing across a target fraction of the checkpoint interval.

WAL usage can exceed `max_wal_size`, particularly when retention requirements prevent recycling.

---

# 32. Full-Page Writes

PostgreSQL supports a setting called:

```sql
SHOW full_page_writes;
```

It is generally enabled by default.

Why?

Imagine a database page is being written to storage when the system crashes.

A partial or torn page write could leave the page in an inconsistent physical state.

Full-page writes help protect against this by logging a full-page image on the first modification of a page after a checkpoint, when applicable.

During recovery, that image can be used to restore the page before replaying later WAL changes.

### Important distinction

Full-page writes are not the same as:

- Database checksums.
- Backups.
- Replication.
- Application-level transaction logs.

They solve a specific storage-recovery problem.

---

# 33. What Happens During Crash Recovery?

Imagine PostgreSQL crashes unexpectedly.

When the server starts again, it performs recovery when required.

A simplified recovery sequence is:

```text
             DATABASE CRASH
                    |
                    v
              SERVER RESTART
                    |
                    v
             READ CONTROL DATA
                    |
                    v
          IDENTIFY RECOVERY POSITION
                    |
                    v
               READ WAL
                    |
                    v
            REPLAY WAL RECORDS
                    |
                    v
         RESTORE CONSISTENT DATABASE
                    |
                    v
             ACCEPT CONNECTIONS
```

PostgreSQL replays WAL records as needed to bring the database into a consistent state.

It does not simply execute old SQL statements one by one.

Uncommitted transactions are not made committed merely because some of their changes were present in WAL.

Transaction commit status and MVCC visibility rules determine which changes are logically visible after recovery.

---

# 🧪 LAB 06 — WAL Investigation

## Objective

Observe WAL positions and WAL-related configuration.

### Step 1 — Inspect WAL configuration

```sql
SHOW wal_level;

SHOW wal_buffers;

SHOW fsync;

SHOW synchronous_commit;

SHOW full_page_writes;
```

### Step 2 — Record the starting LSN

```sql
SELECT pg_current_wal_lsn();
```

### Step 3 — Perform controlled writes

```sql
CREATE TABLE wal_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT
);
```

```sql
INSERT INTO wal_lab (message)
SELECT
    'WAL experiment ' || generate_series
FROM generate_series(1, 10000);
```

### Step 4 — Record another LSN

```sql
SELECT pg_current_wal_lsn();
```

### Step 5 — Calculate WAL movement

Record both LSN values and calculate:

```sql
SELECT pg_wal_lsn_diff(
    'NEW_LSN',
    'OLD_LSN'
);
```

Replace the placeholders with the actual LSN values.

### Step 6 — Inspect WAL statistics

On supported PostgreSQL versions:

```sql
SELECT *
FROM pg_stat_wal;
```

`pg_stat_wal` is available from PostgreSQL 14 onward.

Its fields and statistics semantics should be checked against your installed version.

### Step 7 — Cleanup

```sql
DROP TABLE wal_lab;
```

## Expected learning

You should understand:

- What WAL records represent.
- What LSN means.
- Why WAL must be flushed before relevant data pages are written.
- Why checkpoints exist.
- Why recovery needs WAL.

---

# 🔍 PART H — INTERNAL DIAGNOSTIC TOOLKIT

# 34. PostgreSQL System Catalogues

PostgreSQL stores metadata about database objects in system catalogues.

Examples include:

- `pg_class`
- `pg_database`
- `pg_namespace`
- `pg_attribute`
- `pg_index`
- `pg_constraint`
- `pg_type`

These catalogues help PostgreSQL understand the structure of the database.

They are also useful for database engineers investigating internal behaviour.

## 34.1 Inspect relations

```sql
SELECT
    oid,
    relname,
    relkind,
    relpages,
    reltuples
FROM pg_class
WHERE relkind IN ('r', 'i')
ORDER BY relname;
```

Important:

- `relkind` identifies relation type.
- `relpages` is a planner-oriented page estimate.
- `reltuples` is an estimated tuple count.

These fields are not guaranteed to be exact current physical measurements.

## 34.2 Inspect columns

```sql
SELECT
    a.attname,
    a.atttypid::regtype AS data_type,
    a.attnotnull,
    a.attnum
FROM pg_attribute AS a
WHERE a.attrelid = 'internals_students'::regclass
  AND a.attnum > 0
  AND NOT a.attisdropped
ORDER BY a.attnum;
```

## 34.3 Inspect relation sizes

```sql
SELECT
    pg_relation_size('internals_students') AS heap_bytes,
    pg_indexes_size('internals_students') AS index_bytes,
    pg_total_relation_size('internals_students') AS total_bytes;
```

## 34.4 Inspect relation forks

PostgreSQL relations may have different forks.

Important examples:

| Fork | Purpose |
|---|---|
| Main fork | Main relation data |
| FSM fork | Free space map |
| VM fork | Visibility map |
| Init fork | Unlogged relation initialisation data |

The exact existence and usage of forks depend on relation type.

---

# 35. Useful Diagnostic Extensions

Two extensions are especially useful for physical storage investigation.

## 35.1 pageinspect

`pageinspect` provides functions for inspecting low-level page contents.

It can help investigate:

- Page headers.
- Heap page structures.
- Line pointers.
- Tuple metadata.
- Index page structures.

Example setup:

```sql
CREATE EXTENSION pageinspect;
```

A heap-page inspection may use functions such as:

```sql
SELECT *
FROM page_header(
    get_raw_page('internals_students', 0)
);
```

The function names and available features should be verified against the installed extension version.

This is low-level diagnostic tooling.

Do not modify physical pages manually.

## 35.2 pgstattuple

`pgstattuple` provides physical statistics about tuples and free space.

Example:

```sql
CREATE EXTENSION pgstattuple;
```

Inspect a relation:

```sql
SELECT *
FROM pgstattuple('internals_students');
```

The function may scan the relation and consume I/O.

Use it carefully on large or busy production tables.

### Security consideration

Extensions can expose powerful functionality.

Install only trusted extensions, and grant access according to least-privilege principles.

---

# 🧪 LAB 07 — Build a PostgreSQL Diagnostic Report

## Objective

Combine architecture, storage, MVCC, WAL and vacuum observations into one report.

### Step 1 — Server identity

```sql
SELECT
    version(),
    current_database(),
    current_user;
```

### Step 2 — Database transaction age

```sql
SELECT
    datname,
    age(datfrozenxid) AS xid_age
FROM pg_database
ORDER BY xid_age DESC;
```

### Step 3 — Table statistics

```sql
SELECT
    relname,
    n_live_tup,
    n_dead_tup,
    n_tup_ins,
    n_tup_upd,
    n_tup_del,
    last_autovacuum
FROM pg_stat_user_tables
ORDER BY n_dead_tup DESC;
```

### Step 4 — Table sizes

```sql
SELECT
    relname,
    pg_size_pretty(
        pg_total_relation_size(relid)
    ) AS total_size
FROM pg_stat_user_tables
ORDER BY pg_total_relation_size(relid) DESC;
```

### Step 5 — Current WAL position

```sql
SELECT
    pg_current_wal_lsn();
```

### Step 6 — Current vacuum activity

```sql
SELECT *
FROM pg_stat_progress_vacuum;
```

### Step 7 — Active backend processes

```sql
SELECT
    pid,
    backend_type,
    state,
    wait_event_type,
    wait_event,
    query_start
FROM pg_stat_activity
ORDER BY query_start NULLS LAST;
```

### Step 8 — Prepare your report

Your report must contain:

1. PostgreSQL version.
2. Database name.
3. Current backend activity.
4. Database transaction ID age.
5. Largest tables.
6. Dead tuple estimates.
7. Recent vacuum activity.
8. Current WAL position.
9. Any observed warning signals.
10. Recommended follow-up investigation.

Do not label an observation as a confirmed failure without sufficient evidence.

---

# 🏭 PART I — REAL INDUSTRY ENGINEERING SCENARIOS

# 36. Scenario 01 — Why Is Database Storage Growing?

### Situation

DHritii stores millions of learning events.

The application regularly updates:

- Lesson completion.
- User progress.
- Quiz attempts.
- Activity status.
- Learning statistics.

Over time, database storage grows.

### Possible causes

- Increased live data volume.
- Dead tuples.
- Index growth.
- TOAST data.
- Long-running transactions.
- Inefficient schema design.
- Large JSON documents.
- Retained WAL.
- Backup and archive storage.

### Investigation approach

```text
          STORAGE GROWTH
                |
                v
       INSPECT RELATION SIZES
                |
                v
       IDENTIFY LARGEST OBJECTS
                |
                v
       CHECK TABLE STATISTICS
                |
                v
       INVESTIGATE DEAD TUPLES
                |
                v
       CHECK INDEX AND TOAST SIZE
                |
                v
       CHECK WAL RETENTION
                |
                v
        IDENTIFY ROOT CAUSE
```

Do not immediately run VACUUM FULL.

First determine what is consuming storage.

---

# 37. Scenario 02 — Autovacuum Cannot Keep Up

### Situation

A high-traffic application continuously updates user activity records.

Dead tuple estimates keep increasing.

Autovacuum is running, but the backlog is not decreasing sufficiently.

### Possible causes

- Update/delete rate exceeds maintenance throughput.
- Long-running transactions retain old snapshots.
- Replication slots or standby feedback affect the cleanup horizon.
- Vacuum workers have limited resources.
- Table-specific thresholds are unsuitable.
- Storage I/O is saturated.
- Maintenance is competing with application workloads.

### Engineering approach

1. Inspect `pg_stat_user_tables`.
2. Inspect active transactions.
3. Investigate long-running snapshots.
4. Inspect autovacuum progress.
5. Inspect table-specific settings.
6. Review workload and write patterns.
7. Measure vacuum duration and throughput.
8. Apply a controlled configuration or workload change.
9. Verify the backlog trend.

A high `n_dead_tup` estimate alone is not enough to identify the root cause.

---

# 38. Scenario 03 — WAL Storage Is Growing Rapidly

### Situation

The PostgreSQL data volume is approaching its disk capacity.

WAL storage is growing much faster than expected.

### Possible causes

- Heavy write workload.
- Failed WAL archiving.
- Inactive replication slots.
- Slow or disconnected standby.
- Long-running replication requirements.
- Checkpoint and WAL generation patterns.

### Investigation approach

Inspect replication slots:

```sql
SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn
FROM pg_replication_slots;
```

Inspect archiver statistics:

```sql
SELECT *
FROM pg_stat_archiver;
```

Inspect WAL configuration:

```sql
SHOW max_wal_size;

SHOW min_wal_size;

SHOW archive_mode;
```

Never manually delete files from `pg_wal`.

First identify why PostgreSQL is retaining them.

---

# 39. Scenario 04 — Transaction ID Wraparound Warning

### Situation

A production database reports a transaction ID wraparound warning.

### Why is this serious?

PostgreSQL must protect tuple visibility from transaction ID wraparound.

Failure to maintain sufficiently old transaction IDs can threaten database availability and correctness.

### Investigation

```sql
SELECT
    datname,
    age(datfrozenxid)
FROM pg_database
ORDER BY age(datfrozenxid) DESC;
```

Inspect relation-level ages:

```sql
SELECT
    relname,
    age(relfrozenxid) AS xid_age
FROM pg_class
WHERE relkind IN ('r', 'm', 't')
ORDER BY xid_age DESC;
```

A proper investigation must include relevant system relations and database-level maintenance status.

### Engineering response

- Follow the warning and current PostgreSQL version's operational guidance.
- Identify relations with the highest transaction ID age.
- Investigate autovacuum status.
- Investigate long-running transactions.
- Preserve sufficient disk capacity.
- Avoid disabling safety protections.
- Follow a controlled vacuum and recovery plan.

This is a production safety incident, not an ordinary performance-tuning exercise.

---

# 🎓 PART J — AKTU AND GATE PREPARATION

# 40. Important Short-Answer Questions

### Q1. What is MVCC?

MVCC is a concurrency-control mechanism that maintains multiple versions of rows so transactions can observe data according to their snapshots.

### Q2. What is a dead tuple?

A dead tuple is an obsolete row version that is no longer visible to any relevant transaction snapshot and can be reclaimed by vacuum.

### Q3. What is VACUUM?

VACUUM is a PostgreSQL maintenance operation that reclaims space occupied by removable tuple versions and performs related visibility and freezing maintenance.

### Q4. What is WAL?

Write-Ahead Logging records recovery information so PostgreSQL can recover database changes after a crash.

### Q5. What is a checkpoint?

A checkpoint establishes a recovery position and coordinates the writing of dirty shared buffers to data files.

### Q6. What is CTID?

CTID identifies the physical location of a particular tuple version using a block number and item number.

### Q7. What is TOAST?

TOAST is PostgreSQL's mechanism for handling oversized attribute values through compression and/or out-of-line storage.

### Q8. What is autovacuum?

Autovacuum automatically performs vacuuming and statistics maintenance, including freezing-related work.

### Q9. What is an LSN?

An LSN is a position identifier in PostgreSQL's WAL stream.

### Q10. Why is transaction ID freezing necessary?

Freezing protects old tuple versions from transaction ID wraparound problems.

---

# 41. AKTU Long-Answer Questions

Prepare detailed answers for:

1. Explain PostgreSQL's internal architecture with a labelled diagram.
2. Explain the query processing pipeline.
3. Explain MVCC and its role in concurrency control.
4. Describe the significance of `xmin` and `xmax`.
5. Explain the physical structure of a PostgreSQL heap page.
6. Explain TOAST and its purpose.
7. Describe the working of VACUUM and autovacuum.
8. Differentiate VACUUM and VACUUM FULL.
9. Explain Write-Ahead Logging.
10. Explain checkpoints and crash recovery.
11. Explain transaction ID wraparound and freezing.
12. Differentiate visibility map and free space map.

---

# 42. GATE-Style Conceptual Questions

### Question 1

A transaction starts under PostgreSQL REPEATABLE READ isolation.

Another transaction updates and commits a row.

The first transaction executes the same SELECT again.

What should it generally observe?

A. Always the latest committed row  
B. Its original snapshot's visible row version  
C. An uncommitted row version  
D. A random tuple version

**Answer: B**

### Question 2

Which PostgreSQL mechanism allows multiple row versions to coexist?

A. TOAST  
B. MVCC  
C. WAL archiving  
D. Index-only scanning

**Answer: B**

### Question 3

Which statement about WAL is correct?

A. WAL is simply a text copy of SQL statements.  
B. Data pages must always be written before WAL.  
C. Required WAL must be durable before the corresponding modified data page is written.  
D. WAL replaces backups.

**Answer: C**

### Question 4

Which structure tracks page-level visibility information?

A. FSM  
B. Visibility Map  
C. pg_class  
D. TOAST

**Answer: B**

### Question 5

What is the primary purpose of ordinary VACUUM?

A. Always shrink the physical relation file.  
B. Reclaim space occupied by removable tuple versions for reuse.  
C. Delete all indexes.  
D. Rewrite the complete database.

**Answer: B**

---

# 🧠 PART K — INDEPENDENT ENGINEERING CHALLENGES

# 43. Challenge 01 — MVCC Investigator

Create a disposable database experiment that demonstrates:

- Two concurrent transactions.
- Different isolation levels.
- An UPDATE from one transaction.
- Different visible results.
- Tuple-version observations.
- A written explanation of the result.

**Deliverable:** MVCC experiment report.

# 44. Challenge 02 — Storage Detective

Investigate a table containing:

- 100,000 rows.
- Multiple UPDATE operations.
- DELETE operations.
- An index.
- A large text column.

Report:

- Heap size.
- Index size.
- Total relation size.
- CTID observations.
- Dead tuple estimates.
- TOAST relation information where applicable.

**Deliverable:** Physical storage report.

# 45. Challenge 03 — Vacuum Engineer

Create a high-update workload in a disposable database.

Investigate:

- Dead tuple estimates.
- Vacuum activity.
- Autovacuum timestamps.
- Table size.
- Changes after VACUUM.

Explain why physical file size may not shrink after ordinary VACUUM.

**Deliverable:** Vacuum maintenance report.

# 46. Challenge 04 — WAL Investigator

Generate controlled write activity.

Record:

- Starting LSN.
- Ending LSN.
- WAL byte difference.
- WAL configuration.
- Relevant statistics.
- Explanation of checkpoint and recovery behaviour.

**Deliverable:** WAL investigation report.

# 47. Challenge 05 — Internal Diagnostic Engineer

Prepare one complete report combining:

- Backend processes.
- Memory settings.
- Transaction ID age.
- Table statistics.
- Dead tuples.
- Relation sizes.
- WAL information.
- Vacuum activity.

**Deliverable:** PostgreSQL internal diagnostic report.

---

# 🛡️ PART L — SAFETY AND ENGINEERING RULES

# 48. Never Perform These Experiments on Production

The following actions can cause serious operational damage.

Do not:

- Delete files manually from `pg_wal`.
- Delete or overwrite the PostgreSQL data directory.
- Run `initdb` over an existing data directory.
- Disable anti-wraparound protections casually.
- Kill PostgreSQL processes to simulate a crash on valuable data.
- Pull the power cable to test crash recovery.
- Modify raw database pages manually.
- Run VACUUM FULL without evaluating locks and disk requirements.
- Terminate production sessions without investigating their role.
- Change durability settings without understanding the consequences.
- Treat replication as a replacement for backups.

For crash-recovery experiments, use a disposable isolated database environment and follow a documented test procedure.

**Our objective is to understand failures safely, not create unnecessary failures.** ❤️

---

# 🏆 PART M — MODULE COMPLETION AND MASTERY

# 49. Knowledge Mastery Checklist

You should be able to check each competency only after demonstrating it.

## Architecture

- [ ] Explain client-server architecture.
- [ ] Explain postmaster and backend processes.
- [ ] Identify major background processes.
- [ ] Explain shared memory.
- [ ] Distinguish shared buffers from backend-local memory.
- [ ] Explain the query processing pipeline.

## Physical Storage

- [ ] Explain relations and heap storage.
- [ ] Describe a heap page.
- [ ] Explain tuple headers.
- [ ] Explain CTID.
- [ ] Understand TOAST.
- [ ] Explain relation forks.
- [ ] Distinguish FSM and visibility map.

## MVCC

- [ ] Explain multiple tuple versions.
- [ ] Understand xmin and xmax.
- [ ] Explain snapshots.
- [ ] Understand READ COMMITTED.
- [ ] Understand REPEATABLE READ.
- [ ] Explain SERIALIZABLE at a conceptual level.
- [ ] Explain dead tuples.
- [ ] Understand HOT updates.
- [ ] Explain transaction ID freezing.

## WAL

- [ ] Explain Write-Ahead Logging.
- [ ] Explain WAL records.
- [ ] Understand LSN.
- [ ] Explain WAL buffers.
- [ ] Distinguish WAL writing and flushing.
- [ ] Explain checkpoints.
- [ ] Understand full-page writes.
- [ ] Explain crash recovery.

## Vacuum

- [ ] Explain VACUUM.
- [ ] Explain VACUUM FULL.
- [ ] Explain autovacuum.
- [ ] Understand vacuum thresholds.
- [ ] Explain ANALYZE.
- [ ] Inspect vacuum progress.
- [ ] Investigate dead tuple estimates.
- [ ] Understand bloat.
- [ ] Diagnose wraparound warning signals.

## Engineering

- [ ] Perform safe experiments.
- [ ] Collect diagnostic evidence.
- [ ] Interpret statistics carefully.
- [ ] Explain observations technically.
- [ ] Distinguish symptoms from root causes.
- [ ] Produce a complete diagnostic report.

---

# 50. Assessment Rubric

| Assessment area | Weight |
|---|---:|
| Conceptual understanding | 20% |
| Internal architecture | 15% |
| MVCC and storage investigation | 20% |
| WAL and recovery understanding | 15% |
| Vacuum diagnostics | 15% |
| Practical engineering report | 15% |
| **Total** | **100%** |

### Suggested mastery threshold

- Below 50%: Revisit conceptual foundations.
- 50–69%: Developing understanding; repeat practical experiments.
- 70–84%: Competent; investigate more complex scenarios.
- 85–94%: Strong engineering understanding.
- 95–100%: Excellent demonstrated mastery, provided practical evidence is valid.

A high quiz score alone does not prove engineering mastery.

---

# 🔗 51. Knowledge Bridge — Module 02

Congratulations! 🎉

You now understand the major internal mechanisms that make PostgreSQL work.

You have learned:

- How PostgreSQL processes SQL.
- How its processes communicate.
- How memory and storage are organised.
- How MVCC maintains multiple row versions.
- How PostgreSQL manages tuple visibility.
- Why dead tuples exist.
- How VACUUM maintains storage.
- Why transaction ID freezing matters.
- How WAL supports recovery.
- Why checkpoints exist.

But we have not yet answered an equally important question.

**What happens when PostgreSQL must execute a complicated query against millions of rows while hundreds of transactions are competing for resources?**

For that, we need advanced performance and concurrency engineering.

## 🚀 Next Module

**PostgreSQL L3 — Module 02: Advanced Query Performance, Index Engineering, Concurrency and Lock Investigation**

Our next mission:

- Understand planner estimation failures.
- Investigate complex execution plans.
- Explore advanced index behaviour.
- Diagnose poor query performance.
- Understand lock contention.
- Reproduce deadlocks.
- Investigate concurrency-related performance problems.
- Benchmark and verify improvements.

---

# ❤️ FINAL NOTE — THINK LIKE A DATABASE ENGINEER

Remember one thing.

When an application executes:

```sql
UPDATE students
SET marks = 95
WHERE student_id = 101;
```

A beginner sees an UPDATE statement.

An implementer sees a valid SQL operation.

An engineer sees a transaction, a snapshot, a tuple version, possible index maintenance, WAL generation, buffer modification, commit durability and eventual storage cleanup.

That difference is what we are building throughout L3. 🧠

**Do not memorise PostgreSQL internals. Understand the mechanisms, reproduce their behaviour, inspect the evidence and explain the result.**

That is how you become an engineer who can solve problems that have never appeared in a tutorial. 🚀
