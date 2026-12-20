# Module 05 — SQL Data Definition Language (DDL) and Schema Implementation 🏗️

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Phase:** A — Environment and Database Administration  
> **Module:** 05 of 36  
> **Previous Module:** 04 — Roles, Users, Privileges and Access Control  
> **Next Module:** 06 — PostgreSQL Data Types and Type Selection Engineering

---

# 🎯 1. Mission Briefing — Build the Actual Database

Imagine that you are developing a university management application. 🎓

You need to store:

- Student details.
- Teacher details.
- Courses.
- Subjects.
- Examination results.
- Attendance records.

Where will you store all this information?

Inside tables.

But a table is not just a random collection of columns.

A properly engineered table needs:

- A meaningful name.
- Correct column names.
- Appropriate data types.
- Primary keys.
- Foreign keys.
- Constraints.
- Default values.
- A clearly defined purpose.

This module teaches you how to create and manage those structures using SQL DDL.

## 1.1 What Will You Build?

By the end of this module, you will be able to:

1. Understand SQL language categories.
2. Create tables using `CREATE TABLE`.
3. Select appropriate data types.
4. Define primary keys.
5. Define foreign keys.
6. Apply UNIQUE, CHECK and NOT NULL constraints.
7. Configure DEFAULT values.
8. Modify tables using `ALTER TABLE`.
9. Rename database objects.
10. Delete objects safely.
11. Understand DROP versus TRUNCATE.
12. Implement a small relational database.

Our practical project will be a university management database.

---

# 🧠 2. First Understand SQL — The Language of Databases

SQL stands for:

**Structured Query Language.**

It is a language used to communicate with relational database systems.

Think of PostgreSQL as a highly organised digital warehouse.

SQL is the language through which you instruct that warehouse.

For example:

- Create a new storage section.
- Add a new table.
- Change the table structure.
- Insert records.
- Retrieve information.
- Delete records.

SQL provides commands for these operations.

## 2.1 SQL Language Categories

SQL commands are commonly grouped into several categories.

```text
                     SQL
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
      DDL            DML            DQL
   Structure         Data           Query
       |              |              |
       v              v              v
    CREATE          INSERT         SELECT
    ALTER           UPDATE
    DROP            DELETE

       +--------------+--------------+
       |                             |
       v                             v
      DCL                           TCL
   Permissions                  Transactions
       |                             |
       v                             v
    GRANT                         COMMIT
    REVOKE                        ROLLBACK
```

Let's understand them.

### A. DDL — Data Definition Language

DDL defines and modifies database structures.

Examples:

```sql
CREATE TABLE students (
    student_id INTEGER,
    student_name TEXT
);
```

```sql
ALTER TABLE students
ADD COLUMN email TEXT;
```

```sql
DROP TABLE students;
```

DDL is our main focus in this module.

### B. DML — Data Manipulation Language

DML modifies data stored inside database objects.

Examples:

```sql
INSERT INTO students
(student_id, student_name)
VALUES
(1, 'Aman');
```

```sql
UPDATE students
SET student_name = 'Aman Singh'
WHERE student_id = 1;
```

```sql
DELETE FROM students
WHERE student_id = 1;
```

### C. DQL — Data Query Language

DQL retrieves information.

The primary command is:

```sql
SELECT * FROM students;
```

Some academic classifications treat SELECT as part of DML.

For learning purposes, we will study it separately as DQL.

### D. DCL — Data Control Language

DCL controls database privileges.

Examples:

```sql
GRANT SELECT
ON TABLE students
TO reporting_app;
```

```sql
REVOKE SELECT
ON TABLE students
FROM reporting_app;
```

We explored this in Module 04.

### E. TCL — Transaction Control Language

TCL controls transactions.

Examples:

```sql
BEGIN;
```

```sql
COMMIT;
```

```sql
ROLLBACK;
```

We will explore transactions in depth in later modules.

---

# 🏗️ 3. What Exactly Is a Table?

A table is a database object that stores data in rows and columns.

Imagine an Excel spreadsheet.

```text
STUDENTS TABLE

+------------+----------------+----------+
| student_id | student_name   | semester |
+------------+----------------+----------+
| 1          | Aman Singh     | 3        |
| 2          | Riya Sharma    | 3        |
| 3          | Rahul Verma    | 4        |
+------------+----------------+----------+
```

Let's understand the structure.

## 3.1 Rows

A row represents one record.

For example:

```text
1 | Aman Singh | 3
```

This is one student's record.

## 3.2 Columns

A column represents one attribute of the entity.

For example:

- `student_id`.
- `student_name`.
- `semester`.

Each column has a defined data type.

## 3.3 Table Schema

The structure of the table is its schema in the general database-design sense.

For example:

```text
students
    |
    +-- student_id : INTEGER
    |
    +-- student_name : TEXT
    |
    +-- semester : INTEGER
```

Do not confuse a table's structure with a PostgreSQL schema.

In PostgreSQL, a schema is also a namespace that contains tables and other objects.

Context determines which meaning is intended.

---

# 🧩 4. CREATE TABLE — Your First DDL Command

The most important DDL command for table creation is:

```sql
CREATE TABLE
```

Basic syntax:

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    column3 datatype
);
```

Let's create our first table.

```sql
CREATE TABLE students (
    student_id INTEGER,
    student_name TEXT,
    semester INTEGER
);
```

This creates a table named `students` with three columns.

Inspect it using psql:

```text
\d students
```

You can also execute:

```sql
SELECT *
FROM students;
```

The query returns the table's current records.

If no records have been inserted, the result contains zero rows.

## 4.1 Schema-Qualified Table Creation

Remember Module 03?

We created a schema named `cse`.

Now create a table inside it:

```sql
CREATE TABLE cse.students (
    student_id INTEGER,
    student_name TEXT,
    semester INTEGER
);
```

Here:

- `cse` is the PostgreSQL schema.
- `students` is the table.

Its complete name is:

```text
cse.students
```

Use schema-qualified names in important application SQL to make object resolution explicit.

---

# 🧠 5. How to Design a Table Before Writing SQL

A common beginner mistake is immediately writing CREATE TABLE commands without planning.

Professional database engineers first understand the data requirements.

Let's design a student table.

## Step 1 — Identify the Entity

Our entity is:

```text
STUDENT
```

An entity is something about which we want to store information.

Other examples:

- Course.
- Teacher.
- Department.
- Examination.
- Product.
- Customer.

## Step 2 — Identify Attributes

A student may have:

```text
Student
   |
   +-- Student ID
   +-- Roll Number
   +-- Full Name
   +-- Email
   +-- Semester
   +-- Admission Date
```

These attributes become columns.

## Step 3 — Select Data Types

| Attribute | Suggested PostgreSQL type |
|---|---|
| Student ID | BIGINT |
| Roll Number | VARCHAR(20) |
| Full Name | TEXT |
| Email | VARCHAR(255) |
| Semester | INTEGER |
| Admission Date | DATE |

We will explore the PostgreSQL type system in detail in Module 06.

## Step 4 — Identify Rules

Ask:

- Can the student name be empty?
- Can two students have the same roll number?
- Can semester be negative?
- Can student ID be NULL?
- Should the admission date be automatically assigned?

These questions lead to constraints and defaults.

## Step 5 — Implement the Table

```sql
CREATE TABLE cse.students (
    student_id BIGINT,
    roll_number VARCHAR(20),
    full_name TEXT,
    email VARCHAR(255),
    semester INTEGER,
    admission_date DATE
);
```

This is our initial table.

We will improve it using constraints.

---

# 🔐 6. Constraints — Rules That Protect Your Data

Imagine a university database where:

- Two students have the same roll number.
- A student has a negative semester.
- A required student name is missing.
- A course references a student who does not exist.

Would that be acceptable?

No.

A database must protect its own data.

Constraints are rules enforced by PostgreSQL to prevent invalid data from being stored.

Think of constraints as security checkpoints at a building entrance. 🚧

```text
                NEW DATA
                   |
                   v
              CONSTRAINTS
                   |
        +----------+----------+
        |                     |
        v                     v
     VALID DATA           INVALID DATA
        |                     |
        v                     v
      ACCEPT                REJECT
```

PostgreSQL supports several important constraints.

- NOT NULL.
- UNIQUE.
- PRIMARY KEY.
- FOREIGN KEY.
- CHECK.
- EXCLUSION.

Let's study the main ones.

---

# 🚫 7. NOT NULL Constraint

Suppose every student must have a name.

A missing name should not be accepted.

We can enforce this using NOT NULL.

## 7.1 Syntax

```sql
column_name datatype NOT NULL
```

Example:

```sql
CREATE TABLE cse.students (
    student_id BIGINT,
    full_name TEXT NOT NULL
);
```

Now PostgreSQL rejects a row that attempts to insert NULL into `full_name`.

## 7.2 Why Is It Important?

Consider:

```text
student_id | full_name
-----------+-----------
1          | Aman
2          | NULL
3          | Riya
```

If full name is mandatory, the second record is invalid.

NOT NULL prevents that condition.

## 7.3 Important Difference: NULL vs Empty String

These are different:

```sql
NULL
```

```sql
''
```

NULL represents an unknown or absent value.

An empty string is a text value containing zero characters.

NOT NULL prevents NULL.

It does not automatically prevent empty strings.

If empty strings are also forbidden, add an appropriate CHECK constraint.

Example:

```sql
full_name TEXT NOT NULL
    CHECK (length(trim(full_name)) > 0)
```

This rejects an empty or whitespace-only name.

---

# 🏆 8. PRIMARY KEY Constraint

This is one of the most important concepts in relational databases.

Imagine a classroom with 60 students.

If two students have the same name, how do you identify the correct person?

Names are not reliable unique identifiers.

We need a unique identity.

A primary key provides that identity for a table.

## 8.1 Definition

A PRIMARY KEY uniquely identifies every row in a table.

It guarantees:

1. Uniqueness.
2. Non-null values.

A table can have only one primary-key constraint.

That primary key can consist of one column or multiple columns.

## 8.2 Single-Column Primary Key

```sql
CREATE TABLE cse.students (
    student_id BIGINT PRIMARY KEY,
    full_name TEXT NOT NULL
);
```

Here:

`student_id` uniquely identifies each student.

## 8.3 Composite Primary Key

Sometimes a single column is not sufficient.

Suppose we store student course registrations.

A student can register for multiple courses.

A course can have multiple students.

The combination of student and course identifies a registration.

```sql
CREATE TABLE learning.enrollments (
    student_id BIGINT,
    course_id BIGINT,
    enrollment_date DATE NOT NULL,

    PRIMARY KEY (student_id, course_id)
);
```

The composite primary key contains:

```text
(student_id, course_id)
```

This means:

- A student can register for different courses.
- A course can contain different students.
- The same student cannot register for the same course twice under this key.

## 8.4 Named Primary Key Constraint

You can explicitly name a constraint.

```sql
CREATE TABLE cse.students (
    student_id BIGINT,
    full_name TEXT NOT NULL,

    CONSTRAINT pk_students
        PRIMARY KEY (student_id)
);
```

This makes database errors and schema inspection easier to understand.

## 8.5 What Happens Internally?

PostgreSQL automatically creates a unique B-tree index to enforce a primary key.

This is important:

You do not need to create another ordinary index for the same primary-key columns just to enforce uniqueness.

The index also helps with lookup performance.

---

# 🔁 9. UNIQUE Constraint

A UNIQUE constraint ensures that duplicate values are not accepted under its uniqueness rules.

For example, email addresses should usually be unique.

```sql
CREATE TABLE cse.students (
    student_id BIGINT PRIMARY KEY,
    email VARCHAR(255) UNIQUE
);
```

Now two rows cannot have the same non-NULL email value.

## 9.1 Multiple UNIQUE Constraints

```sql
CREATE TABLE cse.students (
    student_id BIGINT PRIMARY KEY,
    roll_number VARCHAR(20) UNIQUE,
    email VARCHAR(255) UNIQUE
);
```

Both roll number and email are independently unique.

## 9.2 Composite UNIQUE Constraint

```sql
CREATE TABLE learning.enrollments (
    student_id BIGINT,
    course_id BIGINT,
    semester INTEGER,

    CONSTRAINT uq_student_course_semester
        UNIQUE (student_id, course_id, semester)
);
```

The combination must be unique.

## 9.3 UNIQUE vs PRIMARY KEY

| Feature | PRIMARY KEY | UNIQUE |
|---|---|---|
| Uniqueness | Yes | Yes |
| Allows NULL? | No | Yes, by default |
| Number per table | One | Multiple |
| Purpose | Main row identity | Additional uniqueness rules |
| Automatically creates unique index | Yes | Yes |

Important PostgreSQL detail:

By default, a UNIQUE constraint treats NULL values as distinct, allowing multiple NULLs.

PostgreSQL also supports:

```sql
UNIQUE NULLS NOT DISTINCT (email)
```

This makes NULL values compare as not distinct for that uniqueness constraint.

This feature is available in PostgreSQL 15 and later.

---

# 🔗 10. FOREIGN KEY Constraint

Now imagine that we have two tables:

```text
STUDENTS
---------
student_id
full_name

COURSES
-------
course_id
course_name

ENROLLMENTS
-----------
student_id
course_id
```

An enrollment should refer to an existing student and an existing course.

What happens if someone attempts to register a student who does not exist?

That should be rejected.

This is the purpose of a foreign key.

## 10.1 Definition

A FOREIGN KEY establishes a referential relationship between tables.

It ensures that referenced values exist in the referenced table, subject to the constraint's NULL and match rules.

## 10.2 Example

First, create the student table:

```sql
CREATE TABLE cse.students (
    student_id BIGINT PRIMARY KEY,
    full_name TEXT NOT NULL
);
```

Create the courses table:

```sql
CREATE TABLE academics.courses (
    course_id BIGINT PRIMARY KEY,
    course_name TEXT NOT NULL
);
```

Now create enrollments:

```sql
CREATE TABLE learning.enrollments (
    enrollment_id BIGINT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,

    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES cse.students(student_id),

    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id)
        REFERENCES academics.courses(course_id)
);
```

Notice the relationships.

```text
        CSE.STUDENTS
              |
              | student_id
              |
              v
      LEARNING.ENROLLMENTS
              ^
              |
              | course_id
              |
       ACADEMICS.COURSES
```

A valid enrollment must reference existing student and course records.

## 10.3 Important Foreign Key Rule

The referenced columns must be backed by an appropriate unique or primary-key constraint or qualifying unique index.

A foreign key does not automatically create an index on the referencing columns.

This is a common performance consideration.

For example:

```sql
CREATE INDEX idx_enrollments_student
ON learning.enrollments(student_id);
```

This can help queries and referential actions involving the student reference.

Whether the index is useful depends on the workload.

---

# 🔄 11. ON DELETE and ON UPDATE Actions

Now let's consider a real-world problem.

Suppose a student has multiple enrollments.

What should happen if the student is deleted?

Should the enrollment records remain?

Should deletion be blocked?

Should the child records also be deleted?

PostgreSQL provides foreign-key actions.

## 11.1 RESTRICT

Prevents the referenced row from being deleted or updated when referencing rows exist.

Example:

```sql
FOREIGN KEY (student_id)
REFERENCES cse.students(student_id)
ON DELETE RESTRICT
```

## 11.2 CASCADE

Propagates the referenced row's deletion or key update to referencing rows.

Example:

```sql
FOREIGN KEY (student_id)
REFERENCES cse.students(student_id)
ON DELETE CASCADE
```

If the referenced student is deleted, associated enrollment rows are also deleted.

Be careful.

CASCADE can remove more records than expected.

## 11.3 SET NULL

Sets the referencing foreign-key columns to NULL when the referenced row is deleted or updated.

```sql
FOREIGN KEY (student_id)
REFERENCES cse.students(student_id)
ON DELETE SET NULL
```

The referencing column must allow NULL.

## 11.4 SET DEFAULT

Sets the referencing column to its default value.

```sql
FOREIGN KEY (student_id)
REFERENCES cse.students(student_id)
ON DELETE SET DEFAULT
```

The resulting default must satisfy the foreign-key constraint.

## 11.5 NO ACTION

This is the default action.

It checks the referential constraint according to its timing.

For a non-deferrable constraint, it normally prevents the violating operation.

For a deferrable constraint, the check can be deferred.

## 11.6 Comparison

| Action | Behaviour |
|---|---|
| NO ACTION | Check referential integrity |
| RESTRICT | Prevent the operation when references exist |
| CASCADE | Propagate delete or update |
| SET NULL | Set referencing values to NULL |
| SET DEFAULT | Set referencing values to their defaults |

Use the action that matches the actual business rules.

Do not use CASCADE everywhere just because it makes test data cleanup easier.

---

# 📏 12. CHECK Constraint

Suppose semester values must be between 1 and 8.

This is invalid:

```text
semester = -5
```

This is also invalid:

```text
semester = 99
```

We can enforce the valid range with CHECK.

```sql
CREATE TABLE cse.students (
    student_id BIGINT PRIMARY KEY,
    full_name TEXT NOT NULL,
    semester INTEGER CHECK (semester BETWEEN 1 AND 8)
);
```

PostgreSQL evaluates the CHECK expression for each inserted or updated row.

The row is rejected when the expression evaluates to FALSE.

Important:

A CHECK constraint accepts TRUE or UNKNOWN.

Therefore, CHECK alone does not prevent NULL.

Use NOT NULL as well when a value is mandatory.

Example:

```sql
semester INTEGER NOT NULL
    CHECK (semester BETWEEN 1 AND 8)
```

## 12.1 Named CHECK Constraint

```sql
CREATE TABLE cse.students (
    student_id BIGINT PRIMARY KEY,
    full_name TEXT NOT NULL,
    age INTEGER NOT NULL,

    CONSTRAINT chk_student_age
        CHECK (age >= 16 AND age <= 100)
);
```

Now the age must satisfy the specified condition.

## 12.2 Multiple Conditions

```sql
CHECK (
    semester BETWEEN 1 AND 8
    AND age >= 16
)
```

You can combine logical conditions.

## 12.3 Important Limitation

CHECK constraints are designed to validate expressions based on the current row.

Do not use them as a replacement for foreign keys or cross-row integrity mechanisms.

For cross-row relationships, use appropriate constraints, unique indexes or other database mechanisms.

---

# ⚙️ 13. DEFAULT Constraint

Suppose every newly registered student should automatically receive the current admission date.

Instead of manually inserting the date each time, configure a default.

```sql
CREATE TABLE cse.students (
    student_id BIGINT PRIMARY KEY,
    full_name TEXT NOT NULL,
    admission_date DATE DEFAULT CURRENT_DATE
);
```

Now an INSERT statement that omits `admission_date` uses the default expression.

Example:

```sql
INSERT INTO cse.students (
    student_id,
    full_name
)
VALUES (
    1,
    'Aman Singh'
);
```

PostgreSQL automatically supplies the default date.

## 13.1 Default Values for Other Types

```sql
CREATE TABLE courses.courses (
    course_id BIGINT PRIMARY KEY,
    course_name TEXT NOT NULL,
    published BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
```

Now:

- `published` defaults to FALSE.
- `created_at` defaults to the current transaction timestamp.

## 13.2 DEFAULT Does Not Mean NOT NULL

Consider:

```sql
semester INTEGER DEFAULT 3
```

If you explicitly insert NULL:

```sql
INSERT INTO students (semester)
VALUES (NULL);
```

The default is not automatically substituted.

A default is generally applied when the column is omitted or the SQL DEFAULT keyword is used.

Use NOT NULL if NULL is forbidden.

---

# 🆔 14. AUTO-GENERATED IDENTIFIERS

Most application tables need unique identifiers.

Manually assigning IDs becomes inconvenient.

PostgreSQL provides identity columns.

## 14.1 GENERATED ALWAYS AS IDENTITY

```sql
CREATE TABLE cse.students (
    student_id BIGINT
        GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    full_name TEXT NOT NULL
);
```

PostgreSQL generates the identifier automatically.

Example:

```sql
INSERT INTO cse.students (full_name)
VALUES ('Aman Singh');
```

## 14.2 GENERATED BY DEFAULT AS IDENTITY

```sql
CREATE TABLE cse.students (
    student_id BIGINT
        GENERATED BY DEFAULT AS IDENTITY
        PRIMARY KEY,

    full_name TEXT NOT NULL
);
```

This also generates IDs automatically.

However, it permits explicit values to be supplied for the identity column.

## 14.3 Difference

| Identity mode | Explicit ID supplied |
|---|---|
| GENERATED ALWAYS | Normally rejected |
| GENERATED BY DEFAULT | Accepted |

For `GENERATED ALWAYS`, an explicit value can be supplied using the `OVERRIDING SYSTEM VALUE` clause.

Example:

```sql
INSERT INTO cse.students (
    student_id,
    full_name
)
OVERRIDING SYSTEM VALUE
VALUES (
    100,
    'Aman Singh'
);
```

Use explicit IDs only when the application or migration process genuinely requires them.

---

# 🧱 15. Complete CREATE TABLE Example

Now let's combine the concepts.

We will create a properly designed student table.

```sql
CREATE TABLE cse.students (
    student_id BIGINT
        GENERATED ALWAYS AS IDENTITY,

    roll_number VARCHAR(20) NOT NULL,

    full_name TEXT NOT NULL,

    email VARCHAR(255) NOT NULL,

    semester INTEGER NOT NULL,

    admission_date DATE NOT NULL
        DEFAULT CURRENT_DATE,

    is_active BOOLEAN NOT NULL
        DEFAULT TRUE,

    CONSTRAINT pk_students
        PRIMARY KEY (student_id),

    CONSTRAINT uq_students_roll_number
        UNIQUE (roll_number),

    CONSTRAINT uq_students_email
        UNIQUE (email),

    CONSTRAINT chk_students_semester
        CHECK (semester BETWEEN 1 AND 8)
);
```

Let's inspect the design.

| Column | Constraint | Purpose |
|---|---|---|
| student_id | PRIMARY KEY, IDENTITY | Unique generated identity |
| roll_number | NOT NULL, UNIQUE | Mandatory unique roll number |
| full_name | NOT NULL | Mandatory name |
| email | NOT NULL, UNIQUE | Mandatory unique email |
| semester | NOT NULL, CHECK | Valid semester |
| admission_date | NOT NULL, DEFAULT | Automatic admission date |
| is_active | NOT NULL, DEFAULT | Active by default |

This is a much stronger design than our original three-column table.

---

# 🛠️ 16. ALTER TABLE — Modify Existing Structures

Database requirements change.

Suppose our original table contains:

```sql
CREATE TABLE cse.students (
    student_id BIGINT PRIMARY KEY,
    full_name TEXT NOT NULL
);
```

Later, we discover that we also need:

- Email.
- Phone number.
- Semester.
- Admission date.

Should we delete the table and recreate it?

Usually not.

We can modify it using:

```sql
ALTER TABLE
```

## 16.1 Add a Column

```sql
ALTER TABLE cse.students
ADD COLUMN email VARCHAR(255);
```

## 16.2 Add Multiple Columns

```sql
ALTER TABLE cse.students
ADD COLUMN phone_number VARCHAR(20),
ADD COLUMN semester INTEGER,
ADD COLUMN admission_date DATE;
```

## 16.3 Rename a Column

```sql
ALTER TABLE cse.students
RENAME COLUMN full_name TO student_name;
```

## 16.4 Change a Column's Data Type

```sql
ALTER TABLE cse.students
ALTER COLUMN semester TYPE SMALLINT;
```

PostgreSQL may need to convert existing values.

Some type changes require additional conversion instructions or can fail if existing data cannot be converted.

## 16.5 Set NOT NULL

```sql
ALTER TABLE cse.students
ALTER COLUMN email SET NOT NULL;
```

This succeeds only if existing rows do not contain NULL in that column.

## 16.6 Remove NOT NULL

```sql
ALTER TABLE cse.students
ALTER COLUMN email DROP NOT NULL;
```

## 16.7 Set a Default

```sql
ALTER TABLE cse.students
ALTER COLUMN admission_date
SET DEFAULT CURRENT_DATE;
```

## 16.8 Remove a Default

```sql
ALTER TABLE cse.students
ALTER COLUMN admission_date
DROP DEFAULT;
```

## 16.9 Add a Constraint

```sql
ALTER TABLE cse.students
ADD CONSTRAINT chk_semester
CHECK (semester BETWEEN 1 AND 8);
```

Existing rows must satisfy the constraint unless you use an appropriate validation strategy.

## 16.10 Drop a Constraint

```sql
ALTER TABLE cse.students
DROP CONSTRAINT chk_semester;
```

## 16.11 Rename a Table

```sql
ALTER TABLE cse.students
RENAME TO student_records;
```

The table now belongs to the same schema but has a different name.

## 16.12 Move a Table to Another Schema

```sql
ALTER TABLE cse.student_records
SET SCHEMA academics;
```

This changes the table's schema association.

It does not create a second independent copy.

---

# 🧨 17. DROP TABLE — Remove a Table

Sometimes a table is no longer required.

Use:

```sql
DROP TABLE table_name;
```

Example:

```sql
DROP TABLE cse.old_students;
```

This removes the table structure and its data.

## 17.1 DROP TABLE IF EXISTS

```sql
DROP TABLE IF EXISTS cse.old_students;
```

This avoids an error if the table does not exist.

## 17.2 DROP TABLE RESTRICT

```sql
DROP TABLE cse.students RESTRICT;
```

This prevents dropping the table when dependent objects block the operation.

`RESTRICT` is the default behaviour.

## 17.3 DROP TABLE CASCADE

```sql
DROP TABLE cse.students CASCADE;
```

This removes dependent objects within the dependency scope of the operation.

For example, dependent views or foreign-key constraints may be removed.

Do not use CASCADE blindly.

Inspect dependencies before destructive DDL operations.

---

# ⚡ 18. TRUNCATE vs DELETE vs DROP

This is an important comparison for examinations and real engineering.

Imagine a table containing 10,000 student records.

You want to remove its contents.

There are different approaches.

## 18.1 DELETE

```sql
DELETE FROM cse.students;
```

DELETE removes rows.

You can also remove selected records:

```sql
DELETE FROM cse.students
WHERE semester = 8;
```

The table structure remains.

DELETE is transactional and can be rolled back before commit.

It also fires applicable DELETE triggers.

## 18.2 TRUNCATE

```sql
TRUNCATE TABLE cse.students;
```

TRUNCATE removes all rows from the table.

It does not scan and delete rows one by one in the same way as DELETE.

It is generally more efficient for removing all rows.

Important:

- TRUNCATE takes an ACCESS EXCLUSIVE lock.
- It can be rolled back within a PostgreSQL transaction.
- It does not fire ordinary row-level DELETE triggers.
- It fires applicable TRUNCATE triggers.
- Foreign-key dependencies may prevent the operation.
- `CASCADE` can extend truncation to referencing tables.

## 18.3 RESTART IDENTITY

```sql
TRUNCATE TABLE cse.students
RESTART IDENTITY;
```

This also restarts owned sequences.

By contrast:

```sql
TRUNCATE TABLE cse.students
CONTINUE IDENTITY;
```

Preserves their current sequence values.

## 18.4 DROP

```sql
DROP TABLE cse.students;
```

DROP removes the table itself.

Its structure and stored records are removed.

## 18.5 Complete Comparison

| Feature | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Removes selected rows | Yes | No | Removes entire object |
| Removes all rows | Yes | Yes | Yes, with table |
| Keeps table structure | Yes | Yes | No |
| WHERE condition | Yes | No | No |
| Transactional in PostgreSQL | Yes | Yes | Yes |
| Ordinary DELETE triggers | Yes | No | No |
| Can restart owned identity sequences | Not automatically | Yes, with RESTART IDENTITY | Table is removed |
| Main purpose | Remove rows | Empty table efficiently | Remove table object |

Remember:

**DELETE removes rows, TRUNCATE empties a table, DROP removes the table.**

---

# 🧠 19. DDL and Transactions in PostgreSQL

An important PostgreSQL capability is transactional DDL.

Many DDL operations can be executed inside a transaction.

Example:

```sql
BEGIN;

CREATE TABLE cse.test_students (
    student_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL
);

ROLLBACK;
```

The transaction is rolled back.

The table creation is undone.

This is useful for controlled schema changes.

However, not every PostgreSQL command can run inside a transaction block.

For example:

```sql
CREATE DATABASE example_db;
```

cannot run inside a transaction block.

`DROP DATABASE` also cannot run inside a transaction block.

Always check command-specific transaction restrictions.

---

# 🧪 20. Practical Engineering Lab — University Database

Now we will implement a small but coherent university database.

Our architecture:

```text
university_management
        |
        +-- students
        |      |
        |      +-- student_profiles
        |
        +-- academics
        |      |
        |      +-- courses
        |      +-- teachers
        |
        +-- examinations
               |
               +-- results
```

## Step 1 — Connect to the Database

```text
\c university_management
```

## Step 2 — Create Schemas

```sql
CREATE SCHEMA IF NOT EXISTS students;

CREATE SCHEMA IF NOT EXISTS academics;

CREATE SCHEMA IF NOT EXISTS examinations;
```

## Step 3 — Create Student Table

```sql
CREATE TABLE students.student_profiles (
    student_id BIGINT
        GENERATED ALWAYS AS IDENTITY,

    roll_number VARCHAR(20) NOT NULL,

    full_name TEXT NOT NULL,

    email VARCHAR(255) NOT NULL,

    semester INTEGER NOT NULL,

    admission_date DATE NOT NULL
        DEFAULT CURRENT_DATE,

    CONSTRAINT pk_student_profiles
        PRIMARY KEY (student_id),

    CONSTRAINT uq_student_roll_number
        UNIQUE (roll_number),

    CONSTRAINT uq_student_email
        UNIQUE (email),

    CONSTRAINT chk_student_semester
        CHECK (semester BETWEEN 1 AND 8)
);
```

## Step 4 — Create Teacher Table

```sql
CREATE TABLE academics.teachers (
    teacher_id BIGINT
        GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    teacher_name TEXT NOT NULL,

    email VARCHAR(255) NOT NULL UNIQUE
);
```

## Step 5 — Create Course Table

```sql
CREATE TABLE academics.courses (
    course_id BIGINT
        GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    course_code VARCHAR(20) NOT NULL UNIQUE,

    course_name TEXT NOT NULL,

    teacher_id BIGINT,

    credits INTEGER NOT NULL,

    CONSTRAINT chk_course_credits
        CHECK (credits BETWEEN 1 AND 10),

    CONSTRAINT fk_course_teacher
        FOREIGN KEY (teacher_id)
        REFERENCES academics.teachers(teacher_id)
        ON DELETE SET NULL
);
```

Notice that the teacher reference can be NULL.

If a teacher is deleted, the course record remains, but its teacher reference becomes NULL.

This is one possible business rule.

## Step 6 — Create Examination Results

```sql
CREATE TABLE examinations.results (
    result_id BIGINT
        GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    student_id BIGINT NOT NULL,

    course_id BIGINT NOT NULL,

    marks NUMERIC(5,2) NOT NULL,

    examination_date DATE NOT NULL,

    CONSTRAINT chk_result_marks
        CHECK (marks BETWEEN 0 AND 100),

    CONSTRAINT uq_student_course_result
        UNIQUE (student_id, course_id),

    CONSTRAINT fk_result_student
        FOREIGN KEY (student_id)
        REFERENCES students.student_profiles(student_id),

    CONSTRAINT fk_result_course
        FOREIGN KEY (course_id)
        REFERENCES academics.courses(course_id)
);
```

## Step 7 — Inspect All Tables

Inside psql:

```text
\dt students.*
```

```text
\dt academics.*
```

```text
\dt examinations.*
```

## Step 8 — Inspect a Specific Table

```text
\d students.student_profiles
```

## Step 9 — Inspect Constraints

```sql
SELECT
    conname,
    contype,
    conrelid::regclass AS table_name
FROM pg_constraint
WHERE connamespace IN (
    'students'::regnamespace,
    'academics'::regnamespace,
    'examinations'::regnamespace
)
ORDER BY table_name, conname;
```

Common constraint types include:

| Code | Meaning |
|---|---|
| `p` | Primary key |
| `f` | Foreign key |
| `u` | Unique |
| `c` | Check |
| `x` | Exclusion |

## Step 10 — Add Sample Data

Create a teacher:

```sql
INSERT INTO academics.teachers (
    teacher_name,
    email
)
VALUES (
    'Dr. Sharma',
    'sharma@example.com'
);
```

Create a student:

```sql
INSERT INTO students.student_profiles (
    roll_number,
    full_name,
    email,
    semester
)
VALUES (
    'CSE001',
    'Aman Singh',
    'aman@example.com',
    3
);
```

Create a course:

```sql
INSERT INTO academics.courses (
    course_code,
    course_name,
    teacher_id,
    credits
)
VALUES (
    'CS301',
    'Database Management Systems',
    1,
    4
);
```

Create a result:

```sql
INSERT INTO examinations.results (
    student_id,
    course_id,
    marks,
    examination_date
)
VALUES (
    1,
    1,
    87.50,
    CURRENT_DATE
);
```

The explicit identifiers above assume a fresh practice database where generated IDs begin at 1.

For repeatable scripts, retrieve generated IDs using `RETURNING` rather than assuming their values.

Example:

```sql
INSERT INTO academics.teachers (
    teacher_name,
    email
)
VALUES (
    'Dr. Verma',
    'verma@example.com'
)
RETURNING teacher_id;
```

---

# 🔍 21. Troubleshooting DDL Problems

Let's understand common errors.

## Problem 1 — Relation Already Exists

Example:

```text
ERROR: relation "students" already exists
```

Cause:

The table already exists in the target schema.

Inspect:

```text
\dt
```

You can use:

```sql
CREATE TABLE IF NOT EXISTS students.student_profiles (
    student_id BIGINT PRIMARY KEY
);
```

However, IF NOT EXISTS does not validate whether the existing table has your intended structure.

Inspect it.

## Problem 2 — Cannot Add NOT NULL

Example:

```text
ERROR: column contains null values
```

Cause:

Existing records contain NULL.

Possible approach:

1. Inspect existing rows.
2. Decide how missing values should be handled.
3. Backfill valid data.
4. Apply NOT NULL.

Example inspection:

```sql
SELECT *
FROM students.student_profiles
WHERE email IS NULL;
```

Do not invent placeholder values just to silence the error.

## Problem 3 — Foreign Key Violation

Example:

```text
ERROR: insert or update on table violates foreign key constraint
```

Cause:

The referenced record does not exist, or a referenced value is being changed or deleted in a way that violates referential integrity.

Inspect the parent table.

## Problem 4 — Unique Violation

Cause:

A duplicate value was inserted into a UNIQUE or PRIMARY KEY column combination.

Inspect existing records before inserting.

## Problem 5 — Check Constraint Violation

Cause:

The supplied data violates the CHECK expression.

For example:

```sql
INSERT INTO students.student_profiles (
    roll_number,
    full_name,
    email,
    semester
)
VALUES (
    'CSE009',
    'Rahul',
    'rahul@example.com',
    12
);
```

Our semester constraint allows only 1 through 8.

Therefore, the operation is rejected.

## Problem 6 — Cannot Drop Table

Cause:

Other database objects depend on the table.

Inspect dependencies before deciding whether to change or remove them.

Do not immediately use CASCADE.

## Problem 7 — Permission Denied

Cause:

The current role lacks the required privileges or ownership authority.

Inspect the role, schema and table privileges.

Refer to Module 04.

---

# 🏭 22. Industry Engineering — Schema Changes in Production

In a real company, database structures evolve.

Imagine a university application already has 100,000 student records.

Now the product team requests a new column:

```text
alternate_email
```

You could run:

```sql
ALTER TABLE students.student_profiles
ADD COLUMN alternate_email TEXT;
```

But production engineering requires additional questions.

- How large is the table?
- Will the operation acquire a significant lock?
- Will existing application queries remain compatible?
- Does the application expect the new column?
- Is a migration needed?
- How will rollback work?
- Does the new column need a default or constraint?
- Will the deployment require downtime?

DDL correctness is only one part of production safety.

## 22.1 Expand-and-Contract Migration Pattern

A useful deployment pattern is:

```text
OLD APPLICATION
       |
       v
ADD NEW DATABASE STRUCTURE
       |
       v
DEPLOY COMPATIBLE APPLICATION
       |
       v
BACKFILL EXISTING DATA
       |
       v
VERIFY NEW STRUCTURE
       |
       v
REMOVE OLD STRUCTURE LATER
```

For example:

1. Add a nullable column.
2. Deploy application code that can work with both old and new data.
3. Backfill existing rows in controlled batches.
4. Validate the data.
5. Add NOT NULL or other constraints when safe.
6. Remove obsolete structures in a later deployment.

This reduces the risk of a breaking database change.

The exact migration strategy depends on table size, locks, application behaviour and PostgreSQL version.

## 22.2 Why Migration Tools Matter

Professional applications rarely depend on manually remembering every SQL change.

They use migration systems such as:

- Alembic.
- Flyway.
- Liquibase.
- Django migrations.
- Rails migrations.

These tools track database structure changes across development, testing and production environments.

We will explore migration engineering in a later module.

---

# 🎓 23. AKTU and GATE Preparation

## Short Answer Questions

1. Define DDL.
2. Define a database table.
3. What is a primary key?
4. What is a foreign key?
5. What is a UNIQUE constraint?
6. What is a CHECK constraint?
7. What is the purpose of NOT NULL?
8. What is the purpose of DEFAULT?
9. Differentiate DROP and TRUNCATE.
10. What is a composite primary key?
11. What is referential integrity?
12. What is an identity column?

## Long Answer Questions

1. Explain the different categories of SQL commands.
2. Explain CREATE TABLE with syntax and example.
3. Explain different integrity constraints.
4. Explain primary key and foreign key with examples.
5. Explain ON DELETE actions.
6. Explain ALTER TABLE with examples.
7. Differentiate DELETE, TRUNCATE and DROP.
8. Explain composite primary keys.
9. Explain the purpose of database constraints.
10. Explain transactional DDL in PostgreSQL.

## Practical SQL Questions

**Q1.** Create a table named `students` with student ID, name, email and semester.

**Q2.** Add a primary key to the table.

**Q3.** Add a UNIQUE constraint on email.

**Q4.** Add a CHECK constraint that allows semester values from 1 to 8.

**Q5.** Create a courses table.

**Q6.** Create an enrollment table with foreign keys referencing students and courses.

**Q7.** Add a new column to the student table.

**Q8.** Change a column's data type.

**Q9.** Rename a table.

**Q10.** Explain the difference between DROP, DELETE and TRUNCATE.

---

# 🧩 24. Knowledge Mastery Quiz

### Q1. Which SQL category creates database structures?

**Answer:** DDL.

### Q2. Can a table have multiple primary-key constraints?

**Answer:** No. A table has one primary-key constraint, which can contain multiple columns.

### Q3. Does UNIQUE permit multiple NULL values in PostgreSQL by default?

**Answer:** Yes.

### Q4. Does CHECK prevent NULL values automatically?

**Answer:** No. CHECK accepts UNKNOWN, so use NOT NULL when required.

### Q5. Does a foreign key automatically create an index on the referencing columns?

**Answer:** No.

### Q6. Which constraint uniquely identifies rows?

**Answer:** PRIMARY KEY.

### Q7. Which command modifies an existing table?

**Answer:** ALTER TABLE.

### Q8. Which command removes all rows but retains the table structure?

**Answer:** TRUNCATE.

### Q9. Which command removes the table object?

**Answer:** DROP TABLE.

### Q10. What does ON DELETE CASCADE do?

**Answer:** It propagates deletion of a referenced row to its referencing rows.

---

# 🧪 25. Independent Engineering Challenge

Build a database for a small online learning platform.

## Challenge A — Design Entities

Create these entities:

- Users.
- Courses.
- Lessons.
- Enrollments.
- Submissions.
- Results.

## Challenge B — Define Attributes

Identify suitable columns for every table.

Do not start writing SQL until the attributes are planned.

## Challenge C — Select Data Types

Choose appropriate PostgreSQL data types.

Justify your decisions.

## Challenge D — Define Constraints

Implement:

- Primary keys.
- Foreign keys.
- Unique constraints.
- Not-null constraints.
- Check constraints.
- Default values.

## Challenge E — Relationship Design

Implement:

- One-to-many relationships.
- Many-to-many relationships.
- Appropriate referential actions.

## Challenge F — Table Modification

Add a new attribute to an existing table.

Rename one column.

Change one data type.

Add and remove a constraint.

## Challenge G — Destructive Operations

Create a disposable test table.

Test DELETE, TRUNCATE and DROP separately.

Observe their differences.

## Challenge H — Production Thinking

Write a short explanation of how you would safely introduce a new mandatory column into a table containing 100,000 records.

---

# 📊 26. Module 05 Mastery Rubric

| Competency | Evidence |
|---|---|
| SQL classification | Explain DDL, DML, DQL, DCL and TCL |
| Table creation | Create tables independently |
| Column design | Select suitable names and types |
| Primary keys | Implement single and composite keys |
| Unique constraints | Enforce uniqueness |
| Foreign keys | Implement referential integrity |
| Check constraints | Validate business rules |
| Defaults | Configure default expressions |
| Identity columns | Implement generated identifiers |
| ALTER TABLE | Modify existing structures |
| DROP and TRUNCATE | Understand destructive operations |
| Schema implementation | Build a coherent relational design |
| Migration thinking | Plan safe structural changes |

## Completion Criteria

You should be able to:

- Write CREATE TABLE independently.
- Design meaningful table structures.
- Select appropriate constraints.
- Build foreign-key relationships.
- Modify existing tables.
- Inspect table definitions.
- Understand destructive DDL.
- Explain PostgreSQL constraint behaviour.
- Implement the university database lab.
- Diagnose common DDL failures.

Reading alone does not count as mastery.

Execute the SQL and verify the database state.

---

# 🔗 27. Knowledge Bridge — Module 06

We now know how to create tables and enforce data rules.

But a deeper question remains.

**How do we choose the correct data type for each column?** 🤔

For example:

Should money be stored as FLOAT?

Should a phone number be stored as INTEGER?

Should timestamps use TIMESTAMP or TIMESTAMPTZ?

Should we use TEXT or VARCHAR?

What is the difference between JSON and JSONB?

Why does PostgreSQL provide arrays, ranges, UUIDs and many other specialised types?

These decisions affect correctness, storage, indexing and application behaviour.

## Next Module — Module 06: PostgreSQL Data Types and Type Selection Engineering

We will study:

1. Integer types.
2. Numeric and decimal types.
3. Floating-point types.
4. Character types.
5. Boolean.
6. Date and time.
7. TIMESTAMP vs TIMESTAMPTZ.
8. UUID.
9. JSON and JSONB.
10. Arrays.
11. Enumerated types.
12. Composite types.
13. Range types.
14. Network address types.
15. Binary data.
16. Type conversion and casting.
17. Practical data-type selection.
18. Storage and performance implications.

We will learn not only which types exist, but also why professional engineers choose one type over another.

---

# ❤️ 28. Final Engineering Lesson

Remember:

```text
DATABASE DESIGN
       |
       v
   TABLE DESIGN
       |
       v
 COLUMN DEFINITIONS
       |
       v
  DATA TYPE SELECTION
       |
       v
    CONSTRAINTS
       |
       v
 REFERENTIAL INTEGRITY
       |
       v
 RELIABLE DATA STRUCTURE
```

A weak database accepts almost anything.

A well-designed database protects itself against invalid data.

That is the difference between merely storing information and engineering a reliable data system. 🏗️

And one final warning: `DROP TABLE ... CASCADE` is not a cleaning spray. 😂

**Module 05 — SQL DDL and Schema Implementation: Design structures that protect data before problems enter the system.** 🚀
