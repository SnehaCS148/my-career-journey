# 🧠 Module 13 — Window Functions and Advanced Analytical Queries

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `13-window-functions-and-advanced-analytical-queries.md`

---

# 🎯 1. Mission Brief — Teach SQL to Think Analytically

Imagine your college publishes a result containing 1,000 students. 🎓

You are asked to generate a report containing:

- Every student's marks.
- Their department's average marks.
- Their rank within the department.
- Their previous examination marks.
- Their improvement compared with the previous examination.
- A running total of marks.
- The top three students in each department.

Can ordinary SQL solve these problems? 🤔

Yes, but writing separate queries, joins and subqueries for every calculation can become complicated.

PostgreSQL provides a specialised feature called **Window Functions** to solve these analytical problems elegantly. 🚀

Our mission is to understand how window functions work, implement them independently, and use them in realistic database applications.

## 🎮 What you'll master

1. Understand window functions.
2. Differentiate aggregate functions and window functions.
3. Master the `OVER()` clause.
4. Understand `PARTITION BY` and window `ORDER BY`.
5. Implement ranking functions.
6. Use `LAG()` and `LEAD()`.
7. Calculate running totals and moving averages.
8. Understand window frames.
9. Solve top-N-per-group problems.
10. Build analytical reports.
11. Inspect query execution plans.
12. Apply window functions to real industry scenarios.

---

# 🗺️ 2. Knowledge Map — How We Reached Here

Let's connect the previous modules. 🔗

```text
MODULE 08 — SELECT AND FILTERING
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
          |
          v
ADVANCED ANALYTICS
```

Remember these concepts:

| Previous concept | What it does |
|---|---|
| SELECT | Retrieves rows |
| WHERE | Filters individual rows |
| GROUP BY | Groups rows |
| Aggregate functions | Calculate group-level results |
| JOIN | Combines related tables |
| Subqueries | Nest queries |
| CTEs | Organise query stages |
| Window functions | Calculate values across related rows while retaining individual rows |

The last point is extremely important. 🧠

---

# 🎬 3. Imagine a Classroom — Understanding the Problem

Suppose we have these students:

| Student | Department | Marks |
|---|---|---:|
| Aman | CSE | 90 |
| Riya | CSE | 95 |
| Rahul | CSE | 75 |
| Neha | IT | 88 |
| Karan | IT | 72 |
| Priya | IT | 96 |

Now the teacher asks:

**What is the average mark of each department?**

We can use GROUP BY:

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM student_results
GROUP BY department;
```

Result:

| Department | Average |
|---|---:|
| CSE | 86.67 |
| IT | 85.33 |

But notice something. 👀

The original individual student rows have disappeared from the result.

We now have one row per department.

What if we want this?

| Student | Department | Marks | Department Average |
|---|---|---:|---:|
| Aman | CSE | 90 | 86.67 |
| Riya | CSE | 95 | 86.67 |
| Rahul | CSE | 75 | 86.67 |
| Neha | IT | 88 | 85.33 |
| Karan | IT | 72 | 85.33 |
| Priya | IT | 96 | 85.33 |

We want both:

- Individual student information.
- Department-level calculations.

This is exactly where window functions become useful. 💡

---

# 🪟 4. What Is a Window Function?

A **window function** performs a calculation across a set of rows related to the current row, without collapsing those rows into one result per group.

Let's simplify that.

Imagine a classroom where every student remains seated. 🪑

The teacher calculates the average marks of the entire classroom.

Instead of replacing the six students with one average row, the teacher writes the average on every student's report card.

That's the central idea of a window function. ❤️

### Visual representation

```text
             ORIGINAL ROWS
                   |
        ┌──────────┼──────────┐
        |          |          |
        v          v          v
      Aman       Riya       Rahul
        |          |          |
        └──────────┼──────────┘
                   |
             WINDOW CALCULATION
                   |
                   v
          Department Average
                   |
        ┌──────────┼──────────┐
        |          |          |
        v          v          v
      Aman       Riya       Rahul
      +86.67     +86.67     +86.67
```

The original rows remain in the output.

## 4.1 First window function

```sql
SELECT
    student_name,
    department,
    marks,
    AVG(marks) OVER () AS overall_average
FROM student_results;
```

Let's decode the important part:

```sql
AVG(marks) OVER ()
```

- `AVG(marks)` calculates an average.
- `OVER()` makes it a window function.
- Empty parentheses mean the window contains all rows visible to the query at that stage.

The output retains every student row. 🎯

---

# ⚖️ 5. Aggregate Functions vs Window Functions

This distinction is extremely important for AKTU, GATE and professional SQL development.

| Aggregate with GROUP BY | Window function |
|---|---|
| Produces grouped result rows | Retains individual result rows |
| Groups rows into groups | Defines a calculation window |
| Often reduces row count | Usually preserves row count |
| Example: `AVG(marks)` with GROUP BY | Example: `AVG(marks) OVER()` |

### Compare both queries

**Query A — GROUP BY**

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM student_results
GROUP BY department;
```

**Query B — Window Function**

```sql
SELECT
    student_name,
    department,
    marks,
    AVG(marks) OVER (
        PARTITION BY department
    ) AS department_average
FROM student_results;
```

The first query produces department summaries.

The second query produces student-level records enriched with department averages.

### Important note

A window function doesn't automatically replace GROUP BY.

They solve different reporting requirements.

---

# 🧱 6. Understanding the OVER() Clause

The `OVER()` clause defines the window used by a window function.

Its general structure is:

```sql
function_name(expression)
OVER (
    PARTITION BY column_name
    ORDER BY column_name
    frame_clause
)
```

The three major concepts are:

| Component | Purpose |
|---|---|
| PARTITION BY | Divides rows into independent groups |
| ORDER BY | Defines ordering within the window |
| Frame clause | Defines which rows relative to the current row are included |

Not every window function needs every component.

Let's understand them separately. 🔍

---

# 🧩 7. PARTITION BY — Divide the Classroom into Groups

Imagine your college has three departments:

- CSE
- IT
- ECE

You want to calculate each department's average marks independently.

`PARTITION BY` divides the rows into logical partitions.

```sql
SELECT
    student_name,
    department,
    marks,
    AVG(marks) OVER (
        PARTITION BY department
    ) AS department_average
FROM student_results;
```

### Visualise partitioning

```text
               ALL STUDENTS
                    |
        ┌───────────┼───────────┐
        |           |           |
        v           v           v
       CSE         IT          ECE
        |           |           |
        v           v           v
     Average     Average     Average
        |           |           |
        v           v           v
     CSE Avg     IT Avg      ECE Avg
```

Each department gets its own independent calculation.

### Without PARTITION BY

```sql
AVG(marks) OVER ()
```

Calculates the average across all rows in the window.

### With PARTITION BY

```sql
AVG(marks) OVER (
    PARTITION BY department
)
```

Calculates a separate average for each department.

### Multiple partition columns

You can partition using more than one column.

```sql
SELECT
    student_name,
    department,
    semester,
    marks,
    AVG(marks) OVER (
        PARTITION BY department, semester
    ) AS department_semester_average
FROM student_results;
```

Now every department-semester combination becomes a separate partition.

---

# 🔃 8. ORDER BY Inside OVER() — Establish a Sequence

The `ORDER BY` inside a window determines the order used by that window function.

Example:

```sql
SELECT
    student_name,
    marks,
    ROW_NUMBER() OVER (
        ORDER BY marks DESC
    ) AS position
FROM student_results;
```

Students are numbered from highest marks to lowest marks.

### Visual representation

```text
MARKS DESCENDING

95 ─────────────── Rank Position 1
90 ─────────────── Rank Position 2
88 ─────────────── Rank Position 3
75 ─────────────── Rank Position 4
72 ─────────────── Rank Position 5
```

### Important distinction

There are two different ORDER BY clauses:

```sql
SELECT
    student_name,
    marks,
    ROW_NUMBER() OVER (
        ORDER BY marks DESC
    ) AS row_number
FROM student_results
ORDER BY student_name;
```

- Window `ORDER BY` determines the ordering used by the window function.
- Final query `ORDER BY` determines the order in which the result is displayed.

They are not interchangeable.

---

# 🏆 9. Ranking Window Functions

PostgreSQL provides several ranking functions.

The most important ones are:

1. `ROW_NUMBER()`
2. `RANK()`
3. `DENSE_RANK()`
4. `PERCENT_RANK()`
5. `CUME_DIST()`
6. `NTILE()`

Let's understand the first three deeply.

## 9.1 ROW_NUMBER()

Assigns a unique sequential number to every row in the window.

```sql
SELECT
    student_name,
    marks,
    ROW_NUMBER() OVER (
        ORDER BY marks DESC, student_name
    ) AS row_number
FROM student_results;
```

Example:

| Student | Marks | Row Number |
|---|---:|---:|
| Riya | 95 | 1 |
| Aman | 90 | 2 |
| Neha | 88 | 3 |
| Rahul | 75 | 4 |

Even when two students have identical marks, ROW_NUMBER assigns different numbers.

The additional `student_name` ordering makes the result deterministic when names are unique.

## 9.2 RANK()

Assigns the same rank to tied values and leaves gaps after ties.

```sql
SELECT
    student_name,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    ) AS student_rank
FROM student_results;
```

Consider:

| Student | Marks | Rank |
|---|---:|---:|
| Riya | 95 | 1 |
| Aman | 90 | 2 |
| Neha | 90 | 2 |
| Rahul | 75 | 4 |

Why does Rahul receive rank 4?

Because two students occupy rank 2.

Rank 3 is skipped.

## 9.3 DENSE_RANK()

Assigns equal ranks to ties but does not leave gaps.

```sql
SELECT
    student_name,
    marks,
    DENSE_RANK() OVER (
        ORDER BY marks DESC
    ) AS dense_rank
FROM student_results;
```

Result:

| Student | Marks | Dense Rank |
|---|---:|---:|
| Riya | 95 | 1 |
| Aman | 90 | 2 |
| Neha | 90 | 2 |
| Rahul | 75 | 3 |

### The legendary comparison

```text
MARKS:       95   90   90   75

ROW_NUMBER:   1    2    3    4

RANK:         1    2    2    4

DENSE_RANK:   1    2    2    3
```

Remember this table for examinations. 🎓

---

# 📊 10. PERCENT_RANK(), CUME_DIST() and NTILE()

These functions help with relative positioning and distribution analysis.

## 10.1 PERCENT_RANK()

Returns the relative rank of a row.

Its formula is:

\[
PERCENT\_RANK = \frac{RANK - 1}{N - 1}
\]

Where:

- RANK is the row's rank within the partition.
- N is the number of rows in the partition.

```sql
SELECT
    student_name,
    marks,
    PERCENT_RANK() OVER (
        ORDER BY marks
    ) AS relative_rank
FROM student_results;
```

The result ranges from 0 to 1.

For a single-row partition, PostgreSQL returns 0.

## 10.2 CUME_DIST()

Returns the cumulative distribution of a row.

Conceptually:

\[
CUME\_DIST = \frac{\text{Rows preceding or tied with current row}}{\text{Total rows}}
\]

```sql
SELECT
    student_name,
    marks,
    CUME_DIST() OVER (
        ORDER BY marks
    ) AS cumulative_distribution
FROM student_results;
```

Tied rows receive the same cumulative distribution value.

## 10.3 NTILE()

Divides rows into a specified number of approximately equal-sized buckets.

```sql
SELECT
    student_name,
    marks,
    NTILE(4) OVER (
        ORDER BY marks DESC
    ) AS performance_quartile
FROM student_results;
```

This divides students into four groups based on their ordering.

If the number of rows cannot be divided evenly, PostgreSQL distributes the extra rows among the earlier groups.

### Industry applications

- Customer segmentation.
- Student performance categories.
- Sales representative rankings.
- Revenue distribution.
- Employee performance analysis.

---

# 🏢 11. Department-Wise Ranking

Now let's combine partitioning and ranking.

Our requirement:

> Rank every student inside their own department.

```sql
SELECT
    student_name,
    department,
    marks,
    RANK() OVER (
        PARTITION BY department
        ORDER BY marks DESC
    ) AS department_rank
FROM student_results;
```

### Visualise the result

```text
              STUDENTS
                  |
       ┌──────────┼──────────┐
       |          |          |
       v          v          v
      CSE        IT         ECE
       |          |          |
       v          v          v
     Ranking    Ranking    Ranking
       |          |          |
       v          v          v
    Rank 1     Rank 1     Rank 1
    Rank 2     Rank 2     Rank 2
    Rank 3     Rank 3     Rank 3
```

Each department has an independent ranking system.

This is one of the most common applications of window functions.

---

# ⏮️ 12. LAG() — Look at the Previous Row

Imagine a student's examination history:

| Semester | Marks |
|---|---:|
| 1 | 65 |
| 2 | 70 |
| 3 | 78 |
| 4 | 85 |

You want to compare each semester's marks with the previous semester.

A normal SELECT doesn't directly provide the previous ordered row.

PostgreSQL provides `LAG()`.

```sql
SELECT
    student_id,
    semester,
    marks,
    LAG(marks) OVER (
        PARTITION BY student_id
        ORDER BY semester
    ) AS previous_marks
FROM semester_results;
```

### Visualise LAG()

```text
SEMESTER HISTORY

Semester 1      Semester 2      Semester 3      Semester 4
    65  ───────►   70  ───────►   78  ───────►   85
                    |               |               |
                    v               v               v
                 Previous: 65    Previous: 70    Previous: 78
```

The first row has no previous row, so its LAG result is NULL by default.

### Calculate improvement

```sql
SELECT
    student_id,
    semester,
    marks,
    LAG(marks) OVER (
        PARTITION BY student_id
        ORDER BY semester
    ) AS previous_marks,
    marks - LAG(marks) OVER (
        PARTITION BY student_id
        ORDER BY semester
    ) AS improvement
FROM semester_results;
```

Expected output:

| Semester | Marks | Previous Marks | Improvement |
|---|---:|---:|---:|
| 1 | 65 | NULL | NULL |
| 2 | 70 | 65 | 5 |
| 3 | 78 | 70 | 8 |
| 4 | 85 | 78 | 7 |

### LAG syntax

```sql
LAG(value_expression, offset, default_value)
OVER (...)
```

- `value_expression`: Value to retrieve.
- `offset`: Number of rows backward.
- `default_value`: Value returned when no row exists at that offset.

Example:

```sql
LAG(marks, 2, 0) OVER (
    PARTITION BY student_id
    ORDER BY semester
)
```

This looks two rows backward and returns zero if no such row exists.

---

# ⏭️ 13. LEAD() — Look at the Next Row

`LEAD()` is the opposite of `LAG()`.

It retrieves a value from a following row in the window ordering.

```sql
SELECT
    student_id,
    semester,
    marks,
    LEAD(marks) OVER (
        PARTITION BY student_id
        ORDER BY semester
    ) AS next_semester_marks
FROM semester_results;
```

### Visualise LEAD()

```text
SEMESTER HISTORY

    65  ───────►   70  ───────►   78  ───────►   85
     |               |               |
     v               v               v
  Next: 70        Next: 78        Next: 85
```

The last row has no following row, so the result is NULL by default.

### LAG vs LEAD

| Function | Direction |
|---|---|
| LAG() | Previous row |
| LEAD() | Following row |

### Real applications

- Comparing monthly sales.
- Tracking price changes.
- Detecting missing dates.
- Analysing student progress.
- Calculating customer activity gaps.

---

# 📈 14. Running Totals

A running total calculates a cumulative value as we move through ordered rows.

Imagine daily sales:

| Day | Sales |
|---|---:|
| Monday | 100 |
| Tuesday | 150 |
| Wednesday | 200 |
| Thursday | 50 |

Running totals:

| Day | Sales | Running Total |
|---|---:|---:|
| Monday | 100 | 100 |
| Tuesday | 150 | 250 |
| Wednesday | 200 | 450 |
| Thursday | 50 | 500 |

### SQL implementation

```sql
SELECT
    sales_date,
    sales_amount,
    SUM(sales_amount) OVER (
        ORDER BY sales_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM daily_sales;
```

### Understand the frame

```sql
ROWS BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW
```

It means:

- Start from the first row of the frame.
- Continue through the current row.
- Calculate the aggregate over that range.

### Visualisation

```text
ROW 1: [100]                         = 100

ROW 2: [100, 150]                   = 250

ROW 3: [100, 150, 200]              = 450

ROW 4: [100, 150, 200, 50]          = 500
```

This is a fundamental pattern in financial and operational reporting.

---

# 🪟 15. Window Frames — The Most Important Advanced Concept

A window and a window frame are not exactly the same thing.

A **partition** identifies a group of rows.

A **frame** identifies the subset of rows considered for the current row by frame-sensitive window functions.

Think of it this way:

```text
PARTITION
┌───────────────────────────────────────┐
│ Row 1 │ Row 2 │ Row 3 │ Row 4 │ Row 5 │
└───────────────────────────────────────┘
                 |
                 v
           CURRENT ROW
                 |
                 v
           WINDOW FRAME
        ┌───────────────┐
        │ Row 2         │
        │ Row 3         │
        │ Row 4         │
        └───────────────┘
```

## 15.1 ROWS

`ROWS` defines frame boundaries based on physical row positions in the ordered partition.

Example:

```sql
SUM(sales_amount) OVER (
    ORDER BY sales_date
    ROWS BETWEEN 1 PRECEDING
    AND CURRENT ROW
)
```

This includes:

- One preceding row.
- The current row.

## 15.2 RANGE

`RANGE` defines boundaries using the ordering value and its peer groups.

Example:

```sql
SUM(sales_amount) OVER (
    ORDER BY sales_date
    RANGE BETWEEN UNBOUNDED PRECEDING
    AND CURRENT ROW
)
```

Rows with the same ordering value are peers.

The default frame when an aggregate window function has `ORDER BY` is generally equivalent to:

```sql
RANGE BETWEEN UNBOUNDED PRECEDING
AND CURRENT ROW
```

This matters because peer rows with equal ordering values can be included together.

## 15.3 GROUPS

`GROUPS` defines frame boundaries in terms of peer groups.

Example:

```sql
SUM(sales_amount) OVER (
    ORDER BY sales_date
    GROUPS BETWEEN 1 PRECEDING
    AND CURRENT ROW
)
```

This includes the previous peer group and the current peer group.

## 15.4 Frame boundary vocabulary

| Boundary | Meaning |
|---|---|
| UNBOUNDED PRECEDING | Beginning of partition |
| n PRECEDING | n rows or groups before current position, depending on frame unit |
| CURRENT ROW | Current row or current peer-group boundary, depending on frame unit |
| n FOLLOWING | n rows or groups after current position |
| UNBOUNDED FOLLOWING | End of partition |

### Important distinction

`ROWS`, `RANGE` and `GROUPS` do not mean the same thing.

They describe different methods of defining frame boundaries.

---

# 📊 16. Moving Average

A moving average calculates an average across a sliding window.

Imagine a company wants to understand its recent sales trend.

Instead of looking at one day's sales, it calculates the average of the latest three days.

### Example

| Day | Sales |
|---|---:|
| 1 | 100 |
| 2 | 150 |
| 3 | 200 |
| 4 | 250 |
| 5 | 300 |

A three-row moving average:

```sql
SELECT
    sales_date,
    sales_amount,
    AVG(sales_amount) OVER (
        ORDER BY sales_date
        ROWS BETWEEN 2 PRECEDING
        AND CURRENT ROW
    ) AS moving_average
FROM daily_sales;
```

### Visualise the sliding window

```text
Day 1: [100]                         Average = 100

Day 2: [100, 150]                   Average = 125

Day 3: [100, 150, 200]              Average = 150

Day 4: [150, 200, 250]              Average = 200

Day 5: [200, 250, 300]              Average = 250
```

The frame moves as the current row changes.

This is useful for smoothing noisy measurements and understanding trends.

### Important distinction

This example uses the previous two physical rows plus the current row.

It does not necessarily represent the previous two calendar days.

If some dates are missing, three rows may span more than three days.

For calendar-based analysis, consider a date-based `RANGE` frame or a date-series approach, depending on the requirement.

---

# 🧠 17. FIRST_VALUE(), LAST_VALUE() and NTH_VALUE()

These functions retrieve values from positions within a window frame.

## 17.1 FIRST_VALUE()

Returns the first value in the window frame.

```sql
SELECT
    student_name,
    marks,
    FIRST_VALUE(student_name) OVER (
        PARTITION BY department
        ORDER BY marks DESC, student_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS department_topper
FROM student_results;
```

This identifies the top student in each department.

## 17.2 LAST_VALUE()

Returns the last value in the current window frame.

```sql
SELECT
    student_name,
    marks,
    LAST_VALUE(marks) OVER (
        ORDER BY marks
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS lowest_marks
FROM student_results;
```

### Important LAST_VALUE trap

Consider:

```sql
LAST_VALUE(marks) OVER (
    ORDER BY marks
)
```

This may not return the last mark in the entire partition.

The default frame ends at the current row's peer group.

To retrieve the last value across the entire partition, explicitly use:

```sql
ROWS BETWEEN UNBOUNDED PRECEDING
AND UNBOUNDED FOLLOWING
```

This is a classic SQL interview trap. 😈

## 17.3 NTH_VALUE()

Returns the value at a specified position within the current frame.

```sql
SELECT
    student_name,
    marks,
    NTH_VALUE(student_name, 2) OVER (
        ORDER BY marks DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS second_student
FROM student_results;
```

This retrieves the second student according to the specified ordering.

If the frame contains fewer than two rows, the result is NULL.

---

# 🏗️ 18. Named Windows

Sometimes multiple window functions use the same partitioning and ordering rules.

Instead of repeating the definition, we can name the window.

```sql
SELECT
    student_name,
    department,
    marks,
    RANK() OVER department_window AS department_rank,
    AVG(marks) OVER department_window AS department_average
FROM student_results
WINDOW department_window AS (
    PARTITION BY department
    ORDER BY marks DESC
);
```

This improves consistency and readability.

A named window can also be extended through window inheritance where the SQL rules permit it.

However, frame definitions and inherited window specifications have restrictions, so don't assume every named window can be modified arbitrarily.

---

# 🎯 19. Top-N Rows Per Group

This is one of the most important practical uses of window functions.

Business requirement:

> Return the top three students from every department.

A common beginner mistake is:

```sql
SELECT *
FROM student_results
ORDER BY marks DESC
LIMIT 3;
```

This returns the top three students overall.

It does not return three students per department.

### Correct solution using ROW_NUMBER()

```sql
WITH ranked_students AS (
    SELECT
        student_id,
        student_name,
        department,
        marks,
        ROW_NUMBER() OVER (
            PARTITION BY department
            ORDER BY marks DESC, student_id
        ) AS row_num
    FROM student_results
)
SELECT *
FROM ranked_students
WHERE row_num <= 3;
```

### Why use a CTE?

Window functions are evaluated after the WHERE filtering stage of the same SELECT query.

Therefore, you cannot directly filter on a window-function result in that query's WHERE clause.

The CTE calculates the ranking first.

The outer query then filters the calculated result.

### Choosing the right ranking function

| Requirement | Function |
|---|---|
| Exactly three rows per department where available | ROW_NUMBER |
| Include all ties at ranks up to three, with gaps | RANK |
| Include the top three distinct rank values | DENSE_RANK |

The distinction matters when students have equal marks.

---

# 🧪 20. Complete Practical Lab — University Performance Analytics Engine

Now let's build a practical analytical reporting system. 🚀

## 20.1 Create the database tables

```sql
CREATE TABLE departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id)
);

CREATE TABLE semester_results (
    result_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    semester INTEGER NOT NULL,
    marks NUMERIC(5,2) NOT NULL CHECK (marks BETWEEN 0 AND 100),
    UNIQUE (student_id, semester)
);
```

## 20.2 Insert sample data

```sql
INSERT INTO departments (department_name)
VALUES
    ('CSE'),
    ('IT'),
    ('ECE');

INSERT INTO students (student_name, department_id)
VALUES
    ('Aman', 1),
    ('Riya', 1),
    ('Rahul', 1),
    ('Neha', 2),
    ('Karan', 2),
    ('Priya', 3);

INSERT INTO semester_results (student_id, semester, marks)
VALUES
    (1, 1, 65),
    (1, 2, 72),
    (1, 3, 80),
    (2, 1, 85),
    (2, 2, 90),
    (2, 3, 95),
    (3, 1, 60),
    (3, 2, 68),
    (3, 3, 75),
    (4, 1, 70),
    (4, 2, 82),
    (5, 1, 75),
    (5, 2, 78),
    (6, 1, 88),
    (6, 2, 92);
```

These sample identity values assume a fresh database and the shown insertion order.

For robust reusable scripts, retrieve generated identifiers with `RETURNING`.

## 🔬 Lab 1 — Rank every student by their latest semester marks

```sql
WITH latest_results AS (
    SELECT
        s.student_id,
        s.student_name,
        r.marks,
        r.semester,
        ROW_NUMBER() OVER (
            PARTITION BY s.student_id
            ORDER BY r.semester DESC
        ) AS latest_row
    FROM students AS s
    JOIN semester_results AS r
        ON r.student_id = s.student_id
)
SELECT
    student_name,
    semester,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    ) AS overall_rank
FROM latest_results
WHERE latest_row = 1;
```

## 🔬 Lab 2 — Calculate each student's semester improvement

```sql
SELECT
    s.student_name,
    r.semester,
    r.marks,
    LAG(r.marks) OVER (
        PARTITION BY r.student_id
        ORDER BY r.semester
    ) AS previous_marks,
    r.marks - LAG(r.marks) OVER (
        PARTITION BY r.student_id
        ORDER BY r.semester
    ) AS improvement
FROM semester_results AS r
JOIN students AS s
    ON s.student_id = r.student_id
ORDER BY s.student_name, r.semester;
```

## 🔬 Lab 3 — Calculate running semester marks

```sql
SELECT
    s.student_name,
    r.semester,
    r.marks,
    SUM(r.marks) OVER (
        PARTITION BY r.student_id
        ORDER BY r.semester
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_marks
FROM semester_results AS r
JOIN students AS s
    ON s.student_id = r.student_id
ORDER BY s.student_name, r.semester;
```

## 🔬 Lab 4 — Calculate a three-semester moving average

```sql
SELECT
    s.student_name,
    r.semester,
    r.marks,
    AVG(r.marks) OVER (
        PARTITION BY r.student_id
        ORDER BY r.semester
        ROWS BETWEEN 2 PRECEDING
        AND CURRENT ROW
    ) AS moving_average
FROM semester_results AS r
JOIN students AS s
    ON s.student_id = r.student_id
ORDER BY s.student_name, r.semester;
```

## 🔬 Lab 5 — Rank students inside each department

```sql
WITH latest_results AS (
    SELECT
        s.student_id,
        s.student_name,
        s.department_id,
        r.marks,
        ROW_NUMBER() OVER (
            PARTITION BY s.student_id
            ORDER BY r.semester DESC
        ) AS latest_row
    FROM students AS s
    JOIN semester_results AS r
        ON r.student_id = s.student_id
)
SELECT
    student_name,
    department_id,
    marks,
    RANK() OVER (
        PARTITION BY department_id
        ORDER BY marks DESC
    ) AS department_rank
FROM latest_results
WHERE latest_row = 1;
```

## 🔬 Lab 6 — Generate a department analytics report

```sql
WITH latest_results AS (
    SELECT
        s.student_id,
        s.student_name,
        s.department_id,
        r.marks,
        ROW_NUMBER() OVER (
            PARTITION BY s.student_id
            ORDER BY r.semester DESC
        ) AS latest_row
    FROM students AS s
    JOIN semester_results AS r
        ON r.student_id = s.student_id
),
department_report AS (
    SELECT
        department_id,
        COUNT(*) AS total_students,
        AVG(marks) AS average_marks,
        MAX(marks) AS highest_marks,
        MIN(marks) AS lowest_marks
    FROM latest_results
    WHERE latest_row = 1
    GROUP BY department_id
)
SELECT
    d.department_name,
    dr.total_students,
    ROUND(dr.average_marks, 2) AS average_marks,
    dr.highest_marks,
    dr.lowest_marks,
    RANK() OVER (
        ORDER BY dr.average_marks DESC
    ) AS department_rank
FROM department_report AS dr
JOIN departments AS d
    ON d.department_id = dr.department_id
ORDER BY department_rank;
```

You have now built a multi-stage analytical reporting pipeline. 🎉

---

# 🏭 21. Real-World Industry Applications

Window functions are used throughout data-intensive software systems.

| Industry | Problem | Window function |
|---|---|---|
| Banking | Running account balance | SUM OVER |
| E-commerce | Top products per category | ROW_NUMBER |
| SaaS | Customer activity ranking | RANK |
| Education | Semester improvement | LAG |
| Finance | Moving financial averages | AVG OVER |
| Logistics | Previous shipment event | LAG |
| Marketing | Customer segmentation | NTILE |
| Healthcare analytics | Historical measurement comparison | LAG / LEAD |
| Retail | Daily cumulative sales | SUM OVER |

### Example — Financial running balance

```sql
SELECT
    account_id,
    transaction_date,
    transaction_id,
    amount,
    SUM(amount) OVER (
        PARTITION BY account_id
        ORDER BY transaction_date, transaction_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_balance_change
FROM account_transactions;
```

This calculates cumulative transaction movement.

A production banking ledger must also account for opening balances, transaction status, currency, reversal handling, and precise accounting rules.

A running sum alone is not a complete banking balance system. 🛡️

---

# ⚙️ 22. Performance Engineering

Window functions can involve sorting, partitioning and processing large sets of rows.

Understanding their execution cost is essential.

## 22.1 Inspect execution plans

```sql
EXPLAIN
SELECT
    student_id,
    marks,
    RANK() OVER (
        PARTITION BY student_id
        ORDER BY marks DESC
    )
FROM semester_results;
```

For actual execution information:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    student_id,
    marks,
    RANK() OVER (
        PARTITION BY student_id
        ORDER BY marks DESC
    )
FROM semester_results;
```

## 22.2 Common execution-plan components

You may encounter:

- Sort
- Incremental Sort
- WindowAgg
- Index Scan
- Index Only Scan
- Seq Scan

`WindowAgg` is a PostgreSQL execution-plan node used to evaluate window functions.

## 22.3 Index considerations

For this query:

```sql
SELECT
    student_id,
    semester,
    marks,
    LAG(marks) OVER (
        PARTITION BY student_id
        ORDER BY semester
    )
FROM semester_results;
```

An index such as:

```sql
CREATE INDEX idx_results_student_semester
ON semester_results(student_id, semester);
```

may help with relevant access and ordering requirements.

However, an index does not guarantee that PostgreSQL will avoid sorting or use an index scan.

The planner considers table size, statistics, selectivity, cost and other factors.

## 22.4 Engineering checklist

- Use deterministic ordering where row sequence matters.
- Avoid unnecessary partitions.
- Use suitable indexes where they benefit the workload.
- Understand frame semantics.
- Avoid sorting the same large dataset unnecessarily.
- Inspect actual execution plans.
- Test with realistic data volumes.
- Check whether multiple window functions can share compatible ordering.
- Monitor temporary-file activity for large sorts or window operations.

---

# 🧯 23. Common Mistakes and Troubleshooting

| Mistake | Why it happens | Correct approach |
|---|---|---|
| Using GROUP BY when individual rows are required | Confusing aggregation with windows | Use a window function |
| Filtering a window result in WHERE | Window results are not available at that query stage | Use a CTE or derived table |
| Unexpected ranking gaps | Using RANK instead of DENSE_RANK | Select the required ranking function |
| Unstable ROW_NUMBER values | Incomplete ordering | Add a unique tie-breaker |
| Unexpected LAST_VALUE result | Default frame ends at current peer group | Specify the intended frame |
| Incorrect moving average | Confusing physical rows with calendar periods | Choose an appropriate frame or date-series strategy |
| Incorrect running totals for tied dates | Ordering is not deterministic or peer semantics differ | Add a tie-breaker and explicit ROWS frame |
| Duplicate student results | Joining multiple one-to-many relations | Correct the join cardinality |
| Slow analytical query | Expensive sort or large partitions | Inspect plan and workload |

---

# 🎓 24. AKTU Examination Preparation

## Important theory questions

### Q1. Define a window function.

A window function performs calculations across a set of related rows while retaining the individual rows in the result.

### Q2. Differentiate aggregate functions and window functions.

| Aggregate | Window |
|---|---|
| Can reduce multiple rows into groups | Retains individual rows |
| Commonly used with GROUP BY | Uses OVER |
| Produces group-level output | Produces row-level output with analytical values |

### Q3. Explain PARTITION BY.

PARTITION BY divides the rows processed by a window function into independent logical groups.

### Q4. Differentiate ROW_NUMBER, RANK and DENSE_RANK.

| ROW_NUMBER | RANK | DENSE_RANK |
|---|---|---|
| Unique sequence | Ties share rank | Ties share rank |
| No gaps | Gaps after ties | No gaps after ties |

### Q5. Explain LAG and LEAD.

LAG retrieves a value from a preceding row, whereas LEAD retrieves a value from a following row according to the window ordering.

### Q6. What is a window frame?

A window frame is the subset of rows within a window considered for frame-sensitive window calculations for the current row.

## GATE-style conceptual questions

**Q1.** Does a window function necessarily reduce the number of rows?

**Answer:** No, window functions generally preserve individual result rows.

**Q2.** Which function assigns a unique sequential number to each row?

**Answer:** ROW_NUMBER().

**Q3.** Which function produces rank gaps after ties?

**Answer:** RANK().

**Q4.** Which function retrieves the preceding row's value?

**Answer:** LAG().

**Q5.** Which clause divides a window into groups?

**Answer:** PARTITION BY.

**Q6.** Which frame unit counts physical row positions?

**Answer:** ROWS.

---

# 🧠 25. Knowledge Check — Challenge Your Brain

Try answering before checking the key. 😈

### Question 1

Which clause activates window-function behaviour?

A. GROUP BY  
B. OVER  
C. HAVING  
D. DISTINCT

### Question 2

Which function assigns sequential row numbers?

A. RANK  
B. DENSE_RANK  
C. ROW_NUMBER  
D. NTILE

### Question 3

Which function retrieves a preceding row?

A. LEAD  
B. LAG  
C. FIRST_VALUE  
D. LAST_VALUE

### Question 4

Which ranking function does not leave gaps after ties?

A. RANK  
B. ROW_NUMBER  
C. DENSE_RANK  
D. PERCENT_RANK

### Question 5

What does PARTITION BY do?

A. Deletes duplicate rows  
B. Divides rows into logical groups  
C. Creates a permanent table  
D. Sorts the final output automatically

### Question 6

Which frame unit uses physical row positions?

A. RANGE  
B. GROUPS  
C. ROWS  
D. PARTITION

**Answer key:** 1-B, 2-C, 3-B, 4-C, 5-B, 6-C.

---

# 🧪 26. Independent Engineering Challenges

Now let's test whether you can build analytical SQL without copying the examples. 💪

## Beginner

1. Calculate the overall average marks using a window function.
2. Calculate department-wise averages.
3. Assign row numbers to students.
4. Rank students by marks.

## Intermediate

5. Rank students separately within each department.
6. Find each student's previous semester marks.
7. Calculate semester-wise improvement.
8. Calculate a running total of marks.
9. Calculate a three-row moving average.

## Advanced

10. Find the top three students in every department.
11. Find the second-highest distinct mark in each department.
12. Compare each student's marks with their department average.
13. Generate a department performance ranking.
14. Calculate cumulative sales per customer.

## Professional Challenge

Build a **DHritii Academic Analytics Engine**.

It should support:

- Student performance ranking.
- Department-wise comparisons.
- Semester improvement tracking.
- Moving averages.
- Cumulative marks.
- Top-N student reports.
- Department performance analytics.
- Query execution plan documentation.

For every feature, document:

1. Business requirement.
2. SQL implementation.
3. Expected output.
4. Edge cases.
5. Query execution plan.
6. Performance measurements.
7. Alternative implementation.
8. Final engineering decision.

---

# 🏆 27. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Window fundamentals | Explain OVER() |
| Partitioning | Calculate department averages |
| Window ordering | Produce deterministic rankings |
| ROW_NUMBER | Assign sequential positions |
| RANK | Handle ties and gaps |
| DENSE_RANK | Handle ties without gaps |
| PERCENT_RANK | Calculate relative rank |
| CUME_DIST | Calculate cumulative distribution |
| NTILE | Divide rows into buckets |
| LAG / LEAD | Compare adjacent records |
| Running totals | Calculate cumulative values |
| Moving averages | Implement sliding calculations |
| Window frames | Explain ROWS, RANGE and GROUPS |
| Value functions | Use FIRST_VALUE and LAST_VALUE |
| Named windows | Reuse window definitions |
| Top-N per group | Build department-wise ranking |
| Performance | Inspect EXPLAIN ANALYZE |

### Mastery levels

- **Level 1 — Understand:** Explain the concepts.
- **Level 2 — Implement:** Write analytical SQL independently.
- **Level 3 — Engineer:** Debug and optimise complex window queries.
- **Level 4 — Professional readiness:** Design reliable analytical reporting systems.

---

# 🔗 28. Knowledge Bridge — Module 14

Congratulations! 🎉

You can now use SQL to analyse relationships across rows without losing individual records.

But what happens when SQL logic becomes reusable business logic?

Suppose your application repeatedly needs to:

- Calculate a student's grade.
- Generate a final result.
- Validate a payment.
- Apply a business rule.
- Perform several database operations together.

Should the application repeat all these SQL statements everywhere?

Not necessarily.

PostgreSQL provides programmable database features for this purpose.

## Next Module 14 — Views, Materialized Views and Reusable Query Abstractions

We'll explore:

- Views.
- CREATE VIEW.
- Replacing and dropping views.
- Updatable views.
- CHECK OPTION.
- Materialized views.
- REFRESH MATERIALIZED VIEW.
- Indexing materialized views.
- View dependencies.
- Security considerations.
- Reporting architecture.
- Practical analytics dashboard lab.

---

# ❤️ Final Engineering Reminder

Window functions teach you to see a database as more than a collection of independent rows.

They let you analyse relationships between records, compare historical values, calculate rankings and build meaningful reports.

Remember:

**Partition → Order → Frame → Calculate → Analyse.**

Keep practising, keep experimenting, and never let a SQL query bully you. 😭💻

You're becoming a database engineer, one query at a time. 🚀
