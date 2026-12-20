# SQLite L3 — Engineer 🛠️
## Module 01 — SQLite Internals, Storage Engine and Execution Diagnostics 🧠

**Suggested filename:** `01-sqlite-internals-storage-engine-and-execution-diagnostics.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L3 — Engineer 🔬  
**Technology:** SQLite 🗄️

---

# 1. Welcome to the Inside of SQLite 🧠

At L1, you learned what SQLite is and how its architecture works conceptually. 📚

At L2, you learned how to create databases, implement schemas, connect applications and build reliable SQLite-backed systems. 🛠️

Now L3 asks a different question:

**What exactly happens inside SQLite when an application executes a database operation?** 🔍

Consider this simple Python statement:

```python
cursor.execute(
    "SELECT name FROM students WHERE id = 10"
)
```

It looks like one simple instruction. 😄

But internally, SQLite must perform several operations:

1. Receive the SQL statement.
2. Tokenise and parse the SQL.
3. Check its structure and meaning.
4. Resolve table and column references.
5. Generate an execution strategy.
6. Generate executable instructions.
7. Access the relevant database pages.
8. Locate the required record.
9. Return the result to the application.

**One SQL statement can trigger an entire chain of internal engineering operations.** ⚙️

## 1.1 The Restaurant Analogy 🍽️

Imagine ordering food at a restaurant.

| Restaurant | SQLite |
|---|---|
| Customer places an order | Application submits SQL |
| Waiter understands the request | SQL parser processes syntax |
| Kitchen checks ingredients | Semantic analysis resolves objects |
| Chef decides preparation method | Query planner chooses a plan |
| Chef follows recipe | VDBE executes instructions |
| Kitchen accesses ingredients | Storage engine accesses pages |
| Food reaches customer | Result reaches application |

The customer does not need to understand the kitchen's internal operations to order food. 🙂

Similarly, an application developer can use SQL without understanding every internal SQLite component.

But an engineer who understands the kitchen can diagnose why an order is delayed, why an ingredient is missing, or why the kitchen is overloaded. 🔬

That is our objective in L3.

---

# 2. SQLite's Internal Architecture — The Complete Picture 🏗️

Before investigating individual components, understand the complete execution pipeline.

## 2.1 High-Level Architecture Diagram

```text
                 APPLICATION
                      |
                      |
              SQLite Public API
                      |
                      v
               SQL INTERFACE
                      |
                      v
                TOKENIZER
                      |
                      v
                  PARSER
                      |
                      v
            SEMANTIC ANALYSIS
                      |
                      v
              QUERY PLANNER
                      |
                      v
             CODE GENERATOR
                      |
                      v
          VDBE BYTECODE PROGRAM
                      |
                      v
               VDBE ENGINE
                      |
                      v
              B-TREE LAYER
                      |
                      v
                PAGER LAYER
                      |
                      v
              OS INTERFACE
                      |
                      v
              VFS INTERFACE
                      |
                      v
               FILE SYSTEM
                      |
                      v
              DATABASE FILE
```

This diagram represents a simplified logical view of SQLite's internal architecture. 🔍

Some implementation details are more interconnected than this straight-line diagram suggests.

## 2.2 Understand Every Layer

### Layer 1 — Application Layer 📱

This is your software.

Examples:

- Python application.
- Android application.
- Desktop application.
- C or C++ application.
- Local-first AI assistant.
- DHritii Companion OS.

The application communicates with SQLite using an API or language binding.

Example:

```python
import sqlite3

connection = sqlite3.connect("college.db")

cursor = connection.cursor()

cursor.execute(
    "SELECT * FROM students"
)

rows = cursor.fetchall()

connection.close()
```

Python's `sqlite3` module provides access to the SQLite library.

The database engine itself is implemented in C.

### Layer 2 — SQLite API 🔌

The API provides functions through which applications communicate with SQLite.

Examples of important C API functions include:

| Function | Purpose |
|---|---|
| `sqlite3_open()` | Open a database |
| `sqlite3_prepare_v2()` | Prepare an SQL statement |
| `sqlite3_step()` | Execute or advance a statement |
| `sqlite3_column_text()` | Read a text result |
| `sqlite3_finalize()` | Finalise a prepared statement |
| `sqlite3_close()` | Close a database connection |

A simplified C example:

```c
sqlite3 *db;
sqlite3_stmt *statement;

sqlite3_open("college.db", &db);

sqlite3_prepare_v2(
    db,
    "SELECT name FROM students WHERE id = ?",
    -1,
    &statement,
    NULL
);

sqlite3_bind_int(statement, 1, 10);

while (sqlite3_step(statement) == SQLITE_ROW) {
    const unsigned char *name =
        sqlite3_column_text(statement, 0);

    printf("%s\n", name);
}

sqlite3_finalize(statement);
sqlite3_close(db);
```

Notice something interesting. 👀

The statement is prepared, a value is bound to its parameter, and execution advances through `sqlite3_step()`.

This is an important part of understanding prepared-statement execution.

### Layer 3 — SQL Processing Layer 🧩

SQLite must understand the SQL statement before it can execute it.

This processing includes:

- Tokenization.
- Parsing.
- Name resolution.
- Semantic checks.
- Query planning.
- Code generation.

We will investigate these operations individually.

### Layer 4 — VDBE Engine ⚙️

VDBE stands for **Virtual Database Engine**.

It is SQLite's virtual machine for executing prepared SQL programs.

Think of it as a tiny computer inside SQLite.

It receives a program consisting of instructions and executes them.

For example, a conceptual instruction sequence might look like:

```text
OPEN_READ
REWIND
COLUMN
COMPARE
RESULT_ROW
NEXT
HALT
```

These are illustrative instruction names, not a guaranteed exact sequence for a particular query.

The actual generated bytecode depends on the SQL statement, schema, SQLite version and selected execution plan.

### Layer 5 — B-Tree Layer 🌳

SQLite uses B-tree structures to organise database tables and indexes.

B-trees help SQLite locate records without scanning every record in a large table.

We will study their structure in detail.

### Layer 6 — Pager Layer 📄

The Pager manages database pages and coordinates their movement between memory and persistent storage.

Its responsibilities include:

- Page caching.
- Database-page reading.
- Database-page writing.
- Transaction-related page management.
- Journal and WAL coordination.
- Supporting recovery and consistency.

### Layer 7 — VFS and Operating System 🌐

VFS means **Virtual File System**.

SQLite uses this abstraction to interact with the operating system's file facilities.

It provides operations for opening, reading, writing, locking and synchronising files.

The VFS allows SQLite to work across different operating-system environments.

---

# 3. SQL Execution Pipeline — From Human Language to Machine Work 🧠

Let's investigate how SQLite transforms SQL into executable operations.

Consider:

```sql
SELECT name
FROM students
WHERE marks > 80;
```

## 3.1 Step 1 — Tokenization 🔤

Tokenization divides SQL text into meaningful units called tokens.

Input:

```sql
SELECT name FROM students WHERE marks > 80;
```

Conceptual tokens:

```text
SELECT
name
FROM
students
WHERE
marks
>
80
;
```

The tokenizer identifies keywords, identifiers, operators and literals.

For example:

| SQL text | Token category |
|---|---|
| SELECT | Keyword |
| name | Identifier |
| FROM | Keyword |
| students | Identifier |
| WHERE | Keyword |
| marks | Identifier |
| > | Comparison operator |
| 80 | Numeric literal |

Think of tokenization as cutting a sentence into meaningful words. ✂️

## 3.2 Step 2 — Parsing 🌳

The parser checks whether the tokens follow SQLite's SQL grammar.

For example:

```sql
SELECT name FROM students;
```

This follows a valid basic SELECT structure.

But:

```sql
SELECT FROM students name;
```

does not follow the expected syntax.

The parser constructs an internal representation of the SQL statement.

A simplified conceptual syntax tree:

```text
                 SELECT
                /      \
             COLUMN     FROM
               |         |
              name    students
                         |
                       WHERE
                         |
                     marks > 80
```

This representation helps SQLite understand the statement's structure.

## 3.3 Step 3 — Semantic Analysis 🔍

A statement can be syntactically correct but semantically invalid.

Example:

```sql
SELECT imaginary_column
FROM students;
```

The syntax is valid.

However, if `imaginary_column` does not exist in `students`, SQLite cannot resolve the requested column.

Semantic analysis involves resolving database objects and validating references.

It considers:

- Table names.
- Column names.
- Aliases.
- Functions.
- Operators.
- Data types and expression behaviour.
- Permissions or other applicable connection and database constraints.

SQLite does not have a traditional server-side user and role privilege system like PostgreSQL or MySQL.

## 3.4 Step 4 — Query Planning 🧭

Suppose the table contains one million students.

```sql
SELECT name
FROM students
WHERE id = 50000;
```

SQLite needs a strategy to find the record.

Two conceptual possibilities are:

**Strategy A — Full Table Scan**

```text
Read row 1
Read row 2
Read row 3
...
Read row 1,000,000
```

**Strategy B — Indexed Lookup**

```text
Read index root
      |
      v
Follow B-tree branch
      |
      v
Locate matching key
      |
      v
Retrieve required row
```

An index can make a lookup much more efficient when it matches the query and the planner chooses to use it.

But an index is not automatically faster for every query.

The query planner considers available access paths and relevant statistics.

## 3.5 Step 5 — Code Generation 🧑‍💻

After planning, SQLite generates instructions for the VDBE.

These instructions describe the operations needed to execute the query.

Conceptual example:

```text
1. Open the students table or index.
2. Locate qualifying records.
3. Read the name column.
4. Produce result rows.
5. Finish execution.
```

## 3.6 Step 6 — VDBE Execution ⚙️

The VDBE executes the generated bytecode.

It coordinates the operations required to retrieve or modify data.

When the query produces results, those rows become available to the application.

## 3.7 Step 7 — Storage Access 💾

If required pages are already available in the page cache, SQLite may avoid reading them again from the database file.

Otherwise, the Pager obtains the required pages through the storage interface.

The result eventually reaches the application.

### Complete Pipeline Memory Trick 🧠

```text
SQL
 |
 v
TOKENIZE  -> Break into pieces
 |
 v
PARSE     -> Understand structure
 |
 v
RESOLVE   -> Check meaning
 |
 v
PLAN      -> Choose a strategy
 |
 v
GENERATE  -> Create instructions
 |
 v
EXECUTE   -> Run the instructions
 |
 v
STORAGE   -> Access required pages
 |
 v
RESULT    -> Return rows
```

**Remember:** SQL is the request; the execution plan is the strategy; VDBE bytecode is the executable program. 🚀

---

# 4. VDBE — SQLite's Tiny Computer ⚙️

VDBE is one of the most important internal components to understand at L3.

## 4.1 What Is a Virtual Machine? 🤔

A virtual machine is an execution environment that interprets or executes instructions defined by a particular instruction set.

You already know the CPU executes machine instructions.

For example:

```text
LOAD
ADD
STORE
JUMP
```

A virtual machine also executes instructions, but its instructions belong to its own execution model.

SQLite's VDBE executes database-oriented instructions generated during SQL statement preparation.

## 4.2 Why Does SQLite Use VDBE? 🧠

A database engine needs a consistent way to execute different kinds of SQL operations.

Instead of writing a completely separate execution engine for every SQL statement, SQLite can generate an instruction program and execute it using the VDBE.

This provides a structured execution mechanism.

## 4.3 VDBE Execution Concept

Consider:

```sql
SELECT name
FROM students
WHERE id = 10;
```

Conceptual execution:

```text
                 VDBE PROGRAM
                       |
                       v
                Open data source
                       |
                       v
                Find matching row
                       |
                       v
                 Check condition
                       |
                       v
                 Read name field
                       |
                       v
                 Return result
                       |
                       v
                     HALT
```

## 4.4 Inspecting VDBE Instructions

SQLite provides an `EXPLAIN` facility.

Example:

```sql
EXPLAIN
SELECT name
FROM students
WHERE id = 10;
```

This returns low-level virtual-machine instruction information.

You may see columns such as:

- Address.
- Opcode.
- P1.
- P2.
- P3.
- P4.
- P5.
- Comment.

The exact output depends on SQLite version and query structure.

Try:

```sql
EXPLAIN QUERY PLAN
SELECT name
FROM students
WHERE id = 10;
```

Important distinction:

| Command | What it helps inspect |
|---|---|
| `EXPLAIN` | Virtual-machine instruction program |
| `EXPLAIN QUERY PLAN` | High-level query execution strategy |

Do not confuse these two.

## 4.5 Engineering Application 🔬

Suppose a query is slow.

You might investigate:

1. Is SQLite scanning an entire table?
2. Is an expected index being ignored?
3. Is a temporary sorting structure being created?
4. Is the query repeatedly accessing the same records?
5. Is the application performing unnecessary database operations?

VDBE inspection can help investigate low-level execution behaviour.

However, do not begin with VDBE bytecode for every performance issue.

Start with the query, schema, indexes and `EXPLAIN QUERY PLAN`.

Use deeper inspection when the simpler diagnostics do not explain the behaviour.

---

# 5. B-Tree Storage Architecture 🌳

Now let's enter SQLite's storage system.

Imagine a library containing 100,000 books.

If every time you need a book you start checking from the first shelf, the process becomes inefficient.

A better library organises books using a structured directory.

SQLite uses B-tree structures to organise records and indexes.

## 5.1 What Is a B-Tree? 🌳

A B-tree is a balanced search tree designed to store sorted keys and support efficient search, insertion and deletion.

A simplified example:

```text
                     [40]
                    /    \
                   /      \
             [10, 20]    [60, 80]
              / |  \      / |  \
             ... ... ... ... ... ...
```

The root contains keys that help determine which branch to follow.

The search process follows the appropriate branch rather than examining every record.

SQLite's B-tree implementation is page-oriented.

It is important to distinguish a textbook B-tree from SQLite's exact on-disk B-tree implementation.

SQLite uses separate B-tree formats for table and index structures.

## 5.2 SQLite Uses Two Important B-Tree Categories

### A. Table B-Tree 📦

An ordinary rowid table is stored using a table B-tree.

Its records are organised by rowid.

Conceptually:

```text
                TABLE B-TREE
                      |
                  Root Page
                      |
            -------------------
            |                 |
        Interior          Interior
            |                 |
          Leaf              Leaf
            |                 |
        Row records       Row records
```

### B. Index B-Tree 🔎

An index B-tree stores indexed keys and references that allow SQLite to locate associated table records.

Conceptually:

```text
                INDEX B-TREE
                      |
                   Root
                      |
                Search keys
                      |
                Matching entry
                      |
                Row reference
                      |
                Table record
```

A covering index may contain all the columns needed by a query, allowing SQLite to avoid an additional table lookup.

## 5.3 SQLite B-Tree Page Types 📄

SQLite database files are divided into pages.

The B-tree page types include:

| Page type | Purpose |
|---|---|
| Interior table B-tree page | Directs searches through table B-tree |
| Leaf table B-tree page | Stores table records |
| Interior index B-tree page | Directs searches through index B-tree |
| Leaf index B-tree page | Stores index entries |

These are the four principal B-tree page types in SQLite's database file format.

## 5.4 Why Pages Matter

Imagine storing one million records.

Reading every record individually from disk would involve substantial I/O overhead.

Instead, SQLite organises data into pages.

A page is a unit of database storage and page-cache management.

SQLite's common default page size is 4096 bytes, although the actual page size can vary.

A page contains structural information and, depending on its type, cells.

Conceptual page layout:

```text
+----------------------------------+
| Database Page Header             |
+----------------------------------+
| Cell Pointer Array               |
+----------------------------------+
|                                  |
|       Available Space            |
|                                  |
+----------------------------------+
| Cell Content Area                |
+----------------------------------+
|                                  |
| Free Space / Fragmentation       |
|                                  |
+----------------------------------+
```

This is a conceptual layout; the exact arrangement depends on the page type and page format.

## 5.5 Important B-Tree Concepts

### Root Page

The root is the starting point for searching a B-tree.

### Interior Page

An interior page helps direct searches toward the correct child page.

### Leaf Page

Leaf pages contain the actual table records or index entries, depending on the B-tree type.

### Cell

A cell stores a record or index entry together with the structural information required by the page format.

### Page Split

When a page cannot accommodate an insertion, SQLite may reorganise the B-tree and allocate additional pages.

This is called a page split.

### Page Rebalancing

Insertions and deletions can change the distribution of entries across pages.

SQLite may rebalance the B-tree to preserve its structural properties.

## 5.6 Rowid and INTEGER PRIMARY KEY

Consider:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

In an ordinary rowid table, `id` is an alias for the rowid.

This is a special SQLite behaviour.

However:

```sql
CREATE TABLE students (
    id INT PRIMARY KEY,
    name TEXT NOT NULL
);
```

`INT PRIMARY KEY` is not the same special rowid alias.

This distinction matters when analysing storage and lookup behaviour.

Also remember that `WITHOUT ROWID` tables use a different primary-key-based storage organisation.

---

# 6. SQLite Records and Serial Types 📦

A database record is not simply a Python dictionary written directly into a file.

SQLite uses a compact record format.

A record contains a header and a data payload.

Conceptually:

```text
+----------------------------------+
| Record Header                    |
|                                  |
| - Header size                    |
| - Serial type information        |
+----------------------------------+
| Record Payload                   |
|                                  |
| - Column 1 value                 |
| - Column 2 value                 |
| - Column 3 value                 |
+----------------------------------+
```

## 6.1 What Is a Serial Type? 🔢

SQLite uses serial-type codes to describe the values stored in a record.

The serial type identifies information such as:

- NULL values.
- Integer values.
- Floating-point values.
- Text values.
- BLOB values.

Different serial types describe different storage representations and lengths.

For example, integer values can use different encoded lengths depending on the value.

This contributes to SQLite's compact record representation.

## 6.2 Why Does This Matter?

Suppose your table contains:

```sql
CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT,
    price REAL
);
```

You insert:

```sql
INSERT INTO products
VALUES (1, 'Keyboard', 799.50);
```

SQLite stores a record representation of the values rather than storing the SQL text itself.

The database file contains the encoded record structure.

Understanding this helps when investigating:

- Storage efficiency.
- File-format behaviour.
- Database corruption.
- Record decoding.
- B-tree page usage.

---

# 7. Overflow Pages, Free Lists and Page Allocation 🧩

Not every database record fits neatly inside one B-tree page.

SQLite needs mechanisms for managing large records and unused pages.

## 7.1 Overflow Pages

Imagine a page has limited space.

Now imagine inserting a record containing a very large text value.

The record may require more space than can conveniently fit in the B-tree page.

SQLite can use overflow pages to store the portion of a record that does not fit in the local cell payload.

Conceptual diagram:

```text
           B-TREE LEAF PAGE
        +----------------------+
        | Record Header        |
        | Small Local Payload  |
        | Overflow Page Pointer|
        +----------+-----------+
                   |
                   v
           OVERFLOW PAGE 1
        +----------------------+
        | Remaining Data      |
        | Next Page Pointer   |
        +----------+-----------+
                   |
                   v
           OVERFLOW PAGE 2
        +----------------------+
        | Remaining Data      |
        +----------------------+
```

The actual amount stored locally depends on SQLite's record and page-format rules.

## 7.2 Free List

When database pages become unused, SQLite may place them in a free-list structure.

Think of a warehouse with empty storage boxes.

Instead of throwing every empty box away, the warehouse keeps track of reusable boxes.

SQLite can reuse free pages for future database storage.

Conceptual diagram:

```text
          DATABASE FILE
                |
        +-------+-------+
        |               |
    Used Pages      Free Pages
        |               |
    Table Data      Free List
        |               |
    Indexes         Reusable Space
```

## 7.3 Why Free Pages Matter

A database file can remain large even after many records are deleted.

Deleting records does not necessarily reduce the physical database file size immediately.

Some freed space can remain available for reuse inside the database.

To investigate space reclamation, understand:

- Free-list pages.
- Page allocation.
- `VACUUM`.
- `auto_vacuum`.
- Database growth patterns.

Do not assume that a large database file always contains a correspondingly large amount of live application data.

---

# 8. Pager Layer — SQLite's Memory and Page Manager 🧠

The Pager is one of the most important components for understanding SQLite storage behaviour.

## 8.1 What Does the Pager Do?

The Pager manages database pages and their interaction with memory and storage.

Its responsibilities include:

1. Obtaining database pages.
2. Maintaining page-cache state.
3. Coordinating page modifications.
4. Managing database-file I/O through lower layers.
5. Participating in transaction and recovery mechanisms.
6. Coordinating with journal or WAL mechanisms.

## 8.2 Imagine a Classroom Library 📚

Suppose a student needs the same textbook repeatedly.

Instead of travelling to the main library every time, the student keeps a copy on their desk.

That desk copy is similar to a cached page.

The next time the textbook is needed, the student may access the cached copy.

In SQLite:

```text
               APPLICATION QUERY
                       |
                       v
                 PAGER REQUEST
                       |
                       v
                PAGE CACHE CHECK
                       |
                +------+------+
                |             |
              FOUND         NOT FOUND
                |             |
                v             v
           CACHE HIT      STORAGE READ
                |             |
                |             v
                |         LOAD PAGE
                |             |
                +------+------+
                       |
                       v
                 RETURN PAGE
```

## 8.3 Cache Hit

A cache hit occurs when the requested page is already available in the relevant cache.

This can avoid an additional database-file read.

## 8.4 Cache Miss

A cache miss occurs when the requested page is not currently available in the cache.

SQLite must obtain it from the underlying storage path.

## 8.5 Why Cache Behaviour Matters

Imagine an application repeatedly reads the same student profile.

If the necessary pages remain cached, repeated reads may be cheaper than the initial read.

But cache performance depends on:

- Working-set size.
- Access patterns.
- Cache configuration.
- Memory availability.
- Competing workload.
- SQLite connection behaviour.

Do not assume that a larger cache always improves performance.

An oversized cache can waste memory without delivering meaningful benefits.

## 8.6 Important PRAGMA Settings

You can inspect or configure selected cache and storage behaviours using PRAGMAs.

Examples:

```sql
PRAGMA cache_size;
```

```sql
PRAGMA page_size;
```

```sql
PRAGMA mmap_size;
```

```sql
PRAGMA journal_mode;
```

```sql
PRAGMA synchronous;
```

Important distinctions:

- `cache_size` concerns the page cache.
- `page_size` describes the database page size.
- `mmap_size` controls the configured memory-mapped I/O region.
- `journal_mode` selects the journaling mode.
- `synchronous` controls important synchronisation behaviour.

The meaning and effectiveness of settings depend on SQLite version, journal mode, build configuration and operating-system behaviour.

---

# 9. VFS — Virtual File System Interface 🌐

Now we reach the layer connecting SQLite with operating-system file operations.

## 9.1 What Is VFS?

VFS stands for **Virtual File System**.

It is an abstraction used by SQLite to communicate with the operating system's file facilities.

Instead of hard-coding every operating-system-specific file operation into the higher database layers, SQLite uses the VFS interface.

## 9.2 Why Is It Necessary?

Different operating systems expose different file APIs.

For example:

- Windows provides Windows-specific file facilities.
- Linux provides POSIX-style file facilities.
- Other platforms may provide their own interfaces.

SQLite needs a consistent way to perform operations such as:

- Opening files.
- Reading data.
- Writing data.
- Synchronising file contents.
- Locking files.
- Obtaining file information.
- Handling shared-memory operations where required.

The VFS provides this abstraction.

## 9.3 Simplified VFS Architecture

```text
              SQLITE ENGINE
                    |
                    v
               PAGER LAYER
                    |
                    v
                VFS API
                    |
          +---------+---------+
          |         |         |
          v         v         v
        OPEN      READ      WRITE
          |         |         |
          +---------+---------+
                    |
                    v
             OPERATING SYSTEM
                    |
                    v
               FILE SYSTEM
```

## 9.4 VFS and WAL

In WAL mode, SQLite may use shared-memory coordination structures.

The VFS interface provides the relevant operating-system interactions.

This is important because database concurrency depends on correct locking and storage behaviour.

## 9.5 Engineering Importance 🔬

Suppose an application works perfectly on Linux but behaves differently on Windows.

Possible investigation areas include:

- File locking.
- File permissions.
- Filesystem behaviour.
- Synchronisation semantics.
- VFS implementation.
- Storage hardware.

The database engine does not operate in isolation.

**Database reliability depends on the complete storage path.**

---

# 10. Database File Internals — What Is Actually Stored? 💾

A SQLite database is commonly stored in a single database file.

For example:

```text
college.db
```

But internally, this file has a structured format.

## 10.1 Database Header

The SQLite database file begins with a 100-byte database header.

The header contains metadata such as:

- Database format information.
- Page size.
- File-format read and write versions.
- Reserved space information.
- Database size in pages.
- Schema format.
- Encoding information.
- Application-specific metadata fields.

The database header is important when investigating database-file compatibility and corruption.

## 10.2 Page-Based Organisation

The database file is divided into pages.

Conceptual layout:

```text
+---------------------------+
| Database Header           |
| 100 bytes                 |
+---------------------------+
| Page 1                    |
+---------------------------+
| Page 2                    |
+---------------------------+
| Page 3                    |
+---------------------------+
| Page 4                    |
+---------------------------+
| ...                       |
+---------------------------+
```

The database header occupies the beginning of page 1.

## 10.3 Important SQLite Sidecar Files

SQLite applications may encounter several related files.

| File | Purpose |
|---|---|
| `college.db` | Main database |
| `college.db-wal` | Write-ahead log in WAL mode |
| `college.db-shm` | WAL shared-memory coordination file |
| `college.db-journal` | Rollback journal when applicable |

Not every database uses every sidecar file at all times.

Their presence depends on the active journaling mode and database state.

**Never manually delete WAL or journal files as a routine cleanup operation.** ⚠️

Doing so can damage database consistency or recovery.

---

# 11. Database Inspection — Become a Storage Detective 🕵️

Understanding internals is useful only when you can inspect a real database.

Let's build our first diagnostic environment.

## 11.1 Create a Practice Database

Using Python:

```python
import sqlite3

connection = sqlite3.connect("engineering_lab.db")

cursor = connection.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks INTEGER NOT NULL
)
""")

cursor.executemany("""
INSERT INTO students (name, department, marks)
VALUES (?, ?, ?)
""", [
    ("Aman", "CSE", 91),
    ("Riya", "IT", 85),
    ("Rahul", "CSE", 72),
    ("Neha", "ECE", 88),
    ("Arjun", "CSE", 95)
])

connection.commit()
connection.close()
```

If you rerun this exact insertion block, it will insert the sample rows again because the table is not cleared.

For repeatable experiments, either recreate the database or remove existing sample records first.

## 11.2 Inspect Database Metadata

```python
import sqlite3

connection = sqlite3.connect("engineering_lab.db")

print("SQLite version:")
print(sqlite3.sqlite_version)

print("Database integrity:")
print(
    connection.execute(
        "PRAGMA integrity_check"
    ).fetchall()
)

print("Page size:")
print(
    connection.execute(
        "PRAGMA page_size"
    ).fetchone()
)

print("Page count:")
print(
    connection.execute(
        "PRAGMA page_count"
    ).fetchone()
)

print("Journal mode:")
print(
    connection.execute(
        "PRAGMA journal_mode"
    ).fetchone()
)

connection.close()
```

This provides a starting point for understanding the database's current state.

## 11.3 Inspect Tables

```sql
SELECT name, type
FROM sqlite_schema
ORDER BY type, name;
```

This displays objects recorded in the schema.

## 11.4 Inspect Table Structure

```sql
PRAGMA table_info(students);
```

This displays column information.

For more detailed schema information, you can also investigate:

```sql
PRAGMA table_xinfo(students);
```

## 11.5 Inspect Database Pages

```sql
PRAGMA page_count;
```

This reports the number of pages in the database.

```sql
PRAGMA freelist_count;
```

This reports the number of pages currently on the freelist.

```sql
PRAGMA page_size;
```

This reports the page size.

A rough database-file page calculation is:

```text
Approximate page-based file size =
Page count × Page size
```

For the main database file, this can help you understand the scale of storage allocation.

It is not a complete measurement of total application storage because WAL and other sidecar files may also consume space.

---

# 12. Building a SQLite Storage Inspector 🔬

Now let's combine the concepts into a small diagnostic utility.

Create:

`sqlite_storage_inspector.py`

```python
import sqlite3
from pathlib import Path


def inspect_database(database_path):
    path = Path(database_path)

    if not path.exists():
        raise FileNotFoundError(database_path)

    connection = sqlite3.connect(
        database_path
    )

    try:
        page_size = connection.execute(
            "PRAGMA page_size"
        ).fetchone()[0]

        page_count = connection.execute(
            "PRAGMA page_count"
        ).fetchone()[0]

        freelist_count = connection.execute(
            "PRAGMA freelist_count"
        ).fetchone()[0]

        journal_mode = connection.execute(
            "PRAGMA journal_mode"
        ).fetchone()[0]

        integrity = connection.execute(
            "PRAGMA integrity_check"
        ).fetchall()

        print("DATABASE STORAGE REPORT")
        print("-----------------------")

        print("Database:", path.name)
        print("SQLite version:", sqlite3.sqlite_version)

        print("Page size:", page_size, "bytes")
        print("Page count:", page_count)

        print(
            "Allocated page bytes:",
            page_size * page_count
        )

        print("Freelist pages:", freelist_count)

        print("Journal mode:", journal_mode)

        print("Integrity result:", integrity)

    finally:
        connection.close()


if __name__ == "__main__":
    inspect_database(
        "engineering_lab.db"
    )
```

## 12.1 What Did We Build? 🚀

We created a small tool that inspects:

- SQLite version.
- Page size.
- Page count.
- Approximate page allocation.
- Free-list page count.
- Journal mode.
- Structural integrity-check result.

This is a starting point, not a complete production storage-monitoring system.

A successful integrity check does not prove that the application data is logically correct.

For example, SQLite may report a structurally valid database even when an application has stored the wrong student's marks.

Structural integrity and business correctness are different things.

---

# 13. Storage Diagnostics — Common Engineering Problems 🚨

Let's connect internal architecture with real failures.

## Problem 1 — Database File Is Growing 📈

Your application has been running for months.

The database file keeps increasing in size.

Possible causes:

- More records are being inserted.
- Indexes are consuming additional space.
- Large records are using overflow pages.
- Deleted pages remain available for reuse.
- Database maintenance has not reclaimed unused space.

Investigation:

```sql
PRAGMA page_count;
```

```sql
PRAGMA freelist_count;
```

Possible next step:

Evaluate whether `VACUUM` is appropriate.

Do not run it blindly on a busy production database.

## Problem 2 — Queries Are Slower Than Expected 🐢

Possible causes:

- Full table scans.
- Missing or unsuitable indexes.
- Poor selectivity.
- Large result sets.
- Temporary sorting structures.
- Excessive repeated queries.
- Cold page cache.
- Storage bottlenecks.

Start with:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

Then investigate whether an index is useful.

## Problem 3 — Database Is Busy ⚠️

Possible causes:

- Another connection owns a write transaction.
- A write transaction is held for too long.
- Application code performs slow work while holding a transaction.
- Multiple processes compete for write access.

Investigate:

- Transaction boundaries.
- Lock contention.
- WAL or rollback-journal mode.
- Busy timeout.
- Application retry behaviour.

Remember that SQLite allows multiple readers in appropriate conditions, but only one writer at a time for a database file.

## Problem 4 — Database File Appears Damaged 🧯

Possible causes:

- Storage failure.
- Unsafe shutdown.
- Filesystem problems.
- Incorrect handling of journal or WAL files.
- Application or hardware failures.

Initial investigation:

```sql
PRAGMA integrity_check;
```

Also inspect:

```sql
PRAGMA quick_check;
```

Use a known-good backup when recovery is necessary.

Never experiment directly on the only copy of a damaged database.

---

# 14. DHritii Companion OS — Real Engineering Connection 🤖

Let's connect SQLite internals to your long-term project.

DHritii Companion OS may need local data storage for:

- Device-local settings.
- Offline activity.
- Local conversation metadata.
- Cached learning progress.
- Pending synchronisation operations.
- Local application state.

Imagine the local database contains:

```text
dhritii_local.db
```

Possible schema:

```sql
CREATE TABLE local_events (
    id INTEGER PRIMARY KEY,
    event_type TEXT NOT NULL,
    payload TEXT NOT NULL,
    created_at TEXT NOT NULL,
    synced INTEGER NOT NULL DEFAULT 0
);
```

A user performs an action while offline.

The application stores the event locally.

Later, when connectivity returns, the application synchronises pending events with the server.

The database is not merely storing data.

It is participating in an application reliability strategy.

## 14.1 Engineering Investigation

Suppose offline synchronisation becomes slow.

You should ask:

1. Is the application repeatedly scanning the event table?
2. Is there an appropriate index on `synced`?
3. Is the application loading unnecessary payload data?
4. Are database pages being reused efficiently?
5. Are transactions being held open too long?
6. Is the application performing one query per event?
7. Is WAL behaviour contributing to storage growth?

A possible index:

```sql
CREATE INDEX idx_local_events_synced
ON local_events(synced);
```

But do not add it automatically.

If most rows have the same `synced` value, a partial index might be more appropriate depending on the workload.

For example:

```sql
CREATE INDEX idx_pending_events
ON local_events(created_at)
WHERE synced = 0;
```

Then investigate the plan:

```sql
EXPLAIN QUERY PLAN
SELECT id, event_type, created_at
FROM local_events
WHERE synced = 0
ORDER BY created_at;
```

This is database engineering: understand the workload, inspect the plan, form a hypothesis, test it and measure the result. 🔬

---

# 15. Practical Laboratory Exercises 🧪

These labs are designed to turn concepts into engineering skills.

## Lab 1 — Database Page Investigation

**Objective:** Understand SQLite's page allocation.

Tasks:

1. Create a new SQLite database.
2. Create a table.
3. Insert 1,000 rows.
4. Record `page_count`.
5. Record `page_size`.
6. Delete a substantial portion of the rows.
7. Record `page_count` and `freelist_count` again.
8. Compare the observations.

Questions:

- Did the database file immediately become smaller?
- Did the freelist count change?
- Why can deleted records leave reusable space?

## Lab 2 — Record Size Investigation

**Objective:** Understand the effect of large records.

Tasks:

1. Create a table with a text column.
2. Insert small text values.
3. Insert much larger text values.
4. Compare database page allocation.
5. Investigate overflow-page behaviour using SQLite's file-format documentation or specialised inspection tooling.

Do not assume every large value must use overflow pages; SQLite's local-payload rules matter.

## Lab 3 — Query Execution Investigation

**Objective:** Understand how query plans relate to storage.

Create an index:

```sql
CREATE INDEX idx_students_department
ON students(department);
```

Run:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

Compare with:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE marks > 80;
```

Observe the plans.

Do not expect the same plan on every database size or SQLite version.

## Lab 4 — Cache and Repeated Reads

**Objective:** Understand page-cache effects.

Tasks:

1. Open a database connection.
2. Run the same read query repeatedly.
3. Compare first-run and repeated-run timing.
4. Repeat with a new connection.
5. Record the results.
6. Avoid claiming that every timing difference is caused only by SQLite's page cache.

Other factors include operating-system caching, CPU scheduling and filesystem behaviour.

## Lab 5 — Storage Report

**Objective:** Build a reusable diagnostic tool.

Extend the storage inspector to report:

- Table names.
- Index names.
- Page count.
- Page size.
- Free-list count.
- Journal mode.
- Integrity-check status.
- Database file size.
- Sidecar file sizes when present.

Use this report as the first version of your SQLite engineering toolkit.

---

# 16. Industry Engineering Practices 🏢

Professional engineers do not diagnose database problems using guesses.

They follow a repeatable process.

## 16.1 The Five-Step Investigation Method

```text
       OBSERVE
          |
          v
       MEASURE
          |
          v
       HYPOTHESISE
          |
          v
         TEST
          |
          v
       CONCLUDE
          |
          v
       DOCUMENT
```

### Step 1 — Observe 👀

Identify the symptom.

Example:

"The local database is becoming slower."

### Step 2 — Measure 📏

Collect evidence.

Examples:

- Query duration.
- Database file size.
- Page count.
- Query plan.
- Error frequency.
- Transaction duration.

### Step 3 — Hypothesise 🧠

Develop a possible explanation.

Example:

"The query may be scanning too many records."

### Step 4 — Test 🧪

Inspect the plan, test indexes and compare controlled workloads.

### Step 5 — Conclude 📝

Document the evidence and the actual cause.

If the hypothesis was wrong, reject it.

That is engineering, not failure.

---

# 17. Common Mistakes and Misconceptions ❌

| Incorrect belief | Correct understanding |
|---|---|
| SQLite stores SQL statements directly as table records. | SQLite stores structured database records. |
| Every query scans the complete database. | Query plans can use indexes and other access paths. |
| An index is always faster. | Indexes have storage and write-maintenance costs. |
| Every database page stores table rows. | Pages have different roles and B-tree page types. |
| Deleting rows always shrinks the database file. | Freed pages may remain available for reuse. |
| VDBE is the same as the operating-system CPU. | VDBE is SQLite's virtual database execution engine. |
| WAL permits multiple simultaneous writers. | SQLite still permits only one writer at a time per database file. |
| `integrity_check` proves application correctness. | It checks structural integrity, not business-rule correctness. |
| Every SQLite database uses WAL. | Journal mode depends on configuration and database state. |
| `EXPLAIN QUERY PLAN` is a permanent stable output format. | Its presentation can change across SQLite versions. |

---

# 18. AKTU Examination Preparation 🎓

Although L3 is engineering-oriented, the fundamentals are valuable for university examinations.

## Short Answer Questions

1. Define B-tree.
2. What is the purpose of the Pager in SQLite?
3. Define VFS.
4. What is VDBE?
5. What is a database page?
6. Explain the concept of an overflow page.
7. What is the SQLite database header?
8. Differentiate table B-tree and index B-tree.

## Long Answer Questions

### Q1. Explain SQLite's internal architecture with a neat diagram.

**Answer structure:**

1. Introduction.
2. Application interface.
3. SQL processing.
4. Query planner.
5. VDBE.
6. B-tree.
7. Pager.
8. VFS and operating system.
9. Database file.

### Q2. Explain the B-tree storage organisation used by SQLite.

**Answer structure:**

1. B-tree definition.
2. Root page.
3. Interior pages.
4. Leaf pages.
5. Table B-tree.
6. Index B-tree.
7. Page splitting.
8. Advantages.

### Q3. Explain the role of the Pager in SQLite.

**Answer structure:**

1. Pager definition.
2. Page retrieval.
3. Page cache.
4. Database-file I/O.
5. Transaction coordination.
6. Journal/WAL interaction.
7. Recovery support.

---

# 19. GATE-Oriented Concept Checks 🧠

## Question 1

A database page contains records and page-management metadata.

Which SQLite component primarily manages database-page retrieval and caching?

A. Parser  
B. Pager  
C. Tokenizer  
D. SQL compiler  

**Answer:** B — Pager.

## Question 2

What is the primary role of VDBE?

A. Operating-system file management.  
B. SQL virtual-machine instruction execution.  
C. Network routing.  
D. Database user authentication.

**Answer:** B — SQL virtual-machine instruction execution.

## Question 3

Which SQLite B-tree page type stores table records in an ordinary rowid table?

A. Leaf table B-tree page.  
B. Interior index B-tree page.  
C. Leaf index B-tree page.  
D. Database header.

**Answer:** A — Leaf table B-tree page.

## Question 4

Which interface abstracts operating-system file operations for SQLite?

A. SQL API.  
B. VDBE.  
C. VFS.  
D. B-tree.

**Answer:** C — VFS.

---

# 20. Knowledge Check — Can You Explain It Without Memorising? 🎯

Try answering these questions in your own words.

1. What happens after Python submits an SQL query to SQLite?
2. Why does SQLite need a parser?
3. What is the difference between query planning and VDBE execution?
4. Why does SQLite organise database records using pages?
5. How does a B-tree help locate records?
6. What is the difference between a table B-tree and an index B-tree?
7. What happens when a record requires more storage than its local B-tree cell can hold?
8. Why does SQLite maintain a page cache?
9. What is the responsibility of the Pager?
10. Why does SQLite use a VFS abstraction?
11. Why can a database file remain large after deleting records?
12. Why should WAL files not be manually deleted?
13. Why is an integrity check not enough to prove business correctness?
14. How would you investigate a slow query?
15. How would you investigate unexpected database growth?

**Challenge:** Explain the complete SQLite execution pipeline to another student without looking at your notes. 🗣️

If you can explain it clearly and connect each component to its responsibility, you are building genuine engineering understanding.

---

# 21. Module Mastery Checklist 🏆

Do not mark a skill complete simply because you read about it.

| Competency | Required evidence |
|---|---|
| Architecture | Explain SQLite's internal execution pipeline |
| Tokenization | Explain how SQL is divided into tokens |
| Parsing | Explain syntax validation and parsing |
| Semantic analysis | Explain name and object resolution |
| Query planning | Interpret a query plan |
| VDBE | Inspect `EXPLAIN` output |
| B-tree | Explain table and index B-trees |
| Pages | Explain SQLite page structure |
| Records | Explain record headers and serial types |
| Overflow | Explain overflow-page usage |
| Free list | Investigate reusable pages |
| Pager | Explain page caching and storage coordination |
| VFS | Explain operating-system abstraction |
| Diagnostics | Build a storage inspection utility |
| Engineering | Investigate a real performance or storage symptom |

### Mastery Levels

- **Beginner:** Can explain the major components. 🌱
- **Intermediate:** Can inspect database metadata and query plans. 🔍
- **Advanced:** Can connect observed behaviour to internal architecture. 🧠
- **Engineer:** Can investigate, test and document an actual database issue. 🏆

---

# 22. Final Engineering Perspective 🚀

Let's connect everything one last time.

When your application executes:

```sql
SELECT name
FROM students
WHERE id = 10;
```

SQLite performs a coordinated series of operations.

```text
APPLICATION
    |
    v
SQL API
    |
    v
TOKENIZER + PARSER
    |
    v
SEMANTIC ANALYSIS
    |
    v
QUERY PLANNER
    |
    v
CODE GENERATOR
    |
    v
VDBE
    |
    v
B-TREE
    |
    v
PAGER
    |
    v
VFS
    |
    v
DATABASE FILE
    |
    v
RESULT
```

Every layer solves a different engineering problem.

- The parser understands the SQL structure. 🧩
- The planner selects an execution strategy. 🧭
- The VDBE executes the generated program. ⚙️
- The B-tree organises and locates records. 🌳
- The Pager manages database pages. 📄
- The VFS connects SQLite to operating-system file operations. 🌐

And now you know something important:

**A database is not just a place where data is stored; it is a coordinated software system that transforms requests into reliable storage operations.** 🧠

## Bridge to Module 02 🔗

In Module 01, we explored the internal machinery of SQLite.

In Module 02, we will use that understanding to investigate query performance, advanced indexing, query-planner decisions, statistics, execution plans and optimisation failures.

Our next question will be:

**Why does one SQL query finish quickly while another query against the same database takes several seconds?** 🐢

That is where database engineering gets really interesting. 😈
