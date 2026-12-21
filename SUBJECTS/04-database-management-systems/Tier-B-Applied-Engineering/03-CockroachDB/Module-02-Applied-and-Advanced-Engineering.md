# 🪳 CockroachDB — Module 02
# Applied & Advanced Engineering

> From writing SQL queries to engineering efficient, distributed, transactional applications.

<p align="center">
  <img src="https://img.shields.io/badge/Module-02-6933FF?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Level-Intermediate%20%E2%86%92%20Advanced-success?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Focus-Applied%20Engineering-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Database-CockroachDB-orange?style=for-the-badge" />
</p>

---

# ❤️ MODULE 02 — OUR ENGINEERING MISSION

In Module 01, we learned:

- What CockroachDB is.
- How its architecture works.
- How SQL requests travel through the database.
- What ranges and replicas are.
- How Raft and consensus work.
- How distributed transactions operate.
- What MVCC and transaction isolation mean.

Now imagine you've built a college management application.

It works perfectly with 100 students.

Then the college grows.

Suddenly:

- 50,000 students are registered.
- Thousands of queries execute simultaneously.
- Some queries take several seconds.
- Certain database nodes become overloaded.
- Students update their profiles simultaneously.
- Your application receives transaction retry errors.
- Your tables need new columns without interrupting the application.
- You want to deploy application servers in different regions.

Now what?

You cannot solve every problem by adding another `SELECT` statement. 😭

You need database engineering.

## What We Will Build

By the end of this module, you will understand and implement:

1. Advanced relational schema design.
2. Primary and secondary index engineering.
3. Composite, covering, partial, expression, and inverted indexes.
4. Query optimization and execution plans.
5. Distributed joins and aggregation.
6. Advanced SQL queries.
7. JSONB data modelling.
8. Schema migrations and online schema changes.
9. Application integration using Python.
10. Connection pooling and transaction retry handling.
11. Distributed key design and hotspot mitigation.
12. Query performance engineering.
13. Data locality and multi-region SQL.
14. Changefeeds and event-driven integration.
15. A complete distributed college management application.

**Nothing in this syllabus is intended to be a two-line definition. We will explain the engineering behind it.**

---

# 🗺️ COMPLETE MODULE 02 SYLLABUS

| Chapter | Topic | Engineering Outcome |
|---|---|---|
| 01 | Advanced Relational Data Modelling | Design scalable relational schemas |
| 02 | Index Engineering | Build efficient indexes for real workloads |
| 03 | Query Optimization & EXPLAIN | Understand and improve SQL execution plans |
| 04 | Advanced SQL & Distributed Query Execution | Write efficient, complex SQL |
| 05 | JSONB & Flexible Data Modelling | Combine relational and semi-structured data |
| 06 | Schema Evolution & Online Migrations | Change database structures safely |
| 07 | Application Integration with Python | Build real application connections |
| 08 | Connection Management & Transaction Engineering | Handle retries, contention, and concurrency |
| 09 | Distributed Key Design & Hotspot Engineering | Design efficient distributed data access |
| 10 | Query Performance & Workload Engineering | Measure and improve database performance |
| 11 | Multi-Region SQL & Data Locality | Understand geographic data placement |
| 12 | Changefeeds & Event-Driven Integration | Stream database changes to external systems |
| 13 | Integrated Engineering Project | Build a complete application using CockroachDB |

---

# 📘 CHAPTER 01 — ADVANCED RELATIONAL DATA MODELLING

## 1.1 What Is Data Modelling?

Let's start with a simple question.

Suppose we're building a college management application.

We need to store:

- Students.
- Teachers.
- Courses.
- Enrollments.
- Attendance.
- Examination results.
- Payments.

How should we organize this information?

Should we put everything into one table?

Something like:

| Student | Teacher | Course | Attendance | Marks |
|---|---|---|---|---|
| Aman | Sharma | DBMS | 90% | 88 |
| Rahul | Verma | OS | 85% | 91 |
| Priya | Sharma | DBMS | 95% | 93 |

Looks simple, right?

But imagine 100,000 students and hundreds of courses.

Now the same teacher's name may appear thousands of times.

If the teacher changes their name, we may need to update thousands of records.

If one update is missed, the database contains inconsistent information.

This is why we need proper data modelling.

**Data modelling is the process of deciding how information should be structured, related, constrained, and stored in a database.**

It involves identifying:

1. Entities.
2. Attributes.
3. Relationships.
4. Constraints.
5. Keys.
6. Data types.
7. Access patterns.

Let's understand each.

### Entity

An entity represents something about which the application stores information.

Examples:

- Student.
- Teacher.
- Course.
- Department.

In a relational database, an entity is commonly represented by a table.

### Attribute

An attribute describes a property of an entity.

For a student:

```text
Student
   |
   +---- student_id
   |
   +---- name
   |
   +---- email
   |
   +---- branch
```

These attributes become columns.

### Relationship

A relationship describes how entities are associated.

Example:

```text
STUDENT ---- ENROLLS IN ---- COURSE
```

One student can enroll in multiple courses.

One course can contain multiple students.

This is a many-to-many relationship.

### Constraint

A constraint is a database-enforced rule that restricts invalid data.

Example:

```sql
CHECK (marks >= 0 AND marks <= 100)
```

A student's marks cannot be below zero or above 100 under this rule.

---

## 1.2 What Is Database Normalization?

Normalization is the process of organizing relational data to reduce unnecessary duplication and avoid certain data anomalies.

An anomaly is an undesirable problem caused by how data is structured.

There are three particularly important anomalies.

### Insertion Anomaly

Suppose we store student and course information in one table.

What if a new course is created but no student has enrolled yet?

We may be unable to store the course without inserting meaningless student information.

This is an insertion anomaly.

### Update Anomaly

Suppose the same teacher's name appears in 500 records.

The teacher changes their name.

We must update every occurrence.

If one is missed, inconsistent information remains.

This is an update anomaly.

### Deletion Anomaly

Suppose a course has only one enrolled student.

If we delete that student's enrollment and the course information exists only in the same row, we may accidentally lose the course information too.

This is a deletion anomaly.

Normalization helps avoid these problems.

---

## 1.3 First Normal Form — 1NF

A relation is in First Normal Form when its attributes contain atomic values under the chosen relational model, rather than repeating groups or multiple independent values packed into one field.

Atomic means treated as one indivisible value for the database design.

Consider:

| student_id | name | courses |
|---|---|---|
| 101 | Aman | DBMS, OS, CN |
| 102 | Rahul | DBMS, Java |

The `courses` column contains multiple course values.

This makes searching and maintaining individual enrollments difficult.

A better design:

### Students

| student_id | name |
|---|---|
| 101 | Aman |
| 102 | Rahul |

### Enrollments

| student_id | course_id |
|---|---|
| 101 | 10 |
| 101 | 20 |
| 101 | 30 |
| 102 | 10 |
| 102 | 40 |

Each enrollment is represented separately.

### Why does this matter?

Now we can:

- Search individual enrollments.
- Add one course.
- Remove one course.
- Count enrollments.
- Enforce foreign keys.

We no longer need to parse comma-separated course names.

---

## 1.4 Second Normal Form — 2NF

A relation is in Second Normal Form when:

1. It is in 1NF.
2. Every non-prime attribute is fully functionally dependent on every candidate key.

Let's unpack the terminology.

A candidate key is a minimal set of columns that uniquely identifies a row.

A prime attribute is an attribute that belongs to at least one candidate key.

A functional dependency means that one attribute or group of attributes determines another attribute.

Notation:

```text
A → B
```

This means knowing A determines the value of B.

### Example

Consider:

| student_id | course_id | student_name | course_name |
|---|---|---|---|
| 101 | 10 | Aman | DBMS |
| 101 | 20 | Aman | OS |
| 102 | 10 | Rahul | DBMS |

The composite primary key is:

```text
(student_id, course_id)
```

But:

```text
student_id → student_name
```

The student name depends only on `student_id`.

Similarly:

```text
course_id → course_name
```

The course name depends only on `course_id`.

These are partial dependencies.

A partial dependency occurs when a non-key attribute depends on only part of a composite candidate key.

We should separate the information.

### Students

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name STRING NOT NULL
);
```

### Courses

```sql
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name STRING NOT NULL
);
```

### Enrollments

```sql
CREATE TABLE enrollments (
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    PRIMARY KEY (student_id, course_id)
);
```

Now each fact has a proper location.

---

## 1.5 Third Normal Form — 3NF

A relation is in Third Normal Form when it is in 2NF and has no problematic transitive dependencies of non-key attributes on candidate keys.

Let's understand a transitive dependency.

Suppose:

| student_id | department_id | department_name |
|---|---|---|
| 101 | 1 | Computer Science |
| 102 | 1 | Computer Science |
| 103 | 2 | Information Technology |

Dependencies:

```text
student_id → department_id

department_id → department_name
```

Therefore:

```text
student_id → department_name
```

The department name depends on the student through the department ID.

We can separate departments into their own table.

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name STRING UNIQUE NOT NULL
);
```

Students:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name STRING NOT NULL,
    department_id INT REFERENCES departments(department_id)
);
```

This avoids repeating department names in every student record.

### Does normalization always improve performance?

No.

Normalization improves logical data organization and integrity.

But queries may require more JOIN operations.

In some read-heavy applications, carefully selected denormalization may improve performance.

We must balance:

- Correctness.
- Storage duplication.
- Query complexity.
- Write complexity.
- Read performance.

---

## 1.6 What Is Denormalization?

Denormalization deliberately introduces controlled redundancy to simplify or accelerate certain read workloads.

Example:

Suppose an order report frequently needs:

- Customer name.
- Order ID.
- Product name.
- Order total.

We could calculate everything through several JOINs every time.

Alternatively, we might store selected historical information directly in an order record.

For example:

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    customer_name_at_purchase STRING,
    total_amount DECIMAL(12,2)
);
```

Why might we store `customer_name_at_purchase`?

Because the customer may change their name later.

The order should preserve the historical name associated with the purchase.

This is not necessarily bad duplication.

It is intentional historical data modelling.

### Rule

Never denormalize simply because JOINs look scary.

First measure the actual workload.

---

## 1.7 What Is a Data Access Pattern?

A data access pattern describes how an application reads and writes its database.

Examples:

```text
Pattern A:
Find student by ID.

Pattern B:
List students in a branch.

Pattern C:
Show all courses for a student.

Pattern D:
Find marks for a particular semester.

Pattern E:
Generate a department-wise result report.
```

Why does this matter?

Because a database schema should not be designed only around what information exists.

It should also consider how the application uses that information.

For example:

If users frequently search by email, an index on the email column may be valuable.

If users frequently retrieve all courses belonging to a student, an index on the enrollment's student ID may be useful.

**Data modelling and query modelling should be designed together.**

---

## 1.8 Choosing Primary Keys

A primary key uniquely identifies each row.

But the way we generate that key matters in a distributed database.

Common options include:

### Sequential Integer

```sql
student_id INT PRIMARY KEY
```

Example:

```text
1
2
3
4
5
```

Advantages:

- Compact.
- Easy to understand.
- Efficient for many applications.

Potential concern:

Sequential keys can create write concentration at the high end of certain indexes.

This can create hotspots under some distributed write patterns.

### UUID

UUID means Universally Unique Identifier.

It provides a large identifier space.

Example:

```sql
student_id UUID PRIMARY KEY
```

Generate one:

```sql
INSERT INTO students (
    student_id,
    student_name
)
VALUES (
    gen_random_uuid(),
    'Aman'
);
```

Advantages:

- Can be generated independently by multiple application instances.
- Useful across distributed services.
- Does not require one central counter.

Trade-off:

Random UUIDs are larger than compact integers and may produce less sequential locality in an index.

### UUID v4 vs UUID v7

UUID v4 uses random generation.

UUID v7 contains a time-ordered component and is designed to improve ordering characteristics compared with completely random UUIDs.

Time-ordered identifiers can improve index locality in some workloads, although they may introduce concentration around the newest key region.

### What should you choose?

| Requirement | Potential choice |
|---|---|
| Small internal database | INT |
| Distributed identifier generation | UUID |
| Time-oriented distributed IDs | UUID v7, where supported by your generation strategy |
| Externally exposed identifiers | UUID or another opaque identifier |

The correct choice depends on access patterns, uniqueness requirements, security considerations, and index behaviour.

---

## 1.9 Schema Design Lab

Let's improve our college schema.

```sql
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name STRING UNIQUE NOT NULL
);

CREATE TABLE students (
    student_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    full_name STRING NOT NULL,
    email STRING UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    admission_year INT NOT NULL
);

CREATE TABLE teachers (
    teacher_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    full_name STRING NOT NULL,
    email STRING UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    course_name STRING NOT NULL,
    department_id INT REFERENCES departments(department_id),
    teacher_id UUID REFERENCES teachers(teacher_id)
);

CREATE TABLE enrollments (
    student_id UUID REFERENCES students(student_id),
    course_id UUID REFERENCES courses(course_id),
    enrolled_at TIMESTAMPTZ DEFAULT now(),

    PRIMARY KEY (student_id, course_id)
);
```

### What is TIMESTAMPTZ?

It is CockroachDB's timestamp-with-time-zone data type.

It represents an instant in time with time-zone-aware semantics.

The database stores and compares the instant consistently; display formatting can depend on the session time zone.

### What is `DEFAULT now()`?

It supplies the current timestamp when an INSERT does not provide a value.

### Why use UUID defaults?

The database generates an identifier when the application does not supply one.

This can simplify distributed ID generation.

---

## 1.10 Chapter 01 — Questions and Practical Work

1. What is data modelling?
2. What is an entity?
3. What is an attribute?
4. What is a functional dependency?
5. What is a candidate key?
6. Explain 1NF.
7. Explain 2NF.
8. Explain 3NF.
9. What is a partial dependency?
10. What is a transitive dependency?
11. What is denormalization?
12. Why should normalization and query design be considered together?
13. What is a data access pattern?
14. Compare sequential IDs and UUIDs.
15. What is the purpose of UUID v7?

### Practical challenge

Design a complete database for:

- Departments.
- Students.
- Teachers.
- Courses.
- Semesters.
- Enrollments.
- Attendance.
- Results.

Your schema must:

- Avoid unnecessary duplication.
- Use appropriate primary keys.
- Enforce foreign keys.
- Prevent invalid marks.
- Prevent duplicate enrollment.
- Support searching students by email.

### Completion checklist

- [ ] Data modelling understood.
- [ ] Functional dependencies understood.
- [ ] 1NF understood.
- [ ] 2NF understood.
- [ ] 3NF understood.
- [ ] Denormalization understood.
- [ ] Access patterns understood.
- [ ] Primary-key strategies compared.
- [ ] College schema redesigned.

---

# 📘 CHAPTER 02 — INDEX ENGINEERING

Now we enter one of the most important performance topics.

Imagine your college database has 10 million student records.

You execute:

```sql
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

How does the database find Aman?

Does it check every student?

Possibly.

But there's a better way.

That is where indexes enter the picture.

# 2.1 What Is an Index?

An index is a data structure that helps a database locate records without scanning every row of a table.

Think of a physical textbook.

You want to find:

```text
Binary Search
```

You could read every page.

Or you could open the index at the back and jump directly to the relevant page.

A database index works on a similar principle.

Without an index:

```text
ROW 1
ROW 2
ROW 3
ROW 4
ROW 5
...
ROW 10,000,000
```

With an index:

```text
EMAIL INDEX
    |
    v
aman@example.com
    |
    v
RELEVANT ROW LOCATION
```

The database can avoid examining every row.

---

# 2.2 What Is a Table Scan?

A table scan reads table data to evaluate rows against a query.

Example:

```sql
SELECT *
FROM students
WHERE branch = 'CSE';
```

If there is no useful index, the database may scan a large portion of the table.

For a table with one million rows:

```text
ROW 1  -> Check branch
ROW 2  -> Check branch
ROW 3  -> Check branch
...
ROW 1,000,000 -> Check branch
```

This is commonly called a full table scan.

A table scan is not automatically bad.

If you need most of the table's rows, scanning the table can be more efficient than repeatedly following index entries.

**An index is useful when its lookup cost is lower than the alternative execution strategy.**

---

# 2.3 How Does CockroachDB Store Indexes?

CockroachDB stores table and index data in its underlying key-value storage.

An index creates an additional ordered representation of selected column values and their associated row keys.

Conceptually:

```text
TABLE DATA

student_id | email
------------------------------
101        | aman@example.com
102        | rahul@example.com
103        | priya@example.com


INDEX

aman@example.com  -> 101
priya@example.com -> 103
rahul@example.com -> 102
```

This is a conceptual representation, not the exact internal key encoding.

Because indexes are stored in the distributed keyspace, they are also distributed and replicated through CockroachDB's storage architecture.

---

# 2.4 Creating a Secondary Index

A secondary index is an index separate from the table's primary index.

Example:

```sql
CREATE INDEX students_email_idx
ON students(email);
```

Now query:

```sql
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

The optimizer can consider using the email index.

### Why is it called secondary?

The primary index organizes table rows by their primary key.

A secondary index provides another access path based on different columns.

An access path is a way the database can locate the required records.

---

# 2.5 Primary Index

In CockroachDB, a table's primary key defines its primary index.

Example:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name STRING
);
```

The primary index organizes the table's primary row representation by the primary key.

If you search:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

The primary index is a natural access path.

### Why does primary-key design matter?

Because it influences:

- Row-key ordering.
- Index structure.
- Data distribution.
- Locality.
- Write patterns.
- Query performance.

A poorly selected primary key can create distributed performance problems.

---

# 2.6 Composite Indexes

A composite index uses multiple columns.

Example:

```sql
CREATE INDEX students_branch_year_idx
ON students(branch, admission_year);
```

This creates an index ordered by:

1. Branch.
2. Admission year.

Why might this help?

Consider:

```sql
SELECT *
FROM students
WHERE branch = 'CSE'
AND admission_year = 2025;
```

The composite index may support efficient lookup.

### Column order matters!

Consider:

```sql
CREATE INDEX idx1
ON students(branch, admission_year);
```

And:

```sql
CREATE INDEX idx2
ON students(admission_year, branch);
```

They are not equivalent.

The first is ordered primarily by branch.

The second is ordered primarily by admission year.

This matters for queries that filter or sort by a prefix of the indexed columns.

### Leftmost prefix principle

For a composite index:

```text
(branch, admission_year)
```

Queries filtering by:

```sql
WHERE branch = 'CSE'
```

may use the leading part of the index.

Queries filtering by both columns may use both.

But a query filtering only by `admission_year` may not obtain the same efficient access path from that index.

The optimizer may still use it in some circumstances, but do not assume it behaves like an independent index on every column.

---

# 2.7 Covering Indexes

A covering index contains enough information to satisfy a query without needing an additional lookup into the primary row data.

Example:

```sql
CREATE INDEX students_branch_cover_idx
ON students(branch)
STORING (name, admission_year);
```

Now:

```sql
SELECT name, admission_year
FROM students
WHERE branch = 'CSE';
```

The index contains:

- Branch.
- Name.
- Admission year.

It may be able to return the required data directly from the index.

### What does STORING mean?

`STORING` adds extra columns to a secondary index without making them part of its key ordering.

This can reduce additional row lookups.

### Why not store every column?

Because indexes consume storage.

They also need to be maintained when rows change.

A large covering index can create:

- More disk usage.
- More write amplification.
- Higher storage cost.
- Additional replication traffic.

Use covering indexes for demonstrated workload needs.

---

# 2.8 Partial Indexes

A partial index contains entries only for rows satisfying a specified predicate.

A predicate is a condition that evaluates to true or false.

Example:

```sql
CREATE INDEX active_students_idx
ON students(email)
WHERE status = 'active';
```

This index contains entries only for active students.

Why is that useful?

Suppose:

- 10 million students exist.
- Only 100,000 are active.
- Most queries search active students.

An index containing only the active subset may be smaller than an index covering every row.

Query:

```sql
SELECT *
FROM students
WHERE status = 'active'
AND email = 'aman@example.com';
```

The query predicate must be compatible with the partial-index condition for the optimizer to use it safely.

### When is it useful?

- Active users.
- Unprocessed orders.
- Pending jobs.
- Non-deleted records.
- Frequently queried subsets.

---

# 2.9 Expression Indexes

An expression index indexes the result of an expression rather than only a plain column.

Example:

```sql
CREATE INDEX students_lower_email_idx
ON students(lower(email));
```

Why?

Suppose the application performs case-insensitive email searching:

```sql
SELECT *
FROM students
WHERE lower(email) = lower('AMAN@EXAMPLE.COM');
```

The expression index may support this lookup.

### What is an expression?

An expression is a combination of values, operators, functions, and other components that produces a result.

Example:

```sql
lower(email)
```

This expression converts the email to lowercase.

### Important

The query expression needs to be compatible with the indexed expression.

Do not assume that an index on `lower(email)` automatically accelerates every possible email query.

---

# 2.10 Inverted Indexes and GIN

An inverted index maps individual terms or elements to the records containing them.

Imagine:

```text
DOCUMENT 1:
"database distributed systems"

DOCUMENT 2:
"database transactions"

DOCUMENT 3:
"distributed architecture"
```

An inverted index could conceptually look like:

```text
database       -> DOCUMENT 1, 2
distributed    -> DOCUMENT 1, 3
systems        -> DOCUMENT 1
transactions   -> DOCUMENT 2
architecture   -> DOCUMENT 3
```

This is useful for certain kinds of text and structured collection searches.

CockroachDB supports inverted indexes, including GIN-style functionality for supported data types and operators.

### What is GIN?

GIN means Generalized Inverted Index.

It is an index type designed for values containing multiple searchable elements, such as arrays, JSONB documents, and certain text-search representations.

Example:

```sql
CREATE TABLE student_profiles (
    student_id INT PRIMARY KEY,
    skills STRING[]
);
```

Insert:

```sql
INSERT INTO student_profiles
VALUES (
    101,
    ARRAY['C', 'C++', 'Python']
);
```

Create an inverted index:

```sql
CREATE INVERTED INDEX student_skills_idx
ON student_profiles(skills);
```

A query using supported array-containment operators can then benefit from the index.

For example:

```sql
SELECT *
FROM student_profiles
WHERE skills @> ARRAY['Python'];
```

The exact operators supported for a particular data type should be checked in the current SQL feature documentation.

---

# 2.11 Full-Text Search Indexes

Full-text search is designed to search natural-language content rather than simply match an exact string.

Imagine searching:

```text
"distributed database architecture"
```

You may want to find documents containing relevant terms.

A full-text search system commonly performs:

1. Tokenization.
2. Normalization.
3. Stop-word processing.
4. Stemming or linguistic processing where supported.
5. Indexing.
6. Search evaluation.

### Tokenization

Tokenization splits text into smaller units called tokens.

Example:

```text
"Distributed databases are powerful"

Tokens:
Distributed
databases
are
powerful
```

### Stop words

Stop words are common words that may be omitted from some search indexes because they often carry limited search value.

Examples:

- the.
- is.
- a.

### Stemming

Stemming reduces words to a common base-like form.

Example:

```text
running
runs
ran
```

A search system may normalize related forms to improve retrieval.

The exact linguistic behaviour depends on the text-search configuration.

### Important distinction

Full-text search is not the same as semantic vector search.

Full-text search is primarily lexical.

Semantic search uses representations of meaning, such as embeddings.

CockroachDB's full-text search capabilities should be evaluated against the actual search requirements. For large-scale semantic search, a dedicated search or vector system may be more appropriate.

---

# 2.12 Hash-Sharded Indexes

We discussed sequential keys in Module 01.

Imagine a high-write table:

```sql
CREATE TABLE events (
    event_id INT PRIMARY KEY,
    event_data STRING
);
```

New writes continually arrive:

```text
1001
1002
1003
1004
1005
```

The newest values may concentrate writes around the end of the keyspace.

This can produce a hotspot.

A hash-sharded index uses a hash function to distribute logically sequential values across multiple index key regions.

### What is hashing?

Hashing transforms an input value into a fixed-size or bounded output representation.

A hash function attempts to distribute inputs across an output space.

Example:

```text
101 -> HASH -> 7
102 -> HASH -> 2
103 -> HASH -> 9
104 -> HASH -> 1
```

The numbers are illustrative.

### Creating a hash-sharded index

CockroachDB provides hash-sharded indexes for suitable workloads.

A simplified example:

```sql
CREATE INDEX events_event_id_idx
ON events(event_id)
USING HASH WITH BUCKET_COUNT = 8;
```

Verify the exact syntax and feature availability against your installed CockroachDB version.

### Trade-off

Hash sharding can improve write distribution for certain sequential-key workloads.

But it may complicate ordered access.

For example, a query requesting the globally newest records may need to access multiple buckets.

Do not enable hash sharding without understanding the read and write patterns.

---

# 2.13 Unique Indexes

A unique index enforces uniqueness for indexed values.

Example:

```sql
CREATE UNIQUE INDEX students_email_unique_idx
ON students(email);
```

Now duplicate email values are rejected.

Why is this important?

Application validation alone is insufficient.

Two application servers may simultaneously check whether an email exists.

Both may observe that it is available.

Both may attempt to insert it.

The database-level uniqueness rule prevents the duplicate from being committed.

This is a classic example of why integrity constraints belong in the database.

---

# 2.14 Index Maintenance

Indexes improve certain reads but increase write work.

Suppose a student changes their email.

The database may need to update:

- The primary row.
- The email index.
- Other secondary indexes containing relevant data.

This introduces write amplification.

### What is write amplification?

Write amplification means a logical write causes more physical storage work than the size of the original application-level change.

Indexes are one reason a single SQL UPDATE can require multiple lower-level storage changes.

### Index selection strategy

Before creating an index, ask:

1. Which queries need it?
2. How frequently do those queries execute?
3. How large is the table?
4. How selective is the indexed column?
5. How often does the column change?
6. Does another index already serve the workload?
7. What is the storage cost?
8. Will the index introduce an undesirable key distribution?

---

# 2.15 Inspecting Indexes

Use:

```sql
SHOW INDEXES FROM students;
```

This helps inspect index metadata.

You can also inspect a table definition:

```sql
SHOW CREATE TABLE students;
```

And inspect query plans:

```sql
EXPLAIN
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

Look for whether the optimizer uses an appropriate index.

Do not judge an index only by whether it exists.

Judge it by whether it improves the real workload.

---

# 2.16 Index Engineering Lab

Create:

```sql
CREATE TABLE students (
    student_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    full_name STRING NOT NULL,
    email STRING NOT NULL,
    branch STRING NOT NULL,
    admission_year INT NOT NULL,
    status STRING NOT NULL DEFAULT 'active'
);
```

Create a unique index:

```sql
CREATE UNIQUE INDEX students_email_idx
ON students(email);
```

Create a composite index:

```sql
CREATE INDEX students_branch_year_idx
ON students(branch, admission_year);
```

Create a partial index:

```sql
CREATE INDEX students_active_idx
ON students(email)
WHERE status = 'active';
```

Create a covering index:

```sql
CREATE INDEX students_branch_cover_idx
ON students(branch)
STORING (full_name, admission_year);
```

Test:

```sql
EXPLAIN
SELECT full_name, admission_year
FROM students
WHERE branch = 'CSE';
```

Then compare query plans with and without the relevant indexes.

### Important experiment

Do not create every possible index and assume the database becomes faster.

Measure:

- Query latency.
- Rows scanned.
- Index usage.
- Write latency.
- Storage usage.

---

## Chapter 02 — Questions

1. What is an index?
2. What is a table scan?
3. What is a primary index?
4. What is a secondary index?
5. What is a composite index?
6. Why does composite index column order matter?
7. What is a covering index?
8. What does STORING do?
9. What is a partial index?
10. What is an expression index?
11. What is an inverted index?
12. What is GIN?
13. What is full-text search?
14. What is tokenization?
15. What is a hash-sharded index?
16. What is write amplification?
17. Why can too many indexes hurt write performance?
18. Why does an existing index not guarantee that the optimizer will use it?

### Completion checklist

- [ ] Table scans understood.
- [ ] Primary indexes understood.
- [ ] Secondary indexes understood.
- [ ] Composite indexes implemented.
- [ ] Covering indexes implemented.
- [ ] Partial indexes implemented.
- [ ] Expression indexes understood.
- [ ] Inverted indexes understood.
- [ ] Full-text search understood.
- [ ] Hash-sharded indexes understood.
- [ ] Unique indexes understood.
- [ ] Index maintenance understood.
- [ ] Query plans inspected.

---

# 📘 CHAPTER 03 — QUERY OPTIMIZATION & EXPLAIN

Now let's discuss something every database engineer must understand.

A query can be logically correct but operationally terrible.

Example:

```sql
SELECT *
FROM students;
```

If the table has 100 million records, this query requests an enormous result.

The SQL is valid.

But should the application retrieve every record?

Probably not.

Query optimization is about finding an efficient way to produce the required result.

# 3.1 What Is Query Optimization?

Query optimization is the process of selecting an efficient execution strategy for a SQL query.

The database considers:

- Available indexes.
- Table statistics.
- Estimated row counts.
- Join order.
- Join algorithm.
- Filter selectivity.
- Data distribution.
- Estimated CPU and I/O costs.

### What is I/O?

I/O means Input/Output.

In databases, it commonly refers to reading and writing data from storage or other system components.

### What is a query plan?

A query plan describes the operations used to execute a query.

Example:

```text
SCAN students
      |
FILTER branch = 'CSE'
      |
RETURN ROWS
```

A query plan explains how the database intends to obtain the result.

---

# 3.2 EXPLAIN

CockroachDB provides `EXPLAIN` for inspecting query plans.

Example:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

The output describes the planned operations.

You may see information about:

- Scans.
- Filters.
- Joins.
- Index selection.
- Ordering.
- Estimated rows.
- Distribution.

The exact output format varies by query and release.

### Why use EXPLAIN?

Because guessing query performance is dangerous.

A developer may believe an index is being used.

The execution plan may show otherwise.

---

# 3.3 EXPLAIN ANALYZE

`EXPLAIN ANALYZE` executes the query and collects execution information.

Example:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE branch = 'CSE';
```

This is different from plain EXPLAIN.

Plain EXPLAIN describes the planned execution.

EXPLAIN ANALYZE runs the query and reports actual execution information alongside plan details.

### Warning

Because it executes the query, do not casually run EXPLAIN ANALYZE on expensive production operations without considering their impact.

For modifying queries, understand whether the command executes the operation and how transaction handling affects its result before using it.

---

# 3.4 Estimated Rows vs Actual Rows

Suppose the optimizer estimates:

```text
Estimated rows: 100
```

But execution returns:

```text
Actual rows: 100,000
```

There is a large difference.

Why does that matter?

Because the optimizer may choose a plan based on incorrect expectations.

For example, it may select a join strategy that is efficient for 100 rows but poor for 100,000 rows.

### What is cardinality estimation?

Cardinality estimation is the process of predicting how many rows an operation will produce.

Accurate estimates help the optimizer choose suitable execution plans.

### Why can estimates be wrong?

- Outdated statistics.
- Skewed distributions.
- Correlated columns.
- Complex predicates.
- Data changes.
- Incomplete statistical information.

### What is data skew?

Data skew means values are not evenly distributed.

Example:

```text
CSE:  900,000 rows
IT:    50,000 rows
ECE:   30,000 rows
ME:    20,000 rows
```

The distribution is heavily concentrated in CSE.

An optimizer that assumes a uniform distribution may produce inaccurate estimates.

---

# 3.5 Query Selectivity

Selectivity describes how much a filter reduces the number of rows.

Example:

A table contains 1,000,000 rows.

A filter returns 10 rows.

The filter is highly selective.

A filter returning 900,000 rows is not very selective.

A highly selective index lookup may be beneficial.

But an index is not automatically faster when a query needs a large fraction of the table.

---

# 3.6 Query Plan Operators

Let's understand common operators.

### Scan

Reads rows from an index or table.

### Filter

Removes rows that do not satisfy a condition.

### Project

Selects or computes the output columns.

### Sort

Orders records.

### Limit

Restricts the number of output rows.

### Join

Combines related records.

### Aggregate

Calculates grouped or summary results.

### Distinct

Removes duplicate result rows.

These are logical descriptions of operations. The physical execution engine may use more specialized operators internally.

---

# 3.7 Join Algorithms

A JOIN combines related rows from different tables.

But how does the database physically perform it?

There are several common strategies.

## Hash Join

A hash join builds a hash table from one input and uses it to match rows from another input.

Example:

```text
STUDENTS
    |
BUILD HASH TABLE
    |
    v
MATCH WITH ENROLLMENTS
```

Hash joins are often useful for equi-joins, where the join condition compares equality.

### What is a hash table?

A hash table is a data structure that maps keys to values using a hash function.

It provides efficient average-case lookup under suitable conditions.

### Memory trade-off

A hash join may consume substantial memory when its build side is large.

If memory is insufficient, the execution engine may need alternative processing strategies.

## Merge Join

A merge join combines two inputs that are ordered by their join keys.

Imagine:

```text
STUDENT IDs:
101
102
103
104

ENROLLMENT IDs:
101
101
103
104
```

Both inputs are ordered.

The database can advance through them while matching equal values.

Merge joins are especially useful when ordered inputs are available or can be produced efficiently.

## Lookup Join

A lookup join uses an index to find matching rows from another table.

Example:

For each enrollment, the database looks up the associated student by primary key.

This can be efficient when the lookup side is selective and indexed.

But repeated lookups across many rows may become expensive, especially when distributed network communication is involved.

---

# 3.8 Distributed Query Execution

Now comes the distributed part.

Suppose:

```text
STUDENTS -> NODE 1
COURSES  -> NODE 2
```

Your application executes:

```sql
SELECT
    students.full_name,
    courses.course_name
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;
```

The database may need to obtain information from multiple nodes.

This creates network communication.

A distributed query plan can involve:

- Local execution.
- Remote scans.
- Data exchange.
- Distributed joins.
- Result merging.

### What is data movement?

Data movement means transferring records or intermediate results between execution locations.

In distributed systems, moving large amounts of data across the network can be expensive.

### Why does locality matter?

If related data is placed close to the computation that needs it, network communication can be reduced.

This is why data placement and query planning are connected.

---

# 3.9 Join Order

Consider:

```sql
SELECT *
FROM students
JOIN enrollments
    ON students.student_id = enrollments.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;
```

The database can choose different join orders.

For example:

```text
Plan A:

Students
   |
Join Enrollments
   |
Join Courses
```

Or:

```text
Plan B:

Enrollments
   |
Join Courses
   |
Join Students
```

The best plan depends on:

- Table sizes.
- Filters.
- Indexes.
- Cardinality.
- Data distribution.
- Execution cost.

The SQL text order does not necessarily determine the physical join order.

---

# 3.10 Query Optimization Example

Suppose we want the 20 most recently admitted CSE students.

Poor approach:

```sql
SELECT *
FROM students
WHERE branch = 'CSE'
ORDER BY admission_year DESC;
```

This may be fine for a small table, but retrieving every matching column may be unnecessary.

Improved query:

```sql
SELECT student_id, full_name, admission_year
FROM students
WHERE branch = 'CSE'
ORDER BY admission_year DESC
LIMIT 20;
```

Why better?

- Fewer columns returned.
- Explicit result limit.
- Less application-side processing.
- Potentially less network transfer.

Now consider an index:

```sql
CREATE INDEX students_branch_year_idx
ON students(branch, admission_year DESC);
```

This index may help the database locate and order relevant records efficiently.

The actual benefit must be measured using representative data and query plans.

---

# 3.11 What Is a Prepared Statement?

A prepared statement is a SQL statement that is parsed and prepared for execution with parameters supplied separately.

Example:

```sql
SELECT *
FROM students
WHERE student_id = $1;
```

The application supplies the parameter value separately.

Benefits include:

- Safer parameter handling.
- Reduced risk of SQL injection when used correctly.
- Potential reuse of prepared execution structures.
- Clear separation between SQL structure and user data.

### What is SQL injection?

SQL injection is a security vulnerability in which untrusted input is interpreted as part of a SQL statement.

Unsafe:

```python
query = (
    "SELECT * FROM students WHERE email = '"
    + user_email
    + "'"
)
```

A malicious input may alter the query structure.

Safer:

```python
cursor.execute(
    "SELECT * FROM students WHERE email = %s",
    (user_email,)
)
```

The parameter is sent separately through the driver.

Always use the parameter style supported by your chosen database driver.

---

# 3.12 N+1 Query Problem

Suppose you fetch 100 students.

Then your application runs another query for each student's courses.

```text
1 query:
Fetch students.

100 queries:
Fetch courses for each student.
```

Total:

```text
101 database queries
```

This is called the N+1 query problem.

Why is it harmful?

Each query can involve:

- Network communication.
- SQL execution.
- Transaction overhead.
- Result transfer.

Better approach:

Use a JOIN or batch query.

Example:

```sql
SELECT
    students.student_id,
    students.full_name,
    enrollments.course_id
FROM students
LEFT JOIN enrollments
    ON students.student_id = enrollments.student_id;
```

For application code, the best strategy depends on the ORM and data model.

### What is an ORM?

ORM means Object-Relational Mapping.

An ORM maps database tables and rows to application-language objects.

Examples include SQLAlchemy and Django ORM.

An ORM can simplify application development, but it does not eliminate the need to understand SQL.

---

# 3.13 Pagination

Pagination divides large result sets into smaller pages.

Example:

```sql
SELECT *
FROM students
ORDER BY student_id
LIMIT 20 OFFSET 0;
```

Second page:

```sql
SELECT *
FROM students
ORDER BY student_id
LIMIT 20 OFFSET 20;
```

Third page:

```sql
SELECT *
FROM students
ORDER BY student_id
LIMIT 20 OFFSET 40;
```

### Problem with large OFFSET

For a very large offset, the database may need to process and discard many rows before returning the requested page.

### Keyset Pagination

Keyset pagination uses the last observed ordering key as a cursor.

Example:

First page:

```sql
SELECT *
FROM students
ORDER BY student_id
LIMIT 20;
```

Suppose the last ID is 120.

Next page:

```sql
SELECT *
FROM students
WHERE student_id > 120
ORDER BY student_id
LIMIT 20;
```

This can avoid the cost of skipping large numbers of rows.

### What is a cursor?

A cursor is a value representing the position from which the next page should continue.

It is not necessarily a database cursor object.

In keyset pagination, the last row's ordering key often acts as the cursor.

### Important

The ordering should be deterministic.

If multiple rows can share the ordering value, add a unique tie-breaker.

For example:

```sql
ORDER BY admission_year DESC, student_id ASC
```

---

# 3.14 Query Performance Investigation Workflow

When a query is slow:

1. Reproduce it.
2. Record its parameters.
3. Inspect EXPLAIN.
4. Inspect actual execution information where appropriate.
5. Check index selection.
6. Check estimated versus actual rows.
7. Check join strategy.
8. Check network and distributed execution.
9. Check contention.
10. Change one thing at a time.
11. Measure again.

Never optimize based only on intuition.

---

## Chapter 03 — Practical Lab

Run:

```sql
EXPLAIN
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

Run:

```sql
EXPLAIN ANALYZE
SELECT *
FROM students
WHERE branch = 'CSE'
ORDER BY admission_year DESC
LIMIT 20;
```

Investigate:

- Which index was used?
- How many rows were scanned?
- What operators appeared?
- Was sorting required?
- Was the estimate accurate?

Compare before and after creating an appropriate index.

### Questions

1. What is query optimization?
2. What is EXPLAIN?
3. What is EXPLAIN ANALYZE?
4. What is cardinality estimation?
5. What is data skew?
6. What is selectivity?
7. What is a hash join?
8. What is a merge join?
9. What is a lookup join?
10. What is distributed query execution?
11. What is join order?
12. What is a prepared statement?
13. What is SQL injection?
14. What is the N+1 problem?
15. What is keyset pagination?
16. Why is deterministic ordering important?

### Completion checklist

- [ ] EXPLAIN practiced.
- [ ] EXPLAIN ANALYZE practiced.
- [ ] Cardinality understood.
- [ ] Selectivity understood.
- [ ] Join strategies understood.
- [ ] Distributed execution understood.
- [ ] Join order understood.
- [ ] Prepared statements understood.
- [ ] SQL injection understood.
- [ ] N+1 problem understood.
- [ ] Keyset pagination implemented.
- [ ] Query optimization experiment completed.

---

# 📘 CHAPTER 04 — ADVANCED SQL & DISTRIBUTED QUERY EXECUTION

Now we're going beyond basic SELECT, INSERT, UPDATE, and DELETE.

We will learn the SQL features used in real applications.

# 4.1 Common Table Expressions — CTE

A Common Table Expression is a named temporary result defined within a SQL statement.

It is introduced using `WITH`.

Example:

```sql
WITH cse_students AS (
    SELECT *
    FROM students
    WHERE branch = 'CSE'
)
SELECT *
FROM cse_students;
```

What happened?

1. The database defines a named result called `cse_students`.
2. The outer query uses that result.
3. The CTE exists for the duration of the statement.

### Why use CTEs?

They make complex queries easier to understand and organize.

Compare:

```sql
SELECT *
FROM (
    SELECT *
    FROM students
    WHERE branch = 'CSE'
) AS filtered_students;
```

With:

```sql
WITH filtered_students AS (
    SELECT *
    FROM students
    WHERE branch = 'CSE'
)
SELECT *
FROM filtered_students;
```

The second form can be easier to read.

### Important

A CTE is not automatically a permanently stored table.

It is a query-level construct.

The optimizer may inline or otherwise transform CTEs according to its execution strategy.

Do not assume a CTE is always materialized into temporary storage.

---

# 4.2 Recursive CTEs

A recursive CTE references itself to process hierarchical or iterative data.

Imagine an organization:

```text
DIRECTOR
   |
   +---- MANAGER A
   |        |
   |        +---- EMPLOYEE 1
   |
   +---- MANAGER B
            |
            +---- EMPLOYEE 2
```

We want to find all employees beneath a particular manager.

A recursive query can traverse this hierarchy.

Example schema:

```sql
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name STRING NOT NULL,
    manager_id INT
);
```

Example recursive CTE:

```sql
WITH RECURSIVE employee_tree AS (
    SELECT
        employee_id,
        employee_name,
        manager_id,
        1 AS level
    FROM employees
    WHERE employee_id = 1

    UNION ALL

    SELECT
        e.employee_id,
        e.employee_name,
        e.manager_id,
        et.level + 1
    FROM employees e
    JOIN employee_tree et
        ON e.manager_id = et.employee_id
)
SELECT *
FROM employee_tree;
```

### What is recursion?

Recursion means a process refers to itself.

A recursive CTE starts with an initial result and repeatedly applies a recursive query to produce additional rows.

### Anchor member

The first SELECT is the anchor member.

It provides the starting rows.

### Recursive member

The second SELECT references the CTE itself.

It produces the next level of results.

### UNION ALL

Combines the anchor and recursive results without automatically removing duplicates.

### Important limitation

Hierarchical data may contain cycles.

A cycle occurs when a relationship eventually points back to an earlier node.

For example:

```text
A -> B -> C -> A
```

Without appropriate cycle handling, recursive traversal can continue indefinitely or until a configured resource limit is reached.

Design hierarchical queries carefully.

---

# 4.3 Window Functions

A window function performs a calculation across a set of related rows while preserving the individual rows in the result.

Imagine examination results:

| Student | Marks |
|---|---:|
| Aman | 95 |
| Rahul | 88 |
| Priya | 91 |

We want to rank students without collapsing the rows.

Use:

```sql
SELECT
    student_id,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    ) AS position
FROM results;
```

### What is OVER?

`OVER` defines the window over which the function operates.

### What is PARTITION BY?

It divides rows into separate groups for window calculations.

Example:

```sql
SELECT
    student_id,
    branch,
    marks,
    RANK() OVER (
        PARTITION BY branch
        ORDER BY marks DESC
    ) AS branch_rank
FROM student_results;
```

Now ranking restarts within each branch.

### What is ORDER BY inside OVER?

It defines the ordering used by the window calculation.

It does not necessarily define the final output ordering.

Use a separate outer `ORDER BY` when you need ordered results.

---

# 4.4 Important Window Functions

### ROW_NUMBER()

Assigns a unique sequential number within each window.

```sql
SELECT
    student_id,
    ROW_NUMBER() OVER (
        ORDER BY marks DESC
    ) AS row_number
FROM results;
```

### RANK()

Assigns the same rank to tied values and leaves gaps afterward.

Example:

```text
Marks: 95, 95, 90

Ranks: 1, 1, 3
```

### DENSE_RANK()

Assigns tied values the same rank without gaps.

```text
Marks: 95, 95, 90

Ranks: 1, 1, 2
```

### LAG()

Returns a value from an earlier row in the ordered window.

```sql
SELECT
    student_id,
    semester,
    marks,
    LAG(marks) OVER (
        PARTITION BY student_id
        ORDER BY semester
    ) AS previous_marks
FROM results;
```

### LEAD()

Returns a value from a later row.

### SUM() OVER

Calculates a running or windowed sum.

```sql
SELECT
    student_id,
    marks,
    SUM(marks) OVER (
        ORDER BY student_id
    ) AS running_total
FROM results;
```

### Why are window functions useful?

They support:

- Ranking.
- Running totals.
- Trend analysis.
- Comparing current and previous values.
- Group-wise calculations.
- Analytics without collapsing individual records.

---

# 4.5 Conditional Expressions

A conditional expression selects a result based on a condition.

SQL provides `CASE`.

Example:

```sql
SELECT
    student_id,
    marks,
    CASE
        WHEN marks >= 90 THEN 'Excellent'
        WHEN marks >= 75 THEN 'Good'
        WHEN marks >= 50 THEN 'Pass'
        ELSE 'Needs Improvement'
    END AS grade
FROM results;
```

This is similar to an if-else chain in programming.

### Why use CASE?

It allows business rules to be expressed directly in SQL.

However, critical validation rules should generally also be enforced through suitable constraints where possible.

---

# 4.6 Subqueries

A subquery is a query nested inside another SQL statement.

Example:

```sql
SELECT *
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM enrollments
);
```

The inner query retrieves enrolled student IDs.

The outer query selects matching students.

### Scalar subquery

A scalar subquery returns a single value.

Example:

```sql
SELECT
    student_id,
    marks
FROM results
WHERE marks > (
    SELECT AVG(marks)
    FROM results
);
```

### Correlated subquery

A correlated subquery references columns from the outer query.

Example:

```sql
SELECT *
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);
```

The inner query references `s.student_id`.

The optimizer may transform subqueries into joins or other execution strategies.

---

# 4.7 EXISTS and NOT EXISTS

`EXISTS` checks whether a subquery returns at least one row.

Example:

```sql
SELECT *
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);
```

This finds students with at least one enrollment.

`NOT EXISTS` finds students without matching enrollments.

```sql
SELECT *
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.student_id
);
```

This can be useful for anti-join-style queries.

---

# 4.8 UPSERT

UPSERT means inserting a row or updating an existing row when a uniqueness conflict occurs.

CockroachDB supports UPSERT functionality.

Example:

```sql
UPSERT INTO students (
    student_id,
    full_name,
    email,
    branch,
    admission_year
)
VALUES (
    101,
    'Aman Singh',
    'aman@example.com',
    'CSE',
    2025
);
```

The operation inserts or replaces the row according to the primary-key conflict behaviour.

### What is a conflict?

A conflict occurs when a new row violates a uniqueness constraint or encounters a concurrent operation that requires coordination.

### UPSERT vs INSERT ... ON CONFLICT

Both provide conflict-handling capabilities, but their semantics and supported options should be checked before choosing one.

Example:

```sql
INSERT INTO students (
    student_id,
    full_name,
    email,
    branch,
    admission_year
)
VALUES (
    101,
    'Aman Singh',
    'aman@example.com',
    'CSE',
    2025
)
ON CONFLICT (student_id)
DO UPDATE SET
    full_name = excluded.full_name,
    email = excluded.email;
```

`excluded` represents the row proposed for insertion in supported conflict-handling syntax.

---

# 4.9 RETURNING

`RETURNING` allows a modifying statement to return information about affected rows.

Example:

```sql
INSERT INTO students (
    student_id,
    full_name,
    email,
    branch,
    admission_year
)
VALUES (
    105,
    'Karan',
    'karan@example.com',
    'CSE',
    2025
)
RETURNING student_id, full_name;
```

Useful for:

- Returning generated IDs.
- Confirming modified values.
- Reducing additional SELECT queries.

---

# 4.10 Transactional SQL Patterns

Let's combine advanced SQL and transactions.

Suppose we want to enroll a student in a course and create an audit entry.

```sql
CREATE TABLE enrollment_audit (
    audit_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    student_id UUID NOT NULL,
    course_id UUID NOT NULL,
    action STRING NOT NULL,
    created_at TIMESTAMPTZ DEFAULT now()
);
```

Transaction:

```sql
BEGIN;

INSERT INTO enrollments (
    student_id,
    course_id
)
VALUES (
    '00000000-0000-0000-0000-000000000101',
    '00000000-0000-0000-0000-000000000010'
);

INSERT INTO enrollment_audit (
    student_id,
    course_id,
    action
)
VALUES (
    '00000000-0000-0000-0000-000000000101',
    '00000000-0000-0000-0000-000000000010',
    'ENROLLED'
);

COMMIT;
```

The actual UUIDs must correspond to existing records.

The transaction ensures that the enrollment and audit record are handled together.

---

## Chapter 04 — Practical Lab

Implement:

1. CTE for branch-wise student lists.
2. Recursive CTE for teacher or employee hierarchies.
3. Window-function ranking for results.
4. LAG to compare semester marks.
5. CASE for grading.
6. EXISTS for enrolled students.
7. NOT EXISTS for unregistered students.
8. UPSERT for student profile synchronization.
9. RETURNING for generated IDs.
10. A multi-statement transaction.

### Questions

1. What is a CTE?
2. What is a recursive CTE?
3. What is an anchor member?
4. What is a recursive member?
5. What is a window function?
6. Explain PARTITION BY.
7. Compare RANK and DENSE_RANK.
8. What does LAG do?
9. What is a correlated subquery?
10. What is EXISTS?
11. What is UPSERT?
12. What is RETURNING?

### Completion checklist

- [ ] CTEs implemented.
- [ ] Recursive CTEs understood.
- [ ] Window functions implemented.
- [ ] Ranking functions understood.
- [ ] LAG and LEAD practiced.
- [ ] CASE practiced.
- [ ] Subqueries practiced.
- [ ] EXISTS and NOT EXISTS practiced.
- [ ] UPSERT practiced.
- [ ] RETURNING practiced.

---

# 📘 CHAPTER 05 — JSONB & FLEXIBLE DATA MODELLING

Relational databases are excellent at managing structured information.

But real applications sometimes contain information whose shape varies.

Imagine student profiles.

One student has:

```json
{
  "github": "aman-dev",
  "portfolio": "example.com",
  "skills": ["C", "C++", "Python"]
}
```

Another has:

```json
{
  "github": "rahul-code",
  "skills": ["Java", "SQL"]
}
```

A third may have additional social profiles.

Should we keep adding new columns for every optional field?

Not necessarily.

JSONB can help.

# 5.1 What Is JSON?

JSON stands for JavaScript Object Notation.

It is a structured text format used to represent information.

JSON supports:

- Objects.
- Arrays.
- Strings.
- Numbers.
- Booleans.
- Null.

Example:

```json
{
  "name": "Aman",
  "age": 20,
  "active": true,
  "skills": ["C", "C++", "Python"]
}
```

### Object

An object contains key-value pairs.

### Array

An array contains an ordered list of values.

### Nested object

An object may contain another object.

Example:

```json
{
  "name": "Aman",
  "address": {
    "city": "Varanasi",
    "country": "India"
  }
}
```

---

# 5.2 What Is JSONB?

JSONB is a database data type for storing JSON data in a binary-oriented representation.

It is designed for efficient processing and querying of JSON values.

In CockroachDB:

```sql
CREATE TABLE student_profiles (
    student_id UUID PRIMARY KEY,
    profile JSONB
);
```

Insert:

```sql
INSERT INTO student_profiles
VALUES (
    gen_random_uuid(),
    '{
       "github": "aman-dev",
       "skills": ["C", "C++", "Python"]
     }'
);
```

### JSON vs JSONB

These terms are not identical in every database.

In PostgreSQL-compatible systems, JSON and JSONB have different storage and processing characteristics.

CockroachDB's JSONB implementation should be understood according to its own documented behaviour.

Do not assume every PostgreSQL JSONB function or operator is supported identically.

---

# 5.3 Why Use JSONB?

JSONB is useful when:

- Fields are optional.
- Data structures vary between records.
- You integrate with external APIs.
- You store configuration.
- You store flexible metadata.

Example:

```sql
CREATE TABLE integrations (
    integration_id UUID PRIMARY KEY,
    provider STRING NOT NULL,
    configuration JSONB NOT NULL
);
```

One integration may have:

```json
{
  "endpoint": "https://example.com",
  "retry_limit": 3
}
```

Another may have:

```json
{
  "endpoint": "https://another.example",
  "region": "asia-south1",
  "timeout": 30
}
```

This flexibility can be useful.

---

# 5.4 Extracting JSONB Values

Suppose:

```json
{
  "github": "aman-dev",
  "experience": 2
}
```

You may want to retrieve the GitHub value.

CockroachDB supports JSONB extraction operators and functions.

A common conceptual example:

```sql
SELECT profile -> 'github'
FROM student_profiles;
```

The `->` operator extracts a JSON value.

The text-extraction operator `->>` returns a text representation of the selected value where supported.

Example:

```sql
SELECT profile ->> 'github'
FROM student_profiles;
```

### JSON value vs text value

A JSON string is still a JSON value.

A text extraction returns ordinary SQL text.

This distinction matters when comparing values or using them in other SQL expressions.

---

# 5.5 Updating JSONB

JSONB can be manipulated using supported JSON functions and operators.

For example, CockroachDB provides JSONB manipulation functions such as `jsonb_set` for setting values.

Conceptual example:

```sql
UPDATE student_profiles
SET profile = jsonb_set(
    profile,
    '{github}',
    '"aman-singh"'
)
WHERE student_id = '00000000-0000-0000-0000-000000000101';
```

Notice:

```text
'{github}'
```

identifies the path.

```text
'"aman-singh"'
```

is a JSON string representation.

JSON values must be encoded correctly.

A common mistake is forgetting that JSON strings need quotation marks inside the JSON representation.

---

# 5.6 JSONB vs Relational Columns

Consider:

```sql
CREATE TABLE students (
    student_id UUID PRIMARY KEY,
    name STRING,
    email STRING,
    branch STRING,
    profile JSONB
);
```

What should be stored in JSONB?

Potentially:

- Optional social links.
- Flexible preferences.
- External profile metadata.

What should usually remain relational?

- Student ID.
- Email.
- Department.
- Enrollment relationships.
- Payment amount.
- Required business attributes.

Why?

Because relational columns support predictable:

- Constraints.
- Indexing.
- Joins.
- Type enforcement.
- Schema-level integrity.

**JSONB provides flexibility, not an excuse to abandon database design.**

---

# 5.7 Indexing JSONB

When JSONB values need efficient searching, suitable indexing may help.

CockroachDB supports inverted indexing for supported JSONB queries.

Example:

```sql
CREATE INVERTED INDEX student_profile_idx
ON student_profiles(profile);
```

This can support appropriate JSONB containment and related search operations.

The exact index usefulness depends on the query operator and the data shape.

Always test the actual query plan.

---

# 5.8 JSONB Security

Flexible data can accidentally become a place for unvalidated user input.

Suppose a profile contains:

```json
{
  "role": "admin"
}
```

Never assume that a user-supplied JSON field should grant administrative privileges.

Authorization must be enforced by trusted application logic and database permissions.

Also consider:

- Maximum document size.
- Schema validation.
- Sensitive fields.
- Query complexity.
- Index size.
- Data retention.

---

# 5.9 Practical JSONB Lab

Create:

```sql
CREATE TABLE developer_profiles (
    profile_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name STRING NOT NULL,
    metadata JSONB NOT NULL
);
```

Insert:

```sql
INSERT INTO developer_profiles (
    name,
    metadata
)
VALUES (
    'Aman',
    '{
      "github": "aman-dev",
      "skills": ["C", "C++", "Python"],
      "experience_years": 1,
      "preferences": {
        "theme": "dark",
        "editor": "VS Code"
      }
    }'
);
```

Retrieve:

```sql
SELECT
    name,
    metadata ->> 'github'
FROM developer_profiles;
```

Update a field:

```sql
UPDATE developer_profiles
SET metadata = jsonb_set(
    metadata,
    '{preferences,theme}',
    '"light"'
)
WHERE name = 'Aman';
```

Explore supported JSONB operators and functions in the current documentation.

---

## Chapter 05 — Questions

1. What is JSON?
2. What is JSONB?
3. What is an object?
4. What is an array?
5. Why use JSONB?
6. Why should required business fields remain relational?
7. What is JSON extraction?
8. What is the difference between JSON value and extracted text?
9. What does jsonb_set do?
10. How can inverted indexes help JSONB queries?
11. What security risks arise from unvalidated JSON?

### Completion checklist

- [ ] JSON structure understood.
- [ ] JSONB understood.
- [ ] JSONB insertion practiced.
- [ ] Extraction practiced.
- [ ] JSONB updates practiced.
- [ ] Relational versus flexible modelling understood.
- [ ] JSONB indexing understood.
- [ ] JSONB validation and security understood.

---

# 📘 CHAPTER 06 — SCHEMA EVOLUTION & ONLINE MIGRATIONS

Imagine your application has been running for six months.

Your students table looks like:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name STRING
);
```

Now the college wants email addresses.

You need:

```sql
ALTER TABLE students
ADD COLUMN email STRING;
```

This is a schema change.

But production databases are not empty playgrounds.

They contain live data and serve active application requests.

Changing the schema incorrectly can break applications.

Let's understand safe schema evolution.

# 6.1 What Is a Schema?

A schema defines the structure of database objects.

It includes:

- Tables.
- Columns.
- Data types.
- Constraints.
- Indexes.
- Relationships.
- Other database objects.

A schema describes how data is organized.

---

# 6.2 What Is Schema Evolution?

Schema evolution means changing a database's structure over time as application requirements change.

Examples:

- Adding a column.
- Removing a column.
- Changing a data type.
- Creating an index.
- Adding a constraint.
- Renaming a column.
- Creating a new table.

The difficulty is maintaining compatibility between:

1. Existing stored data.
2. Running database nodes.
3. Application versions.
4. New schema definitions.

---

# 6.3 What Is a Database Migration?

A migration is a controlled, versioned change to a database schema or data.

Example:

```text
Migration 001:
Create students table.

Migration 002:
Add email column.

Migration 003:
Create email index.

Migration 004:
Add email uniqueness.
```

Migrations make database changes repeatable and trackable.

### Why version migrations?

Suppose your application has 20 deployments.

Without migration tracking, you may not know which database changes have already been applied.

A migration system records applied migration versions.

---

# 6.4 What Is an Online Schema Change?

An online schema change modifies the database structure while the cluster continues serving application traffic.

CockroachDB has a built-in online schema-change mechanism.

This is important because large database tables may contain millions or billions of rows.

Stopping the application for every schema change would be operationally expensive.

CockroachDB uses background schema-change jobs and a multi-version approach to coordinate schema transitions.

### What is a background job?

A background job is work performed asynchronously outside the immediate client request.

The database accepts the schema change and performs the required work through an internal job mechanism.

### What is backfill?

Backfill means populating or updating data structures for existing rows after a schema change.

Example:

You create a new index.

Existing rows must be represented in that index.

The database performs work to build the index from existing data.

This is index backfill.

---

# 6.5 Why Schema Changes Need Multiple Versions

Suppose a cluster has three nodes.

```text
NODE 1 -> OLD SCHEMA
NODE 2 -> OLD SCHEMA
NODE 3 -> OLD SCHEMA
```

You add a column.

The nodes may not all transition to the new schema at exactly the same instant.

During a distributed schema change, different nodes can temporarily use different compatible schema versions.

CockroachDB's schema-change protocol coordinates this transition while preserving consistency.

This is why schema changes are not always simple instantaneous edits to metadata.

---

# 6.6 Expand-and-Contract Migration

Expand-and-contract is a safe application deployment strategy for schema evolution.

Suppose we want to rename:

```text
student_name
```

to:

```text
full_name
```

Directly renaming the column may break older application versions.

Instead:

### Step 1 — Expand

Add the new column.

```sql
ALTER TABLE students
ADD COLUMN full_name STRING;
```

### Step 2 — Dual Write

Temporarily make the application write both old and new columns.

### Step 3 — Backfill

Copy old data into the new column.

```sql
UPDATE students
SET full_name = student_name
WHERE full_name IS NULL;
```

### Step 4 — Read New Column

Deploy application code that reads `full_name`.

### Step 5 — Stop Old Writes

Once every application instance uses the new field, stop writing `student_name`.

### Step 6 — Contract

Remove the old column after verifying that no active application version depends on it.

```sql
ALTER TABLE students
DROP COLUMN student_name;
```

### Why is this useful?

Because application deployment and database schema evolution do not always happen simultaneously.

Expand-and-contract allows multiple application versions to coexist during a migration.

---

# 6.7 Migration Ordering

A good migration sequence is:

```text
CREATE
   |
   v
BACKFILL
   |
   v
VALIDATE
   |
   v
SWITCH APPLICATION
   |
   v
REMOVE OLD STRUCTURE
```

But this order is not universal.

For example, adding a NOT NULL constraint may require first ensuring every existing row contains a valid value.

A safe migration considers existing data, application compatibility, and failure recovery.

---

# 6.8 What Are Schema Change Jobs?

CockroachDB performs many schema changes through internal jobs.

You can inspect jobs using:

```sql
SHOW JOBS;
```

Or query relevant job information through the documented job interfaces.

A job can have states such as:

- Pending.
- Running.
- Paused.
- Succeeded.
- Failed.
- Canceled.

Exact states and visibility depend on job type and release.

### Why inspect jobs?

A schema change may take time because it must process existing data.

The job interface helps operators understand progress and diagnose problems.

---

# 6.9 What Is a Migration Tool?

A migration tool manages schema changes from application development and deployment workflows.

Examples include:

- Flyway.
- Liquibase.
- Alembic.

### Flyway

A database migration tool that applies versioned SQL migrations.

### Liquibase

A database change-management tool supporting declarative and versioned changes.

### Alembic

A migration tool commonly used with SQLAlchemy in Python applications.

We will use Alembic in the Python integration chapter.

### Important

A migration tool does not replace CockroachDB's internal schema-change mechanism.

The tool manages which migration statements should run.

CockroachDB executes those statements and manages its internal schema-change work.

---

# 6.10 Migration Safety Checklist

Before deploying a migration:

1. Understand the existing schema.
2. Inspect existing data.
3. Test the migration on representative data.
4. Check application compatibility.
5. Estimate operational cost.
6. Understand whether backfill is required.
7. Verify constraints.
8. Monitor schema-change jobs.
9. Prepare a recovery strategy.
10. Avoid destructive changes until dependent application versions are removed.

---

## Chapter 06 — Practical Lab

Add a new field:

```sql
ALTER TABLE students
ADD COLUMN phone STRING;
```

Inspect:

```sql
SHOW COLUMNS FROM students;
```

Create an index:

```sql
CREATE INDEX students_phone_idx
ON students(phone);
```

Inspect jobs:

```sql
SHOW JOBS;
```

Now design an expand-and-contract migration for:

```text
old column: student_name
new column: full_name
```

Document the migration steps.

### Questions

1. What is a schema?
2. What is schema evolution?
3. What is a migration?
4. What is an online schema change?
5. What is a background job?
6. What is backfill?
7. Why can nodes temporarily use different compatible schema versions?
8. What is expand-and-contract?
9. Why is dual writing sometimes required?
10. What is a migration tool?
11. How is a migration tool different from the database schema-change engine?

### Completion checklist

- [ ] Schema evolution understood.
- [ ] Migrations understood.
- [ ] Online schema changes understood.
- [ ] Backfill understood.
- [ ] Schema-change jobs inspected.
- [ ] Expand-and-contract understood.
- [ ] Migration ordering designed.
- [ ] Migration safety checklist completed.

---

# 📘 CHAPTER 07 — APPLICATION INTEGRATION WITH PYTHON

Now let's connect an actual application to CockroachDB.

Because a database is useful only when applications can communicate with it.

We will use Python.

# 7.1 What Is a Database Driver?

A database driver is a software library that allows an application to communicate with a database.

It handles things such as:

- Network connections.
- Authentication.
- SQL requests.
- Parameter binding.
- Result retrieval.
- Transaction operations.
- Error reporting.

For CockroachDB, PostgreSQL-compatible drivers are commonly used.

Examples:

- psycopg.
- asyncpg.
- SQLAlchemy's supported PostgreSQL-compatible dialect integration.

Always check the compatibility and feature limitations of the specific driver version.

---

# 7.2 What Is a Connection?

A database connection is a communication session between an application and a database server.

Example:

```text
PYTHON APPLICATION
       |
       v
DATABASE DRIVER
       |
       v
NETWORK CONNECTION
       |
       v
COCKROACHDB
```

A connection allows the application to send SQL and receive results.

Opening a new connection for every individual query is usually inefficient.

Why?

Because connection establishment involves:

- Network setup.
- Authentication.
- TLS negotiation when enabled.
- Session initialization.

Connection pooling helps reuse connections.

We will understand that in Chapter 08.

---

# 7.3 Installing Python Dependencies

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it.

Linux:

```bash
source .venv/bin/activate
```

Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Install dependencies:

```bash
pip install "psycopg[binary]" sqlalchemy
```

A virtual environment isolates project dependencies from the system Python installation.

This prevents dependency conflicts between different projects.

---

# 7.4 Connecting with psycopg

Create:

```text
database.py
```

Example:

```python
import psycopg

DATABASE_URL = (
    "postgresql://root@localhost:26257/"
    "college?sslmode=disable"
)

with psycopg.connect(DATABASE_URL) as connection:
    with connection.cursor() as cursor:
        cursor.execute("SELECT version()")

        result = cursor.fetchone()

        print(result)
```

### What is psycopg?

Psycopg is a Python PostgreSQL database adapter.

It communicates with PostgreSQL-compatible servers using the PostgreSQL protocol.

### What is a cursor?

A cursor is an object used to execute SQL statements and retrieve their results.

Example:

```python
cursor.execute(
    "SELECT * FROM students"
)
```

Then:

```python
rows = cursor.fetchall()
```

### What does fetchone do?

Retrieves one row from the result.

### What does fetchall do?

Retrieves all remaining result rows.

For large result sets, fetching everything into memory may be undesirable.

Use pagination or suitable streaming/batched retrieval patterns.

---

# 7.5 Parameterized Queries

Never build SQL by blindly concatenating user input.

Unsafe:

```python
email = input("Email: ")

query = (
    "SELECT * FROM students "
    f"WHERE email = '{email}'"
)

cursor.execute(query)
```

An attacker could supply SQL-like input that changes the meaning of the statement.

Safe:

```python
email = input("Email: ")

cursor.execute(
    """
    SELECT *
    FROM students
    WHERE email = %s
    """,
    (email,)
)
```

The driver sends the parameter separately.

### Important

Parameters represent values.

They do not generally represent SQL identifiers such as table names or column names.

For dynamic identifiers, use the driver's safe identifier-composition facilities or an explicit allowlist.

---

# 7.6 Building a Repository Layer

A repository is an application component that organizes data-access logic.

Instead of writing SQL inside every API route, create a dedicated data-access module.

Example:

```text
app/
  |
  +---- database.py
  |
  +---- repositories/
  |        |
  |        +---- students.py
  |
  +---- services/
  |
  +---- routes/
```

`students.py`:

```python
def get_student_by_id(cursor, student_id):
    cursor.execute(
        """
        SELECT student_id, full_name, email
        FROM students
        WHERE student_id = %s
        """,
        (student_id,)
    )

    return cursor.fetchone()
```

### Why use a repository?

It separates database access from application business logic.

Benefits:

- Easier testing.
- Less duplicated SQL.
- Centralized data-access rules.
- Cleaner application structure.

A repository is an architectural pattern, not a CockroachDB-specific feature.

---

# 7.7 Using SQLAlchemy

SQLAlchemy is a Python SQL toolkit and ORM.

It provides:

- SQL construction.
- Connection management.
- Transactions.
- ORM mapping.
- Database abstractions.

Example:

```python
from sqlalchemy import create_engine, text

DATABASE_URL = (
    "postgresql+psycopg://root@localhost:26257/"
    "college?sslmode=disable"
)

engine = create_engine(DATABASE_URL)

with engine.connect() as connection:
    result = connection.execute(
        text("SELECT version()")
    )

    print(result.fetchone())
```

### What is an engine?

In SQLAlchemy, an engine is the central object managing database connectivity and dialect behaviour.

It typically owns or uses a connection pool.

### What is a dialect?

A dialect describes how SQLAlchemy communicates with a particular database family.

It handles database-specific SQL and driver integration.

### What is an ORM model?

An ORM model represents a database table through a programming-language class.

Example:

```python
from sqlalchemy.orm import DeclarativeBase
from sqlalchemy.orm import Mapped
from sqlalchemy.orm import mapped_column
from sqlalchemy import String

class Base(DeclarativeBase):
    pass


class Student(Base):
    __tablename__ = "students"

    student_id: Mapped[int] = mapped_column(
        primary_key=True
    )

    full_name: Mapped[str] = mapped_column(
        String,
        nullable=False
    )
```

The ORM maps the `Student` class to the `students` table.

### Does ORM mean we no longer need SQL?

Absolutely not.

An ORM may generate SQL, but understanding the generated SQL is essential for performance and correctness.

---

# 7.8 Building a Student Service

Let's implement a simple service.

```python
from sqlalchemy import text

def create_student(
    connection,
    student_id,
    full_name,
    email,
    branch
):
    connection.execute(
        text("""
            INSERT INTO students (
                student_id,
                full_name,
                email,
                branch,
                admission_year
            )
            VALUES (
                :student_id,
                :full_name,
                :email,
                :branch,
                :admission_year
            )
        """),
        {
            "student_id": student_id,
            "full_name": full_name,
            "email": email,
            "branch": branch,
            "admission_year": 2025
        }
    )
```

Named parameters improve readability.

The SQLAlchemy `text()` construct allows explicitly written SQL statements with bound parameters.

---

# 7.9 Using FastAPI

FastAPI is a Python framework for building APIs.

An API allows one software system to communicate with another through defined endpoints.

Example:

```text
FRONTEND
   |
   | HTTP REQUEST
   v
FASTAPI
   |
   v
SERVICE LAYER
   |
   v
DATABASE REPOSITORY
   |
   v
COCKROACHDB
```

Example endpoint:

```python
from fastapi import FastAPI
from sqlalchemy import text

app = FastAPI()

@app.get("/students/{student_id}")
def get_student(student_id: int):
    with engine.connect() as connection:
        result = connection.execute(
            text("""
                SELECT student_id, full_name, email
                FROM students
                WHERE student_id = :student_id
            """),
            {"student_id": student_id}
        )

        row = result.mappings().first()

        if row is None:
            return {"error": "Student not found"}

        return dict(row)
```

This is a simple teaching example.

A real production API also needs:

- Authentication.
- Authorization.
- Input validation.
- Error handling.
- Logging.
- Connection lifecycle management.
- Transaction management.
- Secure configuration.

---

# 7.10 Database Configuration

Do not hardcode production database credentials in source code.

Use environment variables.

Example:

```python
import os

DATABASE_URL = os.environ["DATABASE_URL"]
```

### What is an environment variable?

An environment variable is a configuration value supplied to a process through its operating environment.

Examples:

```text
DATABASE_URL
DATABASE_USER
DATABASE_PASSWORD
```

### What is a secret?

A secret is sensitive configuration information.

Examples:

- Password.
- API key.
- Private certificate key.

Secrets should be stored using suitable secret-management mechanisms.

Never commit production credentials to GitHub.

---

## Chapter 07 — Practical Lab

Build:

1. Python database connection.
2. Student repository.
3. Student service.
4. FastAPI endpoint.
5. Parameterized SELECT.
6. Parameterized INSERT.
7. Transactional UPDATE.
8. Error handling.
9. Environment-based configuration.

### Questions

1. What is a database driver?
2. What is psycopg?
3. What is a cursor?
4. What is a connection?
5. Why use parameterized SQL?
6. What is SQLAlchemy?
7. What is an ORM?
8. What is a repository layer?
9. What is FastAPI?
10. Why should credentials not be hardcoded?

### Completion checklist

- [ ] Python environment configured.
- [ ] Driver installed.
- [ ] CockroachDB connection established.
- [ ] Parameterized SQL implemented.
- [ ] Repository created.
- [ ] SQLAlchemy connection tested.
- [ ] FastAPI endpoint implemented.
- [ ] Environment configuration implemented.
- [ ] Credentials handled safely.

---

# 📘 CHAPTER 08 — CONNECTION MANAGEMENT & TRANSACTION ENGINEERING

A database application can be logically correct and still perform terribly because of bad connection management.

Let's understand the problem.

# 8.1 Why Not Open a New Connection for Every Query?

Imagine an API receiving 1,000 requests per second.

Every request opens a new database connection.

Then closes it.

Then opens another.

This creates unnecessary connection overhead.

A connection may require:

- TCP setup.
- TLS negotiation.
- Authentication.
- Session initialization.
- Network resources.
- Database-side connection management.

Repeated connection creation can waste resources.

---

# 8.2 What Is Connection Pooling?

Connection pooling maintains a reusable collection of database connections.

Instead of creating a new connection for every request, the application borrows an available connection from the pool.

```text
          APPLICATION REQUESTS
             |   |   |
             v   v   v

          CONNECTION POOL
          +-------------+
          | Connection 1|
          | Connection 2|
          | Connection 3|
          | Connection 4|
          +-------------+
                 |
                 v
             DATABASE
```

### Why is pooling useful?

- Reduces connection-establishment overhead.
- Controls connection usage.
- Improves resource management.
- Supports concurrent application requests.

### What is pool size?

Pool size is the number of connections a pool maintains or permits under its configuration.

Too small:

- Requests may wait for available connections.

Too large:

- The database may become overloaded.
- Memory and resource usage may increase.

---

# 8.3 Pool Configuration

SQLAlchemy example:

```python
engine = create_engine(
    DATABASE_URL,
    pool_size=10,
    max_overflow=5,
    pool_timeout=30,
    pool_recycle=1800
)
```

Let's explain.

### `pool_size`

The normal number of persistent pooled connections.

### `max_overflow`

The number of additional temporary connections permitted beyond the base pool size.

### `pool_timeout`

How long a request waits for a connection before timing out.

### `pool_recycle`

A setting that controls recycling connections after a specified age.

Exact behaviour depends on SQLAlchemy's pool configuration.

### Important

A pool of 10 in each of 20 application processes could permit substantially more than 10 total connections.

Always calculate total possible connections across all application instances.

---

# 8.4 What Is Connection Saturation?

Connection saturation occurs when all available connections are occupied and new requests must wait.

Example:

```text
POOL SIZE = 10

10 CONNECTIONS BUSY

NEW REQUEST
    |
    v
WAITS FOR CONNECTION
```

This creates application latency.

Possible solutions:

- Reduce unnecessarily long transactions.
- Optimize slow queries.
- Adjust pool size carefully.
- Reduce excessive concurrency.
- Fix connection leaks.
- Improve workload distribution.

Simply increasing pool size can make database overload worse.

---

# 8.5 What Is a Connection Leak?

A connection leak occurs when an application acquires a database connection but fails to return or close it properly.

Example:

```python
connection = engine.connect()

# Query runs.

# Connection never closed.
```

Repeated leaks eventually exhaust the pool.

Safer:

```python
with engine.connect() as connection:
    result = connection.execute(
        text("SELECT 1")
    )
```

The context manager ensures appropriate cleanup.

---

# 8.6 Transaction Retry Engineering

CockroachDB uses SERIALIZABLE isolation by default.

Concurrent transactions may conflict.

Some transactions need to be retried.

We learned why in Module 01.

Now let's implement the application-side pattern.

### Why does a retry happen?

Imagine:

Transaction A:

```text
Read balance = 1000
```

Transaction B:

```text
Update balance = 1500
Commit
```

Transaction A attempts a write based on the earlier read.

The database may discover that the transaction cannot safely commit at its original position in the serial order.

It may return a retryable serialization error.

### What should the application do?

Restart the entire transaction.

---

# 8.7 Automatic Retry Pattern

A simplified Python example using a transaction callback:

```python
import random
import time

def run_with_retry(operation, max_attempts=5):
    for attempt in range(max_attempts):
        try:
            return operation()

        except RetryableTransactionError:
            if attempt == max_attempts - 1:
                raise

            delay = min(
                0.1 * (2 ** attempt),
                2.0
            )

            delay += random.uniform(0, 0.1)

            time.sleep(delay)
```

This is illustrative.

The real implementation must identify CockroachDB's retryable SQLSTATE/error condition using the chosen driver and follow the driver's documented transaction API.

### Why use exponential backoff?

If many transactions fail simultaneously, immediate retries may create another burst of contention.

Backoff spreads retry attempts over time.

### Why use jitter?

Jitter adds randomness to retry delays.

Without jitter, many clients may retry at exactly the same intervals.

This can create synchronized traffic spikes.

---

# 8.8 Retry the Entire Transaction

Incorrect pattern:

```python
# First attempt:
read balance

# Conflict happens.

# Retry only the UPDATE.
```

Why dangerous?

Because the decision was made using the original read.

That read may no longer be valid.

Correct conceptual pattern:

```text
START TRANSACTION
       |
       v
READ CURRENT DATA
       |
       v
CALCULATE RESULT
       |
       v
WRITE DATA
       |
       v
COMMIT
       |
       +---- RETRYABLE ERROR?
                 |
                 v
          RESTART EVERYTHING
```

---

# 8.9 Transaction Duration

Transaction duration is the amount of time between beginning and completing a transaction.

Long transactions may:

- Hold resources longer.
- Increase contention.
- Increase retry probability.
- Delay transaction completion.
- Increase operational complexity.

Bad pattern:

```text
BEGIN TRANSACTION

Read database.

Call external API.

Wait 10 seconds.

Send email.

Update database.

COMMIT
```

The external calls unnecessarily extend the transaction.

Better design:

- Keep database transactions focused.
- Avoid unnecessary network calls inside transactions.
- Use an outbox for external event delivery where appropriate.
- Make retryable work safe.

---

# 8.10 Optimistic Concurrency Control

Optimistic concurrency control assumes that conflicts may be relatively uncommon.

Instead of locking every record in advance, the system allows transactions to proceed and validates whether their operations can safely commit.

CockroachDB's serializable transaction model uses concurrency-control mechanisms to detect and resolve conflicting operations.

### What is pessimistic locking?

Pessimistic locking attempts to prevent conflicting changes by acquiring locks before performing operations.

### What is optimistic control?

Optimistic control allows more concurrency and detects conflicts through validation or transaction coordination.

Different systems and operations combine these mechanisms differently.

Do not assume CockroachDB's concurrency control is simply "no locks."

---

# 8.11 SELECT FOR UPDATE

Sometimes applications need to lock selected rows to coordinate business operations.

Example:

```sql
BEGIN;

SELECT *
FROM accounts
WHERE account_id = 101
FOR UPDATE;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 101;

COMMIT;
```

`FOR UPDATE` requests locking behaviour for the selected rows, subject to CockroachDB's supported semantics and transaction isolation.

### Why use it?

It can help coordinate workflows where an application must read a row and then update it without another conflicting operation proceeding independently.

### Is it always required?

No.

The database's serializable transaction mechanisms already provide strong correctness guarantees.

Use explicit locking when the application workflow benefits from the intended locking semantics, not as a universal performance or correctness shortcut.

---

# 8.12 Idempotency and Payments

Suppose a user clicks "Pay" twice.

The application sends two requests.

Both may reach the server.

How do we prevent duplicate payment processing?

Use an idempotency key.

Schema:

```sql
CREATE TABLE payment_requests (
    request_id UUID PRIMARY KEY,
    user_id UUID NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    status STRING NOT NULL
);
```

When a request arrives:

1. Generate or receive a unique request ID.
2. Attempt to create the request record.
3. Enforce uniqueness.
4. If the request already exists, return its existing result.
5. Do not process the same logical payment twice.

The database uniqueness constraint is important because two requests may arrive simultaneously.

A production payment system also needs careful integration with the external payment provider and appropriate reconciliation.

---

# 8.13 What Is a Transactional Outbox?

We briefly introduced the outbox pattern earlier.

Now let's understand it properly.

Suppose:

1. Student enrolls in a course.
2. Database records the enrollment.
3. Application must send a notification.

Problem:

What if the database commits but the application crashes before sending the notification?

The enrollment exists.

The notification is lost.

The transactional outbox solves this coordination problem.

### Outbox table

```sql
CREATE TABLE outbox_events (
    event_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_type STRING NOT NULL,
    payload JSONB NOT NULL,
    created_at TIMESTAMPTZ DEFAULT now(),
    published_at TIMESTAMPTZ
);
```

Now:

```sql
BEGIN;

INSERT INTO enrollments (
    student_id,
    course_id
)
VALUES (
    101,
    10
);

INSERT INTO outbox_events (
    event_type,
    payload
)
VALUES (
    'STUDENT_ENROLLED',
    '{"student_id":101,"course_id":10}'
);

COMMIT;
```

Both database changes commit together.

A background worker reads unpublished outbox events and sends them to an external message system.

### What is at-least-once delivery?

At-least-once delivery means an event may be delivered more than once, but the system attempts not to lose it.

The consumer must therefore handle duplicates.

### What is deduplication?

Deduplication identifies repeated messages and ensures they do not produce repeated business effects.

A consumer can store processed event IDs.

---

## Chapter 08 — Practical Lab

Build:

- SQLAlchemy connection pool.
- Safe connection cleanup.
- Transaction wrapper.
- Retry handling.
- Exponential backoff.
- Payment idempotency table.
- Transactional outbox.
- Outbox worker.

### Questions

1. What is connection pooling?
2. What is connection saturation?
3. What is a connection leak?
4. Why can too many connections hurt performance?
5. Why retry the entire transaction?
6. What is exponential backoff?
7. What is jitter?
8. What is optimistic concurrency control?
9. What is pessimistic locking?
10. What does SELECT FOR UPDATE do?
11. What is an idempotency key?
12. What is a transactional outbox?
13. What is at-least-once delivery?
14. What is deduplication?

### Completion checklist

- [ ] Connection pooling implemented.
- [ ] Pool sizing understood.
- [ ] Connection leaks understood.
- [ ] Transaction retries implemented.
- [ ] Backoff and jitter understood.
- [ ] Concurrency control understood.
- [ ] Explicit locking understood.
- [ ] Idempotency implemented.
- [ ] Transactional outbox implemented.

---

# 📘 CHAPTER 09 — DISTRIBUTED KEY DESIGN & HOTSPOT ENGINEERING

Now let's return to a major distributed database problem.

Imagine your application receives 20,000 new student registrations every minute.

The student IDs are:

```text
100001
100002
100003
100004
100005
...
```

New records continually arrive near the end of the keyspace.

That may concentrate write activity.

This is called a hotspot.

# 9.1 What Is a Hotspot?

A hotspot is a database resource or key range receiving a disproportionate share of workload.

Examples:

- One heavily accessed range.
- One popular row.
- One index region receiving most writes.
- One overloaded node.

A hotspot can cause:

- Increased latency.
- Reduced throughput.
- Contention.
- Uneven resource usage.
- Poor scaling.

### What is throughput?

Throughput measures how much work a system completes per unit of time.

For example:

```text
10,000 database operations per second
```

is a throughput measurement.

### What is latency?

Latency measures the time required for an operation to complete.

Throughput and latency are related but different.

A system can have high throughput and still provide poor latency to individual requests.

---

# 9.2 Why Sequential Keys Can Create Hotspots

Suppose a primary index is ordered by a sequential integer.

New rows are inserted at increasingly large key values.

Conceptually:

```text
RANGE A
[1 -------- 100000]

RANGE B
[100001 --- 200000]

RANGE C
[200001 --- 300000]
```

If all new writes target the newest values, the latest range may receive disproportionate traffic.

This is a write hotspot.

### Important nuance

Sequential keys are not automatically bad.

For small workloads, they can be perfectly suitable.

Hotspots depend on:

- Insert rate.
- Range distribution.
- Index structure.
- Number of nodes.
- Workload concentration.
- CockroachDB's automatic range management.

---

# 9.3 Randomized Keys

One approach is to distribute writes using identifiers that are less sequential.

UUID v4 is one example.

```sql
CREATE TABLE events (
    event_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_data JSONB
);
```

Random identifiers can distribute writes across keyspace regions.

But there are trade-offs.

Random key ordering can reduce locality for certain scans.

For example, finding the newest 100 events may require a separate time-oriented index.

This is why a good schema often uses different keys for identity and access patterns.

---

# 9.4 Composite Keys

A composite key contains multiple columns.

Example:

```sql
CREATE TABLE attendance (
    student_id INT,
    attendance_date DATE,
    status STRING,

    PRIMARY KEY (
        student_id,
        attendance_date
    )
);
```

This organizes attendance by student and date.

It can be useful for queries such as:

```sql
SELECT *
FROM attendance
WHERE student_id = 101
ORDER BY attendance_date DESC;
```

However, if nearly all writes target one particular leading key, the index may still experience concentrated traffic.

Composite key design must match the workload.

---

# 9.5 Hash-Sharded Indexes

We discussed these in Chapter 02.

Now let's understand their role in distributed engineering.

A hash-sharded index introduces a hash-derived component into the index key to distribute sequential values across buckets.

Conceptually:

```text
SEQUENTIAL ID
     |
     v
HASH FUNCTION
     |
     v
HASH BUCKET
     |
     v
DISTRIBUTED KEYSPACE
```

This can spread sequential writes.

### Trade-off

The database may need to access multiple buckets for certain ordered queries.

So a solution that improves writes may make some reads more complicated.

This is a classic engineering trade-off.

---

# 9.6 What Is a Hot Row?

A hot row is a single database record that receives a very large number of concurrent reads or writes.

Example:

```sql
UPDATE global_counter
SET count = count + 1
WHERE counter_id = 1;
```

If thousands of requests update the same row, that row becomes a contention point.

### Why is this harmful?

All those operations compete over the same logical record.

The database must coordinate them.

This can limit throughput.

### Possible solutions

- Shard the counter across multiple rows.
- Batch updates.
- Use asynchronous aggregation.
- Reduce unnecessary writes.
- Reconsider whether the counter must be updated synchronously.

---

# 9.7 Sharded Counters

Suppose one counter is updated by every application request.

Instead of:

```text
COUNTER 1
```

Create:

```text
COUNTER 1
COUNTER 2
COUNTER 3
COUNTER 4
COUNTER 5
```

Each request updates one selected counter shard.

The total is calculated by summing the shards.

Example:

```sql
SELECT SUM(count)
FROM counter_shards;
```

### What is a shard?

A shard is a portion of a dataset or workload assigned to a separate partition.

In application-level sharding, developers explicitly distribute records across partitions.

CockroachDB also distributes data automatically using ranges, but an application-level sharded-counter design is a different concept.

### Trade-off

- More complex updates.
- More complex reads.
- Better distribution for some write-heavy workloads.

---

# 9.8 What Is a Hot Index?

An index becomes hot when many operations concentrate on a small portion of its keyspace.

This may happen even if the primary table is distributed well.

For example:

A table has a random UUID primary key.

But it also has a sequential secondary index:

```sql
CREATE INDEX events_created_at_idx
ON events(created_at);
```

If all new records have timestamps near the current time, writes may concentrate near the newest index region.

A well-designed primary key does not automatically eliminate hotspots in secondary indexes.

---

# 9.9 Measuring Hotspots

CockroachDB provides operational metrics and administrative information that help identify uneven load.

You should investigate:

- Range-level traffic.
- Node CPU usage.
- Disk activity.
- SQL latency.
- Contention.
- Replication activity.
- Storage distribution.

The DB Console and documented metrics interfaces are useful starting points.

Do not diagnose a hotspot merely because one query is slow.

A slow query may instead result from:

- Missing indexes.
- Large result sets.
- Expensive joins.
- Connection saturation.
- Network latency.
- Lock contention.
- Poor query plans.

---

# 9.10 Distributed Key Design Lab

Create a sequential-ID workload.

```sql
CREATE TABLE sequential_events (
    event_id INT PRIMARY KEY,
    event_time TIMESTAMPTZ DEFAULT now(),
    payload STRING
);
```

Create a UUID-based workload.

```sql
CREATE TABLE uuid_events (
    event_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_time TIMESTAMPTZ DEFAULT now(),
    payload STRING
);
```

Create a time index:

```sql
CREATE INDEX uuid_events_time_idx
ON uuid_events(event_time DESC);
```

Generate representative inserts.

Compare:

- Write latency.
- Index distribution.
- Range distribution.
- Query performance.
- Storage overhead.

Do not assume UUID is always superior.

Measure both designs under a representative workload.

---

## Chapter 09 — Questions

1. What is a hotspot?
2. What is a hot range?
3. What is a hot row?
4. What is a hot index?
5. Why can sequential keys concentrate writes?
6. How can UUIDs help?
7. What is the trade-off of random identifiers?
8. What is a composite key?
9. What is a hash-sharded index?
10. What is a sharded counter?
11. Why can a secondary index become hot even when the primary index is well distributed?
12. How do you distinguish a hotspot from a slow query?

### Completion checklist

- [ ] Hotspots understood.
- [ ] Sequential-key risks understood.
- [ ] UUID strategies compared.
- [ ] Composite key design practiced.
- [ ] Hash sharding understood.
- [ ] Hot rows understood.
- [ ] Sharded counters understood.
- [ ] Hot indexes understood.
- [ ] Workload investigation performed.

---

# 📘 CHAPTER 10 — QUERY PERFORMANCE & WORKLOAD ENGINEERING

Now let's make our application perform better under realistic workloads.

# 10.1 What Is Workload Engineering?

Workload engineering is the process of understanding, measuring, and tuning how an application uses database resources.

A workload includes:

- Reads.
- Writes.
- Transactions.
- Joins.
- Aggregations.
- Concurrent requests.
- Background jobs.

You must understand the workload before optimizing the database.

---

# 10.2 OLTP vs OLAP

Two important workload categories are OLTP and OLAP.

### OLTP — Online Transaction Processing

OLTP systems handle frequent operational transactions.

Examples:

- Payments.
- Orders.
- Student registrations.
- Inventory updates.
- User profile changes.

Characteristics:

- Many relatively small transactions.
- Frequent reads and writes.
- Low-latency requirements.
- Strong correctness requirements.

CockroachDB is primarily designed for distributed transactional workloads such as OLTP.

### OLAP — Online Analytical Processing

OLAP systems focus on analytical queries.

Examples:

- Historical sales analysis.
- Large reports.
- Data warehouse queries.
- Complex statistical aggregation.

Characteristics:

- Large scans.
- Complex aggregations.
- Analytical joins.
- Large data volumes.

A common architectural approach is to use CockroachDB as the transactional system of record and export or stream data into a dedicated analytical platform.

Do not assume CockroachDB is the best choice for every heavy analytical workload.

---

# 10.3 What Is a System of Record?

A system of record is the authoritative source of truth for a particular category of information.

For example:

CockroachDB may be the authoritative database for:

- Student registrations.
- Enrollments.
- Payments.
- Course records.

An analytical warehouse may contain copies of that data for reporting.

The warehouse is not necessarily the authority for the original transaction.

---

# 10.4 Benchmarking

Benchmarking measures system performance under a defined workload.

A benchmark should specify:

- Dataset size.
- Query mix.
- Read/write ratio.
- Concurrency.
- Hardware.
- Network.
- Cluster topology.
- Warm-up period.
- Measurement duration.

### Why is this necessary?

Suppose someone says:

"My database handles 50,000 queries per second."

That statement is incomplete.

What queries?

How many records?

What hardware?

What latency?

What consistency requirements?

A meaningful benchmark requires reproducible conditions.

---

# 10.5 What Is Concurrency?

Concurrency is the number of operations or tasks progressing simultaneously.

Suppose:

```text
10 users -> 10 concurrent requests
100 users -> 100 concurrent requests
```

Higher concurrency can increase throughput until some resource becomes saturated.

Possible bottlenecks include:

- CPU.
- Memory.
- Disk.
- Network.
- Database connections.
- Hot ranges.
- Contention.

---

# 10.6 What Is a Bottleneck?

A bottleneck is a component limiting the overall performance of a system.

Example:

```text
Application: 1000 requests/s
Database:     300 requests/s
```

The database may be the bottleneck.

But perhaps the database can handle more requests and the application pool is too small.

You need evidence.

A performance bottleneck must be identified rather than guessed.

---

# 10.7 Latency Percentiles

Average latency can hide bad user experiences.

Suppose:

```text
Requests:
10 ms
12 ms
14 ms
15 ms
900 ms
```

Average latency may look acceptable.

But one request is extremely slow.

Percentiles provide a better view.

### p50

The median latency.

Half the observations are at or below this value.

### p95

95% of observations are at or below this value.

### p99

99% of observations are at or below this value.

### Why p99 matters

A small percentage of slow requests can affect many users when traffic volume is high.

Performance engineering should monitor latency distributions, not only averages.

---

# 10.8 Throughput and Saturation

Throughput measures completed operations per unit time.

Example:

```text
5000 transactions per second
```

Saturation occurs when a resource approaches or reaches its usable capacity.

As a system saturates:

- Queues grow.
- Latency increases.
- Requests may time out.
- Throughput may stop increasing.

Adding more concurrent clients beyond the useful capacity can make performance worse.

---

# 10.9 SQL Performance Best Practices

### Retrieve only required columns

Avoid:

```sql
SELECT *
FROM students;
```

When only two columns are needed:

```sql
SELECT student_id, full_name
FROM students;
```

### Filter early

Use selective predicates.

```sql
SELECT *
FROM students
WHERE branch = 'CSE';
```

### Avoid unnecessary repeated queries

Use joins or batch retrieval when appropriate.

### Use suitable indexes

Design indexes around actual access patterns.

### Limit result sizes

Use LIMIT and pagination.

### Avoid unnecessarily long transactions

Keep transactions focused.

### Avoid unnecessary JSON processing

Use relational columns for frequently filtered and joined business attributes.

### Measure before changing

Use EXPLAIN and workload measurements.

---

# 10.10 What Is Query Plan Regression?

A query plan regression occurs when a query's execution plan changes in a way that makes performance worse.

Possible reasons:

- Data distribution changes.
- Statistics change.
- Indexes change.
- Schema changes.
- Database version changes.
- Optimizer decisions change.

Example:

Yesterday:

```text
Index lookup
```

Today:

```text
Full table scan
```

The query may become slower.

This is why query performance should be monitored over time.

---

# 10.11 What Is SQL Statement Fingerprinting?

A SQL fingerprint groups queries with similar normalized structure.

Example:

```sql
SELECT * FROM students WHERE student_id = 101;
```

And:

```sql
SELECT * FROM students WHERE student_id = 202;
```

They have the same general query structure.

A fingerprint helps aggregate performance statistics for equivalent query shapes rather than treating every parameter value as a completely separate query.

CockroachDB's statement statistics and DB Console features can help investigate SQL workload behaviour.

---

# 10.12 What Is Contention Monitoring?

Contention monitoring helps identify transactions competing over shared data.

Suppose:

```text
Transaction A -> UPDATE account 101
Transaction B -> UPDATE account 101
Transaction C -> UPDATE account 101
```

The same record becomes a contention point.

Useful investigation includes:

- Which statements conflict?
- Which keys are involved?
- How frequently do retries occur?
- How long do transactions run?
- Is a hot row present?

---

# 10.13 Capacity Planning

Capacity planning estimates the resources required to support future workload.

You should consider:

- Storage growth.
- CPU utilization.
- Memory requirements.
- Network bandwidth.
- Replication overhead.
- Backup storage.
- Peak traffic.
- Growth projections.

### Example

Suppose your application stores 1 GB of new logical data daily.

Over 365 days:

```text
1 GB × 365 = 365 GB
```

This is only the logical data growth.

Actual storage requirements may be higher because of:

- Replicas.
- Indexes.
- MVCC versions.
- Metadata.
- Compaction overhead.
- Operational headroom.

---

# 10.14 What Is Headroom?

Headroom is unused capacity reserved to absorb traffic spikes, growth, and unexpected resource demand.

A database running at 99% sustained utilization has little headroom.

This makes it more vulnerable to temporary spikes.

Production systems should be designed with suitable operational capacity.

---

# 10.15 Performance Investigation Lab

Build a dataset with representative student records.

Test these query shapes:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

```sql
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

```sql
SELECT *
FROM students
WHERE branch = 'CSE';
```

```sql
SELECT *
FROM students
ORDER BY admission_year DESC
LIMIT 20;
```

```sql
SELECT branch, COUNT(*)
FROM students
GROUP BY branch;
```

For each query:

1. Inspect EXPLAIN.
2. Execute under a controlled workload.
3. Record latency.
4. Inspect index usage.
5. Change one variable.
6. Repeat.
7. Compare the results.

---

## Chapter 10 — Questions

1. What is workload engineering?
2. What is OLTP?
3. What is OLAP?
4. What is a system of record?
5. What is benchmarking?
6. What is concurrency?
7. What is a bottleneck?
8. What is saturation?
9. What are p50, p95, and p99?
10. What is query plan regression?
11. What is a SQL fingerprint?
12. What is contention monitoring?
13. What is capacity planning?
14. What is headroom?
15. Why is a benchmark without workload details misleading?

### Completion checklist

- [ ] OLTP understood.
- [ ] OLAP understood.
- [ ] Benchmarking understood.
- [ ] Concurrency measured.
- [ ] Bottlenecks identified.
- [ ] Latency percentiles understood.
- [ ] Saturation understood.
- [ ] Query plan regression understood.
- [ ] Workload statistics explored.
- [ ] Capacity planning calculated.

---

# 📘 CHAPTER 11 — MULTI-REGION SQL & DATA LOCALITY

Now imagine your college management application becomes a global education platform.

Students access it from:

- India.
- Germany.
- Singapore.
- America.

Where should the data live?

Should everything remain in one geographic region?

Or should data be distributed?

This is where CockroachDB's multi-region capabilities become important.

# 11.1 What Is a Geographic Region?

A geographic region is a physical or cloud-defined location where infrastructure is deployed.

Examples:

- AWS Mumbai.
- AWS Singapore.
- Google Cloud Frankfurt.
- Azure East US.

A region can contain multiple availability zones.

---

# 11.2 What Is an Availability Zone?

An availability zone is an isolated infrastructure location within a cloud region.

It is designed to reduce the likelihood that a localized failure affects every resource in the region.

Different zones have independent infrastructure and failure characteristics.

Distributing replicas across zones can improve resilience.

---

# 11.3 What Is Data Locality?

Data locality means placing data close to the applications or users that access it.

Example:

```text
INDIA USERS
    |
    v
INDIA REGION
    |
    v
INDIA DATA
```

Keeping data close can reduce network latency.

But locality is not free.

It must be balanced with:

- Replication.
- Availability.
- Consistency.
- Geographic failure tolerance.
- Data residency requirements.

---

# 11.4 CockroachDB Multi-Region Concepts

CockroachDB supports multi-region database features.

Important concepts:

### Cluster Region

A geographic region assigned to a node through its locality configuration.

### Database Region

A geographic region in which a database operates.

### Primary Region

The designated primary region for a multi-region database.

### Survival Goal

A configuration describing the type of regional failure the database is designed to survive.

### Table Locality

A setting that determines how a table's data and replicas are placed relative to database regions.

---

# 11.5 Regional Tables

A regional table is designed to keep its data associated with a particular database region.

This is useful when rows are strongly associated with a geographic region.

Example:

```sql
ALTER TABLE students
SET LOCALITY REGIONAL BY TABLE;
```

This is a simplified conceptual statement; the database must be configured as a multi-region database first.

Regional-by-table locality is useful when an entire table belongs primarily to one region.

---

# 11.6 Regional by Row

Suppose a global application stores students from multiple regions.

A student's home region can be represented by a column.

```sql
CREATE TABLE students (
    student_id UUID PRIMARY KEY,
    name STRING NOT NULL,
    home_region STRING NOT NULL
);
```

Regional-by-row locality associates each row with a region.

This can help keep each row near its designated region.

Example conceptual configuration:

```sql
ALTER TABLE students
SET LOCALITY REGIONAL BY ROW
AS home_region;
```

The exact syntax and required region configuration should be verified for the installed CockroachDB version.

### When useful?

- Global SaaS users.
- Regional customer data.
- Geographic data ownership.
- Applications where rows belong to different regions.

---

# 11.7 Global Tables

A global table is intended for data that must be available across database regions.

Example:

```text
COUNTRY CODES
CURRENCY DEFINITIONS
GLOBAL CONFIGURATION
```

These records may be accessed from many regions.

CockroachDB provides global table locality to support this use case.

The trade-off is that maintaining globally available replicated data can involve additional replication and coordination costs.

---

# 11.8 Regional vs Global Data

| Requirement | Potential locality |
|---|---|
| Data belongs to one region | Regional by table |
| Rows belong to different regions | Regional by row |
| Shared reference data | Global |
| Low-latency local access | Appropriate regional locality |
| Cross-region transactional access | Depends on consistency and latency requirements |

Do not select locality purely based on the user's country.

Consider the application's actual access and failure patterns.

---

# 11.9 What Is Survival Goal?

A survival goal describes the class of failure a database configuration is intended to tolerate.

CockroachDB provides regional survival and zone survival configuration options.

The chosen goal influences replica placement and failure tolerance.

A regional survival design generally requires more geographic redundancy than a zone-survival design.

This can increase:

- Storage requirements.
- Network traffic.
- Write latency.
- Infrastructure costs.

---

# 11.10 Network Latency in Multi-Region Databases

Suppose:

```text
INDIA NODE
     |
     |  Network
     |
SINGAPORE NODE
     |
     |  Network
     |
GERMANY NODE
```

A distributed write may need replication across geographically separated nodes.

The network distance can affect commit latency.

### What is round-trip time?

Round-trip time (RTT) is the time taken for a message to travel to another endpoint and for the response to return.

If a database operation needs communication across regions, network RTT can become an important part of its latency.

### Why does strong consistency cost latency?

Because replicas must coordinate.

A system cannot safely treat every geographically separated write as locally committed without considering its consistency protocol.

This is why multi-region architecture requires deliberate trade-offs.

---

# 11.11 Data Residency

Data residency refers to where data is physically stored or processed.

Some organizations have legal, contractual, or regulatory requirements governing geographic data storage.

A multi-region database may help implement geographic data placement.

But configuring a regional table does not automatically guarantee regulatory compliance.

You must also evaluate:

- Backups.
- Logs.
- Replicas.
- Metadata.
- Exports.
- Analytics systems.
- Application-layer copies.

---

# 11.12 Multi-Region Lab

For local learning, use a CockroachDB demo environment capable of simulating regions.

Explore:

- Database region configuration.
- Adding database regions.
- Table locality.
- Regional tables.
- Regional-by-row tables.
- Global tables.

Useful inspection statements include:

```sql
SHOW REGIONS FROM DATABASE college;
```

Inspect the current region configuration using the supported database commands for your release.

Do not deploy a real multi-region topology merely to complete a local learning exercise.

---

## Chapter 11 — Questions

1. What is a geographic region?
2. What is an availability zone?
3. What is data locality?
4. What is a cluster region?
5. What is a database region?
6. What is a primary region?
7. What is a survival goal?
8. What is regional-by-table locality?
9. What is regional-by-row locality?
10. What is global table locality?
11. What is data residency?
12. Why can multi-region writes be slower?
13. Why does geographic data placement not automatically guarantee compliance?

### Completion checklist

- [ ] Geographic regions understood.
- [ ] Availability zones understood.
- [ ] Data locality understood.
- [ ] Database regions understood.
- [ ] Primary region understood.
- [ ] Survival goals understood.
- [ ] Regional tables understood.
- [ ] Regional-by-row understood.
- [ ] Global tables understood.
- [ ] Network latency understood.
- [ ] Data residency understood.
- [ ] Multi-region configuration explored.

---

# 📘 CHAPTER 12 — CHANGEFEEDS & EVENT-DRIVEN INTEGRATION

Now let's connect CockroachDB with external systems.

Suppose a student enrolls in a course.

Your application must:

1. Save the enrollment.
2. Notify the student.
3. Update an analytics system.
4. Update a search index.
5. Trigger another service.

Should every application request manually update all five systems?

That creates tight coupling and reliability problems.

A better approach may involve change data capture.

# 12.1 What Is Change Data Capture?

CDC stands for Change Data Capture.

It is a technique for detecting changes in a database and delivering information about those changes to other systems.

Example:

```text
COCKROACHDB
     |
     | Student inserted
     v
CDC / CHANGEFEED
     |
     +------> MESSAGE SYSTEM
     |
     +------> SEARCH INDEX
     |
     +------> ANALYTICS
     |
     +------> NOTIFICATION SERVICE
```

### What is a changefeed?

A CockroachDB changefeed is a job that monitors row-level database changes and emits corresponding events to a configured destination.

A destination is commonly called a sink.

Examples of sinks include supported messaging systems and cloud storage destinations.

---

# 12.2 What Is an Event?

An event represents something that happened.

Examples:

```text
STUDENT_CREATED
COURSE_ENROLLED
PAYMENT_COMPLETED
ATTENDANCE_UPDATED
```

An event describes a state transition or business occurrence.

### Event vs database row

A database row represents stored state.

An event represents a change or occurrence.

For example:

Current row:

```json
{
  "student_id": 101,
  "status": "active"
}
```

Event:

```json
{
  "event_type": "STUDENT_STATUS_CHANGED",
  "student_id": 101,
  "old_status": "pending",
  "new_status": "active"
}
```

The event communicates what changed.

---

# 12.3 What Is a Message Broker?

A message broker receives and distributes messages between software systems.

It helps producers and consumers communicate without requiring direct synchronous calls between every service.

Example:

```text
DATABASE
   |
   v
KAFKA
   |
   +------> ANALYTICS
   |
   +------> SEARCH
   |
   +------> NOTIFICATIONS
```

Apache Kafka is a distributed event-streaming platform commonly used for this purpose.

### Producer

A producer publishes messages.

### Consumer

A consumer receives and processes messages.

### Topic

A topic is a named stream or category of messages.

Example:

```text
student-events
payment-events
enrollment-events
```

### Partition

A partition is an ordered subdivision of a Kafka topic.

Partitions allow data and workload to be distributed across a Kafka cluster.

These are Kafka concepts, not CockroachDB concepts.

---

# 12.4 CockroachDB Changefeeds

CockroachDB changefeeds can monitor changes to selected tables.

A changefeed can emit row-level changes to a configured sink.

The emitted records can include information about:

- Changed rows.
- Primary keys.
- Operation types.
- Timestamps.
- Metadata.

The exact event structure depends on configuration.

---

# 12.5 What Is a Sink?

A sink is the destination to which changefeed events are delivered.

Possible supported destinations include:

- Kafka.
- Cloud storage.
- Other supported integrations.

A sinkless changefeed can emit changes directly to a SQL client for development and testing.

For production, external sinks are generally used.

---

# 12.6 Creating a Changefeed

A conceptual example:

```sql
CREATE CHANGEFEED FOR TABLE students
INTO 'kafka://broker.example.com:9092'
WITH updated;
```

This is illustrative.

A real deployment requires the correct supported sink URI, authentication, TLS configuration, and required options.

Never copy an example connection string into production without configuring its security and networking requirements.

### What does `WITH updated` mean?

It is an example changefeed option related to including update information in emitted records.

Review the exact option semantics and support in the version you deploy.

---

# 12.7 What Is a Resolved Timestamp?

A resolved timestamp indicates that the changefeed has progressed to a particular point in the database's logical timeline and that no earlier changes remain outstanding for the relevant scope, according to the changefeed's guarantees.

Why useful?

Consumers can understand progress and determine when a change stream has advanced sufficiently.

It is not simply the timestamp of the latest event.

---

# 12.8 What Is an Initial Scan?

When a changefeed starts, it may need to emit existing rows before continuing with ongoing changes.

This is called an initial scan.

Example:

```text
EXISTING ROWS
      |
      v
INITIAL SCAN
      |
      v
CURRENT STATE EXPORTED
      |
      v
CONTINUOUS CHANGES
```

This allows a downstream system to build an initial copy and then remain synchronized through ongoing updates.

---

# 12.9 Exactly-Once vs At-Least-Once

A common mistake is assuming that event delivery automatically means each event is processed exactly once.

Distributed systems must account for retries, failures, and duplicate delivery.

### At-least-once

An event may be delivered more than once.

The consumer must handle duplicates.

### At-most-once

An event is delivered zero or one times, but loss is possible.

### Exactly-once processing

This is a stronger end-to-end property requiring careful coordination between message delivery, consumer state, and business effects.

A message broker's delivery guarantee alone does not automatically make the entire application exactly-once.

### Idempotent consumers

A consumer is idempotent when processing the same event repeatedly produces the same intended business outcome.

A common strategy is to record processed event IDs.

---

# 12.10 Changefeed Use Cases

### Search Index Synchronization

```text
COCKROACHDB
     |
     v
CHANGEFEED
     |
     v
SEARCH ENGINE
```

When a student profile changes, the search index can be updated.

### Analytics Pipeline

```text
COCKROACHDB
     |
     v
CHANGEFEED
     |
     v
KAFKA
     |
     v
DATA WAREHOUSE
```

### Notifications

A course enrollment event can trigger a notification service.

### Machine Learning

Database changes can feed downstream feature-processing pipelines.

---

# 12.11 Changefeed Security

A changefeed may contain sensitive application data.

Protect:

- Sink credentials.
- Network communication.
- Message access.
- Consumer permissions.
- Sensitive fields.
- Retention policies.

A search index or analytics warehouse may have different access controls from the primary database.

Do not assume that copying data into another system automatically preserves the original database's authorization model.

---

# 12.12 Changefeed Lab

Use a development environment with a supported sink.

Create a test table:

```sql
CREATE TABLE student_events (
    event_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    student_id INT NOT NULL,
    event_type STRING NOT NULL,
    created_at TIMESTAMPTZ DEFAULT now()
);
```

Insert:

```sql
INSERT INTO student_events (
    student_id,
    event_type
)
VALUES (
    101,
    'STUDENT_ENROLLED'
);
```

Experiment with a sinkless changefeed first.

Then investigate an external sink integration.

Record:

- Initial scan behaviour.
- Event format.
- Update behaviour.
- Resolved timestamps.
- Failure and retry behaviour.
- Consumer deduplication.

---

## Chapter 12 — Questions

1. What is CDC?
2. What is a changefeed?
3. What is an event?
4. How is an event different from a row?
5. What is a sink?
6. What is a message broker?
7. What is Kafka?
8. What is a producer?
9. What is a consumer?
10. What is a topic?
11. What is a partition?
12. What is an initial scan?
13. What is a resolved timestamp?
14. Compare at-least-once and at-most-once delivery.
15. Why is exactly-once processing difficult?
16. What is an idempotent consumer?
17. What security risks exist when streaming database data?

### Completion checklist

- [ ] CDC understood.
- [ ] Changefeeds understood.
- [ ] Events understood.
- [ ] Sinks understood.
- [ ] Kafka concepts understood.
- [ ] Initial scans understood.
- [ ] Resolved timestamps understood.
- [ ] Delivery semantics understood.
- [ ] Idempotent consumers understood.
- [ ] Changefeed experiment completed.
- [ ] Sink security understood.

---

# 📕 CHAPTER 13 — INTEGRATED ENGINEERING PROJECT

# Project: Distributed College Management Platform

Now we're going to combine the concepts from both CockroachDB modules.

This project will become a foundation for a larger backend application.

## 13.1 Project Requirements

The system should support:

### Student Management

- Registration.
- Profile management.
- Email uniqueness.
- Department assignment.

### Course Management

- Course creation.
- Teacher assignment.
- Course enrollment.

### Academic Management

- Attendance.
- Marks.
- Semester results.
- Result calculations.

### Application Integration

- Python backend.
- SQLAlchemy.
- FastAPI.
- Database connection pooling.

### Distributed Database Capabilities

- CockroachDB SQL.
- Transactions.
- Indexes.
- Distributed key-value storage.
- Multi-node development environment.
- Changefeeds.

---

# 13.2 Proposed Architecture

```text
                 REACT FRONTEND
                       |
                       | HTTP
                       v
                  FASTAPI
                       |
             +---------+---------+
             |                   |
             v                   v
        SERVICE LAYER       AUTH LAYER
             |
             v
       REPOSITORY LAYER
             |
             v
       SQLALCHEMY / DRIVER
             |
             v
       COCKROACHDB CLUSTER
             |
       +-----+-----+
       |     |     |
       v     v     v
     NODE  NODE  NODE
       |
       v
   DISTRIBUTED DATA
       |
       +------ CHANGEFEED
                    |
                    v
               EVENT SYSTEM
```

---

# 13.3 Suggested Project Structure

```text
distributed-college/
|
+---- app/
|     |
|     +---- main.py
|     |
|     +---- config.py
|     |
|     +---- database.py
|     |
|     +---- models/
|     |
|     +---- schemas/
|     |
|     +---- repositories/
|     |
|     +---- services/
|     |
|     +---- routes/
|     |
|     +---- workers/
|
+---- migrations/
|
+---- tests/
|
+---- scripts/
|
+---- docs/
|
+---- requirements.txt
|
+---- .env.example
|
+---- README.md
```

### Why separate these folders?

`models/` contains database model definitions.

`schemas/` contains request and response data structures.

`repositories/` contains database access logic.

`services/` contains business rules.

`routes/` contains HTTP endpoint definitions.

`workers/` contains background processing tasks.

`migrations/` contains versioned database schema changes.

`tests/` contains automated tests.

`scripts/` contains setup, data generation, and administrative utilities.

---

# 13.4 Implementation Roadmap

### Phase 1 — Database Foundation

- Start CockroachDB.
- Create database.
- Create relational schema.
- Add constraints.
- Insert test data.

### Phase 2 — Index Engineering

- Create email index.
- Create composite indexes.
- Create covering indexes where useful.
- Inspect execution plans.
- Benchmark queries.

### Phase 3 — Python Integration

- Install psycopg.
- Configure SQLAlchemy.
- Create connection engine.
- Implement repositories.
- Implement services.

### Phase 4 — API Development

- Create student endpoints.
- Create teacher endpoints.
- Create course endpoints.
- Create enrollment endpoints.
- Implement validation.

### Phase 5 — Transaction Engineering

- Implement enrollment transactions.
- Implement safe retries.
- Add idempotency.
- Add outbox events.

### Phase 6 — Distributed Workload

- Start a multi-node development cluster.
- Inspect nodes.
- Observe ranges.
- Generate sample workloads.
- Investigate hotspot behaviour.

### Phase 7 — Changefeeds

- Configure a development changefeed.
- Stream enrollment changes.
- Consume events.
- Implement deduplication.

### Phase 8 — Testing

- Test CRUD.
- Test constraints.
- Test transactions.
- Test retries.
- Test concurrent updates.
- Test API failures.
- Test migrations.

---

# 13.5 Required Test Cases

| Test | Expected Result |
|---|---|
| Duplicate student email | Rejected |
| Invalid department ID | Rejected |
| Duplicate enrollment | Rejected |
| Negative marks | Rejected |
| Valid enrollment | Successful |
| Transaction failure | No partial committed transaction |
| Retryable transaction error | Transaction retried appropriately |
| Duplicate payment request | Existing result reused |
| Invalid API input | Validation error |
| Missing student | Not-found response |
| Schema migration | Compatible application behaviour |
| Duplicate event | No duplicate business effect |

---

# 13.6 Final Capstone Questions

1. Why did we normalize the database?
2. Which columns required indexes?
3. Why were composite indexes necessary?
4. What was the most expensive query?
5. How did EXPLAIN help?
6. How did the Python driver communicate with CockroachDB?
7. Why was connection pooling necessary?
8. How were transaction retries implemented?
9. Why was idempotency required?
10. What did the outbox pattern solve?
11. How could sequential keys produce hotspots?
12. What role did range distribution play?
13. How did changefeeds integrate external systems?
14. What would need to change before production deployment?

---

# 🏆 MODULE 02 — COMPLETE KNOWLEDGE CHECKLIST

## Chapter 01 — Advanced Data Modelling

- [ ] Data modelling.
- [ ] Entities and attributes.
- [ ] Functional dependencies.
- [ ] Candidate keys.
- [ ] 1NF.
- [ ] 2NF.
- [ ] 3NF.
- [ ] Normalization anomalies.
- [ ] Denormalization.
- [ ] Access patterns.
- [ ] Primary-key design.
- [ ] UUID strategies.

## Chapter 02 — Index Engineering

- [ ] Table scans.
- [ ] Primary indexes.
- [ ] Secondary indexes.
- [ ] Composite indexes.
- [ ] Covering indexes.
- [ ] Partial indexes.
- [ ] Expression indexes.
- [ ] Inverted indexes.
- [ ] GIN.
- [ ] Full-text indexes.
- [ ] Hash-sharded indexes.
- [ ] Unique indexes.
- [ ] Write amplification.

## Chapter 03 — Query Optimization

- [ ] Query plans.
- [ ] EXPLAIN.
- [ ] EXPLAIN ANALYZE.
- [ ] Cardinality estimation.
- [ ] Selectivity.
- [ ] Data skew.
- [ ] Hash joins.
- [ ] Merge joins.
- [ ] Lookup joins.
- [ ] Distributed execution.
- [ ] Join order.
- [ ] Prepared statements.
- [ ] SQL injection.
- [ ] N+1 problem.
- [ ] Keyset pagination.

## Chapter 04 — Advanced SQL

- [ ] CTEs.
- [ ] Recursive CTEs.
- [ ] Anchor members.
- [ ] Recursive members.
- [ ] Window functions.
- [ ] PARTITION BY.
- [ ] ROW_NUMBER.
- [ ] RANK.
- [ ] DENSE_RANK.
- [ ] LAG.
- [ ] LEAD.
- [ ] CASE.
- [ ] Subqueries.
- [ ] Correlated subqueries.
- [ ] EXISTS.
- [ ] NOT EXISTS.
- [ ] UPSERT.
- [ ] RETURNING.

## Chapter 05 — JSONB

- [ ] JSON.
- [ ] JSONB.
- [ ] JSON objects.
- [ ] JSON arrays.
- [ ] Extraction operators.
- [ ] JSON updates.
- [ ] Relational vs flexible data.
- [ ] JSONB indexes.
- [ ] JSON security.

## Chapter 06 — Schema Evolution

- [ ] Schema changes.
- [ ] Migrations.
- [ ] Online schema changes.
- [ ] Background jobs.
- [ ] Backfills.
- [ ] Schema versions.
- [ ] Expand-and-contract.
- [ ] Migration ordering.
- [ ] Migration tooling.
- [ ] Migration safety.

## Chapter 07 — Application Integration

- [ ] Database drivers.
- [ ] psycopg.
- [ ] SQLAlchemy.
- [ ] Connections.
- [ ] Cursors.
- [ ] Parameterized SQL.
- [ ] Repository pattern.
- [ ] ORM.
- [ ] FastAPI.
- [ ] Environment configuration.
- [ ] Secret management.

## Chapter 08 — Connection and Transaction Engineering

- [ ] Connection pooling.
- [ ] Pool sizing.
- [ ] Connection saturation.
- [ ] Connection leaks.
- [ ] Transaction retries.
- [ ] Exponential backoff.
- [ ] Jitter.
- [ ] Optimistic concurrency control.
- [ ] Pessimistic locking.
- [ ] SELECT FOR UPDATE.
- [ ] Idempotency.
- [ ] Transactional outbox.
- [ ] At-least-once delivery.
- [ ] Deduplication.

## Chapter 09 — Hotspot Engineering

- [ ] Hotspots.
- [ ] Hot ranges.
- [ ] Hot rows.
- [ ] Hot indexes.
- [ ] Sequential key problems.
- [ ] UUID key design.
- [ ] Composite keys.
- [ ] Hash sharding.
- [ ] Sharded counters.
- [ ] Hotspot investigation.

## Chapter 10 — Performance Engineering

- [ ] OLTP.
- [ ] OLAP.
- [ ] System of record.
- [ ] Benchmarking.
- [ ] Concurrency.
- [ ] Bottlenecks.
- [ ] Saturation.
- [ ] Latency percentiles.
- [ ] Query plan regression.
- [ ] SQL fingerprints.
- [ ] Contention monitoring.
- [ ] Capacity planning.
- [ ] Headroom.

## Chapter 11 — Multi-Region

- [ ] Geographic regions.
- [ ] Availability zones.
- [ ] Data locality.
- [ ] Database regions.
- [ ] Primary region.
- [ ] Survival goals.
- [ ] Regional by table.
- [ ] Regional by row.
- [ ] Global tables.
- [ ] Network latency.
- [ ] Data residency.

## Chapter 12 — Changefeeds

- [ ] CDC.
- [ ] Changefeeds.
- [ ] Events.
- [ ] Sinks.
- [ ] Message brokers.
- [ ] Kafka.
- [ ] Producers.
- [ ] Consumers.
- [ ] Topics.
- [ ] Partitions.
- [ ] Initial scans.
- [ ] Resolved timestamps.
- [ ] Delivery semantics.
- [ ] Idempotent consumers.
- [ ] Event security.

## Capstone

- [ ] Database implemented.
- [ ] Indexes created.
- [ ] Query plans investigated.
- [ ] Python integration completed.
- [ ] API implemented.
- [ ] Transaction retries implemented.
- [ ] Idempotency implemented.
- [ ] Outbox implemented.
- [ ] Multi-node experiments completed.
- [ ] Changefeed experiment completed.
- [ ] Tests written.
- [ ] Documentation completed.

---

# ❤️ FINAL ENGINEERING LESSON

Let's pause for a moment.

In Module 01, you learned how CockroachDB is built.

In Module 02, you learned how to use those internal capabilities to engineer applications.

Look at the transformation:

```text
MODULE 01
   |
   v
UNDERSTAND THE DATABASE
   |
   +---- Architecture
   +---- Distributed Storage
   +---- Raft
   +---- Transactions
   +---- MVCC
   |
   v
MODULE 02
   |
   v
ENGINEER THE APPLICATION
   |
   +---- Data Modelling
   +---- Indexes
   +---- Query Optimization
   +---- Advanced SQL
   +---- JSONB
   +---- Migrations
   +---- Python Integration
   +---- Transaction Retries
   +---- Hotspot Engineering
   +---- Multi-Region
   +---- Changefeeds
   |
   v
REAL DISTRIBUTED APPLICATION
```

Remember these five engineering principles:

**1. Correctness before speed.**

A fast database that produces incorrect financial or business results is useless.

**2. Measure before optimizing.**

Never add indexes or rewrite queries based only on assumptions.

**3. Design for your workload.**

The best schema depends on how your application reads and writes information.

**4. Distributed systems require failure-aware application code.**

Transactions may need retries. Events may be delivered repeatedly. Network requests can fail.

**5. Keep the architecture understandable.**

Do not introduce distributed complexity merely because it looks impressive.

Build what the workload actually requires.

---

# 🪷 MODULE 02 COMPLETION MESSAGE

You have now studied the applied and advanced engineering surface of CockroachDB.

The next stage is not another collection of SQL tricks.

It is production engineering:

- Production deployment architecture.
- Secure cluster configuration.
- Authentication and authorization.
- TLS and certificate management.
- Backup and restore.
- Disaster recovery.
- High availability.
- Monitoring and alerting.
- Operational troubleshooting.
- Capacity and cost management.
- Kubernetes and infrastructure operations.
- Production release and upgrade strategy.

Those belong to **Module 03 — Production & Industry Engineering**.

But first, build the capstone and test the things we've learned.

Reading a transaction retry example is useful.

Implementing one, causing a conflict in a safe development cluster, observing the retry, and fixing your application is what makes you an engineer. ❤️

**MODULE 02 — APPLIED & ADVANCED ENGINEERING: COMPLETE.**
