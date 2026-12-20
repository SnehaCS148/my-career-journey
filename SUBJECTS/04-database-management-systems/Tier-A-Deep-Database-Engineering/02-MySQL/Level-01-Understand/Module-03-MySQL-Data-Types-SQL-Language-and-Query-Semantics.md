# 🍎 MODULE 03 — MYSQL DATA TYPES, SQL LANGUAGE AND QUERY SEMANTICS

**Subject:** 04 — Database Management Systems & Database Engineering  
**Technology:** MySQL  
**Tier:** A — Deep Engineering  
**Level:** L1 — Understand  
**Module:** 03 of 05  
**Difficulty:** Beginner → Intermediate → Advanced Conceptual Understanding

---

# 🧭 1. Our Mission — Teach MySQL How to Understand Data

Imagine you are building a university management application. 🎓

Your application needs to store:

- Student names.
- Student ages.
- Examination marks.
- Admission dates.
- Fees.
- Email addresses.
- Profile photographs.
- Student preferences.

Now think carefully. 🤔

Would you store all these values in the same way?

For example:

```text
Aman
20
85.75
2026-12-20
aman@example.com
```

Obviously not! 😁

A person's name is text.

Age is a number.

Examination marks may require decimal precision.

Admission date represents a date.

An email address is textual information.

Each kind of information has different requirements.

This is why databases use **data types**.

And once data is stored, we need a language to communicate with the database.

That language is SQL.

## Our learning journey

```text
                  MODULE 03
                       │
          ┌────────────┴────────────┐
          ▼                         ▼
      DATA TYPES                  SQL
          │                         │
          ▼                         ▼
   How data is represented   How data is manipulated
          │                         │
          ▼                         ▼
    Numeric values            SQL statements
    Text values                Expressions
    Dates and time             Operators
    Binary values              Functions
    JSON                       Queries
    Spatial data               Query semantics
          │                         │
          └────────────┬────────────┘
                       ▼
               DATA UNDERSTANDING
                       │
                       ▼
                SQL REASONING
```

By the end, you should understand not only how to write SQL, but also why different SQL expressions behave differently. 🧠

---

# 🧩 PART 01 — UNDERSTANDING SQL

# 2. What Is SQL?

SQL stands for **Structured Query Language**.

It is a language used to define, manipulate, retrieve and control data in relational database systems.

Think of MySQL as a database manager.

SQL is the language through which you communicate with it.

### Real-world analogy 📱

Imagine sending instructions to a smart assistant.

You say:

- Show me all students.
- Add a new student.
- Change a student's department.
- Delete an incorrect record.

SQL allows an application or user to express similar database operations.

For example:

```sql
SELECT *
FROM students;
```

This asks MySQL to retrieve rows from the `students` table.

Another example:

```sql
INSERT INTO students (student_id, name)
VALUES (101, 'Aman');
```

This requests insertion of a new student record.

**Important:** SQL is declarative in nature.

You generally describe what result you want rather than specifying every low-level step required to retrieve it.

---

# 3. Declarative vs Procedural Programming

This is an important computer science concept.

## 3.1 Procedural Approach

In procedural programming, you describe the sequence of operations to perform.

Example in Python:

```python
students = [
    {"name": "Aman", "department": "CSE"},
    {"name": "Riya", "department": "ECE"},
    {"name": "Kabir", "department": "CSE"}
]

result = []

for student in students:
    if student["department"] == "CSE":
        result.append(student["name"])

print(result)
```

You explicitly describe:

1. Start with the student collection.
2. Examine each student.
3. Check the department.
4. Add matching names.
5. Display the result.

## 3.2 Declarative Approach

SQL:

```sql
SELECT name
FROM students
WHERE department = 'CSE';
```

You describe the desired result.

MySQL determines an execution strategy.

### Visual comparison

```text
PROCEDURAL
     │
     ▼
HOW TO PERFORM THE TASK
     │
     ▼
STEP 1 → STEP 2 → STEP 3


DECLARATIVE
     │
     ▼
WHAT RESULT IS REQUIRED
     │
     ▼
DATABASE CHOOSES EXECUTION STRATEGY
```

SQL is primarily declarative, although SQL also includes procedural extensions and control-flow features in stored programs.

---

# 4. SQL Standards and MySQL Dialect

SQL is not one completely identical language across every database product.

There are SQL standards, but individual database systems implement features differently.

For example:

- MySQL.
- PostgreSQL.
- Oracle Database.
- Microsoft SQL Server.
- SQLite.

They share many SQL concepts, but their syntax, functions, data types and behaviour can differ.

### Example

MySQL supports:

```sql
SELECT *
FROM students
LIMIT 5;
```

Other database systems may use different syntax for limiting returned rows.

### Important terminology

**SQL standard:** A published specification describing SQL language behaviour.

**SQL dialect:** A database product's implementation and extensions of SQL.

**MySQL SQL:** The SQL implementation and features supported by MySQL.

### Engineering lesson 🧠

Never assume that a query written for PostgreSQL will run unchanged in MySQL.

Always check the target DBMS documentation.

---

# 🗂️ PART 02 — SQL LANGUAGE CATEGORIES

# 5. Major Categories of SQL Commands

SQL statements are commonly grouped into five educational categories.

```text
                     SQL
                      │
       ┌──────────────┼──────────────┐
       ▼              ▼              ▼
      DDL            DML            DQL
       │              │              │
   STRUCTURE        DATA           RETRIEVE
       │              │              │
       └──────────────┼──────────────┘
                      │
                ┌─────┴─────┐
                ▼           ▼
               DCL         TCL
                │           │
             ACCESS      TRANSACTION
```

Let's understand each category.

## 5.1 DDL — Data Definition Language

DDL is used to define or modify database structures.

Common commands:

- CREATE.
- ALTER.
- DROP.
- TRUNCATE.

### CREATE

Creates a database object.

```sql
CREATE DATABASE university;
```

Creates a database named `university`.

### ALTER

Modifies an existing database object.

```sql
ALTER TABLE students
ADD COLUMN email VARCHAR(255);
```

Adds an email column.

### DROP

Removes a database object.

```sql
DROP TABLE students;
```

Removes the table definition and its data.

### TRUNCATE

Removes all rows from a table while retaining the table structure.

```sql
TRUNCATE TABLE students;
```

**Important:** MySQL's DDL statements generally cause implicit commits in relevant circumstances, so do not assume they behave like ordinary rollback-friendly DML statements.

## 5.2 DML — Data Manipulation Language

DML is used to modify data stored in database objects.

Common commands:

- INSERT.
- UPDATE.
- DELETE.

### INSERT

```sql
INSERT INTO students (student_id, name)
VALUES (101, 'Aman');
```

Adds a row.

### UPDATE

```sql
UPDATE students
SET name = 'Aman Singh'
WHERE student_id = 101;
```

Changes an existing record.

### DELETE

```sql
DELETE FROM students
WHERE student_id = 101;
```

Deletes matching records.

⚠️ **Danger zone:** An UPDATE or DELETE without a suitable WHERE condition may affect every row in the table.

## 5.3 DQL — Data Query Language

DQL is commonly used as an educational category for data-retrieval statements.

The main command is:

```sql
SELECT
```

Example:

```sql
SELECT name, department
FROM students;
```

Retrieves selected columns.

**Technical note:** DQL is a convenient teaching classification; SQL specifications do not always define these five categories as independent formal language classes.

## 5.4 DCL — Data Control Language

DCL deals with access permissions.

Common commands:

- GRANT.
- REVOKE.

Example:

```sql
GRANT SELECT
ON university.students
TO 'reader'@'localhost';
```

This grants SELECT permission on the specified table to the account.

Another example:

```sql
REVOKE SELECT
ON university.students
FROM 'reader'@'localhost';
```

Revokes the corresponding permission.

Actual account creation, authentication and privilege administration require additional MySQL-specific considerations.

## 5.5 TCL — Transaction Control Language

TCL is commonly used to control transactions.

Important commands:

- START TRANSACTION.
- COMMIT.
- ROLLBACK.
- SAVEPOINT.

Example:

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 500
WHERE account_id = 2;

COMMIT;
```

The transaction groups operations into one logical unit.

We will deeply explore transaction behaviour in Module 05.

### Quick revision table

| Category | Purpose | Commands |
|---|---|---|
| DDL | Define structures | CREATE, ALTER, DROP, TRUNCATE |
| DML | Modify data | INSERT, UPDATE, DELETE |
| DQL | Retrieve data | SELECT |
| DCL | Manage permissions | GRANT, REVOKE |
| TCL | Control transactions | COMMIT, ROLLBACK, SAVEPOINT |

---

# 🔢 PART 03 — MYSQL NUMERIC DATA TYPES

# 6. Why Do Numeric Data Types Matter?

Imagine storing a student's examination marks.

```text
85
85.5
85.75
```

Should all three values use the same type?

Not necessarily.

Different numeric types have different:

- Ranges.
- Precision.
- Storage requirements.
- Arithmetic behaviour.
- Representation characteristics.

Choosing the correct type helps maintain data correctness.

---

# 7. Integer Data Types

Integer types represent whole numbers.

MySQL provides:

| Type | Storage | Signed range |
|---|---:|---|
| TINYINT | 1 byte | -128 to 127 |
| SMALLINT | 2 bytes | -32,768 to 32,767 |
| MEDIUMINT | 3 bytes | -8,388,608 to 8,388,607 |
| INT | 4 bytes | -2³¹ to 2³¹−1 |
| BIGINT | 8 bytes | -2⁶³ to 2⁶³−1 |

Unsigned integer types support non-negative values with a larger positive range.

For example:

| Type | Unsigned maximum |
|---|---:|
| TINYINT | 255 |
| SMALLINT | 65,535 |
| MEDIUMINT | 16,777,215 |
| INT | 4,294,967,295 |
| BIGINT | 2⁶⁴−1 |

### 7.1 TINYINT

Useful for relatively small integer ranges.

Example:

```sql
age TINYINT UNSIGNED
```

### 7.2 SMALLINT

Useful for values that need a larger range than TINYINT.

### 7.3 MEDIUMINT

A MySQL-specific integer type with a three-byte storage size.

### 7.4 INT

A common integer type.

Example:

```sql
student_id INT
```

### 7.5 BIGINT

Used when a value may exceed the range of INT.

Example:

```sql
transaction_id BIGINT
```

### Important concept: Signed vs Unsigned

A signed integer can represent negative and positive values.

An unsigned integer represents only non-negative values.

For example:

```sql
quantity INT UNSIGNED
```

This prevents negative values at the type-range level.

However, application-level business rules may require additional constraints.

### Engineering warning

Do not select an integer type based only on today's data.

Think about future growth and maximum possible values.

---

# 8. DECIMAL and NUMERIC

These types represent exact decimal values within their declared precision and scale.

They are especially important for financial calculations.

Example:

```sql
price DECIMAL(10, 2)
```

What does this mean?

- Precision = 10 total digits.
- Scale = 2 digits after the decimal point.

Examples:

```text
1250.50
99999999.99
0.75
```

### Why use DECIMAL for money?

Imagine calculating a bank transaction.

Binary floating-point types may not represent every decimal fraction exactly.

For financial values, exact decimal representation is generally preferred.

Example:

```sql
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    price DECIMAL(10, 2)
);
```

### Precision and scale visualisation

```text
DECIMAL(10,2)

Total digits = 10

99999999.99
│        │
│        └── 2 fractional digits
└─────────── 8 integer digits
```

### Important

`DECIMAL` is not unlimited precision.

The declared precision and scale determine the permitted values.

MySQL supports a maximum precision of 65 digits for DECIMAL.

---

# 9. FLOAT and DOUBLE

FLOAT and DOUBLE are approximate numeric types.

They use floating-point representation.

### FLOAT

Uses single-precision floating-point representation.

### DOUBLE

Uses double-precision floating-point representation.

They are useful for scientific and engineering calculations where approximate representation is acceptable.

Example:

```sql
temperature FLOAT
```

### Why are they approximate?

Computers use finite binary representations.

Some decimal fractions cannot be represented exactly in binary floating-point.

For example, a calculation involving:

```text
0.1 + 0.2
```

may produce a value that is not exactly equal to decimal 0.3.

This is not a MySQL-specific defect.

It is a general property of binary floating-point arithmetic.

### Comparison

| Type | Representation | Typical use |
|---|---|---|
| INT | Exact integer | Counts and identifiers |
| BIGINT | Exact large integer | Large counters |
| DECIMAL | Exact decimal | Money and precise decimal quantities |
| FLOAT | Approximate floating-point | Scientific values |
| DOUBLE | Approximate floating-point | Higher-precision approximate calculations |

### Engineering rule

Use DECIMAL for monetary values when exact decimal arithmetic is required.

Use FLOAT or DOUBLE when approximate floating-point arithmetic is appropriate.

---

# 🔤 PART 04 — CHARACTER AND STRING DATA TYPES

# 10. What Is a String?

A string is a sequence of characters.

Examples:

```text
Aman
Computer Science
Hello World
aman@example.com
```

Databases use character data types to represent textual information.

MySQL provides several options.

---

# 11. CHAR

CHAR is a fixed-length character type.

Example:

```sql
gender_code CHAR(1)
```

It is suitable for values with a predictable fixed length.

Examples:

```text
M
F
X
```

### Visualisation

Imagine reserving a fixed-size box for every value.

```text
CHAR(5)

'CAT' → [C][A][T][ ][ ]
'DOG' → [D][O][G][ ][ ]
```

MySQL handles trailing spaces according to its CHAR storage and retrieval rules.

Do not assume every string comparison involving spaces behaves identically across data types and collations.

---

# 12. VARCHAR

VARCHAR is a variable-length character type.

Example:

```sql
student_name VARCHAR(100)
```

It can store strings with different lengths up to the declared maximum.

### Visualisation

```text
VARCHAR(10)

'CAT'       → [C][A][T]
'COMPUTER'  → [C][O][M][P][U][T][E][R]
```

Unlike CHAR, VARCHAR does not reserve the full declared character length for every stored value.

It uses length information and the actual value's encoded bytes.

### CHAR vs VARCHAR

| CHAR | VARCHAR |
|---|---|
| Fixed-length character type | Variable-length character type |
| Suitable for predictable lengths | Suitable for variable lengths |
| Trailing-space behaviour is special | Stores variable-length values |
| May waste space for short values | Storage depends on actual value length |

### Example engineering decisions

```sql
country_code CHAR(2)

student_name VARCHAR(100)

email VARCHAR(255)
```

These are possible choices, not universal requirements.

---

# 13. TEXT Data Types

MySQL provides several TEXT types.

| Type | Maximum size |
|---|---:|
| TINYTEXT | 255 bytes |
| TEXT | 65,535 bytes |
| MEDIUMTEXT | 16,777,215 bytes |
| LONGTEXT | 4,294,967,295 bytes |

Actual usable character counts depend on character encoding.

For example, UTF-8 characters may use different numbers of bytes.

### Examples

- Article content.
- Long descriptions.
- Comments.
- Documentation.
- Messages.

Example:

```sql
CREATE TABLE articles (
    article_id BIGINT PRIMARY KEY,
    title VARCHAR(255),
    body MEDIUMTEXT
);
```

### Important

Do not automatically use LONGTEXT for every textual column.

Choose a type based on realistic requirements.

---

# 14. BINARY and VARBINARY

These types store binary strings rather than character strings.

### BINARY

Fixed-length binary data.

### VARBINARY

Variable-length binary data.

Examples of binary information:

- Encoded identifiers.
- Hashes.
- Binary tokens.
- Certain compact data representations.

Example:

```sql
file_hash BINARY(32)
```

This could represent a 32-byte hash.

---

# 15. BLOB Data Types

BLOB stands for Binary Large Object.

MySQL provides:

| Type | Maximum size |
|---|---:|
| TINYBLOB | 255 bytes |
| BLOB | 65,535 bytes |
| MEDIUMBLOB | 16,777,215 bytes |
| LONGBLOB | 4,294,967,295 bytes |

BLOB types store binary data.

Examples:

- Images.
- Audio.
- Documents.
- Binary payloads.

However, storing large media files directly in a relational database is not automatically the best architecture.

A common design is:

1. Store the actual media in object storage.
2. Store its identifier, URL, checksum and metadata in MySQL.

This depends on consistency, backup, security and workload requirements.

---

# 📅 PART 05 — DATE AND TIME DATA TYPES

# 16. Why Are Temporal Types Important?

Imagine storing an examination schedule.

```text
Exam date: 2026-12-25
Exam time: 10:30 AM
```

You should not store every date and time as arbitrary text.

Database temporal types provide specialised representation and operations.

MySQL supports several temporal data types.

---

# 17. DATE

Stores a calendar date.

Format:

```text
YYYY-MM-DD
```

Example:

```sql
admission_date DATE
```

Example value:

```text
2026-12-20
```

Use DATE when the time of day is not required.

---

# 18. TIME

Stores a time value.

Example:

```sql
class_time TIME
```

Example:

```text
10:30:00
```

MySQL TIME can also represent time intervals and values outside an ordinary clock-time range.

Do not assume it is only a time-of-day type.

---

# 19. DATETIME

Stores date and time together.

Example:

```sql
created_at DATETIME
```

Example:

```text
2026-12-20 10:30:00
```

DATETIME does not automatically convert values between time zones in the same way as TIMESTAMP.

It is commonly used when the application wants to preserve a particular date-time representation.

---

# 20. TIMESTAMP

TIMESTAMP represents a point in time using a time-zone-aware conversion behaviour tied to the session time zone.

MySQL converts TIMESTAMP values between the session time zone and UTC for storage and retrieval.

Example:

```sql
created_at TIMESTAMP
```

### DATETIME vs TIMESTAMP

| DATETIME | TIMESTAMP |
|---|---|
| Stores date and time values | Represents a point in time |
| No automatic session-time-zone conversion | Converted using session time zone |
| Wider supported date range | More limited supported range |
| Useful for wall-clock date-time values | Useful for time-zone-aware event timestamps |

### Important engineering scenario

Suppose an application operates in India, Germany and Japan.

If users submit events in different time zones, the system needs a clear time-storage strategy.

For globally comparable events, storing or interpreting timestamps consistently in UTC is common.

Do not rely on an unclear mixture of local time values.

---

# 21. YEAR

YEAR stores year values.

Example:

```sql
graduation_year YEAR
```

It is useful for year-only information when its supported range and behaviour match the application requirements.

---

# 22. Temporal Precision

Some MySQL temporal types support fractional seconds.

Example:

```sql
event_time DATETIME(6)
```

This allows fractional-second precision up to six digits.

Example:

```text
2026-12-20 10:30:15.123456
```

Precision matters in applications involving:

- Event ordering.
- Financial systems.
- Logging.
- Distributed applications.
- High-resolution measurements.

---

# 🧬 PART 06 — SPECIALISED MYSQL DATA TYPES

# 23. JSON Data Type

JSON stands for JavaScript Object Notation.

It represents structured information using objects, arrays and values.

Example:

```json
{
  "name": "Aman",
  "skills": [
    "C",
    "Python",
    "SQL"
  ],
  "active": true
}
```

MySQL supports a native JSON data type.

Example:

```sql
CREATE TABLE student_profiles (
    student_id INT PRIMARY KEY,
    profile JSON
);
```

### Why use JSON?

Some information has a flexible structure.

For example:

Different students may have different profile settings.

```json
{
  "theme": "dark",
  "language": "en"
}
```

Another student may have:

```json
{
  "theme": "light",
  "language": "hi",
  "notifications": true
}
```

JSON is useful when flexible document-like structures are required.

### But should everything be JSON?

Absolutely not! 😭

Suppose every student's ID, name, department and marks are stored inside a JSON document.

You may lose some advantages of conventional relational modelling.

Relational columns and constraints are usually better for stable, strongly structured information.

JSON is a complementary feature, not a replacement for relational design.

---

# 24. ENUM

ENUM represents one value selected from a predefined list.

Example:

```sql
status ENUM(
    'pending',
    'approved',
    'rejected'
)
```

Possible values are restricted to the declared members.

### Example

```sql
CREATE TABLE applications (
    application_id INT PRIMARY KEY,
    status ENUM('pending', 'approved', 'rejected')
);
```

### When is ENUM useful?

It can be useful for small, stable sets of values.

However, frequent changes to the allowed set may require schema modifications.

It also has MySQL-specific comparison and ordering behaviour that should be understood before relying on it.

---

# 25. SET

SET allows a column to contain zero or more values selected from a predefined set.

Example:

```sql
skills SET(
    'C',
    'Python',
    'Java',
    'SQL'
)
```

A record may contain multiple selected members.

However, for frequently changing or independently searchable many-to-many relationships, a separate related table is often a better relational design.

---

# 26. Spatial Data Types

MySQL supports spatial data types for representing geometric and geographic information.

Important types include:

- GEOMETRY.
- POINT.
- LINESTRING.
- POLYGON.
- MULTIPOINT.
- MULTILINESTRING.
- MULTIPOLYGON.
- GEOMETRYCOLLECTION.

### POINT

Represents one coordinate point.

Example concept:

```text
POINT(77.5946 12.9716)
```

### LINESTRING

Represents a connected sequence of points.

Useful for representing a road or route.

### POLYGON

Represents a polygonal region.

Useful for representing a geographical boundary.

### Visualisation

```text
POINT       →       •

LINESTRING  →       •────•────•

POLYGON     →       ┌────────┐
                    │        │
                    └────────┘
```

Spatial data is useful in:

- Maps.
- Location services.
- Geographical analysis.
- Delivery applications.
- Urban planning.

---

# 27. Generated Columns

A generated column is computed from an expression rather than being supplied as an ordinary independently stored value.

Example:

```sql
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    price DECIMAL(10,2),
    tax_rate DECIMAL(5,2),

    tax_amount DECIMAL(10,2)
        GENERATED ALWAYS AS (price * tax_rate)
        STORED
);
```

MySQL supports:

- VIRTUAL generated columns.
- STORED generated columns.

### VIRTUAL

The value is computed when accessed, subject to the relevant implementation behaviour.

### STORED

The generated value is physically stored.

Generated columns can support data modelling and certain indexing strategies.

They are not the same thing as ordinary manually maintained columns.

---

# 28. Boolean Representation

MySQL supports BOOLEAN and BOOL as aliases for TINYINT(1).

Conventionally:

- 0 represents false.
- 1 represents true.

Example:

```sql
is_active BOOLEAN
```

Remember that BOOLEAN in MySQL does not mean a completely separate one-byte Boolean storage type with strict enforcement of only two possible stored values.

If strict true/false validation is required, consider suitable constraints and application validation.

---

# 29. Binary UUID Representation

UUIDs are commonly represented as textual identifiers.

Example:

```text
550e8400-e29b-41d4-a716-446655440000
```

They may also be stored in binary form.

MySQL provides:

```sql
UUID_TO_BIN()
BIN_TO_UUID()
```

Binary storage can reduce the space needed compared with a 36-character textual representation.

However, index locality and UUID ordering matter.

The storage format should be chosen deliberately.

---

# 🧠 PART 07 — NULL AND SQL LOGIC

# 30. What Exactly Is NULL?

This is one of the most misunderstood database concepts.

NULL represents a missing, unknown or unavailable value, depending on the context.

It is not the same as:

- Zero.
- Empty string.
- False.
- Blank space.

### Example

| student_id | name | middle_name |
|---:|---|---|
| 101 | Aman | NULL |
| 102 | Riya | Sharma |
| 103 | Kabir | NULL |

NULL may mean that a middle name is unknown or not supplied.

### Visual comparison

```text
ZERO       → 0
EMPTY      → ''
SPACE      → ' '
FALSE      → FALSE
UNKNOWN    → NULL
```

These values are not interchangeable.

---

# 31. Why NULL Is Special

Suppose:

```sql
SELECT NULL = NULL;
```

The result is not TRUE.

It is UNKNOWN.

Why?

Because NULL represents an unknown or missing value.

The database cannot conclude that two unknown values are equal merely because both are unknown.

### Correct way to test NULL

```sql
SELECT *
FROM students
WHERE middle_name IS NULL;
```

To find non-NULL values:

```sql
SELECT *
FROM students
WHERE middle_name IS NOT NULL;
```

Do not write:

```sql
WHERE middle_name = NULL
```

That does not test for NULL correctly.

---

# 32. Three-Valued Logic

Ordinary Boolean logic commonly uses:

- TRUE.
- FALSE.

SQL uses three-valued logic for expressions involving NULL:

- TRUE.
- FALSE.
- UNKNOWN.

### Example

```sql
SELECT 10 = 10;
```

Result:

```text
TRUE
```

```sql
SELECT 10 = 20;
```

Result:

```text
FALSE
```

```sql
SELECT 10 = NULL;
```

Result:

```text
UNKNOWN
```

### Truth table: AND

| A | B | A AND B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | FALSE |
| TRUE | UNKNOWN | UNKNOWN |
| FALSE | TRUE | FALSE |
| FALSE | FALSE | FALSE |
| FALSE | UNKNOWN | FALSE |
| UNKNOWN | TRUE | UNKNOWN |
| UNKNOWN | FALSE | FALSE |
| UNKNOWN | UNKNOWN | UNKNOWN |

### Truth table: OR

| A | B | A OR B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| TRUE | UNKNOWN | TRUE |
| FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE |
| FALSE | UNKNOWN | UNKNOWN |
| UNKNOWN | TRUE | TRUE |
| UNKNOWN | FALSE | UNKNOWN |
| UNKNOWN | UNKNOWN | UNKNOWN |

### NOT

| A | NOT A |
|---|---|
| TRUE | FALSE |
| FALSE | TRUE |
| UNKNOWN | UNKNOWN |

### Important query behaviour

In a WHERE clause, only rows for which the condition evaluates to TRUE are retained.

FALSE and UNKNOWN do not pass the filter.

---

# 33. COALESCE

COALESCE returns the first non-NULL argument.

Example:

```sql
SELECT COALESCE(NULL, NULL, 'Aman', 'Riya');
```

Result:

```text
Aman
```

Useful for fallback values.

```sql
SELECT
    name,
    COALESCE(middle_name, 'Not provided') AS middle_name
FROM students;
```

---

# 34. NULLIF

NULLIF returns NULL when two expressions are equal.

Otherwise, it returns the first expression.

Example:

```sql
SELECT NULLIF(10, 10);
```

Result:

```text
NULL
```

Example:

```sql
SELECT NULLIF(10, 20);
```

Result:

```text
10
```

It is useful in some calculations and conditional expressions.

---

# 35. NULL-Safe Equality

MySQL provides the NULL-safe equality operator:

```sql
<=>
```

Example:

```sql
SELECT NULL <=> NULL;
```

Result:

```text
1
```

Example:

```sql
SELECT 10 <=> NULL;
```

Result:

```text
0
```

Unlike ordinary equality, NULL-safe equality can treat two NULL operands as equal for comparison purposes.

---

# 🔤 PART 08 — CHARACTER SETS AND COLLATIONS

# 36. What Is a Character Set?

A character set defines the characters that can be represented and the encoding rules used to represent them.

Examples include:

- ASCII.
- UTF-8.
- UTF-16.
- Unicode character repertoires.

In MySQL, character sets determine how textual values are encoded.

### Why does this matter?

Consider these characters:

```text
A
अ
中
😊
```

Different characters may require different numbers of bytes under a given encoding.

A database must be able to store and interpret them correctly.

---

# 37. Unicode and utf8mb4

Unicode provides a standard system for representing characters used across many writing systems.

MySQL's `utf8mb4` character set supports the full range of Unicode characters using up to four bytes per character.

Example:

```sql
CREATE TABLE messages (
    message_id BIGINT PRIMARY KEY,
    content VARCHAR(500)
)
CHARACTER SET utf8mb4;
```

This is generally a sensible default for modern multilingual applications.

### Important distinction

MySQL's historical `utf8` name refers to the older three-byte UTF-8 implementation.

For full Unicode support, prefer `utf8mb4`.

---

# 38. What Is a Collation?

A collation defines rules for comparing and sorting character strings.

It can influence:

- Case sensitivity.
- Accent sensitivity.
- Sorting order.
- Character comparison.

Imagine comparing:

```text
Aman
aman
AMAN
```

Should these values be treated as equal?

The answer depends on the collation.

### Case-insensitive collation

May treat uppercase and lowercase forms as equivalent for comparison.

### Case-sensitive collation

Distinguishes uppercase and lowercase forms.

### Accent sensitivity

Determines whether accented and unaccented characters are considered equivalent in comparisons.

### Visualisation

```text
CHARACTER SET
      │
      ▼
HOW TEXT IS ENCODED


COLLATION
      │
      ▼
HOW TEXT IS COMPARED AND SORTED
```

### Character set vs collation

| Character set | Collation |
|---|---|
| Defines character encoding | Defines comparison rules |
| Determines representable characters | Determines sorting and equality behaviour |
| Example: utf8mb4 | Example: utf8mb4_0900_ai_ci |

The available collations depend on the MySQL version and character set.

---

# ⚙️ PART 09 — SQL OPERATORS

# 39. What Is an Operator?

An operator performs an operation on one or more operands.

Example:

```sql
10 + 20
```

Here:

- `10` is an operand.
- `20` is an operand.
- `+` is the operator.

SQL provides different operator categories.

---

# 40. Arithmetic Operators

| Operator | Meaning |
|---|---|
| + | Addition |
| - | Subtraction |
| * | Multiplication |
| / | Division |
| DIV | Integer division |
| % | Modulo |
| MOD | Modulo function/operator |

Examples:

```sql
SELECT 10 + 5;
```

Result:

```text
15
```

```sql
SELECT 10 * 5;
```

Result:

```text
50
```

```sql
SELECT 10 DIV 3;
```

Result:

```text
3
```

```sql
SELECT 10 % 3;
```

Result:

```text
1
```

---

# 41. Comparison Operators

| Operator | Meaning |
|---|---|
| = | Equal |
| <> | Not equal |
| != | Not equal |
| > | Greater than |
| < | Less than |
| >= | Greater than or equal |
| <= | Less than or equal |

Example:

```sql
SELECT *
FROM students
WHERE age >= 18;
```

Retrieves students whose age is at least 18.

---

# 42. Logical Operators

Important logical operators:

- AND.
- OR.
- NOT.
- XOR.

Example:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
AND age >= 18;
```

Both conditions must evaluate to TRUE.

Example:

```sql
SELECT *
FROM students
WHERE department = 'CSE'
OR department = 'ECE';
```

At least one condition must evaluate to TRUE.

---

# 43. BETWEEN

BETWEEN tests whether a value falls within an inclusive range.

Example:

```sql
SELECT *
FROM students
WHERE age BETWEEN 18 AND 22;
```

This includes 18 and 22.

Equivalent conceptual condition:

```sql
WHERE age >= 18
AND age <= 22
```

---

# 44. IN

IN checks whether a value matches one of the listed values.

Example:

```sql
SELECT *
FROM students
WHERE department IN ('CSE', 'ECE', 'IT');
```

Useful when comparing against multiple allowed values.

---

# 45. LIKE

LIKE performs pattern matching.

Important wildcard characters:

- `%` matches zero or more characters.
- `_` matches one character.

Example:

```sql
SELECT *
FROM students
WHERE name LIKE 'A%';
```

Finds names beginning with A under the relevant collation rules.

Example:

```sql
SELECT *
FROM students
WHERE name LIKE '_man';
```

Matches four-character strings with any first character followed by `man`.

---

# 46. REGEXP

MySQL supports regular-expression matching through REGEXP-related operators.

Example:

```sql
SELECT *
FROM students
WHERE name REGEXP '^A';
```

Matches names beginning with A.

Regular expressions are more expressive than ordinary LIKE patterns.

Their exact behaviour and available features depend on the MySQL version.

---

# 47. CASE Expression

CASE provides conditional expression logic.

Example:

```sql
SELECT
    student_id,
    marks,
    CASE
        WHEN marks >= 90 THEN 'Excellent'
        WHEN marks >= 75 THEN 'Very Good'
        WHEN marks >= 60 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance
FROM examination_results;
```

### How does it work?

```text
             MARKS
                │
                ▼
          MARKS >= 90?
           /        \
         YES         NO
          │           │
          ▼           ▼
      EXCELLENT   MARKS >= 75?
                   /       \
                 YES        NO
                  │          │
                  ▼          ▼
              VERY GOOD   CHECK NEXT
```

The first matching WHEN branch determines the result.

---

# 48. EXISTS

EXISTS checks whether a subquery returns at least one row.

Example:

```sql
SELECT *
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM registrations AS r
    WHERE r.student_id = s.student_id
);
```

This retrieves students who have at least one registration.

EXISTS is particularly useful for existence-based queries.

---

# 📦 PART 10 — SQL FUNCTIONS

# 49. What Is a Function?

A function accepts input and produces a result.

Example:

```sql
SELECT UPPER('aman');
```

Result:

```text
AMAN
```

Functions help perform calculations and transformations inside SQL.

---

# 50. String Functions

Important MySQL string functions:

| Function | Purpose |
|---|---|
| UPPER() | Converts text to uppercase |
| LOWER() | Converts text to lowercase |
| LENGTH() | Returns byte length |
| CHAR_LENGTH() | Returns character length |
| CONCAT() | Combines strings |
| SUBSTRING() | Extracts part of a string |
| TRIM() | Removes surrounding spaces |
| REPLACE() | Replaces text |
| LEFT() | Returns leftmost characters |
| RIGHT() | Returns rightmost characters |

### Important difference: LENGTH vs CHAR_LENGTH

Consider:

```sql
SELECT
    LENGTH('A'),
    CHAR_LENGTH('A');
```

Both return 1 for this character under the usual single-byte representation.

But for a multibyte character:

```sql
SELECT
    LENGTH('😊'),
    CHAR_LENGTH('😊');
```

With `utf8mb4`, the results are:

```text
LENGTH       = 4
CHAR_LENGTH  = 1
```

Why?

Because:

- LENGTH counts bytes.
- CHAR_LENGTH counts characters.

This is a very important distinction.

---

# 51. Numeric Functions

Common functions:

| Function | Purpose |
|---|---|
| ABS() | Absolute value |
| ROUND() | Rounds a number |
| CEIL() | Rounds upward |
| FLOOR() | Rounds downward |
| MOD() | Remainder |
| POWER() | Exponentiation |
| SQRT() | Square root |

Examples:

```sql
SELECT ABS(-20);
```

Result:

```text
20
```

```sql
SELECT ROUND(12.567, 2);
```

Result:

```text
12.57
```

---

# 52. Date and Time Functions

Common functions:

| Function | Purpose |
|---|---|
| NOW() | Current date and time |
| CURDATE() | Current date |
| CURTIME() | Current time |
| DATE() | Extracts date |
| YEAR() | Extracts year |
| MONTH() | Extracts month |
| DAY() | Extracts day |
| DATEDIFF() | Difference between dates |
| DATE_ADD() | Adds an interval |
| DATE_SUB() | Subtracts an interval |

Example:

```sql
SELECT YEAR('2026-12-20');
```

Result:

```text
2026
```

Example:

```sql
SELECT DATE_ADD(
    '2026-12-20',
    INTERVAL 7 DAY
);
```

Result:

```text
2026-12-27
```

---

# 53. Aggregate Functions

Aggregate functions calculate results over multiple rows.

Important functions:

- COUNT().
- SUM().
- AVG().
- MIN().
- MAX().

Example:

```sql
SELECT AVG(marks)
FROM examination_results;
```

Calculates the average of non-NULL marks.

### Important NULL behaviour

Most aggregate functions ignore NULL values.

For example:

```sql
SELECT COUNT(*)
FROM students;
```

Counts rows.

But:

```sql
SELECT COUNT(middle_name)
FROM students;
```

Counts only rows where `middle_name` is non-NULL.

This distinction is extremely important.

---

# 54. JSON Functions

MySQL provides functions for working with JSON documents.

Examples:

- JSON_EXTRACT().
- JSON_OBJECT().
- JSON_ARRAY().
- JSON_SET().
- JSON_REMOVE().
- JSON_CONTAINS().
- JSON_VALID().

Example:

```sql
SELECT JSON_EXTRACT(
    '{"name":"Aman","age":20}',
    '$.name'
);
```

The result contains the JSON value corresponding to the `name` path.

Another example:

```sql
SELECT JSON_OBJECT(
    'name', 'Aman',
    'age', 20
);
```

Creates a JSON object.

---

# 55. Conversion Functions

Conversion functions change the representation or type of values.

Example:

```sql
SELECT CAST('123' AS UNSIGNED);
```

Converts the string to an unsigned integer value.

Another example:

```sql
SELECT CAST('2026-12-20' AS DATE);
```

Converts the string into a DATE value.

Conversion should be explicit when correctness and predictability matter.

---

# 🧠 PART 11 — EXPRESSIONS AND TYPE CONVERSION

# 56. What Is an Expression?

An expression is a combination of values, columns, operators and functions that produces a result.

Examples:

```sql
10 + 20
```

```sql
price * quantity
```

```sql
UPPER(name)
```

```sql
CASE
    WHEN marks >= 40 THEN 'PASS'
    ELSE 'FAIL'
END
```

Expressions appear throughout SQL.

---

# 57. Implicit Type Conversion

Sometimes MySQL converts values automatically during an operation.

Example:

```sql
SELECT '10' + 5;
```

MySQL converts the string value to a numeric value for the arithmetic operation.

However, automatic conversion can produce surprising behaviour.

### Example problem

```sql
SELECT '10abc' + 5;
```

MySQL may convert the numeric prefix and produce a result while also generating a warning, depending on the context and SQL mode.

Do not rely on such conversions in production code.

### Better approach

Use values with correct types.

Or explicitly convert them:

```sql
SELECT CAST('10' AS UNSIGNED) + 5;
```

---

# 58. Explicit Type Conversion

Use CAST when you want an explicit conversion.

Example:

```sql
SELECT CAST('123.45' AS DECIMAL(10,2));
```

Other conversion-related functions include:

- CONVERT().
- CAST().
- Binary conversion functions.

### Why is explicit conversion useful?

It improves:

- Readability.
- Predictability.
- Debugging.
- Data validation.

---

# 59. SQL Modes

SQL modes influence how MySQL interprets and validates certain SQL operations.

Examples of important modes include:

- STRICT_TRANS_TABLES.
- ONLY_FULL_GROUP_BY.
- NO_ZERO_DATE.
- ERROR_FOR_DIVISION_BY_ZERO.
- ANSI-related modes.

The exact default modes depend on the MySQL release and configuration.

### STRICT_TRANS_TABLES

Helps enforce stricter handling of invalid or out-of-range values for transactional tables.

### ONLY_FULL_GROUP_BY

Enforces grouping rules that prevent certain ambiguous SELECT expressions.

### Why do SQL modes matter?

The same SQL statement may behave differently under different SQL modes.

Therefore, database engineers should understand the active SQL mode rather than assuming universal behaviour.

---

# 🧮 PART 12 — QUERY SEMANTICS

# 60. What Is Query Semantics?

Query semantics describe what an SQL statement means and how its result is determined.

Understanding syntax alone is not enough.

You must understand:

- Which rows are selected.
- How NULL affects comparisons.
- How joins combine data.
- How grouping works.
- How duplicate values are handled.
- How ordering is determined.

Let's understand the structure of a SELECT query.

---

# 61. Anatomy of a SELECT Statement

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM examination_results
WHERE marks IS NOT NULL
GROUP BY department
HAVING AVG(marks) >= 60
ORDER BY average_marks DESC
LIMIT 5;
```

Let's break it down.

| Clause | Responsibility |
|---|---|
| SELECT | Selects output expressions |
| FROM | Identifies source tables |
| WHERE | Filters input rows |
| GROUP BY | Forms groups |
| HAVING | Filters groups |
| ORDER BY | Sorts output |
| LIMIT | Restricts returned rows |

---

# 62. Logical Query Processing Order

A SELECT statement is written in one order but conceptually processed using a logical order.

A simplified logical sequence is:

```text
FROM
  │
  ▼
WHERE
  │
  ▼
GROUP BY
  │
  ▼
HAVING
  │
  ▼
SELECT
  │
  ▼
DISTINCT
  │
  ▼
ORDER BY
  │
  ▼
LIMIT
```

This is a logical teaching model.

Actual MySQL execution may transform and reorder operations while preserving the query's required semantics.

### Why does this matter?

Consider:

```sql
SELECT department, AVG(marks) AS avg_marks
FROM examination_results
GROUP BY department
HAVING AVG(marks) >= 60;
```

WHERE filters individual rows before grouping.

HAVING filters groups after aggregation.

This is the conceptual distinction.

---

# 63. WHERE vs HAVING

This is a common examination and practical interview question.

### WHERE

Filters individual rows.

```sql
SELECT *
FROM students
WHERE age >= 18;
```

### HAVING

Filters groups.

```sql
SELECT department, COUNT(*) AS total
FROM students
GROUP BY department
HAVING COUNT(*) > 10;
```

### Comparison

| WHERE | HAVING |
|---|---|
| Filters rows | Filters groups |
| Applied before grouping logically | Applied after grouping logically |
| Normally does not use aggregate conditions in its own row-filtering role | Commonly used with aggregates |

---

# 64. DISTINCT

DISTINCT removes duplicate result rows.

Example:

```sql
SELECT DISTINCT department
FROM students;
```

If many students belong to CSE, the result contains CSE once.

### Important

DISTINCT applies to the selected result row, not automatically to each source column independently.

For example:

```sql
SELECT DISTINCT department, age
FROM students;
```

The combination of department and age determines duplicate elimination.

---

# 65. ORDER BY

ORDER BY controls the order of returned rows.

Example:

```sql
SELECT *
FROM students
ORDER BY age ASC;
```

ASC means ascending.

DESC means descending.

Example:

```sql
SELECT *
FROM students
ORDER BY age DESC;
```

### Important engineering lesson

Without ORDER BY, SQL does not guarantee a particular result order.

Never rely on the order in which rows happen to be returned.

---

# 66. LIMIT

LIMIT restricts the number of returned rows.

Example:

```sql
SELECT *
FROM students
LIMIT 10;
```

Returns at most ten rows.

For pagination:

```sql
SELECT *
FROM students
ORDER BY student_id
LIMIT 10 OFFSET 20;
```

This skips the first 20 rows and returns up to 10 rows.

For large datasets, deep OFFSET pagination can become expensive.

Keyset pagination is often a better approach for suitable workloads.

---

# 🔗 PART 13 — JOINS AND QUERY RELATIONSHIPS

# 67. Why Do We Need Joins?

Remember Module 02?

We separated student and department information into different relations.

Now how do we retrieve information from both tables?

We use joins.

### STUDENT

| student_id | name | department_id |
|---:|---|---:|
| 101 | Aman | 10 |
| 102 | Riya | 20 |
| 103 | Kabir | 10 |

### DEPARTMENT

| department_id | department_name |
|---:|---|
| 10 | CSE |
| 20 | ECE |

---

# 68. INNER JOIN

Returns matching rows from both tables.

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id;
```

Conceptually:

```text
STUDENT                 DEPARTMENT
   │                         │
   └──────────┬──────────────┘
              ▼
          INNER JOIN
              │
              ▼
        MATCHING ROWS
```

---

# 69. LEFT JOIN

Returns all rows from the left table and matching rows from the right table.

If no matching row exists, right-side columns are NULL-extended.

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id;
```

### Visualisation

```text
LEFT TABLE          RIGHT TABLE
    │                    │
    │                    │
    └────────┬───────────┘
             ▼
          LEFT JOIN
             │
             ▼
   ALL LEFT ROWS + MATCHES
```

---

# 70. RIGHT JOIN

Returns all rows from the right table and matching rows from the left table.

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
RIGHT JOIN departments AS d
    ON s.department_id = d.department_id;
```

---

# 71. CROSS JOIN

Produces the Cartesian product.

```sql
SELECT *
FROM students
CROSS JOIN departments;
```

If there are:

- 3 students.
- 2 departments.

The result contains:

```text
3 × 2 = 6 rows
```

---

# 72. Self Join

A table can join with itself.

Example: Employees and managers.

```sql
SELECT
    e.name AS employee,
    m.name AS manager
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id;
```

Aliases help distinguish the two logical roles of the same table.

---

# 🧠 PART 14 — SUBQUERIES, CTEs AND WINDOW FUNCTIONS

# 73. What Is a Subquery?

A subquery is a query nested inside another SQL statement.

Example:

```sql
SELECT *
FROM students
WHERE age > (
    SELECT AVG(age)
    FROM students
);
```

The inner query calculates the average age.

The outer query retrieves students whose age is greater than that average.

### Mental model

```text
             OUTER QUERY
                  │
                  ▼
             NEEDS VALUE
                  │
                  ▼
             INNER QUERY
                  │
                  ▼
             CALCULATES
                  │
                  ▼
             RETURNS RESULT
                  │
                  ▼
             OUTER QUERY
              CONTINUES
```

---

# 74. Types of Subqueries

Common classifications include:

### Scalar subquery

Returns a single value.

### Row subquery

Returns one row.

### Table subquery

Returns multiple rows and columns.

### Correlated subquery

References columns from an outer query.

Example:

```sql
SELECT *
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM registrations AS r
    WHERE r.student_id = s.student_id
);
```

The inner query refers to `s.student_id`.

That makes it correlated.

---

# 75. Common Table Expressions — CTE

A CTE creates a named temporary result set within the scope of a single SQL statement.

Example:

```sql
WITH cse_students AS (
    SELECT *
    FROM students
    WHERE department = 'CSE'
)
SELECT *
FROM cse_students;
```

Think of a CTE as giving a meaningful name to part of a query.

### Recursive CTE

Recursive CTEs can express hierarchical or iterative relationships.

Example:

```sql
WITH RECURSIVE numbers AS (
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM numbers
    WHERE n < 5
)
SELECT *
FROM numbers;
```

Conceptual output:

```text
1
2
3
4
5
```

Recursive CTEs are useful for:

- Hierarchies.
- Tree traversal.
- Organisational structures.
- Repeated calculations.

---

# 76. Window Functions

Window functions perform calculations across a related set of rows without collapsing those rows into one result per group.

This is different from ordinary GROUP BY aggregation.

Example:

```sql
SELECT
    student_id,
    department,
    marks,
    AVG(marks) OVER (
        PARTITION BY department
    ) AS department_average
FROM examination_results;
```

Each student's row remains in the result.

But each row also receives the average marks of its department.

### Important window functions

- ROW_NUMBER().
- RANK().
- DENSE_RANK().
- LAG().
- LEAD().
- FIRST_VALUE().
- LAST_VALUE().
- SUM() OVER().
- AVG() OVER().

### Visualisation

```text
          STUDENT RESULTS
                 │
                 ▼
       PARTITION BY DEPARTMENT
                 │
        ┌────────┴────────┐
        ▼                 ▼
       CSE               ECE
        │                 │
        ▼                 ▼
   CALCULATE AVG     CALCULATE AVG
        │                 │
        └────────┬────────┘
                 ▼
       KEEP INDIVIDUAL ROWS
```

---

# 77. Set Operations

Set operations combine results from multiple queries.

MySQL supports:

- UNION.
- UNION ALL.
- INTERSECT.
- EXCEPT.

Availability of particular syntax and behaviour should be checked against the target MySQL release.

### UNION

Combines result sets and removes duplicate rows.

```sql
SELECT student_id
FROM course_a

UNION

SELECT student_id
FROM course_b;
```

### UNION ALL

Combines result sets while retaining duplicates.

```sql
SELECT student_id
FROM course_a

UNION ALL

SELECT student_id
FROM course_b;
```

### INTERSECT

Returns rows common to both query results.

### EXCEPT

Returns rows from the first query that do not appear in the second.

**Important:** Set-operation queries generally require compatible column counts and compatible corresponding data types.

---

# 🧰 PART 15 — PREPARED STATEMENTS AND SQL EXECUTION

# 78. What Is a Prepared Statement?

A prepared statement allows a SQL statement to be prepared and executed with parameter values.

Example:

```sql
PREPARE student_query
FROM 'SELECT * FROM students WHERE student_id = ?';
```

Set a parameter:

```sql
SET @student_id = 101;
```

Execute:

```sql
EXECUTE student_query
USING @student_id;
```

Clean up:

```sql
DEALLOCATE PREPARE student_query;
```

### Why are prepared statements useful?

- Separate SQL structure from parameter values.
- Help prevent SQL injection when used correctly.
- Can reduce repeated parsing and preparation overhead in suitable contexts.
- Improve application query organisation.

### Important security lesson

Never construct SQL by blindly concatenating untrusted user input.

Use parameterised queries through your application connector.

---

# 79. SQL Execution and Logical Semantics

Let's connect the concepts.

Suppose an application asks:

"Find the top three CSE students by marks."

SQL:

```sql
SELECT
    student_id,
    name,
    marks
FROM examination_results
WHERE department = 'CSE'
ORDER BY marks DESC
LIMIT 3;
```

Conceptually:

1. Identify the source relation.
2. Filter CSE records.
3. Produce the requested columns.
4. Order by marks.
5. Return at most three rows.

This is the logical meaning of the query.

MySQL may use indexes, sorting algorithms and other execution strategies to produce the required result.

The next module explores that execution process in detail.

---

# 🔬 PART 16 — PRACTICAL LABORATORY

# 80. Lab 01 — Choose the Correct Data Type

Design a student database.

Choose suitable types for:

| Attribute | Possible type |
|---|---|
| student_id | INT UNSIGNED |
| name | VARCHAR(100) |
| email | VARCHAR(255) |
| date_of_birth | DATE |
| admission_timestamp | TIMESTAMP |
| fees | DECIMAL(10,2) |
| profile_data | JSON |
| profile_photo | BLOB or external storage reference |

### Your task

For each selection, explain:

1. Why did you choose this type?
2. What values can it represent?
3. What limitations does it have?
4. What alternatives exist?
5. What happens if the data grows?

There may be multiple valid answers depending on requirements.

---

# 81. Lab 02 — Understand NULL

Create a small conceptual table:

| student_id | name | middle_name |
|---:|---|---|
| 101 | Aman | NULL |
| 102 | Riya | Sharma |
| 103 | Kabir | NULL |

Predict the output of:

```sql
SELECT *
FROM students
WHERE middle_name IS NULL;
```

Then predict:

```sql
SELECT *
FROM students
WHERE middle_name = NULL;
```

Explain why the second query does not behave as a NULL test.

---

# 82. Lab 03 — Character Encoding

Compare:

```sql
SELECT
    LENGTH('A'),
    CHAR_LENGTH('A');
```

With:

```sql
SELECT
    LENGTH('😊'),
    CHAR_LENGTH('😊');
```

Assuming the relevant connection character set is `utf8mb4`, explain the difference.

---

# 83. Lab 04 — Query Semantics

Given a table:

| student_id | department | marks |
|---:|---|---:|
| 101 | CSE | 90 |
| 102 | CSE | 70 |
| 103 | ECE | 80 |
| 104 | ECE | 60 |
| 105 | CSE | 50 |

Predict the result of:

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM examination_results
GROUP BY department
HAVING AVG(marks) >= 70;
```

Explain:

- Which rows enter each group?
- What is calculated?
- Which groups survive HAVING?

---

# 84. Lab 05 — Window Functions

Use:

```sql
SELECT
    student_id,
    department,
    marks,
    RANK() OVER (
        PARTITION BY department
        ORDER BY marks DESC
    ) AS department_rank
FROM examination_results;
```

Explain:

- What PARTITION BY does.
- What ORDER BY does inside the window.
- How RANK differs from ROW_NUMBER.
- Why the original rows remain visible.

---

# 🏗️ PART 17 — MINI PROJECT

# 85. Project: Student Academic Data Model

Build a logical SQL-oriented model for a student academic system.

### Required entities

- STUDENT.
- DEPARTMENT.
- COURSE.
- REGISTRATION.
- EXAMINATION.
- TEACHER.

### Requirements

Your model should represent:

1. Student identity.
2. Department membership.
3. Course information.
4. Student enrolment.
5. Examination marks.
6. Teacher assignments.

### Deliverables

- Entity definitions.
- Attribute lists.
- Data-type proposals.
- Primary keys.
- Foreign keys.
- NULL and NOT NULL decisions.
- Unique constraints.
- Date and time representation strategy.
- Monetary-value representation strategy, if fees are included.
- JSON usage justification, if JSON is included.
- Example SQL queries.
- Explanation of your design choices.

### Evaluation questions

- Why did you choose INT instead of BIGINT?
- Why did you choose DECIMAL instead of DOUBLE?
- Why is a particular field nullable?
- Why did you use a foreign key?
- Why did you avoid storing repeated information?
- Would JSON be suitable for every attribute?
- What happens when a student changes departments?

Your explanations are more important than blindly copying a schema.

---

# 🎓 PART 18 — AKTU EXAMINATION PREPARATION

# 86. Important Short-Answer Questions

1. Define SQL.
2. What is DDL?
3. What is DML?
4. What is DCL?
5. What is TCL?
6. Differentiate CHAR and VARCHAR.
7. What is DECIMAL?
8. Differentiate FLOAT and DOUBLE.
9. What is the purpose of DATE?
10. Differentiate DATE and DATETIME.
11. What is JSON?
12. Define NULL.
13. What is a character set?
14. What is collation?
15. What is an SQL expression?
16. What is an aggregate function?
17. Differentiate WHERE and HAVING.
18. What is a subquery?
19. Define CTE.
20. What is a window function?

# 87. Important Long-Answer Questions

1. Explain SQL language categories with examples.
2. Discuss numeric data types supported by MySQL.
3. Differentiate CHAR, VARCHAR and TEXT.
4. Explain temporal data types.
5. Explain JSON and specialised MySQL data types.
6. Explain NULL and three-valued logic.
7. Explain character sets and collations.
8. Discuss SQL operators and expressions.
9. Explain aggregate and scalar functions.
10. Explain SELECT query processing order.
11. Differentiate WHERE and HAVING.
12. Explain joins with examples.
13. Explain subqueries and CTEs.
14. Explain window functions.

---

# 🧠 PART 19 — GATE-STYLE REASONING

## Question 01 — NULL

Evaluate:

```sql
SELECT NULL = NULL;
```

**Answer:** UNKNOWN, represented as NULL in the result.

## Question 02 — COUNT

Suppose a table contains five rows.

Two rows have NULL values in the `middle_name` column.

Evaluate:

```sql
SELECT COUNT(*), COUNT(middle_name)
FROM students;
```

**Answer:**

```text
COUNT(*)          = 5
COUNT(middle_name) = 3
```

## Question 03 — BETWEEN

Evaluate:

```sql
SELECT 10 BETWEEN 10 AND 20;
```

**Answer:** TRUE.

BETWEEN is inclusive at both endpoints.

## Question 04 — Character Length

Under `utf8mb4`, evaluate:

```sql
SELECT LENGTH('😊'), CHAR_LENGTH('😊');
```

**Answer:**

```text
LENGTH       = 4
CHAR_LENGTH  = 1
```

## Question 05 — GROUP BY

Which clause filters groups after aggregation?

A. WHERE  
B. HAVING  
C. FROM  
D. LIMIT  

**Answer:** B.

## Question 06 — Window Functions

What is the main distinction between ordinary GROUP BY aggregation and a window function?

**Answer:** GROUP BY generally produces one result row per group, whereas a window function can calculate over related rows while retaining individual result rows.

---

# 🧪 PART 20 — INDEPENDENT CHALLENGES

## Challenge 01 — Data-Type Selection

Choose suitable types for:

- Student identifier.
- Student name.
- Fee amount.
- Date of birth.
- Last login timestamp.
- Profile JSON.
- File checksum.

Justify every choice.

## Challenge 02 — NULL Logic

Evaluate:

```sql
SELECT
    NULL = 5,
    NULL <> 5,
    NULL AND TRUE,
    NULL OR TRUE,
    NOT NULL;
```

Explain each result using three-valued logic.

## Challenge 03 — Query Construction

Write a query to:

- Retrieve CSE students.
- Exclude students with NULL marks.
- Group them by semester.
- Calculate average marks.
- Return groups with an average above 70.
- Sort by average marks in descending order.

## Challenge 04 — Window Functions

Write a query that assigns a rank to every student within their department based on marks.

Explain the difference between RANK, DENSE_RANK and ROW_NUMBER.

## Challenge 05 — SQL Safety

Explain why this query is dangerous:

```sql
DELETE FROM students;
```

Then explain how an application should safely delete a particular student's record.

---

# 🏆 PART 21 — MODULE 03 MASTERY CHECKLIST

### SQL foundations

- [ ] Explain SQL.
- [ ] Understand declarative programming.
- [ ] Distinguish SQL standards and dialects.
- [ ] Understand DDL.
- [ ] Understand DML.
- [ ] Understand DQL.
- [ ] Understand DCL.
- [ ] Understand TCL.

### Numeric types

- [ ] TINYINT.
- [ ] SMALLINT.
- [ ] MEDIUMINT.
- [ ] INT.
- [ ] BIGINT.
- [ ] Signed and unsigned values.
- [ ] DECIMAL.
- [ ] FLOAT.
- [ ] DOUBLE.
- [ ] Precision and scale.

### Character and binary types

- [ ] CHAR.
- [ ] VARCHAR.
- [ ] TEXT.
- [ ] BINARY.
- [ ] VARBINARY.
- [ ] BLOB.
- [ ] Storage considerations.

### Temporal and specialised types

- [ ] DATE.
- [ ] TIME.
- [ ] DATETIME.
- [ ] TIMESTAMP.
- [ ] YEAR.
- [ ] JSON.
- [ ] ENUM.
- [ ] SET.
- [ ] Spatial types.
- [ ] Generated columns.
- [ ] Boolean representation.
- [ ] Binary UUID representation.

### SQL semantics

- [ ] NULL.
- [ ] Three-valued logic.
- [ ] COALESCE.
- [ ] NULLIF.
- [ ] NULL-safe equality.
- [ ] Character sets.
- [ ] Collations.
- [ ] SQL operators.
- [ ] Expressions.
- [ ] Implicit conversion.
- [ ] Explicit conversion.
- [ ] SQL modes.

### Query language

- [ ] SELECT.
- [ ] WHERE.
- [ ] GROUP BY.
- [ ] HAVING.
- [ ] ORDER BY.
- [ ] LIMIT.
- [ ] DISTINCT.
- [ ] Joins.
- [ ] Subqueries.
- [ ] CTEs.
- [ ] Window functions.
- [ ] Set operations.
- [ ] Prepared statements.

---

# 🔗 22. BRIDGE TO MODULE 04

We have now learned how MySQL represents values and how SQL describes operations over those values.

But a new question appears. 🤔

When you write:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

What actually happens inside MySQL?

Does it scan every row?

Does it use an index?

How does it decide which execution strategy to choose?

How does it understand the SQL statement?

How does it estimate query cost?

How does it decide the order of joins?

And why can two queries that return identical results have dramatically different performance?

These questions lead us to query processing and optimisation.

## 🍎 NEXT MODULE 04 — QUERY PROCESSING, OPTIMISATION AND EXECUTION ARCHITECTURE

We will explore:

1. SQL query lifecycle.
2. Parsing and query representation.
3. Query optimisation.
4. Cost-based optimisation.
5. Execution plans.
6. EXPLAIN and EXPLAIN ANALYZE.
7. Join algorithms.
8. Optimiser statistics.
9. Index selection.
10. Advanced query transformations.
11. Performance reasoning.

---

# ❤️ FINAL MESSAGE — THINK LIKE A DATABASE ENGINEER

A database engineer does not simply look at this:

```sql
price DECIMAL(10,2)
```

They ask:

- Why DECIMAL?
- What precision is required?
- What happens if the value exceeds the range?
- Is this a financial quantity?
- Will arithmetic preserve the required accuracy?

When they see:

```sql
WHERE name = 'Aman'
```

They ask:

- Which collation is being used?
- Is the comparison case-sensitive?
- Is an index available?
- Can NULL affect the result?

When they see:

```sql
SELECT department, AVG(marks)
FROM examination_results
GROUP BY department;
```

They think about:

- Group formation.
- Aggregate semantics.
- NULL handling.
- Query execution.
- Possible optimisation strategies.

**The objective is to stop seeing SQL as a collection of commands and start seeing it as a language with precise data and query semantics.** 🧠

That's the difference between memorising SQL and understanding database engineering. 😎

**MySQL L1 — Module 03: Complete Learning Document.** 🍎
