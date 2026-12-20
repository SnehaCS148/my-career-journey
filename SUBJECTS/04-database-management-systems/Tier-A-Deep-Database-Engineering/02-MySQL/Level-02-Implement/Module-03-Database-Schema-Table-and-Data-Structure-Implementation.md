# 🏗️ MYSQL L2 — MODULE 03
# Database, Schema, Table and Data Structure Implementation

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Mastery Level:** L2 — Implement  
**Module:** 03 of 05  
**Prerequisites:**
- MySQL L1 — Understand
- MySQL L2 Module 01 — Installation and Environment Setup
- MySQL L2 Module 02 — Server Administration and Security

**Primary Technology:** MySQL Community Server  
**Primary Storage Engine:** InnoDB  
**Learning Mode:** Model → Design → Implement → Validate → Experiment → Debug

---

# 🧭 01. OUR MISSION — BUILD A REAL DATABASE

Imagine that you are developing a university management application. 🎓

The university needs to store:

- Student details.
- Teacher details.
- Department information.
- Course information.
- Student registrations.
- Examination results.
- Payment records.

Now imagine storing everything inside one enormous table.

| Student | Teacher | Department | Course | Result | Payment |
|---|---|---|---|---|---|
| Aman | Rahul | CSE | DBMS | 85 | Paid |
| Priya | Sneha | ECE | COA | 90 | Pending |
| Aman | Rahul | CSE | OS | 78 | Paid |

What problems can appear?

- Student information gets repeated.
- Updating department information becomes difficult.
- Incorrect relationships can appear.
- Duplicate records become difficult to control.
- Maintaining consistency becomes harder.

This is why we design databases using multiple related tables.

Our mission is to convert real-world information into a properly structured relational database.

## 🎯 What will you achieve?

By the end of this module, you should be able to:

1. Create and manage databases.
2. Understand MySQL schema organisation.
3. Create and modify tables.
4. Select appropriate data types.
5. Implement primary keys.
6. Implement foreign keys.
7. Implement relational constraints.
8. Design one-to-one, one-to-many and many-to-many relationships.
9. Create suitable indexes.
10. Configure character sets and collations.
11. Import and populate data.
12. Validate database integrity.
13. Modify existing schemas safely.
14. Build a complete relational database structure.

Our destination:

```text
             REAL-WORLD REQUIREMENTS
                       │
                       ▼
                DATA MODELLING
                       │
                       ▼
                DATABASE DESIGN
                       │
                       ▼
                 TABLE DESIGN
                       │
                       ▼
               KEY IMPLEMENTATION
                       │
                       ▼
             CONSTRAINT IMPLEMENTATION
                       │
                       ▼
               INDEX IMPLEMENTATION
                       │
                       ▼
               DATA POPULATION
                       │
                       ▼
              INTEGRITY VALIDATION
                       │
                       ▼
              WORKING DATABASE
```

---

# 🧠 02. DATABASE VS SCHEMA VS TABLE — UNDERSTAND THE HIERARCHY

Before creating anything, understand the terminology.

Imagine a university campus.

- University = Database environment.
- Department = Logical organisation of information.
- Classroom = Table.
- Students inside the classroom = Rows.
- Information recorded for each student = Columns.

This is a simplified analogy, but it gives us an initial mental model.

## 2.1 What is a database?

A database is an organised collection of related data managed by a DBMS.

Example:

```text
university
```

This database may contain:

- Students.
- Teachers.
- Courses.
- Departments.
- Results.

## 2.2 What is a schema?

In relational database theory, a schema describes the structure of database objects.

In MySQL, the terms `DATABASE` and `SCHEMA` are effectively synonymous in ordinary SQL usage.

For example:

```sql
CREATE DATABASE university;
```

And:

```sql
CREATE SCHEMA university;
```

Both create a database in MySQL.

Do not confuse this with PostgreSQL, where a database can contain multiple distinct schemas.

## 2.3 What is a table?

A table stores data in rows and columns.

Example:

```text
students
```

| student_id | name | branch |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Priya | ECE |
| 103 | Rahul | IT |

## 2.4 What is a row?

A row represents one record.

Example:

```text
101 | Aman | CSE
```

This is one student record.

## 2.5 What is a column?

A column represents a particular attribute.

Example:

```text
student_id
name
branch
```

Each column has a data type and may have additional constraints.

## 2.6 What is a field?

In common database terminology, a field often refers to a column or a particular value within a record.

Terminology can vary across textbooks and systems.

### Visual model

```text
DATABASE: UNIVERSITY
        │
        ├── TABLE: STUDENTS
        │       │
        │       ├── COLUMN: student_id
        │       ├── COLUMN: name
        │       └── COLUMN: branch
        │
        ├── TABLE: TEACHERS
        │
        └── TABLE: COURSES
```

### Important distinction

```text
DATABASE
   │
   ▼
TABLES
   │
   ▼
ROWS + COLUMNS
   │
   ▼
ACTUAL DATA
```

---

# 🗄️ 03. DATABASE CREATION AND MANAGEMENT

Let's create our first actual database.

## 3.1 Display existing databases

```sql
SHOW DATABASES;
```

This displays databases visible to your account.

The output may include system databases such as:

- `mysql`
- `information_schema`
- `performance_schema`
- `sys`

These are important system schemas.

Do not delete them during normal learning exercises.

## 3.2 Create a database

Syntax:

```sql
CREATE DATABASE database_name;
```

Example:

```sql
CREATE DATABASE university;
```

This creates a database named `university`.

## 3.3 Create a database with character-set configuration

```sql
CREATE DATABASE university
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;
```

This is a MySQL 8.0 example.

The selected collation must be supported by your server version.

### What does utf8mb4 mean?

It is a Unicode character set supported by MySQL.

It can represent characters from across Unicode, including many emoji and supplementary-plane characters.

For example:

```text
Aman Singh 🚀
नमस्ते
你好
```

A suitable Unicode character set helps applications store multilingual content correctly.

## 3.4 Create database only if it does not exist

```sql
CREATE DATABASE IF NOT EXISTS university;
```

This avoids an error when the database already exists.

However, it does not automatically verify that an existing database has the configuration you intended.

## 3.5 Select a database

```sql
USE university;
```

This selects the database as the current database for the session.

Check it:

```sql
SELECT DATABASE();
```

## 3.6 Alter database defaults

```sql
ALTER DATABASE university
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;
```

This changes database-level defaults.

It does not automatically convert every existing column to the new character set or collation.

Existing tables and columns may require separate changes.

## 3.7 Drop a database

```sql
DROP DATABASE university;
```

⚠️ This removes the database and its contained objects.

Never execute destructive statements against important data without verifying the target and having an appropriate recovery plan.

## 3.8 Rename database?

MySQL does not provide a general `RENAME DATABASE` statement.

Database migration or object-level renaming strategies are used instead.

---

# 🏛️ 04. TABLE ENGINEERING — DESIGNING THE DATA STRUCTURE

Now we create actual tables.

A table is not just a collection of columns.

It is a structure with:

- Column names.
- Data types.
- Constraints.
- Indexes.
- Storage-engine behaviour.

Let's create a student table.

## 4.1 CREATE TABLE

Basic syntax:

```sql
CREATE TABLE table_name (
    column_name data_type,
    column_name data_type
);
```

Example:

```sql
CREATE TABLE students (
    student_id INT,
    student_name VARCHAR(100),
    branch VARCHAR(50)
);
```

This creates a table with three columns.

## 4.2 Inspect table structure

```sql
DESCRIBE students;
```

Alternative:

```sql
SHOW COLUMNS FROM students;
```

You can also inspect the complete creation definition:

```sql
SHOW CREATE TABLE students;
```

This is useful because it exposes more structural information.

## 4.3 Insert sample records

```sql
INSERT INTO students
(student_id, student_name, branch)
VALUES
(101, 'Aman', 'CSE'),
(102, 'Priya', 'ECE'),
(103, 'Rahul', 'IT');
```

## 4.4 Retrieve records

```sql
SELECT * FROM students;
```

Congratulations.

You have created your first university table.

But there is a problem.

What happens if two students receive the same ID?

What happens if someone inserts a NULL student name?

What happens if the same student is inserted twice?

We need constraints.

---

# 🧬 05. MYSQL DATA TYPES — CHOOSING HOW DATA IS STORED

This is a major engineering topic.

Imagine you are designing a student registration form.

You have:

- Student ID.
- Student name.
- Date of birth.
- Fee amount.
- Email address.
- Profile image.

Should all these values be stored using the same data type?

Obviously not.

A date is different from a number.

A name is different from an image.

A fee amount needs different precision from a student identifier.

Data types define what kind of values a column can store.

## 5.1 Why are data types important?

Correct data types help with:

- Data correctness.
- Storage efficiency.
- Query behaviour.
- Comparison operations.
- Indexing.
- Application compatibility.
- Validation.

Incorrect data types can introduce subtle bugs.

For example, storing a monetary value using an approximate floating-point representation can create precision problems.

---

## 5.2 Integer data types

MySQL provides several integer types.

| Type | Storage | General signed range |
|---|---:|---|
| TINYINT | 1 byte | -128 to 127 |
| SMALLINT | 2 bytes | -32,768 to 32,767 |
| MEDIUMINT | 3 bytes | -8,388,608 to 8,388,607 |
| INT | 4 bytes | -2,147,483,648 to 2,147,483,647 |
| BIGINT | 8 bytes | Very large signed range |

Unsigned integer types have non-negative ranges.

Example:

```sql
CREATE TABLE products (
    product_id INT UNSIGNED,
    quantity INT UNSIGNED
);
```

### When should you use INT?

For many ordinary identifiers and counters.

### When should you use BIGINT?

When the possible value range may exceed INT capacity.

### When should you use TINYINT?

For small numeric domains, flags or compact counters.

Remember: the correct type depends on the expected data range and semantics.

---

## 5.3 DECIMAL — EXACT NUMERIC VALUES

Suppose a student pays:

```text
₹12,450.75
```

We need an exact decimal representation.

Use:

```sql
DECIMAL(10,2)
```

The first number represents precision.

The second represents scale.

```text
DECIMAL(10,2)

Total digits: 10
Digits after decimal: 2
Digits before decimal: 8
```

Example:

```sql
CREATE TABLE payments (
    payment_id BIGINT PRIMARY KEY,
    amount DECIMAL(10,2) NOT NULL
);
```

### Why not FLOAT?

FLOAT and DOUBLE use approximate floating-point representations.

DECIMAL is generally preferred for financial values requiring exact decimal arithmetic.

---

## 5.4 FLOAT and DOUBLE

These types store approximate floating-point values.

Example:

```sql
CREATE TABLE measurements (
    measurement_id INT PRIMARY KEY,
    temperature FLOAT,
    scientific_value DOUBLE
);
```

Use them for suitable scientific or measurement workloads.

Do not use them blindly for financial calculations.

---

## 5.5 CHAR and VARCHAR

Both store character strings.

But they have different storage behaviour.

### CHAR

Fixed-length character type.

Example:

```sql
country_code CHAR(2)
```

Useful when values have a predictable fixed length.

### VARCHAR

Variable-length character type.

Example:

```sql
student_name VARCHAR(100)
```

Useful for names, email addresses and other variable-length strings.

### Comparison

| CHAR | VARCHAR |
|---|---|
| Fixed declared length | Variable maximum length |
| Useful for fixed-size values | Useful for varying text |
| Space-padding behaviour | Stores variable-length strings |

The actual storage cost depends on character set, length and row format.

---

## 5.6 TEXT types

MySQL provides text types such as:

- TINYTEXT.
- TEXT.
- MEDIUMTEXT.
- LONGTEXT.

They support larger text values.

Example:

```sql
CREATE TABLE course_descriptions (
    course_id INT PRIMARY KEY,
    description TEXT
);
```

Choose the type based on the maximum expected content size and indexing requirements.

---

## 5.7 BINARY and BLOB

Binary data differs from character data.

MySQL supports:

- BINARY.
- VARBINARY.
- TINYBLOB.
- BLOB.
- MEDIUMBLOB.
- LONGBLOB.

Example:

```sql
CREATE TABLE file_metadata (
    file_id BIGINT PRIMARY KEY,
    file_hash BINARY(32),
    file_content BLOB
);
```

BLOB can store binary content.

However, storing very large files directly in a relational database is an architectural decision.

Many applications store large files in object storage and keep metadata and references in MySQL.

---

## 5.8 Date and time types

MySQL provides:

| Type | Purpose |
|---|---|
| DATE | Calendar date |
| TIME | Time or duration-like value |
| DATETIME | Date and time |
| TIMESTAMP | Timestamp value with time-zone conversion behaviour |
| YEAR | Year value |

Example:

```sql
CREATE TABLE events (
    event_id INT PRIMARY KEY,
    event_date DATE,
    start_time TIME,
    created_at TIMESTAMP
);
```

### DATETIME vs TIMESTAMP

This distinction matters.

`DATETIME` stores a date and time value without automatic session-time-zone conversion.

`TIMESTAMP` values are converted between the session time zone and UTC for storage and retrieval.

Their supported ranges also differ.

Choose based on the application's time semantics.

### Engineering example

For an event scheduled at a particular local wall-clock time, DATETIME may be appropriate when the associated time zone is handled separately.

For an event recording an actual moment in time, TIMESTAMP can be useful.

Do not ignore time zones in distributed applications.

---

## 5.9 BOOLEAN in MySQL

MySQL supports:

```sql
BOOLEAN
```

and:

```sql
BOOL
```

These are aliases for:

```sql
TINYINT(1)
```

They do not create a strict Boolean storage domain.

Example:

```sql
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    is_active BOOLEAN
);
```

MySQL conventionally treats 0 as false and non-zero values as true in Boolean contexts.

Use appropriate constraints when your application requires strict 0/1 values.

---

## 5.10 ENUM and SET

### ENUM

Stores one value from a predefined list.

Example:

```sql
CREATE TABLE applications (
    application_id INT PRIMARY KEY,
    status ENUM('pending', 'approved', 'rejected')
);
```

### SET

Stores zero or more members from a predefined collection.

Example:

```sql
CREATE TABLE preferences (
    user_id INT PRIMARY KEY,
    notification_types SET('email', 'sms', 'push')
);
```

### Engineering caution

ENUM and SET can be convenient, but they introduce schema-level coupling to the allowed values.

For frequently changing business categories, a separate lookup table may be more flexible.

---

## 5.11 JSON data type

MySQL supports a native JSON data type.

Example:

```sql
CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,
    preferences JSON
);
```

Insert JSON:

```sql
INSERT INTO user_profiles
VALUES (
    1,
    '{"theme":"dark","language":"en"}'
);
```

Read JSON:

```sql
SELECT
    JSON_EXTRACT(preferences, '$.theme')
FROM user_profiles;
```

JSON is useful for suitable semi-structured data.

But do not replace every relational column with JSON.

Structured relationships, constraints and frequently queried attributes often belong in ordinary relational columns.

---

## 5.12 Spatial data types

MySQL supports spatial data types such as:

- GEOMETRY.
- POINT.
- LINESTRING.
- POLYGON.

These are used for geographic and geometric information.

Example:

```sql
CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    position POINT
);
```

Spatial features are useful in mapping and location-based applications.

---

# 🔐 06. PRIMARY KEYS — GIVING EVERY RECORD AN IDENTITY

Imagine a classroom containing 100 students.

If two students have the same name, how will you identify the correct person?

Names alone may not be unique.

We need a reliable identifier.

That is the role of a primary key.

## 6.1 What is a primary key?

A primary key uniquely identifies every row in a table.

Primary-key values must be:

- Unique.
- Not NULL.

Example:

| student_id | name |
|---|---|
| 101 | Aman |
| 102 | Aman |
| 103 | Priya |

Both Aman records have different IDs.

The ID uniquely identifies the record.

## 6.2 Create a primary key

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);
```

## 6.3 Add a primary key later

```sql
ALTER TABLE students
ADD PRIMARY KEY (student_id);
```

This requires existing data to satisfy primary-key requirements.

If duplicate or NULL values exist, the operation may fail.

## 6.4 Composite primary key

Sometimes one column is not enough.

Consider student registrations.

A student can register for multiple courses.

A course can contain multiple students.

We may use:

```sql
CREATE TABLE registrations (
    student_id INT,
    course_id INT,
    registration_date DATE,
    PRIMARY KEY (student_id, course_id)
);
```

The combination uniquely identifies a registration.

## 6.5 AUTO_INCREMENT

MySQL can automatically generate increasing numeric identifiers.

Example:

```sql
CREATE TABLE students (
    student_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);
```

Insert:

```sql
INSERT INTO students (student_name)
VALUES ('Aman');
```

MySQL generates an identifier.

Retrieve the latest automatically generated value from the current session:

```sql
SELECT LAST_INSERT_ID();
```

Remember:

AUTO_INCREMENT values are not guaranteed to be gapless.

Gaps can appear due to rolled-back transactions, failed inserts and other operational behaviour.

Do not use AUTO_INCREMENT as a guaranteed sequential invoice or receipt number.

---

# 🧩 07. UNIQUE CONSTRAINTS — PREVENTING DUPLICATE VALUES

A primary key uniquely identifies a record.

But sometimes other columns must also be unique.

Example:

- Email address.
- Username.
- Registration number.

A UNIQUE constraint enforces uniqueness.

## 7.1 Example

```sql
CREATE TABLE users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE
);
```

Now two records cannot have the same username or email under the relevant comparison rules.

## 7.2 Composite UNIQUE constraint

```sql
CREATE TABLE course_assignments (
    teacher_id INT,
    course_id INT,
    semester VARCHAR(20),

    UNIQUE (teacher_id, course_id, semester)
);
```

This prevents duplicate combinations.

## 7.3 NULL and UNIQUE

MySQL generally permits multiple NULL values in a UNIQUE index.

This matters because NULL represents an unknown or absent value, not an ordinary duplicate value.

If a column must always contain a unique value, combine UNIQUE with NOT NULL.

---

# 🔗 08. FOREIGN KEYS — CONNECTING TABLES

Now comes one of the most important relational concepts.

Imagine two tables:

### Departments

| department_id | department_name |
|---|---|
| 1 | CSE |
| 2 | ECE |

### Students

| student_id | name | department_id |
|---|---|---|
| 101 | Aman | 1 |
| 102 | Priya | 2 |
| 103 | Rahul | 1 |

How does a student record identify its department?

Through `department_id`.

The value in the student table references a department record.

This is a foreign key relationship.

## 8.1 What is a foreign key?

A foreign key is a column or set of columns that references a candidate key, typically a primary key, in another table.

Example:

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);
```

Create students:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);
```

Now the database can enforce referential integrity.

## 8.2 What is referential integrity?

Referential integrity ensures that relationships between related records remain valid.

For example, a student should not reference a department that does not exist when the foreign-key constraint requires a matching parent row.

### Invalid operation

```sql
INSERT INTO students
VALUES (101, 'Aman', 999);
```

If department 999 does not exist, the foreign-key constraint rejects the insertion.

This prevents invalid references.

---

# 🔄 09. FOREIGN KEY ACTIONS — WHAT HAPPENS WHEN PARENT DATA CHANGES?

Suppose a department contains students.

What should happen if the department is deleted?

There are several possible behaviours.

MySQL supports referential actions such as:

- RESTRICT.
- NO ACTION.
- CASCADE.
- SET NULL.

## 9.1 RESTRICT

Prevents the parent operation when matching child records exist.

Example:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    department_id INT,

    CONSTRAINT fk_student_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
    ON DELETE RESTRICT
);
```

## 9.2 CASCADE

Automatically propagates certain changes.

Example:

```sql
ON DELETE CASCADE
```

If a parent row is deleted, matching child rows are also deleted.

Use this only when deleting the child records is logically correct.

## 9.3 SET NULL

Sets the foreign-key value to NULL when the referenced parent row is deleted or updated under the relevant action.

The child column must permit NULL.

Example:

```sql
ON DELETE SET NULL
```

## 9.4 NO ACTION

In MySQL InnoDB, NO ACTION is effectively equivalent to RESTRICT for immediate constraint checking.

## 9.5 ON UPDATE CASCADE

If the referenced key changes, matching foreign-key values can be updated automatically.

Example:

```sql
ON UPDATE CASCADE
```

### Visual comparison

```text
              PARENT DELETED
                    │
        ┌───────────┼───────────┐
        ▼           ▼           ▼
      RESTRICT    CASCADE     SET NULL
        │           │           │
        ▼           ▼           ▼
      BLOCK       DELETE      CHILD FK
      PARENT      CHILD       BECOMES NULL
```

### Engineering warning

CASCADE can remove large numbers of related records.

Always understand the consequences before using it.

---

# 🧱 10. CHECK CONSTRAINTS — VALIDATING DATA RULES

A database should prevent invalid values where possible.

Suppose a student's age must be within a reasonable range.

You can implement a CHECK constraint.

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    age INT,
    CHECK (age >= 16 AND age <= 100)
);
```

This rejects values outside the defined range.

## 10.1 Named CHECK constraint

```sql
CREATE TABLE payments (
    payment_id BIGINT PRIMARY KEY,
    amount DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_payment_amount
    CHECK (amount >= 0)
);
```

Naming constraints makes administration easier.

## 10.2 Why use CHECK?

Because application validation alone is not sufficient.

An application bug or another database client could bypass the application's validation.

Database constraints protect the stored data itself.

## 10.3 Important NULL behaviour

SQL uses three-valued logic.

A CHECK condition that evaluates to UNKNOWN because of NULL is not necessarily rejected.

Therefore, if a value must exist, combine CHECK with NOT NULL.

Example:

```sql
age INT NOT NULL CHECK (age >= 16)
```

## 10.4 CHECK support

Modern MySQL versions enforce CHECK constraints.

Historically, older MySQL versions parsed but ignored CHECK constraints.

Always verify the version and behaviour of the server you are using.

---

# 📌 11. NOT NULL AND DEFAULT CONSTRAINTS

## 11.1 NOT NULL

Prevents a column from storing NULL.

Example:

```sql
CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name VARCHAR(100) NOT NULL
);
```

The teacher name must be supplied.

## 11.2 DEFAULT

Provides a default value when an INSERT does not specify a value for that column.

Example:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) DEFAULT 'active'
);
```

Insert:

```sql
INSERT INTO students
(student_id, student_name)
VALUES
(101, 'Aman');
```

The status receives the default value.

## 11.3 Important distinction

DEFAULT and NOT NULL solve different problems.

- DEFAULT provides a value when omitted.
- NOT NULL prevents NULL from being stored.

A column can have DEFAULT without being NOT NULL.

Explicitly inserting NULL is not necessarily the same as omitting the column.

---

# ⚙️ 12. GENERATED COLUMNS — CALCULATED DATA INSIDE A TABLE

Sometimes a value can be derived from other columns.

Imagine:

```text
quantity = 5
unit_price = 100
```

The total price is:

```text
500
```

Instead of manually maintaining the total, MySQL can support generated columns.

## 12.1 Example

```sql
CREATE TABLE order_items (
    item_id BIGINT PRIMARY KEY,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    total_price DECIMAL(12,2)
    GENERATED ALWAYS AS (quantity * unit_price) STORED
);
```

Insert:

```sql
INSERT INTO order_items
(item_id, quantity, unit_price)
VALUES
(1, 5, 100.00);
```

Retrieve:

```sql
SELECT * FROM order_items;
```

The generated value is calculated according to the generated-column definition.

## 12.2 VIRTUAL vs STORED

MySQL supports two main generated-column storage behaviours.

| VIRTUAL | STORED |
|---|---|
| Computed when read | Computed and stored |
| Does not store the generated value as an ordinary stored column value | Uses storage for the generated value |
| Useful for suitable derived expressions | Useful when stored access is beneficial |

Indexing and expression restrictions depend on the type and MySQL version.

---

# 📇 13. INDEX IMPLEMENTATION — HELPING MYSQL FIND DATA

Imagine a library with 100,000 books.

Without a catalogue, finding one book may require checking many records.

An index provides an organised way to locate records.

Database indexes serve a similar purpose.

## 13.1 What is an index?

An index is a data structure maintained by the database to support efficient access to rows.

MySQL InnoDB commonly uses B+Tree-based indexes for ordinary indexes.

## 13.2 Without an index

Imagine searching for a student by email.

```sql
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

Without a suitable index, MySQL may need to examine many rows.

This can involve a table scan.

## 13.3 Create an index

```sql
CREATE INDEX idx_student_email
ON students(email);
```

Now the optimizer may choose the index for suitable queries.

## 13.4 Unique index

```sql
CREATE UNIQUE INDEX idx_student_email_unique
ON students(email);
```

This enforces uniqueness and creates an index.

If a UNIQUE constraint already exists on the column, another equivalent unique index is generally unnecessary.

## 13.5 Composite index

Suppose queries frequently search by:

- Department.
- Admission year.

Create:

```sql
CREATE INDEX idx_department_year
ON students(department_id, admission_year);
```

The order of columns matters.

An index on:

```text
(department_id, admission_year)
```

is not generally interchangeable with:

```text
(admission_year, department_id)
```

This relates to the leftmost-prefix principle.

## 13.6 Prefix index

A prefix index indexes only a prefix of a string column.

Example:

```sql
CREATE INDEX idx_name_prefix
ON students(student_name(20));
```

Prefix indexes can be useful for some long string columns.

They are not equivalent to indexing the complete value.

## 13.7 FULLTEXT index

FULLTEXT indexes support text-search workloads.

Example:

```sql
CREATE TABLE articles (
    article_id BIGINT PRIMARY KEY,
    title VARCHAR(200),
    body TEXT,
    FULLTEXT (title, body)
);
```

Search:

```sql
SELECT *
FROM articles
WHERE MATCH(title, body)
AGAINST ('database engineering');
```

## 13.8 SPATIAL index

Spatial indexes support suitable spatial data operations.

Example:

```sql
CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    position POINT NOT NULL,
    SPATIAL INDEX idx_position (position)
);
```

Spatial indexing has specific requirements and supported data-type rules.

## 13.9 Functional index

MySQL supports functional key parts in appropriate versions.

Example:

```sql
CREATE INDEX idx_lower_email
ON users ((LOWER(email)));
```

This can support suitable expressions involving the indexed function.

## 13.10 Why not index every column?

Indexes consume:

- Storage.
- Memory.
- Maintenance effort.
- Write-processing resources.

INSERT, UPDATE and DELETE operations may become more expensive when many indexes must be maintained.

Indexes are engineering trade-offs.

### Index decision model

```text
              QUERY WORKLOAD
                    │
                    ▼
             IDENTIFY FILTERS
                    │
                    ▼
             IDENTIFY JOINS
                    │
                    ▼
             IDENTIFY SORTING
                    │
                    ▼
             DESIGN INDEX
                    │
                    ▼
             TEST EXECUTION
                    │
                    ▼
           KEEP OR REVISE INDEX
```

---

# 🌍 14. CHARACTER SETS AND COLLATIONS

This topic is especially important for modern applications.

Suppose your application stores:

```text
Aman
अमन
नमस्ते
東京
🚀
```

How should MySQL interpret and compare these characters?

This is where character sets and collations matter.

## 14.1 What is a character set?

A character set defines the characters that can be represented and their encoding.

Example:

```sql
utf8mb4
```

It supports Unicode characters, including supplementary characters.

## 14.2 What is a collation?

A collation defines how strings are compared and sorted.

For example, should uppercase and lowercase letters be treated as equal?

Should accents affect comparisons?

These are collation-related behaviours.

## 14.3 Case sensitivity

Consider:

```text
AMAN
aman
```

Depending on the collation, these values may compare as equal or different.

## 14.4 Accent sensitivity

Consider:

```text
cafe
café
```

Different collations can produce different comparison results.

## 14.5 Inspect character-set variables

```sql
SHOW VARIABLES LIKE 'character_set%';
```

## 14.6 Inspect collation variables

```sql
SHOW VARIABLES LIKE 'collation%';
```

## 14.7 Specify character set at database creation

```sql
CREATE DATABASE learning_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;
```

## 14.8 Specify character set at table creation

```sql
CREATE TABLE multilingual_users (
    user_id INT PRIMARY KEY,
    display_name VARCHAR(150)
)
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;
```

The exact collation should be selected based on application requirements and server support.

---

# 🧩 15. RELATIONAL MODELLING — CONNECTING TABLES CORRECTLY

Now we combine our concepts.

A real database is rarely a collection of unrelated tables.

Tables represent entities and relationships.

## 15.1 One-to-one relationship

One person has one profile.

```text
PERSON
  │
  │ 1
  ▼
PROFILE
  │
  │ 1
  ▼
ONE PROFILE PER PERSON
```

Implementation:

```sql
CREATE TABLE persons (
    person_id INT PRIMARY KEY,
    person_name VARCHAR(100) NOT NULL
);

CREATE TABLE profiles (
    profile_id INT PRIMARY KEY,
    person_id INT UNIQUE NOT NULL,
    bio TEXT,

    FOREIGN KEY (person_id)
    REFERENCES persons(person_id)
);
```

The UNIQUE constraint ensures that one person cannot have multiple profile rows.

## 15.2 One-to-many relationship

One department has many students.

```text
DEPARTMENT
    │
    │ 1
    │
    ├──────── STUDENT 1
    ├──────── STUDENT 2
    ├──────── STUDENT 3
    └──────── STUDENT N
```

Implementation:

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);
```

The foreign key belongs on the many side.

## 15.3 Many-to-many relationship

A student can enrol in many courses.

A course can contain many students.

```text
STUDENTS             COURSES
    │                   │
    │                   │
    └────────┬──────────┘
             ▼
        REGISTRATIONS
             │
       ┌─────┼─────┐
       ▼     ▼     ▼
     STUDENT COURSE SEMESTER
```

We implement this using a junction table.

```sql
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

CREATE TABLE registrations (
    student_id INT,
    course_id INT,
    registration_date DATE,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);
```

The junction table transforms a many-to-many relationship into two one-to-many relationships.

This is a foundational relational modelling technique.

---

# 🧱 16. ALTER TABLE — MODIFYING EXISTING STRUCTURES

Database requirements change.

Suppose your university initially stores only:

- Student ID.
- Student name.

Later, the university needs:

- Email.
- Admission year.
- Phone number.

We need schema evolution.

## 16.1 Add a column

```sql
ALTER TABLE students
ADD COLUMN email VARCHAR(150);
```

## 16.2 Modify a column

```sql
ALTER TABLE students
MODIFY COLUMN student_name VARCHAR(150) NOT NULL;
```

Be careful: modifying a column can affect existing data.

## 16.3 Rename a column

```sql
ALTER TABLE students
RENAME COLUMN student_name TO full_name;
```

## 16.4 Drop a column

```sql
ALTER TABLE students
DROP COLUMN email;
```

This removes the column and its stored values.

## 16.5 Add a constraint

```sql
ALTER TABLE students
ADD CONSTRAINT uq_student_email
UNIQUE (email);
```

This requires existing data to satisfy the uniqueness requirement.

## 16.6 Add a foreign key

```sql
ALTER TABLE students
ADD CONSTRAINT fk_student_department
FOREIGN KEY (department_id)
REFERENCES departments(department_id);
```

## 16.7 Create an index

```sql
CREATE INDEX idx_student_department
ON students(department_id);
```

## 16.8 Remove an index

```sql
DROP INDEX idx_student_department
ON students;
```

## 16.9 Rename a table

```sql
RENAME TABLE students TO university_students;
```

## 16.10 TRUNCATE TABLE

```sql
TRUNCATE TABLE students;
```

This removes all rows while retaining the table structure.

It is a destructive operation and has different transactional and AUTO_INCREMENT behaviour from DELETE.

## 16.11 DROP TABLE

```sql
DROP TABLE students;
```

This removes the table definition and its data.

### Important engineering concept

Schema changes can require metadata locks, rebuild operations or other work depending on the alteration and MySQL version.

Do not assume every ALTER TABLE operation is instantaneous or non-blocking.

---

# 📥 17. DATA IMPORT AND INITIAL POPULATION

A database structure is not useful without data.

We need to populate it.

## 17.1 INSERT

```sql
INSERT INTO students
(student_id, student_name, branch)
VALUES
(101, 'Aman', 'CSE');
```

## 17.2 Multiple-row INSERT

```sql
INSERT INTO students
(student_id, student_name, branch)
VALUES
(102, 'Priya', 'ECE'),
(103, 'Rahul', 'IT'),
(104, 'Sneha', 'CSE');
```

## 17.3 INSERT using SELECT

```sql
INSERT INTO archived_students
(student_id, student_name)
SELECT student_id, student_name
FROM students
WHERE branch = 'CSE';
```

This copies selected data from one table into another.

## 17.4 CSV import using LOAD DATA

MySQL supports loading structured text files.

A simplified example:

```sql
LOAD DATA LOCAL INFILE '/path/to/students.csv'
INTO TABLE students
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
```

This is a template.

The exact file path, line endings, column order and security configuration must match your environment.

`LOCAL` means the client side supplies the file.

Client and server configuration may restrict this operation.

Do not enable broad file-import capabilities without understanding their security implications.

## 17.5 Import validation

After importing:

```sql
SELECT COUNT(*) FROM students;
```

Check duplicates:

```sql
SELECT student_id, COUNT(*)
FROM students
GROUP BY student_id
HAVING COUNT(*) > 1;
```

A primary key should prevent duplicate primary-key values.

Still, validation is important for imported business data and other candidate keys.

---

# 🔍 18. INFORMATION_SCHEMA — INSPECTING DATABASE STRUCTURES

MySQL provides metadata about databases and their objects.

One important source is `information_schema`.

Think of it as a catalogue that describes the database environment.

## 18.1 Display tables

```sql
SELECT
    TABLE_NAME,
    TABLE_TYPE,
    ENGINE
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'university';
```

## 18.2 Inspect columns

```sql
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'university';
```

## 18.3 Inspect constraints

```sql
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'university';
```

## 18.4 Inspect indexes

```sql
SHOW INDEX FROM students;
```

Or query metadata:

```sql
SELECT
    TABLE_NAME,
    INDEX_NAME,
    COLUMN_NAME,
    NON_UNIQUE
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = 'university';
```

## 18.5 Why is metadata inspection important?

Because engineers must be able to investigate existing databases.

You cannot always rely on old documentation.

The actual database structure is often the strongest source of truth.

---

# 🧪 19. COMPLETE PRACTICAL PROJECT — UNIVERSITY DATABASE IMPLEMENTATION

Now let's combine everything.

We will implement a relational university database.

## 19.1 Database architecture

```text
                  UNIVERSITY DATABASE
                          │
             ┌────────────┼────────────┐
             ▼            ▼            ▼
        DEPARTMENTS     TEACHERS     COURSES
             │                         │
             ▼                         │
          STUDENTS                     │
             │                         │
             └──────────┬──────────────┘
                        ▼
                  REGISTRATIONS
                        │
                        ▼
                     RESULTS
                        │
                        ▼
                    PAYMENTS
```

## 19.2 Create the database

```sql
CREATE DATABASE IF NOT EXISTS university
CHARACTER SET utf8mb4;

USE university;
```

## 19.3 Departments

```sql
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    department_code VARCHAR(10) NOT NULL UNIQUE
);
```

## 19.4 Teachers

```sql
CREATE TABLE teachers (
    teacher_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    teacher_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    CONSTRAINT fk_teacher_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);
```

## 19.5 Students

```sql
CREATE TABLE students (
    student_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    student_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    date_of_birth DATE,
    admission_year YEAR NOT NULL,
    department_id INT NOT NULL,
    status ENUM('active', 'inactive', 'graduated')
        NOT NULL DEFAULT 'active',

    CONSTRAINT fk_student_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);
```

## 19.6 Courses

```sql
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(120) NOT NULL,
    credits TINYINT UNSIGNED NOT NULL,
    department_id INT NOT NULL,

    CONSTRAINT chk_course_credits
    CHECK (credits BETWEEN 1 AND 10),

    CONSTRAINT fk_course_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);
```

## 19.7 Registrations

```sql
CREATE TABLE registrations (
    registration_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    registration_date DATE NOT NULL,

    CONSTRAINT uq_student_course_semester
    UNIQUE (student_id, course_id, semester),

    CONSTRAINT fk_registration_student
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),

    CONSTRAINT fk_registration_course
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);
```

## 19.8 Results

```sql
CREATE TABLE results (
    result_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    registration_id BIGINT NOT NULL UNIQUE,
    marks DECIMAL(5,2) NOT NULL,
    grade VARCHAR(5),

    CONSTRAINT chk_marks
    CHECK (marks BETWEEN 0 AND 100),

    CONSTRAINT fk_result_registration
    FOREIGN KEY (registration_id)
    REFERENCES registrations(registration_id)
);
```

## 19.9 Payments

```sql
CREATE TABLE payments (
    payment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    status ENUM('pending', 'paid', 'failed')
        NOT NULL DEFAULT 'pending',

    CONSTRAINT chk_payment_amount
    CHECK (amount >= 0),

    CONSTRAINT fk_payment_student
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);
```

## 19.10 Add indexes

```sql
CREATE INDEX idx_student_department
ON students(department_id);

CREATE INDEX idx_teacher_department
ON teachers(department_id);

CREATE INDEX idx_course_department
ON courses(department_id);

CREATE INDEX idx_registration_course
ON registrations(course_id);

CREATE INDEX idx_payment_student_date
ON payments(student_id, payment_date);
```

Some indexes may already be created automatically to support primary-key, UNIQUE or foreign-key requirements.

Inspect existing indexes before creating duplicates.

## 19.11 Insert departments

```sql
INSERT INTO departments
(department_name, department_code)
VALUES
('Computer Science', 'CSE'),
('Electronics', 'ECE'),
('Information Technology', 'IT');
```

## 19.12 Insert students

```sql
INSERT INTO students
(
    registration_number,
    student_name,
    email,
    date_of_birth,
    admission_year,
    department_id
)
VALUES
('CSE001', 'Aman', 'aman@example.com', '2006-05-12', 2024, 1),
('ECE001', 'Priya', 'priya@example.com', '2006-08-20', 2024, 2),
('IT001', 'Rahul', 'rahul@example.com', '2005-11-03', 2023, 3);
```

## 19.13 Insert courses

```sql
INSERT INTO courses
(course_code, course_name, credits, department_id)
VALUES
('CSE301', 'Database Management Systems', 4, 1),
('CSE302', 'Operating Systems', 4, 1),
('ECE301', 'Digital Electronics', 3, 2);
```

## 19.14 Insert registrations

```sql
INSERT INTO registrations
(student_id, course_id, semester, registration_date)
VALUES
(1, 1, 'SEMESTER_3', '2026-08-01'),
(1, 2, 'SEMESTER_3', '2026-08-01'),
(2, 3, 'SEMESTER_3', '2026-08-01');
```

The exact student and course IDs depend on the values generated in your database.

## 19.15 Verify relationships

```sql
SELECT
    s.student_name,
    d.department_name,
    c.course_name,
    r.semester
FROM registrations r
JOIN students s
    ON r.student_id = s.student_id
JOIN departments d
    ON s.department_id = d.department_id
JOIN courses c
    ON r.course_id = c.course_id;
```

This query demonstrates how relational tables work together.

---

# 🧪 20. DATA INTEGRITY TESTING

A database must not only store data.

It must protect the correctness of that data.

Let's deliberately test some rules.

## Test 01 — Duplicate primary key

Try inserting an existing student ID.

Expected result: primary-key violation.

## Test 02 — Duplicate unique email

Try inserting the same email twice.

Expected result: UNIQUE constraint violation.

## Test 03 — Invalid foreign key

Try inserting a student referencing a nonexistent department.

Expected result: foreign-key violation.

## Test 04 — Invalid marks

Try inserting marks greater than 100.

Expected result: CHECK constraint violation.

## Test 05 — Missing required field

Try inserting a student without a required name.

Expected result: NOT NULL violation.

## Test 06 — Duplicate course registration

Try registering the same student for the same course and semester twice.

Expected result: composite UNIQUE constraint violation.

### Testing philosophy

```text
           DEFINE DATA RULE
                  │
                  ▼
             IMPLEMENT RULE
                  │
                  ▼
             INSERT VALID DATA
                  │
                  ▼
             INSERT INVALID DATA
                  │
                  ▼
             OBSERVE RESPONSE
                  │
                  ▼
             VERIFY PROTECTION
```

A successful database engineer tests both accepted and rejected operations.

---

# 🚨 21. COMMON IMPLEMENTATION ERRORS

## Error 01 — Duplicate entry

Possible cause:

A primary key or unique value already exists.

Investigate the existing record before modifying the schema.

## Error 02 — Cannot add foreign-key constraint

Possible causes:

- Incompatible column types.
- Missing referenced index.
- Different storage engines.
- Existing orphan records.
- Incorrect table definition.
- Incompatible character-set or collation definitions for relevant string columns.

For InnoDB foreign keys, referenced and referencing columns must satisfy the engine's compatibility requirements.

## Error 03 — Cannot delete or update parent row

Possible cause:

Child records reference the parent.

Investigate foreign-key relationships before modifying parent data.

## Error 04 — Data too long

Possible cause:

The inserted value exceeds the permitted column length.

Review:

- Data type.
- Maximum length.
- Character set.
- Actual input.

Do not simply increase the column length without understanding the data requirements.

## Error 05 — Incorrect integer value

Possible cause:

An input value is incompatible with the selected numeric type or SQL mode.

Validate application inputs and choose appropriate column types.

## Error 06 — Duplicate column name

Possible cause:

A column already exists.

Inspect:

```sql
DESCRIBE students;
```

before running ALTER TABLE.

## Error 07 — Index already exists

Possible cause:

The index has already been created.

Inspect:

```sql
SHOW INDEX FROM students;
```

before adding another index.

---

# 🧠 22. ENGINEERING DESIGN DECISIONS

Creating a table is easy.

Choosing the correct table design is the real engineering work.

Consider these questions.

## Decision 01 — INT or BIGINT?

Ask:

- What is the expected maximum value?
- How long will the system operate?
- Is the identifier generated locally or externally?
- What are the storage and indexing implications?

## Decision 02 — CHAR or VARCHAR?

Ask:

- Are values fixed-length?
- Are values variable-length?
- What character set is used?
- How will the data be searched?

## Decision 03 — DECIMAL or DOUBLE?

Ask:

- Is exact decimal arithmetic required?
- Is approximation acceptable?
- Is the value financial or scientific?

## Decision 04 — ENUM or lookup table?

Ask:

- Is the allowed set stable?
- Will categories change frequently?
- Do categories require additional metadata?
- Are relationships needed?

## Decision 05 — Foreign key or application-only validation?

Ask:

- Must the database enforce the relationship?
- Is the storage engine compatible?
- What is the operational cost?
- Does the architecture require database-enforced integrity?

For ordinary relational application data, database-enforced foreign keys are often valuable.

## Decision 06 — Which index?

Ask:

- What queries run frequently?
- Which columns are filtered?
- Which columns are joined?
- Which columns are sorted?
- What is the write workload?
- Does an existing index already support the query?

Do not create indexes simply because a column looks important.

---

# 🎓 23. AKTU EXAMINATION PREPARATION

## Short-answer questions

1. Define a database.
2. What is a table?
3. Define a primary key.
4. Define a foreign key.
5. What is a UNIQUE constraint?
6. What is a CHECK constraint?
7. Define referential integrity.
8. What is an index?
9. Differentiate CHAR and VARCHAR.
10. What is the purpose of AUTO_INCREMENT?
11. Define database schema.
12. What is a composite primary key?

## Long-answer questions

1. Explain different MySQL data types with examples.
2. Explain primary and foreign keys with suitable SQL statements.
3. Explain different constraints used in MySQL.
4. Describe one-to-one, one-to-many and many-to-many relationships.
5. Explain different types of MySQL indexes.
6. Discuss character sets and collations.
7. Explain database schema modification using ALTER TABLE.
8. Design a relational database for a university management system.

## Practical examination questions

1. Create a student table with an appropriate primary key.
2. Create a department table and establish a foreign-key relationship.
3. Implement a many-to-many relationship.
4. Add a UNIQUE constraint.
5. Create a composite index.
6. Modify a table using ALTER TABLE.
7. Import records from a CSV file.
8. Write SQL to inspect table structure and constraints.

---

# 🧠 24. GATE-STYLE CONCEPTUAL QUESTIONS

### Question 1

Which constraint ensures that a column cannot contain NULL values?

A. UNIQUE  
B. NOT NULL  
C. DEFAULT  
D. INDEX

**Answer:** B — NOT NULL.

### Question 2

A student can register for multiple courses, and each course can have multiple students.

Which relationship is represented?

A. One-to-one  
B. One-to-many  
C. Many-to-many  
D. Recursive only

**Answer:** C — Many-to-many.

### Question 3

Which database structure is commonly used by InnoDB for ordinary indexes?

A. Stack  
B. Queue  
C. B+Tree  
D. Linked list only

**Answer:** C — B+Tree.

### Question 4

What is the main purpose of a foreign key?

A. Encrypt data.  
B. Enforce relationships between tables.  
C. Sort every query.  
D. Automatically generate IDs.

**Answer:** B.

### Question 5

Which statement about DECIMAL is correct?

A. It is an approximate floating-point type.  
B. It supports exact decimal representation within its defined precision and scale.  
C. It is only used for dates.  
D. It cannot store fractional values.

**Answer:** B.

### Question 6

Which statement is true about a composite primary key?

A. It must contain exactly one column.  
B. It can consist of multiple columns.  
C. It allows duplicate key combinations.  
D. It must always use AUTO_INCREMENT.

**Answer:** B.

---

# 🧩 25. KNOWLEDGE CHECK — EXPLAIN THE DATABASE LIKE AN ENGINEER

Answer these questions without looking at the lesson.

1. Why should a university database use multiple related tables?
2. What is the difference between a database and a table?
3. Why does a primary key need uniqueness?
4. Why is a foreign key important?
5. Why should monetary values normally use DECIMAL?
6. What is the difference between CHAR and VARCHAR?
7. Why can a UNIQUE column contain multiple NULL values in MySQL?
8. What happens when a referenced parent row is deleted?
9. Why can indexes make writes more expensive?
10. Why are character sets important for multilingual applications?
11. What is the difference between VIRTUAL and STORED generated columns?
12. Why is a junction table used for many-to-many relationships?

## Brain challenge

Design the database for an online learning platform.

It must contain:

- Users.
- Courses.
- Lessons.
- Enrolments.
- Assessments.
- Questions.
- Submissions.
- Results.

Identify:

1. Tables.
2. Primary keys.
3. Foreign keys.
4. Unique constraints.
5. Required fields.
6. Appropriate data types.
7. Important indexes.
8. Relationship cardinalities.

Try to draw the ER diagram before writing SQL.

---

# 🏆 26. MODULE 03 MASTERY CHECKLIST

## Database foundations

- [ ] I understand databases and schemas.
- [ ] I can create databases.
- [ ] I can select databases.
- [ ] I can inspect database metadata.
- [ ] I can modify database defaults.
- [ ] I understand destructive database operations.

## Table engineering

- [ ] I can create tables.
- [ ] I can modify tables.
- [ ] I can inspect table definitions.
- [ ] I can add and remove columns.
- [ ] I can rename tables.
- [ ] I understand table-engine selection.

## Data types

- [ ] I understand integer types.
- [ ] I understand DECIMAL.
- [ ] I understand FLOAT and DOUBLE.
- [ ] I understand CHAR and VARCHAR.
- [ ] I understand TEXT and BLOB.
- [ ] I understand temporal types.
- [ ] I understand ENUM and SET.
- [ ] I understand JSON.
- [ ] I understand spatial types.

## Keys and constraints

- [ ] I can implement primary keys.
- [ ] I can implement composite keys.
- [ ] I can implement AUTO_INCREMENT.
- [ ] I can implement UNIQUE.
- [ ] I can implement foreign keys.
- [ ] I can implement CHECK.
- [ ] I can implement NOT NULL.
- [ ] I can implement DEFAULT.
- [ ] I understand referential actions.

## Index engineering

- [ ] I can create indexes.
- [ ] I understand composite indexes.
- [ ] I understand unique indexes.
- [ ] I understand prefix indexes.
- [ ] I understand FULLTEXT indexes.
- [ ] I understand SPATIAL indexes.
- [ ] I understand functional indexes.
- [ ] I can inspect existing indexes.

## Data integrity

- [ ] I can insert valid records.
- [ ] I can identify duplicate data.
- [ ] I can test constraints.
- [ ] I can investigate foreign-key failures.
- [ ] I can inspect metadata.
- [ ] I can document schema changes.

## Final project

- [ ] I implemented the university database.
- [ ] I established relational relationships.
- [ ] I added constraints.
- [ ] I added suitable indexes.
- [ ] I populated sample records.
- [ ] I verified database integrity.
- [ ] I documented the schema.

---

# 🔗 27. KNOWLEDGE BRIDGE — MODULE 04

Look at what we have achieved.

```text
MODULE 01
MYSQL ENVIRONMENT READY
       │
       ▼
MODULE 02
SERVER AND SECURITY CONFIGURED
       │
       ▼
MODULE 03
DATABASE STRUCTURE IMPLEMENTED
       │
       ▼
MODULE 04
SQL OPERATIONS AND DATABASE LOGIC
```

We now have a database structure.

But a structure without meaningful operations is like a library with no way to issue or search for books. 📚

Next, we will learn how to work with that structure through SQL.

## NEXT MODULE

**Module 04 — SQL Implementation, Advanced Querying and Database Programming**

We will implement:

- DDL and DML.
- SELECT and filtering.
- Joins.
- Subqueries.
- CTEs.
- Window functions.
- Aggregation.
- JSON operations.
- Stored procedures.
- Stored functions.
- Triggers.
- Transactions.
- Query debugging.

---

# ❤️ FINAL MESSAGE — FROM TABLE CREATOR TO DATABASE ENGINEER

Bhai, aaj humne database ka skeleton build karna seekha. 😎

A table is not just a place to put values.

A well-designed table represents a real-world entity, protects its data through constraints and participates in relationships with other tables.

Remember these engineering principles:

1. **Choose data types according to meaning and range.** 🧠
2. **Use primary keys to identify records.** 🔑
3. **Use foreign keys to protect relationships.** 🔗
4. **Use constraints to protect data integrity.** 🛡️
5. **Use indexes according to actual workloads.** ⚡
6. **Use appropriate character sets for multilingual data.** 🌍
7. **Test invalid operations, not just successful ones.** 🧪

And one final warning:

Never add an index to every column just because somebody on the internet said indexes make databases faster. 😂

Indexes are useful engineering tools, not free magic. 🪄

**MYSQL L2 — MODULE 03: DATABASE, SCHEMA, TABLE AND DATA STRUCTURE IMPLEMENTATION.** 🚀
