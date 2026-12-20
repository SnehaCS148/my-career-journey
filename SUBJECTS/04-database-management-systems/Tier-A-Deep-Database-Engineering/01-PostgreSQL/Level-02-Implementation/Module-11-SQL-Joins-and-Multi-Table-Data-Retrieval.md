# Module 11 — SQL Joins and Multi-Table Data Retrieval 🔗

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Module:** 11 of 36  
> **Previous Module:** 10 — Aggregate Functions and Group-Based Data Analysis  
> **Next Module:** 12 — Subqueries and Common Table Expressions (CTEs)

---

# 🎯 1. Mission Briefing — Connect the Database World

Imagine that you are developing a university management system. 🏫

Your database contains four tables:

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

COURSES
-------
course_id
course_name

ENROLLMENTS
-----------
enrollment_id
student_id
course_id
```

Now the university administrator asks:

> Display every student's name, department name and enrolled course. 📋

But there is a problem.

The student's name is stored in `students`, the department name is stored in `departments`, and the course name is stored in `courses`.

No single table contains everything.

How do we combine the information?

**Answer: SQL JOIN.** 🔗

## 1.1 The Big Picture

```text
           STUDENTS TABLE
                 |
                 |
          department_id
                 |
                 v
          DEPARTMENTS TABLE

           STUDENTS TABLE
                 |
                 |
             student_id
                 |
                 v
         ENROLLMENTS TABLE
                 |
                 |
              course_id
                 |
                 v
           COURSES TABLE
```

JOIN allows PostgreSQL to retrieve related information from multiple tables using matching conditions.

## 1.2 Learning Outcomes

By the end of this module, you should be able to:

- Understand why relational databases use multiple tables.
- Understand relationships between tables.
- Understand primary keys and foreign keys in joins.
- Write INNER JOIN queries.
- Write LEFT JOIN queries.
- Write RIGHT JOIN queries.
- Write FULL OUTER JOIN queries.
- Understand CROSS JOIN.
- Understand SELF JOIN.
- Join three or more tables.
- Understand unmatched rows and NULL values.
- Understand one-to-one, one-to-many and many-to-many relationships.
- Avoid duplicate-row mistakes.
- Understand JOIN performance and execution plans.
- Build a practical university database reporting system.

---

# 🧠 2. First Understand Why We Need JOIN

Let's begin with a simple example.

Suppose you maintain student information in one table.

### Table 1 — Students

| student_id | full_name | department_id |
|---:|---|---:|
| 1 | Aman | 10 |
| 2 | Riya | 20 |
| 3 | Rahul | 10 |
| 4 | Neha | 30 |

Now the department information is stored separately.

### Table 2 — Departments

| department_id | department_name |
|---:|---|
| 10 | CSE |
| 20 | ECE |
| 30 | Mechanical |

Notice something.

The students table contains a department ID, not the department's full name.

Why?

Because storing the same department name repeatedly in every student record creates unnecessary duplication.

Imagine 1,000 CSE students.

Without proper database design, you might store `"Computer Science and Engineering"` a thousand times.

That creates maintenance problems.

Instead, store the department once and reference it through its ID.

## 2.1 Visualising the Relationship

```text
       STUDENTS                  DEPARTMENTS
    +-------------+           +----------------+
    | student_id  |           | department_id  |
    | full_name   |           | department_name|
    | department_id|--------->|                |
    +-------------+           +----------------+
           |
           |
           +------------------------+
                                    |
                              MATCHING KEY
                                    |
                                    v
                              JOIN RESULT
```

The common column is `department_id`.

We can use it to combine the tables.

## 2.2 First JOIN Query

```sql
SELECT
    students.full_name,
    departments.department_name
FROM university.students
INNER JOIN university.departments
    ON students.department_id = departments.department_id;
```

Possible output:

| full_name | department_name |
|---|---|
| Aman | CSE |
| Riya | ECE |
| Rahul | CSE |
| Neha | Mechanical |

Congratulations! 🎉

You have retrieved related information from two separate tables.

---

# 🧩 3. What Is a JOIN?

A JOIN is an SQL operation that combines rows from two or more tables based on a specified relationship or condition.

The condition is commonly expressed using the ON clause.

General syntax:

```sql
SELECT
    table1.column1,
    table2.column2
FROM table1
JOIN table2
    ON table1.common_column = table2.common_column;
```

### Understanding the Syntax

| Component | Meaning |
|---|---|
| SELECT | Specifies which columns to retrieve |
| FROM | Specifies the first table |
| JOIN | Specifies another table to combine |
| ON | Specifies the matching condition |

## 3.1 Why Use Table Names?

Consider:

```sql
SELECT
    student_id,
    department_id
FROM students
JOIN departments
    ON students.department_id = departments.department_id;
```

This may become ambiguous because both tables contain `department_id`.

A better approach is to qualify columns using table names.

```sql
SELECT
    students.student_id,
    departments.department_id
FROM students
JOIN departments
    ON students.department_id = departments.department_id;
```

Even better, use aliases.

```sql
SELECT
    s.student_id,
    d.department_id
FROM university.students AS s
JOIN university.departments AS d
    ON s.department_id = d.department_id;
```

Here:

- `s` represents students.
- `d` represents departments.

Aliases make complex queries easier to read.

---

# 🗝️ 4. Before JOINs — Understand Primary Keys and Foreign Keys

JOINs become easier when you understand relational keys.

## 4.1 Primary Key

A primary key uniquely identifies each row in a table.

Example:

```sql
CREATE TABLE university.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

Here, `department_id` uniquely identifies each department.

Two departments cannot have the same primary-key value.

A primary key also cannot contain NULL.

## 4.2 Foreign Key

A foreign key references a key in another table.

Example:

```sql
CREATE TABLE university.students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    department_id INTEGER,
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id)
        REFERENCES university.departments(department_id)
);
```

Here:

`students.department_id` references `departments.department_id`.

This creates a relationship between the tables.

## 4.3 Relationship Diagram

```text
       DEPARTMENTS
    +------------------+
    | department_id PK |
    | department_name  |
    +------------------+
             |
             | 1
             |
             | 
             | MANY
             v
        STUDENTS
    +------------------+
    | student_id PK    |
    | full_name        |
    | department_id FK |
    +------------------+
```

This represents a one-to-many relationship.

One department can have multiple students.

One student belongs to at most one department in this particular schema.

Important: A foreign key helps enforce referential integrity, but it does not automatically create an index on the referencing column in PostgreSQL.

---

# 🌈 5. Types of SQL JOINs

There are several JOIN types.

We will understand them using a simple example.

Consider two tables.

### Left Table — Students

| student_id | student_name |
|---:|---|
| 1 | Aman |
| 2 | Riya |
| 3 | Rahul |
| 4 | Neha |

### Right Table — Payments

| payment_id | student_id | amount |
|---:|---:|---:|
| 101 | 1 | 5000 |
| 102 | 2 | 6000 |
| 103 | 5 | 4000 |

Notice:

- Aman has a payment.
- Riya has a payment.
- Rahul has no payment.
- Neha has no payment.
- Payment 103 references student ID 5, which is absent from this displayed student dataset.

Assume there are no foreign-key constraints preventing these illustrative records.

Now let's see what each JOIN does.

## 5.1 JOIN Family

```text
                  SQL JOINS
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
    INNER           OUTER           CROSS
       |              |
       |       +------+------+
       |       |      |      |
       v       v      v      v
    MATCH    LEFT   RIGHT   FULL
             JOIN   JOIN    JOIN
```

Another useful type is SELF JOIN, where a table is joined with itself.

---

# 🔵 6. INNER JOIN — Only Matching Rows

INNER JOIN returns rows that satisfy the join condition in both tables.

Imagine two classroom lists.

You want only students whose names appear in both lists.

Anyone appearing in only one list is excluded.

That is INNER JOIN.

## 6.1 Visualisation

```text
        STUDENTS              PAYMENTS
       __________            __________
      /          \          /          \
     /            \        /            \
    |              |      |              |
    |              |======|              |
    |              | MATCH|              |
     \            /        \            /
      \__________/          \__________/

       ONLY THE MATCHING PART
            IS RETURNED
```

## 6.2 Syntax

```sql
SELECT
    s.student_id,
    s.student_name,
    p.payment_id,
    p.amount
FROM university.students AS s
INNER JOIN university.payments AS p
    ON s.student_id = p.student_id;
```

Possible output:

| student_id | student_name | payment_id | amount |
|---:|---|---:|---:|
| 1 | Aman | 101 | 5000 |
| 2 | Riya | 102 | 6000 |

Rahul and Neha are absent because they do not have matching payment records.

Payment 103 is also absent because its student ID does not match any row in the displayed students table.

## 6.3 Is INNER Optional?

PostgreSQL allows:

```sql
SELECT
    s.student_name,
    p.amount
FROM university.students AS s
JOIN university.payments AS p
    ON s.student_id = p.student_id;
```

For an ordinary JOIN, INNER JOIN is the default.

Both forms mean the same thing.

## 6.4 Real-World Use Cases

INNER JOIN is useful when you need:

- Students with registered courses.
- Customers with orders.
- Users with active subscriptions.
- Employees with departments.
- Products with category information.

---

# 🟢 7. LEFT JOIN — Keep Every Row from the Left Table

Now imagine the university wants to identify all students, including students who have not paid their fees.

INNER JOIN would remove students without payments.

That is not what we want.

We need LEFT JOIN.

LEFT JOIN returns:

- All matching rows.
- Every row from the left table, even when no match exists on the right.
- NULL values for right-table columns where no match exists.

## 7.1 Visualisation

```text
        LEFT TABLE              RIGHT TABLE
       __________              __________
      /          \            /          \
     /            \          /            \
    |              |========|              |
    |              | MATCH  |              |
    |              |        |              |
     \            /          \            /
      \__________/            \__________/

     KEEP THE ENTIRE LEFT TABLE
     PLUS MATCHING RIGHT VALUES
```

## 7.2 Syntax

```sql
SELECT
    s.student_id,
    s.student_name,
    p.payment_id,
    p.amount
FROM university.students AS s
LEFT JOIN university.payments AS p
    ON s.student_id = p.student_id;
```

Possible output:

| student_id | student_name | payment_id | amount |
|---:|---|---:|---:|
| 1 | Aman | 101 | 5000 |
| 2 | Riya | 102 | 6000 |
| 3 | Rahul | NULL | NULL |
| 4 | Neha | NULL | NULL |

Notice Rahul and Neha are included.

Their payment information is NULL because no matching payment exists.

## 7.3 Find Students Without Payments

This is a very useful query pattern.

```sql
SELECT
    s.student_id,
    s.student_name
FROM university.students AS s
LEFT JOIN university.payments AS p
    ON s.student_id = p.student_id
WHERE p.payment_id IS NULL;
```

This identifies students with no matching payment row.

Important: This pattern assumes `payment_id` is a non-NULL primary key.

## 7.4 Real-World Use Cases

LEFT JOIN is useful for:

- Customers who have never placed an order.
- Students without course registrations.
- Employees without assigned projects.
- Products without reviews.
- Users who have not completed a profile.

---

# 🟡 8. RIGHT JOIN — Keep Every Row from the Right Table

RIGHT JOIN behaves like LEFT JOIN, but preserves every row from the right table.

Using our example:

```sql
SELECT
    s.student_id,
    s.student_name,
    p.payment_id,
    p.amount
FROM university.students AS s
RIGHT JOIN university.payments AS p
    ON s.student_id = p.student_id;
```

Possible output:

| student_id | student_name | payment_id | amount |
|---:|---|---:|---:|
| 1 | Aman | 101 | 5000 |
| 2 | Riya | 102 | 6000 |
| NULL | NULL | 103 | 4000 |

The payment with student ID 5 is preserved even though no matching student row exists.

## 8.1 Visualisation

```text
        LEFT TABLE              RIGHT TABLE
       __________              __________
      /          \            /          \
     /            \          /            \
    |              |========|              |
    |              | MATCH  |              |
    |              |        |              |
     \            /          \            /
      \__________/            \__________/

                            KEEP ALL
                         RIGHT TABLE ROWS
```

## 8.2 Can RIGHT JOIN Be Rewritten?

Yes.

A RIGHT JOIN can be rewritten as a LEFT JOIN by reversing the table order.

Example:

```sql
SELECT
    s.student_id,
    s.student_name,
    p.payment_id,
    p.amount
FROM university.payments AS p
LEFT JOIN university.students AS s
    ON p.student_id = s.student_id;
```

This produces equivalent matching and preservation behaviour.

In practice, many developers prefer LEFT JOIN because it often makes query direction easier to read.

---

# 🟣 9. FULL OUTER JOIN — Keep Everything from Both Tables

Now imagine that the university wants to investigate both:

- Students who have no payments.
- Payments that do not match any student.

We need all rows from both tables.

FULL OUTER JOIN returns:

- Matching rows.
- Unmatched left-table rows.
- Unmatched right-table rows.

Missing-side columns are filled with NULL.

## 9.1 Visualisation

```text
        LEFT TABLE              RIGHT TABLE
       __________              __________
      /          \            /          \
     /            \          /            \
    |              |========|              |
    |              | MATCH  |              |
    |              |        |              |
     \            /          \            /
      \__________/            \__________/

          KEEP EVERYTHING
             FROM BOTH
```

## 9.2 Syntax

```sql
SELECT
    s.student_id,
    s.student_name,
    p.payment_id,
    p.amount
FROM university.students AS s
FULL OUTER JOIN university.payments AS p
    ON s.student_id = p.student_id;
```

Possible output:

| student_id | student_name | payment_id | amount |
|---:|---|---:|---:|
| 1 | Aman | 101 | 5000 |
| 2 | Riya | 102 | 6000 |
| 3 | Rahul | NULL | NULL |
| 4 | Neha | NULL | NULL |
| NULL | NULL | 103 | 4000 |

## 9.3 Real-World Use Cases

FULL OUTER JOIN is useful for:

- Reconciling financial records.
- Comparing two datasets.
- Finding unmatched records.
- Data migration validation.
- Synchronising records from different systems.

---

# ⚫ 10. CROSS JOIN — Every Combination with Every Other Combination

Now imagine that you have:

### Colors

| color |
|---|
| Red |
| Blue |

### Sizes

| size |
|---|
| Small |
| Medium |
| Large |

You want every possible color-size combination.

This is where CROSS JOIN is useful.

## 10.1 Visualisation

```text
COLORS              SIZES
------              -----
Red                 Small
Blue                Medium
                    Large

       CROSS JOIN
            |
            v

Red   + Small
Red   + Medium
Red   + Large
Blue  + Small
Blue  + Medium
Blue  + Large
```

Total combinations:

```text
2 × 3 = 6
```

## 10.2 Syntax

```sql
SELECT
    c.color,
    s.size
FROM university.colors AS c
CROSS JOIN university.sizes AS s;
```

## 10.3 Important Mathematical Rule

If the first table contains M rows and the second table contains N rows:

```text
Number of output rows = M × N
```

For example:

```text
100 rows × 200 rows = 20,000 rows
```

Be careful.

CROSS JOIN can produce enormous result sets when applied to large tables.

## 10.4 Real-World Use Cases

- Generating product variations.
- Creating calendar combinations.
- Building test datasets.
- Generating every possible configuration.
- Constructing combinations of available options.

---

# 🔁 11. SELF JOIN — Joining a Table with Itself

Now let's explore an interesting scenario.

Imagine an employee table:

| employee_id | employee_name | manager_id |
|---:|---|---:|
| 1 | Aman | NULL |
| 2 | Riya | 1 |
| 3 | Rahul | 1 |
| 4 | Neha | 2 |

Here:

- Aman has no manager.
- Riya reports to Aman.
- Rahul reports to Aman.
- Neha reports to Riya.

The manager information is stored in the same table.

How do we display employee names with their manager names?

We join the table with itself.

This is called SELF JOIN.

## 11.1 Relationship Visualisation

```text
            AMAN
           /    \
          /      \
        RIYA     RAHUL
         |
         |
        NEHA
```

## 11.2 Syntax

```sql
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM university.employees AS e
LEFT JOIN university.employees AS m
    ON e.manager_id = m.employee_id;
```

Possible output:

| employee | manager |
|---|---|
| Aman | NULL |
| Riya | Aman |
| Rahul | Aman |
| Neha | Riya |

Notice that we used two aliases:

- `e` represents the employee.
- `m` represents the manager.

Both aliases refer to the same physical table.

## 11.3 Why LEFT JOIN?

Because the top-level manager may not have a manager.

If we used INNER JOIN, that employee would disappear from the result.

LEFT JOIN preserves that row.

## 11.4 Real-World Use Cases

- Employee-manager relationships.
- Parent-child categories.
- Comment replies.
- Social network relationships.
- Organizational hierarchies.
- Product category trees.

---

# 🏗️ 12. Multi-Table JOINs — Connect Three or More Tables

Real applications rarely use only two tables.

Let's build a university example.

### Students

| student_id | full_name | department_id |
|---:|---|---:|
| 1 | Aman | 10 |
| 2 | Riya | 20 |

### Departments

| department_id | department_name |
|---:|---|
| 10 | CSE |
| 20 | ECE |

### Enrollments

| enrollment_id | student_id | course_id |
|---:|---:|---:|
| 101 | 1 | 501 |
| 102 | 1 | 502 |
| 103 | 2 | 501 |

### Courses

| course_id | course_name |
|---:|---|
| 501 | Database Systems |
| 502 | Operating Systems |

The university wants:

- Student name.
- Department name.
- Course name.

The information is distributed across four tables.

## 12.1 Relationship Diagram

```text
             DEPARTMENTS
                  |
                  |
                  | department_id
                  |
                  v
               STUDENTS
                  |
                  |
                  | student_id
                  |
                  v
              ENROLLMENTS
                  |
                  |
                  | course_id
                  |
                  v
                COURSES
```

## 12.2 Complete Query

```sql
SELECT
    s.full_name,
    d.department_name,
    c.course_name
FROM university.students AS s

INNER JOIN university.departments AS d
    ON s.department_id = d.department_id

INNER JOIN university.enrollments AS e
    ON s.student_id = e.student_id

INNER JOIN university.courses AS c
    ON e.course_id = c.course_id

ORDER BY
    s.full_name,
    c.course_name;
```

Possible output:

| full_name | department_name | course_name |
|---|---|---|
| Aman | CSE | Database Systems |
| Aman | CSE | Operating Systems |
| Riya | ECE | Database Systems |

One student can appear multiple times because the student has multiple course enrollments.

This is not necessarily duplicate data.

Each row represents a different student-course relationship.

---

# 🔗 13. Understanding Relationship Cardinality

A JOIN becomes easier when you understand the relationship between tables.

There are three major relationship patterns.

## 13.1 One-to-One

One record in table A relates to at most one record in table B, and vice versa.

Example:

```text
USER
  |
  | 1
  |
  | 1
  v
USER_PROFILE
```

Example:

- One user has one profile.
- One profile belongs to one user.

A unique foreign-key constraint can help enforce this relationship.

## 13.2 One-to-Many

One record in table A relates to multiple records in table B.

Example:

```text
DEPARTMENT
    |
    | 1
    |
    | MANY
    v
STUDENTS
```

One department can have many students.

## 13.3 Many-to-Many

Multiple records in table A can relate to multiple records in table B.

Example:

```text
STUDENTS              COURSES
    |                    |
    | MANY               | MANY
    |                    |
    +------ ENROLLMENTS -+
```

One student can enrol in many courses.

One course can have many students.

We use a junction table to represent the relationship.

Example:

```sql
CREATE TABLE university.enrollments (
    enrollment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id BIGINT NOT NULL
        REFERENCES university.students(student_id),
    course_id BIGINT NOT NULL
        REFERENCES university.courses(course_id),
    enrolled_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (student_id, course_id)
);
```

The UNIQUE constraint prevents duplicate enrolment combinations.

This schema assumes a student cannot enrol in the same course more than once.

If repeated attempts or course retakes are supported, the uniqueness rule must be redesigned to reflect that business requirement.

---

# ⚠️ 14. The Duplicate-Row Problem — JOIN Multiplication

This is one of the most important professional SQL concepts.

Suppose a customer has three orders.

### Customers

| customer_id | name |
|---:|---|
| 1 | Aman |

### Orders

| order_id | customer_id |
|---:|---:|
| 101 | 1 |
| 102 | 1 |
| 103 | 1 |

Now execute:

```sql
SELECT
    c.customer_id,
    c.name,
    o.order_id
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Output:

| customer_id | name | order_id |
|---:|---|---:|
| 1 | Aman | 101 |
| 1 | Aman | 102 |
| 1 | Aman | 103 |

Why does Aman appear three times?

Because one customer matches three order rows.

This is the expected one-to-many JOIN behaviour.

It is not automatically a bug.

## 14.1 The Fan-Out Problem

Now imagine the customer has:

- Three orders.
- Two support tickets.

You join customers with both orders and tickets.

```sql
SELECT
    c.customer_id,
    o.order_id,
    t.ticket_id
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN support_tickets AS t
    ON c.customer_id = t.customer_id;
```

If there are three orders and two tickets, the customer can produce:

```text
3 × 2 = 6 rows
```

Visualisation:

```text
            CUSTOMER
                |
         +------+------+
         |             |
         v             v
       ORDERS        TICKETS
         |             |
       3 rows        2 rows
         |             |
         +------+------+
                |
                v
        COMBINED RESULT
             3 × 2
                |
                v
             6 ROWS
```

This can cause incorrect reporting.

For example, summing order amounts after joining each order with multiple support tickets can multiply the apparent revenue.

## 14.2 How to Avoid Incorrect Aggregation

One approach is to aggregate each child table before combining the results.

Example:

```sql
WITH order_summary AS (
    SELECT
        customer_id,
        COUNT(*) AS order_count,
        SUM(total_amount) AS total_revenue
    FROM orders
    GROUP BY customer_id
),
ticket_summary AS (
    SELECT
        customer_id,
        COUNT(*) AS ticket_count
    FROM support_tickets
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    c.name,
    COALESCE(o.order_count, 0) AS order_count,
    COALESCE(o.total_revenue, 0) AS total_revenue,
    COALESCE(t.ticket_count, 0) AS ticket_count
FROM customers AS c
LEFT JOIN order_summary AS o
    ON c.customer_id = o.customer_id
LEFT JOIN ticket_summary AS t
    ON c.customer_id = t.customer_id;
```

Here, each child table is reduced to at most one summary row per customer before the final JOIN.

We will study CTEs in depth in the next module.

---

# 🕳️ 15. NULL Behaviour in OUTER JOINs

LEFT, RIGHT and FULL OUTER JOIN can introduce NULL values.

This is an important source of mistakes.

Consider:

```sql
SELECT
    s.student_name,
    p.payment_id
FROM university.students AS s
LEFT JOIN university.payments AS p
    ON s.student_id = p.student_id;
```

For students without payments, `payment_id` becomes NULL.

Now suppose you write:

```sql
SELECT
    s.student_name,
    p.payment_id
FROM university.students AS s
LEFT JOIN university.payments AS p
    ON s.student_id = p.student_id
WHERE p.payment_id IS NOT NULL;
```

This removes the unmatched students.

The result now behaves like an INNER JOIN for this particular condition.

## 15.1 The ON vs WHERE Trap

Compare these queries.

### Query A

```sql
SELECT
    s.student_name,
    p.amount
FROM university.students AS s
LEFT JOIN university.payments AS p
    ON s.student_id = p.student_id
   AND p.amount >= 5000;
```

This preserves every student.

Only matching payments with amount at least 5000 are included.

### Query B

```sql
SELECT
    s.student_name,
    p.amount
FROM university.students AS s
LEFT JOIN university.payments AS p
    ON s.student_id = p.student_id
WHERE p.amount >= 5000;
```

This filters the completed JOIN result.

Students without matching payments are removed because their `p.amount >= 5000` condition evaluates to UNKNOWN.

**Important difference:** Conditions in ON and WHERE are not interchangeable for outer joins.

---

# 🔍 16. JOIN Using USING()

When both tables have a matching column name, PostgreSQL supports USING.

Example:

```sql
SELECT
    s.student_id,
    s.student_name,
    d.department_name
FROM university.students AS s
JOIN university.departments AS d
USING (department_id);
```

This is equivalent to:

```sql
SELECT
    s.student_id,
    s.student_name,
    d.department_name
FROM university.students AS s
JOIN university.departments AS d
    ON s.department_id = d.department_id;
```

USING is convenient when the join columns have the same name.

It also produces a single merged output column for the USING column instead of separate columns from both tables.

## 16.1 What About NATURAL JOIN?

PostgreSQL also supports NATURAL JOIN.

Example:

```sql
SELECT *
FROM students
NATURAL JOIN departments;
```

It automatically uses all same-named columns as join keys.

However, this can be dangerous.

Suppose someone adds a new column with the same name to both tables.

The meaning of the NATURAL JOIN may unexpectedly change.

For maintainable application SQL, explicit ON or USING conditions are generally preferable.

---

# 🧪 17. Complete Practical Lab — DHritii University Database

Now let's create a small relational structure and practise joins.

This lab assumes that you are using your practice database and the `university` schema.

If you already have tables with these names, inspect them before running CREATE TABLE statements.

## Step 1 — Create Departments

```sql
CREATE TABLE university.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);
```

Insert:

```sql
INSERT INTO university.departments
    (department_id, department_name)
VALUES
    (10, 'Computer Science'),
    (20, 'Electronics'),
    (30, 'Mechanical');
```

## Step 2 — Create Students

```sql
CREATE TABLE university.join_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    department_id INTEGER
        REFERENCES university.departments(department_id)
);
```

Insert:

```sql
INSERT INTO university.join_students
    (full_name, department_id)
VALUES
    ('Aman', 10),
    ('Riya', 20),
    ('Rahul', 10),
    ('Neha', 30),
    ('Arjun', NULL);
```

## Step 3 — Create Courses

```sql
CREATE TABLE university.courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO university.courses
    (course_id, course_name)
VALUES
    (501, 'Database Systems'),
    (502, 'Operating Systems'),
    (503, 'Computer Networks');
```

## Step 4 — Create Enrollments

```sql
CREATE TABLE university.join_enrollments (
    enrollment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id BIGINT NOT NULL
        REFERENCES university.join_students(student_id),
    course_id INTEGER NOT NULL
        REFERENCES university.courses(course_id),
    UNIQUE (student_id, course_id)
);
```

Insert:

```sql
INSERT INTO university.join_enrollments
    (student_id, course_id)
VALUES
    (1, 501),
    (1, 502),
    (2, 501),
    (3, 503);
```

This assumes that the newly created identity values begin at 1 in insertion order.

For a repeatable production-style script, retrieve generated IDs with RETURNING or use a deterministic lookup rather than assuming identity values.

## Step 5 — View Department Information

```sql
SELECT
    s.full_name,
    d.department_name
FROM university.join_students AS s
LEFT JOIN university.departments AS d
    ON s.department_id = d.department_id;
```

Expected concept:

- Aman → Computer Science.
- Riya → Electronics.
- Rahul → Computer Science.
- Neha → Mechanical.
- Arjun → NULL department.

## Step 6 — View Student Course Enrollments

```sql
SELECT
    s.full_name,
    c.course_name
FROM university.join_students AS s
INNER JOIN university.join_enrollments AS e
    ON s.student_id = e.student_id
INNER JOIN university.courses AS c
    ON e.course_id = c.course_id
ORDER BY
    s.full_name,
    c.course_name;
```

## Step 7 — Find Students Without Enrollments

```sql
SELECT
    s.student_id,
    s.full_name
FROM university.join_students AS s
LEFT JOIN university.join_enrollments AS e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;
```

## Step 8 — Complete Student Information Report

```sql
SELECT
    s.student_id,
    s.full_name,
    d.department_name,
    c.course_name
FROM university.join_students AS s

LEFT JOIN university.departments AS d
    ON s.department_id = d.department_id

LEFT JOIN university.join_enrollments AS e
    ON s.student_id = e.student_id

LEFT JOIN university.courses AS c
    ON e.course_id = c.course_id

ORDER BY
    s.student_id,
    c.course_name;
```

Because LEFT JOIN is used throughout, students without departments or enrollments remain in the output.

A student with multiple course enrollments appears once per matching course.

---

# 🏭 18. Industry Engineering — JOINs in Real Systems

JOINs are fundamental to relational application development.

Let's see how they appear in different industries.

## 18.1 E-Commerce — Customer Orders

```sql
SELECT
    c.customer_name,
    o.order_id,
    o.total_amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Use case: Display orders with customer information.

## 18.2 Banking — Account Transactions

```sql
SELECT
    a.account_number,
    t.transaction_id,
    t.amount,
    t.transaction_type
FROM accounts AS a
INNER JOIN transactions AS t
    ON a.account_id = t.account_id;
```

Use case: Retrieve transaction history for accounts.

## 18.3 SaaS — User Subscription

```sql
SELECT
    u.username,
    s.plan_name,
    s.status
FROM users AS u
LEFT JOIN subscriptions AS s
    ON u.user_id = s.user_id;
```

Use case: Display users even if they do not currently have a subscription.

## 18.4 Learning Management System

```sql
SELECT
    s.full_name,
    c.course_name,
    e.enrolled_at
FROM students AS s
INNER JOIN enrollments AS e
    ON s.student_id = e.student_id
INNER JOIN courses AS c
    ON e.course_id = c.course_id;
```

Use case: Display each student's enrolled courses.

## 18.5 Data Reconciliation

FULL OUTER JOIN can help compare two datasets.

```sql
SELECT
    a.record_id AS source_a_id,
    b.record_id AS source_b_id
FROM source_a AS a
FULL OUTER JOIN source_b AS b
    ON a.record_id = b.record_id
WHERE a.record_id IS NULL
   OR b.record_id IS NULL;
```

This identifies records that appear in only one source.

Real reconciliation may also require comparing field values, handling duplicate keys and defining matching rules.

---

# ⚙️ 19. Performance Engineering — How PostgreSQL Executes JOINs

Writing a correct JOIN is important.

Writing a JOIN that performs well under real workloads is equally important.

PostgreSQL uses a query planner to select execution strategies.

Three important join algorithms are:

1. Nested Loop Join.
2. Hash Join.
3. Merge Join.

Let's understand each one.

## 19.1 Nested Loop Join

Imagine checking every student against the department table.

Conceptually:

```text
FOR EACH STUDENT:
    CHECK DEPARTMENT ROWS
    FIND MATCH
```

Visualisation:

```text
       OUTER TABLE
       STUDENTS
           |
           v
       STUDENT 1 --------> SEARCH INNER TABLE
           |
       STUDENT 2 --------> SEARCH INNER TABLE
           |
       STUDENT 3 --------> SEARCH INNER TABLE
           |
       STUDENT 4 --------> SEARCH INNER TABLE
```

Nested Loop Join can be very effective when:

- The outer input is small.
- The inner input can be searched efficiently.
- A suitable index exists.
- The total number of matching rows is manageable.

It is not automatically slow.

## 19.2 Hash Join

A Hash Join typically builds a hash table from one input and probes it using rows from the other input.

Conceptually:

```text
       BUILD INPUT
            |
            v
       HASH TABLE
            |
            v
       PROBE INPUT
            |
            v
       MATCH RESULTS
```

Hash joins are often useful for equality joins on larger datasets.

The planner considers estimated costs and available memory.

## 19.3 Merge Join

A Merge Join works by reading inputs ordered on the join keys.

Conceptually:

```text
       SORTED TABLE A
              |
              |
              v
          COMPARE KEYS
              ^
              |
              |
       SORTED TABLE B
              |
              v
         MATCH RESULTS
```

Merge Join can be effective when inputs are already ordered or sorting is economical.

## 19.4 Comparison

| Join Algorithm | Basic Idea | Common Strength |
|---|---|---|
| Nested Loop | Repeatedly search the inner input | Small input or indexed lookups |
| Hash Join | Build and probe a hash table | Many equality joins |
| Merge Join | Compare ordered inputs | Inputs already sorted or efficiently ordered |

PostgreSQL may choose any suitable strategy.

The SQL keyword INNER JOIN does not force a particular execution algorithm.

## 19.5 Inspect the Execution Plan

```sql
EXPLAIN
SELECT
    s.full_name,
    d.department_name
FROM university.join_students AS s
JOIN university.departments AS d
    ON s.department_id = d.department_id;
```

For actual execution measurements:

```sql
EXPLAIN ANALYZE
SELECT
    s.full_name,
    d.department_name
FROM university.join_students AS s
JOIN university.departments AS d
    ON s.department_id = d.department_id;
```

Look for plan nodes such as:

- Nested Loop.
- Hash Join.
- Merge Join.
- Seq Scan.
- Index Scan.
- Hash.

The chosen plan depends on the data and estimated costs.

## 19.6 Indexes and JOINs

Suppose a table contains millions of enrolment records.

```sql
CREATE INDEX idx_join_enrollments_student_id
ON university.join_enrollments(student_id);
```

This index may help queries that search enrolments by student ID.

However, indexes add storage and write overhead.

Do not index every foreign key automatically without considering the actual workload.

Remember:

PostgreSQL automatically creates an index for a primary key or UNIQUE constraint, but it does not automatically create an index on the referencing side of a foreign key.

## 19.7 JOIN Performance Checklist

Before optimising a slow JOIN, inspect:

- Are the join columns using compatible data types?
- Is the join condition correct?
- Are there unintended duplicate matches?
- Are table statistics current?
- Are useful indexes available?
- Is the query returning far more rows than expected?
- Is a filter applied at the appropriate stage?
- Is the planner estimating row counts accurately?
- Is the selected join algorithm appropriate for the workload?

Use EXPLAIN ANALYZE rather than guessing.

---

# ⚠️ 20. Common JOIN Mistakes

| Mistake | Problem | Better Approach |
|---|---|---|
| Missing ON condition | Can produce an unintended Cartesian product | Specify the relationship |
| Wrong join key | Produces incorrect matches | Verify primary and foreign keys |
| INNER JOIN used unnecessarily | Removes unmatched records | Use LEFT JOIN when all left rows are needed |
| Filtering an outer join in WHERE | Can remove unmatched rows | Decide whether the condition belongs in ON |
| SELECT * everywhere | Produces unnecessary columns and ambiguity | Select required columns |
| Ignoring one-to-many relationships | Unexpected repeated rows | Understand cardinality |
| Joining multiple child tables before aggregation | Can multiply totals | Pre-aggregate or use a suitable query design |
| Blindly using DISTINCT | Can hide a data-model or join problem | Diagnose the source of duplicates |
| NATURAL JOIN in changing schemas | New common columns can change join behaviour | Prefer explicit ON or USING |
| Assuming a foreign key is indexed | PostgreSQL does not automatically index the referencing side | Evaluate indexing needs |

---

# 🧪 21. Independent Practical Exercises

Complete these without copying the previous queries.

## Exercise A — INNER JOIN

1. Display students with department names.
2. Display students with their enrolled courses.
3. Display customers with orders.
4. Display employees with department details.

## Exercise B — LEFT JOIN

1. Find students without course registrations.
2. Find customers without orders.
3. Find products without reviews.
4. Display every department, including departments without students.

## Exercise C — RIGHT and FULL OUTER JOIN

1. Find every payment record, including unmatched payments.
2. Compare students and payments using FULL OUTER JOIN.
3. Identify records existing in only one of two source tables.

## Exercise D — CROSS JOIN

1. Combine colors and sizes.
2. Calculate the expected number of combinations.
3. Generate combinations of courses and semesters.

## Exercise E — SELF JOIN

1. Display employees and their managers.
2. Display category-parent relationships.
3. Display each employee's reporting manager.

## Exercise F — Multi-Table JOIN

1. Display student, department and course details.
2. Display customers, orders and payment details.
3. Display products, categories and reviews.
4. Build a complete university enrolment report.

## Exercise G — JOIN Debugging

1. Create a one-to-many relationship.
2. Create a many-to-many relationship.
3. Observe repeated rows.
4. Join two child tables.
5. Investigate unexpected multiplication.
6. Compare the output before and after pre-aggregation.

---

# 🏗️ 22. Mini Project — DHritii University Relational Reporting System

Build a multi-table reporting system using PostgreSQL.

Your database should contain:

```text
DEPARTMENTS
STUDENTS
COURSES
ENROLLMENTS
TEACHERS
COURSE_ASSIGNMENTS
```

## Required Feature 1 — Student Directory

Display:

- Student ID.
- Student name.
- Department name.
- Semester.

## Required Feature 2 — Course Enrolment Report

Display:

- Student name.
- Course name.
- Enrolment date.

## Required Feature 3 — Department Directory

Display all departments, including departments without students.

## Required Feature 4 — Unregistered Students

Identify students without any course enrolment.

## Required Feature 5 — Teacher Assignment Report

Display:

- Teacher name.
- Assigned course.
- Department.

## Required Feature 6 — Academic Overview

Combine enrolment information with suitable student, course and department data.

Avoid fan-out errors when combining multiple one-to-many relationships.

## Required Feature 7 — Relationship Documentation

Document:

- Primary keys.
- Foreign keys.
- One-to-one relationships.
- One-to-many relationships.
- Many-to-many relationships.
- Junction tables.
- JOIN conditions.

## Required Feature 8 — Performance Investigation

Run EXPLAIN ANALYZE on selected JOIN queries.

Compare plans and document any useful indexes.

---

# 🎓 23. AKTU and GATE Preparation

## Short-Answer Questions

1. Define JOIN.
2. Why are JOINs required in relational databases?
3. What is INNER JOIN?
4. What is LEFT JOIN?
5. What is RIGHT JOIN?
6. What is FULL OUTER JOIN?
7. What is CROSS JOIN?
8. What is SELF JOIN?
9. Differentiate INNER JOIN and OUTER JOIN.
10. Explain primary keys and foreign keys.
11. Define one-to-one relationship.
12. Define one-to-many relationship.
13. Define many-to-many relationship.
14. What is a junction table?
15. What is join cardinality?
16. What is a Cartesian product?
17. Differentiate ON and USING.
18. What is NATURAL JOIN?
19. Explain Nested Loop Join.
20. Explain Hash Join and Merge Join.

## Long-Answer Questions

1. Explain different types of SQL JOINs with examples.
2. Explain INNER JOIN and LEFT JOIN.
3. Explain RIGHT JOIN and FULL OUTER JOIN.
4. Explain CROSS JOIN and SELF JOIN.
5. Explain multi-table JOIN operations.
6. Explain one-to-one, one-to-many and many-to-many relationships.
7. Explain the role of primary and foreign keys in JOIN operations.
8. Explain duplicate-row multiplication in multi-table joins.
9. Explain the difference between ON and WHERE in outer joins.
10. Discuss PostgreSQL JOIN algorithms and performance.

## Practical Questions

**Q1.** Write an INNER JOIN query between students and departments.

**Q2.** Write a LEFT JOIN query to find students without enrolments.

**Q3.** Write a RIGHT JOIN query to preserve all payment records.

**Q4.** Write a FULL OUTER JOIN query to find unmatched records.

**Q5.** Write a CROSS JOIN query to generate product combinations.

**Q6.** Write a SELF JOIN query to display employees and managers.

**Q7.** Write a multi-table JOIN query involving students, courses and enrolments.

**Q8.** Explain why one-to-many JOINs can produce repeated parent rows.

**Q9.** Explain how pre-aggregation can prevent incorrect totals.

**Q10.** Compare Nested Loop Join, Hash Join and Merge Join.

---

# 🧠 24. Knowledge Mastery Quiz

### Q1. What does INNER JOIN return?

**Answer:** Rows satisfying the join condition in both inputs.

### Q2. Which JOIN preserves every row from the left table?

**Answer:** LEFT JOIN.

### Q3. Which JOIN preserves every row from the right table?

**Answer:** RIGHT JOIN.

### Q4. Which JOIN preserves unmatched rows from both sides?

**Answer:** FULL OUTER JOIN.

### Q5. What does CROSS JOIN produce?

**Answer:** Every combination of rows from both inputs.

### Q6. What is SELF JOIN?

**Answer:** Joining a table with itself using separate table references or aliases.

### Q7. What is a foreign key?

**Answer:** A constraint that references a key in another table or the same table.

### Q8. What is a many-to-many relationship?

**Answer:** A relationship where multiple rows in each entity can be related to multiple rows in the other entity.

### Q9. Why does one student appear multiple times after joining enrolments?

**Answer:** Because the student can have multiple matching enrolment records.

### Q10. Which JOIN algorithm uses a hash table?

**Answer:** Hash Join.

### Q11. Which JOIN algorithm processes ordered inputs?

**Answer:** Merge Join.

### Q12. Does PostgreSQL automatically index foreign-key referencing columns?

**Answer:** No.

### Q13. Can WHERE remove unmatched rows from a LEFT JOIN result?

**Answer:** Yes, if the WHERE condition rejects the NULL-extended rows.

### Q14. What does USING do?

**Answer:** It specifies a join condition using columns with the same name and merges the common output column.

### Q15. Why should multi-table aggregation be designed carefully?

**Answer:** Multiple one-to-many relationships can multiply rows and inflate aggregate results.

---

# 📊 25. Module 11 Mastery Rubric

| Competency | Evidence |
|---|---|
| JOIN fundamentals | Explain how related tables are combined |
| INNER JOIN | Retrieve matching rows |
| LEFT JOIN | Preserve all left-side records |
| RIGHT JOIN | Preserve all right-side records |
| FULL OUTER JOIN | Retrieve matched and unmatched rows |
| CROSS JOIN | Generate combinations |
| SELF JOIN | Model hierarchical relationships |
| Multi-table JOIN | Combine three or more tables |
| Keys | Explain PK and FK relationships |
| Cardinality | Predict row multiplication |
| NULL behaviour | Handle unmatched rows correctly |
| ON and WHERE | Understand outer-join filtering |
| Query performance | Inspect JOIN execution plans |
| Practical engineering | Build a university relational report |

## Completion Criteria

Mark this module complete when you can independently:

- Explain why JOIN is necessary.
- Write INNER JOIN queries.
- Write LEFT JOIN queries.
- Write RIGHT JOIN queries.
- Write FULL OUTER JOIN queries.
- Write CROSS JOIN queries.
- Write SELF JOIN queries.
- Join three or more tables.
- Explain relational cardinality.
- Identify duplicate-row multiplication.
- Handle NULL values in outer joins.
- Understand the ON versus WHERE distinction.
- Read basic JOIN execution plans.
- Build a working multi-table reporting system.

---

# 🔗 26. Knowledge Bridge — Module 12

We can now combine information from multiple tables.

But there are situations where a JOIN alone is not the most convenient way to express a query.

Imagine the university asks:

- Find students whose marks are greater than the university average.
- Find departments containing more students than the average department size.
- Find students enrolled in at least one particular course.
- Find courses that have never been selected.
- Calculate a result first, then reuse it in another query.

These problems introduce another powerful SQL concept.

**Subqueries and Common Table Expressions (CTEs).**

## Next Module — Module 12: Subqueries and Common Table Expressions (CTEs)

We will explore:

1. What is a subquery?
2. Scalar subqueries.
3. Single-row and multi-row subqueries.
4. IN and NOT IN.
5. EXISTS and NOT EXISTS.
6. ANY and ALL.
7. Correlated subqueries.
8. Nested subqueries.
9. Common Table Expressions.
10. Multiple CTEs.
11. Recursive CTEs.
12. CTE materialisation and optimisation awareness.
13. JOIN versus subquery.
14. Practical database problem-solving.

---

# ❤️ 27. Final Engineering Lesson

Let's summarise what we have learned.

```text
                 RELATIONAL TABLES
                        |
                        v
                 PRIMARY / FOREIGN KEYS
                        |
                        v
                  JOIN CONDITIONS
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
        INNER         LEFT          RIGHT
          |             |             |
          +-------------+-------------+
                        |
                        v
                   FULL OUTER
                        |
                        v
                  MULTI-TABLE JOIN
                        |
                        v
                RELATIONAL REPORTING
                        |
                        v
                  QUERY OPTIMISATION
```

A beginner asks:

"How can I get the student's department name?"

A database engineer asks:

"How are these entities related, what is the cardinality, which join preserves the required records, can unmatched rows exist, could the join multiply results, and what execution plan will PostgreSQL choose?"

That is the mindset we are developing. 🧠

And remember: if your JOIN produces 10 lakh rows from a table containing only 100 customers, don't immediately blame PostgreSQL. 😂 First inspect your relationships and cardinality!

**Module 11 — SQL Joins and Multi-Table Data Retrieval: Connect related information without losing control of your data.** 🚀
