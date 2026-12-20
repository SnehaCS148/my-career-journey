# Module 08 — SELECT, Filtering and Data Retrieval Engineering 🔍

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Module:** 08 of 36  
> **Previous Module:** 07 — INSERT, UPDATE, DELETE and Data Manipulation Engineering  
> **Next Module:** 09 — SQL Expressions, Functions and Conditional Logic

---

# 🎯 1. Mission Briefing — Become a Data Detective

Imagine that your university database contains 100,000 students. 🎓

The university administrator asks:

- Show me all students.
- Find students from semester 3.
- Show students who scored above 85 marks.
- Find a particular student's email.
- Display the top 10 students.
- Find students whose names begin with A.
- Show only active students.
- Find students whose marks are missing.

Will you open the database files manually and search for every student? 😂

Of course not.

You will ask PostgreSQL to retrieve the required information.

That is the job of the SQL `SELECT` statement.

## 1.1 What Will You Learn?

By completing this module, you will be able to:

1. Understand the SELECT statement.
2. Retrieve complete rows and selected columns.
3. Use expressions in SELECT.
4. Rename output columns using aliases.
5. Filter records using WHERE.
6. Use comparison operators.
7. Combine conditions using AND, OR and NOT.
8. Use BETWEEN, IN and NOT IN.
9. Search text using LIKE and ILIKE.
10. Handle NULL values correctly.
11. Sort results using ORDER BY.
12. Limit results using LIMIT and OFFSET.
13. Remove duplicates using DISTINCT.
14. Understand DISTINCT ON.
15. Understand SQL's logical query-processing order.
16. Write practical database queries.
17. Recognise common query mistakes.
18. Understand basic retrieval performance.

---

# 🧠 2. What Is SELECT?

SELECT is an SQL statement used to retrieve data from database objects such as tables and views.

Imagine a table:

```text
university.students

+------------+-------------+----------+---------+
| student_id | full_name   | semester | marks   |
+------------+-------------+----------+---------+
| 101        | Aman Singh  | 3        | 87.50   |
| 102        | Riya Sharma | 4        | 92.00   |
| 103        | Rahul Verma | 2        | 78.50   |
| 104        | Neha Gupta  | 3        | 95.00   |
+------------+-------------+----------+---------+
```

Suppose you need only student names.

You do not need the entire table.

You can ask PostgreSQL:

```sql
SELECT full_name
FROM university.students;
```

Result:

```text
+-------------+
| full_name   |
+-------------+
| Aman Singh  |
| Riya Sharma |
| Rahul Verma |
| Neha Gupta  |
+-------------+
```

You requested one column, so PostgreSQL returned one column.

**SELECT determines what information should appear in your query result.** 🎯

---

# 🗺️ 3. Understand the SELECT Query Structure

A basic SELECT query looks like this:

```sql
SELECT column_name
FROM table_name;
```

Let's visualise it:

```text
          SELECT
             |
             v
      WHAT DO YOU WANT?
             |
             v
          FROM
             |
             v
      WHERE IS THE DATA?
             |
             v
        QUERY RESULT
```

A more complete SELECT statement can contain:

```sql
SELECT
    column1,
    column2
FROM table_name
WHERE condition
GROUP BY column1
HAVING aggregate_condition
ORDER BY column1
LIMIT 10
OFFSET 0;
```

We will understand most of these clauses throughout this module and subsequent modules.

For now, focus on retrieving and filtering individual records.

---

# 🧱 4. Prepare the Practice Environment

We will continue using the university database created in previous modules.

Connect to:

```sql
\c database_engineering_lab
```

Make sure the schema exists:

```sql
CREATE SCHEMA IF NOT EXISTS university;
```

Create the practice table if it does not already exist:

```sql
CREATE TABLE IF NOT EXISTS university.lab_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    full_name TEXT NOT NULL,

    email VARCHAR(255) NOT NULL UNIQUE,

    semester SMALLINT NOT NULL
        CHECK (semester BETWEEN 1 AND 8),

    marks NUMERIC(5,2)
        CHECK (marks BETWEEN 0 AND 100),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

Insert some practice records if the table is empty:

```sql
INSERT INTO university.lab_students (
    full_name,
    email,
    semester,
    marks,
    is_active
)
VALUES
    ('Aman Singh', 'aman.lab@example.com', 3, 87.50, TRUE),
    ('Riya Sharma', 'riya.lab@example.com', 4, 92.00, TRUE),
    ('Rahul Verma', 'rahul.lab@example.com', 2, 78.50, TRUE),
    ('Neha Gupta', 'neha.lab@example.com', 3, 95.00, TRUE),
    ('Kabir Mehta', 'kabir.lab@example.com', 5, 67.00, FALSE),
    ('Ananya Singh', 'ananya.lab@example.com', 3, 89.50, TRUE),
    ('Dev Malhotra', 'dev.lab@example.com', 6, 74.00, TRUE),
    ('Priya Patel', 'priya.lab@example.com', 2, 96.00, TRUE);
```

Important: Execute this seed INSERT only when the table is empty, because the email column has a UNIQUE constraint.

---

# 📋 5. SELECT * — Retrieve All Columns

Suppose you want every column from the student table.

You can use:

```sql
SELECT *
FROM university.lab_students;
```

The asterisk `*` means all columns.

Visualisation:

```text
             SELECT *
                 |
                 v
        +--------+--------+
        |        |        |
        v        v        v
     student_id name   semester
        |        |        |
        +--------+--------+
                 |
                 v
             marks
                 |
                 v
              email
                 |
                 v
             is_active
```

PostgreSQL returns every column in the table's defined column order.

## 5.1 Is SELECT * Always Good?

Not necessarily.

Consider a table containing:

- Student ID.
- Name.
- Email.
- Phone.
- Address.
- Profile metadata.
- Uploaded document metadata.
- Internal application fields.

Suppose your frontend only needs a name and email.

Retrieving every column wastes unnecessary work and may expose information the application does not need.

Prefer:

```sql
SELECT
    full_name,
    email
FROM university.lab_students;
```

### Engineering Rule

Use `SELECT *` for quick exploration and controlled debugging.

For production application queries, explicitly select the columns you need.

---

# 🎯 6. Selecting Specific Columns

You can request multiple columns.

```sql
SELECT
    student_id,
    full_name,
    semester
FROM university.lab_students;
```

Output:

```text
+------------+-------------+----------+
| student_id | full_name   | semester |
+------------+-------------+----------+
| 101        | Aman Singh  | 3        |
| 102        | Riya Sharma | 4        |
| 103        | Rahul Verma | 2        |
+------------+-------------+----------+
```

The actual IDs depend on your database's identity sequence.

Notice that email, marks and other columns are not included.

## 6.1 Column Order

The order of columns in your SELECT list determines their output order.

```sql
SELECT
    email,
    full_name,
    marks
FROM university.lab_students;
```

The result displays email first, then name, then marks.

This does not change the underlying table structure.

---

# 🧮 7. SELECT Expressions — Calculate Without Changing Data

SELECT can calculate expressions.

Imagine a student has scored 80 marks.

You want to display the marks after adding 5 bonus marks.

You do not need to update the original table.

Simply calculate the value in the query.

```sql
SELECT
    full_name,
    marks,
    marks + 5
FROM university.lab_students;
```

The result contains the original marks and a calculated expression.

## 7.1 Arithmetic Operators

PostgreSQL supports common arithmetic operators.

| Operator | Meaning | Example |
|---|---|---|
| + | Addition | `marks + 5` |
| - | Subtraction | `marks - 5` |
| * | Multiplication | `marks * 2` |
| / | Division | `marks / 2` |
| % | Remainder | `10 % 3` |
| ^ | Exponentiation | `2 ^ 3` |

Example:

```sql
SELECT
    10 + 5 AS addition,
    10 - 5 AS subtraction,
    10 * 5 AS multiplication,
    10 / 5 AS division,
    10 % 3 AS remainder,
    2 ^ 3 AS power;
```

PostgreSQL returns the calculated values.

## 7.2 Integer Division

Be careful with integer division.

```sql
SELECT 5 / 2;
```

The result is:

```text
2
```

Why?

Because both operands are integers.

The fractional portion is discarded.

If you need decimal division:

```sql
SELECT 5::NUMERIC / 2;
```

Result:

```text
2.5000000000000000
```

The exact displayed scale can depend on the resulting numeric expression.

## 7.3 Calculate Percentages

Suppose students receive marks out of 100.

```sql
SELECT
    full_name,
    marks,
    (marks / 100) * 100 AS percentage
FROM university.lab_students;
```

This example is intentionally simple because the marks are already expressed on a 100-point scale.

For a general examination with a different maximum score:

```sql
SELECT
    full_name,
    marks,
    (marks / 200) * 100 AS percentage
FROM university.lab_students;
```

The calculation assumes the examination is out of 200.

Always use the actual maximum marks when calculating percentages.

---

# 🏷️ 8. Column Aliases — Give Results Better Names

Suppose you execute:

```sql
SELECT
    marks + 5
FROM university.lab_students;
```

The output column heading may be an expression rather than a friendly name.

You can rename the output using an alias.

```sql
SELECT
    full_name,
    marks + 5 AS bonus_marks
FROM university.lab_students;
```

Now the result contains a readable column name:

```text
+-------------+-------------+
| full_name   | bonus_marks |
+-------------+-------------+
| Aman Singh  | 92.50       |
| Riya Sharma | 97.00       |
+-------------+-------------+
```

## 8.1 AS Keyword

The standard form is:

```sql
SELECT
    expression AS alias_name
FROM table_name;
```

Example:

```sql
SELECT
    full_name AS student_name,
    semester AS current_semester,
    marks AS examination_marks
FROM university.lab_students;
```

## 8.2 Is AS Mandatory?

PostgreSQL allows:

```sql
SELECT
    full_name student_name
FROM university.lab_students;
```

However, using AS makes the intention clearer.

Prefer explicit aliases in maintainable SQL.

## 8.3 Aliases Are Not Permanent Column Changes

This:

```sql
SELECT marks AS examination_score
FROM university.lab_students;
```

does not rename the actual table column.

It only changes the output heading of that query.

---

# 🔍 9. WHERE — Filter the Records

Now we reach one of the most important SQL concepts.

Suppose your database contains 10,000 students.

The administrator asks:

"Show only students from semester 3."

You do not want all 10,000 records.

You want only matching records.

This is called filtering.

PostgreSQL uses:

```sql
WHERE
```

## 9.1 Basic Syntax

```sql
SELECT columns
FROM table_name
WHERE condition;
```

Example:

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

Only students from semester 3 are returned.

## 9.2 Visualise WHERE as a Filter

Imagine a water purifier.

```text
        ALL STUDENT RECORDS
                 |
                 v
          +--------------+
          | WHERE FILTER |
          | semester = 3 |
          +--------------+
                 |
         +-------+-------+
         |               |
         v               v
      MATCHES         DOES NOT MATCH
         |               |
         v               v
      INCLUDED         EXCLUDED
         |
         v
     QUERY RESULT
```

The filter decides which rows qualify.

---

# ⚖️ 10. Comparison Operators

WHERE frequently uses comparison operators.

| Operator | Meaning |
|---|---|
| = | Equal to |
| <> | Not equal to |
| != | Not equal to |
| > | Greater than |
| < | Less than |
| >= | Greater than or equal to |
| <= | Less than or equal to |

## 10.1 Equal To

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

## 10.2 Not Equal To

```sql
SELECT *
FROM university.lab_students
WHERE semester <> 3;
```

`!=` is also accepted by PostgreSQL as a not-equal operator.

## 10.3 Greater Than

```sql
SELECT *
FROM university.lab_students
WHERE marks > 85;
```

## 10.4 Less Than

```sql
SELECT *
FROM university.lab_students
WHERE marks < 80;
```

## 10.5 Greater Than or Equal To

```sql
SELECT *
FROM university.lab_students
WHERE marks >= 90;
```

## 10.6 Less Than or Equal To

```sql
SELECT *
FROM university.lab_students
WHERE marks <= 75;
```

These operators are fundamental to SQL filtering.

---

# 🧩 11. Logical Operators — AND, OR and NOT

Sometimes one condition is not enough.

Suppose you want students who:

- Belong to semester 3.
- Have marks greater than 85.

You need to combine two conditions.

PostgreSQL supports logical operators.

## 11.1 AND

AND requires both conditions to evaluate TRUE.

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3
  AND marks > 85;
```

Visualisation:

```text
Condition A       Condition B
semester = 3      marks > 85
     |                 |
     v                 v
   TRUE              TRUE
     |                 |
     +--------+--------+
              |
              v
             AND
              |
              v
            TRUE
```

Truth table:

| A | B | A AND B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | FALSE |
| FALSE | TRUE | FALSE |
| FALSE | FALSE | FALSE |

If either condition is FALSE, the combined result is FALSE.

## 11.2 OR

OR requires at least one condition to evaluate TRUE.

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3
   OR semester = 4;
```

Truth table:

| A | B | A OR B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE |

## 11.3 NOT

NOT reverses a Boolean result.

```sql
SELECT *
FROM university.lab_students
WHERE NOT is_active;
```

This returns records where `is_active` is FALSE.

## 11.4 Combining Logical Operators

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3
  AND marks > 85
  AND is_active = TRUE;
```

All three conditions must be TRUE.

## 11.5 Parentheses Matter

Consider:

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3
   OR semester = 4
  AND marks > 90;
```

AND has higher precedence than OR.

Therefore, this is interpreted as:

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3
   OR (
       semester = 4
       AND marks > 90
   );
```

If you want a different grouping, use parentheses explicitly.

For example:

```sql
SELECT *
FROM university.lab_students
WHERE (
    semester = 3
    OR semester = 4
)
AND marks > 90;
```

**Engineering rule:** Use parentheses whenever complex logical conditions could be misread.

---

# 📏 12. BETWEEN — Filter Within a Range

Suppose you want students whose marks are between 80 and 90.

You could write:

```sql
SELECT *
FROM university.lab_students
WHERE marks >= 80
  AND marks <= 90;
```

But PostgreSQL provides a shorter expression.

```sql
SELECT *
FROM university.lab_students
WHERE marks BETWEEN 80 AND 90;
```

BETWEEN is inclusive.

That means:

```text
80 <= marks <= 90
```

Both boundary values are included.

## 12.1 NOT BETWEEN

```sql
SELECT *
FROM university.lab_students
WHERE marks NOT BETWEEN 80 AND 90;
```

This returns values outside the specified range, subject to SQL NULL semantics.

## 12.2 Date Range Example

```sql
SELECT *
FROM university.lab_students
WHERE created_at BETWEEN
      TIMESTAMPTZ '2026-01-01 00:00:00+05:30'
  AND TIMESTAMPTZ '2026-12-31 23:59:59+05:30';
```

For timestamp ranges, a half-open interval is often more robust.

Example:

```sql
SELECT *
FROM university.lab_students
WHERE created_at >= TIMESTAMPTZ '2026-01-01 00:00:00+05:30'
  AND created_at <  TIMESTAMPTZ '2027-01-01 00:00:00+05:30';
```

Why?

Because timestamp precision can include fractions of a second, and using an exclusive next-period boundary avoids missing values near the end.

---

# 📦 13. IN — Match Against Multiple Values

Suppose you need students from semesters 2, 3 and 5.

You could write:

```sql
SELECT *
FROM university.lab_students
WHERE semester = 2
   OR semester = 3
   OR semester = 5;
```

Or use IN.

```sql
SELECT *
FROM university.lab_students
WHERE semester IN (2, 3, 5);
```

IN checks whether a value matches any value in the specified list.

## 13.1 NOT IN

```sql
SELECT *
FROM university.lab_students
WHERE semester NOT IN (2, 3, 5);
```

This excludes the specified semesters.

Important NULL warning:

If a NOT IN list contains NULL, the result can become UNKNOWN for values that do not match another list element.

For anti-matching queries involving nullable values, `NOT EXISTS` is often safer.

We will study subqueries and EXISTS in a later module.

## 13.2 IN with Text

```sql
SELECT *
FROM university.lab_students
WHERE full_name IN (
    'Aman Singh',
    'Riya Sharma',
    'Neha Gupta'
);
```

---

# 🔤 14. LIKE — Pattern Matching

Now imagine you want students whose names start with A.

You do not know their complete names.

You need pattern matching.

PostgreSQL supports the LIKE operator.

## 14.1 The Two Important Wildcards

LIKE uses two important wildcard symbols:

| Wildcard | Meaning |
|---|---|
| `%` | Zero or more characters |
| `_` | Exactly one character |

## 14.2 Names Starting With A

```sql
SELECT *
FROM university.lab_students
WHERE full_name LIKE 'A%';
```

Meaning:

```text
A%
|
+-- Starts with A
|
+-- Followed by zero or more characters
```

Matching examples:

```text
Aman
Ananya
Arjun
A
```

## 14.3 Names Ending With A

```sql
SELECT *
FROM university.lab_students
WHERE full_name LIKE '%a';
```

## 14.4 Names Containing "an"

```sql
SELECT *
FROM university.lab_students
WHERE full_name LIKE '%an%';
```

## 14.5 Single-Character Wildcard

```sql
SELECT *
FROM university.lab_students
WHERE full_name LIKE 'A_an';
```

Here `_` represents exactly one character.

For example, the pattern can match `Aman`.

## 14.6 ILIKE — Case-Insensitive Matching

LIKE is case-sensitive according to the relevant collation and pattern-matching rules.

PostgreSQL provides:

```sql
ILIKE
```

for case-insensitive pattern matching.

Example:

```sql
SELECT *
FROM university.lab_students
WHERE full_name ILIKE 'aman%';
```

This can match names beginning with `Aman`, `AMAN`, `aman`, and other case variations.

## 14.7 Escaping Wildcards

Sometimes you want to search for an actual percent symbol rather than treating it as a wildcard.

PostgreSQL supports ESCAPE.

Example:

```sql
SELECT *
FROM some_table
WHERE some_column LIKE '%!%%' ESCAPE '!';
```

The exclamation mark is the escape character.

The pattern searches for text containing an actual `%` character.

---

# 🕳️ 15. NULL — The Most Misunderstood SQL Concept

Now let's discuss something extremely important.

Suppose a student has not submitted examination marks.

What should the database store?

Should it store zero?

No.

Zero means the student scored zero marks.

But NULL means the value is missing, unknown or not available.

These are different meanings.

```text
MARKS

0      → Known value: zero marks
NULL   → Marks are unknown or missing
```

## 15.1 What Is NULL?

NULL represents the absence of an ordinary known value.

It is not:

- Zero.
- Empty text.
- FALSE.
- A blank space.

## 15.2 Why Does This Fail?

Consider:

```sql
SELECT *
FROM university.lab_students
WHERE marks = NULL;
```

This does not correctly identify NULL values.

Why?

Because SQL uses three-valued logic.

A comparison involving NULL generally produces UNKNOWN rather than TRUE or FALSE.

## 15.3 The Three-Valued Logic Model

SQL logical expressions can produce:

```text
TRUE
FALSE
UNKNOWN
```

Visualisation:

```text
              SQL LOGIC
                  |
       +----------+----------+
       |          |          |
       v          v          v
     TRUE       FALSE      UNKNOWN
       |          |          |
       v          v          v
    Known      Known      Missing/
    match      non-match  unknown
```

## 15.4 Correct NULL Check

Use:

```sql
SELECT *
FROM university.lab_students
WHERE marks IS NULL;
```

For non-NULL values:

```sql
SELECT *
FROM university.lab_students
WHERE marks IS NOT NULL;
```

## 15.5 IS DISTINCT FROM

PostgreSQL provides NULL-aware comparison operators.

Example:

```sql
SELECT
    NULL IS DISTINCT FROM NULL;
```

Result:

```text
FALSE
```

Another example:

```sql
SELECT
    NULL IS DISTINCT FROM 10;
```

Result:

```text
TRUE
```

This operator treats NULL as a comparable state for this purpose.

It is useful when comparing potentially missing values.

## 15.6 COALESCE

COALESCE returns the first non-NULL argument.

Example:

```sql
SELECT
    COALESCE(NULL, NULL, 'Available');
```

Result:

```text
Available
```

For student marks:

```sql
SELECT
    full_name,
    COALESCE(marks, 0) AS displayed_marks
FROM university.lab_students;
```

This displays zero when marks are NULL.

But be careful: the displayed zero is a presentation fallback, not proof that the student actually scored zero.

Do not silently replace unknown business data with invented facts.

---

# 🔠 16. ORDER BY — Sorting Your Results

Suppose your university administrator asks:

"Show students from highest marks to lowest marks."

SELECT alone does not guarantee a particular row order.

You need ORDER BY.

## 16.1 Ascending Order

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
ORDER BY marks ASC;
```

ASC means ascending.

For numeric values:

```text
10
20
30
40
50
```

## 16.2 Descending Order

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
ORDER BY marks DESC;
```

DESC means descending.

```text
100
90
80
70
60
```

## 16.3 Default Sorting Direction

If you omit ASC or DESC, PostgreSQL uses ASC.

Therefore:

```sql
ORDER BY marks;
```

is equivalent to:

```sql
ORDER BY marks ASC;
```

## 16.4 Sort by Multiple Columns

Suppose you want:

1. Semester ascending.
2. Marks descending within each semester.

Use:

```sql
SELECT
    full_name,
    semester,
    marks
FROM university.lab_students
ORDER BY
    semester ASC,
    marks DESC;
```

Visualisation:

```text
FIRST SORT
semester ASC
      |
      v
GROUP ORDER
2 → 3 → 4 → 5 → 6
      |
      v
SECOND SORT
marks DESC
      |
      v
SORT WITHIN EACH SEMESTER
```

## 16.5 NULLS FIRST and NULLS LAST

PostgreSQL allows explicit control over NULL ordering.

Example:

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
ORDER BY marks DESC NULLS LAST;
```

This places NULL marks after non-NULL marks.

PostgreSQL's default NULL ordering is:

- ASC → NULLS LAST.
- DESC → NULLS FIRST.

Specify the behaviour explicitly when it matters.

---

# 🏆 17. LIMIT — Control the Number of Results

Suppose your university has 50,000 students.

You want only the top 10 students.

You do not need every row.

Use LIMIT.

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
ORDER BY marks DESC
LIMIT 10;
```

This returns at most ten rows.

## 17.1 Why ORDER BY Matters with LIMIT

Consider:

```sql
SELECT *
FROM university.lab_students
LIMIT 10;
```

This returns ten rows, but it does not guarantee that they are the highest-scoring students.

Without ORDER BY, PostgreSQL does not promise a particular result order.

The database may return rows in an order influenced by its execution plan and storage state.

Correct approach:

```sql
SELECT *
FROM university.lab_students
ORDER BY marks DESC, student_id ASC
LIMIT 10;
```

The second sort key makes the ordering deterministic when marks are equal, assuming student IDs are unique.

---

# 📄 18. OFFSET — Skip Records

Imagine you are displaying students in a paginated interface.

You want:

- Page 1 → First 10 students.
- Page 2 → Next 10 students.
- Page 3 → Next 10 students.

OFFSET skips a specified number of rows.

## 18.1 Basic Example

```sql
SELECT *
FROM university.lab_students
ORDER BY student_id
LIMIT 10
OFFSET 10;
```

This skips the first ten rows and returns up to the next ten.

## 18.2 Pagination Formula

For a page size of 10:

```text
OFFSET = (page_number - 1) × page_size
```

Examples:

| Page | Page Size | OFFSET |
|---|---:|---:|
| 1 | 10 | 0 |
| 2 | 10 | 10 |
| 3 | 10 | 20 |
| 4 | 10 | 30 |
| 5 | 10 | 40 |

## 18.3 Pagination Visualisation

```text
DATABASE RESULTS
       |
       v
+--------------------+
| Page 1: Rows 1–10  |
+--------------------+
| Page 2: Rows 11–20 |
+--------------------+
| Page 3: Rows 21–30 |
+--------------------+
| Page 4: Rows 31–40 |
+--------------------+
```

## 18.4 LIMIT and OFFSET Performance

OFFSET is convenient, but large offsets can become expensive.

For example:

```sql
SELECT *
FROM university.lab_students
ORDER BY student_id
LIMIT 20
OFFSET 100000;
```

PostgreSQL may need to process and skip many qualifying rows before returning the requested page.

For very large datasets, keyset pagination is often more efficient.

We will examine it later in the engineering section.

---

# 🧹 19. DISTINCT — Remove Duplicate Results

Imagine the student table contains these semester values:

```text
3
3
4
2
3
4
5
```

You want to know which semesters are represented.

You do not need every repeated value.

Use DISTINCT.

```sql
SELECT DISTINCT semester
FROM university.lab_students;
```

Result:

```text
2
3
4
5
```

## 19.1 DISTINCT Across Multiple Columns

```sql
SELECT DISTINCT
    semester,
    is_active
FROM university.lab_students;
```

PostgreSQL returns unique combinations of the selected values.

Important: DISTINCT applies to the entire selected row combination, not independently to each column.

## 19.2 DISTINCT and NULL

DISTINCT treats NULL values as duplicates for duplicate-elimination purposes.

Therefore, multiple NULL values in the selected result can be represented by one NULL result row.

## 19.3 DISTINCT vs UNIQUE Constraint

These are different concepts.

| DISTINCT | UNIQUE constraint |
|---|---|
| Operates on query results | Enforces table data integrity |
| Removes duplicate output rows | Prevents conflicting stored values |
| Used in SELECT | Defined in table structure |
| Does not change stored data | Restricts future writes |

---

# 🎯 20. DISTINCT ON — PostgreSQL-Specific Power Feature

PostgreSQL provides a useful extension called DISTINCT ON.

Suppose you want the highest-scoring student from each semester.

A simple DISTINCT may not solve the problem.

You can use:

```sql
SELECT DISTINCT ON (semester)
    semester,
    full_name,
    marks
FROM university.lab_students
ORDER BY
    semester,
    marks DESC,
    student_id;
```

What happens?

1. PostgreSQL groups the output selection by the DISTINCT ON expression.
2. The ORDER BY determines which row is selected from each group.
3. The first row for each distinct semester is returned.

Important: The DISTINCT ON expressions must match the leftmost ORDER BY expressions.

Visualisation:

```text
ALL STUDENTS
     |
     v
SEPARATE BY SEMESTER
     |
     +----------------+
     |                |
     v                v
 SEMESTER 2        SEMESTER 3
     |                |
     v                v
 SORT MARKS         SORT MARKS
 DESCENDING         DESCENDING
     |                |
     v                v
 SELECT FIRST       SELECT FIRST
     |                |
     +--------+-------+
              |
              v
        FINAL RESULT
```

This is useful for:

- Latest record per user.
- Highest score per category.
- Most recent event per device.
- One representative record per group.

---

# 🧠 21. SQL Logical Query Processing Order

This is an important theoretical and practical concept.

Look at this query:

```sql
SELECT
    semester,
    COUNT(*)
FROM university.lab_students
WHERE is_active = TRUE
GROUP BY semester
HAVING COUNT(*) > 1
ORDER BY semester;
```

You might think PostgreSQL executes each clause exactly from top to bottom.

But SQL has a logical processing model.

A simplified logical order is:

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

This is a conceptual model, not a guarantee of the physical execution order chosen by the PostgreSQL planner.

## 21.1 Understand Each Stage

### FROM

Determines the source relation or relations.

```sql
FROM university.lab_students
```

### WHERE

Filters individual input rows.

```sql
WHERE is_active = TRUE
```

### GROUP BY

Forms groups of rows.

```sql
GROUP BY semester
```

### HAVING

Filters groups after aggregation.

```sql
HAVING COUNT(*) > 1
```

### SELECT

Determines the output expressions.

```sql
SELECT semester, COUNT(*)
```

### DISTINCT

Removes duplicate output rows when requested.

### ORDER BY

Sorts the resulting rows.

### LIMIT / OFFSET

Controls which part of the ordered result is returned.

## 21.2 Why Is This Important?

Consider:

```sql
SELECT
    marks * 2 AS doubled_marks
FROM university.lab_students
WHERE doubled_marks > 150;
```

This does not work as expected because the SELECT-list alias is not available to the WHERE clause at that logical stage.

You can write:

```sql
SELECT
    marks * 2 AS doubled_marks
FROM university.lab_students
WHERE marks * 2 > 150;
```

Or use a subquery:

```sql
SELECT *
FROM (
    SELECT
        full_name,
        marks * 2 AS doubled_marks
    FROM university.lab_students
) AS calculated
WHERE doubled_marks > 150;
```

We will study subqueries in a later module.

---

# 🧪 22. NULL and Logical Conditions — A Deeper Look

Let's strengthen an important concept.

SQL uses three-valued logic.

Suppose:

```sql
SELECT NULL = NULL;
```

The result is:

```text
NULL
```

Conceptually, the comparison evaluates to UNKNOWN.

## 22.1 AND with UNKNOWN

| A | B | A AND B |
|---|---|---|
| TRUE | UNKNOWN | UNKNOWN |
| FALSE | UNKNOWN | FALSE |
| UNKNOWN | UNKNOWN | UNKNOWN |

## 22.2 OR with UNKNOWN

| A | B | A OR B |
|---|---|---|
| TRUE | UNKNOWN | TRUE |
| FALSE | UNKNOWN | UNKNOWN |
| UNKNOWN | UNKNOWN | UNKNOWN |

## 22.3 NOT with UNKNOWN

```text
NOT UNKNOWN = UNKNOWN
```

## 22.4 Why Does This Matter in WHERE?

A WHERE condition keeps rows for which the condition evaluates TRUE.

Rows evaluating FALSE or UNKNOWN are not included.

Example:

```sql
SELECT *
FROM university.lab_students
WHERE marks > 80;
```

Rows with NULL marks do not pass this condition.

This is not because NULL means zero.

It is because the comparison evaluates to UNKNOWN.

---

# 🏗️ 23. Practical Query Patterns

Now let's combine our concepts into useful real-world queries.

## Query 1 — Find All Active Students

```sql
SELECT *
FROM university.lab_students
WHERE is_active = TRUE;
```

## Query 2 — Find Students Scoring Above 85

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
WHERE marks > 85;
```

## Query 3 — Find Semester 3 and Semester 4 Students

```sql
SELECT *
FROM university.lab_students
WHERE semester IN (3, 4);
```

## Query 4 — Find Students With Marks Between 80 and 95

```sql
SELECT *
FROM university.lab_students
WHERE marks BETWEEN 80 AND 95;
```

## Query 5 — Find Names Starting With A

```sql
SELECT *
FROM university.lab_students
WHERE full_name ILIKE 'A%';
```

## Query 6 — Find Students With Missing Marks

```sql
SELECT *
FROM university.lab_students
WHERE marks IS NULL;
```

## Query 7 — Display Top Five Students

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
ORDER BY marks DESC, student_id
LIMIT 5;
```

## Query 8 — Display Students With Lowest Marks

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
WHERE marks IS NOT NULL
ORDER BY marks ASC
LIMIT 5;
```

## Query 9 — Display Unique Semesters

```sql
SELECT DISTINCT semester
FROM university.lab_students
ORDER BY semester;
```

## Query 10 — Search for a Specific Email

```sql
SELECT *
FROM university.lab_students
WHERE email = 'aman.lab@example.com';
```

---

# 🏭 24. Industry Engineering — Write Queries for Real Applications

Now let's move beyond textbook SQL.

A database query is often part of a larger software system.

Its design affects application performance, correctness, security and scalability.

## 24.1 Search API

Imagine a learning platform.

The frontend sends:

```text
GET /students?semester=3
```

The backend needs students from semester 3.

A parameterised query could be:

```sql
SELECT
    student_id,
    full_name,
    email,
    marks
FROM university.lab_students
WHERE semester = $1;
```

Here `$1` is PostgreSQL's positional parameter notation in prepared statements and protocol-level parameterised execution.

The application supplies the semester value separately.

This prevents user input from being interpreted as SQL syntax.

## 24.2 Search With Multiple Filters

An application may allow:

- Semester selection.
- Minimum marks.
- Active status.

A query can be:

```sql
SELECT
    student_id,
    full_name,
    semester,
    marks
FROM university.lab_students
WHERE semester = $1
  AND marks >= $2
  AND is_active = $3
ORDER BY marks DESC, student_id;
```

The backend supplies the three parameter values.

## 24.3 Dashboard Query

Imagine an administrator dashboard showing active students.

```sql
SELECT
    student_id,
    full_name,
    semester
FROM university.lab_students
WHERE is_active = TRUE
ORDER BY created_at DESC
LIMIT 20;
```

This retrieves only the columns required by the dashboard.

## 24.4 Avoid Unnecessary Data Transfer

Suppose a user profile table contains a large JSON document.

Your dashboard only needs:

```sql
SELECT
    full_name,
    email
FROM university.lab_students;
```

Selecting unnecessary columns can increase:

- Disk or cache access.
- Memory usage.
- Network transfer.
- Application processing.
- Data exposure.

The benefit depends on the query and storage layout, but selecting only required columns is a good application-design habit.

---

# ⚡ 25. Query Performance Fundamentals

Now we will connect SELECT to PostgreSQL's query execution engine.

When you execute:

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

PostgreSQL needs to find matching rows.

It has different possible execution strategies.

## 25.1 Sequential Scan

A sequential scan reads table pages and examines rows.

Visualisation:

```text
TABLE
 |
 +-- Row 1 → Check
 |
 +-- Row 2 → Check
 |
 +-- Row 3 → Check
 |
 +-- Row 4 → Check
 |
 +-- Row 5 → Check
 |
 +-- ...
 |
 v
MATCHING ROWS
```

This can be efficient for small tables or queries returning a large fraction of the table.

## 25.2 Index Scan

An index provides another way to locate rows.

For example:

```sql
CREATE INDEX idx_lab_students_semester
ON university.lab_students(semester);
```

Now PostgreSQL may use the index for queries filtering by semester.

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

However, creating an index does not force PostgreSQL to use it.

The planner evaluates available execution strategies and estimates their costs.

## 25.3 Inspect the Query Plan

Use:

```sql
EXPLAIN
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

This displays the planned execution strategy.

To execute the query and measure actual execution information:

```sql
EXPLAIN ANALYZE
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

Important:

EXPLAIN ANALYZE actually executes the statement.

For SELECT, this executes the read query.

For data-changing statements, it performs the modification as part of execution, so use a transaction and ROLLBACK if you are experimenting.

## 25.4 Do Not Worship Indexes

An index is not automatically faster.

For example, if 95% of the table matches a condition, reading the table sequentially may be cheaper than using an index and fetching almost every row individually.

Index design requires understanding:

- Table size.
- Selectivity.
- Query pattern.
- Data distribution.
- Index type.
- Cache behaviour.
- Actual execution plans.

We will study indexing deeply in a dedicated module.

---

# 🚀 26. Keyset Pagination — Beyond LIMIT and OFFSET

OFFSET pagination is easy to understand.

But imagine a table containing 20 million records.

A user requests page 500,000.

The database may need to skip a huge number of rows.

Keyset pagination offers another approach.

## 26.1 Example

Suppose student IDs are unique and increasing.

First page:

```sql
SELECT
    student_id,
    full_name
FROM university.lab_students
ORDER BY student_id
LIMIT 10;
```

Assume the last returned ID is:

```text
110
```

Next page:

```sql
SELECT
    student_id,
    full_name
FROM university.lab_students
WHERE student_id > 110
ORDER BY student_id
LIMIT 10;
```

The next query continues after the last seen ID.

## 26.2 Visualisation

```text
OFFSET PAGINATION

Rows 1–1000
     |
     v
Skip 990 rows
     |
     v
Return rows 991–1000


KEYSET PAGINATION

Last seen ID = 990
     |
     v
Find IDs greater than 990
     |
     v
Return next 10 rows
```

## 26.3 Advantages

Keyset pagination can avoid repeatedly scanning and discarding a large number of earlier rows.

It also behaves more predictably when new rows are inserted before the current position.

However, it has limitations:

- It needs a stable ordering key.
- It is less convenient for jumping directly to arbitrary page numbers.
- The ordering columns must be handled carefully.
- For non-unique sort keys, a unique tie-breaker is required.

Example with marks and student IDs:

```sql
SELECT
    student_id,
    full_name,
    marks
FROM university.lab_students
WHERE (marks, student_id) < (90, 150)
ORDER BY
    marks DESC,
    student_id DESC
LIMIT 10;
```

The comparison must match the chosen sort direction and NULL-handling strategy.

For production pagination, cursor design requires deliberate testing.

---

# 🧯 27. Common SELECT Mistakes

| Mistake | Why It Happens | Correct Approach |
|---|---|---|
| `column = NULL` | Misunderstanding NULL | Use IS NULL |
| Missing WHERE | Forgetting the filter | Review the intended row conditions |
| LIMIT without ORDER BY | Assuming a stable default order | Add deterministic ORDER BY |
| Using SELECT * everywhere | Convenience | Select required columns |
| Forgetting parentheses | Operator precedence | Group conditions explicitly |
| Using LIKE for case-insensitive search | Wrong pattern operator | Use ILIKE when appropriate |
| Integer division | Both operands are integers | Cast to NUMERIC when needed |
| NOT IN with NULL | Three-valued logic | Consider NOT EXISTS |
| ORDER BY non-unique column only | Equal values can appear in any relative order | Add a unique tie-breaker |
| Huge OFFSET | Expensive pagination | Consider keyset pagination |

---

# 🔐 28. Data Retrieval and Security

SELECT can expose sensitive information.

Imagine a user logs into an application.

The application should retrieve only the information that user is allowed to see.

Do not assume that hiding a field in the frontend protects the data.

The backend and database access controls must enforce the intended permissions.

## 28.1 Avoid Returning Sensitive Columns

Instead of:

```sql
SELECT *
FROM users.accounts;
```

Prefer:

```sql
SELECT
    user_id,
    username,
    email
FROM users.accounts;
```

when those are the only required fields.

## 28.2 Use Parameterised Queries

Unsafe application pattern:

```python
query = (
    "SELECT * FROM users.accounts "
    "WHERE username = '" + username + "'"
)
```

Safer pattern with psycopg:

```python
cursor.execute(
    """
    SELECT user_id, username, email
    FROM users.accounts
    WHERE username = %s
    """,
    (username,)
)
```

## 28.3 Database Permissions Still Matter

A backend application role should receive only the privileges required for its operations.

For example, a reporting account may need SELECT but not UPDATE or DELETE.

This follows the principle of least privilege.

---

# 🧪 29. Complete Practical Lab — Build a Student Search Engine

Now let's create a mini search system.

## Lab Objective

Write queries that could power a university dashboard.

### Step 1 — Retrieve All Students

```sql
SELECT *
FROM university.lab_students;
```

### Step 2 — Retrieve Selected Columns

```sql
SELECT
    student_id,
    full_name,
    email
FROM university.lab_students;
```

### Step 3 — Filter by Semester

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

### Step 4 — Filter by Marks

```sql
SELECT *
FROM university.lab_students
WHERE marks >= 85;
```

### Step 5 — Combine Conditions

```sql
SELECT *
FROM university.lab_students
WHERE semester = 3
  AND marks >= 85
  AND is_active = TRUE;
```

### Step 6 — Search by Name

```sql
SELECT *
FROM university.lab_students
WHERE full_name ILIKE 'a%';
```

### Step 7 — Search Multiple Semesters

```sql
SELECT *
FROM university.lab_students
WHERE semester IN (2, 3, 5);
```

### Step 8 — Sort by Marks

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
ORDER BY marks DESC, student_id;
```

### Step 9 — Display Top Three

```sql
SELECT
    full_name,
    marks
FROM university.lab_students
ORDER BY marks DESC, student_id
LIMIT 3;
```

### Step 10 — Display Unique Semesters

```sql
SELECT DISTINCT semester
FROM university.lab_students
ORDER BY semester;
```

### Step 11 — Display the Second Page

```sql
SELECT
    student_id,
    full_name
FROM university.lab_students
ORDER BY student_id
LIMIT 5
OFFSET 5;
```

### Step 12 — Inspect Query Execution

```sql
EXPLAIN
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

Then compare with:

```sql
EXPLAIN ANALYZE
SELECT *
FROM university.lab_students
WHERE semester = 3;
```

Record what execution strategy PostgreSQL selected.

---

# 🎓 30. AKTU and GATE Preparation

## Short-Answer Questions

1. Define SELECT.
2. What is the purpose of WHERE?
3. What is an alias?
4. Define comparison operators.
5. What is the difference between AND and OR?
6. Define BETWEEN.
7. What is the purpose of IN?
8. Differentiate LIKE and ILIKE.
9. What is NULL?
10. Why is IS NULL used?
11. Define ORDER BY.
12. Differentiate ASC and DESC.
13. What is LIMIT?
14. What is OFFSET?
15. Define DISTINCT.
16. What is DISTINCT ON?
17. What is keyset pagination?
18. What is the logical query-processing order?

## Long-Answer Questions

1. Explain SELECT with suitable SQL examples.
2. Explain different comparison operators.
3. Explain logical operators with truth tables.
4. Explain BETWEEN, IN and NOT IN.
5. Explain pattern matching using LIKE and ILIKE.
6. Explain NULL and three-valued logic.
7. Explain ORDER BY with multiple columns.
8. Explain LIMIT and OFFSET.
9. Differentiate DISTINCT and UNIQUE.
10. Explain DISTINCT ON in PostgreSQL.
11. Explain SQL logical query-processing order.
12. Discuss query performance and the role of indexes.

## Practical Questions

**Q1.** Display all records from a student table.

**Q2.** Display only student names and marks.

**Q3.** Find students with marks greater than 80.

**Q4.** Find students belonging to semesters 2 and 4.

**Q5.** Find marks between 60 and 90.

**Q6.** Find names beginning with A.

**Q7.** Find records with NULL marks.

**Q8.** Display students in descending order of marks.

**Q9.** Display the top five students.

**Q10.** Display unique semester values.

---

# 🧠 31. Knowledge Mastery Quiz

### Q1. Which SQL statement retrieves data?

**Answer:** SELECT.

### Q2. Which clause filters rows?

**Answer:** WHERE.

### Q3. Which operator requires all combined conditions to be TRUE?

**Answer:** AND.

### Q4. Which operator requires at least one condition to be TRUE?

**Answer:** OR.

### Q5. Is BETWEEN inclusive?

**Answer:** Yes, both boundaries are included.

### Q6. What does `%` represent in LIKE?

**Answer:** Zero or more characters.

### Q7. What does `_` represent in LIKE?

**Answer:** Exactly one character.

### Q8. Which operator performs case-insensitive pattern matching in PostgreSQL?

**Answer:** ILIKE.

### Q9. How do you test for NULL?

**Answer:** IS NULL.

### Q10. What does ORDER BY DESC do?

**Answer:** Sorts values in descending order.

### Q11. What does LIMIT 10 do?

**Answer:** Returns at most ten rows.

### Q12. What does DISTINCT do?

**Answer:** Removes duplicate output rows.

### Q13. Does SELECT without ORDER BY guarantee row order?

**Answer:** No.

### Q14. What is the purpose of keyset pagination?

**Answer:** To retrieve successive pages using a stable ordering key rather than skipping large numbers of rows.

### Q15. What does EXPLAIN ANALYZE do?

**Answer:** Executes the query and reports actual execution information.

---

# 🧪 32. Independent Engineering Challenge

Build a student search and reporting interface using SQL.

## Challenge A — Basic Retrieval

Write queries to:

- Retrieve all students.
- Retrieve names and emails.
- Retrieve names and marks.
- Retrieve student IDs and semesters.

## Challenge B — Filtering

Write queries to:

- Find semester 3 students.
- Find students scoring above 90.
- Find students with marks below 40.
- Find inactive students.
- Find students from semesters 2, 3 and 4.

## Challenge C — Pattern Matching

Write queries to:

- Find names beginning with A.
- Find names ending with a.
- Find names containing `an`.
- Find emails ending with a chosen domain.

## Challenge D — Sorting and Pagination

Write queries to:

- Display students by marks descending.
- Display students by semester and then marks.
- Display the top five students.
- Display the next five students.
- Implement keyset pagination using student IDs.

## Challenge E — NULL Handling

Write queries to:

- Find NULL marks.
- Find non-NULL marks.
- Compare values using IS DISTINCT FROM.
- Display a fallback value using COALESCE.

## Challenge F — DISTINCT

Write queries to:

- Find unique semesters.
- Find unique combinations of semester and active status.
- Find the highest-scoring student per semester using DISTINCT ON.

## Challenge G — Query Analysis

Choose three queries and inspect them using EXPLAIN and EXPLAIN ANALYZE.

Record:

- Execution plan.
- Estimated cost.
- Actual execution time.
- Scan method.
- Rows returned.

Do not assume that the same plan or timing will appear on every machine.

## Challenge H — Mini Project

Build a command-line student search tool using Python and PostgreSQL.

It should support:

1. Search by student ID.
2. Search by name.
3. Filter by semester.
4. Filter by minimum marks.
5. Sort by marks.
6. Paginate results.
7. Return only required fields.
8. Use parameterised queries.

---

# 📊 33. Module 08 Mastery Rubric

| Competency | Evidence |
|---|---|
| SELECT fundamentals | Retrieve complete and selected columns |
| Expressions | Calculate values inside SELECT |
| Aliases | Rename result columns |
| WHERE | Filter records correctly |
| Comparison operators | Use equality and range comparisons |
| Logical operators | Combine conditions correctly |
| BETWEEN | Filter inclusive ranges |
| IN | Match multiple values |
| Pattern matching | Use LIKE and ILIKE |
| NULL handling | Apply three-valued logic correctly |
| ORDER BY | Sort results deterministically |
| LIMIT and OFFSET | Implement pagination |
| DISTINCT | Remove duplicate results |
| DISTINCT ON | Select representative rows |
| Query processing | Explain logical clause order |
| Query analysis | Read basic execution plans |
| Application integration | Write parameterised retrieval queries |

## Completion Criteria

Mark this module complete when you can independently:

- Write SELECT queries without assistance.
- Retrieve specific columns.
- Filter using multiple conditions.
- Use pattern matching.
- Handle NULL correctly.
- Sort query results.
- Implement LIMIT and OFFSET.
- Explain DISTINCT and DISTINCT ON.
- Explain SQL's logical query-processing order.
- Read basic EXPLAIN output.
- Write secure parameterised application queries.

Reading the document is only the beginning.

You must execute the queries, modify them and solve unfamiliar retrieval problems.

---

# 🔗 34. Knowledge Bridge — Module 09

We now know how to retrieve information from PostgreSQL.

But SELECT can do much more than return existing column values.

Imagine you need to:

- Convert a name into uppercase.
- Calculate a student's percentage.
- Combine first name and last name.
- Replace NULL values.
- Categorise marks into grades.
- Extract information from a JSON document.
- Work with dates.
- Count characters.
- Build conditional output.

These tasks introduce SQL expressions and functions.

## Next Module — Module 09: SQL Expressions, Functions and Conditional Logic

We will cover:

1. SQL expressions.
2. String functions.
3. Numeric functions.
4. Date and time functions.
5. Type conversion functions.
6. NULL-handling functions.
7. CASE expressions.
8. Conditional logic.
9. Aggregate-function foundations.
10. Mathematical expressions.
11. JSON functions and operators.
12. Practical data transformation.
13. Function usage in application queries.
14. Performance considerations.

---

# ❤️ 35. Final Engineering Lesson

Remember this mental model:

```text
              DATA RETRIEVAL
                     |
                     v
               SELECT COLUMNS
                     |
                     v
               FILTER ROWS
                     |
                     v
               SORT RESULTS
                     |
                     v
             REMOVE DUPLICATES
                     |
                     v
              LIMIT / PAGINATE
                     |
                     v
              RETURN TO APP
```

A beginner asks:

"How do I fetch all students?"

A database engineer asks:

"Which records are required, which columns should be returned, how should NULL values behave, is the ordering deterministic, can the query use an appropriate index, and is the result safe for this user to access?"

That is the difference between merely knowing SQL and engineering reliable data retrieval. 🧠

And one final warning: `SELECT *` is fine when you're exploring your database, but don't make it your personality. 😂

**Module 08 — SELECT, Filtering and Data Retrieval Engineering: Ask precise questions, retrieve precise answers.** 🚀
