# PostgreSQL L1 — Module 22: SQL Filtering, Predicate Logic, Pattern Matching and Advanced WHERE Conditions 🔍

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 21 — Querying Fundamentals, SELECT Processing and SQL Query Engineering  
> **Next Module:** Module 23 — SQL Joins and Multi-Table Query Engineering

---

# 🎯 1. Mission Briefing — Become a SQL Search Engineer

Imagine you're building a student management application. 🏫

Your university database contains 500,000 student records.

A user enters:

> Find students whose names start with A, belong to the Computer Science department, have an age between 18 and 22, and use an email address ending in gmail.com.

This is not just one condition.

It is a combination of multiple search requirements.

Your database must understand:

- Exact comparisons.
- Ranges.
- Multiple possible values.
- Text patterns.
- Regular expressions.
- Missing information.
- Complex logical conditions.
- Subquery-based conditions.

This is the world of SQL predicates. 🧠

## 1.1 What Will You Learn?

By the end of this module, you should be able to:

1. Understand predicates and Boolean expressions.
2. Use BETWEEN and NOT BETWEEN.
3. Use IN and NOT IN.
4. Understand LIKE and ILIKE.
5. Use SQL pattern wildcards.
6. Use SIMILAR TO.
7. Write POSIX regular-expression queries.
8. Understand ANY and ALL.
9. Understand EXISTS and NOT EXISTS.
10. Handle NULL correctly in advanced conditions.
11. Understand predicate precedence.
12. Recognise index-friendly filtering conditions.
13. Investigate slow filtering queries.
14. Design realistic database search requirements.

---

# 🌉 2. Knowledge Bridge — What We Already Know

In Module 21, we learned how to retrieve records.

For example:

```sql
SELECT *
FROM query_lab.students
WHERE age >= 20;
```

This query uses a predicate:

```sql
age >= 20
```

A predicate is an expression that determines whether a condition is satisfied.

In this module, we will learn different ways to construct predicates.

Think of Module 21 as learning how to search a database.

Think of Module 22 as learning how to search intelligently. 🔍

---

# 🧠 3. Understanding Predicates

Let's begin with a simple question.

Suppose you have:

```text
Student age = 20
```

You ask:

```text
Is the student's age greater than 18?
```

The answer is TRUE.

Now consider:

```sql
age > 18
```

This expression is a predicate.

A predicate expresses a condition whose evaluation produces a logical result.

In SQL, that result can be:

- TRUE.
- FALSE.
- UNKNOWN.

Remember our previous module's three-valued logic.

## 3.1 Predicate Anatomy

```text
          PREDICATE
              |
       +------+------+
       |             |
       v             v
    EXPRESSION     OPERATOR
       |             |
       +------+------+
              |
              v
         EVALUATION
              |
       +------+------+ 
       |      |      |
       v      v      v
     TRUE   FALSE  UNKNOWN
```

Examples:

```sql
age >= 18
```

```sql
city = 'Lucknow'
```

```sql
email IS NULL
```

```sql
name LIKE 'A%'
```

All of these are predicates.

## 3.2 Why Are Predicates Important?

Predicates appear throughout database engineering.

They are used in:

- WHERE clauses.
- HAVING clauses.
- JOIN conditions.
- CHECK constraints.
- Partial-index predicates.
- Conditional expressions.
- Application search interfaces.

A database engineer must understand both the logical meaning and execution implications of predicates.

---

# 🏗️ 4. Prepare the Practice Database

We will continue using our university database.

First, create the schema if it does not already exist.

```sql
CREATE SCHEMA IF NOT EXISTS query_lab;
```

Create the student table:

```sql
CREATE TABLE IF NOT EXISTS query_lab.students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    city TEXT,
    department_id INTEGER,
    email TEXT
);
```

If you already completed Module 21, the table should already exist.

For additional experiments, insert more records:

```sql
INSERT INTO query_lab.students
    (student_id, name, age, city, department_id, email)
VALUES
    (107, 'Aarav', 19, 'Lucknow', 10, 'aarav@gmail.com'),
    (108, 'Ananya', 20, 'Delhi', 10, 'ananya@example.com'),
    (109, 'Aditya', 22, 'Mumbai', 20, 'aditya@gmail.com'),
    (110, 'Ishita', 21, 'Jaipur', 30, 'ishita@yahoo.com'),
    (111, 'Aisha', NULL, 'Lucknow', 10, NULL),
    (112, 'Rahul', 23, 'Delhi', 20, 'rahul@gmail.com')
ON CONFLICT (student_id) DO NOTHING;
```

We will use these records to understand filtering.

---

# 🎚️ 5. BETWEEN — Searching Within a Range

Imagine a university scholarship is available to students aged between 18 and 22.

You need to find eligible students.

One approach would be:

```sql
SELECT *
FROM query_lab.students
WHERE age >= 18
AND age <= 22;
```

This works.

But SQL provides a shorter expression:

```sql
SELECT *
FROM query_lab.students
WHERE age BETWEEN 18 AND 22;
```

BETWEEN checks whether a value lies within an inclusive range.

## 5.1 Visualise BETWEEN

```text
18 -------------------------------- 22
 |                                  |
 |          ACCEPTED RANGE          |
 |                                  |
 +----------------------------------+

Age = 17  -> Outside
Age = 18  -> Inside
Age = 20  -> Inside
Age = 22  -> Inside
Age = 23  -> Outside
```

Important:

BETWEEN includes both boundaries.

Mathematically:

```text
18 <= age <= 22
```

## 5.2 NOT BETWEEN

Suppose you want students outside the age range.

```sql
SELECT
    name,
    age
FROM query_lab.students
WHERE age NOT BETWEEN 18 AND 22;
```

This is equivalent to:

```sql
SELECT
    name,
    age
FROM query_lab.students
WHERE age < 18
OR age > 22;
```

However, remember NULL.

If age is NULL, the comparison produces UNKNOWN.

Therefore, a NULL age does not qualify for this WHERE condition.

## 5.3 BETWEEN With Dates

Imagine an application that retrieves orders placed during a particular date range.

```sql
SELECT *
FROM orders
WHERE order_date BETWEEN DATE '2026-01-01'
                     AND DATE '2026-01-31';
```

Both date boundaries are included.

### Important Timestamp Trap ⚠️

Suppose `created_at` is a TIMESTAMPTZ column.

This query:

```sql
WHERE created_at BETWEEN
    TIMESTAMPTZ '2026-01-01 00:00:00+05:30'
    AND TIMESTAMPTZ '2026-01-31 00:00:00+05:30';
```

does not cover the entire last calendar day.

It includes only the instant at midnight on January 31 as the upper boundary.

For an inclusive calendar-date range, a half-open interval is generally safer:

```sql
WHERE created_at >= TIMESTAMPTZ '2026-01-01 00:00:00+05:30'
AND created_at < TIMESTAMPTZ '2026-02-01 00:00:00+05:30';
```

This means:

```text
[Start, End)
```

The start is included.

The end is excluded.

This avoids guessing the final millisecond or microsecond of a day.

---

# 📦 6. IN — Searching Among Multiple Values

Imagine you want students from:

- Lucknow.
- Delhi.
- Jaipur.

You could write:

```sql
SELECT *
FROM query_lab.students
WHERE city = 'Lucknow'
OR city = 'Delhi'
OR city = 'Jaipur';
```

But this becomes difficult to read when there are many possible values.

Use IN.

```sql
SELECT *
FROM query_lab.students
WHERE city IN (
    'Lucknow',
    'Delhi',
    'Jaipur'
);
```

IN checks whether an expression matches any value in a specified list.

## 6.1 Visualise IN

```text
             STUDENT CITY
                  |
                  v
          +-------+-------+
          |       |       |
       Lucknow  Delhi   Jaipur
          |       |       |
          +-------+-------+
                  |
                  v
             MATCH FOUND
                  |
                  v
              ACCEPT ROW
```

## 6.2 NOT IN

Suppose you want students who do not live in these three cities.

```sql
SELECT *
FROM query_lab.students
WHERE city NOT IN (
    'Lucknow',
    'Delhi',
    'Jaipur'
);
```

This excludes matching values.

But there is a very important problem involving NULL.

---

# 🕳️ 7. The NOT IN + NULL Trap

This is one of the most important SQL concepts in this module.

Consider:

```sql
SELECT *
FROM query_lab.students
WHERE department_id NOT IN (
    10,
    20,
    NULL
);
```

You might expect PostgreSQL to return students whose department is neither 10 nor 20.

But the NULL inside the list changes the logical result.

Why?

For a value such as 30, PostgreSQL evaluates the equivalent logic:

```sql
department_id <> 10
AND department_id <> 20
AND department_id <> NULL
```

The first two comparisons may be TRUE.

But the third comparison is UNKNOWN.

Therefore:

```text
TRUE AND TRUE AND UNKNOWN = UNKNOWN
```

WHERE rejects UNKNOWN.

The result can unexpectedly contain no rows.

## 7.1 Visualise the Problem

```text
NOT IN (10, 20, NULL)
             |
             v
       Compare value
             |
       +-----+-----+
       |     |     |
       v     v     v
      <>10  <>20  <>NULL
       |     |     |
       v     v     v
      TRUE  TRUE UNKNOWN
       |     |     |
       +-----+-----+
             |
             v
      TRUE AND TRUE AND
          UNKNOWN
             |
             v
          UNKNOWN
             |
             v
         ROW REJECTED
```

## 7.2 Safer Alternatives

If your intention is to exclude departments 10 and 20 while retaining rows with NULL department IDs:

```sql
SELECT *
FROM query_lab.students
WHERE department_id NOT IN (10, 20)
   OR department_id IS NULL;
```

If NULL department IDs should also be excluded, write:

```sql
SELECT *
FROM query_lab.students
WHERE department_id IS NOT NULL
AND department_id NOT IN (10, 20);
```

### Engineering Rule

Never use NOT IN with a potentially NULL-containing subquery without analysing its NULL semantics.

A common alternative is NOT EXISTS, which we will study later.

---

# 🔤 8. LIKE — Pattern Matching

Now imagine a search box.

A user enters:

```text
A
```

They expect results such as:

- Aman.
- Aarav.
- Ananya.
- Aisha.
- Aditya.

They do not want to type every full name.

This is where pattern matching becomes useful.

PostgreSQL provides LIKE for matching text against a pattern.

Example:

```sql
SELECT *
FROM query_lab.students
WHERE name LIKE 'A%';
```

This matches names beginning with A.

## 8.1 Understanding Wildcards

LIKE uses two primary wildcard characters.

| Wildcard | Meaning |
|---|---|
| `%` | Matches any sequence of zero or more characters |
| `_` | Matches exactly one character |

Let's understand them visually.

### Percent Sign `%`

Pattern:

```text
A%
```

Matches:

```text
A
Aman
Aarav
Ananya
Aditya
```

It means:

```text
A + ANY NUMBER OF CHARACTERS
```

### Underscore `_`

Pattern:

```text
A___
```

Matches strings containing exactly four characters that start with A.

Examples:

```text
Aman
Amit
A___
```

The final example illustrates the shape of the pattern, not a guaranteed database value.

## 8.2 Common LIKE Patterns

| Pattern | Meaning |
|---|---|
| `'A%'` | Starts with A |
| `'%a'` | Ends with a |
| `'%man%'` | Contains man |
| `'A___'` | Four characters beginning with A |
| `'_a%'` | Second character is a |
| `'%@gmail.com'` | Ends with @gmail.com |

Examples:

Find names beginning with A:

```sql
SELECT name
FROM query_lab.students
WHERE name LIKE 'A%';
```

Find names ending with a:

```sql
SELECT name
FROM query_lab.students
WHERE name LIKE '%a';
```

Find names containing the substring `an`:

```sql
SELECT name
FROM query_lab.students
WHERE name LIKE '%an%';
```

Find names with four characters:

```sql
SELECT name
FROM query_lab.students
WHERE name LIKE '____';
```

---

# 🔠 9. ILIKE — Case-Insensitive Pattern Matching

Suppose your database contains:

```text
Aman
aman
AMAN
aMaN
```

LIKE is case-sensitive according to PostgreSQL's ordinary text matching behaviour.

Therefore:

```sql
SELECT *
FROM query_lab.students
WHERE name LIKE 'aman';
```

does not match every capitalization variant.

PostgreSQL provides ILIKE for case-insensitive matching.

```sql
SELECT *
FROM query_lab.students
WHERE name ILIKE 'aman';
```

This matches case variations.

## 9.1 Case-Insensitive Prefix Search

```sql
SELECT *
FROM query_lab.students
WHERE name ILIKE 'a%';
```

This can match:

- Aman.
- Aarav.
- ananya.
- Aisha.
- ADITYA.

### Important

ILIKE is a PostgreSQL extension and is not standard SQL.

Case-insensitive matching can also be influenced by locale and collation behaviour.

---

# 🧩 10. Escaping Wildcards in LIKE

What if you want to search for an actual percent sign?

Imagine a product name:

```text
Discount 50%
```

A percent sign normally has a wildcard meaning in LIKE.

To search for it literally, escape it.

Example:

```sql
SELECT *
FROM products
WHERE product_name LIKE '%50\%%' ESCAPE '\';
```

Explanation:

- First `%`: any preceding characters.
- `50`: literal characters.
- `\%`: literal percent sign.
- Final `%`: any following characters.

You can also escape underscores.

```sql
SELECT *
FROM products
WHERE product_code LIKE '%\_%' ESCAPE '\';
```

This searches for an actual underscore.

Escaping is important when building search interfaces that accept user-supplied patterns.

---

# 🧪 11. SIMILAR TO — SQL Regular-Expression-Like Patterns

LIKE supports only a small set of wildcard operations.

Sometimes we need richer pattern matching.

PostgreSQL supports SIMILAR TO.

It combines features of SQL pattern matching with regular-expression-style syntax.

Example:

```sql
SELECT *
FROM query_lab.students
WHERE name SIMILAR TO '(A|R)%';
```

This matches names beginning with A or R.

## 11.1 Common SIMILAR TO Operators

| Symbol | Meaning |
|---|---|
| `%` | Any sequence of characters |
| `_` | Any single character |
| `|` | Alternation |
| `*` | Zero or more repetitions |
| `+` | One or more repetitions |
| `?` | Optional occurrence |
| `()` | Grouping |
| `[]` | Character class |

Example:

```sql
SELECT *
FROM query_lab.students
WHERE name SIMILAR TO '(A|R)%';
```

This means:

```text
Name starts with A OR R
```

Another example:

```sql
SELECT *
FROM query_lab.students
WHERE name SIMILAR TO '[AR]%';
```

This matches names starting with either A or R.

### Important Difference

SIMILAR TO matches the entire string against the pattern.

It is not identical to substring searching.

For substring matching, include `%` where appropriate.

---

# 🧬 12. POSIX Regular Expressions in PostgreSQL

Now we enter more powerful text searching.

Regular expressions describe patterns using a formal syntax.

Imagine you want to validate a simple student registration code.

The code must:

- Begin with CSE.
- Contain a hyphen.
- End with four digits.

A regular expression can express this structure.

PostgreSQL supports POSIX regular-expression operators.

## 12.1 Important Regex Operators

| Operator | Meaning |
|---|---|
| `~` | Matches regex, case-sensitive |
| `~*` | Matches regex, case-insensitive |
| `!~` | Does not match regex |
| `!~*` | Does not match regex, case-insensitive |

Example:

```sql
SELECT *
FROM query_lab.students
WHERE name ~ '^A';
```

This matches names beginning with A.

## 12.2 Common Regex Symbols

| Symbol | Meaning |
|---|---|
| `^` | Beginning of string |
| `$` | End of string |
| `.` | Any single character |
| `*` | Zero or more repetitions |
| `+` | One or more repetitions |
| `?` | Zero or one occurrence |
| `[ABC]` | One character from the set |
| `[0-9]` | One digit |
| `{4}` | Exactly four repetitions |
| `()` | Grouping |
| `|` | Alternative |

## 12.3 Example — Names Beginning With A or R

```sql
SELECT *
FROM query_lab.students
WHERE name ~ '^(A|R)';
```

## 12.4 Example — Exactly Four Digits

```sql
SELECT *
FROM student_codes
WHERE registration_code ~ '^[0-9]{4}$';
```

This matches strings consisting of exactly four digits.

## 12.5 Example — Case-Insensitive Prefix

```sql
SELECT *
FROM query_lab.students
WHERE name ~* '^a';
```

This matches names beginning with A regardless of case.

## 12.6 LIKE vs SIMILAR TO vs POSIX Regex

| Feature | LIKE | SIMILAR TO | POSIX Regex |
|---|---|---|---|
| Basic wildcard | Yes | Yes | Yes |
| Alternation | No | Yes | Yes |
| Character classes | Limited | Yes | Yes |
| Case-insensitive operator | ILIKE | No separate ILIKE-style keyword | `~*` |
| General regex features | No | Limited | Yes |
| Typical use | Simple patterns | SQL-style pattern expressions | Complex pattern matching |

### Engineering Advice

Use the simplest pattern mechanism that expresses your requirement.

Do not write a complex regex when a simple prefix condition is enough.

---

# 🧠 13. ANY — Comparing Against Multiple Values

Now let's study a different kind of condition.

Suppose you have a list of acceptable department IDs:

```text
10, 20, 30
```

You can use:

```sql
department_id = ANY(ARRAY[10, 20, 30])
```

Example:

```sql
SELECT *
FROM query_lab.students
WHERE department_id = ANY(
    ARRAY[10, 20, 30]
);
```

ANY compares an expression against an array or subquery result.

For equality, this is conceptually similar to IN.

## 13.1 Visualise ANY

```text
        department_id = 20
                 |
                 v
        COMPARE WITH ARRAY
          /     |     \
         /      |      \
       10      20      30
               |
               v
             MATCH
               |
               v
             TRUE
```

## 13.2 ANY With Greater Than

```sql
SELECT *
FROM query_lab.students
WHERE age > ANY(
    ARRAY[18, 20, 22]
);
```

Meaning:

The age must be greater than at least one value in the array.

This is equivalent to:

```text
age > 18 OR age > 20 OR age > 22
```

For non-NULL values in this example, it is effectively equivalent to `age > 18`.

That is a useful way to understand ANY.

## 13.3 ANY With a Subquery

```sql
SELECT *
FROM query_lab.students
WHERE department_id = ANY (
    SELECT department_id
    FROM query_lab.departments
);
```

This compares the student's department ID against the department IDs returned by the subquery.

---

# 🧠 14. ALL — Comparing Against Every Value

ANY requires at least one successful comparison.

ALL requires every comparison to satisfy the condition.

Example:

```sql
SELECT *
FROM query_lab.students
WHERE age > ALL(
    ARRAY[18, 20, 22]
);
```

This means:

```text
age > 18
AND age > 20
AND age > 22
```

The age must be greater than every listed value.

Therefore, for ordinary non-NULL values, it means:

```text
age > 22
```

## 14.1 Visualise ANY vs ALL

```text
ANY
 |
 +-- Compare with 10
 +-- Compare with 20
 +-- Compare with 30
 |
 +-- At least one TRUE = TRUE


ALL
 |
 +-- Compare with 10
 +-- Compare with 20
 +-- Compare with 30
 |
 +-- Every comparison TRUE = TRUE
```

## 14.2 Important NULL Behaviour

ANY and ALL participate in SQL three-valued logic.

For example:

```sql
SELECT 5 = ANY(
    ARRAY[1, NULL]
);
```

No comparison is TRUE, but one comparison is UNKNOWN.

Therefore, the result is UNKNOWN.

Similarly, NULL elements can affect ALL.

Do not assume these operators behave like ordinary two-valued Boolean loops.

---

# 🔎 15. EXISTS — Checking Whether a Matching Row Exists

Now imagine you have two tables:

```text
students
departments
```

You want to find students whose department exists in the departments table.

You do not necessarily need department information.

You only need to know whether a matching department record exists.

This is where EXISTS becomes useful.

## 15.1 Basic EXISTS Syntax

```sql
SELECT *
FROM query_lab.students AS s
WHERE EXISTS (
    SELECT 1
    FROM query_lab.departments AS d
    WHERE d.department_id = s.department_id
);
```

Meaning:

For each student, PostgreSQL evaluates whether the subquery can produce at least one matching row.

If a matching row exists, the outer student row qualifies.

## 15.2 Visualise EXISTS

```text
              STUDENT
                 |
                 v
       SEARCH DEPARTMENTS
                 |
          +------+------+
          |             |
          v             v
     MATCH FOUND    NO MATCH
          |             |
          v             v
      EXISTS TRUE   EXISTS FALSE
          |             |
          v             v
      INCLUDE ROW   EXCLUDE ROW
```

## 15.3 Why SELECT 1?

Inside EXISTS, the actual selected values are irrelevant.

The database cares whether at least one row exists.

Therefore:

```sql
SELECT 1
```

is a common convention.

These are also logically valid:

```sql
SELECT *
```

```sql
SELECT d.department_id
```

But SELECT 1 communicates the intention clearly.

## 15.4 EXISTS Does Not Mean Counting

Consider:

```sql
SELECT *
FROM query_lab.students AS s
WHERE EXISTS (
    SELECT 1
    FROM query_lab.departments AS d
    WHERE d.department_id = s.department_id
);
```

EXISTS asks:

> Does at least one matching row exist?

It does not ask:

> How many matching rows exist?

That distinction is important.

---

# 🚫 16. NOT EXISTS — Finding Records Without a Match

Suppose you want students whose department is not represented in the departments table.

Use NOT EXISTS.

```sql
SELECT *
FROM query_lab.students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM query_lab.departments AS d
    WHERE d.department_id = s.department_id
);
```

This returns student records for which no matching department exists.

## 16.1 NOT EXISTS vs NOT IN

Compare:

```sql
WHERE department_id NOT IN (
    SELECT department_id
    FROM query_lab.departments
);
```

with:

```sql
WHERE NOT EXISTS (
    SELECT 1
    FROM query_lab.departments AS d
    WHERE d.department_id = s.department_id
);
```

If the NOT IN subquery returns NULL, its result can become UNKNOWN for otherwise unmatched values.

NOT EXISTS does not have the same NULL-poisoning behaviour.

However, outer NULL values require careful interpretation.

For example, if `s.department_id` is NULL, the equality comparison inside the subquery is UNKNOWN, so no matching row is found.

NOT EXISTS therefore evaluates to TRUE.

If you do not want NULL department IDs, add:

```sql
AND s.department_id IS NOT NULL
```

### Engineering Rule

Use NOT EXISTS when your requirement is naturally:

> Return rows for which no matching row exists.

It is often clearer and safer than NOT IN when NULL values may appear.

---

# 🧮 17. Combining Advanced Predicates

Now let's combine multiple concepts.

Requirement:

Find students who:

- Are between 18 and 22 years old.
- Live in Lucknow or Delhi.
- Have names starting with A.
- Have an email address.
- Belong to an existing department.

Query:

```sql
SELECT
    s.student_id,
    s.name,
    s.age,
    s.city,
    s.email
FROM query_lab.students AS s
WHERE s.age BETWEEN 18 AND 22
AND s.city IN ('Lucknow', 'Delhi')
AND s.name ILIKE 'a%'
AND s.email IS NOT NULL
AND EXISTS (
    SELECT 1
    FROM query_lab.departments AS d
    WHERE d.department_id = s.department_id
);
```

Let's break it down.

| Predicate | Responsibility |
|---|---|
| `age BETWEEN 18 AND 22` | Age range |
| `city IN (...)` | Allowed cities |
| `name ILIKE 'a%'` | Case-insensitive prefix search |
| `email IS NOT NULL` | Email must exist |
| `EXISTS (...)` | Department must exist |

This is how complex application filters are constructed.

---

# ⚖️ 18. Predicate Precedence

Consider:

```sql
WHERE city = 'Delhi'
OR city = 'Lucknow'
AND age >= 20
```

This is not interpreted from left to right without precedence rules.

AND has higher precedence than OR.

Therefore, the logical interpretation is:

```sql
WHERE city = 'Delhi'
OR (
    city = 'Lucknow'
    AND age >= 20
)
```

But suppose your intention is to find students who are at least 20 and live in either city.

Write:

```sql
WHERE (
    city = 'Delhi'
    OR city = 'Lucknow'
)
AND age >= 20
```

## 18.1 Precedence Memory

A simplified ordering of commonly used operators is:

1. Parentheses.
2. Arithmetic operations.
3. Comparison and predicate operations.
4. NOT.
5. AND.
6. OR.

The full PostgreSQL operator-precedence rules contain additional details.

For complex expressions, parentheses are the safest way to make the intended logic explicit.

---

# 🚀 19. Sargability — Writing Index-Friendly Predicates

Now we move from basic SQL to database engineering.

Imagine your database contains 10 million users.

You want to find one user by email.

A suitable index exists:

```sql
CREATE INDEX idx_users_email
ON users(email);
```

A direct predicate:

```sql
SELECT *
FROM users
WHERE email = 'aman@example.com';
```

can use the index when the planner determines it is beneficial.

But consider:

```sql
SELECT *
FROM users
WHERE LOWER(email) = 'aman@example.com';
```

The query applies a function to the column.

An ordinary index on `email` may not directly support this expression.

This leads to the concept of sargability.

## 19.1 What Is Sargability?

A predicate is commonly described as sargable when it can be used effectively as an index search condition.

The word comes from:

**Search ARGument ABLE.**

A sargable predicate gives the query planner an opportunity to use an index to locate matching rows efficiently.

Not every sargable predicate results in index usage.

The planner still considers costs and statistics.

## 19.2 Example — Function on Indexed Column

Ordinary index:

```sql
CREATE INDEX idx_users_email
ON users(email);
```

Query:

```sql
SELECT *
FROM users
WHERE LOWER(email) = 'aman@example.com';
```

An expression index may help:

```sql
CREATE INDEX idx_users_email_lower
ON users(LOWER(email));
```

Now the index matches the expression used by the query.

## 19.3 Example — Prefix Search

A pattern such as:

```sql
WHERE name LIKE 'Ama%'
```

may be able to use a suitable B-tree index.

However, index usage depends on collation, operator class, query form and planner decisions.

For some non-`C` collations, a pattern-operator-class index may be needed.

Example:

```sql
CREATE INDEX idx_students_name_pattern
ON query_lab.students (name text_pattern_ops);
```

This is a specialised index option for pattern matching.

Do not create it automatically without checking your workload and collation requirements.

## 19.4 Leading Wildcard

Consider:

```sql
WHERE name LIKE '%man%'
```

The leading wildcard makes ordinary B-tree prefix navigation difficult.

For large text-search workloads, PostgreSQL's trigram extension can be useful.

Example:

```sql
CREATE EXTENSION IF NOT EXISTS pg_trgm;
```

Create an appropriate GIN index:

```sql
CREATE INDEX idx_students_name_trgm
ON query_lab.students
USING GIN (name gin_trgm_ops);
```

Now PostgreSQL can potentially use trigram indexing for substring searches.

The planner must still decide whether the index is beneficial.

### Engineering Insight

The best query is not necessarily the shortest query.

The best query expresses the correct requirement while allowing efficient execution where possible.

---

# 🔬 20. How to Investigate Filtering Performance

Use EXPLAIN:

```sql
EXPLAIN
SELECT *
FROM query_lab.students
WHERE name LIKE 'A%';
```

To inspect actual execution:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM query_lab.students
WHERE name LIKE 'A%';
```

Investigate:

- Estimated rows.
- Actual rows.
- Scan type.
- Filter conditions.
- Index conditions.
- Buffer hits.
- Buffer reads.
- Execution time.

Remember:

- EXPLAIN ANALYZE executes the query.
- Small tables may use sequential scans.
- An index does not guarantee an index scan.
- Cost values are not milliseconds.
- A function-based predicate may need an expression index.
- A leading-wildcard search may require another indexing strategy.

These concepts connect directly to Modules 05–08.

---

# 🏢 21. Industry Case Study — Search Engine for a University Portal

Imagine you are building a university portal.

Users can search for students using:

- Name.
- Email.
- Department.
- City.
- Age range.

A typical request may look like:

```text
Name: Starts with "A"
City: Lucknow or Delhi
Age: 18–22
Department: 10 or 20
Email: Must be available
```

A possible SQL query:

```sql
SELECT
    student_id,
    name,
    email,
    city,
    age
FROM query_lab.students
WHERE name ILIKE 'A%'
AND city IN ('Lucknow', 'Delhi')
AND age BETWEEN 18 AND 22
AND department_id = ANY(
    ARRAY[10, 20]
)
AND email IS NOT NULL
ORDER BY name, student_id
LIMIT 20;
```

## 21.1 Engineering Questions

Before deploying this feature, ask:

1. Can the query return duplicate records?
2. What happens when age is NULL?
3. What happens when city is NULL?
4. Can a user supply a malicious search pattern?
5. Is the result ordering deterministic?
6. Is the result size limited?
7. Are useful indexes available?
8. Is the query plan efficient?
9. Can pagination handle large datasets?
10. Are application parameters bound safely?

A professional engineer thinks beyond whether the SQL statement executes.

---

# 🔐 22. Application Security — Parameterised Queries

Never construct SQL by directly inserting untrusted user input into SQL text.

Dangerous example:

```python
query = (
    "SELECT * FROM users "
    "WHERE email = '" + user_email + "'"
)
```

If the input contains specially crafted SQL syntax, it may alter the query's meaning.

This creates SQL injection risk.

Use parameterised queries instead.

Example using Python and psycopg:

```python
email = "aman@example.com"

cursor.execute(
    """
    SELECT student_id, name, email
    FROM query_lab.students
    WHERE email = %s
    """,
    (email,)
)
```

The driver binds the value separately from the SQL statement.

This is safer than concatenating user input into SQL.

### Important Distinction

A parameter represents a value.

It generally cannot replace arbitrary SQL syntax such as a table name, column name or keyword.

For dynamic identifiers, use the database driver's identifier-composition facilities and allow-list validation.

Never assume parameterisation makes every kind of dynamic SQL safe.

---

# 🧪 23. Practical Laboratory — Build a Search Console

Now build a small search-engine laboratory.

## Lab Objective

Create a collection of reusable SQL queries for searching student information.

### Task 1 — Age Range

Find students between 18 and 22.

```sql
SELECT *
FROM query_lab.students
WHERE age BETWEEN 18 AND 22;
```

### Task 2 — Multiple Cities

Find students from Lucknow, Delhi and Jaipur.

```sql
SELECT *
FROM query_lab.students
WHERE city IN (
    'Lucknow',
    'Delhi',
    'Jaipur'
);
```

### Task 3 — Prefix Search

Find names beginning with A.

```sql
SELECT *
FROM query_lab.students
WHERE name LIKE 'A%';
```

### Task 4 — Case-Insensitive Search

Find names beginning with a, regardless of case.

```sql
SELECT *
FROM query_lab.students
WHERE name ILIKE 'a%';
```

### Task 5 — Email Domain

Find students using Gmail addresses.

```sql
SELECT *
FROM query_lab.students
WHERE email ILIKE '%@gmail.com';
```

### Task 6 — Regular Expression

Find names beginning with A or R.

```sql
SELECT *
FROM query_lab.students
WHERE name ~ '^(A|R)';
```

### Task 7 — Existing Department

Find students whose department exists.

```sql
SELECT *
FROM query_lab.students AS s
WHERE EXISTS (
    SELECT 1
    FROM query_lab.departments AS d
    WHERE d.department_id = s.department_id
);
```

### Task 8 — Missing Department

Find students without a matching department.

```sql
SELECT *
FROM query_lab.students AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM query_lab.departments AS d
    WHERE d.department_id = s.department_id
);
```

### Task 9 — Combined Search

```sql
SELECT
    student_id,
    name,
    age,
    city,
    email
FROM query_lab.students
WHERE age BETWEEN 18 AND 22
AND city IN ('Lucknow', 'Delhi')
AND name ILIKE 'a%'
AND email IS NOT NULL
ORDER BY name, student_id;
```

### Task 10 — Investigate Performance

Run:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM query_lab.students
WHERE name ILIKE 'a%';
```

Record the actual plan produced by your PostgreSQL installation.

Do not copy a fabricated plan or assume an index will be selected.

---

# ⚠️ 24. Common Mistakes and Engineering Traps

| Mistake | Correct understanding |
|---|---|
| BETWEEN excludes boundaries | BETWEEN includes both boundaries |
| IN is always equivalent to ordinary equality logic | NULL can change its result |
| NOT IN is safe with every subquery | NULL can cause unexpected UNKNOWN results |
| LIKE is always case-insensitive | PostgreSQL LIKE is ordinarily case-sensitive |
| ILIKE is standard SQL | ILIKE is PostgreSQL-specific |
| `%` means one character | `%` means any sequence of characters |
| `_` means any sequence | `_` means exactly one character |
| SIMILAR TO is identical to POSIX regex | Their pattern semantics differ |
| ANY requires every comparison to succeed | ANY needs at least one TRUE result |
| ALL requires one successful comparison | ALL requires every comparison to be TRUE |
| EXISTS counts matching rows | EXISTS checks whether at least one row exists |
| NOT EXISTS and NOT IN always behave identically | NULL semantics can differ |
| Indexes always accelerate LIKE | Index usage depends on pattern and index design |
| A query that runs is necessarily safe | SQL injection and performance still matter |

---

# 🎓 25. AKTU Semester Examination Preparation

## Important Definitions

**1. Predicate**

An expression used to test whether a condition is satisfied.

**2. BETWEEN**

A SQL predicate that tests whether a value lies within an inclusive range.

**3. IN**

A predicate that checks whether an expression matches one of the specified values.

**4. LIKE**

A pattern-matching operator that uses `%` and `_` wildcards.

**5. ILIKE**

PostgreSQL's case-insensitive pattern-matching operator.

**6. SIMILAR TO**

A PostgreSQL-supported SQL pattern-matching operator with regular-expression-like features.

**7. Regular Expression**

A formal pattern used to describe and match strings.

**8. ANY**

A comparison construct that evaluates whether at least one comparison satisfies the condition.

**9. ALL**

A comparison construct that requires all comparisons to satisfy the condition.

**10. EXISTS**

A predicate that checks whether a subquery returns at least one row.

**11. NOT EXISTS**

A predicate that checks whether a subquery returns no rows.

**12. Sargability**

The property of a predicate that allows it to be used effectively as a search condition, often with an index.

## Important Questions

1. Explain BETWEEN with examples.
2. Explain IN and NOT IN.
3. Why can NULL cause problems with NOT IN?
4. Differentiate LIKE and ILIKE.
5. Explain the `%` and `_` wildcard characters.
6. Explain SIMILAR TO.
7. Explain POSIX regular-expression operators.
8. Differentiate ANY and ALL.
9. Explain EXISTS and NOT EXISTS.
10. Differentiate NOT IN and NOT EXISTS.
11. What is sargability?
12. Explain index-friendly predicates.
13. Explain SQL injection and parameterised queries.
14. Discuss NULL behaviour in advanced SQL predicates.

## Diagram Practice

Draw:

- Predicate evaluation.
- BETWEEN range.
- IN matching.
- LIKE wildcard patterns.
- ANY vs ALL.
- EXISTS evaluation.
- NOT EXISTS evaluation.
- Sargable vs non-sargable query concept.
- SQL filtering workflow.

---

# 🧠 26. GATE Preparation — Logical Reasoning

### Question 1

What does:

```sql
age BETWEEN 18 AND 22
```

mean?

**Answer:**

```text
age >= 18 AND age <= 22
```

### Question 2

What happens if a NOT IN list contains NULL?

**Answer:** A comparison that otherwise has no match may evaluate to UNKNOWN, causing the row to be excluded by WHERE.

### Question 3

Which LIKE wildcard represents zero or more characters?

**Answer:** `%`.

### Question 4

Which LIKE wildcard represents exactly one character?

**Answer:** `_`.

### Question 5

What is the difference between ANY and ALL?

**Answer:**

- ANY requires at least one TRUE comparison.
- ALL requires every comparison to be TRUE.

### Question 6

What does EXISTS check?

**Answer:** Whether the subquery returns at least one row.

### Question 7

Does EXISTS count matching rows?

**Answer:** No.

### Question 8

Why can NOT EXISTS be safer than NOT IN for nullable subquery results?

**Answer:** NOT EXISTS does not suffer from the same NULL-poisoning behaviour caused by NULL values in a NOT IN result list.

---

# 🧪 27. Independent Engineering Challenges

Do not simply copy the queries.

Try to construct them independently.

## Challenge A — Scholarship Search

Find students aged between 18 and 22 from Lucknow or Delhi.

## Challenge B — Name Discovery

Find all students whose names contain the letters `an`, ignoring case.

## Challenge C — Registration Search

Find registration codes beginning with `CSE-` and ending with exactly four digits.

## Challenge D — Department Investigation

Find students whose department IDs are not present in the departments table.

Handle NULL department IDs explicitly.

## Challenge E — NOT IN Trap

Create a subquery that returns at least one NULL value.

Demonstrate how NOT IN behaves.

Then rewrite the query using NOT EXISTS.

Explain the difference.

## Challenge F — ANY vs ALL

Given:

```sql
SELECT *
FROM query_lab.students
WHERE age > ANY(
    ARRAY[18, 20, 22]
);
```

Explain which students can qualify.

Then compare with:

```sql
SELECT *
FROM query_lab.students
WHERE age > ALL(
    ARRAY[18, 20, 22]
);
```

## Challenge G — Query Optimisation

Create an index on a text column.

Compare:

```sql
WHERE name = 'Aman'
```

with:

```sql
WHERE LOWER(name) = 'aman'
```

Investigate whether an expression index changes the plan.

Do not assume the planner will use the index on a tiny table.

## Challenge H — Secure Search API

Design a parameterised query for a search form where users can enter a name prefix.

Explain how you would prevent SQL injection and handle wildcard characters.

---

# 🏆 28. Mastery Checklist

| Competency | Evidence |
|---|---|
| Predicate fundamentals | Explain TRUE, FALSE and UNKNOWN |
| BETWEEN | Apply inclusive range conditions |
| IN | Search across multiple values |
| NOT IN | Explain NULL-related problems |
| LIKE | Construct wildcard patterns |
| ILIKE | Perform case-insensitive matching |
| Escaping | Search for literal wildcard characters |
| SIMILAR TO | Write SQL-style pattern expressions |
| POSIX Regex | Construct structured text patterns |
| ANY | Evaluate array and subquery comparisons |
| ALL | Evaluate universal comparisons |
| EXISTS | Check matching row existence |
| NOT EXISTS | Find missing relationships |
| Precedence | Construct unambiguous predicates |
| Sargability | Recognise index-friendly expressions |
| Performance | Investigate query plans |
| Security | Use parameterised SQL |

**Mastery requirement:** You should be able to translate a real search requirement into a correct predicate, explain its NULL behaviour, identify possible performance issues and implement it safely in an application. 🧠

---

# 🔗 29. Knowledge Bridge — Next Module

We can now retrieve records using increasingly sophisticated conditions.

But imagine the university asks:

> Show each student's name together with their department name.

The student table contains:

```text
student_id
name
department_id
```

The department table contains:

```text
department_id
department_name
```

The department name is stored in a different table.

How do we retrieve both pieces of information together?

We need to combine relations.

This introduces one of the most important concepts in relational database engineering.

## Next Module 23

**SQL Joins and Multi-Table Query Engineering** 🔗

We will explore:

1. Why joins are necessary.
2. Cartesian products.
3. INNER JOIN.
4. LEFT JOIN.
5. RIGHT JOIN.
6. FULL OUTER JOIN.
7. CROSS JOIN.
8. SELF JOIN.
9. NATURAL JOIN.
10. Equi joins and theta joins.
11. Multi-table joins.
12. Join conditions and NULL behaviour.
13. Join order and query plans.
14. Hash Join, Merge Join and Nested Loop Join.
15. Real-world relational data integration.

---

# ❤️ Final Message — Think Like a Search Engineer

A database is not just a place where information is stored.

It is an engine that evaluates logical conditions over structured data.

BETWEEN understands ranges.

IN understands membership.

LIKE understands simple text patterns.

Regular expressions understand richer text structures.

ANY and ALL express quantified comparisons.

EXISTS checks whether related information is present.

NOT EXISTS helps discover missing relationships.

Sargability connects logical correctness with physical query performance.

And parameterised queries help protect applications from SQL injection.

**Your goal is not to memorise operators; your goal is to understand how to express a real-world requirement precisely enough that the database returns exactly the intended records.** 🚀

Now go make PostgreSQL work for you instead of making yourself work for PostgreSQL. 😂🐘
