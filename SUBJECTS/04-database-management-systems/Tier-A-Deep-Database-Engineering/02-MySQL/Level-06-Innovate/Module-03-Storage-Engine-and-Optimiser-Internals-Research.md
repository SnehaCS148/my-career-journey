# MySQL L6 — Innovate 🔬
# Module 03: Storage Engine and Optimiser Internals Research ⚙️

> 🎯 Tier: A — Deep Engineering  
> 📚 Level: L6 — Innovate  
> 🗄️ Technology: MySQL  
> 🧩 Module: 03 of 05  
> 🔬 Focus: InnoDB Internals, B+Tree Structures, Buffer Pool, Storage Engine Architecture and Query Optimiser Research  
> 🏆 Mission: Understand how MySQL stores, retrieves, modifies and optimises data internally, and learn to investigate these mechanisms through source code and controlled experiments.

---

# 1. Welcome to the MySQL Engine Room 🚀

Imagine you execute this query:

```sql
SELECT *
FROM students
WHERE student_id = 105;
```

You see a simple SQL statement.

But inside MySQL, a lot of work happens before the result reaches you. 🤯

The database must:

1. Receive your SQL statement.
2. Understand its syntax.
3. Determine what the requested data means.
4. Consider possible execution strategies.
5. Select an execution plan.
6. Access the relevant storage structures.
7. Retrieve the required records.
8. Return the result.

Let's visualise this journey.

```text
       YOUR SQL QUERY
              |
              v
       MYSQL SERVER
              |
              v
       SQL PARSER
              |
              v
       QUERY OPTIMISER
              |
              v
       EXECUTION ENGINE
              |
              v
       STORAGE ENGINE API
              |
              v
          INNODB
              |
       +------+------+
       |             |
       v             v
   BUFFER POOL    DISK PAGES
       |             |
       +------+------+
              |
              v
       REQUIRED RECORD
              |
              v
       RESULT TO CLIENT
```

This is a conceptual overview, not an exact function-by-function execution trace. 🧠

Our job in this module is to understand the major internal mechanisms and learn how to investigate their actual implementation.

---

# 2. First Understand the Storage Engine 🗄️

## 2.1 What is a storage engine?

A storage engine is the database component responsible for managing how table data is stored, accessed and modified.

Think of MySQL as a shopping mall. 🏬

- MySQL server is the mall management system.
- SQL layer is the reception and information desk.
- Storage engine is the department responsible for maintaining the goods.
- InnoDB is one of the departments with its own storage and transaction mechanisms.

The SQL layer provides common database functionality, while the storage engine handles engine-specific data operations.

## 2.2 Why does MySQL have storage engines?

Different applications have different requirements.

For example:

| Requirement | Important capability |
|---|---|
| Banking application | Transactions and recovery |
| Analytical reporting | Efficient large-scale data scanning |
| Temporary data | Fast temporary access |
| Legacy workloads | Compatibility with older engine behaviour |

Different storage engines provide different capabilities.

## 2.3 Important MySQL storage engines

| Storage engine | General characteristics |
|---|---|
| InnoDB | Transactional engine with crash recovery |
| MyISAM | Non-transactional engine with table-level locking |
| MEMORY | Stores table data in memory |
| CSV | Stores table data in CSV format |
| ARCHIVE | Designed for compressed archival storage |

InnoDB is the primary focus of modern transactional MySQL engineering.

Important: not every MySQL installation supports every engine in the same way, and engine availability can depend on the build and version.

## 2.4 Inspect storage engines

Execute:

```sql
SHOW ENGINES;
```

You can inspect a table's engine:

```sql
SHOW TABLE STATUS
WHERE Name = 'students';
```

Or inspect the table definition:

```sql
SHOW CREATE TABLE students;
```

Example:

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    name VARCHAR(100)
) ENGINE = InnoDB;
```

The `ENGINE` clause selects the storage engine.

---

# 3. Inside InnoDB — The Storage Architecture 🧠

Now we enter the interesting part.

InnoDB does not simply throw all rows into one giant file.

It organises storage using multiple logical structures.

## 3.1 The storage hierarchy

Imagine a warehouse.

- The warehouse contains multiple sections.
- Sections contain storage areas.
- Storage areas contain boxes.
- Boxes contain individual items.

InnoDB uses a related hierarchy.

```text
             TABLESPACE
                  |
          +-------+-------+
          |               |
       SEGMENT          SEGMENT
          |               |
        EXTENTS         EXTENTS
          |               |
       +--+--+         +--+--+
       |     |         |     |
      PAGE  PAGE      PAGE  PAGE
       |               |
       v               v
     RECORDS         RECORDS
```

This is a conceptual representation; actual allocation and internal organisation are more detailed.

Let's understand each level.

## 3.2 Tablespace

A tablespace is a logical storage container used by InnoDB.

It contains database pages and related structures.

Common types include:

- System tablespace.
- File-per-table tablespaces.
- General tablespaces.
- Temporary tablespaces.
- Undo tablespaces, depending on configuration.

A table using file-per-table storage commonly has its own `.ibd` file.

Example:

```text
students.ibd
```

But do not assume every InnoDB table always has a separate file.

The actual storage arrangement depends on tablespace configuration.

## 3.3 Segment

A segment is a logical allocation structure within an InnoDB tablespace.

For example, B+Tree structures use different allocation areas for their internal and leaf pages.

The exact internal organisation depends on the structure and implementation.

## 3.4 Extent

An extent is a group of pages allocated together.

A common InnoDB extent contains 64 pages.

If the page size is 16 KiB:

\[
Extent\ Size = 64 \times 16\ KiB
\]

\[
= 1024\ KiB
\]

\[
= 1\ MiB
\]

Therefore, under this common configuration:

```text
1 EXTENT = 64 PAGES = 1 MiB
```

Page and extent sizes can vary with configuration.

## 3.5 Page

A page is a fundamental unit of InnoDB storage and I/O management.

The common default InnoDB page size is 16 KiB.

Imagine a notebook.

Instead of storing every sentence separately in a different physical location, we organise information into pages.

InnoDB uses pages to organise records and indexes.

Important page categories include:

- Index pages.
- Undo-related pages.
- Inode pages.
- Bitmap pages.
- System pages.
- Other internal page types.

## 3.6 Record

A record represents stored row information within an InnoDB data structure.

For example:

```text
student_id = 105
name       = Aman
marks      = 90
```

This logical row is represented internally using InnoDB record formats.

The physical representation contains more than the visible SQL columns.

---

# 4. InnoDB Record Internals — Hidden Metadata 👀

When you execute:

```sql
SELECT *
FROM students;
```

You see your declared columns.

But InnoDB records may contain additional internal metadata.

Three important internal fields are:

| Internal field | General purpose |
|---|---|
| DB_TRX_ID | Identifies the transaction associated with a record version |
| DB_ROLL_PTR | Points to undo information used in version reconstruction |
| DB_ROW_ID | Internal row identifier in relevant tables without a suitable declared clustered key |

Let's understand them.

## 4.1 DB_TRX_ID

This field stores transaction-related information.

Why?

Because multiple transactions may modify data.

InnoDB needs transaction metadata to manage visibility and version history.

## 4.2 DB_ROLL_PTR

This field connects a record version with undo information.

Imagine a student changes their name:

```text
OLD NAME: Aman
NEW NAME: Aman Singh
```

If another transaction needs an older visible version, InnoDB may use undo information to reconstruct it.

The roll pointer is part of the internal version-management mechanism.

## 4.3 DB_ROW_ID

What happens if you create a table without a primary key?

InnoDB still needs a clustered organisation.

If no suitable declared primary or unique key exists, InnoDB can generate a hidden row identifier.

This is not a replacement for designing proper primary keys.

Professional database schemas should generally declare an intentional primary key.

---

# 5. B+Tree — The Heart of InnoDB Indexing 🌳

Now comes one of the most important concepts in database engineering.

Before understanding the internal B+Tree structure, let's understand why indexes exist.

## 5.1 The problem without an index

Imagine a library with 10 lakh books.

You want to find a book named:

```text
Database System Concepts
```

Without a catalogue, you might need to inspect every book.

This is similar to a full table scan.

```text
RECORD 1
RECORD 2
RECORD 3
RECORD 4
RECORD 5
...
RECORD N
```

The database may need to examine many records to find the requested value.

## 5.2 What is an index?

An index is a data structure that helps the database locate records more efficiently.

A simplified example:

```text
STUDENT TABLE
--------------------------------
ID      NAME       MARKS
--------------------------------
101     Aman       90
102     Rahul      75
103     Priya      85
104     Neha       95
```

An index on `student_id` helps locate a particular student without examining every table record.

## 5.3 Why B+Tree?

InnoDB uses B+Tree-based index structures.

A B+Tree is a balanced tree structure designed to support efficient searching and ordered access.

Its key properties include:

- Multiple keys per internal node.
- Multiple child pointers.
- Balanced leaf level.
- Ordered keys.
- Leaf-level links that support ordered traversal.

Let's visualise.

```text
                  ROOT PAGE
                [  40 | 80  ]
                /     |     \
               /      |      \
              v       v       v

        INTERNAL   INTERNAL   INTERNAL
          PAGE       PAGE       PAGE

           |          |          |
           v          v          v

        LEAF       LEAF       LEAF
        PAGE       PAGE       PAGE
```

A simplified linked-leaf representation:

```text
[10, 20, 30] ---> [40, 50, 60] ---> [70, 80, 90]
```

The actual tree contains internal and leaf pages arranged according to index structure rules.

## 5.4 Why is it efficient?

Suppose a tree has many children per internal node.

The search can eliminate large portions of the key space at each level.

The height of a balanced tree grows slowly relative to the number of entries.

This makes B+Tree indexes useful for:

- Equality lookups.
- Range searches.
- Ordered scans.
- Prefix-based searches on suitable composite indexes.

## 5.5 Clustered index

This is especially important.

In InnoDB, the clustered index defines how the table's row data is organised.

Usually, the primary key is the clustered index.

Example:

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    name VARCHAR(100),
    marks INT
);
```

The primary key determines the clustered B+Tree organisation.

The leaf pages contain the row data.

Conceptually:

```text
              PRIMARY KEY TREE
                     |
              +------+------+
              |             |
              v             v
          LEAF PAGE      LEAF PAGE
              |             |
              v             v
          COMPLETE       COMPLETE
           ROWS            ROWS
```

## 5.6 What if there is no primary key?

InnoDB chooses:

1. The primary key, if available.
2. Otherwise, the first suitable UNIQUE index whose columns are all NOT NULL.
3. Otherwise, an internally generated hidden row identifier.

This is why primary-key design matters.

## 5.7 Secondary index

A secondary index is an additional index that helps search using another column.

Example:

```sql
CREATE INDEX idx_student_name
ON students(name);
```

The secondary index stores indexed values and the corresponding primary-key value.

Conceptually:

```text
SECONDARY INDEX
-----------------------
NAME       PRIMARY KEY
-----------------------
Aman       101
Neha       104
Priya      103
Rahul      102
```

When the query needs the complete row, InnoDB may use the primary key to retrieve it from the clustered index.

This is often described as a secondary-index lookup followed by a clustered-index lookup.

## 5.8 Covering index

A covering index contains all columns needed by a query.

Example:

```sql
CREATE INDEX idx_name_marks
ON students(name, marks);
```

Query:

```sql
SELECT name, marks
FROM students
WHERE name = 'Aman';
```

The index may satisfy the query without fetching the full clustered record.

Whether the optimiser chooses it depends on the cost and query conditions.

## 5.9 Composite indexes

A composite index contains multiple columns.

```sql
CREATE INDEX idx_department_marks
ON students(department_id, marks);
```

This index is ordered by:

1. `department_id`
2. `marks` within the department ordering

The leftmost-prefix principle matters.

Potentially useful predicates include:

```sql
WHERE department_id = 10;
```

```sql
WHERE department_id = 10
  AND marks > 80;
```

But a predicate only on `marks` generally cannot use the index as an ordinary leftmost-prefix lookup in the same way.

## 5.10 Page splits

Imagine a leaf page is full.

A new key needs to be inserted.

The tree may need to reorganise pages.

This can involve a page split.

```text
BEFORE

[10, 20, 30, 40, 50]
          FULL
            |
            v

AFTER

[10, 20, 30] ---> [40, 50, 60]
```

This diagram is simplified.

Actual page splitting depends on page contents, insertion position and internal implementation.

Page splits are one reason random and sequential insertion patterns can have different storage behaviour.

---

# 6. The Buffer Pool — MySQL's Working Memory 🧠

Now imagine your database has millions of records stored on disk.

Reading every required page directly from storage would be expensive.

So InnoDB uses a memory area called the Buffer Pool.

## 6.1 What is the Buffer Pool?

The Buffer Pool caches database pages in memory.

Its main purpose is to reduce repeated disk reads and improve data access performance.

Imagine your study desk.

You do not travel to the library every time you need a book.

You keep frequently used books on your desk.

Your desk represents the Buffer Pool.

The library represents persistent storage.

```text
              SQL QUERY
                  |
                  v
            NEED DATA PAGE
                  |
                  v
          CHECK BUFFER POOL
             /       \
            /         \
           v           v
        PAGE HIT    PAGE MISS
           |           |
           v           v
       USE MEMORY   READ FROM DISK
                       |
                       v
                 LOAD INTO MEMORY
                       |
                       v
                   USE PAGE
```

## 6.2 Buffer Pool hit

A hit occurs when the requested page is already available in the Buffer Pool.

This avoids the need to read that page from persistent storage.

## 6.3 Buffer Pool miss

A miss occurs when the requested page is not currently available.

InnoDB may need to read it from storage into memory.

This can increase access latency.

## 6.4 Clean and dirty pages

Not all cached pages are identical.

### Clean page

A clean page has no outstanding modification that needs to be written to the corresponding persistent page.

### Dirty page

A dirty page has been modified in memory and its corresponding persistent page has not yet been updated.

Example:

```text
        DISK PAGE
            |
            v
      LOAD INTO MEMORY
            |
            v
       MODIFY RECORD
            |
            v
       DIRTY BUFFER PAGE
            |
            v
       FLUSH TO STORAGE
            |
            v
        CLEAN PAGE
```

InnoDB does not need to write every modified page immediately.

It uses background flushing and recovery mechanisms.

## 6.5 Why does flushing matter?

Suppose your application updates a record.

The change may first modify the page in memory.

The database must still preserve the required durability guarantees.

Redo logging and crash recovery are essential here.

A dirty page being in memory does not mean the committed transaction has lost durability.

The durability mechanism involves redo logging and the configured flushing behaviour.

## 6.6 Buffer Pool LRU-related management

InnoDB uses LRU-related page-management strategies.

LRU stands for Least Recently Used.

A simplified concept:

```text
RECENTLY USED  <---------------->  OLDER
     |                              |
     v                              v
  HOT PAGES                     COLD PAGES
```

However, InnoDB's implementation is more sophisticated than a simple textbook LRU list.

It uses separate management regions and additional mechanisms to reduce undesirable page eviction.

## 6.7 Read-ahead

Read-ahead means anticipating future page access and loading pages before they are explicitly requested.

For example, when reading pages sequentially, InnoDB may predict that nearby pages will soon be needed.

This can reduce future access latency.

But incorrect predictions may load pages that are never used.

## 6.8 Change Buffer

The change buffer is an InnoDB mechanism that can buffer certain changes to secondary-index pages when those pages are not currently in the Buffer Pool.

The changes can be merged when the relevant pages are later loaded.

This helps reduce immediate random I/O in suitable workloads.

Its behaviour and applicability depend on MySQL version and configuration.

## 6.9 Adaptive Hash Index

InnoDB can use an Adaptive Hash Index to accelerate certain frequently accessed index lookups.

It builds hash-based structures from observed access patterns.

It is an optimisation, not a replacement for the underlying B+Tree indexes.

Whether it helps depends on the workload.

---

# 7. Transactions — The Internal Promise of Correctness 🔐

Imagine transferring money between two bank accounts.

```text
ACCOUNT A: ₹5000
ACCOUNT B: ₹2000
```

Transfer ₹1000 from A to B.

Expected:

```text
ACCOUNT A: ₹4000
ACCOUNT B: ₹3000
```

Both operations must behave as one logical transaction.

A transaction is a logical unit of work.

## 7.1 ACID

| Property | Meaning |
|---|---|
| Atomicity | All-or-nothing behaviour |
| Consistency | Transactions preserve required integrity rules |
| Isolation | Concurrent transactions are controlled according to isolation rules |
| Durability | Committed changes survive failures within the configured durability guarantees |

Remember:

ACID is not a single algorithm.

It is a set of transaction properties supported through multiple mechanisms.

## 7.2 Atomicity

If the transfer fails halfway, the database should not leave an invalid partial transfer.

## 7.3 Consistency

The database should preserve constraints and application-defined invariants.

## 7.4 Isolation

Concurrent transactions should not observe or produce behaviour outside the guarantees of the selected isolation level.

## 7.5 Durability

After a successful commit, the database must preserve the committed change according to its durability configuration.

---

# 8. Undo Log — How InnoDB Maintains Older Versions ↩️

Suppose a record changes:

```text
BEFORE:
marks = 70

AFTER:
marks = 90
```

InnoDB uses undo information to support rollback and consistent reads.

Conceptually:

```text
        CURRENT RECORD
         marks = 90
              |
              v
          UNDO LINK
              |
              v
        PREVIOUS VERSION
         marks = 70
```

This is a simplified representation of version history.

Undo information is not simply a complete duplicate of every old table.

It stores information needed for rollback and reconstructing earlier versions.

## 8.1 Why does undo matter?

Undo supports:

- Transaction rollback.
- Multi-version concurrency control.
- Consistent reads.
- Version reconstruction.

## 8.2 What is MVCC?

MVCC stands for Multi-Version Concurrency Control.

It allows transactions to work with appropriate versions of data instead of requiring every read to block every write.

Imagine a document with multiple saved versions.

Different readers may be entitled to see different versions according to transaction visibility rules.

## 8.3 Read views

InnoDB uses read views to determine which transaction versions are visible to a consistent read.

Visibility depends on transaction state and the read view's rules.

The details differ across isolation levels.

For example, under the common InnoDB REPEATABLE READ behaviour, ordinary consistent reads within a transaction generally reuse the transaction's read view.

Under READ COMMITTED, each consistent read normally gets a fresh read view.

Locking reads are different from ordinary consistent reads.

---

# 9. Redo Log — How InnoDB Protects Committed Changes 🔄

Now suppose the database modifies a page in memory.

What happens if the machine suddenly loses power before the modified page is written to its final data-file location?

This is where redo logging becomes essential.

## 9.1 What is redo logging?

Redo logs record information used to reapply changes during crash recovery.

Imagine writing an important update in a notebook.

Before updating the main book, you record the change in a recovery journal.

If the main book is damaged or the system stops unexpectedly, the journal can help reconstruct the intended state.

Conceptually:

```text
          TRANSACTION UPDATE
                  |
                  v
             REDO LOG
                  |
                  v
           COMMIT PROCESS
                  |
                  v
          DATA PAGE FLUSH
                  |
                  v
          PERSISTENT STORAGE
```

Actual ordering and durability behaviour depend on InnoDB's logging and flushing implementation and configuration.

## 9.2 Undo vs redo

This distinction is extremely important.

| Undo | Redo |
|---|---|
| Supports rollback | Supports crash recovery |
| Helps reconstruct older versions | Helps reapply logged modifications |
| Important for MVCC | Important for durability |
| Used to reverse uncommitted work | Used to recover required changes |

Memory trick:

- Undo = move back. ↩️
- Redo = apply again. 🔁

## 9.3 Write-Ahead Logging

Write-Ahead Logging, or WAL, means the relevant log information must be made durable before the corresponding modified data page is allowed to be written in a way that would violate recovery requirements.

This is a fundamental database recovery principle.

## 9.4 Checkpoints

A checkpoint helps coordinate recovery and the relationship between log records and dirty pages.

It reduces the amount of historical log work that may need to be considered during recovery.

A checkpoint does not mean every transaction is automatically complete.

It is part of the storage and recovery lifecycle.

## 9.5 Doublewrite mechanism

InnoDB uses a doublewrite mechanism to help protect against partial page writes in relevant configurations.

A page may be written through an intermediate protected area before its final destination.

This provides a recovery path if a page write is interrupted.

The exact mechanism varies by MySQL version and configuration.

---

# 10. Query Optimiser Internals 🧠

We now move from storage to decision-making.

Suppose you execute:

```sql
SELECT *
FROM students
WHERE department_id = 10;
```

The database may have multiple ways to retrieve the result.

Possible approaches:

1. Scan the complete table.
2. Use an index.
3. Use an alternative access path.

The Query Optimiser evaluates candidate execution strategies.

## 10.1 What is a query optimiser?

A query optimiser is the component responsible for selecting an execution strategy for a query.

Its objective is to choose an efficient plan based on the query, available indexes, statistics, estimated costs and supported transformations.

Important:

The optimiser does not necessarily choose the plan that is best in every real-world circumstance.

It chooses based on available information and its cost model.

## 10.2 Query processing pipeline

```text
             SQL STATEMENT
                   |
                   v
                 PARSER
                   |
                   v
          SEMANTIC ANALYSIS
                   |
                   v
           QUERY OPTIMISER
                   |
                   v
            EXECUTION PLAN
                   |
                   v
              EXECUTION
                   |
                   v
                RESULT
```

The exact internal stages and implementation details depend on the MySQL version.

## 10.3 What is an execution plan?

An execution plan describes how the database intends to execute a query.

For example, it may describe:

- Which table to access first.
- Which index to use.
- How to access records.
- How to join tables.
- Whether sorting is required.
- Whether temporary structures are needed.

## 10.4 Full table scan

A full table scan reads the table's records through a scan access path.

Example:

```sql
SELECT *
FROM students;
```

If the table contains only 10 rows, a full scan may be perfectly reasonable.

Do not assume every full table scan is bad.

## 10.5 Index lookup

An index lookup uses an index to locate relevant records.

Example:

```sql
SELECT *
FROM students
WHERE student_id = 105;
```

If `student_id` is the primary key, MySQL can use the clustered index for lookup.

## 10.6 Range scan

A range scan accesses a range of indexed values.

Example:

```sql
SELECT *
FROM students
WHERE marks BETWEEN 80 AND 95;
```

A suitable index may allow MySQL to access the relevant range.

## 10.7 Join processing

When joining multiple tables, MySQL must decide how to access the tables and combine rows.

Possible join techniques include:

- Nested-loop joins.
- Index nested-loop joins.
- Hash joins in supported situations and versions.

Join order can significantly affect performance.

---

# 11. Cost-Based Optimisation — How the Optimiser Thinks 💰

The optimiser estimates the cost of possible execution plans.

It does not literally know the exact future execution time.

It estimates.

## 11.1 What is cost?

Cost is an internal estimate used to compare execution alternatives.

The optimiser may consider factors such as:

- Number of rows expected.
- Number of rows examined.
- Index access.
- Table scans.
- Join operations.
- Sorting.
- Temporary structures.
- Available statistics.

## 11.2 Selectivity

Selectivity describes how strongly a condition filters the data.

Example:

Suppose a table has 10,000 rows.

Condition A returns 5 rows.

Condition B returns 8,000 rows.

Condition A is more selective.

```text
TOTAL ROWS: 10,000

CONDITION A
  [#####................................]
       5 rows

CONDITION B
  [############################........]
       8,000 rows
```

This illustration is conceptual, not a measured dataset.

## 11.3 Cardinality

Cardinality describes the number of distinct values in a column or, depending on context, the estimated number of rows produced by an operation.

In optimiser discussions, be precise about which meaning is intended.

For example:

```text
department_id:

10
10
10
20
20
30
```

Distinct value count:

```text
3
```

That is the column's distinct-value cardinality.

## 11.4 Statistics

The optimiser relies on statistics to estimate data distribution.

If statistics are inaccurate or insufficient, estimates may be poor.

MySQL supports mechanisms such as:

- Index statistics.
- Persistent InnoDB statistics.
- Histograms.

Histograms can help estimate distributions for columns where ordinary index statistics may not provide enough detail.

## 11.5 Why can a query become slow?

Imagine the optimiser expects:

```text
Estimated rows: 10
```

But the actual operation processes:

```text
Actual rows: 100,000
```

The estimate is far from reality.

The selected plan may therefore be inefficient.

This is one reason estimated and actual execution information must be compared.

---

# 12. EXPLAIN — Look Inside the Execution Plan 🔍

Now let's practise.

Create a test table:

```sql
CREATE DATABASE optimiser_lab;
USE optimiser_lab;

CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    marks INT
);
```

Create an index:

```sql
CREATE INDEX idx_department
ON students(department_id);
```

Inspect the plan:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 10;
```

## 12.1 Why use EXPLAIN?

It helps inspect the optimiser's chosen execution strategy.

You may see information about:

- Table access.
- Possible indexes.
- Selected index.
- Estimated rows.
- Filtering.
- Join order.

## 12.2 EXPLAIN FORMAT=JSON

MySQL also supports a JSON representation:

```sql
EXPLAIN FORMAT=JSON
SELECT *
FROM students
WHERE department_id = 10;
```

This provides a more structured description of the execution plan.

## 12.3 EXPLAIN ANALYZE

For supported statements and MySQL versions:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 10;
```

This executes the statement and reports actual execution information.

⚠️ Important: EXPLAIN ANALYZE executes the statement. Do not assume it is harmless for every statement type. A modifying statement may actually modify data.

Use disposable test environments when experimenting.

## 12.4 Estimated vs actual execution

| Information | Meaning |
|---|---|
| Estimated rows | Optimiser's predicted row count |
| Actual rows | Observed row count |
| Estimated cost | Cost model estimate |
| Actual time | Measured execution time |

A large difference between estimated and actual rows can indicate a statistics or estimation problem.

It does not automatically prove an optimiser defect.

---

# 13. Researching the Optimiser Through Source Code 🔬

Now we connect the theory to MySQL's actual implementation.

## 13.1 Where to investigate?

The MySQL source repository contains multiple components.

Important directories include:

```text
mysql-server/
|
+-- sql/
|   +-- SQL processing and optimiser-related implementation
|
+-- storage/
|   +-- Storage engine implementations
|
+-- include/
|   +-- Shared declarations and headers
|
+-- unittest/
|   +-- Unit tests
|
+-- mysql-test/
|   +-- Test infrastructure and test cases
|
+-- cmake/
|   +-- Build configuration
|
+-- client/
|   +-- Client programs
```

This is an illustrative high-level map.

Directory organisation can change between branches and releases.

## 13.2 Source investigation workflow

```text
       SELECT INTERNAL COMPONENT
                  |
                  v
        SEARCH SOURCE SYMBOLS
                  |
                  v
          FIND IMPLEMENTATION
                  |
                  v
         TRACE FUNCTION CALLS
                  |
                  v
          READ RELATED TESTS
                  |
                  v
          CREATE RESEARCH NOTE
                  |
                  v
           VERIFY FINDINGS
```

## 13.3 Useful source navigation tools

On Linux:

```bash
grep -R "search_term" sql/
```

With ripgrep:

```bash
rg "search_term" sql/
```

Inspect Git history:

```bash
git log --oneline --all -20
```

Inspect a file's history:

```bash
git log --oneline -- path/to/file
```

Search symbols:

```bash
rg "function_name" sql storage include
```

The actual symbol names must be identified from your selected source checkout.

## 13.4 Why read the tests?

Source code tells you how an implementation is written.

Tests help explain what behaviour the project expects.

Reading both is important.

A source-code interpretation without understanding the associated tests can lead to incorrect conclusions.

---

# 14. Investigating InnoDB Internals Through Source Code ⚙️

Now select one storage-engine research area.

For example:

**How does InnoDB manage Buffer Pool pages?**

Research questions:

1. How are Buffer Pool instances organised?
2. How are pages represented internally?
3. How are pages located?
4. How are pages marked dirty?
5. How are dirty pages flushed?
6. How does page eviction work?
7. How does read-ahead operate?

Do not attempt to answer all questions from one function.

Follow the relevant data structures, callers, implementation and tests.

## 14.1 Build a source investigation map

```text
              BUFFER POOL
                   |
          +--------+--------+
          |                 |
          v                 v
       PAGE LOOKUP       PAGE FLUSH
          |                 |
          v                 v
       PAGE STATE        DIRTY STATE
          |                 |
          v                 v
       EVICTION          I/O PROCESS
```

This is a research map, not a claim about exact internal call order.

## 14.2 Research note example

```markdown
# Buffer Pool Research Note

## Research Question

How does InnoDB manage cached pages?

## Source Version

Record the exact Git commit.

## Relevant Components

Record the actual files and symbols found.

## Data Structures

Describe the relevant structures.

## Observed Behaviour

Describe what happens in the selected code path.

## Related Tests

Record the tests examined.

## Hypothesis

State the explanation being investigated.

## Evidence

Include source references and experiment results.

## Open Questions

List unresolved points.
```

This is how source-code research becomes reproducible.

---

# 15. Controlled Experiments — Prove Your Understanding 🧪

Reading code is not enough.

We also need experiments.

Let's design five.

## Experiment 1 — Primary key lookup

Create a table with a primary key.

Execute:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 105;
```

Investigate:

- Access method.
- Selected index.
- Estimated rows.
- Whether the lookup uses the clustered index.

## Experiment 2 — Secondary index lookup

Create:

```sql
CREATE INDEX idx_student_department
ON students(department_id);
```

Execute:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 10;
```

Investigate:

- Whether the secondary index is selected.
- Whether the result needs clustered-index access.
- Whether the selected index is covering.

## Experiment 3 — Composite index

Create:

```sql
CREATE INDEX idx_dept_marks
ON students(department_id, marks);
```

Compare:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 10;
```

with:

```sql
EXPLAIN
SELECT *
FROM students
WHERE marks > 80;
```

Investigate the leftmost-prefix principle.

## Experiment 4 — Buffer Pool observation

Inspect relevant InnoDB status counters before and after a controlled workload.

Example:

```sql
SHOW GLOBAL STATUS LIKE 'Innodb_buffer_pool%';
```

Repeat a workload and observe changes.

Be careful:

- Counters may be cumulative.
- Other sessions may affect results.
- A hit ratio alone does not describe complete database health.
- Small experiments may not represent production behaviour.

## Experiment 5 — Query-plan investigation

Execute:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 10;
```

Compare estimated and actual execution information.

Investigate why the optimiser selected the observed plan.

---

# 16. Advanced Research Topics 🧠

Once the fundamentals are understood, investigate these areas.

## 16.1 InnoDB purge

Undo records cannot remain indefinitely.

InnoDB must eventually remove obsolete undo information that is no longer required by active transactions.

This cleanup process is associated with purge.

Long-running transactions can delay the removal of old versions.

Research questions:

- What determines whether an undo record is still needed?
- How do read views affect purge?
- What happens when history accumulates?
- Which status variables help investigate the situation?

## 16.2 Change Buffer internals

Investigate:

- What types of secondary-index changes can be buffered?
- When are changes merged?
- How does the mechanism interact with page access?
- Which workloads benefit?

## 16.3 Adaptive Hash Index

Investigate:

- Why the structure exists.
- Which access patterns can benefit.
- How it relates to B+Tree access.
- Why it is not always beneficial.

## 16.4 Optimiser histograms

Investigate:

- How histograms represent data distribution.
- Why distinct-value statistics can be insufficient.
- How histograms affect selectivity estimates.
- When estimates may still be inaccurate.

## 16.5 Join optimisation

Investigate:

- Join order.
- Nested-loop execution.
- Index nested-loop execution.
- Hash join availability.
- Join buffering.
- Cost estimation.

## 16.6 Query transformations

Investigate:

- Predicate pushdown.
- Subquery transformations.
- Semijoin strategies.
- Derived-table optimisation.
- Constant folding.

The exact transformations depend on query structure and MySQL version.

---

# 17. Common Research Mistakes 🚨

Avoid these mistakes.

| Mistake | Why it is problematic |
|---|---|
| Assuming every full scan is bad | Small tables may be faster to scan |
| Assuming every index improves performance | Indexes have storage and write costs |
| Treating estimated rows as actual rows | They are different measurements |
| Assuming Buffer Pool hit ratio proves health | It is only one metric |
| Reading one source function and declaring the architecture understood | Behaviour often spans multiple components |
| Treating all MySQL versions as identical | Implementation evolves |
| Benchmarking with uncontrolled conditions | Results become difficult to interpret |
| Treating every unexpected result as a server bug | SQL semantics and application logic must be checked |

One more important rule:

**Never report a source-code hypothesis as a verified defect without sufficient evidence.** 🎯

---

# 18. DHritii Engineering Connection 🚀

Let's connect these concepts with DHritii Companion OS.

Imagine DHritii stores:

- User accounts.
- Learning progress.
- Course enrolments.
- Quizzes.
- Conversation metadata.
- Agent execution records.

Some operations need transactional correctness.

Others need efficient retrieval.

Consider:

```sql
SELECT *
FROM learning_progress
WHERE user_id = 105
  AND course_id = 20;
```

Potential engineering questions:

1. Is there a suitable composite index?
2. Does the query use the expected access path?
3. Is the primary key designed appropriately?
4. Does the workload create excessive random I/O?
5. Are frequently accessed pages staying in memory?
6. Are long-running transactions affecting version cleanup?
7. Are optimiser estimates representative of the data distribution?

Your job is not to add indexes blindly.

Your job is to investigate the workload, understand the internal mechanisms and validate the resulting design.

## DHritii Research Project

**Project name: DHritii MySQL Internal Behaviour Observatory**

Required components:

```text
dhritii-mysql-internal-observatory/
|
+-- README.md
|
+-- storage-research/
|   +-- tablespace-analysis.md
|   +-- page-architecture.md
|   +-- btree-research.md
|
+-- buffer-pool/
|   +-- observation-plan.md
|   +-- experiments.md
|
+-- optimiser/
|   +-- query-plan-analysis.md
|   +-- cardinality-research.md
|   +-- index-experiments.md
|
+-- source-code/
|   +-- source-map.md
|   +-- function-tracing.md
|   +-- research-notes.md
|
+-- reports/
    +-- findings.md
    +-- limitations.md
    +-- final-report.md
```

Your final report must distinguish:

- Observed behaviour.
- Source-code evidence.
- Hypotheses.
- Verified conclusions.
- Unresolved questions.

---

# 19. Practical Mastery Assessment 🏆

Complete these tasks to evaluate your understanding.

### Task A — Storage Architecture

Explain the relationship between:

- Tablespace.
- Segment.
- Extent.
- Page.
- Record.

### Task B — Index Engineering

Explain:

- B+Tree.
- Clustered index.
- Secondary index.
- Composite index.
- Covering index.
- Page split.

### Task C — Buffer Pool

Explain:

- Page hit.
- Page miss.
- Dirty page.
- Clean page.
- Flushing.
- Read-ahead.

### Task D — Transaction Internals

Explain:

- Undo.
- Redo.
- MVCC.
- Read views.
- Checkpoints.
- Doublewrite.

### Task E — Query Optimiser

Explain:

- Cost-based optimisation.
- Selectivity.
- Cardinality.
- Statistics.
- Execution plans.
- Estimated vs actual rows.

### Task F — Source-Code Research

Choose one internal component and document:

1. Its purpose.
2. Relevant source files.
3. Important data structures.
4. Relevant functions.
5. Related tests.
6. Your observations.
7. Your conclusions.

---

# 20. AKTU and GATE Revision Corner 🎓

## Important conceptual questions

1. What is a database storage engine?
2. Explain InnoDB storage architecture.
3. What is a tablespace?
4. Explain pages and extents.
5. What is a B+Tree?
6. Differentiate clustered and secondary indexes.
7. Explain the Buffer Pool.
8. Differentiate clean and dirty pages.
9. What is MVCC?
10. Differentiate undo and redo logs.
11. What is Write-Ahead Logging?
12. Explain the role of checkpoints.
13. What is a query optimiser?
14. Explain cost-based optimisation.
15. Differentiate selectivity and cardinality.
16. What is an execution plan?
17. Why are estimated and actual rows different?
18. What is a covering index?

## Numerical practice

Suppose an InnoDB configuration uses:

- Page size: 16 KiB.
- Extent size: 64 pages.

Calculate the extent size.

\[
64 \times 16 = 1024\ KiB
\]

\[
1024\ KiB = 1\ MiB
\]

Therefore:

**Extent size = 1 MiB.**

---

# 21. Final Mastery Checklist ✅

## Storage Engine

- [ ] Understand storage engine responsibilities.
- [ ] Explain InnoDB architecture.
- [ ] Understand tablespaces.
- [ ] Understand segments and extents.
- [ ] Understand pages and records.
- [ ] Understand internal record metadata.

## Index Engineering

- [ ] Explain B+Tree structures.
- [ ] Explain clustered indexes.
- [ ] Explain secondary indexes.
- [ ] Understand composite indexes.
- [ ] Understand covering indexes.
- [ ] Explain page splits.

## Buffer Pool

- [ ] Explain page hits and misses.
- [ ] Explain dirty and clean pages.
- [ ] Understand flushing.
- [ ] Understand LRU-related management.
- [ ] Explain read-ahead.
- [ ] Understand Change Buffer.
- [ ] Understand Adaptive Hash Index.

## Transaction Internals

- [ ] Understand ACID.
- [ ] Explain undo logging.
- [ ] Explain redo logging.
- [ ] Understand MVCC.
- [ ] Understand read views.
- [ ] Explain purge.
- [ ] Understand checkpoints.
- [ ] Understand doublewrite.

## Optimiser Research

- [ ] Understand query processing.
- [ ] Understand cost-based optimisation.
- [ ] Understand selectivity.
- [ ] Understand cardinality.
- [ ] Understand statistics and histograms.
- [ ] Read EXPLAIN output.
- [ ] Understand EXPLAIN ANALYZE.
- [ ] Investigate query-plan decisions.

## Source-Code Research

- [ ] Navigate the MySQL repository.
- [ ] Identify relevant source files.
- [ ] Trace functions and data structures.
- [ ] Read associated tests.
- [ ] Record the exact source version.
- [ ] Write evidence-based research notes.

---

# 22. What's Next? — Module 04 🤝

You now understand three major parts of MySQL engineering:

```text
MODULE 01
SOURCE-CODE ARCHITECTURE
          |
          v
MODULE 02
BUG REPRODUCTION AND TESTING
          |
          v
MODULE 03
STORAGE ENGINE AND OPTIMISER
          |
          v
MODULE 04
OPEN-SOURCE CONTRIBUTION
          |
          v
MODULE 05
INDEPENDENT RESEARCH CAPSTONE
```

In the next module, we will learn how to participate in real open-source engineering.

We will explore:

- Understanding contribution workflows.
- Finding suitable issues.
- Reading contribution guidelines.
- Preparing development environments.
- Writing patches.
- Submitting tests.
- Reviewing code.
- Responding to review feedback.
- Collaborating with maintainers.
- Building a credible contribution history.

The objective is to move from studying MySQL source code to contributing meaningfully to a real software project. 🌍

---

# Final Thought ❤️

A normal SQL developer asks:

"How can I make this query work?" 🙂

A database engineer asks:

"Why did MySQL choose this execution plan?" 🤔

A systems researcher asks:

"Which internal data structures and algorithms produced this behaviour?" 🔬

And an excellent open-source engineer asks:

"Can I understand the implementation deeply enough to improve it, prove the improvement and help maintain it?" 🚀

That's the mindset we're building, one module at a time. 🧠
