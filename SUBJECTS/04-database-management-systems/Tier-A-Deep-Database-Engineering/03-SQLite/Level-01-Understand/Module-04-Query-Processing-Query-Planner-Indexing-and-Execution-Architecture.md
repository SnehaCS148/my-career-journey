# SQLite L1 — Module 04 🔍
# Query Processing, Query Planner, Indexing and Execution Architecture 🌳

> 🏛️ Subject: 04 — Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🏆 Tier: A — Deep Engineering  
> 🎯 Level: L1 — Understand  
> 📚 Module: 04 of 05  
> 🔬 Focus: SQL Processing, Query Planning, B-Trees, Indexes, Access Paths, Database Pages and Execution Architecture

---

# 1. The Great Database Search Problem 🕵️‍♂️

Imagine tumhare paas ek university database hai. 🎓

Usmein 10 lakh students ke records stored hain. 📚

Ab application ye query execute karti hai:

```sql
SELECT *
FROM students
WHERE student_id = 500001;
```

Question: SQLite ko required student ka record kaise milega? 🤔

Kya SQLite:

1. First student check karega? 🔍
2. Second student check karega? 🔍
3. Third student check karega? 🔍
4. Aise hi 10 lakh records check karega? 😵

Ya koi intelligent technique use karega? 🧠

Actually, SQLite ke paas query execution ke multiple possible methods hote hain. ⚙️

For example:

- Full table scan.
- Index lookup.
- Index range scan.
- Covering index scan.
- Rowid-based lookup.

SQLite ka query planner available information aur estimated costs ke basis par ek suitable execution strategy select karta hai. 🎯

**Is module ka central question hai: SQLite kisi SQL query ko execute karne ka raasta kaise choose karta hai?** 🚀

---

# 2. SQL Query vs Query Execution Plan 🧠

Sabse pehle ek fundamental distinction samjho. 🔬

SQL query batati hai ki tumhe kya result chahiye. 🎯

Execution plan batata hai ki database engine us result ko obtain karne ke liye kaunsa execution strategy use karega. ⚙️

Example:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

Tumne sirf requirement specify ki:

"Give me all CSE students." 🎓

But SQLite ke paas multiple possibilities hain. 🤔

### Strategy A — Full Table Scan

```text
STUDENTS TABLE
      |
      v
+-------------+
| Student 001 |
| Student 002 |
| Student 003 |
| Student 004 |
| ...         |
| Student 999 |
+-------------+
      |
      v
Check department
      |
      v
Return matching rows
```

SQLite records ko scan karke matching department identify kar sakta hai. 🔍

### Strategy B — Index Search

```text
DEPARTMENT INDEX
       |
       v
Search "CSE"
       |
       v
Find matching entries
       |
       v
Locate associated rows
       |
       v
Return students
```

Agar suitable index available hai, SQLite uska use kar sakta hai. 🚀

### Important distinction ⚠️

Index available hone ka matlab ye nahi ki SQLite har situation mein index use karega. 🧠

Kabhi-kabhi full table scan faster ho sakta hai, particularly jab query table ka large portion retrieve kar rahi ho. 🔬

---

# 3. Query Processing Architecture — Inside SQLite ⚙️

Ab SQL query ke internal journey ko understand karte hain. 🧠

SQLite ek embedded database engine hai, jisme SQL processing aur execution ek library ke through application ke process mein hoti hai. 🐍

Conceptual architecture:

```text
             APPLICATION
                  |
                  v
              SQL QUERY
                  |
                  v
          +---------------+
          |     PARSER    |
          +---------------+
                  |
                  v
          +---------------+
          |  PREPARATION  |
          | AND RESOLUTION|
          +---------------+
                  |
                  v
          +---------------+
          | QUERY PLANNER |
          +---------------+
                  |
                  v
          +---------------+
          | CODE GENERATOR|
          +---------------+
                  |
                  v
          +---------------+
          |     VDBE      |
          | VIRTUAL MACHINE|
          +---------------+
                  |
                  v
          +---------------+
          |  B-TREE AND   |
          |   PAGER       |
          +---------------+
                  |
                  v
           DATABASE FILE
```

Ye conceptual architecture hai; actual internal function calls aur implementation details SQLite version ke saath evolve ho sakte hain. 🔬

Let's understand every stage. 🚀

## 3.1 Application Layer 📱

Application SQLite API ko call karti hai. 🧠

Example Python:

```python
import sqlite3

connection = sqlite3.connect("university.db")

cursor = connection.execute(
    "SELECT * FROM students WHERE student_id = ?",
    (101,)
)

print(cursor.fetchall())

connection.close()
```

Application SQL statement SQLite ko submit karti hai. 📤

## 3.2 SQL Parser 🧩

Parser SQL statement ki syntax understand karta hai. 🧠

Example:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

Parser identify karta hai:

- SELECT statement.
- Column reference.
- Table reference.
- WHERE condition.
- Comparison expression.

Agar SQL syntax incorrect ho, parsing stage par error aa sakta hai. ⚠️

Example:

```sql
SELEC name FROM students;
```

`SELEC` valid SELECT syntax nahi hai. ❌

## 3.3 Semantic Analysis and Name Resolution 🔍

Syntax correct hone ke baad SQLite ko references understand karne hote hain. 🧠

Example:

```sql
SELECT unknown_column
FROM students;
```

Query ka syntax valid ho sakta hai, lekin agar `unknown_column` exist nahi karta, toh statement preparation mein error aa sakta hai. ⚠️

SQLite ko resolve karna hota hai:

- Table names.
- Column names.
- Functions.
- Expressions.
- Relevant schema information.

## 3.4 Query Planning 🧠

Ab SQLite decide karta hai ki query ko execute karne ka suitable method kya hoga. 🎯

Possible decisions:

- Table scan ya index lookup?
- Kaunsa index use hoga?
- Multiple tables ko kis order mein join kiya jayega?
- Sorting ke liye existing index useful hai ya temporary structure required hai?
- Query ko kaise execute karna comparatively economical hoga?

## 3.5 Code Generation ⚙️

SQLite selected strategy ko Virtual Database Engine instructions mein translate karta hai. 🔬

VDBE ka full form hai:

**Virtual Database Engine.** 🧠

Ye SQLite ka bytecode execution engine hai. ⚙️

## 3.6 VDBE Execution 🚀

VDBE prepared instructions execute karta hai. 🧠

Ye database structures ko access karke requested records retrieve ya modify karta hai. 📦

## 3.7 Result Delivery 📤

Finally, result rows application ko return hoti hain. 🎯

---

# 4. VDBE — SQLite's Internal Execution Machine 🤖

Imagine tumne ek program likha:

```python
a = 10
b = 20
print(a + b)
```

Computer ko instructions execute karni padti hain. 🧠

SQLite bhi SQL statement ko internal instructions ke through execute karta hai. ⚙️

VDBE SQLite ka virtual machine hai jo bytecode instructions execute karta hai. 🔬

Conceptual example:

```text
SQL QUERY
    |
    v
GENERATED BYTECODE
    |
    v
+----------------------+
| OPEN DATABASE CURSOR |
+----------------------+
           |
           v
+----------------------+
| SEARCH INDEX / TABLE |
+----------------------+
           |
           v
+----------------------+
| CHECK CONDITION      |
+----------------------+
           |
           v
+----------------------+
| RETURN RESULT        |
+----------------------+
```

Actual VDBE opcode sequence query aur SQLite version ke according change hota hai. ⚠️

Advanced SQLite source-code research mein VDBE opcodes ko directly inspect karna useful hota hai. 🔬

---

# 5. Database File — Records Actually Live Where? 📁

Ab database file ke andar enter karte hain. 🚪

SQLite commonly database ko ek file mein store karta hai. 🐍

Example:

```text
university.db
```

Lekin ye file simple text document nahi hoti. ⚠️

Ye ek structured binary database file hoti hai. 🔬

SQLite file ko pages mein organise karta hai. 📦

```text
          university.db
                 |
      +----------+----------+
      |          |          |
      v          v          v
    PAGE 1     PAGE 2     PAGE 3
      |          |          |
      v          v          v
   HEADER     TABLE      INDEX
              DATA       DATA
```

Ye diagram conceptual hai; actual page usage database structure aur file state par depend karta hai. 🧠

## 5.1 What is a database page? 📦

A database page is a fixed-size unit used by SQLite's storage subsystem. 🧠

Imagine ek notebook. 📒

Notebook multiple pages mein divided hoti hai. 📚

Similarly, SQLite database file multiple pages mein organised hoti hai. 📦

Common page sizes include:

- 512 bytes.
- 1,024 bytes.
- 2,048 bytes.
- 4,096 bytes.
- 8,192 bytes.
- 16,384 bytes.
- 32,768 bytes.
- 65,536 bytes.

The database page size is selected when the database is created and is subject to SQLite's configuration and file-format rules. 🔬

A common default is 4,096 bytes. 🧠

## 5.2 Why pages instead of individual bytes? 🤔

Imagine database engine ko har individual byte ke liye separate storage operation perform karna pade. 😵

That would be inefficient. ⚠️

Pages provide structured units for reading, writing, caching and managing database content. 🚀

## 5.3 Database page structure

A B-Tree page generally contains:

```text
+---------------------------+
| Page Header               |
+---------------------------+
| Cell Pointer Array        |
+---------------------------+
| Unallocated Space         |
+---------------------------+
| Cell Content Area         |
+---------------------------+
```

Let's decode this. 🔬

### Page Header

Contains information about the page type and internal organisation. 🧠

### Cell Pointer Array

Contains offsets pointing to cells stored within the page. 📍

### Unallocated Space

Represents available space within the page. 📦

### Cell Content Area

Contains actual B-Tree cell data. 📚

The exact header format differs between page types. 🔬

---

# 6. B-Tree — The Most Important Structure in SQLite 🌳

Now comes the star of the module. ⭐

B-Tree.

Imagine you have 1 million student IDs. 🎓

Searching linearly can require checking many records. 😵

A B-Tree organises keys in a hierarchical structure so that searching can eliminate large portions of the search space at each step. 🌳

## 6.1 Understanding a tree

A tree is a hierarchical data structure containing nodes connected through edges. 🧠

Example:

```text
              50
             /  \
            /    \
          20      80
         /  \    /  \
        10  30  70  90
```

The top node is called the root. 🌳

Nodes below it are child nodes. 🧩

Nodes without children are leaf nodes. 🍃

## 6.2 What is a B-Tree?

A B-Tree is a balanced multiway search tree. 🧠

Unlike a simple binary search tree, a B-Tree node can contain multiple keys and multiple child pointers. 🔑

Conceptual structure:

```text
                 [30 | 60]
                /    |    \
               /     |     \
              v      v      v

          [10,20] [40,50] [70,80,90]
```

The keys guide the search toward the appropriate child. 🎯

SQLite uses B-Tree structures for tables and indexes. 🔬

More precisely, SQLite's implementation uses B-Tree variants with different page and cell structures depending on whether the tree stores table records or index entries. 🧠

## 6.3 Why is balancing important? ⚖️

Imagine a badly shaped tree:

```text
10
  \
   20
     \
      30
        \
         40
           \
            50
```

This behaves much like a linked list. 😵

Searching can become inefficient. ⚠️

A balanced tree keeps the height controlled as keys are inserted and removed. 🌳

SQLite's B-Tree implementation maintains balancing through operations such as page splitting, redistribution and rebalancing. 🔬

---

# 7. B-Tree Search — How a Record Is Located 🔍

Let's use a simplified example. 🧠

Suppose we have these keys:

```text
10, 20, 30, 40, 50, 60, 70, 80, 90
```

Our search target is:

```text
70
```

A simplified tree:

```text
                  [40 | 70]
                 /    |    \
                /     |     \
               v      v      v

          [10,20,30] [50,60] [80,90]
```

Search process:

### Step 1

Compare 70 with root keys. 🔍

```text
40 | 70
```

The target matches the second separator. 🎯

### Step 2

The search follows the appropriate child or matching entry according to the B-Tree structure. 🌳

### Step 3

The required key or record is found. 🏆

This is a simplified illustration, not an exact SQLite page layout or lookup trace. 🔬

## 7.1 Why B-Trees are useful

B-Trees support:

- Efficient search.
- Ordered traversal.
- Range queries.
- Insertions.
- Deletions.
- Index-based lookup.

Their high branching factor keeps tree height relatively small for large datasets. 🌳

---

# 8. SQLite Table B-Trees vs Index B-Trees 🧩

SQLite uses different B-Tree organisation for tables and indexes. 🧠

This distinction is important. 🔬

## 8.1 Table B-Tree

An ordinary rowid table is stored using a table B-Tree. 📦

Its key is the signed 64-bit integer rowid. 🔑

Conceptually:

```text
             TABLE B-TREE
                  |
                  v
            ROWID KEY
                  |
         +--------+--------+
         |        |        |
         v        v        v
       ROW 1    ROW 2    ROW 3
```

## 8.2 Index B-Tree

An index B-Tree stores indexed key values and associated row references. 🔍

Conceptually:

```text
             INDEX B-TREE
                  |
                  v
          INDEXED COLUMN VALUE
                  |
                  v
             ROW REFERENCE
                  |
                  v
             TABLE RECORD
```

For ordinary rowid tables, index entries contain the indexed key information together with the rowid needed to identify the corresponding table record. 🧠

For WITHOUT ROWID tables, the underlying key structure is different. 🔬

---

# 9. Rowid — SQLite's Hidden Row Identifier 🔑

An ordinary SQLite rowid table has a special signed 64-bit integer rowid. 🧠

Example:

```sql
CREATE TABLE students (
    name TEXT,
    department TEXT
);
```

We did not declare a primary key. 🤔

But SQLite still has an internal row identifier for each row in this ordinary rowid table. 🔑

We can inspect it:

```sql
SELECT
    rowid,
    name,
    department
FROM students;
```

Possible output:

| rowid | name | department |
|---:|---|---|
| 1 | Aman | CSE |
| 2 | Riya | IT |
| 3 | Arjun | CSE |

## 9.1 Is rowid always visible? 🤔

The rowid can be accessed using these names in ordinary rowid tables:

- `rowid`
- `_rowid_`
- `oid`

However, a user-defined column with one of these names can shadow the corresponding special identifier. ⚠️

## 9.2 INTEGER PRIMARY KEY

This is a special SQLite feature. 🔬

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT
);
```

In an ordinary rowid table, `INTEGER PRIMARY KEY` is an alias for the rowid. 🧠

Therefore:

```sql
SELECT
    rowid,
    student_id,
    name
FROM students;
```

The rowid and student_id values correspond. 🎯

### Important spelling difference ⚠️

`INTEGER PRIMARY KEY` has this special behaviour. 🔑

Declarations such as:

```sql
INT PRIMARY KEY
```

or:

```sql
BIGINT PRIMARY KEY
```

do not create the same rowid alias behaviour. 🔬

This is a very important SQLite-specific detail. 🧠

---

# 10. WITHOUT ROWID Tables — An Alternative Storage Design 📦

SQLite normally uses rowid tables. 🐍

But sometimes the natural primary key itself is the most suitable identifier for storage. 🔑

Example:

```sql
CREATE TABLE country_codes (
    country_code TEXT PRIMARY KEY,
    country_name TEXT NOT NULL
) WITHOUT ROWID;
```

Here, the table is organised using its declared primary key rather than an additional rowid. 🧠

Conceptual comparison:

```text
ROWID TABLE
----------------
Internal rowid
      |
      v
Table records
      |
      v
Separate indexes


WITHOUT ROWID TABLE
-------------------
Primary-key B-Tree
      |
      v
Table records
```

## 10.1 When can WITHOUT ROWID help?

It can be useful for tables where:

- The primary key is naturally composite.
- The primary key is relatively compact.
- The extra rowid structure would not be beneficial.
- The access pattern fits primary-key-oriented storage.

## 10.2 When may it be unsuitable?

It may be less attractive when:

- The primary key is very large.
- Secondary indexes become expensive because they need primary-key information.
- The application expects rowid behaviour.
- The table is frequently accessed using another key.

WITHOUT ROWID is not automatically faster. ⚠️

Its value depends on schema, key size and workload. 🔬

---

# 11. What Is an Index? 🔍

Imagine a textbook with 1,000 pages. 📚

You want to find the topic "Database Normalisation". 🧠

Would you read every page until you find it? 😵

Probably not. 😂

You would open the index at the back of the book. 📖

It tells you where the topic appears. 🎯

A database index works using a similar idea. 🔑

An index is a separate data structure that helps the database locate records efficiently based on indexed values. 🧠

## 11.1 Without an index

```text
STUDENTS TABLE
      |
      v
Read row 1
      |
      v
Check ID
      |
      v
Read row 2
      |
      v
Check ID
      |
      v
Continue...
```

## 11.2 With an index

```text
        STUDENT ID INDEX
                |
                v
         Search target ID
                |
                v
        Find associated row
                |
                v
          Read table data
```

An index can reduce the amount of data that must be inspected. 🚀

But indexes require storage and maintenance. ⚖️

---

# 12. Creating Indexes in SQLite 🛠️

Let's create a students table. 🎓

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks REAL
);
```

Now create an index on department:

```sql
CREATE INDEX idx_students_department
ON students(department);
```

SQLite has created an index that can help queries involving the department column. 🔍

Example:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

The query planner may use the index. 🧠

## 12.1 Inspect indexes

Use:

```sql
PRAGMA index_list('students');
```

This displays indexes associated with the table. 🔬

For index details:

```sql
PRAGMA index_info('idx_students_department');
```

For more detailed index structure information:

```sql
PRAGMA index_xinfo('idx_students_department');
```

## 12.2 Delete an index

```sql
DROP INDEX idx_students_department;
```

Dropping an index removes the index structure but does not delete the underlying table records. 🧠

---

# 13. How Does an Index Actually Work? 🌳

Consider the following table:

| Student_ID | Name | Department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Riya | IT |
| 103 | Arjun | CSE |
| 104 | Sneha | ECE |

Create:

```sql
CREATE INDEX idx_department
ON students(department);
```

Conceptually, the index contains ordered entries similar to:

```text
        DEPARTMENT INDEX
                 |
       +---------+---------+
       |         |         |
       v         v         v

      CSE       ECE       IT
       |         |         |
       v         v         v
    Row 101    Row 104   Row 102
    Row 103
```

This is only a conceptual representation. 🔬

SQLite's actual index B-Tree stores index records containing the indexed key and associated row reference, with duplicate-key ordering handled by the underlying representation. 🧠

## 13.1 Search using the index

Query:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

Potential execution:

1. Search the department index. 🔍
2. Find entries matching CSE. 🎯
3. Obtain associated rowids. 🔑
4. Retrieve the required table records. 📦
5. Return the results. 📤

This can be more efficient than scanning every table row, depending on the data distribution and requested output. 🚀

---

# 14. Index Types and Index Engineering 🧠

SQLite supports multiple useful index patterns. 🔬

Let's understand them.

## 14.1 Single-column index

An index on one column. 🎯

```sql
CREATE INDEX idx_student_name
ON students(name);
```

Useful for suitable queries involving `name`. 🔍

## 14.2 Composite index

An index containing multiple columns. 🧩

```sql
CREATE INDEX idx_department_marks
ON students(department, marks);
```

This creates an ordered index whose key includes department followed by marks. 🔑

It can support suitable filtering and ordering patterns involving those columns. 🚀

### Visualisation

```text
COMPOSITE INDEX
(department, marks)

+---------------------+
| CSE       | 70      |
| CSE       | 80      |
| CSE       | 90      |
| ECE       | 65      |
| IT        | 75      |
| IT        | 85      |
+---------------------+
```

The entries are ordered according to the index key definition. 🧠

### Leftmost-prefix principle

For a composite index:

```sql
CREATE INDEX idx_department_marks
ON students(department, marks);
```

The leading column is department. 🎯

This index can often help with:

```sql
WHERE department = 'CSE'
```

It can also help with:

```sql
WHERE department = 'CSE'
AND marks > 80
```

But a query filtering only on marks may not be able to use the index as efficiently because marks is not the leading key. ⚠️

The actual planner decision depends on query shape and available statistics. 🔬

## 14.3 Unique index

Ensures indexed key combinations are unique, subject to SQLite's NULL behaviour. 🔐

Example:

```sql
CREATE UNIQUE INDEX idx_student_email
ON students(email);
```

If the table contains an `email` column, this prevents duplicate non-NULL email values. 🧠

SQLite allows multiple NULL values in a UNIQUE index. ⚠️

## 14.4 Partial index

A partial index indexes only rows satisfying a WHERE condition. 🧩

Example:

```sql
CREATE INDEX idx_active_students
ON students(name)
WHERE is_active = 1;
```

Only rows satisfying the partial-index condition are included. 🎯

This can reduce index size when the indexed subset is significantly smaller than the full table. 📦

## 14.5 Expression index

An expression index indexes the result of an expression rather than only a plain column. 🧠

Example:

```sql
CREATE INDEX idx_lower_email
ON students(lower(email));
```

It can help a matching query:

```sql
SELECT *
FROM students
WHERE lower(email) = 'aman@example.com';
```

The query expression must match the indexed expression in a way SQLite can recognise for index use. 🔬

## 14.6 Covering index

A covering index contains all the information needed to answer a query without retrieving the original table record. 🎯

Example:

```sql
CREATE INDEX idx_department_name
ON students(department, name);
```

Query:

```sql
SELECT department, name
FROM students
WHERE department = 'CSE';
```

The index may contain all requested columns. 📦

SQLite may therefore satisfy the query using only the index. 🚀

This is called a covering-index scan. 🧠

---

# 15. Index Benefits vs Index Costs ⚖️

Many beginners believe:

"More indexes means faster database!" 😂

Wrong. ⚠️

Indexes can improve read operations, but they also create costs. 🧠

| Index benefit | Index cost |
|---|---|
| Faster suitable lookups | Extra storage |
| Better range searches | Slower inserts in some workloads |
| Can support sorting | Slower updates to indexed values |
| Can support uniqueness | Additional maintenance |
| Can cover selected queries | More cache and I/O pressure |

Imagine a table with 20 indexes. 😵

Every inserted row may require updates to multiple index structures. 🔄

Therefore, indexes should be designed around real query workloads. 🎯

**An index is not free performance; it is a trade-off between read efficiency and maintenance cost.** 🧠

---

# 16. Full Table Scan — Why Scanning Can Be Faster 🔍

A full table scan means reading table records and checking the query condition. 📚

Example:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

Suppose 90% of students belong to CSE. 🎓

An index lookup might identify many row references and then require many table-record accesses. 📦

A full scan may be cheaper because it can read the table sequentially. ⚙️

Conceptual comparison:

```text
INDEX LOOKUP
     |
     v
Find many index entries
     |
     v
Fetch many table rows
     |
     v
High lookup overhead


FULL TABLE SCAN
     |
     v
Read table pages
     |
     v
Check records
     |
     v
Return matching rows
```

This is why SQLite does not blindly use every available index. 🧠

---

# 17. Query Planner — SQLite's Decision Maker 🧠

The query planner evaluates possible execution strategies and chooses a plan based on estimated costs. 🎯

It considers information such as:

- Available indexes.
- Query predicates.
- Table structure.
- Estimated row counts.
- Index selectivity.
- Sorting requirements.
- Join conditions.
- Available statistics.

SQLite's planner is designed to select efficient query strategies without requiring the application to manually specify every access path. ⚙️

## 17.1 What is selectivity?

Selectivity describes how strongly a condition narrows down a set of rows. 🔍

Imagine:

```text
Total students = 100,000
```

Query A:

```sql
WHERE department = 'CSE'
```

Suppose it matches 40,000 students. 🎓

Query B:

```sql
WHERE student_id = 101
```

Suppose it matches exactly one student. 🔑

The second condition is much more selective. 🎯

A highly selective condition can make an index lookup attractive. 🚀

## 17.2 Cardinality estimation

The planner estimates how many rows an operation will produce. 📊

Example:

```text
Estimated rows: 500
Actual rows:    480
```

These are illustrative values, not a measured result. ⚠️

If estimates are inaccurate, the planner may select a less efficient plan. 🔬

## 17.3 Statistics

SQLite can collect table and index statistics using ANALYZE. 🧠

Example:

```sql
ANALYZE;
```

This updates planner statistics. 📊

SQLite's query planner can use these statistics when choosing access paths. 🔍

Modern SQLite versions also provide the recommended `PRAGMA optimize` mechanism for maintaining useful planner statistics in many applications. ⚙️

---

# 18. EXPLAIN QUERY PLAN — See the Query Strategy 🔬

This is one of the most useful tools for SQLite developers. 🧠

It helps reveal the high-level strategy selected for a query. 🔍

Example:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE student_id = 101;
```

A typical plan may contain an indication similar to:

```text
SEARCH students USING INTEGER PRIMARY KEY (rowid=?)
```

This indicates a lookup using the integer primary key / rowid. 🎯

Another query:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

Without a suitable index, a plan may contain:

```text
SCAN students
```

After creating:

```sql
CREATE INDEX idx_students_department
ON students(department);
```

The plan may change to something similar to:

```text
SEARCH students USING INDEX idx_students_department (department=?)
```

Exact output text and plan formatting can change between SQLite versions. ⚠️

## 18.1 SCAN vs SEARCH

These terms are important. 🧠

| Plan term | General meaning |
|---|---|
| SCAN | Iterates through a table or index structure |
| SEARCH | Uses a constrained lookup strategy |

A SCAN is not automatically bad. ⚠️

For example, scanning a small table may be the cheapest option. 🚀

## 18.2 USING COVERING INDEX

You may see:

```text
SEARCH students USING COVERING INDEX idx_department_name
```

This indicates that the query can obtain the required values from the index without needing separate table-record retrieval for those values. 🎯

## 18.3 Temporary B-Trees

You may see plan details mentioning:

```text
USE TEMP B-TREE FOR ORDER BY
```

This indicates that SQLite needs a temporary B-Tree structure for the relevant ordering operation. 🔬

An appropriate index may sometimes eliminate that requirement. ⚙️

But the right solution depends on the query and data. 🧠

---

# 19. ORDER BY and Indexes — Can an Index Sort Data? 🔽

Consider:

```sql
SELECT *
FROM students
ORDER BY student_id;
```

If student_id is the INTEGER PRIMARY KEY of an ordinary rowid table, SQLite can often use the table's rowid ordering to satisfy this ordering requirement. 🔑

Now consider:

```sql
SELECT *
FROM students
ORDER BY name;
```

Without a suitable index, SQLite may need to perform a separate sorting operation. 🔄

Create:

```sql
CREATE INDEX idx_students_name
ON students(name);
```

Now the index may help satisfy the ordering requirement. 🚀

### Important lesson

Indexes can support both searching and ordering. 🧠

But a query's filtering conditions, ordering requirements and requested columns must all be considered together. 🔬

---

# 20. Range Queries — Finding Values Between Boundaries 📏

An index is especially useful for suitable range queries. 🎯

Example:

```sql
SELECT *
FROM students
WHERE marks BETWEEN 70 AND 90;
```

An index:

```sql
CREATE INDEX idx_students_marks
ON students(marks);
```

Because B-Tree entries are ordered, SQLite can locate the relevant range and traverse matching entries. 🌳

Conceptually:

```text
INDEX VALUES

10  20  30  40  50
60  70  75  80  85
90  95  98  99  100
       |---------|
       TARGET RANGE
```

This is useful for:

- Price ranges.
- Date ranges.
- Score ranges.
- Numeric thresholds.
- Ordered pagination patterns.

---

# 21. Query Optimisation — Writing SQL That Gives the Planner Useful Opportunities ⚙️

Query optimisation means improving query execution efficiency while preserving the required results. 🧠

Let's investigate common patterns. 🔬

## 21.1 Avoid unnecessary SELECT *

Instead of:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

If you only need the name:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

This can reduce the amount of data returned and may enable a covering-index strategy in suitable circumstances. 🎯

## 21.2 Use indexes on suitable filter columns

Example:

```sql
CREATE INDEX idx_students_department
ON students(department);
```

Useful for suitable department filtering. 🔍

## 21.3 Avoid unnecessary function transformations on indexed columns

Consider:

```sql
SELECT *
FROM students
WHERE lower(name) = 'aman';
```

A normal index on `name` may not directly support this expression efficiently. ⚠️

An expression index may help:

```sql
CREATE INDEX idx_students_lower_name
ON students(lower(name));
```

## 21.4 Use appropriate predicates

A query such as:

```sql
SELECT *
FROM students
WHERE marks >= 80;
```

may use an index on marks when that is estimated to be beneficial. 🔬

## 21.5 Avoid unnecessary data retrieval

If the application only needs three columns, retrieve those columns rather than all available columns. 📦

---

# 22. SARGability — Can the Database Use an Index Effectively? 🔍

SARGable means a predicate is suitable for efficient index-based searching. 🧠

Consider a table with an indexed `created_at` column. 📅

Potentially less index-friendly:

```sql
SELECT *
FROM orders
WHERE date(created_at) = '2026-12-20';
```

The function is applied to the indexed column. ⚠️

A range-based predicate may be more suitable:

```sql
SELECT *
FROM orders
WHERE created_at >= '2026-12-20'
AND created_at < '2026-12-21';
```

This form may allow an ordinary index on created_at to support a range search. 🎯

An expression index can also be considered where appropriate. 🔬

### Memory trick ❤️

```text
INDEXED COLUMN
      |
      v
Keep predicate compatible
with index ordering
      |
      v
Give planner an efficient
access-path opportunity
```

SARGability is a useful general database-engineering concept, even though exact optimisation behaviour differs between DBMS products. 🧠

---

# 23. Join Planning — How SQLite Combines Tables 🔗

Imagine:

```sql
SELECT
    students.name,
    departments.department_name
FROM students
JOIN departments
ON students.department_id = departments.department_id;
```

SQLite must decide how to execute the join. ⚙️

For example, it may:

1. Read student rows. 🎓
2. Find corresponding departments using an index. 🔍
3. Combine matching records. 🔗

Or it may use another suitable access strategy. 🧠

SQLite's join processing is based on nested-loop-style execution. 🔬

The planner can choose the loop order and suitable indexes for the tables involved. ⚙️

## 23.1 Nested-loop join concept

```text
OUTER TABLE
     |
     v
Student 1
     |
     v
Find matching department
     |
     v
Student 2
     |
     v
Find matching department
     |
     v
Student 3
     |
     v
Find matching department
```

If an index exists on the inner lookup key, the repeated lookup can become much more efficient. 🚀

## 23.2 Why join order matters

Imagine one table has 10 rows and another has 1 million rows. 📊

The order in which the tables are processed can significantly affect the work required. 🧠

The planner uses available information to choose an appropriate join order. 🎯

## 23.3 Join indexes

Example:

```sql
CREATE INDEX idx_students_department_id
ON students(department_id);
```

This index may help when joining students to departments using department_id. 🔗

---

# 24. ANALYZE and PRAGMA optimize — Keeping Planner Information Useful 📊

SQLite's planner benefits from useful information about tables and indexes. 🧠

The ANALYZE command gathers statistics. 🔬

Example:

```sql
ANALYZE;
```

You can inspect statistics tables such as:

```sql
SELECT *
FROM sqlite_stat1;
```

The existence and contents of statistics tables depend on whether statistics have been generated and on the database's version and configuration. ⚠️

Modern SQLite applications should also understand:

```sql
PRAGMA optimize;
```

This can perform appropriate optimisation and statistics-maintenance work based on SQLite's accumulated information and current guidance. ⚙️

It is generally preferable to use the documented recommended maintenance pattern rather than running ANALYZE indiscriminately after every application operation. 🧠

---

# 25. Database Page Splits — What Happens When an Index Page Fills? 📦

Imagine an index page has limited capacity. 📦

Now new keys are inserted. 🔢

Eventually, the page may not have enough space for another entry. 😵

SQLite may need to reorganise the B-Tree. 🌳

Conceptually:

```text
BEFORE INSERTION

+-------------------+
| 10 | 20 | 30 | 40 |
+-------------------+

Page becomes full.
       |
       v

REORGANISATION

      +---------+
      |   30    |
      +---------+
        /     \
       v       v

+---------+  +---------+
| 10 | 20 |  | 40 | 50 |
+---------+  +---------+
```

This is a conceptual split illustration, not an exact representation of SQLite's internal balancing algorithm. 🔬

Page splitting helps maintain the B-Tree structure as records are inserted. 🧠

It may involve additional page writes and storage work. ⚙️

---

# 26. Pager Architecture — The Bridge Between B-Trees and Files 📁

The SQLite Pager is a core part of SQLite's storage subsystem. 🧠

Its responsibilities include managing database pages and coordinating database-file access with transaction and journaling mechanisms. 🔬

Think of it as a page manager. 📦

```text
              VDBE
                |
                v
              B-TREE
                |
                v
              PAGER
                |
       +--------+--------+
       |        |        |
       v        v        v
     CACHE    JOURNAL   FILE I/O
       |        |        |
       +--------+--------+
                |
                v
          DATABASE FILE
```

This is a simplified conceptual view. 🧠

The Pager participates in:

- Reading database pages. 📖
- Writing modified pages. ✏️
- Managing cached pages. 🧠
- Coordinating locking and transaction behaviour. 🔐
- Supporting rollback-journal or WAL-based operation. 📦

We will explore journal modes, WAL and transaction internals in Module 05. 🚀

---

# 27. SQLite Cache — Why Repeated Reads Can Become Faster 🧠

Imagine your application repeatedly accesses the same database pages. 🔄

Reading from storage every time would create unnecessary work. ⚠️

SQLite uses a page cache to retain database pages in memory. 🧠

Conceptually:

```text
APPLICATION QUERY
       |
       v
   PAGER CACHE
       |
       +------+
       |      |
      HIT    MISS
       |      |
       v      v
   Use RAM  Read from
            database
            file
```

A cache hit means the required page is already available in the cache. 🎯

A cache miss means SQLite must obtain the page from its underlying storage path. 📦

Caching can improve performance, but the actual result depends on workload, memory availability, cache configuration and operating-system behaviour. 🔬

---

# 28. SQLite PRAGMAs — Inspecting and Configuring Database Behaviour ⚙️

PRAGMA statements are SQLite-specific commands used to inspect or configure various database behaviours. 🧠

They are particularly useful during engineering investigations. 🔬

## 28.1 Inspect page size

```sql
PRAGMA page_size;
```

## 28.2 Inspect database page count

```sql
PRAGMA page_count;
```

## 28.3 Inspect freelist page count

```sql
PRAGMA freelist_count;
```

These values help investigate database-file organisation and unused pages. 📦

## 28.4 Inspect journal mode

```sql
PRAGMA journal_mode;
```

## 28.5 Inspect foreign-key enforcement

```sql
PRAGMA foreign_keys;
```

## 28.6 Enable foreign-key enforcement

```sql
PRAGMA foreign_keys = ON;
```

This must be enabled for each connection that needs foreign-key enforcement. 🔐

## 28.7 Inspect cache size

```sql
PRAGMA cache_size;
```

## 28.8 Inspect automatic indexing

```sql
PRAGMA automatic_index;
```

SQLite can create transient automatic indexes for selected query plans when useful. 🧠

These are not necessarily persistent user-created indexes. ⚙️

### Important warning ⚠️

PRAGMAs do not all behave the same way. 🧠

Some settings are connection-specific, some affect the database file, and some have restrictions depending on transaction state. 🔬

Always consult the documentation for the particular PRAGMA and SQLite version before changing production settings. 🛡️

---

# 29. Automatic Indexing — SQLite Can Sometimes Build a Temporary Index 🤖

Imagine a query needs to join two tables, but no useful persistent index exists. 🔍

SQLite may decide that constructing a transient automatic index is cheaper than repeatedly scanning a table. 🧠

Example:

```sql
SELECT *
FROM students AS s
JOIN enrolments AS e
ON s.student_id = e.student_id;
```

The planner may create an automatic index for a suitable join strategy. ⚙️

A query plan can show something similar to:

```text
SEARCH e USING AUTOMATIC COVERING INDEX
```

The exact plan depends on schema, data and version. 🔬

Automatic indexes are useful, but repeated automatic-index creation may indicate that a persistent index deserves investigation. 🧠

Do not immediately create an index just because one appears in a plan; first understand the workload and maintenance cost. ⚖️

---

# 30. EXPLAIN vs EXPLAIN QUERY PLAN 🔬

These commands provide different levels of insight. 🧠

## EXPLAIN QUERY PLAN

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE student_id = 101;
```

Provides a high-level description of the query strategy. 🔍

## EXPLAIN

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

Displays lower-level VDBE bytecode instructions. ⚙️

### Comparison

| Command | Main purpose |
|---|---|
| EXPLAIN QUERY PLAN | Understand high-level access strategy |
| EXPLAIN | Inspect generated VDBE instructions |

For ordinary query investigation, start with EXPLAIN QUERY PLAN. 🧠

Use EXPLAIN when you need deeper implementation-level information. 🔬

---

# 31. Practical Lab 01 — Build a Search Performance Observatory 🔬

Now let's create an experiment. 🚀

Create a database:

```bash
sqlite3 query_lab.db
```

Create a table:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks INTEGER
);
```

Insert sample data:

```sql
WITH RECURSIVE numbers(x) AS (
    SELECT 1

    UNION ALL

    SELECT x + 1
    FROM numbers
    WHERE x < 10000
)
INSERT INTO students (
    student_id,
    name,
    department,
    marks
)
SELECT
    x,
    'Student_' || x,
    CASE
        WHEN x % 3 = 0 THEN 'CSE'
        WHEN x % 3 = 1 THEN 'IT'
        ELSE 'ECE'
    END,
    x % 101
FROM numbers;
```

This creates 10,000 illustrative student records. 📚

## Experiment A — Before indexing

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

Record the plan. 📝

## Experiment B — Create an index

```sql
CREATE INDEX idx_department
ON students(department);
```

Execute again:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

Observe whether the plan changes. 🔍

## Experiment C — Test a highly selective query

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE student_id = 5000;
```

Observe how SQLite uses the INTEGER PRIMARY KEY lookup. 🔑

## Experiment D — Test ordering

```sql
EXPLAIN QUERY PLAN
SELECT student_id, name
FROM students
ORDER BY name;
```

Create an index:

```sql
CREATE INDEX idx_name
ON students(name);
```

Execute the plan again. 🔬

### Record your observations

| Experiment | Index present? | Observed plan | Explanation |
|---|---|---|---|
| Department filter | No | Your result | Your explanation |
| Department filter | Yes | Your result | Your explanation |
| Primary-key lookup | Primary key | Your result | Your explanation |
| Name ordering | No | Your result | Your explanation |
| Name ordering | Yes | Your result | Your explanation |

Do not assume the planner must choose an index in every experiment. 🧠

If it does not, investigate selectivity, statistics, SQLite version and query shape. 🔬

---

# 32. Practical Lab 02 — Composite Index Investigation 🧩

Create:

```sql
CREATE INDEX idx_department_marks
ON students(department, marks);
```

Now inspect:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

Then:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE'
AND marks > 80;
```

Then:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE marks > 80;
```

Compare the three plans. 🔍

### Questions

1. Which queries can benefit from the composite index? 🧠
2. Why does the leading column matter? 🔑
3. Does the existence of an index guarantee that it will be selected? 🤔
4. What happens if the index is removed? 🔬

---

# 33. Practical Lab 03 — Covering Index Investigation 🎯

Create:

```sql
CREATE INDEX idx_department_name
ON students(department, name);
```

Run:

```sql
EXPLAIN QUERY PLAN
SELECT department, name
FROM students
WHERE department = 'CSE';
```

Investigate whether the plan indicates a covering index. 🔍

Now run:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

Compare the two plans. 🧠

### What should you understand?

A covering index can avoid additional table lookups when it contains all the information required by the query. 🚀

However, making every index extremely wide can increase storage and write costs. ⚖️

---

# 34. Practical Lab 04 — Rowid vs WITHOUT ROWID 🔑

Create an ordinary rowid table:

```sql
CREATE TABLE ordinary_users (
    user_id INTEGER PRIMARY KEY,
    username TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO ordinary_users
VALUES (101, 'aman');
```

Inspect:

```sql
SELECT
    rowid,
    user_id,
    username
FROM ordinary_users;
```

Now create:

```sql
CREATE TABLE compact_users (
    username TEXT PRIMARY KEY,
    display_name TEXT NOT NULL
) WITHOUT ROWID;
```

Inspect the schema:

```sql
PRAGMA table_info('compact_users');
```

Try accessing rowid:

```sql
SELECT rowid
FROM compact_users;
```

It will not behave like an ordinary rowid table because WITHOUT ROWID tables do not have that hidden rowid. 🔬

---

# 35. Practical Lab 05 — Inspect Database Pages 📦

Run:

```sql
PRAGMA page_size;
```

Then:

```sql
PRAGMA page_count;
```

Then:

```sql
PRAGMA freelist_count;
```

You can estimate the logical database page allocation using:

```text
Page Size × Page Count
```

For example, if:

```text
Page Size  = 4096 bytes
Page Count = 100
```

Then:

```text
4096 × 100 = 409600 bytes
```

This is an estimate of the database's page allocation, not necessarily the exact filesystem size of every related database file. ⚠️

WAL and shared-memory files, filesystem allocation and other details must be considered separately. 🔬

---

# 36. Query Optimisation Mistakes — The Things That Fool Beginners 🚨

## Mistake 1 — Creating an index on every column

More indexes can increase write cost, storage and maintenance. ⚠️

Create indexes based on actual query patterns. 🎯

## Mistake 2 — Assuming SCAN means a bad plan

A scan can be optimal for a small table or a query retrieving a large portion of the data. 🧠

## Mistake 3 — Assuming SEARCH always means a fast query

An index lookup can still retrieve many rows or cause expensive table accesses. 🔬

## Mistake 4 — Ignoring composite-index order

An index on:

```sql
(department, marks)
```

is not equivalent to:

```sql
(marks, department)
```

The key ordering is different. ⚠️

## Mistake 5 — Ignoring statistics

Outdated or missing statistics can affect planner decisions. 📊

## Mistake 6 — Benchmarking with tiny datasets only

A query that looks fast with 20 records may behave very differently with 10 lakh records. 😵

## Mistake 7 — Trusting one execution-plan output forever

Planner output and decisions can change across SQLite versions, data distributions and statistics. 🔬

## Mistake 8 — Ignoring index maintenance

Indexes are updated as relevant records are inserted, modified and deleted. 🔄

## Mistake 9 — Optimising without measuring

Never claim that an index improved performance without an actual controlled comparison. 🧠

## Mistake 10 — Confusing query plan with actual runtime

EXPLAIN QUERY PLAN describes a strategy; it does not by itself provide a complete runtime measurement. ⚠️

---

# 37. Industry Case Study — DHritii Companion OS Database Search 🧠

Let's connect these concepts with a real engineering problem. 🚀

Imagine DHritii Companion OS stores local application data in SQLite. 📱

Potential local data domains include:

- User preferences.
- Device-local conversation metadata.
- Offline task queue.
- Learning progress.
- Cached course metadata.
- Local activity history.

Suppose the application stores local tasks:

```sql
CREATE TABLE local_tasks (
    task_id INTEGER PRIMARY KEY,
    user_id TEXT NOT NULL,
    status TEXT NOT NULL,
    created_at INTEGER NOT NULL,
    title TEXT NOT NULL
);
```

A common query might be:

```sql
SELECT task_id, title, created_at
FROM local_tasks
WHERE user_id = ?
AND status = ?
ORDER BY created_at DESC
LIMIT 20;
```

## 37.1 Identify the workload

The application frequently:

1. Filters tasks by user. 👤
2. Filters tasks by status. 🔍
3. Sorts by creation time. 🕒
4. Retrieves only a limited number of rows. 🎯

## 37.2 Propose a candidate index

```sql
CREATE INDEX idx_local_tasks_user_status_created
ON local_tasks(
    user_id,
    status,
    created_at DESC
);
```

This index may help the filter and ordering pattern. 🚀

## 37.3 Validate the plan

```sql
EXPLAIN QUERY PLAN
SELECT task_id, title, created_at
FROM local_tasks
WHERE user_id = 'user-101'
AND status = 'pending'
ORDER BY created_at DESC
LIMIT 20;
```

Inspect the output. 🔬

## 37.4 Evaluate trade-offs

Questions to investigate:

- Does the planner use the candidate index? 🔍
- Does the index reduce sorting work? 📊
- How many records are retrieved? 🎯
- What is the index storage overhead? 📦
- How does inserting new tasks change? ✏️
- Is this query frequent enough to justify the index? 🤔

## 37.5 Architectural lesson

SQLite can be useful for local-first application state and offline functionality. 📱

But central, multi-user shared data may need a server-side database architecture depending on concurrency, availability and distribution requirements. 🌐

The correct choice depends on the workload rather than the popularity of a database product. 🧠

---

# 38. AKTU Examination Preparation 🎓

## Important short-answer questions

1. Define a query execution plan. 🧠
2. What is a database index? 🔍
3. Define B-Tree. 🌳
4. What is a database page? 📦
5. Define rowid in SQLite. 🔑
6. What is an INTEGER PRIMARY KEY in SQLite? 🧩
7. What is a WITHOUT ROWID table? 📚
8. Differentiate table B-Tree and index B-Tree. 🔬
9. What is a covering index? 🎯
10. Define composite index. 🧠
11. What is a partial index? 🔍
12. Explain EXPLAIN QUERY PLAN. 📊
13. Differentiate SCAN and SEARCH. ⚙️
14. What is selectivity? 🎯
15. What is ANALYZE? 📚

## Important long-answer questions

1. Explain SQLite query-processing architecture with a diagram. ⚙️
2. Explain the working of B-Trees in SQLite. 🌳
3. Explain the difference between table B-Trees and index B-Trees. 📦
4. Explain rowid and INTEGER PRIMARY KEY behaviour. 🔑
5. Explain WITHOUT ROWID tables with examples. 🧩
6. Explain different index types supported by SQLite. 🔍
7. Explain composite indexes and the leftmost-prefix principle. 🎯
8. Explain query planning and query optimisation. 🧠
9. Explain EXPLAIN and EXPLAIN QUERY PLAN. 🔬
10. Explain database pages and the Pager architecture. 📚

---

# 39. GATE-Oriented Practice 🧠

## Question 1 — SQLite rowid

Which declaration creates a rowid alias in an ordinary SQLite rowid table? 🤔

A. `INT PRIMARY KEY`  
B. `INTEGER PRIMARY KEY`  
C. `BIGINT PRIMARY KEY`  
D. `TEXT PRIMARY KEY`

**Answer: B — INTEGER PRIMARY KEY** 🎯

## Question 2 — Composite index

Given:

```sql
CREATE INDEX idx_ab
ON test_table(A, B);
```

Which query is most directly aligned with the leading index column? 🤔

A.

```sql
WHERE B = 10
```

B.

```sql
WHERE A = 10
```

C.

```sql
WHERE C = 10
```

D.

```sql
WHERE D = 10
```

**Answer: B** 🎯

## Question 3 — Covering index

A covering index is one that:

A. Stores every database table.  
B. Contains all information required by a particular query.  
C. Prevents all table scans.  
D. Automatically duplicates the database.

**Answer: B** 🎯

## Question 4 — Query planning

Which command provides a high-level description of SQLite's query strategy? 🤔

A. `PRAGMA page_size`  
B. `EXPLAIN QUERY PLAN`  
C. `DROP INDEX`  
D. `VACUUM`

**Answer: B** 🎯

## Question 5 — Index trade-off

Which statement is correct? 🧠

A. Every index makes every query faster.  
B. Indexes have no storage cost.  
C. Indexes can improve reads but increase write and storage costs.  
D. Indexes eliminate the need for database pages.

**Answer: C** 🎯

---

# 40. Mastery Checklist 🏆

## Query processing

- [ ] Explain SQL parsing.
- [ ] Understand semantic resolution.
- [ ] Explain query planning.
- [ ] Understand code generation.
- [ ] Explain VDBE.
- [ ] Understand result delivery.

## Database storage structures

- [ ] Explain database pages.
- [ ] Understand B-Tree pages.
- [ ] Identify page headers and cell pointers.
- [ ] Explain table B-Trees.
- [ ] Explain index B-Trees.
- [ ] Understand page splitting conceptually.
- [ ] Understand Pager responsibilities.
- [ ] Understand page caching.

## Index engineering

- [ ] Create single-column indexes.
- [ ] Create composite indexes.
- [ ] Understand unique indexes.
- [ ] Understand partial indexes.
- [ ] Understand expression indexes.
- [ ] Understand covering indexes.
- [ ] Explain index trade-offs.
- [ ] Understand leftmost-prefix behaviour.

## SQLite-specific architecture

- [ ] Explain rowid.
- [ ] Explain INTEGER PRIMARY KEY.
- [ ] Understand WITHOUT ROWID.
- [ ] Inspect indexes using PRAGMA.
- [ ] Inspect page information.
- [ ] Understand automatic indexes.

## Query optimisation

- [ ] Read EXPLAIN QUERY PLAN.
- [ ] Understand SCAN and SEARCH.
- [ ] Understand selectivity.
- [ ] Understand cardinality estimates.
- [ ] Understand ANALYZE.
- [ ] Understand PRAGMA optimize.
- [ ] Investigate join plans.
- [ ] Compare indexed and non-indexed plans.

## Practical evidence

- [ ] Complete all five labs.
- [ ] Record actual execution-plan output.
- [ ] Compare query behaviour before and after indexing.
- [ ] Document index trade-offs.
- [ ] Analyse a realistic application query.
- [ ] Explain why a particular plan is selected.

---

# 41. Final Engineering Challenge — SQLite Query Observatory 🔬

Now combine the module into a small engineering investigation. 🚀

## Project name

**SQLite Query Observatory** 🔍

## Objective

Build a small environment that demonstrates how SQLite chooses query execution strategies. 🧠

## Required components

```text
sqlite-query-observatory/
|
+-- database/
|   +-- query_lab.db
|
+-- sql/
|   +-- schema.sql
|   +-- indexes.sql
|   +-- queries.sql
|
+-- experiments/
|   +-- full-scan.md
|   +-- index-lookup.md
|   +-- composite-index.md
|   +-- covering-index.md
|   +-- rowid-experiment.md
|
+-- src/
|   +-- run_queries.py
|
+-- docs/
|   +-- architecture.md
|   +-- performance-analysis.md
|
+-- README.md
```

## Required experiments

1. Compare table scan and index search. 🔍
2. Investigate composite indexes. 🧩
3. Investigate covering indexes. 🎯
4. Compare rowid and WITHOUT ROWID tables. 🔑
5. Inspect page information. 📦
6. Analyse query plans. 🧠
7. Investigate sorting with and without suitable indexes. 🔽
8. Record actual performance measurements. 📊

## Final report

Your report must explain:

- What query was tested? 🧠
- What was the initial schema? 📚
- Which indexes existed? 🔍
- What execution plan was observed? ⚙️
- What changed after indexing? 🔄
- What trade-offs appeared? ⚖️
- What did the experiment teach you? 🎓

Do not invent performance numbers or claim an improvement without measurements. 🔬

---

# 42. Knowledge Bridge — Module 05 🌉

We have now explored how SQLite processes queries, organises B-Tree structures and uses indexes to locate information. 🌳

But there is still one major mystery. 🤔

What happens when a record is inserted into SQLite? ✏️

How does SQLite modify database pages? 📦

What happens if the application crashes during a write? 💥

How does SQLite protect committed data? 🔐

What is a rollback journal? 📒

What is Write-Ahead Logging? 🧠

How can multiple readers work while writes are happening? 👥

These questions take us deeper into SQLite's storage engine and transaction architecture. 🔬

## Next Module 🚀

**SQLite L1 — Module 05: Storage Engine, B-Tree Internals, Transactions and Concurrency Foundations** 🐍

We will investigate:

- SQLite storage architecture.
- Database file format.
- B-Tree record internals.
- Database pages and overflow pages.
- Rollback-journal mode.
- WAL mode.
- Transaction processing.
- ACID properties.
- Locking and concurrency.
- Crash recovery.
- Durability and synchronization.
- Practical storage and transaction experiments.

---

# Final Thought ❤️

An SQL query may look like one simple line of text, but underneath it, an entire engineering system is working. 🧠

The parser understands your instructions, the planner chooses a strategy, the VDBE executes instructions, B-Trees organise records and the Pager manages database pages. ⚙️

**A database engineer does not merely ask whether a query works; they ask why it works, how it executes and what it costs.** 🚀

Aur haan, ab tum database ke andar ke engine room tak pahunch gaye ho. 😂🔧
