# PostgreSQL L1 — Module 26: SQL Set Operations, UNION, INTERSECT, EXCEPT and Result Composition 🔗

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 25 — SQL Subqueries, Common Table Expressions and Query Composition  
> **Next Module:** Module 27 — SQL Window Functions and Advanced Analytical Query Engineering

---

# 🎯 1. Mission Briefing — When Two Queries Must Become One

Imagine a university maintains two separate student lists. 🏫

One list contains students registered for a coding competition, and another contains students registered for a technical quiz. 🎓

```text
CODING COMPETITION          TECHNICAL QUIZ

Aman                       Riya
Riya                       Kabir
Arjun                      Aman
Neha                       Ishita
Kabir                      Sara
```

The event coordinator asks five questions:

1. Show every student registered for either event. 📋
2. Show students registered for both events. 🤝
3. Show students registered only for the coding competition. 💻
4. Show students registered only for the technical quiz. 🧩
5. Combine both lists while retaining duplicate registrations. 🔍

Can JOIN solve every one of these requirements?

Not always.

We need a different family of SQL operations: **Set Operations**.

By the end of this module, you will understand how PostgreSQL combines the results of multiple SELECT queries.

---

# 🌉 2. Knowledge Bridge — From Queries to Result Composition

Let's connect this module with our previous learning. 🔗

| Previous module | Concept | Connection |
|---|---|---|
| Module 05 | SQL execution pipeline | How PostgreSQL executes combined queries |
| Module 06 | Relational algebra | Mathematical foundation of set operations |
| Module 21 | SELECT | Producing individual query results |
| Module 23 | JOIN | Combining columns from related tables |
| Module 24 | Aggregation | Producing summarized result sets |
| Module 25 | Subqueries and CTEs | Composing multiple query components |

We already know how to produce one result.

Now we will learn how to combine the results of two or more queries.

```text
       QUERY A                  QUERY B
          |                        |
          v                        v
     RESULT SET A             RESULT SET B
          |                        |
          +-----------+------------+
                      |
                      v
              SET OPERATION
                      |
                      v
                FINAL RESULT
```

---

# 🧠 3. First Understand Set Theory

Before learning SQL syntax, let's understand the mathematics behind it.

A set is a collection of distinct elements.

Imagine:

```text
A = {1, 2, 3, 4}

B = {3, 4, 5, 6}
```

There are three important relationships.

### 3.1 Union — Combine Both Sets

Union combines all distinct elements from both sets.

```text
A = {1, 2, 3, 4}

B = {3, 4, 5, 6}

A ∪ B = {1, 2, 3, 4, 5, 6}
```

Elements appearing in both sets are included only once.

### 3.2 Intersection — Find Common Elements

Intersection returns elements present in both sets.

```text
A = {1, 2, 3, 4}

B = {3, 4, 5, 6}

A ∩ B = {3, 4}
```

Only common elements survive.

### 3.3 Difference — Find Elements Exclusive to One Set

Difference returns elements present in the first set but absent from the second.

```text
A = {1, 2, 3, 4}

B = {3, 4, 5, 6}

A - B = {1, 2}
```

Notice that:

```text
A - B ≠ B - A
```

Because:

```text
A - B = {1, 2}

B - A = {5, 6}
```

**Difference is directional.** 🧭

---

# 🎨 4. Visual Laboratory — The Three Set Operations

Imagine two overlapping circles.

The first circle represents set A.

The second circle represents set B.

```text
              SET A             SET B

           __________       __________
          /          \     /          \
         /            \___/            \
        |              /   \            |
        |             /     \           |
        |            /       \          |
         \          /         \        /
          \________/           \______/
```

Now understand the operations.

| Operation | What it selects |
|---|---|
| Union | Both circles, including overlap |
| Intersection | Only the overlapping region |
| A − B | Only the part belonging to A |
| B − A | Only the part belonging to B |

This is the mathematical foundation of PostgreSQL set operations.

---

# ⚠️ 5. Mathematical Sets vs SQL Result Sets

There is one important difference.

Traditional mathematical sets do not contain duplicate elements.

However, SQL query results normally use **bag semantics**, also called multiset semantics.

A bag can contain repeated values.

For example:

```text
A = {10, 10, 20}

B = {20, 30, 30}
```

The SQL result may preserve duplicates depending on the operation.

PostgreSQL provides:

- UNION
- UNION ALL
- INTERSECT
- INTERSECT ALL
- EXCEPT
- EXCEPT ALL

The ALL versions preserve multiplicity according to their operation-specific rules.

This distinction is extremely important.

---

# 🏗️ 6. Prepare Our Practice Database

We will create two event registration tables. 🎓

Create a schema:

```sql
CREATE SCHEMA IF NOT EXISTS set_operations_lab;
```

Create the coding competition registration table:

```sql
CREATE TABLE set_operations_lab.coding_registrations (
    registration_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT
);
```

Insert records:

```sql
INSERT INTO set_operations_lab.coding_registrations
VALUES
    (1, 'Aman', 'aman@example.com'),
    (2, 'Riya', 'riya@example.com'),
    (3, 'Arjun', 'arjun@example.com'),
    (4, 'Neha', 'neha@example.com'),
    (5, 'Kabir', 'kabir@example.com');
```

Create the technical quiz registration table:

```sql
CREATE TABLE set_operations_lab.quiz_registrations (
    registration_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT
);
```

Insert records:

```sql
INSERT INTO set_operations_lab.quiz_registrations
VALUES
    (1, 'Riya', 'riya@example.com'),
    (2, 'Kabir', 'kabir@example.com'),
    (3, 'Ishita', 'ishita@example.com'),
    (4, 'Sara', 'sara@example.com'),
    (5, 'Aman', 'aman@example.com');
```

Our data looks like this:

**Coding registrations:**

| Student |
|---|
| Aman |
| Riya |
| Arjun |
| Neha |
| Kabir |

**Quiz registrations:**

| Student |
|---|
| Riya |
| Kabir |
| Ishita |
| Sara |
| Aman |

Now let's perform the operations.

---

# 🔗 7. UNION — Combining Results Without Duplicate Rows

UNION combines the results of two or more SELECT statements.

### Syntax

```sql
SELECT column1
FROM table1

UNION

SELECT column1
FROM table2;
```

### Practical Example

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

The result contains:

| student_name |
|---|
| Aman |
| Arjun |
| Ishita |
| Kabir |
| Neha |
| Riya |
| Sara |

The common students appear only once.

Aman is present in both tables, but UNION removes duplicate result rows.

## 7.1 Visualize UNION

```text
CODING LIST              QUIZ LIST
    |                        |
    v                        v
 A, R, Ar, N, K          R, K, I, S, A
    |                        |
    +-----------+------------+
                |
                v
          UNION OPERATION
                |
                v
       A, R, Ar, N, K, I, S
                |
                v
       DUPLICATES REMOVED
                |
                v
          FINAL RESULT
```

### Important

UNION removes duplicate complete result rows.

It does not simply remove duplicate values from every individual column independently.

For example:

```text
Aman, CSE
Aman, IT
```

These are different rows because the second column differs.

Therefore, both rows can remain in the UNION result.

---

# ⚡ 8. UNION ALL — Combining Results While Keeping Duplicates

What if the event coordinator wants every registration record, even if the same student registered for both events?

Use UNION ALL.

### Syntax

```sql
SELECT column1
FROM table1

UNION ALL

SELECT column1
FROM table2;
```

### Example

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION ALL

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

The result contains ten rows.

Aman, Riya and Kabir appear twice because each registered for both events.

## 8.1 Visualize UNION ALL

```text
       CODING REGISTRATIONS
                 |
                 v
          A, R, Ar, N, K
                 |
                 |
                 +--------+
                          |
                          v
                   UNION ALL
                          ^
                          |
                 +--------+
                 |
                 v
           R, K, I, S, A
                 |
                 v
        QUIZ REGISTRATIONS
```

No duplicate elimination is performed.

### UNION vs UNION ALL

| UNION | UNION ALL |
|---|---|
| Combines query results | Combines query results |
| Removes duplicate complete rows | Preserves duplicate rows |
| May require duplicate-elimination work | Avoids that duplicate-elimination requirement |
| Useful for unique combined results | Useful when every occurrence matters |

### Engineering Insight

UNION ALL is often more efficient when duplicate elimination is unnecessary.

However, always choose based on the required result, not merely assumed performance.

---

# 🤝 9. INTERSECT — Finding Common Rows

Now the event coordinator asks:

> Find students registered for both coding and quiz events.

We need the intersection of the two result sets.

### Syntax

```sql
SELECT column1
FROM table1

INTERSECT

SELECT column1
FROM table2;
```

### Example

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

INTERSECT

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

Result:

| student_name |
|---|
| Aman |
| Kabir |
| Riya |

These students appear in both query results.

## 9.1 Visualize INTERSECT

```text
       CODING LIST             QUIZ LIST

       Aman                    Riya
       Riya                    Kabir
       Arjun                   Ishita
       Neha                    Sara
       Kabir                   Aman

               \              /
                \            /
                 \          /
                  \        /
                   \      /
                    \    /
                     \  /
                      \/
                  INTERSECT
                      |
                      v
                 Aman
                 Riya
                 Kabir
```

### Important

INTERSECT removes duplicate complete result rows.

If you want duplicate-aware intersection, use INTERSECT ALL.

---

# 🔢 10. INTERSECT ALL — Common Rows With Multiplicity

INTERSECT ALL preserves the number of common occurrences.

Suppose:

```text
A = {10, 10, 10, 20}

B = {10, 10, 30}
```

Then:

```text
A INTERSECT B = {10}
```

But:

```text
A INTERSECT ALL B = {10, 10}
```

Why?

The number of occurrences in the result is the minimum number of occurrences in either input.

For a row X:

```text
Result multiplicity = MIN(count_A(X), count_B(X))
```

### Example

```sql
SELECT student_name
FROM (
    VALUES
        ('Aman'),
        ('Aman'),
        ('Aman'),
        ('Riya')
) AS a(student_name)

INTERSECT ALL

SELECT student_name
FROM (
    VALUES
        ('Aman'),
        ('Aman'),
        ('Kabir')
) AS b(student_name);
```

The result contains Aman twice.

This is useful when repeated occurrences carry meaning.

---

# 🚫 11. EXCEPT — Finding Rows Present Only in the First Result

Now the event coordinator asks:

> Find students registered for coding but not registered for the quiz.

This is set difference.

### Syntax

```sql
SELECT column1
FROM table1

EXCEPT

SELECT column1
FROM table2;
```

### Example

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

EXCEPT

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

Result:

| student_name |
|---|
| Arjun |
| Neha |

These students appear in the coding list but not in the quiz list.

## 11.1 Direction Matters

Consider:

```sql
A EXCEPT B
```

This means:

> Return rows from A that are not present in B.

Now reverse it:

```sql
B EXCEPT A
```

This means:

> Return rows from B that are not present in A.

The results are different.

```text
CODING ONLY             QUIZ ONLY

Arjun                   Ishita
Neha                    Sara
```

**EXCEPT is directional, just like mathematical set difference.** 🧭

---

# 🔢 12. EXCEPT ALL — Difference With Duplicate Awareness

EXCEPT ALL preserves the remaining multiplicity.

Suppose:

```text
A = {10, 10, 10, 20, 30}

B = {10, 10, 40}
```

Then:

```text
A EXCEPT B = {20, 30}
```

But:

```text
A EXCEPT ALL B = {10, 20, 30}
```

The number of remaining occurrences is:

```text
Result multiplicity = MAX(count_A(X) - count_B(X), 0)
```

### Example

```sql
SELECT value
FROM (
    VALUES
        (10),
        (10),
        (10),
        (20),
        (30)
) AS a(value)

EXCEPT ALL

SELECT value
FROM (
    VALUES
        (10),
        (10),
        (40)
) AS b(value);
```

The result contains:

```text
10
20
30
```

One occurrence of 10 remains because the first input contains three occurrences and the second contains two.

---

# 📊 13. All Six Set Operations at a Glance

This is the most important comparison table of the module. 🧠

| Operation | Mathematical idea | Duplicate behaviour |
|---|---|---|
| UNION | A ∪ B | Removes duplicate rows |
| UNION ALL | Bag union | Preserves all occurrences |
| INTERSECT | A ∩ B | Removes duplicate rows |
| INTERSECT ALL | Multiset intersection | Keeps minimum multiplicity |
| EXCEPT | A − B | Removes duplicate rows |
| EXCEPT ALL | Multiset difference | Subtracts multiplicities |

### Multiplicity Formula

For a row X:

**UNION ALL:**

```text
count_result(X) = count_A(X) + count_B(X)
```

**INTERSECT ALL:**

```text
count_result(X) = MIN(count_A(X), count_B(X))
```

**EXCEPT ALL:**

```text
count_result(X) = MAX(count_A(X) - count_B(X), 0)
```

These formulas are especially useful for understanding duplicate behaviour.

---

# ⚙️ 14. Union Compatibility — A Very Important Rule

Not every two SELECT queries can be combined.

Consider:

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name, email
FROM set_operations_lab.quiz_registrations;
```

This query fails.

Why?

The first SELECT returns one column.

The second SELECT returns two columns.

The result structures do not match.

PostgreSQL requires compatible result structures.

## 14.1 Rules of Union Compatibility

For set operations:

1. Both SELECT statements must return the same number of columns.
2. Corresponding columns must have compatible data types.
3. PostgreSQL must be able to determine compatible output types.
4. Corresponding columns are matched by position, not by column name.

### Example — Correct

```sql
SELECT student_name, email
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name, email
FROM set_operations_lab.quiz_registrations;
```

Both queries return two compatible columns.

### Example — Type Compatibility

```sql
SELECT 100 AS value

UNION

SELECT 200.5 AS value;
```

PostgreSQL can resolve compatible numeric types.

But incompatible types may require explicit casts.

For example:

```sql
SELECT 100::TEXT AS value

UNION

SELECT '200'::TEXT AS value;
```

### Important

Never assume that identical column names are sufficient.

The number, order and data-type compatibility of columns matter.

---

# 🧬 15. Column Names and Result Structure

Consider:

```sql
SELECT student_name AS participant
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name AS quiz_student
FROM set_operations_lab.quiz_registrations;
```

The resulting column name comes from the first SELECT.

In this example, the output column is named:

```text
participant
```

The second query's alias does not replace the output column name.

### Engineering Rule

Use meaningful aliases in the first SELECT when the final result needs a clear column name.

---

# 🧮 16. NULL Values in Set Operations

NULL introduces important behaviour.

First, remember:

```sql
NULL = NULL
```

does not evaluate to TRUE.

It evaluates to UNKNOWN.

However, set operations use duplicate-row comparison semantics that treat NULL values as not distinct from one another for duplicate elimination and set matching.

Consider:

```sql
SELECT NULL::INTEGER AS value

UNION

SELECT NULL::INTEGER AS value;
```

The result contains one NULL row.

Now:

```sql
SELECT NULL::INTEGER AS value

INTERSECT

SELECT NULL::INTEGER AS value;
```

The result also contains one NULL row.

And:

```sql
SELECT NULL::INTEGER AS value

EXCEPT

SELECT NULL::INTEGER AS value;
```

The result is empty.

### Important Distinction

Ordinary equality comparison and set-operation duplicate matching are not the same thing.

Do not apply the simple rule `NULL = NULL` to predict UNION or INTERSECT behaviour.

---

# 🔀 17. ORDER BY With Set Operations

Suppose you want the combined registration list in alphabetical order.

You can write:

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name
FROM set_operations_lab.quiz_registrations

ORDER BY student_name;
```

The ORDER BY applies to the combined result.

It does not independently sort both inputs as a requirement.

### Example With Multiple Columns

```sql
SELECT
    student_name,
    email
FROM set_operations_lab.coding_registrations

UNION

SELECT
    student_name,
    email
FROM set_operations_lab.quiz_registrations

ORDER BY student_name ASC;
```

The final result is ordered by student name.

### Important

Without ORDER BY, SQL does not guarantee a particular result order.

Do not assume UNION automatically returns alphabetical output.

---

# 🧱 18. Combining More Than Two Queries

Set operations can combine multiple SELECT statements.

Example:

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name
FROM set_operations_lab.quiz_registrations

UNION

SELECT student_name
FROM (
    VALUES
        ('Dev'),
        ('Aarav')
) AS extra_students(student_name);
```

This combines three query results.

The final output contains distinct student names.

You can also use UNION ALL:

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION ALL

SELECT student_name
FROM set_operations_lab.quiz_registrations

UNION ALL

SELECT student_name
FROM (
    VALUES
        ('Dev'),
        ('Aarav')
) AS extra_students(student_name);
```

Now repeated names are retained.

---

# 🧠 19. Operator Precedence and Parentheses

Complex set-operation expressions can contain multiple operators.

For example:

```sql
SELECT 1

UNION

SELECT 2

INTERSECT

SELECT 2;
```

In PostgreSQL, INTERSECT has higher precedence than UNION and EXCEPT.

Therefore, INTERSECT is evaluated first.

Conceptually:

```text
1 UNION (2 INTERSECT 2)
```

Result:

```text
1
2
```

Use parentheses when you want to make the intended grouping explicit.

For example:

```sql
(
    SELECT 1
    UNION
    SELECT 2
)
INTERSECT
(
    SELECT 2
    UNION
    SELECT 3
);
```

The result is:

```text
2
```

### Engineering Recommendation

For complex expressions, use parentheses even when you understand the precedence rules.

Readable SQL is easier to review and less likely to contain logical mistakes.

---

# 🔬 20. Set Operations vs JOINs

This is an important conceptual distinction.

### JOIN

JOIN combines columns from related rows.

Example:

```sql
SELECT
    s.student_name,
    d.department_name
FROM set_operations_lab.coding_registrations AS s
JOIN university_departments AS d
    ON s.department_id = d.department_id;
```

The output contains information from both relations.

### UNION

UNION combines rows from compatible query results.

Example:

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

The output combines rows vertically.

### Visual Comparison

```text
JOIN — HORIZONTAL COMBINATION

TABLE A           TABLE B
+--------+        +------------+
| Name   |        | Department |
+--------+        +------------+
| Aman   |        | CSE        |
+--------+        +------------+
      \               /
       \             /
        +-----------+
        | JOIN      |
        +-----------+
              |
              v
       +------------------+
       | Name | Dept      |
       +------------------+
       | Aman | CSE       |
       +------------------+
```

```text
UNION — VERTICAL COMBINATION

QUERY A
+--------+
| Aman   |
| Riya   |
+--------+
     |
     v
   UNION
     ^
     |
+--------+
| Kabir  |
| Neha   |
+--------+
QUERY B
     |
     v
+--------+
| Aman   |
| Riya   |
| Kabir  |
| Neha   |
+--------+
```

### Comparison Table

| JOIN | Set Operations |
|---|---|
| Combines columns | Combines rows |
| Uses relationships and join conditions | Requires compatible result structures |
| Can produce row multiplication | Duplicate handling depends on operator |
| Useful for related-table information | Useful for combining query outputs |
| INNER, LEFT, RIGHT, FULL, CROSS | UNION, INTERSECT, EXCEPT |

**Memory trick:** JOIN connects information sideways; UNION stacks compatible results vertically. 🧠

---

# 🏢 21. Industry Case Study — Data Reconciliation

Imagine an online learning platform.

It maintains separate systems for:

- Web registrations.
- Android registrations.
- iOS registrations.

Management wants a unified user list.

### Requirement 1 — All Registered Users

```sql
SELECT email
FROM web_users

UNION

SELECT email
FROM android_users

UNION

SELECT email
FROM ios_users;
```

This produces a distinct combined email list.

### Requirement 2 — Users Registered on Both Web and Android

```sql
SELECT email
FROM web_users

INTERSECT

SELECT email
FROM android_users;
```

This identifies common users.

### Requirement 3 — Users on Web but Not Android

```sql
SELECT email
FROM web_users

EXCEPT

SELECT email
FROM android_users;
```

This identifies users present only in the web result.

### Requirement 4 — Every Registration Occurrence

```sql
SELECT email
FROM web_users

UNION ALL

SELECT email
FROM android_users

UNION ALL

SELECT email
FROM ios_users;
```

This preserves repeated email occurrences.

### Important Production Considerations

Real identity reconciliation requires more than matching email strings.

Consider:

- Case normalization.
- Leading and trailing spaces.
- NULL email addresses.
- Multiple accounts belonging to one person.
- Verified versus unverified addresses.
- Duplicate registrations.
- Privacy requirements.
- Source-system identifiers.

For example, these may represent the same address:

```text
Aman@example.com
aman@example.com
AMAN@example.com
```

A case-sensitive text comparison may treat them differently.

Normalization should follow the application's identity rules, not an arbitrary assumption.

---

# ⚙️ 22. PostgreSQL Execution — How Are Set Operations Performed?

Now connect the SQL language to the execution engine.

Consider:

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

PostgreSQL must:

1. Execute the input queries.
2. Combine their compatible output rows.
3. Remove duplicate complete rows.
4. Produce the final result.

Depending on the query and available plan choices, PostgreSQL can use techniques such as:

- Hash-based duplicate elimination.
- Sort-based duplicate elimination.
- Append-like combination for UNION ALL.
- Set-operation plan nodes.

### Inspect the Plan

```sql
EXPLAIN
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

For actual execution details:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

Now compare with:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION ALL

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

### What Should You Observe?

Investigate:

- Whether duplicate elimination is required.
- Whether sorting is used.
- Whether hashing is used.
- Actual rows produced.
- Estimated rows.
- Buffer activity.
- Execution time.

Do not assume every UNION uses the same plan.

The planner considers the query, data distribution, statistics and available execution strategies.

Also remember that `EXPLAIN ANALYZE` actually executes the query.

---

# ⚠️ 23. Common Mistakes and Debugging

| Mistake | Correct understanding |
|---|---|
| UNION and UNION ALL are identical | UNION removes duplicate complete rows; UNION ALL preserves occurrences |
| UNION combines columns | UNION combines rows |
| UNION can combine any two SELECT statements | The queries must be union-compatible |
| Column names must match | Corresponding columns are matched by position |
| Column types never matter | Corresponding types must be compatible |
| EXCEPT is symmetric | EXCEPT is directional |
| INTERSECT returns rows from either query | INTERSECT returns common rows |
| NULL never matches NULL | Set operations use not-distinct semantics for row matching |
| UNION guarantees ordering | Only ORDER BY guarantees requested ordering |
| JOIN and UNION do the same thing | JOIN combines related columns; set operations combine compatible result rows |
| UNION ALL always gives better results | It is correct only when duplicates should be retained |
| INTERSECT ALL behaves like INTERSECT | INTERSECT ALL preserves minimum multiplicity |
| EXCEPT ALL removes all matching values | It subtracts occurrence counts |

---

# 🧪 24. Practical Laboratory — Perform All Six Operations

Use the two registration tables created earlier.

### Experiment 1 — UNION

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

Observe how common names appear only once.

### Experiment 2 — UNION ALL

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

UNION ALL

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

Observe the repeated registrations.

### Experiment 3 — INTERSECT

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

INTERSECT

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

Observe the common participants.

### Experiment 4 — INTERSECT ALL

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

INTERSECT ALL

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

Observe duplicate-aware intersection.

### Experiment 5 — EXCEPT

```sql
SELECT student_name
FROM set_operations_lab.coding_registrations

EXCEPT

SELECT student_name
FROM set_operations_lab.quiz_registrations;
```

Observe coding-only participants.

### Experiment 6 — EXCEPT ALL

Create duplicate test data:

```sql
SELECT value
FROM (
    VALUES
        (10),
        (10),
        (10),
        (20),
        (30)
) AS a(value)

EXCEPT ALL

SELECT value
FROM (
    VALUES
        (10),
        (10),
        (40)
) AS b(value);
```

Observe the remaining occurrence of 10.

---

# 🧪 25. Advanced Laboratory — Explore Duplicate Semantics

Create two small test tables:

```sql
CREATE TABLE set_operations_lab.test_a (
    value INTEGER
);

CREATE TABLE set_operations_lab.test_b (
    value INTEGER
);
```

Insert values:

```sql
INSERT INTO set_operations_lab.test_a
VALUES
    (10),
    (10),
    (10),
    (20),
    (30),
    (NULL);
```

```sql
INSERT INTO set_operations_lab.test_b
VALUES
    (10),
    (10),
    (40),
    (NULL);
```

Now run:

```sql
SELECT value
FROM set_operations_lab.test_a

UNION

SELECT value
FROM set_operations_lab.test_b;
```

Then:

```sql
SELECT value
FROM set_operations_lab.test_a

UNION ALL

SELECT value
FROM set_operations_lab.test_b;
```

Then:

```sql
SELECT value
FROM set_operations_lab.test_a

INTERSECT ALL

SELECT value
FROM set_operations_lab.test_b;
```

Finally:

```sql
SELECT value
FROM set_operations_lab.test_a

EXCEPT ALL

SELECT value
FROM set_operations_lab.test_b;
```

Write down the number of occurrences of each value in every result.

**Your objective is to understand the multiplicity rules rather than memorize the output.** 🧠

---

# 🎓 26. AKTU Semester Examination Preparation

## Important Definitions

**1. Set Operation**

An operation that combines or compares the results of two or more compatible SELECT queries.

**2. UNION**

Combines result sets and removes duplicate complete rows.

**3. UNION ALL**

Combines result sets while retaining duplicate rows.

**4. INTERSECT**

Returns rows common to both result sets.

**5. INTERSECT ALL**

Returns common rows while preserving minimum occurrence counts.

**6. EXCEPT**

Returns rows from the first result set that are absent from the second.

**7. EXCEPT ALL**

Returns the remaining occurrences after subtracting matching multiplicities.

**8. Union Compatibility**

The requirement that queries involved in set operations return compatible numbers and types of columns.

## Important Examination Questions

1. Explain set operations in SQL.
2. Explain UNION with an example.
3. Differentiate UNION and UNION ALL.
4. Explain INTERSECT with an example.
5. Explain EXCEPT with an example.
6. Differentiate INTERSECT and INTERSECT ALL.
7. Differentiate EXCEPT and EXCEPT ALL.
8. What is union compatibility?
9. Explain NULL handling in set operations.
10. Differentiate JOIN and UNION.
11. Explain duplicate elimination in UNION.
12. Explain ORDER BY with set operations.
13. Explain the mathematical foundation of UNION, INTERSECTION and DIFFERENCE.
14. Explain set operations with suitable SQL queries.

## Diagram Practice

Draw and explain:

- Union Venn diagram.
- Intersection Venn diagram.
- Difference Venn diagram.
- UNION vs UNION ALL.
- INTERSECT vs INTERSECT ALL.
- EXCEPT vs EXCEPT ALL.
- JOIN vs UNION.
- Set-operation query execution flow.

---

# 🧠 27. GATE Preparation — Conceptual Questions

### Question 1

Suppose:

```text
A = {1, 2, 2, 3}

B = {2, 3, 3, 4}
```

How many rows are produced by UNION?

**Answer:** 4 distinct values — 1, 2, 3 and 4.

### Question 2

How many rows are produced by UNION ALL?

**Answer:** 8 rows.

### Question 3

What does A INTERSECT B return?

**Answer:** The distinct common values 2 and 3.

### Question 4

What does A INTERSECT ALL B return?

**Answer:** Two occurrences of 2 and one occurrence of 3.

### Question 5

What does A EXCEPT B return?

**Answer:** The value 1.

### Question 6

What does A EXCEPT ALL B return?

**Answer:** One occurrence of 1 and one occurrence of 2.

### Question 7

Is A EXCEPT B always equal to B EXCEPT A?

**Answer:** No, because EXCEPT is directional.

### Question 8

Can UNION combine queries with different numbers of columns?

**Answer:** No.

### Question 9

Are column aliases required to be identical in both queries?

**Answer:** No, because corresponding columns are matched by position.

### Question 10

Does UNION guarantee sorted output?

**Answer:** No, an explicit ORDER BY is required.

---

# 🏢 28. Independent Engineering Challenges

Do not copy the queries immediately.

Understand the requirement, choose the correct operation and then implement it.

### Challenge A — Unified Student Directory

Combine students from three event tables.

Return every student only once.

Use UNION.

### Challenge B — Registration Audit

Combine all registration occurrences without removing duplicates.

Use UNION ALL.

### Challenge C — Multi-Event Participants

Find students who registered for both coding and quiz events.

Use INTERSECT.

### Challenge D — Coding-Only Participants

Find students registered for coding but not the quiz.

Use EXCEPT.

### Challenge E — Quiz-Only Participants

Reverse the previous query.

Use EXCEPT with the input queries reversed.

### Challenge F — Duplicate-Aware Reconciliation

Create sample datasets with repeated values.

Use INTERSECT ALL and EXCEPT ALL.

Explain the multiplicity formulas.

### Challenge G — NULL Experiment

Insert NULL values into both test tables.

Investigate how all six operations handle them.

### Challenge H — Multi-Column Set Operation

Combine:

```text
student_name, email
```

from two event tables.

Investigate what happens when one email differs but the student name is identical.

### Challenge I — Type Compatibility

Create queries returning INTEGER and NUMERIC values.

Observe type resolution.

Then experiment with explicitly casting values to TEXT.

### Challenge J — Production Reconciliation

Design a query that combines web, Android and iOS registration data.

Document how duplicate accounts and inconsistent email capitalization should be handled.

### Challenge K — Query Review

Investigate this query:

```sql
SELECT student_name
FROM coding_registrations

UNION ALL

SELECT student_name
FROM quiz_registrations;
```

The business requirement says every student must appear exactly once.

Identify the logical error and correct it.

---

# 🏆 29. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Set theory | Explain union, intersection and difference |
| UNION | Combine distinct rows |
| UNION ALL | Preserve duplicate occurrences |
| INTERSECT | Find common rows |
| INTERSECT ALL | Calculate minimum multiplicity |
| EXCEPT | Find first-query-only rows |
| EXCEPT ALL | Subtract occurrence counts |
| Union compatibility | Validate result structures |
| Data-type compatibility | Resolve incompatible types correctly |
| NULL semantics | Explain set matching with NULL |
| ORDER BY | Sort combined output |
| Operator precedence | Interpret complex set expressions |
| JOIN comparison | Choose the correct combination method |
| Execution planning | Inspect set-operation plans |
| Industry application | Build a data reconciliation query |

**Mastery requirement:** You should be able to select the correct set operation for a business requirement, predict duplicate behaviour and implement a correct PostgreSQL query. 🚀

---

# 🔗 30. Knowledge Bridge — What Comes Next?

We can now retrieve, filter, join, aggregate, nest and combine query results.

But modern applications need another powerful capability.

Imagine an e-commerce platform.

Management wants to know:

- Rank every customer's orders.
- Find each employee's salary rank within their department.
- Calculate running monthly revenue.
- Compare every student's marks with the previous student's marks.
- Calculate a moving average.
- Find the top three products in every category.

Can ordinary GROUP BY solve every requirement?

No.

GROUP BY combines rows into groups and produces summarized output.

But sometimes we want to calculate information across related rows **without losing the original individual rows**.

This is where window functions become essential.

## Next Module 27 — SQL Window Functions and Advanced Analytical Query Engineering

We will learn:

1. What window functions are.
2. Aggregate functions as window functions.
3. OVER clause.
4. PARTITION BY.
5. ORDER BY inside OVER.
6. Window frames.
7. ROW_NUMBER.
8. RANK.
9. DENSE_RANK.
10. LAG and LEAD.
11. FIRST_VALUE and LAST_VALUE.
12. Running totals.
13. Moving averages.
14. Ranking within groups.
15. Window functions vs GROUP BY.
16. Real-world analytical queries.
17. PostgreSQL execution and performance considerations.

---

# ❤️ Final Thought — Think in Sets, Not Just Tables

A database engineer does not merely ask:

> Which table contains my data?

They also ask:

> How are the results of different queries related? 🔍

UNION helps collect results.

INTERSECT discovers common records.

EXCEPT identifies differences.

The ALL variants preserve important duplicate information.

And JOIN remains the tool for combining related columns.

**Once you understand the difference between combining rows and combining columns, SQL starts feeling much more logical.** 🧠

Remember this little engineering mantra:

**JOIN connects information. UNION stacks information. INTERSECT finds common information. EXCEPT finds differences.** 🚀
