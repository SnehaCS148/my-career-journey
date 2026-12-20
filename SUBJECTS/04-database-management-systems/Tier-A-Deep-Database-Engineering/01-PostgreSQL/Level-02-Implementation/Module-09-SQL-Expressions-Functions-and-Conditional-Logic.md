# Module 09 — SQL Expressions, Functions and Conditional Logic 🧠

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Module:** 09 of 36  
> **Previous Module:** 08 — SELECT, Filtering and Data Retrieval Engineering  
> **Next Module:** 10 — Aggregate Functions and Group-Based Data Analysis

---

# 🎯 1. Mission Briefing — Make SQL Think!

Imagine that your university database contains these records:

| Student | Marks |
|---|---:|
| Aman | 92 |
| Riya | 78 |
| Rahul | 45 |
| Neha | 35 |

Now the university administrator wants:

- Student names in uppercase.
- Marks converted into percentages.
- Grades calculated automatically.
- Students categorised as Pass or Fail.
- Missing marks displayed as `"Not Available"`.
- Names combined with their semester.
- Admission dates displayed in a readable format.

You already know SELECT, WHERE and ORDER BY.

But how do you perform these transformations?

Meet three important SQL concepts:

```text
          SQL DATA TRANSFORMATION ENGINE
                         |
           +-------------+-------------+
           |             |             |
           v             v             v
       EXPRESSIONS    FUNCTIONS     CONDITIONS
           |             |             |
           v             v             v
        Calculate      Transform      Decide
        values         values         outcomes
           |             |             |
           +-------------+-------------+
                         |
                         v
                 TRANSFORMED RESULT
```

## 1.1 Learning Outcomes

By the end of this module, you should be able to:

1. Understand SQL expressions.
2. Differentiate expressions, functions and operators.
3. Perform arithmetic calculations.
4. Use string functions.
5. Use numeric functions.
6. Work with date and time functions.
7. Handle NULL values.
8. Convert data types using CAST and related functions.
9. Implement conditional logic using CASE.
10. Use COALESCE and NULLIF.
11. Work with conditional expressions such as GREATEST and LEAST.
12. Understand aggregate-function foundations.
13. Work with JSON functions and operators.
14. Build practical data-transformation queries.
15. Understand function-related performance considerations.

---

# 🧠 2. First Understand Expressions

Let's start with a simple question.

What is an expression?

An expression is a combination of values, columns, operators and function calls that PostgreSQL can evaluate to produce a result.

For example:

```sql
10 + 20
```

This is an expression.

Its result is:

```text
30
```

Another example:

```sql
marks + 5
```

This is also an expression.

PostgreSQL evaluates it using the value stored in the `marks` column.

## 2.1 The Expression Machine

Imagine PostgreSQL as a machine.

You give it input:

```text
marks = 80
bonus = 5
```

The expression is:

```sql
marks + bonus
```

The machine calculates:

```text
80 + 5 = 85
```

Visualisation:

```text
       INPUT VALUES
           |
       +---+---+
       |       |
       v       v
     marks   bonus
       80      5
       |       |
       +---+---+
           |
           v
      EXPRESSION
      marks + bonus
           |
           v
       CALCULATION
           |
           v
         RESULT
           85
```

## 2.2 Expressions Inside SELECT

```sql
SELECT
    full_name,
    marks,
    marks + 5 AS updated_marks
FROM university.lab_students;
```

This calculates a new output value.

Important: It does not permanently modify the original marks.

The calculation exists only in the query result.

If you want to permanently change the stored value, you need an UPDATE statement.

## 2.3 Types of SQL Expressions

| Expression category | Example |
|---|---|
| Arithmetic | `marks + 5` |
| Comparison | `marks > 80` |
| Logical | `is_active AND semester = 3` |
| String | `UPPER(full_name)` |
| Conditional | `CASE WHEN marks >= 40 THEN 'Pass' END` |
| Date/time | `CURRENT_TIMESTAMP` |
| Type conversion | `marks::TEXT` |
| JSON | `preferences ->> 'theme'` |

---

# ⚙️ 3. Operators vs Functions vs Expressions

These three concepts are related, but they are not identical.

### Operators

Operators perform operations on values.

Examples:

```sql
10 + 20
```

```sql
marks > 80
```

```sql
first_name || last_name
```

### Functions

Functions perform predefined operations.

Examples:

```sql
UPPER('aman')
```

```sql
LENGTH('PostgreSQL')
```

```sql
ROUND(89.456, 2)
```

### Expressions

Expressions combine values, operators and function calls.

Example:

```sql
ROUND(marks + 5, 2)
```

Visualisation:

```text
          EXPRESSION
              |
      +-------+-------+
      |               |
      v               v
   OPERATORS       FUNCTIONS
      |               |
      v               v
    + - * /       UPPER()
                    ROUND()
                    LENGTH()
      |               |
      +-------+-------+
              |
              v
           RESULT
```

---

# 🔢 4. Arithmetic Expressions

PostgreSQL supports arithmetic operations.

| Operator | Meaning | Example |
|---|---|---|
| `+` | Addition | `marks + 5` |
| `-` | Subtraction | `marks - 5` |
| `*` | Multiplication | `marks * 2` |
| `/` | Division | `marks / 2` |
| `%` | Remainder | `10 % 3` |
| `^` | Exponentiation | `2 ^ 3` |

## 4.1 Addition

```sql
SELECT
    full_name,
    marks,
    marks + 5 AS bonus_marks
FROM university.lab_students;
```

## 4.2 Subtraction

```sql
SELECT
    full_name,
    marks,
    marks - 5 AS adjusted_marks
FROM university.lab_students;
```

## 4.3 Multiplication

```sql
SELECT
    full_name,
    marks,
    marks * 2 AS doubled_marks
FROM university.lab_students;
```

## 4.4 Division

```sql
SELECT
    full_name,
    marks,
    marks / 2 AS half_marks
FROM university.lab_students;
```

Remember that integer division can discard the fractional part.

Use an appropriate numeric type when decimal precision is required.

## 4.5 Modulo

Modulo returns the remainder after division.

```sql
SELECT 10 % 3;
```

Result:

```text
1
```

Another example:

```sql
SELECT
    student_id,
    student_id % 2 AS remainder
FROM university.lab_students;
```

This can help demonstrate even and odd identifiers.

## 4.6 Exponentiation

```sql
SELECT 2 ^ 3;
```

Result:

```text
8
```

## 4.7 Operator Precedence

Consider:

```sql
SELECT 10 + 5 * 2;
```

Result:

```text
20
```

Why?

Multiplication has higher precedence than addition.

The calculation is:

```text
10 + (5 * 2)
10 + 10
20
```

Use parentheses to make complicated calculations clear.

```sql
SELECT (10 + 5) * 2;
```

Result:

```text
30
```

---

# 🔤 5. String Functions — Transform Text

Applications frequently need to manipulate text.

Examples:

- Convert usernames to lowercase.
- Convert names to uppercase.
- Remove unnecessary spaces.
- Extract part of an email.
- Combine names.
- Count characters.
- Replace text.

PostgreSQL provides many string functions.

Let's explore them.

## 5.1 UPPER()

Converts text into uppercase.

```sql
SELECT UPPER('postgresql');
```

Result:

```text
POSTGRESQL
```

Practical example:

```sql
SELECT
    full_name,
    UPPER(full_name) AS uppercase_name
FROM university.lab_students;
```

## 5.2 LOWER()

Converts text into lowercase.

```sql
SELECT LOWER('AMAN SINGH');
```

Result:

```text
aman singh
```

Practical example:

```sql
SELECT
    email,
    LOWER(email) AS normalized_email
FROM university.lab_students;
```

This produces a lowercase representation for display or comparison.

It does not permanently modify the stored email.

## 5.3 INITCAP()

Converts the first letter of each word to uppercase and the remaining letters to lowercase according to PostgreSQL's capitalization rules.

```sql
SELECT INITCAP('aman singh');
```

Result:

```text
Aman Singh
```

Practical example:

```sql
SELECT
    INITCAP(full_name) AS formatted_name
FROM university.lab_students;
```

Do not assume INITCAP correctly handles every culturally specific personal-name convention.

## 5.4 LENGTH()

Returns the number of characters in a text value.

```sql
SELECT LENGTH('PostgreSQL');
```

Result:

```text
10
```

Example:

```sql
SELECT
    full_name,
    LENGTH(full_name) AS name_length
FROM university.lab_students;
```

## 5.5 CHAR_LENGTH()

Returns the number of characters.

```sql
SELECT CHAR_LENGTH('Aman');
```

Result:

```text
4
```

In PostgreSQL, LENGTH(text) and CHAR_LENGTH(text) both return the character count.

## 5.6 OCTET_LENGTH()

Returns the number of bytes.

```sql
SELECT OCTET_LENGTH('Aman');
```

For ordinary ASCII text, the result is:

```text
4
```

But Unicode characters may occupy multiple bytes in UTF-8.

Therefore:

```text
Character count ≠ Always byte count
```

## 5.7 TRIM()

Removes leading and trailing spaces by default.

```sql
SELECT TRIM('   Aman Singh   ');
```

Result:

```text
Aman Singh
```

Related functions:

```sql
SELECT LTRIM('   Aman');
```

```sql
SELECT RTRIM('Aman   ');
```

- LTRIM removes leading characters.
- RTRIM removes trailing characters.
- TRIM handles both sides.

## 5.8 REPLACE()

Replaces occurrences of a substring.

```sql
SELECT REPLACE(
    'I love MySQL',
    'MySQL',
    'PostgreSQL'
);
```

Result:

```text
I love PostgreSQL
```

Practical example:

```sql
SELECT
    REPLACE(email, '@example.com', '@dhritii.com')
FROM university.lab_students;
```

This only produces transformed output.

It does not change the stored email addresses.

## 5.9 SUBSTRING()

Extracts part of a string.

```sql
SELECT SUBSTRING('PostgreSQL' FROM 1 FOR 4);
```

Result:

```text
Post
```

Another example:

```sql
SELECT
    SUBSTRING(email FROM 1 FOR 5)
FROM university.lab_students;
```

This extracts the first five characters of each email.

## 5.10 POSITION()

Finds the position of a substring.

```sql
SELECT POSITION('SQL' IN 'PostgreSQL');
```

Result:

```text
7
```

PostgreSQL string positions are one-based.

## 5.11 CONCAT()

Combines multiple strings.

```sql
SELECT CONCAT('Aman', ' ', 'Singh');
```

Result:

```text
Aman Singh
```

Practical example:

```sql
SELECT
    CONCAT(full_name, ' - Semester ', semester)
        AS student_information
FROM university.lab_students;
```

CONCAT treats NULL arguments as empty strings.

## 5.12 CONCAT_WS()

CONCAT_WS means concatenate with separator.

```sql
SELECT CONCAT_WS(
    ' | ',
    'Aman Singh',
    'CSE',
    'Semester 3'
);
```

Result:

```text
Aman Singh | CSE | Semester 3
```

This is useful when constructing readable output.

## 5.13 String Concatenation Operator

PostgreSQL also supports:

```sql
SELECT 'Aman' || ' ' || 'Singh';
```

The `||` operator concatenates strings.

Be careful with NULL: ordinary string concatenation using `||` generally produces NULL if one of its operands is NULL.

CONCAT and `||` therefore have different NULL behaviour.

---

# 🧮 6. Numeric Functions — Make SQL Your Calculator

Now let's explore mathematical functions.

These are useful for:

- Marks calculation.
- Financial values.
- Measurements.
- Statistics.
- Scientific data.
- Application dashboards.

## 6.1 ABS()

Returns the absolute value.

```sql
SELECT ABS(-25);
```

Result:

```text
25
```

Example:

```sql
SELECT ABS(-100.50);
```

Result:

```text
100.50
```

## 6.2 ROUND()

Rounds a numeric value.

```sql
SELECT ROUND(89.456, 2);
```

Result:

```text
89.46
```

The second argument specifies the number of decimal places.

Another example:

```sql
SELECT ROUND(89.456);
```

Result:

```text
89
```

For PostgreSQL's `NUMERIC`, ties are rounded away from zero.

Do not assume every numeric type and programming language uses the same rounding rule.

## 6.3 CEIL()

Returns the smallest integer greater than or equal to the input.

```sql
SELECT CEIL(10.2);
```

Result:

```text
11
```

## 6.4 FLOOR()

Returns the largest integer less than or equal to the input.

```sql
SELECT FLOOR(10.9);
```

Result:

```text
10
```

Visualisation:

```text
VALUE = 10.7

FLOOR  ───────────────► 10
CEIL   ───────────────► 11
ROUND  ───────────────► 11
```

## 6.5 MOD()

Returns the remainder.

```sql
SELECT MOD(10, 3);
```

Result:

```text
1
```

## 6.6 POWER()

Calculates exponentiation.

```sql
SELECT POWER(2, 3);
```

Result:

```text
8
```

## 6.7 SQRT()

Calculates the square root.

```sql
SELECT SQRT(81);
```

Result:

```text
9
```

## 6.8 GREATEST()

Returns the greatest value from the supplied expressions.

```sql
SELECT GREATEST(10, 20, 5, 40);
```

Result:

```text
40
```

Example:

```sql
SELECT
    full_name,
    GREATEST(marks, 40) AS adjusted_display
FROM university.lab_students;
```

This example returns at least 40 as the calculated output.

It does not alter the original marks.

Important: PostgreSQL's GREATEST ignores NULL arguments unless all arguments are NULL.

## 6.9 LEAST()

Returns the smallest value.

```sql
SELECT LEAST(10, 20, 5, 40);
```

Result:

```text
5
```

## 6.10 Numeric Function Summary

| Function | Purpose |
|---|---|
| ABS() | Absolute value |
| ROUND() | Round a number |
| CEIL() | Round upward |
| FLOOR() | Round downward |
| MOD() | Remainder |
| POWER() | Exponentiation |
| SQRT() | Square root |
| GREATEST() | Largest supplied value |
| LEAST() | Smallest supplied value |

---

# 📅 7. Date and Time Functions

Applications need to understand time.

Examples:

- When was a student registered?
- How many days ago was an event created?
- What is the current date?
- What is the current timestamp?
- How can we display a date in a readable format?

PostgreSQL provides many date/time functions.

## 7.1 CURRENT_DATE

Returns the current date.

```sql
SELECT CURRENT_DATE;
```

Example output:

```text
2026-12-20
```

The actual result depends on the execution date and session context.

## 7.2 CURRENT_TIME

Returns the current time with timezone information.

```sql
SELECT CURRENT_TIME;
```

## 7.3 CURRENT_TIMESTAMP

Returns the current transaction timestamp.

```sql
SELECT CURRENT_TIMESTAMP;
```

## 7.4 NOW()

Returns the current transaction timestamp.

```sql
SELECT NOW();
```

In PostgreSQL, NOW() and CURRENT_TIMESTAMP represent the start time of the current transaction.

## 7.5 CLOCK_TIMESTAMP()

Returns the actual current wall-clock time.

```sql
SELECT CLOCK_TIMESTAMP();
```

Unlike NOW(), this value can change during the execution of a transaction.

### Important Difference

| Function | Meaning |
|---|---|
| CURRENT_DATE | Current transaction's date |
| CURRENT_TIME | Current transaction's time |
| CURRENT_TIMESTAMP | Transaction start timestamp |
| NOW() | Transaction start timestamp |
| CLOCK_TIMESTAMP() | Actual current wall-clock timestamp |

## 7.6 AGE()

AGE calculates an interval between timestamps.

```sql
SELECT AGE(
    TIMESTAMP '2026-12-20',
    TIMESTAMP '2020-01-01'
);
```

This returns an interval expressed in years, months and days.

Example:

```sql
SELECT
    AGE(CURRENT_DATE, DATE '2020-01-01');
```

This is useful for calendar-style age calculations, although business rules may require more careful handling.

## 7.7 EXTRACT()

Extracts a component from a date/time value.

Example:

```sql
SELECT EXTRACT(YEAR FROM CURRENT_DATE);
```

Other components include:

- YEAR.
- MONTH.
- DAY.
- HOUR.
- MINUTE.
- SECOND.
- DOW.
- DOY.

Example:

```sql
SELECT
    EXTRACT(YEAR FROM created_at) AS registration_year
FROM university.lab_students;
```

## 7.8 DATE_PART()

Another way to extract date/time fields.

```sql
SELECT DATE_PART(
    'year',
    CURRENT_DATE
);
```

DATE_PART returns a numeric result.

## 7.9 DATE_TRUNC()

Truncates a timestamp to a specified precision.

```sql
SELECT DATE_TRUNC(
    'month',
    TIMESTAMP '2026-12-20 14:30:45'
);
```

Result:

```text
2026-12-01 00:00:00
```

This is extremely useful for time-based reporting.

Example:

```sql
SELECT
    DATE_TRUNC('month', created_at) AS registration_month
FROM university.lab_students;
```

## 7.10 INTERVAL Arithmetic

PostgreSQL supports INTERVAL values.

Example:

```sql
SELECT CURRENT_TIMESTAMP + INTERVAL '7 days';
```

This calculates a timestamp seven days after the current transaction timestamp.

Another example:

```sql
SELECT CURRENT_DATE - INTERVAL '30 days';
```

## 7.11 AT TIME ZONE

PostgreSQL supports timezone conversion using AT TIME ZONE.

Example:

```sql
SELECT
    CURRENT_TIMESTAMP AT TIME ZONE 'Asia/Kolkata';
```

This produces a timestamp without time zone representing the local wall-clock time in the specified zone.

Timezone conversion semantics depend on the input type.

For a TIMESTAMP WITHOUT TIME ZONE:

```sql
SELECT
    TIMESTAMP '2026-12-20 09:30:00'
    AT TIME ZONE 'Asia/Kolkata';
```

PostgreSQL interprets the timestamp as local time in Asia/Kolkata and returns a TIMESTAMPTZ instant.

For a TIMESTAMPTZ:

```sql
SELECT
    TIMESTAMPTZ '2026-12-20 09:30:00+00'
    AT TIME ZONE 'Asia/Kolkata';
```

PostgreSQL displays the instant as local wall-clock time in that zone.

---

# 🔄 8. Type Conversion Functions and CAST

Sometimes a value needs to be converted into another type.

For example:

```text
INTEGER → TEXT
TEXT → INTEGER
TIMESTAMP → DATE
NUMERIC → INTEGER
```

PostgreSQL supports explicit type conversion.

## 8.1 CAST Syntax

```sql
SELECT CAST('123' AS INTEGER);
```

Result:

```text
123
```

## 8.2 PostgreSQL Cast Operator

```sql
SELECT '123'::INTEGER;
```

Both forms perform explicit conversion.

## 8.3 Numeric to Text

```sql
SELECT CAST(125 AS TEXT);
```

## 8.4 Text to Numeric

```sql
SELECT '99.50'::NUMERIC;
```

## 8.5 Timestamp to Date

```sql
SELECT
    TIMESTAMP '2026-12-20 15:30:00'::DATE;
```

Result:

```text
2026-12-20
```

The time component is discarded.

## 8.6 Why Can Casting Fail?

Consider:

```sql
SELECT 'hello'::INTEGER;
```

This fails because `"hello"` is not a valid integer representation.

Always validate data before converting it.

---

# 🕳️ 9. NULL Handling Functions

NULL is one of the most important SQL concepts.

Remember:

```text
NULL ≠ 0
NULL ≠ ''
NULL ≠ FALSE
```

It represents an unknown or missing value.

PostgreSQL provides functions and expressions to handle NULL.

## 9.1 COALESCE()

COALESCE returns the first non-NULL argument.

```sql
SELECT COALESCE(
    NULL,
    NULL,
    'Available'
);
```

Result:

```text
Available
```

Practical example:

```sql
SELECT
    full_name,
    COALESCE(
        marks::TEXT,
        'Not Available'
    ) AS displayed_marks
FROM university.lab_students;
```

Here:

- If marks exist, they are converted to text and displayed.
- If marks are NULL, `"Not Available"` is displayed.

Notice that COALESCE arguments must resolve to a compatible common type.

## 9.2 NULLIF()

NULLIF compares two expressions.

If they are equal, it returns NULL.

Otherwise, it returns the first expression.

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

## 9.3 Avoid Division by Zero

Suppose you want to calculate the average marks per student.

A simplified expression might involve division.

To prevent division by zero:

```sql
SELECT
    total_marks / NULLIF(student_count, 0)
FROM some_summary_table;
```

If student_count is zero, NULLIF returns NULL.

The division therefore produces NULL rather than a division-by-zero error.

## 9.4 COALESCE vs NULLIF

| Function | Behaviour |
|---|---|
| COALESCE(a, b, c) | Returns the first non-NULL value |
| NULLIF(a, b) | Returns NULL if a equals b; otherwise returns a |

---

# 🧭 10. CASE — SQL's Decision-Making Engine

Now comes one of the most important concepts in this module.

Imagine that the university wants to assign grades based on marks.

Rules:

```text
90–100 → A
80–89  → B
70–79  → C
60–69  → D
Below 60 → F
```

How do we implement these rules inside SQL?

Meet CASE.

CASE allows SQL to evaluate conditions and return different results.

## 10.1 Basic CASE Syntax

```sql
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ELSE default_result
END
```

Visualise it as a decision tree:

```text
                 STUDENT MARKS
                       |
                       v
                  MARKS >= 90?
                  /         \
                YES          NO
                 |            |
                 v            v
                A          MARKS >= 80?
                            /       \
                          YES        NO
                           |          |
                           v          v
                           B       MARKS >= 70?
                                   /       \
                                 YES        NO
                                  |          |
                                  v          v
                                  C       CHECK NEXT
```

## 10.2 Simple Grade Calculation

```sql
SELECT
    full_name,
    marks,
    CASE
        WHEN marks >= 90 THEN 'A'
        WHEN marks >= 80 THEN 'B'
        WHEN marks >= 70 THEN 'C'
        WHEN marks >= 60 THEN 'D'
        ELSE 'F'
    END AS grade
FROM university.lab_students;
```

PostgreSQL evaluates the conditions in order.

Once a condition is satisfied, its corresponding result is returned.

## 10.3 Why Does Order Matter?

Consider:

```sql
CASE
    WHEN marks >= 60 THEN 'D'
    WHEN marks >= 90 THEN 'A'
    ELSE 'F'
END
```

A student scoring 95 satisfies the first condition.

Therefore, the result becomes D.

The later condition is never selected.

Correct ordering:

```sql
CASE
    WHEN marks >= 90 THEN 'A'
    WHEN marks >= 60 THEN 'D'
    ELSE 'F'
END
```

**Engineering rule:** Arrange overlapping conditions from the most specific or highest-priority condition to the broader conditions.

## 10.4 CASE with NULL

What if marks are NULL?

Consider:

```sql
SELECT
    full_name,
    CASE
        WHEN marks >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS result
FROM university.lab_students;
```

A NULL comparison evaluates to UNKNOWN.

Therefore, the WHEN condition is not selected, and ELSE returns `"Fail"`.

But is that business logic correct?

Not necessarily.

A student with missing marks should probably be marked `"Not Evaluated"`.

Better:

```sql
SELECT
    full_name,
    CASE
        WHEN marks IS NULL THEN 'Not Evaluated'
        WHEN marks >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS result
FROM university.lab_students;
```

This is an example of translating business rules into correct SQL logic.

## 10.5 Simple CASE Expression

PostgreSQL also supports a simple CASE form.

```sql
SELECT
    full_name,
    semester,
    CASE semester
        WHEN 1 THEN 'First Semester'
        WHEN 2 THEN 'Second Semester'
        WHEN 3 THEN 'Third Semester'
        ELSE 'Other Semester'
    END AS semester_name
FROM university.lab_students;
```

This compares one expression against multiple possible values.

## 10.6 CASE in ORDER BY

Suppose you want active students first, followed by inactive students.

```sql
SELECT
    full_name,
    is_active
FROM university.lab_students
ORDER BY
    CASE
        WHEN is_active THEN 0
        ELSE 1
    END;
```

The CASE expression produces a sorting value.

## 10.7 CASE in Aggregation Preview

```sql
SELECT
    COUNT(
        CASE
            WHEN marks >= 40 THEN 1
        END
    ) AS passed_students
FROM university.lab_students;
```

COUNT ignores NULL values.

Therefore, only rows producing 1 are counted.

We will study this pattern more thoroughly in the aggregate-functions module.

---

# 🧠 11. Conditional Expressions — GREATEST, LEAST and NULL Logic

PostgreSQL provides useful conditional expressions beyond CASE.

## 11.1 GREATEST()

```sql
SELECT GREATEST(10, 20, 30);
```

Result:

```text
30
```

Example:

```sql
SELECT
    full_name,
    GREATEST(marks, 40) AS minimum_display_value
FROM university.lab_students;
```

This produces a calculated value with a minimum of 40 for non-NULL marks.

It does not update the database.

## 11.2 LEAST()

```sql
SELECT LEAST(10, 20, 30);
```

Result:

```text
10
```

## 11.3 NULL Behaviour

PostgreSQL's GREATEST and LEAST ignore NULL arguments unless all arguments are NULL.

Example:

```sql
SELECT GREATEST(10, NULL, 20);
```

Result:

```text
20
```

This behaviour differs from ordinary arithmetic expressions such as:

```sql
SELECT 10 + NULL;
```

which returns NULL.

---

# 📊 12. Aggregate Functions — Your First Introduction

Now let's introduce a major database-analysis concept.

Suppose the university asks:

- How many students are registered?
- What is the average marks score?
- What is the highest score?
- What is the lowest score?
- What is the total marks?

You could retrieve every row and calculate everything in Python.

But PostgreSQL can calculate these values directly.

These operations are called aggregate functions.

An aggregate function takes multiple input rows and produces a single result for the input group.

## 12.1 Visualisation

```text
          STUDENT MARKS
                 |
       +---------+---------+
       |         |         |
       v         v         v
      80        90        70
       |         |         |
       +---------+---------+
                 |
                 v
         AGGREGATE FUNCTION
                 |
       +---------+---------+
       |         |         |
       v         v         v
     COUNT      SUM       AVG
       |         |         |
       v         v         v
       3        240        80
```

## 12.2 COUNT()

Counts rows or non-NULL values, depending on the expression.

Count every row:

```sql
SELECT COUNT(*)
FROM university.lab_students;
```

Count non-NULL marks:

```sql
SELECT COUNT(marks)
FROM university.lab_students;
```

Important:

- COUNT(*) counts rows.
- COUNT(column) counts non-NULL values in that column.

## 12.3 SUM()

Calculates the sum of non-NULL input values.

```sql
SELECT SUM(marks)
FROM university.lab_students;
```

## 12.4 AVG()

Calculates the average of non-NULL input values.

```sql
SELECT AVG(marks)
FROM university.lab_students;
```

## 12.5 MIN()

Returns the smallest non-NULL value.

```sql
SELECT MIN(marks)
FROM university.lab_students;
```

## 12.6 MAX()

Returns the largest non-NULL value.

```sql
SELECT MAX(marks)
FROM university.lab_students;
```

## 12.7 Aggregate Function Summary

| Function | Purpose |
|---|---|
| COUNT() | Count rows or non-NULL values |
| SUM() | Calculate sum |
| AVG() | Calculate average |
| MIN() | Find minimum |
| MAX() | Find maximum |

Important: Most standard aggregates ignore NULL input values.

COUNT(*) is the important exception because it counts rows regardless of whether individual columns contain NULL.

## 12.8 A Complete Summary Query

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

This produces a summary row.

We will study GROUP BY, HAVING, aggregate filtering and advanced statistical queries in Module 10.

---

# 🧩 13. JSON Functions and Operators

Modern applications frequently store structured metadata using JSONB.

For example:

```json
{
  "theme": "dark",
  "language": "en",
  "notifications": true
}
```

PostgreSQL provides JSON and JSONB operators and functions.

Let's create a practice table.

```sql
CREATE TABLE IF NOT EXISTS university.user_preferences (
    user_id BIGINT PRIMARY KEY,
    preferences JSONB NOT NULL
);
```

Insert:

```sql
INSERT INTO university.user_preferences
VALUES
(
    1,
    '{"theme":"dark","language":"en","notifications":true}'
),
(
    2,
    '{"theme":"light","language":"hi","notifications":false}'
);
```

## 13.1 JSON Extraction Using ->

```sql
SELECT
    preferences -> 'theme'
FROM university.user_preferences;
```

The `->` operator returns a JSON value.

## 13.2 JSON Text Extraction Using ->>

```sql
SELECT
    preferences ->> 'theme'
FROM university.user_preferences;
```

The `->>` operator returns text.

### Important Difference

| Operator | Result |
|---|---|
| `->` | JSON/JSONB value |
| `->>` | TEXT value |

## 13.3 Extract a Nested Value

Suppose the JSON structure is:

```json
{
  "profile": {
    "city": "Lucknow",
    "country": "India"
  }
}
```

You can extract the nested city:

```sql
SELECT
    metadata -> 'profile' ->> 'city'
FROM some_table;
```

## 13.4 JSONB Existence Operator

The `?` operator checks whether a top-level object key or array string element exists.

Example:

```sql
SELECT *
FROM university.user_preferences
WHERE preferences ? 'theme';
```

## 13.5 JSONB Containment

```sql
SELECT *
FROM university.user_preferences
WHERE preferences @> '{"theme":"dark"}';
```

This finds records containing the specified JSON structure.

## 13.6 jsonb_set()

Updates or inserts a value at a specified JSONB path.

```sql
SELECT jsonb_set(
    '{"theme":"light","language":"en"}'::JSONB,
    '{theme}',
    '"dark"'::JSONB
);
```

Result:

```json
{
  "theme": "dark",
  "language": "en"
}
```

This example transforms a JSONB value returned by the query.

To persist such a change, use UPDATE.

```sql
UPDATE university.user_preferences
SET preferences = jsonb_set(
    preferences,
    '{theme}',
    '"dark"'::JSONB
)
WHERE user_id = 2;
```

JSONB manipulation becomes particularly useful when an application needs flexible metadata.

---

# 🏗️ 14. Complete Practical Lab — DHritii Student Evaluation Engine

Now let's combine everything.

We will create a query that transforms student data into a useful academic report.

## Step 1 — Retrieve Student Information

```sql
SELECT
    student_id,
    full_name,
    email,
    semester,
    marks
FROM university.lab_students;
```

## Step 2 — Format Student Names

```sql
SELECT
    full_name,
    UPPER(full_name) AS uppercase_name,
    LOWER(full_name) AS lowercase_name,
    INITCAP(full_name) AS formatted_name
FROM university.lab_students;
```

## Step 3 — Calculate Grades

```sql
SELECT
    full_name,
    marks,
    CASE
        WHEN marks IS NULL THEN 'Not Evaluated'
        WHEN marks >= 90 THEN 'A'
        WHEN marks >= 80 THEN 'B'
        WHEN marks >= 70 THEN 'C'
        WHEN marks >= 60 THEN 'D'
        ELSE 'F'
    END AS grade
FROM university.lab_students;
```

## Step 4 — Calculate Result Status

```sql
SELECT
    full_name,
    marks,
    CASE
        WHEN marks IS NULL THEN 'Pending'
        WHEN marks >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS result_status
FROM university.lab_students;
```

## Step 5 — Calculate Bonus Marks

```sql
SELECT
    full_name,
    marks,
    marks + 5 AS bonus_marks
FROM university.lab_students
WHERE marks IS NOT NULL;
```

## Step 6 — Calculate Percentage

Assuming the maximum examination score is 100:

```sql
SELECT
    full_name,
    marks,
    ROUND((marks / 100) * 100, 2) AS percentage
FROM university.lab_students;
```

## Step 7 — Create a Complete Evaluation Report

```sql
SELECT
    student_id,

    INITCAP(full_name) AS student_name,

    semester,

    marks,

    CASE
        WHEN marks IS NULL THEN 'Not Evaluated'
        WHEN marks >= 90 THEN 'A'
        WHEN marks >= 80 THEN 'B'
        WHEN marks >= 70 THEN 'C'
        WHEN marks >= 60 THEN 'D'
        ELSE 'F'
    END AS grade,

    CASE
        WHEN marks IS NULL THEN 'Pending'
        WHEN marks >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS result_status,

    CASE
        WHEN marks IS NULL THEN 'No feedback available'
        WHEN marks >= 90 THEN 'Excellent performance'
        WHEN marks >= 75 THEN 'Good performance'
        WHEN marks >= 40 THEN 'Keep improving'
        ELSE 'Additional support recommended'
    END AS feedback

FROM university.lab_students
ORDER BY
    semester,
    marks DESC NULLS LAST,
    student_id;
```

This is a small example of a reporting query.

The stored marks remain unchanged.

All grades, statuses and feedback are calculated dynamically.

---

# 🧠 15. How PostgreSQL Evaluates Functions and Expressions

When PostgreSQL processes a query containing functions, it must evaluate the expressions required by the query.

For example:

```sql
SELECT
    UPPER(full_name),
    ROUND(marks, 1)
FROM university.lab_students;
```

Conceptually:

```text
              INPUT ROW
                  |
          +-------+-------+
          |               |
          v               v
       full_name         marks
          |               |
          v               v
        UPPER()         ROUND()
          |               |
          v               v
     UPPERCASE TEXT    ROUNDED VALUE
          |               |
          +-------+-------+
                  |
                  v
             RESULT ROW
```

This is a conceptual explanation.

PostgreSQL's actual execution plan may evaluate expressions as part of different plan nodes and may optimise or transform the query.

## 15.1 Immutable, Stable and Volatile Functions

PostgreSQL classifies functions according to their volatility.

This is an important engineering concept.

### IMMUTABLE

An immutable function always returns the same result for the same input arguments.

Example:

```sql
ABS(-10)
```

The result is always 10.

### STABLE

A stable function returns the same result for the same arguments within a single statement's execution.

It may produce different results in another statement.

Example:

```sql
CURRENT_DATE
```

### VOLATILE

A volatile function may return different results even within one statement when evaluated multiple times.

Example:

```sql
RANDOM()
```

Another example:

```sql
CLOCK_TIMESTAMP()
```

### Comparison

| Classification | Behaviour |
|---|---|
| IMMUTABLE | Same inputs always produce the same result |
| STABLE | Same inputs produce the same result within a statement |
| VOLATILE | Results may change during statement execution |

This classification affects optimisation and where a function can legally be used, such as in index expressions.

Do not incorrectly mark a custom function IMMUTABLE if its result depends on time, database state or external information.

---

# 🏭 16. Industry Engineering — Functions Can Affect Index Usage

Imagine a large users table containing millions of records.

You execute:

```sql
SELECT *
FROM users
WHERE LOWER(email) = 'aman@example.com';
```

Suppose you have a normal index on:

```sql
CREATE INDEX idx_users_email
ON users(email);
```

The query applies LOWER() to the column.

The ordinary index on `email` may not directly support this expression.

PostgreSQL supports expression indexes.

Example:

```sql
CREATE INDEX idx_users_lower_email
ON users(LOWER(email));
```

Now the query expression can match the indexed expression.

Important:

- The query expression and index expression must be compatible.
- PostgreSQL still decides whether using the index is cost-effective.
- The index adds write and storage overhead.
- This is not a reason to index every function call.

## 16.1 Inspect the Plan

```sql
EXPLAIN
SELECT *
FROM users
WHERE LOWER(email) = 'aman@example.com';
```

Then:

```sql
EXPLAIN ANALYZE
SELECT *
FROM users
WHERE LOWER(email) = 'aman@example.com';
```

Compare plans before and after creating an appropriate expression index.

For a small practice table, PostgreSQL may still prefer a sequential scan.

That is normal.

---

# ⚠️ 17. Common Function and Expression Mistakes

| Mistake | Why It Happens | Correct Approach |
|---|---|---|
| Integer division | Both operands are integers | Cast to NUMERIC |
| Incorrect CASE ordering | Conditions overlap | Put higher-priority conditions first |
| NULL treated as zero | Missing and zero are confused | Use explicit NULL handling |
| CONCAT vs `||` confusion | Different NULL behaviour | Choose deliberately |
| ROUND assumed universal | Numeric types and languages differ | Understand the type and rounding rule |
| Timestamp confusion | Different time functions have different semantics | Choose the appropriate timestamp function |
| Unchecked CAST | Invalid source value | Validate before conversion |
| Repeated expensive function calls | Query expression complexity | Inspect execution plans |
| Incorrect IMMUTABLE declaration | Misunderstanding volatility | Declare correct function volatility |
| JSON extraction type confusion | `->` and `->>` confused | Understand JSON versus TEXT output |

---

# 🧪 18. Independent Practical Exercises

Complete these exercises without copying the previous queries.

## Exercise A — String Engineering

1. Convert every student name into uppercase.
2. Convert every email into lowercase.
3. Display the length of each name.
4. Remove unnecessary leading and trailing spaces from a supplied text value.
5. Replace one domain in an email string.
6. Extract the first five characters of a name.
7. Combine student name and semester using CONCAT_WS.

## Exercise B — Numeric Engineering

1. Calculate marks after adding 5.
2. Calculate half of each student's marks.
3. Round marks to one decimal place.
4. Find the absolute value of a negative number.
5. Demonstrate CEIL and FLOOR.
6. Calculate the square root of 81.
7. Find the greatest and smallest values from a supplied set.

## Exercise C — Date Engineering

1. Retrieve the current date.
2. Retrieve the current timestamp.
3. Compare NOW() and CLOCK_TIMESTAMP().
4. Extract the year from a timestamp.
5. Extract the month from a timestamp.
6. Truncate timestamps to the month.
7. Add 30 days to a date.
8. Convert a timestamp between timezones.

## Exercise D — Conditional Logic

1. Assign grades using CASE.
2. Categorise students as Pass or Fail.
3. Handle NULL marks separately.
4. Display different feedback based on marks.
5. Prioritise active students using CASE in ORDER BY.

## Exercise E — NULL Engineering

1. Display a fallback value using COALESCE.
2. Demonstrate NULLIF.
3. Prevent division by zero.
4. Compare two nullable values using IS DISTINCT FROM.

## Exercise F — JSON Engineering

1. Create a JSONB table.
2. Insert preferences.
3. Extract a JSON value using `->`.
4. Extract text using `->>`.
5. Filter using `@>`.
6. Update a JSONB property using jsonb_set.

---

# 🏗️ 19. Mini Project — DHritii Academic Evaluation Engine

Build a small academic reporting system using PostgreSQL.

Your system should produce an evaluation report for every student.

## Required Features

### 1. Student Information

Display:

- Student ID.
- Full name.
- Semester.
- Email.

### 2. Academic Evaluation

Calculate:

- Marks.
- Percentage.
- Grade.
- Pass/Fail status.

### 3. Feedback Generation

Generate feedback based on marks.

Example:

```text
90–100 → Outstanding
80–89  → Very Good
70–79  → Good
60–69  → Satisfactory
40–59  → Needs Improvement
Below 40 → Additional Support
NULL → Not Evaluated
```

### 4. Date Information

Display:

- Registration timestamp.
- Registration year.
- Registration month.

### 5. Dashboard Summary

Calculate:

- Total students.
- Evaluated students.
- Average marks.
- Highest marks.
- Lowest marks.

### 6. Data Quality

Handle:

- NULL marks.
- Unexpected text.
- Invalid numeric values.
- Missing timestamps.
- Incorrectly formatted names.

### 7. Engineering Documentation

Write a short report explaining:

- Which functions you used.
- Why you used CASE.
- How NULL values were handled.
- Which calculations are performed dynamically.
- Which calculations should be persisted, if any, and why.

---

# 🎓 20. AKTU and GATE Preparation

## Short-Answer Questions

1. Define SQL expression.
2. Differentiate operators and functions.
3. What is UPPER()?
4. What is LOWER()?
5. Explain LENGTH().
6. Differentiate LENGTH() and OCTET_LENGTH().
7. Explain CONCAT().
8. What is ROUND()?
9. Differentiate CEIL() and FLOOR().
10. What is CURRENT_TIMESTAMP?
11. Differentiate NOW() and CLOCK_TIMESTAMP().
12. What is DATE_TRUNC()?
13. Define COALESCE().
14. Define NULLIF().
15. What is a CASE expression?
16. What is an aggregate function?
17. Differentiate COUNT(*) and COUNT(column).
18. Explain JSONB extraction operators.
19. Define function volatility.
20. Differentiate IMMUTABLE, STABLE and VOLATILE.

## Long-Answer Questions

1. Explain SQL expressions with examples.
2. Explain common PostgreSQL string functions.
3. Explain numeric functions with suitable examples.
4. Explain date and time functions.
5. Explain type conversion using CAST.
6. Explain NULL-handling functions.
7. Explain CASE expressions with examples.
8. Explain aggregate functions.
9. Explain JSONB operators and functions.
10. Explain PostgreSQL function volatility categories.
11. Discuss expression indexes and their applications.
12. Explain the role of functions in database application development.

## Practical Questions

**Q1.** Convert names into uppercase and lowercase.

**Q2.** Calculate the length of each student name.

**Q3.** Round marks to two decimal places.

**Q4.** Extract the year from a timestamp.

**Q5.** Display the current transaction timestamp.

**Q6.** Demonstrate COALESCE and NULLIF.

**Q7.** Implement grade calculation using CASE.

**Q8.** Count students using COUNT(*).

**Q9.** Calculate the average marks using AVG().

**Q10.** Extract a JSONB property using `->>`.

---

# 🧠 21. Knowledge Mastery Quiz

### Q1. What is an SQL expression?

**Answer:** A combination of values, operators, column references and function calls that produces a result.

### Q2. Which function converts text into uppercase?

**Answer:** UPPER().

### Q3. Which function removes leading and trailing spaces?

**Answer:** TRIM().

### Q4. Which function rounds a number?

**Answer:** ROUND().

### Q5. Which function returns the smallest integer greater than or equal to a value?

**Answer:** CEIL().

### Q6. Which function extracts a year from a timestamp?

**Answer:** EXTRACT() or DATE_PART().

### Q7. Which function returns the first non-NULL argument?

**Answer:** COALESCE().

### Q8. What does NULLIF(10, 10) return?

**Answer:** NULL.

### Q9. Which expression implements conditional logic?

**Answer:** CASE.

### Q10. Which aggregate function counts rows?

**Answer:** COUNT(*).

### Q11. What is the difference between COUNT(*) and COUNT(column)?

**Answer:** COUNT(*) counts rows, whereas COUNT(column) counts non-NULL values in that column.

### Q12. Which operator extracts JSONB text?

**Answer:** `->>`.

### Q13. What does IMMUTABLE mean?

**Answer:** A function returns the same result for the same input arguments.

### Q14. What does VOLATILE mean?

**Answer:** A function may return different results even within a single statement.

### Q15. Does calculating marks + 5 inside SELECT permanently modify the stored marks?

**Answer:** No.

---

# 📊 22. Module 09 Mastery Rubric

| Competency | Evidence |
|---|---|
| Expressions | Build arithmetic and logical expressions |
| Operators | Use SQL operators correctly |
| String functions | Transform and extract text |
| Numeric functions | Perform calculations |
| Date functions | Extract and transform temporal values |
| Type conversion | Convert compatible values |
| NULL handling | Use COALESCE and NULLIF |
| Conditional logic | Implement CASE correctly |
| Aggregate foundations | Use COUNT, SUM, AVG, MIN and MAX |
| JSONB | Extract and modify JSON values |
| Function volatility | Explain IMMUTABLE, STABLE and VOLATILE |
| Performance | Understand expression indexes |
| Application engineering | Build data-transformation queries |

## Completion Criteria

You can mark this module complete when you can independently:

- Construct SQL expressions.
- Use common string functions.
- Perform numeric calculations.
- Work with dates and timestamps.
- Convert compatible types.
- Handle NULL values.
- Write CASE expressions.
- Use aggregate functions.
- Query and transform JSONB.
- Explain function volatility.
- Understand expression indexes.
- Build a practical academic evaluation report.

Reading is not mastery.

You must execute the queries, change the input values and solve unfamiliar problems.

---

# 🔗 23. Knowledge Bridge — Module 10

We have learned how to transform individual values and make decisions using SQL.

But now imagine the university wants to analyse an entire semester.

It needs answers to questions such as:

- How many students are in each semester?
- What is the average score in each semester?
- Which semester has the highest average marks?
- How many students passed?
- Which departments have more than 100 students?
- What is the total revenue generated by each course?

These questions require us to analyse groups of records.

That brings us to the next module.

## Next Module — Module 10: Aggregate Functions and Group-Based Data Analysis

We will cover:

1. COUNT, SUM, AVG, MIN and MAX in depth.
2. GROUP BY.
3. Grouping by multiple columns.
4. HAVING.
5. WHERE versus HAVING.
6. Conditional aggregation.
7. COUNT DISTINCT.
8. Aggregate NULL behaviour.
9. Group-based reporting.
10. Statistical analysis foundations.
11. Practical dashboard queries.
12. Aggregation performance.

---

# ❤️ 24. Final Engineering Lesson

Remember this transformation pipeline:

```text
             RAW DATABASE VALUES
                      |
                      v
                 EXPRESSIONS
                      |
                      v
                  FUNCTIONS
                      |
                      v
              CONDITIONAL LOGIC
                      |
                      v
              DATA TRANSFORMATION
                      |
                      v
                USEFUL RESULTS
                      |
                      v
              APPLICATION / REPORT
```

A beginner asks:

"How do I display a student's marks?"

A database engineer asks:

"How do I calculate the grade, handle missing values, apply the institution's evaluation rules, format the output, preserve the original data and produce a reliable result?"

That is the mindset we are building. 🧠

And remember: SQL's CASE statement is powerful, but please don't turn your entire database into a 900-line CASE expression. 😂

**Module 09 — SQL Expressions, Functions and Conditional Logic: Transform raw data into meaningful information.** 🚀
