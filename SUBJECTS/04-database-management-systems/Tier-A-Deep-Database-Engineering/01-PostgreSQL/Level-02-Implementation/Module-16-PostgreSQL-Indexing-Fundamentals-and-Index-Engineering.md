# 🧠 Module 16 — PostgreSQL Indexing Fundamentals and Index Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `16-postgresql-indexing-fundamentals-and-index-engineering.md`

---

# 🎯 1. Mission Brief — Teach Your Database to Find Data Faster

Imagine tumhari university ke paas ek library hai. 📚

Us library mein 1 million books hain.

Ab librarian se bolo:

> Mujhe Computer Networks ki book chahiye. 🔍

Librarian ke paas do options hain.

### Method A — Sequential Search

Woh first shelf se search karna start karega:

```text
Book 1       ❌
Book 2       ❌
Book 3       ❌
Book 4       ❌
...
Book 856742  ✅
```

Agar required book last mein hai, toh librarian ko bahut saari books inspect karni pad sakti hain. 😭

### Method B — Catalogue Search

Library mein ek organised catalogue hai.

Tum book ka title search karte ho, catalogue tumhe relevant shelf aur location batata hai.

Ab tumhe har book inspect nahi karni padti. 😎

**Database index bhi isi concept par kaam karta hai.**

An index is an additional data structure that helps PostgreSQL locate rows efficiently without necessarily scanning the entire table.

### 🎮 Our mission

By the end of this module, you should be able to:

1. Explain why indexes are needed.
2. Understand sequential scans and index scans.
3. Create and remove indexes.
4. Understand B-tree indexes.
5. Create unique and composite indexes.
6. Understand column order in composite indexes.
7. Learn index selectivity.
8. Implement partial indexes.
9. Implement expression indexes.
10. Understand covering indexes and `INCLUDE`.
11. Understand index-only scans.
12. Learn index types: B-tree, Hash, GIN, GiST, SP-GiST and BRIN.
13. Analyse indexes using EXPLAIN.
14. Understand index storage and maintenance.
15. Investigate inefficient queries.
16. Build an indexing strategy for a university application.

---

# 🗺️ 2. Knowledge Bridge — Connect Previous Modules

Let's connect indexing with what we already know. 🔗

```text
MODULE 08 — SELECT AND FILTERING
          |
          v
MODULE 09 — EXPRESSIONS AND FUNCTIONS
          |
          v
MODULE 10 — AGGREGATION
          |
          v
MODULE 11 — JOINS
          |
          v
MODULE 12 — SUBQUERIES AND CTEs
          |
          v
MODULE 13 — WINDOW FUNCTIONS
          |
          v
MODULE 14 — VIEWS
          |
          v
MODULE 15 — FUNCTIONS, PROCEDURES AND TRIGGERS
          |
          v
MODULE 16 — INDEXING
          |
          v
QUERY PERFORMANCE ENGINEERING
```

So far, we have learned how to write queries and build database logic.

Now we will learn how PostgreSQL can find the required data more efficiently.

---

# 🔍 3. What Is an Index?

A database index is an auxiliary data structure that stores searchable information about values in one or more table columns, along with references to the corresponding table rows or index entries.

Think of an index as a database's organised search catalogue. 📖

### Without an index

```text
                  STUDENTS TABLE

        ┌──────────────────────────┐
        │ ID │ NAME   │ DEPARTMENT │
        ├──────────────────────────┤
        │ 1  │ Aman   │ CSE        │
        │ 2  │ Riya   │ IT         │
        │ 3  │ Rahul  │ ECE        │
        │ 4  │ Neha   │ CSE        │
        │ 5  │ Priya  │ IT         │
        │ .. │ ....   │ ....       │
        └──────────────────────────┘
                    |
                    v
              SEARCH RECORD
                    |
                    v
            INSPECT TABLE ROWS
```

### With an index

```text
              STUDENT INDEX
                    |
                    v
             SEARCH KEY VALUE
                    |
                    v
             FIND INDEX ENTRY
                    |
                    v
              LOCATE ROW
                    |
                    v
              RETURN RESULT
```

The index can help PostgreSQL avoid examining every table row.

### Important understanding

An index is not a replacement for a table.

The table contains the actual row data.

The index contains an additional organised access structure that helps locate matching data.

---

# 🏗️ 4. Why Does PostgreSQL Need Indexes?

Suppose your university database has:

```text
10 students       → Searching is easy.
1,000 students    → Searching is manageable.
100,000 students  → Search cost becomes important.
10 million rows   → Access strategy matters significantly.
```

The actual performance depends on more than row count, including:

- Storage characteristics.
- Query selectivity.
- Table layout.
- Cache state.
- Index structure.
- Data distribution.
- Query planner estimates.
- Concurrent workload.

Let's compare two situations.

### Scenario A — No suitable index

```sql
SELECT *
FROM students
WHERE student_id = 50000;
```

PostgreSQL may choose a sequential scan.

Conceptually:

```text
ROW 1  → CHECK
ROW 2  → CHECK
ROW 3  → CHECK
ROW 4  → CHECK
...
ROW N  → CHECK
```

### Scenario B — Suitable index exists

PostgreSQL may use an index to locate the matching row.

```text
SEARCH INDEX
     |
     v
FIND KEY 50000
     |
     v
FOLLOW ROW REFERENCE
     |
     v
FETCH REQUIRED ROW
```

This can significantly reduce the amount of data examined.

However, an index does not guarantee a faster query in every situation.

---

# 🧠 5. Sequential Scan — The Database Searches the Table

A **Sequential Scan** means PostgreSQL reads the table's heap pages sequentially and checks rows against the query condition.

Example:

```sql
SELECT *
FROM students;
```

PostgreSQL generally needs to read the table's rows to return the requested data.

A sequential scan is often appropriate for this query.

### Another example

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

If 80% of the table contains CSE students, reading a large part of the table sequentially may be more efficient than using an index and fetching many individual rows.

### Visualisation

```text
HEAP TABLE
    |
    v
┌───────────────┐
│ PAGE 1        │
│ Row 1         │
│ Row 2         │
│ Row 3         │
└───────────────┘
        |
        v
┌───────────────┐
│ PAGE 2        │
│ Row 4         │
│ Row 5         │
│ Row 6         │
└───────────────┘
        |
        v
┌───────────────┐
│ PAGE 3        │
│ Row 7         │
│ Row 8         │
└───────────────┘
        |
        v
   RESULT ROWS
```

PostgreSQL can read table pages efficiently in bulk.

### Important point

A sequential scan is not automatically a bad execution plan.

Sometimes it is the optimal choice.

Never judge a query merely because EXPLAIN displays `Seq Scan`.

---

# ⚡ 6. Index Scan — Follow the Search Catalogue

An **Index Scan** uses an index to locate matching table rows.

Let's create an index on student names.

```sql
CREATE INDEX idx_students_name
ON students(student_name);
```

Now query:

```sql
SELECT *
FROM students
WHERE student_name = 'Aman';
```

PostgreSQL may choose an index scan.

### Conceptual execution

```text
          SQL QUERY
              |
              v
       INDEX SEARCH
              |
              v
       MATCHING INDEX ENTRY
              |
              v
       HEAP TUPLE LOCATION
              |
              v
       FETCH TABLE ROW
              |
              v
           RESULT
```

### Why does it still access the table?

Because an ordinary index often stores indexed values and references to heap tuples, not every column of the original row.

If the query needs columns not available in the index, PostgreSQL may need to visit the heap.

### CTID connection

You previously learned about CTID in the storage architecture module.

A PostgreSQL index entry uses a tuple identifier to locate a heap tuple.

A CTID identifies a physical tuple location within a relation at a particular time.

It is not a permanent application identifier.

Never use CTID as a replacement for a primary key.

---

# 🧭 7. The Query Planner — PostgreSQL Chooses the Strategy

PostgreSQL does not blindly use every available index.

It has a query planner that evaluates possible execution strategies.

For example:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

PostgreSQL may consider:

- Sequential Scan.
- Index Scan.
- Bitmap Index Scan followed by Bitmap Heap Scan.

The planner estimates costs and chooses a plan based on available statistics, cost parameters and query structure.

### Visualise the decision

```text
             SQL QUERY
                 |
                 v
           QUERY PLANNER
                 |
        ┌────────┼────────┐
        |        |        |
        v        v        v
     SEQ SCAN INDEX SCAN BITMAP SCAN
        |        |        |
        └────────┼────────┘
                 |
                 v
         ESTIMATED COSTS
                 |
                 v
          SELECT PLAN
                 |
                 v
             EXECUTION
```

### Important principle

The planner chooses the plan it estimates to be cheapest, not necessarily the plan that will turn out to be fastest in every real execution.

Bad estimates, stale statistics and unusual data distributions can lead to poor plans.

---

# 🧪 8. Your First Index — CREATE INDEX

Let's create a practical table.

```sql
CREATE TABLE index_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL,
    department TEXT NOT NULL,
    marks NUMERIC(5,2),
    admission_date DATE
);
```

Insert some sample records:

```sql
INSERT INTO index_students (
    student_name,
    email,
    department,
    marks,
    admission_date
)
VALUES
    ('Aman', 'aman@example.com', 'CSE', 89, '2025-07-10'),
    ('Riya', 'riya@example.com', 'IT', 92, '2025-07-11'),
    ('Rahul', 'rahul@example.com', 'ECE', 78, '2025-07-12'),
    ('Neha', 'neha@example.com', 'CSE', 95, '2025-07-13'),
    ('Priya', 'priya@example.com', 'IT', 87, '2025-07-14');
```

Create an index:

```sql
CREATE INDEX idx_index_students_department
ON index_students(department);
```

Now execute:

```sql
SELECT *
FROM index_students
WHERE department = 'CSE';
```

PostgreSQL now has an index available for this query.

But because our sample table contains only five rows, PostgreSQL may still prefer a sequential scan.

That's normal. 😎

### Why?

A sequential scan over five rows can be cheaper than navigating an index and fetching heap rows.

For meaningful performance experiments, use a much larger dataset.

---

# 📦 9. Understanding B-tree Indexes

The default PostgreSQL index type is **B-tree**.

B-tree indexes are suitable for many common search operations.

They support operators such as:

- `=`
- `<`
- `<=`
- `>`
- `>=`
- `BETWEEN` through range conditions.
- Ordered retrieval in supported cases.

### What is a B-tree?

A B-tree is a balanced search-tree structure designed to keep data organised while supporting efficient search, insertion and deletion.

Imagine a dictionary.

Instead of checking every word, you repeatedly narrow the search range.

A simplified tree might look like this:

```text
                 [50]
                /    \
               /      \
           [20, 35]   [70, 90]
           /  |  \     /  |  \
          /   |   \   /   |   \
       [10] [25] [40] [60] [80] [95]
```

If we search for 80:

```text
              [50]
                |
                v
             80 > 50
                |
                v
           RIGHT SUBTREE
                |
                v
          [70, 90]
                |
                v
          FIND 80 ENTRY
```

This illustration explains the search-tree idea, not PostgreSQL's exact on-disk B-tree page representation.

### Why balanced?

A balanced tree avoids becoming a long, inefficient chain.

Search operations can navigate through a relatively small number of tree levels.

### PostgreSQL implementation detail

PostgreSQL's B-tree implementation uses pages and supports high-concurrency operations.

It is based on a Lehman–Yao-style B-link tree design with right-link information and high keys.

You don't need to implement that structure today, but understanding that a production B-tree is more sophisticated than a simple classroom binary search tree is important.

---

# 🔧 10. Creating Different B-tree Indexes

## 10.1 Single-column index

```sql
CREATE INDEX idx_students_marks
ON index_students(marks);
```

Useful for queries such as:

```sql
SELECT *
FROM index_students
WHERE marks > 85;
```

## 10.2 Unique index

A unique index prevents duplicate indexed key values.

```sql
CREATE UNIQUE INDEX idx_students_email_unique
ON index_students(email);
```

Now duplicate email values cannot be inserted.

Example:

```sql
INSERT INTO index_students (
    student_name,
    email,
    department
)
VALUES (
    'New Student',
    'aman@example.com',
    'CSE'
);
```

This fails because the email already exists.

### Important distinction

A UNIQUE constraint and a unique index are closely related in PostgreSQL.

Creating a UNIQUE constraint automatically creates a unique index to enforce it.

For logical data integrity, prefer declaring the requirement as a constraint:

```sql
ALTER TABLE index_students
ADD CONSTRAINT index_students_email_unique
UNIQUE(email);
```

Use a standalone unique index when you specifically need index features that cannot be expressed as an ordinary UNIQUE constraint, such as certain partial or expression-based uniqueness rules.

## 10.3 Multi-column index

```sql
CREATE INDEX idx_students_department_marks
ON index_students(department, marks);
```

This is a composite index.

It stores index keys using more than one column.

We'll explore column order shortly.

---

# 🧠 11. Composite Indexes — Column Order Matters

Imagine students are searched using:

```sql
SELECT *
FROM index_students
WHERE department = 'CSE'
AND marks > 80;
```

A suitable composite index could be:

```sql
CREATE INDEX idx_students_department_marks
ON index_students(department, marks);
```

The index key is organised using:

1. Department.
2. Marks within the department ordering.

### Visualisation

```text
INDEX: (department, marks)

CSE
 ├── 75
 ├── 82
 ├── 89
 └── 95

ECE
 ├── 70
 ├── 78
 └── 88

IT
 ├── 81
 ├── 87
 └── 92
```

This is a conceptual grouping illustration, not a literal representation of PostgreSQL's B-tree pages.

### Why does order matter?

Consider these queries:

```sql
SELECT *
FROM index_students
WHERE department = 'CSE';
```

```sql
SELECT *
FROM index_students
WHERE department = 'CSE'
AND marks > 80;
```

Both may benefit from the index.

But this query:

```sql
SELECT *
FROM index_students
WHERE marks > 80;
```

may not benefit as effectively from the same index because `department` is the leading index column.

### Leading-column principle

For a conventional multicolumn B-tree index, equality conditions on leading columns followed by an inequality condition on the first column without an equality condition are particularly important for restricting the scanned index range.

Modern PostgreSQL versions can sometimes use skip scans for certain multicolumn B-tree queries, but you should not design an index assuming that every non-leading-column query will perform optimally.

### Example comparison

| Index | Query condition | Typical usefulness |
|---|---|---|
| `(department, marks)` | department = 'CSE' | Good |
| `(department, marks)` | department = 'CSE' AND marks > 80 | Good |
| `(department, marks)` | marks > 80 | Often less effective |
| `(marks, department)` | marks > 80 | Potentially good |
| `(marks, department)` | department = 'CSE' | Often less effective |

### Engineering rule

Choose composite index column order based on actual query patterns, not alphabetical order or personal preference.

---

# 📊 12. Index Selectivity — How Many Rows Match?

This is one of the most important concepts in query optimisation.

**Selectivity** describes how restrictive a condition is.

Imagine a university database contains 100,000 students.

### Query A

```sql
SELECT *
FROM index_students
WHERE student_id = 100;
```

Only one row may match.

This is highly selective.

### Query B

```sql
SELECT *
FROM index_students
WHERE department = 'CSE';
```

Suppose 70,000 rows match.

This condition is much less selective.

### Visualisation

```text
TOTAL STUDENTS = 100,000
          |
          |
     ┌────┴─────┐
     |          |
     v          v
   QUERY A    QUERY B
     |          |
     v          v
   1 ROW     70,000 ROWS
     |          |
     v          v
 HIGH          LOW
SELECTIVITY  SELECTIVITY
```

A highly selective index condition is often a strong candidate for an index scan.

A condition matching a large portion of a table may be better served by a sequential scan.

### Important clarification

Selectivity is only one part of the decision.

PostgreSQL also considers:

- Number of rows.
- Table size.
- Correlation between index order and physical row order.
- Cache assumptions.
- Required output columns.
- Cost settings.
- Available execution methods.

Never decide index usage from selectivity alone.

---

# 🎯 13. Partial Indexes — Index Only the Rows You Need

Suppose your university database contains 10 million student records.

But the application frequently searches only active students.

A normal index on all student records may contain many entries that the query doesn't need.

A **partial index** stores entries only for rows satisfying a specified predicate.

### Example

```sql
CREATE TABLE student_accounts (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL,
    account_status TEXT NOT NULL
);
```

Create a partial index:

```sql
CREATE INDEX idx_active_student_accounts
ON student_accounts(email)
WHERE account_status = 'ACTIVE';
```

Now query:

```sql
SELECT *
FROM student_accounts
WHERE email = 'aman@example.com'
AND account_status = 'ACTIVE';
```

The planner may use the partial index because the query condition implies the index predicate.

### Visualisation

```text
ALL STUDENT ACCOUNTS
          |
     ┌────┴─────┐
     |          |
     v          v
   ACTIVE     INACTIVE
     |          |
     v          X
   INDEXED    NOT INDEXED
```

### Important rules

- The index contains only qualifying rows.
- Queries must contain conditions that allow PostgreSQL to prove the partial-index predicate applies.
- A partial index may save storage and reduce maintenance compared with indexing every row.
- It is not automatically useful for queries that do not imply the predicate.

### Real-world examples

- Active accounts.
- Unprocessed orders.
- Unpaid invoices.
- Pending tasks.
- Non-deleted records.

Partial indexes are particularly useful when the application repeatedly accesses a small subset of a larger table.

---

# 🧮 14. Expression Indexes — Index a Calculation

Imagine the application searches student emails without caring about letter case.

Query:

```sql
SELECT *
FROM index_students
WHERE LOWER(email) = LOWER('AMAN@EXAMPLE.COM');
```

A normal index on `email` may not directly support the expression in the most useful way.

Create an expression index:

```sql
CREATE INDEX idx_students_lower_email
ON index_students(LOWER(email));
```

Now PostgreSQL can potentially use the index for compatible queries.

### Visualisation

```text
ORIGINAL EMAIL
      |
      v
LOWER(email)
      |
      v
NORMALISED VALUE
      |
      v
EXPRESSION INDEX
```

### More examples

Index a calculated value:

```sql
CREATE INDEX idx_students_marks_round
ON index_students(ROUND(marks));
```

Query:

```sql
SELECT *
FROM index_students
WHERE ROUND(marks) = 90;
```

Index a date expression:

```sql
CREATE INDEX idx_student_admission_year
ON index_students(
    EXTRACT(YEAR FROM admission_date)
);
```

Query:

```sql
SELECT *
FROM index_students
WHERE EXTRACT(YEAR FROM admission_date) = 2025;
```

### Important engineering rule

The indexed expression must match the query expression closely enough for PostgreSQL to recognise the index as applicable.

Expression indexes also require suitable immutable expressions.

They introduce additional storage and write-maintenance overhead.

---

# 📦 15. Covering Indexes and INCLUDE

Let's say the application repeatedly runs:

```sql
SELECT student_name, marks
FROM index_students
WHERE department = 'CSE';
```

The index might be:

```sql
CREATE INDEX idx_students_department
ON index_students(department);
```

But the query needs:

- department.
- student_name.
- marks.

The index contains the search key, but not necessarily all requested output values.

PostgreSQL may visit the heap to fetch the missing columns.

### Covering index concept

A covering index contains the search keys and the additional columns needed by a query.

PostgreSQL supports this through `INCLUDE`.

```sql
CREATE INDEX idx_students_department_covering
ON index_students(department)
INCLUDE (student_name, marks);
```

Now the index contains:

```text
SEARCH KEY:
department

INCLUDED COLUMNS:
student_name
marks
```

### Visualisation

```text
          COVERING INDEX
                 |
       ┌─────────┼─────────┐
       |         |         |
       v         v         v
  DEPARTMENT  STUDENT    MARKS
              NAME
       |         |         |
       └─────────┼─────────┘
                 |
                 v
         REQUIRED VALUES
```

The included columns are stored in leaf index tuples but are not used as search keys in the same way as the key columns.

### Why is INCLUDE useful?

It may allow PostgreSQL to answer a query using the index without retrieving the corresponding heap tuple, provided visibility information allows an index-only scan.

### Important warning

Do not include every table column in every index.

That can create huge indexes and increase write costs.

---

# ⚡ 16. Index-Only Scan — Can PostgreSQL Avoid the Heap?

An **Index Only Scan** is an execution method that can return required column values from the index without fetching the corresponding heap tuple for every result row.

This can reduce heap access.

But PostgreSQL has an important mechanism called the **visibility map**.

### Why is the visibility map needed?

PostgreSQL uses MVCC.

Multiple row versions may exist, and PostgreSQL needs to determine which versions are visible to the current transaction.

An index does not independently contain all the information needed to establish MVCC visibility for every heap tuple.

The visibility map records whether heap pages are marked all-visible.

When a page is marked all-visible, PostgreSQL can often avoid visiting the heap for visibility checks.

### Visualisation

```text
            INDEX ENTRY
                 |
                 v
          REQUIRED COLUMNS
                 |
                 v
        CHECK VISIBILITY MAP
                 |
           ┌─────┴─────┐
           |           |
           v           v
      ALL-VISIBLE   NOT ALL-VISIBLE
           |           |
           v           v
      MAY SKIP       VISIT HEAP
       HEAP
```

### Example

```sql
CREATE INDEX idx_students_department_cover
ON index_students(department)
INCLUDE (student_name, marks);
```

Then:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT student_name, marks
FROM index_students
WHERE department = 'CSE';
```

PostgreSQL may choose an Index Only Scan if the cost estimates and visibility conditions make it suitable.

### Important distinction

An Index Only Scan does not guarantee zero heap fetches.

The plan may report a nonzero `Heap Fetches` count when visibility checks require heap access.

---

# 🧰 17. PostgreSQL Index Types — The Complete Family

PostgreSQL supports multiple index access methods.

Each is designed for different search patterns.

| Index type | Typical purpose |
|---|---|
| B-tree | Equality, range and ordered searches |
| Hash | Equality comparisons |
| GIN | Inverted indexing for multiple component values |
| GiST | Extensible indexing for specialised search structures |
| SP-GiST | Partitioned search structures |
| BRIN | Summarising large physically correlated data ranges |

Let's understand them one by one.

---

# 🌳 18. B-tree Index

B-tree is PostgreSQL's default index type.

Create:

```sql
CREATE INDEX idx_students_marks_btree
ON index_students USING BTREE(marks);
```

You can also write:

```sql
CREATE INDEX idx_students_marks
ON index_students(marks);
```

Because B-tree is the default, both forms select the same access method.

### Suitable queries

```sql
SELECT *
FROM index_students
WHERE marks = 90;
```

```sql
SELECT *
FROM index_students
WHERE marks BETWEEN 80 AND 95;
```

```sql
SELECT *
FROM index_students
ORDER BY marks DESC;
```

B-tree is a good starting choice for ordinary relational search requirements.

---

# #️⃣ 19. Hash Index

Hash indexes are designed for equality comparisons.

Create:

```sql
CREATE INDEX idx_students_email_hash
ON index_students USING HASH(email);
```

A hash index is useful for queries such as:

```sql
SELECT *
FROM index_students
WHERE email = 'aman@example.com';
```

### Important limitation

Hash indexes do not support general range ordering in the way B-tree indexes do.

For example, they are not suitable for:

```sql
WHERE marks > 80
```

or:

```sql
ORDER BY marks
```

### Should you always use Hash for equality searches?

No.

B-tree also supports equality searches and is often a good general-purpose choice.

Choose Hash only when workload evidence justifies it.

---

# 🧩 20. GIN Index — Inverted Indexing

GIN stands for **Generalized Inverted Index**.

It is particularly useful when a single row contains multiple searchable components.

Examples:

- JSONB documents.
- Arrays.
- Full-text search vectors.

### Think of a book index

Imagine a textbook contains:

```text
Chapter 1 → Database, SQL, Index
Chapter 2 → SQL, Transaction
Chapter 3 → Database, Recovery
```

An inverted index can organise terms by the documents containing them.

```text
DATABASE
   |
   ├── Chapter 1
   └── Chapter 3

SQL
   |
   ├── Chapter 1
   └── Chapter 2

TRANSACTION
   |
   └── Chapter 2
```

This is the central intuition behind inverted indexing.

### PostgreSQL JSONB example

```sql
CREATE TABLE product_catalog (
    product_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name TEXT NOT NULL,
    attributes JSONB NOT NULL
);
```

Insert:

```sql
INSERT INTO product_catalog (
    product_name,
    attributes
)
VALUES
(
    'Laptop',
    '{"brand":"ExampleTech","ram":16,"tags":["student","portable"]}'
),
(
    'Phone',
    '{"brand":"ExampleTech","ram":8,"tags":["mobile","portable"]}'
);
```

Create GIN index:

```sql
CREATE INDEX idx_product_attributes_gin
ON product_catalog
USING GIN(attributes);
```

Query:

```sql
SELECT *
FROM product_catalog
WHERE attributes @> '{"brand":"ExampleTech"}';
```

The GIN index may support this containment query.

### Important detail

The default JSONB GIN operator class and `jsonb_path_ops` support different operator sets and have different storage and performance trade-offs.

For example:

```sql
CREATE INDEX idx_product_attributes_path
ON product_catalog
USING GIN(attributes jsonb_path_ops);
```

`jsonb_path_ops` is specialised for supported JSONB containment and JSONPath operators, but it does not support every operator supported by the default JSONB GIN operator class.

Always choose the operator class based on actual query patterns.

---

# 🌐 21. GiST Index — Generalised Search Trees

GiST stands for **Generalized Search Tree**.

It is an extensible index framework used for specialised search requirements.

Examples include:

- Geometric search.
- Range operations.
- Spatial queries.
- Similarity-related operator classes.

### Example — Range data

```sql
CREATE TABLE room_bookings (
    booking_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    room_id INTEGER NOT NULL,
    booking_period TSRANGE NOT NULL
);
```

Create a GiST index:

```sql
CREATE INDEX idx_room_booking_period
ON room_bookings
USING GIST(booking_period);
```

Query overlapping booking periods:

```sql
SELECT *
FROM room_bookings
WHERE booking_period &&
    tsrange(
        '2026-12-20 09:00',
        '2026-12-20 12:00',
        '[)'
    );
```

The `&&` operator checks whether two ranges overlap.

### Why GiST?

GiST supports operator classes designed for complex relationships rather than only ordinary equality and ordering.

The exact capabilities depend on the chosen operator class.

---

# 🧭 22. SP-GiST — Space-Partitioned Search Trees

SP-GiST stands for **Space-Partitioned Generalized Search Tree**.

It is useful for data structures that can be partitioned into non-overlapping search regions.

Examples include:

- Quadtrees.
- K-D trees.
- Radix trees.
- Certain spatial and prefix-search structures.

Create an example index:

```sql
CREATE INDEX idx_network_hosts_spgist
ON network_hosts
USING SPGIST(ip_address);
```

This assumes the table contains a compatible network-address column and the PostgreSQL installation provides a suitable operator class.

### Conceptual visualisation

```text
          SEARCH SPACE
               |
       ┌───────┼───────┐
       |       |       |
       v       v       v
     REGION  REGION  REGION
       |       |       |
       v       v       v
   SUBSPACE SUBSPACE SUBSPACE
```

Unlike a traditional B-tree, SP-GiST can represent partitioned search spaces.

You do not need to memorise its internal algorithms yet.

Understand its purpose and workload suitability.

---

# 📏 23. BRIN Index — Summarise Large Physical Data Ranges

BRIN stands for **Block Range INdex**.

It is particularly useful for very large tables where indexed values correlate with physical row order.

Imagine an event log table.

Records are inserted mostly in chronological order.

```text
TABLE PHYSICAL ORDER

PAGE 1 → January
PAGE 2 → February
PAGE 3 → March
PAGE 4 → April
PAGE 5 → May
```

A BRIN index summarises information about ranges of table blocks.

Instead of storing an individual index entry for every row, it stores compact summaries for block ranges.

### Visualisation

```text
         BRIN INDEX
              |
       ┌──────┼──────┐
       |      |      |
       v      v      v
    RANGE 1 RANGE 2 RANGE 3
       |      |      |
       v      v      v
    PAGES  PAGES  PAGES
     1-4    5-8    9-12
```

This is a conceptual illustration of block-range summarisation.

### Example

```sql
CREATE TABLE application_events (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY,
    created_at TIMESTAMPTZ NOT NULL,
    event_type TEXT NOT NULL
);
```

Create BRIN:

```sql
CREATE INDEX idx_events_created_brin
ON application_events
USING BRIN(created_at);
```

Query:

```sql
SELECT *
FROM application_events
WHERE created_at >= '2026-12-01'
AND created_at < '2027-01-01';
```

If the data is physically correlated with timestamps, BRIN may help PostgreSQL skip irrelevant block ranges.

### Important limitations

BRIN indexes are generally lossy.

They identify ranges that may contain matching rows, and PostgreSQL rechecks candidate tuples.

BRIN works best when physical row order correlates with indexed values.

It may be a poor choice for randomly distributed data.

---

# ⚖️ 24. Choosing the Correct Index Type

Let's build a decision map.

```text
                WHAT IS YOUR DATA?
                       |
       ┌───────────────┼────────────────┐
       |               |                |
       v               v                v
   NORMAL VALUES    DOCUMENTS        HUGE TIME DATA
       |               |                |
       v               v                v
     B-TREE            GIN              BRIN
       |
       |
       ├── Equality / Range
       |
       └── Ordered retrieval


SPECIALISED SEARCH
       |
       ├── Spatial / Range → GiST
       |
       ├── Partitioned search space → SP-GiST
       |
       └── Equality-only workload → Hash
```

### Quick reference

| Workload | Starting candidate |
|---|---|
| Student ID lookup | B-tree |
| Email uniqueness | UNIQUE B-tree |
| Marks range search | B-tree |
| JSONB containment | GIN |
| Array membership | GIN |
| Full-text search | GIN or GiST |
| Range overlap | GiST |
| Large timestamp-correlated log table | BRIN |
| Specialised partitioned search structure | SP-GiST |
| Equality-only specialised workload | Hash |

This is a starting guide, not a universal index-selection rule.

Operator classes, data distribution and query plans determine actual suitability.

---

# 🧪 25. EXPLAIN — Inspect the Query Plan

Now comes the real engineering tool. 🔬

We should not create indexes blindly.

We need to inspect how PostgreSQL executes queries.

PostgreSQL provides:

```sql
EXPLAIN
```

It displays the estimated execution plan.

Example:

```sql
EXPLAIN
SELECT *
FROM index_students
WHERE department = 'CSE';
```

Possible plan:

```text
Seq Scan on index_students
  Filter: (department = 'CSE')
```

This tells us PostgreSQL chose a sequential scan.

### EXPLAIN ANALYZE

Use:

```sql
EXPLAIN ANALYZE
SELECT *
FROM index_students
WHERE department = 'CSE';
```

`EXPLAIN ANALYZE` executes the query and reports actual execution statistics.

### Add buffer information

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM index_students
WHERE department = 'CSE';
```

This provides additional information about buffer activity.

### Important difference

| EXPLAIN | EXPLAIN ANALYZE |
|---|---|
| Shows estimated plan | Executes the statement |
| Does not execute the query | Reports actual execution statistics |
| Shows estimated rows and costs | Shows actual rows and timing |
| Useful for planning inspection | Useful for performance investigation |

### ⚠️ Critical warning

`EXPLAIN ANALYZE` executes the statement.

For SELECT queries, it runs the read operation.

For INSERT, UPDATE or DELETE, it actually performs the modification unless the surrounding transaction is rolled back.

Use caution when analysing data-changing statements.

---

# 🔬 26. Understand EXPLAIN Output

Consider:

```text
Index Scan using idx_students_marks
on index_students

Index Cond: (marks > 80)

Planning Time: 0.200 ms
Execution Time: 0.150 ms
```

Let's decode it.

| Output | Meaning |
|---|---|
| Index Scan | Index-based table access |
| idx_students_marks | Index used |
| Index Cond | Condition applied through the index |
| Planning Time | Time spent planning |
| Execution Time | Reported execution duration |

### Cost

A plan may display:

```text
cost=0.29..8.31
```

These are planner cost units.

They are not milliseconds.

### Rows

```text
rows=10
```

This is the planner's estimated row count.

### Actual rows

With ANALYZE:

```text
actual rows=12
```

This reports the actual number of rows produced by that plan node.

### Loops

```text
loops=1
```

This reports how many times a plan node executed.

For nodes executed repeatedly, actual timing and row figures are generally reported as per-loop averages where applicable.

### Important engineering habit

Compare estimated rows with actual rows.

Large differences can indicate inaccurate statistics, data skew or estimation limitations.

---

# 🧰 27. Bitmap Index Scan and Bitmap Heap Scan

There is another useful PostgreSQL access strategy.

A **Bitmap Index Scan** collects matching tuple locations into a bitmap.

A **Bitmap Heap Scan** then visits relevant heap pages using that bitmap.

### Visualisation

```text
          SQL QUERY
              |
              v
       BITMAP INDEX SCAN
              |
              v
      COLLECT ROW LOCATIONS
              |
              v
         BUILD BITMAP
              |
              v
       BITMAP HEAP SCAN
              |
              v
       FETCH TABLE PAGES
              |
              v
            RESULT
```

This can be useful when a query matches enough rows that individual random heap fetches are less efficient, but reading the entire table is unnecessary.

### Example

```sql
EXPLAIN ANALYZE
SELECT *
FROM index_students
WHERE department = 'CSE'
AND marks > 80;
```

Depending on indexes and data distribution, PostgreSQL may combine multiple index scans using bitmap operations.

### Important concept

PostgreSQL can combine indexes using:

- BitmapAnd.
- BitmapOr.

This is one reason you should inspect actual plans rather than assume one index must always handle the entire query.

---

# 🧠 28. Indexes and JOIN Performance

Indexes can also help JOIN operations.

Suppose:

```sql
SELECT
    s.student_name,
    e.course_id
FROM students AS s
JOIN enrollments AS e
    ON e.student_id = s.student_id;
```

The primary key on `students.student_id` already has a supporting unique index.

But PostgreSQL does not automatically create an index on the referencing foreign-key column in `enrollments`.

You may create:

```sql
CREATE INDEX idx_enrollments_student_id
ON enrollments(student_id);
```

This can help queries that locate enrollment rows by student ID.

### Why is this important?

Consider:

```text
STUDENTS
    |
    | student_id
    |
    v
ENROLLMENTS
    |
    | student_id
    |
    v
MATCH RELATED RECORDS
```

An index on the referencing column may help the planner access matching child rows efficiently.

### Important distinction

A foreign key ensures referential integrity.

It does not automatically guarantee that the referencing-side lookup is efficient.

Indexing should be considered based on JOIN, DELETE, UPDATE and lookup patterns.

---

# 🛠️ 29. Index Maintenance — Indexes Have a Cost

Now let's discuss the part beginners often ignore.

Indexes are not free.

Every index consumes resources.

### Costs include:

- Disk storage.
- Memory and cache usage.
- INSERT maintenance.
- UPDATE maintenance.
- DELETE maintenance.
- Vacuum-related work.
- Build and rebuild time.
- Operational complexity.

### Example

Suppose a table has 15 indexes.

Every inserted row may need corresponding index maintenance.

```text
             INSERT ROW
                 |
       ┌─────────┼─────────┐
       |         |         |
       v         v         v
    TABLE      INDEX 1   INDEX 2
                 |
                 v
             INDEX 3
                 |
                 v
              ...
                 |
                 v
             INDEX 15
```

A table with many unnecessary indexes can experience slower writes and increased storage usage.

### Engineering principle

Create indexes to support actual query workloads.

Do not index every column simply because it exists.

---

# 🧹 30. Index Bloat and VACUUM

PostgreSQL uses MVCC.

When rows are updated or deleted, old tuple versions can remain until they are no longer needed and cleanup can occur.

Indexes can also accumulate obsolete entries and experience space inefficiency.

This is commonly discussed under index bloat.

### VACUUM

PostgreSQL's VACUUM process helps reclaim reusable space and maintain database health.

It also supports visibility-map maintenance, which can help index-only scans.

### REINDEX

PostgreSQL provides:

```sql
REINDEX INDEX index_name;
```

This rebuilds an index.

You can also rebuild indexes using other REINDEX forms.

For example:

```sql
REINDEX TABLE index_students;
```

### REINDEX CONCURRENTLY

For supported operations:

```sql
REINDEX INDEX CONCURRENTLY idx_students_marks;
```

Concurrent reindexing can reduce blocking of ordinary writes compared with a regular rebuild, but it has additional work and operational restrictions.

### Important distinction

VACUUM and REINDEX solve different problems.

- VACUUM manages dead tuples and reusable space.
- REINDEX rebuilds an index structure.

Do not run REINDEX as a routine substitute for understanding the actual problem.

---

# 🧯 31. Common Indexing Mistakes

Let's identify mistakes that frequently appear in production systems. 😭

| Mistake | Why it is problematic | Better approach |
|---|---|---|
| Indexing every column | Unnecessary storage and write overhead | Index actual workload paths |
| Using the wrong composite order | Query may not use the index efficiently | Analyse leading-column patterns |
| Expecting every query to use indexes | Sequential scans can be cheaper | Inspect planner decisions |
| Ignoring query expressions | Ordinary index may not support expression directly | Consider expression indexes |
| Creating duplicate indexes | Wasted storage and maintenance | Inspect existing indexes |
| Forgetting FK-side indexes | JOIN and parent-row operations may be inefficient | Evaluate referencing-side access patterns |
| Overusing INCLUDE | Large index size and write cost | Include only useful output columns |
| Ignoring stale statistics | Poor planner estimates | Run ANALYZE and investigate |
| Using BRIN on random data | Weak block-range summaries | Check physical correlation |
| Ignoring partial-index predicates | Planner may not prove applicability | Match query conditions to predicate |

---

# 🔬 32. Practical Lab — Build an Indexing Laboratory

Now we'll create a realistic dataset and investigate performance.

## Step 1 — Create a larger dataset

```sql
CREATE TABLE performance_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL,
    department TEXT NOT NULL,
    marks NUMERIC(5,2) NOT NULL,
    admission_date DATE NOT NULL
);
```

Insert 200,000 sample records:

```sql
INSERT INTO performance_students (
    student_name,
    email,
    department,
    marks,
    admission_date
)
SELECT
    'Student ' || n,
    'student' || n || '@example.com',
    CASE
        WHEN n % 4 = 0 THEN 'CSE'
        WHEN n % 4 = 1 THEN 'IT'
        WHEN n % 4 = 2 THEN 'ECE'
        ELSE 'ME'
    END,
    (50 + random() * 50)::NUMERIC(5,2),
    DATE '2025-01-01' + (n % 365)
FROM generate_series(1, 200000) AS n;
```

This creates a synthetic dataset.

Its distribution is intentionally simple and should not be treated as a realistic representation of every university workload.

## Step 2 — Update statistics

```sql
ANALYZE performance_students;
```

This collects planner statistics.

## Step 3 — Test without a secondary index

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE email = 'student100000@example.com';
```

The primary key index exists, but no secondary index exists on email.

PostgreSQL may choose a sequential scan.

## Step 4 — Create email index

```sql
CREATE INDEX idx_performance_students_email
ON performance_students(email);
```

## Step 5 — Run the same query again

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE email = 'student100000@example.com';
```

Compare:

- Scan type.
- Estimated rows.
- Actual rows.
- Shared buffer activity.
- Execution time.

## Step 6 — Create a composite index

```sql
CREATE INDEX idx_performance_students_department_marks
ON performance_students(department, marks);
```

Test:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE department = 'CSE'
AND marks > 90;
```

## Step 7 — Create a partial index

```sql
CREATE INDEX idx_performance_students_cse
ON performance_students(student_id)
WHERE department = 'CSE';
```

Test:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT student_id
FROM performance_students
WHERE department = 'CSE';
```

## Step 8 — Create an expression index

```sql
CREATE INDEX idx_performance_students_lower_email
ON performance_students(LOWER(email));
```

Test:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE LOWER(email) = 'student100000@example.com';
```

## Step 9 — Create a covering index

```sql
CREATE INDEX idx_performance_students_department_cover
ON performance_students(department)
INCLUDE (student_name, marks);
```

Test:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT student_name, marks
FROM performance_students
WHERE department = 'CSE';
```

An index-only scan may be possible depending on visibility-map state and planner estimates.

## Step 10 — Compare the results

Record the following:

| Experiment | Before | After |
|---|---|---|
| Email lookup | No email index | Email B-tree |
| Department and marks | No composite index | Composite index |
| CSE-only query | No partial index | Partial index |
| Case-insensitive email | No expression index | Expression index |
| Department report | No covering index | Covering index |

### Important experimental rule

Do not force index usage just to prove that an index works.

Let PostgreSQL choose its plan.

Also, do not compare a single timing measurement as definitive proof.

Run repeated tests, control for warm caches and inspect buffers and row counts.

---

# 🏭 33. Real-World Industry Case Study — E-Commerce Search

Imagine DHritii develops an e-commerce platform.

Its database contains:

- 10 million products.
- 100 million orders.
- 200 million order items.
- Millions of customers.

The product search endpoint frequently executes:

```sql
SELECT *
FROM products
WHERE category_id = 10
AND price BETWEEN 500 AND 2000
ORDER BY price;
```

A suitable starting candidate could be:

```sql
CREATE INDEX idx_products_category_price
ON products(category_id, price);
```

Why?

- `category_id` is filtered using equality.
- `price` is filtered using a range.
- `price` is also used for ordering.

The composite B-tree index may support this access pattern.

But suppose the application only displays:

- Product ID.
- Product name.
- Price.

A covering index may be considered:

```sql
CREATE INDEX idx_products_category_price_cover
ON products(category_id, price)
INCLUDE (product_name);
```

The product ID is already available as the table's primary key, but whether it is available through this index depends on the actual index definition and primary-key structure.

If the query requires columns that are not available in the index, heap access may still be required.

### Professional design process

```text
BUSINESS REQUIREMENT
        |
        v
IDENTIFY QUERY PATTERN
        |
        v
CHECK DATA DISTRIBUTION
        |
        v
DESIGN CANDIDATE INDEX
        |
        v
RUN EXPLAIN ANALYZE
        |
        v
MEASURE REAL WORKLOAD
        |
        v
REVIEW WRITE OVERHEAD
        |
        v
DEPLOY AND MONITOR
```

This is how database engineers should approach index design.

---

# 🔐 34. Indexes and Data Integrity

Indexes do more than improve query performance.

Unique indexes can enforce uniqueness.

Example:

```sql
CREATE UNIQUE INDEX idx_unique_student_email
ON performance_students(email);
```

Now PostgreSQL prevents duplicate email values.

### Composite uniqueness

```sql
CREATE UNIQUE INDEX idx_unique_student_course
ON enrollments(student_id, course_id);
```

This prevents duplicate combinations of student and course.

### Partial uniqueness

Suppose only one active account should exist for a particular email.

```sql
CREATE UNIQUE INDEX idx_one_active_account_per_email
ON student_accounts(email)
WHERE account_status = 'ACTIVE';
```

This enforces uniqueness only among rows satisfying the predicate.

### Important distinction

An index can enforce uniqueness, but not every business rule belongs in an index.

For example:

- Marks must be between 0 and 100 → CHECK constraint.
- Student ID must exist in departments → FOREIGN KEY.
- Email must be unique → UNIQUE constraint or suitable unique index.
- Complex workflow rules → appropriate application/database logic.

Use the database's declarative integrity features wherever they express the rule correctly.

---

# 🔍 35. Inspect Existing Indexes

You should know how to inspect the indexes already present in a database.

### Using psql

```sql
\d performance_students
```

This displays table details, including indexes.

### Using PostgreSQL system catalogues

```sql
SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'performance_students';
```

### Inspect index sizes

```sql
SELECT
    indexrelname AS index_name,
    pg_size_pretty(pg_relation_size(indexrelid)) AS index_size
FROM pg_stat_user_indexes
WHERE relname = 'performance_students';
```

### Inspect index usage statistics

```sql
SELECT
    indexrelname AS index_name,
    idx_scan,
    idx_tup_read,
    idx_tup_fetch
FROM pg_stat_user_indexes
WHERE relname = 'performance_students';
```

These statistics help investigate index usage.

However:

- Statistics are cumulative since the relevant statistics reset.
- They may not represent the entire workload history.
- Low `idx_scan` does not automatically mean an index is useless.
- Some indexes enforce constraints and must not be removed merely because their scan count is low.

---

# 🧪 36. AKTU Examination Preparation

## Important theory questions

### Q1. Define an index.

An index is an auxiliary data structure that provides an efficient access path for locating table records based on indexed values.

### Q2. What is a B-tree index?

A B-tree index is a balanced tree-based index structure that supports equality, range and ordered retrieval operations.

### Q3. Differentiate sequential scan and index scan.

| Sequential Scan | Index Scan |
|---|---|
| Reads table pages sequentially | Uses index entries to locate rows |
| Can be efficient for large result sets | Often useful for selective queries |
| Does not require a suitable index | Requires an applicable index |
| May read many table pages | May access fewer relevant rows |

### Q4. What is a composite index?

A composite index is an index created on two or more columns.

### Q5. What is a partial index?

A partial index contains entries only for rows satisfying a specified predicate.

### Q6. What is an expression index?

An expression index stores index entries based on a computed expression rather than only a simple column value.

### Q7. What is a covering index?

A covering index contains the key columns and additional included columns needed by a query, potentially allowing an index-only scan.

### Q8. What is a GIN index?

A GIN index is an inverted index useful for indexing composite values such as arrays, JSONB documents and full-text search vectors.

### Q9. What is a BRIN index?

A BRIN index stores summaries of ranges of table blocks and is useful for large tables where indexed values correlate with physical row order.

### Q10. Why are indexes not created on every column?

Because indexes consume storage and increase the cost of INSERT, UPDATE, DELETE and maintenance operations.

---

# 🧠 37. GATE-Style Conceptual Questions

**Q1.** Which PostgreSQL index type is the default?

**Answer:** B-tree.

**Q2.** Which index type is commonly used for JSONB containment queries?

**Answer:** GIN.

**Q3.** Which index type can summarise ranges of physical table blocks?

**Answer:** BRIN.

**Q4.** Does a sequential scan always indicate poor performance?

**Answer:** No.

**Q5.** Can a composite B-tree index on `(department, marks)` always efficiently support a query filtering only on marks?

**Answer:** No, although PostgreSQL may use skip-scan optimisation in applicable cases.

**Q6.** What does INCLUDE add to an index?

**Answer:** Non-key columns stored in leaf index entries.

**Q7.** What does an index-only scan attempt to avoid?

**Answer:** Fetching corresponding heap tuples when visibility information permits.

**Q8.** Does PostgreSQL automatically index the referencing side of every foreign key?

**Answer:** No.

**Q9.** Are EXPLAIN cost units milliseconds?

**Answer:** No.

**Q10.** Does EXPLAIN ANALYZE execute the query?

**Answer:** Yes.

---

# 🧠 38. Knowledge Check — Test Your Understanding

Try answering before checking the key. 😈

### Question 1

Which index type is the default in PostgreSQL?

A. Hash  
B. B-tree  
C. GIN  
D. BRIN

### Question 2

Which index is suitable for JSONB containment operations?

A. GIN  
B. Hash  
C. BRIN  
D. SP-GiST only

### Question 3

What does a partial index contain?

A. Every table row  
B. Only rows satisfying its predicate  
C. Only NULL values  
D. Only primary keys

### Question 4

What is the purpose of INCLUDE?

A. Add additional non-key columns to an index  
B. Add a foreign key  
C. Create a database  
D. Remove duplicate rows

### Question 5

Which command displays an estimated execution plan without executing the query?

A. ANALYZE  
B. EXPLAIN  
C. VACUUM  
D. REINDEX

### Question 6

Which index type is useful for large physically correlated tables?

A. GIN  
B. BRIN  
C. Hash  
D. B-tree only

### Question 7

Why might PostgreSQL choose a sequential scan even when an index exists?

A. PostgreSQL cannot use indexes  
B. Sequential scan may have a lower estimated cost  
C. Indexes only work on primary keys  
D. Every index is invalid

### Question 8

What is a major disadvantage of maintaining many unnecessary indexes?

A. Faster writes  
B. Lower storage use  
C. Higher write and maintenance overhead  
D. Automatic query failure

**Answer key:** 1-B, 2-A, 3-B, 4-A, 5-B, 6-B, 7-B, 8-C.

---

# 🧪 39. Independent Engineering Challenges

Now it's your turn to become the database engineer. 💪

## Beginner Challenges

1. Create an index on student names.
2. Create an index on marks.
3. Create a unique index on email.
4. Inspect the indexes of a table.
5. Compare EXPLAIN output before and after index creation.

## Intermediate Challenges

6. Create a composite index on department and marks.
7. Test the effect of reversing composite index column order.
8. Create a partial index for active accounts.
9. Create an expression index using LOWER(email).
10. Create a covering index using INCLUDE.
11. Investigate an index-only scan.
12. Create a GIN index for JSONB data.

## Advanced Challenges

13. Create a BRIN index on a timestamp-correlated table.
14. Create a GiST index on a range column.
15. Compare B-tree and Hash indexes for an equality workload.
16. Investigate Bitmap Index Scan.
17. Inspect index usage statistics.
18. Measure index storage consumption.
19. Investigate unused or redundant indexes.
20. Compare write performance with different index counts.

## Professional Challenge — DHritii Database Performance Lab

Build a realistic database workload containing:

- Student records.
- Course registrations.
- Examination results.
- Application activity logs.
- User accounts.
- Product or learning-resource metadata.

Implement an indexing strategy for:

1. Primary-key lookups.
2. Email lookup.
3. Department filtering.
4. Marks-range queries.
5. Student-course JOINs.
6. JSONB metadata search.
7. Time-range activity searches.
8. Active-account lookup.
9. Frequently requested dashboard queries.

For every index, document:

- Business requirement.
- Query pattern.
- Index type.
- Indexed columns.
- Column order.
- Predicate, if partial.
- Included columns, if applicable.
- Execution plan before and after.
- Storage overhead.
- Write overhead.
- Final justification.

Do not create an index without explaining the workload it supports.

---

# 🏆 40. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Index fundamentals | Explain index purpose |
| Sequential scans | Identify sequential scan plans |
| Index scans | Identify index scan plans |
| B-tree | Create and test B-tree indexes |
| Unique indexes | Enforce uniqueness |
| Composite indexes | Design multi-column indexes |
| Selectivity | Understand query restrictiveness |
| Partial indexes | Index selected rows |
| Expression indexes | Index computed values |
| Covering indexes | Use INCLUDE |
| Index-only scans | Understand visibility-map dependency |
| GIN | Index JSONB, arrays or text search |
| GiST | Implement suitable specialised search |
| SP-GiST | Understand partitioned search structures |
| BRIN | Index large correlated data |
| Hash | Understand equality-only use |
| EXPLAIN | Inspect estimated plans |
| EXPLAIN ANALYZE | Inspect actual execution |
| Bitmap scans | Understand bitmap access |
| Index maintenance | Inspect and maintain indexes |
| Performance engineering | Justify index choices |

### Mastery levels

- **Level 1 — Understand:** Explain index structures and access methods.
- **Level 2 — Implement:** Create, inspect and test indexes.
- **Level 3 — Engineer:** Diagnose query plans and optimise access paths.
- **Level 4 — Professional readiness:** Design indexes for real application workloads.

---

# 🔗 41. Knowledge Bridge — Module 17

Congratulations! 🎉

You now understand how PostgreSQL can locate data using different index structures.

But there is another problem.

Imagine your application has a perfectly designed index, yet its query is still slow.

Why?

Because query performance depends on much more than indexing.

Consider:

- Poor SQL structure.
- Incorrect row estimates.
- Expensive JOIN operations.
- Unnecessary sorting.
- Large intermediate results.
- Memory pressure.
- Disk activity.
- Inefficient pagination.
- Missing statistics.
- Poor data distribution.

We need to learn how to investigate the entire execution process.

## Next Module 17 — Query Performance Optimization and EXPLAIN Engineering

We'll explore:

- Query planning and execution.
- EXPLAIN in depth.
- EXPLAIN ANALYZE.
- BUFFERS and I/O analysis.
- Planner statistics.
- ANALYZE and autovacuum.
- Cost estimation.
- Sequential, index and bitmap scans.
- Nested Loop, Hash Join and Merge Join.
- Sort and aggregation strategies.
- CTE optimisation.
- Query rewriting.
- Pagination optimisation.
- Memory settings and work_mem.
- Slow-query investigation.
- pg_stat_statements.
- Benchmarking methodology.
- Production performance troubleshooting.

---

# ❤️ Final Engineering Reminder

Indexes are like a library catalogue. 📚

They help PostgreSQL find information without blindly searching every record.

But remember three things:

**INDEX = Faster access path, not guaranteed faster query.**

**MORE INDEXES = More storage and write-maintenance cost.**

**EXPLAIN ANALYZE = Evidence, not guesswork.**

Never optimise a database by randomly adding indexes and hoping for magic. 😭

Understand the workload, inspect the execution plan, measure the result and justify every engineering decision. 🧠

That's how you move from writing SQL queries to engineering high-performance database systems. 🚀
