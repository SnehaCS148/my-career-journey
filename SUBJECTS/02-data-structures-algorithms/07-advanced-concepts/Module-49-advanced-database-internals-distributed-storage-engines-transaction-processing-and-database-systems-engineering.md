# Module 49 — Advanced Database Internals, Distributed Storage Engines, Transaction Processing & Database Systems Engineering 💾🚀

> **Understand how databases store, organise, retrieve, protect, recover and distribute information internally.** 🧠

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Module | 49 |
| Difficulty | Advanced |
| Primary Languages | C++20, Python, SQL |
| Core Domains | DBMS, Storage Engines, Distributed Databases |
| Database Concepts | Transactions, Indexing, Query Processing |
| Storage Concepts | Pages, B-Trees, WAL, Buffer Pools |
| Distributed Concepts | Replication, Sharding, Consistency |
| Engineering Project | DatabaseCore |

---

# 0. Welcome to the Database Engineering Laboratory 🧪

Imagine you are building a banking application. 🏦

Millions of users have accounts, transactions, balances and payment histories. 💳

Where should all this information live? 🤔

You cannot simply store everything in ordinary variables because variables disappear when a program terminates. 😭

You need a system that can:

- Store information permanently. 💾
- Retrieve information efficiently. ⚡
- Update records safely. ✍️
- Prevent invalid operations. 🛡️
- Recover after crashes. 🔄
- Handle multiple users simultaneously. 👥
- Support large datasets. 📚
- Distribute data across machines. 🌍

That system is a database. 🧠

But here's the interesting part: **a database is itself a sophisticated software engineering system built using data structures, algorithms, operating-system facilities and storage-management techniques.** 🤯

## 0.1 What Is a Database?

A database is an organised collection of information that can be stored, managed and retrieved. 💾

Examples:

- Student records. 🎓
- Bank accounts. 🏦
- Product catalogues. 🛍️
- Messaging histories. 💬
- Medical records. 🏥
- Device configurations. 📱

## 0.2 What Is a DBMS?

DBMS stands for Database Management System. ⚙️

It is software that manages databases and provides mechanisms for storing, retrieving, updating and protecting data. 🧠

Examples include:

- PostgreSQL.
- MySQL.
- SQLite.
- Microsoft SQL Server.
- Oracle Database.
- MongoDB.

## 0.3 Database vs DBMS

| Database | DBMS |
|---|---|
| Collection of organised data | Software managing the data |
| Contains records | Provides database operations |
| Represents stored information | Controls storage and access |
| Example: Student database | Example: PostgreSQL |

Think of a database as a library of books and the DBMS as the complete library-management system. 📚

## 0.4 The Internal Database Architecture

```text
                  APPLICATION
                       |
                       v
                   SQL QUERY
                       |
                       v
                QUERY PROCESSOR
                       |
                       v
                QUERY OPTIMISER
                       |
                       v
                 EXECUTION ENGINE
                       |
              +--------+--------+
              |        |        |
              v        v        v
           BUFFER   INDEX    TRANSACTION
            POOL    MANAGER    MANAGER
              |        |        |
              +--------+--------+
                       |
                       v
                 STORAGE ENGINE
                       |
              +--------+--------+
              |        |        |
              v        v        v
            DATA     WAL      INDEX
            FILES    LOGS     FILES
                       |
                       v
                 PHYSICAL STORAGE
```

A database contains multiple cooperating subsystems rather than one giant function that simply saves records. 🧠

## 0.5 Learning Objectives 🎯

By completing this module, you should understand:

1. Database architecture. 🏗️
2. Database storage internals. 💾
3. Pages and records. 📄
4. Database buffer pools. 🧠
5. Disk-based data structures. 🌳
6. B-Trees and B+ Trees. 🌲
7. Hash indexes. 🔑
8. Database indexing. 🔍
9. Query processing. ⚙️
10. Query optimisation. 🚀
11. Relational algebra. 🧮
12. Database transactions. 💳
13. ACID properties. 🔐
14. Concurrency control. 👥
15. Locking protocols. 🔒
16. MVCC. 📸
17. Deadlocks. 🚧
18. Write-Ahead Logging. 📜
19. Crash recovery. 🛟
20. Checkpointing. 📸
21. Database replication. 🌍
22. Database sharding. 🧩
23. Distributed storage engines. 🌐
24. Database consistency. ⚖️
25. Database partitioning. 📦
26. Compaction and storage maintenance. 🧹
27. Column-oriented storage. 📊
28. Database benchmarking. 📈
29. Database security. 🛡️
30. Database engineering with C++20. 💻
31. DatabaseCore engineering project. 🚀

---

# 1. Database Fundamentals — Understanding How Information Lives 💾

Before opening the engine, let's understand what it is managing. 🧠

## 1.1 What Is Data?

Data is a representation of information that a computer can store and process. 📚

For example:

```text
Student ID: 101
Name: Aman
Branch: CSE
Semester: 2
```

This is a small collection of related information. 🎓

## 1.2 What Is a Record?

A record is a collection of related fields describing one entity. 📄

Example:

| Student ID | Name | Branch |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | ECE |
| 103 | Priya | IT |

Each row represents one record. 🧠

## 1.3 What Is a Field?

A field represents one individual attribute in a record. 📌

For example:

```text
Student ID = 101
Name = Aman
Branch = CSE
```

Here, Student ID, Name and Branch are fields. 🧠

## 1.4 What Is a Table?

A relational database organises related records into tables. 📊

```text
+------------+----------+--------+
| Student ID | Name     | Branch |
+------------+----------+--------+
| 101        | Aman     | CSE    |
| 102        | Rahul    | ECE    |
| 103        | Priya    | IT     |
+------------+----------+--------+
```

A table consists of rows and columns. 📋

## 1.5 What Is a Primary Key?

A primary key uniquely identifies a record within a table. 🔑

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    branch TEXT
);
```

Here, `student_id` is the primary key. 🧠

## 1.6 What Is a Foreign Key?

A foreign key establishes a relationship with a candidate or primary key in another table, subject to the database's constraint rules. 🔗

Example:

```sql
CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT
);

CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);
```

The foreign key helps enforce referential integrity. 🛡️

---

# 2. Database Storage Internals — How Data Reaches the Disk 💽

Now comes the interesting part. 😭

When you execute:

```sql
INSERT INTO students
VALUES (101, 'Aman', 'CSE');
```

Where does the information physically go? 🤔

It does not simply get thrown into a random disk location. 🧠

A database storage engine manages how records are organised and stored. 💾

## 2.1 What Is a Storage Engine?

A storage engine is the subsystem responsible for storing, retrieving and managing database data according to its storage architecture. ⚙️

Different database systems use different storage engines and internal designs. 📚

## 2.2 Logical Storage vs Physical Storage

Logical storage describes how users and database software organise information. 🧠

Physical storage describes how bytes are represented in storage files and devices. 💽

```text
LOGICAL VIEW

DATABASE
   |
   +---- TABLE
           |
           +---- ROWS
           |
           +---- COLUMNS


PHYSICAL VIEW

DATABASE FILE
     |
     +---- PAGE
             |
             +---- RECORD
             |
             +---- RECORD
             |
             +---- FREE SPACE
```

The logical table does not necessarily correspond to one continuous physical file region. ⚠️

## 2.3 Database Pages

A database page is a unit of storage management used by many database systems. 📄

Think of a page as a sheet containing several records. 📚

For example:

```text
DATABASE PAGE
+--------------------------------+
| PAGE HEADER                    |
+--------------------------------+
| RECORD 1                       |
+--------------------------------+
| RECORD 2                       |
+--------------------------------+
| RECORD 3                       |
+--------------------------------+
| FREE SPACE                     |
+--------------------------------+
| SLOT DIRECTORY                 |
+--------------------------------+
```

A page may contain:

- Page metadata. 📋
- Record data. 📄
- Slot directory information. 🔢
- Free-space information. 📦

The exact page layout is database-specific. 🧠

## 2.4 Why Pages?

Suppose a database reads one byte at a time from storage. 😭

That would create enormous overhead. ⚠️

Instead, database systems commonly transfer and manage data in blocks or pages. 📦

Pages help organise storage and reduce the number of individual I/O operations needed for many workloads. ⚡

## 2.5 Page Size

Different database systems use different page sizes. 📏

For example, a system may use pages of several kilobytes. 📄

Do not assume every DBMS uses the same page size. ⚠️

## 2.6 Page IDs

A page identifier helps a storage engine locate a particular page within its storage structure. 🔢

A simplified page address might be:

```text
File ID: 5
Page ID: 120
```

This identifies a page through the database's storage-management scheme. 🧠

---

# 3. Records, Slotted Pages and Free-Space Management 📄

How can a database fit records of different sizes inside a page? 🤔

This is where record layout becomes important. 🧠

## 3.1 Fixed-Length Records

A fixed-length record uses a predefined size for its fields. 📏

Example:

```text
Student ID: 4 bytes
Age:        4 bytes
Status:     1 byte
```

The total can be calculated from the chosen representation and alignment rules. 🧮

## 3.2 Variable-Length Records

A variable-length record contains fields whose sizes can differ. 📦

Example:

```text
ID:   101
Name: Aman
Bio:  A longer description...
```

The database needs a way to locate fields and manage unused space. 🧠

## 3.3 Slotted Page Structure

A slotted page stores record data and a directory of slots describing record locations. 📄

```text
+-----------------------------+
| PAGE HEADER                 |
+-----------------------------+
| SLOT 0 -> RECORD A          |
| SLOT 1 -> RECORD B          |
| SLOT 2 -> RECORD C          |
+-----------------------------+
|                             |
|       FREE SPACE            |
|                             |
+-----------------------------+
| RECORD C                    |
| RECORD B                    |
| RECORD A                    |
+-----------------------------+
```

The slot directory can help locate records even when record contents move within a page. 🔍

## 3.4 Why Slotted Pages Are Useful

- Support variable-length records. 📦
- Manage free space. 🧹
- Allow record movement within a page. 🔄
- Help preserve logical record references through slot identifiers in suitable designs. 🔑

## 3.5 Record Deletion

When a record is deleted, its occupied space may become available for reuse. 🗑️

The database may need to compact or reorganise the page to reduce fragmentation. 🧹

---

# 4. Buffer Pool — The Database's Working Memory 🧠

Imagine you repeatedly read a book from a library. 📚

Would you walk to the library every time you needed the same page? 😭

Probably not. 😂

You would keep frequently used pages nearby. 🧠

Databases use a similar idea called a buffer pool. 💾

## 4.1 What Is a Buffer Pool?

A buffer pool is an area of memory used by a database to cache database pages read from storage. 🧠

It reduces the need to repeatedly access slower storage devices. ⚡

## 4.2 Basic Architecture

```text
              DATABASE QUERY
                     |
                     v
                BUFFER POOL
                     |
              +------+------+
              |             |
              v             v
           PAGE HIT      PAGE MISS
              |             |
              v             v
          USE PAGE       READ FROM DISK
                            |
                            v
                       BUFFER POOL
```

## 4.3 Buffer Hit

A requested page already exists in the buffer pool. ⚡

The database can use the cached copy instead of reading that page from storage again. 🧠

## 4.4 Buffer Miss

A requested page is absent from the buffer pool. 🔍

The database must fetch it from the relevant storage layer. 💽

## 4.5 Dirty Page

A dirty page is a cached page that has been modified and whose changes have not yet been written to the relevant persistent storage location. ✍️

```text
PAGE LOADED
     |
     v
PAGE MODIFIED
     |
     v
DIRTY PAGE
     |
     v
WRITE BACK
     |
     v
CLEAN PAGE
```

## 4.6 Page Replacement

If the buffer pool is full, the system may need to evict a page. 🧹

Common replacement strategies include:

- LRU. 🔄
- Clock-based approaches. 🕰️
- Database-specific replacement policies. ⚙️

A dirty page generally needs appropriate write-back handling before its buffer frame can be safely reused. 🛡️

## 4.7 LRU Intuition

LRU means Least Recently Used. 🧠

The page that has not been used for the longest time is a candidate for replacement. 📉

Example:

```text
PAGE ACCESS ORDER

A -> B -> C -> D

A was accessed earliest.

NEW PAGE E ARRIVES.

LRU CANDIDATE: A
```

Real database buffer managers may use more sophisticated policies than pure LRU. ⚠️

---

# 5. Database Indexing — Finding Information Faster 🔍

Imagine a book containing 1,000 pages. 📚

You need to find the word "Database". 😭

Would you read every page from beginning to end? 🤯

No, you would use the index. 📖

A database index performs a similar job. 🧠

## 5.1 What Is a Database Index?

A database index is an auxiliary data structure that helps the database locate records without scanning the entire table. 🔍

Example:

```sql
CREATE INDEX idx_student_name
ON students(name);
```

The database can use this index for suitable queries. ⚡

## 5.2 Without an Index

```text
TABLE
 |
 +---- ROW 1
 +---- ROW 2
 +---- ROW 3
 +---- ROW 4
 +---- ROW 5
 +---- ...
 +---- ROW N
```

A full table scan examines rows according to the execution plan until the required result is found. 🔍

## 5.3 With an Index

```text
            INDEX
              |
       +------+------+
       |      |      |
       v      v      v
      KEY    KEY    KEY
       |      |      |
       v      v      v
     ROW ID ROW ID ROW ID
       |      |      |
       +------+------+
              |
              v
             DATA
```

The index helps locate relevant records more efficiently for supported query patterns. ⚡

## 5.4 Index Trade-Offs

Indexes are not free. ⚠️

They consume:

- Storage. 💾
- Memory. 🧠
- Write-processing time. ⏱️
- Maintenance work. 🔧

An insert or update may require modifying relevant indexes. ✍️

Therefore, adding an index to every column is not automatically a good strategy. 🚧

---

# 6. B-Tree — A Foundation of Database Indexing 🌳

You already studied B-Trees in earlier DSA modules. 🧠

Now let's understand why they matter in databases. 💾

## 6.1 What Is a B-Tree?

A B-Tree is a balanced multiway search tree designed to keep data organised while limiting tree height. 🌳

Unlike a simple binary search tree, a B-Tree node can contain multiple keys and multiple child pointers. 📦

## 6.2 Example

```text
                  [30 | 60]
                 /    |    \
                /     |     \
               v      v      v
        [10|20]   [40|50]  [70|80]
```

The keys divide the search space into ranges. 🔍

## 6.3 Why B-Trees Are Useful for Databases

Database storage often reads and writes pages rather than individual values. 📄

A B-Tree can store multiple keys in a page-sized node. 🧠

This reduces tree height and can reduce the number of storage-page accesses required for searches. ⚡

## 6.4 Searching in a B-Tree

Suppose we search for 50. 🔍

```text
             [30 | 60]
                  |
                  v
              [40 | 50]
```

We compare the target with the node's keys and descend into the appropriate child. 🧠

## 6.5 Complexity

For a balanced B-Tree with n keys:

\[
O(\log n)
\]

search, insertion and deletion are typical asymptotic bounds under standard fixed-order assumptions. 📊

The practical I/O cost depends on page size, node occupancy and caching. 💽

---

# 7. B+ Trees — The Star of Many Database Indexes 🌲

A B+ Tree is a balanced multiway tree in which internal nodes primarily guide searches and data entries are stored in leaf nodes. 🌳

Leaf nodes are commonly linked to support efficient ordered traversal. 🔗

## 7.1 Structure

```text
                [30 | 60]
               /    |    \
              /     |     \
             v      v      v

       [10|20] <-> [30|40|50] <-> [60|70|80]
             LEAF NODES
```

Internal keys guide navigation, while leaf-level entries contain the indexed keys and associated record references or values depending on the design. 🧠

## 7.2 Why Linked Leaves?

Suppose you need all student IDs between 100 and 500. 🔍

After locating the first matching leaf entry, the database can move through linked leaf pages instead of repeatedly starting from the root. ⚡

## 7.3 Range Query

```text
SEARCH FOR 100
      |
      v
FIND FIRST LEAF
      |
      v
READ NEXT LEAF
      |
      v
CONTINUE UNTIL 500
```

## 7.4 B-Tree vs B+ Tree

| Feature | B-Tree | B+ Tree |
|---|---|---|
| Data placement | Can appear in internal and leaf nodes | Data entries generally stored at leaves |
| Internal nodes | Search keys and possibly data | Primarily search keys |
| Leaf linking | Not required by the definition | Commonly used |
| Range queries | Supported | Particularly efficient with linked leaves |
| Database use | Depends on design | Common in database indexing |

Not every DBMS uses a B+ Tree for every index. 🧠

---

# 8. Hash Indexing — Direct Lookup Using Hash Functions 🔑

Imagine storing student records using student IDs. 🎓

Instead of comparing IDs one by one, a hash function can map an ID to a bucket. 🔢

## 8.1 What Is a Hash Index?

A hash index uses a hash function to map a key to a location or bucket containing the relevant index information. 🔑

Conceptually:

\[
bucket=hash(key)
\]

## 8.2 Example

```text
KEY: 101
   |
   v
HASH FUNCTION
   |
   v
BUCKET 5
   |
   v
RECORD REFERENCE
```

## 8.3 Collision

Two keys may map to the same bucket. ⚠️

This is called a hash collision. 💥

The database must use a collision-handling strategy. 🧠

## 8.4 Hash Index vs B+ Tree Index

| Feature | Hash Index | B+ Tree Index |
|---|---|---|
| Equality lookup | Often efficient | Efficient |
| Range lookup | Generally unsuitable | Efficient |
| Ordered traversal | Not naturally supported | Supported |
| Collision handling | Required | Not applicable in the same way |
| Main strength | Equality access | Equality and ordered access |

Hash-index capabilities vary between database systems and storage-engine implementations. 📌

---

# 9. Composite Indexes — Searching with Multiple Columns 🧩

Imagine a student table with:

- Branch.
- Semester.
- Name.

A query asks:

```sql
SELECT *
FROM students
WHERE branch = 'CSE'
AND semester = 2;
```

An index involving multiple columns may help. 🔍

## 9.1 What Is a Composite Index?

A composite index is an index built from more than one column. 🧠

Example:

```sql
CREATE INDEX idx_branch_semester
ON students(branch, semester);
```

## 9.2 Column Order Matters

An index on:

```text
(branch, semester)
```

is not generally equivalent to:

```text
(semester, branch)
```

The ordering of indexed columns affects which predicates and ordering requirements can use the index efficiently. ⚠️

## 9.3 Leftmost Prefix Intuition

For a conventional B-Tree composite index on:

```text
(branch, semester, name)
```

queries that constrain the leading indexed columns can often use the index effectively. 🔍

A query using only `semester` may not be able to use the index as efficiently as one using `branch` because `branch` is the leading column. 🧠

Exact planner behaviour depends on the DBMS. 📌

---

# 10. Query Processing — What Happens When SQL Runs? ⚙️

You write:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

How does the database execute it? 🤔

It must parse, validate, plan and execute the query. 🧠

## 10.1 Query Processing Pipeline

```text
             SQL QUERY
                 |
                 v
              PARSER
                 |
                 v
        VALIDATION / BINDING
                 |
                 v
          QUERY REWRITING
                 |
                 v
           QUERY OPTIMISER
                 |
                 v
          EXECUTION PLAN
                 |
                 v
          EXECUTION ENGINE
                 |
                 v
             RESULTS
```

## 10.2 Parsing

The parser checks whether the SQL statement follows the language grammar. 📚

## 10.3 Validation and Binding

The database checks objects, columns, types and permissions according to its rules. 🔍

## 10.4 Query Rewriting

The DBMS may transform a query into an equivalent form that is easier to optimise. 🔄

## 10.5 Query Optimisation

The optimiser evaluates possible execution strategies and selects a plan based on its cost model. 🧠

## 10.6 Query Execution

The execution engine runs the selected plan and produces results. ⚙️

---

# 11. Query Optimisation — Finding a Better Way to Execute SQL 🚀

Imagine you need to find a student's record in a table containing ten million rows. 😭

Should the database scan every row? 🤔

Maybe an index can help. 🔍

Query optimisation is about selecting an efficient execution strategy. 🧠

## 11.1 What Is a Query Optimiser?

A query optimiser evaluates alternative execution plans and chooses one according to its cost model and available information. ⚙️

## 11.2 Example

Query:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

Possible approaches:

1. Full table scan. 📄
2. Index lookup. 🔍

The optimiser estimates their costs and may choose the index lookup. 🧠

## 11.3 Cost-Based Optimisation

A cost-based optimiser estimates the cost of candidate plans using statistics and model assumptions. 📊

Common cost considerations include:

- Disk I/O. 💽
- CPU work. 🧠
- Memory usage. 📦
- Number of rows. 📊
- Network communication. 🌐

## 11.4 Selectivity

Selectivity describes how restrictive a predicate is, often expressed as the fraction of rows expected to satisfy it. 📊

If only 1 out of 10,000 rows matches, the predicate has high filtering power. 🔍

## 11.5 Query Plan

A query plan describes the operations used to execute a query. 📋

Example:

```text
INDEX SCAN
    |
    v
FETCH ROW
    |
    v
RETURN RESULT
```

## 11.6 EXPLAIN

Many database systems provide an `EXPLAIN` command to inspect query plans. 🔍

For PostgreSQL:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

To inspect actual execution information:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE student_id = 101;
```

`EXPLAIN ANALYZE` executes the query, so use it carefully for statements that modify data. ⚠️

---

# 12. Relational Algebra — The Mathematical Foundation of Queries 🧮

Relational algebra provides mathematical operations for manipulating relations. 📚

It helps explain how relational queries can be transformed. 🧠

## 12.1 Selection

Selection chooses rows satisfying a condition. 🔍

Symbol:

\[
\sigma
\]

Example:

\[
\sigma_{branch='CSE'}(Students)
\]

This selects CSE students. 🎓

## 12.2 Projection

Projection selects specific columns. 📋

Symbol:

\[
\pi
\]

Example:

\[
\pi_{name,branch}(Students)
\]

This returns only the name and branch attributes. 🧠

## 12.3 Union

Union combines compatible relations. ➕

\[
R\cup S
\]

## 12.4 Set Difference

Set difference returns tuples belonging to one relation but not the other. ➖

\[
R-S
\]

## 12.5 Cartesian Product

Cartesian product combines every tuple of one relation with every tuple of another. 🔗

\[
R\times S
\]

## 12.6 Join

A join combines related tuples from multiple relations according to a condition. 🤝

Example:

```sql
SELECT students.name, courses.course_name
FROM students
JOIN enrollments
    ON students.student_id = enrollments.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;
```

---

# 13. Join Algorithms — How Databases Combine Tables 🔗

Joins can be expensive when tables contain millions of rows. 😭

Database engines therefore use different join algorithms. 🧠

## 13.1 Nested Loop Join

The database iterates through one relation and searches matching rows in another relation. 🔄

Simplified algorithm:

```text
FOR EACH ROW IN TABLE A
    FOR EACH ROW IN TABLE B
        IF MATCH:
            OUTPUT RESULT
```

A naive implementation has:

\[
O(NM)
\]

comparison work for relations of sizes N and M. 📊

Indexes and other optimisations can change the actual cost. 🧠

## 13.2 Hash Join

A hash join uses a hash table to match rows based on equality join keys. 🔑

Typical phases:

1. Build a hash table from one input. 📦
2. Probe it using rows from the other input. 🔍
3. Output matching rows. 📄

For suitable in-memory inputs, expected work can be approximately:

\[
O(N+M)
\]

Memory pressure, skew and spilling can increase cost. ⚠️

## 13.3 Sort-Merge Join

A sort-merge join sorts or uses already sorted inputs and merges matching key ranges. 🔀

It can be useful for large inputs and ordered data. 📊

## 13.4 Comparison

| Algorithm | Main Idea | Useful Conditions |
|---|---|---|
| Nested Loop | Compare matching candidates | Small input or useful index |
| Hash Join | Build and probe hash table | Equality join |
| Sort-Merge | Sort and merge | Ordered inputs or large joins |

---

# 14. Database Transactions — Protecting Operations 💳

Imagine transferring money between two bank accounts. 🏦

Account A contains ₹5,000. 💰

Account B contains ₹2,000. 💰

You transfer ₹1,000 from A to B. 🔄

Two operations must happen:

```text
A = A - 1000
B = B + 1000
```

What if the system crashes between these operations? 😭

The database must prevent an incomplete transaction from leaving the system in an invalid state. 🛡️

## 14.1 What Is a Transaction?

A transaction is a logical unit of database work that is executed according to defined transaction rules. 📚

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;

COMMIT;
```

The exact behaviour depends on constraints, isolation level and the DBMS. 🧠

## 14.2 COMMIT

COMMIT requests successful completion of the transaction. ✅

## 14.3 ROLLBACK

ROLLBACK requests that the transaction's uncommitted effects be discarded according to the DBMS's transaction semantics. ↩️

---

# 15. ACID Properties — The Four Pillars of Transactions 🔐

ACID is one of the most important DBMS concepts. 🎓

## 15.1 Atomicity

Atomicity means a transaction is treated as an indivisible logical unit: its effects are committed together or not committed as a transaction. 🧩

Example:

A bank transfer should not commit only the debit while abandoning the credit. 🏦

## 15.2 Consistency

Consistency means a correctly committed transaction preserves the database's declared integrity constraints and invariants. 🛡️

Example:

An account balance may be required to remain non-negative under a business rule. 💰

## 15.3 Isolation

Isolation controls how concurrent transactions interact and what intermediate states they can observe. 👥

## 15.4 Durability

Durability means committed changes survive the failures covered by the database's durability guarantees. 💾

## 15.5 ACID Summary

| Property | Meaning |
|---|---|
| Atomicity | All-or-nothing transaction effect |
| Consistency | Preserve database invariants |
| Isolation | Control concurrent transaction interactions |
| Durability | Committed changes survive specified failures |

---

# 16. Transaction Schedules and Serializability 🔄

Imagine two transactions are executing simultaneously. 👥

Transaction T1 updates one account. 💳

Transaction T2 reads and updates another record. 📄

Their operations may interleave. 🔀

The database must control this interleaving to preserve correctness. 🧠

## 16.1 Serial Schedule

A serial schedule completes one transaction before another begins. 📋

```text
T1:
 READ
 UPDATE
 COMMIT

T2:
 READ
 UPDATE
 COMMIT
```

## 16.2 Concurrent Schedule

A concurrent schedule interleaves operations from multiple transactions. 🔀

```text
T1: READ A
T2: READ B
T1: UPDATE A
T2: UPDATE B
T1: COMMIT
T2: COMMIT
```

## 16.3 Serializability

A schedule is conflict-serializable if it is conflict-equivalent to some serial schedule. 🧠

## 16.4 Conflict Operations

Two operations conflict when:

- They belong to different transactions. 👥
- They access the same data item. 📦
- At least one operation is a write. ✍️

## 16.5 Conflict Types

- Read-Write conflict. 📖
- Write-Read conflict. 🔄
- Write-Write conflict. ✍️

## 16.6 Precedence Graph

A precedence graph helps test conflict serializability. 🔍

- Each transaction is a vertex. 🔵
- A directed edge indicates a conflicting ordering dependency. ➡️

A schedule is conflict-serializable if its precedence graph is acyclic. 🌳

---

# 17. Concurrency Problems — When Transactions Interfere 🚧

Concurrent operations can create unexpected results. 😭

Let's understand the main anomalies. 🧠

## 17.1 Dirty Read

A transaction reads data written by another transaction that has not committed. ⚠️

If the writer later rolls back, the reader may have observed a value that never became committed database state. 😭

## 17.2 Non-Repeatable Read

A transaction reads the same row twice and observes different committed values because another transaction updated it between the reads. 🔄

## 17.3 Phantom Read

A transaction repeats a range query and observes a different set of matching rows because another transaction inserted or deleted rows that affect the predicate. 👻

## 17.4 Lost Update

Two transactions update the same logical data based on overlapping earlier reads, and one update overwrites the other's effect. ⚠️

## 17.5 Example

```text
INITIAL BALANCE = 1000

T1 READS 1000
T2 READS 1000

T1 WRITES 1100
T2 WRITES 1200

FINAL BALANCE = 1200
```

If T1 and T2 were intended to add ₹100 and ₹200, the correct result should be ₹1,300. 😭

The update from T1 was lost. ⚠️

---

# 18. Lock-Based Concurrency Control 🔒

A lock controls access to a database object while transactions perform operations. 🛡️

## 18.1 Shared Lock

A shared lock allows compatible read operations. 👀

## 18.2 Exclusive Lock

An exclusive lock is used for writes and prevents incompatible access according to the locking protocol. ✍️

## 18.3 Lock Compatibility

| Lock A | Lock B | Compatible? |
|---|---|---|
| Shared | Shared | Usually yes |
| Shared | Exclusive | No |
| Exclusive | Shared | No |
| Exclusive | Exclusive | No |

This is the standard simplified S/X lock model. 🧠

## 18.4 Two-Phase Locking

Two-Phase Locking (2PL) has two phases. 📚

### Growing Phase

A transaction acquires locks but does not release locks. 🔒

### Shrinking Phase

A transaction releases locks but does not acquire new locks. 🔓

## 18.5 Strict 2PL

Strict Two-Phase Locking retains exclusive locks until transaction commit or abort. 🔐

This helps prevent certain cascading-abort problems and supports recoverable schedules. 🛡️

---

# 19. Deadlocks — Two Transactions Waiting Forever 🚧

Imagine:

- T1 owns resource A and waits for B. 🔒
- T2 owns resource B and waits for A. 🔒

Neither can continue. 😭

This is a deadlock. 🚧

## 19.1 Wait-For Graph

```text
          T1
         /  \
        v    ^
        |    |
        B    A
        |    |
        ^    v
          T2
```

A cycle in the wait-for graph indicates a deadlock in the standard single-instance resource model. 🔄

## 19.2 Deadlock Handling

### Prevention

Design rules that prevent one or more necessary deadlock conditions. 🛡️

### Avoidance

Grant resource requests only when the system remains in a safe state under the avoidance model. ⚖️

### Detection

Allow deadlocks to occur and detect them. 🔍

### Recovery

Abort or roll back selected transactions to break the deadlock. 🔄

## 19.3 Deadlock vs Starvation

Deadlock means a set of transactions cannot progress because they wait cyclically. 🚧

Starvation means a transaction may be repeatedly denied progress while others continue. ⏳

---

# 20. MVCC — Multi-Version Concurrency Control 📸

Imagine one user reads an account while another updates it. 👀

Should the reader always wait for the writer? 🤔

Not necessarily. 🧠

Many databases use Multi-Version Concurrency Control (MVCC). 📸

## 20.1 What Is MVCC?

MVCC maintains multiple logical versions of data so transactions can read versions appropriate to their visibility rules. 💾

## 20.2 Simple Example

Initial record:

```text
VERSION 1
BALANCE = 1000
```

A transaction updates the balance:

```text
VERSION 2
BALANCE = 1500
```

A concurrent reader may continue seeing the older version according to its snapshot and isolation rules. 📸

## 20.3 Why MVCC?

- Reduces read-write blocking in many workloads. ⚡
- Supports snapshot-based reads. 📸
- Helps implement stronger isolation models. 🛡️
- Allows readers and writers to overlap. 🔄

## 20.4 Important Caveat

MVCC does not mean transactions never block or conflict. ⚠️

Write-write conflicts, lock acquisition, vacuuming and isolation-level rules still matter. 🧠

## 20.5 Version Cleanup

Old row versions cannot necessarily remain forever. 🧹

Databases need garbage collection or vacuum-like processes to reclaim versions no longer required by active transactions. 🗑️

---

# 21. Write-Ahead Logging — The Database's Safety Diary 📜

Imagine you are editing a document. 📝

Before making a dangerous change, you write down what you intend to do. 📜

If the application crashes, you can use the record to recover. 🛟

Databases use a similar concept called Write-Ahead Logging. 🧠

## 21.1 What Is WAL?

Write-Ahead Logging is a technique in which required log information is written to durable storage before corresponding modified data pages are written to their final storage locations. 📜

## 21.2 Why WAL?

Suppose:

1. A database modifies a page in memory. 🧠
2. The system crashes. 💥
3. The modified page was not written to its data file. 💽

Without an appropriate recovery mechanism, the update could be lost. 😭

WAL provides information needed to recover according to the database's logging and durability rules. 🛡️

## 21.3 WAL Sequence

```text
TRANSACTION
     |
     v
MODIFY DATA IN MEMORY
     |
     v
GENERATE LOG RECORD
     |
     v
WRITE LOG TO DURABLE STORAGE
     |
     v
COMMIT ACKNOWLEDGEMENT
     |
     v
WRITE DATA PAGE LATER
```

The required log records must be made durable before the corresponding dirty data page is written. 📜

## 21.4 Log Sequence Number

A Log Sequence Number (LSN) identifies a position in a database log. 🔢

LSNs help track log ordering and recovery progress. 🧠

## 21.5 Redo and Undo

Recovery mechanisms may need to:

- Redo committed changes not yet reflected in data pages. 🔄
- Undo changes from transactions that did not commit. ↩️

The exact recovery algorithm depends on the database architecture. 📚

---

# 22. Database Crash Recovery 🛟

Imagine the database suddenly loses power. ⚡

After restart, it must determine which operations were committed and which need recovery. 🧠

## 22.1 What Is Crash Recovery?

Crash recovery is the process of restoring a database to a valid state after an unexpected failure. 🛟

## 22.2 Recovery Information

A database may use:

- WAL records. 📜
- Transaction states. 📋
- Checkpoints. 📸
- Page metadata. 📄
- Recovery-specific identifiers. 🔢

## 22.3 Checkpointing

A checkpoint records recovery progress and may help reduce the amount of log processing required after a crash. 📸

## 22.4 Simplified Recovery Flow

```text
             DATABASE RESTART
                    |
                    v
             READ RECOVERY LOG
                    |
                    v
             ANALYSE TRANSACTIONS
                    |
              +-----+-----+
              |           |
              v           v
           COMMITTED   UNCOMMITTED
              |           |
              v           v
             REDO        UNDO
              |           |
              +-----+-----+
                    |
                    v
              VALID STATE
```

This is a conceptual overview; modern recovery algorithms may use more sophisticated analysis and page-level rules. 🧠

---

# 23. Database Replication — Keeping Copies of Data 🌍

Imagine your database is running on one server. 🖥️

That server fails. 💥

Your application becomes unavailable. 😭

Replication maintains copies of data on multiple database nodes. 🔄

## 23.1 What Is Replication?

Replication is the process of maintaining copies of data across multiple storage nodes or database instances. 🌐

## 23.2 Primary-Replica Architecture

```text
              APPLICATION
                    |
                    v
                 PRIMARY
                    |
           +--------+--------+
           |                 |
           v                 v
        REPLICA A         REPLICA B
```

The primary commonly handles writes, while replicas receive replicated updates and may serve reads according to the system's consistency rules. 💾

## 23.3 Synchronous Replication

A write waits for defined replication acknowledgements before being considered committed. 🤝

## 23.4 Asynchronous Replication

A primary may acknowledge a write before all replicas receive it. ⏳

This can improve latency but may cause replicas to lag and can create a risk of losing recently acknowledged changes under some failure scenarios. ⚠️

## 23.5 Replication Lag

Replication lag is the delay between a change being accepted at its source and becoming visible at a replica. ⏱️

---

# 24. Database Sharding — Splitting Data Across Machines 🧩

Imagine one database stores 100 million user records. 😭

One server may become a bottleneck. ⚠️

Instead of keeping every record on one machine, the database can divide the data across multiple shards. 🧠

## 24.1 What Is Sharding?

Sharding horizontally partitions a dataset across multiple database instances or storage nodes. 🧩

## 24.2 Example

```text
             USERS DATABASE
                    |
          +---------+---------+
          |         |         |
          v         v         v
        SHARD A  SHARD B  SHARD C
          |         |         |
        IDs       IDs       IDs
       1-1000  1001-2000  2001-3000
```

This is an illustrative range-based partitioning strategy. 📊

## 24.3 Shard Key

A shard key determines how records are assigned to shards. 🔑

Examples:

- User ID. 👤
- Region. 🗺️
- Tenant ID. 🏢
- Account ID. 🏦

## 24.4 Sharding Strategies

### Range-Based Sharding

Records are assigned according to key ranges. 📏

### Hash-Based Sharding

A hash function distributes records across shards. 🔢

### Directory-Based Sharding

A routing directory maps keys to shards. 📋

## 24.5 Sharding Challenges

- Cross-shard queries. 🔗
- Distributed transactions. 💳
- Rebalancing. ⚖️
- Hot shards. 🔥
- Uneven data distribution. 📊
- Global uniqueness. 🔑
- Operational complexity. 🚧

---

# 25. Partitioning — Organising Large Tables 📦

Partitioning divides a logical table into smaller physical or logical parts according to a defined strategy. 🧩

## 25.1 Range Partitioning

Rows are assigned according to value ranges. 📏

Example:

```text
ORDERS

PARTITION 1: January-March
PARTITION 2: April-June
PARTITION 3: July-September
PARTITION 4: October-December
```

## 25.2 List Partitioning

Rows are assigned according to a predefined list of values. 📋

Example:

```text
NORTH REGION
SOUTH REGION
EAST REGION
WEST REGION
```

## 25.3 Hash Partitioning

A hash function determines the partition. 🔢

## 25.4 Partition Pruning

Partition pruning allows the database to avoid scanning partitions that cannot contain the requested data. ✂️

Example:

```sql
SELECT *
FROM orders
WHERE order_date >= '2026-01-01'
AND order_date < '2026-02-01';
```

If the table is partitioned by date, the database may scan only relevant partitions. 🔍

Partitioning and sharding are related but different concepts: partitioning can occur within one database system, while sharding commonly distributes partitions across independent nodes. 🧠

---

# 26. Distributed Storage Engines 🌐

Now connect database internals with the distributed systems concepts from Module 48. 🚀

A distributed storage engine stores or manages data across multiple machines while coordinating access and recovery. 🌍

## 26.1 Common Components

- Data nodes. 🖥️
- Metadata services. 📋
- Replication mechanisms. 🔄
- Partition routing. 🗺️
- Failure detection. 🚨
- Recovery mechanisms. 🛟
- Consistency protocols. ⚖️

## 26.2 Storage Architecture

```text
                CLIENT
                   |
                   v
              QUERY ROUTER
                   |
                   v
             METADATA SERVICE
                   |
         +---------+---------+
         |         |         |
         v         v         v
       NODE A    NODE B    NODE C
         |         |         |
         v         v         v
       DATA      DATA      DATA
       SHARD     SHARD     SHARD
         |         |         |
         +---------+---------+
                   |
                   v
              REPLICATION
```

## 26.3 Metadata

Metadata describes how the storage system organises and locates data. 📋

It may include:

- Shard assignments. 🧩
- Replica locations. 🗺️
- Partition identifiers. 🔢
- Schema information. 📚
- Storage configuration. ⚙️

Metadata itself must be managed reliably because losing it can make otherwise available data difficult to locate. 🛡️

---

# 27. LSM Trees — Log-Structured Merge Trees 🌲

B-Trees are important for database indexing, but another structure is widely used in storage-engine design: the Log-Structured Merge Tree (LSM Tree). 🧠

## 27.1 Why LSM Trees?

Imagine a database receives millions of writes. ✍️

Repeatedly updating random disk locations can be expensive. 💽

LSM Trees organise writes so that many updates can initially be buffered and written in larger sequential batches. ⚡

## 27.2 Basic Components

An LSM-based engine commonly includes:

- Write-ahead log. 📜
- Memtable. 🧠
- Immutable sorted tables. 📚
- Background compaction. 🧹

## 27.3 Architecture

```text
               WRITE REQUEST
                     |
                     v
                    WAL
                     |
                     v
                 MEMTABLE
                 (RAM)
                     |
                FLUSH WHEN
                  NEEDED
                     |
                     v
               IMMUTABLE SST
                     |
                     v
              COMPACTION
                     |
                     v
             SORTED STORAGE
                 TABLES
```

## 27.4 Memtable

A memtable is an in-memory structure holding recent updates. 🧠

It is commonly organised to support ordered iteration. 📊

## 27.5 SSTable

An SSTable is an immutable sorted string table stored on persistent storage. 💾

It contains sorted key-value entries. 🔑

## 27.6 Compaction

Compaction merges sorted tables, removes obsolete versions where safe, and reorganises data. 🧹

## 27.7 Read Amplification

A read may need to examine multiple storage structures before finding the relevant value. 🔍

This is one source of read amplification in LSM-based systems. ⚠️

## 27.8 Write Amplification

A logical update may cause multiple bytes to be written over the lifetime of the data because of flushing and compaction. ✍️

This is called write amplification. 🧠

## 27.9 Space Amplification

Multiple versions or obsolete records may temporarily consume more storage than the latest logical dataset. 💾

This is space amplification. 📦

---

# 28. B-Tree vs LSM Tree — Choosing a Storage Structure ⚖️

Both are important storage-engine designs. 🧠

| Feature | B-Tree Family | LSM Tree |
|---|---|---|
| Main organisation | Balanced page-oriented tree | Memtable and sorted immutable tables |
| Write behaviour | Updates tree pages | Buffers and flushes writes |
| Read behaviour | Navigates tree | May inspect several levels |
| Range scans | Strong support | Supported through sorted structures |
| Compaction | Not the central organising process | Important background process |
| Write amplification | Depends on page updates and logging | Can be substantial due to compaction |
| Read amplification | Depends on tree and cache | Can involve multiple runs or levels |

Neither is universally superior. ⚖️

Workload, hardware, caching, compaction strategy and durability requirements determine the appropriate design. 🧠

---

# 29. Column-Oriented vs Row-Oriented Storage 📊

Imagine a table containing ten million records. 😭

One query needs only the average age of all users. 🧮

Would it be efficient to read every field from every row? 🤔

Maybe not. 🧠

This is where column-oriented storage becomes useful. 📊

## 29.1 Row-Oriented Storage

A row-oriented format stores values belonging to one record together. 📄

```text
ROW 1:
ID | NAME | AGE | CITY

ROW 2:
ID | NAME | AGE | CITY
```

It is useful for many transactional workloads that access complete records. ⚙️

## 29.2 Column-Oriented Storage

A column-oriented format stores values from the same column together. 📊

```text
ID COLUMN:
101, 102, 103

NAME COLUMN:
Aman, Rahul, Priya

AGE COLUMN:
20, 21, 19

CITY COLUMN:
Delhi, Kanpur, Lucknow
```

This can be useful for analytical queries that scan a small number of columns across many rows. 🔍

## 29.3 Comparison

| Feature | Row-Oriented | Column-Oriented |
|---|---|---|
| Data organisation | Rows | Columns |
| Point record access | Often efficient | May require reading several column segments |
| Analytical scans | May read unnecessary fields | Can read only needed columns |
| Compression | Depends on data | Often benefits from similar adjacent values |
| Common workload | OLTP | OLAP |

The workload matters more than simply declaring one storage model universally better. 🧠

---

# 30. OLTP vs OLAP — Two Different Database Workloads 🏦

## 30.1 OLTP

OLTP means Online Transaction Processing. ⚙️

It focuses on operational transactions. 💳

Examples:

- Bank transfers. 🏦
- User registrations. 👤
- Product orders. 🛍️
- Payment processing. 💰

OLTP workloads often involve many short transactions and selective record access. ⚡

## 30.2 OLAP

OLAP means Online Analytical Processing. 📊

It focuses on analysis across large datasets. 🧠

Examples:

- Sales analysis. 📈
- Customer trends. 👥
- Financial reporting. 💹
- Business intelligence. 📊

OLAP workloads commonly involve larger scans, aggregations and complex analytical queries. 🔍

## 30.3 Comparison

| Feature | OLTP | OLAP |
|---|---|---|
| Main purpose | Daily operations | Data analysis |
| Typical query | Short transaction | Complex analytical query |
| Data access | Selective | Often broad |
| Main workload | Reads and writes | Large analytical reads |
| Example | Banking application | Sales analytics |

---

# 31. Database Normalisation — Organising Data Correctly 🧩

Imagine a student table stores the same department information in every student record. 🎓

```text
101 | Aman  | Computer Science | HOD: Mr X
102 | Rahul | Computer Science | HOD: Mr X
103 | Priya | Computer Science | HOD: Mr X
```

The department information is repeated. 🔁

This can create update anomalies. ⚠️

Normalisation provides principles for structuring relational data and reducing undesirable redundancy. 🧠

## 31.1 First Normal Form — 1NF

A relation is in First Normal Form when its attributes contain values that are atomic according to the chosen relational model and there are no repeating groups in the traditional formulation. 📋

Example:

Avoid storing multiple phone numbers as one comma-separated value in a single field if they need to be queried as separate values. 📞

## 31.2 Second Normal Form — 2NF

A relation must be in 1NF and every non-prime attribute must be fully functionally dependent on every candidate key, with no partial dependency on a proper subset of a candidate key. 🧠

This is especially relevant when candidate keys are composite. 🔑

## 31.3 Third Normal Form — 3NF

A relation must be in 2NF and satisfy the formal 3NF condition: for every non-trivial functional dependency X → A, either X is a superkey or A is a prime attribute. 📚

## 31.4 BCNF

Boyce-Codd Normal Form requires every determinant of a non-trivial functional dependency to be a superkey. 🔐

## 31.5 Why Normalise?

- Reduce unnecessary duplication. 🧹
- Prevent update anomalies. 🛡️
- Improve logical organisation. 📚
- Maintain data integrity. ❤️

Denormalisation can still be useful for selected performance and analytical workloads when its trade-offs are understood. ⚖️

---

# 32. Database Isolation Levels 🔐

Different transactions need different visibility guarantees. 👥

Isolation levels describe how concurrent transactions interact. 🧠

Common SQL isolation levels include:

1. Read Uncommitted. 📖
2. Read Committed. 📚
3. Repeatable Read. 🔄
4. Serializable. 🔐

The exact behaviour and implementation differ between DBMS products. ⚠️

## 32.1 Read Uncommitted

This level permits the weakest visibility guarantees in the conventional SQL model. 📉

Some systems implement it similarly to Read Committed. 📌

## 32.2 Read Committed

A transaction generally reads only committed data, but repeated reads may see newer committed changes. 📚

## 32.3 Repeatable Read

The transaction receives stronger guarantees for repeated reads of previously accessed rows. 🔒

The treatment of phantom rows and other anomalies depends on the DBMS implementation and its isolation model. 🧠

## 32.4 Serializable

Serializable isolation aims to ensure concurrent execution is equivalent to some serial ordering of transactions. 🔐

It may require blocking, aborts or validation retries depending on the implementation. ⚙️

---

# 33. Database Vacuuming and Garbage Collection 🧹

MVCC can create multiple row versions. 📸

When old versions are no longer required, the database may reclaim their storage. 🗑️

## 33.1 What Is Vacuuming?

Vacuuming is a maintenance process used by some database systems to reclaim or make reusable storage occupied by obsolete row versions and maintain database health. 🧹

## 33.2 Why Is It Needed?

Without cleanup:

- Storage usage can grow. 💾
- Indexes can become inefficient. 📉
- Maintenance overhead can increase. ⚠️
- Some systems may face transaction-ID or metadata-management risks. 🚧

## 33.3 PostgreSQL Example

PostgreSQL uses MVCC and provides `VACUUM` and `AUTOVACUUM` mechanisms. 🐘

```sql
VACUUM students;
```

For routine maintenance, PostgreSQL's autovacuum process normally handles much of this work automatically. ⚙️

---

# 34. Database Security — Protecting Stored Information 🛡️

A database may contain sensitive user information. 🔐

A secure database must protect confidentiality, integrity and availability. 🧠

## 34.1 Authentication

Authentication verifies who is connecting. 👤

## 34.2 Authorisation

Authorisation determines what an authenticated identity may do. 🔑

## 34.3 Role-Based Access Control

RBAC assigns permissions through roles. 🧩

Example:

```sql
CREATE ROLE analyst;

GRANT SELECT
ON students
TO analyst;
```

Exact syntax and privileges vary by DBMS. 📌

## 34.4 Encryption at Rest

Encryption at rest protects stored data using encryption mechanisms. 🔐

## 34.5 Encryption in Transit

Encryption in transit protects data while it travels across networks, commonly using TLS. 🌐

## 34.6 SQL Injection

SQL injection occurs when untrusted input is incorrectly incorporated into SQL commands. 🚨

Unsafe example:

```python
query = (
    "SELECT * FROM users WHERE name = '"
    + username
    + "'"
)
```

Safer parameterised example:

```python
cursor.execute(
    "SELECT * FROM users WHERE name = ?",
    (username,)
)
```

The placeholder syntax depends on the database driver. 🧠

---

# 35. Database Backup and Recovery 💾

A replicated database is not automatically a complete backup strategy. ⚠️

If a user accidentally deletes data, the deletion may replicate to every replica. 😭

A backup provides a separate recovery mechanism. 🛟

## 35.1 Full Backup

Copies the complete selected dataset or database state according to the backup method. 📦

## 35.2 Incremental Backup

Stores changes since a defined previous backup point. ➕

## 35.3 Differential Backup

Stores changes since a defined full backup. 🔄

## 35.4 Point-in-Time Recovery

Point-in-Time Recovery (PITR) restores a database to a selected time using a suitable base backup and archived log information. ⏱️

## 35.5 Important Recovery Terms

| Term | Meaning |
|---|---|
| RPO | Target maximum acceptable data loss measured in time |
| RTO | Target restoration duration |
| Backup | Recoverable copy of data |
| Restore | Process of reconstructing data from backups |
| PITR | Recovery to a selected point in time |

Backups must be tested because an untested backup may not be usable when needed. 🧪

---

# 36. Database Performance Engineering 📈

A database may be logically correct but still too slow for production. 🐌

Performance engineering identifies and removes bottlenecks without compromising required correctness guarantees. 🧠

## 36.1 Important Metrics

- Query latency. ⏱️
- Throughput. 📈
- Transactions per second. 💳
- Cache hit ratio. 🧠
- Disk I/O. 💽
- Buffer-pool utilisation. 📦
- Lock wait time. 🔒
- Replication lag. 🌍
- Storage growth. 💾

## 36.2 Query Latency

Query latency measures the time taken to complete a query. ⏱️

## 36.3 Throughput

Throughput measures how much work the database completes over a period. 📊

## 36.4 Tail Latency

Tail latency describes slow responses near the upper end of the latency distribution, such as p95 or p99. 🐌

A database with a good average latency can still have serious tail-latency problems. ⚠️

## 36.5 Benchmarking

A meaningful benchmark should define:

- Dataset size. 📦
- Query workload. 📋
- Hardware. 🖥️
- Cache conditions. 🧠
- Concurrency. 👥
- Measurement duration. ⏱️
- Database configuration. ⚙️

Never claim a database is faster based on one uncontrolled test. 🧪

---

# 37. C++20 Engineering Laboratory — Building a Tiny Page Manager 💻

Let's create a simple educational simulation of fixed-size database pages. 🧪

## 37.1 Page Structure

```cpp
#include <array>
#include <cstddef>
#include <cstdint>

constexpr std::size_t PAGE_SIZE = 4096;

struct Page {
    std::uint32_t page_id;
    std::array<std::byte, PAGE_SIZE> data{};
    bool dirty = false;
};
```

This gives us a simple in-memory page representation. 📄

## 37.2 Buffer Pool Simulator

```cpp
#include <cstddef>
#include <stdexcept>
#include <unordered_map>
#include <vector>

class BufferPool {
private:
    std::size_t capacity;
    std::unordered_map<int, std::vector<int>> pages;

public:
    explicit BufferPool(std::size_t max_pages)
        : capacity(max_pages) {}

    bool contains(int page_id) const {
        return pages.contains(page_id);
    }

    void load(int page_id) {
        if (contains(page_id)) {
            return;
        }

        if (pages.size() >= capacity) {
            throw std::runtime_error(
                "Buffer pool is full"
            );
        }

        pages.emplace(page_id, std::vector<int>{});
    }

    std::size_t size() const {
        return pages.size();
    }
};
```

## 37.3 Example

```cpp
#include <iostream>

int main() {
    BufferPool pool(3);

    pool.load(10);
    pool.load(20);
    pool.load(30);

    std::cout << pool.size() << '\n';

    return 0;
}
```

Output:

```text
3
```

This is only a simplified in-memory page registry, not a real database buffer manager. 🧠

A real implementation would need page frames, pin counts, dirty-page tracking, eviction, storage I/O, concurrency control and recovery integration. ⚙️

## 37.4 Engineering Extensions

Try implementing:

1. Page IDs. 🔢
2. Page headers. 📄
3. Slotted pages. 📦
4. Record insertion. ✍️
5. Record deletion. 🗑️
6. Free-space tracking. 🧹
7. LRU replacement. 🔄
8. Dirty-page tracking. 🧠
9. WAL simulation. 📜
10. Page recovery. 🛟

---

# 38. Engineering Project — DatabaseCore 🚀

Now let's build a practical educational storage engine. 😭

**Project Name:** DatabaseCore 💾

## 38.1 Objective

Build a small database engine that can store records, organise pages, create indexes, execute basic queries and simulate transaction recovery. 🧠

## 38.2 Core Features

- Page manager. 📄
- Slotted-page implementation. 📦
- Record manager. 📋
- Buffer pool. 🧠
- B+ Tree index. 🌳
- Hash index. 🔑
- Query executor. ⚙️
- Transaction manager. 💳
- WAL simulator. 📜
- Crash recovery simulator. 🛟

## 38.3 Architecture

```text
                APPLICATION
                     |
                     v
                SQL INTERFACE
                     |
                     v
               QUERY PROCESSOR
                     |
                     v
                QUERY EXECUTOR
                     |
          +----------+----------+
          |          |          |
          v          v          v
       RECORD      INDEX     TRANSACTION
       MANAGER     MANAGER     MANAGER
          |          |          |
          +----------+----------+
                     |
                     v
                 BUFFER POOL
                     |
                     v
                PAGE MANAGER
                     |
          +----------+----------+
          |                     |
          v                     v
       DATA FILES             WAL FILE
```

## 38.4 Development Phases

### Phase 1 — Storage Foundation

Implement pages, page IDs and basic file persistence. 💾

### Phase 2 — Record Management

Implement record insertion, lookup and deletion using slotted pages. 📄

### Phase 3 — Buffer Pool

Implement page caching, dirty tracking and a replacement policy. 🧠

### Phase 4 — Indexing

Implement a B+ Tree and compare it with a hash index. 🌳

### Phase 5 — Query Execution

Implement basic filtering, projection and simple joins. ⚙️

### Phase 6 — Transactions

Implement a simplified transaction manager and transaction states. 💳

### Phase 7 — Logging

Implement an educational WAL format and log sequence numbers. 📜

### Phase 8 — Recovery

Simulate a crash and recover database state from persistent records. 🛟

### Phase 9 — Benchmarking

Measure point lookup, range lookup, insertion and scan performance. 📈

### Phase 10 — Documentation

Document storage formats, invariants, complexity and limitations. 📚

## 38.5 Suggested Repository Structure

```text
DatabaseCore/
│
├── README.md
│
├── include/
│   ├── page.hpp
│   ├── record.hpp
│   ├── buffer_pool.hpp
│   ├── btree.hpp
│   ├── transaction.hpp
│   └── wal.hpp
│
├── src/
│   ├── storage/
│   ├── record/
│   ├── buffer/
│   ├── index/
│   ├── query/
│   ├── transaction/
│   └── recovery/
│
├── tests/
│
├── benchmarks/
│
├── examples/
│
├── docs/
│
└── CMakeLists.txt
```

## 38.6 Engineering Requirements

- Use C++20. 💻
- Use RAII for resource management. 🛡️
- Prefer explicit byte layouts for persistent formats. 📄
- Handle partial reads and writes. 🔍
- Validate page identifiers. 🔢
- Protect shared state against data races. 🔒
- Test crash and recovery scenarios. 🧪
- Document format compatibility. 📚
- Never assume one write call persists every byte safely. ⚠️

**Important:** DatabaseCore is an educational database-engine project, not a production DBMS. 🧠

---

# 39. AKTU Examination Preparation 🎓

## Important Theory Questions

1. Define database and DBMS. 💾
2. Explain database storage architecture. 🏗️
3. What is a database page? 📄
4. Explain slotted-page organisation. 📦
5. What is a buffer pool? 🧠
6. Explain buffer hits and misses. 🔍
7. What is a dirty page? ✍️
8. Define database indexing. 🔑
9. Explain B-Tree indexing. 🌳
10. Explain B+ Tree indexing. 🌲
11. Differentiate B-Tree and B+ Tree. ⚖️
12. Explain hash indexing. 🔑
13. What is a composite index? 🧩
14. Explain query processing. ⚙️
15. Explain query optimisation. 🚀
16. What is relational algebra? 🧮
17. Explain selection and projection. 📋
18. Explain join algorithms. 🔗
19. Define transaction. 💳
20. Explain ACID properties. 🔐
21. Explain serializability. 🔄
22. What are transaction anomalies? 🚧
23. Explain two-phase locking. 🔒
24. Explain deadlock handling. 🚨
25. Explain MVCC. 📸
26. What is Write-Ahead Logging? 📜
27. Explain database crash recovery. 🛟
28. Explain database replication. 🌍
29. What is database sharding? 🧩
30. Explain partitioning. 📦
31. Explain LSM Trees. 🌲
32. Differentiate B-Tree and LSM Tree. ⚖️
33. Differentiate OLTP and OLAP. 📊
34. Explain database normalisation. 🧩
35. Explain database isolation levels. 🔐

## Important Practical Questions

- Create tables with primary and foreign keys. 🔑
- Write SQL queries using joins. 🔗
- Explain index creation. 🔍
- Interpret an execution plan. 📋
- Construct a B+ Tree. 🌳
- Explain transaction schedules. 🔄
- Construct a precedence graph. 📊
- Identify deadlocks. 🚧
- Explain WAL recovery. 📜
- Design a sharding strategy. 🧩

---

# 40. GATE and Competitive Engineering Preparation 🧠

Connect this module with the foundational DBMS concepts in the official GATE syllabus. 📚

Focus particularly on:

- Relational algebra. 🧮
- SQL. 📋
- Functional dependencies. 🔗
- Normalisation. 🧩
- Transactions. 💳
- Serializability. 🔄
- Concurrency control. 🔒
- Indexing. 🔍
- File organisation. 📄
- Query processing. ⚙️

Advanced storage-engine internals are valuable engineering extensions, but should not be confused with the exact official examination syllabus. 📌

## Practice Questions

### Q1

What is the main purpose of a database index? 🤔

**Answer:** To help locate relevant records efficiently without always scanning the entire table. 🔍

### Q2

What does a dirty page represent? 🤔

**Answer:** A cached database page modified in memory but not yet written back to its final persistent storage location. 🧠

### Q3

What is a B+ Tree's major range-query advantage? 🤔

**Answer:** Its ordered leaf entries and commonly linked leaves support efficient sequential range traversal. 🌳

### Q4

What is a buffer hit? 🤔

**Answer:** The requested page is already present in the buffer pool. ⚡

### Q5

What does ACID stand for? 🤔

**Answer:** Atomicity, Consistency, Isolation and Durability. 🔐

### Q6

What is conflict serializability? 🤔

**Answer:** A schedule is conflict-serializable if it is conflict-equivalent to some serial schedule. 🔄

### Q7

What does WAL require? 🤔

**Answer:** Relevant log information must be durable before the corresponding modified data page is written to its final storage location. 📜

### Q8

What is MVCC? 🤔

**Answer:** A concurrency-control approach that maintains multiple logical versions of data. 📸

### Q9

What is database sharding? 🤔

**Answer:** Distributing portions of a dataset across multiple database nodes. 🧩

### Q10

What is an LSM Tree? 🤔

**Answer:** A storage structure that organises updates through in-memory tables, immutable sorted storage tables and compaction. 🌲

---

# 41. Industry and Open-Source Engineering Preparation 🌿

Study these database projects and their official documentation. 🚀

| Technology | Learning Focus |
|---|---|
| PostgreSQL | Relational database internals |
| SQLite | Embedded database architecture |
| MySQL | Relational database and storage engines |
| RocksDB | LSM-based key-value storage |
| LevelDB | Embedded LSM storage engine |
| FoundationDB | Distributed transactional key-value storage |
| Apache Cassandra | Distributed wide-column database |
| DuckDB | Analytical database architecture |
| ClickHouse | Column-oriented analytical storage |
| WiredTiger | Database storage-engine architecture |

Official resources:

- [PostgreSQL Documentation](https://www.postgresql.org/docs/?utm_source=chatgpt.com)
- [SQLite Documentation](https://www.sqlite.org/docs.html?utm_source=chatgpt.com)
- [MySQL Documentation](https://dev.mysql.com/doc/?utm_source=chatgpt.com)
- [RocksDB Documentation](https://github.com/facebook/rocksdb/wiki?utm_source=chatgpt.com)
- [LevelDB Repository](https://github.com/google/leveldb?utm_source=chatgpt.com)
- [FoundationDB Documentation](https://apple.github.io/foundationdb/?utm_source=chatgpt.com)
- [Apache Cassandra Documentation](https://cassandra.apache.org/doc/latest/?utm_source=chatgpt.com)
- [DuckDB Documentation](https://duckdb.org/docs/?utm_source=chatgpt.com)
- [ClickHouse Documentation](https://clickhouse.com/docs?utm_source=chatgpt.com)
- [WiredTiger Documentation](https://source.wiredtiger.com/?utm_source=chatgpt.com)

## Suggested Learning Progression

1. Learn SQL deeply. 📚
2. Understand relational algebra. 🧮
3. Study indexes. 🔍
4. Learn query execution plans. ⚙️
5. Understand transactions and isolation. 🔐
6. Study WAL and crash recovery. 📜
7. Explore PostgreSQL internals. 🐘
8. Study SQLite source code. 🔬
9. Explore RocksDB and LSM Trees. 🌲
10. Build DatabaseCore. 🚀
11. Benchmark your implementation. 📈
12. Explore open-source database contributions. 🌿

---

# 42. Thinking Skills Laboratory 🧠

### Challenge 1 — Storage Pages

Why do databases organise data into pages instead of reading every field independently? 🤔

**Answer:** Pages provide an efficient unit for storage transfer, caching and management, reducing per-operation overhead. 💾

### Challenge 2 — Buffer Pool

Why can a buffer pool improve query performance? 🤔

**Answer:** Frequently accessed pages can be reused from memory rather than repeatedly fetched from storage. ⚡

### Challenge 3 — Indexing

Why should you not create an index on every column? 🤔

**Answer:** Indexes consume storage and require maintenance during writes, so unnecessary indexes can reduce performance. ⚠️

### Challenge 4 — B+ Trees

Why are linked leaf nodes useful? 🤔

**Answer:** They support sequential traversal after the initial search, making range queries efficient. 🌳

### Challenge 5 — Query Optimisation

Why might a database choose a full table scan instead of an index scan? 🤔

**Answer:** If a large fraction of the table is required, sequentially scanning the table may be cheaper than performing many index lookups and row fetches. 🔍

### Challenge 6 — Transactions

What happens if a transaction debits one account but fails before crediting another? 🤔

**Answer:** Transaction atomicity and recovery mechanisms must prevent the incomplete operation from becoming a committed inconsistent result. 🏦

### Challenge 7 — Serializability

What does a cycle in a precedence graph indicate? 🤔

**Answer:** The schedule is not conflict-serializable under the standard precedence-graph test. 🔄

### Challenge 8 — MVCC

Why can old database versions be useful? 🤔

**Answer:** They allow transactions to observe versions consistent with their visibility rules without requiring every read to wait for concurrent writes. 📸

### Challenge 9 — WAL

Why must the log be written before the corresponding dirty data page? 🤔

**Answer:** The log must contain the recovery information needed if a crash occurs before the data page is safely persisted. 📜

### Challenge 10 — Sharding

What happens if one shard receives most of the traffic? 🤔

**Answer:** It becomes a hot shard and may become a performance bottleneck despite the presence of other shards. 🔥

### Challenge 11 — LSM Trees

Why is compaction needed? 🤔

**Answer:** It merges sorted tables and helps remove obsolete entries and manage storage organisation. 🧹

### Challenge 12 — OLAP

Why is column-oriented storage useful for analytical queries? 🤔

**Answer:** It can read only the required columns and often benefits from column-wise compression. 📊

### Challenge 13 — Database Security

Why are parameterised queries safer than manually concatenating SQL strings? 🤔

**Answer:** Parameters separate SQL structure from user-provided values, helping prevent SQL injection. 🛡️

### Challenge 14 — Backup

Why is replication not a complete replacement for backups? 🤔

**Answer:** Accidental deletion or corruption may also propagate to replicas, whereas independent backups provide another recovery path. 🛟

### Challenge 15 — Database Engineering

Why is a correct SQL result not enough to prove that a database implementation is production-ready? 🤔

**Answer:** The implementation must also satisfy durability, concurrency, recovery, security, performance and operational requirements. 🚀

---

# 43. Mini Assessment 📝

### Q1

What is a DBMS? 💾

A. Software that manages databases.  
B. A CPU register.  
C. A network cable.  
D. A compiler.

### Q2

What is a database page? 📄

A. A unit of storage management.  
B. A programming language.  
C. A CPU instruction.  
D. A network packet only.

### Q3

What is a buffer pool? 🧠

A. Memory used to cache database pages.  
B. A backup server only.  
C. A SQL keyword.  
D. A sorting algorithm.

### Q4

What is a database index? 🔍

A. An auxiliary structure used to locate records.  
B. A database password.  
C. A CPU scheduler.  
D. A network protocol.

### Q5

What is a B+ Tree? 🌳

A. A balanced multiway search tree with data entries at leaf level.  
B. A linked list only.  
C. A hash function.  
D. A stack.

### Q6

What does ACID represent? 🔐

A. Atomicity, Consistency, Isolation, Durability.  
B. Array, Cache, Index, Data.  
C. Access, Control, Input, Disk.  
D. None of these.

### Q7

What is a dirty page? ✍️

A. A modified cached page not yet written back to its final storage location.  
B. A deleted database.  
C. An encrypted password.  
D. An empty table.

### Q8

What is MVCC? 📸

A. Multi-Version Concurrency Control.  
B. Memory Virtual Cache Control.  
C. Multiple Variable CPU Control.  
D. None of these.

### Q9

What is WAL? 📜

A. Write-Ahead Logging.  
B. Wide Array Lookup.  
C. Web Access Layer.  
D. Write After Loading.

### Q10

What is sharding? 🧩

A. Distributing dataset portions across database nodes.  
B. Encrypting every row.  
C. Deleting old indexes.  
D. Sorting query results.

### Q11

What is an LSM Tree? 🌲

A. A storage structure using buffered writes and sorted tables.  
B. A binary heap.  
C. A CPU scheduling algorithm.  
D. A network socket.

### Q12

What is an OLTP workload? 🏦

A. Operational transaction processing.  
B. Image processing.  
C. Graphics rendering.  
D. Compiler optimisation.

### Q13

What is a full table scan? 🔍

A. Examining table rows to evaluate a query.  
B. Reading only one index entry.  
C. Creating a database backup.  
D. Compressing a table.

### Q14

What does serializable isolation aim to guarantee? 🔐

A. Concurrent execution equivalent to some serial ordering.  
B. Every transaction executes on a separate computer.  
C. Every query uses an index.  
D. All database tables become immutable.

### Q15

What is the purpose of database vacuuming? 🧹

A. Reclaiming or making reusable space associated with obsolete versions and maintaining database health.  
B. Encrypting every record.  
C. Creating new SQL commands.  
D. Disabling indexes.

## Answer Key

| Question | Answer |
|---|---|
| Q1 | A |
| Q2 | A |
| Q3 | A |
| Q4 | A |
| Q5 | A |
| Q6 | A |
| Q7 | A |
| Q8 | A |
| Q9 | A |
| Q10 | A |
| Q11 | A |
| Q12 | A |
| Q13 | A |
| Q14 | A |
| Q15 | A |

---

# 44. Module 49 Completion Checklist ✅

## Database Fundamentals

- [ ] Understand databases and DBMS. 💾
- [ ] Understand records and fields. 📄
- [ ] Understand primary and foreign keys. 🔑
- [ ] Understand logical and physical storage. 🧠

## Storage Internals

- [ ] Understand database pages. 📄
- [ ] Understand slotted pages. 📦
- [ ] Understand record management. 📋
- [ ] Understand buffer pools. 🧠
- [ ] Understand dirty pages. ✍️
- [ ] Understand page replacement. 🔄

## Indexing and Query Processing

- [ ] Understand B-Trees. 🌳
- [ ] Understand B+ Trees. 🌲
- [ ] Understand hash indexes. 🔑
- [ ] Understand composite indexes. 🧩
- [ ] Understand query parsing. ⚙️
- [ ] Understand query optimisation. 🚀
- [ ] Understand relational algebra. 🧮
- [ ] Understand join algorithms. 🔗

## Transactions and Recovery

- [ ] Understand ACID. 🔐
- [ ] Understand transaction schedules. 🔄
- [ ] Understand serializability. 📊
- [ ] Understand concurrency anomalies. 🚧
- [ ] Understand locking. 🔒
- [ ] Understand deadlocks. 🚨
- [ ] Understand MVCC. 📸
- [ ] Understand WAL. 📜
- [ ] Understand crash recovery. 🛟

## Distributed Databases

- [ ] Understand replication. 🌍
- [ ] Understand sharding. 🧩
- [ ] Understand partitioning. 📦
- [ ] Understand distributed storage engines. 🌐
- [ ] Understand LSM Trees. 🌲
- [ ] Understand column-oriented storage. 📊

## Engineering

- [ ] Understand database security. 🛡️
- [ ] Understand backup and recovery. 💾
- [ ] Understand performance metrics. 📈
- [ ] Build a page manager. 📄
- [ ] Build a buffer-pool simulator. 🧠
- [ ] Implement a simple index. 🌳
- [ ] Build DatabaseCore. 🚀

---

# 45. Final Mental Model — Inside the Database Universe 🌌

```text
                   APPLICATION
                        |
                        v
                    SQL QUERY
                        |
                        v
                 QUERY PROCESSOR
                        |
                        v
                 QUERY OPTIMISER
                        |
                        v
                  EXECUTION ENGINE
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       INDEXING      TRANSACTION    SECURITY
          |          MANAGEMENT        |
          |             |             |
          +-------------+-------------+
                        |
                        v
                    BUFFER POOL
                        |
                        v
                  STORAGE ENGINE
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
        PAGES           WAL         INDEXES
          |             |             |
          +-------------+-------------+
                        |
                        v
                  PHYSICAL STORAGE
                        |
                        v
                BACKUP AND RECOVERY
                        |
                        v
                DISTRIBUTED STORAGE
                        |
                        v
                  GLOBAL DATABASE
```

## The Most Important Concepts ❤️

| Concept | Mental Model |
|---|---|
| Database | Organised collection of information. 💾 |
| DBMS | Software managing database information. ⚙️ |
| Page | Unit of database storage management. 📄 |
| Slotted Page | Page layout supporting record organisation. 📦 |
| Buffer Pool | Cached database pages in memory. 🧠 |
| Dirty Page | Modified cached page awaiting write-back. ✍️ |
| B+ Tree | Balanced ordered index structure. 🌳 |
| Hash Index | Key-to-bucket lookup structure. 🔑 |
| Query Optimiser | Chooses an execution strategy. 🚀 |
| ACID | Transaction correctness properties. 🔐 |
| Serializability | Equivalence to a serial transaction ordering. 🔄 |
| MVCC | Multiple logical versions of data. 📸 |
| WAL | Log-before-data persistence discipline. 📜 |
| Crash Recovery | Restoring a valid state after failure. 🛟 |
| Replication | Maintaining copies of data. 🌍 |
| Sharding | Distributing dataset portions across nodes. 🧩 |
| LSM Tree | Buffered writes and sorted storage tables. 🌲 |
| OLTP | Operational transaction workloads. 🏦 |
| OLAP | Analytical data workloads. 📊 |
| Vacuuming | Cleaning up obsolete storage versions. 🧹 |

---

# Module 49 — Advanced Database Internals, Distributed Storage Engines, Transaction Processing & Database Systems Engineering 💾🚀

**Stage:** VII — Advanced Concepts 🧠

**Previous Module:** Module 48 — Advanced Distributed Systems Architecture, Consensus, Event-Driven Infrastructure & Global-Scale Computing 🌍

**Next Module:** Module 50 — Advanced Data Infrastructure, Database Reliability, Storage Performance & Production Data Engineering 🏗️

## Final Engineering Challenge ❤️

Build DatabaseCore as an educational storage engine capable of storing records, managing pages, caching data, performing indexed lookups and simulating transactions. 🚀

Then introduce failures and investigate whether your recovery mechanism can reconstruct a valid database state. 🛟

Compare B+ Tree and LSM-based approaches under different workloads, and measure how indexing, caching and storage layout affect performance. 📊

Do not stop when your SQL-like operations return correct results. 🧠

Understand exactly how bytes move from application memory to buffer pages, how logs protect committed operations, how indexes locate records and how concurrent transactions interact. 🔬

## Ten Principles to Remember 🧠

1. A DBMS is a sophisticated software system, not simply a place to store records. 💾
2. Database pages organise physical storage. 📄
3. Buffer pools reduce repeated storage reads. 🧠
4. Indexes improve selected lookup patterns but introduce maintenance costs. 🔍
5. Query optimisers select execution plans using estimates and cost models. ⚙️
6. ACID properties describe important transaction guarantees. 🔐
7. MVCC and locking help control concurrent access. 📸
8. WAL provides information needed for durable commit and recovery. 📜
9. Replication and sharding solve different distribution problems. 🌍
10. Reliable database engineering requires correctness, performance, security and recoverability. 🚀

**Congratulations, engineer! 😭❤️ You now have a map of the internal machinery behind modern database systems, from individual storage pages all the way to distributed data infrastructure.** 🌍
