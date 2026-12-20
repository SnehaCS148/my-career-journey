# SQLite L2 — Module 03 🧩
## Schema, Data Modelling, Constraints and Database Implementation 🏗️

> 🏛️ Subject: Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🎯 Tier: A — Deep Engineering  
> 🧠 Level: L2 — Implement  
> 📚 Module: 03 of 05  
> 🐍 Primary language: Python  
> 📝 Primary database language: SQL  
> 🏆 Mission: Design and implement a reliable relational database schema with appropriate data types, relationships, constraints, indexes and migration foundations.

---

# 1. Welcome to Database Engineering 🧠

Imagine you are building a university management system. 🎓

The university has:

- Students. 👨‍🎓
- Teachers. 👩‍🏫
- Departments. 🏛️
- Courses. 📚
- Examinations. 📝
- Results. 📊
- Enrolments. 📋

Now imagine storing everything in one giant table. 😵‍💫

```text
UNIVERSITY
------------------------------------------------
Student | Department | Teacher | Course | Result
------------------------------------------------
Aman    | CSE        | Rahul   | DBMS   | 85
Riya    | CSE        | Rahul   | DBMS   | 91
Dev     | IT         | Neha    | OS     | 78
------------------------------------------------
```

At first, it looks simple. 🤔

But what happens when:

- A teacher changes departments? 🔄
- A course gets renamed? 📝
- A student enrols in five courses? 📚
- A department has no students yet? 🏛️
- A student's result is updated? 📊

Our giant table becomes difficult to maintain. 🚨

This is why we need database modelling. 🧠

**Database modelling is the process of deciding how information should be represented, organised, connected and protected inside a database.** 🧩

---

# 2. The Database Schema — Blueprint of Your Database 📐

Before constructing a building, engineers prepare a blueprint. 🏗️

A database also needs a blueprint. 🗺️

That blueprint is called the database schema. 🧠

## 2.1 What Is a Database Schema? 🎯

A database schema describes the structure of a database, including its tables, columns, data types, constraints, relationships, indexes and other database objects. 🗄️

For example:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    email TEXT UNIQUE
);
```

This statement defines a table structure. 🧩

We have specified:

| Component | Meaning |
|---|---|
| `students` | Table name |
| `id` | Column name |
| `INTEGER` | Declared type |
| `PRIMARY KEY` | Key constraint |
| `name` | Another column |
| `NOT NULL` | Required-value constraint |
| `email` | Email column |
| `UNIQUE` | Uniqueness constraint |

Think of a schema as the architectural plan of a building. 🏠

The data represents the actual people and objects living inside that building. 👨‍👩‍👧‍👦

## 2.2 Schema vs Data

```text
             DATABASE
                 |
        +--------+--------+
        |                 |
        v                 v
      SCHEMA             DATA
        |                 |
        v                 v
  STRUCTURE          INFORMATION
        |                 |
        v                 v
  Tables             Aman
  Columns            Riya
  Constraints        Dev
  Relationships      Course records
  Indexes            Examination results
```

A schema describes how information is organised. 🧠

Data represents the actual stored information. 📦

---

# 3. Understand Tables, Rows and Columns 🧩

A relational database organises information using tables. 📊

Imagine an Excel spreadsheet. 📗

It has rows and columns. 🧠

A database table has a similar visual structure, but it additionally supports data types, constraints, relationships and transactional operations. 🔐

Example:

```text
STUDENTS TABLE
+----+-------+-----+------------------+
| id | name  | age | email            |
+----+-------+-----+------------------+
|  1 | Aman  |  20 | aman@example.com |
|  2 | Riya  |  19 | riya@example.com |
|  3 | Dev   |  21 | dev@example.com  |
+----+-------+-----+------------------+
```

## 3.1 Row

A row represents one record. 📝

For example:

```text
1 | Aman | 20 | aman@example.com
```

This represents one student. 👨‍🎓

## 3.2 Column

A column represents a particular attribute. 🧩

For example:

```text
name
```

The column stores the names of students. ✍️

## 3.3 Primary Key

A primary key uniquely identifies each record. 🔑

For example:

```text
id
```

Aman has ID 1, Riya has ID 2 and Dev has ID 3. 🧑‍🎓

The primary key provides an identity for each record. 🆔

## 3.4 Why Not Use Names as Primary Keys? 🤔

Imagine two students named Aman Singh. 😵‍💫

Their names are identical, but they are different students. 👥

Names can also change. 🔄

Therefore, we generally use a stable identifier instead of a person's name as the primary key. 🔑

---

# 4. Relational Database Design — Connect the Information 🔗

Now imagine a university with multiple departments. 🏛️

Each department contains many students. 👨‍🎓

How should we represent that relationship? 🤔

Let's visualise it. 👀

```text
          DEPARTMENTS
          +----------+
          | id       |
          | name     |
          +----------+
                |
                | ONE
                |
                | HAS MANY
                |
                v
           STUDENTS
          +----------+
          | id       |
          | name     |
          | dept_id  |
          +----------+
```

This is a one-to-many relationship. 🔗

One department can have many students. 👥

Each student belongs to one department in this particular model. 🧠

## 4.1 Implement the Relationship

Create the department table:

```sql
CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);
```

Create the student table:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER,

    FOREIGN KEY (department_id)
        REFERENCES departments(id)
);
```

The `department_id` column references the department's primary key. 🔗

This is a foreign key. 🧠

## 4.2 Insert Related Data

First, insert a department:

```sql
INSERT INTO departments (name)
VALUES ('Computer Science');
```

Then insert a student:

```sql
INSERT INTO students (name, department_id)
VALUES ('Aman', 1);
```

Now the student record references department ID 1. 🔗

## 4.3 What Happens If the Department Does Not Exist? 🚨

Try:

```sql
INSERT INTO students (name, department_id)
VALUES ('Riya', 999);
```

If foreign-key enforcement is enabled, SQLite rejects the operation because department 999 does not exist. 🔐

Remember:

```sql
PRAGMA foreign_keys = ON;
```

This must be enabled on the relevant connection. ⚠️

---

# 5. SQLite Data Types — How Should We Store Information? 🔢

Now we reach one of SQLite's most interesting characteristics. 😎

In some database systems, declared column types strongly determine which values can be stored. 🔐

SQLite uses a flexible type system based on storage classes and type affinity. 🧠

Let's understand this carefully. 🔬

## 5.1 SQLite Storage Classes

SQLite has five fundamental storage classes. 📦

| Storage class | What it represents | Example |
|---|---|---|
| NULL | Missing or unknown value | `NULL` |
| INTEGER | Integer value | `25` |
| REAL | Floating-point number | `25.75` |
| TEXT | Textual information | `'Aman'` |
| BLOB | Binary information | Binary data |

Visualise them as five different containers. 🧺

```text
             SQLITE VALUE STORAGE
                       |
       +---------------+---------------+
       |       |       |       |       |
       v       v       v       v       v
      NULL  INTEGER   REAL    TEXT    BLOB
       |       |       |       |       |
       v       v       v       v       v
     Empty    25     25.75   "Aman"  Binary
```

These are the fundamental storage classes used by SQLite. 🧠

## 5.2 INTEGER

INTEGER represents signed integer values. 🔢

Example:

```sql
CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    quantity INTEGER
);
```

Insert:

```sql
INSERT INTO products (quantity)
VALUES (100);
```

## 5.3 REAL

REAL represents floating-point values. 📊

Example:

```sql
CREATE TABLE measurements (
    id INTEGER PRIMARY KEY,
    temperature REAL
);
```

Insert:

```sql
INSERT INTO measurements (temperature)
VALUES (36.75);
```

Floating-point numbers can introduce representation and precision issues. ⚠️

They are not ideal for exact monetary calculations. 💰

## 5.4 TEXT

TEXT stores textual information. 📝

Example:

```sql
CREATE TABLE users (
    username TEXT
);
```

Insert:

```sql
INSERT INTO users (username)
VALUES ('Aman');
```

## 5.5 BLOB

BLOB represents binary data. 📦

It can store information such as:

- Binary files. 📁
- Images. 🖼️
- Encoded binary content. 🔢
- Other application-specific binary information. 🧩

Example:

```sql
CREATE TABLE attachments (
    id INTEGER PRIMARY KEY,
    file_content BLOB
);
```

For large files, storing them outside SQLite and keeping references in the database may be a better design. ⚖️

---

# 6. Type Affinity — SQLite's Flexible Type Behaviour 🧠

Now let's understand type affinity. 😎

Imagine a container labelled INTEGER. 📦

You expect integer values to go inside it. 🔢

But SQLite's ordinary non-STRICT tables are more flexible than that. 🧠

A declared column type influences how SQLite handles values, but it does not always enforce one rigid storage type. ⚙️

This behaviour is called type affinity. 🔬

## 6.1 The Five Affinities

SQLite has five type affinities:

1. INTEGER. 🔢
2. TEXT. 📝
3. BLOB. 📦
4. REAL. 📊
5. NUMERIC. 🧮

## 6.2 Declared Type vs Storage Class

Consider:

```sql
CREATE TABLE demo (
    value INTEGER
);
```

Insert:

```sql
INSERT INTO demo (value)
VALUES ('123');
```

SQLite can convert the text `'123'` into an INTEGER value because it is a well-formed integer representation and the column has INTEGER affinity. 🔄

Now inspect:

```sql
SELECT value, typeof(value)
FROM demo;
```

You will typically see:

```text
123 | integer
```

But consider:

```sql
INSERT INTO demo (value)
VALUES ('hello');
```

The text cannot be converted into an integer. 🧠

In an ordinary non-STRICT table, SQLite can store it as TEXT. 📝

Inspect:

```sql
SELECT value, typeof(value)
FROM demo;
```

This demonstrates the difference between declared type and actual storage class. 🔍

## 6.3 Affinity Rules

SQLite determines affinity using rules based on the declared type name. 🧠

| Declared type example | Affinity |
|---|---|
| `INT` | INTEGER |
| `INTEGER` | INTEGER |
| `BIGINT` | INTEGER |
| `VARCHAR(255)` | TEXT |
| `CHAR(50)` | TEXT |
| `TEXT` | TEXT |
| `BLOB` | BLOB |
| `REAL` | REAL |
| `DOUBLE` | REAL |
| `FLOAT` | REAL |
| `NUMERIC` | NUMERIC |
| `BOOLEAN` | NUMERIC |
| `DATE` | NUMERIC |

A few unusual examples reveal why understanding the actual rules matters. 🤓

- `FLOATING POINT` receives INTEGER affinity because its declared name contains `INT` at the end of `POINT`. 🔍
- `STRING` receives NUMERIC affinity because it does not match the TEXT-affinity rules. 🧠

Do not guess affinity merely from what a type name sounds like. ⚠️

## 6.4 Experiment With typeof()

Execute:

```sql
CREATE TABLE affinity_lab (
    a INTEGER,
    b TEXT,
    c REAL,
    d NUMERIC,
    e BLOB
);
```

Insert:

```sql
INSERT INTO affinity_lab
VALUES (
    '123',
    123,
    '12.5',
    '500',
    'hello'
);
```

Inspect:

```sql
SELECT
    typeof(a),
    typeof(b),
    typeof(c),
    typeof(d),
    typeof(e)
FROM affinity_lab;
```

Observe the actual storage classes. 🔬

This is how engineers investigate database behaviour instead of relying on assumptions. 🧠

---

# 7. STRICT Tables — When You Need Stronger Type Enforcement 🔐

SQLite introduced STRICT tables in version 3.37.0. 📌

STRICT tables provide more rigid type enforcement than ordinary SQLite tables. 🧠

Example:

```sql
CREATE TABLE strict_students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER
) STRICT;
```

Now SQLite enforces stricter rules about the stored types. 🔐

For example, inserting arbitrary non-numeric text into the integer `age` column will fail rather than being accepted as TEXT. 🚨

## 7.1 Supported STRICT Types

STRICT tables accept a restricted set of declared types:

- INT. 🔢
- INTEGER. 🔢
- REAL. 📊
- TEXT. 📝
- BLOB. 📦
- ANY. 🧩

`ANY` has special behaviour in STRICT tables and can preserve the input storage class rather than applying ordinary affinity conversions. 🧠

## 7.2 Ordinary vs STRICT Tables

| Feature | Ordinary table | STRICT table |
|---|---|---|
| Flexible type behaviour | Yes | More restricted |
| Arbitrary declared type names | Yes | No |
| Stronger type enforcement | No | Yes |
| Storage classes | Same five classes | Same five classes |
| Version requirement | General SQLite support | SQLite 3.37.0+ |

STRICT tables are useful when stronger type guarantees are desirable. 🔐

But they do not replace all other constraints or application validation. ⚠️

---

# 8. Choosing the Correct Data Representation 🎯

Professional database design is not about selecting random data types. 😎

It is about selecting a representation that preserves meaning and supports the required operations. 🧠

## 8.1 Boolean Values ☑️

SQLite does not have a separate Boolean storage class. ⚠️

A common convention is:

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    is_active INTEGER NOT NULL DEFAULT 1
        CHECK (is_active IN (0, 1))
);
```

Here:

- `0` represents false. ❌
- `1` represents true. ✅

The CHECK constraint prevents other integer values. 🔐

## 8.2 Dates and Times 🕒

SQLite does not have a dedicated DATE or DATETIME storage class. ⚠️

Common representations include:

| Representation | Example |
|---|---|
| TEXT | `2026-12-20 14:30:00` |
| INTEGER | Unix timestamp |
| REAL | Julian day number |

Example:

```sql
CREATE TABLE events (
    id INTEGER PRIMARY KEY,
    created_at TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO events (created_at)
VALUES ('2026-12-20 14:30:00');
```

SQLite also provides date and time functions. 🕒

Example:

```sql
SELECT datetime('now');
```

### Important engineering decision ⚠️

Choose a consistent timezone policy. 🌍

For applications distributed across multiple devices, UTC timestamps are generally a useful standard. 🧠

A local display timezone should be handled separately from the stored timestamp policy. 🕒

## 8.3 Monetary Values 💰

Imagine a banking application stores:

```text
₹199.99
```

Should we use REAL? 🤔

Floating-point representation can introduce precision problems. ⚠️

A common strategy is to store the smallest currency unit as an integer. 🔢

For example:

```text
₹199.99 = 19999 paise
```

Schema:

```sql
CREATE TABLE payments (
    id INTEGER PRIMARY KEY,
    amount_paise INTEGER NOT NULL
);
```

Insert:

```sql
INSERT INTO payments (amount_paise)
VALUES (19999);
```

This avoids many binary floating-point representation problems for fixed-scale currency values. 🔐

However, you must also define currency, rounding, range and overflow rules. 🧠

## 8.4 UUID Representation 🆔

A UUID can be represented as TEXT or BLOB. 📦

TEXT example:

```text
550e8400-e29b-41d4-a716-446655440000
```

BLOB representation can use its 16-byte binary form. 🔢

The choice depends on readability, storage, indexing and interoperability requirements. ⚖️

## 8.5 JSON Representation 📦

SQLite supports JSON functionality in modern releases, subject to the runtime build and feature availability. 🧠

Example:

```sql
CREATE TABLE app_events (
    id INTEGER PRIMARY KEY,
    payload TEXT NOT NULL
);
```

Example data:

```sql
INSERT INTO app_events (payload)
VALUES ('{"type":"login","status":"success"}');
```

Query:

```sql
SELECT json_extract(payload, '$.type')
FROM app_events;
```

Verify JSON functionality on the actual runtime before depending on it. 🔍

---

# 9. Constraints — Your Database's Security Guards 🔐

Imagine a university allows students to register. 🎓

Should it accept:

- A student without a name? 🤔
- Two students with the same unique registration ID? 🤔
- A student linked to a nonexistent department? 🤔

No. 🚨

The database should protect its own integrity. 🛡️

That is the purpose of constraints. 🧠

A constraint is a rule that restricts which database states or operations are valid. 🔐

## 9.1 PRIMARY KEY — Identity Guard 🔑

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

The primary key uniquely identifies a record. 🆔

For ordinary rowid tables, `INTEGER PRIMARY KEY` is special because it aliases the rowid. 🧠

It is not equivalent to declaring `INT PRIMARY KEY`. ⚠️

## 9.2 NOT NULL — Required-Value Guard 🚫

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

The name cannot be NULL. 🔐

However, an empty string is not the same as NULL. ⚠️

For example:

```sql
INSERT INTO students (name)
VALUES ('');
```

This is not rejected by NOT NULL alone. 🚨

If empty strings must also be prohibited, use additional validation. 🧠

## 9.3 UNIQUE — Duplicate Guard 🔒

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    email TEXT UNIQUE
);
```

SQLite prevents duplicate non-NULL email values. 🔐

Important: SQLite UNIQUE constraints generally allow multiple NULL values because NULL values are not considered equal for uniqueness checking. ⚠️

## 9.4 CHECK — Business Rule Guard 🧠

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    age INTEGER CHECK (age >= 16)
);
```

This prevents values below 16. 🔐

Another example:

```sql
CREATE TABLE accounts (
    id INTEGER PRIMARY KEY,
    balance_paise INTEGER NOT NULL
        CHECK (balance_paise >= 0)
);
```

The database protects the balance from becoming negative. 🛡️

## 9.5 DEFAULT — Automatic Value Guard 📌

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    is_active INTEGER NOT NULL DEFAULT 1
);
```

If the application omits `is_active` during insertion, SQLite uses the default value. ⚙️

Example:

```sql
INSERT INTO users (id)
VALUES (1);
```

The resulting row has `is_active = 1`. ✅

## 9.6 FOREIGN KEY — Relationship Guard 🔗

```sql
CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER,

    FOREIGN KEY (department_id)
        REFERENCES departments(id)
);
```

The foreign key protects the relationship between students and departments. 🔐

---

# 10. Referential Actions — What Happens When Parent Data Changes? 🔄

Imagine a department contains many students. 🏛️

Now the department is deleted. 😵‍💫

What should happen to the students? 🤔

There are different possible policies. 🧠

SQLite supports referential actions such as:

- NO ACTION. ⚖️
- RESTRICT. 🚫
- SET NULL. 🫧
- SET DEFAULT. 📌
- CASCADE. 🌊

## 10.1 ON DELETE CASCADE

```sql
CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE CASCADE
);
```

If a department is deleted, related student records are automatically deleted. 🌊

This is useful only when deleting those child records is genuinely the correct business rule. ⚠️

## 10.2 ON DELETE SET NULL

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER,

    FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE SET NULL
);
```

When the parent department is deleted, the student's department reference becomes NULL. 🫧

The column must permit NULL for this design to work. ⚠️

## 10.3 ON DELETE RESTRICT

```sql
FOREIGN KEY (department_id)
REFERENCES departments(id)
ON DELETE RESTRICT
```

This prevents deletion of a parent record while referencing child records exist. 🚫

## 10.4 Choose Actions Carefully

| Action | Behaviour |
|---|---|
| CASCADE | Propagates deletion or update |
| SET NULL | Clears the child reference |
| SET DEFAULT | Applies the child column default |
| RESTRICT | Rejects restricted parent changes |
| NO ACTION | Checks the constraint according to its timing rules |

A database designer must select actions according to business requirements. 🧠

Do not add CASCADE everywhere just because it looks convenient. 😂

---

# 11. Composite Keys — When One Column Is Not Enough 🔑

Imagine students enrol in courses. 🎓

A student can enrol in multiple courses. 📚

A course can contain multiple students. 👥

We need an enrolment table. 🧩

```text
STUDENTS                 COURSES
+----------+             +----------+
| id       |             | id       |
| name     |             | title    |
+----------+             +----------+
      |                       |
      +-----------+-----------+
                  |
                  v
             ENROLMENTS
             +-------------+
             | student_id  |
             | course_id   |
             | enrolled_at |
             +-------------+
```

A student's ID alone is not enough to identify a particular enrolment. 🧠

A course ID alone is also insufficient. 🤔

Together, the student ID and course ID can identify a particular student-course relationship. 🔗

Implement:

```sql
CREATE TABLE enrolments (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrolled_at TEXT NOT NULL,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(id),

    FOREIGN KEY (course_id)
        REFERENCES courses(id)
);
```

This is a composite primary key. 🔑

It combines multiple columns to identify a record. 🧠

---

# 12. Indexing — Build Fast Routes Through Your Data 🌳

Imagine a library with 100,000 books. 📚

You want to find one book. 🔍

Would you inspect every book one by one? 😵‍💫

Or would you use a catalogue? 📖

An index is like a database catalogue that helps SQLite locate records efficiently. 🧠

## 12.1 What Is an Index? 🎯

An index is a database structure that can help SQLite locate rows without scanning every row in the table. 🌳

Example table:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL
);
```

Suppose you frequently search by email:

```sql
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

We can create:

```sql
CREATE INDEX idx_students_email
ON students(email);
```

SQLite can now consider this index when planning the query. 🔍

## 12.2 What Happens Without an Index? 🤔

A table scan may inspect many records. 🔎

```text
ROW 1
  |
  v
CHECK EMAIL
  |
  v
ROW 2
  |
  v
CHECK EMAIL
  |
  v
ROW 3
  |
  v
CHECK EMAIL
```

This can become expensive as the table grows. 📈

## 12.3 What Happens With an Index? 🌳

Conceptually:

```text
             INDEX
               |
       +-------+-------+
       |       |       |
       v       v       v
     EMAIL   EMAIL   EMAIL
       |       |       |
       v       v       v
     ROW 8   ROW 42  ROW 91
```

The index provides a more efficient route to matching records. 🚀

This is a conceptual illustration, not the exact internal layout of a SQLite B-tree page. 📌

## 12.4 Index Costs ⚖️

Indexes are not free. ⚠️

They consume:

- Storage space. 📦
- Write-maintenance work. ⚙️
- Memory and cache resources. 🧠

If you create too many indexes, INSERT, UPDATE and DELETE operations may become more expensive. 🚨

**Professional rule:** Create indexes to support actual query patterns, not merely because a column exists. 🎯

---

# 13. Types of Indexes in SQLite 🌳

SQLite supports several useful index designs. 🧠

## 13.1 Single-Column Index

```sql
CREATE INDEX idx_students_name
ON students(name);
```

This index covers one column. 🎯

## 13.2 Composite Index

```sql
CREATE INDEX idx_students_department_name
ON students(department_id, name);
```

This index covers multiple columns. 🔗

Column order matters. ⚠️

For example, the index may be especially useful for queries filtering by `department_id`, or by both `department_id` and `name`. 🔍

It is not automatically equally useful for every query that mentions `name` alone. 🧠

## 13.3 Unique Index

```sql
CREATE UNIQUE INDEX idx_students_email
ON students(email);
```

This index enforces uniqueness and can also support lookups. 🔐

## 13.4 Partial Index

A partial index includes only rows satisfying a condition. 🎯

```sql
CREATE INDEX idx_active_users
ON users(username)
WHERE is_active = 1;
```

This can reduce index size when the query workload frequently targets the selected subset. 📦

## 13.5 Expression Index

An expression index indexes the result of an expression. 🧮

```sql
CREATE INDEX idx_users_lower_email
ON users(lower(email));
```

A matching query might be:

```sql
SELECT *
FROM users
WHERE lower(email) = lower(?);
```

The query expression should match the indexed expression in a way the SQLite planner can recognise. 🔍

## 13.6 Covering Index

A covering index contains all the columns needed by a particular query. 📦

Example:

```sql
CREATE INDEX idx_students_department_name
ON students(department_id, name);
```

Query:

```sql
SELECT name
FROM students
WHERE department_id = 1;
```

SQLite may be able to satisfy this query directly from the index without looking up the corresponding table record. 🚀

Whether it does so depends on the actual query plan. 🔬

---

# 14. Query Planner — How Does SQLite Choose an Execution Strategy? 🧠

Suppose you execute:

```sql
SELECT *
FROM students
WHERE department_id = 1;
```

SQLite must decide how to retrieve the matching records. 🔍

Should it scan the entire table? 🤔

Should it use an index? 🌳

Should it use another available strategy? 🧠

The query planner evaluates possible access strategies and selects one according to its planning logic and available information. ⚙️

Inspect it:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE department_id = 1;
```

The output can reveal whether SQLite uses a table scan or an index-based search. 🔬

Example output may resemble:

```text
SEARCH students USING INDEX idx_students_department
```

Exact output varies by SQLite version and query details. 📌

## 14.1 SCAN vs SEARCH

| Plan term | General interpretation |
|---|---|
| SCAN | Iterates through a table or index |
| SEARCH | Uses a more selective access strategy |

A SCAN is not automatically bad. ⚠️

A table with ten rows may be faster to scan than to access through an index. 🧠

A SEARCH is not automatically fast either. 🚨

Actual performance depends on data distribution, query complexity, indexes, statistics and other factors. 📊

---

# 15. WITHOUT ROWID Tables 🔑

SQLite ordinary rowid tables use an internal rowid to identify rows. 🧠

An `INTEGER PRIMARY KEY` column in an ordinary rowid table aliases that rowid. 🔑

However, SQLite also supports `WITHOUT ROWID` tables. ⚙️

Example:

```sql
CREATE TABLE enrolments (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,

    PRIMARY KEY (student_id, course_id)
) WITHOUT ROWID;
```

Here, the table is organised around its declared primary key rather than a separate rowid table structure. 🌳

This can be useful for certain tables with composite primary keys. 🎯

But it is not automatically faster in every situation. ⚖️

Use it when the table's key design and workload justify it. 🧠

---

# 16. Generated Columns — Let the Database Calculate Derived Values 🧮

Imagine a product table contains:

- Quantity. 📦
- Unit price. 💰
- Total price. 🧮

Should the application manually calculate the total every time? 🤔

SQLite supports generated columns. ⚙️

Example:

```sql
CREATE TABLE order_items (
    id INTEGER PRIMARY KEY,
    quantity INTEGER NOT NULL,
    unit_price_paise INTEGER NOT NULL,

    total_paise INTEGER
        GENERATED ALWAYS AS (
            quantity * unit_price_paise
        ) STORED
);
```

Insert:

```sql
INSERT INTO order_items (
    quantity,
    unit_price_paise
)
VALUES (3, 5000);
```

The generated total is:

```text
15000 paise
```

The database calculates the generated column from its expression. 🧠

SQLite supports both VIRTUAL and STORED generated columns. 📌

- VIRTUAL values are calculated when read. 🔄
- STORED values are calculated when written and stored in the database. 📦

Generated columns were introduced in SQLite 3.31.0. 📌

---

# 17. Views — Save a Query as a Reusable Database Object 👀

Imagine you frequently need a list of students with their department names. 🎓

Instead of rewriting the join every time, you can define a view. 🧠

```sql
CREATE VIEW student_department_view AS
SELECT
    students.id,
    students.name,
    departments.name AS department_name
FROM students
LEFT JOIN departments
    ON students.department_id = departments.id;
```

Now query:

```sql
SELECT *
FROM student_department_view;
```

A view is a named query that can be queried like a table. 👀

An ordinary SQLite view does not store a separate materialised result set. ⚠️

It provides a reusable logical interface to the underlying query. 🧠

---

# 18. Triggers — Automatic Database Reactions 🤖

Imagine a student record changes. 🎓

You want to record that change in an audit table. 📝

A trigger can execute automatically in response to a specified database event. ⚙️

Example:

```sql
CREATE TABLE student_audit (
    id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    old_name TEXT,
    new_name TEXT,
    changed_at TEXT NOT NULL
);
```

Create the trigger:

```sql
CREATE TRIGGER student_name_update_audit
AFTER UPDATE OF name ON students
FOR EACH ROW
BEGIN
    INSERT INTO student_audit (
        student_id,
        old_name,
        new_name,
        changed_at
    )
    VALUES (
        OLD.id,
        OLD.name,
        NEW.name,
        datetime('now')
    );
END;
```

Now update:

```sql
UPDATE students
SET name = 'Aman Singh'
WHERE id = 1;
```

The trigger records the old and new names. 🧾

## 18.1 OLD and NEW

SQLite triggers provide special references to row values. 🧠

- `OLD` represents the previous row values where applicable. ⏮️
- `NEW` represents the new row values where applicable. ⏭️

Their availability depends on the trigger event. 🔍

For example, an INSERT trigger has NEW values, while a DELETE trigger has OLD values. 🧩

---

# 19. FTS5 — Full-Text Search 🔎

Imagine a notes application containing 100,000 notes. 📝

A user searches for:

```text
database concurrency
```

Searching every character in every note can become expensive. 😵‍💫

SQLite offers FTS5, a full-text search virtual-table module, when available in the SQLite build. 🔍

Example:

```sql
CREATE VIRTUAL TABLE notes_search
USING fts5(title, content);
```

Insert:

```sql
INSERT INTO notes_search (title, content)
VALUES (
    'Database Engineering',
    'Learn transactions and concurrency control'
);
```

Search:

```sql
SELECT *
FROM notes_search
WHERE notes_search MATCH 'concurrency';
```

FTS5 is designed for efficient full-text search. 🚀

It is not the same as a general-purpose relational index. ⚠️

Check availability on your actual SQLite runtime. 🔍

---

# 20. R-Tree — Spatial Indexing 🗺️

Imagine a map application containing thousands of geographic locations. 🌍

You want to find all locations inside a particular rectangular area. 📍

A normal table scan may be inefficient for large spatial workloads. 🧠

SQLite provides an R-Tree virtual-table module for spatial indexing when available. 🗺️

Example:

```sql
CREATE VIRTUAL TABLE locations
USING rtree(
    id,
    min_x,
    max_x,
    min_y,
    max_y
);
```

Insert a rectangular bounding region:

```sql
INSERT INTO locations
VALUES (1, 10.0, 12.0, 20.0, 22.0);
```

A spatial query can search for overlapping bounding regions. 🔍

R-Tree is useful for spatial candidate selection, but precise geometry calculations may still need additional logic. 🧠

---

# 21. Database Normalisation — Avoid Unnecessary Duplication 🧠

Let's revisit a fundamental database-design concept. 📚

Imagine storing department names directly inside every student record. 🎓

```text
STUDENTS
---------------------------------
id | name | department
---------------------------------
1  | Aman | Computer Science
2  | Riya | Computer Science
3  | Dev  | Information Technology
```

What happens if the department name changes? 🤔

You may need to update many rows. 😵‍💫

This can create an update anomaly. 🚨

A more structured design separates departments:

```text
DEPARTMENTS
------------------------------
id | name
------------------------------
1  | Computer Science
2  | Information Technology


STUDENTS
------------------------------
id | name | department_id
------------------------------
1  | Aman | 1
2  | Riya | 1
3  | Dev  | 2
```

Now department information has one authoritative record. 🎯

## 21.1 Why Normalisation Matters

Normalisation helps reduce:

- Unnecessary duplication. 📦
- Update anomalies. 🔄
- Insertion anomalies. ➕
- Deletion anomalies. ❌

But remember: normalisation is a design technique, not an instruction to split every possible value into a separate table. ⚖️

Good database design balances integrity, clarity and workload requirements. 🧠

---

# 22. Schema Evolution — Databases Change With Applications 🔄

Imagine your application originally stores:

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL
);
```

Later, the product team asks for email support. 📧

You need to modify the schema. 🔄

This process is called schema evolution. 🧠

## 22.1 ALTER TABLE

SQLite supports several ALTER TABLE operations, with the exact capabilities depending on the SQLite version. 📌

For example:

```sql
ALTER TABLE users
ADD COLUMN email TEXT;
```

Now the table has an additional column. 🆕

## 22.2 Why Schema Changes Need Migrations

Imagine your application has thousands of existing users. 👥

You cannot simply delete the database and create a new one. 😭

You need to preserve existing data while updating its structure. 🔐

That is why applications use database migrations. 🧠

A migration is a controlled, versioned change to database structure or data. 🔄

## 22.3 Track the Schema Version

SQLite provides:

```sql
PRAGMA user_version;
```

You can use it to store an application-managed schema version number. 🔖

Set:

```sql
PRAGMA user_version = 1;
```

Read:

```sql
PRAGMA user_version;
```

The application can inspect this value and decide which migration needs to run. 🧠

The pragma does not automatically execute migrations. ⚠️

Your application must implement that logic. 🛠️

---

# 23. Build a Real University Database 🎓

Now we combine everything. 😎

We will create a small but properly structured university database. 🏛️

## 23.1 Database Requirements

Our system must store:

- Departments. 🏛️
- Students. 👨‍🎓
- Courses. 📚
- Enrolments. 📝
- Student audit records. 🧾

## 23.2 Relationship Diagram

```text
                 DEPARTMENTS
                +------------+
                | id         |
                | name       |
                +------------+
                      |
                      | 1
                      |
                      | N
                      v
                  STUDENTS
                +------------+
                | id         |
                | name       |
                | email      |
                | dept_id    |
                +------------+
                      |
                      | 1
                      |
                      | N
                      v
                 ENROLMENTS
                +------------+
                | student_id |
                | course_id  |
                | enrolled_at|
                +------------+
                      ^
                      |
                      | N
                      |
                      | 1
                  COURSES
                +------------+
                | id         |
                | title      |
                | credits    |
                +------------+
```

The enrolments table connects students and courses through a many-to-many relationship. 🔗

## 23.3 Complete Schema

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    age INTEGER CHECK (age >= 16),
    department_id INTEGER,

    FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE SET NULL
);

CREATE TABLE courses (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    credits INTEGER NOT NULL
        CHECK (credits BETWEEN 1 AND 10)
);

CREATE TABLE enrolments (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrolled_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(id)
        ON DELETE CASCADE,

    FOREIGN KEY (course_id)
        REFERENCES courses(id)
        ON DELETE CASCADE
);

CREATE TABLE student_audit (
    id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    old_name TEXT,
    new_name TEXT,
    changed_at TEXT NOT NULL
);
```

## 23.4 Insert Sample Data

```sql
INSERT INTO departments (name)
VALUES
    ('Computer Science'),
    ('Information Technology'),
    ('Electronics');

INSERT INTO students (
    name,
    email,
    age,
    department_id
)
VALUES
    ('Aman', 'aman@example.com', 20, 1),
    ('Riya', 'riya@example.com', 19, 1),
    ('Dev', 'dev@example.com', 21, 2);

INSERT INTO courses (title, credits)
VALUES
    ('Database Management Systems', 4),
    ('Operating Systems', 4),
    ('Computer Networks', 3);

INSERT INTO enrolments (
    student_id,
    course_id
)
VALUES
    (1, 1),
    (1, 2),
    (2, 1),
    (3, 3);
```

## 23.5 Create Indexes

```sql
CREATE INDEX idx_students_department
ON students(department_id);

CREATE INDEX idx_enrolments_course
ON enrolments(course_id);
```

The composite primary key on enrolments already creates an index structure useful for its primary-key access pattern. 🧠

The additional course index helps queries that start with `course_id`. 🔍

## 23.6 Create a View

```sql
CREATE VIEW student_course_view AS
SELECT
    students.name AS student_name,
    courses.title AS course_title,
    enrolments.enrolled_at
FROM enrolments
JOIN students
    ON students.id = enrolments.student_id
JOIN courses
    ON courses.id = enrolments.course_id;
```

Query:

```sql
SELECT *
FROM student_course_view;
```

## 23.7 Verify the Database

```sql
PRAGMA integrity_check;
```

Then:

```sql
PRAGMA foreign_key_check;
```

Inspect the schema:

```sql
.schema
```

You have now implemented a relational database with multiple connected entities. 🥳

---

# 24. Python Schema Implementation 🐍

Now let's implement the same idea programmatically. 🔌

Create:

```text
create_university_schema.py
```

```python
import sqlite3
from pathlib import Path

DATABASE_PATH = Path("data/university.db")


SCHEMA = """
CREATE TABLE IF NOT EXISTS departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    age INTEGER CHECK (age >= 16),
    department_id INTEGER,

    FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS courses (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    credits INTEGER NOT NULL
        CHECK (credits BETWEEN 1 AND 10)
);

CREATE TABLE IF NOT EXISTS enrolments (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    enrolled_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(id)
        ON DELETE CASCADE,

    FOREIGN KEY (course_id)
        REFERENCES courses(id)
        ON DELETE CASCADE
);
"""


def create_schema():
    DATABASE_PATH.parent.mkdir(
        parents=True,
        exist_ok=True
    )

    connection = sqlite3.connect(DATABASE_PATH)

    try:
        connection.execute(
            "PRAGMA foreign_keys = ON"
        )

        connection.executescript(SCHEMA)

        connection.commit()

        print("University schema created successfully.")

    except sqlite3.Error as error:
        connection.rollback()
        print("Schema creation failed:", error)
        raise

    finally:
        connection.close()


if __name__ == "__main__":
    create_schema()
```

Run:

```bash
python create_university_schema.py
```

**Important implementation note:** `executescript()` has transaction-control behaviour that differs from executing individual statements. 🧠

In Python's legacy transaction-control mode, it can commit a pending transaction before executing the script. ⚠️

For production migrations, define explicit transaction boundaries and verify the behaviour of your Python version and transaction-control configuration. 🔐

---

# 25. Database Design Review — Think Like a Professional Engineer 🔬

Before accepting a schema, ask these questions. 🧠

| Question | Why it matters |
|---|---|
| Does every entity have a clear identity? | Prevents ambiguous records |
| Are relationships correctly represented? | Protects data relationships |
| Are columns appropriately typed? | Improves correctness |
| Are mandatory values protected? | Prevents missing required data |
| Are duplicates controlled? | Maintains uniqueness |
| Are business rules enforced? | Protects integrity |
| Are indexes based on actual queries? | Avoids unnecessary overhead |
| Can the schema evolve safely? | Supports application growth |
| Are deletion rules intentional? | Prevents accidental data loss |
| Can the schema be tested? | Supports reliable implementation |

This is the kind of review you should perform before shipping database-backed software. 🚀

---

# 26. Practical Laboratory — Your Engineering Assignments 🧪

Create:

```text
sqlite-labs/
└── module-03/
    ├── schema/
    ├── scripts/
    ├── experiments/
    ├── reports/
    └── README.md
```

## Lab 01 — Relational Schema Implementation 🧩

Create:

- Departments table. 🏛️
- Students table. 👨‍🎓
- Courses table. 📚
- Enrolments table. 📝

Demonstrate all required relationships. 🔗

## Lab 02 — Constraint Testing 🔐

Test:

- Duplicate primary key. 🚫
- Duplicate unique value. 🚫
- Missing required value. 🚫
- Invalid foreign key. 🚫
- Invalid CHECK value. 🚫
- Valid records. ✅

Record which operations succeed and which fail. 📊

## Lab 03 — Type Affinity Investigation 🔬

Create columns using:

- INTEGER. 🔢
- TEXT. 📝
- REAL. 📊
- NUMERIC. 🧮
- BLOB. 📦

Insert values of different representations and inspect them using `typeof()`. 🔍

## Lab 04 — Index Engineering 🌳

Create:

- Single-column index. 🎯
- Composite index. 🔗
- Unique index. 🔐
- Partial index. 🧩
- Expression index. 🧮

Use `EXPLAIN QUERY PLAN` to inspect selected queries. 🔬

Do not assume the index will always be used; test with suitable data and realistic query patterns. 📊

## Lab 05 — Schema Evolution 🔄

Create an initial schema. 🧩

Then add:

1. An email column. 📧
2. A new status column. ⚙️
3. A new index. 🌳
4. A migration version update. 🔖

Verify that existing records are preserved. 🔐

---

# 27. Industry Case Study — DHritii Data Modelling 🧠

Imagine DHritii Companion OS stores learning progress locally. 🎓

A learner may have:

- Courses. 📚
- Lessons. 📖
- Progress records. 📊
- Completed exercises. 🏆
- Bookmarks. 🔖

A poorly designed database may duplicate course information in every progress record. 😵‍💫

A better design separates entities and connects them through keys. 🔗

## Proposed Conceptual Schema

```text
              COURSES
                 |
                 | 1:N
                 |
                 v
              LESSONS
                 |
                 | 1:N
                 |
                 v
          LEARNING_PROGRESS
                 ^
                 |
                 | N:1
                 |
               USERS
```

This is a simplified proposed model. 🧠

A real DHritii implementation would require additional decisions around identity, local ownership, synchronisation, privacy and multi-device consistency. 🔐

### Example Engineering Decisions

| Requirement | Possible database design |
|---|---|
| Unique user identity | Primary key |
| Unique course slug | UNIQUE constraint |
| Lesson belongs to course | Foreign key |
| Progress percentage | CHECK constraint |
| Completion timestamp | Consistent timestamp representation |
| Frequent course lookup | Appropriate index |
| Learning activity history | Separate activity table |

The database should protect important invariants even when application code contains bugs. 🛡️

---

# 28. Common Database Design Mistakes 🚨

| Mistake | Why it causes problems | Better approach |
|---|---|---|
| One giant table | Duplication and anomalies | Separate related entities |
| No primary keys | Ambiguous record identity | Define stable keys |
| No foreign keys | Invalid relationships | Enforce referential integrity |
| Wrong type representation | Incorrect or inconsistent data | Select storage representations deliberately |
| Too many indexes | Increased write and storage costs | Index based on query workload |
| CASCADE everywhere | Accidental data deletion | Choose deletion policy carefully |
| Storing money as REAL | Floating-point precision issues | Use integer minor units where appropriate |
| Assuming UNIQUE rejects multiple NULLs | Incorrect assumptions about NULL | Understand SQLite uniqueness semantics |
| Assuming STRICT fixes everything | Other constraints and business rules remain necessary | Combine type and integrity validation |
| Uncontrolled schema changes | Application compatibility problems | Use versioned migrations |

---

# 29. AKTU and GATE Preparation 🎓

## Short-answer questions 📝

1. Define database schema. 🧩
2. Differentiate rows and columns. 📊
3. What is a primary key? 🔑
4. Define foreign key. 🔗
5. What is type affinity in SQLite? 🧠
6. List SQLite storage classes. 📦
7. What is a STRICT table? 🔐
8. Define UNIQUE constraint. 🧩
9. What is a composite primary key? 🔑
10. Define database index. 🌳
11. What is a trigger? 🤖
12. What is a view? 👀

## Long-answer questions 📚

1. Explain relational schema design with an appropriate example. 🏗️
2. Discuss SQLite storage classes and type affinity. 🔬
3. Explain primary, foreign, unique and check constraints. 🔐
4. Explain different types of indexes in SQLite. 🌳
5. Discuss schema evolution and database migrations. 🔄
6. Explain database normalisation with examples. 🧠

## GATE-oriented concepts 🎯

Focus on:

- Functional dependencies. 🧩
- Candidate keys and primary keys. 🔑
- Normalisation. 📚
- Referential integrity. 🔗
- Relational algebra. 🧠
- Index structures. 🌳
- Query processing. 🔍

---

# 30. Module 03 Mastery Checklist 🏆

| Competency | Required evidence |
|---|---|
| Schema design | Working relational schema |
| Relationships | Correct foreign-key relationships |
| Storage classes | `typeof()` experiments |
| Type affinity | Demonstrated affinity conversions |
| STRICT tables | Working STRICT table experiment |
| Constraints | Successful integrity tests |
| Referential actions | CASCADE / RESTRICT / SET NULL experiments |
| Composite keys | Working many-to-many implementation |
| Indexes | Created and inspected indexes |
| Query plans | EXPLAIN QUERY PLAN evidence |
| Advanced objects | Views and triggers |
| Virtual tables | FTS5 or R-Tree experiment where available |
| Schema evolution | Versioned migration exercise |
| Application integration | Python schema creation script |

**Mastery condition:** You must be able to design a relational schema from requirements, implement it, test its constraints and explain why you selected each structure. 🧠

---

# 31. Knowledge Bridge — What Comes Next? 🌉

We now have a properly designed database schema. 🧩

We know how to create tables, enforce relationships, choose representations, build indexes and manage schema evolution. 🏗️

But the database is still waiting for an application to use it. 🤔

How will users register? 👤

How will applications retrieve records? 🔍

How will we execute multiple related operations safely? 🔐

How will our Python services communicate with SQLite? 🐍

That is the next engineering challenge. 🚀

## NEXT — MODULE 04 💻

**SQLite SQL Programming, Advanced Querying and Application Integration** 🔌

We will implement CRUD, advanced SQL, transactions, Python application architecture, repository patterns and local-first application workflows. 🧠

---

# FINAL MESSAGE ❤️

Today you learned that database design is not simply creating tables and adding columns. 🧠

It is the engineering process of deciding what information exists, how that information relates, which states are valid and how the database protects those rules. 🔐

A good database schema makes correct operations easier and incorrect operations harder. 🛡️

That is what professional database engineering is about. 😎

**SQLite L2 — Module 03: COMPLETE AS LEARNING MATERIAL.** 🏆

**Practical mastery: Pending your laboratory execution and verification.** 🧪
