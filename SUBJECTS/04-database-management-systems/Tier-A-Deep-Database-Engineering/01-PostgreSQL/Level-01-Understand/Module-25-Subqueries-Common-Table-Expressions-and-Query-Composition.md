# PostgreSQL L1 — Module 25: Subqueries, Common Table Expressions (CTEs) and Query Composition 🧩

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 24 — SQL Aggregation, GROUP BY, HAVING and Analytical Query Engineering  
> **Next Module:** Module 26 — SQL Set Operations, UNION, INTERSECT, EXCEPT and Result Composition

---

# 🎯 1. Mission Briefing — When One Query Needs Another Query

Imagine you are developing a university management system. 🏫

The university database contains thousands of students and their examination marks. 🎓

The examination department asks:

> Find all students whose marks are greater than the average marks of all students. 📊

Let's understand the problem.

Suppose the marks are:

```text
Aman    85
Riya    92
Arjun   76
Neha    88
Kabir   65
```

First, calculate the average:

```text
Average = (85 + 92 + 76 + 88 + 65) / 5

        = 406 / 5

        = 81.2
```

Now compare each student's marks with 81.2.

```text
Aman    85   > 81.2   QUALIFIED
Riya    92   > 81.2   QUALIFIED
Arjun   76   < 81.2   NOT QUALIFIED
Neha    88   > 81.2   QUALIFIED
Kabir   65   < 81.2   NOT QUALIFIED
```

The final result contains Aman, Riya and Neha.

Notice that the problem contains two logical operations:

1. Calculate the average marks.
2. Find students whose marks exceed that average.

Can SQL perform both operations in one statement?

**Yes, using a subquery.** 🧠

## 1.1 What Will You Learn?

By the end of this module, you should understand:

1. What a subquery is.
2. Why nested queries are useful.
3. Scalar subqueries.
4. Single-row and multiple-row subqueries.
5. Subqueries in SELECT.
6. Subqueries in FROM.
7. Subqueries in WHERE.
8. IN and NOT IN.
9. EXISTS and NOT EXISTS.
10. ANY and ALL.
11. Correlated subqueries.
12. Derived tables.
13. Common Table Expressions.
14. Recursive CTEs.
15. Materialized CTE behaviour.
16. CTE column naming.
17. Subqueries vs JOINs.
18. CTEs vs subqueries.
19. Query composition.
20. PostgreSQL execution and optimization considerations.

---

# 🌉 2. Knowledge Bridge — What Have We Already Learned?

Let's connect our previous modules before introducing new concepts. 🔗

| Previous module | What we learned | Connection to this module |
|---|---|---|
| Module 05 | SQL execution pipeline | Understand how nested queries are planned |
| Module 06 | Relational algebra | Understand relational query composition |
| Module 09 | Constraints and relationships | Understand data relationships |
| Module 13 | Transactions and isolation | Understand visibility across query operations |
| Module 19 | Views | Understand reusable query definitions |
| Module 20 | Schema evolution | Understand changing database structures |
| Module 21 | SELECT processing | Build nested SELECT statements |
| Module 22 | Predicates and filtering | Use query results in conditions |
| Module 23 | JOINs | Compare joins with subqueries |
| Module 24 | Aggregation and GROUP BY | Use aggregate results inside other queries |

### The Knowledge Progression

```text
SELECT
   |
   v
FILTER
   |
   v
JOIN
   |
   v
AGGREGATE
   |
   v
SUBQUERY
   |
   v
CTE
   |
   v
COMPLEX QUERY COMPOSITION
```

**The main idea is simple: we are learning to build bigger queries from smaller logical pieces.** 🧩

---

# 🧠 3. What Is a Subquery?

A subquery is a SQL query written inside another SQL statement. 🔍

It is also called a nested query.

Imagine one query asking another query for information.

```text
          OUTER QUERY
               |
               |
        Needs some value
               |
               v
          SUBQUERY
               |
               v
        Calculates result
               |
               v
        Returns result
               |
               v
          OUTER QUERY
               |
               v
          FINAL OUTPUT
```

### Simple Example

```sql
SELECT student_name, marks
FROM examination_results
WHERE marks > (
    SELECT AVG(marks)
    FROM examination_results
);
```

Let's understand it.

### Inner Query

```sql
SELECT AVG(marks)
FROM examination_results;
```

It calculates the average marks.

### Outer Query

```sql
SELECT student_name, marks
FROM examination_results
WHERE marks > (...);
```

It selects students whose marks exceed the calculated average.

### Combined Query

The complete statement is:

```sql
SELECT student_name, marks
FROM examination_results
WHERE marks > (
    SELECT AVG(marks)
    FROM examination_results
);
```

The inner query provides a value that the outer query uses.

---

# 🏗️ 4. Prepare Our Practice Database

We will use a university examination system throughout this module. 🎓

Create a schema:

```sql
CREATE SCHEMA IF NOT EXISTS query_composition_lab;
```

Create departments:

```sql
CREATE TABLE query_composition_lab.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

Insert departments:

```sql
INSERT INTO query_composition_lab.departments
VALUES
    (10, 'Computer Science'),
    (20, 'Information Technology'),
    (30, 'Electronics'),
    (40, 'Mechanical');
```

Create students:

```sql
CREATE TABLE query_composition_lab.students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    department_id INTEGER,
    age INTEGER
);
```

Insert students:

```sql
INSERT INTO query_composition_lab.students
VALUES
    (101, 'Aman', 10, 20),
    (102, 'Riya', 20, 21),
    (103, 'Arjun', 10, 19),
    (104, 'Neha', 30, 22),
    (105, 'Kabir', 20, 20),
    (106, 'Sara', 10, 21),
    (107, 'Aarav', 10, 19),
    (108, 'Ananya', 20, 20),
    (109, 'Ishita', 30, 21);
```

Create examination results:

```sql
CREATE TABLE query_composition_lab.results (
    result_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    subject_name TEXT NOT NULL,
    marks NUMERIC(5,2)
);
```

Insert results:

```sql
INSERT INTO query_composition_lab.results
VALUES
    (1, 101, 'DBMS', 85),
    (2, 102, 'DBMS', 92),
    (3, 103, 'DBMS', 76),
    (4, 104, 'DBMS', 90),
    (5, 105, 'DBMS', 65),
    (6, 106, 'DBMS', 95),
    (7, 107, 'DBMS', 72),
    (8, 108, 'DBMS', 89),
    (9, 109, 'DBMS', 80);
```

Now we have nine students and their DBMS marks. 📚

---

# 🔢 5. Scalar Subqueries — A Query That Returns One Value

A scalar subquery returns exactly one column and at most one row. 🎯

Its result can be used wherever a single value is expected.

Imagine asking:

> Find students who scored more than 85 marks.

We could write:

```sql
SELECT student_name, marks
FROM query_composition_lab.students AS s
JOIN query_composition_lab.results AS r
    ON s.student_id = r.student_id
WHERE r.marks > 85;
```

But suppose the threshold is calculated dynamically.

We can use a scalar subquery.

```sql
SELECT
    student_name,
    marks
FROM (
    SELECT
        s.student_name,
        r.marks
    FROM query_composition_lab.students AS s
    JOIN query_composition_lab.results AS r
        ON s.student_id = r.student_id
) AS student_marks
WHERE marks > (
    SELECT AVG(marks)
    FROM query_composition_lab.results
);
```

This example contains a scalar subquery.

## 5.1 Visualize Scalar Subqueries

Imagine a calculator.

```text
        INNER QUERY
             |
             v
       AVG(marks)
             |
             v
         82.67
             |
             v
       OUTER QUERY
             |
             v
       marks > 82.67
             |
             v
        FINAL ROWS
```

The value is calculated by PostgreSQL and supplied to the outer query.

## 5.2 What If a Scalar Subquery Returns Multiple Rows?

Consider:

```sql
SELECT *
FROM query_composition_lab.students
WHERE department_id = (
    SELECT department_id
    FROM query_composition_lab.students
);
```

The inner query returns multiple rows.

But the equality operator expects one scalar value on its right side.

PostgreSQL raises an error because the scalar subquery returned more than one row.

### Important Rules

| Scalar subquery result | Behaviour |
|---|---|
| One row, one column | Returns that value |
| Zero rows | Evaluates to NULL |
| More than one row | Error |
| More than one column | Error |

**Remember: scalar means one value, not a collection of values.** 🎯

---

# 📦 6. Subqueries in WHERE

The WHERE clause is one of the most common locations for subqueries.

Example:

```sql
SELECT
    student_id,
    student_name,
    department_id
FROM query_composition_lab.students
WHERE department_id = (
    SELECT department_id
    FROM query_composition_lab.departments
    WHERE department_name = 'Computer Science'
);
```

The inner query identifies the department ID.

The outer query finds students belonging to that department.

### Visual Model

```text
       DEPARTMENTS TABLE
               |
               v
     Find Computer Science
               |
               v
       department_id = 10
               |
               v
        STUDENTS TABLE
               |
               v
       Find department_id 10
               |
               v
        MATCHING STUDENTS
```

This is useful when a filtering value must be obtained from another relation.

---

# 🧺 7. IN — Matching Against Multiple Values

What if a subquery returns multiple department IDs?

Suppose you want students belonging to departments located in a particular region.

You need a way to compare a value against a collection of values.

Use IN.

```sql
SELECT *
FROM query_composition_lab.students
WHERE department_id IN (
    SELECT department_id
    FROM query_composition_lab.departments
    WHERE department_name IN (
        'Computer Science',
        'Information Technology'
    )
);
```

IN checks whether a value matches at least one value in the supplied set.

## 7.1 Simple IN Example

```sql
SELECT *
FROM query_composition_lab.students
WHERE department_id IN (10, 20);
```

This is equivalent to the basic condition:

```sql
WHERE department_id = 10
   OR department_id = 20;
```

## 7.2 Visualize IN

```text
          VALUE = 10
               |
               v
       CHECK COLLECTION
               |
       +-------+-------+
       |       |       |
       v       v       v
      10      20      30
       |
       v
      MATCH
```

## 7.3 NOT IN

NOT IN checks whether a value does not match any value in the supplied set.

```sql
SELECT *
FROM query_composition_lab.students
WHERE department_id NOT IN (10, 20);
```

This selects rows whose department IDs are neither 10 nor 20, subject to SQL NULL semantics.

### Important NULL Trap ⚠️

Consider:

```sql
SELECT *
FROM query_composition_lab.students
WHERE department_id NOT IN (
    SELECT department_id
    FROM some_table
);
```

If the subquery returns even one NULL, the NOT IN condition can evaluate to UNKNOWN for values that otherwise appear unmatched.

As a result, expected rows may disappear.

For anti-join requirements, `NOT EXISTS` is often a safer expression.

We will understand it shortly.

---

# 🔍 8. EXISTS — Checking Whether a Matching Row Exists

Sometimes you do not need the actual values from another table.

You only need to know whether a matching row exists.

Example:

> Find students who have at least one examination result.

Use EXISTS.

```sql
SELECT
    s.student_id,
    s.student_name
FROM query_composition_lab.students AS s
WHERE EXISTS (
    SELECT 1
    FROM query_composition_lab.results AS r
    WHERE r.student_id = s.student_id
);
```

Let's understand the logic.

For each student, PostgreSQL evaluates whether the subquery can find a matching result row.

If a matching row exists, EXISTS is TRUE.

If no matching row exists, EXISTS is FALSE.

## 8.1 Why SELECT 1?

Inside EXISTS, the important question is whether a row exists.

The actual selected value is irrelevant.

These are logically equivalent for EXISTS purposes:

```sql
EXISTS (
    SELECT 1
    FROM some_table
    WHERE condition
)
```

```sql
EXISTS (
    SELECT *
    FROM some_table
    WHERE condition
)
```

`SELECT 1` communicates the intention clearly.

It does not mean PostgreSQL must retrieve only one physical column from the table.

## 8.2 Visualize EXISTS

```text
             STUDENT
                |
                v
       SEARCH RESULT TABLE
                |
          +-----+-----+
          |           |
          v           v
      ROW FOUND    NO ROW FOUND
          |           |
          v           v
       EXISTS      NOT EXISTS
        TRUE          FALSE
          |           |
          v           v
       INCLUDE      EXCLUDE
```

---

# 🚫 9. NOT EXISTS — Finding Missing Relationships

Now reverse the requirement.

> Find students who have no examination result.

Use NOT EXISTS.

```sql
SELECT
    s.student_id,
    s.student_name
FROM query_composition_lab.students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM query_composition_lab.results AS r
    WHERE r.student_id = s.student_id
);
```

The query returns students for whom no matching result row exists.

Our sample dataset currently has a result for every student.

Therefore, this query returns no rows.

Let's insert a student without a result:

```sql
INSERT INTO query_composition_lab.students
VALUES
    (110, 'Dev', 40, 20);
```

Now execute the NOT EXISTS query again.

Dev appears because no result record references student ID 110.

## 9.1 EXISTS vs NOT EXISTS

| EXISTS | NOT EXISTS |
|---|---|
| Checks whether a matching row exists | Checks whether no matching row exists |
| TRUE when a row is found | TRUE when no row is found |
| Useful for semi-join logic | Useful for anti-join logic |
| Does not require returning matching child rows | Does not require returning matching child rows |

### Important Engineering Insight

EXISTS is not simply a slower or faster replacement for IN.

PostgreSQL may transform suitable queries into semi-join or anti-join execution strategies.

The best formulation depends on the logical requirement, data distribution and query plan.

---

# 🔄 10. Correlated Subqueries — Inner Queries That Depend on Outer Rows

Now we reach one of the most important concepts in this module.

A correlated subquery refers to a column from the outer query.

Imagine the university asks:

> Find students whose marks are greater than the average marks of their own department.

Notice the phrase:

**Their own department.**

We cannot calculate one global average for everyone.

We need a separate department average for each student's department.

This is a correlated subquery.

```sql
SELECT
    s.student_id,
    s.student_name,
    s.department_id,
    r.marks
FROM query_composition_lab.students AS s
JOIN query_composition_lab.results AS r
    ON s.student_id = r.student_id
WHERE r.marks > (
    SELECT AVG(r2.marks)
    FROM query_composition_lab.students AS s2
    JOIN query_composition_lab.results AS r2
        ON s2.student_id = r2.student_id
    WHERE s2.department_id = s.department_id
);
```

Let's inspect the important condition:

```sql
WHERE s2.department_id = s.department_id
```

Here:

- `s2` belongs to the inner query.
- `s` belongs to the outer query.

The inner query uses the department ID of the current outer student.

That is correlation.

## 10.1 Visualize Correlated Subqueries

Imagine the outer query visits students one by one.

```text
          OUTER QUERY
               |
               v
          STUDENT AMAN
               |
               v
       department_id = 10
               |
               v
        INNER QUERY
               |
               v
       CALCULATE AVG FOR 10
               |
               v
       COMPARE AMAN'S MARKS
               |
               v
          NEXT STUDENT
               |
               v
          STUDENT RIYA
               |
               v
       department_id = 20
               |
               v
        INNER QUERY
               |
               v
       CALCULATE AVG FOR 20
```

This is a conceptual explanation of correlation.

It does not guarantee that PostgreSQL physically executes the inner query from scratch once per outer row.

The optimizer may transform the query into another equivalent execution strategy.

## 10.2 Correlated vs Non-Correlated Subquery

| Non-correlated subquery | Correlated subquery |
|---|---|
| Does not reference the outer query | References outer query columns |
| Logically independent of outer rows | Depends on outer-row values |
| Can produce a shared result | Result is logically associated with each relevant outer row |
| Example: global average | Example: department-specific average |

### Memory Rule

**Non-correlated = Inner query works independently.**

**Correlated = Inner query refers to the current outer-row context.** 🧠

---

# 📊 11. ANY and SOME — Compare Against At Least One Value

Sometimes you want to compare a value against a collection of values.

SQL provides ANY.

SOME is a synonym for ANY.

Example:

```sql
SELECT *
FROM query_composition_lab.results
WHERE marks > ANY (
    SELECT marks
    FROM query_composition_lab.results
    WHERE subject_name = 'DBMS'
);
```

This asks whether the outer marks value is greater than at least one value returned by the subquery.

### Visual Model

Suppose the comparison set is:

```text
70, 80, 90
```

For:

```text
marks > ANY (70, 80, 90)
```

The condition is TRUE if the mark is greater than at least one of those values.

For example:

```text
85 > 70   TRUE
85 > 80   TRUE
85 > 90   FALSE
```

At least one comparison is TRUE.

Therefore, the overall condition is TRUE.

## 11.1 ANY Truth Intuition

| Comparisons | ANY result |
|---|---|
| At least one TRUE | TRUE |
| All FALSE | FALSE |
| No TRUE and at least one UNKNOWN | UNKNOWN |

An empty comparison set makes `ANY` FALSE.

NULL values can affect the result through SQL three-valued logic.

---

# 🧱 12. ALL — Compare Against Every Value

ALL is the opposite kind of requirement.

Example:

```sql
SELECT *
FROM query_composition_lab.results
WHERE marks > ALL (
    SELECT marks
    FROM query_composition_lab.results
    WHERE subject_name = 'DBMS'
);
```

This asks whether the outer marks value is greater than every value returned by the subquery.

Suppose the comparison set is:

```text
70, 80, 90
```

For:

```text
marks > ALL (70, 80, 90)
```

A mark of 95 satisfies all three comparisons.

A mark of 85 does not satisfy the comparison against 90.

## 12.1 ANY vs ALL

| ANY | ALL |
|---|---|
| At least one comparison must be TRUE | Every comparison must be TRUE |
| Similar to OR across comparisons | Similar to AND across comparisons |
| Empty set produces FALSE | Empty set produces TRUE |

The empty-set behaviour is important and follows the logic of existential and universal quantification.

---

# 🧩 13. Subqueries in SELECT

Subqueries can also appear in the SELECT list.

Imagine you want every student alongside the total number of students in their department.

```sql
SELECT
    s.student_name,
    s.department_id,
    (
        SELECT COUNT(*)
        FROM query_composition_lab.students AS s2
        WHERE s2.department_id = s.department_id
    ) AS department_student_count
FROM query_composition_lab.students AS s;
```

The subquery calculates a count for the department associated with each outer student.

The result might look like:

| student_name | department_id | department_student_count |
|---|---:|---:|
| Aman | 10 | 4 |
| Riya | 20 | 3 |
| Arjun | 10 | 4 |
| Neha | 30 | 2 |

The exact counts depend on the current sample data.

This is a correlated scalar subquery in the SELECT list.

### Important

A scalar subquery in SELECT must return at most one row and one column.

If it returns multiple rows, PostgreSQL raises an error.

---

# 📦 14. Subqueries in FROM — Derived Tables

A subquery can appear inside FROM.

Such a subquery is commonly called a derived table.

Imagine you first want to calculate average marks per student.

Then you want to retrieve students whose average is above 80.

```sql
SELECT *
FROM (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
) AS student_averages
WHERE average_marks > 80;
```

The inner query creates an intermediate relation.

The outer query reads that relation.

## 14.1 Visualize a Derived Table

```text
         ORIGINAL TABLE
                |
                v
         INNER SUBQUERY
                |
                v
       INTERMEDIATE RESULT
                |
                v
          OUTER QUERY
                |
                v
           FINAL RESULT
```

The alias is required for a derived table in PostgreSQL.

In this example:

```sql
AS student_averages
```

names the derived relation.

### Important Concept

A derived table is a query result used as a relation in the outer query.

It is not automatically a permanently stored table.

---

# 🧠 15. Common Table Expressions — CTEs

Subqueries are useful, but deeply nested SQL can become difficult to read.

Imagine a query with five nested levels.

```text
QUERY
  |
  +-- SUBQUERY
        |
        +-- SUBQUERY
              |
              +-- SUBQUERY
                    |
                    +-- SUBQUERY
```

Reading and debugging such SQL can become frustrating.

SQL provides another way to structure complex queries: **Common Table Expressions**.

A CTE is a named temporary result defined using the WITH clause and referenced by the main query.

### Basic Syntax

```sql
WITH cte_name AS (
    SELECT ...
)
SELECT *
FROM cte_name;
```

## 15.1 First CTE Example

```sql
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
SELECT *
FROM student_averages
WHERE average_marks > 80;
```

Let's understand the structure.

### Step 1 — Define the CTE

```sql
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
```

This defines a named query result.

### Step 2 — Use the CTE

```sql
SELECT *
FROM student_averages
WHERE average_marks > 80;
```

The main query uses the named result.

## 15.2 Visualize a CTE

Think of a CTE as a labelled workstation in a factory. 🏭

```text
           RAW RESULTS
                |
                v
        +----------------+
        | student_averages|
        |     CTE        |
        +----------------+
                |
                v
       CALCULATE AVERAGES
                |
                v
         NAMED RESULT
                |
                v
          MAIN QUERY
                |
                v
         FILTER > 80
                |
                v
          FINAL OUTPUT
```

The name gives the intermediate logic a meaningful identity.

### Important

A normal CTE is scoped to the SQL statement in which it is defined.

It is not a permanent database table.

It is also not automatically a physical temporary table.

---

# 🧱 16. Multiple CTEs — Divide a Complex Query Into Steps

Now imagine a report that requires:

1. Average marks per student.
2. Department information.
3. Department-level average.
4. Students scoring above their department average.

We can split the problem into named steps.

```sql
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
),
department_averages AS (
    SELECT
        s.department_id,
        AVG(sa.average_marks) AS department_average
    FROM query_composition_lab.students AS s
    JOIN student_averages AS sa
        ON s.student_id = sa.student_id
    GROUP BY s.department_id
)
SELECT
    s.student_name,
    s.department_id,
    sa.average_marks,
    da.department_average
FROM query_composition_lab.students AS s
JOIN student_averages AS sa
    ON s.student_id = sa.student_id
JOIN department_averages AS da
    ON s.department_id = da.department_id
WHERE sa.average_marks > da.department_average;
```

This query uses two CTEs.

### Visualize the Query Pipeline

```text
              RESULTS
                 |
                 v
          STUDENT AVERAGES
                 |
                 v
        +-------------------+
        | student_averages  |
        +-------------------+
                 |
                 v
       DEPARTMENT AVERAGES
                 |
                 v
        +-------------------+
        | department_averages|
        +-------------------+
                 |
                 v
            MAIN QUERY
                 |
                 v
        COMPARE STUDENT AVG
        WITH DEPARTMENT AVG
                 |
                 v
            FINAL RESULT
```

### Engineering Benefit

CTEs can improve:

- Readability.
- Query decomposition.
- Debugging.
- Naming of intermediate results.
- Maintenance of complex SQL.

But using more CTEs does not automatically make a query faster.

Readability and execution performance are separate concerns.

---

# ⚙️ 17. CTE Materialization and Optimization

This is where we move from SQL syntax into PostgreSQL engineering. 🔬

A common misconception is:

> Every CTE is always calculated, stored in memory and then read by the main query.

That is not universally true.

PostgreSQL can inline suitable non-recursive CTEs into the surrounding query.

Inlining allows the planner to optimize the combined query.

## 17.1 MATERIALIZED

You can explicitly request CTE materialization:

```sql
WITH student_averages AS MATERIALIZED (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
SELECT *
FROM student_averages
WHERE average_marks > 80;
```

MATERIALIZED directs PostgreSQL to calculate the CTE separately as a materialized intermediate result for that statement.

This can act as an optimization boundary.

It may be useful when:

- A result is referenced multiple times.
- You deliberately want to prevent inlining.
- You want to control an optimization boundary after investigation.

But materialization can also prevent useful optimizations.

## 17.2 NOT MATERIALIZED

```sql
WITH student_averages AS NOT MATERIALIZED (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
SELECT *
FROM student_averages
WHERE average_marks > 80;
```

NOT MATERIALIZED requests that PostgreSQL treat the CTE like an inline subquery where supported.

This allows the planner to optimize it together with the surrounding query.

## 17.3 Default Behaviour

For eligible non-recursive, side-effect-free CTEs, PostgreSQL can inline a CTE when it is referenced once.

A multiply referenced CTE is normally materialized by default.

The exact decision is subject to PostgreSQL's rules and the specified materialization option.

### Comparison

| Feature | MATERIALIZED | NOT MATERIALIZED |
|---|---|---|
| Main behaviour | Separate intermediate result | Allows folding into surrounding query |
| Optimization boundary | Yes | Generally no |
| Potential advantage | Avoid repeated computation | Enables broader optimization |
| Potential disadvantage | May prevent predicate pushdown | May duplicate work when referenced repeatedly |

### Engineering Rule

Do not add MATERIALIZED or NOT MATERIALIZED randomly.

Compare execution plans and actual workload behaviour before making the decision.

---

# 🔁 18. Recursive CTEs — Queries That Build Hierarchies

Now let's learn something interesting.

Imagine a university has an employee hierarchy.

```text
                 DIRECTOR
                    |
             +------+------+
             |             |
          MANAGER A      MANAGER B
             |             |
          +--+--+          |
          |     |          |
       EMP A  EMP B      EMP C
```

The database stores each employee's manager ID.

But how do we retrieve the complete hierarchy?

A normal JOIN can connect a fixed number of levels.

What if the hierarchy has an unknown number of levels?

We need recursion.

PostgreSQL supports recursive CTEs using:

```sql
WITH RECURSIVE
```

## 18.1 What Is Recursion?

Recursion means solving a problem by repeatedly applying a rule to previously obtained results until a stopping condition is reached.

Think of climbing a staircase.

```text
STEP 1
  |
  v
STEP 2
  |
  v
STEP 3
  |
  v
STEP 4
  |
  v
STOP
```

Each step depends on the previous step.

A recursive CTE uses a similar idea.

## 18.2 Recursive CTE Structure

A recursive CTE contains:

1. An anchor member.
2. A recursive member.
3. A termination condition or a condition that eventually produces no further rows.

General structure:

```sql
WITH RECURSIVE cte_name AS (
    -- Anchor member
    SELECT ...

    UNION ALL

    -- Recursive member
    SELECT ...
    FROM some_table
    JOIN cte_name
        ON ...
)
SELECT *
FROM cte_name;
```

### Anchor Member

The anchor query establishes the initial rows.

### Recursive Member

The recursive query uses the previous working result to discover additional rows.

### Termination

Recursion stops when the recursive member produces no new rows.

PostgreSQL evaluates recursive CTEs iteratively using working and intermediate result sets.

---

# 🌳 19. Practical Recursive CTE — Employee Hierarchy

Create an employee table:

```sql
CREATE TABLE query_composition_lab.employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    manager_id INTEGER
);
```

Insert data:

```sql
INSERT INTO query_composition_lab.employees
VALUES
    (1, 'Director', NULL),
    (2, 'Manager A', 1),
    (3, 'Manager B', 1),
    (4, 'Employee A', 2),
    (5, 'Employee B', 2),
    (6, 'Employee C', 3),
    (7, 'Intern A', 4);
```

Now retrieve the hierarchy beginning with the Director.

```sql
WITH RECURSIVE employee_hierarchy AS (
    SELECT
        employee_id,
        employee_name,
        manager_id,
        1 AS hierarchy_level
    FROM query_composition_lab.employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.employee_name,
        e.manager_id,
        eh.hierarchy_level + 1
    FROM query_composition_lab.employees AS e
    JOIN employee_hierarchy AS eh
        ON e.manager_id = eh.employee_id
)
SELECT *
FROM employee_hierarchy
ORDER BY hierarchy_level, employee_id;
```

## 19.1 How Does It Work?

### Initial Step

The anchor member finds the Director.

```text
Director
Level 1
```

### First Recursive Step

It finds employees whose manager is the Director.

```text
Manager A
Manager B
Level 2
```

### Second Recursive Step

It finds employees whose manager is Manager A or Manager B.

```text
Employee A
Employee B
Employee C
Level 3
```

### Third Recursive Step

It finds employees reporting to Employee A.

```text
Intern A
Level 4
```

### Final Step

No additional matching employees exist.

The recursion terminates.

## 19.2 Visualize the Execution

```text
ANCHOR
  |
  v
DIRECTOR
  |
  v
MANAGERS
  |
  v
EMPLOYEES
  |
  v
INTERN
  |
  v
NO MORE MATCHES
  |
  v
STOP
```

The recursive CTE discovers the hierarchy level by level.

---

# 🛡️ 20. Recursive CTEs and Cycle Protection

Real databases can contain incorrect hierarchical relationships.

Imagine:

```text
Employee A -> Manager B
Manager B  -> Employee A
```

This creates a cycle.

A recursive query that follows such relationships may continue revisiting records.

PostgreSQL supports cycle detection syntax in recursive CTEs.

Example:

```sql
WITH RECURSIVE employee_hierarchy AS (
    SELECT
        employee_id,
        employee_name,
        manager_id
    FROM query_composition_lab.employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.employee_name,
        e.manager_id
    FROM query_composition_lab.employees AS e
    JOIN employee_hierarchy AS eh
        ON e.manager_id = eh.employee_id
)
CYCLE employee_id SET is_cycle USING cycle_path
SELECT *
FROM employee_hierarchy;
```

The CYCLE clause tracks repeated values of the specified cycle key.

It marks cycle rows using the configured indicator and path columns.

### Important Engineering Principle

Hierarchical queries must account for:

- Cycles.
- Maximum depth.
- Missing parent records.
- Multiple roots.
- Duplicate paths.
- Incorrect relationships.

Never assume real-world hierarchical data is perfectly clean.

---

# 🧮 21. Recursive CTE Example — Generate Numbers

Recursive CTEs are not limited to employee hierarchies.

They can generate sequences.

Example:

```sql
WITH RECURSIVE number_series AS (
    SELECT 1 AS number

    UNION ALL

    SELECT number + 1
    FROM number_series
    WHERE number < 10
)
SELECT *
FROM number_series;
```

Result:

```text
1
2
3
4
5
6
7
8
9
10
```

### Execution

```text
1
 |
 v
2
 |
 v
3
 |
 v
...
 |
 v
10
 |
 v
Condition fails
 |
 v
STOP
```

PostgreSQL also provides `generate_series()` for ordinary sequence generation.

For simple numeric or date sequences, `generate_series()` is often more appropriate than writing a recursive CTE.

---

# 🧠 22. Subquery vs JOIN — Which One Should You Use?

This is a common engineering question.

Imagine you want students and their department names.

You could use JOIN:

```sql
SELECT
    s.student_name,
    d.department_name
FROM query_composition_lab.students AS s
JOIN query_composition_lab.departments AS d
    ON s.department_id = d.department_id;
```

Or a scalar subquery:

```sql
SELECT
    s.student_name,
    (
        SELECT d.department_name
        FROM query_composition_lab.departments AS d
        WHERE d.department_id = s.department_id
    ) AS department_name
FROM query_composition_lab.students AS s;
```

Both can express similar requirements when the relationship guarantees at most one matching department.

## 22.1 Comparison

| JOIN | Subquery |
|---|---|
| Combines relations | Uses another query's result |
| Useful for retrieving related columns | Useful for scalar values, membership and existence tests |
| Makes multi-table relationships explicit | Can isolate a calculation or condition |
| Can multiply rows in one-to-many relationships | Scalar subqueries require at most one result row |
| Can use several join algorithms | May be transformed into joins or other plan operations |

### Important

There is no universal rule that JOIN is always faster than a subquery.

PostgreSQL can transform many logically equivalent formulations into similar execution plans.

Choose based on:

- Correctness.
- Cardinality.
- Readability.
- NULL semantics.
- Execution plan.
- Actual workload.

---

# 🧩 23. CTE vs Subquery — Which Is Better?

Consider a derived table:

```sql
SELECT *
FROM (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
) AS student_averages
WHERE average_marks > 80;
```

Now the CTE version:

```sql
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
SELECT *
FROM student_averages
WHERE average_marks > 80;
```

Both express the same basic logic.

### Comparison

| Feature | Subquery | CTE |
|---|---|---|
| Definition | Nested SELECT | Named query using WITH |
| Readability | Can become difficult when deeply nested | Often clearer for multi-step logic |
| Reuse | Usually requires repeating the expression or restructuring | Can be referenced multiple times in the statement |
| Recursion | Not directly supported as a recursive subquery construct | Supports WITH RECURSIVE |
| Materialization control | Planner-dependent | PostgreSQL provides MATERIALIZED and NOT MATERIALIZED |
| Scope | Contained in its surrounding statement | Statement-level |

### Engineering Recommendation

Use subqueries when the logic is small and local.

Use CTEs when naming intermediate steps makes the query easier to understand or maintain.

Do not choose a CTE merely because it looks more professional.

The best query is the one that expresses the requirement correctly and performs appropriately.

---

# 🔬 24. Query Composition and the PostgreSQL Planner

Now let's connect our work to Module 05.

Consider:

```sql
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
SELECT
    s.student_name,
    sa.average_marks
FROM query_composition_lab.students AS s
JOIN student_averages AS sa
    ON s.student_id = sa.student_id
WHERE sa.average_marks > 80;
```

The query contains:

- A CTE.
- An aggregate.
- A JOIN.
- A WHERE condition.

PostgreSQL parses the statement, resolves names and types, rewrites it where applicable, and creates a physical execution plan.

Inspect it:

```sql
EXPLAIN
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
SELECT
    s.student_name,
    sa.average_marks
FROM query_composition_lab.students AS s
JOIN student_averages AS sa
    ON s.student_id = sa.student_id
WHERE sa.average_marks > 80;
```

For actual execution details:

```sql
EXPLAIN (ANALYZE, BUFFERS)
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
SELECT
    s.student_name,
    sa.average_marks
FROM query_composition_lab.students AS s
JOIN student_averages AS sa
    ON s.student_id = sa.student_id
WHERE sa.average_marks > 80;
```

### What Should You Investigate?

Look for:

- Aggregate plan nodes.
- Join plan nodes.
- Scan methods.
- Estimated rows.
- Actual rows.
- Buffer activity.
- CTE scan nodes, where applicable.
- Whether the CTE was inlined.

Do not invent an execution plan.

The plan depends on your actual database, PostgreSQL version, statistics and configuration.

---

# 🧪 25. Practical Laboratory — Build a Query Composition System

Let's perform structured experiments.

## Experiment 1 — Global Average

Find students scoring above the global average.

```sql
SELECT
    s.student_name,
    r.marks
FROM query_composition_lab.students AS s
JOIN query_composition_lab.results AS r
    ON s.student_id = r.student_id
WHERE r.marks > (
    SELECT AVG(marks)
    FROM query_composition_lab.results
);
```

## Experiment 2 — Department Average

Find students whose marks exceed their department average.

```sql
SELECT
    s.student_name,
    s.department_id,
    r.marks
FROM query_composition_lab.students AS s
JOIN query_composition_lab.results AS r
    ON s.student_id = r.student_id
WHERE r.marks > (
    SELECT AVG(r2.marks)
    FROM query_composition_lab.students AS s2
    JOIN query_composition_lab.results AS r2
        ON s2.student_id = r2.student_id
    WHERE s2.department_id = s.department_id
);
```

## Experiment 3 — EXISTS

Find students having at least one result.

```sql
SELECT
    s.student_id,
    s.student_name
FROM query_composition_lab.students AS s
WHERE EXISTS (
    SELECT 1
    FROM query_composition_lab.results AS r
    WHERE r.student_id = s.student_id
);
```

## Experiment 4 — NOT EXISTS

Find students without examination results.

```sql
SELECT
    s.student_id,
    s.student_name
FROM query_composition_lab.students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM query_composition_lab.results AS r
    WHERE r.student_id = s.student_id
);
```

## Experiment 5 — IN

Find students belonging to Computer Science or IT.

```sql
SELECT *
FROM query_composition_lab.students
WHERE department_id IN (
    SELECT department_id
    FROM query_composition_lab.departments
    WHERE department_name IN (
        'Computer Science',
        'Information Technology'
    )
);
```

## Experiment 6 — Derived Table

Calculate average marks per student and filter averages above 80.

```sql
SELECT *
FROM (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
) AS student_averages
WHERE average_marks > 80;
```

## Experiment 7 — Single CTE

```sql
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
)
SELECT *
FROM student_averages
WHERE average_marks > 80;
```

## Experiment 8 — Multiple CTEs

```sql
WITH student_averages AS (
    SELECT
        student_id,
        AVG(marks) AS average_marks
    FROM query_composition_lab.results
    GROUP BY student_id
),
high_performers AS (
    SELECT *
    FROM student_averages
    WHERE average_marks > 80
)
SELECT
    s.student_name,
    hp.average_marks
FROM high_performers AS hp
JOIN query_composition_lab.students AS s
    ON hp.student_id = s.student_id;
```

## Experiment 9 — Recursive CTE

Retrieve the employee hierarchy using the recursive example from Section 19.

## Experiment 10 — Execution Plan Comparison

Compare the plans of:

- A scalar subquery.
- A JOIN-based query.
- A correlated subquery.
- A CTE-based query.

Do not assume that different SQL syntax means different physical execution.

---

# 🏢 26. Industry Case Study — Learning Management System

Imagine you are building a learning platform.

Its database contains:

```text
USERS
  |
  v
ENROLLMENTS
  |
  v
COURSES
  |
  v
LESSONS
  |
  v
LESSON_PROGRESS
```

The product manager asks:

> Find users who have completed more lessons than the average completion count of all users enrolled in the same course.

This is a multi-step analytical problem.

You need to:

1. Identify user enrollments.
2. Connect them to lessons.
3. Calculate completed lessons per user and course.
4. Calculate average completion per course.
5. Compare each user with the corresponding course average.

A possible query structure:

```sql
WITH user_course_progress AS (
    SELECT
        e.user_id,
        e.course_id,
        COUNT(lp.lesson_id) FILTER (
            WHERE lp.completed = TRUE
        ) AS completed_lessons
    FROM enrollments AS e
    LEFT JOIN lesson_progress AS lp
        ON e.user_id = lp.user_id
       AND e.course_id = lp.course_id
    GROUP BY
        e.user_id,
        e.course_id
),
course_averages AS (
    SELECT
        course_id,
        AVG(completed_lessons) AS average_completed
    FROM user_course_progress
    GROUP BY course_id
)
SELECT
    u.user_id,
    u.course_id,
    u.completed_lessons,
    ca.average_completed
FROM user_course_progress AS u
JOIN course_averages AS ca
    ON u.course_id = ca.course_id
WHERE u.completed_lessons > ca.average_completed;
```

This example assumes the application has suitable enrollment and progress relations.

The exact schema and uniqueness constraints must be designed to prevent duplicate progress records.

### Why Is This Important?

Modern applications frequently require:

- Multi-step reports.
- User-specific recommendations.
- Progress analytics.
- Ranking systems.
- Hierarchical data.
- Business intelligence.
- Search and filtering across related records.

Subqueries and CTEs provide tools for expressing these requirements clearly.

---

# ⚠️ 27. Common Mistakes and Failure Investigation

| Mistake | Correct understanding |
|---|---|
| Every subquery returns one value | A subquery can return zero, one or many rows |
| A scalar subquery can return multiple rows | It must return at most one row and one column |
| IN and EXISTS are always identical | They can differ in NULL behaviour and query semantics |
| NOT IN is always safe | NULL in the subquery result can produce UNKNOWN |
| EXISTS returns all matching child records | EXISTS tests whether at least one row exists |
| Correlated subqueries must physically execute once per outer row | PostgreSQL may transform them |
| A CTE is a permanent table | A CTE is scoped to its statement |
| Every CTE is materialized | Suitable CTEs can be inlined |
| MATERIALIZED always improves performance | It can prevent useful optimization |
| NOT MATERIALIZED always improves performance | Repeated computation may become expensive |
| Recursive CTEs always terminate | Cycles or missing termination conditions can cause problems |
| JOIN is always faster than a subquery | The best plan depends on semantics and workload |
| CTEs are always faster than derived tables | Readability and performance are separate concerns |
| SELECT 1 inside EXISTS counts one row | The selected value is irrelevant to the existence test |

---

# 🎓 28. AKTU Semester Examination Preparation

## Important Definitions

**1. Subquery**

A SQL query written inside another SQL statement.

**2. Nested Query**

Another name for a query embedded inside an outer query.

**3. Scalar Subquery**

A subquery that returns one column and at most one row.

**4. Correlated Subquery**

A subquery that references columns from an outer query.

**5. EXISTS**

A predicate that checks whether the subquery returns at least one row.

**6. IN**

A predicate that checks whether a value matches one of the values in a specified set.

**7. ANY**

A comparison predicate that succeeds when at least one comparison is TRUE.

**8. ALL**

A comparison predicate that succeeds when every comparison is TRUE.

**9. Derived Table**

A subquery in the FROM clause that acts as a relation for the outer query.

**10. Common Table Expression**

A named query result defined using WITH and referenced within the same SQL statement.

**11. Recursive CTE**

A CTE that repeatedly uses its previous working result to generate additional rows.

## Important Examination Questions

1. Define a subquery with an example.
2. Explain scalar subqueries.
3. Explain subqueries in WHERE.
4. Explain subqueries in SELECT and FROM.
5. Differentiate single-row and multiple-row subqueries.
6. Explain IN and NOT IN.
7. Explain EXISTS and NOT EXISTS.
8. Differentiate IN and EXISTS.
9. Explain correlated subqueries.
10. Differentiate correlated and non-correlated subqueries.
11. Explain ANY and ALL.
12. Explain derived tables.
13. Define CTE and explain its syntax.
14. Explain multiple CTEs.
15. Explain recursive CTEs.
16. Differentiate subqueries and JOINs.
17. Differentiate CTEs and subqueries.
18. Explain MATERIALIZED and NOT MATERIALIZED.
19. Explain cycle handling in recursive CTEs.

## Diagram Practice

Practise drawing:

- Outer query and inner query.
- Scalar subquery execution.
- IN and NOT IN.
- EXISTS and NOT EXISTS.
- Correlated subquery.
- Derived table.
- CTE query pipeline.
- Multiple CTE composition.
- Recursive CTE execution.
- Employee hierarchy traversal.

---

# 🧠 29. GATE Preparation — Logical Reasoning

### Question 1

What happens if a scalar subquery returns two rows?

**Answer:** PostgreSQL raises an error because a scalar subquery cannot return more than one row.

### Question 2

What does EXISTS test?

**Answer:** Whether the subquery returns at least one row.

### Question 3

Can EXISTS return TRUE even if the subquery selects NULL?

**Answer:** Yes, because EXISTS depends on row existence, not the selected value.

### Question 4

What is the main property of a correlated subquery?

**Answer:** It references values from the outer query.

### Question 5

What is the result of ANY over an empty set?

**Answer:** FALSE.

### Question 6

What is the result of ALL over an empty set?

**Answer:** TRUE.

### Question 7

What is a derived table?

**Answer:** A subquery in the FROM clause that acts as a relation.

### Question 8

Are CTEs always materialized in PostgreSQL?

**Answer:** No, suitable non-recursive CTEs can be inlined.

### Question 9

What are the two main components of a recursive CTE?

**Answer:** Anchor member and recursive member.

### Question 10

What causes a recursive CTE to terminate naturally?

**Answer:** The recursive member eventually produces no additional rows.

---

# 🧪 30. Independent Engineering Challenges

Do not copy the solutions blindly.

First understand the requirement, then design the query.

## Challenge A — Above-Average Students

Find students whose marks are greater than the global average.

Use a scalar subquery.

## Challenge B — Department Champions

Find students whose marks exceed the average marks of their own department.

Use a correlated subquery.

## Challenge C — Students With Results

Find students who have at least one examination result.

Use EXISTS.

## Challenge D — Students Without Results

Find students without examination results.

Use NOT EXISTS.

## Challenge E — Department Membership

Find students belonging to Computer Science and Information Technology.

Use IN.

## Challenge F — Highest Department Performance

Find students whose marks are greater than every mark recorded for a specified comparison group.

Use ALL.

Explain how NULL affects the comparison.

## Challenge G — Derived Table

Calculate each student's average marks, then filter students whose average exceeds 80.

Use a derived table.

## Challenge H — CTE Refactoring

Rewrite Challenge G using a CTE.

Compare readability and execution plans.

## Challenge I — Multiple CTEs

Create separate CTEs for:

1. Student averages.
2. Department averages.
3. Above-average students.

Combine them in a final query.

## Challenge J — Recursive Hierarchy

Build an employee reporting hierarchy with at least five levels.

Use a recursive CTE.

Add appropriate cycle protection.

## Challenge K — Real-World Query Review

Inspect this query:

```sql
SELECT *
FROM students
WHERE department_id NOT IN (
    SELECT department_id
    FROM departments
);
```

Investigate:

- What happens if the subquery contains NULL?
- Is NOT EXISTS more appropriate?
- What should happen to students with NULL department IDs?
- What is the intended business meaning?

## Challenge L — Performance Investigation

Build equivalent queries using:

- JOIN.
- EXISTS.
- IN.
- Correlated subquery.
- CTE.

Compare their execution plans and actual behaviour on a larger dataset.

Do not conclude that one formulation is universally faster based on a tiny table.

---

# 🏆 31. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Subquery fundamentals | Explain nested query execution conceptually |
| Scalar subquery | Return a single value correctly |
| IN | Match against a set of values |
| NOT IN | Handle NULL semantics correctly |
| EXISTS | Test relationship existence |
| NOT EXISTS | Find missing relationships |
| Correlated subquery | Reference outer query values |
| ANY | Apply existential comparison logic |
| ALL | Apply universal comparison logic |
| SELECT subquery | Calculate additional output values |
| FROM subquery | Build derived relations |
| CTE | Structure queries using named intermediate results |
| Multiple CTEs | Compose multi-step logic |
| MATERIALIZED | Understand the optimization boundary |
| NOT MATERIALIZED | Understand CTE inlining |
| Recursive CTE | Traverse hierarchical data |
| Cycle protection | Prevent incorrect repeated traversal |
| JOIN comparison | Choose appropriate query structure |
| Query planning | Inspect physical execution behaviour |

**Mastery requirement:** You should be able to take a complex business requirement, divide it into logical steps and implement it using appropriate subqueries or CTEs without changing the intended result. 🧠

---

# 🔗 32. Knowledge Bridge — What Comes Next?

We can now build a complex query using:

- SELECT.
- WHERE.
- JOIN.
- GROUP BY.
- HAVING.
- Subqueries.
- CTEs.
- Recursive CTEs.

But another important requirement appears frequently in real database applications.

Imagine two systems generate lists of users.

The first system contains active users.

The second system contains premium users.

Management asks:

- Show all users from both systems.
- Show users present in both systems.
- Show users present in the first system but not the second.

These are set-operation problems.

SQL provides:

- UNION.
- UNION ALL.
- INTERSECT.
- EXCEPT.

## Next Module 26

**SQL Set Operations, UNION, INTERSECT, EXCEPT and Result Composition** 🔗

We will explore:

1. Set theory foundations.
2. Union compatibility.
3. UNION.
4. UNION ALL.
5. INTERSECT.
6. INTERSECT ALL.
7. EXCEPT.
8. EXCEPT ALL.
9. Duplicate elimination.
10. NULL handling in set operations.
11. ORDER BY with set operations.
12. Combining query results.
13. Set operations vs JOINs.
14. PostgreSQL execution considerations.
15. Real-world data reconciliation.

---

# ❤️ Final Thought — Learn to Think in Query Components

A beginner often tries to solve a complex SQL problem by writing one enormous SELECT statement. 😂

An engineer first breaks the problem into smaller logical questions.

For example:

```text
BUSINESS REQUIREMENT
        |
        v
CALCULATE STUDENT AVERAGES
        |
        v
CALCULATE DEPARTMENT AVERAGES
        |
        v
COMPARE BOTH RESULTS
        |
        v
FILTER QUALIFIED STUDENTS
        |
        v
GENERATE FINAL REPORT
```

Subqueries help nest smaller questions inside larger ones.

CTEs help name and organize intermediate steps.

Recursive CTEs help explore structures whose depth is not known in advance.

And execution-plan analysis helps us understand how PostgreSQL actually performs the work.

**The real skill is not memorizing SQL syntax; it is learning to decompose a complicated problem into correct, understandable and testable query components.** 🚀

One final reminder: if your query has twelve nested subqueries and you need a map, a compass and emotional support to understand it, perhaps it's time to introduce a CTE. 😂🧩
