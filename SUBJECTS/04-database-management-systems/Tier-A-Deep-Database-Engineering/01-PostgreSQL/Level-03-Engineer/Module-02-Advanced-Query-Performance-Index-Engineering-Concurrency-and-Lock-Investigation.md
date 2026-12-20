# ⚡ PostgreSQL L3 — Module 02
# Advanced Query Performance, Index Engineering, Concurrency and Lock Investigation

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L3 — Engineer  
**Module:** 02 of 03  
**Prerequisite:** L3 Module 01 — PostgreSQL Internals, MVCC, Storage, WAL and Vacuum Diagnostics

---

# 🚀 1. Welcome to Advanced PostgreSQL Performance Engineering

Imagine DHritii Companion OS has become popular.

Initially, only 20 students use the application.

Everything works smoothly.

Then:

- 500 students start using it.
- 5,000 students start practising coding.
- 20,000 students access learning dashboards.
- Thousands of requests arrive simultaneously.
- Analytics queries become increasingly complex.

Suddenly, something strange happens. 😭

A query that previously took 20 milliseconds now takes 2 seconds.

Another query takes 15 seconds.

CPU usage increases.

Some users experience timeouts.

Other users report that the application is waiting for database responses.

The development team starts suggesting solutions:

- Add indexes everywhere.
- Increase RAM.
- Increase `work_mem`.
- Increase `max_connections`.
- Restart PostgreSQL.
- Rewrite every query.

But which solution is actually correct?

**We don't guess. We investigate.** 🔍

That is the fundamental principle of this module.

## 🎯 Your engineering mission

By the end of this module, you should be able to:

1. Understand PostgreSQL's advanced query-planning behaviour.
2. Investigate incorrect cardinality estimates.
3. Understand how indexes work internally.
4. Select appropriate index types.
5. Diagnose expensive joins and aggregations.
6. Investigate memory-intensive queries.
7. Understand parallel query execution.
8. Diagnose query-plan regressions.
9. Investigate locks and blocking chains.
10. Reproduce and understand deadlocks.
11. Investigate serialization failures.
12. Benchmark database performance correctly.
13. Prove whether an optimisation actually improved the workload.

---

# 🗺️ 2. The Performance Engineering Map

We will divide this module into five connected engineering domains.

```text
          POSTGRESQL PERFORMANCE ENGINEERING
                         |
       ┌─────────────────┼──────────────────┐
       |                 |                  |
       v                 v                  v
   QUERY PLANNER      INDEX ENGINEERING   CONCURRENCY
       |                 |                  |
       v                 v                  v
   QUERY EXECUTION   DATA ACCESS PATHS    LOCK MANAGER
       |                 |                  |
       └─────────────────┼──────────────────┘
                         |
                         v
                 RESOURCE DIAGNOSTICS
                         |
                         v
                 BENCHMARK ENGINEERING
                         |
                         v
                PERFORMANCE IMPROVEMENT
```

We will approach each domain through a repeated engineering cycle:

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
FORM HYPOTHESIS
   |
   v
TEST HYPOTHESIS
   |
   v
IMPLEMENT CHANGE
   |
   v
MEASURE AGAIN
   |
   v
ACCEPT OR REJECT CHANGE
```

This is important because an optimisation that sounds clever may actually make the system slower.

---

# 🧩 PART A — ADVANCED QUERY PLANNER ENGINEERING

# 3. First Understand the Query Planner

Remember the query-processing pipeline from Module 01:

```text
SQL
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
EXECUTOR
 |
 v
RESULT
```

The planner is responsible for selecting an execution strategy.

Consider:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

PostgreSQL needs to determine how to locate student 101.

It may consider:

- Sequential Scan.
- Index Scan.
- Bitmap Index Scan.

Which one should it choose?

That depends on estimated execution cost.

## 3.1 What is a Query Execution Plan?

A query execution plan is a tree of operations PostgreSQL intends to perform.

Example:

```text
Index Scan using students_pkey on students
    Index Cond: (student_id = 101)
```

This tells us that PostgreSQL intends to use the primary-key index to locate the requested row.

A more complex query might produce:

```text
Hash Join
  Hash Cond: (e.student_id = s.student_id)
  |
  |-- Seq Scan on enrollments e
  |
  |-- Hash
       |
       |-- Seq Scan on students s
```

This is a tree of execution operations, not simply a list of SQL statements.

## 3.2 Why does the planner exist?

Imagine searching a library containing 10 million books.

You could:

1. Check every book one by one.
2. Use a catalogue.
3. Use a sorted index.
4. Search a smaller category first.

Different approaches have different costs.

The planner performs a similar decision-making process for database operations.

---

# 4. What Is Cost-Based Optimisation?

PostgreSQL uses a cost-based query planner.

It estimates the cost of different execution strategies and selects a plan according to its cost model.

Important estimated cost components include:

- Page access.
- CPU operations.
- Tuple processing.
- Expression evaluation.
- Sorting.
- Hashing.
- Join operations.

## 4.1 Cost is not execution time

Consider:

```text
Seq Scan on students
(cost=0.00..250.00 rows=10000 width=80)
```

What does this mean?

| Field | Meaning |
|---|---|
| 0.00 | Estimated startup cost |
| 250.00 | Estimated total cost |
| 10000 | Estimated output rows |
| 80 | Estimated average row width in bytes |

The cost values are planner units.

They are not milliseconds.

For example:

```text
cost = 250
```

does not mean the query takes 250 ms.

It is an internal estimate used for comparing plans.

## 4.2 Startup cost versus total cost

**Startup cost:** Estimated cost before the node can return its first row.

**Total cost:** Estimated cost to execute the node completely.

Imagine a sort operation.

It may need to process a large input before returning the first sorted row.

Therefore, its startup cost can be substantial.

A LIMIT query may favour a plan with lower startup cost if it can stop early.

## 4.3 Why does this matter?

Two plans may have different characteristics:

| Plan | Startup cost | Total cost |
|---|---:|---:|
| Plan A | 10 | 500 |
| Plan B | 100 | 300 |

Plan A can begin returning rows earlier.

Plan B may be cheaper when fully executed.

The correct choice depends on the query and its expected execution behaviour.

---

# 5. Cardinality Estimation — How Many Rows Will Match?

This is one of the most important concepts in query optimisation.

**Cardinality** refers to the number of rows in a relation or intermediate query result.

Suppose:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

PostgreSQL must estimate how many rows will match.

Imagine the table contains 100,000 students.

The planner might estimate:

```text
Estimated rows = 20,000
```

But actual execution returns:

```text
Actual rows = 75,000
```

That is a substantial estimation error.

Why does it matter?

Because the planner may select an unsuitable join strategy or access path based on its estimate.

## 5.1 Estimated rows versus actual rows

Inspect:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department = 'CSE';
```

Conceptual output:

```text
Seq Scan on students
(cost=0.00..1800.00 rows=20000 width=80)
(actual time=0.020..45.000 rows=75000 loops=1)
```

Compare:

| Metric | Estimated | Actual |
|---|---:|---:|
| Rows | 20,000 | 75,000 |
| Time | Not directly measured | 45 ms |

The planner expected 20,000 rows but received 75,000.

This difference may explain a poor downstream plan.

## 5.2 Why can estimates be wrong?

Possible reasons include:

- Outdated statistics.
- Highly skewed data.
- Correlated columns.
- Parameter-sensitive distributions.
- Insufficient statistics target.
- Complex expressions.
- Data distribution changes.
- Estimation limitations.

A good engineer does not immediately blame the planner.

First, investigate the statistics and workload.

---

# 6. PostgreSQL Statistics — The Planner's Information Source

PostgreSQL maintains statistics to help the planner estimate query behaviour.

The `ANALYZE` command collects these statistics.

```sql
ANALYZE students;
```

You can inspect some statistics through `pg_stats`.

```sql
SELECT
    tablename,
    attname,
    null_frac,
    n_distinct,
    most_common_vals,
    most_common_freqs,
    histogram_bounds,
    correlation
FROM pg_stats
WHERE tablename = 'students';
```

Let's understand these fields.

| Field | Meaning |
|---|---|
| null_frac | Estimated fraction of NULL values |
| n_distinct | Estimated number of distinct values |
| most_common_vals | Most common values |
| most_common_freqs | Frequencies of common values |
| histogram_bounds | Histogram boundaries |
| correlation | Relationship between logical value ordering and physical row ordering |

## 6.1 What is data skew?

Imagine a university has 100,000 students.

Distribution:

| Department | Students |
|---|---:|
| CSE | 70,000 |
| ECE | 10,000 |
| ME | 8,000 |
| Civil | 7,000 |
| Others | 5,000 |

The distribution is uneven.

CSE is much more common than other departments.

This is called data skew.

If the planner assumes values are distributed uniformly, estimates may be inaccurate.

## 6.2 Why do Most Common Values matter?

PostgreSQL stores information about frequently occurring values.

This allows the planner to distinguish between:

```sql
WHERE department = 'CSE'
```

and:

```sql
WHERE department = 'Civil'
```

The selectivity of these conditions can be very different.

---

# 7. Correlated Columns and Extended Statistics

Now consider:

```sql
SELECT *
FROM students
WHERE country = 'India'
  AND state = 'Uttar Pradesh';
```

Suppose most students in the database are from India.

Within the Indian student population, a significant percentage are from Uttar Pradesh.

The values of `country` and `state` are related.

They are not independent.

A planner that estimates the two conditions independently may misestimate the number of matching rows.

## 7.1 What are extended statistics?

PostgreSQL supports extended statistics for relationships between multiple columns.

Example:

```sql
CREATE STATISTICS students_location_stats
    (dependencies, mcv, ndistinct)
ON country, state
FROM students;
```

Then:

```sql
ANALYZE students;
```

Inspect the statistics object:

```sql
SELECT *
FROM pg_statistic_ext
WHERE stxname = 'students_location_stats';
```

PostgreSQL supports different extended-statistics kinds.

| Statistics kind | Purpose |
|---|---|
| dependencies | Functional-dependency information |
| mcv | Multicolumn most-common-value information |
| ndistinct | Distinct-count information for column combinations |

### Important limitation

Extended statistics help with supported estimation problems.

They do not automatically solve every correlation or join-estimation problem.

---

# 8. Selectivity — How Much Data Does a Condition Match?

Selectivity describes the fraction of rows expected to satisfy a condition.

Conceptually:

```text
Selectivity =
Estimated matching rows
-----------------------
Total estimated rows
```

Example:

A table contains 100,000 rows.

A condition is expected to match 1,000 rows.

```text
Selectivity = 1,000 / 100,000

Selectivity = 0.01

Selectivity = 1%
```

A highly selective condition matches a small proportion of rows.

A low-selectivity filter matches a large proportion.

## Why does selectivity matter?

An index is often useful when a query needs a relatively small subset of a table.

If a condition matches most of the table, a sequential scan may be cheaper.

But selectivity is only one consideration.

Page layout, cache state, tuple width, correlation, index type and query shape also matter.

**An index is not automatically faster just because it exists.** ⚠️

---

# 🧪 LAB 01 — Investigate Planner Estimates

## Objective

Create an uneven data distribution and inspect PostgreSQL's estimates.

### Step 1 — Create a test table

```sql
CREATE TABLE planner_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department TEXT NOT NULL,
    marks INTEGER NOT NULL
);
```

### Step 2 — Insert skewed data

```sql
INSERT INTO planner_lab (department, marks)
SELECT
    CASE
        WHEN g <= 70000 THEN 'CSE'
        WHEN g <= 80000 THEN 'ECE'
        WHEN g <= 88000 THEN 'ME'
        WHEN g <= 95000 THEN 'CIVIL'
        ELSE 'OTHER'
    END,
    (g % 101)
FROM generate_series(1, 100000) AS g;
```

### Step 3 — Collect statistics

```sql
ANALYZE planner_lab;
```

### Step 4 — Inspect statistics

```sql
SELECT
    attname,
    null_frac,
    n_distinct,
    most_common_vals,
    most_common_freqs
FROM pg_stats
WHERE tablename = 'planner_lab';
```

### Step 5 — Compare query plans

```sql
EXPLAIN ANALYZE
SELECT *
FROM planner_lab
WHERE department = 'CSE';
```

```sql
EXPLAIN ANALYZE
SELECT *
FROM planner_lab
WHERE department = 'OTHER';
```

### Your investigation

Record:

1. Estimated rows.
2. Actual rows.
3. Estimated cost.
4. Actual execution time.
5. Chosen scan type.
6. Whether the estimate was accurate.

### Cleanup

```sql
DROP TABLE planner_lab;
```

---

# ⚙️ PART B — ADVANCED QUERY EXECUTION

# 9. Understanding PostgreSQL Join Algorithms

You already know SQL JOIN syntax.

Now we will understand how PostgreSQL executes joins.

Three important join algorithms are:

1. Nested Loop Join.
2. Hash Join.
3. Merge Join.

These are execution strategies, not different SQL JOIN types.

---

# 10. Nested Loop Join

Imagine you have two tables.

**Students:**

| student_id | name |
|---:|---|
| 1 | Aman |
| 2 | Ravi |
| 3 | Sneha |

**Enrollments:**

| student_id | course |
|---:|---|
| 1 | DBMS |
| 2 | OS |
| 3 | CN |

A nested loop conceptually compares rows from one input with rows from another input.

```text
             OUTER INPUT
                  |
                  v
             ROW 1
                  |
                  v
             INNER INPUT
                  |
                  v
             MATCHES
                  |
                  v
             ROW 2
                  |
                  v
             INNER INPUT
                  |
                  v
             MATCHES
                  |
                  v
                ...
```

Conceptual algorithm:

```text
FOR each row in outer relation:
    FOR each matching row in inner relation:
        output joined row
```

## 10.1 Complexity intuition

If both inputs contain N and M rows, a naive nested loop can require approximately:

```text
N × M
```

comparisons.

But PostgreSQL can use an index on the inner relation.

Then a nested loop may be extremely efficient when the outer input is small.

## 10.2 When is it useful?

- Small outer input.
- Efficient indexed lookups.
- Selective conditions.
- Small result sets.

## 10.3 When can it become expensive?

When the outer input contains many rows and each iteration performs expensive inner work.

---

# 11. Hash Join

Hash Join is commonly used for equality joins.

Imagine PostgreSQL builds a hash table from one input.

Then it probes that hash table using rows from the other input.

```text
          BUILD INPUT
               |
               v
         CREATE HASH TABLE
               |
               v
        ┌───────────────┐
        │ HASH TABLE    │
        │               │
        │ key → bucket  │
        └───────────────┘
               |
               v
         PROBE INPUT
               |
               v
         HASH LOOKUP
               |
               v
         MATCHING ROWS
```

## 11.1 Example

```sql
SELECT
    s.student_name,
    e.course_id
FROM students AS s
JOIN enrollments AS e
    ON e.student_id = s.student_id;
```

PostgreSQL may choose a Hash Join if its cost model considers it suitable.

## 11.2 Why can Hash Join become expensive?

The hash table needs memory.

If it cannot fit comfortably within the available memory budget, PostgreSQL may use batching and temporary storage.

This can increase I/O.

## 11.3 What is a Hash Join spill?

A spill occurs when a hash operation requires more memory than can be handled in memory and uses temporary files or additional batches.

You may see information in an execution plan such as:

```text
Hash
  Buckets: 65536
  Batches: 8
  Memory Usage: 2048kB
```

The exact output depends on PostgreSQL version and plan.

Multiple batches can indicate that the hash operation required partitioning its work.

Do not assume every multi-batch hash join is automatically a problem; interpret it in workload context.

---

# 12. Merge Join

Merge Join uses ordered inputs.

Imagine both tables are sorted by `student_id`.

PostgreSQL can walk through both inputs and match corresponding keys.

```text
STUDENTS                 ENROLLMENTS
-----------              -----------
1                        1
2                        2
3                        3
4                        4
         \              /
          \            /
           v          v
             MERGE
               |
               v
          JOIN RESULTS
```

## When is it useful?

- Both inputs are already ordered appropriately.
- Sorting cost is reasonable.
- Large inputs need to be joined.
- Suitable indexes or ordered access paths exist.

If the inputs are not ordered, sorting may be required.

---

# 13. Compare Join Algorithms

| Property | Nested Loop | Hash Join | Merge Join |
|---|---|---|---|
| Main approach | Repeated inner lookup | Hash table | Ordered matching |
| Typical use | Small outer input | Equality joins | Ordered inputs |
| Index useful | Often | Not required for basic hash strategy | Can provide ordered input |
| Memory demand | Usually lower | Hash-table memory | Sorting may need memory |
| Spill risk | Depends on inner operations | Hash batching | Sort spilling |
| Large inputs | Depends heavily on access path | Often useful | Often useful |

### Engineering lesson

Do not manually force a join algorithm just because it sounds faster.

First inspect the actual plan, estimates, row counts and resource behaviour.

---

# 14. Sorting and Aggregation Internals

Queries often need sorting or grouping.

Example:

```sql
SELECT *
FROM students
ORDER BY marks DESC;
```

PostgreSQL may use a Sort node.

For grouping:

```sql
SELECT
    department,
    COUNT(*)
FROM students
GROUP BY department;
```

PostgreSQL may use:

- HashAggregate.
- GroupAggregate.

## 14.1 HashAggregate

HashAggregate groups rows using a hash-based structure.

It can be efficient when the number of groups and memory requirements are manageable.

## 14.2 GroupAggregate

GroupAggregate processes input ordered by grouping keys.

The input may come from:

- An index.
- A sort operation.
- Another ordered plan node.

## 14.3 Sort spill

Suppose a query needs to sort millions of rows.

If available memory is insufficient, PostgreSQL may use temporary files.

This can increase execution time.

Inspect plans:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
ORDER BY marks DESC;
```

Look for sort information such as:

```text
Sort Method: external merge
Disk: 40960kB
```

This indicates that an external sort used disk.

It does not automatically prove that increasing `work_mem` is the correct fix.

---

# 15. work_mem — Understand It Before Changing It

`work_mem` is an important PostgreSQL setting.

It controls the approximate amount of memory available to certain query operations before they need to use temporary storage.

Examples include:

- Sort operations.
- Hash joins.
- Hash aggregation.
- Some other executor operations.

Inspect:

```sql
SHOW work_mem;
```

## 15.1 The common misconception

Many beginners think:

> work_mem = total memory PostgreSQL can use for a query.

That is incorrect.

A single query can contain multiple memory-consuming operations.

Multiple sessions can run such queries simultaneously.

Therefore, total memory consumption can be substantially greater than one `work_mem` setting.

### Example

Suppose:

- `work_mem` = 32 MB.
- 20 active sessions.
- Each session runs two eligible operations that each consume approximately the configured allowance.

A simplified upper-bound illustration is:

```text
20 sessions × 2 operations × 32 MB

= 1280 MB
```

This is an illustration, not a guaranteed allocation or exact server-memory prediction.

Actual memory usage depends on execution plans, operation behaviour and memory contexts.

## 15.2 Safe investigation

You can test a session-level setting:

```sql
BEGIN;

SET LOCAL work_mem = '32MB';

EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
ORDER BY marks DESC;

ROLLBACK;
```

Use realistic data and concurrency before making global configuration changes.

---

# 16. Parallel Query Execution

PostgreSQL can execute eligible query operations using parallel workers.

Imagine one large query processing a large dataset.

Instead of one worker performing all work, PostgreSQL may divide eligible work across multiple processes.

```text
              QUERY
                |
                v
          GATHER NODE
                |
       ┌────────┼────────┐
       |        |        |
       v        v        v
    WORKER 1 WORKER 2 WORKER 3
       |        |        |
       v        v        v
    PART 1   PART 2   PART 3
       |        |        |
       └────────┼────────┘
                |
                v
          COMBINE RESULTS
```

This is a conceptual illustration.

Actual parallel plans can contain `Gather`, `Gather Merge` and parallel-aware plan nodes.

## 16.1 Important parallel settings

```sql
SHOW max_parallel_workers;

SHOW max_parallel_workers_per_gather;

SHOW max_worker_processes;

SHOW parallel_setup_cost;

SHOW parallel_tuple_cost;
```

## 16.2 Why doesn't every query use parallel workers?

Parallel execution has overhead.

PostgreSQL must:

- Launch or assign workers.
- Coordinate work.
- Exchange results.
- Combine output.
- Manage parallel execution resources.

For small queries, this overhead may be greater than the benefit.

Some query operations and functions also restrict parallel execution.

## 16.3 When can parallelism help?

- Large table scans.
- Large aggregations.
- Eligible analytical queries.
- Workloads with enough CPU capacity.
- Operations that can be divided efficiently.

## 16.4 When can parallelism hurt?

- Small queries.
- CPU-saturated servers.
- Excessive worker contention.
- Memory-intensive parallel operations.
- Workloads where coordination dominates useful work.

---

# 17. JIT Compilation

PostgreSQL supports Just-In-Time compilation for eligible query operations.

JIT can compile certain expressions and operations into machine code.

The idea is to reduce repeated interpretation overhead for suitable workloads.

Inspect:

```sql
SHOW jit;
```

JIT is not guaranteed to improve every query.

For short queries, compilation overhead may exceed the time saved.

For sufficiently expensive workloads, JIT may provide benefits.

Always measure before changing JIT configuration.

---

# 18. Generic and Custom Plans

PostgreSQL supports prepared statements.

A prepared statement separates query parsing/planning from repeated execution.

Example:

```sql
PREPARE student_lookup(BIGINT) AS
SELECT *
FROM students
WHERE student_id = $1;
```

Execute:

```sql
EXECUTE student_lookup(101);
```

PostgreSQL can use custom or generic plans depending on the execution context and plan-selection behaviour.

## 18.1 Custom plan

A custom plan is generated using the supplied parameter values.

This can help when different parameter values have very different selectivity.

## 18.2 Generic plan

A generic plan does not depend on the specific parameter value in the same way.

It can reduce repeated planning overhead.

However, it may be less efficient when parameter values have highly different data distributions.

## 18.3 Inspect prepared statement behaviour

```sql
EXPLAIN EXECUTE student_lookup(101);
```

You can also inspect:

```sql
SELECT *
FROM pg_prepared_statements;
```

### Important

Plan caching behaviour depends on statement execution, PostgreSQL version, protocol usage and configuration.

Do not assume every prepared statement always uses a generic plan.

---

# 🧪 LAB 02 — Compare Join and Aggregation Plans

## Objective

Observe how PostgreSQL executes joins and aggregations.

### Step 1 — Create tables

```sql
CREATE TABLE perf_students (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL
);

CREATE TABLE perf_enrollments (
    enrollment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id INTEGER NOT NULL
);
```

### Step 2 — Generate data

```sql
INSERT INTO perf_students
SELECT
    g,
    'Student ' || g,
    CASE
        WHEN g % 5 = 0 THEN 'CSE'
        WHEN g % 5 = 1 THEN 'ECE'
        WHEN g % 5 = 2 THEN 'ME'
        WHEN g % 5 = 3 THEN 'CIVIL'
        ELSE 'OTHER'
    END
FROM generate_series(1, 100000) AS g;
```

```sql
INSERT INTO perf_enrollments (
    student_id,
    course_id
)
SELECT
    s.student_id,
    (g % 50) + 1
FROM perf_students AS s
CROSS JOIN generate_series(1, 5) AS g;
```

### Step 3 — Collect statistics

```sql
ANALYZE perf_students;

ANALYZE perf_enrollments;
```

### Step 4 — Inspect join plan

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    s.department,
    COUNT(*)
FROM perf_students AS s
JOIN perf_enrollments AS e
    ON e.student_id = s.student_id
GROUP BY s.department;
```

### Step 5 — Investigate

Record:

- Join algorithm.
- Estimated rows.
- Actual rows.
- Loops.
- Buffer hits.
- Buffer reads.
- Execution time.
- Aggregation strategy.

### Step 6 — Cleanup

```sql
DROP TABLE perf_enrollments;

DROP TABLE perf_students;
```

---

# 📚 PART C — ADVANCED INDEX ENGINEERING

# 19. Why Do Indexes Exist?

Imagine searching a dictionary.

You want to find a word.

Without alphabetical organisation, you might need to inspect every word.

With a suitable index, you can locate the relevant section much faster.

Database indexes serve a similar purpose.

Consider:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

Without an appropriate index, PostgreSQL may need to scan the table.

With a suitable index, PostgreSQL may locate the relevant row more efficiently.

But indexes are not free.

They consume:

- Storage.
- Memory/cache capacity.
- CPU during maintenance.
- Additional write work.

An engineer must evaluate both read and write workloads.

---

# 20. B-tree Index Internals

B-tree is PostgreSQL's default index type.

It is suitable for many common comparison and ordering operations.

Examples include:

```sql
WHERE student_id = 101
```

```sql
WHERE marks >= 80
```

```sql
ORDER BY student_id
```

## 20.1 Why use a tree?

Imagine a dictionary with one million words.

A sequential search could inspect a huge number of entries.

A balanced tree repeatedly narrows the search area.

A B-tree index is designed to maintain ordered keys and support efficient navigation.

## 20.2 Conceptual B-tree structure

```text
                    ROOT
                 [ 50 | 90 ]
                 /    |    \
                /     |     \
               v      v      v

          [10|20]  [60|70]  [100|110]
             |        |         |
             v        v         v

          LEAF      LEAF      LEAF
          PAGES     PAGES     PAGES
```

This is a simplified conceptual tree.

Actual PostgreSQL B-tree pages contain metadata, pivot tuples, leaf tuples and sibling-link information.

## 20.3 Why is it useful?

A B-tree supports:

- Equality searches.
- Range searches.
- Ordered retrieval.
- Minimum and maximum operations.
- Prefix-like comparisons under suitable operator/collation conditions.

## 20.4 B-tree page splits

As an index grows, new entries may need additional page space.

When a page cannot accommodate an insertion, PostgreSQL may split the page.

This changes index structure and can create additional maintenance work.

A high-write workload can therefore experience index-maintenance overhead.

---

# 21. Composite Indexes

A composite index uses more than one column.

Example:

```sql
CREATE INDEX idx_students_department_marks
ON students (department, marks);
```

This index orders entries by:

1. Department.
2. Marks within each department.

It is particularly useful for suitable queries such as:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
  AND marks >= 80;
```

## 21.1 Column order matters

Compare:

```sql
CREATE INDEX idx_a
ON students (department, marks);
```

and:

```sql
CREATE INDEX idx_b
ON students (marks, department);
```

These are not equivalent.

The first is organised primarily by department.

The second is organised primarily by marks.

A composite B-tree index is most naturally useful when query predicates and ordering align with its leading columns.

PostgreSQL can use some non-leading-column conditions through strategies such as skip scan in supported versions and circumstances, but that is not a reason to ignore column order.

## 21.2 Practical rule

Do not choose index order using guesswork.

Study:

- Common filter predicates.
- Equality conditions.
- Range conditions.
- ORDER BY clauses.
- Data distribution.
- Query frequency.
- Write workload.

---

# 22. Partial Indexes

A partial index indexes only rows satisfying a predicate.

Imagine a learning platform where only a small percentage of lessons are currently active.

```sql
CREATE INDEX idx_active_lessons
ON lessons (course_id)
WHERE is_active = TRUE;
```

This index contains entries only for rows satisfying the predicate.

Example query:

```sql
SELECT *
FROM lessons
WHERE is_active = TRUE
  AND course_id = 10;
```

PostgreSQL may use the partial index when it can establish that the query condition implies the index predicate.

## Benefits

- Smaller index.
- Reduced index maintenance for excluded rows.
- Efficient access to a specific subset.

## Limitations

- Query predicate must be compatible.
- Planner must be able to prove predicate implication.
- Parameterised query planning can affect predicate matching.
- It does not serve every query on the table.

---

# 23. Expression Indexes

Sometimes applications filter on expressions.

Example:

```sql
SELECT *
FROM students
WHERE LOWER(email) = LOWER('AMAN@example.com');
```

A normal index on `email` may not directly support the expression as efficiently as an expression index.

Create:

```sql
CREATE INDEX idx_students_lower_email
ON students (LOWER(email));
```

Now the planner may use this index for compatible expressions.

## Important consideration

Expression indexes:

- Consume storage.
- Add write-maintenance overhead.
- Depend on expression semantics.
- Must use functions and operators suitable for indexing.

Function volatility matters.

Index expressions generally require immutable expressions.

---

# 24. Covering Indexes and INCLUDE

Sometimes a query filters on one column but retrieves another.

Example:

```sql
SELECT student_name
FROM students
WHERE student_id = 101;
```

A covering index can store additional columns as included attributes.

```sql
CREATE INDEX idx_students_id_covering
ON students (student_id)
INCLUDE (student_name);
```

This can allow an index-only scan when visibility information permits it.

## Important distinction

Included columns are stored in index leaf tuples but are not search-key columns.

They do not provide the same ordering/search behaviour as key columns.

Also, an index-only scan may still perform heap fetches when visibility-map information is insufficient.

---

# 25. Index-Only Scans

An index-only scan can return required values directly from an index without fetching corresponding heap tuples in cases where PostgreSQL can establish visibility.

Example:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT student_id
FROM students
WHERE student_id BETWEEN 100 AND 200;
```

An index-only scan may be selected if the index covers the required values and visibility conditions permit it.

## Why does the Visibility Map matter?

Remember Module 01.

The visibility map tracks page-level all-visible information.

If a heap page is all-visible, PostgreSQL can often avoid fetching that heap page just to check tuple visibility.

Inspect plan output for:

```text
Index Only Scan
Heap Fetches: 0
```

A nonzero heap-fetch count means PostgreSQL still visited heap pages for visibility checks.

---

# 26. GIN Indexes

GIN means:

**Generalized Inverted Index.**

It is useful for data types and operators where one indexed value can contain multiple searchable components.

Examples include:

- Arrays.
- JSONB.
- Full-text search.

Imagine an inverted dictionary:

```text
"database" → document 1, document 4, document 8

"postgres" → document 2, document 4

"learning" → document 1, document 3, document 8
```

Instead of mapping one complete document to one key, the index maps searchable components to their containing values.

Example JSONB index:

```sql
CREATE INDEX idx_user_metadata_gin
ON users
USING GIN (metadata);
```

A compatible query may use:

```sql
SELECT *
FROM users
WHERE metadata @> '{"role": "student"}';
```

## Important GIN considerations

- GIN can be effective for containment and membership-style searches.
- It can be larger than a B-tree index.
- Write maintenance can be more expensive.
- Operator classes affect supported operations.
- Some GIN configurations use a pending list to improve write behaviour.

Do not assume every JSONB query benefits from a GIN index.

---

# 27. GiST Indexes

GiST means:

**Generalized Search Tree.**

It is a framework for indexing data with more complex search semantics.

It supports suitable operator classes for workloads such as:

- Geometric data.
- Range values.
- Spatial operations.
- Similarity search with appropriate extensions.

Example:

```sql
CREATE INDEX idx_reservations_range
ON reservations
USING GIST (reservation_period);
```

GiST is not simply another name for B-tree.

It supports different operator semantics and indexing strategies.

---

# 28. SP-GiST Indexes

SP-GiST means:

**Space-Partitioned Generalized Search Tree.**

It is designed for data structures that can be partitioned into non-overlapping search regions.

Examples can include:

- Quadtrees.
- Tries.
- Certain geometric partitioning structures.

Its suitability depends on the operator class and workload.

---

# 29. BRIN Indexes

BRIN means:

**Block Range Index.**

It stores summaries of values across ranges of table blocks.

It is especially useful when physical row order correlates with indexed values.

Imagine an append-heavy event table:

```text
Block 0 → January events
Block 1 → January events
Block 2 → February events
Block 3 → February events
Block 4 → March events
```

A BRIN index can summarise value ranges for groups of blocks.

For a query targeting March, PostgreSQL may skip block ranges whose summaries cannot match.

Example:

```sql
CREATE INDEX idx_events_created_at_brin
ON learning_events
USING BRIN (created_at);
```

## BRIN trade-offs

Advantages:

- Compact indexes.
- Useful for very large physically correlated tables.
- Lower index storage in suitable workloads.

Limitations:

- Less precise than a typical B-tree lookup.
- May return ranges containing nonmatching tuples.
- Depends on physical correlation and summary quality.

---

# 30. Hash Indexes

PostgreSQL also supports hash indexes.

Example:

```sql
CREATE INDEX idx_students_email_hash
ON students
USING HASH (email);
```

Hash indexes are designed for equality comparisons.

They do not provide the ordered range-search capabilities of B-tree.

Do not assume a hash index is always faster than B-tree for equality queries.

Benchmark the actual workload.

---

# 31. Operator Classes

An index does not simply understand every possible comparison automatically.

Operator classes define which operators and ordering semantics an index supports.

For example, B-tree operator classes define how values are compared and ordered.

GIN and GiST operator classes provide specialised search behaviour.

This is why an index type alone does not fully describe its capabilities.

When investigating an index, inspect:

- Index access method.
- Operator class.
- Indexed expression.
- Collation.
- Predicate.
- Included columns.

Useful catalogue query:

```sql
SELECT
    indexrelid::regclass AS index_name,
    indrelid::regclass AS table_name,
    am.amname AS index_method
FROM pg_index AS i
JOIN pg_class AS c
    ON c.oid = i.indexrelid
JOIN pg_am AS am
    ON am.oid = c.relam;
```

---

# 32. Index Bloat and Index Maintenance

Indexes require maintenance too.

Frequent updates and deletes can change index contents.

An index may contain unused space or become inefficient for a workload.

Possible maintenance operations include:

```sql
REINDEX INDEX index_name;
```

Or:

```sql
REINDEX TABLE table_name;
```

For appropriate operational circumstances, PostgreSQL supports concurrent reindexing:

```sql
REINDEX INDEX CONCURRENTLY index_name;
```

Concurrent reindexing has additional operational constraints and may take longer.

Do not assume reindexing is a universal performance fix.

Investigate index size, usage, maintenance requirements and workload impact first.

---

# 33. Concurrent Index Creation

Creating a normal index can block writes to the table while the index is being built.

For some production workloads, PostgreSQL supports:

```sql
CREATE INDEX CONCURRENTLY idx_students_department
ON students (department);
```

This allows ordinary INSERT, UPDATE and DELETE operations to continue during much of the build process.

However:

- It takes longer.
- It performs additional work.
- It cannot run inside a transaction block.
- It may wait for transactions.
- It can leave an invalid index after failure.

Inspect index validity:

```sql
SELECT
    indexrelid::regclass AS index_name,
    indisvalid,
    indisready
FROM pg_index;
```

An invalid index should be investigated and cleaned up appropriately.

---

# 34. Index Selection Matrix

| Workload | Candidate index |
|---|---|
| Equality and range search | B-tree |
| Ordered retrieval | B-tree |
| JSONB containment | GIN |
| Array containment | GIN |
| Full-text search | GIN, with suitable configuration |
| Geometric and range operations | GiST or SP-GiST, depending on operator class |
| Large physically correlated data | BRIN |
| Equality-specific hashing | Hash |
| Specialised spatial partitioning | SP-GiST |

This table is a starting point, not an automatic design recipe.

---

# 🧪 LAB 03 — Index Engineering

## Objective

Measure how different index designs influence query plans.

### Step 1 — Create a test table

```sql
CREATE TABLE index_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department TEXT NOT NULL,
    marks INTEGER NOT NULL,
    email TEXT NOT NULL,
    metadata JSONB NOT NULL DEFAULT '{}'
);
```

### Step 2 — Generate data

```sql
INSERT INTO index_lab (
    department,
    marks,
    email,
    metadata
)
SELECT
    CASE
        WHEN g % 5 = 0 THEN 'CSE'
        WHEN g % 5 = 1 THEN 'ECE'
        WHEN g % 5 = 2 THEN 'ME'
        WHEN g % 5 = 3 THEN 'CIVIL'
        ELSE 'OTHER'
    END,
    g % 101,
    'student' || g || '@example.com',
    jsonb_build_object(
        'active', g % 2 = 0,
        'level', g % 5
    )
FROM generate_series(1, 300000) AS g;
```

### Step 3 — Collect statistics

```sql
ANALYZE index_lab;
```

### Step 4 — Inspect a query before indexing

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM index_lab
WHERE department = 'CSE';
```

### Step 5 — Create a composite index

```sql
CREATE INDEX idx_index_lab_department_marks
ON index_lab (department, marks);
```

### Step 6 — Inspect a matching query

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM index_lab
WHERE department = 'CSE'
  AND marks >= 80;
```

### Step 7 — Create a partial index

```sql
CREATE INDEX idx_index_lab_high_marks
ON index_lab (department)
WHERE marks >= 90;
```

Inspect:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM index_lab
WHERE department = 'CSE'
  AND marks >= 95;
```

### Step 8 — Create a GIN index

```sql
CREATE INDEX idx_index_lab_metadata
ON index_lab
USING GIN (metadata);
```

Inspect:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM index_lab
WHERE metadata @> '{"active": true}';
```

### Step 9 — Compare

Record:

- Execution time.
- Estimated rows.
- Actual rows.
- Buffer activity.
- Index usage.
- Table size.
- Index size.

A sequential scan may remain the best plan for some queries because the predicate matches a large proportion of rows.

That is a valid result, not a failed laboratory.

### Cleanup

```sql
DROP TABLE index_lab;
```

---

# 🧠 PART D — ADVANCED QUERY PERFORMANCE ENGINEERING

# 35. What Is a Query Plan Regression?

A query plan regression happens when a query starts using a less effective execution plan than before.

Example:

Before data growth:

```text
Index Scan
```

After a workload or statistics change:

```text
Sequential Scan
```

The new plan may be better or worse.

A plan change is not automatically a regression.

A regression occurs when actual workload performance deteriorates.

## 35.1 Possible causes

- Data distribution changes.
- Statistics become stale.
- Table size increases.
- Indexes change.
- PostgreSQL version changes.
- Configuration changes.
- Parameter values change.
- Hardware changes.
- Query structure changes.
- Concurrent workload changes.

## 35.2 Investigation method

1. Capture the current execution plan.
2. Compare with a known previous plan.
3. Compare estimated and actual rows.
4. Inspect statistics.
5. Check index definitions.
6. Check configuration changes.
7. Measure under comparable conditions.
8. Identify the actual cause.

---

# 36. EXPLAIN ANALYZE — Advanced Reading

You already know basic EXPLAIN.

Now we will interpret more information.

Use:

```sql
EXPLAIN (
    ANALYZE,
    BUFFERS,
    VERBOSE,
    SETTINGS,
    TIMING
)
SELECT *
FROM students
WHERE department = 'CSE';
```

Supported options and output details can vary by PostgreSQL version.

## 36.1 Important fields

| Field | Meaning |
|---|---|
| Startup Cost | Estimated cost before first output |
| Total Cost | Estimated full execution cost |
| Plan Rows | Estimated rows |
| Actual Rows | Observed rows |
| Actual Time | Observed execution timing |
| Loops | Number of node executions |
| Shared Hit | Shared buffers found in cache |
| Shared Read | Shared buffers loaded from storage path |
| Temp Read | Temporary blocks read |
| Temp Written | Temporary blocks written |

### Important: Loops

Suppose a plan node shows:

```text
actual time=0.020..0.100 rows=5 loops=100
```

This means the node ran 100 times.

When interpreting total work, consider both per-loop measurements and loop count.

## 36.2 Buffer interpretation

**Shared hit:** The required page was found in PostgreSQL shared buffers.

**Shared read:** The page had to be loaded into shared buffers.

A shared read does not necessarily prove a physical disk read because the operating-system cache may satisfy the request.

**Temp read/write:** Temporary storage was used by an operation.

This may indicate a sort or hash operation exceeded its in-memory capacity.

---

# 37. Query Rewriting

Sometimes the best optimisation is changing the query shape.

Consider:

```sql
SELECT *
FROM students
WHERE EXTRACT(YEAR FROM created_at) = 2026;
```

An ordinary B-tree index on `created_at` may not be used as effectively because the query applies a function to the indexed column.

A range predicate is often preferable:

```sql
SELECT *
FROM students
WHERE created_at >= TIMESTAMP '2026-01-01'
  AND created_at < TIMESTAMP '2027-01-01';
```

This half-open range is often more index-friendly.

For `TIMESTAMPTZ`, define the intended timezone boundaries explicitly.

## 37.1 Avoid unnecessary SELECT *

Instead of:

```sql
SELECT *
FROM students;
```

Prefer:

```sql
SELECT
    student_id,
    student_name,
    department
FROM students;
```

Why?

- Less data transferred.
- Potentially fewer heap accesses.
- Better opportunity for covering indexes.
- Lower memory and network usage.

However, query projection must preserve application requirements.

---

# 38. N+1 Query Problem

Imagine DHritii displays 100 students and each student's course list.

A poorly designed application might execute:

```text
1 query: Fetch 100 students

100 queries: Fetch courses for each student
```

Total:

```text
101 database queries
```

This is the N+1 query problem.

## 38.1 Why is it expensive?

Each query can involve:

- Network round trips.
- Query processing.
- Connection usage.
- Planning or prepared-statement work.
- Result transfer.

The database may spend substantial time handling repeated requests.

## 38.2 Better approach

Use a JOIN or batch-loading strategy.

Example:

```sql
SELECT
    s.student_id,
    s.student_name,
    e.course_id
FROM students AS s
LEFT JOIN enrollments AS e
    ON e.student_id = s.student_id
WHERE s.student_id = ANY (
    ARRAY[101, 102, 103]
);
```

Application ORMs can also use appropriate eager-loading strategies.

However, avoid blindly replacing N+1 queries with one enormous join that creates excessive row multiplication.

Correct result semantics still matter.

---

# 39. OFFSET versus Keyset Pagination

Suppose an application displays students in pages.

A simple query:

```sql
SELECT *
FROM students
ORDER BY student_id
LIMIT 20 OFFSET 100000;
```

PostgreSQL may need to process and discard many preceding rows.

As OFFSET increases, the work can grow.

## 39.1 Keyset pagination

Instead:

```sql
SELECT *
FROM students
WHERE student_id > 100000
ORDER BY student_id
LIMIT 20;
```

This uses the previous page's final key as the next starting point.

For multiple sort columns:

```sql
SELECT *
FROM students
WHERE (created_at, student_id)
    > (TIMESTAMPTZ '2026-01-01 00:00:00+00', 1000)
ORDER BY created_at, student_id
LIMIT 20;
```

This example assumes both columns are non-NULL and sorted ascending.

For mixed sort directions or NULL values, the continuation predicate needs to match the exact ordering semantics.

### Advantages

- Efficient for large datasets when supported by a suitable index.
- Avoids processing huge offsets.
- Useful for activity feeds and event streams.

### Limitations

- Requires a stable ordering key.
- Does not naturally support arbitrary page-number jumps.
- Concurrent inserts can change what later pages contain.
- Cursor state must be handled correctly.

---

# 40. pg_stat_statements — Workload-Level Query Analysis

Optimising one query is useful.

But production databases execute many different queries.

You need to identify which query families consume the most resources.

`pg_stat_statements` provides aggregated statistics about SQL statements.

## 40.1 Enable the extension

First inspect:

```sql
SHOW shared_preload_libraries;
```

If `pg_stat_statements` is not loaded, configuration and restart may be required.

Then, in the target database:

```sql
CREATE EXTENSION pg_stat_statements;
```

## 40.2 Inspect expensive statements

```sql
SELECT
    queryid,
    calls,
    total_exec_time,
    mean_exec_time,
    rows,
    query
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 20;
```

The available columns depend on PostgreSQL version.

## 40.3 Why total time matters

Imagine:

| Query | Average time | Calls |
|---|---:|---:|
| Query A | 500 ms | 2 |
| Query B | 20 ms | 50,000 |

Query A has high latency per execution.

Query B may consume more total database time because it runs so frequently.

Therefore, prioritise based on workload impact.

---

# 🧪 LAB 04 — Query Performance Investigation

## Objective

Create a controlled workload and investigate query performance.

### Step 1 — Create event data

```sql
CREATE TABLE performance_events (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INTEGER NOT NULL,
    event_type TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL,
    payload JSONB NOT NULL DEFAULT '{}'
);
```

### Step 2 — Insert data

```sql
INSERT INTO performance_events (
    user_id,
    event_type,
    created_at,
    payload
)
SELECT
    (g % 10000) + 1,
    CASE
        WHEN g % 5 = 0 THEN 'lesson_completed'
        WHEN g % 5 = 1 THEN 'quiz_started'
        WHEN g % 5 = 2 THEN 'quiz_completed'
        WHEN g % 5 = 3 THEN 'code_submitted'
        ELSE 'course_opened'
    END,
    TIMESTAMPTZ '2026-01-01 00:00:00+00'
        + g * INTERVAL '1 second',
    jsonb_build_object(
        'score', g % 101,
        'success', g % 2 = 0
    )
FROM generate_series(1, 500000) AS g;
```

### Step 3 — Collect statistics

```sql
ANALYZE performance_events;
```

### Step 4 — Run a date-filter query

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    user_id,
    event_type,
    created_at
FROM performance_events
WHERE created_at >= TIMESTAMPTZ '2026-01-03 00:00:00+00'
  AND created_at < TIMESTAMPTZ '2026-01-04 00:00:00+00';
```

### Step 5 — Create an index

```sql
CREATE INDEX idx_performance_events_created_at
ON performance_events (created_at);
```

### Step 6 — Compare plans

Run the same query again.

Record:

- Scan type.
- Estimated rows.
- Actual rows.
- Buffers.
- Execution time.

The planner may still choose a sequential scan if that is estimated to be cheaper.

### Step 7 — Inspect query statistics

If `pg_stat_statements` is configured, inspect its aggregated query data.

### Cleanup

```sql
DROP TABLE performance_events;
```

---

# 🔒 PART E — CONCURRENCY AND LOCK ENGINEERING

# 41. Why Do Locks Exist?

Imagine two users trying to reserve the final available seat in a university examination hall.

Both see one seat remaining.

Both attempt to reserve it.

Without suitable concurrency control, both might believe they successfully reserved the same seat.

That is a race condition.

Databases use locking and transaction mechanisms to protect shared data.

## 41.1 What is a lock?

A lock is a concurrency-control mechanism that coordinates access to shared database resources.

PostgreSQL uses different lock modes for different operations.

Not every lock blocks every other lock.

Understanding lock compatibility is essential.

---

# 42. PostgreSQL Table-Level Lock Modes

PostgreSQL has several table-level lock modes.

Important examples include:

- ACCESS SHARE.
- ROW SHARE.
- ROW EXCLUSIVE.
- SHARE UPDATE EXCLUSIVE.
- SHARE.
- SHARE ROW EXCLUSIVE.
- EXCLUSIVE.
- ACCESS EXCLUSIVE.

Different commands acquire different lock modes.

For example:

```sql
SELECT *
FROM students;
```

Ordinary SELECT generally acquires ACCESS SHARE on the table.

An UPDATE generally acquires ROW EXCLUSIVE on the table.

These lock modes have defined compatibility rules.

## 42.1 Lock compatibility intuition

Imagine several people using a classroom.

Some operations can coexist.

Others require exclusive access.

```text
        SHARED ACCESS
              |
       ┌──────┴──────┐
       |             |
       v             v
   READ SESSION   READ SESSION
       |             |
       └──────┬──────┘
              |
              v
       EXCLUSIVE CHANGE
              |
              v
       OTHER OPERATIONS
          MAY WAIT
```

This is only an analogy.

Actual compatibility is determined by PostgreSQL's lock-mode matrix.

---

# 43. Row-Level Locks

PostgreSQL supports several row-level lock strengths.

Important modes include:

- FOR UPDATE.
- FOR NO KEY UPDATE.
- FOR SHARE.
- FOR KEY SHARE.

Example:

```sql
BEGIN;

SELECT *
FROM students
WHERE student_id = 101
FOR UPDATE;
```

This locks the selected row for the transaction according to the requested lock mode.

The lock is generally held until the transaction ends.

## 43.1 Why use SELECT FOR UPDATE?

Consider inventory.

Two users attempt to purchase the last product.

A transaction can lock the relevant inventory row before making a decision.

```sql
BEGIN;

SELECT quantity
FROM inventory
WHERE product_id = 10
FOR UPDATE;

UPDATE inventory
SET quantity = quantity - 1
WHERE product_id = 10
  AND quantity > 0;

COMMIT;
```

A production implementation should check the affected row count and define appropriate transaction behaviour.

---

# 44. NOWAIT and SKIP LOCKED

Sometimes an application should not wait for a row lock.

PostgreSQL supports:

```sql
SELECT *
FROM jobs
WHERE job_id = 101
FOR UPDATE NOWAIT;
```

If a conflicting lock prevents acquisition, the statement reports an error rather than waiting.

Another option:

```sql
SELECT *
FROM jobs
ORDER BY job_id
FOR UPDATE SKIP LOCKED
LIMIT 10;
```

This skips rows that cannot be locked immediately.

## 44.1 Why is SKIP LOCKED useful?

It is useful for concurrent queue workers.

Imagine three workers processing jobs.

Instead of all workers waiting for the same job, they can claim different available rows.

## 44.2 Important limitation

SKIP LOCKED deliberately provides an inconsistent view of the table.

It is useful for queue-like workloads, not general-purpose reporting.

A production queue also needs:

- Job state.
- Worker identity.
- Lease or timeout strategy.
- Retry count.
- Idempotency.
- Recovery for abandoned jobs.

---

# 45. What Is a Blocking Chain?

A blocking chain occurs when one transaction holds a lock that another transaction needs.

Imagine:

```text
TRANSACTION A
      |
      | Holds lock
      v
    ROW 101
      ^
      | Waiting
      |
TRANSACTION B
      |
      | Waiting for B
      v
TRANSACTION C
```

Here:

- A blocks B.
- B may block C through another resource.

This can create a chain of waiting sessions.

The oldest blocking transaction may be the root of the operational problem.

---

# 46. Investigate Blocking Sessions

PostgreSQL provides `pg_blocking_pids()`.

Example:

```sql
SELECT
    blocked.pid AS blocked_pid,
    blocked.usename AS blocked_user,
    blocked.wait_event_type,
    blocked.wait_event,
    blocking.pid AS blocking_pid,
    blocking.usename AS blocking_user,
    blocking.state AS blocking_state,
    blocking.query AS blocking_query
FROM pg_stat_activity AS blocked
CROSS JOIN LATERAL
    unnest(pg_blocking_pids(blocked.pid)) AS b(pid)
JOIN pg_stat_activity AS blocking
    ON blocking.pid = b.pid;
```

This helps identify sessions blocking other sessions.

Access to query text and activity details can be restricted by privileges.

Do not terminate sessions merely because they appear in a blocking report.

First identify:

- What the transaction is doing.
- Whether it is safe to interrupt.
- What application operation depends on it.
- Whether it is part of a critical migration or workflow.

---

# 47. Deadlocks

A deadlock happens when transactions wait on one another in a cycle.

Imagine:

Transaction A holds resource 1 and wants resource 2.

Transaction B holds resource 2 and wants resource 1.

```text
       TRANSACTION A
             |
             | Holds
             v
          RESOURCE 1
             |
             | Needed by B
             |
             v
       TRANSACTION B
             |
             | Holds
             v
          RESOURCE 2
             |
             | Needed by A
             |
             └───────────────┐
                             |
                             v
                       DEADLOCK CYCLE
```

Neither transaction can proceed without intervention.

PostgreSQL detects deadlocks and aborts one of the participating transactions.

## 47.1 Example

Session A:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;
```

Session B:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 2;
```

Now Session A:

```sql
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 2;
```

Now Session B:

```sql
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 1;
```

A deadlock may occur because each session holds a conflicting lock needed by the other.

Use only disposable test tables.

## 47.2 How to prevent deadlocks

A useful strategy is consistent lock ordering.

For example, always update accounts in ascending account ID order.

```text
ACCOUNT 1
    |
    v
ACCOUNT 2
    |
    v
ACCOUNT 3
```

If all transactions acquire locks in the same order, many cyclic wait patterns can be avoided.

Other strategies:

- Keep transactions short.
- Avoid unnecessary locks.
- Avoid waiting for user input inside transactions.
- Access shared resources consistently.
- Handle deadlock errors safely.

## 47.3 Deadlock SQLSTATE

PostgreSQL reports deadlocks using SQLSTATE:

```text
40P01
```

Applications should be prepared to handle eligible transaction retries.

---

# 48. Deadlocks versus Lock Contention

These are not the same.

| Concept | Meaning |
|---|---|
| Lock contention | Sessions compete for locks and may wait |
| Blocking | One session waits because another holds a conflicting lock |
| Deadlock | Transactions form a cyclic dependency |
| Serialization failure | A serializable transaction cannot safely commit under the required isolation guarantees |

A system can experience serious lock contention without any deadlocks.

Do not treat every long lock wait as a deadlock.

---

# 49. Predicate Locks and Serializable Snapshot Isolation

PostgreSQL SERIALIZABLE isolation uses Serializable Snapshot Isolation.

It tracks read/write dependencies to detect dangerous structures that could produce serialization anomalies.

Predicate locks are part of this mechanism.

They are not ordinary row locks that simply block every concurrent writer.

PostgreSQL may allow transactions to proceed concurrently and later abort one transaction if a serialization anomaly would otherwise occur.

Example error:

```text
SQLSTATE 40001
```

Applications should retry the entire transaction when appropriate.

Do not retry only the failed SQL statement without understanding transaction state.

---

# 50. Advisory Locks

PostgreSQL also supports application-defined advisory locks.

These locks are not automatically tied to a table row.

They allow applications to coordinate work using application-selected identifiers.

Example:

```sql
SELECT pg_advisory_xact_lock(1001);
```

This obtains a transaction-level advisory lock.

Another example:

```sql
SELECT pg_try_advisory_xact_lock(1001);
```

This attempts to acquire the lock without waiting.

Advisory locks are useful when application workflows need coordination that does not naturally map to row locks.

However, all participating application components must follow the same locking protocol.

---

# 🧪 LAB 05 — Blocking Investigation

## Objective

Create a controlled lock wait and investigate it from another session.

### Step 1 — Create a test table

```sql
CREATE TABLE lock_lab (
    id INTEGER PRIMARY KEY,
    value INTEGER NOT NULL
);

INSERT INTO lock_lab
VALUES
    (1, 100),
    (2, 200);
```

### Step 2 — Session A

```sql
BEGIN;

UPDATE lock_lab
SET value = 150
WHERE id = 1;
```

Do not commit yet.

### Step 3 — Session B

```sql
BEGIN;

UPDATE lock_lab
SET value = 175
WHERE id = 1;
```

Session B should wait for the conflicting row lock.

### Step 4 — Open a third session

```sql
SELECT
    pid,
    state,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE datname = current_database();
```

### Step 5 — Inspect blocking relationships

```sql
SELECT
    pid,
    pg_blocking_pids(pid)
FROM pg_stat_activity
WHERE cardinality(pg_blocking_pids(pid)) > 0;
```

### Step 6 — Resolve the wait

Return to Session A:

```sql
COMMIT;
```

Session B should now be able to continue.

Then:

```sql
COMMIT;
```

### Step 7 — Cleanup

```sql
DROP TABLE lock_lab;
```

### What did you learn?

You demonstrated:

- Row-level locking.
- Blocking.
- Transaction duration.
- Lock release at transaction completion.
- Blocking-session diagnostics.

---

# 🧪 LAB 06 — Deadlock Reproduction

## Objective

Reproduce a deadlock safely using two sessions.

### Step 1 — Create a disposable table

```sql
CREATE TABLE deadlock_lab (
    id INTEGER PRIMARY KEY,
    value INTEGER NOT NULL
);

INSERT INTO deadlock_lab
VALUES
    (1, 100),
    (2, 200);
```

### Step 2 — Session A

```sql
BEGIN;

UPDATE deadlock_lab
SET value = value + 10
WHERE id = 1;
```

### Step 3 — Session B

```sql
BEGIN;

UPDATE deadlock_lab
SET value = value + 10
WHERE id = 2;
```

### Step 4 — Session A

```sql
UPDATE deadlock_lab
SET value = value + 10
WHERE id = 2;
```

Session A waits.

### Step 5 — Session B

```sql
UPDATE deadlock_lab
SET value = value + 10
WHERE id = 1;
```

A deadlock cycle is now possible.

PostgreSQL should detect the deadlock and abort one transaction.

### Step 6 — Recover both sessions

The session that receives the deadlock error must roll back its failed transaction.

Use:

```sql
ROLLBACK;
```

Roll back the other session as needed.

### Step 7 — Cleanup

```sql
DROP TABLE deadlock_lab;
```

### Investigation questions

1. Which session acquired the first lock?
2. Which session waited?
3. What created the cycle?
4. Which transaction was aborted?
5. What would consistent lock ordering change?

---

# 📊 PART F — PERFORMANCE DIAGNOSTICS AND RESOURCE ENGINEERING

# 51. Database Performance Is More Than Query Speed

A query may be slow because of several different resource constraints.

| Bottleneck | Typical symptom |
|---|---|
| CPU-bound | High CPU consumption |
| Memory-bound | Memory pressure and temporary operations |
| I/O-bound | Storage latency and read/write pressure |
| Network-bound | Data transfer delay |
| Lock-bound | Waiting sessions |
| Connection-bound | Connection exhaustion or queueing |
| Planning-bound | Excessive planning overhead |
| Application-bound | Delays outside PostgreSQL |

A good engineer identifies the resource responsible before changing configuration.

## 51.1 CPU-bound workload

Possible signs:

- High CPU usage.
- Expensive expressions.
- Large joins.
- Complex aggregations.
- Excessive parallel execution.
- Heavy sorting or hashing.

Possible investigation:

- Execution plans.
- Operating-system CPU metrics.
- Query frequency.
- Function cost.
- Parallel worker activity.

## 51.2 Memory-bound workload

Possible signs:

- Hash operations spilling.
- Sort operations using temporary files.
- High process memory.
- Operating-system memory pressure.

Possible investigation:

- `work_mem`.
- Active query plans.
- Concurrent sessions.
- Hash batching.
- Temporary block statistics.

## 51.3 I/O-bound workload

Possible signs:

- High storage latency.
- Large shared reads.
- Slow scans.
- Checkpoint pressure.
- Cache misses.

Possible investigation:

- Buffer statistics.
- Operating-system disk metrics.
- Relation sizes.
- Query plans.
- Storage latency.

## 51.4 Lock-bound workload

Possible signs:

- High wait times.
- Long blocking chains.
- Deadlocks.
- Idle-in-transaction sessions.
- DDL operations waiting for locks.

Possible investigation:

- `pg_stat_activity`.
- `pg_locks`.
- `pg_blocking_pids()`.
- Transaction age.
- Application transaction boundaries.

---

# 52. Tail Latency

Average latency does not tell the entire story.

Imagine:

| Request | Latency |
|---|---:|
| 1 | 10 ms |
| 2 | 11 ms |
| 3 | 9 ms |
| 4 | 12 ms |
| 5 | 2,000 ms |

The average can hide an occasional very slow request.

Tail latency focuses on the slower end of the response-time distribution.

Common metrics include:

- p50.
- p90.
- p95.
- p99.
- Maximum latency.

### Example

**p99 = 500 ms** means approximately 99% of measured requests completed at or below 500 ms, subject to the measurement methodology.

This is often more useful than average latency for user-facing systems.

---

# 53. Cache Behaviour

PostgreSQL uses shared buffers.

The operating system also maintains its own filesystem cache.

Therefore, database page reads may be served from different layers of the memory hierarchy.

Important concepts:

- Shared buffer hit.
- Shared buffer read.
- Operating-system page cache.
- Storage device read.
- Cache warm-up.
- Cache eviction.

A `shared read` in an execution plan does not necessarily mean the storage device was accessed.

The operating system may have served the page from its page cache.

This is why database buffer statistics and operating-system metrics should be correlated.

---

# 54. Benchmarking PostgreSQL Correctly

An optimisation must be measured.

Suppose you create an index.

Before:

```text
Query time = 200 ms
```

After:

```text
Query time = 100 ms
```

That looks like a 50% improvement.

But was the test fair?

Possibly not.

Maybe:

- The cache was cold before and warm after.
- The dataset changed.
- Other queries were running.
- The system was under different CPU load.
- The query parameters differed.
- The measurement included connection setup in one test but not the other.

Good benchmarking controls these factors.

## 54.1 Benchmark principles

1. Use representative data.
2. Use representative query parameters.
3. Run multiple trials.
4. Record the environment.
5. Separate warm-cache and cold-cache experiments.
6. Record latency distribution.
7. Measure throughput.
8. Measure resource usage.
9. Include write overhead.
10. Preserve the original result for comparison.

## 54.2 Useful metrics

| Metric | Meaning |
|---|---|
| Latency | Time per request |
| Throughput | Operations per unit time |
| p95 latency | 95th-percentile response time |
| p99 latency | 99th-percentile response time |
| CPU utilisation | CPU resource usage |
| Memory usage | Memory consumption |
| I/O throughput | Data transfer rate |
| I/O latency | Storage response time |
| Lock wait time | Time spent waiting for locks |
| Error rate | Failed operations |

---

# 55. pgbench — PostgreSQL Benchmarking Tool

PostgreSQL provides `pgbench`.

It can generate controlled database workloads.

Initialise a benchmark database:

```bash
pgbench -i -s 10 database_engineering_lab
```

Run a benchmark:

```bash
pgbench -c 10 -j 2 -T 60 database_engineering_lab
```

Conceptually:

- `-c 10` means 10 concurrent clients.
- `-j 2` means 2 worker threads.
- `-T 60` means a 60-second duration.

Actual options and output depend on pgbench version.

## 55.1 What does pgbench measure?

It can report:

- Transactions per second.
- Latency.
- Failed transactions.
- Connection behaviour.
- Workload performance.

## 55.2 Important warning

A pgbench benchmark is not automatically representative of your application.

Its default workload is a specific benchmark scenario.

For realistic performance evaluation, create custom scripts reflecting actual application behaviour.

---

# 56. Before-and-After Performance Investigation

Use a consistent report structure.

| Measurement | Before | After |
|---|---:|---:|
| Mean latency | Record | Record |
| p95 latency | Record | Record |
| p99 latency | Record | Record |
| Throughput | Record | Record |
| CPU usage | Record | Record |
| Shared reads | Record | Record |
| Temp writes | Record | Record |
| Index size | Record | Record |
| Write latency | Record | Record |

A query optimisation can improve read performance while increasing write overhead.

That trade-off must be documented.

---

# 🏭 PART G — INDUSTRY CASE STUDIES

# 57. Case Study 01 — DHritii Learning Dashboard Is Slow

### Situation

The learning dashboard loads:

- Student information.
- Course enrolments.
- Lesson progress.
- Quiz scores.
- Recent activity.

The dashboard is slow under heavy usage.

### Initial hypothesis

The query might be performing too many joins or processing excessive rows.

### Investigation

1. Capture `EXPLAIN (ANALYZE, BUFFERS)`.
2. Check join algorithms.
3. Compare estimated and actual rows.
4. Investigate join fanout.
5. Inspect relevant indexes.
6. Examine aggregation operations.
7. Check temporary file usage.
8. Review query frequency.

### Possible solution

Preaggregate independent one-to-many relations before joining them.

For example:

```sql
WITH progress_summary AS (
    SELECT
        student_id,
        COUNT(*) AS completed_lessons
    FROM lesson_progress
    WHERE completed = TRUE
    GROUP BY student_id
),
quiz_summary AS (
    SELECT
        student_id,
        AVG(score) AS average_score
    FROM quiz_attempts
    GROUP BY student_id
)
SELECT
    s.student_id,
    s.student_name,
    p.completed_lessons,
    q.average_score
FROM students AS s
LEFT JOIN progress_summary AS p
    ON p.student_id = s.student_id
LEFT JOIN quiz_summary AS q
    ON q.student_id = s.student_id;
```

This avoids directly multiplying independent child-table rows.

The best design still depends on dashboard semantics and workload.

---

# 58. Case Study 02 — An Index Makes Writes Slower

### Situation

A developer adds 12 indexes to a frequently updated activity table.

Reads improve in a few queries.

However, INSERT and UPDATE latency increases.

### Why?

Every relevant index may need maintenance when rows are inserted, deleted or updated.

More indexes can increase:

- Write amplification.
- WAL generation.
- Storage consumption.
- Cache pressure.
- Vacuum and maintenance work.

### Engineering solution

- Inspect index usage.
- Identify redundant indexes.
- Check constraint-related indexes.
- Analyse read/write workload balance.
- Benchmark removal candidates in a controlled environment.
- Verify application query performance after changes.

Never drop an index just because its scan count is low.

It may enforce a constraint or support an important rare query.

---

# 59. Case Study 03 — Production Deadlocks

### Situation

Two application requests transfer money between accounts.

One locks account 1 and then account 2.

Another locks account 2 and then account 1.

Deadlocks occur.

### Root cause

Inconsistent lock acquisition order.

### Possible engineering fix

Always lock accounts in a deterministic order.

Conceptual approach:

```sql
BEGIN;

SELECT *
FROM accounts
WHERE account_id IN (1, 2)
ORDER BY account_id
FOR UPDATE;

-- Validate balances and perform the transfer.

COMMIT;
```

The application must still validate affected rows and maintain correct transaction semantics.

For financial workflows, idempotency, reconciliation and external-system coordination are also necessary.

---

# 60. Case Study 04 — A Query Becomes Slow After Data Growth

### Situation

A query was fast with 10,000 rows.

It becomes slow with 10 million rows.

### Possible causes

- Sequential scan cost increased.
- Index selectivity changed.
- Statistics are outdated.
- Data distribution changed.
- Sort operations became larger.
- Hash operations began spilling.
- Cache pressure increased.

### Investigation

Compare:

- Old and new execution plans.
- Table and index sizes.
- Estimated and actual rows.
- Buffer statistics.
- Query latency.
- Resource usage.

Do not assume adding an index will solve every scaling problem.

---

# 🧰 PART H — TROUBLESHOOTING PLAYBOOK

# 61. Diagnostic Decision Tree

```text
                QUERY IS SLOW
                      |
                      v
             CAPTURE EXECUTION PLAN
                      |
          ┌───────────┼────────────┐
          |           |            |
          v           v            v
      BAD PLAN     LOCK WAIT    RESOURCE ISSUE
          |           |            |
          v           v            v
      CHECK EST.   CHECK BLOCKING  CHECK CPU
      AND ACTUAL   SESSIONS        MEMORY
          |           |            |
          v           v            v
      CHECK STATS  CHECK LOCKS    CHECK I/O
      AND INDEXES  AND TXNS       AND TEMP
          |           |            |
          └───────────┼────────────┘
                      |
                      v
               FORM HYPOTHESIS
                      |
                      v
                TEST SAFELY
                      |
                      v
                VERIFY RESULTS
```

## 61.1 Query slow but no lock wait

Investigate:

- Execution plan.
- Statistics.
- Indexes.
- Join strategy.
- Sort/hash operations.
- CPU and I/O.

## 61.2 Query waiting on a lock

Investigate:

- Blocking PID.
- Blocking query.
- Transaction age.
- Lock type.
- Application transaction boundaries.

## 61.3 Query uses excessive temporary storage

Investigate:

- Sort nodes.
- Hash nodes.
- `work_mem`.
- Input row counts.
- Query shape.
- Concurrent workload.

## 61.4 Query has incorrect estimates

Investigate:

- ANALYZE freshness.
- Data skew.
- `pg_stats`.
- Extended statistics.
- Parameter distribution.
- Planner limitations.

---

# 🎓 PART I — AKTU AND GATE PREPARATION

# 62. Important Short-Answer Questions

### Q1. What is cardinality estimation?

Cardinality estimation is the planner's prediction of how many rows an operation will produce.

### Q2. What is selectivity?

Selectivity is the estimated fraction of rows satisfying a condition.

### Q3. What is a Hash Join?

A Hash Join uses a hash table to match rows, commonly for equality join conditions.

### Q4. What is a Nested Loop Join?

A Nested Loop Join repeatedly processes one input against another input, often using an efficient index lookup on the inner side.

### Q5. What is a Merge Join?

A Merge Join matches ordered inputs by advancing through their sorted join keys.

### Q6. What is an index-only scan?

An index-only scan can return required values from an index without fetching heap tuples when visibility information permits.

### Q7. What is a partial index?

A partial index contains entries only for rows satisfying its predicate.

### Q8. What is a GIN index?

GIN is an inverted-index access method useful for suitable multi-component values such as arrays, JSONB and full-text search.

### Q9. What is a BRIN index?

BRIN stores summaries of value ranges across groups of table blocks.

### Q10. What is a deadlock?

A deadlock occurs when transactions form a cyclic dependency in which each waits for a resource held by another.

### Q11. What is lock contention?

Lock contention occurs when concurrent operations compete for incompatible locks.

### Q12. What is keyset pagination?

Keyset pagination retrieves the next page using the last observed ordering key rather than a large OFFSET.

---

# 63. AKTU Long-Answer Questions

Prepare detailed answers with diagrams for:

1. Explain cost-based query optimisation.
2. Explain cardinality and selectivity estimation.
3. Describe PostgreSQL query execution plans.
4. Compare Nested Loop, Hash Join and Merge Join.
5. Explain B-tree index structure and operations.
6. Explain composite and partial indexes.
7. Explain expression indexes and covering indexes.
8. Differentiate GIN, GiST, SP-GiST and BRIN.
9. Explain index-only scans.
10. Explain parallel query execution.
11. Explain lock modes in PostgreSQL.
12. Explain deadlocks and their prevention.
13. Explain blocking chains.
14. Explain keyset pagination.
15. Explain query benchmarking.

---

# 64. GATE-Style Questions

### Question 1

A table contains 1,000,000 rows.

A query condition is estimated to match 10,000 rows.

What is its estimated selectivity?

A. 0.001  
B. 0.01  
C. 0.1  
D. 10

**Answer: B**

```text
10,000 / 1,000,000 = 0.01
```

### Question 2

Which join algorithm is particularly suitable for an equality join when building a hash table is feasible?

A. Hash Join  
B. Nested Loop only  
C. Cartesian Join  
D. Cross Join

**Answer: A**

### Question 3

Which index type is particularly suitable for physically correlated data across large block ranges?

A. GIN  
B. BRIN  
C. Hash  
D. B-tree only

**Answer: B**

### Question 4

Which condition is important for an index-only scan to avoid heap visibility checks?

A. Every query must use ORDER BY.  
B. Relevant heap pages must be marked all-visible.  
C. The table must have no indexes.  
D. `work_mem` must be unlimited.

**Answer: B**

### Question 5

Two transactions each hold a lock required by the other.

What is this situation called?

A. Selectivity  
B. Deadlock  
C. Cache hit  
D. Index-only scan

**Answer: B**

### Question 6

What is the main risk of blindly increasing `work_mem` globally?

A. Every query becomes faster.  
B. Concurrent memory consumption may become excessive.  
C. PostgreSQL disables indexes.  
D. WAL is disabled.

**Answer: B**

---

# 🧠 PART J — INDEPENDENT ENGINEERING CHALLENGES

# 65. Challenge 01 — Query Planner Detective

Create a dataset with:

- At least 100,000 records.
- Uneven data distribution.
- Multiple filter columns.
- Correlated columns.

Investigate:

- Estimated rows.
- Actual rows.
- Statistics.
- Selectivity.
- Extended statistics.

**Deliverable:** Planner estimation investigation report.

# 66. Challenge 02 — Join Algorithm Investigator

Build two related tables.

Compare:

- Nested Loop.
- Hash Join.
- Merge Join.

Investigate the plans chosen by PostgreSQL.

Where appropriate, use planner settings only in an isolated session to study alternative plans.

Do not treat forced plans as production recommendations.

**Deliverable:** Join strategy comparison report.

# 67. Challenge 03 — Index Architect

Create and evaluate:

- B-tree index.
- Composite index.
- Partial index.
- Expression index.
- Covering index.
- GIN index.
- BRIN index.

Compare:

- Read performance.
- Write performance.
- Storage consumption.
- Query plans.
- Workload suitability.

**Deliverable:** Index design decision report.

# 68. Challenge 04 — Concurrency Investigator

Create two-session experiments for:

- Blocking.
- Row-level locks.
- NOWAIT.
- SKIP LOCKED.
- Deadlocks.
- Consistent lock ordering.

**Deliverable:** Concurrency investigation report.

# 69. Challenge 05 — Performance Benchmark Engineer

Choose a representative workload.

Measure before and after an optimisation.

Record:

- p50 latency.
- p95 latency.
- p99 latency.
- Throughput.
- CPU.
- Memory.
- I/O.
- Temporary storage.
- Index storage.
- Write overhead.

**Deliverable:** Benchmark and optimisation report.

---

# 🏭 PART K — DHritii PERFORMANCE ENGINEERING PROJECT

# 70. DHritii Database Performance Laboratory

The practical project for this module will be an evolving performance-investigation toolkit.

## Project objectives

Build a set of repeatable diagnostic scripts and reports for a PostgreSQL-backed learning platform.

### Component 1 — Query Planner Inspector

Capabilities:

- Capture execution plans.
- Record estimated and actual rows.
- Identify estimation differences.
- Record buffer activity.
- Compare plans across experiments.

### Component 2 — Index Evaluation Toolkit

Capabilities:

- Inspect index definitions.
- Inspect index usage statistics.
- Compare index sizes.
- Identify possible redundant indexes.
- Evaluate index candidates.
- Document read/write trade-offs.

### Component 3 — Concurrency Inspector

Capabilities:

- Inspect active sessions.
- Identify blocked sessions.
- Identify blocking PIDs.
- Inspect lock information.
- Record transaction age.
- Produce deadlock investigation notes.

### Component 4 — Performance Benchmark Suite

Capabilities:

- Run repeatable SQL workloads.
- Record latency.
- Record throughput.
- Compare query plans.
- Track resource usage.
- Store before-and-after results.

## Proposed architecture

```text
       DHritii PERFORMANCE LAB
                  |
       ┌──────────┼───────────┐
       |          |           |
       v          v           v
    PLANNER     INDEX      CONCURRENCY
   INSPECTOR   ANALYSER     INSPECTOR
       |          |           |
       └──────────┼───────────┘
                  |
                  v
            BENCHMARK ENGINE
                  |
                  v
          PERFORMANCE REPORTS
                  |
                  v
           ENGINEERING DECISIONS
```

The toolkit should initially be read-only.

Any automated database modification should require a separate, explicitly controlled workflow.

---

# 🛡️ PART L — PERFORMANCE ENGINEERING SAFETY RULES

# 71. Common Mistakes to Avoid

### Mistake 1 — Adding indexes everywhere

More indexes can increase write cost, storage and maintenance overhead.

### Mistake 2 — Increasing work_mem without measuring

Memory consumption can multiply across operations and sessions.

### Mistake 3 — Forcing sequential scans off

This can hide the real planning problem and produce worse plans.

### Mistake 4 — Treating every sequential scan as bad

A sequential scan may be the cheapest option when a query needs a large fraction of a table.

### Mistake 5 — Using DISTINCT to hide join fanout

This can hide incorrect query design and may produce expensive execution.

### Mistake 6 — Terminating blocking sessions blindly

The blocking transaction may be performing an important operation.

### Mistake 7 — Retrying every database error

Only appropriate transient failures should be retried, with correct transaction and idempotency handling.

### Mistake 8 — Comparing benchmarks under different conditions

Different cache states, data sizes or concurrent workloads make comparisons unreliable.

### Mistake 9 — Assuming an index scan is always faster

The planner may correctly choose a sequential scan.

### Mistake 10 — Optimising only one query

A change that helps one query may hurt the overall workload.

---

# 🏆 PART M — MODULE COMPLETION AND MASTERY

# 72. Mastery Checklist

## Query Planner

- [ ] Explain cost-based optimisation.
- [ ] Understand startup and total cost.
- [ ] Explain cardinality estimation.
- [ ] Explain selectivity.
- [ ] Investigate data skew.
- [ ] Inspect planner statistics.
- [ ] Understand extended statistics.
- [ ] Compare estimated and actual rows.
- [ ] Investigate plan regressions.

## Query Execution

- [ ] Explain Nested Loop Join.
- [ ] Explain Hash Join.
- [ ] Explain Merge Join.
- [ ] Understand HashAggregate.
- [ ] Understand GroupAggregate.
- [ ] Investigate sort spilling.
- [ ] Understand `work_mem`.
- [ ] Explain parallel query execution.
- [ ] Understand JIT at a conceptual level.
- [ ] Understand generic and custom plans.

## Index Engineering

- [ ] Explain B-tree internals.
- [ ] Design composite indexes.
- [ ] Design partial indexes.
- [ ] Create expression indexes.
- [ ] Understand INCLUDE columns.
- [ ] Explain index-only scans.
- [ ] Understand GIN.
- [ ] Understand GiST.
- [ ] Understand SP-GiST.
- [ ] Understand BRIN.
- [ ] Understand Hash indexes.
- [ ] Investigate index validity.
- [ ] Understand concurrent index creation.
- [ ] Evaluate index maintenance overhead.

## Concurrency

- [ ] Explain table-level locks.
- [ ] Explain row-level locks.
- [ ] Understand lock compatibility.
- [ ] Investigate blocking sessions.
- [ ] Understand NOWAIT.
- [ ] Understand SKIP LOCKED.
- [ ] Reproduce a deadlock.
- [ ] Explain deadlock prevention.
- [ ] Understand advisory locks.
- [ ] Understand serialization failures.

## Performance Engineering

- [ ] Investigate slow queries.
- [ ] Analyse buffer activity.
- [ ] Investigate temporary storage.
- [ ] Understand tail latency.
- [ ] Investigate N+1 queries.
- [ ] Understand keyset pagination.
- [ ] Use `pg_stat_statements`.
- [ ] Benchmark workloads.
- [ ] Compare before-and-after measurements.
- [ ] Produce an evidence-based optimisation report.

---

# 73. Assessment Rubric

| Assessment area | Weight |
|---|---:|
| Query planner and statistics | 15% |
| Advanced query execution | 15% |
| Index engineering | 20% |
| Concurrency and lock investigation | 20% |
| Performance diagnostics | 15% |
| Benchmark and engineering report | 15% |
| **Total** | **100%** |

### Suggested mastery interpretation

| Score | Interpretation |
|---|---|
| Below 50% | Revisit foundations |
| 50–69% | Developing engineering capability |
| 70–84% | Competent practical understanding |
| 85–94% | Strong engineering capability |
| 95–100% | Excellent demonstrated mastery |

Practical evidence is mandatory regardless of quiz score.

---

# 🔗 74. Knowledge Bridge — Module 03

Excellent work! 🎉

You now understand how PostgreSQL selects execution plans, evaluates indexes, processes joins, manages memory and coordinates concurrent transactions.

You can now investigate:

- Incorrect planner estimates.
- Expensive joins.
- Index design problems.
- Temporary-file usage.
- Query-plan regressions.
- Lock contention.
- Blocking chains.
- Deadlocks.
- Performance bottlenecks.

But there is one final engineering question.

**What happens when these problems appear together in a production incident?**

For example:

A deployment introduces a migration.

The migration waits for a lock.

Application requests begin accumulating.

Connection pools become exhausted.

Autovacuum falls behind.

Replication lag increases.

The dashboard becomes unavailable.

This is no longer just a query optimisation problem.

It is a production troubleshooting problem.

That is the purpose of our next module.

## 🚀 Next Module

**PostgreSQL L3 — Module 03: Production Troubleshooting, Root-Cause Analysis and Failure Engineering**

We will learn to:

1. Investigate production incidents.
2. Diagnose database outages.
3. Analyse resource saturation.
4. Investigate replication and WAL failures.
5. Diagnose vacuum and storage incidents.
6. Recover failed database operations.
7. Perform root-cause analysis.
8. Write professional incident reports.
9. Build preventive reliability controls.

---

# ❤️ FINAL ENGINEERING PRINCIPLE

A beginner sees a slow query and says:

"Let's add an index." 😅

An implementer creates an index and checks whether the query works.

An engineer asks:

- Why is the query slow?
- What does the execution plan show?
- Are the estimates correct?
- Is the workload CPU-bound or I/O-bound?
- Is the index suitable?
- What is the write overhead?
- Are locks involved?
- Does the optimisation improve p95 and p99 latency?
- Does it improve the entire workload?
- Can the result be reproduced?

That is the difference between knowing PostgreSQL and engineering PostgreSQL. 🧠

**Our objective is not to make individual queries look fast; it is to make the database workload efficient, predictable and reliable.** 🚀
