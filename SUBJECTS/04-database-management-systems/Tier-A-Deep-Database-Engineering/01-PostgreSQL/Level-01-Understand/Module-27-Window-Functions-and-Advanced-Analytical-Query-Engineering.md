# PostgreSQL L1 — Module 27: Window Functions and Advanced Analytical Query Engineering 🪟

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 26 — SQL Set Operations  
> **Next Module:** Module 28 — SQL Functions, Expressions and Operators

---

# 🎯 1. Mission Briefing — SQL That Can See Beyond One Row

Imagine a university database containing examination records. 🎓

The examination department asks you to generate a report containing:

- Every student's marks.
- The average marks of their department.
- Their rank within their department.
- The previous student's marks.
- The difference between their marks and the previous student.
- The running total of marks.

Here is the challenge.

You must calculate all these values without removing individual student records.

A normal GROUP BY creates groups and produces summarized rows.

But we need something different.

We need SQL to calculate information across related rows while retaining the individual rows.

That is exactly what **window functions** do. 🧠

## 1.1 What You Will Learn

By the end of this module, you will understand:

1. What window functions are.
2. Why analytical queries need them.
3. The OVER clause.
4. PARTITION BY.
5. ORDER BY inside OVER.
6. Window frames.
7. Aggregate window functions.
8. ROW_NUMBER().
9. RANK().
10. DENSE_RANK().
11. NTILE().
12. LAG().
13. LEAD().
14. FIRST_VALUE().
15. LAST_VALUE().
16. NTH_VALUE().
17. Running totals.
18. Moving averages.
19. Ranking within groups.
20. Window functions versus GROUP BY.
21. PostgreSQL execution and performance considerations.

---

# 🌉 2. Knowledge Bridge — What Have We Already Learned?

Let's connect this module with previous concepts. 🔗

| Module | Previous concept | Connection to window functions |
|---|---|---|
| 21 | SELECT | Retrieve individual rows |
| 22 | Filtering | Select analytical input rows |
| 23 | JOIN | Combine related records |
| 24 | Aggregation | Calculate summaries |
| 25 | Subqueries and CTEs | Structure analytical calculations |
| 26 | Set operations | Combine compatible result sets |
| 27 | Window functions | Analyse relationships across rows |

Our learning progression:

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
GROUP BY
  |
  v
SUBQUERY / CTE
  |
  v
SET OPERATIONS
  |
  v
WINDOW FUNCTIONS
  |
  v
ADVANCED ANALYTICS
```

**We are moving from retrieving data to analysing data across rows.** 📊

---

# 🧠 3. First Understand the Problem — GROUP BY vs Window Functions

Suppose we have this examination table:

| Student | Department | Marks |
|---|---|---:|
| Aman | CSE | 85 |
| Riya | CSE | 95 |
| Arjun | CSE | 75 |
| Neha | IT | 90 |
| Kabir | IT | 70 |
| Sara | IT | 80 |

The university wants the average marks of each department.

We can use GROUP BY:

```sql
SELECT
    department,
    AVG(marks) AS department_average
FROM examination_results
GROUP BY department;
```

Result:

| Department | Department Average |
|---|---:|
| CSE | 85 |
| IT | 80 |

Notice something.

We started with six student records but received only two rows.

The individual student information disappeared from the output because GROUP BY combines rows into groups.

But what if the university wants this?

| Student | Department | Marks | Department Average |
|---|---|---:|---:|
| Aman | CSE | 85 | 85 |
| Riya | CSE | 95 | 85 |
| Arjun | CSE | 75 | 85 |
| Neha | IT | 90 | 80 |
| Kabir | IT | 70 | 80 |
| Sara | IT | 80 | 80 |

We need the department average without losing individual students.

A window function solves this.

```sql
SELECT
    student_name,
    department,
    marks,
    AVG(marks) OVER (
        PARTITION BY department
    ) AS department_average
FROM examination_results;
```

Now every student remains in the output.

## 3.1 Visualise the Difference

**GROUP BY:**

```text
6 STUDENT ROWS
      |
      v
 GROUP BY
      |
      v
2 DEPARTMENT ROWS
```

**WINDOW FUNCTION:**

```text
6 STUDENT ROWS
      |
      v
WINDOW CALCULATION
      |
      v
6 STUDENT ROWS
+ DEPARTMENT AVERAGE
```

### The Most Important Difference

| GROUP BY | Window Functions |
|---|---|
| Combines rows into groups | Retains individual rows |
| Produces grouped results | Produces values associated with individual rows |
| Aggregates rows | Analyses rows across a defined window |
| Used for summaries | Used for analytics and comparisons |

**Memory trick:** GROUP BY compresses groups; window functions analyse groups without deleting their individual rows. 🧠

---

# 🏗️ 4. Prepare Our Practice Database

We will build a university examination analytics system. 🎓

Create the schema:

```sql
CREATE SCHEMA IF NOT EXISTS window_functions_lab;
```

Create the students table:

```sql
CREATE TABLE window_functions_lab.students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    semester INTEGER NOT NULL
);
```

Insert students:

```sql
INSERT INTO window_functions_lab.students
VALUES
    (101, 'Aman', 'CSE', 3),
    (102, 'Riya', 'CSE', 3),
    (103, 'Arjun', 'CSE', 3),
    (104, 'Neha', 'IT', 3),
    (105, 'Kabir', 'IT', 3),
    (106, 'Sara', 'IT', 3),
    (107, 'Dev', 'ECE', 3),
    (108, 'Ishita', 'ECE', 3);
```

Create the examination results table:

```sql
CREATE TABLE window_functions_lab.examination_results (
    result_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES
        window_functions_lab.students(student_id),
    subject TEXT NOT NULL,
    marks NUMERIC(5,2),
    examination_date DATE NOT NULL
);
```

Insert examination results:

```sql
INSERT INTO window_functions_lab.examination_results
VALUES
    (1, 101, 'DBMS', 85, '2026-01-10'),
    (2, 102, 'DBMS', 95, '2026-01-10'),
    (3, 103, 'DBMS', 75, '2026-01-10'),
    (4, 104, 'DBMS', 90, '2026-01-10'),
    (5, 105, 'DBMS', 70, '2026-01-10'),
    (6, 106, 'DBMS', 80, '2026-01-10'),
    (7, 107, 'DBMS', 88, '2026-01-10'),
    (8, 108, 'DBMS', 78, '2026-01-10');
```

Our database is ready.

Let's begin.

---

# 🪟 5. What Is a Window Function?

A window function performs a calculation across a set of rows related to the current row.

This set of related rows is called a **window**.

Imagine every student is standing inside a transparent glass room.

Depending on the query, that room might contain:

- Every student.
- Only students from CSE.
- Students ordered by their marks.
- The current student and their previous two students.

The window function looks through this room to calculate information.

```text
              WINDOW
     +-----------------------+
     |                       |
     |   Aman                |
     |   Riya                |
     |   Arjun               |
     |                       |
     |  CURRENT ROW: Riya    |
     |                       |
     +-----------------------+
                |
                v
         WINDOW FUNCTION
                |
                v
         ANALYTICAL VALUE
```

The current row is the row for which PostgreSQL is currently calculating the window result.

## 5.1 General Syntax

```sql
function_name(expression)
OVER (
    PARTITION BY column
    ORDER BY column
    frame_clause
)
```

Let's understand each component.

| Component | Meaning |
|---|---|
| Function | The calculation being performed |
| OVER | Declares the window specification |
| PARTITION BY | Divides rows into independent groups |
| ORDER BY | Defines logical ordering inside the window |
| Frame clause | Defines which rows around the current row are included |

Not every window function needs all these components.

---

# 🧩 6. OVER Clause — The Heart of Window Functions

The OVER clause tells PostgreSQL which rows belong to the window and how they should be organized.

Example:

```sql
SELECT
    student_name,
    marks,
    AVG(marks) OVER () AS overall_average
FROM (
    SELECT
        s.student_name,
        r.marks
    FROM window_functions_lab.students AS s
    JOIN window_functions_lab.examination_results AS r
        ON s.student_id = r.student_id
) AS student_marks;
```

The empty OVER clause means the entire query input is one window.

Every row receives the same overall average.

### Visualisation

```text
             OVER ()
                |
                v
       ALL INPUT ROWS
                |
                v
        CALCULATE AVG
                |
                v
       ATTACH AVG TO EACH ROW
```

Example:

| Student | Marks | Overall Average |
|---|---:|---:|
| Aman | 85 | 82.625 |
| Riya | 95 | 82.625 |
| Arjun | 75 | 82.625 |
| Neha | 90 | 82.625 |

The exact average is calculated from all eight examination records.

### Important

OVER does not automatically sort the final output.

It defines the window calculation.

If you want a guaranteed output order, use a query-level ORDER BY.

---

# 🧱 7. PARTITION BY — Divide the Window Into Groups

Now suppose we want the average marks of each department.

We use:

```sql
PARTITION BY department
```

Example:

```sql
SELECT
    s.student_name,
    s.department,
    r.marks,
    AVG(r.marks) OVER (
        PARTITION BY s.department
    ) AS department_average
FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id;
```

What happens?

PostgreSQL divides the input rows into separate partitions.

```text
                INPUT
                  |
       +----------+----------+
       |          |          |
       v          v          v
      CSE         IT         ECE
       |          |          |
       v          v          v
    AVG(CSE)   AVG(IT)    AVG(ECE)
       |          |          |
       v          v          v
   Attach to   Attach to  Attach to
   CSE rows    IT rows    ECE rows
```

Each partition is calculated independently.

### Important

PARTITION BY does not physically create separate tables.

It defines logical groups for the window calculation.

It also does not remove rows.

---

# ↕️ 8. ORDER BY Inside OVER — Organising Rows for Analysis

Sometimes we need more than groups.

We also need a meaningful order.

For example:

> Calculate the running total of marks from the lowest student ID to the highest.

Use ORDER BY inside OVER.

```sql
SELECT
    s.student_name,
    r.marks,
    SUM(r.marks) OVER (
        ORDER BY s.student_id
    ) AS running_total
FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id;
```

The window processes rows according to student ID.

Conceptually:

```text
STUDENT ID     MARKS     RUNNING TOTAL

101             85            85
102             95           180
103             75           255
104             90           345
105             70           415
106             80           495
107             88           583
108             78           661
```

The running total grows as we move through the ordered rows.

### Important Difference

There are two different ORDER BY locations.

**Inside OVER:**

```sql
SUM(marks) OVER (
    ORDER BY student_id
)
```

Controls the logical order used for the window calculation.

**At the end of the query:**

```sql
ORDER BY student_id;
```

Controls the order of the final displayed result.

They serve different purposes.

---

# 🧠 9. Window Frames — Which Rows Should Be Considered?

This is one of the most important and initially confusing concepts.

Don't worry. We will break it into small pieces. 😄

A window partition may contain many rows.

But sometimes we don't want every row.

We only want a particular range of rows around the current row.

That range is called the **window frame**.

Imagine a moving camera looking at a row of students.

The camera can show:

- All students before the current student.
- Only the current student.
- The current student and two previous students.
- The current student and two following students.

The frame determines the visible analytical range.

## 9.1 Basic Frame Syntax

```sql
ROWS BETWEEN start_point AND end_point
```

Example:

```sql
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
```

This means:

- Include two rows before the current row.
- Include the current row.

### Common Frame Boundaries

| Boundary | Meaning |
|---|---|
| UNBOUNDED PRECEDING | Start from the first row |
| n PRECEDING | n rows before the current row |
| CURRENT ROW | Current row |
| n FOLLOWING | n rows after the current row |
| UNBOUNDED FOLLOWING | End at the last row |

## 9.2 Frame Example

Suppose ordered marks are:

```text
10, 20, 30, 40, 50
```

We use:

```sql
SUM(marks) OVER (
    ORDER BY student_id
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
)
```

Conceptually:

| Current mark | Frame | Sum |
|---:|---|---:|
| 10 | 10 | 10 |
| 20 | 10, 20 | 30 |
| 30 | 10, 20, 30 | 60 |
| 40 | 20, 30, 40 | 90 |
| 50 | 30, 40, 50 | 120 |

This is a moving calculation.

## 9.3 ROWS vs RANGE vs GROUPS

PostgreSQL supports three frame units.

| Frame unit | How it defines the frame |
|---|---|
| ROWS | Physical row positions in the logical ordering |
| RANGE | Ordering values and their peer groups |
| GROUPS | Peer-group positions |

Let's understand peer groups.

Suppose:

| Student | Marks |
|---|---:|
| Aman | 90 |
| Riya | 90 |
| Neha | 80 |
| Kabir | 70 |

Aman and Riya are peers because they have the same ORDER BY value.

ROWS counts individual row positions.

RANGE works with ordering values and peer groups.

GROUPS counts peer groups.

These distinctions become important when equal ordering values exist.

---

# ⚠️ 10. The Default Window Frame — An Important PostgreSQL Detail

When an aggregate window function uses ORDER BY but no explicit frame, PostgreSQL's default frame extends from the start of the partition through the current row's last peer.

This is not always the same as a simple physical running total.

Consider:

```sql
SUM(marks) OVER (
    ORDER BY marks
)
```

If multiple students have equal marks, their peer rows may share the same cumulative result.

For a strictly row-by-row cumulative calculation, specify:

```sql
SUM(marks) OVER (
    ORDER BY student_id
    ROWS BETWEEN UNBOUNDED PRECEDING
             AND CURRENT ROW
)
```

This is especially important when the ordering column contains duplicates.

### Engineering Rule

If you need exact row-by-row behaviour, explicitly define the frame and use a deterministic ordering.

---

# 🧮 11. Aggregate Window Functions

Many ordinary aggregate functions can also operate as window functions.

Examples:

- SUM()
- AVG()
- COUNT()
- MIN()
- MAX()

The difference is that OVER makes them calculate across a window instead of collapsing the rows into one grouped result.

## 11.1 SUM() — Running Total

```sql
SELECT
    student_id,
    marks,
    SUM(marks) OVER (
        ORDER BY student_id
        ROWS BETWEEN UNBOUNDED PRECEDING
                 AND CURRENT ROW
    ) AS running_total
FROM window_functions_lab.examination_results;
```

## 11.2 AVG() — Department Average

```sql
SELECT
    s.student_name,
    s.department,
    r.marks,
    AVG(r.marks) OVER (
        PARTITION BY s.department
    ) AS department_average
FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id;
```

## 11.3 COUNT() — Count Rows in a Partition

```sql
SELECT
    s.student_name,
    s.department,
    COUNT(*) OVER (
        PARTITION BY s.department
    ) AS department_student_count
FROM window_functions_lab.students AS s;
```

## 11.4 MIN() and MAX()

```sql
SELECT
    s.student_name,
    s.department,
    r.marks,
    MIN(r.marks) OVER (
        PARTITION BY s.department
    ) AS department_lowest,
    MAX(r.marks) OVER (
        PARTITION BY s.department
    ) AS department_highest
FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id;
```

### Important

Aggregate window functions retain rows.

Ordinary aggregate functions without a window specification generally return grouped or summarized results.

---

# 🏆 12. ROW_NUMBER() — Give Every Row a Unique Position

Imagine students are standing in a line.

The university wants to assign a position number to every student.

ROW_NUMBER() does exactly that.

```sql
SELECT
    student_name,
    marks,
    ROW_NUMBER() OVER (
        ORDER BY marks DESC
    ) AS row_number
FROM (
    SELECT
        s.student_name,
        r.marks
    FROM window_functions_lab.students AS s
    JOIN window_functions_lab.examination_results AS r
        ON s.student_id = r.student_id
) AS student_marks;
```

Example:

| Student | Marks | Row Number |
|---|---:|---:|
| Riya | 95 | 1 |
| Neha | 90 | 2 |
| Dev | 88 | 3 |
| Aman | 85 | 4 |

Every row gets a different number.

### What If Marks Are Equal?

ROW_NUMBER still assigns different numbers.

However, if the ORDER BY columns do not uniquely order rows, the order among tied rows is unspecified.

Use a stable tie-breaker:

```sql
ROW_NUMBER() OVER (
    ORDER BY marks DESC, student_id ASC
)
```

This creates deterministic ordering when student_id is unique.

---

# 🥇 13. RANK() — Competition Ranking

Imagine a sports competition.

Two players both score 100 points.

Both should receive first rank.

The next player receives third rank.

That is the behaviour of RANK().

```sql
SELECT
    student_name,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    ) AS student_rank
FROM (
    SELECT
        s.student_name,
        r.marks
    FROM window_functions_lab.students AS s
    JOIN window_functions_lab.examination_results AS r
        ON s.student_id = r.student_id
) AS student_marks;
```

Example:

| Student | Marks | Rank |
|---|---:|---:|
| Riya | 95 | 1 |
| Neha | 90 | 2 |
| Dev | 88 | 3 |
| Aman | 85 | 4 |

If two students have 90:

| Student | Marks | Rank |
|---|---:|---:|
| Riya | 95 | 1 |
| Neha | 90 | 2 |
| Dev | 90 | 2 |
| Aman | 85 | 4 |

Notice that rank 3 is skipped.

---

# 🥈 14. DENSE_RANK() — Ranking Without Gaps

DENSE_RANK() also gives equal values equal ranks.

But it does not leave gaps.

Example:

| Student | Marks | Dense Rank |
|---|---:|---:|
| Riya | 95 | 1 |
| Neha | 90 | 2 |
| Dev | 90 | 2 |
| Aman | 85 | 3 |

### ROW_NUMBER vs RANK vs DENSE_RANK

| Function | Equal values | Gaps after ties |
|---|---|---|
| ROW_NUMBER | Different row numbers | No gaps |
| RANK | Same rank | Yes |
| DENSE_RANK | Same rank | No |

### Visual Memory Trick

```text
MARKS:  100, 90, 90, 80

ROW_NUMBER:
         1,  2,  3,  4

RANK:
         1,  2,  2,  4

DENSE_RANK:
         1,  2,  2,  3
```

These three functions are extremely important in database interviews and analytical application development.

---

# 🧩 15. PARTITION BY With Ranking

What if we want to rank students separately inside each department?

Use PARTITION BY.

```sql
SELECT
    s.student_name,
    s.department,
    r.marks,
    RANK() OVER (
        PARTITION BY s.department
        ORDER BY r.marks DESC
    ) AS department_rank
FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id;
```

Now each department starts its own ranking sequence.

```text
             ALL STUDENTS
                  |
                  v
          PARTITION BY DEPT
                  |
       +----------+----------+
       |          |          |
       v          v          v
      CSE         IT         ECE
       |          |          |
       v          v          v
     RANK       RANK       RANK
       |          |          |
       v          v          v
   1, 2, 3     1, 2, 3     1, 2
```

### Important

PARTITION BY resets the ranking calculation for each department.

It does not sort the final output unless an outer ORDER BY is specified.

---

# 📦 16. NTILE() — Divide Rows Into Groups

Suppose the university wants to divide students into four performance groups.

Use NTILE(4).

```sql
SELECT
    s.student_name,
    r.marks,
    NTILE(4) OVER (
        ORDER BY r.marks DESC, s.student_id
    ) AS performance_group
FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id;
```

NTILE divides ordered rows into approximately equal-sized buckets.

For eight students:

```text
BUCKET 1: Top group
BUCKET 2: Second group
BUCKET 3: Third group
BUCKET 4: Fourth group
```

### Important

NTILE does not create equal mark ranges.

It divides rows into groups based on their ordered positions.

If rows cannot be divided equally, bucket sizes differ by one.

---

# ⏪ 17. LAG() — Look at a Previous Row

Imagine a company wants to compare this month's revenue with the previous month's revenue.

You need to access an earlier row without joining the table to itself.

Use LAG().

Syntax:

```sql
LAG(expression, offset, default_value)
OVER (
    ORDER BY column
)
```

Example:

```sql
SELECT
    student_id,
    marks,
    LAG(marks) OVER (
        ORDER BY student_id
    ) AS previous_marks
FROM window_functions_lab.examination_results;
```

Conceptual result:

| Student ID | Marks | Previous Marks |
|---|---:|---:|
| 101 | 85 | NULL |
| 102 | 95 | 85 |
| 103 | 75 | 95 |
| 104 | 90 | 75 |

The first row has no previous row, so the result is NULL.

### Custom Offset

```sql
LAG(marks, 2) OVER (
    ORDER BY student_id
)
```

This retrieves the value two rows earlier.

### Default Value

```sql
LAG(marks, 1, 0) OVER (
    ORDER BY student_id
)
```

If no previous row exists, it returns 0.

Remember that the default is used when the requested offset row does not exist; it does not automatically replace a NULL value stored in that row.

---

# ⏩ 18. LEAD() — Look at a Following Row

LEAD() is the opposite of LAG().

It retrieves a value from a following row.

```sql
SELECT
    student_id,
    marks,
    LEAD(marks) OVER (
        ORDER BY student_id
    ) AS next_marks
FROM window_functions_lab.examination_results;
```

Conceptual result:

| Student ID | Marks | Next Marks |
|---|---:|---:|
| 101 | 85 | 95 |
| 102 | 95 | 75 |
| 103 | 75 | 90 |
| 104 | 90 | 70 |

The final row has no following row and therefore returns NULL.

### LAG vs LEAD

| LAG | LEAD |
|---|---|
| Looks backward | Looks forward |
| Retrieves a preceding row | Retrieves a following row |
| Useful for previous-period comparisons | Useful for next-period comparisons |

---

# 🎯 19. FIRST_VALUE() and LAST_VALUE()

Sometimes we need the first or last value in a window frame.

PostgreSQL provides:

- FIRST_VALUE()
- LAST_VALUE()
- NTH_VALUE()

## 19.1 FIRST_VALUE()

Find the highest marks in each department and attach them to every student.

```sql
SELECT
    s.student_name,
    s.department,
    r.marks,
    FIRST_VALUE(r.marks) OVER (
        PARTITION BY s.department
        ORDER BY r.marks DESC, s.student_id
    ) AS highest_department_marks
FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id;
```

The first row in each ordered partition has the highest marks.

FIRST_VALUE returns that value.

## 19.2 LAST_VALUE()

Be careful with this function.

A common mistake is:

```sql
LAST_VALUE(marks) OVER (
    ORDER BY student_id
)
```

People often expect it to return the last mark in the entire partition.

But the default frame usually ends at the current row's last peer.

Therefore, LAST_VALUE may return the current row's value or the value of its last peer rather than the final partition value.

To retrieve the actual final value:

```sql
LAST_VALUE(marks) OVER (
    ORDER BY student_id
    ROWS BETWEEN UNBOUNDED PRECEDING
             AND UNBOUNDED FOLLOWING
)
```

This explicitly extends the frame to the final row.

## 19.3 NTH_VALUE()

Retrieve the second value in an ordered window:

```sql
NTH_VALUE(marks, 2) OVER (
    ORDER BY marks DESC
    ROWS BETWEEN UNBOUNDED PRECEDING
             AND UNBOUNDED FOLLOWING
)
```

NTH_VALUE retrieves the value at a specified position within the current frame.

If the frame does not contain that position, the result is NULL.

---

# 📈 20. Running Totals — A Real Analytical Application

Imagine an e-commerce company wants cumulative revenue.

Daily revenue:

| Day | Revenue |
|---|---:|
| Day 1 | 1000 |
| Day 2 | 1500 |
| Day 3 | 800 |
| Day 4 | 2000 |

Running total:

| Day | Revenue | Running Total |
|---|---:|---:|
| Day 1 | 1000 | 1000 |
| Day 2 | 1500 | 2500 |
| Day 3 | 800 | 3300 |
| Day 4 | 2000 | 5300 |

SQL:

```sql
SELECT
    order_date,
    daily_revenue,
    SUM(daily_revenue) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING
                 AND CURRENT ROW
    ) AS running_revenue
FROM daily_sales;
```

### Why Is This Useful?

- Revenue dashboards.
- Account balances.
- Cumulative registrations.
- Inventory movement.
- Monthly expenditure.
- User growth analysis.

---

# 📊 21. Moving Average — Understand Trends

A moving average calculates an average over a changing group of rows.

Suppose we want a three-day moving average.

```sql
SELECT
    order_date,
    revenue,
    AVG(revenue) OVER (
        ORDER BY order_date
        ROWS BETWEEN 2 PRECEDING
                 AND CURRENT ROW
    ) AS moving_average
FROM daily_sales;
```

For each row:

- Include the current day.
- Include the previous day.
- Include the day before that.

The first rows have smaller frames because fewer previous rows exist.

### Visualisation

```text
DAY 1: [100]                   -> AVG = 100

DAY 2: [100, 200]              -> AVG = 150

DAY 3: [100, 200, 300]         -> AVG = 200

DAY 4: [200, 300, 400]         -> AVG = 300
```

The window moves forward as the data progresses.

### Important

ROWS BETWEEN 2 PRECEDING AND CURRENT ROW means three ordered rows, not necessarily three calendar days.

If dates are missing, the frame still counts rows.

For a true calendar-day window, a different approach may be needed, such as RANGE with an appropriate date or timestamp ordering expression.

---

# 🧮 22. Calculating Differences With LAG()

Let's calculate the change in marks between consecutive student IDs.

```sql
SELECT
    student_id,
    marks,
    marks - LAG(marks) OVER (
        ORDER BY student_id
    ) AS marks_difference
FROM window_functions_lab.examination_results;
```

This is useful for comparing adjacent records.

But remember that student ID order is not necessarily examination chronology.

For chronological analysis, use an appropriate date column and a deterministic tie-breaker.

Example:

```sql
SELECT
    student_id,
    examination_date,
    marks,
    marks - LAG(marks) OVER (
        ORDER BY examination_date, student_id
    ) AS marks_difference
FROM window_functions_lab.examination_results;
```

This compares records in examination-date order.

---

# 🧱 23. Multiple Window Definitions

Sometimes a query needs multiple analytical calculations.

Example:

```sql
SELECT
    s.student_name,
    s.department,
    r.marks,

    AVG(r.marks) OVER (
        PARTITION BY s.department
    ) AS department_average,

    RANK() OVER (
        PARTITION BY s.department
        ORDER BY r.marks DESC
    ) AS department_rank,

    ROW_NUMBER() OVER (
        ORDER BY r.marks DESC, s.student_id
    ) AS overall_position

FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id;
```

This query calculates:

1. Department average.
2. Department rank.
3. Overall position.

All while retaining individual student records.

PostgreSQL also supports named WINDOW definitions.

Example:

```sql
SELECT
    s.student_name,
    s.department,
    r.marks,
    AVG(r.marks) OVER department_window AS department_average,
    RANK() OVER department_order_window AS department_rank
FROM window_functions_lab.students AS s
JOIN window_functions_lab.examination_results AS r
    ON s.student_id = r.student_id
WINDOW
    department_window AS (
        PARTITION BY s.department
    ),
    department_order_window AS (
        PARTITION BY s.department
        ORDER BY r.marks DESC
    );
```

Named windows can make repeated specifications easier to maintain.

---

# 🔍 24. Filtering Window Function Results

A common question:

> Can we directly write a window function in WHERE?

For example:

```sql
SELECT
    student_name,
    marks,
    ROW_NUMBER() OVER (
        ORDER BY marks DESC
    ) AS position
FROM student_marks
WHERE position <= 3;
```

This does not work.

Why?

SQL's logical processing order evaluates WHERE before the SELECT-list window calculation.

The alias position is not available in WHERE.

We can solve this using a subquery or CTE.

```sql
WITH ranked_students AS (
    SELECT
        s.student_name,
        r.marks,
        ROW_NUMBER() OVER (
            ORDER BY r.marks DESC, s.student_id
        ) AS position
    FROM window_functions_lab.students AS s
    JOIN window_functions_lab.examination_results AS r
        ON s.student_id = r.student_id
)
SELECT *
FROM ranked_students
WHERE position <= 3;
```

PostgreSQL also provides a QUALIFY-like filtering pattern through outer queries; do not assume the QUALIFY clause is supported as native PostgreSQL syntax.

### Why Is This Useful?

This technique is used for:

- Top three students.
- Latest order per customer.
- Most recent activity per user.
- Highest-paid employees per department.
- Duplicate-record detection.
- Pagination and ranking.

---

# 🏆 25. Top-N Per Group — A Major Industry Pattern

Imagine an e-commerce platform.

The product manager asks:

> Find the top two most expensive products in every category.

Suppose we have:

```sql
CREATE TABLE window_functions_lab.products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL
);
```

Insert sample data:

```sql
INSERT INTO window_functions_lab.products
VALUES
    (1, 'Laptop A', 'Electronics', 70000),
    (2, 'Laptop B', 'Electronics', 85000),
    (3, 'Phone A', 'Electronics', 40000),
    (4, 'Phone B', 'Electronics', 55000),
    (5, 'Chair A', 'Furniture', 5000),
    (6, 'Chair B', 'Furniture', 7000),
    (7, 'Desk A', 'Furniture', 12000),
    (8, 'Desk B', 'Furniture', 10000);
```

Now rank products within each category.

```sql
WITH ranked_products AS (
    SELECT
        product_id,
        product_name,
        category,
        price,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY price DESC, product_id
        ) AS position
    FROM window_functions_lab.products
)
SELECT *
FROM ranked_products
WHERE position <= 2;
```

This retrieves two products from each category.

### Important Distinction

Use:

- ROW_NUMBER when you need at most N rows per group.
- RANK when tied positions should share rank and gaps are meaningful.
- DENSE_RANK when tied positions should share rank without gaps.

If you use RANK or DENSE_RANK with a condition such as `rank <= 2`, more than two rows may be returned because of ties.

---

# 🏢 26. Industry Applications

Window functions are used in many production systems.

| Industry | Application | Useful functions |
|---|---|---|
| E-commerce | Top products per category | ROW_NUMBER, RANK |
| Banking | Running account balance | SUM OVER |
| Education | Department ranking | RANK, DENSE_RANK |
| Finance | Moving financial averages | AVG OVER |
| Analytics | Period-over-period comparison | LAG, LEAD |
| Healthcare | Patient measurement trends | AVG, LAG |
| SaaS | User activity analysis | COUNT, ROW_NUMBER |
| Logistics | Delivery sequence analysis | LAG, LEAD |
| Inventory | Cumulative stock movement | SUM OVER |
| HR | Salary ranking per department | DENSE_RANK |

These are not isolated SQL tricks.

They are fundamental analytical query patterns.

---

# ⚙️ 27. PostgreSQL Execution and Performance

Now let's connect window functions to the PostgreSQL execution engine.

Consider:

```sql
SELECT
    student_id,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    )
FROM window_functions_lab.examination_results;
```

PostgreSQL must determine:

1. The query input rows.
2. The partitioning requirements.
3. The ordering requirements.
4. The window calculations.
5. The final output.

A PostgreSQL execution plan may contain a `WindowAgg` plan node.

It may also need a sort operation to establish the required ordering.

### Inspect the Plan

```sql
EXPLAIN
SELECT
    student_id,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    )
FROM window_functions_lab.examination_results;
```

Inspect actual execution:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    student_id,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    )
FROM window_functions_lab.examination_results;
```

### What Should You Observe?

- WindowAgg.
- Sort.
- Input rows.
- Estimated rows.
- Actual rows.
- Execution time.
- Buffer activity.
- Whether the ordering can be reused.

### Performance Considerations

Window calculations can become expensive when:

- Large numbers of rows must be sorted.
- Partitions are very large.
- Several incompatible ordering specifications are required.
- Large frames require substantial processing.
- Query input is unnecessarily large.

Potential engineering approaches:

- Filter irrelevant rows before window processing where semantics allow.
- Use suitable indexes when they help the chosen plan.
- Avoid unnecessary window calculations.
- Reuse compatible window specifications.
- Inspect actual execution plans.
- Benchmark representative workloads.

Do not assume an index will eliminate every sort or that all window functions have identical performance characteristics.

---

# ⚠️ 28. Common Mistakes and Debugging

| Mistake | Correct understanding |
|---|---|
| Window functions remove rows | They preserve input rows |
| PARTITION BY is the same as GROUP BY | PARTITION BY defines analytical groups without collapsing them |
| ORDER BY inside OVER sorts final output | It controls window ordering |
| ROW_NUMBER gives equal numbers to ties | It always assigns separate row numbers |
| RANK and DENSE_RANK are identical | RANK leaves gaps; DENSE_RANK does not |
| NTILE creates equal mark ranges | It distributes ordered rows into approximately equal-sized buckets |
| LAG always retrieves the previous date | It retrieves a previous ordered row |
| LEAD looks backward | It looks forward |
| LAST_VALUE always means the final partition value | Its result depends on the current frame |
| ROWS 2 PRECEDING means two days | It means two ordered rows |
| Window functions can be filtered directly in WHERE | Use an outer query or CTE |
| Window ORDER BY guarantees output order | Use outer ORDER BY for final ordering |
| All tied rows receive deterministic ROW_NUMBER values | Add a unique tie-breaker to the ordering |
| Every window calculation requires PARTITION BY | PARTITION BY is optional |

---

# 🧪 29. Practical Laboratory — Build an Analytics Engine

Complete these experiments in PostgreSQL.

## Experiment 1 — Overall Average

Calculate the average marks across the complete examination result set.

Use:

```sql
AVG(marks) OVER ()
```

## Experiment 2 — Department Average

Calculate department averages while preserving individual students.

Use:

```sql
PARTITION BY department
```

## Experiment 3 — Running Total

Calculate a cumulative total ordered by student ID.

Use:

```sql
SUM(marks) OVER (
    ORDER BY student_id
    ROWS BETWEEN UNBOUNDED PRECEDING
             AND CURRENT ROW
)
```

## Experiment 4 — Department Ranking

Calculate ranking inside each department.

Use RANK().

## Experiment 5 — Dense Ranking

Repeat the previous experiment using DENSE_RANK().

Compare the results.

## Experiment 6 — Unique Position

Use ROW_NUMBER() with a deterministic tie-breaker.

## Experiment 7 — Performance Buckets

Divide students into four groups using NTILE(4).

## Experiment 8 — Previous Marks

Use LAG() to retrieve the previous student's marks.

## Experiment 9 — Next Marks

Use LEAD() to retrieve the following student's marks.

## Experiment 10 — Moving Average

Calculate a three-row moving average.

## Experiment 11 — First and Last Values

Use FIRST_VALUE() and LAST_VALUE().

Explicitly define the frame for LAST_VALUE().

## Experiment 12 — Top Two Students Per Department

Use ROW_NUMBER() with PARTITION BY.

## Experiment 13 — Execution Plan Investigation

Compare the execution plans of:

- GROUP BY aggregation.
- Aggregate window function.
- Ranking function.
- LAG-based calculation.
- Moving average.

Document the differences.

---

# 🎓 30. AKTU Semester Examination Preparation

## Important Definitions

**1. Window Function**

A function that performs a calculation across a set of rows associated with the current row while retaining individual result rows.

**2. OVER Clause**

Defines the window specification used by a window function.

**3. PARTITION BY**

Divides input rows into independent logical partitions.

**4. Window Frame**

Defines the subset of rows within the partition used by a window calculation.

**5. ROW_NUMBER**

Assigns a unique sequential number to every row in the window ordering.

**6. RANK**

Assigns equal ranks to peers and leaves gaps after tied ranks.

**7. DENSE_RANK**

Assigns equal ranks to peers without leaving gaps.

**8. LAG**

Retrieves a value from a preceding row.

**9. LEAD**

Retrieves a value from a following row.

**10. Running Total**

A cumulative aggregate calculated over an ordered set of rows.

## Important Examination Questions

1. Define window functions.
2. Explain the OVER clause.
3. Differentiate GROUP BY and window functions.
4. Explain PARTITION BY.
5. Explain ORDER BY inside OVER.
6. What is a window frame?
7. Explain ROWS, RANGE and GROUPS.
8. Differentiate ROW_NUMBER, RANK and DENSE_RANK.
9. Explain NTILE.
10. Explain LAG and LEAD.
11. Explain FIRST_VALUE and LAST_VALUE.
12. Explain running totals using window functions.
13. Explain moving averages.
14. Explain window functions with PARTITION BY.
15. Explain the use of window functions in analytical queries.

## Diagram Practice

Practise drawing:

- GROUP BY versus window functions.
- OVER clause execution.
- PARTITION BY.
- Window frames.
- ROW_NUMBER, RANK and DENSE_RANK.
- LAG and LEAD.
- Running total.
- Moving average.
- Top-N per group.

---

# 🧠 31. GATE Preparation — Conceptual Questions

### Question 1

Does a window function necessarily reduce the number of rows?

**Answer:** No, it generally retains the input rows and adds calculated values.

### Question 2

What does PARTITION BY do?

**Answer:** Divides input rows into independent logical groups for window calculations.

### Question 3

What happens when ROW_NUMBER encounters equal ordering values?

**Answer:** It assigns different row numbers, but their relative order is unspecified unless a deterministic tie-breaker is supplied.

### Question 4

What is the difference between RANK and DENSE_RANK?

**Answer:** RANK leaves gaps after ties, while DENSE_RANK does not.

### Question 5

What does LAG retrieve?

**Answer:** A value from a preceding row in the window ordering.

### Question 6

What does LEAD retrieve?

**Answer:** A value from a following row in the window ordering.

### Question 7

Does ORDER BY inside OVER guarantee the final output order?

**Answer:** No, the outer query requires ORDER BY for guaranteed result ordering.

### Question 8

What does ROWS BETWEEN 2 PRECEDING AND CURRENT ROW mean?

**Answer:** The current row and up to two preceding ordered rows.

### Question 9

Why can LAST_VALUE return the current row's value?

**Answer:** Because the default window frame may end at the current row's last peer.

### Question 10

How can you filter the output of a window function?

**Answer:** Use a subquery or CTE and filter in the outer query.

---

# 🏆 32. Independent Engineering Challenges

These challenges are designed to test engineering ability rather than syntax memorization.

### Challenge A — Department Performance

Calculate each student's marks and department average in the same result.

### Challenge B — University Ranking

Generate an overall student ranking.

Handle ties correctly.

### Challenge C — Department Champions

Find the highest-ranked student in every department.

### Challenge D — Top Three Students

Return the top three students per department.

Explain whether ROW_NUMBER, RANK or DENSE_RANK is the correct choice.

### Challenge E — Running Revenue

Create a sales table and calculate cumulative daily revenue.

### Challenge F — Three-Period Moving Average

Calculate a three-row moving average and explain what happens near the beginning of the dataset.

### Challenge G — Previous Month Comparison

Create monthly revenue records and calculate the difference from the previous month using LAG().

### Challenge H — Next Scheduled Event

Use LEAD() to identify the next event for each user.

### Challenge I — Duplicate Ranking

Insert students with identical marks.

Compare ROW_NUMBER, RANK and DENSE_RANK.

### Challenge J — LAST_VALUE Investigation

Execute LAST_VALUE with the default frame.

Then use an explicit full-partition frame.

Explain the difference.

### Challenge K — Production Query Review

Review this query:

```sql
SELECT
    student_id,
    marks,
    ROW_NUMBER() OVER (
        ORDER BY marks DESC
    ) AS position
FROM examination_results;
```

Investigate whether tied marks produce a deterministic order.

Improve the query.

### Challenge L — Analytics System

Build a small reporting system containing:

- Department averages.
- Student rankings.
- Running totals.
- Previous-period comparisons.
- Moving averages.
- Top-N records per department.

Document the business requirements, SQL implementation and execution plans.

---

# 🏆 33. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Window fundamentals | Explain analytical windows |
| OVER | Define window specifications |
| PARTITION BY | Calculate independent group results |
| Window ORDER BY | Control logical calculation order |
| Window frames | Select correct frame boundaries |
| Aggregate windows | Calculate SUM, AVG, COUNT, MIN and MAX |
| ROW_NUMBER | Assign deterministic row positions |
| RANK | Implement competition ranking |
| DENSE_RANK | Implement gap-free ranking |
| NTILE | Divide ordered records into buckets |
| LAG | Retrieve preceding values |
| LEAD | Retrieve following values |
| FIRST_VALUE | Retrieve first frame value |
| LAST_VALUE | Control frame boundaries correctly |
| NTH_VALUE | Retrieve a selected frame position |
| Running total | Calculate cumulative values |
| Moving average | Calculate rolling aggregates |
| Top-N per group | Rank and filter within partitions |
| Query planning | Inspect WindowAgg and sorting behaviour |

**Mastery requirement:** You should be able to design analytical SQL that compares, ranks and summarizes rows without unnecessarily losing the original records. 🚀

---

# 🔗 34. Knowledge Bridge — What Comes Next?

We have now learned how to:

- Retrieve records.
- Filter records.
- Join tables.
- Aggregate data.
- Compose queries.
- Combine result sets.
- Analyse records across windows.

But SQL is not limited to predefined operations.

Developers also need reusable calculations, custom logic and expressions.

For example:

- Convert a string into a standardized format.
- Calculate a student's grade.
- Handle missing values.
- Transform dates.
- Extract information from JSON.
- Build reusable business calculations.
- Write conditional expressions.
- Create custom database functions.

These requirements introduce another important part of SQL engineering.

## Next Module 28 — SQL Functions, Expressions and Operators

We will study:

1. SQL expressions.
2. Arithmetic operators.
3. Comparison operators.
4. Logical operators.
5. String functions.
6. Numeric functions.
7. Date and time functions.
8. Type conversion.
9. NULL-handling functions.
10. Conditional expressions.
11. CASE.
12. COALESCE.
13. NULLIF.
14. PostgreSQL function categories.
15. Function volatility and execution considerations.
16. Practical reusable database logic.

---

# ❤️ Final Thought — SQL Can Do More Than Summarize

A normal query asks:

> What data exists?

An aggregate query asks:

> What is the summary?

A window query asks:

> How does this row relate to other rows around it?

That third question powers rankings, dashboards, financial analysis, activity monitoring and advanced reporting.

**The real engineering skill is learning which rows belong in the analytical window and what relationship you want to calculate between them.** 🧠

And remember:

GROUP BY makes a summary.

PARTITION BY creates analytical groups.

ORDER BY establishes analytical order.

The frame determines which rows participate.

The function performs the calculation.

Now that's SQL with its analytical brain switched on. 😎
