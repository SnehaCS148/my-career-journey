# MySQL L3 — Module 02
# Advanced Query Optimisation, Index Engineering, Execution Plans and Performance Diagnostics

> 🔬 Tier: A — Deep Database Engineering  
> 🎯 Mastery Level: L3 — Engineer  
> 📚 Module: 02 of 05  
> 🗄️ Database: MySQL with InnoDB  
> 🧠 Mission: Understand, investigate, optimise and validate real SQL query execution.

---

# 1. The Great Database Race 🏎️

Imagine your university has 10 lakh student records.

You need to find one student:

```sql
SELECT *
FROM students
WHERE student_id = 50001;
```

There are two possible approaches.

### Approach A — Check every student 🔍

```text
Student 1       ❌
Student 2       ❌
Student 3       ❌
Student 4       ❌
...
Student 50001   ✅
```

The database may need to examine a large number of records.

### Approach B — Use an index 🌳

```text
              INDEX
                |
                v
          Locate student
                |
                v
           Student 50001
                |
                v
             RESULT
```

Much less searching may be required.

But here's the interesting part. 🤯

**MySQL does not blindly use every available index.**

It evaluates different execution strategies and estimates their costs.

That decision-making component is the query optimizer.

---

# 2. What Is Query Optimisation? 🧠

Query optimisation is the process of choosing an efficient execution strategy for an SQL query.

Suppose you write:

```sql
SELECT *
FROM students
WHERE department_id = 5;
```

MySQL might consider:

1. Full table scan.
2. Secondary-index lookup.
3. Index range scan.
4. Another available access path.

It estimates the cost of these alternatives and chooses a plan.

The selected plan is called the execution plan.

### The complete journey

```text
           SQL QUERY
               |
               v
          SQL PARSER
               |
               v
       SEMANTIC ANALYSIS
               |
               v
        QUERY OPTIMIZER
               |
       +-------+-------+
       |       |       |
       v       v       v
     PLAN A  PLAN B  PLAN C
       |       |       |
       +-------+-------+
               |
               v
       COST ESTIMATION
               |
               v
        SELECT PLAN
               |
               v
          EXECUTION
               |
               v
            RESULT
```

The optimizer does not necessarily enumerate every theoretically possible plan.

It uses implementation-specific transformations, heuristics and cost estimation.

---

# 3. The Two Most Important Words: Cardinality and Selectivity 🎯

Before understanding the optimizer, we need two important concepts.

## 3.1 Cardinality

In database engineering, cardinality can refer to different things depending on context.

For query optimisation, we commonly use it to describe the estimated number of rows produced by an operation.

Imagine:

```text
students table = 100,000 rows
```

A query returns:

```text
100 rows
```

Its result cardinality is 100 rows.

The optimizer needs to estimate how many rows an operation will produce.

Why?

Because processing 100 rows and processing 90,000 rows are very different jobs.

## 3.2 Selectivity

Selectivity describes how restrictive a predicate is.

Suppose:

```text
Total students = 100,000
Students in CSE = 10,000
```

The predicate:

```sql
WHERE department_id = 5
```

returns 10% of the table, assuming department 5 contains 10,000 students.

A simple selectivity calculation is:

```text
Selectivity =
Matching Rows / Total Rows
```

Therefore:

```text
10,000 / 100,000 = 0.10

Selectivity = 10%
```

Lower selectivity means fewer rows match.

Higher selectivity means more rows match.

### Visual understanding

```text
TOTAL DATA: 100,000 ROWS

+-----------------------------------+
|                                   |
|              ALL ROWS             |
|                                   |
+-----------------------------------+

MATCHING DATA: 10,000 ROWS

+-----------------------------------+
|              MATCH                |
|             10,000                |
+-----------------------------------+
```

A highly selective predicate can make an index attractive.

But index usage also depends on table size, row width, index structure, caching, query shape and estimated costs.

---

# 4. How Does MySQL Estimate Query Cost? 💰

Imagine you have two routes to reach your college.

| Route | Distance | Traffic |
|---|---:|---|
| Route A | 5 km | Heavy |
| Route B | 8 km | Low |

The shortest route is not necessarily the fastest.

Similarly, an index is not automatically the cheapest database execution strategy.

MySQL uses cost estimates to compare possible plans.

Its estimates can involve:

- Number of rows examined.
- Number of pages accessed.
- Index access cost.
- Storage I/O assumptions.
- CPU-related work.
- Join processing.
- Data distribution statistics.

### Important distinction

Estimated cost is not the same as actual execution time.

```text
ESTIMATED COST
      |
      v
OPTIMIZER'S PREDICTION

ACTUAL EXECUTION TIME
      |
      v
OBSERVED RUNTIME
```

Both are important.

An engineer compares estimates with actual behaviour.

---

# 5. Statistics — How Does MySQL Know What's Inside a Table? 📊

Imagine a teacher asks:

"How many students scored above 80?"

You cannot answer accurately without knowing something about the marks distribution.

MySQL faces a similar problem.

It needs statistics to estimate how many rows may match a condition.

## 5.1 Table statistics

MySQL maintains statistical information about tables and indexes.

These statistics help the optimizer estimate:

- Table size.
- Index cardinality.
- Data distribution.
- Number of matching rows.

Some statistics are persistent, while others may be transient or recalculated.

## 5.2 Index cardinality estimates

Consider:

```text
department_id

1
1
1
1
2
2
3
3
4
5
```

There are 10 records but only 5 distinct values.

The distinct-value count affects the expected selectivity of equality predicates.

An index with many distinct values can often be useful for selective equality searches.

But distinct-value count alone does not describe the full distribution.

## 5.3 Inspect statistics

```sql
SHOW INDEX FROM students;
```

Look at:

```text
Cardinality
```

This is an estimate of the number of distinct values in the index.

It is not guaranteed to be an exact count.

## 5.4 Refresh statistics

```sql
ANALYZE TABLE students;
```

This requests an update of table and index statistics.

Do not run it blindly in production without understanding workload and operational impact.

---

# 6. Histograms — When Average Statistics Are Not Enough 📈

Imagine a classroom with 100 students.

Ninety students scored between 40 and 60.

Ten students scored above 95.

If you only know the average score, you cannot understand the complete distribution.

Database optimizers face a similar challenge.

## 6.1 Data skew

Consider this data:

```text
department_id

1 -> 90,000 students
2 -> 5,000 students
3 -> 3,000 students
4 -> 2,000 students
```

Searching department 1 is very different from searching department 4.

A simplistic average estimate could be misleading.

Histograms provide additional information about data distribution.

## 6.2 Create a histogram

For supported MySQL versions:

```sql
ANALYZE TABLE students
UPDATE HISTOGRAM ON department_id
WITH 10 BUCKETS;
```

Inspect optimizer histogram information:

```sql
SELECT
    SCHEMA_NAME,
    TABLE_NAME,
    COLUMN_NAME,
    HISTOGRAM

FROM information_schema.column_statistics
WHERE TABLE_NAME = 'students';
```

Availability and exact behaviour depend on MySQL version.

## 6.3 When are histograms useful?

They may help with:

- Skewed columns.
- Uneven value distributions.
- Predicates without suitable indexes.
- Better selectivity estimation.

Histograms do not guarantee better execution plans.

Their usefulness depends on query patterns and data distribution.

---

# 7. Access Paths — The Different Roads to Your Data 🛣️

An access path describes how the database obtains rows.

Let's examine the most important paths.

## 7.1 Full table scan

The database reads through the table's records to evaluate a condition.

```text
TABLE

101  Aarav
102  Riya
103  Kabir
104  Ananya
105  Dev

      |
      v
CHECK RECORDS
      |
      v
RETURN MATCHES
```

SQL:

```sql
SELECT *
FROM students
WHERE department_id = 5;
```

A full scan is not automatically bad.

If most rows are required, scanning the table may be cheaper than repeatedly looking up individual rows through an index.

## 7.2 Index lookup

The database uses an index to locate matching entries.

```text
QUERY
  |
  v
INDEX
  |
  v
MATCHING KEY
  |
  v
ROW LOCATION
  |
  v
RESULT
```

Example:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

A primary-key lookup is a common example.

## 7.3 Index range scan

A range scan retrieves index entries within a range.

```sql
SELECT *
FROM students
WHERE student_id BETWEEN 100 AND 200;
```

Conceptually:

```text
INDEX

100 ---- 110 ---- 120 ---- 130 ---- 140
 |                                  |
START                              END
```

The database can traverse the relevant index range.

## 7.4 Covering index access

Suppose:

```sql
SELECT student_id
FROM students
WHERE department_id = 5;
```

An index on `department_id` contains the indexed value and the primary-key value.

The database may satisfy this query directly from the index.

This avoids fetching complete clustered records when the selected columns are already available.

## 7.5 Index Condition Pushdown

Index Condition Pushdown, or ICP, allows certain conditions to be evaluated within the storage engine using index entries before fetching full table records.

This can reduce unnecessary clustered-index lookups.

Example:

```sql
SELECT *
FROM students
WHERE department_id = 5
AND student_name LIKE 'A%';
```

If a suitable composite index exists, ICP may help evaluate eligible conditions earlier.

Actual use depends on index structure and optimizer decisions.

---

# 8. EXPLAIN — Your Database's X-Ray Machine 🩻

Now we reach one of the most important tools in query engineering.

`EXPLAIN` displays information about the execution plan selected by MySQL.

Example:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

You may see columns such as:

| Column | Meaning |
|---|---|
| id | Query block identifier |
| select_type | Type of SELECT operation |
| table | Table being accessed |
| partitions | Relevant partitions |
| type | Access method classification |
| possible_keys | Candidate indexes |
| key | Selected index |
| key_len | Length of the used index key |
| ref | Reference used for index lookup |
| rows | Estimated rows examined |
| filtered | Estimated percentage passing conditions |
| Extra | Additional execution information |

Exact output depends on the query and MySQL version.

## 8.1 The `type` column

This field describes the table access method.

Common values include:

- system.
- const.
- eq_ref.
- ref.
- range.
- index.
- ALL.

These are not simply a universal performance ranking.

For example:

`ALL` means a full table scan.

A full table scan may be perfectly reasonable for a small table or a query that needs most of its rows.

## 8.2 The `possible_keys` column

This shows indexes the optimizer considers potentially usable.

It does not mean that all listed indexes will be selected.

## 8.3 The `key` column

This identifies the selected index, if one is selected.

If it is NULL, the chosen plan may not use an index.

That is not automatically an error.

## 8.4 The `rows` column

This represents an estimate of rows examined for the table access.

It is not necessarily the exact number of rows returned by the complete query.

## 8.5 The `filtered` column

This represents the estimated percentage of rows that pass applicable filtering conditions.

Together, `rows` and `filtered` help reason about expected intermediate result sizes.

---

# 9. EXPLAIN FORMAT=JSON — More Detailed Plan Inspection 🔬

Traditional EXPLAIN output is useful but compact.

For deeper inspection:

```sql
EXPLAIN FORMAT=JSON
SELECT *
FROM students
WHERE department_id = 5;
```

JSON output may expose details such as:

- Access type.
- Chosen key.
- Estimated rows.
- Cost information.
- Filtering.
- Nested-loop structure.
- Table conditions.

The exact fields vary by query and server version.

### Engineering exercise

Compare:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 5;
```

With:

```sql
EXPLAIN FORMAT=JSON
SELECT *
FROM students
WHERE department_id = 5;
```

Identify what additional information the JSON representation provides.

---

# 10. EXPLAIN ANALYZE — Prediction Versus Reality 🧪

This is especially important.

Ordinary EXPLAIN primarily describes the chosen plan and estimates.

`EXPLAIN ANALYZE` executes the statement and reports actual execution information alongside estimates.

Example:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 5;
```

You may observe:

- Estimated rows.
- Actual rows.
- Time information.
- Loop counts.
- Iterator-level execution details.

## 10.1 Why is this powerful?

Suppose the optimizer estimates:

```text
Estimated rows = 100
```

But actual execution produces:

```text
Actual rows = 50,000
```

That is a major estimation difference.

You should investigate:

- Statistics.
- Data skew.
- Predicate selectivity.
- Join conditions.
- Histograms.
- Parameter values.

## ⚠️ Safety warning

`EXPLAIN ANALYZE` executes the statement.

Do not casually use it on an UPDATE or DELETE statement.

A modifying statement can actually perform modifications when analysed.

Use safe test data and transactions where appropriate.

---

# 11. Composite Index Engineering — The Leftmost Prefix Rule 🧩

Suppose your application frequently executes:

```sql
SELECT *
FROM students
WHERE department_id = 5
AND admission_year = 2024;
```

You create:

```sql
CREATE INDEX idx_department_year
ON students(department_id, admission_year);
```

This is a composite index.

It contains more than one indexed column.

## 11.1 Index ordering

Conceptually:

```text
(department_id, admission_year)

(1, 2022)
(1, 2023)
(1, 2024)
(2, 2022)
(2, 2023)
(2, 2024)
(5, 2022)
(5, 2023)
(5, 2024)
```

The index is ordered by the first key part, then the next key part.

## 11.2 Leftmost prefix

For an index:

```sql
CREATE INDEX idx_department_year_name
ON students(
    department_id,
    admission_year,
    student_name
);
```

The leading prefixes are:

```text
department_id

department_id + admission_year

department_id + admission_year + student_name
```

Queries using leading index parts may be able to use the index.

A query filtering only by `student_name` generally cannot use the index as an ordinary leftmost-prefix lookup in the same way.

## 11.3 Important example

| Query condition | Leading-prefix compatibility |
|---|---|
| department_id | Yes |
| department_id + admission_year | Yes |
| department_id + admission_year + student_name | Yes |
| admission_year alone | Not as a normal leftmost-prefix lookup |
| student_name alone | Not as a normal leftmost-prefix lookup |

There are exceptions and additional optimizer behaviours, but this is the essential design principle.

## 11.4 Index column ordering

Consider two indexes:

```sql
CREATE INDEX idx_a
ON students(department_id, admission_year);
```

```sql
CREATE INDEX idx_b
ON students(admission_year, department_id);
```

They are not interchangeable.

Choose index order based on:

- Common predicates.
- Equality conditions.
- Range conditions.
- Sorting requirements.
- Grouping patterns.
- Selectivity.
- Workload frequency.

Do not simply put the column with the highest cardinality first in every situation.

---

# 12. Range Conditions and Composite Indexes 🎯

Consider:

```sql
SELECT *
FROM students
WHERE department_id = 5
AND admission_year >= 2023;
```

An index:

```sql
CREATE INDEX idx_department_year
ON students(department_id, admission_year);
```

can support this access pattern.

The equality condition narrows the department portion.

The range condition then limits admission years within that portion.

However, additional index columns after a range condition may have different opportunities for filtering and ordering.

Understand the actual plan rather than assuming every index column contributes equally.

---

# 13. Index Condition Pushdown — Avoid Unnecessary Row Fetches ⚡

Consider:

```sql
SELECT *
FROM students
WHERE department_id = 5
AND student_name LIKE 'A%';
```

Suppose an index contains:

```sql
CREATE INDEX idx_department_name
ON students(department_id, student_name);
```

Without an effective early filtering strategy, the engine may need to retrieve more clustered records than necessary.

With applicable Index Condition Pushdown, some conditions can be checked using index entries before full records are fetched.

This can reduce unnecessary I/O.

In EXPLAIN output, you may see:

```text
Using index condition
```

This indicates that ICP is being used for the relevant access.

---

# 14. SARGability — Write Conditions That Indexes Can Use 🧠

SARGable means Search ARGument ABLE.

In practical terms, a predicate is more index-friendly when the database can use an indexed value directly to locate matching rows.

Consider:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

This is a straightforward index-friendly predicate.

Now:

```sql
SELECT *
FROM students
WHERE YEAR(admission_date) = 2024;
```

Applying a function to the indexed column may prevent a normal range lookup on the original index.

A possible rewrite:

```sql
SELECT *
FROM students
WHERE admission_date >= '2024-01-01'
AND admission_date < '2025-01-01';
```

This makes the range directly available on the column.

The optimizer may now use a suitable index more effectively.

### Another example

Potentially less index-friendly:

```sql
WHERE CAST(student_id AS CHAR) = '101'
```

More direct:

```sql
WHERE student_id = 101
```

Avoid unnecessary functions and implicit type conversions on indexed columns.

Remember that MySQL may still optimise some expressions or use functional indexes in supported cases.

---

# 15. Query Rewriting — Same Meaning, Better Execution? 🔄

Sometimes the SQL statement can be rewritten to express the same requirement more efficiently.

But semantic equivalence must be verified.

## Example A — Avoid unnecessary columns

Less efficient when only two columns are needed:

```sql
SELECT *
FROM students;
```

More focused:

```sql
SELECT student_id, student_name
FROM students;
```

Why?

The database may need to transfer and process less data.

It can also enable covering-index opportunities.

## Example B — EXISTS versus unnecessary row expansion

Suppose you want students who have enrolled in at least one course.

Possible query:

```sql
SELECT DISTINCT s.student_id, s.student_name
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id;
```

Alternative:

```sql
SELECT s.student_id, s.student_name
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE e.student_id = s.student_id
);
```

The second query expresses existence directly.

MySQL may transform eligible EXISTS or IN predicates into semijoin strategies.

Neither form is guaranteed to be universally faster.

Compare execution plans and actual measurements.

## Example C — Avoid accidental duplicate multiplication

If a student has five enrolments, a normal join can return five rows for that student.

If the requirement is simply whether an enrolment exists, EXISTS can express that requirement more directly.

---

# 16. Join Optimisation — How Does MySQL Connect Tables? 🔗

Imagine three tables:

```text
students
   |
   v
enrollments
   |
   v
courses
```

A join combines related rows.

But MySQL must decide how to access the tables and perform the matching.

## 16.1 Nested-loop join

A basic nested-loop model:

```text
FOR EACH ROW IN TABLE A:
    FIND MATCHING ROWS IN TABLE B
```

Example:

```text
STUDENT A
   |
   v
SEARCH ENROLLMENTS

STUDENT B
   |
   v
SEARCH ENROLLMENTS

STUDENT C
   |
   v
SEARCH ENROLLMENTS
```

An efficient index on the inner lookup can be important.

## 16.2 Index nested-loop join

If the inner table has a useful index, the database can use it to find matching rows.

This can be efficient when the outer input is relatively small and indexed lookups are selective.

## 16.3 Hash join

A hash join can build a hash structure from one input and probe it using another input.

Conceptual process:

```text
TABLE A
   |
   v
BUILD HASH TABLE
   |
   v
TABLE B
   |
   v
PROBE HASH TABLE
   |
   v
MATCHES
```

MySQL supports hash joins for eligible query plans in supported versions.

The optimizer decides whether the strategy is suitable.

## 16.4 Join order

Consider:

```sql
SELECT *
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id
JOIN courses AS c
    ON e.course_id = c.course_id;
```

The SQL order does not necessarily dictate the complete physical join execution order.

The optimizer may choose a different order when transformations are legal and beneficial.

## 16.5 Why join order matters

Imagine:

```text
students = 100,000 rows
enrollments = 1,000,000 rows
courses = 5,000 rows
```

Different join orders can produce different intermediate result sizes.

The optimizer tries to select an efficient plan using its estimates.

Poor estimates can lead to poor decisions.

---

# 17. Join Buffering and Block Nested-Loop Concepts 🧰

When indexed lookups are not suitable, join buffering can help some join operations.

Rather than processing only one outer row at a time, the engine can buffer groups of rows to reduce repeated work.

Historically, block nested-loop and related buffering strategies were important in MySQL join processing.

Modern MySQL versions also use hash joins for eligible cases.

The exact strategy depends on release and query shape.

Do not assume every join uses the same algorithm.

---

# 18. Subquery Optimisation — Can MySQL Transform Your Query? 🔄

Consider:

```sql
SELECT student_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
);
```

MySQL may transform eligible subqueries into other execution strategies.

Examples include:

- Semijoin transformations.
- Materialisation.
- EXISTS-related transformations.
- Derived-table merging where applicable.

## 18.1 Semijoin

A semijoin returns rows from one side when matching rows exist on the other side.

It avoids returning repeated copies of the outer row merely because several inner matches exist.

## 18.2 Materialisation

MySQL may compute a subquery result and store it temporarily for later use.

This can be useful in certain query shapes.

But materialisation also has a cost.

## 18.3 Derived-table merging

A derived table may sometimes be merged into the surrounding query rather than materialised separately.

Whether merging is possible depends on the query structure and MySQL's transformation rules.

---

# 19. ORDER BY and GROUP BY Optimisation 📚

Consider:

```sql
SELECT *
FROM students
ORDER BY admission_year;
```

If a suitable index supports the ordering, MySQL may avoid a separate sorting operation.

But not every index can satisfy every ordering requirement.

For example:

```sql
ORDER BY department_id, admission_year;
```

An index beginning with those columns may help.

## 19.1 Filesort

You may see:

```text
Using filesort
```

This does not necessarily mean that MySQL wrote the entire sort to disk.

Filesort is the name of a sorting method used when an index cannot directly satisfy the ordering requirement.

The sorting operation may use memory, disk or both depending on conditions.

## 19.2 Temporary tables

You may see:

```text
Using temporary
```

This indicates that a temporary table is involved in the plan.

Temporary tables may be in memory or on disk depending on their characteristics and configuration.

Do not treat either message as automatic proof of a performance problem.

Investigate the actual workload.

---

# 20. Index Merge — Combining Multiple Indexes 🧩

Suppose you have:

```sql
CREATE INDEX idx_department
ON students(department_id);

CREATE INDEX idx_year
ON students(admission_year);
```

Query:

```sql
SELECT *
FROM students
WHERE department_id = 5
AND admission_year = 2024;
```

MySQL may consider an Index Merge strategy for eligible queries.

Conceptually:

```text
INDEX A
  |
  v
CANDIDATE ROW IDS
  |
  +----------+
             |
             v
          COMBINE
             ^
             |
  +----------+
  |
  v
INDEX B
```

Possible strategies include:

- Intersection.
- Union.
- Sort-union.

Index Merge is not automatically better than a well-designed composite index.

Compare the plans and benchmark the actual query.

---

# 21. Functional Indexes — Indexing an Expression 🧪

Sometimes an application frequently searches using an expression.

Example:

```sql
SELECT *
FROM users
WHERE LOWER(email) = 'aman@example.com';
```

A normal index on `email` may not directly support the expression in the expected way.

MySQL supports functional key parts in suitable versions.

Example:

```sql
CREATE INDEX idx_lower_email
ON users ((LOWER(email)));
```

The expression and query must match the applicable functional-index requirements.

This is useful when the workload genuinely needs expression-based searches.

Functional indexes also increase write and storage costs.

---

# 22. Invisible Indexes — Test Index Removal Safely 👻

Imagine you suspect an index is no longer useful.

Deleting it immediately could affect production queries.

MySQL supports invisible indexes.

Example:

```sql
ALTER TABLE students
ALTER INDEX idx_department INVISIBLE;
```

The optimizer normally ignores an invisible index for query planning.

You can test the effect before physically removing it.

Restore visibility:

```sql
ALTER TABLE students
ALTER INDEX idx_department VISIBLE;
```

Important:

An invisible index is still maintained during relevant data modifications.

It is not the same as dropping an index.

Use it as part of a controlled index-management strategy.

---

# 23. Query Performance Diagnostics — Stop Guessing, Start Investigating 🕵️

A slow query can have several causes.

```text
                 SLOW QUERY
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       BAD PLAN    LOCK WAIT    RESOURCE
                                  PRESSURE
          |           |           |
          +-----------+-----------+
                      |
                      v
               ROOT CAUSE
```

Possible causes include:

- Missing index.
- Poor index order.
- Incorrect cardinality estimates.
- Expensive joins.
- Large intermediate results.
- Lock contention.
- Disk I/O pressure.
- CPU saturation.
- Network delay.
- Connection-pool problems.
- Excessive data transfer.

A proper diagnosis must distinguish these possibilities.

---

# 24. Slow Query Log — Find Queries That Need Attention 🐌

MySQL provides a slow query log.

It records queries that satisfy configured slow-query logging conditions.

Inspect:

```sql
SHOW VARIABLES LIKE 'slow_query_log';
```

Inspect the threshold:

```sql
SHOW VARIABLES LIKE 'long_query_time';
```

Inspect the log location:

```sql
SHOW VARIABLES LIKE 'slow_query_log_file';
```

Example configuration:

```sql
SET GLOBAL slow_query_log = ON;

SET GLOBAL long_query_time = 1;
```

This example changes global runtime settings.

Persistence across restarts depends on configuration and server version.

Be careful when enabling detailed logging in a production environment because logging creates additional I/O and storage requirements.

## 24.1 What should you do with slow queries?

1. Identify the query.
2. Identify the application endpoint.
3. Inspect the execution plan.
4. Determine whether it is CPU-, I/O- or lock-bound.
5. Examine indexes and statistics.
6. Reproduce the workload.
7. Test a proposed change.
8. Compare results.
9. Verify correctness.
10. Document the outcome.

---

# 25. Performance Schema — Observe What MySQL Is Doing 🔬

Performance Schema provides instrumentation for observing server execution and resource activity.

It can help investigate:

- Statement execution.
- Wait events.
- Locks.
- Memory instrumentation.
- File I/O.
- Table activity.
- Stage information.

Inspect:

```sql
SHOW VARIABLES LIKE 'performance_schema';
```

A useful statement summary table is:

```sql
SELECT *
FROM performance_schema.events_statements_summary_by_digest
ORDER BY SUM_TIMER_WAIT DESC
LIMIT 10;
```

This helps identify statement patterns that consume substantial cumulative execution time.

The digest groups similar statements.

Instrumentation and collected information depend on configuration and version.

Do not assume every instrument is enabled.

---

# 26. Lock Wait Diagnostics — When the Query Is Not Actually Slow 🔒

Imagine your query is ready to update a record.

But another transaction holds a conflicting lock.

Your query waits.

It may appear slow even though its execution plan is efficient.

Inspect active transactions:

```sql
SELECT *
FROM information_schema.innodb_trx;
```

Inspect lock information where supported:

```sql
SELECT *
FROM performance_schema.data_locks;
```

Inspect waiting relationships:

```sql
SELECT *
FROM performance_schema.data_lock_waits;
```

Exact availability and columns depend on MySQL release and privileges.

### Important distinction

```text
SLOW EXECUTION

QUERY
  |
  v
CPU / I/O WORK
  |
  v
RESULT


LOCK WAIT

QUERY
  |
  v
WAIT FOR LOCK
  |
  v
LOCK RELEASED
  |
  v
EXECUTION CONTINUES
```

These require different fixes.

Adding another index will not necessarily solve a lock-contention problem.

---

# 27. Benchmarking — How Do We Prove an Optimisation Works? 📏

Imagine you optimise a query.

It feels faster.

Is it actually faster?

You need measurement.

## 27.1 Important metrics

| Metric | Meaning |
|---|---|
| Latency | Time required for an operation |
| Throughput | Operations completed per unit of time |
| Rows examined | Records considered during query processing |
| Rows returned | Records delivered as results |
| CPU utilisation | Processor resources consumed |
| I/O operations | Storage activity |
| Lock wait time | Time spent waiting for locks |
| Error rate | Frequency of failed operations |

## 27.2 Why one execution is not enough

One execution can be affected by:

- Cache state.
- Background activity.
- Network variation.
- Operating-system scheduling.
- Concurrent workloads.
- Storage conditions.

Use repeated controlled measurements.

## 27.3 Basic experiment design

```text
BASELINE
   |
   v
MEASURE
   |
   v
CHANGE ONE THING
   |
   v
MEASURE AGAIN
   |
   v
COMPARE
   |
   v
VERIFY CORRECTNESS
```

Change one major variable at a time where possible.

Record:

- MySQL version.
- Dataset size.
- Hardware.
- Query text.
- Index definitions.
- Cache conditions.
- Concurrency.
- Measurement method.

Do not compare results from fundamentally different environments as if they were directly equivalent.

---

# 28. A Practical Query Optimisation Laboratory 🧪

Now let's create a realistic experiment.

## Objective

Investigate how indexes and query plans influence execution.

### Step 1 — Create database

```sql
CREATE DATABASE query_engineering_lab;

USE query_engineering_lab;
```

### Step 2 — Create table

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    student_name VARCHAR(100),
    department_id INT,
    admission_year INT,
    email VARCHAR(150),
    marks DECIMAL(5,2)
) ENGINE=InnoDB;
```

### Step 3 — Generate test records

You can use a programming language to generate a larger dataset.

Python example:

```python
import random
import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="YOUR_PASSWORD",
    database="query_engineering_lab"
)

cursor = connection.cursor()

records = []

for student_id in range(1, 100001):
    department_id = random.randint(1, 10)
    admission_year = random.randint(2020, 2026)

    records.append((
        student_id,
        f"Student {student_id}",
        department_id,
        admission_year,
        f"student{student_id}@example.com",
        round(random.uniform(40, 100), 2)
    ))

cursor.executemany(
    """
    INSERT INTO students
    (
        student_id,
        student_name,
        department_id,
        admission_year,
        email,
        marks
    )
    VALUES (%s, %s, %s, %s, %s, %s)
    """,
    records
)

connection.commit()

cursor.close()
connection.close()
```

Install the connector in your Python environment:

```bash
pip install mysql-connector-python
```

This dataset is intentionally synthetic.

It uses a relatively uniform random distribution and does not represent realistic university data skew.

### Step 4 — Test without a secondary index

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 5;
```

Record the selected access path.

### Step 5 — Create an index

```sql
CREATE INDEX idx_department
ON students(department_id);
```

### Step 6 — Inspect the plan again

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 5;
```

### Step 7 — Compare execution

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 5;
```

Record:

- Access type.
- Selected key.
- Estimated rows.
- Actual rows.
- Execution timing.

### Step 8 — Test a composite index

```sql
CREATE INDEX idx_department_year
ON students(department_id, admission_year);
```

Test:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 5
AND admission_year = 2024;
```

### Step 9 — Test a range query

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 5
AND admission_year >= 2024;
```

### Step 10 — Write your conclusion

Answer:

1. Did the access path change?
2. Did the estimated row count change?
3. Did actual execution improve?
4. Was the improvement consistent?
5. Did the new index increase storage?
6. What additional write cost does the index introduce?

Your answer must be based on your actual observations.

---

# 29. Industry Case Study — The Index That Made Everything Worse 😭

Imagine an application that receives:

- 10,000 reads per minute.
- 8,000 writes per minute.

A developer notices that one query is slow.

They add five new indexes.

The query becomes faster.

But the application now experiences:

- Slower INSERT operations.
- Slower UPDATE operations.
- Increased disk consumption.
- More buffer-pool pressure.
- Additional index maintenance.

Why?

Every relevant index must be maintained when table data changes.

Indexes are not free.

## Engineering solution

1. Identify actual workload patterns.
2. Measure read and write frequency.
3. Find redundant indexes.
4. Inspect composite-index opportunities.
5. Compare index selectivity.
6. Evaluate write amplification.
7. Test invisible-index alternatives where appropriate.
8. Benchmark the complete workload.
9. Keep only indexes that justify their costs.

**The best database index strategy is workload-specific.** 🧠

---

# 30. DHritii Engineering Challenge — Build a Query Observatory 🛰️

Create a small project that records database query performance.

## Project objective

Build a local engineering tool that helps investigate slow MySQL queries.

### Proposed architecture

```text
       MYSQL DATABASE
              |
              v
       PERFORMANCE DATA
              |
              v
        PYTHON COLLECTOR
              |
              v
       ANALYSIS ENGINE
              |
              v
        REPORT GENERATOR
              |
              v
        QUERY OBSERVATORY
```

### Required features

#### Feature 1 — Query collection

Collect relevant query information from Performance Schema.

#### Feature 2 — Query classification

Group query patterns by digest.

#### Feature 3 — Performance analysis

Calculate:

- Total execution time.
- Average execution time.
- Execution count.
- Rows examined where available.

#### Feature 4 — Index inspection

Collect index metadata from:

```sql
information_schema.statistics
```

#### Feature 5 — Reporting

Generate a report containing:

- Expensive query patterns.
- Suspected bottlenecks.
- Available indexes.
- Potential optimisation opportunities.

#### Feature 6 — Evidence

Store baseline and post-optimisation observations.

### Important rule

The tool should recommend investigation areas, not automatically declare every expensive query to be poorly indexed.

Performance diagnosis requires context.

---

# 31. Common Query Optimisation Mistakes 🚨

| Mistake | Better engineering approach |
|---|---|
| Creating indexes everywhere | Design indexes around real workloads |
| Assuming every index is used | Inspect EXPLAIN |
| Trusting estimated rows blindly | Compare with actual execution |
| Treating filesort as disk sorting | Investigate the actual sorting behaviour |
| Assuming full table scan is always bad | Consider table size and result requirements |
| Ignoring write costs | Measure INSERT/UPDATE/DELETE performance |
| Using SELECT * unnecessarily | Select only required columns |
| Ignoring data skew | Investigate histograms and statistics |
| Optimising one query in isolation | Test representative workload |
| Changing multiple things together | Use controlled experiments |
| Treating query latency as execution time only | Investigate lock waits and network effects |
| Assuming the optimizer is always wrong | First verify estimates and evidence |

---

# 32. Knowledge Check — Can You Think Like the Optimizer? 🧠

## Section A — Foundations

1. What is query optimisation?
2. What is an execution plan?
3. What is cardinality?
4. What is selectivity?
5. What is the purpose of table statistics?
6. What is a histogram?
7. What is a full table scan?
8. What is a covering index?
9. What is Index Condition Pushdown?
10. What does EXPLAIN do?

## Section B — Intermediate

1. Why might MySQL choose a full table scan despite an available index?
2. How does a composite index work?
3. Explain the leftmost-prefix principle.
4. Why can a function on an indexed column reduce index usability?
5. What is a semijoin?
6. What is a hash join?
7. What is Index Merge?
8. Why is filesort not necessarily a disk sort?
9. Why can cardinality estimates be incorrect?
10. Why should estimated rows be compared with actual rows?

## Section C — Engineering reasoning

### Challenge 1

A query uses an index but remains slow.

Identify at least five possible causes.

### Challenge 2

MySQL estimates 100 rows, but actual execution produces 50,000.

What should you investigate?

### Challenge 3

A query is slow because it waits for a lock.

Why would creating another index not necessarily solve the problem?

### Challenge 4

A new index improves SELECT performance but slows INSERT operations.

Explain why.

### Challenge 5

A table has 100 rows and an index on one column.

Why might a full table scan be a reasonable choice?

---

# 33. AKTU and GATE Preparation 🎓

## Question 1

Explain the purpose of query optimisation in a DBMS.

## Question 2

Differentiate between cardinality and selectivity.

## Question 3

Explain the working of B+Tree indexes.

## Question 4

What is a composite index? Explain the leftmost-prefix principle.

## Question 5

Differentiate between a full table scan and an index scan.

## Question 6

Explain the purpose of EXPLAIN in MySQL.

## Question 7

What is a covering index?

## Question 8

Explain nested-loop join and hash join.

## Question 9

What are database statistics and histograms?

## Question 10

Explain why an index may sometimes reduce overall database performance.

---

# 34. Module Mastery Checklist 🏆

## Query Optimizer

- [ ] Explain the query optimisation lifecycle.
- [ ] Understand cost estimation.
- [ ] Understand cardinality.
- [ ] Understand selectivity.
- [ ] Explain table statistics.
- [ ] Understand histograms.

## Execution Plans

- [ ] Use EXPLAIN.
- [ ] Use EXPLAIN FORMAT=JSON.
- [ ] Use EXPLAIN ANALYZE safely.
- [ ] Interpret common access types.
- [ ] Compare estimated and actual rows.

## Index Engineering

- [ ] Design single-column indexes.
- [ ] Design composite indexes.
- [ ] Explain the leftmost-prefix principle.
- [ ] Understand covering indexes.
- [ ] Understand ICP.
- [ ] Understand functional indexes.
- [ ] Understand invisible indexes.
- [ ] Evaluate index maintenance costs.

## Query Processing

- [ ] Understand nested-loop joins.
- [ ] Understand hash joins.
- [ ] Understand join order.
- [ ] Understand semijoin transformations.
- [ ] Understand materialisation.
- [ ] Understand sorting and grouping plans.

## Diagnostics

- [ ] Configure and inspect the slow query log.
- [ ] Investigate Performance Schema.
- [ ] Investigate lock waits.
- [ ] Measure query latency.
- [ ] Compare query plans.
- [ ] Conduct controlled benchmarks.

## Engineering

- [ ] Complete the query optimisation laboratory.
- [ ] Document actual execution results.
- [ ] Build the Query Observatory prototype.
- [ ] Explain why an optimisation works.
- [ ] Explain the trade-offs introduced by the optimisation.

---

# 35. Knowledge Bridge — Module 03 Is Coming 🔗

We have learned how MySQL selects execution plans and accesses data.

But consider a new problem.

Two users update the same record simultaneously.

One transaction reads data while another changes it.

A transaction waits for a lock.

Two transactions become deadlocked.

Now the query optimizer is no longer the main subject.

We must understand concurrency engineering.

## Next module

**MySQL L3 — Module 03: Transactions, MVCC, Locking, Isolation, Deadlocks and Concurrency Engineering.**

We will investigate:

- Transaction scheduling.
- Read phenomena.
- Isolation levels.
- Lock types.
- Record locks.
- Gap locks.
- Next-key locks.
- Deadlock detection.
- Lock-wait investigation.
- Concurrent application design.

---

# Final Engineering Thought 💡

A beginner sees:

```sql
SELECT * FROM students;
```

An engineer asks:

- How many rows will be examined?
- Which access path will be selected?
- What statistics influenced the decision?
- Is the index selective?
- Is the query CPU-bound or I/O-bound?
- Is it waiting for a lock?
- Does the execution plan match actual behaviour?
- Did the optimisation improve the complete workload?

That difference is the beginning of real database engineering. 🔬

**MySQL L3 — Module 02: Learning material complete.** 🏁

Practical mastery must still be demonstrated through the experiments, measurements and engineering evidence described above.
