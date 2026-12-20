# PostgreSQL L1 — Module 28: SQL Functions, Expressions and Operators 🧠

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 27 — SQL Window Functions  
> **Next Module:** Module 29 — Advanced DML, UPSERT and RETURNING

---

# 🎯 1. Mission Briefing — Teach SQL to Think

Imagine you are building a university management system. 🎓

The university wants its database to perform operations such as:

- Convert student names into uppercase.
- Calculate the percentage of marks.
- Determine whether a student passed or failed.
- Calculate age from date of birth.
- Replace missing values with meaningful defaults.
- Extract information from strings.
- Calculate discounts.
- Convert data types.
- Generate formatted reports.

You could perform these calculations in application code using Python, Java, C++ or JavaScript.

But PostgreSQL can perform many of them directly.

This is where three important SQL concepts enter:

1. **Expressions** — combinations of values, columns, operators and functions that produce results.
2. **Operators** — symbols or keywords that perform operations.
3. **Functions** — reusable operations that accept inputs and return results.

Think of them as three components of a computational machine.

```text
             INPUT DATA
                 |
                 v
          +--------------+
          |  EXPRESSIONS |
          +--------------+
                 |
          +------+------+
          |             |
          v             v
       OPERATORS     FUNCTIONS
          |             |
          +------+------+
                 |
                 v
           COMPUTATION
                 |
                 v
             RESULT
```

By the end of this module, you will understand how PostgreSQL evaluates and combines these components.

---

# 🌉 2. Knowledge Bridge — What We Already Know

Let's connect this module to previous lessons. 🔗

| Previous module | What we learned | Connection |
|---|---|---|
| 21 | SELECT | Retrieve values |
| 22 | Filtering | Evaluate conditions |
| 23 | JOIN | Combine related data |
| 24 | Aggregation | Calculate summaries |
| 25 | Subqueries and CTEs | Compose complex queries |
| 26 | Set operations | Combine result sets |
| 27 | Window functions | Analyse relationships across rows |
| 28 | Functions and expressions | Transform and calculate values |

Our journey is evolving.

```text
RETRIEVE
   |
   v
FILTER
   |
   v
COMBINE
   |
   v
AGGREGATE
   |
   v
ANALYSE
   |
   v
TRANSFORM
   |
   v
COMPUTE
   |
   v
PRODUCE BUSINESS RESULTS
```

---

# 🧠 3. What Is an Expression?

An expression is a combination of values, columns, operators, functions or other expressions that produces a result.

Consider:

```sql
SELECT 10 + 20;
```

Here:

- `10` is a value.
- `20` is a value.
- `+` is an operator.
- `10 + 20` is an expression.
- `30` is the result.

Another example:

```sql
SELECT UPPER('aman');
```

Here:

- `UPPER()` is a function.
- `'aman'` is its input.
- The complete function call is an expression.
- The result is `AMAN`.

An expression does not have to be complicated.

Even a single column reference can be an expression.

```sql
SELECT student_name
FROM students;
```

## 3.1 Expression Categories

| Category | Example |
|---|---|
| Constant expression | `10 + 20` |
| Column expression | `salary` |
| Arithmetic expression | `salary * 12` |
| Comparison expression | `marks >= 40` |
| Logical expression | `marks >= 40 AND attendance >= 75` |
| Function expression | `UPPER(student_name)` |
| Conditional expression | `CASE WHEN marks >= 40 THEN 'PASS' ELSE 'FAIL' END` |
| Type conversion expression | `CAST('100' AS INTEGER)` |

### Important Concept

Expressions are not limited to SELECT.

They can appear in:

- WHERE
- HAVING
- ORDER BY
- GROUP BY
- JOIN conditions
- UPDATE
- INSERT
- CHECK constraints
- DEFAULT expressions

---

# 🧮 4. Arithmetic Operators — PostgreSQL as a Calculator

Arithmetic operators perform mathematical calculations.

| Operator | Meaning | Example | Result |
|---|---|---|---|
| `+` | Addition | `10 + 5` | 15 |
| `-` | Subtraction | `10 - 5` | 5 |
| `*` | Multiplication | `10 * 5` | 50 |
| `/` | Division | `10 / 5` | 2 |
| `%` | Modulus | `10 % 3` | 1 |
| `^` | Exponentiation | `2 ^ 3` | 8 |

Example:

```sql
SELECT
    10 + 5 AS addition,
    10 - 5 AS subtraction,
    10 * 5 AS multiplication,
    10 / 5 AS division,
    10 % 3 AS remainder,
    2 ^ 3 AS power;
```

## 4.1 Integer Division — A Common Trap

Consider:

```sql
SELECT 5 / 2;
```

PostgreSQL performs integer division because both operands are integers.

Result:

```text
2
```

The fractional part is discarded.

To obtain a decimal result:

```sql
SELECT 5.0 / 2;
```

Result:

```text
2.5000000000000000
```

You can also explicitly convert a value:

```sql
SELECT 5::NUMERIC / 2;
```

### Engineering Lesson

When calculating percentages, averages or financial values, understand the data types of your operands.

Otherwise, your application may produce mathematically incorrect results despite perfectly valid SQL.

---

# ⚖️ 5. Comparison Operators — Asking Questions About Data

Comparison operators compare values and produce Boolean results.

A Boolean result is:

- TRUE
- FALSE
- UNKNOWN

The UNKNOWN result is especially important when NULL is involved.

| Operator | Meaning | Example |
|---|---|---|
| `=` | Equal | `marks = 90` |
| `<>` | Not equal | `marks <> 90` |
| `!=` | Not equal | `marks != 90` |
| `>` | Greater than | `salary > 30000` |
| `<` | Less than | `salary < 30000` |
| `>=` | Greater than or equal | `marks >= 40` |
| `<=` | Less than or equal | `marks <= 100` |

Example:

```sql
SELECT
    student_name,
    marks,
    marks >= 40 AS passed
FROM examination_results;
```

Possible output:

| Student | Marks | Passed |
|---|---:|---|
| Aman | 85 | TRUE |
| Riya | 35 | FALSE |

## 5.1 BETWEEN

BETWEEN checks whether a value lies within an inclusive range.

```sql
SELECT *
FROM examination_results
WHERE marks BETWEEN 40 AND 90;
```

This includes both 40 and 90.

Equivalent logical condition:

```sql
WHERE marks >= 40
  AND marks <= 90;
```

## 5.2 IN

IN checks whether a value matches any value in a list.

```sql
SELECT *
FROM students
WHERE department IN ('CSE', 'IT', 'ECE');
```

This is useful when checking membership in a known set.

## 5.3 LIKE and ILIKE

LIKE performs pattern matching.

```sql
SELECT *
FROM students
WHERE student_name LIKE 'A%';
```

This retrieves names beginning with A.

Common wildcards:

| Pattern | Meaning |
|---|---|
| `%` | Zero or more characters |
| `_` | Exactly one character |

ILIKE performs case-insensitive pattern matching in PostgreSQL.

```sql
SELECT *
FROM students
WHERE student_name ILIKE 'aman';
```

PostgreSQL also supports regular-expression operators, which we will explore in practical string processing.

---

# 🔗 6. Logical Operators — Combining Conditions

Logical operators combine Boolean conditions.

| Operator | Meaning |
|---|---|
| AND | Both conditions must be TRUE |
| OR | At least one condition must be TRUE |
| NOT | Negates a condition |

Example:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
  AND semester = 3;
```

This requires both conditions to be true.

Another example:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
   OR department = 'IT';
```

This accepts either department.

### Visualisation

```text
              AND
         /          \
       TRUE         TRUE
         \          /
          \        /
            TRUE
```

With OR:

```text
               OR
         /          \
       TRUE         FALSE
         \          /
          \        /
            TRUE
```

## 6.1 Operator Precedence

Consider:

```sql
WHERE department = 'CSE'
   OR department = 'IT'
  AND semester = 3;
```

AND has higher precedence than OR.

Therefore, the condition is interpreted as:

```sql
WHERE department = 'CSE'
   OR (
       department = 'IT'
       AND semester = 3
   );
```

To make the intended logic explicit, use parentheses.

```sql
WHERE (
    department = 'CSE'
    OR department = 'IT'
)
AND semester = 3;
```

**Engineering rule:** Use parentheses whenever a complicated condition might be misunderstood.

---

# 🧩 7. PostgreSQL NULL — The Missing Information Problem

NULL represents missing or unknown information.

It is not:

- Zero.
- An empty string.
- FALSE.
- A normal value.

Consider:

```sql
SELECT NULL = NULL;
```

The result is UNKNOWN, not TRUE.

Why?

Because PostgreSQL cannot determine whether two unknown values are equal.

## 7.1 Correct NULL Checking

Incorrect:

```sql
WHERE phone_number = NULL;
```

Correct:

```sql
WHERE phone_number IS NULL;
```

To find values that are present:

```sql
WHERE phone_number IS NOT NULL;
```

## 7.2 IS DISTINCT FROM

PostgreSQL provides a useful comparison operator:

```sql
SELECT NULL IS DISTINCT FROM NULL;
```

Result:

```text
FALSE
```

It treats NULL as a comparable value for this particular comparison.

Another example:

```sql
SELECT 10 IS DISTINCT FROM NULL;
```

Result:

```text
TRUE
```

This is useful when you need predictable NULL-aware comparisons.

---

# 🧮 8. Function Fundamentals — Reusable Computational Operations

A function is a reusable operation that accepts zero or more arguments and returns a result.

General syntax:

```sql
function_name(argument1, argument2, ...);
```

Example:

```sql
SELECT UPPER('aman');
```

Output:

```text
AMAN
```

Another example:

```sql
SELECT LENGTH('PostgreSQL');
```

Output:

```text
10
```

Functions reduce repeated calculations and help keep application logic consistent.

## 8.1 Function Categories

PostgreSQL provides many built-in functions.

| Category | Purpose |
|---|---|
| String functions | Manipulate text |
| Numeric functions | Perform mathematical calculations |
| Date/time functions | Work with dates and timestamps |
| Aggregate functions | Calculate summaries |
| Window functions | Analyse related rows |
| Conditional functions | Handle decisions and missing values |
| JSON functions | Process JSON documents |
| Array functions | Work with arrays |
| System information functions | Inspect database/session information |
| Conversion functions | Convert between types |

This module focuses on the major general-purpose categories.

---

# 🔤 9. String Functions — Working With Text

Imagine your application receives:

```text
"  aMaN sInGh  "
```

You want to normalize the value before displaying or comparing it.

PostgreSQL provides string functions.

## 9.1 UPPER()

Converts text to uppercase.

```sql
SELECT UPPER('aman singh');
```

Result:

```text
AMAN SINGH
```

## 9.2 LOWER()

Converts text to lowercase.

```sql
SELECT LOWER('AMAN SINGH');
```

Result:

```text
aman singh
```

## 9.3 INITCAP()

Capitalizes the first letter of each word according to PostgreSQL's capitalization rules.

```sql
SELECT INITCAP('aman singh');
```

Result:

```text
Aman Singh
```

## 9.4 LENGTH()

Returns the number of characters in a string.

```sql
SELECT LENGTH('PostgreSQL');
```

Result:

```text
10
```

For multibyte characters, PostgreSQL counts characters rather than bytes.

## 9.5 CHAR_LENGTH()

Returns the character length.

```sql
SELECT CHAR_LENGTH('Database');
```

Result:

```text
8
```

## 9.6 OCTET_LENGTH()

Returns the number of bytes.

```sql
SELECT OCTET_LENGTH('Database');
```

Result:

```text
8
```

For ASCII text, character length and byte length often match.

For multibyte UTF-8 characters, they may differ.

## 9.7 TRIM()

Removes leading and trailing spaces by default.

```sql
SELECT TRIM('  Aman  ');
```

Result:

```text
Aman
```

Other useful forms:

```sql
SELECT LTRIM('   Aman');
SELECT RTRIM('Aman   ');
```

## 9.8 CONCAT()

Combines strings.

```sql
SELECT CONCAT('Aman', ' ', 'Singh');
```

Result:

```text
Aman Singh
```

## 9.9 CONCAT_WS()

Combines strings using a separator.

```sql
SELECT CONCAT_WS(' ', 'Aman', 'Singh');
```

Result:

```text
Aman Singh
```

Unlike ordinary concatenation with `||`, CONCAT and CONCAT_WS have specific NULL-handling behaviour: NULL arguments are ignored by CONCAT, while CONCAT_WS skips NULL values after the separator.

## 9.10 SUBSTRING()

Extracts part of a string.

```sql
SELECT SUBSTRING('PostgreSQL' FROM 1 FOR 4);
```

Result:

```text
Post
```

## 9.11 REPLACE()

Replaces matching text.

```sql
SELECT REPLACE(
    'I love Java',
    'Java',
    'PostgreSQL'
);
```

Result:

```text
I love PostgreSQL
```

## 9.12 POSITION()

Finds the position of a substring.

```sql
SELECT POSITION('SQL' IN 'PostgreSQL');
```

The result is the starting position of the first matching substring.

## 9.13 LEFT() and RIGHT()

```sql
SELECT LEFT('PostgreSQL', 4);
```

Result:

```text
Post
```

```sql
SELECT RIGHT('PostgreSQL', 3);
```

Result:

```text
SQL
```

### String Function Summary

| Function | Purpose |
|---|---|
| UPPER | Uppercase |
| LOWER | Lowercase |
| INITCAP | Capitalize words |
| LENGTH | Character count |
| CHAR_LENGTH | Character count |
| OCTET_LENGTH | Byte count |
| TRIM | Remove surrounding characters |
| LTRIM | Remove leading characters |
| RTRIM | Remove trailing characters |
| CONCAT | Join strings |
| CONCAT_WS | Join using a separator |
| SUBSTRING | Extract part of a string |
| REPLACE | Replace matching text |
| POSITION | Find substring position |
| LEFT | Extract left portion |
| RIGHT | Extract right portion |

---

# 🔢 10. Numeric Functions — Mathematical Engineering

PostgreSQL provides numeric functions for calculations and transformations.

## 10.1 ABS()

Returns absolute value.

```sql
SELECT ABS(-50);
```

Result:

```text
50
```

## 10.2 ROUND()

Rounds a numeric value.

```sql
SELECT ROUND(12.567, 2);
```

Result:

```text
12.57
```

## 10.3 CEIL() and CEILING()

Returns the smallest integer greater than or equal to the value.

```sql
SELECT CEIL(12.2);
```

Result:

```text
13
```

## 10.4 FLOOR()

Returns the largest integer less than or equal to the value.

```sql
SELECT FLOOR(12.9);
```

Result:

```text
12
```

## 10.5 TRUNC()

Truncates a numeric value without rounding.

```sql
SELECT TRUNC(12.987, 2);
```

Result:

```text
12.98
```

## 10.6 MOD()

Returns the remainder.

```sql
SELECT MOD(10, 3);
```

Result:

```text
1
```

## 10.7 POWER()

Calculates exponentiation.

```sql
SELECT POWER(2, 5);
```

Result:

```text
32
```

## 10.8 SQRT()

Calculates the square root.

```sql
SELECT SQRT(144);
```

Result:

```text
12
```

### Practical Example — Calculate Discount

Suppose a product costs ₹10,000 and receives a 15% discount.

```sql
SELECT
    10000 AS original_price,
    15 AS discount_percentage,
    ROUND(
        10000 * (1 - 15.0 / 100),
        2
    ) AS final_price;
```

Result:

```text
8500.00
```

### Engineering Warning

For financial calculations, prefer NUMERIC/DECIMAL when exact decimal arithmetic is required.

Floating-point types represent approximate values.

---

# 📅 11. Date and Time Functions — Working With Time

Time-based data is everywhere:

- Orders.
- Payments.
- Student attendance.
- User registrations.
- Deliveries.
- Login history.
- Subscription expiry.

PostgreSQL offers powerful date/time functions.

## 11.1 CURRENT_DATE

Returns the current date.

```sql
SELECT CURRENT_DATE;
```

## 11.2 CURRENT_TIMESTAMP

Returns the current transaction timestamp.

```sql
SELECT CURRENT_TIMESTAMP;
```

## 11.3 LOCALTIME

Returns the current time without time zone.

```sql
SELECT LOCALTIME;
```

## 11.4 NOW()

Returns the current transaction timestamp.

```sql
SELECT NOW();
```

In PostgreSQL, NOW() and CURRENT_TIMESTAMP represent the transaction start time.

## 11.5 EXTRACT()

Extracts a field from a date/time value.

```sql
SELECT EXTRACT(
    YEAR FROM DATE '2026-12-20'
);
```

Result:

```text
2026
```

Other examples:

```sql
SELECT EXTRACT(
    MONTH FROM CURRENT_DATE
);

SELECT EXTRACT(
    DAY FROM CURRENT_DATE
);
```

## 11.6 DATE_PART()

Another way to extract date/time fields.

```sql
SELECT DATE_PART(
    'year',
    DATE '2026-12-20'
);
```

## 11.7 AGE()

Calculates an interval between timestamps.

```sql
SELECT AGE(
    DATE '2026-12-20',
    DATE '2005-01-01'
);
```

The result is an interval expressed in years, months and days.

## 11.8 DATE_TRUNC()

Truncates a timestamp to a specified precision.

```sql
SELECT DATE_TRUNC(
    'month',
    TIMESTAMP '2026-12-20 15:45:30'
);
```

Result:

```text
2026-12-01 00:00:00
```

## 11.9 INTERVAL

Represents a duration.

```sql
SELECT CURRENT_DATE + INTERVAL '7 days';
```

Another example:

```sql
SELECT CURRENT_TIMESTAMP - INTERVAL '1 hour';
```

### Practical Example — Subscription Expiry

```sql
SELECT
    user_id,
    subscription_start,
    subscription_start + INTERVAL '30 days'
        AS subscription_expiry
FROM subscriptions;
```

This calculates a 30-day expiry timestamp.

### Important Timezone Concept

PostgreSQL TIMESTAMPTZ represents an instant in time.

Its display depends on the session time zone.

It does not independently preserve the original named timezone entered by a user.

For applications involving international users, timezone handling must be designed carefully.

---

# 🔄 12. Type Conversion — Changing Data Types

Sometimes a value is stored as text but must be treated as a number.

Example:

```text
'100'
```

This is text.

We want an integer.

PostgreSQL provides CAST and `::`.

## 12.1 CAST()

```sql
SELECT CAST('100' AS INTEGER);
```

Result:

```text
100
```

## 12.2 PostgreSQL Shorthand

```sql
SELECT '100'::INTEGER;
```

Both expressions perform type conversion.

## 12.3 Numeric Conversion

```sql
SELECT CAST('125.75' AS NUMERIC(10,2));
```

## 12.4 Date Conversion

```sql
SELECT CAST('2026-12-20' AS DATE);
```

## 12.5 Text Conversion

```sql
SELECT 100::TEXT;
```

### Why Type Conversion Matters

Applications receive information from different sources.

For example:

- JSON APIs.
- CSV imports.
- User forms.
- External services.
- Legacy databases.

The same logical value may arrive in different data types.

Type conversion helps PostgreSQL interpret the data correctly.

### Important

A conversion can fail if the input cannot be represented by the target type.

For example:

```sql
SELECT 'hello'::INTEGER;
```

This produces an error.

Never assume arbitrary external text can safely be converted into a number.

---

# 🛟 13. COALESCE() — Handling Missing Values

Imagine a university database.

Some students have not submitted their practical marks.

Their marks column contains NULL.

The university wants to display zero when marks are missing.

COALESCE() solves this.

```sql
SELECT
    student_name,
    COALESCE(marks, 0) AS displayed_marks
FROM examination_results;
```

Syntax:

```sql
COALESCE(value1, value2, value3, ...);
```

It returns the first non-NULL argument.

Example:

```sql
SELECT COALESCE(NULL, NULL, 50, 100);
```

Result:

```text
50
```

### Visualisation

```text
INPUT VALUES
    |
    v
  NULL?
    |
    v
  NULL?
    |
    v
  50
    |
    v
FIRST NON-NULL VALUE
    |
    v
  RESULT: 50
```

### Practical Application

```sql
SELECT
    product_name,
    COALESCE(discount, 0) AS discount
FROM products;
```

### Important

COALESCE arguments must be convertible to a common compatible data type.

Also, replacing NULL with zero is a business decision, not a universal rule.

Sometimes NULL means unknown rather than zero.

---

# 🚫 14. NULLIF() — Avoiding Special Cases

NULLIF compares two expressions.

If they are equal, it returns NULL.

Otherwise, it returns the first expression.

Syntax:

```sql
NULLIF(value1, value2)
```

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

## 14.1 Avoid Division by Zero

Consider:

```sql
SELECT total_marks / total_subjects
FROM student_summary;
```

If total_subjects is zero, the calculation fails.

A safer expression:

```sql
SELECT
    total_marks::NUMERIC
    / NULLIF(total_subjects, 0)
FROM student_summary;
```

When total_subjects is zero, NULLIF returns NULL.

The division therefore produces NULL rather than a division-by-zero error.

### Engineering Insight

COALESCE and NULLIF are often used together.

```sql
SELECT COALESCE(
    total_marks::NUMERIC
    / NULLIF(total_subjects, 0),
    0
);
```

This returns zero if the denominator is zero or the resulting expression is NULL.

Use such a fallback only when zero is the correct business interpretation.

---

# 🚦 15. CASE — Teaching SQL to Make Decisions

Now comes one of the most useful SQL constructs.

Imagine the university grading system:

- 90 or above → A+
- 80 or above → A
- 70 or above → B
- 60 or above → C
- Below 60 → Needs Improvement

We need conditional logic.

PostgreSQL provides CASE.

## 15.1 Searched CASE

Syntax:

```sql
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ELSE default_result
END
```

Example:

```sql
SELECT
    student_name,
    marks,
    CASE
        WHEN marks >= 90 THEN 'A+'
        WHEN marks >= 80 THEN 'A'
        WHEN marks >= 70 THEN 'B'
        WHEN marks >= 60 THEN 'C'
        ELSE 'Needs Improvement'
    END AS grade
FROM examination_results;
```

### How Does PostgreSQL Evaluate It?

```text
           MARKS
              |
              v
          >= 90 ?
          /     \
        YES      NO
         |        |
         A+       v
              >= 80 ?
              /     \
            YES      NO
             |        |
             A        v
                  >= 70 ?
                  /     \
                YES      NO
                 |        |
                 B        v
                      >= 60 ?
                      /     \
                    YES      NO
                     |        |
                     C    NEEDS IMPROVEMENT
```

PostgreSQL evaluates WHEN conditions in order and returns the result for the first matching condition.

## 15.2 Simple CASE

A simple CASE compares one expression against several values.

```sql
SELECT
    student_name,
    department,
    CASE department
        WHEN 'CSE' THEN 'Computer Science'
        WHEN 'IT' THEN 'Information Technology'
        WHEN 'ECE' THEN 'Electronics'
        ELSE 'Other Department'
    END AS department_name
FROM students;
```

### Searched CASE vs Simple CASE

| Searched CASE | Simple CASE |
|---|---|
| Uses independent conditions | Compares one expression |
| Supports complex conditions | Useful for matching values |
| `CASE WHEN marks >= 90` | `CASE department WHEN 'CSE'` |

## 15.3 CASE in UPDATE

You can also use CASE in data modification.

```sql
UPDATE students
SET student_status =
    CASE
        WHEN attendance_percentage >= 75
            THEN 'ELIGIBLE'
        ELSE 'NOT ELIGIBLE'
    END;
```

This updates status according to attendance.

---

# 🧠 16. Conditional Aggregation — Combining CASE and Aggregates

Imagine the university wants to count passed and failed students in one query.

You can combine CASE with aggregate functions.

```sql
SELECT
    COUNT(*) AS total_students,

    COUNT(
        CASE
            WHEN marks >= 40 THEN 1
        END
    ) AS passed_students,

    COUNT(
        CASE
            WHEN marks < 40 THEN 1
        END
    ) AS failed_students

FROM examination_results;
```

Another PostgreSQL approach uses FILTER:

```sql
SELECT
    COUNT(*) AS total_students,

    COUNT(*) FILTER (
        WHERE marks >= 40
    ) AS passed_students,

    COUNT(*) FILTER (
        WHERE marks < 40
    ) AS failed_students

FROM examination_results;
```

Both approaches are useful.

FILTER is especially clear when applying conditions to individual aggregates.

---

# ⚙️ 17. Function Evaluation and NULL Behaviour

Not every function treats NULL in the same way.

Examples:

```sql
SELECT UPPER(NULL);
```

Returns NULL.

```sql
SELECT LENGTH(NULL);
```

Returns NULL.

```sql
SELECT CONCAT('Aman', NULL);
```

Returns:

```text
Aman
```

```sql
SELECT COALESCE(NULL, 10);
```

Returns:

```text
10
```

### Important Rule

Understand the NULL behaviour of each function instead of assuming that all functions behave identically.

---

# 🧬 18. PostgreSQL Function Volatility — A Deeper Engineering Concept

PostgreSQL functions have volatility classifications.

These classifications communicate how predictable a function is to the query planner.

There are three major categories.

## 18.1 IMMUTABLE

An immutable function always returns the same result for the same arguments.

Example:

```sql
ABS(-10)
```

For the same input, the result remains the same.

An immutable function does not depend on database state, time or external conditions.

## 18.2 STABLE

A stable function returns the same result for the same arguments within a single statement.

Its result may depend on database or session information.

Example:

```sql
CURRENT_DATE
```

Its value is stable within the relevant transaction context, although it changes over time between transactions.

## 18.3 VOLATILE

A volatile function may return different results even when called with the same arguments.

Example:

```sql
RANDOM()
```

Each call may produce a different value.

### Comparison

| Category | Behaviour | Example |
|---|---|---|
| IMMUTABLE | Same input, same result indefinitely | ABS |
| STABLE | Same result within a statement | CURRENT_DATE |
| VOLATILE | May change between calls | RANDOM |

### Why Does PostgreSQL Care?

The planner uses volatility information when deciding which transformations and optimisations are valid.

Incorrectly marking a custom function IMMUTABLE can produce incorrect results.

For example, a function that reads changing table data must not be declared immutable.

This classification also matters for expression indexes and generated expressions.

---

# 🏗️ 19. Function vs Expression vs Operator

These concepts are related but not identical.

| Concept | Example | Purpose |
|---|---|---|
| Value | `10` | Data input |
| Operator | `+` | Performs an operation |
| Function | `ABS(-10)` | Reusable computation |
| Expression | `10 + ABS(-5)` | Complete calculation |

Consider:

```sql
SELECT
    salary * 12 AS annual_salary,
    UPPER(student_name) AS formatted_name,
    CASE
        WHEN marks >= 40 THEN 'PASS'
        ELSE 'FAIL'
    END AS result
FROM student_records;
```

Here we have:

- Arithmetic expressions.
- Function calls.
- Conditional expressions.
- Column references.

All combined in a single SQL statement.

---

# 🔬 20. Practical Engineering Project — University Result Processor

Now we will combine what we have learned.

Create a table:

```sql
CREATE TABLE university_results (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks NUMERIC(5,2),
    attendance NUMERIC(5,2),
    total_marks NUMERIC(5,2) DEFAULT 100
);
```

Insert sample data:

```sql
INSERT INTO university_results
VALUES
    (1, 'Aman Singh', 'CSE', 85, 88, 100),
    (2, 'Riya Sharma', 'CSE', 95, 92, 100),
    (3, 'Arjun Verma', 'CSE', 35, 65, 100),
    (4, 'Neha Gupta', 'IT', 90, 85, 100),
    (5, 'Kabir Khan', 'IT', NULL, 80, 100),
    (6, 'Sara Ali', 'IT', 72, 90, 100);
```

## Task 1 — Normalize Names

```sql
SELECT
    UPPER(TRIM(student_name)) AS normalized_name
FROM university_results;
```

## Task 2 — Calculate Percentage

```sql
SELECT
    student_name,
    ROUND(
        marks / NULLIF(total_marks, 0) * 100,
        2
    ) AS percentage
FROM university_results;
```

## Task 3 — Handle Missing Marks

```sql
SELECT
    student_name,
    COALESCE(marks, 0) AS displayed_marks
FROM university_results;
```

## Task 4 — Determine Pass/Fail

```sql
SELECT
    student_name,
    marks,
    CASE
        WHEN marks IS NULL THEN 'NOT EVALUATED'
        WHEN marks >= 40 THEN 'PASS'
        ELSE 'FAIL'
    END AS result
FROM university_results;
```

## Task 5 — Determine Attendance Eligibility

```sql
SELECT
    student_name,
    attendance,
    CASE
        WHEN attendance >= 75 THEN 'ELIGIBLE'
        ELSE 'NOT ELIGIBLE'
    END AS eligibility
FROM university_results;
```

## Task 6 — Generate a Complete Report

```sql
SELECT
    student_id,
    INITCAP(TRIM(student_name)) AS student_name,
    UPPER(department) AS department,
    COALESCE(marks, 0) AS marks,

    ROUND(
        COALESCE(marks, 0)
        / NULLIF(total_marks, 0) * 100,
        2
    ) AS percentage,

    CASE
        WHEN marks IS NULL THEN 'NOT EVALUATED'
        WHEN marks >= 90 THEN 'A+'
        WHEN marks >= 80 THEN 'A'
        WHEN marks >= 70 THEN 'B'
        WHEN marks >= 60 THEN 'C'
        WHEN marks >= 40 THEN 'D'
        ELSE 'FAIL'
    END AS grade

FROM university_results
ORDER BY student_id;
```

This project combines text processing, arithmetic, type-aware calculations, NULL handling and conditional logic.

---

# 🏢 21. Real Industry Applications

| Industry | Problem | SQL capabilities |
|---|---|---|
| Banking | Calculate interest and balances | Numeric functions, expressions |
| E-commerce | Apply discounts | CASE, arithmetic |
| Education | Calculate grades | CASE, ROUND |
| Healthcare | Process patient measurements | Numeric and date functions |
| SaaS | Normalize user information | String functions |
| Finance | Handle missing financial data | COALESCE, NULLIF |
| Logistics | Calculate delivery dates | Date/time functions |
| Analytics | Build conditional metrics | CASE, FILTER |
| HR | Calculate employee tenure | AGE, date functions |
| Data engineering | Convert imported values | CAST, type conversion |

The key engineering idea is to place calculations where they are most appropriate.

Not every transformation belongs in the database.

Not every transformation belongs in application code.

You must understand the requirements, data ownership, consistency and performance implications before deciding.

---

# ⚠️ 22. Common Mistakes and Debugging

| Mistake | Why it is wrong | Better approach |
|---|---|---|
| `NULL = NULL` | Returns UNKNOWN | Use IS NULL |
| Integer division for percentages | Fractional part is discarded | Convert to NUMERIC |
| Division by zero | Produces an error | Use NULLIF |
| Assuming all functions ignore NULL | NULL behaviour varies | Check function semantics |
| Using COALESCE everywhere | May hide missing information | Apply business rules |
| Using floating point for exact money | Approximation may occur | Use NUMERIC |
| Assuming CAST always succeeds | Invalid input can fail | Validate source data |
| Using CASE conditions in wrong order | Earlier conditions take priority | Order conditions carefully |
| Marking a function IMMUTABLE incorrectly | Can invalidate optimisation assumptions | Choose correct volatility |
| Forgetting parentheses in logical conditions | Changes condition interpretation | Group conditions explicitly |

---

# 🧪 23. Laboratory Exercises

Complete these exercises independently.

### Lab 1 — Arithmetic

Calculate:

- Total marks.
- Average marks.
- Remaining marks.
- Percentage.

### Lab 2 — String Processing

Use:

- UPPER.
- LOWER.
- INITCAP.
- TRIM.
- SUBSTRING.
- REPLACE.

### Lab 3 — Numeric Processing

Use:

- ABS.
- ROUND.
- CEIL.
- FLOOR.
- TRUNC.
- POWER.
- SQRT.

### Lab 4 — Date Processing

Calculate:

- Current date.
- Current timestamp.
- Subscription expiry.
- Years of service.
- Monthly grouping.

### Lab 5 — NULL Handling

Use:

- COALESCE.
- NULLIF.
- IS NULL.
- IS NOT NULL.
- IS DISTINCT FROM.

### Lab 6 — Conditional Logic

Build a grading system using CASE.

### Lab 7 — Conditional Aggregation

Count passed, failed and unassessed students.

### Lab 8 — Data Conversion

Import text values and convert valid values into numeric or date types.

### Lab 9 — Function Volatility

Investigate IMMUTABLE, STABLE and VOLATILE behaviour.

### Lab 10 — Query Review

Review a university result query for:

- Incorrect type conversions.
- NULL handling.
- Integer division.
- Unnecessary function calls.
- Incorrect conditional ordering.

---

# 🎓 24. AKTU Examination Preparation

## Important Definitions

**1. Expression**

A combination of values, operators, functions and column references that evaluates to a result.

**2. Operator**

A symbol or keyword that performs an operation on one or more operands.

**3. Function**

A reusable computational operation that accepts arguments and returns a result.

**4. COALESCE**

Returns the first non-NULL argument.

**5. NULLIF**

Returns NULL if its two arguments are equal; otherwise returns the first argument.

**6. CASE**

A conditional expression that selects a result according to matching conditions.

**7. Type Casting**

The conversion of a value from one data type to another.

**8. Function Volatility**

A PostgreSQL function property describing whether its result can change across calls or statements.

## Important Questions

1. Define SQL expressions.
2. Explain arithmetic operators with examples.
3. Explain comparison operators.
4. Explain logical operators.
5. Explain operator precedence.
6. What is NULL?
7. Differentiate NULL and zero.
8. Explain string functions.
9. Explain numeric functions.
10. Explain date/time functions.
11. Explain type conversion.
12. Explain COALESCE and NULLIF.
13. Explain CASE expressions.
14. Explain conditional aggregation.
15. Differentiate IMMUTABLE, STABLE and VOLATILE functions.

---

# 🧠 25. GATE Preparation — Conceptual Check

### Question 1

What is the result of:

```sql
SELECT 5 / 2;
```

**Answer:** `2`, because both operands are integers.

### Question 2

What does this return?

```sql
SELECT COALESCE(NULL, NULL, 10, 20);
```

**Answer:** `10`.

### Question 3

What does this return?

```sql
SELECT NULLIF(10, 10);
```

**Answer:** NULL.

### Question 4

What is the result of:

```sql
SELECT NULL = NULL;
```

**Answer:** UNKNOWN.

### Question 5

Which operator checks for missing values?

**Answer:** IS NULL.

### Question 6

Which function converts text to uppercase?

**Answer:** UPPER().

### Question 7

Which PostgreSQL function calculates the absolute value?

**Answer:** ABS().

### Question 8

Which CASE branch is selected?

**Answer:** The first WHEN condition that evaluates to TRUE.

### Question 9

Which volatility category indicates that a function may return different results on successive calls?

**Answer:** VOLATILE.

### Question 10

Why can integer division create incorrect percentages?

**Answer:** Because the fractional part may be discarded before the percentage calculation is completed.

---

# 🏆 26. Independent Engineering Challenges

### Challenge A — Student Grading Engine

Build a grading system that handles missing marks and different grade boundaries.

### Challenge B — Salary Calculator

Calculate:

- Monthly salary.
- Annual salary.
- Taxable amount.
- Bonus.
- Final salary.

### Challenge C — Text Normalization

Normalize inconsistent user-entered names.

### Challenge D — Subscription Manager

Calculate subscription expiry using date and interval operations.

### Challenge E — Missing Data Investigator

Identify where NULL values appear and decide whether each represents unknown, unavailable or genuinely absent information.

### Challenge F — Financial Precision

Compare NUMERIC and floating-point calculations using representative financial values.

### Challenge G — Conditional Reporting

Create a report containing passed, failed and unassessed student counts.

### Challenge H — Query Review

Find and correct five intentionally introduced SQL calculation bugs.

### Challenge I — Function Behaviour

Investigate the difference between IMMUTABLE, STABLE and VOLATILE functions.

### Challenge J — Production-Style Result Processor

Build a reusable university result-processing query that handles inconsistent text, missing marks, invalid denominators and grade calculations.

---

# 🏁 27. Mastery Checklist

| Competency | Evidence |
|---|---|
| Expressions | Identify and construct expressions |
| Arithmetic operators | Calculate numeric results |
| Comparison operators | Build correct predicates |
| Logical operators | Combine conditions |
| Operator precedence | Interpret complex expressions |
| NULL semantics | Handle unknown values correctly |
| String functions | Transform text |
| Numeric functions | Perform mathematical calculations |
| Date/time functions | Process timestamps and intervals |
| Type conversion | Convert compatible values |
| COALESCE | Handle missing values |
| NULLIF | Avoid special-case errors |
| CASE | Implement conditional logic |
| Conditional aggregation | Build grouped conditional metrics |
| Volatility | Understand function classification |
| Query engineering | Combine capabilities into a working result processor |

**Mastery requirement:** You should be able to read a business requirement, translate it into SQL expressions and select suitable operators and functions without blindly memorising syntax.

---

# 🔗 28. Knowledge Bridge — Next Module

We can now:

- Retrieve data.
- Filter data.
- Join data.
- Aggregate data.
- Analyse windows.
- Transform text.
- Calculate numerical results.
- Process dates.
- Handle missing values.
- Apply conditional logic.

The next challenge is modifying database records efficiently and safely.

Imagine an e-commerce application receiving a new order.

What happens if the order already exists?

Should the database:

- Insert a new row?
- Update the existing row?
- Ignore the duplicate?
- Return the modified record?

These are real database engineering problems.

## Next Module 29 — Advanced DML, UPSERT and RETURNING

Topics:

1. INSERT engineering.
2. Multi-row INSERT.
3. INSERT ... SELECT.
4. UPDATE engineering.
5. DELETE engineering.
6. UPSERT.
7. ON CONFLICT.
8. DO NOTHING.
9. DO UPDATE.
10. RETURNING.
11. Data modification with CTEs.
12. Atomic updates.
13. Concurrency considerations.
14. Idempotent write operations.
15. Real-world payment and order-processing examples.

---

# ❤️ Final Thought

SQL is not merely a language for asking questions about data.

It is also a language for expressing calculations, transformations and business rules.

An engineer does not simply memorise that UPPER() converts text into uppercase.

An engineer understands:

- What input the function accepts.
- What result it produces.
- How it handles NULL.
- What type it returns.
- Whether it is appropriate for the workload.
- What happens when its assumptions fail.

That is the difference between knowing SQL syntax and understanding SQL engineering.

**Keep experimenting. Every query you debug is another piece of your engineering brain getting stronger.** 🚀
