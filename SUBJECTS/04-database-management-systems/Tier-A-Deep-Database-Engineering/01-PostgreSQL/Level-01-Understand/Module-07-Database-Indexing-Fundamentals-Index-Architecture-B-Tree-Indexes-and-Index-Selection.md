# PostgreSQL L1 — Module 07: Database Indexing Fundamentals, Index Architecture, B-Tree Indexes and Index Selection 🔍

> **Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Module:** 07  
> **Previous module:** Relational Algebra, Query Equivalence, Logical Optimisation and Query Transformation  
> **Next module:** PostgreSQL Index Types and Advanced Index Design

---

# 🎯 1. Learning Mission — Become a Database Search Engineer

Imagine that your university has 10 lakh student records. 🏫

One morning, someone asks:

"Find the student whose university roll number is `2301640100123`."

Your database has two possible approaches. 🤔

**Approach A — Check every student record**

1. Open the first record.
2. Check its roll number.
3. If it does not match, move to the next record.
4. Repeat until the required student is found or all records have been checked.

**Approach B — Use an index**

1. Look up the roll number in a specially organised search structure.
2. Follow the appropriate search path.
3. Locate the corresponding table record.

Which approach sounds faster? 😎

Obviously, Approach B is usually much more efficient for selective searches. ⚡

The data structure that makes this possible is called a **database index**.

By the end of this module, you should understand:

- What an index actually is.
- Why scanning an entire table can be expensive.
- How PostgreSQL stores table data and index data.
- How a B-Tree index works internally.
- How PostgreSQL finds and uses an index.
- What composite, partial, expression and covering indexes are.
- Why indexes sometimes make queries slower instead of faster.
- How to inspect, create, measure and evaluate indexes.

**Our engineering objective:** Do not merely learn `CREATE INDEX`; understand when an index is useful, why it is useful, and when creating one is a bad decision. 🧠

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Before learning something new, let's connect our previous knowledge. 🔗

| Previous module | What we learned | Connection to indexing |
|---|---|---|
| Module 02 | Relational design and keys | Keys frequently need efficient lookup structures |
| Module 03 | Data types and type system | Index behaviour depends on data types and operators |
| Module 04 | PostgreSQL server architecture | Indexes are stored and accessed through PostgreSQL's storage system |
| Module 05 | SQL execution pipeline | The planner decides whether an index is useful |
| Module 06 | Relational algebra and query transformations | Filtering and joining determine which data access paths may help |

Remember this query from Module 05:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 1050;
```

PostgreSQL might choose:

```text
Seq Scan on students
  Filter: (student_id = 1050)
```

Or it might choose:

```text
Index Scan using students_student_id_idx on students
  Index Cond: (student_id = 1050)
```

These are two different strategies for retrieving data. 🔍

- `Seq Scan` means PostgreSQL scans the table's rows sequentially.
- `Index Scan` means PostgreSQL uses an index to locate matching rows.

**Important:** An index does not automatically guarantee an index scan; PostgreSQL's query planner chooses the execution strategy it estimates to be cheapest. ⚖️

---

# 🧩 3. What Is a Database Index?

## 3.1 The Library Analogy 📚

Imagine a library containing 100,000 books. 🏛️

Without a catalogue, finding a particular book might require checking every shelf.

Now imagine that the library maintains a catalogue:

| Book title | Author | Shelf |
|---|---|---|
| Database System Concepts | Silberschatz | A-12 |
| Operating System Concepts | Silberschatz | B-08 |
| Computer Networks | Tanenbaum | C-04 |
| Clean Code | Robert Martin | D-11 |

You search for a title in the catalogue and receive its shelf location.

You do not need to inspect every book in the library. 😌

A database index performs a similar job.

**Definition:** A database index is an auxiliary data structure maintained by a database system to accelerate data retrieval by providing an organised access path to rows.

Let's visualise the relationship. 🎨

```text
                  DATABASE
                     |
          +----------+----------+
          |                     |
          v                     v
     TABLE DATA             INDEX DATA
     (Heap Table)            (B-Tree)
          |                     |
          |                Search Key
          |                     |
          |                Row Location
          |                     |
          +----------<----------+
                  |
                  v
             Matching Row
```

An index generally contains:

1. Indexed search values.
2. Information that allows PostgreSQL to locate the corresponding table rows.

An index is not a second complete copy of the table in the ordinary sense; it is a separate access structure containing indexed information. 📌

## 3.2 What an Index Is Not

Let's remove some common misconceptions. 🧹

| Misconception | Correct understanding |
|---|---|
| An index replaces the table | The table still stores its actual rows |
| Every query uses an index | The planner may choose another access path |
| More indexes always mean better performance | Every additional index has maintenance costs |
| An index makes every operation faster | Reads may improve while writes become more expensive |
| An index stores the entire database | An index stores selected indexed information and associated references or included values |

---

# 🏗️ 4. How PostgreSQL Stores Table Data

To understand indexes, first understand where the actual table rows live. 🧠

## 4.1 The Heap Table

PostgreSQL normally stores ordinary table rows in a structure called a **heap**.

Here, heap does not mean the heap data structure used in algorithms and data structures. 😄

It is a storage organisation for table tuples.

Consider this table:

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT,
    city TEXT,
    age INTEGER
);
```

Insert some data:

```sql
INSERT INTO students
VALUES
(101, 'Aman', 'Lucknow', 20),
(102, 'Riya', 'Delhi', 19),
(103, 'Rahul', 'Lucknow', 21),
(104, 'Neha', 'Jaipur', 20);
```

Conceptually, the table contains:

```text
STUDENTS TABLE
+------------+--------+---------+-----+
| student_id | name   | city    | age |
+------------+--------+---------+-----+
| 101        | Aman   | Lucknow | 20  |
| 102        | Riya   | Delhi   | 19  |
| 103        | Rahul  | Lucknow | 21  |
| 104        | Neha   | Jaipur  | 20  |
+------------+--------+---------+-----+
```

PostgreSQL organises physical table storage into pages, which contain tuple data and page-management information. 📦

### What is a page?

A page is a fixed-size unit of PostgreSQL storage.

The default PostgreSQL build commonly uses an 8 KB page size, although this is a build-time property rather than a universal rule. 📄

Conceptually:

```text
HEAP TABLE
|
+-- Page 0
|   +-- Tuple A
|   +-- Tuple B
|   +-- Tuple C
|
+-- Page 1
|   +-- Tuple D
|   +-- Tuple E
|   +-- Tuple F
|
+-- Page 2
    +-- Tuple G
    +-- Tuple H
```

A tuple is PostgreSQL's internal representation of a row version.

PostgreSQL uses Multi-Version Concurrency Control (MVCC), so a logical row can have multiple physical tuple versions over time. 🔄

This becomes important when understanding what an index points to.

## 4.2 What Is a TID?

A **TID**, or tuple identifier, identifies a tuple's physical location in a PostgreSQL table relation.

It consists conceptually of:

- Block number.
- Offset number within that block.

For example:

```text
TID = (Block 12, Offset 4)
```

This means that a tuple version is located in block 12, at item position 4.

PostgreSQL exposes a related system column named `ctid`. 🔍

You can inspect it:

```sql
SELECT
    student_id,
    name,
    ctid
FROM students;
```

Example output could look like:

```text
 student_id | name  | ctid
------------+-------+-------
 101        | Aman  | (0,1)
 102        | Riya  | (0,2)
 103        | Rahul | (0,3)
 104        | Neha  | (0,4)
```

**Important:** The exact values depend on the physical table layout and are not guaranteed to match this example.

### Is CTID a permanent row identifier?

No. ❌

An update can create a new tuple version, and table-rewriting operations such as `VACUUM FULL` can change physical locations.

Therefore:

- Do not use `ctid` as an application's permanent identifier.
- Do not assume a tuple stays at the same physical location.
- Use a proper primary key for logical row identity.

---

# 🌳 5. How a B-Tree Index Works

Now comes the main event. 🎬

PostgreSQL uses B-Tree as its default index access method when you execute an ordinary `CREATE INDEX` without specifying another method.

A B-Tree is a balanced search tree designed to organise values efficiently.

It is not the same thing as a binary search tree. ⚠️

## 5.1 First Understand the Search Problem

Imagine these 16 student IDs:

```text
5, 10, 15, 20, 25, 30, 35, 40,
45, 50, 55, 60, 65, 70, 75, 80
```

You want to find student ID `65`.

Searching randomly through all values could require examining many entries.

Instead, arrange the values into a search tree.

## 5.2 The B-Tree Structure

A simplified conceptual B-Tree can look like this:

```text
                      [40]
                     /    \
                    /      \
              [20, 30]    [50, 60, 70]
               /   |  \      /   |   |   \
              /    |   \    /    |   |    \
          [5,10] [25] [35] [45] [55] [65] [75,80]
```

This is an educational illustration, not an exact PostgreSQL page layout.

Let's understand its three major components. 🧠

### 1. Root Page

The root is the starting point of the search tree.

It contains separator keys that help direct searches towards the correct child page.

### 2. Internal Pages

Internal pages guide the search towards the correct branch.

They contain keys and references to child pages.

### 3. Leaf Pages

Leaf pages contain the indexed key entries and references to the corresponding table tuples.

PostgreSQL's B-Tree implementation also maintains sibling-page links to support efficient traversal and concurrency.

## 5.3 Searching for 65 — Step by Step

Suppose the root contains:

```text
[40]
```

You need `65`.

**Step 1:** Compare 65 with 40.

```text
65 > 40
```

Move to the right child.

**Step 2:** Suppose the next page contains:

```text
[50, 60, 70]
```

The value 65 belongs between 60 and 70.

Move into the appropriate child page.

**Step 3:** Reach the relevant leaf page and locate the matching index entry.

**Step 4:** Use its tuple reference to locate the corresponding table tuple.

```text
SEARCH VALUE: 65
       |
       v
    ROOT [40]
       |
       | 65 > 40
       v
 INTERNAL PAGE
  [50, 60, 70]
       |
       | 60 < 65 < 70
       v
   LEAF PAGE
       |
       v
  MATCHING INDEX ENTRY
       |
       v
    TABLE TUPLE
```

Congratulations! 🎉

You just understood the basic idea behind an indexed lookup.

## 5.4 Why Is a B-Tree Balanced?

A search tree becomes inefficient if it grows into a long, narrow chain.

Consider this bad structure:

```text
10
 |
 20
   |
   30
     |
     40
       |
       50
```

This behaves much like a linked list.

A balanced tree keeps the paths from the root to the leaves at approximately equal depth.

That makes searches predictable and efficient. ⚡

## 5.5 Time Complexity Intuition

For a balanced search tree, the conceptual search complexity is:

\[
O(\log n)
\]

Where:

- \(n\) = number of indexed entries.
- \(\log n\) = logarithmic growth in search steps.

Compare:

| Number of entries | Linear search growth | Logarithmic growth |
|---:|---:|---:|
| 100 | 100 | About 7 |
| 1,000 | 1,000 | About 10 |
| 10,000 | 10,000 | About 14 |
| 100,000 | 100,000 | About 17 |
| 1,000,000 | 1,000,000 | About 20 |

These are illustrative operation counts, not measured PostgreSQL page reads or execution times.

**Important engineering distinction:** Database performance depends on page accesses, caching, tuple visibility, selectivity, CPU work, storage, and query execution—not just asymptotic complexity. 🧠

## 5.6 How Does a B-Tree Grow?

What happens when a leaf page becomes full? 🤔

PostgreSQL's B-Tree implementation can split a page to make room for additional entries.

Conceptually:

```text
BEFORE SPLIT

       [40]
      /    \
 [10,20,30] [50,60,70,80]


AFTER SPLIT — SIMPLIFIED ILLUSTRATION

         [40,70]
        /   |   \
 [10,20,30] [50,60] [70,80]
```

This illustration shows the idea of dividing entries and updating the tree structure; it is not a literal description of every PostgreSQL split operation.

B-Tree page splits, page deletion, deduplication, and concurrency control are deeper implementation topics that we will explore later. 🔬

---

# ⚡ 6. Creating Your First PostgreSQL Index

Let's stop being spectators and create one. 😎

First, create a table:

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT,
    city TEXT,
    age INTEGER
);
```

Create an index:

```sql
CREATE INDEX idx_students_student_id
ON students(student_id);
```

The general syntax is:

```sql
CREATE INDEX index_name
ON table_name(column_name);
```

We have created a B-Tree index because B-Tree is the default index method.

You can explicitly specify it:

```sql
CREATE INDEX idx_students_student_id
ON students
USING BTREE(student_id);
```

Both statements create a B-Tree index.

## 6.1 Search Using the Indexed Column

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

PostgreSQL can consider the index as an access path for this query.

Inspect the execution plan:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

For actual execution measurements:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE student_id = 101;
```

Remember the distinction from Module 05:

- `EXPLAIN` displays the estimated execution plan.
- `EXPLAIN ANALYZE` executes the statement and reports actual execution information.

---

# 🔎 7. What Can a B-Tree Index Search Efficiently?

A PostgreSQL B-Tree index supports many common comparison operations.

Consider:

```sql
CREATE INDEX idx_students_age
ON students(age);
```

### Equality

```sql
SELECT *
FROM students
WHERE age = 20;
```

### Greater than

```sql
SELECT *
FROM students
WHERE age > 18;
```

### Less than

```sql
SELECT *
FROM students
WHERE age < 25;
```

### BETWEEN

```sql
SELECT *
FROM students
WHERE age BETWEEN 18 AND 22;
```

### Ordering

```sql
SELECT *
FROM students
ORDER BY age;
```

A B-Tree can support ordered retrieval, which may help PostgreSQL avoid an explicit sorting step in suitable plans.

### Important concept: Selectivity

Selectivity describes how effectively a condition narrows down the rows being considered.

Suppose a table contains 100,000 students.

**Query A:**

```sql
SELECT *
FROM students
WHERE student_id = 1001;
```

If only one row matches, the condition is highly selective.

**Query B:**

```sql
SELECT *
FROM students
WHERE city = 'Lucknow';
```

If 70,000 rows match, the condition is much less selective.

An index is often more attractive when it can narrow down the search to a small number of rows.

However, selectivity is not the only factor; table size, physical layout, caching, row width, and planner estimates also matter. ⚖️

---

# 🗝️ 8. Primary Keys, Unique Constraints and Unique Indexes

These concepts are related, but they are not identical.

## 8.1 Primary Key

A primary key uniquely identifies a row in a table.

Example:

```sql
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username TEXT
);
```

PostgreSQL automatically creates a unique B-Tree index to enforce the primary key when no suitable index already exists.

A primary key also requires its columns to be `NOT NULL`.

## 8.2 Unique Constraint

A unique constraint ensures that values do not violate the defined uniqueness rule.

```sql
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    email TEXT UNIQUE
);
```

PostgreSQL normally implements a unique constraint using a unique B-Tree index.

## 8.3 Unique Index

You can also create a unique index directly:

```sql
CREATE UNIQUE INDEX idx_users_email
ON users(email);
```

This prevents duplicate indexed values under the index's uniqueness rules.

### Are a unique constraint and unique index the same?

No, although they are closely related.

| Feature | Unique constraint | Unique index |
|---|---|---|
| Purpose | Expresses a data-integrity rule | Provides uniqueness and an index access path |
| Implementation | Enforced using an index | Is itself an index |
| Schema meaning | Declares uniqueness as a constraint | Declares uniqueness as an index property |
| Additional index options | More limited | Supports index-specific features |

### What about NULL?

PostgreSQL's default unique-index behaviour generally allows multiple NULL values because NULL values are treated as distinct for ordinary uniqueness checks.

For example:

```sql
CREATE TABLE example_users (
    email TEXT UNIQUE
);
```

Multiple rows with NULL email values can be allowed.

On supported PostgreSQL versions, you can use:

```sql
CREATE TABLE example_users (
    email TEXT UNIQUE NULLS NOT DISTINCT
);
```

This changes the uniqueness treatment of NULL values.

Remember: NULL semantics are not the same as ordinary equality comparisons. 🧠

---

# 🧱 9. Composite Indexes — One Index, Multiple Columns

Now let's solve a more realistic problem. 🚀

Imagine an e-commerce application with millions of orders.

Users frequently search orders using:

- Customer ID.
- Order date.

Example query:

```sql
SELECT *
FROM orders
WHERE customer_id = 105
AND order_date >= DATE '2026-01-01';
```

One possible index is:

```sql
CREATE INDEX idx_orders_customer_date
ON orders(customer_id, order_date);
```

This is called a **composite index**, also known as a multicolumn index.

It indexes multiple columns together.

## 9.1 Visualise the Index

Imagine that the index entries are organised conceptually by:

```text
(customer_id, order_date)
```

Example:

```text
(101, 2026-01-01)
(101, 2026-02-01)
(101, 2026-03-01)
(102, 2026-01-05)
(102, 2026-02-10)
(103, 2026-01-12)
(103, 2026-04-15)
```

The first column determines the primary ordering, and the second column orders entries within matching first-column values.

## 9.2 The Leftmost-Column Principle

For a B-Tree index on:

```sql
(customer_id, order_date)
```

These queries are natural candidates:

**Query A — First column only**

```sql
SELECT *
FROM orders
WHERE customer_id = 105;
```

**Query B — First and second columns**

```sql
SELECT *
FROM orders
WHERE customer_id = 105
AND order_date >= DATE '2026-01-01';
```

**Query C — First column plus date range**

```sql
SELECT *
FROM orders
WHERE customer_id = 105
AND order_date BETWEEN DATE '2026-01-01'
                   AND DATE '2026-12-31';
```

But what about:

```sql
SELECT *
FROM orders
WHERE order_date = DATE '2026-01-01';
```

The index may not be an efficient direct access path for this query because its leading column is `customer_id`.

PostgreSQL versions with B-Tree skip-scan support can sometimes use a multicolumn index in certain situations even when a leading column is not constrained, depending on data distribution and planner costing.

Do not assume skip scan will always occur.

## 9.3 Does Column Order Matter?

Absolutely. 💡

Compare:

```sql
CREATE INDEX idx_orders_a
ON orders(customer_id, order_date);
```

And:

```sql
CREATE INDEX idx_orders_b
ON orders(order_date, customer_id);
```

These are not interchangeable.

The best order depends on:

- Common query patterns.
- Equality and range predicates.
- Data distribution.
- Sort requirements.
- Selectivity.
- Whether other queries need the leading column independently.

A useful starting heuristic is to place frequently constrained equality columns before range columns, but real workload testing must determine the final design.

**Engineering rule:** Design composite indexes around actual query patterns, not around a random preference for alphabetical column order. 😄

---

# 🎯 10. Partial Indexes — Index Only the Rows You Care About

Suppose a university system stores 500,000 student records.

Only 20,000 students are currently active.

Your application frequently executes:

```sql
SELECT *
FROM students
WHERE active = TRUE;
```

Creating a normal index on `active` is one possibility.

But perhaps the application primarily needs to locate active students.

A **partial index** stores index entries only for rows that satisfy a specified condition.

Example:

```sql
CREATE INDEX idx_active_students
ON students(student_id)
WHERE active = TRUE;
```

Visualise the difference. 🎨

```text
TABLE: 500,000 STUDENTS
|
+-- Active students:   20,000
|
+-- Inactive students: 480,000
          |
          v
    PARTIAL INDEX
          |
          v
    Only active rows
```

The partial index can be significantly smaller than an index covering every row.

### Example query

```sql
SELECT *
FROM students
WHERE active = TRUE
AND student_id = 1050;
```

The planner may use the partial index if it can establish that the query condition implies the index predicate.

### Important limitation

The query predicate must be compatible with the partial-index predicate.

For example, a query that asks for all students cannot safely use an index that contains only active students as its sole source of rows.

Parameterized conditions can also make predicate implication harder for the planner to establish in some situations.

**Industry use cases:**

- Active users.
- Unprocessed jobs.
- Pending payments.
- Unarchived records.
- Non-deleted records.
- Frequently queried subsets of large tables.

---

# 🧮 11. Expression Indexes — Index the Result of a Calculation

Imagine your application stores email addresses:

```text
AMAN@EXAMPLE.COM
aman@example.com
Aman@Example.Com
```

You want case-insensitive lookup.

A query might use:

```sql
SELECT *
FROM users
WHERE LOWER(email) = 'aman@example.com';
```

An ordinary index on `email` may not directly provide the desired access path for this expression.

You can create an expression index:

```sql
CREATE INDEX idx_users_lower_email
ON users(LOWER(email));
```

Now the index stores the result of the expression for each indexed row.

Visualise it:

```text
ORIGINAL EMAIL
       |
       v
LOWER(email)
       |
       v
NORMALISED SEARCH VALUE
       |
       v
EXPRESSION INDEX
```

The index can support queries using the corresponding expression.

### Another example

```sql
CREATE INDEX idx_products_lower_name
ON products(LOWER(product_name));
```

Query:

```sql
SELECT *
FROM products
WHERE LOWER(product_name) = 'laptop';
```

### Important technical requirement

Functions and operators used in index expressions must satisfy PostgreSQL's immutability requirements.

An immutable expression always produces the same result for the same input values, independent of external state.

Do not create an index over a volatile expression and expect PostgreSQL to maintain it as a normal expression index.

---

# 📦 12. Covering Indexes and the INCLUDE Clause

Suppose your application frequently runs:

```sql
SELECT student_id, name
FROM students
WHERE student_id = 101;
```

You have an index on `student_id`.

PostgreSQL may use the index to locate the row, then visit the heap to retrieve `name`.

Can we make the index contain the additional column needed by the query? 🤔

Yes.

PostgreSQL supports the `INCLUDE` clause.

```sql
CREATE INDEX idx_students_covering
ON students(student_id)
INCLUDE (name);
```

Here:

- `student_id` is the indexed search key.
- `name` is an included column.

The included column is stored in the index but is not part of the B-Tree search ordering.

## 12.1 Index-Only Scan

A suitable query may use an index-only scan:

```sql
EXPLAIN
SELECT student_id, name
FROM students
WHERE student_id = 101;
```

Conceptually:

```text
             QUERY
               |
               v
        INDEX-ONLY SCAN
               |
        +------+------+
        |             |
        v             v
   student_id       name
        |
        v
     RESULT
```

However, there is an important PostgreSQL-specific detail. ⚠️

PostgreSQL uses MVCC, so the database must determine whether tuple versions are visible to the current transaction.

The visibility map helps PostgreSQL decide whether it can avoid visiting the heap for visibility checks.

Therefore, an index-only scan does not guarantee zero heap fetches.

### When is INCLUDE useful?

- Queries that filter by one column and return a few additional columns.
- Read-heavy workloads.
- Carefully designed reporting queries.
- Cases where index-only scans are achievable.

### When can it be harmful?

Included columns increase index size.

Large included values can make indexes expensive to maintain and may exceed index tuple size limits.

Use INCLUDE deliberately, not as an excuse to copy half the table into every index. 😄

---

# 🧠 13. Other PostgreSQL Index Types — Preview

PostgreSQL supports several index access methods.

We will study them in detail in the next module.

For now, understand their broad purpose. 🔍

| Index type | Main idea | Typical use |
|---|---|---|
| B-Tree | Ordered search structure | Equality, ranges, sorting |
| Hash | Hash-based lookup | Equality comparisons |
| GIN | Inverted index | Arrays, JSONB, full-text search |
| GiST | Generalised search tree | Geometric and specialised data |
| SP-GiST | Space-partitioned search tree | Certain spatial and partitionable structures |
| BRIN | Block range summaries | Very large tables with physical correlation |

### Example: GIN

Imagine a document table:

```sql
CREATE TABLE documents (
    document_id BIGINT PRIMARY KEY,
    metadata JSONB
);
```

A GIN index may help with appropriate JSONB containment queries:

```sql
CREATE INDEX idx_documents_metadata
ON documents
USING GIN(metadata);
```

### Example: BRIN

Imagine a table containing billions of time-ordered sensor readings.

A BRIN index can summarise value ranges associated with groups of table blocks.

It can be useful when the indexed values correlate with physical row order.

We will explore the structures, operator classes, supported operators and trade-offs in Module 08.

---

# ⚖️ 14. Why Not Create Indexes on Every Column?

This is where beginner thinking becomes engineering thinking. 🧠

Suppose a table has 20 columns.

A beginner might suggest:

"Let's create 20 indexes so every query becomes faster!"

That sounds clever until the application starts receiving writes. 😅

## 14.1 Index Maintenance Costs

Consider this command:

```sql
INSERT INTO students
VALUES (105, 'Kabir', 'Delhi', 21);
```

PostgreSQL must maintain the table and every relevant index.

Conceptually:

```text
                 INSERT
                    |
          +---------+---------+
          |         |         |
          v         v         v
       HEAP      INDEX 1   INDEX 2
       TABLE     UPDATE    UPDATE
```

Similarly, updates and deletes can require index maintenance.

An index may also become larger, consume cache resources and require maintenance.

## 14.2 Index Trade-Offs

| Advantage | Cost |
|---|---|
| Faster selective lookups | Additional storage |
| Faster suitable range searches | Index maintenance |
| Can support ordered retrieval | More write work |
| Can enforce uniqueness | Additional update overhead |
| Can enable index-only scans | Visibility checks may still require heap access |
| Can improve selected joins | Poor index design can waste resources |

## 14.3 When an Index May Not Help

**Case 1 — Small table**

A sequential scan may be cheaper than traversing an index and visiting table rows.

**Case 2 — Low-selectivity query**

If a query returns a large proportion of a table, reading the table sequentially may be more efficient.

**Case 3 — Frequently updated column**

Maintaining an index on a heavily modified column adds write overhead.

**Case 4 — Unused index**

An index that serves no useful workload still consumes storage and maintenance resources.

**Case 5 — Wrong composite order**

An index may not efficiently support the query patterns for which it was created.

**Engineering rule:** An index should solve a demonstrated workload problem or enforce a deliberate integrity requirement. 🎯

---

# 🔬 15. Practical Engineering Lab — Build and Measure Indexes

Now we will build a controlled experiment.

The goal is not to memorise commands; the goal is to observe how PostgreSQL behaves. 🧪

## 15.1 Create a Separate Lab Schema

Use a separate schema so that this experiment does not interfere with your other work.

```sql
CREATE SCHEMA index_lab;

SET search_path TO index_lab, public;
```

Create a table:

```sql
CREATE TABLE students (
    student_id BIGINT,
    name TEXT,
    email TEXT,
    city TEXT,
    age INTEGER,
    active BOOLEAN,
    admission_date DATE
);
```

## 15.2 Generate Sample Data

We will generate 100,000 rows.

```sql
INSERT INTO students (
    student_id,
    name,
    email,
    city,
    age,
    active,
    admission_date
)
SELECT
    n,
    'Student ' || n,
    'student' || n || '@example.com',
    CASE
        WHEN n % 4 = 0 THEN 'Lucknow'
        WHEN n % 4 = 1 THEN 'Delhi'
        WHEN n % 4 = 2 THEN 'Jaipur'
        ELSE 'Kanpur'
    END,
    18 + (n % 10),
    n % 5 <> 0,
    DATE '2022-01-01' + (n % 1500)
FROM generate_series(1, 100000) AS n;
```

Update the table statistics:

```sql
ANALYZE students;
```

## 15.3 Observe the Table Without a Secondary Index

Run:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE student_id = 50000;
```

Because we have not created a secondary index on `student_id`, PostgreSQL will generally need to use a sequential scan for this query.

Observe:

- Scan type.
- Estimated rows.
- Actual rows.
- Planning time.
- Execution time.
- Shared buffer information.

Do not copy a random execution time from an example; your own result depends on your hardware, cache state and environment. 💻

## 15.4 Create an Index

```sql
CREATE INDEX idx_students_student_id
ON students(student_id);
```

Run:

```sql
ANALYZE students;
```

Execute the same query:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE student_id = 50000;
```

Compare the execution plans.

You may see an index scan or another suitable plan depending on the planner's cost estimates and current conditions.

## 15.5 Create a City Index

```sql
CREATE INDEX idx_students_city
ON students(city);
```

Run:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE city = 'Lucknow';
```

Think carefully about the result.

Approximately one quarter of the generated records belong to Lucknow.

The planner may decide that a sequential scan is cheaper than using the index and retrieving many table rows.

This is not a database failure. It is a cost-based decision. 😎

## 15.6 Create a Composite Index

```sql
CREATE INDEX idx_students_city_age
ON students(city, age);
```

Try:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE city = 'Lucknow'
AND age = 20;
```

Now try:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE age = 20;
```

Compare the plans and explain why the leading index column matters.

## 15.7 Create a Partial Index

```sql
CREATE INDEX idx_students_active
ON students(student_id)
WHERE active = TRUE;
```

Try:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE active = TRUE
AND student_id = 50000;
```

Then compare it with:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE student_id = 50000;
```

Observe the difference in predicate compatibility.

## 15.8 Create an Expression Index

```sql
CREATE INDEX idx_students_lower_email
ON students(LOWER(email));
```

Run:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE LOWER(email) = 'student50000@example.com';
```

Observe whether the planner considers the expression index useful.

## 15.9 Create a Covering Index

```sql
CREATE INDEX idx_students_covering
ON students(student_id)
INCLUDE (name, email);
```

Run:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT student_id, name, email
FROM students
WHERE student_id = 50000;
```

Inspect whether PostgreSQL uses an index-only scan and whether heap fetches occur.

## 15.10 Inspect Existing Indexes

List indexes through PostgreSQL's catalogue view:

```sql
SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'index_lab';
```

Inspect index statistics:

```sql
SELECT
    indexrelname,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch
FROM pg_stat_user_indexes
WHERE schemaname = 'index_lab';
```

These statistics help investigate index usage, but they must be interpreted carefully.

For example, statistics can be reset, and a low scan count does not automatically prove an index is useless.

## 15.11 Measure Index Storage

```sql
SELECT
    indexrelname,
    pg_size_pretty(
        pg_relation_size(indexrelid)
    ) AS index_size
FROM pg_stat_user_indexes
WHERE schemaname = 'index_lab';
```

Compare the index sizes.

Think about how storage requirements change as you add columns and indexes.

## 15.12 Important Diagnostic Experiment

For learning purposes, you may temporarily discourage sequential scans:

```sql
SET enable_seqscan = OFF;
```

Then inspect a query plan.

Restore normal behaviour immediately:

```sql
RESET enable_seqscan;
```

This is a diagnostic experiment, not a production tuning recommendation.

The setting discourages sequential scans rather than providing an absolute guarantee that PostgreSQL will never use one.

**Never conclude that an index is beneficial merely because you forced the planner to consider it.** ⚠️

## 15.13 Clean Up the Lab

Only execute this if you have finished the experiment and do not need its data.

```sql
DROP SCHEMA index_lab CASCADE;
```

---

# 🛠️ 16. PostgreSQL Index Management Commands

Keep these commands in your engineering toolbox. 🧰

| Command | Purpose |
|---|---|
| `CREATE INDEX` | Create an index |
| `CREATE UNIQUE INDEX` | Create a unique index |
| `DROP INDEX` | Remove an index |
| `REINDEX` | Rebuild an index |
| `ANALYZE` | Update planner statistics |
| `EXPLAIN` | Display an estimated plan |
| `EXPLAIN ANALYZE` | Execute and measure a query plan |
| `pg_indexes` | Inspect index definitions |
| `pg_stat_user_indexes` | Inspect index usage statistics |
| `pg_relation_size()` | Inspect relation storage size |
| `pg_size_pretty()` | Format byte counts into readable sizes |

Example:

```sql
DROP INDEX IF EXISTS idx_students_city;
```

Example:

```sql
REINDEX INDEX idx_students_student_id;
```

Reindexing is a maintenance operation that rebuilds an index.

It should be performed for a justified operational reason, not as a routine response to every slow query.

PostgreSQL provides different reindexing modes, including concurrent options with their own operational restrictions.

---

# 🏢 17. Industry Engineering Scenario — The Slow E-Commerce Database

Imagine that you join an e-commerce engineering team. 🧑‍💻

The production database contains 50 million order records.

Customers complain:

"Opening my order history takes 8 seconds!"

The existing query is:

```sql
SELECT *
FROM orders
WHERE customer_id = 1050
ORDER BY order_date DESC;
```

The first engineer immediately suggests:

"Let's create five indexes!"

But a good engineer investigates before changing production. 🧠

### Step 1 — Inspect the query plan

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM orders
WHERE customer_id = 1050
ORDER BY order_date DESC;
```

### Step 2 — Understand the workload

Ask:

- How many rows belong to one customer?
- How frequently is this query executed?
- How frequently are orders inserted?
- Is the sort operation expensive?
- Is the query returning unnecessary columns?
- Are planner statistics current?

### Step 3 — Consider a composite index

One candidate might be:

```sql
CREATE INDEX idx_orders_customer_date
ON orders(customer_id, order_date DESC);
```

This index may support filtering by customer and retrieving that customer's orders in descending date order.

Whether it improves the workload must be verified with representative data and execution plans.

### Step 4 — Measure the impact

Evaluate:

- Query latency.
- Buffer accesses.
- Index storage.
- Insert overhead.
- Update overhead.
- Index maintenance.
- Overall workload performance.

### Step 5 — Document the engineering decision

A professional engineer records:

1. The original problem.
2. Evidence from query plans.
3. The proposed index.
4. Expected benefits.
5. Potential costs.
6. Test results.
7. Rollback strategy.

This is database engineering, not command memorisation. 🚀

---

# ⚠️ 18. Common Beginner Mistakes

| Mistake | Why it is wrong | Better approach |
|---|---|---|
| Creating indexes on every column | Increases storage and write overhead | Index based on workload |
| Assuming indexes always improve performance | Planner may prefer another scan | Inspect execution plans |
| Ignoring composite index order | Leading columns influence access paths | Analyse query patterns |
| Indexing low-selectivity columns blindly | May not reduce work enough | Measure selectivity and cost |
| Forgetting `ANALYZE` after major data changes | Planner estimates can become inaccurate | Maintain current statistics |
| Using `ctid` as a permanent ID | Physical location can change | Use primary keys |
| Ignoring index storage | Indexes consume disk and cache resources | Measure index size |
| Assuming index-only means no heap access | MVCC visibility can require heap checks | Inspect heap fetches |
| Forcing index scans in production | Can make workloads slower | Let the planner choose based on evidence |

---

# 🎓 19. AKTU Semester Examination Preparation

This module connects with the database indexing concepts commonly examined in DBMS courses.

## Important Definitions

**1. What is an index?**

An index is an auxiliary data structure that improves data retrieval efficiency by providing an organised access path to records.

**2. What is a B-Tree?**

A B-Tree is a balanced search tree that stores keys in an ordered structure and supports efficient searching, insertion and deletion.

**3. What is a primary index?**

The term is used differently across database textbooks and storage models; understand the exact textbook definition before using it in an examination answer.

**4. What is a composite index?**

A composite index is an index created using more than one column.

**5. What is a unique index?**

A unique index enforces uniqueness among indexed key values under its defined NULL and operator semantics.

## Important Conceptual Questions

1. Define database indexing and explain its advantages.
2. Explain the structure and working of a B-Tree.
3. Differentiate sequential scan and index scan.
4. Explain composite indexing with an example.
5. Explain primary keys and unique indexes.
6. Discuss the advantages and disadvantages of database indexing.
7. Explain how indexes improve query performance.

## Diagram Practice

Practise drawing:

- Heap table and index relationship.
- Root, internal and leaf pages of a B-Tree.
- Search traversal in a B-Tree.
- Composite index ordering.
- Index scan versus sequential scan.

**Examination advice:** Draw clear diagrams, define terminology, explain the search process step by step, and distinguish conceptual complexity from actual disk-access cost. ✍️

---

# 🧠 20. GATE Preparation — Think Beyond Definitions

GATE preparation requires you to reason about data structures and query processing.

Focus on these concepts:

| Concept | What you should understand |
|---|---|
| Search complexity | Linear versus logarithmic growth |
| Balanced trees | Why height matters |
| B-Tree properties | Search paths and balanced structure |
| Index selection | Why selectivity matters |
| Composite indexes | Effect of column ordering |
| Query plans | Sequential scan versus index scan |
| Storage | Additional index maintenance cost |
| Database operations | Read performance versus write overhead |

### Practice Question 1

A table contains 1,000,000 rows.

A sequential scan may inspect all 1,000,000 rows.

A balanced search structure has a conceptual logarithmic search path.

Which complexity better describes the tree search?

**Answer:**

\[
O(\log n)
\]

This does not mean the entire SQL query necessarily executes in \(O(\log n)\); returning many rows and accessing the heap can require additional work.

### Practice Question 2

An index is created on:

```sql
CREATE INDEX idx_employee
ON employees(department_id, salary);
```

Which query most naturally benefits from the leading-column structure?

A.

```sql
SELECT *
FROM employees
WHERE department_id = 10;
```

B.

```sql
SELECT *
FROM employees
WHERE salary = 50000;
```

**Answer:** A is the natural leading-column access pattern.

B may not receive the same direct benefit, although skip-scan behaviour can be relevant in supported PostgreSQL versions and suitable data distributions.

---

# 🧪 21. Independent Engineering Challenges

Now the tutor is leaving the room. 😎

You must investigate these problems independently.

### Challenge A — Index Investigation

Create a table with at least 100,000 rows.

Run a selective lookup before and after creating an index.

Record both execution plans.

Explain the differences.

### Challenge B — Composite Index Design

Create an index on:

```sql
(city, age)
```

Investigate queries using:

1. City only.
2. City and age.
3. Age only.
4. City with an age range.

Explain the results.

### Challenge C — Partial Index

Create a partial index for active students.

Compare its size and query behaviour with a normal index.

### Challenge D — Expression Index

Create an expression index using `LOWER(email)`.

Compare the execution plans of:

```sql
WHERE email = 'AMAN@example.com'
```

And:

```sql
WHERE LOWER(email) = 'aman@example.com'
```

Explain why the expression index is relevant to the second query.

### Challenge E — Covering Index

Create an index with `INCLUDE`.

Investigate whether an index-only scan occurs.

Explain the visibility-map relationship.

### Challenge F — Index Selection Review

A production table has 15 indexes, but most queries are slow and inserts are expensive.

Prepare a technical investigation plan.

Do not immediately drop indexes; first inspect usage, constraints, workload and dependencies.

### Challenge G — Engineering Decision Record

Write a short architecture decision record for one index you designed.

Include:

- Problem.
- Workload.
- Query pattern.
- Candidate index.
- Expected benefit.
- Storage and write costs.
- Measurement plan.
- Final decision.

---

# 🏆 22. Mastery Checklist — Can You Explain It Without Memorising?

You should be able to explain these concepts in your own words.

| Skill | Mastery evidence |
|---|---|
| Index fundamentals | Explain why indexes exist |
| Heap storage | Explain where table rows are stored |
| TID and CTID | Explain tuple-location references and their limitations |
| B-Tree | Draw and explain its search structure |
| Search complexity | Explain logarithmic growth |
| Index creation | Create and inspect a B-Tree index |
| Unique indexes | Explain uniqueness and NULL behaviour |
| Composite indexes | Explain leading-column behaviour |
| Partial indexes | Explain predicate-based indexing |
| Expression indexes | Explain indexing calculated expressions |
| Covering indexes | Explain INCLUDE and index-only scans |
| Index selection | Explain why the planner may choose a sequential scan |
| Performance analysis | Compare execution plans and buffer information |
| Engineering decisions | Justify an index using workload evidence |

**Mastery rule:** If you can only reproduce the SQL commands but cannot explain why PostgreSQL uses or ignores an index, this module is not complete yet. 🧠

---

# 🔗 23. Knowledge Bridge — What Comes Next?

We have now learned the foundations of indexing.

You understand that PostgreSQL does not have just one way to organise index data.

Different index structures solve different search problems. 🎯

For example:

- B-Tree handles many ordinary equality and range queries.
- GIN is useful for appropriate inverted-search workloads.
- GiST supports specialised search structures.
- BRIN can help with large physically correlated datasets.
- Hash indexes provide hash-based equality lookup.

The next module will investigate these index families and their engineering trade-offs.

## Next Module 08

**PostgreSQL Index Types and Advanced Index Design — B-Tree Internals, Hash, GIN, GiST, SP-GiST and BRIN**

We will explore:

1. PostgreSQL index access methods.
2. B-Tree internals in greater depth.
3. Hash index architecture.
4. GIN and inverted indexing.
5. GiST and generalised search trees.
6. SP-GiST and space partitioning.
7. BRIN and block-range summaries.
8. Operator classes and operator families.
9. Choosing an index for a real workload.
10. Comparative experiments and performance analysis.

---

# ❤️ Final Thought — Think Like an Engineer

Remember this one idea:

**A database index is not magic speed dust.** ✨

It is an additional data structure that trades storage and maintenance work for potentially faster data access.

A good database engineer does not ask:

"How many indexes can I create?"

A good database engineer asks:

"Which access path best serves this workload, and what evidence proves that my design is worthwhile?" 🧠

And that is the difference between someone who knows SQL commands and someone who understands database engineering. 😎🚀
