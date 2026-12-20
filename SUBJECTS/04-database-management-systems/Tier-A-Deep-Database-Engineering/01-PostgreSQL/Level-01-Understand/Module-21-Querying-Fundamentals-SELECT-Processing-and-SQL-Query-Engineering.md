# PostgreSQL L1 — Module 21: Querying Fundamentals, SELECT Processing and SQL Query Engineering 🔍

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 20 — Schema Evolution, DDL, ALTER TABLE and Database Migration Engineering  
> **Next Module:** Module 22 — SQL Filtering, Predicate Logic, Pattern Matching and Advanced WHERE Conditions

---

# 🎯 1. Learning Mission — Become a Database Data Detective

Imagine you are building a university management application. 🏫

Your database contains:

- 100,000 students.
- 500 courses.
- 20,000 examination records.
- 50 departments.
- Thousands of enrollment records.

A student opens the application and asks:

> Show me my enrolled courses and examination marks. 🎓

The application does not need every record from the university database.

It needs a particular subset of information.

This is the job of database querying.

A database query is a request asking the database to retrieve or manipulate information.

In this module, we focus on retrieving information using SQL.

## 1.1 Our Learning Mission

By the end of this module, you should understand:

1. What SQL querying means.
2. How the SELECT statement works.
3. How to select columns.
4. How to retrieve rows.
5. How FROM identifies source relations.
6. How WHERE filters records.
7. How DISTINCT removes duplicate result rows.
8. How ORDER BY sorts results.
9. How LIMIT and OFFSET control result size.
10. How NULL affects query results.
11. What SQL three-valued logic means.
12. How SQL differs from relational algebra.
13. What logical query-processing order means.
14. How to write correct and readable queries.
15. How to inspect query results and execution plans.

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Let's connect the previous concepts before moving forward. 🔗

| Previous module | What we learned | Connection to querying |
|---|---|---|
| Module 05 | SQL execution pipeline | Queries pass through parsing, rewriting, planning and execution |
| Module 06 | Relational algebra | Selection and projection form theoretical query foundations |
| Module 07 | B-Tree indexes | Indexes can help locate requested rows |
| Module 08 | Index types | Different indexes support different query patterns |
| Module 09 | Constraints | Data integrity affects which records can exist |
| Module 10 | Transactions | Queries execute within transaction boundaries |
| Module 13 | Isolation | Query results depend on transaction snapshots |
| Module 17 | Physical storage | Rows are stored in pages and heap relations |
| Module 18 | System catalogues | Database metadata can also be queried |
| Module 19 | Views | Views provide reusable query interfaces |
| Module 20 | Schema evolution | Query structure depends on the current database schema |

### Important Connection

Previously, we learned how to create and modify database structures.

Now we will learn how to retrieve useful information from those structures.

**Database structure answers where information lives; queries answer which information we need.** 🧠

---

# 🕵️ 3. What Is a Database Query?

Imagine a huge library containing 1,000,000 books. 📚

You enter the library and ask:

> Find all books written by a particular author.

The librarian does not bring you every book.

The librarian searches for the matching books and returns the requested information.

A database query performs a similar task.

It asks the database to retrieve information according to specified conditions.

Example:

```sql
SELECT *
FROM students;
```

This query asks PostgreSQL to retrieve all columns and rows from the `students` table.

## 3.1 Query Anatomy

Consider:

```sql
SELECT name, email
FROM students
WHERE age >= 18;
```

Let's divide it:

```text
SELECT name, email
       |
       v
Which columns do we want?

FROM students
     |
     v
Where does the data come from?

WHERE age >= 18
      |
      v
Which rows should qualify?
```

The complete query means:

> Retrieve the name and email of students whose age is at least 18.

## 3.2 Three Important Questions

Every basic SELECT query answers three questions:

1. **Source:** Where is the data stored?
2. **Selection:** Which rows do we want?
3. **Projection:** Which columns do we want?

These ideas connect directly to relational algebra.

---

# 🧠 4. Understanding Relations, Tuples and Attributes

Before writing queries, let's understand the structure of relational data.

Consider this table:

| student_id | name | age | city |
|---:|---|---:|---|
| 101 | Aman | 20 | Lucknow |
| 102 | Riya | 21 | Delhi |
| 103 | Arjun | 19 | Jaipur |
| 104 | Neha | 22 | Lucknow |

In relational database terminology:

| Term | Meaning |
|---|---|
| Relation | A table-like mathematical structure |
| Tuple | A row |
| Attribute | A column |
| Degree | Number of attributes |
| Cardinality | Number of tuples |

For this example:

- Degree = 4.
- Cardinality = 4.

### Visual Memory Trick

```text
TABLE = RELATION
ROW = TUPLE
COLUMN = ATTRIBUTE

NUMBER OF COLUMNS = DEGREE
NUMBER OF ROWS = CARDINALITY
```

These terms frequently appear in DBMS theory and examinations.

---

# 🏗️ 5. Building Our Practical Database

We will use a university database throughout this module.

Create a practice schema:

```sql
CREATE SCHEMA query_lab;
```

Create students:

```sql
CREATE TABLE query_lab.students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    city TEXT,
    department_id INTEGER,
    email TEXT
);
```

Insert sample records:

```sql
INSERT INTO query_lab.students
    (student_id, name, age, city, department_id, email)
VALUES
    (101, 'Aman', 20, 'Lucknow', 10, 'aman@example.com'),
    (102, 'Riya', 21, 'Delhi', 20, 'riya@example.com'),
    (103, 'Arjun', 19, 'Jaipur', 10, 'arjun@example.com'),
    (104, 'Neha', 22, 'Lucknow', 30, 'neha@example.com'),
    (105, 'Kabir', 20, 'Mumbai', 20, 'kabir@example.com'),
    (106, 'Sara', NULL, 'Delhi', 10, NULL);
```

Create departments:

```sql
CREATE TABLE query_lab.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

Insert departments:

```sql
INSERT INTO query_lab.departments
VALUES
    (10, 'Computer Science'),
    (20, 'Information Technology'),
    (30, 'Electronics');
```

Now we have a small database for experimentation.

Our mission is to retrieve information from it. 🚀

---

# 🔍 6. SELECT — The Main Query Command

`SELECT` is used to retrieve information from database relations.

Basic syntax:

```sql
SELECT column_name
FROM table_name;
```

Example:

```sql
SELECT name
FROM query_lab.students;
```

Expected result:

| name |
|---|
| Aman |
| Riya |
| Arjun |
| Neha |
| Kabir |
| Sara |

Notice that we requested only the `name` column.

The database does not need to return the other columns in the result.

## 6.1 Selecting Multiple Columns

```sql
SELECT
    student_id,
    name,
    email
FROM query_lab.students;
```

Expected structure:

| student_id | name | email |
|---:|---|---|
| 101 | Aman | aman@example.com |
| 102 | Riya | riya@example.com |
| 103 | Arjun | arjun@example.com |
| 104 | Neha | neha@example.com |
| 105 | Kabir | kabir@example.com |
| 106 | Sara | NULL |

The column order in the result follows the SELECT list.

## 6.2 Selecting All Columns With Asterisk

```sql
SELECT *
FROM query_lab.students;
```

The asterisk means all columns.

It is useful when exploring a table or working interactively.

However, in production application queries, explicitly naming required columns is often preferable.

Why?

- It makes the query easier to understand.
- It avoids retrieving unnecessary data.
- It makes the expected result structure clearer.
- It reduces accidental dependence on unrelated columns.
- It can reduce network transfer and application memory usage.

### Engineering Tip

Use `SELECT *` for quick exploration.

Prefer explicit columns for stable application interfaces.

---

# 🧩 7. FROM — Choosing the Data Source

The FROM clause identifies the relation or relations from which the query retrieves data.

Example:

```sql
SELECT name
FROM query_lab.students;
```

Here:

```text
FROM query_lab.students
     |
     v
SOURCE RELATION
```

A source can be:

- A table.
- A view.
- A materialized view.
- A subquery.
- A set-returning function.
- A join expression.
- Other valid table expressions.

## 7.1 Using an Alias

Instead of writing the full table name repeatedly, you can assign an alias.

```sql
SELECT s.name
FROM query_lab.students AS s;
```

Here:

- `students` is the relation.
- `s` is its alias.

You can now write:

```sql
SELECT
    s.student_id,
    s.name,
    s.city
FROM query_lab.students AS s;
```

Aliases are especially useful when working with multiple tables.

## 7.2 Why Do We Need Aliases?

Imagine joining students and departments.

Both tables might contain a column named `department_id`.

Without aliases, references can become confusing.

Using:

```sql
s.department_id
```

and:

```sql
d.department_id
```

makes the source of each column explicit.

---

# 🎯 8. WHERE — Selecting the Required Rows

Now imagine you have 100,000 student records.

You only want students from Lucknow.

You could retrieve every row and filter them in your application.

But that would unnecessarily transfer data.

Instead, use WHERE.

```sql
SELECT *
FROM query_lab.students
WHERE city = 'Lucknow';
```

Expected result:

| student_id | name | city |
|---:|---|---|
| 101 | Aman | Lucknow |
| 104 | Neha | Lucknow |

The WHERE clause specifies which rows satisfy the query condition.

## 8.1 Visualise WHERE

Imagine the table as a collection of boxes.

```text
ALL STUDENT ROWS
       |
       v
CHECK CONDITION
city = 'Lucknow'
       |
       +------------------+
       |                  |
       v                  v
     TRUE               FALSE
       |                  |
       v                  v
  INCLUDE ROW         EXCLUDE ROW
```

This is the conceptual filtering process.

## 8.2 Comparison Operators

| Operator | Meaning | Example |
|---|---|---|
| `=` | Equal | `age = 20` |
| `<>` | Not equal | `age <> 20` |
| `!=` | Not equal | `age != 20` |
| `>` | Greater than | `age > 18` |
| `<` | Less than | `age < 22` |
| `>=` | Greater than or equal | `age >= 18` |
| `<=` | Less than or equal | `age <= 22` |

PostgreSQL supports both `<>` and `!=` as not-equal operators.

The standard SQL spelling is `<>`.

## 8.3 Example: Find Students Older Than 20

```sql
SELECT
    student_id,
    name,
    age
FROM query_lab.students
WHERE age > 20;
```

## 8.4 Example: Find Students From Delhi

```sql
SELECT
    name,
    city
FROM query_lab.students
WHERE city = 'Delhi';
```

Remember that SQL text comparison depends on the applicable collation and operator semantics.

---

# 🧠 9. AND, OR and NOT — Combining Conditions

Sometimes one condition is insufficient.

Suppose you want students:

- From Lucknow.
- Whose age is at least 20.

Use AND.

```sql
SELECT *
FROM query_lab.students
WHERE city = 'Lucknow'
AND age >= 20;
```

Both conditions must evaluate to TRUE.

## 9.1 AND

```text
CONDITION A     CONDITION B      RESULT
---------------------------------------
TRUE            TRUE             TRUE
TRUE            FALSE            FALSE
FALSE           TRUE             FALSE
FALSE           FALSE            FALSE
```

## 9.2 OR

Suppose you want students from either Delhi or Lucknow.

```sql
SELECT *
FROM query_lab.students
WHERE city = 'Delhi'
OR city = 'Lucknow';
```

At least one condition must evaluate to TRUE.

```text
CONDITION A     CONDITION B      RESULT
---------------------------------------
TRUE            TRUE             TRUE
TRUE            FALSE            TRUE
FALSE           TRUE             TRUE
FALSE           FALSE            FALSE
```

## 9.3 NOT

NOT reverses TRUE and FALSE.

```sql
SELECT *
FROM query_lab.students
WHERE NOT city = 'Delhi';
```

This selects rows where the condition evaluates to FALSE.

Rows for which the condition is UNKNOWN are not returned.

We will understand UNKNOWN in the NULL section.

## 9.4 Parentheses Matter

Consider:

```sql
SELECT *
FROM query_lab.students
WHERE city = 'Delhi'
OR city = 'Lucknow'
AND age >= 20;
```

SQL evaluates AND before OR.

So the logical interpretation is:

```sql
WHERE city = 'Delhi'
OR (
    city = 'Lucknow'
    AND age >= 20
);
```

If you want a different meaning, use parentheses:

```sql
SELECT *
FROM query_lab.students
WHERE (
    city = 'Delhi'
    OR city = 'Lucknow'
)
AND age >= 20;
```

### Engineering Rule

When combining multiple conditions, use parentheses to communicate the intended logic clearly.

Do not make readers mentally solve a puzzle. 😂

---

# 🧮 10. Projection and Selection — Connecting SQL to Relational Algebra

Now let's connect practical SQL to mathematical DBMS concepts.

Relational algebra provides formal operations for querying relations.

Two important operations are:

- Selection.
- Projection.

## 10.1 Selection — Choosing Rows

Selection is represented by:

```text
σ
```

Suppose:

```sql
SELECT *
FROM query_lab.students
WHERE age >= 20;
```

Its relational algebra representation is:

```text
σ age >= 20 (students)
```

Selection filters tuples.

## 10.2 Projection — Choosing Columns

Projection is represented by:

```text
π
```

Suppose:

```sql
SELECT name, city
FROM query_lab.students;
```

Its relational algebra representation is:

```text
π name, city (students)
```

Projection selects attributes.

## 10.3 Combining Selection and Projection

SQL:

```sql
SELECT
    name,
    city
FROM query_lab.students
WHERE age >= 20;
```

Relational algebra:

```text
π name, city (
    σ age >= 20 (students)
)
```

Conceptually:

```text
STUDENT RELATION
       |
       v
SELECTION
age >= 20
       |
       v
PROJECTION
name, city
       |
       v
FINAL RESULT
```

### Important Academic Difference

Classical relational algebra generally uses set semantics.

SQL normally uses bag semantics, meaning duplicate rows can remain in results.

Therefore, SQL projection does not automatically remove duplicates.

We will examine this in the DISTINCT section.

---

# 🧬 11. DISTINCT — Removing Duplicate Result Rows

Imagine your university database contains:

| student_id | name | city |
|---:|---|---|
| 101 | Aman | Lucknow |
| 102 | Riya | Delhi |
| 103 | Arjun | Lucknow |
| 104 | Neha | Jaipur |
| 105 | Kabir | Delhi |

Now execute:

```sql
SELECT city
FROM query_lab.students;
```

Result:

```text
Lucknow
Delhi
Lucknow
Jaipur
Delhi
```

Why are cities repeated?

Because multiple students can live in the same city.

SQL preserves duplicate result rows by default.

## 11.1 Use DISTINCT

```sql
SELECT DISTINCT city
FROM query_lab.students;
```

Result:

```text
Lucknow
Delhi
Jaipur
```

Duplicates are eliminated from the final result.

## 11.2 DISTINCT Across Multiple Columns

Consider:

```sql
SELECT DISTINCT city, age
FROM query_lab.students;
```

PostgreSQL considers the combination of selected columns.

For example:

| city | age |
|---|---:|
| Lucknow | 20 |
| Delhi | 21 |
| Lucknow | 19 |
| Delhi | 20 |

Two rows with the same city but different ages are not duplicates.

The entire selected row determines duplicate equivalence.

## 11.3 DISTINCT vs DISTINCT ON

PostgreSQL supports an additional feature:

```sql
SELECT DISTINCT ON (city)
    city,
    student_id,
    name
FROM query_lab.students
ORDER BY city, student_id;
```

This returns one selected row for each distinct city.

The ORDER BY clause determines which row is retained within each group.

Important:

`DISTINCT ON` is PostgreSQL-specific and is not standard SQL.

Without an appropriate ORDER BY, the chosen row is not predictably defined.

---

# 📈 12. ORDER BY — Sorting Query Results

Suppose you want students sorted by age.

Use:

```sql
SELECT
    name,
    age
FROM query_lab.students
ORDER BY age;
```

By default, PostgreSQL uses ascending order.

## 12.1 ASC — Ascending Order

```sql
SELECT
    name,
    age
FROM query_lab.students
ORDER BY age ASC;
```

Example:

```text
19
20
21
22
```

## 12.2 DESC — Descending Order

```sql
SELECT
    name,
    age
FROM query_lab.students
ORDER BY age DESC;
```

Example:

```text
22
21
20
19
```

## 12.3 Sort by Multiple Columns

```sql
SELECT
    name,
    city,
    age
FROM query_lab.students
ORDER BY city ASC, age DESC;
```

Interpretation:

1. First sort by city alphabetically.
2. Within each city, sort by age from highest to lowest.

This is called multi-column ordering.

## 12.4 NULL Ordering

PostgreSQL supports explicit NULL placement.

```sql
SELECT
    name,
    age
FROM query_lab.students
ORDER BY age ASC NULLS LAST;
```

You can also use:

```sql
ORDER BY age DESC NULLS FIRST;
```

PostgreSQL's default behaviour is:

- ASC: NULLS LAST.
- DESC: NULLS FIRST.

Be explicit when NULL placement matters to the application.

## 12.5 Why Is ORDER BY Important?

Without ORDER BY, SQL does not guarantee the order of returned rows.

Even if repeated queries appear to return the same order, you must not depend on that accidental behaviour.

If an application requires a particular order, specify it.

### Professional Rule

Never assume a database result is sorted unless the query explicitly requests sorting.

---

# 🔢 13. LIMIT — Controlling the Number of Rows

Imagine a university dashboard displays the five highest-scoring students.

You do not need every student record.

Use LIMIT.

```sql
SELECT *
FROM query_lab.students
LIMIT 5;
```

This restricts the maximum number of rows returned.

## 13.1 LIMIT With ORDER BY

```sql
SELECT
    name,
    age
FROM query_lab.students
ORDER BY age DESC
LIMIT 3;
```

This requests the three oldest students based on the age values.

If NULL ages are possible, define NULL ordering explicitly.

## 13.2 LIMIT Without ORDER BY

```sql
SELECT *
FROM query_lab.students
LIMIT 3;
```

This returns up to three rows.

But the selected rows are not guaranteed to be the same across executions.

Without ORDER BY, there is no guaranteed ordering.

---

# 📄 14. OFFSET — Skipping Rows

Suppose your application displays ten students per page.

You want:

- Page 1: Rows 1–10.
- Page 2: Rows 11–20.
- Page 3: Rows 21–30.

OFFSET skips a specified number of rows.

Example:

```sql
SELECT *
FROM query_lab.students
ORDER BY student_id
LIMIT 10
OFFSET 10;
```

This skips the first ten rows and returns up to the next ten.

## 14.1 Pagination Formula

For page-based pagination:

```text
OFFSET = (PAGE_NUMBER - 1) × PAGE_SIZE
```

Example:

```text
Page number = 3
Page size   = 10

OFFSET = (3 - 1) × 10
       = 20
```

SQL:

```sql
SELECT *
FROM query_lab.students
ORDER BY student_id
LIMIT 10
OFFSET 20;
```

## 14.2 Why Can Large OFFSET Become Expensive?

Imagine a table contains 10 million records.

You request:

```sql
SELECT *
FROM query_lab.students
ORDER BY student_id
LIMIT 10
OFFSET 9000000;
```

PostgreSQL may need to process and skip a large number of ordered rows before returning the requested page.

This can become inefficient.

## 14.3 Keyset Pagination

For large datasets, applications often use keyset pagination.

Example:

```sql
SELECT *
FROM query_lab.students
WHERE student_id > 5000
ORDER BY student_id
LIMIT 10;
```

The application remembers the last observed key and requests records after it.

This can be more efficient with an appropriate index and a suitable ordering key.

However, keyset pagination has different navigation characteristics from arbitrary page-number pagination.

It is not a universal replacement for OFFSET.

---

# 🧠 15. SQL Logical Query Processing Order

Now comes one of the most important concepts in this module.

Look at this query:

```sql
SELECT
    city,
    COUNT(*) AS total_students
FROM query_lab.students
WHERE age >= 20
GROUP BY city
HAVING COUNT(*) >= 1
ORDER BY total_students DESC
LIMIT 5;
```

The SQL statement begins with SELECT.

But the conceptual logical processing order is different.

A simplified order is:

```text
1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT
6. DISTINCT
7. ORDER BY
8. LIMIT / OFFSET
```

This is a logical model for understanding query semantics, not a literal description of every internal PostgreSQL execution step.

The actual execution plan may use different physical operations and transformations.

## 15.1 Why Does Logical Order Matter?

Consider:

```sql
SELECT
    name,
    age * 2 AS doubled_age
FROM query_lab.students
WHERE doubled_age > 40;
```

This may fail because the SELECT-list alias is not generally available to WHERE.

Why?

Because WHERE is logically processed before the SELECT output expressions.

Instead:

```sql
SELECT
    name,
    age * 2 AS doubled_age
FROM query_lab.students
WHERE age * 2 > 40;
```

Or use a subquery:

```sql
SELECT *
FROM (
    SELECT
        name,
        age * 2 AS doubled_age
    FROM query_lab.students
) AS student_data
WHERE doubled_age > 40;
```

## 15.2 Can ORDER BY Use a SELECT Alias?

Yes.

Example:

```sql
SELECT
    name,
    age * 2 AS doubled_age
FROM query_lab.students
ORDER BY doubled_age DESC;
```

ORDER BY can reference an output-column name or position in supported contexts.

This differs from WHERE.

## 15.3 Why Does GROUP BY Come Before SELECT?

Consider:

```sql
SELECT
    city,
    COUNT(*)
FROM query_lab.students
GROUP BY city;
```

PostgreSQL first forms groups based on city, then computes aggregate results for those groups.

The SELECT list then describes the output.

This is why aggregate functions and grouping must be understood together.

---

# 🕳️ 16. NULL — The Most Misunderstood SQL Value

Now let's study one of the most important SQL concepts.

NULL represents missing, unknown or inapplicable information, depending on the application's data model.

It is not the same as:

- Zero.
- Empty text.
- FALSE.
- An empty array.
- A missing database row.

Consider:

| name | age |
|---|---:|
| Aman | 20 |
| Riya | 21 |
| Sara | NULL |

Sara's age is unknown or missing.

What happens if we write:

```sql
SELECT *
FROM query_lab.students
WHERE age = NULL;
```

It does not correctly identify NULL values.

Why?

Because SQL NULL comparisons follow three-valued logic.

---

# 🔺 17. SQL Three-Valued Logic

In ordinary Boolean logic, we use:

- TRUE.
- FALSE.

SQL introduces another logical result:

- UNKNOWN.

Why?

Because when information is missing, a comparison may not have a known TRUE or FALSE result.

## 17.1 Example

Consider:

```sql
NULL = 20
```

Can PostgreSQL say this is TRUE?

No.

Can it say this is FALSE?

It cannot determine that either.

The result is UNKNOWN.

Similarly:

```sql
NULL = NULL
```

also evaluates to UNKNOWN.

Two missing values are not automatically considered equal.

## 17.2 Three-Valued Logic Table

| Expression | Result |
|---|---|
| `TRUE AND TRUE` | TRUE |
| `TRUE AND FALSE` | FALSE |
| `TRUE AND UNKNOWN` | UNKNOWN |
| `FALSE AND UNKNOWN` | FALSE |
| `TRUE OR UNKNOWN` | TRUE |
| `FALSE OR UNKNOWN` | UNKNOWN |
| `UNKNOWN OR UNKNOWN` | UNKNOWN |
| `NOT UNKNOWN` | UNKNOWN |

## 17.3 Visualise It

```text
             SQL LOGIC
                 |
       +---------+---------+
       |         |         |
       v         v         v
     TRUE      FALSE    UNKNOWN
       |         |         |
       v         v         v
    Known      Known    Insufficient
   positive   negative  information
```

UNKNOWN is not an error.

It is part of SQL's logic model.

---

# 🔍 18. IS NULL and IS NOT NULL

To identify missing values, use:

```sql
SELECT *
FROM query_lab.students
WHERE age IS NULL;
```

To find known values:

```sql
SELECT *
FROM query_lab.students
WHERE age IS NOT NULL;
```

This is the correct way to test for NULL.

## 18.1 Why Does `= NULL` Fail?

Because:

```sql
age = NULL
```

evaluates to UNKNOWN when the comparison involves NULL.

WHERE retains only rows for which its condition evaluates to TRUE.

Rows evaluating to FALSE or UNKNOWN are excluded.

Therefore, `IS NULL` is the appropriate predicate.

## 18.2 IS DISTINCT FROM

PostgreSQL supports a NULL-aware comparison:

```sql
SELECT
    NULL IS DISTINCT FROM NULL;
```

Result:

```text
false
```

Unlike ordinary equality, this operator treats two NULL values as not distinct.

Example:

```sql
SELECT
    20 IS DISTINCT FROM NULL;
```

Result:

```text
true
```

And:

```sql
SELECT
    NULL IS NOT DISTINCT FROM NULL;
```

Result:

```text
true
```

These operators are useful when NULL-safe comparison is required.

---

# 🧮 19. NULL and Arithmetic

Consider:

```sql
SELECT
    NULL + 10;
```

The result is NULL.

Why?

Because the arithmetic result cannot be determined from a missing operand.

Similarly:

```sql
SELECT
    NULL * 5;
```

returns NULL.

This matters in calculations.

Suppose you calculate:

```sql
SELECT
    name,
    age + 5 AS future_age
FROM query_lab.students;
```

For Sara, whose age is NULL, `future_age` will also be NULL.

## 19.1 COALESCE

If you want to substitute a fallback value, use COALESCE.

```sql
SELECT
    name,
    COALESCE(age, 0) AS age_value
FROM query_lab.students;
```

COALESCE returns the first non-NULL argument.

For Sara, the result becomes 0.

However, be careful.

Replacing unknown age with zero may be semantically incorrect.

The database can perform the operation, but your application must choose a meaningful business interpretation.

---

# 🧠 20. WHERE and NULL — A Practical Example

Consider:

```sql
SELECT *
FROM query_lab.students
WHERE age >= 20;
```

What happens to Sara?

Her age is NULL.

The expression:

```sql
NULL >= 20
```

evaluates to UNKNOWN.

WHERE does not return that row.

Now:

```sql
SELECT *
FROM query_lab.students
WHERE NOT (age >= 20);
```

Does this return Sara?

No.

Because:

```sql
NOT UNKNOWN
```

is still UNKNOWN.

This is a very common SQL reasoning trap.

### Important Rule

WHERE includes only rows whose condition evaluates to TRUE.

FALSE and UNKNOWN are excluded.

---

# 🧩 21. SQL Bag Semantics — Why Duplicates Exist

Classical relational algebra generally treats relations as sets.

Sets do not contain duplicate elements.

But SQL normally uses bag semantics, also called multiset semantics.

A bag can contain repeated values.

Consider:

```sql
SELECT city
FROM query_lab.students;
```

If five students live in the same city, that city can appear five times.

SQL preserves these duplicates unless you explicitly remove them.

## 21.1 UNION vs UNION ALL

Consider:

```sql
SELECT city
FROM query_lab.students
WHERE city = 'Delhi'

UNION

SELECT city
FROM query_lab.students
WHERE city = 'Lucknow';
```

UNION removes duplicate result rows.

By contrast:

```sql
SELECT city
FROM query_lab.students
WHERE city = 'Delhi'

UNION ALL

SELECT city
FROM query_lab.students
WHERE city = 'Lucknow';
```

UNION ALL preserves duplicates.

Even when combining queries, duplicate behaviour must be understood.

## 21.2 Why Is UNION ALL Often Cheaper?

UNION generally needs duplicate elimination.

That can require additional sorting or hashing work.

UNION ALL does not perform duplicate elimination.

If duplicates are allowed by the application requirement, UNION ALL can avoid unnecessary work.

---

# 🔬 22. Querying Expressions and Calculated Columns

SQL can calculate values directly in the SELECT list.

Example:

```sql
SELECT
    name,
    age,
    age + 5 AS age_after_five_years
FROM query_lab.students;
```

Here:

- `age` is an existing column.
- `age + 5` is an expression.
- `age_after_five_years` is an output alias.

## 22.1 Arithmetic Operators

| Operator | Meaning |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Modulo |
| `^` | Exponentiation in PostgreSQL |

Example:

```sql
SELECT
    10 + 5 AS addition,
    10 - 5 AS subtraction,
    10 * 5 AS multiplication,
    10 / 5 AS division,
    10 % 3 AS remainder;
```

PostgreSQL's integer division can discard the fractional part.

For example:

```sql
SELECT 5 / 2;
```

returns an integer result of 2.

For decimal division:

```sql
SELECT 5::NUMERIC / 2;
```

returns 2.5.

## 22.2 String Concatenation

PostgreSQL supports:

```sql
SELECT
    name || ' - ' || city AS student_information
FROM query_lab.students;
```

The `||` operator concatenates strings.

If an operand is NULL, the concatenated result is generally NULL.

Use `COALESCE` when a fallback is appropriate.

---

# 🏷️ 23. Column Aliases and Output Naming

Aliases improve readability.

Example:

```sql
SELECT
    student_id AS id,
    name AS student_name,
    city AS residential_city
FROM query_lab.students;
```

Output:

| id | student_name | residential_city |
|---:|---|---|
| 101 | Aman | Lucknow |
| 102 | Riya | Delhi |

Aliases do not rename the original table columns.

They change the names displayed in the query result.

## 23.1 Table Aliases

```sql
SELECT s.name
FROM query_lab.students AS s;
```

Table aliases help distinguish columns from different relations.

## 23.2 Quoted Identifiers

PostgreSQL folds unquoted identifiers to lowercase.

For example:

```sql
SELECT student_id AS StudentID
FROM query_lab.students;
```

The unquoted alias is folded to lowercase.

If you require exact mixed-case naming:

```sql
SELECT student_id AS "StudentID"
FROM query_lab.students;
```

However, quoted mixed-case identifiers can become inconvenient because they must be referenced with matching case and quoting.

Prefer simple lowercase snake_case identifiers in most database designs.

---

# 🧠 24. Query Result Ordering and Determinism

Consider:

```sql
SELECT *
FROM query_lab.students
LIMIT 3;
```

You might observe the same three records every time.

But PostgreSQL does not guarantee that result order.

Why?

The database may use different execution plans, indexes, parallelism or physical access patterns.

Without ORDER BY, the result ordering is unspecified.

## 24.1 Deterministic Ordering

Use:

```sql
SELECT *
FROM query_lab.students
ORDER BY student_id
LIMIT 3;
```

This provides a defined order based on `student_id`.

For stable pagination, use a unique tie-breaker.

For example:

```sql
SELECT *
FROM query_lab.students
ORDER BY city, student_id;
```

If several rows have the same city, student_id determines their relative order.

This is particularly important in applications.

---

# ⚙️ 25. How PostgreSQL Executes SELECT Queries

Now connect our work to Module 05.

When you execute:

```sql
SELECT
    name
FROM query_lab.students
WHERE age >= 20
ORDER BY name
LIMIT 5;
```

PostgreSQL processes the query through its SQL execution pipeline.

A simplified representation is:

```text
SQL STATEMENT
      |
      v
PARSING
      |
      v
SEMANTIC ANALYSIS
      |
      v
QUERY REWRITING
      |
      v
QUERY PLANNING
      |
      v
QUERY EXECUTION
      |
      v
RESULT ROWS
```

## 25.1 Parsing

PostgreSQL checks the SQL syntax and creates a parse representation.

Syntax errors are detected during this stage.

## 25.2 Semantic Analysis

PostgreSQL resolves:

- Table names.
- Column names.
- Data types.
- Operators.
- Functions.
- Permissions.

For example, if you reference a column that does not exist, PostgreSQL can report an error.

## 25.3 Query Rewriting

The rewrite system processes applicable rules and expands views.

We studied views and query rewriting in Module 19.

## 25.4 Planning

PostgreSQL chooses a physical execution strategy.

Possible operations include:

- Sequential Scan.
- Index Scan.
- Index Only Scan.
- Bitmap Heap Scan.
- Sort.
- Limit.
- Other plan nodes.

## 25.5 Execution

The executor performs the selected operations and produces result rows.

The actual execution plan can differ from the apparent order of SQL clauses.

---

# 🔍 26. Inspecting Query Plans

A database engineer should learn to inspect how PostgreSQL executes queries.

Use EXPLAIN:

```sql
EXPLAIN
SELECT *
FROM query_lab.students
WHERE student_id = 101;
```

This displays the estimated execution plan.

For actual execution measurements:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM query_lab.students
WHERE student_id = 101;
```

Remember:

- EXPLAIN does not execute the query.
- EXPLAIN ANALYZE executes it.
- Planner costs are not milliseconds.
- Buffer reads do not necessarily represent physical disk reads.
- An index does not guarantee an index scan.
- Small tables may be scanned sequentially.

We already studied the detailed mechanics in Modules 05, 07 and 08.

The goal here is to connect basic query writing with performance investigation.

---

# 🏢 27. Industry Scenario — Building a Student Dashboard

Imagine a university dashboard.

It requires:

1. Total students.
2. Students from Lucknow.
3. Students aged 20 or above.
4. Students ordered alphabetically.
5. Only the first ten results.

A possible query:

```sql
SELECT
    student_id,
    name,
    age,
    city
FROM query_lab.students
WHERE age >= 20
ORDER BY name ASC, student_id ASC
LIMIT 10;
```

This query demonstrates:

- Projection.
- Selection.
- Sorting.
- Deterministic tie-breaking.
- Result limiting.

Now imagine the dashboard needs distinct cities:

```sql
SELECT DISTINCT city
FROM query_lab.students
WHERE city IS NOT NULL
ORDER BY city;
```

And the application needs students with missing email addresses:

```sql
SELECT
    student_id,
    name
FROM query_lab.students
WHERE email IS NULL;
```

These are small examples of real application querying.

---

# ⚠️ 28. Common Mistakes and Misconceptions

| Mistake | Correct understanding |
|---|---|
| SQL returns rows in a guaranteed order | Ordering requires ORDER BY |
| SELECT * is always best | Explicit columns are often better for application code |
| WHERE can use every SELECT alias | WHERE is logically evaluated before SELECT output aliases |
| NULL = NULL is TRUE | The result is UNKNOWN |
| WHERE includes FALSE and UNKNOWN | WHERE includes only TRUE |
| SQL automatically removes duplicate rows | SQL normally uses bag semantics |
| DISTINCT applies to one column only | It considers the complete selected row |
| LIMIT automatically gives predictable rows | Use ORDER BY for predictable selection |
| OFFSET is always efficient | Large offsets can be expensive |
| Projection always removes duplicates | SQL projection normally preserves duplicates |
| UNION and UNION ALL are identical | UNION removes duplicates; UNION ALL preserves them |
| EXPLAIN ANALYZE is a harmless estimate | It actually executes the query |
| An index guarantees index usage | The planner chooses a plan based on estimated costs |

---

# 🎓 29. AKTU Semester Examination Preparation

These concepts connect directly with SQL, relational algebra, relational model terminology and query processing. 📚

## Important Definitions

**1. Query**

A request made to a database to retrieve or manipulate information.

**2. SELECT**

A SQL statement used to retrieve data from database relations.

**3. Projection**

A relational algebra operation that selects attributes from a relation.

**4. Selection**

A relational algebra operation that selects tuples satisfying a predicate.

**5. DISTINCT**

A SQL keyword used to eliminate duplicate result rows.

**6. ORDER BY**

A SQL clause used to specify the ordering of query results.

**7. LIMIT**

A PostgreSQL clause that restricts the maximum number of returned rows.

**8. OFFSET**

A PostgreSQL clause that skips a specified number of rows before returning results.

**9. NULL**

A special SQL marker representing missing, unknown or inapplicable information.

**10. Three-Valued Logic**

A logical system containing TRUE, FALSE and UNKNOWN.

**11. Bag Semantics**

A model in which duplicate rows can exist in query results.

**12. Logical Query Processing Order**

The conceptual sequence in which SQL clauses determine query meaning.

## Important Questions

1. Explain the SELECT statement with syntax and examples.
2. Explain the FROM and WHERE clauses.
3. Differentiate selection and projection.
4. Explain relational algebra operations with examples.
5. What is DISTINCT?
6. Differentiate UNION and UNION ALL.
7. Explain ORDER BY with ASC and DESC.
8. Explain LIMIT and OFFSET.
9. What is SQL three-valued logic?
10. Explain NULL and its comparison behaviour.
11. Differentiate IS NULL and `= NULL`.
12. Explain SQL bag semantics.
13. Explain logical query-processing order.
14. Why is ORDER BY required for deterministic results?
15. Explain how PostgreSQL processes a SELECT query.

## Diagram Practice

Practise drawing:

- SELECT query anatomy.
- Selection and projection.
- WHERE filtering.
- Three-valued logic.
- Logical query-processing order.
- Query execution pipeline.
- OFFSET-based pagination.
- Keyset pagination.
- SQL bag vs set semantics.

---

# 🎯 30. GATE Preparation — Conceptual Reasoning

Focus on these distinctions.

| Concept | Important property |
|---|---|
| Selection | Filters rows |
| Projection | Selects columns |
| SQL SELECT | Preserves duplicates by default |
| DISTINCT | Removes duplicate output rows |
| WHERE | Retains TRUE conditions |
| NULL comparison | Often produces UNKNOWN |
| IS NULL | Correct NULL test |
| ORDER BY | Defines output ordering |
| LIMIT | Restricts returned rows |
| OFFSET | Skips rows |
| UNION | Removes duplicates |
| UNION ALL | Preserves duplicates |
| AND | TRUE only when both operands are TRUE |
| OR | TRUE when at least one operand is TRUE |
| NOT UNKNOWN | UNKNOWN |

## Question 1

Which relational algebra operation selects rows?

**Answer:** Selection, represented by σ.

## Question 2

Which relational algebra operation selects columns?

**Answer:** Projection, represented by π.

## Question 3

Does SQL projection automatically remove duplicates?

**Answer:** No.

## Question 4

What is the result of `NULL = NULL`?

**Answer:** UNKNOWN.

## Question 5

Which clause guarantees query-result ordering?

**Answer:** ORDER BY.

## Question 6

Which operation is used to remove duplicate result rows?

**Answer:** DISTINCT.

## Question 7

What does WHERE do with UNKNOWN?

**Answer:** It does not return that row.

---

# 🧪 31. Independent Engineering Challenges

Time to test your query-engineering skills. 😎

## Challenge A — Student Directory

Write a query that displays:

- Student ID.
- Student name.
- City.

Sort the result alphabetically by student name.

## Challenge B — Age Investigation

Find students whose age is:

- At least 18.
- Less than 22.

Use appropriate conditions.

## Challenge C — Unique Cities

Display every distinct city in the student database.

Exclude NULL city values.

Sort the result alphabetically.

## Challenge D — Missing Information

Find all students who do not have an email address.

Explain why `email = NULL` is incorrect.

## Challenge E — Top Students

Return the five students with the highest age.

Define what should happen if multiple students have the same age.

## Challenge F — Logical Query Processing

Consider:

```sql
SELECT
    city,
    COUNT(*) AS total
FROM query_lab.students
WHERE age >= 18
GROUP BY city
HAVING COUNT(*) > 1
ORDER BY total DESC
LIMIT 5;
```

Explain the conceptual processing order of every clause.

## Challenge G — Relational Algebra

Convert this SQL query into relational algebra:

```sql
SELECT
    name,
    city
FROM query_lab.students
WHERE age >= 20;
```

## Challenge H — Query Review

Review:

```sql
SELECT *
FROM query_lab.students
LIMIT 10;
```

Explain at least three improvements you would make before using this query in a production application.

---

# 🏆 32. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Query fundamentals | Explain what a database query does |
| SELECT | Retrieve required columns |
| FROM | Identify data sources |
| Aliases | Use table and column aliases |
| WHERE | Filter rows correctly |
| Logical operators | Combine predicates correctly |
| Relational algebra | Translate selection and projection |
| DISTINCT | Handle duplicate rows |
| ORDER BY | Produce predictable ordering |
| LIMIT | Restrict result size |
| OFFSET | Understand pagination |
| NULL | Apply correct NULL predicates |
| Three-valued logic | Evaluate UNKNOWN correctly |
| Bag semantics | Explain duplicate preservation |
| Logical query order | Explain SQL clause semantics |
| EXPLAIN | Inspect query plans |
| Query engineering | Write readable and correct SQL |

**Mastery rule:** You should be able to translate a real application requirement into a correct SQL query, explain the result, handle NULL and duplicates, and justify the ordering and filtering decisions. 🧠

---

# 🔗 33. Knowledge Bridge — What Comes Next?

We now understand how SELECT retrieves information, how WHERE filters records and how PostgreSQL handles ordering, duplicates and NULL values. 🚀

But real applications require more sophisticated filtering.

Imagine the university asks:

- Find students whose names begin with A.
- Find students between ages 18 and 22.
- Find students belonging to a list of departments.
- Find students whose email matches a pattern.
- Find students who satisfy a combination of complex conditions.
- Find students whose records match a subquery.

We need a deeper understanding of SQL predicates and filtering expressions.

## Next Module 22

**SQL Filtering, Predicate Logic, Pattern Matching and Advanced WHERE Conditions** 🔍

We will explore:

1. BETWEEN.
2. IN and NOT IN.
3. LIKE and ILIKE.
4. Wildcards `%` and `_`.
5. SIMILAR TO.
6. POSIX regular expressions.
7. IS DISTINCT FROM.
8. Boolean predicates.
9. ANY and ALL.
10. EXISTS.
11. Predicate precedence.
12. NULL behaviour in advanced predicates.
13. Sargability and index-friendly conditions.
14. Practical search and filtering systems.

---

# ❤️ Final Thought — SQL Is How You Ask the Database Intelligent Questions

Imagine your database is a giant library containing millions of records. 📚

SELECT tells the database what information you want.

FROM identifies where that information lives.

WHERE describes which records qualify.

DISTINCT controls duplicate output.

ORDER BY defines the required ordering.

LIMIT controls how much information is returned.

NULL logic helps you reason correctly when information is missing.

These are not merely SQL keywords.

They are the foundations of how applications communicate with relational databases.

**A good database engineer does not simply write queries that execute; they write queries that retrieve exactly the intended information, preserve correct semantics and behave predictably under real workloads.** 🧠

And remember: `SELECT *` is like asking a librarian to bring the entire library when you only wanted one book. 😂📚
