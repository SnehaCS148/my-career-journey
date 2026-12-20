# 🐘 PostgreSQL L1 — Module 05
# SQL Execution Pipeline: Parsing, Analysis, Rewriting, Planning and Execution

> 🎯 **Mission:** Understand how PostgreSQL transforms an SQL statement into an executable plan, retrieves or modifies data, and returns the result to the client.

> 🧠 **Our learning rule:** Never memorise a PostgreSQL command without understanding what happens inside the database when you execute it.

---

# 🚀 1. Module Overview — The Journey of an SQL Query

Imagine that you are using a university application.

You click a button labelled **Show All Students**.

Behind that simple button, your application sends this SQL statement to PostgreSQL:

```sql
SELECT *
FROM academic.students;
```

You see a table of students on your screen. 📋

But PostgreSQL had to perform several operations before producing that result.

It had to:

1. Receive the SQL statement.
2. Understand its grammar.
3. Identify the requested database objects.
4. Check whether the statement is valid.
5. Transform it according to applicable database rules.
6. Consider possible execution strategies.
7. Select an execution plan.
8. Execute that plan.
9. Return the result.

That's our topic today. 🔥

## 🗺️ The complete SQL execution pipeline

```text
                 SQL STATEMENT
                       |
                       v
              +----------------+
              |    PARSING      |
              |                |
              | Is SQL grammar |
              | valid?         |
              +----------------+
                       |
                       v
              +----------------+
              |   ANALYSIS     |
              |                |
              | Do objects,    |
              | columns and    |
              | types exist?   |
              +----------------+
                       |
                       v
              +----------------+
              |    REWRITING   |
              |                |
              | Apply database |
              | rewrite rules  |
              +----------------+
                       |
                       v
              +----------------+
              |    PLANNING    |
              |                |
              | Which strategy |
              | should execute?|
              +----------------+
                       |
                       v
              +----------------+
              |   EXECUTION    |
              |                |
              | Perform actual |
              | database work  |
              +----------------+
                       |
                       v
                QUERY RESULT
                       |
                       v
                    CLIENT
```

This is our primary mental model for the module. 🧠

**Important:** PostgreSQL's internal implementation has more detail than these five boxes; this diagram is a simplified learning model of its major query-processing stages.

---

# 🧩 2. Knowledge Bridge — What Do We Already Know?

Before exploring the pipeline, let's connect it with our previous modules. 🔗

| Previous module | What we learned | Connection to query processing |
|---|---|---|
| Module 01 | Relational database foundations | PostgreSQL understands relations and database objects. |
| Module 02 | Functional dependencies and normalisation | Query results depend on the structure and relationships of tables. |
| Module 03 | Data types and NULL semantics | PostgreSQL must understand the types and meaning of expressions. |
| Module 04 | Server architecture and connections | SQL reaches PostgreSQL through a client-server connection. |
| Module 05 | Query processing | PostgreSQL transforms SQL into an execution strategy. |

Let's use a simple example throughout this module:

```sql
SELECT full_name, age
FROM academic.students
WHERE age >= 20;
```

We want to retrieve the names and ages of students who are at least 20 years old.

Our imaginary table contains:

| student_id | full_name | age |
|---:|---|---:|
| 101 | Aman | 20 |
| 102 | Riya | 21 |
| 103 | Arjun | 19 |
| 104 | Neha | 22 |
| 105 | Kabir | 18 |

Expected result:

| full_name | age |
|---|---:|
| Aman | 20 |
| Riya | 21 |
| Neha | 22 |

Now the interesting question:

**How does PostgreSQL turn that SQL statement into these three rows?** 🤔

---

# 🧠 3. First Understand: SQL Is a Language, Not a Database Operation

SQL stands for Structured Query Language.

It is a declarative language.

Declarative means that you describe **what result you want**, rather than specifying every low-level step needed to produce it.

Consider:

```sql
SELECT full_name
FROM academic.students
WHERE age >= 20;
```

You tell PostgreSQL:

- Retrieve `full_name`.
- Read from `academic.students`.
- Keep records where `age >= 20`.

You do not explicitly tell PostgreSQL:

- Which disk page to read first.
- Which memory buffer to use.
- Whether to scan every row.
- Whether to use an index.
- How to schedule internal operations.

PostgreSQL decides how to execute the request. ⚙️

## 3.1 Imperative vs declarative thinking

Imagine finding all students older than 20.

### Imperative approach

You describe the individual steps:

```text
1. Open the student collection.
2. Read the first record.
3. Check the age.
4. If age is greater than 20, save the name.
5. Move to the next record.
6. Repeat until no records remain.
7. Display the saved names.
```

### Declarative SQL approach

You describe the required result:

```sql
SELECT full_name
FROM academic.students
WHERE age > 20;
```

PostgreSQL determines an appropriate execution strategy.

### Why is this powerful?

The same SQL query can be executed using different physical strategies depending on:

- Table size.
- Available indexes.
- Data distribution.
- Database statistics.
- Memory availability.
- Estimated operation costs.
- PostgreSQL configuration.

The SQL describes the desired result; the planner chooses an execution strategy that PostgreSQL estimates will be efficient. 🎯

---

# 🔍 4. Stage One — Query Parsing

## 4.1 What is parsing?

Parsing is the process of checking the grammatical structure of an SQL statement and constructing an internal representation of that statement.

Think of a teacher reading a sentence.

The teacher first checks whether the sentence follows the rules of the language.

For example:

```text
The student reads a book.
```

This is grammatically structured.

But:

```text
Student the book reads a.
```

This is not correctly structured English.

SQL has grammar rules too. 📚

## 4.2 A valid SQL statement

```sql
SELECT full_name
FROM academic.students
WHERE age >= 20;
```

PostgreSQL can recognise the statement's structure.

It identifies components such as:

- `SELECT`
- Selected expressions
- `FROM`
- Table reference
- `WHERE`
- Filter expression

## 4.3 An invalid SQL statement

```sql
SELEC full_name
FROM academic.students;
```

The keyword `SELECT` is misspelled.

PostgreSQL reports a syntax error.

For example:

```text
ERROR: syntax error at or near "SELEC"
```

The parser cannot construct a valid query representation from this malformed statement.

## 4.4 What is a parse tree?

A parse tree is a tree-like representation of the grammatical structure of a statement.

Consider:

```sql
SELECT full_name
FROM academic.students
WHERE age >= 20;
```

A simplified conceptual representation:

```text
                  SELECT
                     |
          +----------+----------+
          |                     |
          v                     v
      TARGET LIST            FROM
          |                     |
          v                     v
      full_name          academic.students
                                |
                                v
                             WHERE
                                |
                                v
                            age >= 20
```

This is an educational diagram, not PostgreSQL's exact internal parse-tree structure.

PostgreSQL uses internal data structures to represent parsed SQL statements.

## 4.5 What does parsing NOT do?

Parsing does not prove that the referenced table exists.

For example:

```sql
SELECT full_name
FROM academic.unknown_table;
```

The syntax may be valid even though the referenced table does not exist.

This distinction is extremely important. ⚠️

The parser checks grammatical structure; later processing stages resolve database objects and validate their meaning.

## 4.6 Try these experiments

### Experiment A — Valid SQL

```sql
SELECT 10 + 20;
```

Expected result:

```text
 ?column?
----------
       30
```

### Experiment B — Invalid SQL

```sql
SELEC 10 + 20;
```

Expected behaviour:

A syntax error.

### Experiment C — Valid grammar, missing table

```sql
SELECT *
FROM imaginary_table;
```

Expected behaviour:

A relation-not-found error during later analysis, assuming no matching relation exists in the search path.

### 🧠 Remember

**Valid grammar does not guarantee valid database references.**

---

# 🧩 5. Stage Two — Semantic Analysis

Now PostgreSQL has a structurally valid SQL statement.

But another question remains:

**Does the statement actually make sense in the connected database?** 🤔

This is where semantic analysis becomes important.

## 5.1 What is semantic analysis?

Semantic analysis checks the meaning of the parsed statement using database metadata and rules.

PostgreSQL needs to resolve:

- Table names.
- Schema names.
- Column names.
- Data types.
- Functions and operators.
- Object visibility.
- Relevant permissions.

Let's understand each one.

## 5.2 Relation resolution

In PostgreSQL, a relation is a database object such as a table, view, materialized view, index, or other relation-like object.

Consider:

```sql
SELECT *
FROM academic.students;
```

PostgreSQL must identify the relation:

```text
Schema: academic
Relation: students
```

If the relation does not exist, PostgreSQL cannot successfully analyse the query.

Example:

```sql
SELECT *
FROM academic.unknown_students;
```

Possible error:

```text
ERROR: relation "academic.unknown_students" does not exist
```

## 5.3 Column resolution

Consider:

```sql
SELECT student_name
FROM academic.students;
```

Suppose our table has a column named `full_name`, not `student_name`.

The SQL grammar is valid.

The relation exists.

But the referenced column does not exist.

PostgreSQL reports an error similar to:

```text
ERROR: column "student_name" does not exist
```

This is a semantic problem.

## 5.4 Data-type resolution

Remember Module 03?

We studied:

- INTEGER.
- BIGINT.
- NUMERIC.
- TEXT.
- BOOLEAN.
- DATE.
- TIMESTAMP.
- UUID.
- JSONB.

PostgreSQL must understand the types involved in expressions.

Example:

```sql
SELECT 10 + 20;
```

PostgreSQL recognises a valid numeric addition.

Now consider:

```sql
SELECT 10 + 'hello';
```

PostgreSQL cannot perform an ordinary integer-plus-text addition without a suitable operator or conversion.

This produces a type-related error.

## 5.5 Operator resolution

Consider:

```sql
SELECT 10 > 5;
```

PostgreSQL identifies an appropriate greater-than operator for the involved types.

Operators in PostgreSQL are connected to type-specific implementations.

The same operator symbol can behave differently depending on the types involved.

For example:

```sql
SELECT 10 + 20;
```

```sql
SELECT 'Post' || 'greSQL';
```

The first uses numeric addition.

The second uses string concatenation.

## 5.6 Permission checking

Suppose a role can connect to the database but cannot read a particular table.

The statement may be grammatically valid and refer to existing objects, yet PostgreSQL must reject an operation that violates access privileges.

Example:

```sql
SELECT *
FROM academic.students;
```

If the current role lacks the required `SELECT` privilege, PostgreSQL reports a permission error.

Remember:

- Authentication identifies the connecting role.
- Authorisation determines what that role can do.

## 5.7 Semantic analysis visualisation

```text
             PARSED SQL
                 |
                 v
          SEMANTIC ANALYSIS
                 |
       +---------+---------+
       |         |         |
       v         v         v
    Tables    Columns    Types
       |         |         |
       +---------+---------+
                 |
                 v
            Operators
                 |
                 v
             Functions
                 |
                 v
             Privileges
                 |
                 v
          VALIDATED QUERY
```

This is a simplified conceptual view of analysis.

PostgreSQL's actual analysis process is more integrated and involves internal catalog lookups and expression transformation.

### 🧠 Remember

Parsing asks:

**Is this statement grammatically structured?**

Semantic analysis asks:

**Does this statement make sense in this database?**

---

# 🔄 6. Stage Three — Query Rewriting

Now comes a particularly interesting stage.

PostgreSQL can transform a query into another internal representation before planning.

This is called query rewriting.

## 6.1 What is query rewriting?

Query rewriting transforms a query according to applicable database rules.

It can involve:

- View expansion.
- Applicable rewrite rules.
- Certain transformations of the query representation.

Let's understand view expansion with an example.

## 6.2 What is a view?

A view is a named query that can be accessed like a virtual table.

Suppose we create:

```sql
CREATE VIEW academic.adult_students AS
SELECT student_id, full_name, age
FROM academic.students
WHERE age >= 18;
```

Now we can execute:

```sql
SELECT *
FROM academic.adult_students;
```

But what is `adult_students`?

It is a view, not an independently stored copy of the selected student rows.

It represents a stored query definition.

## 6.3 What happens when a view is queried?

Conceptually, PostgreSQL expands the view definition into the surrounding query.

Our query:

```sql
SELECT *
FROM academic.adult_students;
```

is conceptually related to:

```sql
SELECT *
FROM (
    SELECT student_id, full_name, age
    FROM academic.students
    WHERE age >= 18
) AS adult_students;
```

The exact internal representation and later optimisation are more sophisticated, but this is a useful mental model.

### View expansion visualisation

```text
      USER QUERY
           |
           v
  SELECT * FROM adult_students
           |
           v
     VIEW DEFINITION
           |
           v
  SELECT student_id, full_name, age
  FROM academic.students
  WHERE age >= 18
           |
           v
     REWRITTEN QUERY
           |
           v
        PLANNER
```

## 6.4 Does every SQL statement require meaningful rewriting?

No.

Some statements have no applicable rewrite rules.

In such cases, the query representation may pass through without a substantial rewrite.

Query rewriting is a processing stage, not a guarantee that every query will be transformed dramatically.

## 6.5 Why is rewriting useful?

It allows PostgreSQL to apply database-defined transformations and represent view queries in a form that can be planned with their underlying relations.

It also supports PostgreSQL's rule system.

### 🧠 Remember

A view is a stored query definition.

When you query a normal view, PostgreSQL can expand its definition and plan the underlying query.

---

# 🧠 7. Stage Four — Query Planning and Optimisation

Welcome to one of the most important topics in database engineering. 🔥

Two SQL statements can produce the same result but require very different amounts of work.

The PostgreSQL planner chooses an execution strategy based on estimated costs.

## 7.1 What is a query plan?

A query plan describes how PostgreSQL intends to execute a query.

It can include operations such as:

- Sequential scan.
- Index scan.
- Bitmap scan.
- Nested-loop join.
- Hash join.
- Merge join.
- Sort.
- Aggregate.

The selected operations depend on the query and database conditions.

## 7.2 Imagine searching a physical library

Suppose a library contains 100,000 books. 📚

You need one particular book.

There are two possible approaches.

### Method A — Sequential search

Read every book's record until you find the required book.

```text
Book 1
  |
  v
Book 2
  |
  v
Book 3
  |
  v
Book 4
  |
  v
...
  |
  v
Required book
```

This is similar to a sequential scan.

### Method B — Use the library catalogue

Search a catalogue that tells you where the book is located.

```text
        SEARCH CATALOGUE
               |
               v
       Find matching entry
               |
               v
        Obtain book location
               |
               v
         Retrieve the book
```

This is conceptually similar to using an index.

### Important

An index does not guarantee a faster query.

For a small table or a query that needs most rows, reading the table sequentially can be more efficient.

This is why the planner makes a cost-based decision.

---

# 📊 8. Sequential Scan vs Index Scan

Let's explore two important execution strategies.

## 8.1 Sequential Scan

A sequential scan reads the table's data pages and checks rows against the query condition.

Example:

```sql
SELECT *
FROM academic.students
WHERE age >= 20;
```

Conceptual operation:

```text
TABLE: students
       |
       v
  Read row 1
       |
       v
  Check age >= 20
       |
       +------ TRUE ------> Keep row
       |
       +------ FALSE -----> Skip row
       |
       v
  Read next row
       |
       v
  Repeat
```

A sequential scan can be efficient when:

- The table is small.
- A large fraction of rows is required.
- The data is already cached.
- Random access through an index would cost more.

## 8.2 Index Scan

An index is an additional data structure that helps PostgreSQL locate rows more efficiently for suitable queries.

Suppose we create:

```sql
CREATE INDEX idx_students_age
ON academic.students(age);
```

Now PostgreSQL has an index on the `age` column.

For some queries, it may use the index to locate qualifying rows.

Conceptually:

```text
        AGE INDEX
            |
            v
      Find age >= 20
            |
            v
      Locate matching
        row pointers
            |
            v
      Retrieve table rows
            |
            v
        Return result
```

## 8.3 Why might an index scan be slower?

Imagine a table containing only ten records.

Using an index may require additional work:

1. Read index pages.
2. Locate matching entries.
3. Access the corresponding table pages.

A sequential scan may be simpler and cheaper.

Another example is a query that returns nearly every row.

If PostgreSQL must fetch most table pages anyway, using an index may provide little benefit.

## 8.4 The planner's decision

```text
                 SQL QUERY
                     |
                     v
             QUERY PLANNER
                     |
             +-------+-------+
             |               |
             v               v
       Sequential Scan    Index Scan
             |               |
             +-------+-------+
                     |
                     v
              ESTIMATED COST
                     |
                     v
               CHOSEN PLAN
```

This diagram illustrates a simplified choice between two alternatives.

Real plans may contain many operators and several nested decisions.

---

# 🔢 9. What Does PostgreSQL Mean by Cost?

PostgreSQL uses estimated costs to compare alternative execution plans.

Cost is not simply execution time in milliseconds.

It is an internal planner estimate based on configured cost parameters and estimated resource requirements.

Important cost parameters include:

| Parameter | General purpose |
|---|---|
| `seq_page_cost` | Estimated cost of sequential page access |
| `random_page_cost` | Estimated cost of non-sequential page access |
| `cpu_tuple_cost` | Estimated CPU cost of processing a tuple |
| `cpu_index_tuple_cost` | Estimated CPU cost of processing an index tuple |
| `cpu_operator_cost` | Estimated CPU cost of evaluating an operator |

These values influence planner decisions.

## 9.1 A simple conceptual example

Suppose PostgreSQL estimates:

| Strategy | Estimated cost |
|---|---:|
| Sequential scan | 80 |
| Index scan | 35 |

It may select the index scan.

But if the table or query changes:

| Strategy | Estimated cost |
|---|---:|
| Sequential scan | 15 |
| Index scan | 40 |

It may choose the sequential scan.

**These numbers are illustrative only, not measured PostgreSQL output.**

## 9.2 Important distinction: Cost vs time

Suppose:

```text
Estimated cost: 35.00
Actual execution time: 2.4 ms
```

Cost and time are different measurements.

Do not assume that a cost of 100 means 100 milliseconds.

---

# 📈 10. Database Statistics — How Does the Planner Know What to Expect?

Here is a very important question.

How can PostgreSQL estimate how many rows will match a query before executing it?

It uses statistics. 🔍

## 10.1 What are database statistics?

Database statistics summarise information about the data.

Examples include:

- Approximate row counts.
- Distinct value estimates.
- Common values.
- Data distribution information.
- Null fractions.
- Histograms and related statistics.

PostgreSQL uses this information to estimate query selectivity and plan costs.

## 10.2 What is selectivity?

Selectivity describes the proportion of rows expected to satisfy a condition.

Suppose a table contains 10,000 students.

A condition matches approximately 1,000 rows.

Estimated selectivity:

\[
S = \frac{1000}{10000}
\]

\[
S = 0.1
\]

Therefore:

\[
S = 10\%
\]

This means approximately 10% of the rows satisfy the condition.

### Another example

Suppose:

```sql
SELECT *
FROM academic.students
WHERE age = 20;
```

If only 2% of rows are expected to have age 20, the planner may estimate a relatively small result set.

An appropriate index may be useful.

But if 90% of rows match the condition, a sequential scan may be more efficient.

## 10.3 How are statistics collected?

PostgreSQL uses `ANALYZE` to collect statistics about table contents.

Example:

```sql
ANALYZE academic.students;
```

PostgreSQL also performs automatic statistics collection through autovacuum-related maintenance processes.

You can inspect basic table statistics through:

```sql
SELECT
    schemaname,
    relname,
    n_live_tup,
    n_dead_tup
FROM pg_stat_user_tables;
```

These values are estimates and monitoring statistics, not guaranteed exact row counts.

## 10.4 What happens when statistics are inaccurate?

Suppose the planner believes that a query will return only ten rows.

But the actual result contains 100,000 rows.

Its estimated plan may perform poorly.

This is one reason query performance investigation must compare estimated and actual execution behaviour.

### 🧠 Remember

The planner does not magically know the future result size.

It estimates using available metadata and statistics.

---

# 🔬 11. Stage Five — Query Execution

The planner has selected an execution plan.

Now PostgreSQL must actually perform the work.

This is the execution stage. ⚙️

## 11.1 What is the executor?

The executor runs the selected plan.

It processes plan nodes and produces rows or performs modifications.

For example, a query plan might conceptually contain:

```text
Seq Scan on students
  Filter: (age >= 20)
```

The executor performs the sequential scan and applies the filter.

## 11.2 Plan nodes

A plan is built from execution nodes.

Each node performs a particular operation.

Some common nodes:

| Plan node | General responsibility |
|---|---|
| Seq Scan | Reads table rows sequentially |
| Index Scan | Uses an index to locate rows |
| Index Only Scan | Uses index data when it can satisfy the query without fetching heap tuples for every row |
| Bitmap Heap Scan | Uses a bitmap of matching tuple locations to access table pages |
| Sort | Orders rows |
| Hash | Builds a hash structure |
| Hash Join | Joins relations using a hash-based strategy |
| Nested Loop | Performs a nested-loop join |
| Merge Join | Joins suitably ordered inputs |
| Aggregate | Computes aggregate results |

We will study these operators in more detail as our query-optimisation learning progresses.

## 11.3 The executor works with plan nodes

Imagine:

```sql
SELECT full_name
FROM academic.students
WHERE age >= 20
ORDER BY full_name;
```

A simplified plan could look like:

```text
              SORT
                |
                v
           SEQ SCAN
                |
                v
             FILTER
                |
                v
             TABLE
```

A more realistic PostgreSQL plan often shows the filter as part of the scan node itself.

The exact plan depends on available indexes, statistics, data, and costs.

---

# 🧠 12. How Does PostgreSQL Retrieve Data From Storage?

The executor may need database pages from storage.

But PostgreSQL does not simply ask the physical disk for each individual row every time.

It works with pages and buffer management. 💾

## 12.1 What is a database page?

A database page is a fixed-size unit used by PostgreSQL for many storage operations.

The default database block size in standard PostgreSQL builds is commonly 8 KB.

This can vary with the way PostgreSQL was built.

A table is stored using relation files organised into pages.

## 12.2 What is a buffer?

A buffer is a memory area used to hold a database page.

PostgreSQL uses shared buffers to cache database pages.

Conceptual model:

```text
            SQL QUERY
                |
                v
          QUERY EXECUTOR
                |
                v
          REQUEST PAGE
                |
                v
          SHARED BUFFERS
                |
          +-----+-----+
          |           |
          v           v
       PAGE HIT    PAGE MISS
          |           |
          v           v
       Use RAM     Read from
                   storage
                      |
                      v
                Load page into
                buffer cache
                      |
                      v
                Continue work
```

This is a simplified cache illustration.

Actual buffer management includes additional details such as buffer replacement, pinning, dirty pages, and concurrency control.

## 12.3 What is a buffer hit?

A buffer hit occurs when PostgreSQL finds the required page in its shared buffer cache.

It can avoid reading that page from the database storage file again.

## 12.4 What is a buffer read?

A buffer read generally means PostgreSQL had to read a page into its shared buffer cache.

The operating system may still serve the read from its own filesystem cache.

Therefore:

**A PostgreSQL buffer read does not necessarily mean a physical disk read occurred.**

This distinction becomes important during performance analysis.

---

# 🧪 13. Your First Query Plan — EXPLAIN

Now we reach one of the most useful commands for database engineers. 🔥

PostgreSQL provides:

```sql
EXPLAIN
```

It displays the execution plan PostgreSQL selects for a statement.

## 13.1 Basic EXPLAIN

Try:

```sql
EXPLAIN
SELECT *
FROM academic.students;
```

You may receive a plan resembling:

```text
Seq Scan on students
  (cost=0.00..10.00 rows=500 width=100)
```

The exact values and plan depend on your data and PostgreSQL version.

Let's decode it.

| Part | Meaning |
|---|---|
| `Seq Scan` | Sequential scan |
| `students` | Relation being scanned |
| `cost=0.00..10.00` | Estimated startup and total cost |
| `rows=500` | Estimated output row count |
| `width=100` | Estimated average output row width in bytes |

These values are estimates.

## 13.2 Startup cost and total cost

The cost format is generally:

```text
cost=startup_cost..total_cost
```

### Startup cost

Estimated cost before the first output row can be produced.

### Total cost

Estimated cost to complete the operation and produce all rows.

These are planner cost units, not milliseconds.

## 13.3 Estimated rows

The `rows` value represents the planner's estimated number of rows emitted by the plan node.

It is not necessarily the total number of rows physically stored in the table.

For a filtered scan, it may represent the estimated number of matching rows.

## 13.4 Width

The `width` value estimates the average output row size in bytes.

It helps PostgreSQL estimate the amount of data flowing through the plan.

---

# ⚡ 14. EXPLAIN ANALYZE — See What Actually Happened

`EXPLAIN` shows the selected plan and estimates.

`EXPLAIN ANALYZE` actually executes the statement and reports measured execution information.

Example:

```sql
EXPLAIN ANALYZE
SELECT *
FROM academic.students
WHERE age >= 20;
```

You may see output resembling:

```text
Seq Scan on students
  (cost=0.00..20.00 rows=100 width=100)
  (actual time=0.010..0.080 rows=120 loops=1)
  Filter: (age >= 20)
  Rows Removed by Filter: 80
Planning Time: 0.120 ms
Execution Time: 0.100 ms
```

**This output is illustrative, not a measured result from your database.**

Let's understand its fields.

| Field | Meaning |
|---|---|
| `actual time` | Measured timing information |
| `actual rows` | Actual rows emitted |
| `loops` | Number of node executions |
| `Rows Removed by Filter` | Rows rejected by the filter |
| `Planning Time` | Time spent planning |
| `Execution Time` | Reported execution time |

### 14.1 Estimated rows vs actual rows

Suppose:

```text
Estimated rows: 100
Actual rows: 120
```

The estimates were reasonably close.

Now imagine:

```text
Estimated rows: 10
Actual rows: 50000
```

This is a much larger estimation difference.

Such differences can be useful clues during performance investigation.

### 14.2 A critical safety warning

`EXPLAIN ANALYZE` executes the statement.

For a `SELECT`, it runs the query and reports its execution.

For an `INSERT`, `UPDATE`, or `DELETE`, it can perform the actual data modification.

For example:

```sql
EXPLAIN ANALYZE
DELETE FROM academic.students;
```

This can delete all rows from the table. 😭

Do not experiment with modifying statements on valuable data.

Use a disposable test database or a carefully designed transaction when appropriate.

---

# 🧪 15. Guided Laboratory — Compare Query Plans

Now let's perform an experiment using our university database.

## Step 1 — Create a larger test table

For a meaningful experiment, create a separate table.

```sql
CREATE TABLE academic.students_lab (
    student_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    age INTEGER NOT NULL,
    city TEXT NOT NULL
);
```

## Step 2 — Generate test data

```sql
INSERT INTO academic.students_lab
    (student_id, full_name, age, city)
SELECT
    n,
    'Student ' || n,
    18 + (n % 10),
    CASE
        WHEN n % 3 = 0 THEN 'Lucknow'
        WHEN n % 3 = 1 THEN 'Delhi'
        ELSE 'Mumbai'
    END
FROM generate_series(1, 100000) AS n;
```

This generates 100,000 sample student records.

The data is synthetic and designed for learning.

## Step 3 — Collect statistics

```sql
ANALYZE academic.students_lab;
```

This updates planner statistics for the table.

## Step 4 — Inspect a query plan

```sql
EXPLAIN
SELECT *
FROM academic.students_lab
WHERE student_id = 50000;
```

Because `student_id` is a primary key, PostgreSQL creates a unique index for it.

The planner may choose an index-based strategy.

The exact choice depends on the environment and estimates.

## Step 5 — Inspect a query returning many rows

```sql
EXPLAIN
SELECT *
FROM academic.students_lab
WHERE age >= 18;
```

Since all generated students have ages from 18 to 27, this query returns every row.

A sequential scan may be a sensible choice.

## Step 6 — Execute and compare

```sql
EXPLAIN ANALYZE
SELECT *
FROM academic.students_lab
WHERE student_id = 50000;
```

Then:

```sql
EXPLAIN ANALYZE
SELECT *
FROM academic.students_lab
WHERE age >= 18;
```

Observe:

- Selected plan nodes.
- Estimated row counts.
- Actual row counts.
- Execution times.
- Buffer activity if you use the next experiment.

Do not expect your execution times to match anyone else's.

Hardware, cache state, operating system, PostgreSQL version, and workload all affect results.

## Step 7 — Inspect buffer information

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM academic.students_lab
WHERE student_id = 50000;
```

The `BUFFERS` option adds information about buffer activity.

This helps investigate whether pages were found in PostgreSQL shared buffers or had to be read into them.

## Step 8 — Clean up

When the experiment is complete:

```sql
DROP TABLE academic.students_lab;
```

Only run this if you are certain you are deleting the disposable laboratory table.

---

# 🧠 16. Query Optimisation — Why the Best SQL Is Not Always the Shortest SQL

Let's compare two queries.

### Query A

```sql
SELECT *
FROM academic.students_lab;
```

### Query B

```sql
SELECT student_id, full_name
FROM academic.students_lab
WHERE student_id = 50000;
```

Query A requests all rows and all columns.

Query B requests one row and only two columns.

Query B can require substantially less data processing.

But the actual performance difference depends on the database, query plan, indexes, and workload.

## 16.1 Avoid unnecessary columns

Instead of:

```sql
SELECT *
FROM academic.students_lab;
```

Prefer:

```sql
SELECT student_id, full_name
FROM academic.students_lab;
```

when those are the only columns required.

This can reduce the amount of data transferred and processed.

It may also enable an index-only scan if the index contains all required information and visibility conditions are satisfied.

## 16.2 Filter rows as required

Instead of retrieving every row and filtering inside application code:

```sql
SELECT *
FROM academic.students_lab;
```

Prefer an appropriate database-side condition:

```sql
SELECT student_id, full_name
FROM academic.students_lab
WHERE age >= 21;
```

This can reduce unnecessary data transfer.

## 16.3 Indexing is not free

Indexes improve some read workloads but introduce costs:

- Additional storage.
- Maintenance during data modifications.
- More work during inserts, updates, and deletes.
- Additional vacuum and maintenance considerations.

An index should exist because it supports an actual workload requirement.

Do not create an index on every column just because indexing sounds professional. 😄

---

# 🔬 17. Advanced Concept Preview — Joins and Plan Selection

We have studied a single-table query.

Real applications frequently retrieve data from multiple related tables.

Suppose we have:

```text
students
    |
    | student_id
    |
attendance
```

We want each student's attendance information.

SQL:

```sql
SELECT
    s.full_name,
    a.attendance_date,
    a.status
FROM academic.students AS s
JOIN academic.attendance AS a
    ON s.student_id = a.student_id;
```

PostgreSQL may consider different join algorithms.

## 17.1 Nested Loop Join

Conceptually:

```text
For each row in table A:
    Find matching rows in table B
```

Useful for certain workloads, especially when one input is small and the other can be accessed efficiently.

## 17.2 Hash Join

Conceptually:

```text
Build hash table from one input
             |
             v
Scan the other input
             |
             v
Find matching hash entries
```

Useful for many equality-join workloads.

## 17.3 Merge Join

Conceptually:

```text
Sorted input A
       +
Sorted input B
       |
       v
Merge matching values
```

Useful when inputs are appropriately ordered or can be sorted efficiently.

### Comparison

| Join strategy | General idea |
|---|---|
| Nested Loop | Compare matching candidates through repeated lookup |
| Hash Join | Build and probe a hash structure |
| Merge Join | Match ordered inputs |

PostgreSQL chooses a strategy based on estimated costs and applicable conditions.

We will study joins, their algorithms, and performance implications in dedicated modules.

---

# ⚠️ 18. Common Query-Processing Mistakes

These mistakes appear frequently in beginner projects and even in production systems.

| Mistake | Why it is wrong | Better approach |
|---|---|---|
| Assuming valid SQL means valid objects | Tables or columns may not exist | Understand semantic analysis |
| Assuming an index is always faster | Index access can cost more | Inspect actual plans |
| Treating planner cost as milliseconds | Cost is an internal estimate | Read actual timing separately |
| Ignoring statistics | Poor estimates can lead to poor plans | Use `ANALYZE` and investigate statistics |
| Using `SELECT *` everywhere | Retrieves unnecessary data | Select required columns |
| Creating excessive indexes | Increases storage and write overhead | Index according to workload |
| Assuming buffer read means physical disk read | OS caching may satisfy the read | Understand both cache layers |
| Treating `EXPLAIN` as execution | Plain `EXPLAIN` does not execute the statement | Use `EXPLAIN ANALYZE` carefully |
| Running `EXPLAIN ANALYZE` on destructive SQL | The statement actually executes | Use disposable data and safe testing |

---

# 🏭 19. Industry Case Study — The Slow University Portal

You have joined a software company maintaining a university management system.

The application has 500,000 student records.

A student opens the dashboard.

The application executes:

```sql
SELECT *
FROM academic.students
WHERE admission_year = 2025;
```

The dashboard takes several seconds to load.

The development team says:

> "Let's create an index on every column. Problem solved!" 😭

Your job is to investigate properly.

## Investigation Stage 1 — Understand the workload

Ask:

- How frequently is this query executed?
- How many rows match the condition?
- How large is the table?
- Which columns does the application actually display?
- Is the query part of a larger transaction?
- Are other queries also slow?

## Investigation Stage 2 — Inspect the execution plan

```sql
EXPLAIN ANALYZE
SELECT *
FROM academic.students
WHERE admission_year = 2025;
```

Investigate:

- Scan type.
- Estimated rows.
- Actual rows.
- Filter conditions.
- Execution time.
- Buffer activity.

## Investigation Stage 3 — Evaluate alternatives

Possible improvements may include:

1. Selecting only required columns.
2. Creating an appropriate index.
3. Improving statistics.
4. Avoiding unnecessary joins.
5. Reducing excessive result sizes.
6. Reviewing application-side pagination.
7. Investigating storage and memory pressure.

## Investigation Stage 4 — Verify the improvement

Do not declare success merely because an index was created.

Compare the original and revised query plans.

Evaluate:

- Execution behaviour.
- Actual elapsed time.
- Buffer activity.
- Write overhead.
- Performance under realistic concurrent load.

### Engineering lesson

Optimisation is a measurement-driven process.

The goal is not to make the SQL look clever.

The goal is to improve the application's actual workload without creating unnecessary costs elsewhere. 🎯

---

# 🧪 20. Independent Laboratory — Query Detective Challenge

You are now the database investigator. 🕵️

Use the `students_lab` table from the guided laboratory, or create your own equivalent test table.

Complete these tasks independently.

### Challenge A — Parsing

Identify which statements have valid SQL grammar:

```sql
SELECT 10 + 20;
```

```sql
SELEC 10 + 20;
```

```sql
SELECT *
FROM academic.students_lab;
```

Explain why grammatical validity and object existence are different.

### Challenge B — Semantic Analysis

Assume the table has these columns:

```text
student_id
full_name
age
city
```

Investigate:

```sql
SELECT unknown_column
FROM academic.students_lab;
```

```sql
SELECT age + 'hello'
FROM academic.students_lab;
```

Explain the type of problem each statement produces.

### Challenge C — Query Planning

Execute:

```sql
EXPLAIN
SELECT *
FROM academic.students_lab
WHERE student_id = 100;
```

Then execute:

```sql
EXPLAIN
SELECT *
FROM academic.students_lab;
```

Compare the selected plans.

### Challenge D — Query Execution

Execute:

```sql
EXPLAIN ANALYZE
SELECT *
FROM academic.students_lab
WHERE city = 'Lucknow';
```

Record:

- Plan node.
- Estimated rows.
- Actual rows.
- Execution time.
- Rows removed by filter, if reported.

### Challenge E — Engineering Reasoning

Answer:

1. Why can sequential scanning be faster than index scanning?
2. Why does PostgreSQL collect statistics?
3. What happens when row estimates are inaccurate?
4. Why should an engineer inspect actual execution behaviour?
5. Why is `EXPLAIN ANALYZE` dangerous with destructive SQL?

---

# 🎓 21. AKTU Examination Preparation

This module builds conceptual understanding that can support DBMS examination questions.

The exact question coverage depends on the applicable AKTU syllabus and examination pattern.

## Short-answer questions

1. Define query processing.
2. What is parsing in DBMS?
3. Define semantic analysis.
4. What is query rewriting?
5. What is a query execution plan?
6. Define query optimisation.
7. What is a sequential scan?
8. What is an index scan?
9. What are database statistics?
10. What is the purpose of `EXPLAIN`?

## Long-answer questions

1. Explain the query-processing steps in a DBMS with a diagram.
2. Explain parsing, semantic analysis, and query rewriting.
3. Explain the role of a query optimiser.
4. Differentiate sequential scan and index scan.
5. Explain cost-based query optimisation.
6. Explain query execution plans.
7. Explain how database statistics help query optimisation.

## Diagram practice

Practise drawing:

- SQL execution pipeline.
- Parse-tree conceptual representation.
- Query rewriting through view expansion.
- Query planner decision process.
- Sequential scan vs index scan.
- Query execution plan.
- Database buffer interaction.

### Examination tip

Use the terms precisely:

- Parsing: grammatical structure.
- Semantic analysis: object and expression validation.
- Rewriting: transformation according to database rules.
- Planning: selection of an execution strategy.
- Execution: running the selected plan.

Do not write that the parser chooses an index.

The planner performs plan selection. 🎯

---

# 🧠 22. GATE Preparation Connection

GATE DBMS preparation benefits from understanding the theoretical principles behind query processing.

| Concept | GATE relevance |
|---|---|
| Relational algebra | Understanding query operations |
| Query optimisation | Comparing equivalent execution strategies |
| Selection and projection | Understanding data reduction |
| Join processing | Understanding alternative join algorithms |
| Indexing | Understanding data retrieval structures |
| Cost estimation | Reasoning about execution efficiency |
| Transactions | Understanding execution within transaction boundaries |

## Important relational algebra connection

Consider:

\[
\sigma_{age \geq 20}(Students)
\]

This means selecting tuples from `Students` where age is at least 20.

Projection:

\[
\pi_{full\_name, age}(Students)
\]

This means retrieving only the `full_name` and `age` attributes.

Combined:

\[
\pi_{full\_name, age}
\left(
\sigma_{age \geq 20}(Students)
\right)
\]

This expresses the same logical idea as:

```sql
SELECT full_name, age
FROM academic.students
WHERE age >= 20;
```

The relational algebra expression describes the logical operation.

The PostgreSQL planner chooses a physical execution strategy to implement it.

### Important distinction

Logical query operations and physical execution operators are not the same thing.

For example:

- Relational selection is a logical operation.
- Sequential scan is a physical access method.

This distinction is valuable for GATE reasoning. 🧠

---

# 🏆 23. Module Mastery Assessment

You have completed the reading portion.

Now verify whether you can explain and demonstrate the concepts independently.

## Level 1 — Understand

You should be able to explain:

- What query processing means.
- What parsing does.
- What semantic analysis checks.
- What query rewriting does.
- What query planning means.
- What query execution means.

## Level 2 — Implement

You should be able to:

- Execute SQL statements.
- Create and query views.
- Run `EXPLAIN`.
- Run `EXPLAIN ANALYZE`.
- Create an index.
- Run `ANALYZE`.
- Inspect a basic query plan.

## Level 3 — Investigate

You should be able to:

- Identify a sequential scan.
- Identify an index scan.
- Compare estimated and actual rows.
- Interpret startup and total cost.
- Explain why an index may not be selected.
- Investigate a slow query using evidence.

## Evidence checklist

| Evidence | Complete |
|---|---|
| Explained SQL parsing | ☐ |
| Identified a syntax error | ☐ |
| Explained semantic analysis | ☐ |
| Demonstrated a missing-table error | ☐ |
| Explained query rewriting | ☐ |
| Created and queried a view | ☐ |
| Explained query planning | ☐ |
| Compared scan strategies | ☐ |
| Executed `EXPLAIN` | ☐ |
| Executed `EXPLAIN ANALYZE` safely | ☐ |
| Collected table statistics | ☐ |
| Compared estimated and actual rows | ☐ |
| Explained buffer activity | ☐ |
| Investigated a query plan independently | ☐ |

---

# 🧭 24. The Complete Mental Model

Let's connect everything into one picture. 🧠

```text
                 APPLICATION / CLIENT
                          |
                          v
                    SQL STATEMENT
                          |
                          v
                    1. PARSER
                          |
                   Valid grammar?
                          |
                          v
                 2. SEMANTIC ANALYSIS
                          |
             Resolve tables, columns,
               types and permissions
                          |
                          v
                   3. REWRITER
                          |
             Apply applicable rules
                and view expansion
                          |
                          v
                   4. PLANNER
                          |
              Estimate alternative plans
                          |
              +-----------+-----------+
              |           |           |
              v           v           v
          Seq Scan    Index Scan    Join Plan
              |           |           |
              +-----------+-----------+
                          |
                          v
                    CHOSEN PLAN
                          |
                          v
                    5. EXECUTOR
                          |
                          v
                  BUFFER / STORAGE
                          |
                          v
                    QUERY RESULT
                          |
                          v
                       CLIENT
```

### Five questions to remember

| Stage | Main question |
|---|---|
| Parsing | Is the SQL grammatically valid? |
| Semantic analysis | Does it make sense in this database? |
| Rewriting | Do database rules transform the query? |
| Planning | Which execution strategy should be used? |
| Execution | How is the selected plan actually performed? |

---

# 🔗 25. Connection to the Next Module

We now understand how PostgreSQL processes a query from SQL text to execution. 🚀

But one major question remains.

**How does PostgreSQL decide whether two different SQL statements are logically equivalent, and how can a query be transformed without changing its result?**

For example, consider:

```sql
SELECT full_name
FROM academic.students
WHERE age >= 20
  AND city = 'Lucknow';
```

Could PostgreSQL apply the filtering conditions in a different order?

Can it reduce unnecessary intermediate results?

How do relational algebra laws help database optimisers?

When are transformations safe?

These questions lead us toward relational algebra, logical query optimisation, and query equivalence.

## Next module

**PostgreSQL L1 — Module 06: Relational Algebra, Query Equivalence, Logical Optimisation and Query Transformation**

Planned concepts:

1. Relational algebra revision.
2. Selection and projection.
3. Cartesian product and joins.
4. Set operations.
5. Relational algebra expression trees.
6. Query equivalence.
7. Selection pushdown.
8. Projection pushdown.
9. Join reordering.
10. Logical vs physical optimisation.
11. Query transformation examples.
12. Practical PostgreSQL experiments.

---

# ❤️ Final Note — Think Like the Database

A beginner sees:

```sql
SELECT *
FROM students;
```

A database engineer asks:

- How is this statement parsed?
- Which relation is being accessed?
- Which permissions are required?
- What plan has PostgreSQL selected?
- How many rows are expected?
- How many rows were actually produced?
- Which pages were accessed?
- Is the selected plan appropriate for the workload?

That change in thinking is the beginning of database engineering. 🧠

And remember: creating an index on every column is not optimisation; sometimes it's just giving PostgreSQL more homework. 😭😂

**Module 05 is complete when you can inspect a real query plan, explain its operations, and defend your conclusions with evidence.** 🏆
