# SQLite L4 — Evaluate ⚖️
## Module 02 — SQLite vs PostgreSQL vs MySQL: Architecture and Workload Comparison ⚔️

**Suggested filename:** `02-sqlite-postgresql-mysql-architecture-and-workload-comparison.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L4 — Evaluate ⚖️  
**Technologies:** SQLite, PostgreSQL and MySQL 🗄️  
**Prerequisite:** SQLite L1–L3 and SQLite L4 Module 01 📚

---

# 1. Welcome to the Database Architecture Arena 🥊

Imagine three engineers receive exactly the same assignment. 😎

> Build a database system for an application that stores student records, examination results, courses and attendance. 🎓

Engineer A chooses SQLite.

Engineer B chooses PostgreSQL.

Engineer C chooses MySQL.

All three can create tables, insert records, execute SQL queries and manage transactions.

But their underlying database architectures are different.

And those differences affect:

- Application deployment.
- Connection management.
- Concurrent transactions.
- Storage.
- Recovery.
- Scalability.
- Administration.
- Operational complexity.

Our mission is to understand those differences. 🔍

## The Three Competitors



| Database | Architecture | Primary identity |
|---|---|---|
| SQLite | Embedded | Database engine inside the application |
| PostgreSQL | Client-server | Advanced relational database server |
| MySQL | Client-server | Relational database server with pluggable storage engines |

Important: These are architectural descriptions, not rankings. ⚖️

---

# 2. First Understand the Biggest Difference — Where Does the Database Live? 🧠

Before comparing SQL, indexes or transactions, understand where the database engine actually runs.

Imagine a restaurant. 🍽️

There are two possible arrangements.

### Arrangement A — The Kitchen Is Inside Your House 🏠

You prepare food directly in your own kitchen.

You do not need to contact a separate restaurant.

This resembles SQLite's embedded architecture.

### Arrangement B — You Order From a Restaurant 🏢

You send an order to a separate kitchen.

The restaurant prepares the food and sends the result back.

This resembles a client-server database architecture.

Let's understand technically.

## 2.1 SQLite — Embedded Architecture 📱

SQLite is an embedded database engine.

The application uses SQLite as a software library.

There is normally no separate database server process required.

```text
             APPLICATION
                  |
                  v
          APPLICATION CODE
                  |
                  v
           SQLITE LIBRARY
                  |
          +-------+-------+
          |               |
          v               v
       SQL ENGINE       PAGER
          |               |
          v               v
        B-TREE        FILE SYSTEM
                          |
                          v
                   DATABASE FILE
```

The application and SQLite library normally execute inside the same process.

The database is commonly stored in a local file.

Example:

```text
my_application/
│
├── app.py
├── database.py
│
└── data/
    └── application.db
```

The application directly uses the database library.

### Important Characteristics

- No separate database server process is required.
- Database access happens through an embedded library.
- Database storage is commonly file-based.
- Application deployment can be relatively simple.
- Application and database share the same process boundary.

SQLite is particularly useful for mobile, desktop, embedded and local-first applications.

## 2.2 PostgreSQL — Client-Server Architecture 🐘

PostgreSQL uses a client-server architecture.

The application connects to a running PostgreSQL server.

```text
             APPLICATION
                  |
                  v
            DATABASE CLIENT
                  |
                  v
              NETWORK
                  |
                  v
           POSTGRESQL SERVER
                  |
          +-------+-------+
          |               |
          v               v
       SQL ENGINE      STORAGE
          |               |
          v               v
       EXECUTION       DATA FILES
```

The application sends requests to the PostgreSQL server.

The server processes them and returns results.

### Important Characteristics

- Dedicated server process architecture.
- Network-based client communication is supported.
- Centralised database management.
- Server-side roles and privileges.
- Advanced transaction and concurrency facilities.
- Replication and extension ecosystem.

PostgreSQL is suitable for many multi-user and server-side applications.

## 2.3 MySQL — Client-Server Architecture 🐬

MySQL also uses a client-server architecture.

Applications connect to a MySQL server, which processes SQL statements and manages database storage.

```text
             APPLICATION
                  |
                  v
             MYSQL CLIENT
                  |
                  v
               NETWORK
                  |
                  v
              MYSQL SERVER
                  |
          +-------+-------+
          |               |
          v               v
       SQL LAYER      STORAGE ENGINE
                          |
                    +-----+-----+
                    |           |
                    v           v
                 INNODB      OTHER
                             ENGINES
```

One important feature of MySQL is its storage-engine architecture.

Different storage engines can provide different storage and transaction behaviour.

InnoDB is the default storage engine in modern MySQL configurations and is the primary focus of our engineering comparison.

---

# 3. Embedded vs Client-Server — The Architecture Comparison ⚖️

| Feature | SQLite | PostgreSQL | MySQL |
|---|---|---|---|
| Architecture | Embedded | Client-server | Client-server |
| Separate server process | Normally unnecessary | Required for normal server deployment | Required for normal server deployment |
| Database engine | Application-linked library | Database server | Database server |
| Communication | Function/API calls | Client-server protocol | Client-server protocol |
| Common storage | Local database file | Server-managed storage | Server-managed storage |
| Central administration | Application responsibility | Server administration | Server administration |
| Built-in server accounts | No | Yes | Yes |
| Network service | Not built into core database model | Yes | Yes |

## Why Does This Difference Matter?

Imagine you have a desktop notes application.

With SQLite:

```text
NOTES APPLICATION
       |
       v
SQLITE LIBRARY
       |
       v
notes.db
```

The application can access its local database without depending on a separate database server.

Now imagine a university application.

```text
STUDENT APP
      |
      v
UNIVERSITY API
      |
      v
DATABASE SERVER
      |
      v
CENTRALISED DATA
```

A server database can provide a central shared data service.

The correct choice depends on deployment and workload requirements.

---

# 4. What Happens When an Application Executes SQL? ⚙️

All three databases process SQL, but their internal execution architectures differ.

Let's follow one SQL query.

```sql
SELECT name
FROM students
WHERE id = 101;
```

## 4.1 SQLite Query Execution

Conceptually:

```text
SQL STATEMENT
      |
      v
SQL PARSER
      |
      v
SEMANTIC ANALYSIS
      |
      v
QUERY PLANNER
      |
      v
CODE GENERATION
      |
      v
VIRTUAL DATABASE ENGINE
      |
      v
B-TREE ACCESS
      |
      v
RESULT
```

SQLite's Virtual Database Engine (VDBE) executes generated bytecode.

Its storage and page-management components coordinate database access.

## 4.2 PostgreSQL Query Execution

Conceptually:

```text
CLIENT SQL
    |
    v
POSTGRESQL BACKEND
    |
    v
PARSER
    |
    v
REWRITER
    |
    v
PLANNER / OPTIMIZER
    |
    v
EXECUTOR
    |
    v
BUFFER MANAGER
    |
    v
STORAGE
    |
    v
RESULT
```

PostgreSQL uses a sophisticated planner and executor architecture.

Its backend processes handle client sessions and SQL execution.

## 4.3 MySQL Query Execution

Conceptually:

```text
CLIENT SQL
    |
    v
MYSQL SERVER
    |
    v
PARSER
    |
    v
RESOLVER / OPTIMIZER
    |
    v
EXECUTION ENGINE
    |
    v
STORAGE ENGINE INTERFACE
    |
    v
INNODB
    |
    v
BUFFER POOL / STORAGE
    |
    v
RESULT
```

MySQL separates much of its SQL processing from storage-engine implementation.

This architecture allows different storage engines to provide different storage behaviour.

These diagrams are simplified conceptual representations; actual execution paths include additional components and version-specific details.

---

# 5. Storage Architecture — Where Is the Data Actually Stored? 💾

Now let's investigate the storage layer.

## 5.1 SQLite Storage

SQLite commonly stores a database in one file.

Example:

```text
college.db
```

Inside that file are:

- Database header.
- Database pages.
- B-tree structures.
- Table records.
- Index structures.
- Other database metadata.

SQLite uses a pager to coordinate page access and storage operations.

Important related concepts:

- Database pages.
- B-tree pages.
- Free-list pages.
- Overflow pages.
- WAL.
- Rollback journal.

### Visualisation

```text
             college.db
                 |
        +--------+--------+
        |        |        |
        v        v        v
      PAGE 1   PAGE 2   PAGE 3
        |        |        |
        v        v        v
      HEADER   TABLE     INDEX
```

This is schematic, not a literal one-page-per-object layout.

## 5.2 PostgreSQL Storage

PostgreSQL manages database storage through its server architecture.

Important concepts:

- Relation files.
- Heap storage.
- Index storage.
- Shared buffers.
- WAL.
- Checkpoints.
- Vacuum.
- Tablespaces.

### Visualisation

```text
          POSTGRESQL SERVER
                  |
          +-------+-------+
          |               |
          v               v
      SHARED BUFFERS     WAL
          |               |
          v               v
      DATA PAGES       WAL FILES
          |
          v
       STORAGE
```

PostgreSQL uses shared buffers to cache database pages in server memory.

## 5.3 MySQL InnoDB Storage

InnoDB is a transactional storage engine.

Important components:

- Buffer pool.
- Tablespaces.
- Data pages.
- Index structures.
- Redo log.
- Undo information.
- Change buffering in applicable configurations.
- Doublewrite mechanism.

### Visualisation

```text
             MYSQL SERVER
                   |
                   v
                INNODB
                   |
         +---------+---------+
         |         |         |
         v         v         v
      BUFFER     REDO      UNDO
       POOL       LOG       DATA
         |         |         |
         +---------+---------+
                   |
                   v
              DATA STORAGE
```

The InnoDB buffer pool caches data and index pages.

The redo log supports recovery of committed changes after crashes.

Undo information supports transaction rollback and consistent reads.

---

# 6. Storage Comparison — SQLite vs PostgreSQL vs MySQL 🔬

| Feature | SQLite | PostgreSQL | MySQL with InnoDB |
|---|---|---|---|
| Primary storage model | Database file | Server-managed relations | InnoDB tablespaces |
| Main page structure | B-tree pages | Heap and index pages | InnoDB pages and indexes |
| Memory caching | Page cache | Shared buffers plus OS cache | InnoDB buffer pool plus OS cache |
| Recovery log | WAL or rollback journal | WAL | Redo log and undo mechanisms |
| Storage management | Embedded pager and VFS | Server storage subsystem | Storage-engine subsystem |
| Main architecture focus | Embedded persistence | Relational server engine | Pluggable storage engines |

Do not assume the storage systems are identical just because they all use pages and indexes.

Their internal structures and recovery protocols differ.

---

# 7. SQL and Relational Features — What Can They Actually Do? 🧩

All three systems support relational data modelling and SQL.

But SQL dialects and feature implementations are not identical.

## 7.1 Table Creation

SQLite:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

PostgreSQL:

```sql
CREATE TABLE students (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL
);
```

MySQL:

```sql
CREATE TABLE students (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);
```

Notice the differences:

- SQLite uses dynamic typing with type affinity.
- PostgreSQL uses a richer, more strongly enforced type system.
- MySQL uses its own type system and SQL dialect.

## 7.2 Data Types

| Data category | SQLite | PostgreSQL | MySQL |
|---|---|---|---|
| Integer | INTEGER storage class | SMALLINT, INTEGER, BIGINT | TINYINT, SMALLINT, INT, BIGINT |
| Decimal | INTEGER or REAL representation; exact decimal design requires care | NUMERIC / DECIMAL | DECIMAL |
| Text | TEXT storage class | TEXT, VARCHAR, CHAR | CHAR, VARCHAR, TEXT family |
| Binary | BLOB | BYTEA | BINARY, VARBINARY, BLOB family |
| Date/time | Commonly TEXT, INTEGER or REAL representation | Dedicated temporal types | Dedicated temporal types |
| JSON | JSON functions and JSON support, version/build dependent | JSON / JSONB | JSON |
| Boolean | No separate Boolean storage class | BOOLEAN | BOOLEAN alias to TINYINT(1) |

SQLite's dynamic typing does not mean data types are irrelevant.

It means SQLite's typing and affinity rules differ from the traditional rigid typing model.

## 7.3 Constraints

All three systems support important relational integrity concepts, including:

- PRIMARY KEY.
- UNIQUE.
- NOT NULL.
- CHECK.
- FOREIGN KEY.

However, enforcement details and configuration matter.

For example, SQLite foreign-key enforcement must be enabled on each connection:

```sql
PRAGMA foreign_keys = ON;
```

PostgreSQL and MySQL also have engine-specific constraint behaviour and configuration considerations.

## 7.4 Views

All three support views.

A view represents a stored query definition.

Example:

```sql
CREATE VIEW cse_students AS
SELECT id, name
FROM students
WHERE department = 'CSE';
```

A normal view is not automatically a physically stored copy of the query result.

PostgreSQL additionally supports materialized views as a separate feature.

## 7.5 Stored Procedures and Functions

PostgreSQL and MySQL support server-side routine functionality.

SQLite provides application-defined SQL functions and supports triggers, but does not provide an equivalent built-in server-side stored-procedure environment.

This difference matters when evaluating where business logic should execute.

---

# 8. Transaction Architecture — The Most Important Comparison 🔐

A transaction is a group of database operations treated as one logical unit.

Remember our bank transfer example.

```text
ACCOUNT A: -500
ACCOUNT B: +500
```

Both operations should succeed together.

If one fails, the transaction should be rolled back.

All three databases support transactions, but their internal mechanisms and concurrency models differ.

## 8.1 SQLite Transactions

SQLite supports ACID transactions.

Its important transaction characteristics include:

- Atomic transactions.
- Rollback-journal mode.
- WAL mode.
- Transaction isolation.
- Serialised writes per database file.

Example:

```sql
BEGIN IMMEDIATE;

UPDATE accounts
SET balance = balance - 500
WHERE id = 1;

UPDATE accounts
SET balance = balance + 500
WHERE id = 2;

COMMIT;
```

`BEGIN IMMEDIATE` attempts to obtain write access at transaction start.

This can help avoid certain read-to-write upgrade conflicts.

## 8.2 PostgreSQL Transactions

PostgreSQL uses MVCC.

MVCC stands for Multi-Version Concurrency Control.

Imagine two users accessing the same record.

Instead of forcing every reader to wait for every writer, PostgreSQL can provide readers with appropriate row versions according to transaction visibility rules.

```text
           TRANSACTION A
                 |
                 v
            OLD VERSION
                 |
                 v
          TRANSACTION B
                 |
                 v
            NEW VERSION
```

This is a conceptual simplification.

PostgreSQL uses tuple visibility rules, transaction identifiers and vacuum-related maintenance to manage row versions.

## 8.3 MySQL InnoDB Transactions

InnoDB also uses MVCC.

Its transaction mechanisms involve:

- Undo information.
- Redo logging.
- Record and gap locking in relevant cases.
- Consistent reads.
- Transaction isolation levels.

InnoDB supports concurrent transactions while maintaining transactional consistency.

## 8.4 Transaction Comparison

| Feature | SQLite | PostgreSQL | MySQL InnoDB |
|---|---|---|---|
| ACID transactions | Yes | Yes | Yes |
| MVCC | Snapshot-based behaviour, especially in WAL mode | Yes | Yes |
| Concurrent writers | One at a time per database file | Multiple transactions can write concurrently subject to conflicts | Multiple transactions can write concurrently subject to conflicts |
| WAL or redo | WAL / rollback journal | WAL | Redo log |
| Undo mechanism | Rollback journal or WAL-based transactional mechanisms | MVCC tuple versions and vacuum | Undo logs |
| Isolation support | Serializable behaviour with serialised writes; snapshot behaviour in WAL | Multiple isolation levels | Multiple isolation levels |
| Savepoints | Yes | Yes | Yes |

### Important Engineering Lesson ⚠️

SQLite's one-writer-at-a-time model is not the same as saying SQLite cannot handle concurrent workloads.

It can support concurrent readers and short transactional writes.

But when many independent writers need to modify the same database file concurrently, the write-serialisation model becomes an important evaluation factor.

---

# 9. Concurrency — How Many People Can Work at Once? 👥

Imagine three students using a shared library database.

They perform:

- Student A reads a book record.
- Student B reads a book record.
- Student C updates a book record.

Let's see how each database architecture handles concurrent operations.

## 9.1 SQLite

```text
READER A --------+
                 |
READER B --------+------> DATABASE
                 |
WRITER A --------+

WRITER B --------> WAITS / CONTENTION
```

SQLite supports multiple readers.

Write transactions are serialised per database file.

WAL mode permits readers and a writer to coexist in many circumstances.

## 9.2 PostgreSQL

```text
CLIENT A ------> BACKEND A
CLIENT B ------> BACKEND B
CLIENT C ------> BACKEND C
                     |
                     v
               POSTGRESQL
                  STORAGE
```

PostgreSQL uses multiple backend processes and MVCC to support concurrent transaction processing.

Conflicting writes can still block or fail depending on locks and transaction behaviour.

## 9.3 MySQL InnoDB

```text
CLIENT A ------+
               |
CLIENT B ------+----> MYSQL SERVER
               |           |
CLIENT C ------+           v
                         INNODB
                            |
                            v
                    TRANSACTION ENGINE
```

InnoDB supports concurrent transactions using MVCC and locking mechanisms.

Conflicts, deadlocks and lock waits still require engineering attention.

## Important Distinction

A database supporting many connections does not mean every operation can execute without waiting.

Always investigate:

- Transaction conflicts.
- Lock contention.
- Connection limits.
- Long-running queries.
- Resource saturation.

---

# 10. Indexing Architecture — How Do Databases Find Records? 🔎

Imagine a library with 100,000 books.

Without a catalogue, you might inspect every book to find one title.

An index is like a library catalogue.

It helps locate information efficiently.

All three databases support indexes, but their implementation and available index types differ.

## 10.1 SQLite Indexes

SQLite uses B-tree structures for its ordinary table and index organisation.

It supports:

- Single-column indexes.
- Composite indexes.
- Unique indexes.
- Partial indexes.
- Expression indexes.
- Covering indexes through appropriate index design.

Example:

```sql
CREATE INDEX idx_students_department
ON students(department);
```

## 10.2 PostgreSQL Indexes

PostgreSQL supports several index access methods.

Examples:

- B-tree.
- Hash.
- GiST.
- SP-GiST.
- GIN.
- BRIN.

These index types serve different workloads.

For example:

- B-tree is commonly used for equality and range operations.
- GIN can be useful for certain JSONB and full-text search workloads.
- BRIN can be useful for large tables with suitable physical data correlation.

## 10.3 MySQL InnoDB Indexes

InnoDB primarily uses B-tree-based indexes.

Important concepts:

- Clustered primary-key index.
- Secondary indexes.
- Composite indexes.
- Covering indexes.
- Prefix indexes in supported contexts.
- Full-text indexes.

The clustered primary-key structure is an important part of InnoDB storage architecture.

## Index Comparison

| Feature | SQLite | PostgreSQL | MySQL InnoDB |
|---|---|---|---|
| B-tree indexes | Yes | Yes | Yes |
| Composite indexes | Yes | Yes | Yes |
| Partial indexes | Yes | Yes, with richer predicate support | No equivalent general partial-index feature |
| Expression indexes | Yes | Yes | Functional indexes supported in modern versions |
| Full-text search | FTS extensions/modules | Native full-text search | Full-text indexes |
| Specialised index methods | More limited | Broad selection | Engine-specific capabilities |

Do not create indexes merely because a database supports them.

Every index adds storage and write-maintenance costs.

---

# 11. Connection Management — How Does the Application Connect? 🔌

## 11.1 SQLite Connections

An application opens a connection through the SQLite library.

Python example:

```python
import sqlite3

connection = sqlite3.connect(
    "college.db"
)

cursor = connection.cursor()

cursor.execute("""
SELECT name
FROM students
""")

rows = cursor.fetchall()

for row in rows:
    print(row)

connection.close()
```

No separate SQLite server needs to be contacted.

The application uses the database library directly.

## 11.2 PostgreSQL Connections

Applications commonly connect using:

- Hostname.
- Port.
- Database name.
- Username.
- Password or another authentication method.

Example using Python:

```python
import psycopg

connection = psycopg.connect(
    "host=localhost "
    "dbname=college "
    "user=app_user "
    "password=example"
)
```

This requires a PostgreSQL server to be running and accessible.

## 11.3 MySQL Connections

Applications connect using similar client-server connection parameters.

Example:

```python
import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="app_user",
    password="example",
    database="college"
)
```

The example assumes the appropriate connector package and server are configured.

## 11.4 Why Connection Pooling Matters

Opening and managing many server connections can create resource overhead.

Connection pooling maintains a controlled collection of reusable connections.

This is particularly important in server-side applications.

SQLite applications may also manage connection reuse, but SQLite connections are not equivalent to remote server sessions.

Connection ownership and thread-safety must be designed carefully.

---

# 12. Security Architecture — Who Can Access the Database? 🔐

Security is another important difference.

## 12.1 SQLite Security

SQLite does not have a built-in database-server user and role system comparable to PostgreSQL or MySQL.

Security is primarily enforced through:

- Operating-system file permissions.
- Application authentication.
- Application authorisation.
- File and directory access controls.
- Encryption strategy.
- Secure backup handling.

Example:

```text
USER
 |
 v
APPLICATION AUTHENTICATION
 |
 v
APPLICATION AUTHORISATION
 |
 v
SQLITE DATABASE FILE
```

Anyone with sufficient file access may potentially access the database outside the application.

Therefore, file permissions and application security are critical.

## 12.2 PostgreSQL Security

PostgreSQL supports:

- Database roles.
- Login roles.
- Role memberships.
- Privileges.
- Schema permissions.
- Row-level security.
- Authentication configuration.
- TLS-protected network connections.

## 12.3 MySQL Security

MySQL supports:

- User accounts.
- Privileges.
- Role management.
- Authentication plugins.
- TLS connections.
- Access-control mechanisms.

## Security Comparison

| Feature | SQLite | PostgreSQL | MySQL |
|---|---|---|---|
| Native server users | No | Yes | Yes |
| Database roles | No equivalent server-role system | Yes | Yes |
| File-system permissions | Important | Important | Important |
| Network authentication | Not a built-in server model | Yes | Yes |
| Row-level security | Not built in | Yes | Different approaches; not equivalent to PostgreSQL RLS |
| Encryption | External solutions or application design | Deployment/configuration dependent | Deployment/configuration dependent |

Encryption capabilities and configuration should always be evaluated against the exact product version and deployment.

---

# 13. Deployment Architecture — How Do We Ship the Database? 🚀

## 13.1 SQLite Deployment

Example:

```text
DESKTOP APPLICATION
       |
       v
SQLITE LIBRARY
       |
       v
LOCAL DATABASE FILE
```

Advantages:

- No separate database server to deploy.
- Simple local installation.
- Suitable for embedded applications.
- Low operational overhead for local storage.

Important concerns:

- Database file permissions.
- Backup lifecycle.
- Local storage capacity.
- Application upgrades.
- Data migration.
- File-level access security.

## 13.2 PostgreSQL Deployment

Example:

```text
WEB APPLICATION
       |
       v
DATABASE CLIENT
       |
       v
NETWORK
       |
       v
POSTGRESQL SERVER
       |
       v
PERSISTENT STORAGE
```

Operational responsibilities include:

- Server installation.
- Authentication.
- Configuration.
- Monitoring.
- Backup.
- Recovery.
- Updates.
- Connection management.

## 13.3 MySQL Deployment

Example:

```text
WEB APPLICATION
       |
       v
DATABASE CLIENT
       |
       v
NETWORK
       |
       v
MYSQL SERVER
       |
       v
INNODB STORAGE
```

Operational responsibilities include:

- Server configuration.
- User and privilege management.
- Storage-engine management.
- Backup.
- Recovery.
- Replication.
- Monitoring.
- Maintenance.

---

# 14. Replication and Distributed Architecture 🌐

Now let's discuss an important limitation and distinction.

SQLite is an embedded database engine.

It does not provide a built-in distributed database cluster equivalent to PostgreSQL or MySQL server replication systems.

Applications can build synchronisation and replication around SQLite, but those require additional architecture.

## 14.1 SQLite

Possible application-level architecture:

```text
DEVICE A
   |
 SQLITE
   |
   v
SYNC SERVICE
   |
   v
CENTRAL API
   |
   v
CENTRAL DATABASE
```

The synchronisation service must define:

- Conflict resolution.
- Duplicate detection.
- Retry behaviour.
- Ordering.
- Data ownership.
- Authentication.

## 14.2 PostgreSQL

PostgreSQL supports several replication mechanisms, including:

- Physical streaming replication.
- Logical replication.

These have different purposes and operational characteristics.

## 14.3 MySQL

MySQL supports replication architectures including:

- Asynchronous replication.
- Semisynchronous replication.
- Group Replication in appropriate deployments.

These systems require careful configuration and operational management.

## Important Lesson ⚠️

Replication is not the same as backup.

A replicated system may also replicate accidental deletion or unwanted changes.

A proper recovery strategy still needs independent backups.

---

# 15. Which Database Should You Choose? 🤔

Now let's apply everything.

## Scenario A — Offline Notes Application 📝

Requirements:

- Local data.
- One primary device.
- Offline operation.
- Simple deployment.
- Moderate database activity.

SQLite is a strong candidate.

Why?

Its embedded architecture fits the local-storage requirement.

## Scenario B — Multi-User University Platform 🎓

Requirements:

- Centralised records.
- Multiple application servers.
- Concurrent transactions.
- Central user and role management.
- Server-side administration.

PostgreSQL or MySQL are strong candidates.

The final decision depends on the detailed workload and operational requirements.

## Scenario C — Local Desktop AI Assistant 🤖

Requirements:

- Local conversation metadata.
- Offline functionality.
- Device-local preferences.
- Local caching.
- Moderate local transactions.

SQLite may be a strong candidate.

If the system requires large-scale shared data or specialised vector retrieval, additional technologies may be evaluated separately.

## Scenario D — Large Analytical Platform 📊

Requirements:

- Large datasets.
- Complex aggregations.
- Historical analysis.
- Analytical throughput.

PostgreSQL, MySQL and SQLite should not automatically be treated as equivalent candidates.

Specialised analytical systems may also be worth evaluating.

---

# 16. Decision Matrix — Compare the Three Technologies ⚖️

This is a qualitative architecture comparison, not a universal performance ranking.

| Evaluation factor | SQLite | PostgreSQL | MySQL |
|---|---|---|---|
| Embedded deployment | Excellent fit | Requires server architecture | Requires server architecture |
| Local-first storage | Excellent fit | Possible, but generally not its primary deployment model | Possible, but generally not its primary deployment model |
| Central multi-user access | Requires an application layer or separate architecture | Strong fit | Strong fit |
| Concurrent writes | Serialised per database file | Supports concurrent writers with conflict management | Supports concurrent writers with conflict management |
| Server-side roles | No native server role model | Yes | Yes |
| Advanced index methods | More limited | Extensive | Engine-specific |
| Built-in replication ecosystem | No equivalent built-in server replication architecture | Yes | Yes |
| Operational complexity | Often low for local deployment | Requires server operations | Requires server operations |
| Application-local persistence | Strong fit | Usually unnecessary complexity | Usually unnecessary complexity |

---

# 17. Practical Laboratory 01 — Build the Same Schema in Three Databases 🧪

Create a student-management schema in each database.

### SQLite

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT NOT NULL
);
```

### PostgreSQL

```sql
CREATE TABLE students (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL
);
```

### MySQL

```sql
CREATE TABLE students (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL
);
```

Now compare:

1. Schema definition.
2. Data types.
3. Constraints.
4. Insert behaviour.
5. Query syntax.
6. Index creation.
7. Transaction behaviour.

Document all dialect differences.

---

# 18. Practical Laboratory 02 — Compare Query Behaviour 🔬

Use the same logical query:

```sql
SELECT id, name
FROM students
WHERE department = 'CSE';
```

For each database:

1. Create the same logical dataset.
2. Add an appropriate index.
3. Run the query.
4. Inspect the execution plan.
5. Measure execution time.
6. Repeat the experiment.
7. Document the database version.
8. Document the machine configuration.

SQLite:

```sql
EXPLAIN QUERY PLAN
SELECT id, name
FROM students
WHERE department = 'CSE';
```

PostgreSQL:

```sql
EXPLAIN ANALYZE
SELECT id, name
FROM students
WHERE department = 'CSE';
```

MySQL:

```sql
EXPLAIN ANALYZE
SELECT id, name
FROM students
WHERE department = 'CSE';
```

Important:

`EXPLAIN ANALYZE` executes the statement in PostgreSQL and MySQL versions that support it.

Use read-only queries for this laboratory unless you deliberately design a safe transactional experiment.

Do not compare plan output formats as if they were identical.

---

# 19. Practical Laboratory 03 — Investigate Transaction Behaviour 🔐

Create a simple transaction experiment.

Questions:

- How does each database begin a transaction?
- How does it commit?
- How does it roll back?
- How are concurrent readers handled?
- How are conflicting writes handled?
- What isolation levels are supported?
- What happens when a transaction fails?

Create two connections where supported.

Test:

```text
CONNECTION A
     |
     v
BEGIN TRANSACTION
     |
     v
UPDATE RECORD
     |
     v
WAIT
```

Meanwhile:

```text
CONNECTION B
     |
     v
READ OR UPDATE RECORD
```

Record the actual behaviour.

Never assume the same concurrency outcome across all three databases.

---

# 20. Practical Laboratory 04 — Architecture Comparison Report 📄

Create:

`relational-database-architecture-comparison.md`

Include:

```text
1. Database overview

2. Architecture comparison

3. Storage architecture

4. Query execution architecture

5. Transaction architecture

6. Concurrency model

7. Indexing capabilities

8. Connection management

9. Security model

10. Deployment architecture

11. Replication and recovery

12. Workload suitability

13. Strengths and limitations

14. Evidence and references

15. Final observations
```

Your report should distinguish documented capabilities from your own experimental findings.

---

# 21. DHritii Companion OS — Architecture Evaluation Exercise 🌐

Now connect this knowledge to our long-term engineering project.

Imagine DHritii has three major data environments.

### Environment A — User Device

Stores:

- Local preferences.
- Offline learning progress.
- Local task state.
- Temporary application metadata.

SQLite is a strong candidate.

### Environment B — Central Application Backend

Stores:

- Shared user records.
- Server-side learning state.
- Central application data.
- Shared transactional information.

PostgreSQL or MySQL can be evaluated.

### Environment C — Semantic Retrieval

Stores or indexes:

- Embeddings.
- Vector representations.
- Retrieval metadata.

PostgreSQL with pgvector and Qdrant may be candidates.

But remember:

Do not introduce Qdrant simply because it is a vector database.

First establish whether the workload justifies a specialised vector-search system.

## Candidate Architecture

```text
                   DHRITII COMPANION OS
                            |
             +--------------+--------------+
             |              |              |
             v              v              v
          DEVICE          SERVER        RETRIEVAL
             |              |              |
             v              v              v
          SQLITE       POSTGRESQL      VECTOR ENGINE
             |              |              |
             +--------------+--------------+
                            |
                            v
                    APPLICATION SERVICES
```

This is a conceptual candidate architecture.

The final design must define data ownership, synchronisation, consistency and failure boundaries.

---

# 22. Common Misconceptions — Database Edition 🚫

| Misconception | Correct understanding |
|---|---|
| SQLite is not a real database | SQLite is a complete relational database engine |
| SQLite cannot handle concurrent readers | It supports concurrent readers |
| PostgreSQL automatically wins every comparison | Suitability depends on workload |
| MySQL and PostgreSQL are internally identical | Their architectures and implementation details differ |
| All three use exactly the same transaction model | Their concurrency and recovery mechanisms differ |
| More indexes always mean better performance | Indexes create maintenance and storage costs |
| Replication replaces backups | Replication and backup solve different problems |
| A database with more features is always better | Unused complexity can be a disadvantage |
| More connections always mean more throughput | Connections can create contention and resource overhead |
| A client-server database is automatically distributed | Client-server and distributed architectures are different concepts |

---

# 23. AKTU Examination Preparation 🎓

## Short Questions

1. Define embedded database architecture.
2. What is client-server database architecture?
3. Differentiate SQLite and PostgreSQL.
4. What is InnoDB?
5. Define MVCC.
6. What is a database buffer pool?
7. What is PostgreSQL WAL?
8. What is a clustered index?
9. What is database replication?
10. What is connection pooling?
11. Explain SQLite's transaction model.
12. What is the role of the PostgreSQL backend process?

## Long Questions

### Q1. Explain embedded and client-server database architecture with diagrams.

Include:

- Embedded architecture.
- Client-server architecture.
- SQLite.
- PostgreSQL.
- MySQL.
- Advantages and limitations.

### Q2. Compare SQLite, PostgreSQL and MySQL.

Include:

- Architecture.
- Storage.
- Transactions.
- Concurrency.
- Indexes.
- Security.
- Deployment.

### Q3. Explain MVCC.

Include:

- Multiple versions.
- Transaction visibility.
- Consistent reads.
- PostgreSQL and InnoDB examples.

### Q4. Explain database storage architecture.

Include:

- Database pages.
- Buffer management.
- Storage engine.
- WAL and redo logging.
- Recovery.

---

# 24. GATE-Oriented Concept Checks 🧠

### Question 1

Which database uses an embedded architecture?

A. PostgreSQL  
B. MySQL  
C. SQLite  
D. All three necessarily require a separate server

**Answer: C.**

### Question 2

What does MVCC stand for?

A. Multiple Variable Cache Control  
B. Multi-Version Concurrency Control  
C. Managed Virtual Connection Control  
D. Memory Version Cache Configuration

**Answer: B.**

### Question 3

Which storage engine is central to modern MySQL transactional workloads?

A. InnoDB  
B. VDBE  
C. HeapDB  
D. Pager

**Answer: A.**

### Question 4

Which statement about SQLite is correct?

A. It requires a dedicated database server.  
B. It uses an embedded database engine.  
C. It cannot execute SQL transactions.  
D. It cannot create indexes.

**Answer: B.**

### Question 5

Which database architecture normally requires a separate server process?

A. SQLite embedded deployment  
B. PostgreSQL server deployment  
C. Both SQLite and PostgreSQL in all deployments  
D. Neither

**Answer: B.**

---

# 25. Final Engineering Assignment 🏆

Build a comparative engineering report for the three databases.

## Required Project Structure

```text
module-02/
│
├── README.md
│
├── sqlite/
│   ├── architecture.md
│   ├── storage.md
│   ├── transactions.md
│   └── security.md
│
├── postgresql/
│   ├── architecture.md
│   ├── storage.md
│   ├── transactions.md
│   └── security.md
│
├── mysql/
│   ├── architecture.md
│   ├── storage.md
│   ├── transactions.md
│   └── security.md
│
├── experiments/
│   ├── schema-comparison.md
│   ├── query-comparison.md
│   └── transaction-comparison.md
│
└── reports/
    └── architecture-comparison.md
```

## Acceptance Criteria

You should be able to:

- Explain the architecture of all three databases.
- Describe their storage models.
- Explain query execution at a conceptual level.
- Compare transaction behaviour.
- Explain concurrency differences.
- Identify indexing differences.
- Compare connection management.
- Compare security boundaries.
- Explain deployment differences.
- Explain replication differences.
- Recommend candidates for specific workloads.
- Support your conclusions with documentation and experiments.

---

# 26. Module 02 — Mastery Checklist 🏅

- [ ] Explain embedded architecture.
- [ ] Explain client-server architecture.
- [ ] Describe SQLite's architecture.
- [ ] Describe PostgreSQL's architecture.
- [ ] Describe MySQL's architecture.
- [ ] Explain SQLite's pager and VFS.
- [ ] Explain PostgreSQL shared buffers.
- [ ] Explain InnoDB buffer pool.
- [ ] Understand SQLite VDBE.
- [ ] Understand PostgreSQL query execution.
- [ ] Understand MySQL query execution.
- [ ] Compare SQL dialects.
- [ ] Compare transaction models.
- [ ] Explain MVCC.
- [ ] Understand SQLite writer serialisation.
- [ ] Compare indexing capabilities.
- [ ] Understand connection management.
- [ ] Compare security models.
- [ ] Compare deployment models.
- [ ] Understand replication differences.
- [ ] Evaluate workload suitability.
- [ ] Produce a technical comparison report.

---

# 27. Knowledge Bridge — Module 03 Is Coming 📊

We have now understood the architectural differences between SQLite, PostgreSQL and MySQL.

But there is a major question remaining.

**How do we prove which database performs better for a particular workload?** 🤔

Reading architecture documentation is useful, but it cannot replace measurement.

In Module 03, we will study:

## Benchmark Engineering, Performance Evaluation and Scalability Analysis 📈

We will learn:

- How to design fair benchmarks.
- How to measure latency.
- How to measure throughput.
- How to analyse p50, p95 and p99.
- How to benchmark reads and writes.
- How to compare transaction performance.
- How to investigate scalability.
- How to avoid misleading benchmark results.

We will build a practical benchmarking framework using your available development environment.

---

# FINAL MESSAGE ❤️

Bhai, remember one thing. 🥹

SQLite, PostgreSQL and MySQL are not three contestants where one must defeat the others.

They are engineering tools designed around different architectural choices.

A local desktop application may benefit from SQLite's simplicity.

A central multi-user service may benefit from PostgreSQL or MySQL.

And a large analytical workload may require a completely different database family.

**A good engineer does not ask which database is the strongest. A good engineer asks which database architecture solves the actual problem with the right trade-offs.** 🧠🚀
