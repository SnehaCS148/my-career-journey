# 🐘 PostgreSQL L1 — Module 06
# Relational Algebra, Query Equivalence, Logical Optimisation and Query Transformation

> 🎯 **Mission:** Understand the mathematical foundation of relational queries, learn how equivalent queries can be transformed, and discover how logical optimisation helps PostgreSQL reduce unnecessary database work.

> 🧠 **Our engineering rule:** Before asking whether a query is fast, first understand what the query means and which transformations preserve its meaning.

---

# 🚀 1. Module Overview — Can We Solve the Same Problem More Intelligently?

Imagine a university database containing 100,000 student records. 🎓

You want to find the names of students from Lucknow who are older than 20.

One possible approach is:

1. Retrieve all 100,000 student records.
2. Send all records to the application.
3. Check each student's city.
4. Check each student's age.
5. Keep only matching students.
6. Display their names.

Sounds unnecessarily exhausting, right? 😭

A database should not have to carry an entire library when you only need one page. 📚

Instead, the database can perform filtering and projection close to where the data lives.

Consider:

```sql
SELECT full_name
FROM academic.students
WHERE city = 'Lucknow'
  AND age > 20;
```

This query communicates the required result directly to PostgreSQL.

But there is another interesting question:

**Could PostgreSQL internally rearrange the operations to reduce unnecessary work while preserving the result?** 🤔

Yes, under appropriate conditions.

That is the central idea behind logical query optimisation.

## 🗺️ Our learning route

```text
          RELATIONAL QUERY OPTIMISATION
                       |
          +------------+------------+
          |            |            |
          v            v            v
     MATHEMATICS    QUERY LOGIC   ENGINEERING
          |            |            |
          v            v            v
    Relational     Equivalence   Transformation
    Algebra        Rules         Strategies
          |            |            |
          +------------+------------+
                       |
                       v
               LOGICAL OPTIMISATION
                       |
          +------------+------------+
          |            |            |
          v            v            v
      Selection    Projection     Join
      Pushdown      Pushdown     Reordering
          |            |            |
          +------------+------------+
                       |
                       v
                PHYSICAL PLANNING
                       |
                       v
                 QUERY EXECUTION
```

By the end, you should be able to understand why a database optimiser might prefer one logically equivalent representation over another. 🧠

---

# 🧩 2. Knowledge Bridge — What Have We Already Learned?

Let's connect this module with our previous PostgreSQL lessons. 🔗

| Module | Previous learning | Connection to this module |
|---|---|---|
| 01 | Relational database foundations | Tables and relations form the basis of relational operations. |
| 02 | Functional dependencies and normalisation | Database structure influences query relationships. |
| 03 | Data types and NULL semantics | Expressions and transformations must preserve type and NULL behaviour. |
| 04 | PostgreSQL architecture | Queries travel from clients to the server. |
| 05 | Query execution pipeline | PostgreSQL parses, analyses, rewrites, plans and executes queries. |
| 06 | Relational algebra and optimisation | We study how query operations can be transformed safely. |

### 🎬 Our example database

Throughout this module, we will use two university tables.

**Students**

| student_id | full_name | city | age |
|---:|---|---|---:|
| 101 | Aman | Lucknow | 20 |
| 102 | Riya | Delhi | 21 |
| 103 | Arjun | Lucknow | 19 |
| 104 | Neha | Mumbai | 22 |
| 105 | Kabir | Lucknow | 23 |

**Enrollments**

| enrollment_id | student_id | course |
|---:|---:|---|
| 1 | 101 | DBMS |
| 2 | 101 | DSA |
| 3 | 102 | DBMS |
| 4 | 103 | OS |
| 5 | 105 | DBMS |

Our database contains:

```text
                 UNIVERSITY DATABASE
                         |
                 +-------+-------+
                 |               |
                 v               v
              STUDENTS       ENROLLMENTS
                 |               |
                 |               |
             student_id <------ student_id
```

The `student_id` connects a student with their enrolment records.

We will use this relationship to understand relational algebra and joins. 🧠

---

# 🧠 3. What Is Relational Algebra?

Relational algebra is a formal mathematical system used to express operations on relations.

In simpler words:

**It is a mathematical language for describing how information should be retrieved and transformed from relational tables.** 📊

Think of it as a mathematical toolkit.

Just as mathematics provides addition, subtraction, multiplication and division, relational algebra provides operations for working with relations.

Some important operations include:

- Selection.
- Projection.
- Union.
- Set difference.
- Cartesian product.
- Rename.
- Join.
- Intersection, which can be derived from other operations.

## 3.1 What is a relation?

In relational database theory, a relation is a set of tuples defined over attributes.

A table is the familiar practical representation of a relation.

For example:

**STUDENTS**

| student_id | full_name | age |
|---:|---|---:|
| 101 | Aman | 20 |
| 102 | Riya | 21 |
| 103 | Arjun | 19 |

Here:

- Relation: `STUDENTS`.
- Attributes: `student_id`, `full_name`, `age`.
- Tuples: Individual student records.
- Degree: Number of attributes.
- Cardinality: Number of tuples.

For this example:

\[
Degree = 3
\]

\[
Cardinality = 3
\]

### ⚠️ Important distinction

Classical relational algebra uses set semantics.

A mathematical set does not contain duplicate elements.

SQL, however, commonly uses bag or multiset semantics, meaning duplicate rows can exist in query results unless operations such as `DISTINCT` remove them.

We will repeatedly discuss this distinction because it matters when translating mathematical transformations into SQL.

---

# 🧰 4. The Relational Algebra Toolkit

Let's meet the fundamental operations one by one. 🛠️

## 4.1 Selection — Choose Rows

Selection retrieves tuples that satisfy a specified condition.

Symbol:

\[
\sigma
\]

Read it as:

**Sigma selects rows.**

Imagine a classroom containing 100 students.

You want only students whose age is greater than 20.

Selection performs that filtering operation.

### Example relation

STUDENTS:

| student_id | full_name | age |
|---:|---|---:|
| 101 | Aman | 20 |
| 102 | Riya | 21 |
| 103 | Arjun | 19 |
| 104 | Neha | 22 |

Relational algebra:

\[
\sigma_{age > 20}(STUDENTS)
\]

Result:

| student_id | full_name | age |
|---:|---|---:|
| 102 | Riya | 21 |
| 104 | Neha | 22 |

Only rows satisfying the condition remain.

### SQL equivalent

```sql
SELECT *
FROM academic.students
WHERE age > 20;
```

### Visual memory trick

```text
       ORIGINAL TABLE
              |
       +------+------+
       |      |      |
       v      v      v
      Row 1  Row 2  Row 3
       |      |      |
       v      v      v
      Check  Check  Check
       |      |      |
       v      v      v
     Reject  Keep   Reject
              |
              v
         FILTERED TABLE
```

Selection filters rows, not columns. 🎯

---

## 4.2 Projection — Choose Columns

Projection retrieves specified attributes from a relation.

Symbol:

\[
\pi
\]

Read it as:

**Pi picks columns.**

Suppose we only need student names.

Original relation:

| student_id | full_name | city | age |
|---:|---|---|---:|
| 101 | Aman | Lucknow | 20 |
| 102 | Riya | Delhi | 21 |
| 103 | Arjun | Lucknow | 19 |

Relational algebra:

\[
\pi_{full\_name}(STUDENTS)
\]

Result:

| full_name |
|---|
| Aman |
| Riya |
| Arjun |

### SQL equivalent

```sql
SELECT full_name
FROM academic.students;
```

### Important mathematical property

Classical relational algebra projection removes duplicate tuples.

SQL does not remove duplicates by default.

For example:

```sql
SELECT city
FROM academic.students;
```

If three students belong to Lucknow, the result can contain Lucknow three times.

To request duplicate elimination:

```sql
SELECT DISTINCT city
FROM academic.students;
```

This corresponds more closely to classical relational projection.

### Visual memory trick

```text
       ORIGINAL TABLE
              |
              v
    +---------------------+
    | ID | NAME | CITY    |
    +---------------------+
              |
              v
        SELECT NAME
              |
              v
       +-------------+
       | NAME        |
       +-------------+
       | Aman        |
       | Riya        |
       | Arjun       |
       +-------------+
```

Projection selects columns. 🎯

### Selection vs Projection

| Operation | Symbol | Works on |
|---|---|---|
| Selection | \(\sigma\) | Rows |
| Projection | \(\pi\) | Columns |

**Memory trick:** Sigma filters students; Pi picks properties. 😎

---

# 🔄 5. Set Operations

Relational algebra also supports operations based on mathematical set theory.

Let's understand them.

## 5.1 Union

Union combines tuples from two compatible relations.

Symbol:

\[
\cup
\]

Suppose:

**DBMS_STUDENTS**

| student_id |
|---:|
| 101 |
| 102 |

**OS_STUDENTS**

| student_id |
|---:|
| 102 |
| 103 |

Union:

\[
DBMS\_STUDENTS \cup OS\_STUDENTS
\]

Result:

| student_id |
|---:|
| 101 |
| 102 |
| 103 |

Notice that 102 appears only once under set semantics.

### SQL equivalent

```sql
SELECT student_id
FROM academic.dbms_students

UNION

SELECT student_id
FROM academic.os_students;
```

`UNION` removes duplicate result rows.

To preserve duplicates, SQL provides:

```sql
UNION ALL
```

## 5.2 Set Difference

Set difference retrieves tuples present in one relation but absent from another.

Symbol:

\[
-
\]

Example:

\[
DBMS\_STUDENTS - OS\_STUDENTS
\]

Result:

| student_id |
|---:|
| 101 |

Student 101 belongs to the first relation but not the second.

### SQL equivalent

```sql
SELECT student_id
FROM academic.dbms_students

EXCEPT

SELECT student_id
FROM academic.os_students;
```

## 5.3 Intersection

Intersection retrieves tuples present in both relations.

Symbol:

\[
\cap
\]

Example:

\[
DBMS\_STUDENTS \cap OS\_STUDENTS
\]

Result:

| student_id |
|---:|
| 102 |

### SQL equivalent

```sql
SELECT student_id
FROM academic.dbms_students

INTERSECT

SELECT student_id
FROM academic.os_students;
```

## 5.4 Union compatibility

For classical relational union, difference and intersection, relations must be union-compatible.

This generally means:

1. They have the same number of attributes.
2. Corresponding attributes have compatible domains or types.

For example:

```text
Relation A: (student_id, name)
Relation B: (student_id, name)
```

These are structurally compatible if corresponding attributes have compatible types.

But:

```text
Relation A: (student_id, name)
Relation B: (student_id, name, age)
```

These relations are not union-compatible.

### SQL type compatibility

SQL also requires corresponding output columns in set operations to have compatible types.

PostgreSQL may resolve compatible types according to its type-resolution rules.

---

# 🧩 6. Cartesian Product

Cartesian product combines every tuple from one relation with every tuple from another relation.

Symbol:

\[
\times
\]

Suppose:

**STUDENTS**

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Riya |

**COURSES**

| course_id | course |
|---:|---|
| 1 | DBMS |
| 2 | OS |

Cartesian product:

\[
STUDENTS \times COURSES
\]

Result:

| student_id | name | course_id | course |
|---:|---|---:|---|
| 101 | Aman | 1 | DBMS |
| 101 | Aman | 2 | OS |
| 102 | Riya | 1 | DBMS |
| 102 | Riya | 2 | OS |

Every student is paired with every course.

## 6.1 How many rows will be produced?

If relation A contains \(m\) tuples and relation B contains \(n\) tuples:

\[
|A \times B| = |A| \times |B|
\]

Example:

\[
m = 100
\]

\[
n = 50
\]

Therefore:

\[
|A \times B| = 100 \times 50 = 5000
\]

The result contains 5,000 tuples under classical set-style relation assumptions for these distinct input tuples.

### SQL equivalent

```sql
SELECT *
FROM academic.students
CROSS JOIN academic.courses;
```

### ⚠️ Engineering warning

A Cartesian product can create enormous intermediate results.

For example:

\[
100000 \times 50000
\]

\[
= 5,000,000,000
\]

Five billion combinations! 😭

Do not accidentally create a Cartesian product when you intended to join tables using a relationship.

---

# ✏️ 7. Rename Operation

Sometimes we need to rename a relation or its attributes in relational algebra.

Symbol:

\[
\rho
\]

Suppose the relation is named:

\[
STUDENTS
\]

We want to rename it as:

\[
S
\]

Then:

\[
\rho_S(STUDENTS)
\]

This gives the relation a new name in the expression.

We can also rename attributes.

Conceptually:

\[
\rho_{S(id,name,age)}(STUDENTS)
\]

This represents the relation under the name `S` with the specified attribute names.

### SQL equivalent

SQL provides aliases:

```sql
SELECT
    s.student_id,
    s.full_name
FROM academic.students AS s;
```

The alias `s` is used as a shorter reference to the relation.

### Why is rename useful?

It becomes especially useful when:

- Joining a relation with itself.
- Writing complex relational algebra expressions.
- Avoiding ambiguous attribute names.
- Simplifying long expressions.

---

# 🔗 8. Join Operations

Joins are among the most important operations in relational databases. 🔥

Imagine we have:

**STUDENTS**

| student_id | full_name |
|---:|---|
| 101 | Aman |
| 102 | Riya |
| 103 | Arjun |

**ENROLLMENTS**

| enrollment_id | student_id | course |
|---:|---:|---|
| 1 | 101 | DBMS |
| 2 | 101 | DSA |
| 3 | 102 | OS |

We want to retrieve each student's enrolled courses.

We need to connect the tables through `student_id`.

## 8.1 Theta Join

A theta join combines tuples that satisfy a specified comparison condition.

Symbol:

\[
\bowtie_{\theta}
\]

Example:

\[
STUDENTS
\bowtie_{STUDENTS.student\_id = ENROLLMENTS.student\_id}
ENROLLMENTS
\]

Result:

| student_id | full_name | enrollment_id | course |
|---:|---|---:|---|
| 101 | Aman | 1 | DBMS |
| 101 | Aman | 2 | DSA |
| 102 | Riya | 3 | OS |

### SQL equivalent

```sql
SELECT
    s.student_id,
    s.full_name,
    e.course
FROM academic.students AS s
JOIN academic.enrollments AS e
    ON s.student_id = e.student_id;
```

## 8.2 Equi Join

An equi join is a theta join that uses equality as its comparison condition.

Example:

\[
STUDENTS
\bowtie_{STUDENTS.student\_id = ENROLLMENTS.student\_id}
ENROLLMENTS
\]

The condition is equality, so this is an equi join.

## 8.3 Natural Join

A natural join automatically matches attributes with the same name and compatible types.

For example, if both relations contain `student_id`:

\[
STUDENTS \bowtie ENROLLMENTS
\]

The common attribute is used for matching, and the duplicate join column is represented once in the natural-join result.

### SQL equivalent

```sql
SELECT *
FROM academic.students
NATURAL JOIN academic.enrollments;
```

### ⚠️ Industry warning

Natural joins can be risky in production code.

If someone later adds another same-named column to both tables, the natural join may silently use an additional matching condition.

Explicit joins are usually easier to review and maintain.

Prefer:

```sql
SELECT *
FROM academic.students AS s
JOIN academic.enrollments AS e
    ON s.student_id = e.student_id;
```

## 8.4 Inner Join

An inner join returns matching rows according to its join condition.

Example:

```sql
SELECT
    s.full_name,
    e.course
FROM academic.students AS s
INNER JOIN academic.enrollments AS e
    ON s.student_id = e.student_id;
```

Students without matching enrolments are excluded.

## 8.5 Outer Joins

Outer joins preserve certain unmatched rows.

Three important forms:

- Left outer join.
- Right outer join.
- Full outer join.

### Left Join

```sql
SELECT
    s.full_name,
    e.course
FROM academic.students AS s
LEFT JOIN academic.enrollments AS e
    ON s.student_id = e.student_id;
```

All students appear, including those without enrolments.

Missing enrolment information appears as NULL.

### Right Join

```sql
SELECT
    s.full_name,
    e.course
FROM academic.students AS s
RIGHT JOIN academic.enrollments AS e
    ON s.student_id = e.student_id;
```

All enrolment rows are preserved.

### Full Join

```sql
SELECT
    s.full_name,
    e.course
FROM academic.students AS s
FULL OUTER JOIN academic.enrollments AS e
    ON s.student_id = e.student_id;
```

Rows from both sides are preserved, with NULL values where no matching row exists.

### Join comparison

| Join | What is preserved? |
|---|---|
| Inner Join | Matching rows |
| Left Join | All left-side rows |
| Right Join | All right-side rows |
| Full Join | All rows from both sides |

### 🧠 Remember

A join combines information from related relations.

It is not simply a way to place two tables next to each other.

The join condition defines which tuples are related.

---

# 🧮 9. Relational Algebra Expression Trees

Now let's learn how complex relational algebra expressions can be visualised.

Suppose we need student names from Lucknow.

Relational algebra:

\[
\pi_{full\_name}
\left(
\sigma_{city='Lucknow'}(STUDENTS)
\right)
\]

This expression contains two operations:

1. Selection.
2. Projection.

The selection happens conceptually before projection in this expression.

## Expression tree

```text
             PROJECTION
              π name
                |
                v
             SELECTION
           σ city=Lucknow
                |
                v
              STUDENTS
```

The tree represents the logical operations required to produce the result.

### Why are expression trees useful?

They help us:

- Understand complex queries.
- Identify operation dependencies.
- Visualise transformations.
- Compare equivalent expressions.
- Reason about optimisation.

A query optimiser can transform a logical representation while preserving the required result.

---

# 🔥 10. Query Equivalence — The Most Important Idea

Let's say we have two different expressions.

Expression A:

\[
\sigma_{age>20}
\left(
\sigma_{city='Lucknow'}(STUDENTS)
\right)
\]

Expression B:

\[
\sigma_{city='Lucknow' \land age>20}
(STUDENTS)
\]

Both expressions select students who:

- Live in Lucknow.
- Are older than 20.

Under classical relational algebra and the stated conditions, both expressions produce the same relation.

Therefore, they are equivalent.

## 10.1 What is query equivalence?

Two relational expressions are equivalent if they produce the same result for every valid database instance under the applicable semantics.

In simple language:

**Different ways of asking the same mathematical question can produce the same answer.**

That gives an optimiser freedom to choose a representation that may be cheaper to execute.

## 10.2 Why does equivalence matter?

Imagine two routes to your college.

Route A:

```text
Home → Market → College
```

Route B:

```text
Home → Main Road → College
```

Both reach the same destination.

But one may be faster depending on traffic.

Similarly, two equivalent query expressions can have different execution costs.

The optimiser tries to identify a good strategy without changing the required result.

### ⚠️ Critical distinction

Logical equivalence does not guarantee equal performance.

And a transformation that looks mathematically reasonable is not automatically valid for every SQL query.

SQL has NULL semantics, duplicate rows, ordering rules, outer joins, and other behaviours that must be respected.

---

# 📐 11. Fundamental Relational Algebra Equivalence Rules

Let's explore important transformation rules.

These rules are useful for understanding logical query optimisation.

## Rule 1 — Cascading Selection

Two selection operations can be combined into one selection using AND.

\[
\sigma_{A}
\left(
\sigma_{B}(R)
\right)
=
\sigma_{A \land B}(R)
\]

Example:

\[
\sigma_{age>20}
\left(
\sigma_{city='Lucknow'}(STUDENTS)
\right)
\]

Equivalent to:

\[
\sigma_{age>20 \land city='Lucknow'}(STUDENTS)
\]

SQL:

```sql
SELECT *
FROM academic.students
WHERE age > 20
  AND city = 'Lucknow';
```

## Rule 2 — Commutative Selection

The order of independent selection conditions can be changed.

\[
\sigma_A(\sigma_B(R))
=
\sigma_B(\sigma_A(R))
\]

Example:

\[
\sigma_{age>20}
\left(
\sigma_{city='Lucknow'}(STUDENTS)
\right)
\]

Equivalent to:

\[
\sigma_{city='Lucknow'}
\left(
\sigma_{age>20}(STUDENTS)
\right)
\]

Both conditions must be applied.

Under classical relational algebra, the result is the same.

## Rule 3 — Cascading Projection

Successive projections can be simplified.

\[
\pi_A(\pi_{A \cup B}(R))
=
\pi_A(R)
\]

This assumes the inner projection retains every attribute required by the outer projection.

Example:

\[
\pi_{name}
\left(
\pi_{name,age}(STUDENTS)
\right)
=
\pi_{name}(STUDENTS)
\]

The outer operation needs only `name`.

The intermediate `age` attribute is unnecessary.

## Rule 4 — Commutativity of Union

\[
R \cup S = S \cup R
\]

The order of the two relations does not affect the mathematical union.

## Rule 5 — Commutativity of Intersection

\[
R \cap S = S \cap R
\]

The order does not affect the intersection.

## Rule 6 — Commutativity of Cartesian Product

\[
R \times S \cong S \times R
\]

The results are equivalent up to the ordering and naming of attributes.

The exact attribute order may differ.

## Rule 7 — Join Commutativity

For suitable inner-join conditions:

\[
R \bowtie S
=
S \bowtie R
\]

The relations can be logically exchanged.

The resulting attribute ordering may differ.

## Rule 8 — Join Associativity

For suitable inner joins:

\[
(R \bowtie S) \bowtie T
=
R \bowtie (S \bowtie T)
\]

This means the logical grouping of joins can be changed without changing the result under the relevant conditions.

## Rule 9 — Selection Pushdown Through Cartesian Product

A selection involving only attributes from relation R can be pushed into R.

\[
\sigma_A(R \times S)
=
\sigma_A(R) \times S
\]

Here, condition A must reference only attributes from R.

This can reduce the size of an intermediate result.

## Rule 10 — Selection Pushdown Through Join

For an inner join, a selection condition that references only attributes of one input can generally be pushed to that input.

\[
\sigma_A(R \bowtie S)
=
\sigma_A(R) \bowtie S
\]

Here, condition A references only attributes of R, and the transformation is assumed to preserve the applicable join semantics.

### ⚠️ Remember

These equations describe classical relational algebra or suitable relational operators.

When translating them into SQL, check duplicate semantics, NULL behaviour, outer joins, expressions, and other query features.

---

# 🎯 12. Selection Pushdown — Filter Earlier, Work Less

Now we reach one of the most useful optimisation concepts.

Selection pushdown means moving a filter closer to the relation from which its attributes originate.

Imagine a database with one million student records.

We need students from Lucknow.

### Original logical expression

\[
\sigma_{city='Lucknow'}
(STUDENTS \bowtie ENROLLMENTS)
\]

Conceptually:

1. Join students with enrolments.
2. Filter the joined result.

### Transformed expression

\[
\sigma_{city='Lucknow'}(STUDENTS)
\bowtie ENROLLMENTS
\]

Conceptually:

1. Filter students.
2. Join only the filtered student relation with enrolments.

### Visual comparison

**Before pushdown**

```text
         STUDENTS
              |
              |
              +--------+
                       |
                       v
                  INNER JOIN
                       ^
                       |
                 ENROLLMENTS
                       |
                       v
               FILTER city=Lucknow
                       |
                       v
                  FINAL RESULT
```

**After pushdown**

```text
         STUDENTS
              |
              v
       FILTER Lucknow
              |
              v
       FILTERED STUDENTS
              |
              +--------+
                       |
                       v
                  INNER JOIN
                       ^
                       |
                 ENROLLMENTS
                       |
                       v
                  FINAL RESULT
```

### Why can this help?

Suppose:

- Original students: 1,000,000.
- Students from Lucknow: 100,000.
- Enrolments: 2,000,000.

Filtering first can reduce the number of student rows entering the join.

This may reduce intermediate work.

### Important

These numbers are illustrative.

Actual performance depends on data distribution, indexes, statistics, join strategy, and the cost of applying the filter.

### SQL example

```sql
SELECT
    s.full_name,
    e.course
FROM academic.students AS s
JOIN academic.enrollments AS e
    ON s.student_id = e.student_id
WHERE s.city = 'Lucknow';
```

PostgreSQL can consider plans that apply the city condition while accessing the student relation.

You do not necessarily need to manually rewrite the query to obtain that plan.

---

# 🎯 13. Projection Pushdown — Carry Only What You Need

Projection pushdown means reducing the attributes carried through intermediate operations.

Suppose a student table contains:

```text
student_id
full_name
email
phone
address
age
city
admission_year
guardian_name
```

But our query only needs:

- `student_id`.
- `full_name`.
- `city`.

Why carry every other attribute through a complex query if they are unnecessary?

### Before projection pushdown

```text
STUDENTS
   |
   v
Carry all 9 columns
   |
   v
JOIN
   |
   v
FILTER
   |
   v
SELECT only full_name
```

### After projection pushdown

```text
STUDENTS
   |
   v
Keep student_id,
full_name, city
   |
   v
JOIN
   |
   v
FILTER
   |
   v
RETURN full_name
```

### Mathematical idea

Suppose we need attributes A and B from relation R.

\[
\pi_{A,B}(R)
\]

The query does not need unrelated attributes to produce the final result.

However, if a column is required for a join condition, filter, grouping operation, or later expression, it must remain available until that operation has been performed.

### SQL example

```sql
SELECT
    s.full_name,
    e.course
FROM academic.students AS s
JOIN academic.enrollments AS e
    ON s.student_id = e.student_id;
```

PostgreSQL can often avoid carrying unnecessary columns through parts of the plan.

### ⚠️ Important

Projection pushdown is not simply deleting columns wherever possible.

The optimiser must preserve every attribute needed by subsequent operations.

---

# 🔀 14. Join Reordering — Does the Order of Joins Matter?

Suppose we have three relations:

```text
STUDENTS
ENROLLMENTS
COURSES
```

We want student names and course titles.

A query might be:

```sql
SELECT
    s.full_name,
    c.course_name
FROM academic.students AS s
JOIN academic.enrollments AS e
    ON s.student_id = e.student_id
JOIN academic.courses AS c
    ON e.course_id = c.course_id;
```

There are multiple ways to group the joins.

### Plan A

\[
(STUDENTS \bowtie ENROLLMENTS)
\bowtie COURSES
\]

### Plan B

\[
STUDENTS
\bowtie
(ENROLLMENTS \bowtie COURSES)
\]

For suitable inner joins, these can produce equivalent results.

But the amount of intermediate data can differ.

## 14.1 A numerical illustration

Suppose:

| Relation | Number of rows |
|---|---:|
| Students | 100,000 |
| Enrollments | 500,000 |
| Courses | 100 |

Imagine that the join between enrolments and courses produces a manageable intermediate result, while another join ordering produces a much larger intermediate result.

The optimiser can evaluate different join orders and choose an estimated low-cost plan.

These row counts are illustrative, not a measured prediction.

## 14.2 Join-order visualisation

```text
             THREE RELATIONS
             /      |      \
            v       v       v
        STUDENTS ENROLLMENTS COURSES
            \       /          |
             \     /           |
              v   v            |
            JOIN A             |
               |               |
               +-------+-------+
                       |
                       v
                  FINAL JOIN
                       |
                       v
                     RESULT
```

An alternative:

```text
        ENROLLMENTS
              |
              +--------- COURSES
              |
              v
           JOIN B
              |
              +--------- STUDENTS
              |
              v
           FINAL JOIN
              |
              v
            RESULT
```

These are logical groupings.

The physical plan may use nested loops, hash joins, merge joins, and other operations.

## 14.3 Why does join ordering matter?

A poor join order can create large intermediate results.

Large intermediate results can increase:

- Memory usage.
- CPU work.
- Data movement.
- Temporary-file activity.
- Execution time.

The optimiser attempts to avoid unnecessary work.

### Important limitation

Join reordering is not universally valid for every SQL join.

Outer joins, lateral references, volatile expressions, and other semantic constraints can restrict transformations.

---

# 🧠 15. Logical Optimisation vs Physical Optimisation

This distinction is extremely important.

Let's imagine designing a journey.

First, we decide what locations must be visited and in what logical relationships.

Then we choose the actual roads and transport methods.

Database optimisation has a similar distinction.

## 15.1 Logical optimisation

Logical optimisation transforms the query representation while preserving its meaning.

Examples:

- Selection pushdown.
- Projection pushdown.
- Simplifying expressions.
- Reordering suitable inner joins.
- Applying equivalent relational transformations.

It focuses on the logical operations required.

## 15.2 Physical optimisation

Physical optimisation chooses how the operations will actually be performed.

Examples:

- Sequential scan.
- Index scan.
- Bitmap scan.
- Nested-loop join.
- Hash join.
- Merge join.
- Sort or other physical execution operations.

It focuses on execution strategies.

### Comparison

| Logical optimisation | Physical optimisation |
|---|---|
| Transforms logical expressions | Chooses physical execution methods |
| Focuses on equivalent query representations | Focuses on execution costs |
| Selection pushdown | Index scan selection |
| Projection pushdown | Choice of physical access strategy |
| Join reordering | Hash join vs nested-loop join |
| Preserves query meaning | Executes the selected physical plan |

### Mental model

```text
           ORIGINAL SQL
                 |
                 v
          LOGICAL QUERY
                 |
                 v
       LOGICAL TRANSFORMATIONS
                 |
                 v
        OPTIMISED LOGICAL FORM
                 |
                 v
         PHYSICAL PLANNING
                 |
          +------+------+
          |      |      |
          v      v      v
       Seq Scan Index  Hash Join
                 Scan
          |      |      |
          +------+------+
                 |
                 v
          EXECUTION PLAN
```

This is a conceptual distinction; PostgreSQL's implementation integrates several optimisation activities rather than exposing two completely separate independent engines.

---

# 🔬 16. PostgreSQL Practical Lab — Observe Query Transformations

Theory time is over.

Let's investigate real PostgreSQL behaviour. 😎

We will use the university database from our earlier modules.

## Step 1 — Prepare the laboratory tables

If you do not already have suitable tables, create a disposable schema.

```sql
CREATE SCHEMA IF NOT EXISTS optimisation_lab;
```

Create students:

```sql
CREATE TABLE optimisation_lab.students (
    student_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    city TEXT NOT NULL,
    age INTEGER NOT NULL
);
```

Create courses:

```sql
CREATE TABLE optimisation_lab.courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL
);
```

Create enrolments:

```sql
CREATE TABLE optimisation_lab.enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL
);
```

## Step 2 — Insert sample data

```sql
INSERT INTO optimisation_lab.students
    (student_id, full_name, city, age)
SELECT
    n,
    'Student ' || n,
    CASE
        WHEN n % 4 = 0 THEN 'Lucknow'
        WHEN n % 4 = 1 THEN 'Delhi'
        WHEN n % 4 = 2 THEN 'Mumbai'
        ELSE 'Pune'
    END,
    18 + (n % 10)
FROM generate_series(1, 100000) AS n;
```

Create courses:

```sql
INSERT INTO optimisation_lab.courses
    (course_id, course_name)
VALUES
    (1, 'DBMS'),
    (2, 'DSA'),
    (3, 'Operating Systems'),
    (4, 'Computer Networks');
```

Create enrolments:

```sql
INSERT INTO optimisation_lab.enrollments
    (enrollment_id, student_id, course_id)
SELECT
    n,
    n % 100000 + 1,
    n % 4 + 1
FROM generate_series(1, 300000) AS n;
```

Collect statistics:

```sql
ANALYZE optimisation_lab.students;
ANALYZE optimisation_lab.enrollments;
ANALYZE optimisation_lab.courses;
```

## Step 3 — Write a query with a filter and join

```sql
SELECT
    s.full_name,
    e.course_id
FROM optimisation_lab.students AS s
JOIN optimisation_lab.enrollments AS e
    ON s.student_id = e.student_id
WHERE s.city = 'Lucknow';
```

## Step 4 — Inspect the plan

```sql
EXPLAIN
SELECT
    s.full_name,
    e.course_id
FROM optimisation_lab.students AS s
JOIN optimisation_lab.enrollments AS e
    ON s.student_id = e.student_id
WHERE s.city = 'Lucknow';
```

Look for:

- Scan nodes.
- Join nodes.
- Filter conditions.
- Estimated row counts.
- Estimated costs.

## Step 5 — Inspect actual execution

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT
    s.full_name,
    e.course_id
FROM optimisation_lab.students AS s
JOIN optimisation_lab.enrollments AS e
    ON s.student_id = e.student_id
WHERE s.city = 'Lucknow';
```

Record the plan selected by PostgreSQL.

Do not assume that it will match a diagram from this document.

The actual plan depends on your database and environment.

## Step 6 — Compare equivalent filter forms

Query A:

```sql
SELECT *
FROM optimisation_lab.students
WHERE city = 'Lucknow'
  AND age > 20;
```

Query B:

```sql
SELECT *
FROM optimisation_lab.students
WHERE age > 20
  AND city = 'Lucknow';
```

Under these simple conditions, both should produce the same result.

Inspect both plans.

You may observe that PostgreSQL produces identical or effectively equivalent plans.

The order of the conditions in the SQL text does not force the execution order of independent filters.

## Step 7 — Compare explicit projection

Query A:

```sql
SELECT *
FROM optimisation_lab.students
WHERE city = 'Lucknow';
```

Query B:

```sql
SELECT student_id, full_name
FROM optimisation_lab.students
WHERE city = 'Lucknow';
```

Compare the result width and execution plans.

The second query requests fewer output columns.

This can reduce data processing and transfer, although the precise physical benefit depends on the table layout and plan.

## Step 8 — Clean up the laboratory

When your experiments are complete:

```sql
DROP SCHEMA optimisation_lab CASCADE;
```

Only run this when you are certain the schema contains disposable laboratory data.

---

# ⚠️ 17. SQL Semantics — When a Transformation Is NOT Safe

Now we need to discuss something that separates a careful database engineer from someone who blindly memorises optimisation rules. 🧠

**A transformation is safe only when it preserves the actual semantics of the query.**

Classical relational algebra and SQL are not identical in every respect.

SQL includes features that complicate transformations.

Let's understand five important cases.

## 17.1 Duplicate Rows

Classical relational algebra uses set semantics.

SQL commonly uses bag semantics.

Example:

```sql
SELECT city
FROM academic.students;
```

This may return:

```text
Lucknow
Lucknow
Delhi
Mumbai
```

The duplicate Lucknow row remains.

But:

```sql
SELECT DISTINCT city
FROM academic.students;
```

removes duplicate values.

Therefore, a transformation that changes where duplicate elimination happens can change the result.

## 17.2 NULL Values

SQL uses three-valued logic:

- TRUE.
- FALSE.
- UNKNOWN.

Example:

```sql
SELECT *
FROM academic.students
WHERE city <> 'Lucknow';
```

Rows where `city` is NULL do not satisfy this condition because the comparison evaluates to UNKNOWN.

A transformation that ignores NULL semantics may produce incorrect results.

Remember Module 03? NULL is not an ordinary value. 😄

## 17.3 Outer Joins

Outer joins preserve unmatched rows.

Consider:

```sql
SELECT
    s.full_name,
    e.course_id
FROM academic.students AS s
LEFT JOIN academic.enrollments AS e
    ON s.student_id = e.student_id;
```

Now consider adding a filter:

```sql
SELECT
    s.full_name,
    e.course_id
FROM academic.students AS s
LEFT JOIN academic.enrollments AS e
    ON s.student_id = e.student_id
WHERE e.course_id = 1;
```

The `WHERE` condition rejects rows where `e.course_id` is NULL.

This changes which unmatched rows survive.

Moving the condition into the join condition can produce different results:

```sql
SELECT
    s.full_name,
    e.course_id
FROM academic.students AS s
LEFT JOIN academic.enrollments AS e
    ON s.student_id = e.student_id
   AND e.course_id = 1;
```

This preserves all students while matching only enrolments for course 1.

The two queries are not generally equivalent.

## 17.4 LIMIT and ORDER BY

Consider:

```sql
SELECT *
FROM academic.students
ORDER BY age DESC
LIMIT 10;
```

The result depends on ordering.

Changing operations around `ORDER BY` and `LIMIT` can change which ten rows are returned.

You cannot freely reorder these operations as if they were ordinary mathematical selections.

## 17.5 Volatile Functions

Consider:

```sql
SELECT random()
FROM academic.students;
```

`random()` can return a different value on each evaluation.

Moving or duplicating expressions involving volatile functions can change observable behaviour.

PostgreSQL must respect function volatility when considering transformations.

### Safety summary

| SQL feature | Why optimisation requires care |
|---|---|
| Duplicate rows | SQL commonly uses bag semantics |
| NULL | SQL has three-valued logic |
| Outer joins | Unmatched rows are preserved |
| LIMIT and ORDER BY | Row selection can depend on ordering |
| Volatile functions | Repeated evaluations may produce different values |

### Engineering lesson

Mathematical equivalence is powerful, but database optimisers must preserve the semantics of the actual SQL language.

Never apply an algebraic transformation without checking its assumptions. 🎯

---

# 🏭 18. Industry Case Study — The Billion-Row Intermediate Result

Imagine an analytics company operating a large online marketplace. 🛒

Its database contains:

```text
CUSTOMERS
ORDERS
ORDER_ITEMS
PRODUCTS
```

The analytics team wants to find product names purchased by customers from Lucknow.

A poorly designed query or execution strategy might perform large joins before applying selective filters.

This can generate enormous intermediate results.

## Investigation

Start by understanding the requirements:

- How many customers are from Lucknow?
- How many orders exist?
- How many order items exist?
- How many products are involved?
- Which columns are required?
- Which join relationships are necessary?

## Possible logical strategy

1. Filter customers from Lucknow.
2. Join the filtered customers with their orders.
3. Join matching order items.
4. Retrieve the required product information.

## Potential benefits

This can reduce the number of tuples entering later joins.

However, the actual optimal strategy depends on data distribution, statistics, indexes, and the physical execution methods available.

## Engineering investigation

Use:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT ...;
```

Investigate:

- Estimated rows.
- Actual rows.
- Join order.
- Join algorithms.
- Filter placement.
- Buffer activity.
- Temporary-file usage where relevant.

### Your job

Do not merely say:

"Selection pushdown is faster."

Explain:

- Which relation is filtered?
- How many rows are removed?
- Which join receives fewer rows?
- Did the actual plan change?
- Did execution time improve?
- Did buffer activity improve?

**Professional optimisation requires evidence, not slogans.** 🔬

---

# 🎓 19. AKTU Examination Preparation

This module supports the theoretical understanding of relational algebra and query optimisation.

The exact examinable topics depend on the applicable AKTU syllabus.

## Short-answer questions

1. Define relational algebra.
2. What is selection?
3. What is projection?
4. Define Cartesian product.
5. What is a natural join?
6. What is an equi join?
7. Define query equivalence.
8. What is selection pushdown?
9. What is projection pushdown?
10. Differentiate logical and physical optimisation.

## Long-answer questions

1. Explain fundamental relational algebra operations with examples.
2. Explain union, intersection and set difference.
3. Explain Cartesian product and different types of joins.
4. Explain relational algebra expression trees.
5. Explain query equivalence and transformation rules.
6. Explain selection and projection pushdown.
7. Explain join reordering.
8. Differentiate logical query optimisation and physical query optimisation.

## Important formulas

### Cartesian product cardinality

\[
|R \times S| = |R| \times |S|
\]

### Selection

\[
\sigma_{condition}(R)
\]

### Projection

\[
\pi_{attributes}(R)
\]

### Union

\[
R \cup S
\]

### Difference

\[
R - S
\]

### Intersection

\[
R \cap S
\]

### Join

\[
R \bowtie_{condition} S
\]

## Diagram practice

Draw:

- Selection operation.
- Projection operation.
- Cartesian product.
- Natural join.
- Relational algebra expression tree.
- Selection pushdown.
- Projection pushdown.
- Join reordering.

---

# 🧠 20. GATE Preparation Connection

Relational algebra is particularly useful for GATE because questions often test mathematical reasoning and query semantics.

## Important areas

- Selection and projection.
- Set operations.
- Cartesian products.
- Joins.
- Relational algebra expression equivalence.
- Query transformation.
- Duplicate elimination.
- NULL-related reasoning in SQL.
- Query optimisation concepts.

### Example GATE-style reasoning problem

Suppose:

\[
R(A,B)
\]

contains 100 tuples.

And:

\[
S(B,C)
\]

contains 50 tuples.

What is the maximum possible number of tuples in their Cartesian product?

Using:

\[
|R \times S| = |R| \times |S|
\]

\[
=100 \times 50
\]

\[
=5000
\]

**Answer: 5,000 tuples.**

### Another reasoning problem

Which operation retrieves only selected columns?

A. Selection  
B. Projection  
C. Cartesian product  
D. Union  

Correct answer:

**B. Projection.**

### Important distinction

Do not confuse:

- Selection = rows.
- Projection = columns.

This is a simple concept, but it appears frequently in DBMS reasoning questions.

---

# 🧪 21. Independent Laboratory — Query Transformation Challenge

Now you are the database engineer. 🧑‍💻

Complete these exercises without copying the worked examples.

## Challenge A — Selection

Given:

\[
STUDENTS(student\_id,name,age,city)
\]

Write relational algebra to retrieve students:

- Older than 20.
- From Lucknow.

Then convert it into SQL.

## Challenge B — Projection

Retrieve only:

- Student name.
- City.

Write both relational algebra and SQL.

Explain the difference between classical projection and SQL projection without `DISTINCT`.

## Challenge C — Set Operations

Create two relations representing students enrolled in DBMS and OS.

Write expressions for:

1. Students enrolled in either course.
2. Students enrolled only in DBMS.
3. Students enrolled in both courses.

Translate them into SQL.

## Challenge D — Join

Given:

```text
STUDENTS(student_id, name)
ENROLLMENTS(enrollment_id, student_id, course_id)
COURSES(course_id, course_name)
```

Retrieve student names and course names.

Write the relational algebra expression and SQL query.

## Challenge E — Optimisation

Transform this expression using selection pushdown:

\[
\sigma_{city='Lucknow'}
(STUDENTS \bowtie ENROLLMENTS)
\]

State the condition required for the transformation.

## Challenge F — Query Equivalence

Determine whether these two expressions are equivalent under classical relational algebra:

\[
\sigma_{age>20}
(\sigma_{city='Delhi'}(STUDENTS))
\]

and:

\[
\sigma_{city='Delhi'}
(\sigma_{age>20}(STUDENTS))
\]

Explain your answer.

## Challenge G — Advanced Reasoning

Explain why moving a condition from the `WHERE` clause into the `ON` clause of a `LEFT JOIN` can change the result.

Use a small table example to demonstrate your reasoning.

---

# 🏆 22. Module Mastery Assessment

Reading is not mastery.

You must be able to explain, derive, implement and investigate the concepts.

## L1 — Understand

You should be able to explain:

- Relational algebra.
- Selection.
- Projection.
- Set operations.
- Cartesian product.
- Joins.
- Query equivalence.
- Logical optimisation.
- Physical optimisation.

## L2 — Implement

You should be able to:

- Write relational algebra expressions.
- Translate them into SQL.
- Write joins.
- Create query expression trees.
- Compare equivalent query forms.
- Inspect PostgreSQL query plans.

## L3 — Engineer

You should be able to:

- Identify possible selection pushdown opportunities.
- Identify projection pushdown opportunities.
- Reason about join ordering.
- Explain intermediate-result reduction.
- Identify unsafe transformations.
- Compare estimated and actual plan behaviour.

## Evidence checklist

| Evidence | Complete |
|---|---|
| Explained relational algebra | ☐ |
| Demonstrated selection | ☐ |
| Demonstrated projection | ☐ |
| Explained set operations | ☐ |
| Calculated Cartesian product cardinality | ☐ |
| Explained joins | ☐ |
| Built relational algebra expression trees | ☐ |
| Explained query equivalence | ☐ |
| Applied selection pushdown | ☐ |
| Applied projection pushdown | ☐ |
| Explained join reordering | ☐ |
| Distinguished logical and physical optimisation | ☐ |
| Identified SQL semantic restrictions | ☐ |
| Investigated a real PostgreSQL query plan | ☐ |

---

# 🧭 23. The Complete Mental Model

Let's put the entire module into one visual map. 🧠

```text
                  RELATIONAL ALGEBRA
                          |
       +------------------+------------------+
       |                  |                  |
       v                  v                  v
   SELECTION          PROJECTION        SET OPERATIONS
       |                  |                  |
       v                  v                  v
    FILTER              COLUMNS         UNION / DIFFERENCE
                                           INTERSECTION
       |
       +------------------+
                          |
                          v
                    RELATIONSHIPS
                          |
                          v
                         JOIN
                          |
                          v
                 ALGEBRAIC EXPRESSIONS
                          |
                          v
                   QUERY EQUIVALENCE
                          |
                          v
                LOGICAL OPTIMISATION
                          |
         +----------------+----------------+
         |                |                |
         v                v                v
   SELECTION          PROJECTION          JOIN
   PUSHDOWN            PUSHDOWN          REORDERING
         |                |                |
         +----------------+----------------+
                          |
                          v
                  PHYSICAL PLANNING
                          |
                          v
                     EXECUTION
```

### Five ideas to remember

| Concept | One-line understanding |
|---|---|
| Relational algebra | Mathematical language for relational operations |
| Query equivalence | Different expressions can produce the same result |
| Selection pushdown | Filter rows earlier when safe |
| Projection pushdown | Avoid carrying unnecessary attributes |
| Join reordering | Change suitable join groupings to improve execution opportunities |

---

# 🔗 24. Connection to the Next Module

We now understand relational algebra and several important logical optimisation techniques. 🚀

But we have not yet explored how PostgreSQL accesses data efficiently through indexes.

Imagine a table containing ten million records.

Searching every record for one particular student could be expensive.

How can PostgreSQL locate records efficiently?

How are indexes structured?

Why does a B-Tree index support equality and range queries?

Why can an index sometimes make a query slower?

What is the difference between an index scan and an index-only scan?

These questions lead to the next module.

## Next module

**PostgreSQL L1 — Module 07: Database Indexing Fundamentals, Index Architecture, B-Tree Indexes and Index Selection**

Planned learning areas:

1. Why indexes are needed.
2. Heap tables and index structures.
3. Index entries and tuple locations.
4. B-Tree fundamentals.
5. Equality and range queries.
6. Composite indexes.
7. Unique indexes.
8. Partial indexes.
9. Expression indexes.
10. Index maintenance.
11. Index trade-offs.
12. Practical PostgreSQL index investigations.
13. `EXPLAIN ANALYZE` and index behaviour.

We will connect the mathematics of data structures with PostgreSQL's actual indexing mechanisms. 🌳

---

# ❤️ Final Note — Think Before You Optimise

A beginner sees two queries that look different.

A database engineer asks:

- Do they produce the same result?
- Are duplicate rows preserved?
- What happens to NULL values?
- Are the joins inner or outer?
- Can the operations be safely reordered?
- Does the transformation reduce intermediate data?
- What execution plan did PostgreSQL actually choose?
- Did the real workload improve?

That is the mindset we are developing. 🧠

And remember: moving a filter earlier is useful only when the transformation is correct; otherwise, you've just made a faster machine that gives the wrong answer. 😭😂

**Module 06 is complete when you can derive relational algebra expressions, explain safe transformations, translate them into SQL, and investigate their behaviour in PostgreSQL.** 🏆
