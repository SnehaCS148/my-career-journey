# SQLite L3 — Engineer 🛠️
## Module 02 — Advanced Query Performance, Index Engineering and Optimisation Diagnostics 🔬

**Suggested filename:** `02-advanced-query-performance-index-engineering-and-optimisation-diagnostics.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L3 — Engineer 🧠  
**Technology:** SQLite 🗄️

---

# 1. Welcome to the Query Detective Lab 🕵️‍♂️

Imagine you build a college management application. 🎓

Initially, it contains only 100 student records, and everything works smoothly.

Then the application becomes popular.

- 10,000 students are registered.
- 100,000 attendance records are created.
- 500,000 examination records are stored.
- Millions of application events accumulate.

Suddenly, some queries become slow. 🐢

Your application starts experiencing:

- Slow search.
- Delayed dashboards.
- Expensive sorting.
- High database I/O.
- Repeated table scans.
- Unnecessary database operations.

Your first instinct might be:

**"Let's add indexes everywhere!"** 😭

STOP. 🛑

Adding indexes without understanding the workload can make a database slower, consume additional storage and increase write costs.

A database engineer does not randomly add indexes.

A database engineer investigates the workload, studies the query plan, identifies the bottleneck, tests a hypothesis and measures the result. 🔬

That is exactly what we will learn.

---

# 2. First Understand What Query Performance Actually Means 🧠

Before optimisation, understand the word performance.

Suppose two queries return the same result.

```sql
SELECT *
FROM students
WHERE id = 100;
```

Both queries return one student.

However:

- Query A takes 2 milliseconds.
- Query B takes 800 milliseconds.

Their results are identical, but their execution costs are different.

**Query performance describes how efficiently a database executes a query under a particular workload and environment.** 📊

## 2.1 Four Important Performance Measurements

| Metric | Meaning |
|---|---|
| Latency | Time taken to complete an operation |
| Throughput | Number of operations completed per unit of time |
| Resource consumption | CPU, memory and storage I/O used |
| Scalability | How performance behaves as workload or data grows |

### Latency ⏱️

Latency measures the time taken by an operation.

Example:

```text
Query starts
    |
    v
Database processes query
    |
    v
Query completes

Elapsed time = 50 ms
```

### Throughput 🚀

Throughput measures how much work the system completes over time.

For example:

```text
100 queries per second
```

A system can have good individual-query latency but poor throughput under heavy concurrent load.

### Resource Consumption ⚙️

A query may be fast but consume excessive CPU or memory.

A good engineer investigates more than execution time.

### Scalability 📈

Suppose your application works well with 1,000 rows.

What happens with 1 million rows?

What happens with 10 million?

An optimisation that works only for tiny datasets may not be suitable for production.

---

# 3. The Query Performance Investigation Model 🔍

We will use a repeatable engineering process.

```text
              QUERY IS SLOW
                    |
                    v
             REPRODUCE ISSUE
                    |
                    v
             MEASURE BASELINE
                    |
                    v
            INSPECT QUERY PLAN
                    |
                    v
          IDENTIFY LIKELY CAUSE
                    |
                    v
             TEST A CHANGE
                    |
                    v
             MEASURE AGAIN
                    |
                    v
          COMPARE THE EVIDENCE
                    |
                    v
          ACCEPT OR REJECT CHANGE
```

This process prevents random optimisation.

## 3.1 The Seven Questions

Whenever a query becomes slow, ask:

1. How much data is being accessed?
2. Is SQLite scanning the entire table?
3. Is an appropriate index available?
4. Is SQLite using that index?
5. Is sorting or grouping creating temporary structures?
6. Is the application requesting more data than necessary?
7. Is the database waiting for another operation?

Notice that not every slow query is an indexing problem.

Sometimes the problem is application design, transaction management, data volume or storage behaviour.

---

# 4. Build Our Performance Laboratory 🧪

We need a realistic dataset.

Create a database called:

`sqlite_performance_lab.db`

## 4.1 Create the Database

```python
import sqlite3

connection = sqlite3.connect(
    "sqlite_performance_lab.db"
)

connection.execute("""
CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks INTEGER NOT NULL,
    city TEXT NOT NULL,
    admission_year INTEGER NOT NULL
)
""")

connection.commit()
connection.close()
```

## 4.2 Generate Practice Data

We need enough records to observe query-planning behaviour.

```python
import sqlite3
import random

connection = sqlite3.connect(
    "sqlite_performance_lab.db"
)

cursor = connection.cursor()

departments = [
    "CSE",
    "ECE",
    "ME",
    "IT",
    "CIVIL"
]

cities = [
    "Kanpur",
    "Delhi",
    "Lucknow",
    "Noida",
    "Jaipur"
]

students = []

for student_id in range(1, 100001):
    students.append((
        f"Student_{student_id}",
        random.choice(departments),
        random.randint(35, 100),
        random.choice(cities),
        random.randint(2020, 2026)
    ))

cursor.executemany("""
INSERT INTO students (
    name,
    department,
    marks,
    city,
    admission_year
)
VALUES (?, ?, ?, ?, ?)
""", students)

connection.commit()
connection.close()
```

This creates an illustrative dataset of 100,000 records.

Your actual execution time will depend on your laptop, SQLite build, storage device and system conditions.

Do not compare your timing with someone else's machine as if both measurements were identical.

---

# 5. Query Planner — The Decision Maker 🧭

In Module 01, we learned that SQLite has a query planner.

Now we will investigate its decisions.

## 5.1 What Does a Query Planner Do?

Suppose you want to find a student:

```sql
SELECT *
FROM students
WHERE id = 50000;
```

SQLite needs to decide how to locate the requested record.

It may consider available access paths.

For an ordinary rowid table, the primary-key alias `id` can provide an efficient lookup path.

Now consider:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

SQLite must decide how to find records belonging to CSE.

Possible strategies include:

- Scan the table.
- Use a suitable index.
- Use another available access path.

The query planner evaluates the available choices using its cost-estimation machinery.

## 5.2 Query Planner Is Not a Fortune Teller 🔮

It does not know the future.

It estimates costs using information such as:

- Table and index structures.
- Available indexes.
- Statistics.
- Query predicates.
- Ordering requirements.
- Join relationships.

Its estimates can be imperfect.

That is why engineering requires observation and measurement.

## 5.3 Inspect the Query Plan

Run:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department = 'CSE';
```

You may see output conceptually resembling:

```text
SCAN students
```

This indicates a table scan.

The exact wording and output format are version-dependent.

Now create an index:

```sql
CREATE INDEX idx_students_department
ON students(department);
```

Run the query-plan command again.

A possible result is:

```text
SEARCH students USING INDEX idx_students_department
(department=?)
```

This indicates an index-based search.

**Important:** A table scan is not automatically bad, and an index search is not automatically faster.

If a query needs most rows, scanning the table may be cheaper than following an index and retrieving many separate table records.

---

# 6. SCAN vs SEARCH — Decode the Query Plan 🧩

These two words are extremely important.

## 6.1 SCAN

A scan means SQLite is traversing a table or index structure.

Example:

```text
SCAN students
```

This can happen when:

- No suitable index exists.
- A large portion of the table is needed.
- The planner estimates scanning is cheaper.
- The query requires data that is not efficiently accessible through an available index.

A scan can be completely reasonable.

Example:

```sql
SELECT *
FROM students;
```

If you request every student, SQLite must retrieve every relevant row.

An index cannot magically eliminate the need to return all that data.

## 6.2 SEARCH

A search indicates SQLite is using a constrained access path to find matching entries.

Example:

```text
SEARCH students USING INDEX idx_students_department
(department=?)
```

It suggests the index is being used to restrict the search.

## 6.3 Comparison

| SCAN | SEARCH |
|---|---|
| Traverses a structure | Uses a constrained lookup |
| May inspect many entries | Often inspects fewer entries |
| Can be suitable for broad queries | Often suitable for selective predicates |
| Not automatically inefficient | Not automatically optimal |

## 6.4 A Detective's Warning ⚠️

Do not judge a query using only the words SCAN and SEARCH.

Investigate:

- Number of rows returned.
- Number of rows examined where measurable.
- Index selectivity.
- Table size.
- Cache conditions.
- Actual execution time.
- Application-level overhead.

---

# 7. Index Engineering — Beyond Basic CREATE INDEX 🌳

Let's understand indexes properly.

An index is an additional data structure that helps SQLite locate records efficiently.

Think of a textbook index.

Without an index, you may need to search every page.

With an index, you can jump toward the relevant topic.

## 7.1 Single-Column Index

```sql
CREATE INDEX idx_students_marks
ON students(marks);
```

Useful for queries such as:

```sql
SELECT *
FROM students
WHERE marks = 90;
```

But its usefulness depends on the distribution of marks and the query workload.

## 7.2 Unique Index

```sql
CREATE UNIQUE INDEX idx_student_unique_name
ON students(name);
```

A unique index enforces uniqueness.

However, student names are not necessarily unique in real educational systems.

A better example might be an institutional registration number.

```sql
CREATE UNIQUE INDEX idx_student_registration
ON student_accounts(registration_number);
```

The example assumes `registration_number` exists in the table.

## 7.3 Composite Index

A composite index contains multiple columns.

```sql
CREATE INDEX idx_department_marks
ON students(department, marks);
```

Consider:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
AND marks > 80;
```

This index may be useful because it begins with `department` and then contains `marks`.

But column order matters.

### The Leftmost Prefix Principle

For this index:

```sql
CREATE INDEX idx_department_marks
ON students(department, marks);
```

The following query can potentially use its leading column:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

The following query may not benefit from the index as effectively:

```sql
SELECT *
FROM students
WHERE marks > 80;
```

Why?

Because `marks` is not the leading index column.

Think of a dictionary organised first by surname and then by first name.

Searching by surname is natural.

Searching only by first name is not equivalent to searching by the first indexed field.

This is a conceptual guide, not a guarantee that SQLite will never use the index for another query shape.

## 7.4 Covering Index

A covering index contains all columns required by a particular query.

Example:

```sql
CREATE INDEX idx_students_department_name
ON students(department, name);
```

Query:

```sql
SELECT name
FROM students
WHERE department = 'CSE';
```

The index may contain everything needed to produce the result.

SQLite may therefore avoid an additional table lookup.

This can reduce storage-access work.

The query planner determines whether the covering-index path is suitable.

## 7.5 Partial Index

A partial index includes only rows satisfying a condition.

Example:

```sql
CREATE INDEX idx_students_high_marks
ON students(marks)
WHERE marks >= 90;
```

This index contains entries only for rows satisfying the predicate.

It can be useful when the application frequently queries a relatively small subset.

Example:

```sql
SELECT *
FROM students
WHERE marks >= 90;
```

Partial indexes can reduce index size and write-maintenance work compared with indexing every row.

## 7.6 Expression Index

SQLite supports indexes on expressions.

Example:

```sql
CREATE INDEX idx_students_lower_name
ON students(lower(name));
```

Query:

```sql
SELECT *
FROM students
WHERE lower(name) = 'aman';
```

The indexed expression must match the expression used by the query in a manner SQLite recognises.

Do not assume SQLite performs every possible algebraic transformation to match expressions.

## 7.7 Index Comparison

| Index type | Main purpose |
|---|---|
| Single-column | Search using one indexed field |
| Unique | Enforce uniqueness |
| Composite | Support multi-column access patterns |
| Covering | Provide all required query columns through the index |
| Partial | Index a subset of rows |
| Expression | Index a computed expression |

---

# 8. Selectivity and Cardinality — Why Some Indexes Help More Than Others 📊

These concepts are essential for understanding query-planner decisions.

## 8.1 Selectivity

Selectivity describes how restrictive a predicate is.

Suppose a table contains 100,000 students.

Query A:

```sql
WHERE id = 50000
```

This may return one row.

Query B:

```sql
WHERE department = 'CSE'
```

This might return 20,000 rows in an illustrative dataset.

Query C:

```sql
WHERE marks >= 35
```

This might return almost every row.

The predicates have different selectivity.

A highly selective predicate returns a relatively small subset of records.

A less selective predicate returns a larger subset.

## 8.2 Cardinality

Cardinality can mean different things depending on context.

In database engineering, it commonly describes the number of distinct values in a column or the number of rows in a relation or result.

For an index column:

```text
department:
CSE, ECE, ME, IT, CIVIL
```

There are five distinct department values in this illustrative dataset.

For student IDs:

```text
1, 2, 3, 4, 5, ...
```

There are many distinct values.

This difference affects the usefulness of indexes for particular queries.

## 8.3 Visual Example

Imagine 100,000 records.

```text
ID predicate
[1 matching row]
[-----------------------------------------]

Department predicate
[20,000 matching rows]
[########---------------------------------]

Marks predicate
[95,000 matching rows]
[######################################--]
```

The numbers are illustrative, not measured.

A selective predicate may make an index attractive.

A query returning most of the table may be cheaper as a scan.

---

# 9. Composite Index Ordering — A Deeper Investigation 🧠

Consider this index:

```sql
CREATE INDEX idx_dept_city_marks
ON students(department, city, marks);
```

Think of it as a sorted arrangement of keys.

Conceptually:

```text
DEPARTMENT
    |
    v
CITY
    |
    v
MARKS
```

This index is naturally useful for queries involving leading columns.

### Query A

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

Potentially uses the leading indexed column.

### Query B

```sql
SELECT *
FROM students
WHERE department = 'CSE'
AND city = 'Kanpur';
```

Potentially uses the first two indexed columns.

### Query C

```sql
SELECT *
FROM students
WHERE department = 'CSE'
AND city = 'Kanpur'
AND marks >= 80;
```

Potentially uses all three indexed columns.

### Query D

```sql
SELECT *
FROM students
WHERE city = 'Kanpur';
```

The index is less naturally suited because its leading column is `department`.

## 9.1 Index Design Is Workload Design

Do not create an index simply because a column appears in a WHERE clause.

Study the complete query:

- Filter columns.
- Equality conditions.
- Range conditions.
- Sorting.
- Grouping.
- Selected columns.
- Query frequency.

A well-designed index supports a real workload rather than an isolated SQL statement.

---

# 10. Sorting and Temporary B-Trees 📦

Sorting can become expensive.

Consider:

```sql
SELECT *
FROM students
ORDER BY marks DESC;
```

SQLite may need to sort a large number of rows.

An index may help if its ordering is suitable.

Example:

```sql
CREATE INDEX idx_students_marks_desc
ON students(marks DESC);
```

Then inspect:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
ORDER BY marks DESC;
```

A plan may indicate whether SQLite can use an index or needs a temporary sorting structure.

You may encounter wording such as:

```text
USE TEMP B-TREE FOR ORDER BY
```

This indicates a temporary B-tree is being used for sorting.

Similar temporary structures may appear for grouping or DISTINCT processing.

## 10.1 Why Does SQLite Use Temporary B-Trees?

Imagine you have 10,000 examination records.

You want to arrange them from highest marks to lowest.

If the available access path does not already provide the required order, SQLite may need to build a temporary structure.

This requires work and possibly temporary storage.

## 10.2 Can We Always Remove Temporary B-Trees?

No.

Some queries genuinely require sorting or grouping.

An appropriate index may eliminate the need for a temporary sorting structure, but it must match the query requirements and be chosen by the planner.

---

# 11. Automatic Indexes — SQLite's Temporary Helpers 🤖

SQLite can create automatic indexes for certain query operations when it estimates that doing so is beneficial.

These are not necessarily permanent schema indexes.

Consider a join:

```sql
SELECT *
FROM students AS s
JOIN attendance AS a
ON s.id = a.student_id;
```

If an appropriate persistent index is missing, SQLite may create a transient automatic index as part of query execution.

You can inspect automatic-index behaviour through:

```sql
PRAGMA automatic_index;
```

This setting controls whether automatic indexing is enabled.

## 11.1 Should You Depend on Automatic Indexes?

Not automatically.

They can be useful, but repeated reliance on transient index creation may indicate an opportunity to improve schema design.

Investigate:

- How frequently the query runs.
- Whether a persistent index is appropriate.
- Whether the query is part of a critical application path.
- The cost of maintaining a permanent index.

---

# 12. Query Optimisation — Write Better SQL 🧠

Indexes are only one part of optimisation.

Query structure also matters.

## 12.1 Avoid SELECT * When Unnecessary

Less focused:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

More focused:

```sql
SELECT id, name, marks
FROM students
WHERE department = 'CSE';
```

Why?

The application may need only three columns.

Returning unnecessary columns increases data transfer and application processing.

It can also prevent a smaller covering index from satisfying the query.

## 12.2 Avoid Unnecessary Functions on Indexed Columns

Suppose you have:

```sql
CREATE INDEX idx_students_name
ON students(name);
```

Now run:

```sql
SELECT *
FROM students
WHERE lower(name) = 'aman';
```

The ordinary index on `name` may not directly satisfy the expression.

A suitable expression index could help:

```sql
CREATE INDEX idx_students_lower_name
ON students(lower(name));
```

Then inspect the plan.

## 12.3 Prefer Appropriate Range Predicates

Consider:

```sql
SELECT *
FROM students
WHERE marks BETWEEN 80 AND 90;
```

This can use a suitable index on `marks`.

The BETWEEN operator is inclusive at both ends.

Equivalent conceptual condition:

```sql
WHERE marks >= 80
AND marks <= 90;
```

## 12.4 Avoid Unnecessary Repeated Queries

Imagine retrieving 100 students and then executing one additional query for each student.

```text
1 query to get students
+
100 queries to get attendance
=
101 database queries
```

This is the classic N+1 query problem.

A JOIN or carefully designed batch query may reduce unnecessary round trips to the database engine.

Example:

```sql
SELECT
    s.id,
    s.name,
    a.attendance_date
FROM students AS s
JOIN attendance AS a
    ON a.student_id = s.id;
```

The appropriate approach depends on the result shape and application requirements.

## 12.5 Avoid Loading Massive Results Unnecessarily

Instead of:

```sql
SELECT *
FROM students;
```

when the application only needs one page of results, use pagination.

```sql
SELECT id, name, marks
FROM students
ORDER BY id
LIMIT 50 OFFSET 0;
```

But remember that large OFFSET values can become expensive because SQLite may still need to traverse and discard earlier entries.

For large datasets, keyset pagination may be more efficient.

Example:

```sql
SELECT id, name, marks
FROM students
WHERE id > 5000
ORDER BY id
LIMIT 50;
```

This assumes `id` is an appropriate ordered key and the application maintains the last-seen ID.

---

# 13. Statistics — Help the Query Planner Understand Data 📊

The query planner makes estimates.

Statistics help it understand data distribution.

SQLite provides commands and maintenance mechanisms for this purpose.

## 13.1 ANALYZE

```sql
ANALYZE;
```

This gathers statistics about tables and indexes.

These statistics can help the planner make better decisions.

## 13.2 Inspect Statistics Tables

SQLite may maintain statistics tables such as:

```sql
SELECT *
FROM sqlite_stat1;
```

The table is populated when applicable statistics have been collected.

Additional statistics tables can depend on SQLite build options and features.

Do not assume every database has every statistics table.

## 13.3 PRAGMA optimize

```sql
PRAGMA optimize;
```

This provides a convenient mechanism for SQLite to perform appropriate optimisation-related maintenance.

Its exact behaviour has evolved across SQLite versions.

Use the official documentation for the SQLite version deployed by your application.

## 13.4 When Should Statistics Be Refreshed?

Consider refreshing statistics when:

- The database has experienced substantial data changes.
- Index distributions have changed.
- Query plans appear inappropriate.
- The application has undergone significant workload changes.

Do not run maintenance commands blindly without considering workload and deployment constraints.

---

# 14. Join Engineering and Query Planning 🔗

Joins combine records from multiple tables.

Consider:

```sql
SELECT
    s.name,
    a.attendance_date
FROM students AS s
JOIN attendance AS a
ON s.id = a.student_id;
```

SQLite commonly uses nested-loop join processing.

## 14.1 Nested-Loop Concept

Imagine:

- Table A contains students.
- Table B contains attendance entries.

Conceptually:

```text
FOR EACH student:
    FIND matching attendance records
```

If the inner lookup repeatedly scans a large table, the join may become expensive.

An index on the matching column can help.

```sql
CREATE INDEX idx_attendance_student_id
ON attendance(student_id);
```

## 14.2 Join Performance Investigation

Inspect:

```sql
EXPLAIN QUERY PLAN
SELECT
    s.name,
    a.attendance_date
FROM students AS s
JOIN attendance AS a
ON s.id = a.student_id;
```

Look for:

- Table scans.
- Index searches.
- Join order.
- Automatic indexes.
- Temporary structures.

The displayed plan does not directly provide a complete runtime profile.

Use controlled measurement to understand actual performance.

---

# 15. Benchmarking — Measure Before and After 📏

An optimisation without measurement is only a hypothesis.

We need a baseline.

## 15.1 Basic Python Benchmark

Create:

`sqlite_query_benchmark.py`

```python
import sqlite3
import time
import statistics


DATABASE = "sqlite_performance_lab.db"

QUERY = """
SELECT id, name, marks
FROM students
WHERE department = ?
"""


def benchmark_query(
    department,
    repetitions=10
):
    connection = sqlite3.connect(DATABASE)

    try:
        timings = []

        for _ in range(repetitions):
            start = time.perf_counter()

            rows = connection.execute(
                QUERY,
                (department,)
            ).fetchall()

            elapsed = (
                time.perf_counter() - start
            ) * 1000

            timings.append(elapsed)

        return {
            "rows": len(rows),
            "mean_ms": statistics.mean(timings),
            "median_ms": statistics.median(timings),
            "min_ms": min(timings),
            "max_ms": max(timings)
        }

    finally:
        connection.close()


if __name__ == "__main__":
    result = benchmark_query("CSE")

    for key, value in result.items():
        print(f"{key}: {value}")
```

## 15.2 Important Benchmarking Limitations ⚠️

This is an educational microbenchmark, not a complete production benchmarking framework.

Its measurements include more than just query execution.

Potential influences include:

- Python execution overhead.
- SQLite connection initialisation.
- Operating-system cache.
- SQLite page cache.
- CPU scheduling.
- Background system activity.
- Result materialisation.
- Storage device behaviour.

For more controlled testing:

1. Separate setup from measurement.
2. Reuse connections when that reflects the real workload.
3. Warm up where appropriate.
4. Measure multiple repetitions.
5. Record dataset size.
6. Record SQLite version.
7. Record index configuration.
8. Record cache conditions.
9. Compare equivalent workloads.
10. Avoid claiming an improvement from one measurement.

## 15.3 Performance Report

Record results like this:

| Experiment | Index | Median latency | Result |
|---|---|---:|---|
| Baseline | No department index | Measure locally | Reference |
| Test A | Department index | Measure locally | Compare |
| Test B | Composite index | Measure locally | Compare |

Do not fill this table with invented benchmark numbers.

Your laptop produces the actual evidence.

---

# 16. Advanced Performance Problem — Index Trade-offs ⚖️

Indexes have benefits and costs.

## 16.1 Read Benefit

An index may reduce the amount of data examined for a selective query.

## 16.2 Write Cost

Every relevant INSERT, UPDATE or DELETE may require index maintenance.

For example:

```sql
INSERT INTO students
(name, department, marks, city, admission_year)
VALUES
('New Student', 'CSE', 88, 'Kanpur', 2026);
```

If the table has several indexes, SQLite may need to update multiple index structures.

## 16.3 Storage Cost

Indexes consume database storage.

More indexes can increase:

- File size.
- Page allocation.
- Backup size.
- Maintenance work.

## 16.4 The Index Decision Matrix

| Workload | Index strategy |
|---|---|
| Frequent selective lookups | Consider suitable indexes |
| Frequent range queries | Consider ordered indexes |
| Read-heavy workload | Indexes may provide substantial benefit |
| Write-heavy workload | Be selective with indexes |
| Very small table | A scan may be sufficient |
| Rarely used columns | Avoid unnecessary indexes |

The correct strategy depends on measured workload characteristics.

---

# 17. Query Optimisation Case Study — DHritii Offline Events 🤖

Let's use a realistic local-first application scenario.

Suppose DHritii stores pending local events.

```sql
CREATE TABLE local_events (
    id INTEGER PRIMARY KEY,
    event_type TEXT NOT NULL,
    payload TEXT NOT NULL,
    created_at TEXT NOT NULL,
    synced INTEGER NOT NULL DEFAULT 0
);
```

The application frequently runs:

```sql
SELECT id, event_type, created_at
FROM local_events
WHERE synced = 0
ORDER BY created_at
LIMIT 100;
```

## 17.1 Initial Investigation

Potential problems:

- Large event table.
- Repeated scans.
- Sorting pending events.
- Reading large payloads unnecessarily.
- Repeatedly processing already-synchronised events.

## 17.2 Candidate Index

```sql
CREATE INDEX idx_local_events_pending
ON local_events(created_at)
WHERE synced = 0;
```

This partial index contains only pending events.

It may support the filter and ordering requirements.

## 17.3 Inspect the Plan

```sql
EXPLAIN QUERY PLAN
SELECT id, event_type, created_at
FROM local_events
WHERE synced = 0
ORDER BY created_at
LIMIT 100;
```

Observe whether the partial index is selected.

## 17.4 Validate the Change

Compare:

- Query latency.
- Number of returned rows.
- Query plan.
- Index size.
- Insert/update performance.
- Synchronisation workload.

If the index improves reads but significantly harms writes, reconsider the design.

**The best index is not the one that makes one query look beautiful; it is the one that improves the overall workload without creating unacceptable costs.** 🧠

---

# 18. Query Optimisation Anti-Patterns 🚨

## Anti-pattern 1 — Index Everything

Why it is problematic:

- More storage.
- More write work.
- More maintenance.
- More complicated query planning.

Better approach:

Index important workload paths.

## Anti-pattern 2 — Assume Every SCAN Is Bad

Why it is problematic:

A scan may be optimal when most rows are needed.

Better approach:

Study selectivity and actual workload.

## Anti-pattern 3 — Use SELECT *

Why it is problematic:

Unnecessary columns may increase data retrieval and processing.

Better approach:

Select only required columns.

## Anti-pattern 4 — Ignore Query Ordering

Why it is problematic:

Sorting may require temporary structures.

Better approach:

Investigate whether an appropriate index can satisfy the requested order.

## Anti-pattern 5 — Benchmark Only Once

Why it is problematic:

A single measurement may be affected by noise.

Better approach:

Use repeated controlled measurements.

## Anti-pattern 6 — Optimise Without Preserving Correctness

Why it is problematic:

A faster query that returns incorrect results is not an optimisation.

Better approach:

Validate result equivalence, edge cases and transaction behaviour.

---

# 19. Practical Engineering Challenge 🏆

Build a small project:

## SQLite Query Performance Observatory 🔬

### Objective

Create a diagnostic application that studies SQLite query performance.

### Required features

1. Database connection.
2. Database metadata inspection.
3. Query-plan inspection.
4. Index inventory.
5. Benchmark runner.
6. Repeated-query timing.
7. Performance comparison.
8. Report generation.

### Suggested structure

```text
sqlite-performance-observatory/
│
├── main.py
├── database.py
├── query_analyzer.py
├── benchmark.py
├── index_inspector.py
├── report.py
│
├── database/
│   └── performance_lab.db
│
├── reports/
│
└── tests/
    ├── test_database.py
    ├── test_benchmark.py
    └── test_query_analyzer.py
```

### Suggested Technology

- Python.
- SQLite.
- `sqlite3`.
- `time.perf_counter`.
- `statistics`.
- `pytest`.

### Advanced Extension

Add a comparison engine that compares:

- No index.
- Single-column index.
- Composite index.
- Partial index.
- Expression index.

The report should include query plans and measured latency.

Do not automatically declare the fastest single run the winner.

Use repeated measurements and document the conditions.

---

# 20. AKTU Examination Preparation 🎓

## Short Questions

1. Define database indexing.
2. What is a composite index?
3. What is a covering index?
4. Define selectivity.
5. What is query optimisation?
6. What is the purpose of `EXPLAIN QUERY PLAN`?
7. What is a partial index?
8. What is an automatic index?

## Long Questions

### Q1. Explain different types of indexes supported by SQLite.

Include:

- Single-column index.
- Unique index.
- Composite index.
- Covering index.
- Partial index.
- Expression index.

### Q2. Explain the role of the query planner in SQLite.

Include:

- Query analysis.
- Available access paths.
- Cost estimation.
- Index selection.
- Join planning.
- Statistics.

### Q3. Explain how database query performance can be improved.

Include:

- Indexing.
- Query rewriting.
- Avoiding unnecessary columns.
- Query-plan inspection.
- Statistics.
- Benchmarking.
- Workload analysis.

---

# 21. GATE-Oriented Concept Checks 🧠

### Question 1

An index is created on:

```sql
CREATE INDEX idx_ab ON T(A, B);
```

Which query naturally matches the leftmost prefix of the index?

A.

```sql
WHERE A = 10
```

B.

```sql
WHERE B = 10
```

C.

```sql
WHERE C = 10
```

D. None of the above.

**Answer:** A.

### Question 2

A query returns almost every row from a table.

Which access strategy may be more economical?

A. Always use a secondary index.  
B. Always use a partial index.  
C. A table scan may be cheaper.  
D. Never execute the query.

**Answer:** C.

### Question 3

What is the main purpose of `ANALYZE`?

A. Delete database records.  
B. Gather database statistics.  
C. Encrypt the database.  
D. Create a backup.

**Answer:** B.

### Question 4

A partial index contains only records satisfying a specified condition.

Which is a valid example?

A.

```sql
CREATE INDEX idx_a ON T(A);
```

B.

```sql
CREATE INDEX idx_a
ON T(A)
WHERE active = 1;
```

C.

```sql
DELETE INDEX idx_a;
```

D.

```sql
SELECT INDEX T;
```

**Answer:** B.

---

# 22. Knowledge Check — Explain, Don't Memorise 🎯

Answer these without reading the lesson.

1. Why is query performance more than execution time?
2. What does a query planner do?
3. What is the difference between SCAN and SEARCH?
4. Why is a table scan sometimes optimal?
5. What is index selectivity?
6. Explain the leftmost prefix principle.
7. How does a covering index help?
8. When is a partial index useful?
9. What is an expression index?
10. Why can sorting require a temporary B-tree?
11. What are automatic indexes?
12. Why are statistics important?
13. What is the purpose of `ANALYZE`?
14. Why can adding indexes hurt write performance?
15. How would you investigate a slow JOIN?
16. What is the N+1 query problem?
17. Why can large OFFSET pagination become expensive?
18. How would you benchmark a query fairly?

---

# 23. Module Mastery Checklist 🏆

| Skill | Evidence |
|---|---|
| Performance fundamentals | Explain latency and throughput |
| Query planner | Interpret query plans |
| SCAN vs SEARCH | Explain plan differences |
| Index design | Implement multiple index types |
| Composite indexes | Apply leftmost-prefix reasoning |
| Selectivity | Evaluate predicate usefulness |
| Covering indexes | Identify potential table-lookup elimination |
| Partial indexes | Implement filtered indexes |
| Expression indexes | Optimise suitable expressions |
| Sorting | Investigate temporary B-trees |
| Statistics | Use ANALYZE and PRAGMA optimize appropriately |
| JOIN engineering | Investigate join access paths |
| Benchmarking | Produce repeatable measurements |
| Optimisation | Demonstrate a measured improvement |
| Correctness | Prove that optimised queries preserve results |

**Completion rule:** You must be able to explain why an optimisation works, when it does not work and what trade-offs it introduces. 🔬

---

# 24. Final Engineering Perspective 🚀

Let's return to our original problem.

Your application is slow.

A beginner says:

"Add an index." 😭

An engineer says:

"Let's inspect the workload, query plan, data distribution, index structure and measured latency." 🧠

That difference is the beginning of professional database engineering.

Remember this model:

```text
          QUERY PERFORMANCE
                  |
        +---------+---------+
        |         |         |
        v         v         v
      QUERY     INDEX     DATA
      SHAPE     DESIGN  DISTRIBUTION
        |         |         |
        +---------+---------+
                  |
                  v
            QUERY PLANNER
                  |
                  v
          EXECUTION STRATEGY
                  |
                  v
             MEASUREMENT
                  |
                  v
            OPTIMISATION
```

**Never optimise blindly. Measure first, understand the cause, test the change and verify the result.** 🏆

## Bridge to Module 03 🔗

In Module 01, we investigated SQLite's internal storage and execution architecture. 🧠

In Module 02, we investigated query performance, indexes, query planning and optimisation. 🔬

Now comes one of the most interesting engineering challenges:

**What happens when two or more connections try to use the same SQLite database at the same time?** ⚡

In Module 03, we will investigate:

- Transaction execution.
- Locking behaviour.
- WAL internals.
- Reader and writer interaction.
- SQLITE_BUSY and SQLITE_LOCKED.
- Concurrency failures.
- Retry strategies.
- Idempotency.
- Multi-threaded and multi-process access.

Get ready, because next module mein database ke andar proper traffic management samjhenge. 🚦😈
