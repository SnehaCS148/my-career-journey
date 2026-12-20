# 🍎 MODULE 04 — QUERY PROCESSING, OPTIMISATION AND EXECUTION ARCHITECTURE

**Subject:** 04 — Database Management Systems & Database Engineering  
**Technology:** MySQL  
**Tier:** A — Deep Engineering  
**Level:** L1 — Understand  
**Module:** 04 of 05  
**Difficulty:** Beginner → Intermediate → Advanced Conceptual Understanding

---

# 🧭 1. OUR MISSION — UNDERSTAND THE BRAIN OF MYSQL

Imagine you open a university application and request:

```sql
SELECT name, marks
FROM students
WHERE department = 'CSE'
ORDER BY marks DESC
LIMIT 5;
```

You expect MySQL to return five CSE students with the highest marks.

But wait! 🤔

How does MySQL know:

- Which table to access?
- Whether the table exists?
- Whether you have permission?
- Whether an index can help?
- Whether scanning the entire table is necessary?
- How to filter records?
- How to sort the results?
- Which execution strategy is cheapest?

Your SQL statement is only the instruction.

MySQL has to turn that instruction into an executable plan.

That entire process is called **query processing**.

## 1.1 The big picture

```text
                 YOUR SQL QUERY
                       │
                       ▼
                ┌─────────────┐
                │   PARSER    │
                │ Understands │
                │ SQL syntax  │
                └──────┬──────┘
                       │
                       ▼
                ┌─────────────┐
                │ PREPARATION │
                │ Resolve     │
                │ names/types │
                └──────┬──────┘
                       │
                       ▼
                ┌─────────────┐
                │ OPTIMIZER   │
                │ Evaluates   │
                │ alternatives│
                └──────┬──────┘
                       │
                       ▼
                ┌─────────────┐
                │ EXECUTOR    │
                │ Runs the    │
                │ chosen plan │
                └──────┬──────┘
                       │
                       ▼
                ┌─────────────┐
                │ STORAGE     │
                │ ENGINE      │
                │ Accesses    │
                │ stored data │
                └──────┬──────┘
                       │
                       ▼
                 QUERY RESULT
```

This is a conceptual overview, not an exact list of every internal MySQL function or implementation boundary.

Our objective is to understand the responsibilities and interactions of these components.

---

# 🧠 PART 01 — MYSQL QUERY PROCESSING FOUNDATIONS

# 2. What Is Query Processing?

Query processing is the process through which a DBMS interprets an SQL statement and produces its required result.

It involves several responsibilities:

1. Receiving the SQL statement.
2. Understanding its syntax.
3. Resolving tables and columns.
4. Checking permissions and relevant metadata.
5. Optimising the query.
6. Creating an execution strategy.
7. Executing the strategy.
8. Returning the result.

### Think of it like a restaurant 🍕

You order:

"Give me a cheese pizza."

The restaurant performs several operations:

| Restaurant | MySQL |
|---|---|
| Receives your order | Receives SQL |
| Understands the request | Parses SQL |
| Checks menu and availability | Resolves objects and metadata |
| Chooses preparation method | Optimises query |
| Cooks the pizza | Executes query |
| Serves the pizza | Returns result |

You do not tell the chef exactly how to chop every vegetable.

Similarly, SQL generally specifies the desired result, while MySQL determines an execution strategy.

---

# 3. Query Processing vs Query Optimisation vs Query Execution

These terms are related, but they are not identical.

## 3.1 Query Processing

The complete process of interpreting and executing a query.

## 3.2 Query Optimisation

Selecting a suitable execution strategy from available alternatives.

## 3.3 Query Execution

Actually performing the operations described by the selected plan.

### Comparison

| Concept | Main responsibility |
|---|---|
| Query processing | Complete SQL processing lifecycle |
| Query optimisation | Select a suitable execution plan |
| Query execution | Perform the chosen operations |

### Memory trick

```text
PROCESSING = COMPLETE JOURNEY
OPTIMISATION = CHOOSING THE ROUTE
EXECUTION = TRAVELLING THE ROUTE
```

---

# 4. Why Do We Need a Query Optimizer?

Suppose a university has 10 lakh student records.

You execute:

```sql
SELECT *
FROM students
WHERE student_id = 1001;
```

There may be two broad ways to retrieve the required record.

### Strategy A — Table Scan

Examine records until the matching record is found.

```text
RECORD 1
   │
   ▼
RECORD 2
   │
   ▼
RECORD 3
   │
   ▼
RECORD 4
   │
   ▼
...
   │
   ▼
RECORD 1001
```

### Strategy B — Index Lookup

Use an index to locate the record through an organised search structure.

```text
              INDEX
                │
                ▼
          SEARCH KEY
                │
                ▼
          MATCHING ENTRY
                │
                ▼
          TABLE RECORD
```

The second approach may require significantly less work.

But is an index always faster?

No! 😎

For example:

```sql
SELECT *
FROM students;
```

If almost every record is required, scanning the table may be more efficient than repeatedly following index entries.

**The optimizer's responsibility is not to use indexes everywhere. It is to choose an appropriate execution strategy.**

---

# 🔬 PART 02 — THE MYSQL QUERY LIFECYCLE

# 5. Stage 01 — Query Submission

A client sends SQL to the MySQL server.

Clients may include:

- MySQL command-line client.
- MySQL Workbench.
- Python application.
- Java application.
- PHP application.
- Node.js application.
- Other database connectors.

Example:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

The query reaches the MySQL server through its client-server communication mechanism.

### Visualisation

```text
       PYTHON APPLICATION
               │
               │ SQL
               ▼
        MYSQL CONNECTION
               │
               ▼
          MYSQL SERVER
```

The server receives the request and begins processing it.

---

# 6. Stage 02 — Parsing

The parser checks whether the SQL statement follows the language's grammatical rules.

Imagine English grammar.

This sentence is understandable:

"Give me the book."

This sentence is grammatically incorrect:

"Book me give the."

SQL also has grammar.

Valid:

```sql
SELECT name
FROM students;
```

Invalid:

```sql
SELECT FROM name students;
```

The parser identifies syntax errors.

### What does parsing involve?

Conceptually:

1. Recognising SQL keywords.
2. Identifying identifiers.
3. Understanding expressions.
4. Understanding clauses.
5. Building an internal representation of the statement.

### Important distinction

Parsing does not mean that MySQL has already retrieved the data.

It only means the statement has been interpreted sufficiently to proceed through later processing.

---

# 7. Stage 03 — Semantic Analysis and Preparation

A query can be grammatically valid but still be incorrect.

Example:

```sql
SELECT student_name
FROM students;
```

Suppose the table contains a column named `name`, not `student_name`.

The syntax may be valid, but the referenced column does not exist.

This is a semantic or name-resolution problem.

### Examples of checks

- Does the table exist?
- Does the column exist?
- Is the column reference ambiguous?
- Are the referenced objects accessible?
- Are the expression types compatible?
- Are the required privileges available?

MySQL performs name resolution and other preparation work before execution.

### Visualisation

```text
        SQL PARSING
             │
             ▼
       SYNTAX VALID?
             │
             ▼
       RESOLVE TABLES
             │
             ▼
       RESOLVE COLUMNS
             │
             ▼
       CHECK PERMISSIONS
             │
             ▼
       PREPARE QUERY
```

The precise internal processing sequence can vary depending on the statement and MySQL version.

---

# 8. Stage 04 — Query Optimisation

This is where things become interesting.

Suppose your query is:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
AND age >= 18;
```

MySQL may consider different access paths.

For example:

- Full table scan.
- Department index.
- Age index.
- A composite index involving department and age.

The optimizer estimates the cost of possible strategies.

It considers information such as:

- Table size.
- Available indexes.
- Index characteristics.
- Estimated matching rows.
- Statistics.
- Join relationships.
- Query predicates.
- Sorting requirements.

It then chooses an execution plan.

### Important

The optimizer uses estimates.

It does not necessarily know the exact cost of every operation before execution.

---

# 9. Stage 05 — Execution

After selecting a plan, MySQL executes it.

For example:

```text
QUERY
  │
  ▼
USE INDEX ACCESS
  │
  ▼
FIND MATCHING RECORDS
  │
  ▼
APPLY CONDITIONS
  │
  ▼
RETURN REQUIRED COLUMNS
```

Execution may involve interaction with the storage engine.

For InnoDB, this includes accessing stored records and indexes, applying relevant visibility and transaction rules, and performing required operations.

---

# 10. Stage 06 — Result Delivery

The server returns the result to the client.

Example:

| name | marks |
|---|---:|
| Aman | 95 |
| Riya | 92 |
| Kabir | 89 |

The application can then display, transform or process the returned data.

---

# 🏗️ PART 03 — MYSQL SERVER ARCHITECTURE

# 11. Understanding MySQL's Main Architecture

MySQL uses a client-server architecture.

The MySQL server contains several logical subsystems.

A useful conceptual view is:

```text
                   CLIENTS
                      │
                      ▼
              CONNECTION LAYER
                      │
                      ▼
             SERVER SQL LAYER
                      │
          ┌───────────┼───────────┐
          ▼           ▼           ▼
        PARSER     OPTIMIZER   EXECUTOR
          │           │           │
          └───────────┼───────────┘
                      │
                      ▼
              STORAGE ENGINE API
                      │
                      ▼
               INNODB ENGINE
                      │
          ┌───────────┼───────────┐
          ▼           ▼           ▼
        BUFFER       INDEX       STORAGE
         POOL       STRUCTURES    FILES
```

This diagram is simplified.

Its purpose is to show the major responsibilities and interactions.

---

# 12. Connection Layer

The connection layer manages client communication and connection-related responsibilities.

When an application connects to MySQL, the server needs to manage that connection.

Important responsibilities include:

- Connection establishment.
- Authentication.
- Connection management.
- Client communication.
- Connection limits.

### Example

```text
APPLICATION
     │
     ▼
CONNECT TO MYSQL
     │
     ▼
AUTHENTICATION
     │
     ▼
SESSION ESTABLISHED
     │
     ▼
SQL REQUESTS
```

A connection is associated with session-level state.

For example, session variables can influence query behaviour.

---

# 13. Authentication and Privilege Checking

Before allowing access to protected database objects, MySQL checks the relevant account and privileges.

For example, an account may be allowed to:

- SELECT records.
- INSERT records.
- UPDATE records.

But it may not have permission to:

- DROP tables.
- CREATE databases.
- Modify user privileges.

Example:

```sql
SHOW GRANTS;
```

Displays grants for the current account.

### Why is this important?

A query may be syntactically and semantically valid but still fail because the user lacks permission.

Database correctness includes security, not just SQL syntax.

---

# 14. SQL Layer

The SQL layer is responsible for SQL-level processing.

Its responsibilities include:

- Parsing.
- Preparation.
- Optimisation.
- Execution coordination.
- SQL expression evaluation.
- Query result handling.

It works with the storage engine through MySQL's storage-engine interfaces.

This separation is one of MySQL's important architectural characteristics.

---

# 15. Storage Engine Layer

A storage engine manages how table data and indexes are stored and accessed.

MySQL supports different storage engines.

Examples:

- InnoDB.
- MyISAM.
- MEMORY.
- CSV.
- ARCHIVE.

Different engines have different capabilities.

### Comparison

| Feature | InnoDB | MyISAM |
|---|---|---|
| Transactions | Yes | No |
| Foreign keys | Supported | Not supported |
| Row-level locking | Supported | Table-level locking |
| Crash recovery | Supported | More limited |
| Common modern use | General-purpose transactional workloads | Legacy or specialised workloads |

InnoDB is the default storage engine in modern MySQL installations.

### Important engineering concept

The SQL layer and storage engine have different responsibilities.

The SQL layer understands and processes SQL.

The storage engine manages table storage and data access.

---

# 16. Why Is the Storage Engine Pluggable?

Imagine a university application.

Its requirements include:

- Transactions.
- Referential integrity.
- Concurrent updates.
- Crash recovery.

Another application may need a different storage behaviour.

A pluggable storage-engine architecture allows MySQL to support different storage implementations behind a common SQL interface.

### Mental model

```text
                SQL APPLICATION
                       │
                       ▼
                  MYSQL SERVER
                       │
                       ▼
                STORAGE ENGINE API
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
        INNODB       MEMORY       MYISAM
```

Not every engine supports the same capabilities.

Therefore, storage-engine selection is an architectural decision.

---

# 🔍 PART 04 — QUERY OPTIMIZER FUNDAMENTALS

# 17. What Is a Query Execution Plan?

An execution plan describes how MySQL intends to execute a query.

Suppose:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

A conceptual execution plan might be:

```text
INDEX LOOKUP
     │
     ▼
FIND student_id = 101
     │
     ▼
FETCH REQUIRED ROW
     │
     ▼
RETURN RESULT
```

For a more complex query:

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id
WHERE s.age >= 18;
```

A conceptual plan could involve:

```text
READ STUDENTS
      │
      ▼
FILTER AGE >= 18
      │
      ▼
JOIN DEPARTMENTS
      │
      ▼
PROJECT REQUIRED COLUMNS
      │
      ▼
RETURN RESULT
```

An actual execution plan may use a different order and access strategy.

---

# 18. Cost-Based Optimisation

MySQL's optimizer uses cost estimates to choose among available execution strategies.

A cost model assigns estimated costs to operations.

Conceptually:

```text
               POSSIBLE PLANS
                      │
         ┌────────────┼────────────┐
         ▼            ▼            ▼
      PLAN A        PLAN B       PLAN C
         │            │            │
         ▼            ▼            ▼
      COST 100      COST 30      COST 70
         │            │            │
         └────────────┼────────────┘
                      ▼
               CHOOSE PLAN B
```

These numbers are illustrative, not actual MySQL cost units.

### What affects cost?

- Estimated rows examined.
- Index access costs.
- Table scans.
- Sorting.
- Temporary table operations.
- Join operations.
- Data distribution.
- Available statistics.

### Important

The cheapest estimated plan is not guaranteed to be the fastest actual plan.

Estimation errors, memory pressure, disk behaviour, concurrency and data changes can affect actual performance.

---

# 19. Selectivity

Selectivity describes how effectively a condition narrows down a set of rows.

Suppose a table has 100,000 rows.

Condition A:

```sql
WHERE student_id = 101
```

Matches one row.

Condition B:

```sql
WHERE gender = 'M'
```

May match approximately half the table, depending on the data.

Condition A is generally more selective.

### Formula

A common conceptual selectivity measure is:

\[
Selectivity = \frac{\text{Matching Rows}}{\text{Total Rows}}
\]

Example:

\[
Selectivity = \frac{100}{100000} = 0.001
\]

This means 0.1% of rows match.

Lower selectivity values indicate fewer matching rows under this definition.

### Why does selectivity matter?

A highly selective predicate may make an index more attractive.

But selectivity alone does not determine the best access path.

Index structure, row width, clustering, covering opportunities and estimated costs also matter.

---

# 20. Cardinality

Cardinality has several meanings in database systems.

In this query-optimisation context, column cardinality commonly refers to the number of distinct values.

Example:

| student_id | gender |
|---:|---|
| 101 | M |
| 102 | F |
| 103 | M |
| 104 | F |
| 105 | M |

`student_id` has five distinct values.

`gender` has two distinct values.

### High cardinality

A column with many distinct values.

Example: Unique student identifiers.

### Low cardinality

A column with relatively few distinct values.

Example: A small status category.

### Important distinction

High cardinality does not automatically mean an index is useful.

The query workload and access patterns still matter.

---

# 21. Database Statistics

The optimizer needs information about the data to estimate execution costs.

MySQL maintains and uses statistics about tables and indexes.

These can include information about:

- Row counts.
- Index cardinality estimates.
- Data distribution.
- Histograms, where supported and available.

Statistics help the optimizer estimate how many records a condition may match.

### Example

Suppose the optimizer knows that:

```sql
WHERE department = 'CSE'
```

matches a large percentage of the table.

A full table scan might be cheaper than index lookup plus many row fetches.

If it estimates only a small number of matches, an index may become attractive.

### Statistics maintenance

MySQL supports:

```sql
ANALYZE TABLE students;
```

This updates relevant table and index statistics.

For suitable columns, histogram statistics can also be managed through MySQL's supported histogram functionality.

---

# 🧩 PART 05 — ACCESS PATHS

# 22. What Is an Access Path?

An access path describes how a query obtains rows from a table.

Common access approaches include:

- Full table scan.
- Index lookup.
- Range scan.
- Covering index access.
- Other engine-specific access methods.

The selected access path can strongly influence performance.

---

# 23. Full Table Scan

A full table scan examines the table's rows.

Example:

```sql
SELECT *
FROM students;
```

When almost every row is required, scanning the table can be efficient.

### Visualisation

```text
TABLE
 │
 ├── ROW 1
 ├── ROW 2
 ├── ROW 3
 ├── ROW 4
 ├── ROW 5
 ├── ROW 6
 └── ...
```

A full scan is not automatically a bad execution plan.

Sometimes it is the correct plan.

---

# 24. Index Lookup

An index provides an organised access structure for finding rows.

Example:

```sql
CREATE INDEX idx_student_id
ON students(student_id);
```

Then:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

The optimizer may use the index to locate the matching record.

### Conceptual representation

```text
             INDEX
               │
               ▼
        SEARCH KEY 101
               │
               ▼
         INDEX ENTRY
               │
               ▼
          ROW LOCATION
               │
               ▼
          TABLE RECORD
```

For InnoDB, secondary index entries include the primary key, which is used to locate the corresponding clustered record when additional columns are required.

---

# 25. Range Scan

An index range scan retrieves entries within a particular key range.

Example:

```sql
SELECT *
FROM students
WHERE student_id BETWEEN 100 AND 200;
```

If a suitable index exists, MySQL may use an index range access method.

Conceptually:

```text
INDEX
  │
  ▼
100 ─────── 200
  │          │
  ▼          ▼
READ ENTRIES WITHIN RANGE
```

---

# 26. Covering Index

A covering index contains all the information required by a query.

Suppose:

```sql
SELECT student_id, name
FROM students
WHERE student_id = 101;
```

If an appropriate index contains both `student_id` and `name`, MySQL may satisfy the query without fetching the full clustered record.

This is called a covering-index access opportunity.

### Why is it useful?

It can reduce additional row lookups.

However, larger indexes require more storage and can increase write costs.

---

# 27. Index Condition Pushdown

Index Condition Pushdown, commonly called ICP, can allow a storage engine to evaluate suitable conditions using index entries before fetching full table rows.

This can reduce unnecessary row fetches.

### Conceptual example

```text
WITHOUT ICP

INDEX ACCESS
     │
     ▼
FETCH ROWS
     │
     ▼
FILTER CONDITION


WITH ICP

INDEX ACCESS
     │
     ▼
FILTER USING INDEX DATA
     │
     ▼
FETCH QUALIFYING ROWS
```

ICP is not applicable to every query.

Its availability depends on the access method and predicate.

---

# 🔗 PART 06 — QUERY EXECUTION AND JOIN STRATEGIES

# 28. Why Are Joins Expensive?

Suppose:

- Students table has 100,000 rows.
- Departments table has 100 rows.

You execute:

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id;
```

The database needs to match related records.

The strategy used can strongly affect performance.

---

# 29. Nested-Loop Join

A nested-loop join processes one set of rows and searches for matching rows in another set.

Conceptual model:

```text
FOR EACH STUDENT
      │
      ▼
SEARCH MATCHING DEPARTMENT
      │
      ▼
RETURN MATCHING ROW
```

If the inner lookup uses an appropriate index, this can be efficient.

### Simple analogy

You have a list of students.

For each student, you look up the department in a department directory.

That is the basic intuition.

MySQL commonly uses nested-loop-based join execution strategies, including variations that use buffering.

---

# 30. Block Nested-Loop and Join Buffering

Instead of processing only one outer row at a time, join buffering can reduce repeated operations for suitable joins.

MySQL's join execution has evolved across versions.

Modern MySQL uses strategies such as:

- Nested-loop joins.
- Block nested-loop-style buffering in applicable contexts and older versions.
- Batched Key Access in suitable configurations.
- Hash joins in supported cases.

Do not assume every historical join algorithm remains available in every current release.

---

# 31. Hash Join

A hash join uses a hash table to match rows from two inputs.

Conceptually:

```text
INPUT A
   │
   ▼
BUILD HASH TABLE
   │
   ▼
INPUT B
   │
   ▼
PROBE HASH TABLE
   │
   ▼
MATCHING ROWS
```

A hash join can be effective for suitable equality joins, particularly when index-based nested-loop access is not attractive.

MySQL 8.0 introduced hash join support, and its availability and use depend on the release, query shape and optimizer decisions.

---

# 32. Join Order

Consider three tables:

```text
STUDENTS
REGISTRATIONS
COURSES
```

A query needs data from all three.

Possible logical join sequences include:

```text
(STUDENTS JOIN REGISTRATIONS)
                  │
                  ▼
           JOIN COURSES
```

Or:

```text
(REGISTRATIONS JOIN COURSES)
                  │
                  ▼
             JOIN STUDENTS
```

The optimizer evaluates join-order possibilities.

The best order depends on:

- Table sizes.
- Join selectivity.
- Index availability.
- Filter conditions.
- Statistics.
- Intermediate result sizes.

### Engineering lesson

Joining the smallest table first is not a universal rule.

The correct decision depends on the full cost model and query structure.

---

# 📊 PART 07 — EXPLAIN AND EXECUTION PLAN ANALYSIS

# 33. What Is EXPLAIN?

EXPLAIN is used to inspect how MySQL plans to execute a query.

Example:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

It provides information about the planned access strategy.

EXPLAIN is one of the most important tools for understanding query performance.

---

# 34. Understanding Important EXPLAIN Columns

A traditional tabular EXPLAIN output may contain columns such as:

| Column | Meaning |
|---|---|
| id | Query block identifier |
| select_type | Type of SELECT query block |
| table | Table being accessed |
| partitions | Relevant partitions |
| type | Access method |
| possible_keys | Candidate indexes |
| key | Selected index |
| key_len | Used index-key length |
| ref | Comparison reference |
| rows | Estimated rows examined |
| filtered | Estimated percentage surviving conditions |
| Extra | Additional execution information |

The exact output depends on MySQL version and query structure.

---

# 35. Understanding EXPLAIN type

The `type` column identifies the table access method in traditional EXPLAIN output.

Common values include:

| Type | General interpretation |
|---|---|
| system | Special case of a table with one row |
| const | At most one matching row, treated as constant |
| eq_ref | One matching row per preceding-row combination through a unique index |
| ref | Non-unique index lookup |
| range | Range-based index access |
| index | Full index scan |
| ALL | Full table scan |

### Important

These are not universal performance rankings.

For example, `ALL` may be appropriate for a small table or a query that needs most rows.

Similarly, `index` can still involve scanning a large index.

You must interpret access type in context.

---

# 36. Understanding possible_keys and key

### possible_keys

Shows indexes the optimizer considers potentially usable.

### key

Shows the index actually selected.

Example:

```text
possible_keys = idx_department
key           = idx_department
```

This suggests that the optimizer selected the department index.

If `key` is NULL, it may mean no index was selected.

That is not necessarily an error.

---

# 37. Understanding rows and filtered

### rows

An estimate of the number of rows examined by the access method.

### filtered

An estimate of the percentage of rows expected to survive relevant filtering.

These are estimates, not necessarily actual measured counts.

Example:

```text
rows     = 1000
filtered = 10
```

A rough conceptual estimate of rows surviving the filter is:

\[
1000 \times \frac{10}{100} = 100
\]

This is a simplified interpretation, not a complete execution-cost calculation.

---

# 38. Understanding Extra

The Extra column provides additional information.

Examples include:

- Using index.
- Using where.
- Using temporary.
- Using filesort.
- Using index condition.

### Using index

Can indicate that the query is satisfied through index data without additional clustered-row retrieval.

### Using where

Indicates that a filtering condition is applied.

### Using temporary

Indicates temporary-table use for part of the query.

### Using filesort

Indicates an additional sorting operation.

Despite the name, filesort does not necessarily mean sorting to disk.

It is MySQL's name for an additional sorting algorithm that may use memory or disk depending on the workload and available resources.

---

# 39. EXPLAIN FORMAT=JSON

MySQL supports a JSON representation of execution-plan information.

Example:

```sql
EXPLAIN FORMAT=JSON
SELECT *
FROM students
WHERE student_id = 101;
```

JSON output provides a structured representation of the plan.

It can expose details that are difficult to understand in the traditional table format.

---

# 40. EXPLAIN ANALYZE

EXPLAIN ANALYZE executes a supported statement and reports actual execution information alongside plan information.

Example:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE student_id = 101;
```

This can help compare estimates with actual behaviour.

### EXPLAIN vs EXPLAIN ANALYZE

| EXPLAIN | EXPLAIN ANALYZE |
|---|---|
| Shows execution-plan information | Executes the query and reports runtime measurements |
| Primarily estimates | Includes actual execution observations |
| Useful for understanding intended strategy | Useful for validating actual behaviour |

### Critical safety warning

EXPLAIN ANALYZE actually executes the statement.

For SELECT queries, this means running the retrieval.

For supported modifying statements, it may execute the modification too.

Never run it casually against production UPDATE or DELETE statements.

---

# 🧪 PART 08 — QUERY OPTIMISATION EXAMPLES

# 41. Example 01 — Index vs Full Table Scan

Suppose:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

If `student_id` has an appropriate primary-key index, MySQL can use that index.

But for:

```sql
SELECT *
FROM students;
```

A full scan may be more efficient.

### Lesson

Index existence does not guarantee index usage.

---

# 42. Example 02 — Composite Index

Suppose queries frequently use:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
AND age = 20;
```

A possible index is:

```sql
CREATE INDEX idx_department_age
ON students(department, age);
```

This is a composite index.

It contains multiple indexed columns.

### Leftmost Prefix Principle

For an index:

```text
(department, age)
```

The index can generally support lookup patterns beginning with:

- department.
- department and age.

But it is not generally equivalent to an index beginning with age alone.

### Visualisation

```text
COMPOSITE INDEX

(department, age)
       │
       ▼
┌──────────┬─────┐
│ CSE      │ 18  │
│ CSE      │ 19  │
│ CSE      │ 20  │
│ ECE      │ 18  │
│ ECE      │ 21  │
└──────────┴─────┘
```

The index ordering is based on the leading column and then subsequent columns.

---

# 43. Example 03 — Functions on Indexed Columns

Suppose:

```sql
SELECT *
FROM students
WHERE YEAR(admission_date) = 2026;
```

Applying a function to an indexed column may prevent ordinary index-range access on that column.

A more index-friendly expression may be:

```sql
SELECT *
FROM students
WHERE admission_date >= '2026-01-01'
AND admission_date < '2027-01-01';
```

This expresses a date range directly.

The actual plan should still be verified.

### Why is this useful?

The database can potentially use the index to navigate directly to the relevant date range.

---

# 44. Example 04 — Avoiding SELECT *

Consider:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

This requests every column.

If the application needs only:

```sql
SELECT student_id, name
FROM students
WHERE student_id = 101;
```

Then the second query requests less data.

Potential advantages:

- Less data transferred.
- Less unnecessary column processing.
- Greater possibility of covering-index access.
- Reduced coupling to schema changes.

However, SELECT * is not always harmful.

For small administrative queries, it can be convenient.

---

# 45. Example 05 — LIMIT and Sorting

Query:

```sql
SELECT *
FROM students
ORDER BY marks DESC
LIMIT 10;
```

MySQL must identify the highest-marked records.

An appropriate index may help, depending on the query, filters and selected columns.

Without a suitable index, an additional sorting operation may be required.

### Important

LIMIT does not automatically mean MySQL reads only ten rows.

It may need to examine many rows to determine the top ten.

---

# 🧠 PART 09 — QUERY REWRITING AND OPTIMIZER TRANSFORMATIONS

# 46. What Is Query Rewriting?

Query rewriting transforms a query into another form that preserves its intended result but may offer a better execution strategy.

Example:

Original:

```sql
SELECT *
FROM students
WHERE age + 1 > 20;
```

Potentially clearer rewrite:

```sql
SELECT *
FROM students
WHERE age > 19;
```

For suitable integer values and compatible semantics, these expressions represent the same condition.

The second form may allow better use of an index on `age`.

### Important

Query rewrites must preserve semantics.

NULL values, data types, overflow, rounding and implicit conversions can make apparently equivalent expressions behave differently.

Never rewrite blindly.

---

# 47. Predicate Pushdown

Predicate pushdown means applying filters as early as possible in a query-processing strategy when doing so preserves the required semantics.

Suppose:

```sql
SELECT *
FROM students AS s
JOIN registrations AS r
    ON s.student_id = r.student_id
WHERE s.department = 'CSE';
```

Filtering students before joining may reduce the amount of data involved.

### Conceptual view

```text
WITHOUT EARLY FILTER

STUDENTS ─────┐
              ├── JOIN ── FILTER
REGISTRATIONS ┘


WITH EARLY FILTER

STUDENTS
   │
   ▼
FILTER CSE
   │
   ├────────── JOIN
   │              ▲
REGISTRATIONS ────┘
```

This is a conceptual illustration.

The optimizer may transform query operations while preserving semantics.

---

# 48. Constant Folding

Constant folding evaluates expressions that can be calculated before accessing table data.

Example:

```sql
SELECT *
FROM students
WHERE age > 10 + 10;
```

The expression:

```text
10 + 10
```

can be evaluated as:

```text
20
```

The condition becomes conceptually:

```sql
WHERE age > 20;
```

The exact transformations performed depend on the optimizer.

---

# 49. Subquery Optimisation

Consider:

```sql
SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM registrations
);
```

The optimizer may transform suitable subqueries into alternative strategies.

Examples include:

- Semijoin transformations.
- Materialisation.
- Other subquery execution strategies.

The goal is to avoid unnecessary work while preserving the query result.

---

# 50. Semijoin and Antijoin Concepts

A semijoin returns rows from one side for which matching rows exist on the other side.

An antijoin returns rows for which no matching row exists.

Example of semijoin-like behaviour:

```sql
SELECT *
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM registrations AS r
    WHERE r.student_id = s.student_id
);
```

Example of antijoin-like behaviour:

```sql
SELECT *
FROM students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM registrations AS r
    WHERE r.student_id = s.student_id
);
```

These patterns are useful for existence and non-existence checks.

MySQL may transform suitable EXISTS and NOT EXISTS queries into efficient join-based strategies.

---

# 📚 PART 10 — STATISTICS AND HISTOGRAMS

# 51. Why Does the Optimizer Need Statistics?

Imagine two tables.

Table A:

```text
100,000 students
```

Table B:

```text
100 departments
```

Suppose the optimizer needs to join them.

It needs to estimate:

- How many rows are present?
- How many rows will match?
- How selective is a condition?
- How large could the intermediate result become?

Statistics help answer these questions.

Without useful statistics, the optimizer may choose a poor plan.

---

# 52. ANALYZE TABLE

MySQL supports:

```sql
ANALYZE TABLE students;
```

This updates relevant table and index statistics.

It can help when:

- Data distribution changes.
- Large amounts of data are inserted.
- Index statistics become stale.
- Query plans appear unexpectedly poor.

However, ANALYZE TABLE does not guarantee that every query will become faster.

---

# 53. Histograms

Histograms provide information about data distribution for selected columns.

Suppose a column contains:

```text
CSE: 7000 rows
ECE: 2000 rows
ME:  1000 rows
```

A simple assumption of uniform distribution would be inaccurate.

A histogram can help the optimizer understand that values are not equally distributed.

MySQL supports column histograms through its supported ANALYZE TABLE histogram syntax.

Example:

```sql
ANALYZE TABLE students
UPDATE HISTOGRAM ON department
WITH 10 BUCKETS;
```

The exact usefulness depends on the query and the type of statistics available.

---

# ⚡ PART 11 — PERFORMANCE FUNDAMENTALS

# 54. What Is Query Performance?

Query performance describes how efficiently a query completes its work.

Important measurements include:

- Latency.
- Throughput.
- CPU consumption.
- Memory consumption.
- Disk I/O.
- Rows examined.
- Rows returned.
- Lock waiting.
- Temporary storage activity.

A query that takes 10 milliseconds for one request may behave very differently when 1,000 users execute it concurrently.

---

# 55. Latency

Latency is the time required for an operation to complete.

Example:

```text
QUERY START
    │
    ▼
10 milliseconds
    │
    ▼
QUERY COMPLETE
```

Latency is often measured in:

- Milliseconds.
- Microseconds.
- Seconds.

### Important

Average latency alone can hide slow requests.

Engineers also examine:

- Median latency.
- 95th percentile.
- 99th percentile.

---

# 56. Throughput

Throughput measures how much work a system completes over a period.

Example:

```text
1000 queries / second
```

This is a throughput measurement.

Latency and throughput are related, but they are not interchangeable.

A database may achieve high throughput while individual requests experience high latency.

---

# 57. CPU Bottlenecks

CPU bottlenecks occur when the database needs more processing capacity than is available.

Possible causes:

- Expensive expressions.
- Large joins.
- Sorting.
- Repeated calculations.
- Poor execution plans.
- Excessive concurrent workloads.

Increasing CPU capacity may help, but inefficient queries should also be investigated.

---

# 58. Memory Bottlenecks

Memory is used for:

- Buffer pools.
- Sort operations.
- Join buffers.
- Temporary structures.
- Connection-related allocations.

Insufficient memory may cause more disk activity or other performance degradation.

However, assigning too much memory to every connection can also exhaust system RAM.

Configuration must consider total workload and concurrency.

---

# 59. Disk I/O Bottlenecks

Database operations may require reading or writing storage.

Examples:

- Reading table pages.
- Reading index pages.
- Flushing dirty pages.
- Writing transaction logs.
- Creating disk-based temporary structures.

Storage performance can significantly affect database latency.

---

# 60. Why Query Performance Changes

Imagine the same query executes at different times.

| Situation | Possible reason |
|---|---|
| Fast first execution | Relevant pages already cached |
| Slow later execution | Different workload or contention |
| Slow after data growth | Increased table size |
| Slow after schema changes | Different plan or index availability |
| Slow during peak usage | Resource contention |
| Slow after distribution changes | Statistics no longer reflect data well |

The query text alone does not determine actual performance.

---

# 🛠️ PART 12 — MYSQL DIAGNOSTIC TOOLS

# 61. SHOW INDEX

Displays index information for a table.

```sql
SHOW INDEX FROM students;
```

Useful for examining:

- Index names.
- Indexed columns.
- Column order.
- Uniqueness.
- Cardinality estimates.

---

# 62. SHOW CREATE TABLE

Displays the table definition.

```sql
SHOW CREATE TABLE students;
```

Useful for examining:

- Columns.
- Data types.
- Constraints.
- Indexes.
- Storage engine.
- Table options.

---

# 63. Performance Schema

Performance Schema provides instrumentation for monitoring MySQL server activity.

It can help investigate:

- Statement execution.
- Wait events.
- Locks.
- Table activity.
- Memory instrumentation.
- Server performance behaviour.

It is an important tool for database observability.

---

# 64. Slow Query Log

MySQL can record queries that exceed configured execution-time thresholds.

This is useful for identifying slow statements.

A common diagnostic workflow is:

```text
ENABLE OR CONFIGURE SLOW QUERY LOG
               │
               ▼
       COLLECT SLOW QUERIES
               │
               ▼
       IDENTIFY REPEATED PATTERNS
               │
               ▼
       INSPECT EXECUTION PLANS
               │
               ▼
       OPTIMISE AND VERIFY
```

Do not assume every slow query is caused by a missing index.

It may be caused by:

- Lock contention.
- Resource saturation.
- Large result sets.
- Network delay.
- Poor query design.
- Inefficient application behaviour.

---

# 65. MySQL Shell and Other Tools

MySQL's ecosystem includes tools for administration, development and diagnostics.

Examples:

- MySQL Shell.
- MySQL Workbench.
- Performance Schema.
- sys schema.
- Slow Query Log.
- EXPLAIN.
- SHOW STATUS.
- SHOW VARIABLES.

Different tools answer different questions.

A database engineer selects tools based on the problem being investigated.

---

# 🧪 PART 13 — PRACTICAL LABORATORIES

# 66. Lab 01 — Observe a Query Plan

Execute:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

Record:

- Access type.
- Possible keys.
- Selected key.
- Estimated rows.
- Extra information.

Now inspect:

```sql
SHOW INDEX FROM students;
```

Compare the available indexes with the execution plan.

### Questions

1. Was an index selected?
2. Why might it have been selected?
3. How many rows are estimated?
4. What does the access type mean?

---

# 67. Lab 02 — Compare Table Scan and Index Access

Create a suitable test table with a primary key and enough sample rows.

Compare:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

With:

```sql
EXPLAIN
SELECT *
FROM students;
```

Observe the access methods.

Do not assume the exact result in advance.

The optimizer's choice depends on the actual table and query.

---

# 68. Lab 03 — Composite Index Investigation

Create:

```sql
CREATE INDEX idx_department_age
ON students(department, age);
```

Compare:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department = 'CSE';
```

```sql
EXPLAIN
SELECT *
FROM students
WHERE department = 'CSE'
AND age = 20;
```

```sql
EXPLAIN
SELECT *
FROM students
WHERE age = 20;
```

Observe how the access plan changes.

Explain the leftmost-prefix principle.

---

# 69. Lab 04 — Query Rewrite Investigation

Compare:

```sql
EXPLAIN
SELECT *
FROM students
WHERE YEAR(admission_date) = 2026;
```

With:

```sql
EXPLAIN
SELECT *
FROM students
WHERE admission_date >= '2026-01-01'
AND admission_date < '2027-01-01';
```

Determine whether the rewritten form allows more effective index access.

Then verify actual execution behaviour using suitable test data.

---

# 70. Lab 05 — Inspect Actual Execution

Execute:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE student_id = 101;
```

Observe:

- Actual time.
- Estimated cost.
- Actual rows.
- Loops.

Compare the estimates with actual execution observations.

Remember that timings can vary because of caching, hardware and workload.

---

# 🏗️ PART 14 — MINI PROJECT

# 71. Project: MySQL Query Performance Observatory

Build a small database and investigate its query behaviour.

### Step 01 — Create a dataset

Create tables:

- students.
- departments.
- courses.
- registrations.
- examination_results.

Populate them with realistic test data.

### Step 02 — Create different query patterns

Examples:

1. Primary-key lookup.
2. Range query.
3. Multi-table join.
4. Aggregate query.
5. Sorting query.
6. Subquery.
7. Window-function query.

### Step 03 — Inspect execution plans

Use:

```sql
EXPLAIN
```

And:

```sql
EXPLAIN FORMAT=JSON
```

Use EXPLAIN ANALYZE for suitable SELECT statements.

### Step 04 — Experiment with indexes

Create and remove suitable indexes in a controlled test environment.

Observe the change in execution plans.

### Step 05 — Compare query formulations

Test equivalent or semantically compatible query forms.

Record:

- Estimated rows.
- Actual rows.
- Access methods.
- Execution time.
- Index usage.

### Step 06 — Produce a report

Your report should contain:

| Query | Initial plan | Modified plan | Observation |
|---|---|---|---|
| Primary-key lookup | Record result | Record result | Explain |
| Range query | Record result | Record result | Explain |
| Join query | Record result | Record result | Explain |
| Aggregation | Record result | Record result | Explain |

Do not invent benchmark results.

Use your actual environment and label all measurements with hardware, data size and configuration.

---

# 🎓 PART 15 — AKTU EXAMINATION PREPARATION

# 72. Important Short-Answer Questions

1. Define query processing.
2. What is query optimisation?
3. What is an execution plan?
4. Define query parsing.
5. What is semantic analysis?
6. What is a query optimizer?
7. Define selectivity.
8. Define cardinality.
9. What are database statistics?
10. What is a full table scan?
11. What is an index lookup?
12. What is a covering index?
13. What is a composite index?
14. Explain the leftmost-prefix principle.
15. What is EXPLAIN?
16. What is EXPLAIN ANALYZE?
17. What is a nested-loop join?
18. What is a hash join?
19. What is predicate pushdown?
20. What is query rewriting?

# 73. Important Long-Answer Questions

1. Explain the complete query-processing lifecycle.
2. Describe MySQL server architecture.
3. Explain the role of the query optimizer.
4. Discuss cost-based query optimisation.
5. Explain access paths with examples.
6. Describe full table scans and index scans.
7. Explain composite indexes and the leftmost-prefix principle.
8. Explain different join execution strategies.
9. Discuss EXPLAIN output and its important columns.
10. Explain database statistics and histograms.
11. Discuss query-rewriting techniques.
12. Explain methods for identifying query performance bottlenecks.

---

# 🧠 PART 16 — GATE-STYLE REASONING

## Question 01 — Selectivity

A table contains 100,000 rows.

A condition matches 500 rows.

Calculate selectivity.

\[
Selectivity = \frac{500}{100000}
\]

\[
= 0.005 = 0.5\%
\]

## Question 02 — Composite Index

An index is created on:

```text
(department, age)
```

Which query is generally compatible with its leftmost prefix?

A. `WHERE department = 'CSE'`

B. `WHERE age = 20`

C. `WHERE age > 18`

D. None

**Answer:** A.

The index begins with department.

## Question 03 — EXPLAIN

Which EXPLAIN access type generally indicates a full table scan?

A. const  
B. eq_ref  
C. ref  
D. ALL  

**Answer:** D.

## Question 04 — Covering Index

Why can a covering index improve performance?

**Answer:** It may allow the database to satisfy a query using index data without fetching the full corresponding table rows.

## Question 05 — Optimizer

Does the existence of an index guarantee that MySQL will use it?

**Answer:** No.

The optimizer chooses an access strategy based on estimated costs and query requirements.

## Question 06 — Hash Join

What is the basic idea of a hash join?

**Answer:** Build a hash structure from one input and probe it using rows from another input to find matching join keys.

---

# 🧪 PART 17 — INDEPENDENT ENGINEERING CHALLENGES

## Challenge 01 — Diagnose a Slow Query

Given:

```sql
SELECT *
FROM students
WHERE YEAR(admission_date) = 2026;
```

Answer:

1. What may make this query difficult to optimise using an ordinary index on admission_date?
2. Rewrite the predicate as a date range.
3. Explain why the rewritten form may be more index-friendly.
4. How would you verify the difference?

## Challenge 02 — Index Selection

A table contains:

- student_id.
- department.
- age.
- admission_date.

The application frequently searches by department and age.

Design an index.

Explain:

- Column order.
- Selectivity.
- Leftmost-prefix behaviour.
- Write overhead.
- Storage cost.

## Challenge 03 — Join Investigation

A query joins students and registrations.

Explain how the optimizer may choose between different join orders and access methods.

## Challenge 04 — Statistics

A table's data distribution changes dramatically.

Explain why existing statistics may become less representative and how ANALYZE TABLE may help.

## Challenge 05 — Performance Diagnosis

A query becomes slow during peak traffic.

List at least five possible causes other than missing indexes.

---

# 🏆 PART 18 — MODULE 04 MASTERY CHECKLIST

### Query lifecycle

- [ ] Understand query submission.
- [ ] Understand parsing.
- [ ] Understand semantic analysis.
- [ ] Understand preparation.
- [ ] Understand optimisation.
- [ ] Understand execution.
- [ ] Understand result delivery.

### MySQL architecture

- [ ] Understand client-server architecture.
- [ ] Understand connection management.
- [ ] Understand authentication.
- [ ] Understand privilege checking.
- [ ] Understand SQL-layer responsibilities.
- [ ] Understand storage-engine responsibilities.
- [ ] Understand the InnoDB relationship.

### Query optimisation

- [ ] Understand execution plans.
- [ ] Understand cost-based optimisation.
- [ ] Understand selectivity.
- [ ] Understand cardinality.
- [ ] Understand statistics.
- [ ] Understand histograms.
- [ ] Understand access paths.
- [ ] Understand join ordering.

### Index access

- [ ] Full table scan.
- [ ] Index lookup.
- [ ] Range scan.
- [ ] Covering index.
- [ ] Composite index.
- [ ] Leftmost-prefix principle.
- [ ] Index Condition Pushdown.

### Execution strategies

- [ ] Nested-loop join.
- [ ] Join buffering.
- [ ] Hash join.
- [ ] Predicate pushdown.
- [ ] Constant folding.
- [ ] Query rewriting.
- [ ] Subquery optimisation.
- [ ] Semijoin and antijoin concepts.

### Diagnostics

- [ ] EXPLAIN.
- [ ] EXPLAIN FORMAT=JSON.
- [ ] EXPLAIN ANALYZE.
- [ ] SHOW INDEX.
- [ ] SHOW CREATE TABLE.
- [ ] ANALYZE TABLE.
- [ ] Performance Schema.
- [ ] Slow Query Log.

### Performance engineering

- [ ] Latency.
- [ ] Throughput.
- [ ] CPU bottlenecks.
- [ ] Memory bottlenecks.
- [ ] Disk I/O bottlenecks.
- [ ] Query-plan interpretation.
- [ ] Estimate-versus-actual comparison.

---

# 🔗 19. BRIDGE TO MODULE 05

We have now explored how MySQL understands SQL, chooses execution plans and accesses stored records.

But one important question remains.

What happens when multiple users access the same database simultaneously?

Imagine:

Two users attempt to purchase the final available item.

```text
          AVAILABLE STOCK = 1
                  │
          ┌───────┴───────┐
          ▼               ▼
       USER A           USER B
          │               │
          ▼               ▼
      PURCHASE         PURCHASE
          │               │
          └───────┬───────┘
                  ▼
          DATABASE MUST
         PRESERVE CORRECTNESS
```

What prevents incorrect updates?

How does MySQL handle transactions?

How does InnoDB store records?

What is a clustered index?

How does MVCC work?

How does the undo log help?

What happens after a crash?

These are the questions for our final L1 module.

## 🍎 NEXT MODULE 05 — INNODB ARCHITECTURE, STORAGE INTERNALS AND TRANSACTION FOUNDATIONS

We will explore:

1. InnoDB architecture.
2. Tablespaces and data files.
3. Pages and records.
4. Clustered indexes.
5. Secondary indexes.
6. Buffer pool.
7. Redo and undo logs.
8. MVCC.
9. Transaction foundations.
10. Crash recovery concepts.
11. Storage-engine integration.

---

# ❤️ FINAL MESSAGE — STOP THINKING LIKE A QUERY WRITER

A beginner sees:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

A database engineer sees:

```text
SQL REQUEST
    │
    ▼
PARSING
    │
    ▼
NAME RESOLUTION
    │
    ▼
OPTIMISATION
    │
    ▼
ACCESS PATH SELECTION
    │
    ▼
STORAGE ENGINE INTERACTION
    │
    ▼
RESULT DELIVERY
```

And then asks:

- Is the selected plan appropriate?
- Are statistics accurate?
- Is the index useful?
- Is the query returning unnecessary columns?
- Is the system CPU-bound or I/O-bound?
- Is concurrency affecting execution?
- Can the query be rewritten without changing its meaning?

That is the mindset we are building.

**SQL tells the database what result is required; query processing and optimisation determine how the database works toward that result.** 🧠

And remember:

An index is not a magic speed button. 😂

A database engineer knows when to use it, when not to use it, and how to prove that it actually helps.

**MySQL L1 — Module 04: Complete Learning Document.** 🍎
