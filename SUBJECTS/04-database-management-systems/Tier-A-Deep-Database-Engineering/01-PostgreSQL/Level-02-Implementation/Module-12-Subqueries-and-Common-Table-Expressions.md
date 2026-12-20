# 🧠 Module 12 — Subqueries and Common Table Expressions (CTEs)

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `12-subqueries-and-common-table-expressions.md`

---

# 🎯 1. Mission Brief — Learn to Break Big Problems into Small Problems

Imagine you're a teacher. 👨‍🏫

You want to find all students whose marks are greater than the average marks of the entire class. 📊

You have two tasks:

1. Calculate the average marks of all students.
2. Find students whose marks are greater than that average.

You could calculate the average manually and then write another query. 🤔

But what if the database could calculate the average and use it directly inside another query? 😎

That's exactly what a **subquery** allows us to do. 🚀

And when a query becomes complicated, we can divide it into named logical steps using a **Common Table Expression (CTE)**. 🧩

Our mission:

- Understand nested SQL queries.
- Use subqueries in different SQL clauses.
- Master `IN`, `EXISTS`, `ANY`, and `ALL`.
- Understand correlated and non-correlated subqueries.
- Build readable queries using CTEs.
- Explore recursive CTEs.
- Understand PostgreSQL's CTE optimisation behaviour.
- Compare joins, subqueries and CTEs.
- Build a practical university analytics engine.

---

# 🗺️ 2. Where Does This Module Fit?

Let's connect our previous learning with today's topic. 🔗

```text
MODULE 08 — SELECT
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
```

Think of SQL as building with LEGO blocks. 🧱

- SELECT retrieves information.
- WHERE filters information.
- GROUP BY creates groups.
- JOIN combines tables.
- Subqueries use the result of one query inside another.
- CTEs give complicated query steps meaningful names.

You're not learning a completely new language here. ❤️

You're learning how to combine the SQL knowledge you've already developed.

---

# 🧩 3. What Is a Subquery?

A **subquery** is a SQL query written inside another SQL query. 🧠

The query inside is called the inner query, while the query surrounding it is called the outer query.

### Visualise it like this

```text
┌──────────────────────────────────────┐
│             OUTER QUERY              │
│                                      │
│  SELECT student_name                 │
│  FROM students                       │
│  WHERE marks >                       │
│                                      │
│      ┌──────────────────────────┐    │
│      │       SUBQUERY           │    │
│      │                          │    │
│      │ SELECT AVG(marks)        │    │
│      │ FROM students            │    │
│      └──────────────────────────┘    │
│                                      │
└──────────────────────────────────────┘
```

The inner query produces a result that the outer query uses. 🔄

### First example

```sql
SELECT
    student_name,
    marks
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);
```

Let's understand the execution conceptually. 🔍

**Step 1 — Inner query**

```sql
SELECT AVG(marks)
FROM students;
```

Suppose the result is:

| AVG |
|---:|
| 72.5 |

**Step 2 — Outer query**

Conceptually, the outer query now compares each student's marks with `72.5`. 🧮

```sql
SELECT
    student_name,
    marks
FROM students
WHERE marks > 72.5;
```

The final result might be:

| student_name | marks |
|---|---:|
| Aman | 89 |
| Riya | 91 |
| Rahul | 78 |

**Important:** This second query is only a conceptual explanation of the process, not a separate query PostgreSQL must literally execute. ⚙️

The PostgreSQL planner can optimise the complete statement.

---

# 🎯 4. Types of Subqueries

Subqueries can be classified in different ways depending on their result and behaviour. 🧠

## 4.1 Classification by returned result

| Type | Result | Example |
|---|---|---|
| Scalar subquery | One row, one column | `AVG(marks)` |
| Single-row subquery | At most one row | One student's department |
| Multiple-row subquery | Multiple rows | All department IDs |
| Multiple-column subquery | Multiple columns | Student ID and department ID |

A scalar subquery must return exactly one column and no more than one row. ⚠️

Its behaviour is important:

| Inner query result | Scalar subquery behaviour |
|---|---|
| One row, one column | Returns that value |
| Zero rows | Returns NULL |
| More than one row | Raises an error |
| More than one column | Raises an error |

Example:

```sql
SELECT
    student_name
FROM students
WHERE marks = (
    SELECT MAX(marks)
    FROM students
);
```

The `MAX()` aggregate without grouping returns one row, making it suitable for this scalar comparison. 🎯

## 4.2 Classification by dependency

There are two important categories:

1. Non-correlated subquery.
2. Correlated subquery.

We'll explore both shortly. 🔥

---

# 📍 5. Subquery Inside WHERE

The WHERE clause is one of the most common locations for subqueries. 🔍

It allows us to filter rows using a result calculated by another query.

### Example 1 — Students scoring above average

```sql
SELECT
    student_name,
    marks
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);
```

### Example 2 — Students belonging to the CSE department

```sql
SELECT
    student_name
FROM students
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_name = 'CSE'
);
```

This assumes the department name identifies at most one department. 🧠

If multiple departments can match, the scalar subquery raises an error.

### Example 3 — Students from selected departments

```sql
SELECT
    student_name,
    department_id
FROM students
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE department_name IN ('CSE', 'IT')
);
```

Here the inner query can return multiple department IDs. 📚

That's why we use `IN` instead of a scalar equality comparison.

---

# 🎯 6. IN and NOT IN — Membership Testing

Imagine you have a guest list for a party. 🎉

You want to check whether a person's name appears on that list.

That's the basic idea behind `IN`.

### IN

```sql
SELECT *
FROM students
WHERE department_id IN (1, 2, 3);
```

This means:

```text
department_id = 1
       OR
department_id = 2
       OR
department_id = 3
```

### IN with a subquery

```sql
SELECT
    student_name
FROM students
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE location = 'Delhi'
);
```

The inner query generates the membership list.

The outer query checks whether each student's department belongs to that list. 🔍

### NOT IN

```sql
SELECT
    student_name
FROM students
WHERE department_id NOT IN (1, 2, 3);
```

This returns students whose department IDs are not among the specified values.

### ⚠️ The famous NOT IN + NULL trap

Consider:

```sql
SELECT *
FROM students
WHERE department_id NOT IN (
    SELECT department_id
    FROM departments
);
```

What happens if the subquery returns a NULL? 🤯

SQL uses three-valued logic:

- TRUE
- FALSE
- UNKNOWN

A comparison against NULL can produce UNKNOWN.

Consequently, `NOT IN` can unexpectedly filter out rows when its right-hand side contains NULL.

### Safer alternative: NOT EXISTS

```sql
SELECT
    s.student_name
FROM students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM departments AS d
    WHERE d.department_id = s.department_id
);
```

This checks whether a matching department row exists.

**Engineering rule:** When checking the absence of matching rows, `NOT EXISTS` is often easier to reason about than `NOT IN`. 🛡️

---

# ⚡ 7. ANY, SOME and ALL

These operators allow comparisons against multiple values returned by a subquery.

Imagine a student competing against several classmates. 🏆

You want to compare their marks with every mark or at least one mark from another group.

That's where `ANY` and `ALL` become useful.

## 7.1 ANY

`ANY` means that the comparison must be TRUE for at least one value returned by the subquery.

```sql
SELECT *
FROM students
WHERE marks > ANY (
    SELECT marks
    FROM students
    WHERE department_id = 2
);
```

Meaning:

> Find students whose marks are greater than at least one mark in department 2. 🎯

Conceptually:

```text
Student marks = 75

Comparison values = [40, 60, 80]

75 > 40  → TRUE
75 > 60  → TRUE
75 > 80  → FALSE

ANY result → TRUE
```

## 7.2 SOME

`SOME` is equivalent to `ANY` in PostgreSQL.

```sql
SELECT *
FROM students
WHERE marks > SOME (
    SELECT marks
    FROM students
    WHERE department_id = 2
);
```

## 7.3 ALL

`ALL` means the comparison must be TRUE for every value returned by the subquery.

```sql
SELECT *
FROM students
WHERE marks > ALL (
    SELECT marks
    FROM students
    WHERE department_id = 2
);
```

Meaning:

> Find students whose marks are greater than every mark in department 2. 🥇

Visual comparison:

| Operator | Meaning |
|---|---|
| `= ANY` | Equal to at least one value |
| `> ANY` | Greater than at least one value |
| `> ALL` | Greater than every value |
| `< ALL` | Smaller than every value |
| `<> ALL` | Different from every value |

### Important empty-set behaviour

If the subquery returns zero rows:

- `ANY` evaluates to FALSE.
- `ALL` evaluates to TRUE.

NULL values can introduce UNKNOWN into these comparisons, so always understand the data being compared.

---

# 🔍 8. EXISTS and NOT EXISTS

This is one of the most useful concepts in professional SQL. 🚀

Sometimes we don't need the actual data from another table.

We only need to know whether a matching record exists.

That's what `EXISTS` does.

### Example — Students who have enrolled in at least one course

```sql
SELECT
    s.student_id,
    s.student_name
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE e.student_id = s.student_id
);
```

The inner query checks whether an enrollment exists for the current student.

If a matching row exists, the student is included.

Otherwise, the student is excluded.

### Why SELECT 1?

```sql
SELECT 1
FROM enrollments
```

We aren't interested in the actual columns.

We only need the existence of a matching row.

`SELECT 1` communicates that intention clearly. 💡

### NOT EXISTS

Now find students who have never enrolled in any course.

```sql
SELECT
    s.student_id,
    s.student_name
FROM students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE e.student_id = s.student_id
);
```

This is an example of an anti-join pattern.

### Visualise the difference

```text
              ALL STUDENTS
                   |
          ┌────────┴────────┐
          |                 |
      EXISTS             NOT EXISTS
          |                 |
          v                 v
   Has enrollment      No enrollment
          |                 |
          v                 v
      Include             Include
```

### EXISTS versus IN

| EXISTS | IN |
|---|---|
| Checks whether a matching row exists | Checks membership in a set |
| Excellent for correlated existence checks | Useful for value membership |
| Does not require returned values | Uses returned values |
| Often used for semi-join logic | Often used for set comparisons |

Neither is universally faster.

PostgreSQL may transform both into efficient execution plans depending on the query and available statistics. ⚙️

---

# 🔄 9. Correlated vs Non-Correlated Subqueries

This is an important conceptual distinction. 🧠

## 9.1 Non-correlated subquery

A non-correlated subquery does not reference columns from the outer query.

Example:

```sql
SELECT
    student_name,
    marks
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);
```

The inner query doesn't depend on a particular outer student.

It calculates the overall average.

### Mental model

```text
INNER QUERY
    |
    v
Calculate overall average
    |
    v
OUTER QUERY
    |
    v
Compare every student's marks
```

## 9.2 Correlated subquery

A correlated subquery references a column from the outer query.

Example:

```sql
SELECT
    s.student_name,
    s.department_id,
    s.marks
FROM students AS s
WHERE s.marks > (
    SELECT AVG(s2.marks)
    FROM students AS s2
    WHERE s2.department_id = s.department_id
);
```

Let's decode this carefully. 🔍

The outer query selects a student.

The inner query calculates the average marks of that student's department.

The condition:

```sql
WHERE s2.department_id = s.department_id
```

connects the inner query to the current outer student.

### Visual execution model

```text
             OUTER QUERY
                  |
          Select a student
                  |
                  v
          Get department ID
                  |
                  v
             INNER QUERY
                  |
       Find department average
                  |
                  v
        Compare student's marks
                  |
           ┌──────┴──────┐
           |             |
         TRUE           FALSE
           |             |
           v             v
        Include         Ignore
```

This is a conceptual model of correlation, not a promise that PostgreSQL physically executes the inner query once per outer row.

The query planner may transform correlated expressions into joins or other execution strategies. ⚙️

### When is correlation useful?

- Department-wise comparisons.
- Finding customers with matching orders.
- Checking whether a related record exists.
- Finding records based on their parent's aggregate.
- Detecting missing relationships.

### Important engineering lesson

A correlated subquery is not automatically slow.

However, if the planner executes an expensive inner operation repeatedly, performance can suffer.

Use `EXPLAIN ANALYZE` to inspect actual behaviour.

---

# 📦 10. Subqueries Inside FROM — Derived Tables

A subquery can also appear inside the FROM clause.

Such a result is commonly called a **derived table**.

Imagine calculating the total marks of each department first, then using those totals as a table. 📊

```sql
SELECT
    department_summary.department_id,
    department_summary.average_marks
FROM (
    SELECT
        department_id,
        AVG(marks) AS average_marks
    FROM students
    GROUP BY department_id
) AS department_summary
WHERE department_summary.average_marks > 70;
```

### Visual representation

```text
STUDENTS TABLE
      |
      v
GROUP BY department_id
      |
      v
CALCULATE AVG(marks)
      |
      v
DERIVED TABLE
      |
      v
FILTER average_marks > 70
      |
      v
FINAL RESULT
```

The derived table must have an alias in PostgreSQL.

Here, the alias is:

```sql
AS department_summary
```

Without the alias, PostgreSQL reports a syntax error.

---

# 🎯 11. Subqueries Inside SELECT

You can use a scalar subquery in the SELECT list.

Example:

```sql
SELECT
    s.student_id,
    s.student_name,
    (
        SELECT COUNT(*)
        FROM enrollments AS e
        WHERE e.student_id = s.student_id
    ) AS total_courses
FROM students AS s;
```

This calculates the number of enrollments for each student.

The subquery is correlated because it references:

```sql
s.student_id
```

from the outer query.

### Expected output

| student_id | student_name | total_courses |
|---:|---|---:|
| 1 | Aman | 4 |
| 2 | Riya | 3 |
| 3 | Rahul | 0 |

The zero is possible because `COUNT(*)` returns zero when no rows match.

---

# 🧮 12. Subqueries Inside HAVING

Remember Module 10? 😎

We learned that:

- WHERE filters individual rows.
- HAVING filters groups after aggregation.

We can use subqueries with HAVING too.

### Example — Departments whose average marks exceed the overall average

```sql
SELECT
    department_id,
    AVG(marks) AS department_average
FROM students
GROUP BY department_id
HAVING AVG(marks) > (
    SELECT AVG(marks)
    FROM students
);
```

The inner query calculates the overall average.

The outer query calculates department averages.

HAVING compares each department's average with the overall average. 📊

---

# 🧠 13. Common Table Expressions — CTEs

Now let's introduce a powerful SQL feature.

**CTE stands for Common Table Expression.**

A CTE allows you to define a named query result using the `WITH` clause.

Think of it as giving a complicated query step a meaningful name. 🏷️

### Without a CTE

```sql
SELECT
    department_id,
    AVG(marks) AS average_marks
FROM students
GROUP BY department_id
HAVING AVG(marks) > (
    SELECT AVG(marks)
    FROM students
);
```

This query is valid.

But as business requirements grow, nested SQL can become difficult to understand.

### With a CTE

```sql
WITH overall_average AS (
    SELECT AVG(marks) AS avg_marks
    FROM students
)
SELECT
    s.department_id,
    AVG(s.marks) AS department_average
FROM students AS s
CROSS JOIN overall_average AS oa
GROUP BY
    s.department_id,
    oa.avg_marks
HAVING AVG(s.marks) > oa.avg_marks;
```

Now the overall average has a name:

```text
overall_average
```

### CTE visualisation

```text
┌──────────────────────────────┐
│          WITH                │
│                              │
│   overall_average            │
│          |                   │
│          v                   │
│   Calculate AVG(marks)       │
└──────────────┬───────────────┘
               |
               v
┌──────────────────────────────┐
│        MAIN QUERY            │
│                              │
│   Calculate department AVG   │
│                              │
│   Compare with overall AVG   │
└──────────────┬───────────────┘
               |
               v
          FINAL RESULT
```

A CTE is not automatically a permanent database table.

It exists within the SQL statement in which it is defined. 📌

---

# 🧩 14. Basic CTE Syntax

```sql
WITH cte_name AS (
    SELECT ...
)
SELECT ...
FROM cte_name;
```

Let's break it down.

| Component | Meaning |
|---|---|
| WITH | Begins CTE definition |
| cte_name | Name of the temporary query result |
| AS | Introduces its query |
| SELECT | Defines the result |
| Main query | Uses the named result |

### Example

```sql
WITH cse_students AS (
    SELECT *
    FROM students
    WHERE department_id = 1
)
SELECT *
FROM cse_students;
```

The CTE selects CSE students.

The main query reads from that named result.

---

# 🔗 15. Multiple CTEs

You can define multiple CTEs in a single statement.

This is useful when a report has multiple calculation stages.

### Example — University analytics pipeline

```sql
WITH department_totals AS (
    SELECT
        department_id,
        COUNT(*) AS total_students
    FROM students
    GROUP BY department_id
),
department_averages AS (
    SELECT
        department_id,
        AVG(marks) AS average_marks
    FROM students
    GROUP BY department_id
)
SELECT
    dt.department_id,
    dt.total_students,
    da.average_marks
FROM department_totals AS dt
JOIN department_averages AS da
    ON dt.department_id = da.department_id;
```

### Visualise the pipeline

```text
                STUDENTS
                    |
          ┌─────────┴─────────┐
          |                   |
          v                   v
   DEPARTMENT_TOTALS   DEPARTMENT_AVERAGES
          |                   |
          |                   |
          └─────────┬─────────┘
                    |
                    v
                  JOIN
                    |
                    v
              FINAL REPORT
```

Notice how each CTE performs one understandable task. ✨

This is similar to dividing a large software function into smaller functions.

---

# 🔁 16. Recursive CTEs — Queries That Follow Relationships

Now we enter a more advanced topic. 🚀

A normal CTE defines a result.

A **recursive CTE** can repeatedly use its previous results to discover additional rows.

This is especially useful for hierarchical data.

Examples:

- Employee reporting structures.
- Category trees.
- Department hierarchies.
- Folder structures.
- Dependency graphs.
- Bill of materials.

## 16.1 Understand recursion first

Imagine an employee hierarchy:

```text
             CEO
              |
       ┌──────┴──────┐
       |             |
    Manager A     Manager B
       |             |
   ┌───┴───┐         |
   |       |         |
 Employee1 Employee2 Employee3
```

We want to retrieve every employee below the CEO.

A normal fixed-depth join would require knowing how many hierarchy levels exist.

A recursive CTE can follow the relationship repeatedly. 🧠

## 16.2 Recursive CTE structure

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

There are three major components:

| Component | Purpose |
|---|---|
| Anchor member | Provides the starting rows |
| Recursive member | Finds the next related rows |
| UNION ALL | Combines discovered rows |

The recursion ends when the recursive member produces no additional rows.

## 16.3 Practical example — Employee hierarchy

Create a table:

```sql
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id)
);
```

Insert sample data:

```sql
INSERT INTO employees
    (employee_id, employee_name, manager_id)
VALUES
    (1, 'CEO', NULL),
    (2, 'Manager A', 1),
    (3, 'Manager B', 1),
    (4, 'Employee 1', 2),
    (5, 'Employee 2', 2),
    (6, 'Employee 3', 3);
```

Now retrieve the complete hierarchy:

```sql
WITH RECURSIVE employee_hierarchy AS (

    SELECT
        employee_id,
        employee_name,
        manager_id,
        0 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.employee_name,
        e.manager_id,
        eh.level + 1
    FROM employees AS e
    JOIN employee_hierarchy AS eh
        ON e.manager_id = eh.employee_id

)
SELECT *
FROM employee_hierarchy
ORDER BY level, employee_id;
```

### Understand the execution

**Round 1 — Anchor**

Find the CEO.

```text
CEO
```

**Round 2 — Recursive member**

Find employees whose manager is the CEO.

```text
CEO
├── Manager A
└── Manager B
```

**Round 3 — Recursive member**

Find employees whose managers are Manager A or Manager B.

```text
CEO
├── Manager A
│   ├── Employee 1
│   └── Employee 2
└── Manager B
    └── Employee 3
```

**Round 4 — Stop**

No more matching employees exist.

The recursion terminates. 🎯

## 16.4 Recursive query safety

Recursive queries can accidentally create infinite recursion when the underlying relationships contain cycles or the recursive condition never terminates.

For example:

```text
A → B → C → A
```

This is a cycle.

A production recursive query must account for possible cycles.

PostgreSQL supports the SQL-standard `CYCLE` clause in recursive CTEs from PostgreSQL 14 onwards.

Example:

```sql
WITH RECURSIVE employee_hierarchy AS (
    SELECT
        employee_id,
        employee_name,
        manager_id,
        0 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.employee_name,
        e.manager_id,
        eh.level + 1
    FROM employees AS e
    JOIN employee_hierarchy AS eh
        ON e.manager_id = eh.employee_id
)
CYCLE employee_id
SET is_cycle USING path
SELECT *
FROM employee_hierarchy;
```

The `CYCLE` clause tracks repeated values in the selected cycle-detection columns.

It marks cycle rows and prevents endless traversal along detected cycles.

PostgreSQL also supports `SEARCH` for generating traversal-order information in recursive queries.

Do not confuse these clauses with a universal maximum-recursion-depth setting; PostgreSQL does not provide SQL Server's `MAXRECURSION` query option.

---

# ⚙️ 17. CTE Materialisation and PostgreSQL Query Optimisation

Now let's discuss an important professional engineering concept.

A common misconception is:

> Every CTE creates a temporary physical table.

That is not generally true in modern PostgreSQL. ⚠️

### PostgreSQL 12+ behaviour

For eligible, side-effect-free, non-recursive CTEs referenced once, PostgreSQL can fold the CTE into the surrounding query.

This is commonly called **CTE inlining**.

Example:

```sql
WITH cse_students AS (
    SELECT *
    FROM students
    WHERE department_id = 1
)
SELECT *
FROM cse_students
WHERE marks > 70;
```

PostgreSQL may optimise this as one combined query.

### MATERIALIZED

You can request separate calculation and materialisation:

```sql
WITH cse_students AS MATERIALIZED (
    SELECT *
    FROM students
    WHERE department_id = 1
)
SELECT *
FROM cse_students
WHERE marks > 70;
```

### NOT MATERIALIZED

You can request that PostgreSQL treat an eligible CTE more like an inline query:

```sql
WITH cse_students AS NOT MATERIALIZED (
    SELECT *
    FROM students
    WHERE department_id = 1
)
SELECT *
FROM cse_students
WHERE marks > 70;
```

### Compare the approaches

| Feature | MATERIALIZED | NOT MATERIALIZED |
|---|---|---|
| Separate intermediate result | Requested | Not requested |
| Predicate pushdown | Can be restricted | More optimisation freedom |
| Repeated calculation | May be avoided | May occur |
| Best use | Reuse or deliberate optimisation boundary | Allow optimisation across query boundary |

These are planning controls, not guarantees of a particular physical storage mechanism.

The exact result depends on the query, PostgreSQL version, volatility and other planner rules.

### When should you use MATERIALIZED?

Consider it when:

- An expensive CTE is referenced multiple times.
- You deliberately want to avoid repeated computation.
- An optimisation boundary is useful.

### When should you consider NOT MATERIALIZED?

Consider it when:

- Different references need different filters.
- Predicate pushdown may reduce unnecessary work.
- A materialisation boundary prevents useful optimisation.

Never add either keyword just because it looks professional. 😅

Measure the execution plan first.

---

# ⚖️ 18. JOIN vs Subquery vs CTE

These three techniques can sometimes solve the same problem.

But they express different ways of organising SQL logic.

| Technique | Main purpose |
|---|---|
| JOIN | Combine related rows |
| Subquery | Use one query's result inside another |
| CTE | Give a query step a name and organise complex SQL |

### Example: Students with their department names

**Using JOIN**

```sql
SELECT
    s.student_name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id;
```

**Using a scalar subquery**

```sql
SELECT
    s.student_name,
    (
        SELECT d.department_name
        FROM departments AS d
        WHERE d.department_id = s.department_id
    ) AS department_name
FROM students AS s;
```

**Using a CTE**

```sql
WITH department_information AS (
    SELECT
        student_name,
        department_id
    FROM students
)
SELECT
    di.student_name,
    d.department_name
FROM department_information AS di
JOIN departments AS d
    ON di.department_id = d.department_id;
```

All three are valid for suitable schemas and assumptions.

However, the JOIN is usually the clearest expression for directly combining these two tables.

### Professional decision framework

```text
Need matching rows from two tables?
              |
              v
             JOIN
              
Need to test whether related rows exist?
              |
              v
          EXISTS / NOT EXISTS

Need a calculated result inside a condition?
              |
              v
           SUBQUERY

Need multiple readable query stages?
              |
              v
              CTE

Need to traverse a hierarchy?
              |
              v
        RECURSIVE CTE
```

There is no universal rule that a JOIN is always faster than a subquery or that a CTE is always slower.

PostgreSQL's optimiser can transform many equivalent expressions.

Use `EXPLAIN (ANALYZE, BUFFERS)` to investigate real performance.

---

# 🛠️ 19. Subqueries in Data Manipulation

Subqueries aren't limited to SELECT statements.

They can also be useful in INSERT, UPDATE and DELETE operations.

## 19.1 INSERT using SELECT

Imagine copying eligible students into a scholarship table.

```sql
CREATE TABLE scholarship_students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    marks NUMERIC(5,2)
);
```

```sql
INSERT INTO scholarship_students (
    student_id,
    student_name,
    marks
)
SELECT
    student_id,
    student_name,
    marks
FROM students
WHERE marks >= 85;
```

This inserts the result of another query.

## 19.2 UPDATE using a scalar subquery

```sql
UPDATE students
SET marks = (
    SELECT MAX(marks)
    FROM students
)
WHERE student_id = 1;
```

This assigns the overall highest mark to the selected student.

This is a demonstration query, not a realistic grading operation.

## 19.3 DELETE using EXISTS

Suppose we want to remove students who have no enrollment records.

First inspect the target rows:

```sql
SELECT *
FROM students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE e.student_id = s.student_id
);
```

Only after confirming the intended rows should you consider the DELETE:

```sql
BEGIN;

DELETE FROM students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE e.student_id = s.student_id
);

-- Inspect the result before committing.
SELECT *
FROM students;

-- COMMIT only after verification.
-- Otherwise use ROLLBACK.
```

Important: this is a destructive operation.

Foreign-key constraints may reject it or trigger configured referential actions.

For a production system, define the required business policy before deleting records. 🛡️

---

# 🧪 20. Complete Practical Lab — University Analytics Engine

Now let's combine everything into one meaningful project. 🚀

We'll build a reporting system that answers questions about students, departments and enrollments.

## 20.1 Create the practice database structure

```sql
CREATE TABLE departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    marks NUMERIC(5,2) CHECK (marks BETWEEN 0 AND 100)
);

CREATE TABLE courses (
    course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_name TEXT NOT NULL UNIQUE
);

CREATE TABLE enrollments (
    enrollment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    course_id INTEGER NOT NULL REFERENCES courses(course_id),
    enrollment_date DATE DEFAULT CURRENT_DATE,
    UNIQUE (student_id, course_id)
);
```

## 20.2 Insert sample data

```sql
INSERT INTO departments (department_name)
VALUES
    ('CSE'),
    ('IT'),
    ('ECE');

INSERT INTO students (
    student_name,
    department_id,
    marks
)
VALUES
    ('Aman', 1, 89),
    ('Riya', 1, 92),
    ('Rahul', 1, 65),
    ('Neha', 2, 85),
    ('Karan', 2, 70),
    ('Priya', 3, 95),
    ('Arjun', 3, 60);

INSERT INTO courses (course_name)
VALUES
    ('Database Systems'),
    ('Operating Systems'),
    ('Computer Networks');

INSERT INTO enrollments (student_id, course_id)
VALUES
    (1, 1),
    (1, 2),
    (2, 1),
    (3, 3),
    (4, 1),
    (6, 2);
```

These identity values assume a fresh database and insertion order.

For reusable application scripts, capture generated IDs with `RETURNING` rather than assuming their values.

---

## 🔬 Lab 1 — Find students scoring above the overall average

```sql
SELECT
    student_name,
    marks
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
)
ORDER BY marks DESC;
```

**Concepts:** Scalar subquery, aggregate function, WHERE.

## 🔬 Lab 2 — Find students scoring above their department average

```sql
SELECT
    s.student_name,
    s.department_id,
    s.marks
FROM students AS s
WHERE s.marks > (
    SELECT AVG(s2.marks)
    FROM students AS s2
    WHERE s2.department_id = s.department_id
)
ORDER BY s.department_id, s.marks DESC;
```

**Concepts:** Correlated subquery, AVG, outer-query reference.

## 🔬 Lab 3 — Find students with no enrollments

```sql
SELECT
    s.student_id,
    s.student_name
FROM students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE e.student_id = s.student_id
);
```

**Concepts:** NOT EXISTS, anti-join logic.

## 🔬 Lab 4 — Find departments having more students than the average department size

```sql
WITH department_counts AS (
    SELECT
        department_id,
        COUNT(*) AS total_students
    FROM students
    GROUP BY department_id
),
average_department_size AS (
    SELECT AVG(total_students) AS avg_size
    FROM department_counts
)
SELECT
    dc.department_id,
    dc.total_students
FROM department_counts AS dc
CROSS JOIN average_department_size AS ads
WHERE dc.total_students > ads.avg_size;
```

**Concepts:** Multiple CTEs, aggregation, scalar comparison.

## 🔬 Lab 5 — Find the highest-scoring student in every department

```sql
SELECT
    s.student_id,
    s.student_name,
    s.department_id,
    s.marks
FROM students AS s
WHERE s.marks = (
    SELECT MAX(s2.marks)
    FROM students AS s2
    WHERE s2.department_id = s.department_id
)
ORDER BY s.department_id;
```

If multiple students tie for the highest mark, this query returns all of them.

## 🔬 Lab 6 — Build a department performance report

```sql
WITH department_statistics AS (
    SELECT
        department_id,
        COUNT(*) AS total_students,
        AVG(marks) AS average_marks,
        MAX(marks) AS highest_marks,
        MIN(marks) AS lowest_marks
    FROM students
    GROUP BY department_id
),
overall_statistics AS (
    SELECT
        AVG(marks) AS overall_average
    FROM students
)
SELECT
    d.department_name,
    ds.total_students,
    ROUND(ds.average_marks, 2) AS average_marks,
    ds.highest_marks,
    ds.lowest_marks,
    ROUND(os.overall_average, 2) AS overall_average
FROM department_statistics AS ds
JOIN departments AS d
    ON d.department_id = ds.department_id
CROSS JOIN overall_statistics AS os
ORDER BY ds.average_marks DESC;
```

Congratulations! 🎉

You've just created a small analytical reporting pipeline using PostgreSQL.

---

# 🏭 21. Real-World Industry Applications

Let's move beyond university examples. 🌍

| Industry | Problem | Useful SQL technique |
|---|---|---|
| E-commerce | Customers who never purchased | NOT EXISTS |
| Banking | Accounts exceeding average transaction value | Scalar subquery |
| SaaS | Organisations exceeding usage thresholds | CTE + aggregation |
| Education | Students above department average | Correlated subquery |
| HR systems | Employees under a manager | Recursive CTE |
| Inventory | Products with no recent orders | NOT EXISTS |
| Analytics | Multi-stage reporting | Multiple CTEs |
| Content platforms | Category hierarchies | Recursive CTE |

### Industry scenario — E-commerce abandoned customers

Suppose a business wants to identify registered customers who have never placed an order.

```sql
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);
```

This is useful for customer re-engagement campaigns.

But remember: the database identifies customers without orders; the marketing system decides what to do next.

Database engineering and business logic work together. 🤝

---

# ⚡ 22. Performance Engineering

Writing a correct query is only half the job.

A database engineer must also understand how the query performs.

## 22.1 Use EXPLAIN

```sql
EXPLAIN
SELECT *
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);
```

`EXPLAIN` shows the estimated execution plan.

## 22.2 Use EXPLAIN ANALYZE

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);
```

This executes the query and reports actual execution information.

Do not run `EXPLAIN ANALYZE` blindly on destructive statements because the statement is actually executed.

## 22.3 Index correlation keys

Consider:

```sql
SELECT *
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM enrollments AS e
    WHERE e.student_id = s.student_id
);
```

An index on the enrollment-side lookup column may help:

```sql
CREATE INDEX idx_enrollments_student_id
ON enrollments(student_id);
```

The unique constraint on `(student_id, course_id)` in our lab already creates an index whose leading column is `student_id`, so an additional identical index would be redundant here.

This is an important practical detail: don't create duplicate indexes just because a tutorial tells you to.

## 22.4 Performance checklist

- Avoid unnecessary nested queries.
- Check whether a correlated query is repeatedly executing expensive work.
- Index appropriate lookup and join columns.
- Compare equivalent query formulations.
- Inspect estimated versus actual row counts.
- Check buffer activity and temporary I/O.
- Consider CTE materialisation only when justified.
- Benchmark representative data volumes.

**Golden rule:** Never assume that shorter SQL is automatically faster SQL. 🧠

---

# 🧯 23. Troubleshooting Guide

| Problem | Possible cause | Solution |
|---|---|---|
| More than one row returned by scalar subquery | Inner query returns multiple rows | Use a suitable aggregate, unique condition or multi-row operator |
| Subquery in FROM has no alias | Missing derived-table alias | Add an alias |
| NOT IN returns unexpected results | NULL in the subquery result | Consider NOT EXISTS |
| Column reference is ambiguous | Same column name in multiple relations | Use table aliases |
| Correlated query is slow | Expensive repeated or poorly planned work | Inspect EXPLAIN ANALYZE |
| Recursive query does not terminate | Cycles or incorrect termination logic | Add cycle handling and correct join conditions |
| CTE appears slower | Materialisation or other plan differences | Inspect execution plan |
| Type comparison error | Incompatible data types | Use correct types or explicit casts |
| CTE cannot be found | CTE scope is limited to its statement | Define it in the same statement |

---

# 🎓 24. AKTU Examination Preparation

## Important theory questions

**Q1. Define a subquery with an example.**

A subquery is a SQL query nested inside another SQL statement, where the inner query provides a result used by the outer query.

**Q2. Differentiate correlated and non-correlated subqueries.**

| Correlated | Non-correlated |
|---|---|
| References outer-query columns | Does not reference outer-query columns |
| Depends logically on outer row values | Independent of outer row values |
| May be transformed by the optimiser | May be evaluated independently |
| Useful for row-specific comparisons | Useful for common calculated results |

**Q3. Explain IN and EXISTS.**

`IN` checks whether a value belongs to a returned set, whereas `EXISTS` checks whether the subquery produces at least one row.

**Q4. What is a CTE?**

A Common Table Expression is a named query result defined using the `WITH` clause and available within the statement in which it is defined.

**Q5. Explain recursive CTEs.**

A recursive CTE uses an anchor query and a recursive query to repeatedly discover related rows until no more rows are produced.

**Q6. Differentiate JOIN and subquery.**

A JOIN combines rows from relations, whereas a subquery embeds one query inside another to provide values or test conditions.

## Important GATE-style conceptual questions

**Q1.** What happens when a scalar subquery returns more than one row?

**Answer:** PostgreSQL raises a cardinality violation error.

**Q2.** What does `x > ALL (subquery)` mean?

**Answer:** The comparison must be TRUE for every value returned by the subquery, subject to SQL NULL semantics.

**Q3.** What does `EXISTS` return?

**Answer:** TRUE if the subquery produces at least one row, otherwise FALSE.

**Q4.** What happens when a subquery used with `ANY` returns an empty set?

**Answer:** The result is FALSE.

**Q5.** What happens when a subquery used with `ALL` returns an empty set?

**Answer:** The result is TRUE.

**Q6.** Does every CTE in PostgreSQL always materialise?

**Answer:** No, PostgreSQL can inline eligible non-recursive CTEs, particularly single-use, side-effect-free CTEs.

---

# 🧠 25. Knowledge Check — Test Your Brain

Try these without looking at the previous explanations. 😈

### Question 1

Which operator checks whether a subquery returns at least one row?

A. IN  
B. EXISTS  
C. ALL  
D. DISTINCT

### Question 2

A scalar subquery returns three rows and one column.

What happens?

A. PostgreSQL selects the first row.  
B. PostgreSQL calculates their average.  
C. PostgreSQL raises an error.  
D. PostgreSQL returns NULL.

### Question 3

Which keyword introduces a CTE?

A. TABLE  
B. VIEW  
C. WITH  
D. CREATE

### Question 4

Which subquery can refer to a column from its outer query?

A. Non-correlated  
B. Correlated  
C. Derived table only  
D. Materialised CTE only

### Question 5

What is the purpose of the anchor member in a recursive CTE?

A. It deletes duplicate rows.  
B. It establishes the starting result.  
C. It creates an index.  
D. It terminates every query.

### Question 6

What is a common danger of NOT IN when the subquery contains NULL?

A. It always returns every row.  
B. It can produce UNKNOWN comparisons.  
C. It automatically deletes NULL values.  
D. It creates a temporary table.

**Answer key:** 1-B, 2-C, 3-C, 4-B, 5-B, 6-B.

---

# 🧪 26. Independent Engineering Challenges

Now it's your turn to build something without copying the solutions. 💪

### Beginner Challenge

1. Find students scoring below the overall average.
2. Find students belonging to departments located in a particular city.
3. Find students who have at least one enrollment.
4. Find students who have no enrollments.

### Intermediate Challenge

5. Find students scoring above their department average.
6. Find departments with more students than the average department size.
7. Find the highest-scoring student in each department.
8. Find departments whose average marks exceed the overall average.

### Advanced Challenge

9. Build a multi-CTE university performance report.
10. Create an employee hierarchy using a recursive CTE.
11. Add cycle protection to the hierarchy query.
12. Compare a correlated subquery with a JOIN or window-function alternative using execution plans.

### Professional Challenge

Build a **University Intelligence Query Engine** that produces:

- Department-wise student statistics.
- Student performance comparisons.
- Enrollment activity reports.
- Students without course enrollments.
- Department rankings.
- Employee hierarchy reports.
- Query execution plan documentation.

For every query, record:

1. Business problem.
2. SQL solution.
3. Expected output.
4. Actual output.
5. Execution plan.
6. Performance observations.
7. Alternative implementation.
8. Reason for selecting the final query.

This is how SQL practice becomes engineering evidence. 🚀

---

# 🏆 27. Module Mastery Checklist

Do not mark the module complete just because you read it. 😎

| Skill | Required evidence |
|---|---|
| Subquery fundamentals | Write scalar and multi-row subqueries |
| WHERE subqueries | Filter records using nested queries |
| IN / NOT IN | Handle membership and NULL behaviour |
| ANY / ALL | Implement comparison-based queries |
| EXISTS / NOT EXISTS | Detect present and missing relationships |
| Correlated queries | Compare records against related aggregates |
| Derived tables | Build and query FROM subqueries |
| SELECT subqueries | Calculate related values |
| HAVING subqueries | Compare grouped results |
| Basic CTEs | Write readable WITH queries |
| Multiple CTEs | Build a multi-stage reporting query |
| Recursive CTEs | Traverse a hierarchy |
| CTE optimisation | Explain materialisation and inlining |
| Performance analysis | Inspect EXPLAIN ANALYZE |
| Practical implementation | Complete the University Intelligence Query Engine |

### Mastery levels

- **Level 1 — Beginner:** Understand and explain the syntax.
- **Level 2 — Implementer:** Independently write correct queries.
- **Level 3 — Engineer:** Debug, optimise and compare query plans.
- **Level 4 — Professional readiness:** Design reusable analytical queries and justify implementation choices.

---

# 🔗 28. Knowledge Bridge — What Comes Next?

You have learned how to divide complicated SQL queries into smaller logical steps. 🧠

But there's another powerful problem.

Suppose you want to display:

- Every student's marks.
- Their department's average.
- Their position in the department.
- Their rank.
- The previous student's marks.
- The difference between their marks and the department average.

You could use complicated subqueries and joins.

But SQL has a specialised feature for this kind of analytical problem.

**That feature is Window Functions.** 🚀

## Next Module 13 — Window Functions and Advanced Analytical Queries

We'll explore:

- What a window function is.
- `OVER()` clause.
- `PARTITION BY`.
- `ORDER BY` inside windows.
- `ROW_NUMBER()`.
- `RANK()` and `DENSE_RANK()`.
- `LAG()` and `LEAD()`.
- Running totals.
- Moving averages.
- Window frames.
- Ranking students within departments.
- Advanced analytical reporting.
- Performance and execution plans.

And yes, we'll build practical analytics instead of merely memorising function names. 😎

---

## ❤️ Final Engineering Reminder

SQL is not about writing the longest query or using the fanciest syntax.

It is about expressing a data problem correctly, preserving its meaning, and helping the database execute it efficiently.

**Think clearly → Write logically → Test carefully → Measure performance → Improve continuously.**

Keep building. Your database-engineering brain is getting stronger. 🧠🚀
