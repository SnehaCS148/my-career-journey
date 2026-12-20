# MySQL L2 — Module 04
# SQL Implementation, Advanced Querying and Database Programming

> 🎯 **Mastery Level:** L2 — Implement  
>
> 🗄️ **Technology:** MySQL with InnoDB  
>
> 🧠 **Core Mission:** Learn to communicate with MySQL, retrieve and transform complex data, implement business logic, manage transactions and integrate SQL with real applications.

---

# 1. Welcome to the SQL Engineering Lab 🚀

Imagine that you are building a university management system. 🏫

Your database already contains:

- Students
- Departments
- Courses
- Teachers
- Enrolments
- Examination records
- Attendance
- Payments

Now imagine that your university administrator asks:

1. Show all students from the Computer Science department.
2. Find students whose marks are above the average.
3. Calculate the average marks of every department.
4. Find students who have not enrolled in any course.
5. Rank students according to their marks.
6. Calculate each student's total fee payment.
7. Generate a report containing the top three students from every department.

These are not seven different databases. 🧩

They are seven different problems that we solve by expressing our requirements through SQL.

**SQL is the language through which applications and engineers communicate with relational databases.** 💬

## 1.1 What will you learn?

By the end of this module, you should be able to:

| Area | Expected capability |
|---|---|
| SQL fundamentals | Write DDL, DML, DQL, DCL and TCL statements |
| CRUD | Insert, retrieve, update and delete records |
| Filtering | Build precise conditions and expressions |
| Joins | Retrieve related information from multiple tables |
| Aggregation | Calculate totals, averages, counts and grouped statistics |
| Subqueries | Write nested and correlated queries |
| CTEs | Organise complex queries into understandable stages |
| Window functions | Rank, compare and analyse rows without collapsing them |
| Views | Create reusable database-level query interfaces |
| Transactions | Control successful and failed groups of operations |
| Stored programs | Implement reusable database-side logic |
| JSON | Query and manipulate semi-structured data |
| Application integration | Execute SQL safely from application code |

---

# 2. First, Understand How SQL Communicates With a Database 🧠

Before writing complicated queries, understand the basic communication model.

## 2.1 The SQL communication pipeline

Imagine a restaurant. 🍽️

- You are the customer.
- The waiter receives your order.
- The kitchen understands the order.
- The kitchen prepares the food.
- The waiter delivers the result.

A database application works similarly.

```text
        APPLICATION
             |
             | SQL Query
             v
       MYSQL SERVER
             |
             v
       SQL PARSER
             |
             v
    SEMANTIC VALIDATION
             |
             v
       OPTIMIZER
             |
             v
       EXECUTION ENGINE
             |
             v
       INNODB STORAGE
             |
             v
       QUERY RESULT
             |
             v
        APPLICATION
```

🧠 Important distinction:

The SQL statement describes **what result you want**, while MySQL determines how to retrieve or modify the data.

This is the declarative nature of SQL.

## 2.2 SQL categories

SQL statements are commonly grouped into five educational categories. 📚

| Category | Full form | Purpose | Examples |
|---|---|---|---|
| DDL | Data Definition Language | Define database structures | CREATE, ALTER, DROP |
| DML | Data Manipulation Language | Modify records | INSERT, UPDATE, DELETE |
| DQL | Data Query Language | Retrieve records | SELECT |
| DCL | Data Control Language | Manage permissions | GRANT, REVOKE |
| TCL | Transaction Control Language | Control transactions | COMMIT, ROLLBACK |

Note: DQL is a commonly used educational classification; it is not always treated as a separate formal SQL category.

### Visual memory trick 🎯

```text
DDL  = Build the house       🏠
DML  = Move furniture        🛋️
DQL  = Look inside           👀
DCL  = Control who enters    🔐
TCL  = Confirm or undo work  ↩️
```

---

# 3. Our Practice Database — University Management System 🏫

We will use one consistent database throughout this module.

## 3.1 Database architecture

```text
UNIVERSITY_DB
│
├── departments
│   ├── department_id
│   └── department_name
│
├── students
│   ├── student_id
│   ├── student_name
│   ├── email
│   ├── department_id
│   └── admission_year
│
├── courses
│   ├── course_id
│   ├── course_name
│   ├── department_id
│   └── credits
│
├── enrollments
│   ├── enrollment_id
│   ├── student_id
│   ├── course_id
│   └── enrollment_date
│
└── marks
    ├── mark_id
    ├── student_id
    ├── course_id
    └── marks_obtained
```

The relationship structure is:

```text
DEPARTMENTS
     |
     | 1
     |
     | N
  STUDENTS
     |
     | 1
     |
     | N
   MARKS
     |
     | N
     |
     | 1
  COURSES

STUDENTS
     |
     | 1
     |
     | N
ENROLLMENTS
     |
     | N
     |
     | 1
  COURSES
```

A student belongs to a department, and students can enrol in multiple courses. 🔗

## 3.2 Create the database

```sql
CREATE DATABASE university_db;

USE university_db;
```

Create the department table:

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
```

Create the student table:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    department_id INT,
    admission_year YEAR,

    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);
```

Create the course table:

```sql
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    credits INT NOT NULL,

    CONSTRAINT chk_course_credits
        CHECK (credits BETWEEN 1 AND 6),

    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);
```

Create the enrolment table:

```sql
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,

    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id),

    CONSTRAINT uq_student_course
        UNIQUE (student_id, course_id)
);
```

Create the marks table:

```sql
CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    marks_obtained DECIMAL(5,2) NOT NULL,

    CONSTRAINT chk_marks
        CHECK (marks_obtained BETWEEN 0 AND 100),

    CONSTRAINT fk_marks_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_marks_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);
```

⚠️ CHECK constraints are enforced in MySQL 8.0.16 and later. Always verify your actual server version.

## 3.3 Insert sample data

```sql
INSERT INTO departments
(department_id, department_name)
VALUES
(1, 'Computer Science'),
(2, 'Mechanical Engineering'),
(3, 'Electronics');
```

```sql
INSERT INTO students
(student_name, email, department_id, admission_year)
VALUES
('Aarav', 'aarav@example.com', 1, 2024),
('Riya', 'riya@example.com', 1, 2024),
('Kabir', 'kabir@example.com', 2, 2023),
('Ananya', 'ananya@example.com', 3, 2024),
('Dev', 'dev@example.com', 1, 2023);
```

```sql
INSERT INTO courses
(course_name, department_id, credits)
VALUES
('Data Structures', 1, 4),
('Database Systems', 1, 4),
('Thermodynamics', 2, 3),
('Digital Electronics', 3, 4);
```

```sql
INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-01-10'),
(1, 2, '2026-01-10'),
(2, 1, '2026-01-11'),
(3, 3, '2026-01-12'),
(4, 4, '2026-01-13');
```

```sql
INSERT INTO marks
(student_id, course_id, marks_obtained)
VALUES
(1, 1, 91.50),
(1, 2, 88.00),
(2, 1, 84.00),
(3, 3, 76.00),
(4, 4, 93.00),
(5, 1, 79.00);
```

Now we have a small working dataset. 🎉

---

# 4. CRUD Operations — The Four Basic Database Actions 🔧

CRUD is one of the most important concepts in application development.

CRUD means:

- Create
- Read
- Update
- Delete

Almost every database-backed application uses these operations.

## 4.1 CREATE — Insert new records

Suppose a new student joins the university.

```sql
INSERT INTO students (
    student_name,
    email,
    department_id,
    admission_year
)
VALUES (
    'Ishita',
    'ishita@example.com',
    1,
    2026
);
```

Insert multiple records:

```sql
INSERT INTO students (
    student_name,
    email,
    department_id,
    admission_year
)
VALUES
('Manav', 'manav@example.com', 2, 2026),
('Sara', 'sara@example.com', 3, 2026);
```

Insert only selected columns:

```sql
INSERT INTO students (
    student_name,
    department_id
)
VALUES (
    'Nikhil',
    1
);
```

Here, omitted columns receive their defined default values or NULL where permitted.

### Verify inserted data

```sql
SELECT *
FROM students;
```

## 4.2 READ — Retrieve records

Retrieve all columns:

```sql
SELECT *
FROM students;
```

Retrieve selected columns:

```sql
SELECT
    student_id,
    student_name,
    email
FROM students;
```

Give a calculated or renamed column:

```sql
SELECT
    student_name AS name,
    admission_year AS joining_year
FROM students;
```

`AS` assigns an alias to the output column.

### Why avoid SELECT * in production?

Imagine a table containing 70 columns, but your application needs only three. 😵‍💫

`SELECT *` may:

- Transfer unnecessary data.
- Increase network traffic.
- Make application behaviour sensitive to schema changes.
- Complicate result mapping.
- Reduce the usefulness of covering indexes in some query plans.

Prefer explicit columns in production queries.

## 4.3 UPDATE — Modify records

Suppose Aarav changes his email.

```sql
UPDATE students
SET email = 'aarav.singh@example.com'
WHERE student_id = 1;
```

Update multiple columns:

```sql
UPDATE students
SET
    email = 'new_email@example.com',
    department_id = 2
WHERE student_id = 1;
```

⚠️ The `WHERE` clause is extremely important.

Consider:

```sql
UPDATE students
SET department_id = 2;
```

This updates every row in the table.

### Engineering habit

Before a critical update, preview the target records:

```sql
SELECT *
FROM students
WHERE student_id = 1;
```

Then execute the update and verify the result.

## 4.4 DELETE — Remove records

```sql
DELETE FROM students
WHERE student_id = 6;
```

Delete records matching a condition:

```sql
DELETE FROM students
WHERE admission_year < 2020;
```

Delete every record:

```sql
DELETE FROM students;
```

The final statement removes all rows but retains the table structure.

Compare:

| Statement | Effect |
|---|---|
| DELETE | Removes matching rows |
| TRUNCATE TABLE | Removes all rows using a DDL operation |
| DROP TABLE | Removes the table itself |

⚠️ TRUNCATE and DROP have different transactional and implicit-commit behaviour from ordinary DELETE. Do not treat them as interchangeable rollback-friendly commands.

---

# 5. Filtering — Teach MySQL Which Rows You Want 🎯

Suppose the students table has 100,000 records.

You do not want every student. You want only students belonging to Computer Science.

This is the job of `WHERE`.

## 5.1 Basic comparison operators

| Operator | Meaning |
|---|---|
| = | Equal |
| != or <> | Not equal |
| > | Greater than |
| < | Less than |
| >= | Greater than or equal |
| <= | Less than or equal |

Example:

```sql
SELECT *
FROM marks
WHERE marks_obtained >= 80;
```

This returns students whose marks are at least 80.

## 5.2 Logical operators

### AND

Both conditions must be true.

```sql
SELECT *
FROM students
WHERE department_id = 1
AND admission_year = 2024;
```

### OR

At least one condition must be true.

```sql
SELECT *
FROM students
WHERE department_id = 1
OR department_id = 3;
```

### NOT

Reverses a condition.

```sql
SELECT *
FROM students
WHERE NOT department_id = 1;
```

### Visual understanding

```text
AND

Condition A:  TRUE
Condition B:  TRUE
Result:       TRUE


OR

Condition A:  TRUE
Condition B:  FALSE
Result:       TRUE


NOT

Condition:    TRUE
Result:       FALSE
```

## 5.3 BETWEEN

Retrieve marks within a range.

```sql
SELECT *
FROM marks
WHERE marks_obtained BETWEEN 80 AND 90;
```

`BETWEEN` includes both boundaries.

It is equivalent to:

```sql
WHERE marks_obtained >= 80
AND marks_obtained <= 90;
```

## 5.4 IN

Suppose you want students from departments 1 and 3.

```sql
SELECT *
FROM students
WHERE department_id IN (1, 3);
```

Equivalent alternative:

```sql
WHERE department_id = 1
OR department_id = 3;
```

`IN` is cleaner when multiple alternatives exist.

## 5.5 LIKE — Pattern matching

Find names beginning with A:

```sql
SELECT *
FROM students
WHERE student_name LIKE 'A%';
```

Find names ending with a:

```sql
SELECT *
FROM students
WHERE student_name LIKE '%a';
```

Find names containing av:

```sql
SELECT *
FROM students
WHERE student_name LIKE '%av%';
```

Wildcards:

| Wildcard | Meaning |
|---|---|
| `%` | Zero or more characters |
| `_` | Exactly one character |

Example:

```sql
SELECT *
FROM students
WHERE student_name LIKE '_a%';
```

This matches names whose second character is `a`.

⚠️ LIKE case sensitivity depends on the collation and comparison context.

## 5.6 NULL filtering

NULL means that a value is unknown, missing or unavailable.

It is not the same as:

- Zero
- Empty string
- False

Incorrect:

```sql
SELECT *
FROM students
WHERE email = NULL;
```

Correct:

```sql
SELECT *
FROM students
WHERE email IS NULL;
```

For non-NULL values:

```sql
SELECT *
FROM students
WHERE email IS NOT NULL;
```

### NULL-safe equality

MySQL provides the `<=>` operator.

```sql
SELECT *
FROM students
WHERE email <=> NULL;
```

This is a NULL-safe equality comparison.

---

# 6. SQL Three-Valued Logic — The NULL Mystery 🧩

Normal Boolean logic has two values:

```text
TRUE
FALSE
```

SQL introduces a third:

```text
UNKNOWN
```

Why?

Because a database may not know the actual value.

Consider:

```sql
SELECT NULL = 10;
```

The result is UNKNOWN, represented as NULL in the result.

### Important logical table

| Expression | Result |
|---|---|
| TRUE AND UNKNOWN | UNKNOWN |
| FALSE AND UNKNOWN | FALSE |
| TRUE OR UNKNOWN | TRUE |
| FALSE OR UNKNOWN | UNKNOWN |
| NOT UNKNOWN | UNKNOWN |

This matters because the `WHERE` clause retains rows only when its condition is TRUE.

Rows evaluating to FALSE or UNKNOWN are not selected.

## 6.1 COALESCE

Returns the first non-NULL expression.

```sql
SELECT
    student_name,
    COALESCE(email, 'Email unavailable') AS contact
FROM students;
```

## 6.2 IFNULL

MySQL-specific function that returns an alternative if the first argument is NULL.

```sql
SELECT
    student_name,
    IFNULL(email, 'Not provided') AS email_status
FROM students;
```

## 6.3 NULLIF

Returns NULL if both arguments are equal.

```sql
SELECT NULLIF(10, 10);
```

Result:

```text
NULL
```

Useful for avoiding division by zero:

```sql
SELECT
    100 / NULLIF(0, 0) AS result;
```

The result is NULL instead of attempting division by zero.

---

# 7. Expressions and CASE — Give SQL Decision-Making Ability 🧠

SQL can perform calculations and conditional transformations.

## 7.1 Arithmetic expressions

```sql
SELECT
    student_id,
    marks_obtained,
    marks_obtained + 5 AS bonus_marks,
    marks_obtained * 2 AS doubled_marks
FROM marks;
```

Arithmetic operators:

| Operator | Meaning |
|---|---|
| + | Addition |
| - | Subtraction |
| * | Multiplication |
| / | Division |
| DIV | Integer division |
| % or MOD() | Remainder |

## 7.2 CASE expression

Imagine that a university wants to assign grades based on marks.

```sql
SELECT
    student_id,
    marks_obtained,

    CASE
        WHEN marks_obtained >= 90 THEN 'A+'
        WHEN marks_obtained >= 80 THEN 'A'
        WHEN marks_obtained >= 70 THEN 'B'
        WHEN marks_obtained >= 60 THEN 'C'
        ELSE 'Needs Improvement'
    END AS grade

FROM marks;
```

### Visual decision tree

```text
              MARKS
                |
          Is marks >= 90?
            /       \
          YES       NO
           |         |
          A+     Is marks >= 80?
                   /       \
                 YES       NO
                  |         |
                  A     Is marks >= 70?
                           /      \
                         YES      NO
                          |        |
                          B    Continue...
```

The first matching condition determines the result.

### CASE with UPDATE

```sql
UPDATE marks
SET marks_obtained =
    CASE
        WHEN marks_obtained > 95 THEN 95
        ELSE marks_obtained
    END;
```

This caps values at 95.

⚠️ This example changes stored data. Test with SELECT first if you are unsure about the intended effect.

---

# 8. JOINs — Connect Information Across Tables 🔗

This is one of the most important SQL topics.

Imagine two tables.

### students

| student_id | student_name | department_id |
|---:|---|---:|
| 1 | Aarav | 1 |
| 2 | Riya | 1 |
| 3 | Kabir | 2 |
| 4 | Ananya | 3 |

### departments

| department_id | department_name |
|---:|---|
| 1 | Computer Science |
| 2 | Mechanical |
| 3 | Electronics |
| 4 | Civil |

Suppose you want the student's name and department name together.

The student table contains the department ID, not the department name.

We need a JOIN.

## 8.1 INNER JOIN

Returns rows that match in both tables.

```sql
SELECT
    s.student_name,
    d.department_name

FROM students AS s

INNER JOIN departments AS d
    ON s.department_id = d.department_id;
```

### Visualisation

```text
STUDENTS                 DEPARTMENTS

  1 Aarav       <---->   1 Computer Science
  2 Riya        <---->   1 Computer Science
  3 Kabir       <---->   2 Mechanical
  4 Ananya      <---->   3 Electronics

          INNER JOIN

Only matching relationships are returned.
```

The Civil department is not returned because no student belongs to it.

## 8.2 LEFT JOIN

Returns:

- Every row from the left table.
- Matching rows from the right table.
- NULL values when no right-side match exists.

```sql
SELECT
    d.department_name,
    s.student_name

FROM departments AS d

LEFT JOIN students AS s
    ON d.department_id = s.department_id;
```

Now the Civil department appears with NULL student information.

### Visualisation

```text
LEFT TABLE               RIGHT TABLE

  A     <-------------->   A
  B     <-------------->   B
  C     <-------------->   X

LEFT JOIN keeps:

  A
  B
  C

Even if C has no matching row.
```

## 8.3 RIGHT JOIN

Returns every row from the right table and matching rows from the left.

```sql
SELECT
    s.student_name,
    d.department_name

FROM students AS s

RIGHT JOIN departments AS d
    ON s.department_id = d.department_id;
```

RIGHT JOIN can often be rewritten as a LEFT JOIN by reversing table order.

## 8.4 CROSS JOIN

Returns the Cartesian product.

If table A has 3 rows and table B has 4 rows:

```text
3 × 4 = 12 rows
```

Example:

```sql
SELECT
    s.student_name,
    c.course_name

FROM students AS s

CROSS JOIN courses AS c;
```

Every student is paired with every course.

⚠️ CROSS JOIN can generate huge result sets. Use it intentionally.

## 8.5 SELF JOIN

A table can join with itself.

Imagine an employee table:

| employee_id | employee_name | manager_id |
|---:|---|---:|
| 1 | Director | NULL |
| 2 | Manager | 1 |
| 3 | Developer | 2 |

To display employees with their managers:

```sql
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager

FROM employees AS e

LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id;
```

The same table is represented by two aliases.

## 8.6 FULL OUTER JOIN

MySQL does not directly support the standard `FULL OUTER JOIN` syntax.

A common approach is to combine LEFT JOIN and RIGHT JOIN results with UNION.

```sql
SELECT
    s.student_name,
    d.department_name

FROM students AS s

LEFT JOIN departments AS d
    ON s.department_id = d.department_id

UNION

SELECT
    s.student_name,
    d.department_name

FROM students AS s

RIGHT JOIN departments AS d
    ON s.department_id = d.department_id;
```

`UNION` removes duplicate result rows.

If you use `UNION ALL`, duplicates are retained.

### JOIN comparison table

| JOIN | Result |
|---|---|
| INNER | Matching rows only |
| LEFT | All left rows + matches |
| RIGHT | All right rows + matches |
| CROSS | Every possible combination |
| SELF | Table joined with itself |
| FULL OUTER | Both sides, matched and unmatched; use a workaround in MySQL |

---

# 9. Aggregation — Convert Rows Into Useful Information 📊

Imagine that a department contains 500 students.

You may want:

- Total students.
- Average marks.
- Highest marks.
- Lowest marks.
- Total marks.

Aggregate functions help answer these questions.

## 9.1 COUNT()

```sql
SELECT COUNT(*)
FROM students;
```

Counts rows.

```sql
SELECT COUNT(email)
FROM students;
```

Counts non-NULL email values.

Important distinction:

- COUNT(*) counts rows.
- COUNT(column) counts non-NULL values in that column.
- COUNT(DISTINCT column) counts distinct non-NULL values.

## 9.2 SUM()

```sql
SELECT SUM(marks_obtained)
FROM marks;
```

Calculates total marks.

## 9.3 AVG()

```sql
SELECT AVG(marks_obtained)
FROM marks;
```

Calculates average marks.

## 9.4 MIN() and MAX()

```sql
SELECT
    MIN(marks_obtained) AS lowest_marks,
    MAX(marks_obtained) AS highest_marks
FROM marks;
```

## 9.5 GROUP BY

Suppose you want the average marks of every course.

```sql
SELECT
    course_id,
    AVG(marks_obtained) AS average_marks

FROM marks

GROUP BY course_id;
```

### How GROUP BY works

Imagine the marks table:

| student_id | course_id | marks |
|---:|---:|---:|
| 1 | 1 | 91 |
| 2 | 1 | 84 |
| 3 | 2 | 88 |
| 4 | 2 | 76 |

GROUP BY course_id creates groups:

```text
GROUP 1: COURSE 1
91, 84
   |
   AVG
   |
87.5


GROUP 2: COURSE 2
88, 76
   |
   AVG
   |
82
```

The output contains one result per group.

## 9.6 HAVING

`WHERE` filters rows before grouping.

`HAVING` filters groups after grouping.

Example:

```sql
SELECT
    course_id,
    AVG(marks_obtained) AS average_marks

FROM marks

GROUP BY course_id

HAVING AVG(marks_obtained) > 85;
```

Only courses with average marks greater than 85 are returned.

### WHERE vs HAVING

| WHERE | HAVING |
|---|---|
| Filters rows | Filters groups |
| Applied before grouping | Applied after grouping |
| Normally used without aggregate conditions | Commonly used with aggregate conditions |

### Logical query processing model

A simplified logical model is:

```text
FROM / JOIN
     |
   WHERE
     |
  GROUP BY
     |
   HAVING
     |
   SELECT
     |
  DISTINCT
     |
  ORDER BY
     |
   LIMIT
```

This is a conceptual explanation of query semantics, not a guarantee of the physical execution order chosen by MySQL.

## 9.7 ONLY_FULL_GROUP_BY

MySQL may reject queries such as:

```sql
SELECT
    department_id,
    student_name,
    COUNT(*)

FROM students

GROUP BY department_id;
```

Why?

Because a department may contain multiple student names.

Which student name should MySQL return?

There is no unambiguous answer.

When `ONLY_FULL_GROUP_BY` is enabled, MySQL requires selected nonaggregated expressions to be grouped or functionally dependent on grouped columns, subject to its functional-dependency rules.

Correct alternative:

```sql
SELECT
    department_id,
    COUNT(*) AS total_students

FROM students

GROUP BY department_id;
```

Or group by both columns if that is the intended result.

---

# 10. Subqueries — A Query Inside Another Query 🪆

A subquery is a query nested inside another SQL statement.

Imagine asking:

> Find students whose marks are higher than the average marks of all students.

First, calculate the average.

```sql
SELECT AVG(marks_obtained)
FROM marks;
```

Then retrieve students whose marks exceed that average.

```sql
SELECT *
FROM marks
WHERE marks_obtained > (
    SELECT AVG(marks_obtained)
    FROM marks
);
```

The inner query calculates the average.

The outer query uses that result.

## 10.1 Scalar subquery

A scalar subquery returns one value.

```sql
SELECT
    student_name

FROM students

WHERE student_id = (
    SELECT MIN(student_id)
    FROM students
);
```

## 10.2 Multi-row subquery with IN

```sql
SELECT *
FROM students

WHERE student_id IN (
    SELECT student_id
    FROM marks
    WHERE marks_obtained > 90
);
```

The inner query returns student IDs.

The outer query retrieves matching students.

## 10.3 EXISTS

EXISTS checks whether a subquery returns at least one row.

Find students who have enrolled in a course:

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

`SELECT 1` is commonly used because EXISTS cares about whether a row exists, not the selected value.

## 10.4 NOT EXISTS

Find students who have not enrolled in any course:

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

This is a common anti-join pattern.

## 10.5 Correlated subquery

A correlated subquery references a column from the outer query.

Example:

```sql
SELECT
    s.student_id,
    s.student_name

FROM students AS s

WHERE EXISTS (
    SELECT 1
    FROM marks AS m
    WHERE m.student_id = s.student_id
    AND m.marks_obtained > 90
);
```

The inner query refers to `s.student_id`.

Conceptually, its condition is evaluated in relation to each outer student row, although the optimizer may transform the query into a more efficient execution strategy.

## 10.6 ANY and ALL

`ANY` means at least one comparison must be true.

`ALL` means every comparison must be true.

Example:

```sql
SELECT *
FROM marks

WHERE marks_obtained > ANY (
    SELECT marks_obtained
    FROM marks
    WHERE course_id = 2
);
```

This selects marks greater than at least one mark returned by the inner query.

Example using ALL:

```sql
SELECT *
FROM marks

WHERE marks_obtained > ALL (
    SELECT marks_obtained
    FROM marks
    WHERE course_id = 2
);
```

This requires the mark to be greater than every returned value.

⚠️ Be careful with NULL values in subqueries, especially when using NOT IN. UNKNOWN results can produce surprising behaviour. NOT EXISTS is often easier to reason about for anti-join logic.

---

# 11. Common Table Expressions — Make Complex Queries Readable 🧩

A Common Table Expression, or CTE, is a named temporary result defined inside a SQL statement.

It is introduced using `WITH`.

Think of a CTE as a named step in a calculation.

Instead of writing one enormous query, divide the work into logical stages.

## 11.1 Basic CTE

```sql
WITH high_scorers AS (
    SELECT
        student_id,
        course_id,
        marks_obtained

    FROM marks

    WHERE marks_obtained >= 85
)

SELECT *
FROM high_scorers;
```

The CTE is named `high_scorers`.

The main query reads from it.

## 11.2 Multiple CTEs

```sql
WITH course_averages AS (
    SELECT
        course_id,
        AVG(marks_obtained) AS average_marks

    FROM marks

    GROUP BY course_id
),

high_average_courses AS (
    SELECT *
    FROM course_averages
    WHERE average_marks > 85
)

SELECT *
FROM high_average_courses;
```

This query has two logical stages.

```text
MARKS TABLE
     |
     v
COURSE AVERAGES
     |
     v
FILTER HIGH AVERAGES
     |
     v
FINAL RESULT
```

## 11.3 Recursive CTE

A recursive CTE repeatedly refers to its own result.

It is useful for hierarchical data.

Examples:

- Employee reporting hierarchy.
- Category trees.
- Organisation structures.
- Parent-child relationships.
- Generating sequences.

Example: generate numbers from 1 to 5.

```sql
WITH RECURSIVE number_sequence AS (

    SELECT 1 AS number

    UNION ALL

    SELECT number + 1
    FROM number_sequence
    WHERE number < 5

)

SELECT *
FROM number_sequence;
```

Conceptually:

```text
START
  |
  1
  |
  2
  |
  3
  |
  4
  |
  5
  |
STOP
```

A recursive CTE has:

1. An anchor member.
2. A recursive member.
3. A termination condition.

Without a valid stopping condition, recursive processing may continue until a configured recursion limit is reached.

⚠️ CTE support, including recursive CTEs, is available in MySQL 8.0 and later.

---

# 12. Window Functions — Analyse Rows Without Losing Them 🪟

This is an especially powerful SQL feature.

First, understand the difference between aggregation and window functions.

### GROUP BY

```sql
SELECT
    course_id,
    AVG(marks_obtained)

FROM marks

GROUP BY course_id;
```

One row is returned for each course group.

### Window function

```sql
SELECT
    student_id,
    course_id,
    marks_obtained,

    AVG(marks_obtained) OVER (
        PARTITION BY course_id
    ) AS course_average

FROM marks;
```

Every original mark row remains visible.

The course average is added to each row.

### Visual comparison

```text
GROUP BY

91
84       ----> COURSE 1 ----> 87.5
88
76       ----> COURSE 2 ----> 82


WINDOW FUNCTION

91  ----> 87.5
84  ----> 87.5
88  ----> 82
76  ----> 82
```

## 12.1 PARTITION BY

Divides rows into logical groups for window calculations.

```sql
SELECT
    student_id,
    course_id,
    marks_obtained,

    AVG(marks_obtained) OVER (
        PARTITION BY course_id
    ) AS course_average

FROM marks;
```

The average is calculated separately for each course.

## 12.2 ORDER BY inside a window

```sql
SELECT
    student_id,
    marks_obtained,

    ROW_NUMBER() OVER (
        ORDER BY marks_obtained DESC
    ) AS position

FROM marks;
```

Rows receive sequential positions.

## 12.3 ROW_NUMBER()

Assigns a unique sequential number.

```sql
ROW_NUMBER() OVER (
    ORDER BY marks_obtained DESC
)
```

## 12.4 RANK()

Assigns the same rank to tied values and leaves gaps after ties.

```sql
RANK() OVER (
    ORDER BY marks_obtained DESC
)
```

## 12.5 DENSE_RANK()

Assigns the same rank to tied values without leaving gaps.

```sql
DENSE_RANK() OVER (
    ORDER BY marks_obtained DESC
)
```

### Ranking example

| Marks | ROW_NUMBER | RANK | DENSE_RANK |
|---:|---:|---:|---:|
| 95 | 1 | 1 | 1 |
| 90 | 2 | 2 | 2 |
| 90 | 3 | 2 | 2 |
| 80 | 4 | 4 | 3 |

## 12.6 Rank students inside each course

```sql
SELECT
    student_id,
    course_id,
    marks_obtained,

    DENSE_RANK() OVER (
        PARTITION BY course_id
        ORDER BY marks_obtained DESC
    ) AS course_rank

FROM marks;
```

## 12.7 Find the top two students per course

```sql
WITH ranked_students AS (

    SELECT
        student_id,
        course_id,
        marks_obtained,

        ROW_NUMBER() OVER (
            PARTITION BY course_id
            ORDER BY marks_obtained DESC, student_id
        ) AS row_position

    FROM marks

)

SELECT *
FROM ranked_students
WHERE row_position <= 2;
```

The extra `student_id` ordering makes the result deterministic when marks are tied.

## 12.8 Running total

```sql
SELECT
    student_id,
    marks_obtained,

    SUM(marks_obtained) OVER (
        ORDER BY student_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total

FROM marks;
```

This calculates a cumulative total.

## 12.9 LAG and LEAD

`LAG()` accesses an earlier row.

`LEAD()` accesses a later row.

```sql
SELECT
    student_id,
    marks_obtained,

    LAG(marks_obtained) OVER (
        ORDER BY student_id
    ) AS previous_marks,

    LEAD(marks_obtained) OVER (
        ORDER BY student_id
    ) AS next_marks

FROM marks;
```

Useful for:

- Comparing previous and current values.
- Detecting changes.
- Analysing trends.
- Calculating differences.

⚠️ Window functions do not automatically guarantee final result ordering. Add an outer ORDER BY when the displayed order matters.

---

# 13. Set Operations — Combine Query Results 🔀

Set operations combine the outputs of multiple SELECT statements.

## 13.1 UNION

Combines results and removes duplicate rows.

```sql
SELECT student_name
FROM students
WHERE department_id = 1

UNION

SELECT student_name
FROM students
WHERE department_id = 3;
```

## 13.2 UNION ALL

Combines results without removing duplicates.

```sql
SELECT student_name
FROM students
WHERE department_id = 1

UNION ALL

SELECT student_name
FROM students
WHERE department_id = 3;
```

`UNION ALL` is generally less expensive when duplicate removal is unnecessary.

## 13.3 INTERSECT and EXCEPT

Modern MySQL 8.0 releases support INTERSECT and EXCEPT.

Their availability should be checked against the exact server version.

INTERSECT returns rows common to both query results.

```sql
SELECT student_id
FROM marks
WHERE marks_obtained > 80

INTERSECT

SELECT student_id
FROM enrollments
WHERE course_id = 1;
```

EXCEPT returns rows from the first result that do not appear in the second.

```sql
SELECT student_id
FROM students

EXCEPT

SELECT student_id
FROM enrollments;
```

⚠️ Set-operation queries must have compatible numbers of columns and compatible corresponding data types.

---

# 14. Views — Create Reusable Query Interfaces 🪞

A view is a named query that can be queried like a table.

Imagine that the university repeatedly needs a report containing student names and department names.

Instead of rewriting the JOIN every time, create a view.

```sql
CREATE VIEW student_department_view AS

SELECT
    s.student_id,
    s.student_name,
    d.department_name

FROM students AS s

JOIN departments AS d
    ON s.department_id = d.department_id;
```

Now:

```sql
SELECT *
FROM student_department_view;
```

## 14.1 Why use views?

- Simplify repeated queries.
- Provide a stable interface to underlying tables.
- Hide unnecessary columns.
- Help implement access-control boundaries.
- Make reporting queries easier to maintain.

## 14.2 Modify a view

```sql
CREATE OR REPLACE VIEW student_department_view AS

SELECT
    s.student_id,
    s.student_name,
    s.email,
    d.department_name

FROM students AS s

JOIN departments AS d
    ON s.department_id = d.department_id;
```

## 14.3 Drop a view

```sql
DROP VIEW student_department_view;
```

### Important distinction

A normal view does not independently store its result as a persistent table.

Its query is used when the view is referenced.

MySQL does not provide native materialized views in the same way some other database systems do.

Materialized-result patterns can be implemented using tables and refresh logic.

---

# 15. Prepared Statements — Protect Your Application From SQL Injection 🔐

This section is essential for anyone developing backend applications.

Imagine a login form.

A user enters:

```text
Username: aman
Password: mypassword
```

Your application constructs a query.

An unsafe implementation might concatenate user input directly into SQL.

```text
"SELECT * FROM users WHERE username = '" + username + "'"
```

What happens if malicious input changes the meaning of the SQL statement?

This is SQL injection.

## 15.1 The correct principle

Never treat untrusted user input as trusted SQL syntax.

Use parameterised queries.

### MySQL prepared statement example

```sql
PREPARE student_query
FROM
'SELECT *
 FROM students
 WHERE department_id = ?';

SET @department = 1;

EXECUTE student_query USING @department;

DEALLOCATE PREPARE student_query;
```

The `?` represents a parameter marker.

The parameter is supplied separately from the SQL statement.

## 15.2 Why parameterisation matters

```text
UNSAFE APPROACH

User Input
    |
    v
String Concatenation
    |
    v
SQL Statement
    |
    v
Potential SQL Injection


SAFE APPROACH

SQL Template
    +
Bound Parameters
    |
    v
Database Driver
    |
    v
Parameterised Execution
```

## 15.3 Important security rules

1. Use prepared or parameterised queries.
2. Never concatenate untrusted values into SQL.
3. Validate application input.
4. Use least-privilege database accounts.
5. Never expose database credentials in frontend code.
6. Use secure secret management.
7. Restrict dynamic identifiers and sort directions using allowlists.

⚠️ SQL parameters generally represent values, not arbitrary table names, column names or SQL keywords.

For dynamic identifiers, use strict allowlists and safe query construction.

---

# 16. Transactions — Make Multiple Operations Behave as One Unit 💳

Imagine transferring ₹1,000 from Account A to Account B.

Two operations are required:

1. Subtract ₹1,000 from A.
2. Add ₹1,000 to B.

What if the first operation succeeds but the second fails?

Money disappears from the system.

A transaction helps ensure that the operations are treated as one logical unit.

## 16.1 Transaction structure

```text
          BEGIN
            |
            v
      SUBTRACT MONEY
            |
            v
       ADD MONEY
            |
            v
      BOTH SUCCESSFUL?
         /       \
       YES       NO
        |         |
      COMMIT   ROLLBACK
```

## 16.2 Create a bank account table

```sql
CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL
);
```

Insert accounts:

```sql
INSERT INTO bank_accounts
(account_id, account_holder, balance)
VALUES
(1, 'Aarav', 10000.00),
(2, 'Riya', 5000.00);
```

## 16.3 Execute a transfer transaction

```sql
START TRANSACTION;

UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_id = 1
AND balance >= 1000;

UPDATE bank_accounts
SET balance = balance + 1000
WHERE account_id = 2;

COMMIT;
```

⚠️ This is a teaching example, not a complete production transfer implementation.

A production implementation must verify that both expected rows were updated, handle errors and roll back if any step fails.

## 16.4 ROLLBACK

Suppose you make an accidental modification.

```sql
START TRANSACTION;

UPDATE bank_accounts
SET balance = balance - 500
WHERE account_id = 1;

ROLLBACK;
```

The transaction's uncommitted change is undone.

## 16.5 SAVEPOINT

A savepoint creates a point inside a transaction to which you can roll back.

```sql
START TRANSACTION;

UPDATE bank_accounts
SET balance = balance - 500
WHERE account_id = 1;

SAVEPOINT after_debit;

UPDATE bank_accounts
SET balance = balance + 500
WHERE account_id = 2;

ROLLBACK TO SAVEPOINT after_debit;

COMMIT;
```

The second update is undone, while the first update remains part of the transaction and is committed.

## 16.6 AUTOCOMMIT

MySQL normally operates with autocommit enabled.

This means each successful statement is committed automatically unless it is part of an explicit transaction or another transaction-control arrangement.

Check:

```sql
SELECT @@autocommit;
```

Disable for the current session:

```sql
SET autocommit = 0;
```

Enable again:

```sql
SET autocommit = 1;
```

Be aware that changing autocommit from disabled to enabled commits an active transaction.

## 16.7 Transaction isolation

InnoDB supports these isolation levels:

| Isolation level | General behaviour |
|---|---|
| READ UNCOMMITTED | Allows dirty reads |
| READ COMMITTED | Prevents dirty reads |
| REPEATABLE READ | Provides repeatable consistent reads |
| SERIALIZABLE | Strongest isolation among these levels |

Check the current isolation level:

```sql
SELECT @@transaction_isolation;
```

Set the session isolation level:

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

This topic will be examined more deeply during L3 engineering.

---

# 17. Stored Procedures — Put Reusable Logic Inside MySQL ⚙️

A stored procedure is a named collection of SQL statements stored in the database.

Imagine that every month the university generates a fee report.

Instead of rewriting the SQL each time, you can create a stored procedure.

## 17.1 Basic stored procedure

```sql
DELIMITER //

CREATE PROCEDURE GetAllStudents()

BEGIN

    SELECT *
    FROM students;

END //

DELIMITER ;
```

Execute it:

```sql
CALL GetAllStudents();
```

`DELIMITER` is a command understood by MySQL client tools. It changes how the client recognises the end of a statement; it is not a SQL statement sent to the server as part of the routine definition.

## 17.2 Procedure with input parameter

```sql
DELIMITER //

CREATE PROCEDURE GetStudentsByDepartment(
    IN dept_id INT
)

BEGIN

    SELECT
        student_id,
        student_name,
        email

    FROM students

    WHERE department_id = dept_id;

END //

DELIMITER ;
```

Execute:

```sql
CALL GetStudentsByDepartment(1);
```

## 17.3 Procedure with OUT parameter

```sql
DELIMITER //

CREATE PROCEDURE CountStudents(
    OUT total_students INT
)

BEGIN

    SELECT COUNT(*)
    INTO total_students

    FROM students;

END //

DELIMITER ;
```

Execute:

```sql
CALL CountStudents(@total);

SELECT @total;
```

## 17.4 Parameter modes

| Mode | Purpose |
|---|---|
| IN | Supplies data to the procedure |
| OUT | Returns a value |
| INOUT | Accepts a value and can modify it |

---

# 18. Stored Functions — Return a Value 🧮

A stored function is a reusable database routine that returns a value.

Example: calculate a grade from marks.

```sql
DELIMITER //

CREATE FUNCTION CalculateGrade(
    score DECIMAL(5,2)
)

RETURNS VARCHAR(20)

DETERMINISTIC

BEGIN

    RETURN
        CASE
            WHEN score >= 90 THEN 'A+'
            WHEN score >= 80 THEN 'A'
            WHEN score >= 70 THEN 'B'
            WHEN score >= 60 THEN 'C'
            ELSE 'Needs Improvement'
        END;

END //

DELIMITER ;
```

Use it:

```sql
SELECT
    student_id,
    marks_obtained,
    CalculateGrade(marks_obtained) AS grade

FROM marks;
```

### Procedure vs Function

| Stored procedure | Stored function |
|---|---|
| Invoked using CALL | Used in expressions |
| Can return values through OUT parameters and result sets | Must return a value |
| Suitable for operations and workflows | Suitable for reusable calculations |
| Can have transaction-related control in appropriate contexts | Subject to additional restrictions |

Stored routines also have security characteristics such as `SQL SECURITY DEFINER` and `SQL SECURITY INVOKER`.

Understand these carefully before deploying routines under privileged accounts.

---

# 19. Triggers — Automatically React to Database Events ⚡

A trigger is a stored database program that executes automatically when a specified table event occurs.

Common events:

- INSERT
- UPDATE
- DELETE

Imagine that whenever a student's marks change, the university wants an audit record.

## 19.1 Create an audit table

```sql
CREATE TABLE marks_audit (
    audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    mark_id INT NOT NULL,
    old_marks DECIMAL(5,2),
    new_marks DECIMAL(5,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## 19.2 Create an update trigger

```sql
DELIMITER //

CREATE TRIGGER after_marks_update

AFTER UPDATE ON marks

FOR EACH ROW

BEGIN

    INSERT INTO marks_audit (
        mark_id,
        old_marks,
        new_marks
    )

    VALUES (
        OLD.mark_id,
        OLD.marks_obtained,
        NEW.marks_obtained
    );

END //

DELIMITER ;
```

Now update a mark:

```sql
UPDATE marks
SET marks_obtained = 95
WHERE mark_id = 1;
```

Inspect the audit table:

```sql
SELECT *
FROM marks_audit;
```

### OLD and NEW

| Reference | Meaning |
|---|---|
| OLD.column | Previous value |
| NEW.column | New value |

Availability depends on the trigger event.

- INSERT: NEW values.
- DELETE: OLD values.
- UPDATE: OLD and NEW values.

⚠️ MySQL triggers are row-level triggers. A trigger is not a substitute for a carefully designed audit and event architecture.

Also, trigger actions execute as part of the triggering statement's transaction for transactional tables.

---

# 20. Events — Schedule Database Operations ⏰

MySQL provides an Event Scheduler for scheduled database tasks.

Imagine deleting expired temporary records every night.

## 20.1 Check event scheduler

```sql
SHOW VARIABLES LIKE 'event_scheduler';
```

The scheduler must be enabled for events to execute.

## 20.2 Create an event

```sql
CREATE EVENT cleanup_old_records

ON SCHEDULE EVERY 1 DAY

DO

DELETE FROM temporary_records
WHERE created_at < NOW() - INTERVAL 30 DAY;
```

This schedules a daily cleanup operation.

⚠️ The referenced table must exist, and the event requires suitable privileges and an enabled scheduler.

Before scheduling destructive operations, test the selection condition independently.

---

# 21. JSON in MySQL — Work With Semi-Structured Data 🧩

Relational tables are excellent for structured data.

However, applications sometimes need flexible attributes.

Example:

```json
{
  "name": "Aarav",
  "skills": ["C", "C++", "SQL"],
  "preferences": {
    "theme": "dark",
    "language": "English"
  }
}
```

MySQL supports a native JSON data type.

## 21.1 Create a JSON table

```sql
CREATE TABLE student_profiles (
    profile_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    profile_data JSON NOT NULL,

    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
);
```

## 21.2 Insert JSON

```sql
INSERT INTO student_profiles (
    student_id,
    profile_data
)

VALUES (
    1,
    '{
        "skills": ["C", "C++", "SQL"],
        "theme": "dark"
    }'
);
```

## 21.3 Extract JSON values

```sql
SELECT
    JSON_EXTRACT(profile_data, '$.theme') AS theme

FROM student_profiles;
```

## 21.4 Shorthand extraction operator

```sql
SELECT
    profile_data->'$.theme' AS theme

FROM student_profiles;
```

Use `->>` to extract a scalar as an unquoted SQL value:

```sql
SELECT
    profile_data->>'$.theme' AS theme

FROM student_profiles;
```

## 21.5 Modify JSON

```sql
UPDATE student_profiles

SET profile_data = JSON_SET(
    profile_data,
    '$.theme',
    'light'
)

WHERE student_id = 1;
```

## 21.6 Useful JSON functions

| Function | Purpose |
|---|---|
| JSON_EXTRACT | Extract JSON values |
| JSON_SET | Set or replace values |
| JSON_INSERT | Insert values where paths do not already exist |
| JSON_REPLACE | Replace existing values |
| JSON_REMOVE | Remove a path |
| JSON_CONTAINS | Test containment |
| JSON_ARRAY | Create a JSON array |
| JSON_OBJECT | Create a JSON object |
| JSON_VALID | Check JSON validity |

### Engineering decision

Do not put everything into JSON simply because MySQL supports it.

Use relational columns for important structured data that needs:

- Foreign keys.
- Strong constraints.
- Frequent joins.
- Predictable filtering.
- Clear data ownership.

Use JSON for genuinely flexible attributes.

---

# 22. Application Integration — SQL Meets Real Software 💻

A database becomes useful when an application can communicate with it.

Your backend might be written in:

- Python
- Java
- JavaScript
- TypeScript
- Go
- Rust
- C#
- PHP
- Kotlin

The application sends parameterised queries to MySQL through a database driver.

## 22.1 Application architecture

```text
       FRONTEND
           |
           v
      BACKEND API
           |
           v
     VALIDATION LAYER
           |
           v
    DATABASE DRIVER
           |
           v
      MYSQL SERVER
           |
           v
       INNODB
```

Never expose database credentials directly to a browser frontend.

## 22.2 Python example

A common Python driver is `mysql-connector-python`.

Install:

```bash
pip install mysql-connector-python
```

Example:

```python
import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="app_user",
    password="your_password",
    database="university_db"
)

cursor = connection.cursor(dictionary=True)

query = """
SELECT student_id, student_name, email
FROM students
WHERE department_id = %s
"""

cursor.execute(query, (1,))

students = cursor.fetchall()

for student in students:
    print(student)

cursor.close()
connection.close()
```

The `%s` placeholder is the driver's parameter syntax.

Do not replace it with Python string formatting or concatenation.

## 22.3 Python transaction example

```python
import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="app_user",
    password="your_password",
    database="university_db"
)

try:
    connection.start_transaction()

    cursor = connection.cursor()

    cursor.execute(
        """
        UPDATE bank_accounts
        SET balance = balance - %s
        WHERE account_id = %s
        AND balance >= %s
        """,
        (1000, 1, 1000)
    )

    if cursor.rowcount != 1:
        raise ValueError("Debit could not be completed")

    cursor.execute(
        """
        UPDATE bank_accounts
        SET balance = balance + %s
        WHERE account_id = %s
        """,
        (1000, 2)
    )

    if cursor.rowcount != 1:
        raise ValueError("Credit could not be completed")

    connection.commit()

except Exception:
    connection.rollback()
    raise

finally:
    cursor.close()
    connection.close()
```

This example demonstrates transaction handling and parameter binding.

For production financial systems, additional requirements include concurrency-safe balance checks, account validation, idempotency, auditability, appropriate locking and reliable error handling.

## 22.4 Node.js / TypeScript integration

A commonly used driver is `mysql2`.

Install:

```bash
pnpm add mysql2
```

Example:

```javascript
import mysql from "mysql2/promise";

const pool = mysql.createPool({
    host: "localhost",
    user: "app_user",
    password: process.env.DB_PASSWORD,
    database: "university_db",
    waitForConnections: true,
    connectionLimit: 10
});

const [rows] = await pool.execute(
    `
    SELECT student_id, student_name
    FROM students
    WHERE department_id = ?
    `,
    [1]
);

console.log(rows);

await pool.end();
```

The pool manages reusable database connections.

### Why connection pooling?

Opening a new database connection for every request can introduce unnecessary overhead.

A connection pool:

- Reuses existing connections.
- Limits concurrent connections.
- Reduces connection establishment overhead.
- Helps manage application database traffic.

A pool size must be selected according to application concurrency, database capacity and total number of application instances.

---

# 23. SQL Error Handling and Debugging 🛠️

An engineer does not merely write queries.

An engineer investigates why a query fails.

## 23.1 Common SQL errors

| Error | Possible cause |
|---|---|
| Table doesn't exist | Incorrect table name or database |
| Unknown column | Wrong column name or alias |
| Duplicate entry | UNIQUE constraint violation |
| Cannot add foreign key | Incompatible types, missing index or invalid referenced structure |
| Cannot delete parent row | Referencing child rows |
| Data too long | Value exceeds permitted length |
| Access denied | Authentication or privilege issue |
| Deadlock found | Concurrent transactions conflict |

## 23.2 A systematic debugging approach

```text
QUERY FAILED
     |
     v
READ ERROR MESSAGE
     |
     v
IDENTIFY SQL STATEMENT
     |
     v
CHECK DATABASE AND TABLE
     |
     v
CHECK COLUMN NAMES
     |
     v
CHECK DATA TYPES
     |
     v
CHECK CONSTRAINTS
     |
     v
CHECK PRIVILEGES
     |
     v
REPRODUCE AND VERIFY
```

## 23.3 Inspect table structure

```sql
DESCRIBE students;
```

Or:

```sql
SHOW CREATE TABLE students;
```

## 23.4 Inspect indexes

```sql
SHOW INDEX FROM students;
```

## 23.5 Inspect current database

```sql
SELECT DATABASE();
```

## 23.6 Inspect MySQL version

```sql
SELECT VERSION();
```

These simple commands save enormous debugging time.

---

# 24. Query Quality — Correctness Comes Before Cleverness 🧠

Two SQL queries can produce the same result while having different performance characteristics.

Your first responsibility is correctness.

Your second responsibility is understanding execution cost.

Consider:

```sql
SELECT *
FROM students
WHERE department_id = 1;
```

If the table has millions of rows, MySQL may benefit from an index on `department_id`.

Inspect the execution plan:

```sql
EXPLAIN
SELECT *
FROM students
WHERE department_id = 1;
```

For more detailed analysis:

```sql
EXPLAIN FORMAT=JSON
SELECT *
FROM students
WHERE department_id = 1;
```

And:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE department_id = 1;
```

⚠️ EXPLAIN ANALYZE executes the statement. Use particular care with statements that modify data.

The deeper query optimisation process belongs to MySQL L3, but you should already develop the habit of inspecting execution plans.

---

# 25. Practical Engineering Lab — Build a University Reporting Engine 🧪

Now we combine the concepts.

Your mission is to build a small reporting layer for the university.

## Lab 1 — Department report

Requirement:

Display:

- Department ID.
- Department name.
- Number of students.

Expected concepts:

- JOIN.
- COUNT.
- GROUP BY.

Starter query:

```sql
SELECT
    d.department_id,
    d.department_name,
    COUNT(s.student_id) AS total_students

FROM departments AS d

LEFT JOIN students AS s
    ON d.department_id = s.department_id

GROUP BY
    d.department_id,
    d.department_name;
```

Notice why we use LEFT JOIN: departments with zero students must also appear.

## Lab 2 — Course performance report

Requirement:

Calculate the average marks of every course.

```sql
SELECT
    c.course_id,
    c.course_name,
    AVG(m.marks_obtained) AS average_marks

FROM courses AS c

LEFT JOIN marks AS m
    ON c.course_id = m.course_id

GROUP BY
    c.course_id,
    c.course_name;
```

## Lab 3 — Students without enrolments

Requirement:

Find students who have not enrolled in any course.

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

## Lab 4 — Top three students in each course

Requirement:

Rank students inside every course and return the top three.

```sql
WITH course_ranking AS (

    SELECT
        student_id,
        course_id,
        marks_obtained,

        DENSE_RANK() OVER (
            PARTITION BY course_id
            ORDER BY marks_obtained DESC
        ) AS rank_position

    FROM marks

)

SELECT *
FROM course_ranking
WHERE rank_position <= 3;
```

Using DENSE_RANK means ties can produce more than three rows.

If you need exactly three rows per course where available, use ROW_NUMBER with a deterministic tie-breaker.

## Lab 5 — Create a reusable reporting view

```sql
CREATE VIEW course_performance_report AS

SELECT
    c.course_id,
    c.course_name,
    COUNT(m.mark_id) AS total_records,
    AVG(m.marks_obtained) AS average_marks,
    MAX(m.marks_obtained) AS highest_marks,
    MIN(m.marks_obtained) AS lowest_marks

FROM courses AS c

LEFT JOIN marks AS m
    ON c.course_id = m.course_id

GROUP BY
    c.course_id,
    c.course_name;
```

Run:

```sql
SELECT *
FROM course_performance_report;
```

---

# 26. Mini Project — DHritii Academic Database Service 🏗️

Now build something that resembles an actual backend component.

## Project objective

Create a MySQL-backed academic service capable of managing students, courses, enrolments and academic performance.

## Required features

### Feature 1 — Student management

- Register a student.
- Retrieve student information.
- Update student details.
- Delete student records where business rules permit.

### Feature 2 — Course management

- Create courses.
- Assign courses to departments.
- Validate course credits.
- Prevent invalid relationships.

### Feature 3 — Enrolment management

- Enrol students in courses.
- Prevent duplicate enrolments.
- Find students without enrolments.
- Generate course enrolment counts.

### Feature 4 — Academic performance

- Store marks.
- Calculate grades.
- Generate average marks.
- Rank students.
- Find top-performing students.

### Feature 5 — Reporting

- Department-wise student count.
- Course-wise performance.
- Student academic history.
- Top students by course.
- Students needing academic support.

### Feature 6 — Backend integration

Create an API layer with:

```text
POST   /students
GET    /students
GET    /students/{id}
PUT    /students/{id}
DELETE /students/{id}

POST   /courses
GET    /courses

POST   /enrollments
GET    /students/{id}/enrollments

GET    /reports/departments
GET    /reports/course-performance
GET    /reports/top-students
```

## Architecture

```text
             CLIENT
               |
               v
          BACKEND API
               |
               v
       BUSINESS LOGIC LAYER
               |
               v
       REPOSITORY / DATA LAYER
               |
               v
        PARAMETERISED SQL
               |
               v
          MYSQL SERVER
               |
               v
             INNODB
```

## Engineering requirements

Your implementation must include:

- Primary keys.
- Foreign keys.
- UNIQUE constraints.
- CHECK constraints where supported.
- Parameterised SQL.
- Transaction handling.
- Appropriate error handling.
- Connection pooling.
- Tests for normal and invalid cases.
- Reporting queries.
- Database credentials outside source code.

## Suggested repository structure

```text
dhritii-academic-database/
│
├── backend/
│   ├── app/
│   │   ├── routes/
│   │   ├── services/
│   │   ├── repositories/
│   │   ├── models/
│   │   └── database/
│   │
│   ├── tests/
│   └── requirements.txt
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── views.sql
│   ├── routines.sql
│   └── reports.sql
│
├── docs/
│   ├── database-design.md
│   └── api-design.md
│
└── README.md
```

---

# 27. Industry Engineering Scenarios 🌍

Understanding SQL syntax is only the beginning.

Real engineers must reason about business requirements, data integrity, security and operational behaviour.

## Scenario 1 — Duplicate enrolments

Problem:

A student accidentally enrols in the same course twice.

Possible solution:

```sql
UNIQUE (student_id, course_id)
```

This makes duplicate student-course combinations invalid.

## Scenario 2 — Lost update

Problem:

Two application requests modify the same account balance concurrently.

Possible solutions include:

- Transactions.
- Appropriate row locking.
- Atomic updates.
- Correct isolation and concurrency control.

Example:

```sql
START TRANSACTION;

SELECT balance
FROM bank_accounts
WHERE account_id = 1
FOR UPDATE;

UPDATE bank_accounts
SET balance = balance - 500
WHERE account_id = 1;

COMMIT;
```

The locking read protects the selected row from conflicting modifications until the transaction ends.

A production implementation must also validate the balance and handle failures.

## Scenario 3 — SQL injection

Problem:

An application inserts user input directly into SQL strings.

Solution:

Use parameterised statements and validate inputs.

## Scenario 4 — Slow reporting query

Problem:

A reporting query takes several seconds.

Investigation:

1. Inspect the query.
2. Check joins and filters.
3. Run EXPLAIN.
4. Inspect indexes and statistics.
5. Measure actual execution.
6. Test an improved query.
7. Compare results for correctness.

## Scenario 5 — Accidental deletion

Problem:

A developer deletes the wrong student records.

Preventive practices:

- Validate the WHERE condition.
- Preview affected rows.
- Use a transaction when appropriate.
- Test in a non-production environment.
- Maintain backups and recovery procedures.

## Scenario 6 — Database credential exposure

Problem:

Database credentials are committed to a public GitHub repository.

Preventive practices:

- Environment variables.
- Secret management.
- Least-privilege accounts.
- Credential rotation.
- Secret scanning.
- No credentials in frontend bundles.

---

# 28. AKTU Semester Examination Preparation 🎓

## Short-answer questions

1. Define SQL.
2. What is the difference between DDL and DML?
3. Explain the purpose of the WHERE clause.
4. What is a JOIN?
5. Define a subquery.
6. What is a Common Table Expression?
7. Explain the purpose of GROUP BY.
8. Differentiate WHERE and HAVING.
9. What is a view?
10. Define a transaction.

## Long-answer questions

1. Explain different types of SQL joins with suitable examples.
2. Explain aggregate functions and GROUP BY with examples.
3. Explain subqueries and correlated subqueries.
4. Explain Common Table Expressions and recursive CTEs.
5. Explain window functions with suitable examples.
6. Differentiate stored procedures and stored functions.
7. Explain triggers and their applications.
8. Explain transaction control statements.
9. Explain SQL injection and preventive techniques.
10. Explain how SQL integrates with application programming.

## Important practical SQL questions

### Q1. Find the second-highest marks.

One approach:

```sql
SELECT MAX(marks_obtained)
FROM marks
WHERE marks_obtained < (
    SELECT MAX(marks_obtained)
    FROM marks
);
```

This finds the second-highest distinct mark.

### Q2. Find students who scored above average.

```sql
SELECT *
FROM marks
WHERE marks_obtained > (
    SELECT AVG(marks_obtained)
    FROM marks
);
```

### Q3. Count students in each department.

```sql
SELECT
    department_id,
    COUNT(*) AS total_students

FROM students

GROUP BY department_id;
```

### Q4. Find departments without students.

```sql
SELECT
    d.department_name

FROM departments AS d

WHERE NOT EXISTS (
    SELECT 1
    FROM students AS s
    WHERE s.department_id = d.department_id
);
```

### Q5. Rank students by marks.

```sql
SELECT
    student_id,
    marks_obtained,

    RANK() OVER (
        ORDER BY marks_obtained DESC
    ) AS student_rank

FROM marks;
```

---

# 29. GATE-Oriented Concept Check 🧠

GATE questions often test whether you understand SQL semantics rather than merely remember syntax.

Focus on:

- NULL and three-valued logic.
- Aggregate functions.
- GROUP BY and HAVING.
- Join cardinality.
- Nested queries.
- Functional dependencies.
- Relational algebra equivalence.
- Duplicate elimination.
- Set operations.
- Transaction properties.
- Serializability and concurrency.
- Relational constraints.

## Question 1 — NULL

Consider:

```sql
SELECT *
FROM students
WHERE email = NULL;
```

What is the problem?

**Answer:** The comparison evaluates to UNKNOWN rather than TRUE or FALSE. Use `IS NULL`.

## Question 2 — COUNT

Suppose a table has five rows, and two values in column `email` are NULL.

What is the result of:

```sql
SELECT COUNT(*), COUNT(email)
FROM students;
```

**Answer:**

```text
COUNT(*)      = 5
COUNT(email)  = 3
```

## Question 3 — GROUP BY

What is the difference between WHERE and HAVING?

**Answer:** WHERE filters rows before grouping, while HAVING filters groups after grouping.

## Question 4 — UNION

What is the difference between UNION and UNION ALL?

**Answer:** UNION removes duplicate result rows; UNION ALL retains them.

## Question 5 — Window functions

Does a window function collapse rows like GROUP BY?

**Answer:** No. Window functions generally preserve individual rows while adding calculated values across a window of related rows.

---

# 30. Advanced Concept Connections — Think Like a Database Engineer 🔬

Now connect what you learned with other CSE subjects.

## 30.1 SQL and Data Structures

| SQL concept | Related computer science concept |
|---|---|
| Index | Tree-based data structure |
| B+Tree index | Balanced search tree |
| JOIN | Relational combination |
| Hash join | Hash table |
| Sorting | Sorting algorithms |
| Query execution | Algorithm execution |
| Result buffering | Memory management |

SQL is not magic.

Underneath it are algorithms, data structures and storage mechanisms.

## 30.2 SQL and Algorithms

Consider:

```sql
SELECT *
FROM students
WHERE department_id = 1;
```

MySQL may use:

- A table scan.
- An index lookup.
- An index range scan.

These are different access strategies with different costs.

Your algorithm knowledge helps you understand why one query plan may be better than another.

## 30.3 SQL and Operating Systems

Database systems interact with:

- Processes.
- Threads.
- Memory.
- Filesystems.
- Disk I/O.
- Synchronisation.
- Locks.
- Scheduling.

A database query may wait because another transaction holds a lock.

A database may slow down because storage I/O is saturated.

Understanding OS concepts helps explain these behaviours.

## 30.4 SQL and Computer Networks

Applications communicate with database servers over network connections.

Important concepts:

- TCP connections.
- Latency.
- Connection pools.
- Network failures.
- TLS encryption.
- Request-response communication.

A database application is therefore also a distributed software system.

---

# 31. Common Mistakes and Their Engineering Solutions ⚠️

| Mistake | Why it is dangerous | Better approach |
|---|---|---|
| Using SELECT * everywhere | Unnecessary data retrieval | Select required columns |
| Forgetting WHERE in UPDATE | Modifies every row | Preview and validate conditions |
| Forgetting WHERE in DELETE | Deletes every row | Use precise conditions |
| Comparing NULL with = | Produces UNKNOWN | Use IS NULL |
| Using NOT IN carelessly | NULL can change results | Consider NOT EXISTS |
| Ignoring JOIN conditions | May create Cartesian results | Verify join predicates |
| Misusing GROUP BY | Produces invalid or ambiguous queries | Group or aggregate correctly |
| Concatenating user input | SQL injection risk | Parameterised queries |
| Ignoring transactions | Partial business operations | Use transactions |
| Ignoring constraints | Invalid data enters the database | Enforce integrity |
| Ignoring query plans | Performance problems remain hidden | Inspect EXPLAIN |
| Opening too many connections | Database resource exhaustion | Use pooling and limits |

---

# 32. Practice Challenges — Your Brain's Training Arena 🏆

Try these independently before checking external solutions.

## Level 1 — Beginner 🟢

1. Retrieve all students.
2. Retrieve only student names and emails.
3. Find students from department 1.
4. Find students admitted in 2024.
5. Find students whose names start with A.
6. Find marks greater than 85.
7. Count all students.
8. Find the highest marks.
9. Find students whose email is NULL.
10. Update a student's email.

## Level 2 — Intermediate 🟡

1. Display students with department names.
2. Count students in every department.
3. Calculate average marks per course.
4. Find departments without students.
5. Find students without enrolments.
6. Find students whose marks are above the overall average.
7. Display courses with average marks above 80.
8. Create a view containing student and department details.
9. Create a stored procedure to retrieve students by department.
10. Implement an audit trigger for marks updates.

## Level 3 — Advanced 🔴

1. Find the second-highest distinct mark.
2. Rank students inside each course.
3. Find the top three students in each course.
4. Calculate running totals.
5. Compare every student's marks with the previous row.
6. Use a recursive CTE to generate a number sequence.
7. Write a correlated subquery.
8. Implement a transaction for a bank transfer.
9. Build a reusable reporting view.
10. Identify and fix an inefficient query using EXPLAIN.

## Level 4 — Engineering Boss Battle 👾

Build an academic reporting service with:

- Student registration.
- Course management.
- Enrolment.
- Marks management.
- Grade calculation.
- Department reports.
- Course rankings.
- Transaction-safe updates.
- Parameterised application queries.
- Database tests.

Your system should reject invalid data rather than merely hoping that users enter correct information.

---

# 33. Knowledge Verification — Can You Explain It Without Notes? 🧠

Before completing this module, explain the following concepts in your own words:

| Concept | Mastery question |
|---|---|
| CRUD | Can you implement all four operations? |
| WHERE | Can you filter records correctly? |
| NULL | Can you explain UNKNOWN? |
| JOIN | Can you choose the correct join type? |
| GROUP BY | Can you group and aggregate data? |
| HAVING | Can you filter aggregated groups? |
| Subquery | Can you use a query inside another query? |
| EXISTS | Can you test whether related records exist? |
| CTE | Can you split a complex query into logical stages? |
| Window function | Can you rank records without collapsing rows? |
| View | Can you create a reusable query interface? |
| Procedure | Can you implement reusable database logic? |
| Function | Can you return a calculated value? |
| Trigger | Can you respond to table events? |
| Transaction | Can you commit or roll back a group of operations? |
| Prepared statement | Can you protect queries from SQL injection? |
| Application integration | Can your backend safely communicate with MySQL? |

## Completion evidence

You should be able to demonstrate:

- [ ] A working MySQL practice database.
- [ ] Correct CRUD implementation.
- [ ] Multiple JOIN queries.
- [ ] Aggregation and grouping.
- [ ] Subqueries and correlated queries.
- [ ] CTEs and recursive CTEs.
- [ ] Window-function ranking.
- [ ] Views.
- [ ] Stored procedures and functions.
- [ ] Triggers.
- [ ] Transaction handling.
- [ ] Parameterised application queries.
- [ ] A working mini project.
- [ ] Tests for valid and invalid cases.
- [ ] Basic query-plan inspection.

Reading this module does not automatically complete L2 mastery. You must implement and test these capabilities.

---

# 34. Module 04 Final Knowledge Map 🗺️

```text
              MYSQL SQL ENGINEERING
                       |
       +---------------+---------------+
       |               |               |
      CRUD           QUERYING       PROGRAMMING
       |               |               |
   INSERT          FILTERING        PROCEDURES
   SELECT          JOINS            FUNCTIONS
   UPDATE          AGGREGATION      TRIGGERS
   DELETE          SUBQUERIES       EVENTS
                   CTEs
                   WINDOWS
                       |
               DATA MANAGEMENT
                       |
                 TRANSACTIONS
                       |
                APPLICATION API
                       |
                SAFE INTEGRATION
                       |
                 REAL PROJECT
```

The big idea is simple:

**SQL is not merely a way to fetch rows. It is a powerful interface for expressing data relationships, business rules, transformations and transactional operations.** 🧠

---

# 35. Bridge to Module 05 🚀

You have now learned how to communicate with MySQL and implement application-level database logic.

But a working database application still needs engineering discipline.

What happens when:

- A query becomes slow? 🐌
- A test unexpectedly fails? 🧪
- The database crashes? 💥
- Someone accidentally deletes important records? 😨
- The server needs to move to another machine? 🖥️
- Multiple application instances need to access the same database? 🌐
- You need to restore the database after a failure? 🔄

These are the problems we will address in the final MySQL L2 module.

## Next Module

**MySQL L2 — Module 05: Testing, Performance, Backup, Recovery, Replication and Deployment Capstone**

It will bring together:

1. Database testing and validation.
2. Query performance and practical benchmarking.
3. Backup and restore.
4. Recovery and operational safety.
5. Replication fundamentals.
6. Deployment and production-readiness practices.
7. Final MySQL L2 engineering capstone.

The goal is no longer simply to write SQL.

The goal is to build a database-backed application, test it, protect its data, diagnose its behaviour and prepare it for real deployment. 🏗️

**End of MySQL L2 — Module 04.** 🎉
