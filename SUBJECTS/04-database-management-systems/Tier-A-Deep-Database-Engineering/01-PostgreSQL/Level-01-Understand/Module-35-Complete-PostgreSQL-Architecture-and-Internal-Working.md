# PostgreSQL L1 — Module 35: Complete PostgreSQL Architecture and Internal Working 🏗️

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** 34 — Advanced PostgreSQL Features and Data Modelling  
> **Next Module:** 36 — PostgreSQL L1 Capstone, Architecture Review and Mastery Assessment

---

# 🎯 1. Mission Briefing — Understand the Entire Database Engine

Imagine you are using DHritii Companion OS.

You open your learning dashboard and click:

**"Show my completed lessons."** 📚

Your application sends an SQL query to PostgreSQL.

But what happens next?

Does PostgreSQL immediately search the hard disk?

Does it first check memory?

Who understands the SQL syntax?

Who decides whether to use an index?

Who checks whether a row is visible to your transaction?

Who protects changes if the computer suddenly loses power?

Who eventually writes modified data to disk?

These are not separate mysteries.

They are interconnected parts of one database architecture.

Our mission is to understand that architecture as a complete system.

---

# 🧠 2. PostgreSQL as a Digital Factory

Let's imagine PostgreSQL as a factory. 🏭

A factory receives an order, understands what is required, plans production, retrieves materials, performs work, checks quality and delivers the result.

PostgreSQL follows a conceptually similar process.

```text
                 APPLICATION
                      |
                      v
                 SQL REQUEST
                      |
                      v
              CONNECTION MANAGER
                      |
                      v
                QUERY PROCESSING
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        PARSER     ANALYSER    REWRITER
          |           |           |
          +-----------+-----------+
                      |
                      v
                   PLANNER
                      |
                      v
                   EXECUTOR
                      |
          +-----------+-----------+
          |                       |
          v                       v
      MEMORY SYSTEM           STORAGE SYSTEM
          |                       |
          +-----------+-----------+
                      |
                      v
                 QUERY RESULT
                      |
                      v
                 APPLICATION
```

This is a conceptual overview, not a literal process diagram of every internal operation.

Let's explore each component.

---

# 🏗️ 3. Client-Server Architecture

PostgreSQL uses a client-server architecture.

That means the application requesting data and the database server managing data are separate components.

## 3.1 Client

A client is software that communicates with PostgreSQL.

Examples:

- Python application.
- Java application.
- Node.js backend.
- DBeaver.
- pgAdmin.
- `psql`.
- Other PostgreSQL-compatible clients.

The client sends requests and receives responses.

## 3.2 Server

The PostgreSQL server manages:

- Connections.
- SQL processing.
- Transactions.
- Memory.
- Storage.
- Concurrency.
- Recovery.
- Database objects.

### Visualisation

```text
             CLIENT SIDE
                  |
       +----------+----------+
       |          |          |
       v          v          v
     PYTHON     NODE.JS    PGADMIN
       |          |          |
       +----------+----------+
                  |
                  v
             CONNECTION
                  |
                  v
          POSTGRESQL SERVER
                  |
       +----------+----------+
       |          |          |
       v          v          v
     QUERY      MEMORY     STORAGE
     ENGINE     MANAGER    MANAGER
```

### Important

PostgreSQL is not just an SQL command interpreter.

It is a complete database management system that coordinates query execution, storage, concurrency and durability.

---

# 🔌 4. Connection Lifecycle — How Does an Application Connect?

Suppose a Python application wants to connect to PostgreSQL.

It needs:

- Server address.
- Port.
- Database name.
- Username.
- Password or another authentication mechanism.

A typical PostgreSQL connection string looks like:

```text
postgresql://username:password@localhost:5432/database_name
```

The default PostgreSQL port is commonly `5432`, although it can be configured differently.

## 4.1 Connection Flow

```text
        APPLICATION
             |
             v
       CONNECTION REQUEST
             |
             v
       NETWORK LISTENER
             |
             v
       AUTHENTICATION
             |
             v
       DATABASE SELECTION
             |
             v
       SESSION CREATED
             |
             v
       SQL COMMUNICATION
```

## 4.2 PostgreSQL Listener

The PostgreSQL server listens for incoming client connections according to its network configuration.

The primary configuration file includes:

```conf
listen_addresses = 'localhost'
```

This controls which network interfaces accept TCP connections.

Another important setting:

```conf
port = 5432
```

## 4.3 Authentication

PostgreSQL uses authentication rules to determine whether a connection is allowed.

The `pg_hba.conf` file defines host-based authentication rules.

For example:

```conf
host    all    all    127.0.0.1/32    scram-sha-256
```

This is an example of a rule for IPv4 loopback connections.

The exact authentication configuration depends on the deployment.

## 4.4 PostgreSQL Connection Model

A standard PostgreSQL server uses a process-based connection architecture.

A client connection is generally handled by a dedicated backend process.

Conceptually:

```text
             POSTGRESQL POSTMASTER
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       BACKEND 1   BACKEND 2   BACKEND 3
          |           |           |
          v           v           v
       CLIENT 1    CLIENT 2    CLIENT 3
```

The main server process, commonly called the postmaster, manages the server lifecycle and connection establishment.

It starts backend processes and coordinates server-level activity.

### Important Distinction

A PostgreSQL backend process is not the same thing as a thread inside a single shared query engine.

PostgreSQL's standard architecture is process-based, although individual features may use parallel workers and other processes.

---

# ⚙️ 5. PostgreSQL Processes — The Database Team

PostgreSQL uses multiple processes to perform different responsibilities.

Imagine a team in which every member has a specialised job. 👨‍💻

## 5.1 Postmaster

The main server process.

Responsibilities include:

- Starting the server.
- Accepting connections.
- Starting backend processes.
- Managing server-level processes.
- Coordinating shutdown and recovery lifecycle.

## 5.2 Backend Process

Handles an individual client session.

It performs tasks such as:

- Receiving SQL.
- Processing queries.
- Managing transaction state.
- Returning results.

## 5.3 Background Writer

The background writer writes some dirty shared-buffer pages to storage.

Its purpose includes smoothing out writes and reducing the amount of work that must be performed by backend processes in certain situations.

## 5.4 Checkpointer

The checkpointer performs checkpoint operations.

It coordinates writing dirty buffers as part of establishing a checkpoint.

Checkpoints are important for crash recovery.

## 5.5 WAL Writer

The WAL writer writes WAL data from shared WAL buffers to WAL storage.

WAL is essential for transaction durability and recovery.

## 5.6 Autovacuum Launcher and Workers

The autovacuum launcher schedules autovacuum workers.

Workers perform maintenance tasks such as:

- Vacuuming tables.
- Analysing tables.
- Freezing old transaction IDs where necessary.

## 5.7 WAL Sender and WAL Receiver

These processes participate in streaming replication.

A primary server uses WAL senders to transmit WAL records to standby servers.

A standby server uses a WAL receiver to receive WAL data.

## 5.8 Logical Replication Processes

Logical replication uses additional processes for publishing and subscribing database changes.

Its architecture differs from physical streaming replication.

### Process Summary

| Process | Responsibility |
|---|---|
| Postmaster | Main server process and connection management |
| Backend | Client session and query processing |
| Background writer | Writes selected dirty buffers |
| Checkpointer | Performs checkpoint operations |
| WAL writer | Writes WAL buffers |
| Autovacuum launcher | Schedules maintenance workers |
| Autovacuum worker | Performs vacuum and analyse maintenance |
| WAL sender | Sends WAL data |
| WAL receiver | Receives WAL data |
| Parallel worker | Executes portions of eligible parallel queries |

The exact set of processes depends on the PostgreSQL version, configuration and workload.

---

# 🧠 6. Memory Architecture — Where Does PostgreSQL Keep Working Data?

Now imagine you are solving a mathematics problem.

You have:

- A notebook.
- A calculator.
- A cupboard containing reference books.
- A desk where you work.

A database also needs different kinds of memory.

PostgreSQL primarily uses two broad memory categories:

1. Shared memory.
2. Process-local memory.

## 6.1 Shared Memory

Shared memory is accessible to multiple PostgreSQL processes.

Important components include:

- Shared buffers.
- WAL buffers.
- Lock-related shared structures.
- Transaction and process coordination structures.

## 6.2 Process-Local Memory

Individual backend processes also use private memory.

Examples include:

- Work memory.
- Maintenance work memory.
- Backend-local data structures.
- Memory contexts used during query execution.

### Visualisation

```text
             POSTGRESQL SERVER
                     |
          +----------+----------+
          |                     |
          v                     v
      SHARED MEMORY        PROCESS MEMORY
          |                     |
    +-----+------+        +-----+------+
    |            |        |            |
    v            v        v            v
SHARED       WAL       WORK       MAINTENANCE
BUFFERS     BUFFERS    MEMORY       MEMORY
```

Let's explore the important components.

---

# 📦 7. Shared Buffers — PostgreSQL's Main Page Cache

Suppose PostgreSQL needs a table page.

Reading the storage device every time would be expensive.

Instead, PostgreSQL maintains a shared buffer cache.

The shared buffers area stores copies of database pages in memory.

```text
             DATABASE STORAGE
                    |
                    v
              READ PAGE
                    |
                    v
              SHARED BUFFERS
                    |
          +---------+---------+
          |                   |
          v                   v
       CACHE HIT           CACHE MISS
          |                   |
          v                   v
      USE MEMORY        READ FROM STORAGE
```

## 7.1 What Is a Page?

PostgreSQL stores table and index data in fixed-size blocks.

The default block size is commonly 8 KB, but this depends on how PostgreSQL was built.

A page is a unit of database storage and buffer management.

## 7.2 Buffer Hit

If the required page is already in shared buffers, PostgreSQL can use the cached page.

This is called a buffer hit.

## 7.3 Buffer Read

If the page is not in shared buffers, PostgreSQL must obtain it from storage.

The operating system may still have the underlying data cached in its own page cache.

Therefore, a PostgreSQL buffer read does not necessarily mean a physical disk operation occurred.

### Important

Shared buffers and the operating-system page cache are different caching layers.

They work together.

---

# 🧮 8. Work Memory and Maintenance Memory

Not every query operation can be completed using shared buffers.

Some operations need temporary working memory.

## 8.1 work_mem

`work_mem` controls the base amount of memory available for certain operations such as:

- Sort operations.
- Hash joins.
- Hash aggregation.
- Similar executor operations.

Example:

```sql
SHOW work_mem;
```

Change it for the current session:

```sql
SET work_mem = '32MB';
```

### Important

`work_mem` is not one global memory pool shared by the entire database.

Multiple operations and concurrent sessions can consume memory.

A query may use several memory-consuming operations.

Therefore, setting it too high can create serious memory pressure.

## 8.2 maintenance_work_mem

This setting controls memory used by certain maintenance operations.

Examples include:

- VACUUM.
- CREATE INDEX.
- Some ALTER TABLE operations.

Inspect it:

```sql
SHOW maintenance_work_mem;
```

### Engineering Rule

Memory settings must be selected based on:

- Available RAM.
- Number of concurrent connections.
- Query complexity.
- Maintenance workload.
- Parallel execution.
- Operating-system memory requirements.

Never blindly increase every memory setting.

---

# 🔄 9. SQL Execution Pipeline — From Text to Execution Plan

Now we arrive at one of PostgreSQL's most important internal systems.

Suppose your application sends:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

PostgreSQL must understand what this query means before executing it.

The SQL execution pipeline transforms a SQL statement into an executable plan.

```text
             SQL STATEMENT
                   |
                   v
                 PARSER
                   |
                   v
             RAW PARSE TREE
                   |
                   v
              ANALYSER
                   |
                   v
            QUERY STRUCTURE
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
               QUERY RESULT
```

We already studied this in Module 05.

Now let's connect it to the full architecture.

## 9.1 Parser

The parser checks whether the SQL statement follows PostgreSQL's grammar.

For example:

```sql
SELECT FROM students;
```

This contains invalid SQL syntax.

The parser identifies the syntax error.

## 9.2 Analyser

The analyser checks semantic correctness.

It resolves:

- Table names.
- Column names.
- Data types.
- Function references.
- Operators.
- Other database object references.

For example:

```sql
SELECT unknown_column
FROM students;
```

The syntax may be valid, but the column may not exist.

Semantic analysis detects this.

## 9.3 Rewriter

The rewriter applies query rewrite rules.

Views and other rewrite mechanisms can affect the query representation.

## 9.4 Planner

The planner determines how the query should be executed.

It considers alternatives such as:

- Sequential scans.
- Index scans.
- Bitmap scans.
- Join algorithms.
- Sorting.
- Aggregation.
- Parallel execution.

It estimates costs using available statistics.

## 9.5 Executor

The executor runs the selected plan.

It interacts with:

- Buffer management.
- Storage access methods.
- Index access methods.
- MVCC visibility.
- Locks.
- Expression evaluation.

### Important

The SQL execution pipeline is logical.

The physical implementation includes many additional details, and not every statement follows one identical path.

---

# 🧭 10. Query Planner — Choosing an Execution Strategy

Imagine you want to find a specific student in a table containing 10 million records.

PostgreSQL could inspect every row.

Or it could use an index.

Which method is better?

It depends on the query, data distribution, statistics and costs.

The planner estimates different possible execution strategies.

## 10.1 Sequential Scan

A sequential scan examines the table's pages sequentially.

```text
TABLE
 |
 +-- ROW 1
 |
 +-- ROW 2
 |
 +-- ROW 3
 |
 +-- ROW 4
 |
 +-- ...
```

Useful when a large portion of the table must be read.

## 10.2 Index Scan

An index scan uses an index to locate matching row identifiers.

```text
        INDEX
          |
          v
     MATCHING ENTRY
          |
          v
      ROW LOCATION
          |
          v
       TABLE ROW
```

Useful for selective queries when index access is cheaper.

## 10.3 Bitmap Scan

A bitmap scan can collect matching tuple locations and then visit heap pages more efficiently.

It is useful in certain workloads where multiple matching rows are spread across table pages.

## 10.4 Join Algorithms

PostgreSQL can use:

- Nested Loop Join.
- Hash Join.
- Merge Join.

Each has different performance characteristics.

### Example

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

This displays the estimated execution plan.

To execute and measure the query:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE student_id = 101;
```

### Important

`EXPLAIN ANALYZE` actually executes the statement.

Be careful with statements that modify data.

Also:

- Cost units are not milliseconds.
- Estimated row counts are not guaranteed actual row counts.
- An index scan is not always faster.
- The planner's choices depend on statistics and cost settings.

---

# 🗃️ 11. Storage Architecture — How Data Is Organised on Disk

Now let's explore the physical storage layer.

PostgreSQL uses a data directory to store database cluster files.

A cluster is managed by one PostgreSQL server instance and contains its databases and shared cluster-level metadata.

## 11.1 Database Cluster

A database cluster contains:

- Databases.
- Roles.
- Tablespaces.
- System catalogues.
- Transaction-related metadata.
- WAL-related storage.

It is not necessarily a collection of multiple servers.

## 11.2 Logical vs Physical Organisation

```text
             DATABASE CLUSTER
                    |
          +---------+---------+
          |                   |
          v                   v
       DATABASES            ROLES
          |
          v
       SCHEMAS
          |
          v
        TABLES
          |
          v
        ROWS
```

Physical storage uses relation files and other internal structures.

A table or index may be represented through relation files, forks and segments.

## 11.3 Relation Files

PostgreSQL stores relation data using files identified by internal relation identifiers.

A relation's physical filename may change after certain operations.

Do not assume a table's physical filename is a permanent identifier.

## 11.4 Relation Forks

A relation can have different forks.

Important examples:

| Fork | Purpose |
|---|---|
| Main fork | Main table or index data |
| FSM fork | Free Space Map |
| VM fork | Visibility Map |
| Init fork | Initialisation fork for certain unlogged relations |

The exact forks present depend on the relation type and state.

---

# 📄 12. Heap Pages — Where Table Rows Live

PostgreSQL uses heap storage for ordinary table data.

A heap page contains:

- Page header.
- Item identifiers.
- Tuple data.
- Free space.

Visualise it:

```text
              HEAP PAGE
        +----------------------+
        |     PAGE HEADER      |
        +----------------------+
        |    ITEM POINTERS     |
        |                      |
        +----------------------+
        |                      |
        |      FREE SPACE      |
        |                      |
        +----------------------+
        |                      |
        |      TUPLES          |
        |                      |
        +----------------------+
```

## 12.1 Tuple

A tuple is PostgreSQL's internal representation of a row version.

It includes information needed for storage and MVCC visibility.

## 12.2 Item Identifier

Item identifiers locate tuple data within a page.

The tuple's physical location is represented through a tuple identifier.

## 12.3 CTID

A tuple's CTID identifies its physical location using:

- Block number.
- Offset number.

Example:

```sql
SELECT
    ctid,
    *
FROM students;
```

A CTID might look like:

```text
(12,4)
```

This indicates a physical tuple location.

### Important

CTID is not a stable application identifier.

Updates can create new tuple versions with different physical locations.

Never use CTID as a permanent primary key.

---

# 🧬 13. MVCC — How PostgreSQL Handles Concurrent Transactions

Imagine two students are updating the same course record.

One transaction reads the row.

Another transaction updates it.

Should the first transaction suddenly see a partially updated row?

No.

PostgreSQL uses Multi-Version Concurrency Control.

MVCC allows transactions to work with row versions according to snapshot visibility rules.

## 13.1 Row Versions

Suppose the original row is:

```text
course_id = 1
price = 500
```

Transaction A updates it:

```sql
UPDATE courses
SET price = 600
WHERE course_id = 1;
```

Conceptually, PostgreSQL creates a new row version rather than simply overwriting the old version in place.

```text
              ROW HISTORY
                   |
          +--------+--------+
          |                 |
          v                 v
      OLD VERSION       NEW VERSION
        price=500         price=600
```

The old version may still be visible to transactions using an earlier snapshot.

## 13.2 Transaction Visibility

PostgreSQL uses transaction metadata and snapshots to determine which tuple versions are visible.

Important tuple metadata includes:

- `xmin`.
- `xmax`.

Their exact interpretation depends on transaction state and other MVCC details.

## 13.3 Dead Tuples

When an old tuple version is no longer visible to any relevant transaction, it may become eligible for cleanup.

This is where VACUUM becomes important.

```text
        UPDATE
          |
          v
     NEW VERSION
          |
          v
    OLD VERSION
          |
          v
   NO LONGER VISIBLE
          |
          v
      VACUUM
          |
          v
   SPACE REUSABLE
```

### Important

VACUUM does not normally shrink the table file.

It makes space available for reuse.

`VACUUM FULL` is a different operation that rewrites the table and requires a stronger lock.

---

# 🔐 14. Lock Manager — Coordinating Concurrent Operations

MVCC does not eliminate every need for locking.

PostgreSQL also uses locks to coordinate conflicting operations.

Examples:

- Updating a row.
- Deleting a row.
- Changing a table's structure.
- Acquiring advisory locks.
- Coordinating transaction dependencies.

## 14.1 Row-Level Locks

Example:

```sql
BEGIN;

SELECT *
FROM accounts
WHERE account_id = 101
FOR UPDATE;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 101;

COMMIT;
```

`FOR UPDATE` locks selected rows against conflicting operations.

Ordinary MVCC readers are generally not blocked by row-level locks.

## 14.2 Table-Level Locks

DDL and DML operations also acquire table-level locks.

For example, ordinary SELECT uses an ACCESS SHARE table lock.

INSERT, UPDATE and DELETE acquire ROW EXCLUSIVE table locks.

Certain DDL operations require stronger locks.

## 14.3 Deadlocks

A deadlock occurs when transactions wait on each other in a cycle.

Example:

```text
TRANSACTION A             TRANSACTION B
     |                         |
     v                         v
LOCK ROW 1                 LOCK ROW 2
     |                         |
     v                         v
WAIT FOR ROW 2             WAIT FOR ROW 1
     |                         |
     +-----------+-------------+
                 |
                 v
              DEADLOCK
```

PostgreSQL detects deadlocks and aborts one transaction to break the cycle.

### Engineering Rule

Acquire locks in a consistent order where possible.

Keep transactions short.

Avoid unnecessary long-running transactions.

---

# 📝 15. WAL — How PostgreSQL Protects Committed Changes

Now imagine you update an account balance.

PostgreSQL changes the logical row value.

But what if the machine loses power before the modified data page is written to its final location?

How can the database recover?

PostgreSQL uses Write-Ahead Logging.

## 15.1 What Is WAL?

WAL records changes to database data structures so PostgreSQL can recover from crashes.

The central rule is:

**WAL must be safely written before the corresponding modified data page is written to its permanent data-file location.**

Visualise:

```text
             TRANSACTION
                  |
                  v
             MODIFY DATA
                  |
                  v
               WAL LOG
                  |
                  v
          FLUSH COMMIT RECORD
                  |
                  v
             COMMIT SUCCESS
                  |
                  v
        DATA PAGES WRITTEN LATER
```

This is a simplified durability illustration.

## 15.2 Why Is WAL Important?

It supports:

- Crash recovery.
- Durability.
- Physical replication.
- Point-in-time recovery when combined with suitable backups and archived WAL.

## 15.3 Inspect WAL Position

```sql
SELECT pg_current_wal_lsn();
```

LSN stands for Log Sequence Number.

It represents a position in the WAL stream.

## 15.4 WAL Files

WAL is stored in the `pg_wal` directory.

Never manually delete WAL files to free disk space.

PostgreSQL manages WAL retention according to its configuration and recovery requirements.

---

# 🚦 16. Checkpoints — Establishing Recovery Points

WAL can grow over time.

PostgreSQL periodically performs checkpoints.

A checkpoint ensures that modified data pages up to the checkpoint's recovery position have been written to storage, with the necessary recovery metadata.

This reduces the amount of WAL that must be replayed during crash recovery.

## 16.1 Visualisation

```text
        WAL RECORDS
             |
             v
       WAL WAL WAL WAL
             |
             v
          CHECKPOINT
             |
       +-----+-----+
       |           |
       v           v
   DIRTY PAGES   CHECKPOINT
     WRITTEN     POSITION
       |           |
       +-----+-----+
             |
             v
       RECOVERY START
```

## 16.2 Inspect Checkpoint Settings

```sql
SHOW checkpoint_timeout;
```

```sql
SHOW max_wal_size;
```

```sql
SHOW checkpoint_completion_target;
```

These settings influence checkpoint behaviour.

### Important

A checkpoint does not mean that every WAL file is immediately deleted.

WAL retention depends on additional factors such as:

- Replication slots.
- Archiving.
- Standby requirements.
- Checkpoint and WAL configuration.

---

# 🧹 17. Background Writer vs Checkpointer

These two processes are easy to confuse.

Let's separate their responsibilities.

| Component | Main responsibility |
|---|---|
| Background writer | Writes selected dirty shared buffers to storage |
| Checkpointer | Coordinates checkpoint operations and ensures required dirty buffers are written |

The background writer helps smooth out write activity.

The checkpointer performs a specific recovery-related function.

Neither process should be confused with the WAL writer.

---

# 🔄 18. Autovacuum — Automatic Database Maintenance

Remember MVCC?

Updates and deletes can leave obsolete tuple versions.

These old versions create dead-tuple cleanup requirements.

Autovacuum automates important maintenance operations.

## 18.1 Autovacuum Architecture

```text
          AUTOVACUUM LAUNCHER
                   |
          +--------+--------+
          |        |        |
          v        v        v
       WORKER 1 WORKER 2 WORKER 3
          |        |        |
          v        v        v
       VACUUM   VACUUM   ANALYZE
```

## 18.2 VACUUM

VACUUM makes dead tuple space reusable and performs related maintenance.

## 18.3 ANALYZE

ANALYZE collects statistics used by the query planner.

These statistics help estimate:

- Row counts.
- Value distributions.
- Selectivity.
- Other planning information.

## 18.4 Why Does Autovacuum Matter?

Without suitable maintenance:

- Dead tuples accumulate.
- Tables can become bloated.
- Planner statistics become stale.
- Transaction ID wraparound risks increase.

## 18.5 Inspect Table Statistics

```sql
SELECT
    relname,
    n_live_tup,
    n_dead_tup,
    last_vacuum,
    last_autovacuum,
    last_analyze,
    last_autoanalyze
FROM pg_stat_user_tables;
```

These are statistics, not exact real-time counts.

---

# 📚 19. System Catalogues — PostgreSQL's Own Metadata Database

PostgreSQL stores metadata about its own objects.

This metadata is maintained through system catalogues.

Examples include:

| Catalogue | Purpose |
|---|---|
| `pg_class` | Relations and related metadata |
| `pg_namespace` | Schemas |
| `pg_attribute` | Relation columns |
| `pg_type` | Data types |
| `pg_constraint` | Constraints |
| `pg_index` | Index metadata |
| `pg_database` | Database metadata |
| `pg_roles` | Role information |
| `pg_depend` | Object dependencies |

For example:

```sql
SELECT
    relname,
    relkind
FROM pg_class
WHERE relname = 'students';
```

This searches relation metadata.

Another example:

```sql
SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'students';
```

This uses the more portable information schema.

### Important

System catalogues are internal metadata structures.

Do not directly modify catalogue rows using ordinary DML.

Use supported SQL DDL commands.

---

# 🔌 20. Extensions Inside the Complete Architecture

In Module 33, we studied extensions.

Now connect them to the complete PostgreSQL engine.

An extension may add:

- SQL functions.
- Data types.
- Operators.
- Index operator classes.
- Aggregates.
- Native server-side functionality.

For example:

```sql
CREATE EXTENSION pg_trgm;
```

This makes trigram-related database functionality available.

A query can then use extension-provided operators:

```sql
SELECT *
FROM technologies
WHERE name % 'Postgres';
```

The extension integrates with the SQL and execution architecture.

Some extensions also interact with index access methods, planner hooks or other server internals.

The exact integration depends on the extension.

---

# 🔁 21. Replication — How PostgreSQL Shares Changes With Another Server

Suppose your application becomes popular.

You want another PostgreSQL server to maintain a copy of the primary database.

This is replication.

PostgreSQL supports physical streaming replication and logical replication.

## 21.1 Physical Replication

Physical replication transfers and replays WAL records.

Conceptually:

```text
             PRIMARY SERVER
                   |
                   v
                  WAL
                   |
                   v
              WAL SENDER
                   |
                   v
                NETWORK
                   |
                   v
             WAL RECEIVER
                   |
                   v
             STANDBY SERVER
                   |
                   v
              WAL REPLAY
```

A standby maintains a physical copy of the primary's database cluster state.

## 21.2 Logical Replication

Logical replication transfers logical row changes through a publication/subscription mechanism.

Conceptually:

```text
             PUBLISHER
                 |
                 v
             PUBLICATION
                 |
                 v
          LOGICAL CHANGES
                 |
                 v
             SUBSCRIBER
                 |
                 v
             SUBSCRIBED
               TABLES
```

## 21.3 Physical vs Logical Replication

| Feature | Physical | Logical |
|---|---|---|
| Replication unit | WAL-level physical changes | Logical row changes |
| Scope | Physical cluster state | Selected publications and tables |
| Typical use | Standby and HA | Selective data distribution |
| Data filtering | Not ordinary table-level filtering | Supports publication-based selection |
| Compatibility | Generally tightly coupled to compatible PostgreSQL versions and setup | Can support more flexible version combinations within documented compatibility limits |

### Important

Replication is not the same as backup.

Accidental deletion or corruption can also be replicated.

A reliable backup and recovery strategy is still necessary.

---

# 🔍 22. Complete Query Walkthrough — Follow One SQL Statement

Now let's combine everything.

Suppose DHritii executes:

```sql
SELECT
    lesson_id,
    title,
    completion_status
FROM lessons
WHERE student_id = 101
  AND completion_status = 'COMPLETED'
ORDER BY completed_at DESC
LIMIT 5;
```

Let's trace the request.

## Stage 1 — Application

The application creates and sends the SQL request.

## Stage 2 — Connection

The server accepts the connection according to its network and authentication configuration.

## Stage 3 — Backend

A backend process handles the client session.

## Stage 4 — Parser

PostgreSQL checks SQL syntax.

## Stage 5 — Analyser

It resolves:

- `lessons`.
- `lesson_id`.
- `title`.
- `completion_status`.
- `student_id`.
- `completed_at`.

## Stage 6 — Rewriter

Applicable rewrite rules are applied.

## Stage 7 — Planner

The planner evaluates possible access strategies.

For example:

- Sequential scan.
- Index scan.
- Bitmap scan.
- Sorting.
- A suitable combination.

## Stage 8 — Executor

The executor runs the selected plan.

## Stage 9 — Buffer Manager

Required pages are obtained from shared buffers or read into memory.

## Stage 10 — Storage

If required pages are not already available in memory caches, PostgreSQL obtains them from storage.

## Stage 11 — MVCC

The executor checks tuple visibility according to the transaction snapshot.

## Stage 12 — Sorting and Limiting

The result is ordered and restricted to the requested five rows.

## Stage 13 — Result Delivery

PostgreSQL returns the rows to the client.

### Complete Flow

```text
APPLICATION
    |
    v
NETWORK CONNECTION
    |
    v
AUTHENTICATION
    |
    v
BACKEND PROCESS
    |
    v
PARSER
    |
    v
ANALYSER
    |
    v
REWRITER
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
    +----------+----------+
    |                     |
    v                     v
BUFFER MANAGER       INDEX ACCESS
    |                     |
    +----------+----------+
               |
               v
         HEAP STORAGE
               |
               v
          MVCC CHECKS
               |
               v
       SORT / FILTER / LIMIT
               |
               v
         QUERY RESULT
               |
               v
          APPLICATION
```

This is a conceptual trace; actual execution can involve parallel workers, multiple plan nodes, cached pages and other optimisations.

---

# 💾 23. Complete Write Walkthrough — Follow One INSERT Statement

Now let's trace a write operation.

Suppose the application sends:

```sql
INSERT INTO accounts (
    account_id,
    balance
)
VALUES (
    101,
    5000
);
```

## Stage 1 — SQL Processing

The parser, analyser and planner process the statement.

## Stage 2 — Constraint Validation

PostgreSQL checks applicable constraints.

Examples:

- Data types.
- NOT NULL.
- CHECK.
- UNIQUE.
- FOREIGN KEY.

## Stage 3 — Locking

PostgreSQL acquires the required locks.

## Stage 4 — Heap Modification

A new tuple version is inserted into the table's storage structure.

## Stage 5 — Index Maintenance

Applicable indexes are updated.

## Stage 6 — WAL Generation

PostgreSQL generates WAL records describing the necessary changes.

## Stage 7 — Commit

The transaction commits.

With normal durable settings, PostgreSQL ensures the required WAL commit information is safely flushed before reporting successful commit.

## Stage 8 — Data Page Persistence

Modified data pages can be written later by background processes or other mechanisms.

### Write Flow

```text
             INSERT
               |
               v
         SQL PROCESSING
               |
               v
       CONSTRAINT CHECKS
               |
               v
            LOCKS
               |
               v
        HEAP MODIFICATION
               |
               v
        INDEX MODIFICATION
               |
               v
          WAL GENERATION
               |
               v
          COMMIT FLUSH
               |
               v
        COMMIT ACKNOWLEDGED
               |
               v
        DATA PAGE WRITE LATER
```

### Important

This is a conceptual sequence.

The exact ordering and interaction between heap changes, index changes, WAL records and commit processing are more detailed internally.

The essential durability rule is that the necessary WAL must be flushed before corresponding dirty data pages are written to their permanent locations.

---

# 🚨 24. Crash Recovery — What Happens When PostgreSQL Stops Unexpectedly?

Imagine:

- Power failure.
- Operating-system crash.
- Server restart after an unexpected shutdown.

Some data pages may not have been written to their final locations.

How does PostgreSQL recover?

It uses WAL.

## 24.1 Recovery Concept

```text
           DATABASE STARTUP
                  |
                  v
          CHECK RECOVERY STATE
                  |
                  v
          FIND RECOVERY POINT
                  |
                  v
            READ WAL RECORDS
                  |
                  v
             REDO CHANGES
                  |
                  v
          DATABASE CONSISTENCY
                  |
                  v
           ACCEPT CONNECTIONS
```

PostgreSQL replays required WAL records to restore the database to a consistent state.

Uncommitted transactions are not treated as successfully committed transactions merely because some of their physical changes were replayed.

MVCC transaction visibility ensures uncommitted work remains invisible.

### Important

Crash recovery is not identical to restoring from a backup.

Crash recovery uses the existing data files and WAL.

Backup restoration uses a backup plus any required WAL for recovery to the desired point.

---

# 🧪 25. Practical Architecture Observation Lab

Now let's inspect some architecture information from your PostgreSQL instance.

Run these queries in `psql`, pgAdmin or DBeaver.

## Lab 1 — PostgreSQL Version

```sql
SELECT version();
```

## Lab 2 — Data Directory

```sql
SHOW data_directory;
```

## Lab 3 — Port

```sql
SHOW port;
```

## Lab 4 — Shared Buffers

```sql
SHOW shared_buffers;
```

## Lab 5 — Work Memory

```sql
SHOW work_mem;
```

## Lab 6 — Maintenance Memory

```sql
SHOW maintenance_work_mem;
```

## Lab 7 — WAL Directory

The WAL directory is generally located inside the data directory as `pg_wal`.

Inspect the data directory on the server host.

## Lab 8 — Database Sizes

```sql
SELECT
    datname,
    pg_size_pretty(
        pg_database_size(datname)
    ) AS database_size
FROM pg_database;
```

## Lab 9 — Active Sessions

```sql
SELECT
    pid,
    usename,
    datname,
    state,
    wait_event_type,
    wait_event
FROM pg_stat_activity;
```

## Lab 10 — Buffer Statistics

```sql
SELECT
    datname,
    blks_hit,
    blks_read
FROM pg_stat_database;
```

These counters are cumulative statistics.

They need appropriate context when interpreting cache behaviour.

---

# 🏢 26. Industry Architecture — DHritii Database System

Let's connect the architecture to an actual application.

Suppose DHritii has:

- Web frontend.
- Android application.
- FastAPI backend.
- PostgreSQL database.
- AI learning retrieval.
- Event collection.
- Background processing.

A simplified architecture:

```text
                DHritii CLIENTS
                      |
          +-----------+-----------+
          |                       |
          v                       v
       WEB APP               ANDROID APP
          |                       |
          +-----------+-----------+
                      |
                      v
                FASTAPI BACKEND
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        AUTH        COURSES      EVENTS
          |           |           |
          +-----------+-----------+
                      |
                      v
                 POSTGRESQL
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
    STORAGE        EXTENSIONS     WAL / MVCC
       |              |              |
       +--------------+--------------+
                      |
                      v
                BACKUP / REPLICA
```

This architecture demonstrates how PostgreSQL can serve as the central transactional data store.

Other specialised systems may be introduced as the product evolves.

### Engineering Decisions

A production architecture must consider:

- Connection pooling.
- Query optimisation.
- Database authentication.
- Encryption.
- Transaction boundaries.
- Migration management.
- Index design.
- Backup and recovery.
- Monitoring.
- Replication.
- Capacity planning.

The database engine is only one part of the complete system.

---

# 🧯 27. Common Architecture Misunderstandings

| Misunderstanding | Correct understanding |
|---|---|
| PostgreSQL stores everything only on disk | It uses memory and persistent storage |
| Shared buffers are the only cache | The operating system also has a page cache |
| Every query uses an index | The planner chooses the estimated cheapest strategy |
| Every UPDATE overwrites a row in place | MVCC creates new row versions |
| VACUUM FULL and VACUUM are identical | They have different storage and locking behaviour |
| Background writer and checkpointer are the same | They have distinct responsibilities |
| WAL contains a simple SQL history | WAL is a physical recovery-oriented log stream |
| COMMIT means all table pages are immediately written | Required WAL is flushed; data pages can be written later |
| Replication is backup | Replication does not replace backup |
| A PostgreSQL backend is a thread | Standard client sessions are handled through backend processes |
| EXPLAIN executes a query | Ordinary EXPLAIN does not execute the query |
| Buffer read always means physical disk read | The OS page cache may satisfy it |
| A checkpoint removes all WAL | WAL retention depends on additional requirements |

---

# 🎓 28. AKTU Examination Preparation

## Important Definitions

**1. Client-Server Architecture**

A system architecture in which client applications communicate with a database server to request and manipulate data.

**2. Postmaster**

The main PostgreSQL server process responsible for server lifecycle and connection management.

**3. Backend Process**

A process that handles an individual client session.

**4. Shared Buffers**

A shared memory area used to cache database pages.

**5. WAL**

Write-Ahead Logging is PostgreSQL's mechanism for recording changes to support durability and recovery.

**6. Checkpoint**

A recovery-related operation that ensures required modified data pages are written to storage.

**7. MVCC**

Multi-Version Concurrency Control is a concurrency-control mechanism that allows transactions to access appropriate row versions.

**8. Buffer Manager**

The subsystem responsible for managing database pages in shared buffers.

**9. Query Planner**

The component responsible for selecting an execution strategy.

**10. Autovacuum**

An automatic maintenance mechanism that performs vacuuming and analysis operations.

**11. System Catalogue**

A database structure that stores metadata about database objects.

**12. Replication**

The process of maintaining another database server with changes from a source server.

## Important Questions

1. Explain PostgreSQL client-server architecture.
2. Explain the role of the postmaster process.
3. Explain PostgreSQL backend processes.
4. Describe PostgreSQL memory architecture.
5. Explain shared buffers.
6. Differentiate shared buffers and work memory.
7. Explain the SQL execution pipeline.
8. Explain query planner and executor.
9. Explain sequential scan and index scan.
10. Describe PostgreSQL physical storage architecture.
11. Explain heap pages and tuple structure.
12. Explain MVCC.
13. Explain the role of the lock manager.
14. Explain WAL and checkpoints.
15. Differentiate background writer and checkpointer.
16. Explain autovacuum.
17. Explain PostgreSQL system catalogues.
18. Explain physical and logical replication.
19. Describe crash recovery.
20. Explain the complete execution of an SQL query in PostgreSQL.

---

# 🧠 29. GATE-Style Conceptual Questions

### Question 1

Which PostgreSQL process manages the server lifecycle and connection establishment?

**Answer:** Postmaster.

### Question 2

Which memory area caches database pages?

**Answer:** Shared buffers.

### Question 3

What does `work_mem` control?

**Answer:** The base memory available for certain query operations such as sorting and hashing.

### Question 4

Which component chooses an execution plan?

**Answer:** Query planner.

### Question 5

Which component executes the selected plan?

**Answer:** Executor.

### Question 6

What is the purpose of WAL?

**Answer:** Durability and crash recovery.

### Question 7

What does a checkpoint accomplish?

**Answer:** It ensures required dirty data pages are written to storage and establishes a recovery position.

### Question 8

Which concurrency mechanism allows PostgreSQL to maintain multiple row versions?

**Answer:** MVCC.

### Question 9

Does VACUUM normally shrink the physical table file?

**Answer:** No. It generally makes space reusable.

### Question 10

Does a WAL buffer read always indicate a physical disk read?

**Answer:** No. The operating-system page cache may satisfy the read.

### Question 11

Does physical replication replace database backups?

**Answer:** No.

### Question 12

Which PostgreSQL mechanism helps recover after an unexpected crash?

**Answer:** WAL-based crash recovery.

---

# 🏆 30. Independent Engineering Challenges

### Challenge A — Architecture Mapping

Draw PostgreSQL's complete client-server architecture.

Identify every major process.

### Challenge B — Memory Investigation

Inspect shared_buffers, work_mem and maintenance_work_mem.

Explain their differences.

### Challenge C — Query Pipeline

Take one SQL query and explain its journey through parsing, analysis, rewriting, planning and execution.

### Challenge D — Execution Plan

Create a table, insert records and compare sequential and index-based query plans.

### Challenge E — MVCC Investigation

Open two database sessions.

Observe how concurrent transactions see different row versions.

### Challenge F — WAL Investigation

Inspect WAL positions before and after a transaction.

### Challenge G — Checkpoint Investigation

Study checkpoint settings and monitoring information available in your PostgreSQL version.

### Challenge H — Autovacuum Investigation

Generate updates and deletes.

Inspect dead-tuple statistics and autovacuum activity.

### Challenge I — Replication Architecture

Draw a primary-standby physical replication architecture.

Compare it with logical replication.

### Challenge J — Failure Recovery Design

Design a recovery plan covering:

- Database crash.
- Accidental deletion.
- Storage failure.
- Corrupted backup.
- Replication failure.

---

# 🏁 31. Mastery Checklist

| Competency | Evidence |
|---|---|
| Client-server architecture | Explain application-server communication |
| Connection lifecycle | Explain authentication and backend creation |
| Processes | Identify major PostgreSQL processes |
| Shared memory | Explain shared buffers and WAL buffers |
| Process memory | Explain work_mem and maintenance_work_mem |
| Query pipeline | Explain all major processing stages |
| Query planning | Compare execution strategies |
| Storage | Explain cluster, relations and heap pages |
| MVCC | Explain row-version visibility |
| Locking | Explain concurrency coordination |
| WAL | Explain write-ahead logging |
| Checkpoints | Explain checkpoint purpose |
| Autovacuum | Explain automatic maintenance |
| Catalogues | Inspect PostgreSQL metadata |
| Replication | Compare physical and logical replication |
| Recovery | Explain crash recovery |
| Integration | Trace one query and one write end-to-end |

**Mastery standard:** You should be able to explain how a PostgreSQL query moves through the server, how memory and storage interact, how MVCC and locking coordinate transactions, and how WAL and recovery protect committed data.

---

# 🔗 32. Knowledge Bridge — Next Module

We have now connected the major PostgreSQL components.

Let's review the L1 journey.

```text
                  POSTGRESQL L1
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       DATABASE       QUERY         ENGINE
       STRUCTURE     ENGINEERING    INTERNALS
          |             |             |
          v             v             v
       MODULES       MODULES       MODULES
       02–20         21–31         32–35
          |             |             |
          +-------------+-------------+
                        |
                        v
                  L1 INTEGRATION
                        |
                        v
                   MODULE 36
```

We now have one final Level 1 milestone.

## Next Module 36 — PostgreSQL L1 Capstone, Architecture Review and Mastery Assessment 🏆

Planned coverage:

1. Complete PostgreSQL L1 revision.
2. Database design review.
3. SQL query engineering review.
4. Constraints and integrity review.
5. Transaction and concurrency review.
6. Storage and indexing review.
7. WAL and recovery review.
8. Partitioning review.
9. Extension ecosystem review.
10. Advanced data modelling review.
11. Complete architecture walkthrough.
12. Integrated practical project.
13. Query-performance investigation.
14. Failure and recovery scenarios.
15. AKTU examination assessment.
16. GATE-style conceptual assessment.
17. Independent engineering challenges.
18. Evidence-based L1 mastery evaluation.

The capstone will connect the knowledge from Modules 02–35 into a practical PostgreSQL engineering exercise.

---

# ❤️ Final Engineering Thought

A beginner sees:

```sql
SELECT * FROM students;
```

And thinks:

"Database se records aa gaye!" 😎

A database engineer sees an entire system working behind that statement:

- A client connection.
- A backend process.
- SQL parsing.
- Semantic analysis.
- Query rewriting.
- Cost-based planning.
- Execution.
- Buffer management.
- Heap and index access.
- MVCC visibility.
- Result delivery.

And when data changes, WAL, locking, transaction management and recovery join the party. 😂

**Remember:** PostgreSQL is not just a place where data lives. It is a coordinated engine that manages how data is queried, changed, protected, stored and recovered. 🚀
