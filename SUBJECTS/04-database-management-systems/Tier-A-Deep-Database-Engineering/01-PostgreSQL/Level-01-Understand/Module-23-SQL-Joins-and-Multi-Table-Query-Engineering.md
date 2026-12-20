# PostgreSQL L1 — Module 23: SQL Joins and Multi-Table Query Engineering 🔗

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 22 — SQL Filtering, Predicate Logic, Pattern Matching and Advanced WHERE Conditions  
> **Next Module:** Module 24 — SQL Aggregation, GROUP BY, HAVING and Analytical Query Engineering

---

# 🎯 1. Mission Briefing — Connect the Database Universe

Imagine you are developing a university management application. 🏫

Your database contains separate tables for:

- Students.
- Departments.
- Courses.
- Teachers.
- Enrollments.
- Examination results.

Now imagine a user asks:

> Show every student's name, their department name and the department's location. 🎓

The problem is that this information is distributed across multiple tables.

The `students` table contains student information.

The `departments` table contains department information.

The `teachers` table might contain information about department heads.

How can PostgreSQL retrieve all this information together?

The answer is **JOIN**. 🔗

A JOIN combines information from two or more relations using a specified relationship or matching condition.

## 1.1 Your Mission

By the end of this module, you should understand:

1. Why database tables are separated.
2. What a JOIN actually does.
3. Cartesian products.
4. INNER JOIN.
5. LEFT OUTER JOIN.
6. RIGHT OUTER JOIN.
7. FULL OUTER JOIN.
8. CROSS JOIN.
9. SELF JOIN.
10. NATURAL JOIN.
11. Equi joins and theta joins.
12. Multi-table joins.
13. Join conditions and NULL behaviour.
14. Duplicate rows in joins.
15. Physical join algorithms.
16. Nested Loop Join.
17. Hash Join.
18. Merge Join.
19. Join order and query planning.
20. Real-world join engineering.

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Before learning joins, let's connect our previous knowledge. 🧠

| Previous module | Concept | Connection to JOIN |
|---|---|---|
| Module 02 | Functional dependencies and normalization | Related information is distributed across tables |
| Module 06 | Relational algebra | Cartesian product, selection and joins form theoretical foundations |
| Module 07 | B-Tree indexes | Indexes can accelerate join lookups |
| Module 09 | Primary and foreign keys | Keys define relationships between tables |
| Module 13 | Transactions and isolation | Join results depend on transaction visibility |
| Module 17 | Physical storage | PostgreSQL retrieves tuples from relations |
| Module 18 | System catalogues | Database metadata describes relations and constraints |
| Module 19 | Views | Views can encapsulate multi-table joins |
| Module 21 | SELECT and WHERE | JOIN extends querying across multiple sources |
| Module 22 | Predicate logic | ON conditions determine which rows match |

### Important Connection

In Module 02, we learned why database normalization separates information into related tables.

Now we are learning how to retrieve that separated information together.

**Normalization organizes information; joins reconnect related information when an application needs it.** 🔗

---

# 🏫 3. Why Do We Need JOINs?

Let's create a simple university database.

Suppose we store student information like this:

### Students Table

| student_id | name | department_id |
|---:|---|---:|
| 101 | Aman | 10 |
| 102 | Riya | 20 |
| 103 | Arjun | 10 |
| 104 | Neha | 30 |
| 105 | Kabir | NULL |

And department information like this:

### Departments Table

| department_id | department_name |
|---:|---|
| 10 | Computer Science |
| 20 | Information Technology |
| 30 | Electronics |
| 40 | Mechanical |

Notice something important.

The student table does not store the full department name.

Instead, it stores a department ID.

Why?

Because storing the same department name repeatedly for every student creates unnecessary duplication and update problems.

We studied these problems during normalization.

## 3.1 The Relationship

```text
          STUDENTS
              |
              |
       department_id
              |
              |
              v
       DEPARTMENTS
       department_id
              |
              v
       department_name
```

The `department_id` column connects the two tables.

It is the relationship key.

## 3.2 What We Want

Our desired output:

| student_id | name | department_name |
|---:|---|---|
| 101 | Aman | Computer Science |
| 102 | Riya | Information Technology |
| 103 | Arjun | Computer Science |
| 104 | Neha | Electronics |

We need to retrieve information from both tables.

This is exactly what JOIN does.

---

# 🧠 4. Understanding the JOIN Concept

Think of JOIN as a matching machine. 🤖

You provide two relations.

You provide a matching condition.

PostgreSQL evaluates the condition and constructs result rows from matching combinations.

### Visual Model

```text
     TABLE A                    TABLE B
  +------------+              +------------+
  | student_id |              | dept_id    |
  | name       |              | dept_name  |
  | dept_id    |              | location   |
  +------------+              +------------+
         |                           |
         +-------------+-------------+
                       |
                       v
                MATCHING CONDITION
                       |
                       v
                  JOIN ENGINE
                       |
                       v
                  RESULT TABLE
```

Example:

```sql
SELECT
    s.student_id,
    s.name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id;
```

Let's understand each part.

| SQL expression | Meaning |
|---|---|
| `FROM students AS s` | First relation |
| `JOIN departments AS d` | Second relation |
| `ON ...` | Matching condition |
| `s.department_id` | Department ID from students |
| `d.department_id` | Department ID from departments |

The condition:

```sql
s.department_id = d.department_id
```

matches student records with their corresponding department records.

---

# 🧮 5. Cartesian Product — The Mathematical Foundation

Before understanding individual JOIN types, we need to understand the Cartesian product.

The Cartesian product is a fundamental relational algebra operation.

It is represented by:

```text
R × S
```

Suppose relation R contains:

| A |
|---|
| 1 |
| 2 |

And relation S contains:

| B |
|---|
| X |
| Y |
| Z |

The Cartesian product combines every row from R with every row from S.

### Result

| A | B |
|---:|---|
| 1 | X |
| 1 | Y |
| 1 | Z |
| 2 | X |
| 2 | Y |
| 2 | Z |

Every row of R is paired with every row of S.

## 5.1 Cartesian Product Formula

If:

- Relation R has `m` tuples.
- Relation S has `n` tuples.

Then:

```text
|R × S| = |R| × |S|
```

Example:

```text
R = 2 rows
S = 3 rows

Cartesian Product = 2 × 3

                  = 6 rows
```

## 5.2 SQL Implementation

```sql
SELECT *
FROM table_a
CROSS JOIN table_b;
```

Another equivalent basic form is:

```sql
SELECT *
FROM table_a, table_b;
```

Without a join condition, this produces combinations of rows.

### Why Is Cartesian Product Important?

It forms the theoretical foundation for understanding joins.

In classical relational algebra, a theta join can be expressed as selection over a Cartesian product.

```text
R ⋈condition S

=

σcondition (R × S)
```

This equation is extremely important for DBMS examinations.

### Engineering Warning ⚠️

Suppose:

- Table A has 100,000 rows.
- Table B has 200,000 rows.

Their Cartesian product contains:

```text
100,000 × 200,000

= 20,000,000,000 combinations
```

That is 20 billion combinations.

An unintended Cartesian product can create enormous intermediate results.

Always understand the relationship between your tables.

---

# 🔗 6. INNER JOIN — Return Only Matching Rows

INNER JOIN is one of the most frequently used join operations.

It returns rows for which the join condition evaluates to TRUE.

Let's use our university example.

### Students

| student_id | name | department_id |
|---:|---|---:|
| 101 | Aman | 10 |
| 102 | Riya | 20 |
| 103 | Arjun | 10 |
| 104 | Neha | 30 |
| 105 | Kabir | NULL |

### Departments

| department_id | department_name |
|---:|---|
| 10 | Computer Science |
| 20 | Information Technology |
| 30 | Electronics |
| 40 | Mechanical |

Now execute:

```sql
SELECT
    s.student_id,
    s.name,
    d.department_name
FROM students AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id;
```

### Result

| student_id | name | department_name |
|---:|---|---|
| 101 | Aman | Computer Science |
| 102 | Riya | Information Technology |
| 103 | Arjun | Computer Science |
| 104 | Neha | Electronics |

Kabir does not appear because his department ID is NULL.

The Mechanical department does not appear because no student references it.

## 6.1 Visualize INNER JOIN

```text
       STUDENTS                 DEPARTMENTS
      +---------+               +-----------+
      | 10      |               | 10        |
      | 20      |               | 20        |
      | 10      |               | 30        |
      | 30      |               | 40        |
      | NULL    |               +-----------+
      +---------+                     |
            |                         |
            +------------+------------+
                         |
                         v
                   INNER JOIN
                         |
                         v
                   MATCHED ROWS
```

### Memory Rule

**INNER JOIN = Only matching combinations.** ✅

## 6.2 JOIN vs INNER JOIN

These are equivalent:

```sql
SELECT *
FROM students
JOIN departments
    ON students.department_id = departments.department_id;
```

```sql
SELECT *
FROM students
INNER JOIN departments
    ON students.department_id = departments.department_id;
```

In PostgreSQL, JOIN without an explicit type means INNER JOIN.

---

# 🫶 7. LEFT OUTER JOIN — Preserve Every Left-Side Row

Now suppose the university asks:

> Show every student, even if the student has not been assigned a department.

INNER JOIN cannot satisfy this requirement because unmatched students are excluded.

We need LEFT JOIN.

```sql
SELECT
    s.student_id,
    s.name,
    d.department_name
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id;
```

### Result

| student_id | name | department_name |
|---:|---|---|
| 101 | Aman | Computer Science |
| 102 | Riya | Information Technology |
| 103 | Arjun | Computer Science |
| 104 | Neha | Electronics |
| 105 | Kabir | NULL |

Kabir appears even though no department matches.

Why?

Because LEFT JOIN preserves all rows from the left relation.

When no matching right-side row exists, the right-side columns are filled with NULL values.

## 7.1 Visualize LEFT JOIN

```text
      LEFT TABLE              RIGHT TABLE
     +-----------+           +-----------+
     | MATCHED   |---------->| MATCHED   |
     | MATCHED   |---------->| MATCHED   |
     | MATCHED   |---------->| MATCHED   |
     | UNMATCHED |           |           |
     +-----------+           +-----------+
           |
           v
       LEFT JOIN
           |
           v
   ALL LEFT ROWS PRESERVED
           |
           v
   UNMATCHED RIGHT VALUES
         BECOME NULL
```

### Memory Rule

**LEFT JOIN = Keep everything from the left, attach matching right-side information.** 🫶

## 7.2 Why Is LEFT JOIN Useful?

Common applications include:

- Students without departments.
- Customers without orders.
- Products without reviews.
- Employees without managers.
- Users without profile information.
- Courses without enrollments.

---

# 🔍 8. Finding Unmatched Rows With LEFT JOIN

A powerful technique is to combine LEFT JOIN with IS NULL.

Suppose you want students who do not have a matching department.

```sql
SELECT
    s.student_id,
    s.name
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id
WHERE d.department_id IS NULL;
```

Why does this work?

1. LEFT JOIN preserves every student.
2. Matching department information is attached.
3. Unmatched department columns become NULL.
4. WHERE selects rows with no matched department.

This is called an anti-join pattern.

### Important Detail

The tested right-side column should be a column that cannot be NULL in an actual matching row.

A department primary key is a good choice.

Do not blindly test an optional right-side column because a matching row could legitimately contain NULL in that column.

---

# ➡️ 9. RIGHT OUTER JOIN — Preserve Every Right-Side Row

Now reverse the requirement.

Suppose the university asks:

> Show every department, even if no student belongs to it.

Use RIGHT JOIN.

```sql
SELECT
    s.student_id,
    s.name,
    d.department_id,
    d.department_name
FROM students AS s
RIGHT JOIN departments AS d
    ON s.department_id = d.department_id;
```

### Result

| student_id | name | department_id | department_name |
|---:|---|---:|---|
| 101 | Aman | 10 | Computer Science |
| 103 | Arjun | 10 | Computer Science |
| 102 | Riya | 20 | Information Technology |
| 104 | Neha | 30 | Electronics |
| NULL | NULL | 40 | Mechanical |

Mechanical appears even though no student belongs to it.

Why?

Because RIGHT JOIN preserves all rows from the right relation.

## 9.1 Visualize RIGHT JOIN

```text
       LEFT TABLE              RIGHT TABLE
      +-----------+           +-----------+
      | MATCHED   |---------->| MATCHED   |
      | MATCHED   |---------->| MATCHED   |
      |           |           | UNMATCHED |
      +-----------+           +-----------+
                                   |
                                   v
                               RIGHT JOIN
                                   |
                                   v
                          ALL RIGHT ROWS PRESERVED
                                   |
                                   v
                          UNMATCHED LEFT VALUES
                                BECOME NULL
```

### Memory Rule

**RIGHT JOIN = Keep everything from the right, attach matching left-side information.** ➡️

## 9.2 RIGHT JOIN vs Reversed LEFT JOIN

This:

```sql
SELECT *
FROM students AS s
RIGHT JOIN departments AS d
    ON s.department_id = d.department_id;
```

Can generally be expressed more naturally as:

```sql
SELECT *
FROM departments AS d
LEFT JOIN students AS s
    ON s.department_id = d.department_id;
```

Many database engineers prefer LEFT JOIN because it makes the preserved relation visually obvious.

RIGHT JOIN is valid SQL, but reversing the table order can sometimes improve readability.

---

# 🌐 10. FULL OUTER JOIN — Preserve Both Sides

Now imagine the university asks:

> Show every student and every department, whether a match exists or not.

We need FULL OUTER JOIN.

```sql
SELECT
    s.student_id,
    s.name,
    d.department_id,
    d.department_name
FROM students AS s
FULL OUTER JOIN departments AS d
    ON s.department_id = d.department_id;
```

### Result

| student_id | name | department_id | department_name |
|---:|---|---:|---|
| 101 | Aman | 10 | Computer Science |
| 102 | Riya | 20 | Information Technology |
| 103 | Arjun | 10 | Computer Science |
| 104 | Neha | 30 | Electronics |
| 105 | Kabir | NULL | NULL |
| NULL | NULL | 40 | Mechanical |

Both unmatched sides are preserved.

- Kabir has no matching department.
- Mechanical has no matching student.

## 10.1 Visualize FULL OUTER JOIN

```text
       LEFT TABLE              RIGHT TABLE
      +-----------+           +-----------+
      | MATCHED   |---------->| MATCHED   |
      | MATCHED   |---------->| MATCHED   |
      | UNMATCHED |           |           |
      +-----------+           +-----------+
                              | UNMATCHED |
                              +-----------+
                                    |
                                    v
                              FULL OUTER JOIN
                                    |
                                    v
                            ALL ROWS PRESERVED
```

### Memory Rule

**FULL OUTER JOIN = Keep everything from both relations.** 🌐

---

# 🧭 11. Comparing the Four Main JOIN Types

Let's summarise the most important join types.

| Join type | Preserves left rows | Preserves right rows | Unmatched values |
|---|---|---|---|
| INNER JOIN | Only matching rows | Only matching rows | Excluded |
| LEFT JOIN | All | Matching only | Right side becomes NULL |
| RIGHT JOIN | Matching only | All | Left side becomes NULL |
| FULL OUTER JOIN | All | All | Missing side becomes NULL |

### Visual Memory Map

```text
INNER JOIN
Only matching rows.

LEFT JOIN
All left rows + matching right rows.

RIGHT JOIN
Matching left rows + all right rows.

FULL OUTER JOIN
All rows from both sides.
```

A useful way to remember them is to ask:

> Which side must remain complete even when no match exists? 🧠

---

# ✖️ 12. CROSS JOIN — Every Combination

CROSS JOIN produces the Cartesian product of two relations.

Example:

```sql
SELECT *
FROM colors
CROSS JOIN sizes;
```

Suppose:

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

### Result

| color | size |
|---|---|
| Red | Small |
| Red | Medium |
| Red | Large |
| Blue | Small |
| Blue | Medium |
| Blue | Large |

Total rows:

```text
2 × 3 = 6
```

## 12.1 Real-World Use Cases

CROSS JOIN is useful when you intentionally need every combination.

Examples:

- Generate all product-size combinations.
- Generate all date and time-slot combinations.
- Build test-data combinations.
- Generate configuration matrices.
- Create combinations for analytical reporting.

### Engineering Warning ⚠️

CROSS JOIN can create enormous results.

Use it only when every combination is actually required.

---

# 🪞 13. SELF JOIN — Joining a Table With Itself

Now let's explore a fascinating concept.

Imagine an employee table:

| employee_id | employee_name | manager_id |
|---:|---|---:|
| 1 | Aman | NULL |
| 2 | Riya | 1 |
| 3 | Arjun | 1 |
| 4 | Neha | 2 |
| 5 | Kabir | 2 |

Here, the manager of an employee is also an employee.

The same table stores both employees and managers.

How can we retrieve:

| employee | manager |
|---|---|
| Riya | Aman |
| Arjun | Aman |
| Neha | Riya |
| Kabir | Riya |

We use SELF JOIN.

```sql
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id;
```

Notice something:

We joined `employees` with `employees`.

The table appears twice with different aliases.

- `e` represents the employee.
- `m` represents the manager.

## 13.1 Visualize SELF JOIN

```text
              EMPLOYEES TABLE
                     |
              +------+------+
              |             |
              v             v
          EMPLOYEE        MANAGER
             e               m
              |             |
              +------+------+
                     |
                     v
                SELF JOIN
                     |
                     v
             EMPLOYEE-MANAGER
                RELATIONSHIP
```

## 13.2 Real-World SELF JOIN Applications

- Employee-manager relationships.
- Category-parent relationships.
- Product recommendation relationships.
- Organizational hierarchies.
- Social-network connections.
- Dependency relationships.
- Referral systems.

### Important Concept

A SELF JOIN is not a separate physical join algorithm.

It is a logical query pattern that uses the same relation more than once.

PostgreSQL may implement it using Nested Loop, Hash Join or another suitable strategy.

---

# 🏷️ 14. Equi Join — Joining Using Equality

An equi join uses equality as its join condition.

Example:

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id;
```

The condition is:

```sql
s.department_id = d.department_id
```

It uses the equality operator.

This is one of the most common join patterns in relational database applications.

## 14.1 Equi Join and INNER JOIN

Equi join describes the condition.

INNER JOIN describes which matching rows are preserved.

They are related but not identical classifications.

For example:

```sql
FROM students AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id
```

is an inner equi join.

---

# 📐 15. Theta Join — Joining Using Comparison Conditions

What if the matching condition is not equality?

Suppose we have:

### Employees

| employee_id | salary |
|---:|---:|
| 1 | 30000 |
| 2 | 50000 |
| 3 | 70000 |

### Salary Grades

| grade | minimum_salary | maximum_salary |
|---|---:|---:|
| A | 20000 | 39999 |
| B | 40000 | 59999 |
| C | 60000 | 89999 |

We want to assign each employee a salary grade.

The condition is a range comparison.

```sql
SELECT
    e.employee_id,
    e.salary,
    g.grade
FROM employees AS e
JOIN salary_grades AS g
    ON e.salary >= g.minimum_salary
   AND e.salary <= g.maximum_salary;
```

This is a theta join because the condition uses comparison predicates.

## 15.1 Theta Join Operators

A theta join can use operators such as:

- `=`
- `<>`
- `<`
- `>`
- `<=`
- `>=`

It may also use combinations of predicates.

## 15.2 Relationship With Equi Join

An equi join is a special case of theta join that uses equality.

```text
THETA JOIN
    |
    +---- Equality condition
    |         |
    |         v
    |      EQUI JOIN
    |
    +---- Other comparison conditions
```

---

# 🌿 16. NATURAL JOIN — Automatic Column Matching

PostgreSQL also supports NATURAL JOIN.

It automatically identifies columns with the same names in both relations and uses them as equality join columns.

Example:

```sql
SELECT *
FROM students
NATURAL JOIN departments;
```

If both relations contain `department_id`, PostgreSQL uses that shared column name for matching.

The common column appears once in the output.

## 16.1 Why Can NATURAL JOIN Be Dangerous?

Imagine the students table later receives a new column:

```text
location
```

And the departments table already contains:

```text
location
```

Now NATURAL JOIN automatically considers both `department_id` and `location`.

The query's behaviour changes even though you did not modify the SQL statement.

That can create subtle bugs.

### Engineering Rule

Prefer explicit JOIN conditions in production systems.

For example:

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id;
```

This clearly documents the intended relationship.

NATURAL JOIN is useful to understand academically, but explicit joins are generally easier to maintain.

---

# 🧩 17. ON vs USING

PostgreSQL supports two common ways to specify equality-based join conditions.

### Using ON

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id;
```

### Using USING

```sql
SELECT *
FROM students
JOIN departments
USING (department_id);
```

USING is useful when both relations contain a join column with exactly the same name.

It produces one output column for the shared join key.

## 17.1 ON vs USING Comparison

| Feature | ON | USING |
|---|---|---|
| Join condition | Explicit expression | Shared column names |
| Different column names | Supported | Not directly |
| Multiple conditions | Supported | Multiple shared names can be listed |
| Output join column | Both source columns can be selected | Common column appears once in joined output |
| Flexibility | High | More concise |

### Example With Different Names

```sql
SELECT *
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.id;
```

USING cannot express this directly because the column names differ.

---

# 🧱 18. Multi-Table JOINs

Real applications rarely stop at two tables.

Imagine the following university schema:

```text
STUDENTS
   |
   | student_id
   |
   v
ENROLLMENTS
   |
   | course_id
   |
   v
COURSES
   |
   | teacher_id
   |
   v
TEACHERS
```

We want:

- Student name.
- Course name.
- Teacher name.

This requires multiple joins.

Example:

```sql
SELECT
    s.name AS student_name,
    c.course_name,
    t.teacher_name
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id
JOIN courses AS c
    ON e.course_id = c.course_id
JOIN teachers AS t
    ON c.teacher_id = t.teacher_id;
```

## 18.1 How to Read a Multi-Table JOIN

Read it step by step.

**Step 1:** Start with students.

```sql
FROM students AS s
```

**Step 2:** Connect student enrollment records.

```sql
JOIN enrollments AS e
    ON s.student_id = e.student_id
```

**Step 3:** Connect course information.

```sql
JOIN courses AS c
    ON e.course_id = c.course_id
```

**Step 4:** Connect teacher information.

```sql
JOIN teachers AS t
    ON c.teacher_id = t.teacher_id
```

**Step 5:** Select the required columns.

```sql
SELECT
    s.name,
    c.course_name,
    t.teacher_name
```

### Engineering Tip

When debugging a complicated join, add one JOIN at a time and inspect the intermediate result.

This makes incorrect relationships and unexpected row multiplication easier to identify.

---

# 🔢 19. Duplicate Rows in JOINs

This is extremely important.

Imagine:

### Students

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Riya |

### Enrollments

| enrollment_id | student_id | course |
|---:|---:|---|
| 1 | 101 | DBMS |
| 2 | 101 | Operating Systems |
| 3 | 101 | Computer Networks |
| 4 | 102 | DBMS |

Now execute:

```sql
SELECT
    s.name,
    e.course
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id;
```

### Result

| name | course |
|---|---|
| Aman | DBMS |
| Aman | Operating Systems |
| Aman | Computer Networks |
| Riya | DBMS |

Aman appears three times.

Is this a database error?

No.

Aman has three enrollment records.

The join correctly produces one result row per matching student-enrollment combination.

## 19.1 Why Does This Happen?

The relationship is one-to-many.

```text
             AMAN
              |
       +------+------+ 
       |      |      |
       v      v      v
     DBMS     OS     CN
```

One student can have multiple enrollments.

Therefore, one student row can participate in multiple result combinations.

### Important Rule

JOIN does not automatically remove duplicate rows.

SQL generally uses bag semantics.

If you need one row per student, you must express that requirement explicitly using grouping, DISTINCT, EXISTS or another appropriate query design.

Do not blindly add DISTINCT to hide unexpected row multiplication.

First understand why the rows multiplied.

---

# 🧠 20. JOIN Conditions and NULL Behaviour

Let's revisit the student example.

Kabir has:

```text
department_id = NULL
```

Consider:

```sql
SELECT *
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id;
```

The comparison becomes:

```sql
NULL = 10
```

or another department ID.

The result is UNKNOWN.

An INNER JOIN keeps only combinations where the ON condition evaluates to TRUE.

Therefore, Kabir does not match a department.

## 20.1 Important Distinction

Consider:

```sql
SELECT *
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id;
```

Kabir remains because LEFT JOIN preserves every left-side row.

His department columns are NULL in the result.

## 20.2 NULL-Safe Matching

Sometimes an application intentionally wants two NULL values to match.

PostgreSQL provides:

```sql
IS NOT DISTINCT FROM
```

Example:

```sql
SELECT *
FROM table_a AS a
JOIN table_b AS b
    ON a.optional_code IS NOT DISTINCT FROM b.optional_code;
```

Unlike ordinary equality, two NULL values are considered not distinct.

Use this only when matching missing values is meaningful for the data model.

Be careful: multiple NULL rows on both sides can create many matching combinations.

---

# ⚠️ 21. The ON vs WHERE Trap With OUTER JOINs

This is one of the most important practical JOIN concepts.

Consider:

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';
```

This query returns only students whose matching department is Computer Science.

What happened to students without departments?

The LEFT JOIN initially preserves them.

But the WHERE condition rejects rows where `department_name` is NULL.

The result behaves like an inner-filtered result.

Now compare:

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id
   AND d.department_name = 'Computer Science';
```

The second query preserves all students.

It only attaches department information when the department is Computer Science.

For students in other departments, the right-side values become NULL.

## 21.1 Visual Comparison

```text
QUERY A: CONDITION IN WHERE

LEFT JOIN
    |
    v
ALL STUDENTS PRESERVED
    |
    v
WHERE department = 'CS'
    |
    v
UNMATCHED ROWS REMOVED


QUERY B: CONDITION IN ON

LEFT JOIN
    |
    v
MATCH ONLY CS DEPARTMENTS
    |
    v
ALL STUDENTS PRESERVED
    |
    v
NON-MATCHING DEPARTMENT VALUES = NULL
```

### Engineering Rule

For OUTER JOINs, placing a condition in ON versus WHERE can change the result.

Understand whether you want to filter matching rows or filter the final result.

---

# 🔄 22. Join Order — Does the Order Matter?

Consider:

```sql
SELECT *
FROM students AS s
JOIN enrollments AS e
    ON s.student_id = e.student_id
JOIN courses AS c
    ON e.course_id = c.course_id;
```

Now imagine rewriting the join order:

```sql
SELECT *
FROM courses AS c
JOIN enrollments AS e
    ON c.course_id = e.course_id
JOIN students AS s
    ON e.student_id = s.student_id;
```

For suitable inner-join conditions, these queries can express the same logical result.

However, outer joins have different preservation semantics.

You cannot freely reorder every join without considering those semantics.

## 22.1 Logical Order vs Physical Order

The order written in SQL is not necessarily the order in which PostgreSQL physically executes every join.

The planner considers:

- Estimated row counts.
- Available indexes.
- Join selectivity.
- Table statistics.
- Join algorithms.
- Memory requirements.
- Estimated costs.

It then chooses a physical plan.

We studied the planner in Module 05.

Now we will examine how it handles joins specifically.

---

# ⚙️ 23. Physical JOIN Algorithms

So far, we studied logical join types.

Now we move to physical join algorithms.

This distinction is essential.

**INNER JOIN, LEFT JOIN and FULL OUTER JOIN describe logical result semantics.**

**Nested Loop, Hash Join and Merge Join describe physical execution strategies.**

They answer different questions.

## 23.1 The Three Main Algorithms

PostgreSQL commonly uses:

1. Nested Loop Join.
2. Hash Join.
3. Merge Join.

Let's understand each using a real-world analogy.

---

# 🔁 24. Nested Loop Join

Imagine you have:

- A small list of students.
- A large list of departments.

For every student, you search for matching department records.

This is the basic idea of a Nested Loop Join.

### Visual Model

```text
          OUTER RELATION
                |
                v
          STUDENT ROW 1
                |
                v
       SEARCH INNER RELATION
                |
                v
          FIND MATCHES
                |
                v
          STUDENT ROW 2
                |
                v
       SEARCH INNER RELATION
                |
                v
          FIND MATCHES
                |
                v
              REPEAT
```

Conceptually:

```text
FOR EACH row in outer_table:
    FOR EACH row in inner_table:
        CHECK join condition
        IF matching:
            OUTPUT result
```

## 24.1 Complexity Intuition

For a simple implementation that scans both relations:

```text
O(m × n)
```

Where:

- m = outer relation rows.
- n = inner relation rows.

But PostgreSQL can use an index for inner lookups.

In that case, the cost can be substantially lower than repeatedly scanning the entire inner relation.

## 24.2 When Is Nested Loop Useful?

- One relation is small.
- The outer input is highly selective.
- The inner relation has a useful index.
- The join returns relatively few rows.

### Important

Nested Loop is not automatically slow.

For a small outer relation and indexed inner relation, it can be extremely efficient.

---

# #️⃣ 25. Hash Join

Imagine you want to match two large collections of student IDs.

Instead of repeatedly searching the entire second collection, you can build a hash table.

A Hash Join uses a similar strategy.

Conceptually, it has two main phases.

## Phase 1 — Build

PostgreSQL builds a hash table from one input using the join key.

## Phase 2 — Probe

PostgreSQL scans the other input and searches the hash table for matching keys.

### Visual Model

```text
       BUILD INPUT
            |
            v
       HASH FUNCTION
            |
            v
       HASH TABLE
            ^
            |
            |
       PROBE INPUT
            |
            v
       HASH FUNCTION
            |
            v
       FIND MATCHES
            |
            v
       RESULT ROWS
```

Example:

```text
Department ID 10
       |
       v
    HASH(10)
       |
       v
   HASH BUCKET
       |
       v
   MATCH FOUND
```

## 25.1 When Is Hash Join Useful?

- Large relations.
- Equality-based join conditions.
- No sufficiently beneficial index lookup strategy.
- Hash table fits efficiently in memory or can be managed through batching.

## 25.2 What Happens When Memory Is Insufficient?

The hash operation may need to use multiple batches and temporary storage.

This can increase I/O and execution time.

PostgreSQL's memory settings and workload characteristics affect the behaviour.

### Important

Hash Join is generally suited to equality join conditions.

It is not a general replacement for arbitrary range-based join conditions.

---

# ↔️ 26. Merge Join

Imagine two sorted lists of student IDs.

List A:

```text
10
20
30
40
```

List B:

```text
10
30
40
50
```

Both are sorted.

You can compare the current values and advance through the lists.

### Matching

```text
LIST A          LIST B
  10              10
   |               |
   +-------+-------+
           |
           v
         MATCH

  20              30
   |               |
   v               |
  ADVANCE          |
                   |
  30              30
   |               |
   +-------+-------+
           |
           v
         MATCH
```

This is the central idea of Merge Join.

## 26.1 Basic Process

1. Obtain sorted inputs.
2. Compare the current join keys.
3. If they match, produce matching rows.
4. If one key is smaller, advance that input.
5. Continue until the inputs are exhausted.

## 26.2 When Is Merge Join Useful?

- Inputs are already sorted.
- Sorting is affordable.
- Large relations are being joined.
- Suitable ordered access paths exist.

## 26.3 Complexity Intuition

If both inputs are already sorted:

```text
O(m + n)
```

If sorting is required, the total work also includes sorting costs.

This is why an already sorted input can make Merge Join attractive.

---

# 📊 27. Comparing Physical JOIN Algorithms

| Feature | Nested Loop | Hash Join | Merge Join |
|---|---|---|---|
| Core strategy | Repeated lookup | Build and probe hash table | Compare sorted inputs |
| Typical use | Small/selective input | Large equality joins | Ordered inputs |
| Index usefulness | Often important | Not required for hash matching | Can benefit from ordered indexes |
| Sorting requirement | No | No | Yes, unless inputs are already ordered |
| Equality joins | Yes | Yes | Yes |
| Range conditions | Possible with suitable conditions | Not general-purpose | Has specialised ordering-based use cases |
| Memory considerations | Usually modest for basic operation | Hash-table memory matters | Sort memory may matter |

### Important Academic Distinction

Do not confuse join types with join algorithms.

| Logical join type | Physical algorithm |
|---|---|
| INNER JOIN | Nested Loop, Hash Join, Merge Join |
| LEFT JOIN | Suitable physical strategies depending on semantics |
| RIGHT JOIN | Suitable physical strategies depending on semantics |
| FULL OUTER JOIN | Suitable strategies such as Hash or Merge Join where supported |

The planner selects a valid implementation based on query semantics and cost.

---

# 🔬 28. Inspecting JOIN Execution Plans

Now let's investigate how PostgreSQL executes joins.

Create a test query:

```sql
EXPLAIN
SELECT
    s.name,
    d.department_name
FROM query_lab.students AS s
JOIN query_lab.departments AS d
    ON s.department_id = d.department_id;
```

For actual execution information:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    s.name,
    d.department_name
FROM query_lab.students AS s
JOIN query_lab.departments AS d
    ON s.department_id = d.department_id;
```

Look for plan nodes such as:

```text
Nested Loop
Hash Join
Merge Join
Seq Scan
Index Scan
Sort
Hash
```

Do not assume which algorithm will appear.

The selected plan depends on your actual database statistics, table sizes, indexes, PostgreSQL version and configuration.

## 28.1 Important Plan Information

| Plan information | Meaning |
|---|---|
| Estimated rows | Planner's estimated output row count |
| Actual rows | Observed output row count |
| Startup cost | Estimated work before producing the first row |
| Total cost | Estimated total plan cost |
| Actual time | Measured execution timing |
| Loops | Number of times a plan node ran |
| Buffers | Buffer activity |
| Join Filter | Additional condition applied by the join node |
| Hash Cond | Equality condition used by Hash Join |
| Merge Cond | Ordering-based matching condition |
| Index Cond | Condition used for index access |

Remember:

- Planner costs are not milliseconds.
- EXPLAIN ANALYZE executes the query.
- Actual timings are environment-dependent.
- Buffer reads do not necessarily represent physical disk reads.

---

# 🧪 29. Practical Laboratory — Build a University Relational System

Now let's implement our own database.

We will create four connected relations.

## 29.1 Create Students

```sql
CREATE TABLE query_lab.students_join (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT NOT NULL,
    department_id INTEGER
);
```

Insert records:

```sql
INSERT INTO query_lab.students_join
VALUES
    (101, 'Aman', 10),
    (102, 'Riya', 20),
    (103, 'Arjun', 10),
    (104, 'Neha', 30),
    (105, 'Kabir', NULL);
```

## 29.2 Create Departments

```sql
CREATE TABLE query_lab.departments_join (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

Insert records:

```sql
INSERT INTO query_lab.departments_join
VALUES
    (10, 'Computer Science'),
    (20, 'Information Technology'),
    (30, 'Electronics'),
    (40, 'Mechanical');
```

## 29.3 Create Courses

```sql
CREATE TABLE query_lab.courses_join (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    department_id INTEGER
);
```

Insert records:

```sql
INSERT INTO query_lab.courses_join
VALUES
    (201, 'DBMS', 10),
    (202, 'Operating Systems', 10),
    (203, 'Computer Networks', 10),
    (204, 'Digital Electronics', 30);
```

## 29.4 Create Enrollments

```sql
CREATE TABLE query_lab.enrollments_join (
    enrollment_id BIGINT PRIMARY KEY,
    student_id BIGINT,
    course_id INTEGER
);
```

Insert records:

```sql
INSERT INTO query_lab.enrollments_join
VALUES
    (1, 101, 201),
    (2, 101, 202),
    (3, 102, 201),
    (4, 103, 203),
    (5, 104, 204);
```

---

# 🔍 30. Laboratory Experiments

## Experiment 1 — INNER JOIN

Find students with their department names.

```sql
SELECT
    s.student_id,
    s.student_name,
    d.department_name
FROM query_lab.students_join AS s
INNER JOIN query_lab.departments_join AS d
    ON s.department_id = d.department_id;
```

## Experiment 2 — LEFT JOIN

Find every student, including students without a department.

```sql
SELECT
    s.student_id,
    s.student_name,
    d.department_name
FROM query_lab.students_join AS s
LEFT JOIN query_lab.departments_join AS d
    ON s.department_id = d.department_id;
```

## Experiment 3 — RIGHT JOIN

Find every department, including departments without students.

```sql
SELECT
    s.student_name,
    d.department_name
FROM query_lab.students_join AS s
RIGHT JOIN query_lab.departments_join AS d
    ON s.department_id = d.department_id;
```

## Experiment 4 — FULL OUTER JOIN

Find all students and departments, including unmatched records.

```sql
SELECT
    s.student_name,
    d.department_name
FROM query_lab.students_join AS s
FULL OUTER JOIN query_lab.departments_join AS d
    ON s.department_id = d.department_id;
```

## Experiment 5 — CROSS JOIN

Generate every student-department combination.

```sql
SELECT
    s.student_name,
    d.department_name
FROM query_lab.students_join AS s
CROSS JOIN query_lab.departments_join AS d;
```

## Experiment 6 — SELF JOIN

Create an employee table:

```sql
CREATE TABLE query_lab.employees_join (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    manager_id INTEGER
);
```

Insert records:

```sql
INSERT INTO query_lab.employees_join
VALUES
    (1, 'Aman', NULL),
    (2, 'Riya', 1),
    (3, 'Arjun', 1),
    (4, 'Neha', 2),
    (5, 'Kabir', 2);
```

Find employees and managers:

```sql
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM query_lab.employees_join AS e
LEFT JOIN query_lab.employees_join AS m
    ON e.manager_id = m.employee_id;
```

## Experiment 7 — Multi-Table JOIN

Find each student's enrolled courses.

```sql
SELECT
    s.student_name,
    c.course_name
FROM query_lab.students_join AS s
JOIN query_lab.enrollments_join AS e
    ON s.student_id = e.student_id
JOIN query_lab.courses_join AS c
    ON e.course_id = c.course_id
ORDER BY s.student_name, c.course_name;
```

## Experiment 8 — Find Students Without Enrollments

```sql
SELECT
    s.student_id,
    s.student_name
FROM query_lab.students_join AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM query_lab.enrollments_join AS e
    WHERE e.student_id = s.student_id
);
```

## Experiment 9 — Find Departments Without Courses

```sql
SELECT
    d.department_id,
    d.department_name
FROM query_lab.departments_join AS d
WHERE NOT EXISTS (
    SELECT 1
    FROM query_lab.courses_join AS c
    WHERE c.department_id = d.department_id
);
```

## Experiment 10 — Investigate the Query Plan

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    s.student_name,
    c.course_name
FROM query_lab.students_join AS s
JOIN query_lab.enrollments_join AS e
    ON s.student_id = e.student_id
JOIN query_lab.courses_join AS c
    ON e.course_id = c.course_id;
```

Record the plan PostgreSQL actually produces.

---

# 🏢 31. Industry Case Study — E-Commerce Order System

Imagine you work for an e-commerce company.

Its database contains:

```text
CUSTOMERS
    |
    | customer_id
    |
    v
ORDERS
    |
    | order_id
    |
    v
ORDER_ITEMS
    |
    | product_id
    |
    v
PRODUCTS
```

A customer places an order.

An order contains multiple items.

Each item refers to a product.

You need to generate an order report.

Example:

```sql
SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    oi.quantity,
    oi.unit_price
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
JOIN products AS p
    ON oi.product_id = p.product_id;
```

This query reconstructs a meaningful business view from multiple normalized tables.

## 31.1 Industry Problems

Now imagine the query returns unexpected results.

Possible causes:

- Incorrect join keys.
- Missing foreign-key constraints.
- Duplicate records.
- One-to-many relationships.
- Many-to-many relationships.
- NULL values.
- Missing indexes.
- Incorrect filter placement.
- Incorrect assumptions about cardinality.

A database engineer must investigate the relationship model before trying random SQL changes.

---

# 🧠 32. Relationship Cardinality and JOIN Results

Joins become much easier to understand when you know the relationship cardinality.

## 32.1 One-to-One

One row in table A relates to at most one row in table B.

Example:

```text
USER -------- USER_PROFILE
  1                 1
```

## 32.2 One-to-Many

One row in table A relates to multiple rows in table B.

Example:

```text
DEPARTMENT
    |
    +------ STUDENT 1
    |
    +------ STUDENT 2
    |
    +------ STUDENT 3
```

One department can contain many students.

## 32.3 Many-to-Many

Many rows in A relate to many rows in B.

Example:

```text
STUDENTS
    |
    v
ENROLLMENTS
    ^
    |
COURSES
```

One student can enroll in multiple courses.

One course can have multiple students.

The junction table `enrollments` represents the relationship.

### Important Engineering Principle

A JOIN does not automatically mean one output row per left-side row.

The number of result rows depends on the matching cardinality.

Understanding cardinality is essential for predicting query results.

---

# ⚠️ 33. Common JOIN Mistakes

| Mistake | Correct understanding |
|---|---|
| INNER JOIN preserves unmatched rows | INNER JOIN returns matching combinations only |
| LEFT JOIN preserves both sides | LEFT JOIN preserves the left side |
| RIGHT JOIN preserves the left side | RIGHT JOIN preserves the right side |
| FULL OUTER JOIN removes unmatched rows | FULL OUTER JOIN preserves unmatched rows from both sides |
| CROSS JOIN requires a matching condition | CROSS JOIN intentionally produces combinations |
| SELF JOIN is a special physical algorithm | SELF JOIN is a logical query pattern |
| JOIN automatically removes duplicates | SQL joins normally preserve matching multiplicity |
| NULL equals NULL in ordinary joins | Ordinary equality produces UNKNOWN for NULL comparisons |
| ON and WHERE are interchangeable in every query | Their placement can change OUTER JOIN results |
| NATURAL JOIN is always safe | New shared column names can change its behaviour |
| Hash Join supports every comparison condition | Hash Join is primarily designed for equality matching |
| Nested Loop is always inefficient | It can be excellent for small selective inputs |
| Merge Join always sorts both inputs | Inputs may already be ordered |
| SQL written order equals physical execution order | The planner chooses a physical execution plan |

---

# 🎓 34. AKTU Semester Examination Preparation

## Important Definitions

**1. Join**

A relational operation that combines tuples from two or more relations based on a specified condition.

**2. Cartesian Product**

An operation that combines every tuple of one relation with every tuple of another relation.

**3. INNER JOIN**

A join that returns matching combinations of rows.

**4. LEFT OUTER JOIN**

A join that preserves every row from the left relation and fills unmatched right-side columns with NULL.

**5. RIGHT OUTER JOIN**

A join that preserves every row from the right relation and fills unmatched left-side columns with NULL.

**6. FULL OUTER JOIN**

A join that preserves matched and unmatched rows from both relations.

**7. CROSS JOIN**

A join that produces the Cartesian product of two relations.

**8. SELF JOIN**

A query pattern that joins a relation with itself.

**9. Equi Join**

A join whose matching condition uses equality.

**10. Theta Join**

A join whose matching condition uses a comparison predicate.

**11. Natural Join**

A join that automatically matches columns with identical names.

**12. Nested Loop Join**

A physical join algorithm that repeatedly searches one input for matches for rows from another input.

**13. Hash Join**

A physical join algorithm that builds and probes a hash structure to find matching keys.

**14. Merge Join**

A physical join algorithm that matches ordered inputs by advancing through their join keys.

## Important Examination Questions

1. Define JOIN and explain its importance.
2. Explain Cartesian product with an example.
3. Explain INNER JOIN with SQL syntax.
4. Explain LEFT OUTER JOIN.
5. Explain RIGHT OUTER JOIN.
6. Explain FULL OUTER JOIN.
7. Differentiate INNER JOIN and OUTER JOIN.
8. Explain CROSS JOIN.
9. Explain SELF JOIN with an example.
10. Differentiate equi join and theta join.
11. Explain NATURAL JOIN.
12. Differentiate ON and USING.
13. Explain multi-table joins.
14. Explain Nested Loop Join.
15. Explain Hash Join.
16. Explain Merge Join.
17. Differentiate logical join types and physical join algorithms.
18. Explain the effect of NULL values in joins.
19. Explain ON versus WHERE in an OUTER JOIN.
20. Explain one-to-one, one-to-many and many-to-many relationships.

## Important Diagram Practice

Practise drawing:

- Cartesian product.
- INNER JOIN.
- LEFT OUTER JOIN.
- RIGHT OUTER JOIN.
- FULL OUTER JOIN.
- CROSS JOIN.
- SELF JOIN.
- One-to-many relationship.
- Many-to-many relationship.
- Nested Loop Join.
- Hash Join.
- Merge Join.

---

# 🧠 35. GATE Preparation — Logical Reasoning

### Question 1

Relation A contains 4 tuples and relation B contains 5 tuples.

What is the cardinality of their Cartesian product?

**Answer:**

```text
4 × 5 = 20 tuples
```

### Question 2

Which join preserves every tuple from the left relation?

**Answer:** LEFT OUTER JOIN.

### Question 3

Which join preserves unmatched tuples from both relations?

**Answer:** FULL OUTER JOIN.

### Question 4

Which join produces every possible combination?

**Answer:** CROSS JOIN.

### Question 5

What is a special case of theta join?

**Answer:** Equi join.

### Question 6

Why can an INNER JOIN produce multiple rows for one left-side tuple?

**Answer:** Because the tuple may match multiple tuples on the right side.

### Question 7

Does a LEFT JOIN guarantee one output row for each left-side row?

**Answer:** No. A left-side row can match multiple right-side rows and produce multiple result rows.

### Question 8

Which physical join algorithm uses a hash table?

**Answer:** Hash Join.

### Question 9

Which physical join algorithm benefits from ordered inputs?

**Answer:** Merge Join.

### Question 10

Can a SELF JOIN use the Nested Loop algorithm?

**Answer:** Yes. SELF JOIN describes the query relationship, not the physical execution algorithm.

---

# 🧪 36. Independent Engineering Challenges

Do not simply copy the SQL statements.

Build the queries independently and explain your reasoning.

## Challenge A — Student Department Directory

Display:

- Student ID.
- Student name.
- Department name.

Use INNER JOIN.

## Challenge B — Unassigned Students

Find every student who has no matching department.

Use LEFT JOIN and IS NULL.

## Challenge C — Empty Departments

Find departments that have no students.

Use NOT EXISTS or an appropriate OUTER JOIN.

## Challenge D — Course Enrollment Report

Display each student and every course they are enrolled in.

Use a three-table join.

## Challenge E — Employee Hierarchy

Create an employee table where employees reference their managers.

Write a SELF JOIN that displays employee and manager names.

## Challenge F — Cardinality Investigation

Create a student with three enrollment records.

Explain why the student appears three times in a normal student-enrollment join.

## Challenge G — ON vs WHERE

Write two LEFT JOIN queries:

1. Filter department information inside ON.
2. Filter department information inside WHERE.

Explain why their outputs differ.

## Challenge H — Join Algorithm Investigation

Create larger sample relations.

Use EXPLAIN ANALYZE to investigate the physical join algorithm selected by PostgreSQL.

Compare the plans under different data distributions and indexing conditions.

Do not force a plan and then claim it is the naturally selected plan.

## Challenge I — Query Review

Review this query:

```sql
SELECT *
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id
JOIN courses AS c
    ON d.department_id = c.department_id;
```

Investigate:

- Whether the relationship is logically correct.
- Whether the query can multiply rows.
- Whether the required join keys are correct.
- Whether explicit selected columns would improve readability.

## Challenge J — Real-World Design

Design a small database for an online learning platform.

Include:

- Users.
- Courses.
- Lessons.
- Enrollments.
- Instructors.

Define the relationships and write at least three multi-table queries.

---

# 🏆 37. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| JOIN fundamentals | Explain why multiple relations are combined |
| Cartesian product | Calculate result cardinality |
| INNER JOIN | Retrieve matching rows |
| LEFT JOIN | Preserve unmatched left-side records |
| RIGHT JOIN | Preserve unmatched right-side records |
| FULL OUTER JOIN | Preserve unmatched records on both sides |
| CROSS JOIN | Generate combinations intentionally |
| SELF JOIN | Model recursive-looking relationships |
| Equi join | Use equality conditions |
| Theta join | Use comparison predicates |
| NATURAL JOIN | Understand automatic common-column matching |
| ON and USING | Choose appropriate join-condition syntax |
| Multi-table joins | Connect several relations correctly |
| NULL handling | Explain unmatched and NULL-key behaviour |
| Cardinality | Predict row multiplication |
| Nested Loop | Explain repeated lookup execution |
| Hash Join | Explain build and probe phases |
| Merge Join | Explain ordered matching |
| EXPLAIN | Inspect physical join plans |
| Query engineering | Diagnose incorrect or expensive joins |

**Mastery rule:** You should be able to inspect a relational schema, identify its relationships, select an appropriate join pattern, predict the result cardinality and explain the physical plan PostgreSQL chooses. 🧠

---

# 🔗 38. Knowledge Bridge — What Comes Next?

We now know how to combine information from multiple relations.

But a university dashboard may ask:

- How many students are enrolled in each course?
- What is the average student score in each department?
- Which course has the highest enrollment?
- How many orders did each customer place?
- What is the total revenue generated by each product?

These questions do not simply ask for individual rows.

They ask us to calculate summaries over groups of rows.

We need SQL aggregation.

## Next Module 24

**SQL Aggregation, GROUP BY, HAVING and Analytical Query Engineering** 📊

We will explore:

1. Aggregate functions.
2. COUNT.
3. SUM.
4. AVG.
5. MIN.
6. MAX.
7. GROUP BY.
8. HAVING.
9. WHERE vs HAVING.
10. NULL behaviour in aggregates.
11. Grouping multiple columns.
12. Aggregate expressions.
13. Conditional aggregation.
14. Aggregate queries over joins.
15. Analytical reporting.
16. Common aggregation mistakes.

---

# ❤️ Final Thought — JOINs Are the Connective Tissue of Relational Databases

A normalized database stores information in separate relations for good reasons. 🧠

But applications need meaningful information that often spans several relations.

JOINs make that possible.

INNER JOIN retrieves matches.

LEFT JOIN preserves the left relation.

RIGHT JOIN preserves the right relation.

FULL OUTER JOIN preserves both sides.

CROSS JOIN creates every combination.

SELF JOIN connects records within the same relation.

Nested Loop, Hash Join and Merge Join explain how PostgreSQL can physically perform these operations.

And understanding cardinality helps you predict why one student may appear multiple times in a query result.

**A good database engineer does not merely connect tables; they understand the relationships, matching conditions, result cardinality and execution cost behind every join.** 🚀

One final reminder: if your JOIN suddenly produces 50,000 rows instead of 500, don't immediately blame PostgreSQL. 😂 Check your relationship cardinality and join conditions first. 🕵️‍♂️
