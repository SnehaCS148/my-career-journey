# SQLite L1 — Module 03 🐍
# SQLite Data Types, SQL Semantics and Query Engineering 🧠

> 🏛️ Subject: 04 — Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🏆 Tier: A — Deep Engineering  
> 🎯 Level: L1 — Understand  
> 📚 Module: 03 of 05  
> 🔬 Focus: Dynamic Typing, Storage Classes, Type Affinity, SQL Expressions, Query Semantics and Advanced SQL

---

# 1. The Big Question — Does SQLite Understand Data Types Differently? 🤔

Imagine you create this table:

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT,
    marks REAL
);
```

You have told SQLite:

- `student_id` should have INTEGER affinity. 🔢
- `name` should have TEXT affinity. 📝
- `marks` should have REAL affinity. 📊

Now insert this:

```sql
INSERT INTO students
VALUES (101, 'Aman', 85.5);
```

Everything looks normal. 😎

But now try:

```sql
INSERT INTO students
VALUES ('102', 'Riya', '91.5');
```

Will SQLite accept it? 🤔

Usually, yes! 😲

SQLite has a flexible type system in which the type belongs primarily to the stored value rather than being rigidly fixed by the column declaration. 🧠

This is called **dynamic typing**. 🐍

But don't misunderstand this as "SQLite ignores data types." 😂

SQLite still has storage classes, type affinity, conversion rules, comparison rules and optional STRICT tables. 🔐

Let's decode the entire system.

---

# 2. Static Typing vs Dynamic Typing 🔢

Before understanding SQLite, let's understand two approaches to data typing. 🧠

## 2.1 Static typing

Imagine a box labelled INTEGER. 📦

You are expected to store integer values in that box. 🔢

In a statically typed database system, a column has a declared type that strongly constrains the values it accepts, subject to the system's conversion rules. 🔐

Conceptually:

```text
INTEGER COLUMN
      |
      v
+-------------+
| 101         |
| 102         |
| 103         |
+-------------+
```

The database enforces the column's type rules. 🧠

## 2.2 Dynamic typing

Now imagine a flexible box. 📦

The box has a preferred category, but the individual objects can retain different types. 🧩

SQLite normally uses this approach. 🐍

Conceptually:

```text
          SQLITE COLUMN
                |
       +--------+--------+
       |        |        |
       v        v        v
    INTEGER    TEXT     REAL
       |        |        |
       v        v        v
      101      "Aman"   85.5
```

A SQLite column can contain values with different storage classes, depending on its affinity and the values inserted. 🧠

## 2.3 Comparison

| Feature | Traditional rigid typing | SQLite ordinary tables |
|---|---|---|
| Type association | Primarily column | Primarily individual value |
| Type enforcement | Usually strict | Affinity-based conversion |
| Mixed storage classes | Generally restricted | Possible |
| Conversion | System-defined | Affinity and expression rules |
| Flexible data handling | More restricted | More flexible |

**Important:** SQLite's ordinary typing model is flexible, but STRICT tables provide stronger type enforcement. 🔐

---

# 3. SQLite's Five Storage Classes — The Five Fundamental Characters 🎭

SQLite defines five fundamental storage classes. 🧠

```text
             SQLITE STORAGE CLASSES
                       |
       +---------------+---------------+
       |       |       |       |       |
       v       v       v       v       v
      NULL  INTEGER   REAL   TEXT    BLOB
```

Let's meet each one individually. 😎

## 3.1 NULL — Absence of a Value 🕳️

NULL represents the absence of a value or an unknown value, depending on the application's meaning. 🧠

Example:

```sql
INSERT INTO students
VALUES (101, 'Aman', NULL);
```

This means the marks value is currently absent or unknown. 📭

It does not mean zero. ⚠️

It does not mean an empty string. ⚠️

It does not mean false. ⚠️

### Compare these values

| Value | Meaning |
|---|---|
| `NULL` | Missing or unknown value |
| `0` | Numeric zero |
| `''` | Empty text string |
| `'0'` | Text containing the character zero |

These values are not interchangeable. 🧠

## 3.2 INTEGER — Whole Numbers 🔢

INTEGER stores signed integer values. 📊

Examples:

```sql
INSERT INTO students
VALUES (101, 'Aman', 85);
```

Other examples:

```text
0
1
-25
500
100000
```

SQLite uses signed integer storage represented internally using 1, 2, 3, 4, 6 or 8 bytes in its database record format, depending on the value. 🔬

The general SQLite INTEGER range is:

```text
-9223372036854775808
        to
 9223372036854775807
```

This is a signed 64-bit integer range. 🧠

## 3.3 REAL — Floating-Point Numbers 📈

REAL represents floating-point numerical values. 🔢

Examples:

```text
85.5
3.14159
-12.75
0.0001
```

SQLite stores REAL values using IEEE 754 binary64 floating-point representation. 🔬

### Important precision warning ⚠️

Floating-point numbers cannot represent every decimal fraction exactly. 🧠

For example, decimal `0.1` has no exact finite binary floating-point representation. 🔢

Therefore, financial calculations should generally avoid relying on ordinary floating-point representation for exact decimal currency values. 💰

For money, consider storing integer minor units, such as paise, or use a carefully designed decimal representation. 🔐

## 3.4 TEXT — Textual Information 📝

TEXT stores character data. 🧠

Examples:

```text
Aman
Database Engineering
Kanpur
SQLite
```

SQLite supports text encodings including UTF-8 and UTF-16. 🌍

Example:

```sql
INSERT INTO students
VALUES (101, 'Aman', 'Eighty Five');
```

The third value is TEXT, not numeric data. 📝

## 3.5 BLOB — Binary Large Object 📦

BLOB stores binary data exactly as supplied. 🔬

Examples include:

- Images.
- Audio fragments.
- Compressed files.
- Arbitrary binary payloads.
- Cryptographic material.

Example:

```sql
CREATE TABLE files (
    file_id INTEGER PRIMARY KEY,
    file_data BLOB
);
```

A BLOB is not interpreted as ordinary text or a number by the storage class itself. 🧠

---

# 4. Storage Classes vs Declared Data Types — Don't Confuse Them! ⚠️

This distinction is extremely important. 🧠

Consider:

```sql
CREATE TABLE demo (
    value INTEGER
);
```

Here, `INTEGER` is the declared type of the column. 📝

Now insert:

```sql
INSERT INTO demo(value)
VALUES ('123');
```

Because the column has INTEGER affinity, SQLite will normally convert the numeric-looking text into an INTEGER value when the conversion is lossless and permitted by its rules. 🔄

Let's inspect:

```sql
SELECT
    value,
    typeof(value)
FROM demo;
```

Expected result:

```text
123 | integer
```

The `typeof()` function reports the storage class of the evaluated value. 🔬

Now consider:

```sql
INSERT INTO demo(value)
VALUES ('hello');
```

The value may remain TEXT because it cannot be converted into a numeric value. 🧠

Inspect again:

```sql
SELECT
    value,
    typeof(value)
FROM demo;
```

Expected result:

```text
123   | integer
hello | text
```

This is a practical demonstration of SQLite's flexible type system. 🐍

---

# 5. Type Affinity — The Column's Personality 🧠

Imagine every column has a preferred personality. 😂

One column prefers numbers. 🔢

Another prefers text. 📝

Another prefers floating-point numbers. 📈

This preference is called **type affinity**. 🧠

Type affinity influences how SQLite converts values when they are stored in a column. 🔄

It does not always impose an absolute restriction on the storage class. ⚠️

SQLite has five affinity categories:

1. INTEGER affinity.
2. TEXT affinity.
3. BLOB affinity.
4. REAL affinity.
5. NUMERIC affinity.

## 5.1 INTEGER affinity 🔢

Example declarations:

```sql
INTEGER
INT
BIGINT
SMALLINT
```

These declarations generally produce INTEGER affinity. 🧠

Example:

```sql
CREATE TABLE integer_demo (
    value INTEGER
);

INSERT INTO integer_demo
VALUES ('250');
```

Inspect:

```sql
SELECT value, typeof(value)
FROM integer_demo;
```

The numeric-looking text is normally stored as INTEGER. 🔍

## 5.2 TEXT affinity 📝

Example declarations:

```sql
TEXT
VARCHAR(100)
CHAR(20)
CLOB
```

These generally produce TEXT affinity. 🧠

Example:

```sql
CREATE TABLE text_demo (
    value TEXT
);

INSERT INTO text_demo
VALUES (250);
```

SQLite normally converts the number to text when storing it in this column. 🔄

Inspect:

```sql
SELECT value, typeof(value)
FROM text_demo;
```

Expected storage class:

```text
text
```

## 5.3 BLOB affinity 📦

A column declared with no type or with a declaration that results in BLOB affinity does not apply ordinary affinity conversions. 🧠

Example:

```sql
CREATE TABLE blob_demo (
    value BLOB
);
```

The inserted value generally retains its original storage class. 🔬

## 5.4 REAL affinity 📈

Example:

```sql
CREATE TABLE real_demo (
    value REAL
);
```

Numeric values are converted towards REAL representation where appropriate. 🔢

Example:

```sql
INSERT INTO real_demo
VALUES (25);
```

Inspect:

```sql
SELECT value, typeof(value)
FROM real_demo;
```

The stored value is generally reported as REAL. 🧠

## 5.5 NUMERIC affinity 🔢

NUMERIC affinity attempts to store values using an appropriate numeric representation when possible. 🧠

Example:

```sql
CREATE TABLE numeric_demo (
    value NUMERIC
);
```

Now insert:

```sql
INSERT INTO numeric_demo
VALUES ('250');
```

It will normally be stored as INTEGER. 🔬

Insert:

```sql
INSERT INTO numeric_demo
VALUES ('250.75');
```

It will normally be stored as REAL. 📈

Insert:

```sql
INSERT INTO numeric_demo
VALUES ('hello');
```

It remains TEXT. 📝

---

# 6. How SQLite Determines Column Affinity 🔬

SQLite uses the declared type name to determine affinity. 🧠

The rules are based on the declared type's text and have a defined order. ⚙️

| Declaration condition | Resulting affinity |
|---|---|
| Contains `INT` | INTEGER |
| Contains `CHAR`, `CLOB` or `TEXT` | TEXT |
| Contains `BLOB` or no declared type | BLOB |
| Contains `REAL`, `FLOA` or `DOUB` | REAL |
| Otherwise | NUMERIC |

### Interesting experiment 😂

What affinity does this produce?

```sql
CREATE TABLE strange_demo (
    value FLOATING POINT
);
```

You might expect REAL because it contains FLOATING. 🤔

But the declaration contains `INT` in `POINT`, and INTEGER affinity has higher precedence in SQLite's affinity rules. 😲

Therefore, the affinity is INTEGER. 🧠

This is why understanding the actual rules is more useful than guessing from type names. 🔬

---

# 7. STRICT Tables — When You Want Stronger Type Enforcement 🔐

SQLite introduced STRICT tables in version 3.37.0. 🐍

STRICT tables provide stronger type enforcement than ordinary tables. 🧠

Example:

```sql
CREATE TABLE strict_students (
    student_id INTEGER,
    name TEXT,
    marks REAL
) STRICT;
```

Now SQLite restricts column types to the permitted STRICT type names and checks that inserted values are compatible with the declared types. 🔐

### Ordinary versus STRICT tables

| Feature | Ordinary table | STRICT table |
|---|---|---|
| Dynamic typing | Yes | More restricted |
| Type affinity | Yes | Yes |
| Type enforcement | Flexible | Stronger |
| Arbitrary declared type names | Broadly supported | Restricted |
| Invalid type values | May remain in another storage class | Rejected if incompatible |

STRICT tables support these declared types:

- INT.
- INTEGER.
- REAL.
- TEXT.
- BLOB.
- ANY.

### Important: ANY in STRICT tables

In a STRICT table, ANY preserves the inserted value and its storage class without applying the ordinary coercion behaviour associated with other affinities. 🧠

Example:

```sql
CREATE TABLE strict_demo (
    value ANY
) STRICT;

INSERT INTO strict_demo
VALUES ('000123');
```

The value remains TEXT rather than being converted to INTEGER. 🔬

### Compatibility warning ⚠️

STRICT tables require SQLite 3.37.0 or later. 🐍

Always check the actual SQLite version before using version-dependent features. 🔍

---

# 8. BOOLEAN in SQLite — Is TRUE Actually a Boolean? 🤔

SQLite does not have a separate Boolean storage class. 🧠

Instead, Boolean values are generally represented using INTEGER values. 🔢

Common convention:

```text
TRUE  = 1
FALSE = 0
```

Example:

```sql
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username TEXT,
    is_active INTEGER
);
```

Insert:

```sql
INSERT INTO users
VALUES (1, 'aman', TRUE);
```

SQLite recognises TRUE and FALSE as Boolean literals represented numerically. 🧠

But ordinary INTEGER affinity does not restrict the column to only zero and one. ⚠️

To enforce that rule:

```sql
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username TEXT NOT NULL,
    is_active INTEGER NOT NULL
        CHECK (is_active IN (0, 1))
);
```

Now only 0 and 1 are accepted as non-NULL values for `is_active`. 🔐

---

# 9. DATE and TIME — Does SQLite Have Dedicated Date Types? 📅

SQLite does not have dedicated DATE or TIME storage classes. 🧠

Instead, date and time values can be represented using:

1. TEXT.
2. REAL.
3. INTEGER.

Let's understand each representation. 🔬

## 9.1 TEXT representation 📝

Example:

```text
2026-12-20
```

Date and time:

```text
2026-12-20 14:30:00
```

A consistent ISO-style representation can be convenient for sorting and readability. 📅

## 9.2 REAL representation 📈

SQLite supports Julian day numbers as a date/time representation. 🧠

Example:

```sql
SELECT julianday('2026-12-20');
```

The result is a numerical representation of the date. 🔢

## 9.3 INTEGER representation 🔢

Applications commonly store Unix timestamps as integer seconds or milliseconds. 🕒

Example:

```sql
SELECT unixepoch('2026-12-20');
```

The exact representation must be documented by the application. 📚

### Which representation should we choose?

| Representation | Advantages | Considerations |
|---|---|---|
| TEXT | Readable and convenient | Consistent formatting required |
| INTEGER | Efficient numeric comparison | Unit and timezone must be documented |
| REAL | Supports Julian-day calculations | Floating-point precision considerations |

### Timezone warning ⚠️

SQLite's date/time functions do not magically know your application's intended timezone. 🧠

For globally distributed applications, storing UTC timestamps or consistently documented Unix timestamps is often a practical approach. 🌍

Convert to local time at the application or presentation layer when required. 🕒

---

# 10. Type Conversion and CAST — Changing Data Representation 🔄

SQLite provides the `CAST` expression to explicitly convert values. 🧠

Example:

```sql
SELECT CAST('123' AS INTEGER);
```

Result:

```text
123
```

Another example:

```sql
SELECT CAST(85.75 AS INTEGER);
```

The fractional portion is discarded:

```text
85
```

Casting is not the same as rounding. ⚠️

For rounding:

```sql
SELECT ROUND(85.75);
```

Result:

```text
86.0
```

## 10.1 More examples

```sql
SELECT CAST(100 AS TEXT);
```

```sql
SELECT CAST('12.5' AS REAL);
```

```sql
SELECT CAST('hello' AS INTEGER);
```

SQLite conversion rules can produce surprising results for values that are not valid numeric representations. 🔬

Therefore, validate application input instead of assuming every CAST guarantees meaningful data. 🔐

---

# 11. SQL NULL — The Most Misunderstood Value 🕳️

Let's investigate one of the most important SQL concepts. 🧠

Suppose a student's marks have not been entered yet. 📭

We store:

```sql
NULL
```

Now consider:

```sql
SELECT NULL = NULL;
```

What do you expect? 🤔

Many beginners answer TRUE. 😅

But SQL uses three-valued logic, so the result is NULL, meaning UNKNOWN. 🧠

## 11.1 Three-valued logic

SQL conditions can evaluate to:

- TRUE.
- FALSE.
- UNKNOWN.

Visualise it:

```text
              SQL LOGIC
                  |
       +----------+----------+
       |          |          |
       v          v          v
      TRUE      FALSE     UNKNOWN
       |          |          |
       v          v          v
     Known     Known      NULL-
     match     failure    related
```

## 11.2 Why does NULL produce UNKNOWN?

Consider:

```sql
SELECT 100 > NULL;
```

We do not know the value being compared. 🤷‍♂️

Therefore, the result is UNKNOWN. 🧠

Similarly:

```sql
SELECT NULL = 10;
```

Result: UNKNOWN. 🔍

## 11.3 The wrong way to search for NULL

Incorrect:

```sql
SELECT *
FROM students
WHERE marks = NULL;
```

This does not correctly identify NULL values because the comparison evaluates to UNKNOWN. ⚠️

Correct:

```sql
SELECT *
FROM students
WHERE marks IS NULL;
```

And:

```sql
SELECT *
FROM students
WHERE marks IS NOT NULL;
```

## 11.4 COALESCE

COALESCE returns the first non-NULL argument. 🧠

Example:

```sql
SELECT COALESCE(NULL, NULL, 85, 90);
```

Result:

```text
85
```

Practical example:

```sql
SELECT
    name,
    COALESCE(marks, 0) AS displayed_marks
FROM students;
```

Remember that replacing missing marks with zero for display does not mean the student actually scored zero. ⚠️

## 11.5 NULLIF

NULLIF returns NULL if its two arguments are equal; otherwise, it returns the first argument. 🧠

Example:

```sql
SELECT NULLIF(10, 10);
```

Result:

```text
NULL
```

Another example:

```sql
SELECT NULLIF(10, 20);
```

Result:

```text
10
```

## 11.6 NULL-safe equality

SQLite supports the `IS` operator and the `IS NOT` operator, which have NULL-aware comparison behaviour. 🧠

Example:

```sql
SELECT NULL IS NULL;
```

Result:

```text
1
```

SQLite also supports the `IS NOT DISTINCT FROM` and `IS DISTINCT FROM` forms in modern releases. 🔬

---

# 12. SQL Operators — The Language of Expressions 🧮

SQL expressions combine values, columns, operators and functions. 🧠

Let's understand the major operator families. 🚀

## 12.1 Arithmetic operators 🔢

| Operator | Meaning |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Remainder |

Examples:

```sql
SELECT 10 + 5;
```

```sql
SELECT 10 - 5;
```

```sql
SELECT 10 * 5;
```

```sql
SELECT 10 / 2;
```

```sql
SELECT 10 % 3;
```

### Important integer division behaviour

```sql
SELECT 5 / 2;
```

With integer operands, SQLite performs integer division, producing:

```text
2
```

For floating-point division:

```sql
SELECT 5.0 / 2;
```

Result:

```text
2.5
```

## 12.2 Comparison operators ⚖️

| Operator | Meaning |
|---|---|
| `=` | Equal |
| `!=` | Not equal |
| `<>` | Not equal |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal |
| `<=` | Less than or equal |

Example:

```sql
SELECT *
FROM students
WHERE marks >= 80;
```

## 12.3 Logical operators 🧠

| Operator | Purpose |
|---|---|
| AND | Both conditions must be TRUE |
| OR | At least one condition must be TRUE |
| NOT | Logical negation |

Example:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
AND marks >= 80;
```

## 12.4 IN operator 🎯

Checks whether an expression matches one of the listed values.

```sql
SELECT *
FROM students
WHERE department IN ('CSE', 'IT');
```

## 12.5 BETWEEN operator 📏

Checks whether a value falls within an inclusive range.

```sql
SELECT *
FROM students
WHERE marks BETWEEN 60 AND 90;
```

Both endpoints are included. 🧠

## 12.6 LIKE operator 🔎

Performs pattern matching.

```sql
SELECT *
FROM students
WHERE name LIKE 'A%';
```

Here:

- `%` means zero or more characters.
- `_` means exactly one character.

## 12.7 GLOB operator 🔍

SQLite also supports GLOB pattern matching.

```sql
SELECT *
FROM students
WHERE name GLOB 'A*';
```

GLOB uses a different pattern syntax from LIKE and is case-sensitive in its standard behaviour. 🔬

## 12.8 EXISTS operator 🧩

EXISTS checks whether a subquery returns at least one row.

```sql
SELECT *
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM enrolments AS e
    WHERE e.student_id = s.student_id
);
```

This retrieves students having at least one enrolment. 🎓

---

# 13. CASE Expressions — Teaching SQL to Make Decisions 🤖

Imagine you want to classify students based on their marks. 🎓

You could write separate application logic. 🧠

But SQL also supports conditional expressions. ⚙️

Example:

```sql
SELECT
    name,
    marks,
    CASE
        WHEN marks >= 90 THEN 'Excellent'
        WHEN marks >= 75 THEN 'Very Good'
        WHEN marks >= 60 THEN 'Good'
        WHEN marks >= 40 THEN 'Pass'
        ELSE 'Needs Improvement'
    END AS performance
FROM students;
```

Example output:

| Name | Marks | Performance |
|---|---:|---|
| Aman | 95 | Excellent |
| Riya | 82 | Very Good |
| Arjun | 67 | Good |
| Sneha | 35 | Needs Improvement |

CASE evaluates conditions in order and returns the result associated with the first matching branch. 🧠

### Simple CASE

```sql
SELECT
    name,
    CASE department
        WHEN 'CSE' THEN 'Computer Science'
        WHEN 'IT' THEN 'Information Technology'
        ELSE 'Other'
    END AS department_name
FROM students;
```

---

# 14. SQL Functions — Built-in Tools for Data Processing 🧰

Functions help transform, analyse and calculate data. 🧠

SQLite provides many built-in functions, and some functionality depends on compile-time options or extensions. ⚙️

## 14.1 String functions 📝

### LENGTH()

```sql
SELECT LENGTH('SQLite');
```

Result:

```text
6
```

For TEXT, SQLite's LENGTH counts Unicode code points rather than bytes. 🔬

### UPPER()

```sql
SELECT UPPER('sqlite');
```

### LOWER()

```sql
SELECT LOWER('SQLITE');
```

### SUBSTR()

```sql
SELECT SUBSTR('DATABASE', 1, 4);
```

Result:

```text
DATA
```

### TRIM()

```sql
SELECT TRIM('   Aman   ');
```

## 14.2 Numeric functions 🔢

Examples:

```sql
SELECT ABS(-25);
```

```sql
SELECT ROUND(85.678, 2);
```

```sql
SELECT MAX(10, 20, 30);
```

```sql
SELECT MIN(10, 20, 30);
```

## 14.3 Aggregate functions 📊

Aggregate functions calculate results across multiple rows.

| Function | Purpose |
|---|---|
| COUNT() | Counts rows or non-NULL expressions |
| SUM() | Adds values |
| AVG() | Calculates average |
| MIN() | Finds minimum |
| MAX() | Finds maximum |

Example:

```sql
SELECT
    COUNT(*) AS total_students,
    AVG(marks) AS average_marks,
    MAX(marks) AS highest_marks,
    MIN(marks) AS lowest_marks
FROM students;
```

## 14.4 Conditional functions 🧠

```sql
SELECT IFNULL(NULL, 'Unknown');
```

Returns:

```text
Unknown
```

SQLite also provides COALESCE and NULLIF. 🔬

## 14.5 Date and time functions 📅

```sql
SELECT DATE('now');
```

```sql
SELECT TIME('now');
```

```sql
SELECT DATETIME('now');
```

```sql
SELECT STRFTIME('%Y', 'now');
```

These functions use SQLite's supported date/time formats and modifiers. 🕒

---

# 15. SELECT Query — The Heart of Database Retrieval 🔍

The SELECT statement retrieves information from a database. 🧠

Let's understand its major clauses. 📚

```sql
SELECT
    department,
    AVG(marks)
FROM students
WHERE marks IS NOT NULL
GROUP BY department
HAVING AVG(marks) >= 70
ORDER BY AVG(marks) DESC
LIMIT 5;
```

This query:

1. Reads the student table. 📖
2. Excludes rows with NULL marks. 🚫
3. Groups students by department. 🧩
4. Calculates department averages. 📊
5. Keeps groups with averages at least 70. 🎯
6. Sorts the results in descending order. 🔽
7. Returns at most five rows. 🏆

## 15.1 Logical processing order

A useful conceptual model for understanding SELECT is:

```text
             FROM
              |
              v
             WHERE
              |
              v
           GROUP BY
              |
              v
            HAVING
              |
              v
            SELECT
              |
              v
           DISTINCT
              |
              v
           ORDER BY
              |
              v
             LIMIT
```

This is a simplified logical explanation, not a promise about the engine's physical execution order. ⚠️

The query optimiser may choose a different physical execution strategy while preserving the required query semantics. 🧠

## 15.2 WHERE versus HAVING

WHERE filters individual rows before grouping. 🔍

HAVING filters groups after grouping. 📊

Example:

```sql
SELECT department, AVG(marks)
FROM students
WHERE marks IS NOT NULL
GROUP BY department
HAVING AVG(marks) > 70;
```

The WHERE clause removes rows with missing marks. 🧠

The HAVING clause removes groups whose average is not greater than 70. 🎯

---

# 16. GROUP BY — Turning Individual Rows into Groups 📊

Imagine you have 500 students across five departments. 🎓

You want the average marks of each department. 🧠

Without grouping, calculating every department separately would be inconvenient. 😵

GROUP BY organises rows into groups based on common values. 🧩

Example:

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM students
GROUP BY department;
```

Conceptually:

```text
ALL STUDENTS
     |
     v
GROUP BY DEPARTMENT
     |
 +---+---+---+
 |   |   |   |
 v   v   v   v
CSE  IT ECE ME
 |   |   |   |
 v   v   v   v
AVG AVG AVG AVG
```

## 16.1 COUNT(*) versus COUNT(column)

These behave differently when NULL exists. ⚠️

Example:

| Student | Marks |
|---|---:|
| Aman | 85 |
| Riya | NULL |
| Arjun | 90 |

```sql
SELECT COUNT(*)
FROM students;
```

Result:

```text
3
```

But:

```sql
SELECT COUNT(marks)
FROM students;
```

Result:

```text
2
```

COUNT(*) counts rows. 🧠

COUNT(marks) counts non-NULL marks values. 🎯

---

# 17. JOINs — Connecting Information from Different Tables 🔗

A relational database becomes powerful when tables can be connected. 🧠

Suppose:

### STUDENTS

| ID | Name | Department_ID |
|---:|---|---:|
| 1 | Aman | 10 |
| 2 | Riya | 20 |
| 3 | Arjun | 10 |

### DEPARTMENTS

| Department_ID | Name |
|---:|---|
| 10 | CSE |
| 20 | IT |
| 30 | ECE |

## 17.1 INNER JOIN

Returns rows that satisfy the join condition in both relations. 🔗

```sql
SELECT
    students.name,
    departments.name
FROM students
INNER JOIN departments
ON students.department_id = departments.department_id;
```

## 17.2 LEFT JOIN

Returns all rows from the left relation and matching rows from the right relation. 🧠

```sql
SELECT
    students.name,
    departments.name
FROM students
LEFT JOIN departments
ON students.department_id = departments.department_id;
```

If no matching department exists, right-side columns are NULL. 📭

## 17.3 CROSS JOIN

Returns the Cartesian product. 🧩

```sql
SELECT *
FROM students
CROSS JOIN departments;
```

## 17.4 Self JOIN

A table can be joined with itself. 🔄

Example:

```sql
SELECT
    employee.name AS employee,
    manager.name AS manager
FROM employees AS employee
LEFT JOIN employees AS manager
ON employee.manager_id = manager.employee_id;
```

## 17.5 Does SQLite support FULL OUTER JOIN?

Modern SQLite versions support RIGHT and FULL OUTER JOIN, beginning with SQLite 3.39.0. 🔬

For older versions, equivalent results can be constructed using combinations of LEFT JOIN and UNION patterns, with careful duplicate handling. ⚠️

Always verify the version in your environment. 🐍

---

# 18. Subqueries — Queries Inside Queries 🧩

A subquery is a query nested inside another SQL statement. 🧠

Example:

Find students whose marks are above the overall average. 🎓

```sql
SELECT *
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);
```

The inner query calculates the average. 📊

The outer query retrieves students whose marks exceed it. 🎯

## 18.1 Correlated subquery

A correlated subquery references values from the outer query. 🔗

Example:

```sql
SELECT *
FROM students AS s
WHERE marks > (
    SELECT AVG(marks)
    FROM students
    WHERE department = s.department
);
```

This retrieves students scoring above their department's average. 🧠

The inner query is logically related to the current outer row. 🔬

The optimiser may transform or execute the query using different physical strategies. ⚙️

---

# 19. CTEs — Making Complex Queries Readable 📚

CTE means Common Table Expression. 🧠

A CTE creates a named temporary result within the scope of a single SQL statement. 🧩

Example:

```sql
WITH high_performers AS (
    SELECT *
    FROM students
    WHERE marks >= 85
)
SELECT *
FROM high_performers;
```

Instead of writing a complex query as one large expression, we can divide it into understandable steps. 🧠

## 19.1 Multiple CTEs

```sql
WITH
student_stats AS (
    SELECT
        department,
        AVG(marks) AS average_marks
    FROM students
    GROUP BY department
),

top_departments AS (
    SELECT *
    FROM student_stats
    WHERE average_marks >= 75
)

SELECT *
FROM top_departments;
```

This improves logical organisation. 📚

## 19.2 Recursive CTEs

Recursive CTEs are useful when working with hierarchical structures. 🌳

Example: employee reporting hierarchy.

```sql
WITH RECURSIVE employee_tree AS (
    SELECT
        employee_id,
        name,
        manager_id,
        0 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.name,
        e.manager_id,
        et.level + 1
    FROM employees AS e
    JOIN employee_tree AS et
        ON e.manager_id = et.employee_id
)
SELECT *
FROM employee_tree;
```

The query starts with top-level employees and recursively discovers their subordinates. 🧠

Recursive queries need careful termination conditions and protection against cycles where the data model permits them. ⚠️

---

# 20. Window Functions — Calculations Without Collapsing Rows 🪟

This is one of the most powerful SQL features. 🔥

Imagine you want:

- Every student's marks.
- Their department average.
- Their position within the department.

A normal GROUP BY collapses rows into groups. 📊

A window function can calculate across related rows while keeping individual rows in the output. 🧠

Example:

```sql
SELECT
    name,
    department,
    marks,

    AVG(marks) OVER (
        PARTITION BY department
    ) AS department_average

FROM students;
```

Every student row remains present. 🎯

## 20.1 ROW_NUMBER()

```sql
SELECT
    name,
    marks,
    ROW_NUMBER() OVER (
        ORDER BY marks DESC
    ) AS position
FROM students;
```

Assigns sequential row numbers according to the specified ordering. 🔢

## 20.2 RANK()

```sql
SELECT
    name,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    ) AS ranking
FROM students;
```

Equal marks receive equal ranks, and subsequent ranks may contain gaps. 🏆

## 20.3 DENSE_RANK()

```sql
SELECT
    name,
    marks,
    DENSE_RANK() OVER (
        ORDER BY marks DESC
    ) AS ranking
FROM students;
```

Equal values share ranks without gaps between distinct rank values. 🎯

## 20.4 PARTITION BY versus GROUP BY

| GROUP BY | PARTITION BY |
|---|---|
| Produces grouped output | Defines window partitions |
| Usually reduces row count | Preserves individual output rows |
| Aggregates per group | Can calculate across related rows |
| Used for summary results | Used for analytical calculations |

---

# 21. Set Operations — Combining Query Results 🔗

Set operations combine compatible SELECT results. 🧠

## 21.1 UNION

Combines results and removes duplicates.

```sql
SELECT name FROM current_students
UNION
SELECT name FROM former_students;
```

## 21.2 UNION ALL

Combines results without removing duplicates.

```sql
SELECT name FROM current_students
UNION ALL
SELECT name FROM former_students;
```

## 21.3 INTERSECT

Returns rows common to both results.

```sql
SELECT student_id FROM course_a
INTERSECT
SELECT student_id FROM course_b;
```

## 21.4 EXCEPT

Returns rows from the first result that are absent from the second.

```sql
SELECT student_id FROM applicants
EXCEPT
SELECT student_id FROM enrolled_students;
```

The participating SELECT statements must have compatible column counts and types suitable for comparison. 🔬

---

# 22. SQLite UPSERT — Handling Duplicate-Key Conflicts 🔄

Imagine your application attempts to insert a student with an existing ID. 🎓

A normal INSERT may fail because of a uniqueness constraint. ⚠️

SQLite supports UPSERT syntax for handling certain uniqueness conflicts. 🧠

Example:

```sql
CREATE TABLE user_preferences (
    user_id INTEGER PRIMARY KEY,
    theme TEXT NOT NULL
);
```

Insert or update:

```sql
INSERT INTO user_preferences (user_id, theme)
VALUES (101, 'dark')

ON CONFLICT(user_id)
DO UPDATE SET
    theme = excluded.theme;
```

If user 101 does not exist, the record is inserted. 🚀

If user 101 already exists, the theme is updated. 🔄

The `excluded` reference represents the proposed inserted row in the UPSERT expression. 🧠

---

# 23. RETURNING — Getting Results from Data Modifications 📤

SQLite supports RETURNING for supported INSERT, UPDATE and DELETE statements. 🧠

Example:

```sql
INSERT INTO students(name, marks)
VALUES ('Aman', 85)
RETURNING student_id, name;
```

Instead of executing a separate SELECT merely to retrieve the inserted row's information, RETURNING can return the relevant values. 🚀

Another example:

```sql
UPDATE students
SET marks = marks + 5
WHERE student_id = 101
RETURNING student_id, marks;
```

Version compatibility should be checked before using RETURNING in applications. 🔬

---

# 24. JSON in SQLite — Working with Semi-Structured Data 🧬

Modern applications frequently exchange JSON. 🌐

Example:

```json
{
  "name": "Aman",
  "department": "CSE",
  "skills": ["C", "Python", "SQL"]
}
```

SQLite provides JSON functionality in supported builds and versions. 🧠

Modern SQLite versions include JSON functionality by default, but historical builds and configurations can differ. ⚠️

## 24.1 JSON extraction

```sql
SELECT json_extract(
    '{"name":"Aman","marks":85}',
    '$.name'
);
```

Result:

```text
Aman
```

## 24.2 JSON array access

```sql
SELECT json_extract(
    '{"skills":["C","Python","SQL"]}',
    '$.skills[1]'
);
```

Result:

```text
Python
```

## 24.3 JSON validity

```sql
SELECT json_valid(
    '{"name":"Aman"}'
);
```

Result:

```text
1
```

JSON support does not automatically turn SQLite into a document database. 🧠

It simply gives relational applications additional ways to work with JSON data. 🧩

---

# 25. Views — Saving a Query as a Database Object 🪟

A view is a named SQL query that can be queried like a table. 🧠

Example:

```sql
CREATE VIEW top_students AS
SELECT *
FROM students
WHERE marks >= 85;
```

Now:

```sql
SELECT *
FROM top_students;
```

A regular view stores its definition rather than independently storing a complete copy of the query result. 📚

This makes views useful for:

- Simplifying complex queries.
- Reusing query logic.
- Providing controlled logical interfaces.
- Improving application readability.

SQLite does not provide native materialised views in the same manner as some server databases. ⚠️

---

# 26. Triggers — Automatic Database Actions ⚙️

A trigger is a database object that automatically executes specified actions when a defined database event occurs. 🧠

Example:

```sql
CREATE TABLE student_audit (
    audit_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    action TEXT
);
```

Create a trigger:

```sql
CREATE TRIGGER student_insert_audit
AFTER INSERT ON students
BEGIN
    INSERT INTO student_audit(student_id, action)
    VALUES (NEW.student_id, 'INSERT');
END;
```

Now inserting a student causes the trigger to add an audit record. 🔐

The `NEW` reference represents the new row in the trigger context. 🧠

Triggers can help enforce database-side workflows, but complicated trigger chains can make application behaviour harder to understand. ⚠️

---

# 27. Prepared Statements — Protecting Queries from SQL Injection 🔐

Imagine an application builds SQL like this:

```python
query = (
    "SELECT * FROM users "
    "WHERE username = '" + username + "'"
)
```

If user input contains SQL syntax, the resulting statement may behave differently from what the application intended. 🚨

This can create SQL injection vulnerabilities. ⚠️

## 27.1 Parameterised queries

Instead of constructing SQL by concatenating untrusted values, use bound parameters. 🧠

Python example:

```python
import sqlite3

connection = sqlite3.connect("app.db")

username = input("Enter username: ")

cursor = connection.execute(
    "SELECT * FROM users WHERE username = ?",
    (username,)
)

for row in cursor:
    print(row)

connection.close()
```

The SQL structure and the supplied value are handled separately. 🔐

### Important distinction

Parameterisation protects values, not arbitrary SQL identifiers or SQL syntax. ⚠️

For dynamic table names, column names or ordering directions, use strict allowlists and safe SQL construction. 🧠

---

# 28. Query Semantics — Understanding What SQL Actually Guarantees 🧠

Writing a query is not enough. 😎

You must understand what results it guarantees. 🔬

## 28.1 SQL does not guarantee row order without ORDER BY

Consider:

```sql
SELECT *
FROM students;
```

The output order is not guaranteed. ⚠️

Even if the same order appears repeatedly during your tests, you must not rely on it. 🧠

Correct:

```sql
SELECT *
FROM students
ORDER BY student_id;
```

## 28.2 Duplicate rows can exist

SQL commonly uses bag semantics. 🧠

Therefore:

```sql
SELECT department
FROM students;
```

may return repeated department names. 🔁

Use DISTINCT when duplicate elimination is required:

```sql
SELECT DISTINCT department
FROM students;
```

## 28.3 NULL affects comparisons

```sql
WHERE marks = NULL
```

does not work as a NULL test. ⚠️

Use:

```sql
WHERE marks IS NULL
```

## 28.4 LIMIT does not guarantee a stable selection without ordering

```sql
SELECT *
FROM students
LIMIT 5;
```

This returns at most five rows, but the particular rows are not guaranteed without an appropriate ORDER BY. 🎯

Better:

```sql
SELECT *
FROM students
ORDER BY student_id
LIMIT 5;
```

---

# 29. The SQL Execution Journey — From Text to Result ⚙️

Let's connect our Module 01 architecture knowledge with today's SQL concepts. 🧠

Suppose the application submits:

```sql
SELECT name
FROM students
WHERE marks >= 80
ORDER BY name;
```

Conceptually, SQLite processes it through several stages. 🔬

```text
        SQL TEXT
           |
           v
       SQL PARSER
           |
           v
    SEMANTIC RESOLUTION
           |
           v
      CODE GENERATION
           |
           v
      VDBE BYTECODE
           |
           v
       EXECUTION
           |
           v
      RESULT ROWS
```

## 29.1 Parsing

SQLite checks the SQL syntax and builds an internal representation. 🧠

## 29.2 Semantic resolution

SQLite resolves table and column references and checks relevant expression properties. 🔍

## 29.3 Code generation

SQLite creates instructions for the VDBE. ⚙️

## 29.4 Execution

The VDBE executes the prepared statement and interacts with database structures. 🧩

## 29.5 Result delivery

The application receives result values through the SQLite API. 📤

This is a conceptual execution pipeline; detailed planning and physical access-path selection will be studied in Module 04. 🔬

---

# 30. Database Detective Lab 01 — Discover Storage Classes 🔬

Now we investigate SQLite instead of simply reading about it. 😎

Create a database:

```bash
sqlite3 type_lab.db
```

Create this table:

```sql
CREATE TABLE type_experiment (
    id INTEGER,
    value INTEGER
);
```

Insert different values:

```sql
INSERT INTO type_experiment VALUES (1, 100);
INSERT INTO type_experiment VALUES (2, '200');
INSERT INTO type_experiment VALUES (3, 'hello');
INSERT INTO type_experiment VALUES (4, 25.75);
INSERT INTO type_experiment VALUES (5, NULL);
```

Inspect:

```sql
SELECT
    id,
    value,
    typeof(value)
FROM type_experiment;
```

### Investigation questions 🧠

1. Which values are stored as INTEGER?
2. Which value remains TEXT?
3. What happens to 25.75?
4. What does typeof(NULL) return?
5. Why does SQLite behave differently from a rigidly typed system?

### Expected conceptual observations 🎯

| Inserted value | Likely stored class |
|---|---|
| 100 | INTEGER |
| `'200'` | INTEGER |
| `'hello'` | TEXT |
| 25.75 | REAL |
| NULL | NULL |

The results demonstrate the interaction between INTEGER affinity and the storage class of each value. 🧠

---

# 31. Database Detective Lab 02 — Explore NULL Behaviour 🕳️

Run:

```sql
SELECT NULL = NULL;
```

Then:

```sql
SELECT NULL IS NULL;
```

Then:

```sql
SELECT NULL = 10;
```

Finally:

```sql
SELECT COALESCE(NULL, NULL, 50);
```

### Your mission 🕵️

Explain why these expressions return different results. 🧠

Expected:

| Expression | Result |
|---|---|
| `NULL = NULL` | NULL / UNKNOWN |
| `NULL IS NULL` | 1 |
| `NULL = 10` | NULL / UNKNOWN |
| `COALESCE(NULL, NULL, 50)` | 50 |

---

# 32. Database Detective Lab 03 — Investigate Query Results 🔍

Create:

```sql
CREATE TABLE marks (
    student_id INTEGER,
    name TEXT,
    department TEXT,
    score INTEGER
);
```

Insert:

```sql
INSERT INTO marks VALUES
(1, 'Aman', 'CSE', 90),
(2, 'Riya', 'IT', 85),
(3, 'Arjun', 'CSE', 90),
(4, 'Sneha', 'IT', NULL),
(5, 'Kabir', 'CSE', 70);
```

Now execute:

```sql
SELECT department, AVG(score)
FROM marks
GROUP BY department;
```

Then:

```sql
SELECT department, COUNT(*), COUNT(score)
FROM marks
GROUP BY department;
```

Then:

```sql
SELECT name, score,
       RANK() OVER (
           ORDER BY score DESC
       ) AS ranking
FROM marks;
```

Investigate:

- Why does COUNT(*) differ from COUNT(score)? 🧠
- Why do equal marks receive equal ranks? 🏆
- Why does AVG ignore NULL inputs? 📊
- What happens to NULL during sorting? 🔍

---

# 33. Database Detective Lab 04 — Parameterised Application Queries 🔐

Create a Python file:

`query_lab.py`

```python
import sqlite3

connection = sqlite3.connect("type_lab.db")

connection.execute("""
CREATE TABLE IF NOT EXISTS users (
    user_id INTEGER PRIMARY KEY,
    username TEXT NOT NULL
)
""")

connection.execute(
    "INSERT INTO users(username) VALUES (?)",
    ("aman",)
)

username = "aman"

cursor = connection.execute(
    "SELECT user_id, username FROM users WHERE username = ?",
    (username,)
)

print(cursor.fetchall())

connection.close()
```

Observe how the placeholder `?` receives the supplied value separately from the SQL statement. 🔐

This is a foundational application-security habit. 🧠

---

# 34. Real-World Engineering Challenges 🚨

Understanding SQL syntax is only the beginning. 🧠

Professional database engineering requires reasoning about correctness, security and performance. ⚙️

## Challenge 1 — Money stored as REAL 💰

A developer stores financial values using REAL. 😬

Problem:

Binary floating-point arithmetic may introduce representation errors. ⚠️

Better approach:

- Store integer minor units, such as paise.
- Or use an explicitly designed decimal representation.
- Define rounding rules.
- Validate currency and precision.

## Challenge 2 — Missing data replaced with zero 🕳️

A developer replaces every NULL score with zero. 😵

Problem:

Unknown marks become indistinguishable from an actual score of zero. ⚠️

Better approach:

Preserve NULL when the value is genuinely unknown and handle presentation separately. 🧠

## Challenge 3 — Query results appear in random order 🔀

An application relies on the order returned by a SELECT query without ORDER BY. 😬

Problem:

SQL does not guarantee that order. ⚠️

Better approach:

Use an explicit ordering and a stable tie-breaker when deterministic pagination is required. 🎯

## Challenge 4 — SQL injection 🔐

An application concatenates user input into SQL statements. 🚨

Problem:

Untrusted input can alter the intended SQL structure. ⚠️

Better approach:

Use parameterised statements and allowlists for dynamic identifiers. 🛡️

## Challenge 5 — Too many complex queries 🧩

A developer creates a query containing many nested subqueries and joins. 😵

Problem:

The query may be difficult to understand, maintain and optimise. ⚠️

Better approach:

- Use meaningful CTEs.
- Verify query semantics.
- Inspect execution plans.
- Measure performance.
- Simplify only when correctness is preserved.

---

# 35. Advanced Concept Connections — Think Like an Engineer 🧠

Let's connect the concepts we have learned. 🔗

## Connection A — Data type and application correctness

```text
USER INPUT
    |
    v
VALIDATION
    |
    v
SQL PARAMETER
    |
    v
COLUMN AFFINITY
    |
    v
STORAGE CLASS
    |
    v
DATABASE VALUE
```

A value's journey begins in the application, not inside the database alone. 🧠

Correct data modelling therefore requires coordination between application validation and database constraints. 🔐

## Connection B — Relational design and query engineering

```text
DATABASE REQUIREMENTS
        |
        v
ENTITY IDENTIFICATION
        |
        v
RELATIONSHIP DESIGN
        |
        v
FUNCTIONAL DEPENDENCIES
        |
        v
NORMALISATION
        |
        v
RELATIONAL SCHEMA
        |
        v
SQL QUERIES
```

Good queries depend on a sound logical data model. 🧩

## Connection C — SQL semantics and query optimisation

```text
SQL QUERY
    |
    v
REQUIRED RESULT
    |
    v
QUERY OPTIMISER
    |
    v
PHYSICAL EXECUTION PLAN
    |
    v
DATABASE ACCESS
    |
    v
RESULT
```

The optimiser may change how a query is executed, but it must preserve the query's required semantics. 🧠

That is why understanding SQL behaviour is essential before learning query optimisation. 🔬

---

# 36. AKTU Examination Preparation 🎓

## Important short-answer questions

1. Define dynamic typing in SQLite. 🧠
2. List the five SQLite storage classes. 🔢
3. What is type affinity? 🧩
4. Differentiate INTEGER and NUMERIC affinity. 📊
5. What are STRICT tables? 🔐
6. Does SQLite have a separate Boolean storage class? 🤔
7. How can dates be stored in SQLite? 📅
8. What is the purpose of typeof()? 🔍
9. Explain NULL and three-valued logic. 🕳️
10. Differentiate WHERE and HAVING. 📚
11. What is a correlated subquery? 🔗
12. Define CTE. 🧠
13. What is a window function? 🪟
14. Explain UNION and UNION ALL. 🎯
15. What is a prepared statement? 🔐

## Important long-answer questions

1. Explain SQLite's dynamic type system and storage classes. 📚
2. Explain SQLite type affinity with examples. 🧠
3. Differentiate ordinary and STRICT tables. 🔬
4. Explain NULL semantics and three-valued logic. 🕳️
5. Explain SQL operators and conditional expressions. 🧮
6. Explain aggregate functions and GROUP BY. 📊
7. Explain different SQL JOIN operations. 🔗
8. Explain CTEs and recursive CTEs. 🌳
9. Explain window functions with suitable examples. 🪟
10. Explain prepared statements and SQL injection prevention. 🔐

---

# 37. GATE-Oriented Practice 🧠

## Question 1 — Storage classes

Which of the following is NOT one of SQLite's five fundamental storage classes? 🤔

A. INTEGER  
B. REAL  
C. BOOLEAN  
D. BLOB

**Answer: C — BOOLEAN** 🎯

SQLite does not have a separate Boolean storage class. 🧠

## Question 2 — NULL semantics

What is the result of:

```sql
SELECT NULL = NULL;
```

A. TRUE  
B. FALSE  
C. NULL / UNKNOWN  
D. Error

**Answer: C** 🧠

## Question 3 — Aggregate behaviour

Given:

| ID | Marks |
|---:|---:|
| 1 | 80 |
| 2 | NULL |
| 3 | 90 |

Find:

```sql
SELECT COUNT(*), COUNT(marks)
FROM students;
```

**Answer:**

```text
COUNT(*)    = 3
COUNT(marks)= 2
```

## Question 4 — Integer division

What does SQLite evaluate for:

```sql
SELECT 7 / 2;
```

**Answer: 3** 🎯

With integer operands, SQLite performs integer division. 🔢

## Question 5 — Query ordering

Which SQL clause explicitly specifies the required output order? 🤔

A. WHERE  
B. GROUP BY  
C. ORDER BY  
D. HAVING

**Answer: C — ORDER BY** 🎯

---

# 38. Mastery Challenge — Build a Student Analytics Database 🏆

Now combine the module concepts into one practical project. 🚀

## Project requirements 🎯

Create a database containing:

- Students.
- Departments.
- Courses.
- Enrolments.
- Examination marks.

## Required capabilities

1. Store different SQLite storage classes. 🔢
2. Experiment with type affinity. 🧠
3. Use STRICT tables where supported. 🔐
4. Represent missing scores using NULL. 🕳️
5. Retrieve department-wise averages. 📊
6. Identify students above department averages. 🎓
7. Rank students using window functions. 🏆
8. Retrieve students enrolled in particular courses. 🔍
9. Use recursive CTEs for a hierarchical example. 🌳
10. Use UPSERT to update student preferences. 🔄
11. Use parameterised application queries. 🔐
12. Document every important design decision. 📚

## Evidence to submit

```text
sqlite-student-analytics/
|
+-- database/
|   +-- university.db
|
+-- src/
|   +-- app.py
|   +-- queries.py
|
+-- sql/
|   +-- schema.sql
|   +-- analytics.sql
|
+-- experiments/
|   +-- storage_classes.sql
|   +-- affinity_tests.sql
|   +-- null_tests.sql
|
+-- docs/
|   +-- design.md
|   +-- experiment-results.md
|
+-- README.md
```

This project is a learning exercise, not yet a production-ready academic platform. 🧠

---

# 39. Final Module 03 Mastery Checklist 🏆

## SQLite type system

- [ ] Explain dynamic typing.
- [ ] Identify all five storage classes.
- [ ] Explain type affinity.
- [ ] Differentiate INTEGER and NUMERIC affinity.
- [ ] Understand TEXT affinity.
- [ ] Understand BLOB affinity.
- [ ] Understand REAL affinity.
- [ ] Explain STRICT tables.
- [ ] Understand Boolean representation.
- [ ] Understand date/time representations.
- [ ] Use typeof() and CAST correctly.

## SQL expressions

- [ ] Understand arithmetic operators.
- [ ] Understand comparison operators.
- [ ] Understand logical operators.
- [ ] Understand NULL behaviour.
- [ ] Use CASE.
- [ ] Use COALESCE and NULLIF.
- [ ] Use string and numeric functions.
- [ ] Use date/time functions.

## Query engineering

- [ ] Write SELECT statements.
- [ ] Understand WHERE and HAVING.
- [ ] Use aggregate functions.
- [ ] Write JOIN queries.
- [ ] Write subqueries.
- [ ] Understand correlated subqueries.
- [ ] Use CTEs.
- [ ] Use recursive CTEs.
- [ ] Use window functions.
- [ ] Use set operations.
- [ ] Use UPSERT.
- [ ] Understand RETURNING.

## Application and correctness

- [ ] Understand SQL result semantics.
- [ ] Understand duplicate rows.
- [ ] Understand ordering guarantees.
- [ ] Use parameterised statements.
- [ ] Identify SQL injection risks.
- [ ] Understand JSON functions.
- [ ] Understand views and triggers.
- [ ] Complete all Database Detective Labs.

## Engineering project

- [ ] Build the Student Analytics Database.
- [ ] Record actual experiment results.
- [ ] Explain type conversion behaviour.
- [ ] Explain NULL-related query results.
- [ ] Write complex analytical queries.
- [ ] Document application-security decisions.

---

# 40. Knowledge Bridge — Module 04 🌉

We have now understood how SQLite interprets values and how SQL expresses data operations. 🧠

But a new question appears. 🤔

When SQLite executes:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

How does it locate that particular student? 🔍

Does it inspect every row? 🤔

Can it jump directly to the required record? 🌳

How does an index help? 🔑

What is a B-Tree? 🧩

How does SQLite organise records inside database pages? 📁

These questions take us into the physical storage and query-planning architecture. 🔬

## Next Module 🚀

**SQLite L1 — Module 04: SQLite Storage Architecture, Database Files and B-Tree Internals** 🌳

We will explore:

- Database file format.
- Database pages.
- B-Tree architecture.
- Table and index B-Trees.
- Rowid.
- WITHOUT ROWID.
- Record format.
- Pager architecture.
- Query planning.
- EXPLAIN QUERY PLAN.
- Index fundamentals.

---

# Final Thought ❤️

A database value is not just a number or a string. 🧠

It has a storage class, participates in conversion rules, follows expression semantics and eventually becomes part of a database structure. 🔬

Understanding these details helps prevent subtle bugs that can survive ordinary application testing. 🛡️

**The goal is not merely to write SQL that works; it is to understand why it works, what it guarantees and where it can fail.** 🚀

And remember: SQLite may be small enough to fit comfortably inside an application, but its engineering concepts are anything but small. 😂🐍
