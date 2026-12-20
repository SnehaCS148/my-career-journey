# 🚀 Module 17 — Query Performance Optimization and EXPLAIN Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `17-query-performance-optimization-and-explain-engineering.md`

---

# 🎯 1. Mission Brief — Make PostgreSQL Think Efficiently

Imagine DHritii has a learning platform with:

- 1 million registered students.
- 50,000 courses.
- 10 million examination records.
- 100 million learning activity events.

A student opens their dashboard and expects:

- Their enrolled courses.
- Recent examination results.
- Progress statistics.
- Recommended lessons.
- Recent activity.

But the dashboard takes 8 seconds to load. 😭

The database is working, but something is inefficient.

Possible reasons:

- PostgreSQL scans too many rows.
- A JOIN produces unnecessary intermediate results.
- The planner estimates the wrong number of rows.
- An expensive sort consumes resources.
- A query retrieves unnecessary columns.
- An index exists but is not useful for the actual workload.
- A query executes repeatedly inside an application loop.
- A memory-intensive operation spills to disk.

**Query performance engineering** is the process of identifying and reducing unnecessary computational, memory, storage and execution costs while preserving correct query results.

### 🎮 Our mission

By the end of this module, you should be able to:

1. Understand PostgreSQL's query execution pipeline.
2. Read execution plans.
3. Use EXPLAIN and EXPLAIN ANALYZE.
4. Interpret actual rows, estimated rows, loops and costs.
5. Understand buffer statistics.
6. Diagnose sequential scans and index scans.
7. Understand Nested Loop, Hash Join and Merge Join.
8. Understand sorting and aggregation strategies.
9. Diagnose inaccurate planner estimates.
10. Use ANALYZE and understand autovacuum's role.
11. Optimise JOINs, filtering, sorting and pagination.
12. Understand CTE optimisation.
13. Understand `work_mem` and memory pressure.
14. Investigate slow queries using statistics.
15. Benchmark queries responsibly.
16. Build an evidence-based query optimisation workflow.

---

# 🧠 2. First Understand: What Makes a Query Slow?

A query can be slow for different reasons.

Imagine a restaurant kitchen. 🍽️

A customer orders a meal, but the kitchen has several stages:

```text
CUSTOMER ORDER
      |
      v
ORDER UNDERSTANDING
      |
      v
INGREDIENT SEARCH
      |
      v
FOOD PREPARATION
      |
      v
COOKING
      |
      v
PLATING
      |
      v
SERVING
```

Even if cooking is fast, the meal can be delayed because:

- Ingredients are difficult to find.
- The kitchen receives incorrect instructions.
- Too many orders are processed together.
- The chef repeats unnecessary work.
- Equipment is overloaded.

PostgreSQL also has multiple execution stages.

```text
APPLICATION QUERY
       |
       v
SQL PARSING
       |
       v
QUERY ANALYSIS
       |
       v
QUERY REWRITING
       |
       v
QUERY PLANNING
       |
       v
PLAN EXECUTION
       |
       v
RESULT DELIVERY
```

Let's understand the stages.

| Stage | Responsibility |
|---|---|
| Parsing | Checks SQL syntax and constructs a parse representation |
| Analysis | Resolves table names, columns, types and other references |
| Rewriting | Applies rewrite rules and expands applicable views |
| Planning | Evaluates possible execution strategies |
| Execution | Runs the selected plan and produces results |

### Important distinction

The query planner does not simply execute SQL from top to bottom.

It constructs an execution plan that describes how PostgreSQL will obtain the requested result.

That is why understanding the plan is essential.

---

# 🔍 3. What Is Query Optimization?

Query optimization means choosing or improving an execution strategy so that a query performs its intended work efficiently.

Consider:

```sql
SELECT *
FROM performance_students
WHERE email = 'student100000@example.com';
```

PostgreSQL may consider different approaches.

```text
               QUERY
                 |
       ┌─────────┼─────────┐
       |         |         |
       v         v         v
    SEQ SCAN  INDEX SCAN BITMAP SCAN
       |         |         |
       └─────────┼─────────┘
                 |
                 v
          COST ESTIMATION
                 |
                 v
          SELECT A PLAN
```

The planner estimates the cost of alternative plans and chooses one.

### What does cost mean?

PostgreSQL uses an internal cost model.

It considers factors such as:

- Estimated page accesses.
- CPU processing.
- Tuple processing.
- Sorting.
- Join operations.
- Parallel execution.
- Relevant configuration parameters.

The displayed cost is expressed in planner cost units, not milliseconds.

### Important principle

The cheapest estimated plan is not guaranteed to be the fastest plan in real execution.

Why?

Because estimates can be inaccurate, cache conditions change and real workloads may differ from planner assumptions.

---

# 🔬 4. EXPLAIN — Your Database X-Ray Machine

Suppose your query is:

```sql
SELECT *
FROM performance_students
WHERE department = 'CSE';
```

How do you know what PostgreSQL is doing?

Use:

```sql
EXPLAIN
SELECT *
FROM performance_students
WHERE department = 'CSE';
```

PostgreSQL returns an execution plan.

Example:

```text
Seq Scan on performance_students
  (cost=0.00..4167.00 rows=50000 width=100)
  Filter: (department = 'CSE')
```

Let's decode it.

| Component | Meaning |
|---|---|
| Seq Scan | Sequential table scan |
| performance_students | Table being scanned |
| cost=0.00..4167.00 | Estimated startup and total cost |
| rows=50000 | Estimated output rows |
| width=100 | Estimated average output row width in bytes |
| Filter | Condition applied to scanned rows |

### What is startup cost?

Startup cost represents the estimated cost before the plan node can begin returning its first row.

### What is total cost?

Total cost represents the estimated cost to complete the node and produce its estimated output.

### Important distinction

`EXPLAIN` displays an estimated execution plan.

It does not execute the query.

---

# ⚡ 5. EXPLAIN ANALYZE — Measure Actual Execution

Now let's execute the query and collect actual execution information.

```sql
EXPLAIN ANALYZE
SELECT *
FROM performance_students
WHERE department = 'CSE';
```

Example output:

```text
Seq Scan on performance_students
  (cost=0.00..4167.00 rows=50000 width=100)
  (actual time=0.020..18.500 rows=50000 loops=1)
  Filter: (department = 'CSE')

Planning Time: 0.300 ms
Execution Time: 20.100 ms
```

Let's decode the actual information.

| Component | Meaning |
|---|---|
| actual time | Measured time to first row and completion for the node |
| actual rows | Actual rows emitted by the node |
| loops | Number of executions of the node |
| Planning Time | Time spent planning |
| Execution Time | Reported total execution duration |

### Estimated rows vs actual rows

Suppose:

```text
Estimated rows = 100
Actual rows    = 50,000
```

The planner expected only 100 rows but actually received 50,000.

That is a significant estimation error.

Possible causes include:

- Stale statistics.
- Highly skewed data.
- Correlated columns.
- Complex predicates.
- Insufficient statistics.
- Limitations in the planner's estimation model.

### The most important habit

Always compare:

```text
ESTIMATED ROWS
       |
       v
ACTUAL ROWS
       |
       v
ESTIMATION ERROR
```

Large differences are clues worth investigating.

### ⚠️ Critical warning

`EXPLAIN ANALYZE` executes the statement.

For SELECT, it runs the read query.

For INSERT, UPDATE and DELETE, it performs the actual data modification unless the operation is safely contained in a transaction that is rolled back.

Example:

```sql
BEGIN;

EXPLAIN ANALYZE
UPDATE performance_students
SET marks = marks + 1
WHERE department = 'CSE';

ROLLBACK;
```

This is a useful testing pattern for transactional DML, but external side effects or operations that cannot be rolled back require separate caution.

---

# 🧱 6. BUFFERS — Understand Data Access

Execution time alone does not explain everything.

A query might be slow because it reads many pages.

PostgreSQL provides buffer information through:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE department = 'CSE';
```

You may see:

```text
Buffers: shared hit=120 read=35
```

Let's understand this.

### Shared hit

A shared buffer hit means PostgreSQL found the required page in PostgreSQL's shared buffer cache.

### Shared read

A shared read means PostgreSQL had to bring the page into shared buffers.

It does not necessarily mean a physical disk read occurred.

The operating system may have served the data from its own cache.

### Visualisation

```text
              REQUEST PAGE
                   |
                   v
          CHECK SHARED BUFFERS
                   |
             ┌─────┴─────┐
             |           |
             v           v
          FOUND       NOT FOUND
             |           |
             v           v
           HIT        READ REQUEST
                         |
                         v
                 STORAGE / OS CACHE
                         |
                         v
                  LOAD INTO BUFFER
```

### Common buffer fields

| Field | Meaning |
|---|---|
| shared hit | Shared buffer cache hits |
| shared read | Shared buffer reads |
| shared dirtied | Shared buffers dirtied by the operation |
| shared written | Shared buffers written by the operation |
| temp read | Temporary blocks read |
| temp written | Temporary blocks written |

Temporary block activity can indicate memory-intensive operations spilling to temporary storage.

### Important principle

A query with a low execution time in one run may behave differently under cold-cache conditions or concurrent workload.

Do not treat one measurement as universal truth.

---

# 🧭 7. Read an Execution Plan Like a Detective

Consider:

```text
Hash Join
  (cost=100.00..500.00 rows=1000 width=80)
  Hash Cond: (e.student_id = s.student_id)

  -> Seq Scan on enrollments e

  -> Hash
       -> Seq Scan on students s
```

Let's inspect it.

### Hash Join

PostgreSQL is using a Hash Join.

### Hash Cond

The join condition is:

```sql
e.student_id = s.student_id
```

### Inner plan

The `students` table is scanned and used to construct a hash table.

### Outer plan

The `enrollments` table is scanned and its rows are checked against that hash table.

### Visualisation

```text
             STUDENTS
                 |
                 v
          BUILD HASH TABLE
                 |
                 |
                 v
ENROLLMENTS --> PROBE HASH TABLE
                 |
                 v
            MATCH ROWS
                 |
                 v
               RESULT
```

### Important rule

Execution plans are displayed as a tree.

A parent node consumes rows from its child nodes.

Read the tree structure, not just the first line.

---

# 🔗 8. JOIN Optimization — Three Important Join Algorithms

PostgreSQL has several join strategies.

The three major algorithms you should understand are:

1. Nested Loop Join.
2. Hash Join.
3. Merge Join.

Let's use a university example.

```sql
SELECT
    s.student_name,
    e.course_id
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id;
```

## 8.1 Nested Loop Join

Imagine checking every item in one small list against another list.

A Nested Loop Join conceptually processes each outer row and searches for matching inner rows.

```text
OUTER TABLE
     |
     v
ROW 1 ─────> SEARCH INNER TABLE
ROW 2 ─────> SEARCH INNER TABLE
ROW 3 ─────> SEARCH INNER TABLE
ROW 4 ─────> SEARCH INNER TABLE
```

### When is it useful?

- Small outer input.
- Efficient indexed lookup on the inner side.
- Highly selective join conditions.
- Situations where only a small number of outer rows are processed.

### Example

```text
10 STUDENTS
     |
     v
INDEX LOOKUP IN ENROLLMENTS
     |
     v
MATCHING RECORDS
```

A Nested Loop Join is not automatically bad.

It can be very efficient when the outer relation is small and inner lookups are cheap.

## 8.2 Hash Join

A Hash Join is commonly useful for equality joins.

It builds a hash table from one input and probes it using the other input.

```text
TABLE A
   |
   v
BUILD HASH TABLE
   |
   v
HASH STRUCTURE
   |
   v
PROBE USING TABLE B
   |
   v
MATCHING ROWS
```

Example:

```sql
SELECT *
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id;
```

PostgreSQL may choose Hash Join when its estimates suggest that it is efficient.

### Memory consideration

If the hash operation cannot fit comfortably within its available memory, it may use batching and temporary storage.

This can increase execution cost.

## 8.3 Merge Join

A Merge Join works with ordered inputs.

It advances through both inputs while matching compatible join keys.

```text
SORTED STUDENTS
1
2
3
4
5

SORTED ENROLLMENTS
1
1
2
4
4
5

       |
       v

   MERGE JOIN
       |
       v

MATCHING ROWS
```

It is particularly useful when both inputs are already ordered appropriately or can be ordered efficiently.

### Comparison

| Algorithm | Basic strategy | Often useful when |
|---|---|---|
| Nested Loop | Repeated inner lookup | Outer input is small |
| Hash Join | Build and probe hash table | Equality join with suitable input sizes |
| Merge Join | Match ordered inputs | Inputs are suitably ordered |

### Professional lesson

Do not force a particular join algorithm without understanding the workload.

The planner may choose differently based on table size, statistics, indexes, available memory and estimated costs.

---

# 📚 9. Sorting Optimization

Consider:

```sql
SELECT *
FROM performance_students
ORDER BY marks DESC;
```

PostgreSQL may need a Sort operation.

Example plan:

```text
Sort
  Sort Key: marks DESC
  -> Seq Scan on performance_students
```

### What is sorting?

Sorting means arranging rows according to one or more expressions.

Imagine:

```text
BEFORE SORTING

70
92
81
65
95
```

After descending sorting:

```text
AFTER SORTING

95
92
81
70
65
```

### Sorting can become expensive

For large result sets, sorting may require substantial memory and potentially temporary storage.

### Can an index help?

Yes, when a suitable index ordering matches the query.

Example:

```sql
CREATE INDEX idx_students_marks_desc
ON performance_students(marks DESC);
```

Query:

```sql
SELECT *
FROM performance_students
ORDER BY marks DESC;
```

PostgreSQL may use the index to obtain rows in a useful order.

But it may still choose a sequential scan and sort if that is estimated to be cheaper.

### Important rule

An index can provide useful ordering, but it does not guarantee that PostgreSQL will use it.

---

# 📊 10. Aggregation Optimization

Consider:

```sql
SELECT
    department,
    AVG(marks)
FROM performance_students
GROUP BY department;
```

PostgreSQL may choose different aggregation strategies.

### HashAggregate

Conceptually, PostgreSQL maintains groups in a hash-based structure.

```text
INPUT ROWS
    |
    v
HASH BY DEPARTMENT
    |
    v
GROUP 1 → CSE
GROUP 2 → IT
GROUP 3 → ECE
GROUP 4 → ME
    |
    v
CALCULATE AVG
    |
    v
RESULT
```

### GroupAggregate

A GroupAggregate processes rows ordered by grouping keys.

```text
SORTED INPUT
     |
     v
DEPARTMENT GROUP 1
     |
     v
DEPARTMENT GROUP 2
     |
     v
DEPARTMENT GROUP 3
     |
     v
AGGREGATED RESULT
```

### Why does memory matter?

Hash aggregation can consume memory as the number of groups grows.

If memory is insufficient, PostgreSQL may use additional processing and temporary storage.

Sorting can also spill to disk when it exceeds available memory.

---

# 📈 11. Query Planner Statistics — PostgreSQL Cannot Guess Without Data

Imagine PostgreSQL must estimate how many rows satisfy:

```sql
SELECT *
FROM performance_students
WHERE department = 'CSE';
```

It needs information about the data distribution.

PostgreSQL collects statistics to support these estimates.

### ANALYZE

Run:

```sql
ANALYZE performance_students;
```

This collects statistics about table contents.

PostgreSQL uses these statistics when estimating query plans.

### Inspect statistics

```sql
SELECT
    attname,
    null_frac,
    n_distinct,
    most_common_vals,
    most_common_freqs,
    histogram_bounds
FROM pg_stats
WHERE tablename = 'performance_students';
```

Let's understand the columns.

| Column | Meaning |
|---|---|
| attname | Column name |
| null_frac | Estimated fraction of NULL values |
| n_distinct | Estimated number of distinct values, with special negative interpretation for a fraction of rows |
| most_common_vals | Most common values |
| most_common_freqs | Frequencies of common values |
| histogram_bounds | Histogram boundaries |

### Why is this important?

Suppose a department column contains:

```text
CSE = 70%
IT  = 15%
ECE = 10%
ME  = 5%
```

The planner should not assume every department appears equally often.

Data distribution matters.

### ANALYZE versus VACUUM

These commands have different purposes.

- `ANALYZE` collects planner statistics.
- `VACUUM` handles dead-tuple cleanup and related maintenance.

Autovacuum can perform both vacuuming and automatic analysis.

---

# 🧠 12. Data Skew — When Average Statistics Hide Reality

Imagine a university database contains 1 million student records.

```text
CSE = 700,000
IT  = 150,000
ECE = 100,000
ME  = 50,000
```

The distribution is uneven.

This is called data skew.

### Why does it matter?

A query searching for CSE may return a very large result set.

A query searching for ME may return a much smaller result set.

These two queries may benefit from different execution strategies.

```text
           DEPARTMENT
                |
       ┌────────┼────────┐
       |        |        |
       v        v        v
      CSE      IT       ME
       |        |        |
       v        v        v
    700K     150K      50K
```

### Extended statistics

When multiple columns are correlated, ordinary per-column statistics may be insufficient.

PostgreSQL supports extended statistics.

Example:

```sql
CREATE STATISTICS student_department_status_stats
    (dependencies, mcv, ndistinct)
ON department, account_status
FROM student_accounts;
```

Collect updated statistics:

```sql
ANALYZE student_accounts;
```

These statistics can help the planner understand relationships between columns.

### Important detail

Extended statistics do not solve every estimation problem.

Their usefulness depends on the actual query patterns and data distribution.

---

# 🧹 13. Autovacuum — Automatic Database Housekeeping

PostgreSQL uses MVCC.

When a row is updated, PostgreSQL generally creates a new row version.

When a row is deleted, the old row version cannot necessarily be removed immediately.

This creates dead tuples.

### Visualisation

```text
TABLE PAGE

ROW 1 → LIVE
ROW 2 → DEAD VERSION
ROW 3 → LIVE
ROW 4 → DEAD VERSION
ROW 5 → LIVE
```

Vacuum helps make dead-tuple space reusable and maintains visibility information.

### Autovacuum

PostgreSQL includes an automatic maintenance mechanism called autovacuum.

It performs:

- Vacuuming.
- Automatic ANALYZE.
- Related maintenance operations.

### Why is autovacuum important for performance?

Without appropriate maintenance:

- Dead tuples can accumulate.
- Tables and indexes can become inefficient.
- Planner statistics may become stale.
- Transaction ID wraparound risks can become serious.

### Inspect autovacuum-related information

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

### Important distinction

Autovacuum is not a magical performance repair tool.

It must be configured and monitored according to workload characteristics.

Long-running transactions and replication slots can also delay removal of old row versions.

---

# 🧮 14. work_mem — Give Operations Enough Working Memory

Imagine sorting 1 million student records.

The database needs working space to perform the sort.

PostgreSQL has a setting called:

```sql
SHOW work_mem;
```

`work_mem` controls the approximate amount of memory available to an individual sort or hash operation before it may need to use temporary files.

### Simple example

```sql
SET work_mem = '32MB';
```

Now a transaction can use this setting for eligible operations in its session.

### Important warning

`work_mem` is not a single global memory pool shared equally by every query.

A query can have multiple memory-intensive plan nodes.

Multiple sessions can execute such operations concurrently.

### Visualisation

```text
               DATABASE
                   |
       ┌───────────┼───────────┐
       |           |           |
       v           v           v
    SESSION 1   SESSION 2   SESSION 3
       |           |           |
       v           v           v
    SORT NODE   HASH NODE   SORT NODE
       |           |           |
       v           v           v
    MEMORY      MEMORY      MEMORY
```

Memory consumption can multiply across concurrent operations.

### Why not set it to 1 GB?

Because a high `work_mem` setting can cause excessive memory consumption under concurrency.

Tune it based on:

- Query patterns.
- Concurrent sessions.
- Number of memory-intensive nodes.
- Available system memory.
- Actual temporary-file usage.

### Inspect temporary activity

```sql
SELECT
    datname,
    temp_files,
    pg_size_pretty(temp_bytes) AS temporary_data
FROM pg_stat_database;
```

These counters are cumulative statistics, not a live measurement of one specific query.

---

# 🔁 15. CTE Optimization

You previously learned about Common Table Expressions.

Let's revisit them from a performance perspective.

Example:

```sql
WITH cse_students AS (
    SELECT *
    FROM performance_students
    WHERE department = 'CSE'
)
SELECT *
FROM cse_students
WHERE marks > 90;
```

A CTE gives a query a readable structure.

But does every CTE create a temporary physical table?

No.

In modern PostgreSQL, eligible non-recursive CTEs can be folded into the surrounding query.

### CTE folding

PostgreSQL may optimise the combined query rather than treating the CTE as a separate materialised result.

### MATERIALIZED

You can request materialisation:

```sql
WITH cse_students AS MATERIALIZED (
    SELECT *
    FROM performance_students
    WHERE department = 'CSE'
)
SELECT *
FROM cse_students
WHERE marks > 90;
```

### NOT MATERIALIZED

You can request that an eligible CTE be treated as an inline subquery:

```sql
WITH cse_students AS NOT MATERIALIZED (
    SELECT *
    FROM performance_students
    WHERE department = 'CSE'
)
SELECT *
FROM cse_students
WHERE marks > 90;
```

### When might materialisation help?

- An expensive CTE is referenced multiple times.
- Recomputing the same result would be costly.
- Materialisation is useful for the intended execution strategy.

### When might it hurt?

- It prevents useful predicate pushdown.
- It creates a large intermediate result.
- It prevents the planner from optimising the entire query together.

### Important principle

Readable SQL and efficient SQL are not enemies.

But you should understand how query structure affects optimisation.

---

# 🔍 16. Query Rewriting — Express the Same Requirement Better

Consider:

```sql
SELECT *
FROM performance_students
WHERE EXTRACT(YEAR FROM admission_date) = 2025;
```

The function is applied to the column.

A normal index on `admission_date` may not support this expression as effectively.

For a date range, a more index-friendly expression is often:

```sql
SELECT *
FROM performance_students
WHERE admission_date >= DATE '2025-01-01'
AND admission_date < DATE '2026-01-01';
```

Why?

The predicate compares the original column directly with a range.

### Another example — Avoid unnecessary columns

Instead of:

```sql
SELECT *
FROM performance_students
WHERE email = 'student100000@example.com';
```

If the application needs only the name:

```sql
SELECT student_name
FROM performance_students
WHERE email = 'student100000@example.com';
```

The second query requests less data.

It may also allow an appropriate covering index to help.

### Another example — Avoid unnecessary DISTINCT

Badly structured joins can produce duplicate rows.

Some developers add:

```sql
SELECT DISTINCT ...
```

without understanding why duplicates occur.

This can add sorting or hashing work.

Investigate the JOIN cardinality first.

Correct the query's relational logic rather than hiding the problem.

---

# 📄 17. Pagination Optimization

Imagine the application displays students in pages.

A common query is:

```sql
SELECT *
FROM performance_students
ORDER BY student_id
LIMIT 20 OFFSET 100000;
```

This requests page data after skipping 100,000 rows.

The database may need to process a substantial number of rows before returning the requested page.

### Keyset pagination

Instead, remember the last ID from the previous page.

```sql
SELECT *
FROM performance_students
WHERE student_id > 100000
ORDER BY student_id
LIMIT 20;
```

Because `student_id` is indexed as the primary key, PostgreSQL can potentially seek to the relevant position.

### Visualisation

```text
OFFSET PAGINATION

ROW 1
ROW 2
ROW 3
...
ROW 100000 → SKIP
ROW 100001 → RETURN
ROW 100002 → RETURN


KEYSET PAGINATION

LAST SEEN ID = 100000
          |
          v
FIND NEXT KEY
          |
          v
RETURN NEXT 20 ROWS
```

### Composite keyset pagination

If ordering uses multiple columns:

```sql
SELECT *
FROM performance_students
WHERE (marks, student_id) < (90, 1000)
ORDER BY marks DESC, student_id DESC
LIMIT 20;
```

A matching index could be:

```sql
CREATE INDEX idx_students_marks_id_desc
ON performance_students(marks DESC, student_id DESC);
```

This example assumes non-NULL ordering keys and consistent ordering directions.

### Important limitations

Keyset pagination:

- Requires a stable and deterministic ordering.
- Needs a unique tie-breaker.
- Must handle NULL ordering carefully.
- Requires cursor conditions that match the ORDER BY semantics.
- Does not automatically provide a consistent snapshot across separate requests.

---

# 🐌 18. Slow Query Investigation

Now let's investigate slow queries like professionals.

PostgreSQL provides several statistics facilities.

One important extension is:

`pg_stat_statements`

It tracks planning and execution statistics for SQL statements.

### Check whether it is installed

```sql
SELECT *
FROM pg_extension
WHERE extname = 'pg_stat_statements';
```

If it is available and configured, you can inspect query statistics.

Example:

```sql
SELECT
    query,
    calls,
    total_exec_time,
    mean_exec_time,
    rows
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```

This helps identify statements contributing substantial total execution time.

### Why total execution time matters

Consider:

| Query | Average duration | Calls |
|---|---:|---:|
| A | 500 ms | 2 |
| B | 10 ms | 100,000 |
| C | 100 ms | 10 |

Query A is slow individually.

But Query B may consume much more total database execution time because it executes so frequently.

### Professional investigation

Consider:

- Total execution time.
- Mean execution time.
- Number of calls.
- Rows returned.
- Planning overhead where tracked.
- Query variability.
- Application latency.
- Concurrent workload.

### Important setup note

`pg_stat_statements` must be installed and configured appropriately.

It commonly requires adding the module to `shared_preload_libraries` and restarting PostgreSQL, followed by creating the extension in the relevant database.

Do not assume it is enabled on every installation.

---

# 🧪 19. Practical Laboratory — DHritii Query Performance Lab

Now we will perform a proper experiment.

## Step 1 — Prepare a dataset

Use the table created in Module 16:

```sql
performance_students
```

If it does not exist, create it:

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

Insert 200,000 rows:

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

If the table already contains data, do not insert the same sample dataset repeatedly without understanding the resulting duplicates.

## Step 2 — Collect statistics

```sql
ANALYZE performance_students;
```

## Step 3 — Baseline query

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE email = 'student100000@example.com';
```

Record:

- Scan type.
- Estimated rows.
- Actual rows.
- Shared buffers.
- Execution time.

## Step 4 — Create an index

```sql
CREATE INDEX idx_perf_students_email
ON performance_students(email);
```

## Step 5 — Compare execution plans

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE email = 'student100000@example.com';
```

Compare the new plan with the baseline.

## Step 6 — Investigate JOIN performance

Create an enrollment table:

```sql
CREATE TABLE performance_enrollments (
    enrollment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id INTEGER NOT NULL,
    enrollment_date DATE NOT NULL
);
```

Insert sample enrollment data:

```sql
INSERT INTO performance_enrollments (
    student_id,
    course_id,
    enrollment_date
)
SELECT
    ((n - 1) % 200000) + 1,
    (n % 100) + 1,
    DATE '2025-01-01' + (n % 365)
FROM generate_series(1, 1000000) AS n;
```

Create an index:

```sql
CREATE INDEX idx_perf_enrollments_student
ON performance_enrollments(student_id);
```

Analyse:

```sql
ANALYZE performance_enrollments;
```

Test:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    s.student_name,
    e.course_id
FROM performance_students AS s
JOIN performance_enrollments AS e
    ON s.student_id = e.student_id
WHERE s.student_id = 1000;
```

Inspect the join strategy.

## Step 7 — Investigate aggregation

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    department,
    AVG(marks)
FROM performance_students
GROUP BY department;
```

Look for:

- HashAggregate.
- GroupAggregate.
- Sort.
- Temporary block activity.

## Step 8 — Investigate pagination

Offset:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
ORDER BY student_id
LIMIT 20 OFFSET 100000;
```

Keyset:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE student_id > 100000
ORDER BY student_id
LIMIT 20;
```

Compare the plans and measured behaviour.

## Step 9 — Inspect statistics

```sql
SELECT
    attname,
    n_distinct,
    most_common_vals,
    most_common_freqs
FROM pg_stats
WHERE tablename = 'performance_students';
```

## Step 10 — Document your findings

| Experiment | Before | After | Observation |
|---|---|---|---|
| Email search | No secondary index | B-tree index | Compare scan strategy |
| JOIN lookup | No FK-side index | Index on student_id | Compare join plan |
| Aggregation | Baseline | Statistics updated | Inspect aggregation |
| Pagination | OFFSET | Keyset | Compare row processing |
| Filtering | Initial statistics | Fresh ANALYZE | Compare estimates |

### Experimental discipline

- Run each query multiple times.
- Separate cold-cache and warm-cache observations where possible.
- Do not compare results from different data volumes.
- Keep track of database configuration.
- Inspect buffers, not only elapsed time.
- Avoid changing several settings simultaneously.
- Record both improvements and regressions.

---

# 🏭 20. Industry Case Study — Slow Learning Dashboard

DHritii has a dashboard query:

```sql
SELECT
    s.student_name,
    COUNT(e.enrollment_id) AS total_courses,
    AVG(r.marks) AS average_marks
FROM students s
LEFT JOIN enrollments e
    ON e.student_id = s.student_id
LEFT JOIN results r
    ON r.student_id = s.student_id
GROUP BY s.student_id, s.student_name;
```

It works, but becomes slow as data grows.

### Investigation 1 — Join multiplication

Suppose a student has:

- 5 enrollments.
- 4 examination result rows.

Joining both one-to-many relationships directly can produce 20 intermediate combinations.

That can inflate counts and distort averages.

This is not merely a performance problem; it is a correctness problem.

### Investigation 2 — Pre-aggregation

Aggregate each relationship before joining:

```sql
WITH enrollment_summary AS (
    SELECT
        student_id,
        COUNT(*) AS total_courses
    FROM enrollments
    GROUP BY student_id
),
result_summary AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM results
    GROUP BY student_id
)
SELECT
    s.student_name,
    COALESCE(e.total_courses, 0) AS total_courses,
    r.average_marks
FROM students s
LEFT JOIN enrollment_summary e
    ON e.student_id = s.student_id
LEFT JOIN result_summary r
    ON r.student_id = s.student_id;
```

Now each summary contains at most one row per student.

This avoids multiplying enrollment and result rows together.

### Investigation 3 — Supporting indexes

Potential indexes:

```sql
CREATE INDEX idx_enrollments_student
ON enrollments(student_id);
```

```sql
CREATE INDEX idx_results_student
ON results(student_id);
```

The primary key on `students.student_id` should already have an associated unique index.

### Investigation 4 — Measure

```sql
EXPLAIN (ANALYZE, BUFFERS)
WITH enrollment_summary AS (
    SELECT
        student_id,
        COUNT(*) AS total_courses
    FROM enrollments
    GROUP BY student_id
),
result_summary AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM results
    GROUP BY student_id
)
SELECT
    s.student_name,
    COALESCE(e.total_courses, 0),
    r.average_marks
FROM students s
LEFT JOIN enrollment_summary e
    ON e.student_id = s.student_id
LEFT JOIN result_summary r
    ON r.student_id = s.student_id;
```

### Engineering conclusion

The correct optimisation may involve:

- Correcting relational logic.
- Reducing intermediate rows.
- Adding suitable indexes.
- Improving planner statistics.
- Avoiding unnecessary columns.
- Measuring the complete workload.

A faster incorrect query is not an optimisation. 😭

---

# ⚠️ 21. Common Query Performance Mistakes

| Mistake | Consequence | Better engineering approach |
|---|---|---|
| Adding indexes without measurement | Write overhead and storage waste | Inspect execution plans |
| Assuming Seq Scan is bad | May cause unnecessary indexes | Evaluate selectivity and cost |
| Ignoring row estimates | Poor planner decisions remain hidden | Compare estimated and actual rows |
| Using SELECT * everywhere | Unnecessary data retrieval | Select required columns |
| Excessive OFFSET pagination | Increasing skipped-row work | Consider keyset pagination |
| Increasing work_mem blindly | Memory pressure under concurrency | Measure sort/hash spills |
| Adding DISTINCT to hide JOIN errors | Extra processing and incorrect assumptions | Fix join cardinality |
| Ignoring ANALYZE | Stale planner estimates | Maintain statistics |
| Forcing join algorithms | Can make plans worse | Let planner choose unless testing |
| Ignoring application call frequency | Repeated expensive execution | Analyse total workload cost |

---

# 🧪 22. Troubleshooting Laboratory

## Problem A — Query is slow despite an index

Investigate:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
WHERE department = 'CSE';
```

Possible explanations:

- Large proportion of rows match.
- Sequential scan is cheaper.
- Statistics are inaccurate.
- The index does not match the expression or operator.
- Heap access dominates.

## Problem B — Estimated rows differ dramatically from actual rows

Run:

```sql
ANALYZE performance_students;
```

Inspect:

```sql
SELECT *
FROM pg_stats
WHERE tablename = 'performance_students';
```

If multiple columns are correlated, investigate extended statistics.

## Problem C — Query uses temporary files

Inspect the plan:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM performance_students
ORDER BY marks DESC;
```

Look for sort or hash operations and temporary blocks.

Do not immediately increase `work_mem` without examining concurrency and available memory.

## Problem D — Query becomes slower after adding indexes

Investigate:

- Additional write overhead.
- Larger cache footprint.
- Index maintenance.
- Planner choice.
- Increased storage activity.

An index can improve reads while making the overall workload slower.

## Problem E — Dashboard query executes thousands of times

Investigate application-level repeated queries.

Possible causes include:

- N+1 query patterns.
- Repeated identical lookups.
- Unnecessary per-row database calls.
- Missing application caching.
- Poor batching.

Database performance is not only about SQL syntax.

Application/database interaction patterns matter too.

---

# 📊 23. Benchmarking — How to Prove an Optimization Works

Suppose someone says:

> I changed the query, and it is 10 times faster! 🚀

Ask:

- What dataset was used?
- How many times was the query executed?
- Was the cache warm?
- Were the same rows returned?
- Was the database under the same workload?
- Were buffers measured?
- Was planning time included?
- Did write performance get worse?

### A simple benchmark protocol

1. Prepare a repeatable dataset.
2. Record PostgreSQL version and configuration.
3. Record the original execution plan.
4. Execute repeated baseline measurements.
5. Apply one optimisation.
6. Collect the new execution plan.
7. Repeat measurements.
8. Compare result correctness.
9. Compare execution time and buffers.
10. Measure relevant write and storage costs.

### Performance metrics

| Metric | Why it matters |
|---|---|
| Execution time | Query duration |
| Planning time | Optimisation overhead |
| Actual rows | Work produced |
| Estimated rows | Planner assumptions |
| Shared buffers | Cache and page access |
| Temporary blocks | Spill activity |
| Calls | Query frequency |
| Total execution time | Aggregate workload cost |
| Index size | Storage overhead |
| Write latency | Index maintenance impact |

### Useful tools

- `EXPLAIN`.
- `EXPLAIN ANALYZE`.
- `pg_stat_statements`.
- `pg_stat_activity`.
- `pg_stat_database`.
- `pg_stat_user_tables`.
- `pg_stat_user_indexes`.
- `pg_stat_io` where available in supported PostgreSQL versions.
- External benchmarking tools such as pgbench.

---

# 🔐 24. Production Engineering Considerations

Optimising a query in a local laboratory is different from optimising a production database.

Production systems have:

- Concurrent users.
- Variable workloads.
- Connection pools.
- Long-running transactions.
- Replication.
- Background maintenance.
- Resource limits.
- Availability requirements.

### Before changing production settings

Ask:

1. What problem are we solving?
2. How was it measured?
3. Which query or operation is responsible?
4. Does the change affect concurrent workloads?
5. Can it increase memory usage?
6. Does it affect write performance?
7. Can it be rolled back safely?
8. How will we monitor the result?

### Never use these as blind fixes

```sql
SET work_mem = '1GB';
```

```sql
SET max_parallel_workers_per_gather = 16;
```

```sql
SET enable_seqscan = OFF;
```

These are not universal performance solutions.

Planner switches can be useful for controlled experiments, but disabling plan options to force a desired execution strategy is not a substitute for proper diagnosis.

---

# 📝 25. AKTU Examination Preparation

## Important theory questions

### Q1. Define query optimization.

Query optimization is the process of selecting an efficient execution strategy for a database query while preserving the required result.

### Q2. What is EXPLAIN?

EXPLAIN displays the estimated execution plan selected by PostgreSQL.

### Q3. What is EXPLAIN ANALYZE?

EXPLAIN ANALYZE executes a query and reports actual execution statistics along with its plan.

### Q4. What is a query planner?

The query planner evaluates alternative execution strategies and selects a plan based on estimated costs.

### Q5. What is a sequential scan?

A sequential scan reads table pages and checks rows against the query conditions.

### Q6. Explain Nested Loop Join.

A Nested Loop Join processes rows from an outer input and searches for matching rows in an inner input.

### Q7. Explain Hash Join.

A Hash Join builds a hash structure from one input and probes it using rows from another input.

### Q8. Explain Merge Join.

A Merge Join processes suitably ordered inputs and matches rows based on their join keys.

### Q9. What is ANALYZE?

ANALYZE collects statistics about table contents for query planning.

### Q10. What is autovacuum?

Autovacuum is PostgreSQL's automatic maintenance mechanism for vacuuming and analysing tables.

### Q11. What is work_mem?

`work_mem` controls the approximate memory available to an individual sort or hash operation before temporary storage may be required.

### Q12. What is query pagination?

Pagination retrieves a limited subset of rows, usually as pages of results.

---

# 🧠 26. GATE-Style Conceptual Questions

**Q1.** Does EXPLAIN execute a query?

**Answer:** No.

**Q2.** Does EXPLAIN ANALYZE execute a query?

**Answer:** Yes.

**Q3.** Are planner cost units expressed in milliseconds?

**Answer:** No.

**Q4.** Which join algorithm builds a hash structure?

**Answer:** Hash Join.

**Q5.** Which join algorithm repeatedly searches the inner input for outer rows?

**Answer:** Nested Loop Join.

**Q6.** What does ANALYZE collect?

**Answer:** Planner statistics about table data.

**Q7.** Can stale statistics contribute to incorrect row estimates?

**Answer:** Yes.

**Q8.** Does a shared buffer read always mean physical disk access?

**Answer:** No.

**Q9.** Can an operation spill to temporary storage when working memory is insufficient?

**Answer:** Yes.

**Q10.** Is increasing work_mem always beneficial?

**Answer:** No.

---

# 🧠 27. Knowledge Check

Try these without looking at the answers. 😈

### Question 1

Which command displays an estimated execution plan?

A. VACUUM  
B. EXPLAIN  
C. REINDEX  
D. COMMIT

### Question 2

Which command executes a query and reports actual execution statistics?

A. EXPLAIN ANALYZE  
B. SHOW  
C. DESCRIBE  
D. GRANT

### Question 3

Which join algorithm builds a hash table?

A. Merge Join  
B. Nested Loop  
C. Hash Join  
D. Cross Join

### Question 4

Which PostgreSQL command collects planner statistics?

A. ANALYZE  
B. DROP  
C. TRUNCATE  
D. REVOKE

### Question 5

What does `work_mem` primarily control?

A. Total database storage  
B. Memory available to individual sort and hash operations  
C. Number of databases  
D. Maximum table size

### Question 6

What is a major disadvantage of excessive OFFSET pagination?

A. It always causes syntax errors  
B. It may require processing many skipped rows  
C. It deletes old rows  
D. It disables indexes

### Question 7

Which tool can track aggregate SQL statement statistics?

A. pg_stat_statements  
B. pg_hba.conf  
C. initdb  
D. pg_dump

### Question 8

What does a large estimated-versus-actual row difference suggest?

A. The query is definitely correct  
B. The database is corrupted  
C. Planner estimation may be inaccurate  
D. All indexes are invalid

**Answer key:** 1-B, 2-A, 3-C, 4-A, 5-B, 6-B, 7-A, 8-C.

---

# 🧪 28. Independent Engineering Challenges

## Beginner Challenges

1. Run EXPLAIN on five different SELECT queries.
2. Identify Sequential Scan and Index Scan.
3. Compare estimated and actual rows.
4. Inspect shared buffer statistics.
5. Run ANALYZE and inspect pg_stats.

## Intermediate Challenges

6. Compare Nested Loop and Hash Join plans.
7. Investigate a query containing GROUP BY.
8. Investigate an expensive ORDER BY.
9. Compare OFFSET and keyset pagination.
10. Investigate a query using a CTE.
11. Create extended statistics for correlated columns.
12. Inspect temporary block activity.
13. Investigate the effect of an additional index.

## Advanced Challenges

14. Install and configure pg_stat_statements in a test environment.
15. Identify statements with high total execution time.
16. Investigate an inaccurate row estimate.
17. Benchmark an indexing change.
18. Investigate a memory-intensive hash operation.
19. Identify an N+1 query pattern in an application.
20. Document an optimisation decision using measured evidence.

## Professional Challenge — DHritii Performance Investigation

Build a university dashboard workload with:

- Students.
- Enrollments.
- Courses.
- Examination results.
- Activity logs.
- Account information.

Create at least five intentionally inefficient queries.

For each query:

1. Document the business requirement.
2. Record the original SQL.
3. Capture EXPLAIN ANALYZE output.
4. Identify the expensive plan nodes.
5. Explain estimated-versus-actual row differences.
6. Investigate buffer activity.
7. Identify the bottleneck.
8. Propose one optimisation.
9. Implement the optimisation.
10. Verify that results remain correct.
11. Measure the new execution plan.
12. Document performance and resource trade-offs.

Your final deliverable should be an engineering report, not simply a collection of faster-looking queries.

---

# 🏆 29. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Query execution pipeline | Explain parsing through execution |
| Query planning | Explain cost-based planning |
| EXPLAIN | Read estimated plans |
| EXPLAIN ANALYZE | Read actual execution statistics |
| BUFFERS | Interpret shared and temporary buffers |
| Row estimates | Compare estimated and actual rows |
| Sequential scans | Diagnose scan selection |
| Index scans | Investigate index usage |
| Nested Loop | Explain its execution |
| Hash Join | Explain build and probe |
| Merge Join | Explain ordered matching |
| Sorting | Investigate Sort nodes |
| Aggregation | Understand HashAggregate and GroupAggregate |
| Statistics | Use ANALYZE and pg_stats |
| Extended statistics | Investigate correlated columns |
| Autovacuum | Understand automatic maintenance |
| work_mem | Understand memory pressure |
| CTE optimisation | Understand materialisation and folding |
| Pagination | Implement keyset pagination |
| Slow-query analysis | Use pg_stat_statements |
| Benchmarking | Produce repeatable measurements |

### Mastery levels

- **Level 1 — Understand:** Explain the planner and execution pipeline.
- **Level 2 — Implement:** Inspect and optimise practical SQL queries.
- **Level 3 — Engineer:** Diagnose inaccurate estimates and expensive execution plans.
- **Level 4 — Professional readiness:** Produce evidence-based performance improvements.

---

# 🔗 30. Knowledge Bridge — Module 18

Congratulations! 🎉

You now know how to investigate PostgreSQL query execution rather than guessing what happens internally.

But query performance is only one part of database engineering.

Consider this situation:

A student submits an examination form.

At the same time:

- Another transaction updates the student's profile.
- The examination system reserves a seat.
- A payment request is processed.
- A background service updates the registration status.

What happens when multiple transactions access the same data?

Can two users accidentally reserve the same seat?

Can an update overwrite another update?

Can deadlocks occur?

How does PostgreSQL maintain correctness under concurrent access?

These questions take us into transaction and concurrency engineering.

## Next Module 18 — Transaction Management, Isolation and Concurrency Engineering

We'll explore:

- Transaction lifecycle.
- BEGIN, COMMIT and ROLLBACK.
- ACID properties in practical systems.
- Transaction isolation.
- Read phenomena.
- MVCC and snapshots.
- Concurrent transactions.
- Row-level and table-level locks.
- Lock modes.
- Deadlocks.
- Lock waits.
- Optimistic and pessimistic concurrency.
- SELECT FOR UPDATE.
- SELECT FOR SHARE.
- SKIP LOCKED.
- NOWAIT.
- Lost updates.
- Write skew.
- Serializable execution.
- Transaction debugging.
- Production concurrency scenarios.

---

# ❤️ Final Engineering Reminder

A database engineer does not optimise queries by randomly adding indexes or increasing memory settings. 🧠

They follow a disciplined process:

```text
OBSERVE
   |
   v
MEASURE
   |
   v
UNDERSTAND
   |
   v
DIAGNOSE
   |
   v
OPTIMISE
   |
   v
VERIFY
   |
   v
MONITOR
```

Remember these four principles:

**1. EXPLAIN shows the plan; EXPLAIN ANALYZE provides execution evidence.** 🔬

**2. Estimated rows and actual rows tell you whether the planner understood your data.** 📊

**3. A faster query is not an optimisation if it returns incorrect results.** ⚖️

**4. Performance improvements must be measured under realistic workloads.** 🚀

You are no longer just learning how to write SQL.

You are learning how to investigate and engineer the behaviour of a real database system. ❤️
