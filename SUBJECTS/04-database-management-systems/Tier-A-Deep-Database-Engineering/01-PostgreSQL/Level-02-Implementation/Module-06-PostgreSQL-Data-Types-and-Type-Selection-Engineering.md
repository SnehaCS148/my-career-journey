# Module 06 — PostgreSQL Data Types and Type Selection Engineering 🧬

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Phase:** A — Environment and Database Administration  
> **Module:** 06 of 36  
> **Previous Module:** 05 — SQL DDL and Schema Implementation  
> **Next Module:** 07 — INSERT, UPDATE, DELETE and Data Manipulation Engineering

---

# 🎯 1. Mission Briefing — Teach Your Database What Data Means

Imagine that you are developing a university management system. 🎓

You need to store:

- Student age.
- Student name.
- Admission date.
- Examination marks.
- Course fees.
- Account balance.
- Email address.
- Student profile.
- Location coordinates.
- Course metadata.

Should every value be stored as TEXT?

Technically, you can store many different things as text, but that would be a terrible database design. 😂

Why?

Because a database needs to understand what kind of information it is storing.

For example:

```text
Age          → Integer
Student Name → Text
Marks        → Numeric
Admission    → Date
Active       → Boolean
```

A data type defines the kind of value a column can store and determines which operations are valid or meaningful.

**Data types are not just labels; they are part of your database's correctness, storage and query behaviour.** 🧠

## 1.1 What Will You Master?

By the end of this module, you should be able to:

1. Understand PostgreSQL's type system.
2. Choose appropriate integer types.
3. Understand exact and approximate numeric values.
4. Select character types.
5. Work with Boolean values.
6. Handle dates and timestamps.
7. Understand `TIMESTAMP` versus `TIMESTAMPTZ`.
8. Generate and store UUIDs.
9. Work with JSON and JSONB.
10. Understand PostgreSQL arrays.
11. Use ENUM types.
12. Understand composite and range types.
13. Work with network address types.
14. Understand binary data.
15. Convert values using casting.
16. Select types based on real application requirements.
17. Understand storage and performance implications.

---

# 🧠 2. What Is a Data Type?

Let's start from zero.

Imagine you have a school bag. 🎒

You put different things inside it:

- Books.
- Pens.
- A water bottle.
- A calculator.
- Your identity card.

Would you treat all these things as identical?

No.

They have different purposes and properties.

A database table is similar.

Different columns store different kinds of information.

```text
                 STUDENTS TABLE
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
    student_id      full_name       semester
       |               |               |
       v               v               v
    BIGINT            TEXT          INTEGER
       |               |               |
       v               v               v
    1001           "Aman Singh"        3
```

A data type determines:

- What values are accepted.
- How values are represented.
- Which operators can work on those values.
- How values are compared.
- How values can be converted.
- How PostgreSQL stores and processes them.

## 2.1 Why Not Store Everything as TEXT?

Suppose we create:

```sql
CREATE TABLE students (
    student_age TEXT,
    examination_marks TEXT,
    admission_date TEXT
);
```

Now consider:

```text
student_age = "twenty"
examination_marks = "eighty five"
admission_date = "tomorrow"
```

These values are technically text.

But can PostgreSQL reliably calculate the average marks?

Can it perform numerical comparisons?

Can it calculate the number of days since admission?

Not without additional conversion and validation.

A better design is:

```sql
CREATE TABLE students (
    student_age INTEGER,
    examination_marks NUMERIC(5,2),
    admission_date DATE
);
```

Now the database understands the intended data.

---

# 🗺️ 3. PostgreSQL Data Type Universe

PostgreSQL provides many built-in data types.

Let's organise them into families.

```text
                 POSTGRESQL DATA TYPES
                          |
       +------------------+------------------+
       |                  |                  |
       v                  v                  v
    NUMERIC            CHARACTER           DATE/TIME
       |                  |                  |
       v                  v                  v
   SMALLINT              CHAR               DATE
   INTEGER               VARCHAR            TIME
   BIGINT                TEXT               TIMESTAMP
   NUMERIC                                  TIMESTAMPTZ
   REAL
   DOUBLE PRECISION

       +------------------+------------------+
       |                  |                  |
       v                  v                  v
    BOOLEAN              IDENTIFIERS        STRUCTURED
                           |                  |
                           v                  v
                          UUID               JSON
                                             JSONB
                                             ARRAY
                                             ENUM

       +------------------+------------------+
       |                  |                  |
       v                  v                  v
     NETWORK            BINARY             SPECIALISED
       |                  |                  |
       v                  v                  v
      INET               BYTEA             RANGE
      CIDR                                 COMPOSITE
      MACADDR                              GEOMETRIC
```

We will explore the major families one by one.

---

# 🔢 4. Integer Data Types

Integers represent whole numbers.

Examples:

```text
1
25
-100
5000
```

They do not contain fractional parts.

PostgreSQL provides three commonly used integer types:

- SMALLINT.
- INTEGER.
- BIGINT.

## 4.1 SMALLINT

SMALLINT uses 2 bytes of storage.

Its range is:

```text
-32,768 to 32,767
```

Example:

```sql
CREATE TABLE semester_info (
    semester_number SMALLINT
);
```

Useful when the possible values are small and bounded.

## 4.2 INTEGER

INTEGER uses 4 bytes.

Its range is:

```text
-2,147,483,648 to 2,147,483,647
```

Example:

```sql
CREATE TABLE examination (
    examination_id INTEGER,
    marks INTEGER
);
```

INTEGER is a common default choice for ordinary whole-number values.

## 4.3 BIGINT

BIGINT uses 8 bytes.

Its range is:

```text
-9,223,372,036,854,775,808
to
 9,223,372,036,854,775,807
```

Example:

```sql
CREATE TABLE users (
    user_id BIGINT
);
```

Useful for large identifiers and counters.

## 4.4 Integer Comparison

| Type | Storage | Range |
|---|---:|---|
| SMALLINT | 2 bytes | -32,768 to 32,767 |
| INTEGER | 4 bytes | Approximately ±2.1 billion |
| BIGINT | 8 bytes | Approximately ±9.22 quintillion |

## 4.5 Visualise Storage

```text
SMALLINT
[        2 BYTES        ]

INTEGER
[              4 BYTES              ]

BIGINT
[                        8 BYTES                        ]
```

More storage allows a larger range, but unnecessary use of larger types can increase storage and index size.

## 4.6 Practical Example

```sql
CREATE TABLE cse.students (
    student_id BIGINT,
    semester SMALLINT,
    marks INTEGER
);
```

A reasonable initial choice might be:

- BIGINT for a large student identifier.
- SMALLINT for semester.
- INTEGER for whole-number marks.

The correct type depends on actual domain requirements.

---

# 🧮 5. Exact Numeric Types

Now let's talk about numbers containing decimal places.

Suppose a student gets:

```text
87.50 marks
```

Or a customer pays:

```text
₹1499.99
```

Should we use INTEGER?

No, because we need fractional values.

PostgreSQL provides exact numeric types.

The most important is:

```text
NUMERIC
```

It is also known as:

```text
DECIMAL
```

## 5.1 NUMERIC

NUMERIC stores exact decimal values within its declared precision and scale.

Example:

```sql
CREATE TABLE examination_results (
    marks NUMERIC(5,2)
);
```

What does `(5,2)` mean?

- Precision = 5 total digits.
- Scale = 2 digits after the decimal point.

Example valid value:

```text
999.99
```

Another valid value:

```text
87.50
```

The maximum positive value for `NUMERIC(5,2)` is:

```text
999.99
```

The minimum negative value is:

```text
-999.99
```

## 5.2 Precision and Scale Visualisation

Imagine:

```text
NUMERIC(5,2)

        9 9 9 . 9 9
        | | |   | |
        +---+   +--+
          |      |
      3 digits  2 digits
       integer  decimal
        part     part
```

Precision counts all digits.

Scale counts digits after the decimal point.

## 5.3 Exact Arithmetic Example

```sql
SELECT
    10.25::NUMERIC + 20.50::NUMERIC AS total;
```

Result:

```text
30.75
```

This is exact decimal arithmetic.

## 5.4 Where Should NUMERIC Be Used?

Common examples:

- Financial amounts.
- Currency calculations.
- Accounting values.
- Exact decimal measurements.
- Examination marks requiring fixed decimal precision.

For money-related applications, understand the currency's precision and rounding requirements before selecting the type.

---

# 🌊 6. Approximate Numeric Types

Now let's meet another family.

PostgreSQL provides:

- REAL.
- DOUBLE PRECISION.

These use floating-point representation.

Unlike NUMERIC, floating-point values are approximate.

## 6.1 Why Approximate?

Computers store floating-point values using binary representations.

Some decimal fractions cannot be represented exactly in binary floating point.

For example:

```text
0.1
```

Its binary representation is repeating.

Therefore, the stored value is an approximation.

## 6.2 REAL

REAL uses 4 bytes.

It provides approximately 6 decimal digits of precision.

Example:

```sql
CREATE TABLE sensor_data (
    temperature REAL
);
```

## 6.3 DOUBLE PRECISION

DOUBLE PRECISION uses 8 bytes.

It provides approximately 15 decimal digits of precision.

Example:

```sql
CREATE TABLE scientific_measurements (
    measurement DOUBLE PRECISION
);
```

## 6.4 NUMERIC vs DOUBLE PRECISION

| Feature | NUMERIC | DOUBLE PRECISION |
|---|---|---|
| Representation | Exact decimal | Approximate binary floating point |
| Storage | Variable | 8 bytes |
| Speed | Often more computationally expensive | Often efficient for scientific workloads |
| Suitable for financial exactness | Yes | Generally no |
| Suitable for scientific calculations | Depends on requirements | Often yes |

## 6.5 Practical Demonstration

```sql
SELECT
    0.1::REAL + 0.2::REAL;
```

You may observe an approximate result rather than an exact decimal representation.

Compare:

```sql
SELECT
    0.1::NUMERIC + 0.2::NUMERIC;
```

The exact numeric result is:

```text
0.3
```

## 6.6 Engineering Decision

Use:

- NUMERIC when decimal exactness matters.
- REAL when lower precision is sufficient.
- DOUBLE PRECISION for many scientific and measurement workloads.

Do not choose a type merely because it looks shorter.

---

# 🔤 7. Character Data Types

Now let's store text.

Examples:

```text
Aman Singh
Database Engineering
CSE301
aman@example.com
```

PostgreSQL provides three familiar character types:

- CHAR.
- VARCHAR.
- TEXT.

## 7.1 CHAR(n)

CHAR(n) stores fixed-length character data.

Example:

```sql
CREATE TABLE student_codes (
    code CHAR(5)
);
```

If you insert:

```sql
INSERT INTO student_codes
VALUES ('CSE');
```

PostgreSQL blank-pads the value to the declared length.

Conceptually:

```text
CSE__
```

The underscores represent padding spaces.

CHAR(n) can be useful for genuinely fixed-width codes, but it is not automatically the best choice for ordinary text.

## 7.2 VARCHAR(n)

VARCHAR(n) stores variable-length text with a maximum character limit.

Example:

```sql
CREATE TABLE students (
    student_name VARCHAR(100)
);
```

It accepts text up to 100 characters.

A longer value is rejected.

## 7.3 TEXT

TEXT stores variable-length text without a declared character limit.

Example:

```sql
CREATE TABLE articles (
    article_content TEXT
);
```

PostgreSQL supports very large text values, subject to implementation and row-size limits.

## 7.4 Comparison

| Type | Behaviour |
|---|---|
| CHAR(n) | Fixed-length, blank-padded |
| VARCHAR(n) | Variable-length with maximum length |
| TEXT | Variable-length without declared length limit |

## 7.5 Important PostgreSQL Insight

In PostgreSQL, TEXT and VARCHAR without a length limit have essentially the same storage and performance characteristics.

Choosing VARCHAR(255) does not automatically make a column faster than TEXT.

Use VARCHAR(n) when the maximum length is a meaningful data rule.

Use TEXT when no such limit is required.

## 7.6 Character Length vs Byte Length

A character is not always one byte.

For example, UTF-8 characters can require different numbers of bytes.

PostgreSQL provides:

```sql
SELECT
    LENGTH('Aman');
```

This returns the character length.

To inspect byte length:

```sql
SELECT
    OCTET_LENGTH('Aman');
```

These functions answer different questions.

---

# 📱 8. Why Phone Numbers Should Usually Be TEXT

This is a very useful real-world data-modelling lesson.

Suppose a phone number is:

```text
+91 9876543210
```

Should you store it as BIGINT?

No.

A phone number is not a quantity used for mathematical calculations.

You do not normally calculate:

```text
Phone number × 2
```

😂

Phone numbers may contain:

- Leading zeros.
- Country codes.
- Plus signs.
- Formatting characters.
- Extensions.

Therefore, a text type is generally more appropriate.

Example:

```sql
CREATE TABLE users (
    phone_number VARCHAR(30)
);
```

This preserves the phone number as an identifier-like value.

Do not treat telephone numbers as mathematical numbers.

---

# ✅ 9. BOOLEAN Data Type

BOOLEAN stores logical values.

PostgreSQL Boolean values include:

```text
TRUE
FALSE
NULL
```

Example:

```sql
CREATE TABLE courses (
    course_id BIGINT,
    is_published BOOLEAN
);
```

Insert:

```sql
INSERT INTO courses
VALUES (1, TRUE);
```

Another example:

```sql
INSERT INTO courses
VALUES (2, FALSE);
```

## 9.1 Visualisation

```text
             BOOLEAN
                |
        +-------+-------+
        |       |       |
        v       v       v
       TRUE   FALSE    NULL
        |       |       |
        v       v       v
      Yes      No     Unknown
```

NULL is not a third ordinary Boolean value in the same sense as TRUE and FALSE.

It represents an unknown or missing value.

## 9.2 Boolean Queries

```sql
SELECT *
FROM courses
WHERE is_published = TRUE;
```

You can also write:

```sql
SELECT *
FROM courses
WHERE is_published;
```

For false values:

```sql
SELECT *
FROM courses
WHERE is_published = FALSE;
```

For NULL:

```sql
SELECT *
FROM courses
WHERE is_published IS NULL;
```

Remember:

```sql
is_published = NULL
```

is not the correct NULL test.

Use `IS NULL` or `IS NOT NULL`.

---

# 📅 10. Date and Time Types

Applications frequently store dates and times.

Examples:

- Student admission date.
- Examination date.
- Account creation timestamp.
- Payment time.
- Login activity.
- Course publication time.

PostgreSQL provides multiple temporal types.

## 10.1 DATE

DATE stores a calendar date.

Example:

```sql
CREATE TABLE examinations (
    examination_date DATE
);
```

Insert:

```sql
INSERT INTO examinations
VALUES ('2026-12-20');
```

DATE stores no time-of-day component.

## 10.2 TIME

TIME stores a time-of-day value.

Example:

```sql
CREATE TABLE class_schedule (
    start_time TIME
);
```

Insert:

```sql
INSERT INTO class_schedule
VALUES ('09:30:00');
```

## 10.3 TIMESTAMP

TIMESTAMP WITHOUT TIME ZONE stores a date and time without timezone information.

Example:

```sql
CREATE TABLE events (
    event_time TIMESTAMP
);
```

Insert:

```sql
INSERT INTO events
VALUES ('2026-12-20 09:30:00');
```

It does not automatically identify which timezone the value represents.

## 10.4 TIMESTAMPTZ

TIMESTAMPTZ means:

```text
TIMESTAMP WITH TIME ZONE
```

It represents an instant in time.

PostgreSQL normalises the instant internally and displays it according to the current session timezone.

Example:

```sql
CREATE TABLE user_activity (
    login_time TIMESTAMPTZ
);
```

Insert:

```sql
INSERT INTO user_activity
VALUES ('2026-12-20 09:30:00+05:30');
```

The timezone offset helps PostgreSQL identify the intended instant.

## 10.5 TIMESTAMP vs TIMESTAMPTZ

This is extremely important.

| Feature | TIMESTAMP | TIMESTAMPTZ |
|---|---|---|
| Timezone stored as part of value | No | No original zone name retained |
| Represents an instant unambiguously | Not by itself | Yes |
| Session timezone affects display | Not in the same way | Yes |
| Common use | Local wall-clock date/time | Real-world event instant |

Important:

TIMESTAMPTZ does not preserve the original timezone name supplied by the user.

For example, it does not remember whether the input was expressed using:

```text
Asia/Kolkata
```

or:

```text
+05:30
```

Both can represent the same instant.

If the original timezone identity matters, store it separately.

## 10.6 Visualise the Difference

Imagine a meeting scheduled in different countries.

```text
        SAME REAL-WORLD INSTANT
                  |
       +----------+----------+
       |                     |
       v                     v
   INDIA TIME             UTC TIME
   15:00                   09:30
       |                     |
       +----------+----------+
                  |
                  v
          SAME INSTANT
```

TIMESTAMPTZ helps represent that same instant.

A local wall-clock timestamp does not automatically provide that global meaning.

## 10.7 Current Date and Time

```sql
SELECT CURRENT_DATE;
```

```sql
SELECT CURRENT_TIME;
```

```sql
SELECT CURRENT_TIMESTAMP;
```

PostgreSQL also supports:

```sql
SELECT NOW();
```

`CURRENT_TIMESTAMP` and `NOW()` represent the start time of the current transaction.

This is an important detail when a transaction runs for a long time.

For a changing wall-clock reading, PostgreSQL provides functions such as:

```sql
SELECT clock_timestamp();
```

## 10.8 Timezone Inspection

```sql
SHOW TIME ZONE;
```

Change the current session timezone:

```sql
SET TIME ZONE 'Asia/Kolkata';
```

Inspect again:

```sql
SHOW TIME ZONE;
```

You can compare the display of a TIMESTAMPTZ value under different session timezones.

---

# 🆔 11. UUID — Universally Unique Identifiers

Imagine an application that runs on multiple servers.

Each server creates user records independently.

How can we generate identifiers without relying on one central counter?

UUID can help.

UUID stands for:

**Universally Unique Identifier.**

A UUID is a 128-bit identifier.

Example:

```text
550e8400-e29b-41d4-a716-446655440000
```

## 11.1 PostgreSQL UUID Type

```sql
CREATE TABLE users (
    user_id UUID PRIMARY KEY,
    full_name TEXT NOT NULL
);
```

PostgreSQL has a native UUID type.

It stores UUID values in a compact binary representation.

## 11.2 Generate a UUID

PostgreSQL provides UUID generation functions, with availability depending on the version and installed extensions.

For modern PostgreSQL versions supporting `gen_random_uuid()`:

```sql
SELECT gen_random_uuid();
```

Example table:

```sql
CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    full_name TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO users (full_name)
VALUES ('Aman Singh')
RETURNING user_id;
```

The UUID is generated automatically.

## 11.3 UUID vs BIGINT

| Feature | BIGINT identity | UUID |
|---|---|---|
| Size | 8 bytes | 16 bytes |
| Sequential | Usually | Not necessarily |
| Distributed generation | Requires coordination for a shared sequence | Can be generated independently |
| Guessability | Sequential values may be predictable | Random UUIDs are harder to enumerate |
| Index locality | Usually favourable for sequential inserts | Random UUIDs can reduce locality |
| Human readability | Easier to inspect | Longer representation |

## 11.4 UUID Versions

Different UUID versions have different generation characteristics.

Common examples:

- UUIDv4: Random or pseudorandom.
- UUIDv7: Time-ordered design with improved locality characteristics for many insertion workloads.

UUIDv7 support depends on the PostgreSQL version or the UUID-generation mechanism you use.

Do not assume every PostgreSQL installation provides the same UUID version-generation functions.

## 11.5 When Should You Use UUID?

Useful situations:

- Distributed systems.
- Independently generated identifiers.
- Public resource identifiers.
- Systems where coordination of a central ID generator is undesirable.

However, UUIDs are not automatically better than BIGINT.

They consume more space and may affect index behaviour.

Choose based on architecture and workload.

---

# 🧩 12. JSON — Store Structured Data

Modern applications frequently exchange JSON.

For example, a learning platform may store user preferences:

```json
{
  "theme": "dark",
  "language": "en",
  "notifications": true
}
```

PostgreSQL supports JSON-related types.

The two important ones are:

- JSON.
- JSONB.

## 12.1 JSON

JSON stores textual JSON data and preserves its original textual representation.

Example:

```sql
CREATE TABLE user_profiles (
    profile_id BIGINT PRIMARY KEY,
    preferences JSON
);
```

Insert:

```sql
INSERT INTO user_profiles
VALUES (
    1,
    '{"theme":"dark","language":"en"}'
);
```

## 12.2 JSONB

JSONB stores JSON in a decomposed binary representation.

Example:

```sql
CREATE TABLE user_profiles (
    profile_id BIGINT PRIMARY KEY,
    preferences JSONB
);
```

Insert:

```sql
INSERT INTO user_profiles
VALUES (
    1,
    '{"theme":"dark","language":"en"}'
);
```

## 12.3 JSON vs JSONB

| Feature | JSON | JSONB |
|---|---|---|
| Representation | Textual | Decomposed binary |
| Preserves whitespace | Yes | No |
| Preserves object key order | Yes | No |
| Preserves duplicate keys | Yes | No, effectively keeps the last value |
| Processing | Requires reparsing for many operations | Usually more efficient for repeated processing |
| Indexing | More limited | Rich indexing support |

Important:

JSONB does not preserve the original JSON text exactly.

It is generally the more practical choice for querying and indexing structured JSON data.

## 12.4 Access JSON Values

Suppose:

```sql
CREATE TABLE users (
    user_id BIGINT PRIMARY KEY,
    preferences JSONB
);
```

Insert:

```sql
INSERT INTO users
VALUES (
    1,
    '{"theme":"dark","language":"en"}'
);
```

Extract a JSON value:

```sql
SELECT
    preferences -> 'theme'
FROM users;
```

This returns a JSON value.

Extract text:

```sql
SELECT
    preferences ->> 'theme'
FROM users;
```

This returns text.

## 12.5 JSONB Filtering

```sql
SELECT *
FROM users
WHERE preferences ->> 'theme' = 'dark';
```

This filters users with a dark theme.

## 12.6 JSONB Containment

```sql
SELECT *
FROM users
WHERE preferences @> '{"theme":"dark"}';
```

The `@>` operator checks containment.

## 12.7 JSONB Indexing Preview

```sql
CREATE INDEX idx_users_preferences
ON users
USING GIN (preferences);
```

A GIN index can help with supported JSONB query patterns.

The correct operator class and index design depend on the operators used.

We will study indexing deeply in later modules.

## 12.8 When Should You Use JSONB?

Useful for:

- Flexible application metadata.
- Optional user preferences.
- External API payloads.
- Semi-structured attributes.
- Event metadata.

Do not put your entire relational database into one JSONB column.

Stable, frequently queried relational entities generally deserve properly modelled columns and relationships.

---

# 📚 13. ARRAY Data Type

PostgreSQL supports array columns.

An array stores multiple values of the same element type.

Example:

```sql
CREATE TABLE courses (
    course_id BIGINT PRIMARY KEY,
    course_name TEXT NOT NULL,
    tags TEXT[]
);
```

Insert:

```sql
INSERT INTO courses
VALUES (
    1,
    'Database Engineering',
    ARRAY['PostgreSQL', 'SQL', 'Backend']
);
```

The tags column stores multiple text elements.

## 13.1 Read an Array

```sql
SELECT tags
FROM courses;
```

## 13.2 Access an Element

PostgreSQL array indexing normally starts at 1 for ordinary arrays.

Example:

```sql
SELECT
    tags[1]
FROM courses;
```

This returns the first element.

## 13.3 Array Length

```sql
SELECT
    array_length(tags, 1)
FROM courses;
```

The second argument identifies the array dimension.

## 13.4 Array Containment

```sql
SELECT *
FROM courses
WHERE tags @> ARRAY['PostgreSQL'];
```

This checks whether the array contains the specified element.

## 13.5 Array Overlap

```sql
SELECT *
FROM courses
WHERE tags && ARRAY['SQL', 'Python'];
```

The overlap operator checks whether the arrays share at least one element.

## 13.6 Important Array Caveat

PostgreSQL arrays can have non-default lower bounds and multiple dimensions.

Do not assume every array is a simple one-dimensional list beginning at index 1.

## 13.7 When Should You Use Arrays?

Useful for:

- Small collections of related values.
- Tags.
- Fixed or bounded collections.
- Data naturally represented as an array.

Avoid arrays when each element needs independent relationships, frequent updates, separate permissions or complex querying.

A normal child table may be a better relational design.

---

# 🎨 14. ENUM — Controlled Sets of Values

Suppose an application has three course statuses:

```text
draft
published
archived
```

You want to restrict the column to those values.

PostgreSQL supports ENUM types.

## 14.1 Create ENUM Type

```sql
CREATE TYPE course_status AS ENUM (
    'draft',
    'published',
    'archived'
);
```

## 14.2 Use ENUM in a Table

```sql
CREATE TABLE courses (
    course_id BIGINT PRIMARY KEY,
    course_name TEXT NOT NULL,
    status course_status NOT NULL DEFAULT 'draft'
);
```

## 14.3 Insert Values

```sql
INSERT INTO courses (
    course_id,
    course_name,
    status
)
VALUES (
    1,
    'PostgreSQL Basics',
    'published'
);
```

An invalid value is rejected.

## 14.4 Add an ENUM Value

```sql
ALTER TYPE course_status
ADD VALUE 'under_review';
```

ENUM modifications have specific transactional and ordering rules that depend on the operation and PostgreSQL version.

## 14.5 When Should You Use ENUM?

Useful when:

- The set of values is relatively stable.
- The values are controlled by the database design.
- The type has clear semantic meaning.

Less suitable when:

- Administrators frequently add new categories.
- Values need rich metadata.
- Different applications maintain dynamic status lists.

In those cases, a reference table may be more flexible.

---

# 🧱 15. Composite Types

A composite type represents a structured collection of fields.

Imagine a geographical address:

```text
Street
City
Postal Code
```

These fields can be represented together using a composite type.

## 15.1 Create a Composite Type

```sql
CREATE TYPE postal_address AS (
    street TEXT,
    city TEXT,
    postal_code VARCHAR(20)
);
```

## 15.2 Use the Type

```sql
CREATE TABLE users (
    user_id BIGINT PRIMARY KEY,
    full_name TEXT NOT NULL,
    address postal_address
);
```

## 15.3 Insert Composite Data

```sql
INSERT INTO users
VALUES (
    1,
    'Aman Singh',
    ROW(
        'Main Street',
        'Lucknow',
        '226001'
    )::postal_address
);
```

## 15.4 Important Limitation

A composite type groups fields together.

It does not automatically provide:

- Foreign-key relationships.
- Independent table constraints.
- Referential integrity between nested attributes.

For a complex address system with multiple reusable addresses and relationships, a separate relational table may be more appropriate.

---

# 📏 16. Range Types

PostgreSQL supports range types.

A range represents an interval between two values.

Imagine a booking system.

A room is reserved from:

```text
10:00 AM to 11:00 AM
```

A range represents that interval.

PostgreSQL provides built-in range types such as:

- `int4range`.
- `int8range`.
- `numrange`.
- `daterange`.
- `tsrange`.
- `tstzrange`.

## 16.1 Example: Date Range

```sql
CREATE TABLE course_sessions (
    session_id BIGINT PRIMARY KEY,
    active_period DATERANGE
);
```

Insert:

```sql
INSERT INTO course_sessions
VALUES (
    1,
    '[2026-12-01,2027-01-01)'
);
```

The notation means:

- Lower boundary included.
- Upper boundary excluded.

## 16.2 Range Visualisation

```text
DATE RANGE

2026-12-01 ---------------- 2027-01-01
    [                            )

    Included                 Excluded
```

## 16.3 Range Operators

Contains:

```sql
SELECT
    daterange(
        '2026-12-01',
        '2027-01-01',
        '[)'
    ) @> DATE '2026-12-15';
```

Overlap:

```sql
SELECT
    daterange('2026-12-01', '2026-12-20', '[)')
    &&
    daterange('2026-12-15', '2027-01-01', '[)');
```

The overlap operator returns TRUE when the ranges overlap.

## 16.4 Why Are Range Types Useful?

Useful for:

- Booking systems.
- Scheduling.
- Date validity.
- Time intervals.
- Reservation management.
- Version validity periods.

PostgreSQL also supports exclusion constraints, which can help prevent overlapping reservations.

We will explore these concepts in later modules.

---

# 🌐 17. Network Address Types

PostgreSQL provides specialised network data types.

These include:

- INET.
- CIDR.
- MACADDR.
- MACADDR8.

## 17.1 INET

INET stores IPv4 or IPv6 host addresses and can also represent network information.

Example:

```sql
CREATE TABLE login_history (
    login_id BIGINT PRIMARY KEY,
    ip_address INET
);
```

Insert:

```sql
INSERT INTO login_history
VALUES (
    1,
    '192.168.1.10'
);
```

## 17.2 CIDR

CIDR represents IPv4 or IPv6 network blocks.

Example:

```sql
CREATE TABLE network_rules (
    rule_id BIGINT PRIMARY KEY,
    network CIDR
);
```

Insert:

```sql
INSERT INTO network_rules
VALUES (
    1,
    '192.168.1.0/24'
);
```

## 17.3 INET vs CIDR

| Type | Purpose |
|---|---|
| INET | Host address or network information |
| CIDR | Network block with canonical network representation |

## 17.4 Why Use Specialised Types?

Instead of storing IP addresses as arbitrary text, PostgreSQL can validate and understand their network structure.

This enables specialised operators and functions.

---

# 📦 18. BYTEA — Binary Data

Sometimes an application needs to store binary values.

Examples:

- Encrypted data.
- Small binary payloads.
- Cryptographic material.
- Encoded binary content.

PostgreSQL provides:

```text
BYTEA
```

Example:

```sql
CREATE TABLE encrypted_records (
    record_id BIGINT PRIMARY KEY,
    encrypted_payload BYTEA
);
```

`BYTEA` stores binary strings.

It is not the same as storing a normal text string.

## 18.1 Should You Store Every File in PostgreSQL?

Not necessarily.

Large files such as videos, images and documents may be better stored in object storage or another file-storage system.

The database can store:

- File metadata.
- Object-storage keys.
- Content hashes.
- Access-control information.
- Upload timestamps.

The correct choice depends on:

- File size.
- Backup requirements.
- Access patterns.
- Transactional requirements.
- Storage architecture.

---

# 🔄 19. Type Casting and Conversion

Sometimes you need to convert one data type into another.

This is called type casting.

For example:

```text
TEXT → INTEGER
INTEGER → TEXT
DATE → TIMESTAMP
```

PostgreSQL supports explicit and implicit conversions where permitted.

## 19.1 CAST Syntax

```sql
SELECT CAST('123' AS INTEGER);
```

Result:

```text
123
```

## 19.2 PostgreSQL Cast Operator

PostgreSQL also supports:

```sql
SELECT '123'::INTEGER;
```

Both examples perform explicit conversion.

## 19.3 Numeric Conversion

```sql
SELECT
    '99.50'::NUMERIC(5,2);
```

## 19.4 Date Conversion

```sql
SELECT
    '2026-12-20'::DATE;
```

## 19.5 Integer to Text

```sql
SELECT
    123::TEXT;
```

## 19.6 Conversion Failure

Consider:

```sql
SELECT
    'hello'::INTEGER;
```

This fails because the text cannot be interpreted as a valid integer.

The source value must be compatible with the target type.

## 19.7 Implicit vs Explicit Casting

Implicit casting occurs when PostgreSQL can automatically convert compatible values in a context.

Explicit casting is requested by the user.

For critical application logic, explicit casts can make the intended conversion clearer.

Do not assume every pair of types can be converted automatically.

---

# 🧮 20. Type Selection Engineering — Real Application Decisions

Now let's practise making engineering decisions.

This is where theory becomes practical.

## Scenario 1 — Student Age

Possible types:

- TEXT.
- INTEGER.
- SMALLINT.

Recommended choice:

```sql
age SMALLINT
```

if the domain is appropriately bounded and age is represented as a whole number.

A CHECK constraint can enforce a valid range.

## Scenario 2 — Phone Number

Possible types:

- INTEGER.
- BIGINT.
- VARCHAR.

Recommended choice:

```sql
phone_number VARCHAR(30)
```

Why?

Phone numbers are identifiers, not mathematical quantities.

## Scenario 3 — Money

Possible types:

- REAL.
- DOUBLE PRECISION.
- NUMERIC.

Recommended choice:

```sql
amount NUMERIC(12,2)
```

when exact decimal arithmetic and two decimal places are appropriate for the business rules.

## Scenario 4 — User Name

Recommended choice:

```sql
username VARCHAR(50)
```

if the application enforces a 50-character limit.

Otherwise, TEXT may be suitable.

## Scenario 5 — User Profile Preferences

Recommended choice:

```sql
preferences JSONB
```

when storing flexible structured metadata that needs querying.

## Scenario 6 — Account Creation Time

Recommended choice:

```sql
created_at TIMESTAMPTZ
```

when recording a real-world instant.

## Scenario 7 — Distributed User Identifier

Possible choice:

```sql
user_id UUID
```

when independent identifier generation is useful.

## Scenario 8 — Student Semester

Recommended choice:

```sql
semester SMALLINT
```

with:

```sql
CHECK (semester BETWEEN 1 AND 8)
```

## Scenario 9 — Course Tags

Possible choices:

- TEXT[].
- Separate tags table.
- JSONB.

The correct answer depends on how the tags are queried and maintained.

If tags need independent relationships, reuse and metadata, a separate relational table is often preferable.

---

# 🏗️ 21. Complete Practical Lab — DHritii Learning Data Model

Let's build a more realistic data model using different PostgreSQL data types.

Our database contains:

```text
DHritii Learning
       |
       +-- users
       |
       +-- courses
       |
       +-- activity
       |
       +-- security
```

## Step 1 — Create Schemas

```sql
CREATE SCHEMA IF NOT EXISTS users;

CREATE SCHEMA IF NOT EXISTS courses;

CREATE SCHEMA IF NOT EXISTS activity;

CREATE SCHEMA IF NOT EXISTS security;
```

## Step 2 — Create a Course Status ENUM

```sql
CREATE TYPE courses.course_status AS ENUM (
    'draft',
    'published',
    'archived'
);
```

## Step 3 — Create Users Table

```sql
CREATE TABLE users.accounts (
    user_id UUID PRIMARY KEY
        DEFAULT gen_random_uuid(),

    username VARCHAR(50) NOT NULL UNIQUE,

    email VARCHAR(255) NOT NULL UNIQUE,

    phone_number VARCHAR(30),

    age SMALLINT
        CHECK (age BETWEEN 13 AND 120),

    created_at TIMESTAMPTZ NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    is_active BOOLEAN NOT NULL
        DEFAULT TRUE
);
```

Note:

The age restriction above is an illustrative product rule, not a universal rule for every application.

## Step 4 — Create Courses Table

```sql
CREATE TABLE courses.catalogue (
    course_id BIGINT
        GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    course_code VARCHAR(20) NOT NULL UNIQUE,

    title TEXT NOT NULL,

    price NUMERIC(10,2) NOT NULL
        CHECK (price >= 0),

    status courses.course_status NOT NULL
        DEFAULT 'draft',

    tags TEXT[],

    metadata JSONB
        DEFAULT '{}'::JSONB,

    created_at TIMESTAMPTZ NOT NULL
        DEFAULT CURRENT_TIMESTAMP
);
```

## Step 5 — Create User Activity Table

```sql
CREATE TABLE activity.user_sessions (
    session_id UUID PRIMARY KEY
        DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,

    ip_address INET,

    login_at TIMESTAMPTZ NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    session_metadata JSONB
);
```

## Step 6 — Create User Address Type

```sql
CREATE TYPE users.postal_address AS (
    street TEXT,
    city TEXT,
    postal_code VARCHAR(20),
    country TEXT
);
```

## Step 7 — Create Profile Table

```sql
CREATE TABLE users.profiles (
    profile_id BIGINT
        GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    user_id UUID NOT NULL UNIQUE
        REFERENCES users.accounts(user_id),

    full_name TEXT NOT NULL,

    address users.postal_address,

    preferences JSONB NOT NULL
        DEFAULT '{}'::JSONB
);
```

## Step 8 — Insert a User

```sql
INSERT INTO users.accounts (
    username,
    email,
    phone_number,
    age
)
VALUES (
    'aman_singh',
    'aman@example.com',
    '+91-9876543210',
    20
)
RETURNING user_id;
```

The generated UUID is returned.

Use the returned UUID when creating related records.

## Step 9 — Insert a Course

```sql
INSERT INTO courses.catalogue (
    course_code,
    title,
    price,
    status,
    tags,
    metadata
)
VALUES (
    'DBMS001',
    'Database Engineering',
    1499.99,
    'published',
    ARRAY['PostgreSQL', 'SQL', 'Backend'],
    '{"difficulty":"beginner","language":"English"}'::JSONB
)
RETURNING course_id;
```

## Step 10 — Inspect the Types

```sql
SELECT
    table_schema,
    table_name,
    column_name,
    data_type,
    udt_name,
    is_nullable
FROM information_schema.columns
WHERE table_schema IN (
    'users',
    'courses',
    'activity'
)
ORDER BY table_schema, table_name, ordinal_position;
```

This gives you a metadata-level view of your schema.

---

# ⚠️ 22. Common Data Type Mistakes

Let's review mistakes that frequently appear in beginner projects.

| Mistake | Why it is problematic | Better approach |
|---|---|---|
| Phone number as INTEGER | Loses formatting and may lose leading zeros | VARCHAR |
| Money as FLOAT | Approximation can cause rounding errors | NUMERIC |
| Everything as TEXT | Weakens validation and meaningful operations | Appropriate native types |
| Timestamp without timezone for global events | Does not uniquely identify an instant | TIMESTAMPTZ |
| UUID everywhere | Extra storage and possible index costs | Choose based on architecture |
| JSONB for all application data | Weakens relational modelling | Use relational columns for stable entities |
| Array for complex relationships | Harder to enforce independent relationships | Separate relational table |
| VARCHAR(255) by habit | Limit may be arbitrary and unnecessary | Choose based on domain |
| CHECK instead of foreign key | Does not enforce proper cross-table relationships | FOREIGN KEY |
| BIGINT for phone number | Treats identifier as a mathematical quantity | TEXT-based type |

---

# 🏭 23. Industry Engineering — Data Types Affect Performance

Choosing a data type affects more than correctness.

It can affect:

- Storage size.
- Index size.
- Sorting.
- Comparison.
- Query execution.
- Network transfer.
- Application conversion.
- Memory consumption.

## 23.1 Storage Comparison

Consider a table with 10 million records.

Suppose every row contains an identifier.

If you use BIGINT:

```text
8 bytes per value
```

If you use UUID:

```text
16 bytes per value
```

The raw difference is:

```text
8 bytes per row
```

Across 10 million values:

```text
80,000,000 bytes
```

That is approximately 76.3 MiB of additional raw value storage.

This excludes:

- Row headers.
- Indexes.
- Alignment.
- Other storage overhead.

The actual database footprint can be larger.

This is why data modelling decisions matter at scale.

## 23.2 Type Compatibility

Suppose you compare a numeric column to a text expression.

PostgreSQL may need a cast.

Depending on the expression and index design, implicit conversions can affect query planning and index usability.

Use compatible data types for:

- Join columns.
- Foreign-key columns.
- Frequently compared values.
- Application parameters.

## 23.3 Avoid Premature Optimisation

Do not choose SMALLINT everywhere just because it uses fewer bytes.

Do not choose BIGINT everywhere because it looks future-proof.

Understand:

1. The value range.
2. The business domain.
3. Expected data volume.
4. Query patterns.
5. Storage requirements.
6. Future evolution.

Then select the type.

---

# 🔍 24. Troubleshooting Type Problems

## Problem 1 — Invalid Input Syntax

Example:

```sql
SELECT 'hello'::INTEGER;
```

Cause:

The value cannot be converted to INTEGER.

Solution:

Validate and clean the input before conversion.

## Problem 2 — Numeric Overflow

Example:

```sql
SELECT 40000::SMALLINT;
```

Cause:

The value is outside the SMALLINT range.

Solution:

Choose a suitable numeric type or validate the input range.

## Problem 3 — Numeric Precision Error

Example:

```sql
CREATE TABLE payments (
    amount NUMERIC(5,2)
);
```

Inserting a value exceeding the supported precision causes an error.

Choose a suitable precision and scale.

## Problem 4 — Invalid ENUM Value

Example:

```sql
INSERT INTO courses.catalogue (
    course_code,
    title,
    price,
    status
)
VALUES (
    'DBMS002',
    'Advanced DBMS',
    999.00,
    'reviewed'
);
```

If `reviewed` is not an existing ENUM value, PostgreSQL rejects the operation.

## Problem 5 — Invalid JSON

Example:

```sql
SELECT '{"theme": dark}'::JSONB;
```

The JSON value is invalid because `dark` is not quoted as a JSON string.

Correct:

```sql
SELECT '{"theme": "dark"}'::JSONB;
```

## Problem 6 — Timezone Confusion

Cause:

The application assumes TIMESTAMP stores a globally identifiable instant.

Solution:

Choose TIMESTAMPTZ for event instants and preserve original timezone identity separately when required.

---

# 🎓 25. AKTU and GATE Preparation

## Short Answer Questions

1. Define a data type.
2. What is the difference between SMALLINT and BIGINT?
3. Define NUMERIC.
4. Differentiate NUMERIC and DOUBLE PRECISION.
5. Differentiate CHAR, VARCHAR and TEXT.
6. What is the purpose of BOOLEAN?
7. Differentiate DATE and TIMESTAMP.
8. What is TIMESTAMPTZ?
9. Define UUID.
10. Differentiate JSON and JSONB.
11. What is an array data type?
12. What is an ENUM?
13. Define type casting.
14. What is BYTEA?

## Long Answer Questions

1. Explain PostgreSQL numeric data types.
2. Explain exact and approximate numeric representation.
3. Explain character data types.
4. Explain DATE, TIME, TIMESTAMP and TIMESTAMPTZ.
5. Explain UUID and its practical applications.
6. Differentiate JSON and JSONB.
7. Explain PostgreSQL arrays.
8. Explain ENUM and composite types.
9. Explain PostgreSQL range types.
10. Discuss the importance of data type selection in database design.

## Practical SQL Questions

**Q1.** Create a table using SMALLINT, INTEGER and BIGINT.

**Q2.** Create a NUMERIC(8,2) column.

**Q3.** Demonstrate approximate floating-point arithmetic.

**Q4.** Create a table using TEXT and VARCHAR.

**Q5.** Store a date using DATE.

**Q6.** Store an event timestamp using TIMESTAMPTZ.

**Q7.** Generate a UUID.

**Q8.** Create a JSONB column and query a JSON property.

**Q9.** Create a TEXT array and retrieve its first element.

**Q10.** Create an ENUM type and use it in a table.

---

# 🧩 26. Knowledge Mastery Quiz

### Q1. Which integer type uses 2 bytes?

**Answer:** SMALLINT.

### Q2. Which numeric type provides exact decimal arithmetic?

**Answer:** NUMERIC.

### Q3. Which type is generally preferable for phone numbers?

**Answer:** VARCHAR or TEXT.

### Q4. Does VARCHAR without a length limit have substantially different storage behaviour from TEXT in PostgreSQL?

**Answer:** No. They have essentially the same storage and performance characteristics.

### Q5. Does TIMESTAMPTZ preserve the original timezone name?

**Answer:** No.

### Q6. How many bits are in a UUID?

**Answer:** 128 bits.

### Q7. Which JSON type supports rich indexing and efficient repeated processing?

**Answer:** JSONB.

### Q8. Can PostgreSQL arrays have non-default lower bounds?

**Answer:** Yes.

### Q9. What does BYTEA store?

**Answer:** Binary string data.

### Q10. What is type casting?

**Answer:** Converting a value from one data type to another.

---

# 🧪 27. Independent Engineering Challenge

Build a database for a modern learning platform.

Your schema must include:

## Challenge A — User Identity

Select suitable types for:

- User ID.
- Username.
- Email.
- Phone number.
- Account creation time.
- Active status.

Explain every selection.

## Challenge B — Course Catalogue

Select suitable types for:

- Course ID.
- Course title.
- Price.
- Course status.
- Tags.
- Course metadata.

## Challenge C — Examination System

Select suitable types for:

- Examination ID.
- Marks.
- Examination date.
- Submission time.
- Grading status.

## Challenge D — Activity System

Select suitable types for:

- IP address.
- Session identifier.
- Login timestamp.
- Event metadata.

## Challenge E — Data Type Comparison

Create a test table containing:

- REAL.
- DOUBLE PRECISION.
- NUMERIC.

Insert comparable decimal values and investigate their behaviour.

## Challenge F — Timezone Experiment

Insert the same instant using different offsets.

Change the session timezone.

Observe how TIMESTAMPTZ is displayed.

## Challenge G — JSONB Experiment

Store different user preferences.

Query them using:

- `->`.
- `->>`.
- `@>`.

## Challenge H — Engineering Decision Record

Write a short document explaining why you selected each type.

Your decision must consider correctness, storage, application requirements and future growth.

---

# 📊 28. Module 06 Mastery Rubric

| Competency | Evidence |
|---|---|
| Type fundamentals | Explain what a data type represents |
| Integer types | Select appropriate integer sizes |
| Exact numerics | Use NUMERIC correctly |
| Floating point | Understand approximation |
| Character types | Select TEXT, VARCHAR and CHAR |
| Boolean | Handle TRUE, FALSE and NULL |
| Temporal types | Understand DATE and timestamp semantics |
| UUID | Generate and store identifiers |
| JSONB | Store and query structured metadata |
| Arrays | Create and query array columns |
| ENUM | Implement controlled values |
| Composite types | Represent structured values |
| Range types | Store intervals |
| Network types | Store IP addresses and network blocks |
| Casting | Convert compatible values |
| Type engineering | Justify design choices |

## Completion Criteria

You can mark this module complete when you can:

- Identify PostgreSQL's major type families.
- Choose appropriate integer types.
- Explain exact versus approximate numeric values.
- Select suitable character types.
- Store dates and timestamps correctly.
- Explain timezone semantics.
- Generate UUID values.
- Query JSONB fields.
- Create and query arrays.
- Implement ENUM types.
- Use composite and range types.
- Perform explicit casting.
- Justify data type choices for a real application.

Reading does not equal mastery.

You must execute the examples and complete the independent challenge.

---

# 🔗 29. Knowledge Bridge — Module 07

We now know how to design tables and choose appropriate data types.

But our database is still mostly an empty structure.

We need to learn how to work with actual records.

For example:

- How do we insert a student?
- How do we update an email address?
- How do we delete an incorrect record?
- How do we insert multiple rows efficiently?
- How do we safely update records?
- How do we retrieve generated IDs?
- How do we avoid accidental mass deletion?

These questions lead us to the next module.

## Next Module — Module 07: INSERT, UPDATE, DELETE and Data Manipulation Engineering

We will study:

1. INSERT fundamentals.
2. Single-row insertion.
3. Multi-row insertion.
4. INSERT from SELECT.
5. RETURNING.
6. UPDATE fundamentals.
7. Conditional updates.
8. DELETE.
9. Safe deletion patterns.
10. UPSERT.
11. ON CONFLICT.
12. Transaction-safe data changes.
13. Data validation.
14. Practical CRUD implementation.
15. Common application data-modification mistakes.

We will move from designing database structures to actually operating on the data stored inside them.

---

# ❤️ 30. Final Engineering Lesson

Remember this:

```text
DATA REQUIREMENT
       |
       v
   UNDERSTAND VALUE
       |
       v
  CHOOSE DATA TYPE
       |
       v
 DEFINE CONSTRAINTS
       |
       v
   STORE CORRECTLY
       |
       v
   QUERY CORRECTLY
       |
       v
  RELIABLE DATABASE
```

A database engineer does not ask only:

"Can PostgreSQL store this value?"

A database engineer asks:

"Is this the correct representation of the information, and will it preserve the meaning of the data throughout the application's lifetime?"

That is the mindset we are building. 🧠

And please, phone numbers are not multiplication practice. 😂📱

**Module 06 — PostgreSQL Data Types and Type Selection Engineering: Choose the right representation before data becomes a problem.** 🚀
