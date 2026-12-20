# Module 10 — Aggregate Functions and Group-Based Data Analysis 📊

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Module:** 10 of 36  
> **Previous Module:** 09 — SQL Expressions, Functions and Conditional Logic  
> **Next Module:** 11 — SQL Joins and Multi-Table Data Retrieval

---

# 🎯 1. Mission Briefing — From Individual Records to Intelligent Reports

Imagine that your university has 5,000 students. 🏫

The university administrator asks you:

1. How many students are enrolled in each semester?
2. What is the average marks score in each semester?
3. Which department has the highest number of students?
4. How many students passed and failed?
5. What is the highest marks score in every department?
6. Which semesters have an average score above 75?

You already know how to retrieve individual records using SELECT. 🧠

But retrieving 5,000 rows and manually counting them is not a good database-engineering approach. 😭

We need PostgreSQL to calculate summaries for us. ⚡

This is where aggregate functions and grouping enter the picture.

## 1.1 The Big Transformation

```text
       INDIVIDUAL DATABASE RECORDS
                    |
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
      Student     Student     Student
        1           2           3
        |           |           |
        +-----------+-----------+
                    |
                    v
           AGGREGATE FUNCTIONS
                    |
          +---------+---------+
          |         |         |
          v         v         v
        COUNT      SUM       AVG
          |         |         |
          +---------+---------+
                    |
                    v
              GROUP BY
                    |
                    v
            GROUPED RESULTS
                    |
                    v
                 HAVING
                    |
                    v
            FILTERED REPORT
```

## 1.2 Learning Outcomes

By the end of this module, you should be able to:

- Understand aggregate functions.
- Use COUNT, SUM, AVG, MIN and MAX.
- Understand how aggregate functions treat NULL.
- Differentiate COUNT(*) and COUNT(column).
- Use DISTINCT inside aggregate functions.
- Understand GROUP BY.
- Group records using one or multiple columns.
- Understand WHERE versus HAVING.
- Filter grouped results using HAVING.
- Perform conditional aggregation.
- Use the FILTER clause.
- Build department-wise and semester-wise reports.
- Understand grouping performance and execution plans.
- Build a practical university analytics engine.

---

# 🧠 2. First Understand the Problem — What Is Aggregation?

Let's use a tiny dataset.

Imagine a classroom containing five students.

| Student | Marks |
|---|---:|
| Aman | 90 |
| Riya | 80 |
| Rahul | 70 |
| Neha | 60 |
| Arjun | 100 |

Suppose your teacher asks:

**What is the average marks score of the class?**

You calculate:

```text
(90 + 80 + 70 + 60 + 100) / 5

= 400 / 5

= 80
```

You took five individual values and converted them into one meaningful result. 🧠

That is the basic idea behind aggregation.

## 2.1 What Is an Aggregate Function?

An aggregate function takes values from multiple rows and calculates a summarized result.

For example:

```sql
SELECT AVG(marks)
FROM university.lab_students;
```

PostgreSQL calculates the average of the non-NULL marks values.

Instead of returning every student's marks, it returns one summary value.

## 2.2 Aggregation as a Data Compression Machine

Think of aggregation like this:

```text
INPUT:

90
80
70
60
100

       |
       v

AGGREGATION:

AVG(marks)

       |
       v

OUTPUT:

80
```

Important: Aggregation does not necessarily compress or modify the original database records. 📌

It produces a calculated result from them.

---

# 🔢 3. The Five Fundamental Aggregate Functions

There are five aggregate functions you must understand extremely well.

| Function | Purpose | Example |
|---|---|---|
| COUNT() | Counts rows or non-NULL values | COUNT(*) |
| SUM() | Calculates total | SUM(marks) |
| AVG() | Calculates average | AVG(marks) |
| MIN() | Finds minimum value | MIN(marks) |
| MAX() | Finds maximum value | MAX(marks) |

Let's understand each one.

## 3.1 COUNT() — Counting Records

Imagine a classroom.

You want to know how many students are registered.

```sql
SELECT COUNT(*)
FROM university.lab_students;
```

Suppose the table contains five rows.

Result:

```text
 count
-------
     5
```

COUNT(*) counts rows.

It does not care whether individual columns contain NULL.

### COUNT(column)

Now consider this table:

| Student | Marks |
|---|---:|
| Aman | 90 |
| Riya | 80 |
| Rahul | NULL |
| Neha | 60 |
| Arjun | NULL |

Execute:

```sql
SELECT COUNT(marks)
FROM university.lab_students;
```

Result:

```text
3
```

Why?

Because COUNT(column) counts only non-NULL values.

### Visualisation

```text
          MARKS COLUMN
               |
       +-------+-------+
       |       |       |
       v       v       v
      90      80      NULL
       |       |       |
       v       v       v
     COUNT   COUNT   IGNORE
       |       |       |
       +-------+       |
               |       |
               v       v
              TOTAL = 2
```

The complete table might have five records, but only three non-NULL marks values.

### COUNT(*) vs COUNT(column)

| Feature | COUNT(*) | COUNT(column) |
|---|---|---|
| Counts rows | Yes | Only rows with non-NULL column values |
| Counts NULL column values | Yes | No |
| Common use | Total records | Available values |
| Example | Total students | Evaluated students |

### Practical Example

```sql
SELECT
    COUNT(*) AS total_students,
    COUNT(marks) AS evaluated_students
FROM university.lab_students;
```

This gives you two different insights from one query.

**Engineering lesson:** Total records and records with available data are not necessarily the same thing. 🧠

---

## 3.2 SUM() — Calculating the Total

SUM() adds all non-NULL input values.

```sql
SELECT SUM(marks)
FROM university.lab_students;
```

Suppose the marks are:

```text
90 + 80 + 70 + 60 + 100
```

Result:

```text
400
```

### Practical Example

```sql
SELECT
    SUM(marks) AS total_marks
FROM university.lab_students;
```

### Important NULL Behaviour

Suppose every marks value is NULL.

```sql
SELECT SUM(marks)
FROM university.lab_students;
```

Result:

```text
NULL
```

It does not automatically return zero.

If you require zero when no non-NULL values exist:

```sql
SELECT
    COALESCE(SUM(marks), 0) AS total_marks
FROM university.lab_students;
```

Remember that this is a presentation or calculation choice, not proof that the actual total is zero.

---

## 3.3 AVG() — Calculating the Average

AVG() calculates the arithmetic mean of non-NULL input values.

Formula:

```text
             Sum of Values
Average = --------------------
             Number of Values
```

Example:

```text
Marks = 90, 80, 70, 60, 100

Average = 400 / 5

Average = 80
```

SQL:

```sql
SELECT AVG(marks)
FROM university.lab_students;
```

### Important: AVG Ignores NULL

Consider:

```text
90, 80, NULL, 60
```

PostgreSQL calculates:

```text
(90 + 80 + 60) / 3

= 230 / 3

= 76.666...
```

It does not divide by four.

### Displaying Two Decimal Places

```sql
SELECT
    ROUND(AVG(marks), 2) AS average_marks
FROM university.lab_students;
```

Result might look like:

```text
76.67
```

### Common Mistake

Do not calculate an average by dividing SUM(column) by COUNT(*), unless you have deliberately handled NULL values.

For the average of non-NULL marks, the correct denominator is COUNT(marks).

---

## 3.4 MIN() — Finding the Smallest Value

MIN() returns the smallest non-NULL input value.

```sql
SELECT MIN(marks)
FROM university.lab_students;
```

Example:

```text
90, 80, 70, 60, 100

MIN = 60
```

MIN() can also work with suitable text, date and other comparable data types.

For text, the result follows the applicable collation and ordering rules.

---

## 3.5 MAX() — Finding the Largest Value

MAX() returns the largest non-NULL input value.

```sql
SELECT MAX(marks)
FROM university.lab_students;
```

Example:

```text
90, 80, 70, 60, 100

MAX = 100
```

MAX() can also operate on suitable date and text values.

---

# 🧪 4. Let's Run All Five Functions Together

Execute:

```sql
SELECT
    COUNT(*) AS total_students,
    COUNT(marks) AS evaluated_students,
    SUM(marks) AS total_marks,
    AVG(marks) AS average_marks,
    MIN(marks) AS minimum_marks,
    MAX(marks) AS maximum_marks
FROM university.lab_students;
```

You may receive a result like:

| total_students | evaluated_students | total_marks | average_marks | minimum_marks | maximum_marks |
|---:|---:|---:|---:|---:|---:|
| 5 | 5 | 400 | 80.00 | 60 | 100 |

The exact values depend on your actual table data.

Notice something interesting.

One SQL query can generate multiple analytical measurements.

This is the foundation of database reporting.

---

# 🧩 5. DISTINCT Inside Aggregate Functions

Now imagine that your university has students from several departments.

| Student | Department |
|---|---|
| Aman | CSE |
| Riya | CSE |
| Rahul | ECE |
| Neha | CSE |
| Arjun | ECE |

Question:

How many different departments exist?

A normal COUNT(*) would count all five records.

But we want the number of unique department values.

Use COUNT(DISTINCT column).

```sql
SELECT
    COUNT(DISTINCT department)
FROM university.lab_students;
```

Result:

```text
2
```

Because the unique departments are:

```text
CSE
ECE
```

## 5.1 DISTINCT with Other Aggregates

Consider:

```sql
SELECT
    AVG(DISTINCT marks)
FROM university.lab_students;
```

This calculates the average using unique non-NULL marks values.

For example:

```text
Input:

80, 80, 90, 90, 100

Distinct values:

80, 90, 100

Average:

90
```

This is different from the ordinary average.

### Important Distinction

```sql
SELECT DISTINCT department
FROM university.lab_students;
```

Returns unique department rows.

Whereas:

```sql
SELECT COUNT(DISTINCT department)
FROM university.lab_students;
```

Returns one number representing the number of distinct non-NULL departments.

---

# 🧠 6. GROUP BY — The Most Important Concept in This Module

Now we reach the heart of group-based analysis.

Imagine a university containing students from three departments.

| Student | Department | Marks |
|---|---|---:|
| Aman | CSE | 90 |
| Riya | CSE | 80 |
| Rahul | ECE | 70 |
| Neha | ECE | 60 |
| Arjun | ME | 100 |
| Priya | ME | 90 |

The university asks:

**What is the average marks score of each department?**

You could manually separate students into groups.

But PostgreSQL can do it automatically.

This is the purpose of GROUP BY.

## 6.1 What Is GROUP BY?

GROUP BY combines rows that share the same values in specified grouping expressions.

Aggregate functions can then calculate summaries for each group.

### Visualisation — The Sorting Boxes

Imagine three boxes.

```text
                  ALL STUDENTS
                       |
          +------------+------------+
          |            |            |
          v            v            v
        CSE           ECE           ME
          |            |            |
      +---+---+    +---+---+    +---+---+
      |       |    |       |    |       |
      v       v    v       v    v       v
     Aman    Riya Rahul   Neha  Arjun  Priya
      90      80   70      60   100     90
      |       |    |       |    |       |
      +---+---+    +---+---+    +---+---+
          |            |            |
          v            v            v
       AVG = 85     AVG = 65     AVG = 95
```

GROUP BY department creates the logical groups.

AVG(marks) calculates a result for each group.

## 6.2 Basic GROUP BY Syntax

```sql
SELECT
    grouping_column,
    AGGREGATE_FUNCTION(column)
FROM table_name
GROUP BY grouping_column;
```

## 6.3 Department-Wise Average Marks

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM university.lab_students
GROUP BY department;
```

Possible result:

| department | average_marks |
|---|---:|
| CSE | 85 |
| ECE | 65 |
| ME | 95 |

The actual output order is not guaranteed unless you use ORDER BY.

### Why Does GROUP BY Work?

PostgreSQL identifies rows with matching department values.

Then it calculates the average for each group independently.

You do not have to write separate queries for CSE, ECE and ME.

One GROUP BY query handles all departments.

---

# 🔬 7. GROUP BY with COUNT()

Let's count students in each department.

```sql
SELECT
    department,
    COUNT(*) AS student_count
FROM university.lab_students
GROUP BY department;
```

Possible result:

| department | student_count |
|---|---:|
| CSE | 2 |
| ECE | 2 |
| ME | 2 |

This is department-wise counting.

## 7.1 GROUP BY with SUM()

```sql
SELECT
    department,
    SUM(marks) AS total_marks
FROM university.lab_students
GROUP BY department;
```

## 7.2 GROUP BY with MIN() and MAX()

```sql
SELECT
    department,
    MIN(marks) AS lowest_marks,
    MAX(marks) AS highest_marks
FROM university.lab_students
GROUP BY department;
```

## 7.3 Multiple Aggregates in One Query

```sql
SELECT
    department,
    COUNT(*) AS total_students,
    COUNT(marks) AS evaluated_students,
    AVG(marks) AS average_marks,
    MIN(marks) AS minimum_marks,
    MAX(marks) AS maximum_marks,
    SUM(marks) AS total_marks
FROM university.lab_students
GROUP BY department;
```

This is a useful analytical query.

One group produces several summary measurements.

---

# 🧱 8. GROUP BY Using Multiple Columns

Now suppose your university contains multiple semesters and departments.

Example:

| Student | Department | Semester | Marks |
|---|---|---:|---:|
| Aman | CSE | 3 | 90 |
| Riya | CSE | 3 | 80 |
| Rahul | CSE | 5 | 70 |
| Neha | ECE | 3 | 60 |
| Arjun | ECE | 5 | 100 |
| Priya | ECE | 5 | 90 |

The university asks:

What is the average marks score for each department in each semester?

Grouping only by department is insufficient.

Grouping only by semester is also insufficient.

We need both columns.

```sql
SELECT
    department,
    semester,
    AVG(marks) AS average_marks
FROM university.lab_students
GROUP BY
    department,
    semester;
```

## 8.1 Visualisation

```text
                 ALL STUDENTS
                       |
               GROUP BY DEPARTMENT
                       |
          +------------+------------+
          |                         |
          v                         v
         CSE                       ECE
          |                         |
     GROUP BY SEMESTER         GROUP BY SEMESTER
          |                         |
       +--+--+                   +--+--+
       |     |                   |     |
       v     v                   v     v
     Sem 3 Sem 5               Sem 3 Sem 5
       |     |                   |     |
       v     v                   v     v
     AVG   AVG                 AVG   AVG
```

Each unique combination of department and semester becomes a group.

## 8.2 Important Rule

When using GROUP BY, every selected expression must generally be:

1. Included in the GROUP BY clause.
2. Used inside an aggregate function.
3. Otherwise supported by PostgreSQL's functional-dependency rules.

For beginner-level query writing, follow this safe pattern:

```sql
SELECT
    department,
    semester,
    AVG(marks)
FROM university.lab_students
GROUP BY
    department,
    semester;
```

Avoid selecting an ungrouped, non-aggregated column.

For example, this is generally invalid:

```sql
SELECT
    department,
    full_name,
    AVG(marks)
FROM university.lab_students
GROUP BY department;
```

Why?

A department can contain multiple student names.

PostgreSQL cannot choose one arbitrary student's name as the representative for that department.

---

# 🕳️ 9. GROUP BY and NULL Values

NULL handling becomes especially important during grouping.

Consider:

| Student | Department |
|---|---|
| Aman | CSE |
| Riya | CSE |
| Rahul | ECE |
| Neha | NULL |
| Arjun | NULL |

Execute:

```sql
SELECT
    department,
    COUNT(*) AS student_count
FROM university.lab_students
GROUP BY department;
```

PostgreSQL creates one group for the NULL department values.

Possible result:

| department | student_count |
|---|---:|
| CSE | 2 |
| ECE | 1 |
| NULL | 2 |

Important:

GROUP BY treats NULL grouping values as belonging to the same group.

This does not mean NULL values are equal under ordinary SQL equality comparison.

It is a special grouping behaviour.

## 9.1 Display a Friendly Label

```sql
SELECT
    COALESCE(department, 'Not Assigned') AS department_name,
    COUNT(*) AS student_count
FROM university.lab_students
GROUP BY department;
```

This produces a readable label for the NULL group.

---

# 🔍 10. WHERE vs HAVING — The Most Common Confusion

This distinction is extremely important.

Let's understand it through a classroom example.

Imagine that you have 100 students.

You first want to consider only students who scored at least 40.

After that, you want to calculate each department's average.

Finally, you want to display only departments whose average is above 75.

This involves two different filtering operations.

- WHERE filters individual rows.
- HAVING filters groups after grouping and aggregation.

## 10.1 WHERE — Filter Before Grouping

Example:

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM university.lab_students
WHERE marks >= 40
GROUP BY department;
```

Conceptually:

```text
         ALL STUDENT ROWS
                 |
                 v
              WHERE
           marks >= 40
                 |
                 v
         REMAINING ROWS
                 |
                 v
              GROUP BY
             department
                 |
                 v
             AVG(marks)
                 |
                 v
              RESULT
```

Rows with marks below 40 are removed before groups are calculated.

Rows with NULL marks also do not pass `marks >= 40`, because the comparison evaluates to UNKNOWN.

## 10.2 HAVING — Filter After Grouping

Example:

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM university.lab_students
GROUP BY department
HAVING AVG(marks) > 75;
```

Conceptually:

```text
         ALL STUDENT ROWS
                 |
                 v
              GROUP BY
             department
                 |
                 v
          CALCULATE AVG
                 |
                 v
               HAVING
          AVG(marks) > 75
                 |
                 v
           FILTERED GROUPS
                 |
                 v
               RESULT
```

Here, all groups are formed and their averages are calculated.

Then only groups with an average above 75 are returned.

## 10.3 Direct Comparison

| Feature | WHERE | HAVING |
|---|---|---|
| Purpose | Filters rows | Filters groups |
| Logical stage | Before grouping | After grouping |
| Can filter ordinary columns | Yes | Yes, if valid in grouped query |
| Can filter aggregate results | Not directly | Yes |
| Common use | marks >= 40 | AVG(marks) > 75 |

### Memory Trick

```text
WHERE  = WHICH ROWS?
HAVING = WHICH GROUPS?
```

Simple. Effective. Exam-friendly. 😂

---

# 🧪 11. WHERE and HAVING Together

Now let's combine both.

Requirement:

- Consider only students who scored at least 40.
- Group them by department.
- Calculate average marks.
- Show departments whose average exceeds 75.

```sql
SELECT
    department,
    COUNT(*) AS eligible_students,
    AVG(marks) AS average_marks
FROM university.lab_students
WHERE marks >= 40
GROUP BY department
HAVING AVG(marks) > 75
ORDER BY average_marks DESC;
```

### Execution Concept

```text
       ORIGINAL TABLE
              |
              v
       WHERE marks >= 40
              |
              v
       ELIGIBLE STUDENTS
              |
              v
       GROUP BY department
              |
              v
       CALCULATE AGGREGATES
              |
              v
       HAVING AVG(marks) > 75
              |
              v
       ORDER BY average_marks
              |
              v
          FINAL REPORT
```

This is a standard analytical SQL pattern.

---

# 🧮 12. Conditional Aggregation

Now let's solve a real reporting problem.

The university wants:

- Total students.
- Number of students who passed.
- Number of students who failed.
- Number of students whose results are pending.

You could write separate queries for each measurement.

But SQL can calculate all of them together.

This technique is called conditional aggregation.

## 12.1 The Idea

Imagine this data:

| Student | Marks |
|---|---:|
| Aman | 90 |
| Riya | 35 |
| Rahul | 70 |
| Neha | NULL |
| Arjun | 25 |

Rules:

```text
Marks >= 40  → Pass
Marks < 40   → Fail
Marks NULL   → Pending
```

We can use CASE inside aggregate functions.

## 12.2 Count Passed Students

```sql
SELECT
    COUNT(
        CASE
            WHEN marks >= 40 THEN 1
        END
    ) AS passed_students
FROM university.lab_students;
```

Why does this work?

- Passing students produce 1.
- Other rows produce NULL.
- COUNT(expression) ignores NULL.
- Only passing students are counted.

## 12.3 Count Failed Students

```sql
SELECT
    COUNT(
        CASE
            WHEN marks < 40 THEN 1
        END
    ) AS failed_students
FROM university.lab_students;
```

## 12.4 Count Pending Results

```sql
SELECT
    COUNT(
        CASE
            WHEN marks IS NULL THEN 1
        END
    ) AS pending_students
FROM university.lab_students;
```

## 12.5 All Three in One Query

```sql
SELECT
    COUNT(*) AS total_students,

    COUNT(
        CASE
            WHEN marks >= 40 THEN 1
        END
    ) AS passed_students,

    COUNT(
        CASE
            WHEN marks < 40 THEN 1
        END
    ) AS failed_students,

    COUNT(
        CASE
            WHEN marks IS NULL THEN 1
        END
    ) AS pending_students

FROM university.lab_students;
```

One query, four measurements.

This is extremely useful for dashboards and administrative reports.

---

# ⚡ 13. The FILTER Clause — A Cleaner Alternative

PostgreSQL supports the FILTER clause for aggregate functions.

It allows a condition to be applied to an individual aggregate.

Example:

```sql
SELECT
    COUNT(*) AS total_students,

    COUNT(*) FILTER (
        WHERE marks >= 40
    ) AS passed_students,

    COUNT(*) FILTER (
        WHERE marks < 40
    ) AS failed_students,

    COUNT(*) FILTER (
        WHERE marks IS NULL
    ) AS pending_students

FROM university.lab_students;
```

This is a more direct way to express conditional aggregation.

## 13.1 FILTER with SUM()

Suppose a sales table contains:

- Product.
- Amount.
- Status.

You want total completed sales and total pending sales.

```sql
SELECT
    SUM(amount) FILTER (
        WHERE status = 'completed'
    ) AS completed_revenue,

    SUM(amount) FILTER (
        WHERE status = 'pending'
    ) AS pending_revenue

FROM sales;
```

## 13.2 FILTER with AVG()

```sql
SELECT
    AVG(marks) FILTER (
        WHERE semester = 3
    ) AS semester_three_average,

    AVG(marks) FILTER (
        WHERE semester = 5
    ) AS semester_five_average

FROM university.lab_students;
```

The FILTER clause controls which rows contribute to each aggregate.

It does not remove rows from the complete query result in the same way WHERE does.

---

# 🧠 14. GROUP BY with Conditional Aggregation

Now combine grouping and conditional aggregation.

Requirement:

For every department, calculate:

- Total students.
- Passing students.
- Failing students.
- Pending results.
- Average marks.

```sql
SELECT
    department,

    COUNT(*) AS total_students,

    COUNT(*) FILTER (
        WHERE marks >= 40
    ) AS passed_students,

    COUNT(*) FILTER (
        WHERE marks < 40
    ) AS failed_students,

    COUNT(*) FILTER (
        WHERE marks IS NULL
    ) AS pending_students,

    ROUND(AVG(marks), 2) AS average_marks

FROM university.lab_students

GROUP BY department

ORDER BY department;
```

This is a powerful reporting query.

It produces one row per department.

Each row contains multiple analytical measurements.

---

# 📈 15. Advanced Grouping Awareness — ROLLUP

Now let's explore a more advanced grouping concept.

Suppose your university wants:

1. Department-wise student counts.
2. A grand total across all departments.

You can calculate these using GROUP BY ROLLUP.

```sql
SELECT
    department,
    COUNT(*) AS student_count
FROM university.lab_students
GROUP BY ROLLUP(department);
```

The output includes:

- One row for each department.
- An additional grand-total row.

Conceptually:

```text
DEPARTMENT SUMMARY

CSE  → 120 Students
ECE  → 100 Students
ME   →  80 Students
--------------------
TOTAL → 300 Students
```

The actual output contains NULL in the department column for the grand-total row.

Do not automatically interpret every NULL in a ROLLUP result as missing source data.

It may represent a subtotal or total level.

## 15.1 ROLLUP with Multiple Columns

```sql
SELECT
    department,
    semester,
    COUNT(*) AS student_count
FROM university.lab_students
GROUP BY ROLLUP(
    department,
    semester
);
```

This produces multiple levels of aggregation:

- Department and semester.
- Department subtotal.
- Grand total.

## 15.2 GROUPING() Function

How do you distinguish an actual NULL department from a NULL introduced by ROLLUP?

Use GROUPING().

```sql
SELECT
    department,
    semester,
    COUNT(*) AS student_count,
    GROUPING(department) AS department_total,
    GROUPING(semester) AS semester_total
FROM university.lab_students
GROUP BY ROLLUP(
    department,
    semester
);
```

A GROUPING result of 1 indicates that the column was omitted at that grouping level.

A result of 0 indicates that the column participates in that grouping level.

This becomes useful in multi-level reports.

---

# 🧩 16. CUBE and GROUPING SETS — Awareness

PostgreSQL supports additional grouping operations.

These are useful for more complex analytical reporting.

## 16.1 CUBE

CUBE calculates grouping combinations across the specified dimensions.

```sql
SELECT
    department,
    semester,
    COUNT(*) AS student_count
FROM university.lab_students
GROUP BY CUBE(
    department,
    semester
);
```

For two grouping dimensions, the result includes:

- Department and semester combinations.
- Department subtotals.
- Semester subtotals.
- Grand total.

## 16.2 GROUPING SETS

GROUPING SETS allows you to explicitly specify the grouping combinations you need.

```sql
SELECT
    department,
    semester,
    COUNT(*) AS student_count
FROM university.lab_students
GROUP BY GROUPING SETS (
    (department),
    (semester),
    ()
);
```

This produces:

- Department-wise totals.
- Semester-wise totals.
- Grand total.

### Comparison

| Feature | Purpose |
|---|---|
| GROUP BY | Normal grouping |
| ROLLUP | Hierarchical subtotals |
| CUBE | All combinations of grouping dimensions |
| GROUPING SETS | Explicit grouping combinations |

These features are useful when building complex reports without writing multiple independent aggregation queries.

---

# 🏗️ 17. Complete Practical Lab — DHritii University Analytics Engine

Now let's build a small reporting engine.

We will use the university student table.

## Step 1 — Inspect the Data

```sql
SELECT *
FROM university.lab_students;
```

Confirm that the table contains the expected columns.

Our examples assume the following columns:

- student_id
- full_name
- department
- semester
- marks
- created_at

If your existing table uses different names, adapt the queries accordingly.

## Step 2 — Overall University Summary

```sql
SELECT
    COUNT(*) AS total_students,
    COUNT(marks) AS evaluated_students,
    COALESCE(SUM(marks), 0) AS total_marks,
    ROUND(AVG(marks), 2) AS university_average,
    MIN(marks) AS lowest_marks,
    MAX(marks) AS highest_marks
FROM university.lab_students;
```

## Step 3 — Department-Wise Summary

```sql
SELECT
    department,
    COUNT(*) AS total_students,
    ROUND(AVG(marks), 2) AS average_marks,
    MIN(marks) AS minimum_marks,
    MAX(marks) AS maximum_marks
FROM university.lab_students
GROUP BY department
ORDER BY average_marks DESC NULLS LAST;
```

## Step 4 — Semester-Wise Summary

```sql
SELECT
    semester,
    COUNT(*) AS total_students,
    ROUND(AVG(marks), 2) AS average_marks
FROM university.lab_students
GROUP BY semester
ORDER BY semester;
```

## Step 5 — Department and Semester Summary

```sql
SELECT
    department,
    semester,
    COUNT(*) AS student_count,
    ROUND(AVG(marks), 2) AS average_marks
FROM university.lab_students
GROUP BY
    department,
    semester
ORDER BY
    department,
    semester;
```

## Step 6 — Find High-Performing Departments

```sql
SELECT
    department,
    ROUND(AVG(marks), 2) AS average_marks
FROM university.lab_students
GROUP BY department
HAVING AVG(marks) >= 75
ORDER BY average_marks DESC;
```

## Step 7 — Department-Wise Pass and Fail Report

```sql
SELECT
    department,

    COUNT(*) AS total_students,

    COUNT(*) FILTER (
        WHERE marks >= 40
    ) AS passed_students,

    COUNT(*) FILTER (
        WHERE marks < 40
    ) AS failed_students,

    COUNT(*) FILTER (
        WHERE marks IS NULL
    ) AS pending_students

FROM university.lab_students

GROUP BY department

ORDER BY department;
```

## Step 8 — Complete University Analytics Query

```sql
SELECT
    department,

    semester,

    COUNT(*) AS total_students,

    COUNT(marks) AS evaluated_students,

    COUNT(*) FILTER (
        WHERE marks >= 40
    ) AS passed_students,

    COUNT(*) FILTER (
        WHERE marks < 40
    ) AS failed_students,

    COUNT(*) FILTER (
        WHERE marks IS NULL
    ) AS pending_students,

    ROUND(AVG(marks), 2) AS average_marks,

    MIN(marks) AS minimum_marks,

    MAX(marks) AS maximum_marks,

    SUM(marks) AS total_marks

FROM university.lab_students

GROUP BY
    department,
    semester

ORDER BY
    department,
    semester;
```

You have now created a multi-dimensional academic reporting query.

This is the kind of query used as a foundation for administrative dashboards and reporting systems.

---

# 🏭 18. Industry Engineering — Where Is GROUP BY Used?

Aggregation is not limited to university databases.

Almost every large software system needs it.

## 18.1 E-Commerce

An e-commerce company wants daily revenue.

```sql
SELECT
    DATE_TRUNC('day', created_at) AS sales_day,
    SUM(total_amount) AS daily_revenue
FROM orders
GROUP BY DATE_TRUNC('day', created_at)
ORDER BY sales_day;
```

## 18.2 Banking

A bank wants to calculate transaction totals by transaction type.

```sql
SELECT
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_amount
FROM bank_transactions
GROUP BY transaction_type;
```

## 18.3 SaaS Applications

A SaaS platform wants to count active users by subscription plan.

```sql
SELECT
    subscription_plan,
    COUNT(*) AS active_users
FROM subscriptions
WHERE status = 'active'
GROUP BY subscription_plan;
```

## 18.4 Learning Platforms

A learning platform wants to calculate course-wise completion counts.

```sql
SELECT
    course_id,
    COUNT(*) AS enrolled_students
FROM course_enrollments
GROUP BY course_id;
```

These are simplified examples, but they demonstrate the role of aggregation in real applications.

---

# ⚙️ 19. Performance Engineering — How GROUP BY Works Internally

Understanding SQL syntax is only the beginning.

A database engineer should also understand how PostgreSQL executes aggregation.

PostgreSQL may use different execution strategies depending on the query, available indexes, statistics, memory and estimated costs.

Two important aggregation strategies are:

- Hash Aggregate.
- Group Aggregate.

## 19.1 Hash Aggregate

Imagine PostgreSQL putting rows into logical buckets based on their grouping values.

For example:

```text
CSE → Bucket 1
ECE → Bucket 2
ME  → Bucket 3
```

As rows are processed, aggregate states are updated for each group.

Conceptual diagram:

```text
              INPUT ROWS
                   |
                   v
             HASH FUNCTION
                   |
         +---------+---------+
         |         |         |
         v         v         v
       CSE       ECE        ME
      BUCKET    BUCKET     BUCKET
         |         |         |
         v         v         v
       COUNT     COUNT      COUNT
       AVG       AVG        AVG
         |         |         |
         +---------+---------+
                   |
                   v
             GROUP RESULTS
```

Hash aggregation can be efficient when the grouping state fits comfortably in memory.

If memory is insufficient, PostgreSQL may need to spill data to temporary files.

## 19.2 Group Aggregate

A GroupAggregate plan processes rows ordered by their grouping keys.

It can consume rows belonging to the same group together.

The required ordering may come from:

- An existing index.
- An earlier plan node.
- An explicit Sort operation.

Conceptually:

```text
            INPUT ROWS
                 |
                 v
           ORDER BY GROUP KEY
                 |
                 v
          GROUPAGGREGATE
                 |
          +------+------+
          |      |      |
          v      v      v
         CSE    ECE     ME
          |      |      |
          v      v      v
        RESULT RESULT  RESULT
```

This is a conceptual illustration, not a guarantee that PostgreSQL will always sort the input.

## 19.3 Inspect the Execution Plan

Use:

```sql
EXPLAIN
SELECT
    department,
    COUNT(*),
    AVG(marks)
FROM university.lab_students
GROUP BY department;
```

For actual execution statistics:

```sql
EXPLAIN ANALYZE
SELECT
    department,
    COUNT(*),
    AVG(marks)
FROM university.lab_students
GROUP BY department;
```

Look for plan nodes such as:

- HashAggregate.
- GroupAggregate.
- Sort.
- Seq Scan.
- Index Scan.

The actual plan depends on your data and database configuration.

## 19.4 Why Does GROUP BY Sometimes Become Slow?

Possible reasons include:

1. A very large input table.
2. A high number of distinct groups.
3. Expensive expressions used as grouping keys.
4. Poorly estimated row counts.
5. Memory pressure.
6. Temporary-file spills.
7. Expensive joins before aggregation.
8. Inefficient query design.

## 19.5 work_mem and Aggregation

PostgreSQL's work_mem controls memory available to certain query operations.

It is relevant to operations such as sorting and hash-based processing.

But remember:

work_mem is not one global memory pool allocated only once per database.

It can be used by multiple operations and sessions.

Increasing it without understanding workload concurrency can increase overall memory consumption significantly.

Do not blindly increase it just because one aggregation query is slow.

## 19.6 Indexes and GROUP BY

An index can sometimes help PostgreSQL obtain rows in useful grouping order.

However, an index does not guarantee a faster aggregation.

For example:

```sql
CREATE INDEX idx_students_department
ON university.lab_students(department);
```

Then inspect:

```sql
EXPLAIN ANALYZE
SELECT
    department,
    COUNT(*)
FROM university.lab_students
GROUP BY department;
```

PostgreSQL may still prefer a sequential scan and hash aggregation.

That can be the correct choice.

**Engineering rule:** Measure execution plans before changing indexes or memory settings.

---

# ⚠️ 20. Common Mistakes and Debugging

| Mistake | Why It Is Wrong | Correct Approach |
|---|---|---|
| Using COUNT(column) to count all rows | NULL values are ignored | Use COUNT(*) |
| Assuming SUM of no non-NULL values is zero | SUM returns NULL | Use COALESCE if appropriate |
| Using WHERE with AVG() directly | WHERE filters rows, not aggregate results | Use HAVING |
| Selecting an ungrouped column | The value may be ambiguous | Group it or aggregate it |
| Forgetting ORDER BY | Group output order is unspecified | Add ORDER BY |
| Assuming NULL values form separate groups | NULL grouping values form one group | Understand GROUP BY NULL behaviour |
| Confusing COUNT(DISTINCT) with COUNT(*) | One counts unique values | Choose based on requirement |
| Using AVG incorrectly | NULL denominator assumptions may be wrong | Understand COUNT(column) |
| Overusing DISTINCT | Can add unnecessary work and hide data problems | Use only when uniqueness is required |
| Blindly increasing work_mem | May increase concurrent memory use | Inspect actual execution plan |

## 20.1 Common Error — Column Must Appear in GROUP BY

Incorrect:

```sql
SELECT
    department,
    full_name,
    AVG(marks)
FROM university.lab_students
GROUP BY department;
```

Possible error:

```text
column "full_name" must appear in the GROUP BY clause
or be used in an aggregate function
```

Why?

One department may have multiple names.

There is no single unambiguous name for the entire department group.

Correct:

```sql
SELECT
    department,
    AVG(marks)
FROM university.lab_students
GROUP BY department;
```

Or, if you genuinely need student-level details, use a query structure appropriate to that requirement.

---

# 🧪 21. Independent Practical Exercises

Do not copy the previous queries directly.

Try to write each query yourself.

## Exercise A — Basic Aggregation

1. Count all student records.
2. Count students with available marks.
3. Calculate total marks.
4. Calculate average marks.
5. Find the minimum marks.
6. Find the maximum marks.
7. Calculate the average using unique marks values.

## Exercise B — GROUP BY

1. Count students by department.
2. Calculate average marks by department.
3. Calculate total marks by semester.
4. Find the maximum marks in each department.
5. Find the minimum marks in each semester.
6. Group by both department and semester.
7. Count students by department and semester.

## Exercise C — WHERE and HAVING

1. Consider students with marks above 50 and calculate department averages.
2. Display departments with an average above 75.
3. Consider only evaluated students and count them by semester.
4. Display departments having at least 10 students.
5. Display departments whose maximum marks are at least 90.

## Exercise D — Conditional Aggregation

1. Count passing students.
2. Count failing students.
3. Count pending results.
4. Calculate all three counts in one query.
5. Calculate pass counts by department.
6. Calculate fail counts by semester.
7. Use FILTER instead of CASE.

## Exercise E — Advanced Grouping

1. Generate a department-wise report using ROLLUP.
2. Generate department and semester subtotals.
3. Use GROUPING() to identify subtotal rows.
4. Explore CUBE.
5. Use GROUPING SETS to generate department totals and semester totals.

---

# 🏗️ 22. Mini Project — DHritii Academic Analytics Dashboard

Build a reporting layer for a university database.

The goal is to generate useful analytical information without manually processing thousands of individual records.

## Required Report 1 — University Overview

Display:

- Total students.
- Evaluated students.
- Pending results.
- Total marks.
- Average marks.
- Highest marks.
- Lowest marks.

## Required Report 2 — Department Performance

For each department, display:

- Total students.
- Average marks.
- Maximum marks.
- Minimum marks.
- Total marks.
- Passing students.
- Failing students.

## Required Report 3 — Semester Performance

For each semester, display:

- Total students.
- Average marks.
- Highest marks.
- Lowest marks.
- Passing students.

## Required Report 4 — Department and Semester Comparison

Display average marks for every department-semester combination.

## Required Report 5 — Performance Classification

Classify students into:

```text
90–100 → Outstanding
80–89  → Excellent
70–79  → Good
60–69  → Average
40–59  → Needs Improvement
Below 40 → At Risk
NULL → Pending Evaluation
```

Calculate the number of students in each category.

## Required Report 6 — High-Performing Departments

Display only departments satisfying your selected average-mark threshold.

Use HAVING.

## Required Report 7 — Management Summary

Use ROLLUP or GROUPING SETS to produce departmental subtotals and an overall total.

## Engineering Documentation

Document:

1. Which aggregate functions you used.
2. Why GROUP BY was necessary.
3. How you handled NULL values.
4. Why you chose WHERE or HAVING.
5. How conditional aggregation works.
6. Whether ROLLUP was useful.
7. Which queries were expensive.
8. What you learned from EXPLAIN ANALYZE.

---

# 🎓 23. AKTU and GATE Preparation

## Short-Answer Questions

1. Define an aggregate function.
2. Explain COUNT().
3. Differentiate COUNT(*) and COUNT(column).
4. Explain SUM().
5. Define AVG().
6. Explain MIN() and MAX().
7. What is DISTINCT?
8. Define GROUP BY.
9. What is HAVING?
10. Differentiate WHERE and HAVING.
11. What is conditional aggregation?
12. Explain the FILTER clause.
13. What is ROLLUP?
14. What is CUBE?
15. What are GROUPING SETS?
16. Explain GROUPING().
17. How does GROUP BY handle NULL values?
18. What is HashAggregate?
19. What is GroupAggregate?
20. What is the purpose of EXPLAIN ANALYZE?

## Long-Answer Questions

1. Explain aggregate functions with examples.
2. Explain GROUP BY with suitable examples.
3. Explain GROUP BY using multiple columns.
4. Differentiate WHERE and HAVING with examples.
5. Explain conditional aggregation.
6. Explain the FILTER clause in PostgreSQL.
7. Explain ROLLUP, CUBE and GROUPING SETS.
8. Discuss NULL handling in aggregate functions.
9. Explain how PostgreSQL executes grouped queries.
10. Discuss performance considerations for GROUP BY operations.

## Practical Questions

**Q1.** Write a query to count all students.

**Q2.** Write a query to calculate average marks.

**Q3.** Write a query to calculate department-wise student counts.

**Q4.** Write a query to calculate semester-wise average marks.

**Q5.** Write a query to display departments having an average score greater than 75.

**Q6.** Write a query to count passing and failing students using conditional aggregation.

**Q7.** Write a query using COUNT(DISTINCT department).

**Q8.** Write a query using GROUP BY with two columns.

**Q9.** Write a query using ROLLUP.

**Q10.** Explain the difference between HashAggregate and GroupAggregate.

---

# 🧠 24. Knowledge Mastery Quiz

### Q1. Which aggregate function counts all rows?

**Answer:** COUNT(*).

### Q2. Does COUNT(column) count NULL values?

**Answer:** No.

### Q3. Which function calculates an average?

**Answer:** AVG().

### Q4. Does AVG ignore NULL values?

**Answer:** Yes.

### Q5. Which clause groups rows?

**Answer:** GROUP BY.

### Q6. Which clause filters grouped results?

**Answer:** HAVING.

### Q7. Which clause filters individual rows before grouping?

**Answer:** WHERE.

### Q8. What does COUNT(DISTINCT department) calculate?

**Answer:** The number of unique non-NULL department values.

### Q9. Can GROUP BY use multiple columns?

**Answer:** Yes.

### Q10. How does GROUP BY handle NULL grouping values?

**Answer:** NULL grouping values are placed into one group.

### Q11. What is conditional aggregation?

**Answer:** Calculating aggregate results using conditions inside aggregate expressions.

### Q12. What does FILTER do?

**Answer:** It restricts the input rows for a particular aggregate function.

### Q13. What does ROLLUP produce?

**Answer:** Hierarchical subtotals and a grand total.

### Q14. What does CUBE produce?

**Answer:** Aggregation results for combinations of the specified grouping dimensions.

### Q15. Which PostgreSQL plan node is associated with hash-based aggregation?

**Answer:** HashAggregate.

---

# 📊 25. Module 10 Mastery Rubric

| Competency | Evidence |
|---|---|
| COUNT | Correctly count rows and non-NULL values |
| SUM | Calculate totals |
| AVG | Calculate averages |
| MIN/MAX | Identify minimum and maximum values |
| DISTINCT | Count unique values |
| GROUP BY | Group records by one column |
| Multi-column grouping | Group by multiple dimensions |
| WHERE | Filter individual records |
| HAVING | Filter aggregated groups |
| Conditional aggregation | Calculate multiple conditional metrics |
| FILTER | Apply aggregate-specific filtering |
| ROLLUP | Generate hierarchical totals |
| CUBE | Understand multidimensional grouping |
| GROUPING SETS | Generate selected grouping combinations |
| Execution plans | Inspect aggregation plans |
| Practical engineering | Build a university analytics report |

## Completion Criteria

Mark this module complete when you can independently:

- Use all five fundamental aggregate functions.
- Explain their NULL behaviour.
- Differentiate COUNT(*) and COUNT(column).
- Use DISTINCT inside aggregates.
- Write single-column GROUP BY queries.
- Write multi-column GROUP BY queries.
- Explain WHERE versus HAVING.
- Use conditional aggregation.
- Use the FILTER clause.
- Understand ROLLUP, CUBE and GROUPING SETS.
- Read basic aggregate execution plans.
- Build a working academic analytics report.

Remember: Watching someone write GROUP BY queries is not the same as being able to design them independently. 😎

---

# 🔗 26. Knowledge Bridge — Module 11

We can now analyse records and calculate summaries.

But there is one major limitation.

Imagine that your university stores information in separate tables:

```text
STUDENTS
--------
student_id
full_name
department_id

DEPARTMENTS
-----------
department_id
department_name

ENROLLMENTS
-----------
enrollment_id
student_id
course_id

COURSES
-------
course_id
course_name
```

Suppose the university asks:

**Display each student's name along with their department name and enrolled course.**

The required information is distributed across multiple tables.

How do we combine it?

This is the purpose of SQL JOIN operations.

## Next Module — Module 11: SQL Joins and Multi-Table Data Retrieval

We will explore:

1. Why relational databases use multiple tables.
2. Primary keys and foreign keys in relationships.
3. INNER JOIN.
4. LEFT JOIN.
5. RIGHT JOIN.
6. FULL OUTER JOIN.
7. CROSS JOIN.
8. SELF JOIN.
9. Multi-table joins.
10. Join conditions and cardinality.
11. NULL behaviour in outer joins.
12. JOIN versus subquery.
13. JOIN performance and execution plans.
14. Practical university database integration.

---

# ❤️ 27. Final Engineering Lesson

Let's summarise the complete concept.

```text
                 DATABASE RECORDS
                        |
                        v
                 AGGREGATE FUNCTIONS
                        |
           +------------+------------+
           |            |            |
           v            v            v
         COUNT         SUM          AVG
           |            |            |
           +------------+------------+
                        |
                        v
                     GROUP BY
                        |
                        v
                GROUP-BASED RESULTS
                        |
                        v
                     HAVING
                        |
                        v
                  FILTERED GROUPS
                        |
                        v
                    ORDER BY
                        |
                        v
                 FINAL ANALYTICS
```

A beginner asks:

"How many students are there?"

A database engineer asks:

"How many students are enrolled in each department, how many have completed evaluation, what is the average performance, which groups need attention, and how can the database calculate these metrics efficiently?"

That is the difference between merely writing SQL and engineering database queries. 🧠

And one final warning: GROUP BY is powerful, but don't group every column in the table just because you're feeling adventurous. 😂

**Module 10 — Aggregate Functions and Group-Based Data Analysis: Turn thousands of records into meaningful insights.** 🚀
