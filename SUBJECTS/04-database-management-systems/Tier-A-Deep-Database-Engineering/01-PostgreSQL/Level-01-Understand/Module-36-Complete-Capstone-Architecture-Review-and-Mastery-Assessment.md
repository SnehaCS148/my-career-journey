# PostgreSQL L1 — Module 36: Complete Capstone, Architecture Review and Mastery Assessment 🏆

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** 35 — Complete PostgreSQL Architecture and Internal Working  
> **Current Milestone:** Completion of PostgreSQL L1  
> **Next Level:** L2 — Implement

---

# 🎯 1. Mission Briefing — From Student to Database Engineer

Imagine someone gives you this requirement:

> Build the database system for an online learning platform that manages users, courses, lessons, enrolments, assignments, quiz attempts, payments, learning activity and mentor appointments.

You are not given the SQL queries.

You are not given the database schema.

You are not given the indexes.

You are not told which PostgreSQL features to use.

You must analyse the requirements and design the system yourself. 😈

This is exactly what engineers do in real software development.

They receive a problem, investigate it, design a solution, implement it, test it and defend their technical decisions.

## Your mission

You must demonstrate that you can:

1. Understand PostgreSQL's architecture.
2. Design relational databases.
3. Select appropriate data types.
4. Apply normalisation.
5. Write complex SQL queries.
6. Enforce data integrity.
7. Understand transaction behaviour.
8. Explain concurrency and MVCC.
9. Design indexes.
10. Understand storage and WAL.
11. Maintain database objects.
12. Use JSONB and advanced data types appropriately.
13. Design partitioned tables.
14. Understand extensions.
15. Investigate query performance.
16. Explain recovery and replication concepts.

**Important:** L1 means conceptual understanding and the ability to explain and reason about these systems. Full independent implementation, operational responsibility and source-level engineering belong to later mastery levels.

---

# 🗺️ 2. The Complete PostgreSQL L1 Knowledge Map

Before starting the capstone, let's reconstruct the knowledge we have acquired.

Think of PostgreSQL as a city. 🏙️

Every subsystem is a different department, but all departments work together.

```text
                 POSTGRESQL KNOWLEDGE CITY
                            |
       +--------------------+--------------------+
       |                    |                    |
       v                    v                    v
   DATA DESIGN          QUERY ENGINE          STORAGE
       |                    |                    |
       v                    v                    v
  Relationships        SQL Processing        Heap Pages
  Normalisation        Joins                  Tuples
  Constraints          Aggregation            TOAST
  Data Types           Subqueries             Indexes
  JSONB                Window Functions       Buffers
  Arrays               DML                    WAL
  Ranges               Full-Text Search       Checkpoints
       |                    |                    |
       +--------------------+--------------------+
                            |
                            v
                  DATABASE ENGINEERING
                            |
       +--------------------+--------------------+
       |                    |                    |
       v                    v                    v
   TRANSACTIONS         OPERATIONS           EXTENSIONS
       |                    |                    |
       v                    v                    v
      ACID              VACUUM                 pg_trgm
      MVCC              ANALYZE                PostGIS
      Locks             Monitoring             pgvector
      Isolation         Backup                 btree_gist
      Deadlocks         Recovery               Other extensions
       |                    |                    |
       +--------------------+--------------------+
                            |
                            v
                     L1 MASTERY
```

## 2.1 Complete Module Coverage

| Module | Topic | Main competency |
|---|---|---|
| 01 | PostgreSQL learning orientation | Database engineering foundations |
| 02 | Relational design and normalisation | Correct data structure |
| 03 | Data types and NULL semantics | Type selection |
| 04 | Installation and architecture | Environment and connection |
| 05 | SQL execution pipeline | Query processing |
| 06 | Relational algebra | Logical query reasoning |
| 07 | Indexing fundamentals | Efficient data access |
| 08 | Advanced index types | Index selection |
| 09 | Constraints and integrity | Data correctness |
| 10 | Transactions and ACID | Reliable operations |
| 11 | MVCC | Row-version visibility |
| 12 | Schedules and serializability | Transaction correctness |
| 13 | Isolation and anomalies | Concurrency reasoning |
| 14 | Locking and deadlocks | Conflict management |
| 15 | WAL and crash recovery | Durability |
| 16 | VACUUM and ANALYZE | Database maintenance |
| 17 | Storage architecture | Physical data representation |
| 18 | System catalogues | Metadata investigation |
| 19 | Views and dependencies | Database abstraction |
| 20 | Schema evolution | Safe database changes |
| 21 | SELECT fundamentals | Query construction |
| 22 | Filtering and predicates | Conditional retrieval |
| 23 | SQL joins | Multi-table retrieval |
| 24 | Aggregation | Analytical queries |
| 25 | Subqueries and CTEs | Query composition |
| 26 | Set operations | Result composition |
| 27 | Window functions | Advanced analytics |
| 28 | SQL functions and operators | Expression engineering |
| 29 | Advanced DML | Data modification |
| 30 | JSON and JSONB | Document-oriented data |
| 31 | Full-text search | Lexical search |
| 32 | Partitioning | Large-table organisation |
| 33 | Extensions | PostgreSQL ecosystem |
| 34 | Advanced data modelling | Specialised structures |
| 35 | Complete architecture | Internal integration |
| 36 | Capstone and assessment | Integrated mastery |

**Module 01 is the programme orientation and foundation, while Modules 02–35 provide the detailed technical progression.**

---

# 🧠 3. The Database Engineer's Problem-Solving Framework

Before writing SQL, learn how to approach an unfamiliar database problem.

Use this ten-step engineering cycle.

```text
          REAL-WORLD REQUIREMENT
                    |
                    v
              1. UNDERSTAND
                    |
                    v
               2. ANALYSE
                    |
                    v
                3. MODEL
                    |
                    v
                4. DESIGN
                    |
                    v
              5. IMPLEMENT
                    |
                    v
                6. TEST
                    |
                    v
               7. MEASURE
                    |
                    v
               8. DEBUG
                    |
                    v
              9. OPTIMISE
                    |
                    v
              10. DOCUMENT
                    |
                    v
              ENGINEERED RESULT
```

### Step 1 — Understand

What is the actual business problem?

### Step 2 — Analyse

Identify entities, relationships, constraints and expected queries.

### Step 3 — Model

Represent the real-world information using a suitable data model.

### Step 4 — Design

Choose tables, columns, data types, constraints and indexes.

### Step 5 — Implement

Translate the design into SQL.

### Step 6 — Test

Check valid inputs, invalid inputs, edge cases and concurrent operations.

### Step 7 — Measure

Inspect execution plans and database statistics.

### Step 8 — Debug

Identify the actual cause of incorrect behaviour or poor performance.

### Step 9 — Optimise

Improve the design based on measured evidence.

### Step 10 — Document

Explain the decisions, limitations and operational requirements.

**Engineering principle:** Never optimise a query before understanding what it is supposed to do.

---

# 🏗️ 4. Capstone Project — DHritii Learning Database

Now we build our integrated project.

## 4.1 Project Requirements

Our fictional learning platform must support:

| Requirement | Description |
|---|---|
| User management | Store student and instructor profiles |
| Course management | Organise courses and difficulty levels |
| Lesson hierarchy | Store modules, chapters and lessons |
| Enrolment | Connect students with courses |
| Assignments | Manage assignment submissions |
| Quiz system | Store quiz attempts and scores |
| Learning analytics | Calculate completion and performance |
| Resource management | Store resource metadata and tags |
| Mentor scheduling | Prevent overlapping bookings |
| Activity history | Store large volumes of learning events |
| Search | Search course and lesson content |
| Database maintenance | Support indexing, partitioning and recovery |

## 4.2 Conceptual Architecture

```text
                  DHritii Learning Platform
                              |
                +-------------+-------------+
                |                           |
                v                           v
              USERS                      COURSES
                |                           |
       +--------+--------+           +------+------+
       |        |        |           |             |
       v        v        v           v             v
    STUDENTS INSTRUCTORS ADMINS    MODULES       LESSONS
       |                                |
       v                                v
   ENROLMENTS                       RESOURCES
       |
       +-------------+----------------+
       |             |                |
       v             v                v
   ASSIGNMENTS      QUIZZES        ACTIVITIES
       |             |                |
       v             v                v
  SUBMISSIONS     ATTEMPTS        EVENT HISTORY
```

This is a conceptual entity map, not the final physical database schema.

---

# 🧩 5. Stage One — Database Design and Normalisation

## 5.1 Identify the Entities

Our initial entities are:

1. Users.
2. Courses.
3. Lessons.
4. Enrolments.
5. Assignments.
6. Submissions.
7. Quizzes.
8. Quiz attempts.
9. Learning resources.
10. Mentor bookings.
11. Learning events.

Each entity represents a distinct concept in the application.

## 5.2 Identify Relationships

Examples:

- One user can enrol in multiple courses.
- One course can have multiple students.
- One course contains multiple lessons.
- One lesson may contain child lessons.
- One student can submit multiple assignments.
- One student can attempt a quiz multiple times.

Visualise the relationships:

```text
STUDENTS                       COURSES
    |                              |
    |                              |
    +---------- ENROLMENTS --------+
                   |
                   v
             ENROLMENT ROW
```

The relationship between students and courses is many-to-many.

Therefore, we introduce an intermediate table called `enrolments`.

## 5.3 Functional Dependencies

Consider:

```text
student_id -> student_name, email
```

This means a student's ID determines the student's name and email within the intended data model.

Similarly:

```text
course_id -> course_title, difficulty
```

These dependencies help identify candidate keys and normalisation opportunities.

## 5.4 Why Normalisation Matters

Imagine storing:

| Student | Course 1 | Course 2 | Course 3 |
|---|---|---|---|
| Aman | DBMS | DSA | OS |
| Riya | DSA | Python | NULL |

This creates structural problems.

- Adding more courses requires changing the table.
- Searching course enrolments becomes inconvenient.
- Updating information can produce anomalies.
- The design is not naturally scalable.

A better design separates students, courses and enrolments.

### Normalisation Review

| Normal form | Main requirement |
|---|---|
| 1NF | Atomic values under the intended relational model |
| 2NF | No partial dependency of non-key attributes on a candidate key |
| 3NF | No disallowed transitive dependency of non-key attributes |
| BCNF | Every determinant of a non-trivial functional dependency is a superkey |

Remember that normalisation is not simply about splitting tables.

It is about reducing redundancy while preserving correct relationships and dependencies.

---

# 🛠️ 6. Stage Two — Implement the Core Schema

We will create a simplified but integrated schema.

**Note:** Run this project in a dedicated practice database, not in a production database.

## 6.1 Create the Database

```sql
CREATE DATABASE dhritii_learning_lab;
```

Connect to it before running the following statements.

## 6.2 Create User Types

```sql
CREATE TYPE user_role AS ENUM (
    'STUDENT',
    'INSTRUCTOR',
    'ADMIN'
);

CREATE TYPE course_level AS ENUM (
    'BEGINNER',
    'INTERMEDIATE',
    'ADVANCED'
);

CREATE TYPE enrolment_status AS ENUM (
    'ACTIVE',
    'COMPLETED',
    'CANCELLED'
);
```

These types represent controlled sets of values.

## 6.3 Create Users

```sql
CREATE TABLE users (
    user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    full_name TEXT NOT NULL,

    email TEXT NOT NULL UNIQUE,

    role user_role NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

Important design decisions:

- `BIGINT` provides a large integer identifier range.
- `IDENTITY` generates identifiers.
- `PRIMARY KEY` guarantees unique, non-NULL identifiers.
- `UNIQUE` prevents duplicate email values under the column's equality semantics.
- `TIMESTAMPTZ` represents an instant in time.

## 6.4 Create Courses

```sql
CREATE TABLE courses (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    course_code TEXT NOT NULL UNIQUE,

    title TEXT NOT NULL,

    description TEXT,

    level course_level NOT NULL,

    metadata JSONB NOT NULL DEFAULT '{}'::JSONB,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

We use JSONB for flexible metadata.

We do not use JSONB for every course attribute because important stable attributes belong in relational columns.

## 6.5 Create Lessons

```sql
CREATE TABLE lessons (
    lesson_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    course_id BIGINT NOT NULL
        REFERENCES courses(course_id),

    parent_lesson_id BIGINT
        REFERENCES lessons(lesson_id),

    title TEXT NOT NULL,

    content TEXT,

    search_vector TSVECTOR,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

This table supports hierarchical lessons through a self-referencing foreign key.

The `search_vector` column will support our full-text search exercise.

## 6.6 Create Enrolments

```sql
CREATE TABLE enrolments (
    enrolment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    student_id BIGINT NOT NULL
        REFERENCES users(user_id),

    course_id BIGINT NOT NULL
        REFERENCES courses(course_id),

    status enrolment_status NOT NULL DEFAULT 'ACTIVE',

    enrolled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (student_id, course_id)
);
```

The unique constraint prevents duplicate enrolments for the same student-course pair.

For a real system, the schema may need more sophisticated handling for cancelled and renewed enrolments.

## 6.7 Create Assignments

```sql
CREATE TABLE assignments (
    assignment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    course_id BIGINT NOT NULL
        REFERENCES courses(course_id),

    title TEXT NOT NULL,

    max_score INTEGER NOT NULL
        CHECK (max_score > 0),

    due_at TIMESTAMPTZ
);
```

## 6.8 Create Submissions

```sql
CREATE TABLE submissions (
    submission_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    assignment_id BIGINT NOT NULL
        REFERENCES assignments(assignment_id),

    student_id BIGINT NOT NULL
        REFERENCES users(user_id),

    submitted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    score INTEGER,

    answer_metadata JSONB NOT NULL DEFAULT '{}'::JSONB,

    CHECK (score IS NULL OR score >= 0)
);
```

A production design would also need to ensure that a submission's score does not exceed the associated assignment's `max_score`.

A simple CHECK constraint cannot directly validate arbitrary values from another row.

That rule requires an appropriate trigger, controlled transaction or application-level operation.

## 6.9 Create Quiz Attempts

```sql
CREATE TABLE quiz_attempts (
    attempt_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    student_id BIGINT NOT NULL
        REFERENCES users(user_id),

    course_id BIGINT NOT NULL
        REFERENCES courses(course_id),

    score NUMERIC(5,2) NOT NULL
        CHECK (score BETWEEN 0 AND 100),

    attempted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

## 6.10 Create Learning Resources

```sql
CREATE TABLE learning_resources (
    resource_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    course_id BIGINT NOT NULL
        REFERENCES courses(course_id),

    title TEXT NOT NULL,

    tags TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],

    metadata JSONB NOT NULL DEFAULT '{}'::JSONB
);
```

This demonstrates arrays and JSONB in one relational table.

---

# 🔗 7. Stage Three — Insert Test Data

Now let's populate our database.

## 7.1 Insert Users

```sql
INSERT INTO users (
    full_name,
    email,
    role
)
VALUES
    ('Aman Singh', 'aman@example.com', 'STUDENT'),
    ('Riya Sharma', 'riya@example.com', 'STUDENT'),
    ('Arjun Verma', 'arjun@example.com', 'INSTRUCTOR');
```

## 7.2 Insert Courses

```sql
INSERT INTO courses (
    course_code,
    title,
    level,
    metadata
)
VALUES
    (
        'DBMS-01',
        'Database Management Systems',
        'INTERMEDIATE',
        '{"category":"CSE","language":"English"}'
    ),
    (
        'DSA-01',
        'Data Structures and Algorithms',
        'BEGINNER',
        '{"category":"CSE","language":"English"}'
    );
```

## 7.3 Insert Lessons

```sql
INSERT INTO lessons (
    course_id,
    title,
    content
)
VALUES
    (1, 'Introduction to DBMS', 'Database fundamentals'),
    (1, 'Relational Model', 'Tables and relationships'),
    (1, 'SQL Fundamentals', 'Querying relational data'),
    (2, 'Arrays', 'Array data structures'),
    (2, 'Linked Lists', 'Linked list fundamentals');
```

## 7.4 Insert Enrolments

```sql
INSERT INTO enrolments (
    student_id,
    course_id
)
VALUES
    (1, 1),
    (1, 2),
    (2, 1);
```

## 7.5 Insert Quiz Attempts

```sql
INSERT INTO quiz_attempts (
    student_id,
    course_id,
    score
)
VALUES
    (1, 1, 85),
    (1, 1, 92),
    (2, 1, 78),
    (1, 2, 88);
```

## 7.6 Insert Resources

```sql
INSERT INTO learning_resources (
    course_id,
    title,
    tags,
    metadata
)
VALUES
(
    1,
    'PostgreSQL Indexing Guide',
    ARRAY['POSTGRESQL', 'INDEXING', 'DBMS'],
    '{"format":"article","difficulty":"advanced"}'
),
(
    2,
    'Array Visualisation',
    ARRAY['DSA', 'ARRAYS'],
    '{"format":"interactive","difficulty":"beginner"}'
);
```

---

# 🔎 8. Stage Four — Query Engineering Challenge

A database is not useful merely because it stores data.

We must retrieve meaningful information efficiently.

## Challenge 1 — Retrieve All Students

```sql
SELECT
    user_id,
    full_name,
    email
FROM users
WHERE role = 'STUDENT';
```

Concepts:

- SELECT.
- WHERE.
- ENUM comparison.
- Projection.

## Challenge 2 — Find Students Enrolled in Courses

```sql
SELECT
    u.full_name,
    c.title,
    e.status,
    e.enrolled_at
FROM enrolments e
JOIN users u
    ON e.student_id = u.user_id
JOIN courses c
    ON e.course_id = c.course_id;
```

Concepts:

- INNER JOIN.
- Foreign keys.
- Multi-table query engineering.

## Challenge 3 — Calculate Average Quiz Scores

```sql
SELECT
    student_id,
    course_id,
    AVG(score) AS average_score
FROM quiz_attempts
GROUP BY
    student_id,
    course_id;
```

Concepts:

- Aggregation.
- GROUP BY.
- AVG.

## Challenge 4 — Find the Latest Attempt Per Student

```sql
SELECT DISTINCT ON (student_id)
    student_id,
    course_id,
    score,
    attempted_at
FROM quiz_attempts
ORDER BY
    student_id,
    attempted_at DESC,
    attempt_id DESC;
```

Concepts:

- PostgreSQL DISTINCT ON.
- Ordering.
- Deterministic tie-breaking.

## Challenge 5 — Rank Quiz Performance

```sql
SELECT
    student_id,
    course_id,
    score,

    RANK() OVER (
        PARTITION BY course_id
        ORDER BY score DESC
    ) AS course_rank

FROM quiz_attempts;
```

Concepts:

- Window functions.
- PARTITION BY.
- RANK.

## Challenge 6 — Retrieve Students Without Enrolments

```sql
SELECT
    u.user_id,
    u.full_name
FROM users u
WHERE u.role = 'STUDENT'
  AND NOT EXISTS (
      SELECT 1
      FROM enrolments e
      WHERE e.student_id = u.user_id
  );
```

Concepts:

- NOT EXISTS.
- Correlated subqueries.
- Anti-join reasoning.

## Challenge 7 — Query JSONB Metadata

```sql
SELECT *
FROM learning_resources
WHERE metadata @> '{"difficulty":"advanced"}'::JSONB;
```

Concepts:

- JSONB containment.
- Document querying.

## Challenge 8 — Search Resource Tags

```sql
SELECT *
FROM learning_resources
WHERE tags @> ARRAY['POSTGRESQL'];
```

Concepts:

- Arrays.
- Containment operators.

## Challenge 9 — Calculate Completion Statistics

```sql
SELECT
    course_id,
    COUNT(*) AS total_enrolments,

    COUNT(*) FILTER (
        WHERE status = 'COMPLETED'
    ) AS completed_enrolments

FROM enrolments
GROUP BY course_id;
```

Concepts:

- Conditional aggregation.
- FILTER.
- GROUP BY.

## Challenge 10 — Retrieve the Top Three Attempts Per Student

```sql
SELECT
    s.user_id,
    s.full_name,
    recent.score,
    recent.attempted_at

FROM users s

LEFT JOIN LATERAL (
    SELECT
        score,
        attempted_at
    FROM quiz_attempts q
    WHERE q.student_id = s.user_id
    ORDER BY
        attempted_at DESC,
        attempt_id DESC
    LIMIT 3
) recent ON TRUE

WHERE s.role = 'STUDENT';
```

Concepts:

- LATERAL.
- Row-dependent queries.
- LEFT JOIN.

---

# ⚡ 9. Stage Five — Index Engineering

Now imagine our platform has:

- 10 million users.
- 50 million quiz attempts.
- 100 million learning events.

A query that works on 100 rows may become expensive at much larger scale.

Indexes can improve data retrieval when their access paths match the workload.

## 9.1 Index Foreign-Key Lookup Patterns

```sql
CREATE INDEX idx_enrolments_student
ON enrolments(student_id);
```

```sql
CREATE INDEX idx_enrolments_course
ON enrolments(course_id);
```

These indexes support common lookup patterns.

Remember that PostgreSQL automatically creates indexes for primary-key and unique constraints, but does not automatically create an index on every referencing foreign-key column.

## 9.2 Composite Index

```sql
CREATE INDEX idx_quiz_student_time
ON quiz_attempts(
    student_id,
    attempted_at DESC
);
```

This index may help queries that filter by student and order by attempt time.

## 9.3 Partial Index

```sql
CREATE INDEX idx_active_enrolments
ON enrolments(student_id)
WHERE status = 'ACTIVE';
```

This index contains entries only for rows satisfying the predicate.

It may be useful when active enrolments are a frequent query target.

## 9.4 GIN Index for Arrays

```sql
CREATE INDEX idx_resources_tags
ON learning_resources
USING GIN(tags);
```

## 9.5 GIN Index for JSONB

```sql
CREATE INDEX idx_resources_metadata
ON learning_resources
USING GIN(metadata);
```

## 9.6 Full-Text Search Index

```sql
CREATE INDEX idx_lessons_search
ON lessons
USING GIN(search_vector);
```

### Index Engineering Review

An index is not free.

It adds:

- Storage overhead.
- Write overhead.
- Maintenance work.
- Additional planning choices.

Create indexes for demonstrated query requirements, not simply because a column exists.

---

# 📊 10. Stage Six — Query Performance Investigation

Now we investigate query performance.

Suppose:

```sql
SELECT *
FROM quiz_attempts
WHERE student_id = 1
ORDER BY attempted_at DESC;
```

First, inspect the estimated plan.

```sql
EXPLAIN
SELECT *
FROM quiz_attempts
WHERE student_id = 1
ORDER BY attempted_at DESC;
```

Then inspect actual execution:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM quiz_attempts
WHERE student_id = 1
ORDER BY attempted_at DESC;
```

## 10.1 Understand the Plan

Important information includes:

| Plan field | Meaning |
|---|---|
| Seq Scan | Sequential table scan |
| Index Scan | Index-based access |
| Bitmap Heap Scan | Heap access using a bitmap |
| Nested Loop | Nested-loop join |
| Hash Join | Hash-based join |
| Merge Join | Ordered-input join |
| Sort | Sorting operation |
| Actual Rows | Rows produced during execution |
| Plan Rows | Estimated rows |
| Buffers | Buffer activity |
| Execution Time | Measured execution duration |

## 10.2 Compare Estimated and Actual Rows

Suppose the planner estimates:

```text
Plan Rows: 100
```

But execution produces:

```text
Actual Rows: 10000
```

That difference may indicate inaccurate statistics or a difficult estimation problem.

Investigate before changing configuration.

## 10.3 Investigate Buffer Activity

The `BUFFERS` option reports buffer activity for supported plan nodes.

It helps identify memory and storage access patterns.

However, a PostgreSQL shared-buffer read is not automatically a physical disk read.

## 10.4 Update Statistics

```sql
ANALYZE quiz_attempts;
```

ANALYZE collects statistics that help the planner make estimates.

### Performance Investigation Workflow

```text
         SLOW QUERY REPORTED
                 |
                 v
           REPRODUCE QUERY
                 |
                 v
         EXPLAIN ANALYZE
                 |
                 v
        INSPECT PLAN NODES
                 |
                 v
       CHECK ROW ESTIMATES
                 |
                 v
       INSPECT BUFFER USAGE
                 |
                 v
       REVIEW INDEX DESIGN
                 |
                 v
       CHECK TABLE STATISTICS
                 |
                 v
        APPLY ONE CHANGE
                 |
                 v
       BENCHMARK AGAIN
```

**Never claim an index improved performance without measuring before and after under comparable conditions.**

---

# 🔐 11. Stage Seven — Transaction and Concurrency Challenge

Now consider a learning platform that tracks limited mentor appointment slots.

Two students attempt to reserve the same slot.

Both applications check availability.

Both see the slot as available.

Both try to book it.

What prevents double booking?

The answer must be enforced by the database, not just by frontend logic.

## 11.1 Create a Reservation Table

```sql
CREATE EXTENSION IF NOT EXISTS btree_gist;
```

```sql
CREATE TABLE mentor_bookings (
    booking_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    mentor_id BIGINT NOT NULL,

    booking_period TSTZRANGE NOT NULL,

    EXCLUDE USING GIST (
        mentor_id WITH =,
        booking_period WITH &&
    )
);
```

## 11.2 Understand the Integrity Rule

```text
SAME MENTOR
     |
     v
COMPARE BOOKING PERIODS
     |
     v
DO THEY OVERLAP?
     |
   +---+---+
   |       |
  YES      NO
   |       |
   v       v
REJECT   ALLOW
```

## 11.3 Test a Transaction

```sql
BEGIN;

INSERT INTO mentor_bookings (
    mentor_id,
    booking_period
)
VALUES (
    101,
    tstzrange(
        '2026-12-22 10:00:00+00',
        '2026-12-22 11:00:00+00',
        '[)'
    )
);

COMMIT;
```

Try to insert another overlapping reservation for mentor 101.

The exclusion constraint prevents the conflict.

## 11.4 Investigate Isolation

Open two database sessions and investigate:

- READ COMMITTED.
- REPEATABLE READ.
- SERIALIZABLE.

Observe what happens when both sessions modify related records.

### Important

PostgreSQL's REPEATABLE READ implements snapshot isolation and can permit serialization anomalies such as write skew.

SERIALIZABLE uses Serializable Snapshot Isolation and may abort a transaction that cannot safely be serialised.

Applications must be prepared to retry transactions when appropriate.

---

# 🧬 12. Stage Eight — MVCC, VACUUM and Storage Investigation

We now investigate how updates affect physical storage.

## 12.1 Create an Investigation Table

```sql
CREATE TABLE mvcc_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL
);
```

## 12.2 Insert a Record

```sql
INSERT INTO mvcc_lab(message)
VALUES ('Version One');
```

## 12.3 Inspect the Tuple Location

```sql
SELECT
    ctid,
    xmin,
    xmax,
    *
FROM mvcc_lab;
```

## 12.4 Update the Record

```sql
UPDATE mvcc_lab
SET message = 'Version Two'
WHERE id = 1;
```

Inspect it again:

```sql
SELECT
    ctid,
    xmin,
    xmax,
    *
FROM mvcc_lab;
```

You may observe a changed CTID.

The exact tuple metadata depends on transaction and storage state.

## 12.5 Investigate VACUUM

```sql
VACUUM (VERBOSE) mvcc_lab;
```

This reports maintenance information.

### What Should You Understand?

- UPDATE creates a new row version under MVCC.
- Old versions may become dead tuples.
- VACUUM can make eligible space reusable.
- Long-running transactions can delay cleanup.
- VACUUM FULL rewrites the table and takes a stronger lock.
- CTID is not a permanent identifier.

---

# 📝 13. Stage Nine — WAL and Recovery Design

A database that stores correct information but cannot recover from failure is not a reliable production system.

Let's design a basic recovery strategy.

## 13.1 Understand the Recovery Layers

```text
              DATABASE PROTECTION
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        WAL         BACKUP     REPLICATION
          |           |           |
          v           v           v
       CRASH       RESTORE      STANDBY
      RECOVERY      DATA       AVAILABILITY
```

These mechanisms solve different problems.

### WAL

Supports crash recovery and forms the basis for physical replication.

### Base Backup

Provides a starting copy of the database cluster for restoration.

### WAL Archiving

Allows recovery beyond the base backup when the required WAL is available.

### Replication

Maintains another server with changes from a primary.

### Point-in-Time Recovery

Restores a backup and replays WAL to a selected recovery point.

## 13.2 Example Configuration Concepts

```conf
wal_level = replica
archive_mode = on
archive_command = '...'
```

This is illustrative configuration only.

A real `archive_command` must be designed and tested for the deployment environment.

Never use a placeholder command as a production archiving configuration.

## 13.3 Recovery Planning Questions

1. What is the recovery point objective?
2. What is the recovery time objective?
3. How frequently are backups taken?
4. Is WAL archived continuously?
5. Are backups stored separately from the database server?
6. Are backups tested through restoration?
7. How are replication failures detected?
8. How is accidental deletion handled?

### Important

A successful backup job does not prove that recovery will work.

Perform restoration tests.

---

# 🧱 14. Stage Ten — Partitioning and Large-Scale Data

Learning events can grow extremely quickly.

For example:

- Lesson opened.
- Video played.
- Quiz started.
- Quiz completed.
- Assignment submitted.
- AI assistant interaction recorded.

These are event-like records.

A large event table may benefit from partitioning.

## 14.1 Create a Partitioned Events Table

```sql
CREATE TABLE learning_events (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY,

    user_id BIGINT NOT NULL,

    event_type TEXT NOT NULL,

    event_time TIMESTAMPTZ NOT NULL,

    event_data JSONB NOT NULL DEFAULT '{}'::JSONB,

    PRIMARY KEY (event_id, event_time)
)
PARTITION BY RANGE (event_time);
```

## 14.2 Create Partitions

```sql
CREATE TABLE learning_events_2026_12
PARTITION OF learning_events
FOR VALUES FROM ('2026-12-01 00:00:00+00')
TO ('2027-01-01 00:00:00+00');
```

```sql
CREATE TABLE learning_events_2027_01
PARTITION OF learning_events
FOR VALUES FROM ('2027-01-01 00:00:00+00')
TO ('2027-02-01 00:00:00+00');
```

## 14.3 Insert Events

```sql
INSERT INTO learning_events (
    user_id,
    event_type,
    event_time,
    event_data
)
VALUES (
    101,
    'LESSON_COMPLETED',
    '2026-12-20 10:00:00+00',
    '{"lesson_id":42}'
);
```

PostgreSQL routes the row to the matching partition.

## 14.4 Query a Time Range

```sql
SELECT *
FROM learning_events
WHERE event_time >= '2026-12-01 00:00:00+00'
  AND event_time < '2027-01-01 00:00:00+00';
```

This query can benefit from partition pruning.

### Important

Partitioning does not automatically make every query faster.

The partition key, query predicates, partition count and workload all matter.

Also, declarative partitioning does not distribute partitions across separate servers automatically.

---

# 🔍 15. Stage Eleven — Full-Text Search

Suppose a student searches:

"How does PostgreSQL indexing work?"

A basic LIKE query may not provide the search semantics we want.

PostgreSQL provides full-text search.

## 15.1 Create a Search Vector

```sql
UPDATE lessons
SET search_vector =
    to_tsvector(
        'english',
        COALESCE(title, '') || ' ' ||
        COALESCE(content, '')
    );
```

## 15.2 Create a GIN Index

```sql
CREATE INDEX idx_lessons_search
ON lessons
USING GIN(search_vector);
```

## 15.3 Search

```sql
SELECT
    lesson_id,
    title
FROM lessons
WHERE search_vector @@
    plainto_tsquery(
        'english',
        'postgresql indexing'
    );
```

This is lexical full-text search.

It performs tokenisation, normalisation and matching according to the configured text-search rules.

It is not the same as semantic search using vector embeddings.

---

# 🧪 16. Stage Twelve — Automated Testing and Data Integrity

A professional database schema must be tested.

We should not assume that because a CREATE TABLE statement succeeded, the schema is correct.

## 16.1 Positive Tests

Test valid operations:

- Creating a user.
- Creating a course.
- Enrolling a student.
- Submitting an assignment.
- Recording a quiz attempt.

## 16.2 Negative Tests

Test invalid operations:

- Duplicate email.
- Invalid ENUM value.
- Negative assignment score.
- Enrolment referencing a nonexistent user.
- Invalid foreign-key reference.
- Duplicate student-course enrolment.

## 16.3 Boundary Tests

Test:

- Empty text.
- NULL.
- Zero score.
- Maximum score.
- Large strings.
- Timestamp boundaries.
- Empty arrays.
- Missing JSONB keys.

## 16.4 Concurrency Tests

Test:

- Two users booking the same mentor slot.
- Two transactions updating the same account.
- Simultaneous enrolment attempts.
- Serialization failures.

## 16.5 Migration Tests

Test:

- Adding a new column.
- Adding a constraint.
- Creating an index.
- Backfilling old data.
- Rolling forward to the new schema.

### Testing Matrix

| Test category | Main objective |
|---|---|
| Functional | Correct query results |
| Integrity | Invalid data rejected |
| Boundary | Edge cases handled |
| Concurrency | Conflicting operations controlled |
| Performance | Query behaviour measured |
| Recovery | Data can be restored |
| Migration | Schema changes are safe |

---

# 🧯 17. Stage Thirteen — Production Incident Simulations

Now imagine you are the database engineer on call.

Your monitoring system reports a problem.

You must investigate it systematically.

## Incident A — Application Queries Are Slow

Possible causes:

- Missing or unsuitable indexes.
- Incorrect query structure.
- Stale statistics.
- Excessive data retrieval.
- Lock contention.
- I/O pressure.
- Memory pressure.
- Poor cardinality estimates.

Investigation:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT ...;
```

Do not assume the missing index is always the cause.

## Incident B — Database Disk Is Filling Up

Possible causes:

- Rapid data growth.
- WAL retention.
- Replication slot retention.
- Failed WAL archiving.
- Large temporary files.
- Excessive table or index growth.

Investigate:

- Filesystem usage.
- Database size.
- WAL retention.
- Replication slots.
- Long-running transactions.
- Maintenance activity.

Never manually delete files from `pg_wal`.

## Incident C — Database Has Many Dead Tuples

Possible causes:

- High UPDATE/DELETE activity.
- Delayed vacuum.
- Long-running transactions.
- Replication feedback or retention issues.

Investigate table statistics and autovacuum behaviour.

## Incident D — Users Cannot Connect

Possible causes:

- Connection limit reached.
- Network failure.
- Authentication failure.
- Server unavailable.
- Connection pool exhaustion.

Inspect:

```sql
SELECT
    state,
    COUNT(*)
FROM pg_stat_activity
GROUP BY state;
```

## Incident E — Duplicate Bookings

Possible causes:

- Application-only validation.
- Missing database constraints.
- Incorrect transaction boundaries.
- Incorrect reservation model.

A database exclusion constraint may be appropriate for interval-overlap prevention.

## Incident F — Accidental Data Deletion

Possible recovery options depend on:

- Available backups.
- Archived WAL.
- Recovery configuration.
- Time of deletion.
- Whether the database remains operational.

Replication alone does not guarantee recovery from accidental deletion.

---

# 📚 18. PostgreSQL Architecture — Final Integrated Diagram

Let's bring everything together.

```text
                   APPLICATIONS
                        |
                        v
                CONNECTION LAYER
                        |
                        v
                 POSTMASTER PROCESS
                        |
                        v
                 BACKEND PROCESS
                        |
                        v
               SQL EXECUTION PIPELINE
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
     PARSER          ANALYSER          REWRITER
       |                |                |
       +----------------+----------------+
                        |
                        v
                     PLANNER
                        |
                        v
                     EXECUTOR
                        |
           +------------+------------+
           |                         |
           v                         v
      BUFFER MANAGER             INDEX ACCESS
           |                         |
           +------------+------------+
                        |
                        v
                   HEAP STORAGE
                        |
           +------------+------------+
           |                         |
           v                         v
          MVCC                      LOCKS
           |                         |
           +------------+------------+
                        |
                        v
                 TRANSACTION SYSTEM
                        |
                        v
                       WAL
                        |
           +------------+------------+
           |                         |
           v                         v
       CHECKPOINT                  RECOVERY
           |                         |
           +------------+------------+
                        |
                        v
                 PERSISTENT STORAGE
```

Additional server processes support maintenance, replication, checkpoints and other activities.

This is the mental architecture you should carry into Level 2.

---

# 🎓 19. AKTU Examination Preparation — Full L1 Revision

The following questions cover the major conceptual areas of PostgreSQL L1.

## Section A — Short Answer Questions

1. Define DBMS and RDBMS.
2. What is PostgreSQL?
3. Define relation, tuple and attribute.
4. What is a primary key?
5. What is a foreign key?
6. Define functional dependency.
7. What is normalisation?
8. Define 1NF, 2NF and 3NF.
9. What is an ENUM?
10. What is a DOMAIN?
11. What is an index?
12. What is a B-tree?
13. Define ACID properties.
14. What is MVCC?
15. What is a deadlock?
16. Define WAL.
17. What is a checkpoint?
18. What is VACUUM?
19. What is a CTE?
20. What is a window function?
21. What is JSONB?
22. What is partition pruning?
23. What is a PostgreSQL extension?
24. What is a recursive query?
25. What is query optimisation?

## Section B — Long Answer Questions

1. Explain the architecture of PostgreSQL.
2. Explain the SQL execution pipeline.
3. Explain normalisation with examples.
4. Explain different PostgreSQL index types.
5. Explain ACID properties.
6. Explain transaction schedules and conflict serializability.
7. Explain MVCC and transaction isolation.
8. Explain lock modes and deadlocks.
9. Explain WAL and crash recovery.
10. Explain VACUUM and autovacuum.
11. Explain PostgreSQL heap-page architecture.
12. Explain system catalogues.
13. Explain SQL joins and aggregation.
14. Explain subqueries and recursive CTEs.
15. Explain window functions.
16. Explain JSONB and its indexing.
17. Explain full-text search.
18. Explain table partitioning.
19. Explain PostgreSQL extensions.
20. Explain physical and logical replication.

## Section C — SQL Programming Questions

1. Create a student table with primary key and unique constraints.
2. Create a course table with ENUM difficulty.
3. Write a query to retrieve students enrolled in a course.
4. Calculate average marks using GROUP BY.
5. Find students who have not enrolled in any course.
6. Find the latest record per student.
7. Rank students using a window function.
8. Write a recursive CTE to retrieve hierarchical data.
9. Create a JSONB column and query its values.
10. Create a GIN index.
11. Create a range-based reservation table.
12. Prevent overlapping reservations using an exclusion constraint.
13. Create a partitioned event table.
14. Write an UPSERT query.
15. Analyse a query using EXPLAIN ANALYZE.

---

# 🧠 20. GATE-Style Mastery Assessment

Try answering these questions without looking at the explanations.

### Question 1 — Normalisation

A relation has a composite candidate key `(student_id, course_id)`.

An attribute `student_name` depends only on `student_id`.

Which normal form is violated?

**Answer:** 2NF, assuming the dependency is a partial dependency of a non-prime attribute on part of the candidate key.

### Question 2 — NULL Semantics

What is the result of:

```sql
SELECT NULL = NULL;
```

**Answer:** UNKNOWN, represented as NULL in SQL results.

### Question 3 — Indexing

Does creating an index guarantee that PostgreSQL will use it?

**Answer:** No.

### Question 4 — ACID

Which ACID property concerns transaction effects surviving successful commit and subsequent failures?

**Answer:** Durability.

### Question 5 — MVCC

Does every UPDATE simply overwrite the existing tuple version?

**Answer:** No. PostgreSQL's MVCC implementation creates new tuple versions.

### Question 6 — Isolation

Can PostgreSQL REPEATABLE READ permit write skew?

**Answer:** Yes.

### Question 7 — Deadlock

What does PostgreSQL do when it detects a deadlock?

**Answer:** It aborts one of the transactions to break the deadlock.

### Question 8 — WAL

What must be safely written before the corresponding dirty data page reaches its permanent storage location?

**Answer:** The relevant WAL records.

### Question 9 — VACUUM

Does ordinary VACUUM generally shrink the table's physical file?

**Answer:** No.

### Question 10 — Aggregation

What is the difference between COUNT(*) and COUNT(column)?

**Answer:** COUNT(*) counts rows; COUNT(column) counts non-NULL values.

### Question 11 — Window Functions

Does ROW_NUMBER assign the same rank to tied rows?

**Answer:** No. It assigns distinct row numbers.

### Question 12 — CTEs

Is a CTE automatically materialised in every PostgreSQL version and circumstance?

**Answer:** No.

### Question 13 — JSONB

Does JSONB preserve original object key order and whitespace?

**Answer:** No.

### Question 14 — Partitioning

Is PostgreSQL declarative partitioning equivalent to distributing data across independent servers?

**Answer:** No.

### Question 15 — Full-Text Search

Is PostgreSQL full-text search the same as semantic vector search?

**Answer:** No.

### Question 16 — Exclusion Constraints

Which operator checks whether two ranges overlap?

**Answer:** `&&`.

### Question 17 — Query Planning

Are EXPLAIN cost values expressed directly in milliseconds?

**Answer:** No.

### Question 18 — Replication

Does replication replace a tested backup and recovery strategy?

**Answer:** No.

---

# 🧪 21. Final Independent Assessment — 100 Marks

This is your formal L1 assessment.

You should attempt it without reading previous answers.

## Part A — Database Fundamentals: 15 Marks

- Explain relational modelling.
- Identify candidate keys.
- Explain functional dependencies.
- Differentiate normal forms.
- Explain PostgreSQL data types.

## Part B — SQL Engineering: 20 Marks

Write queries involving:

- Joins.
- Aggregation.
- Subqueries.
- CTEs.
- Window functions.
- Set operations.
- DML.
- JSONB.

## Part C — Integrity and Transactions: 15 Marks

Demonstrate understanding of:

- Constraints.
- ACID.
- Transaction isolation.
- MVCC.
- Locks.
- Deadlocks.

## Part D — Storage and Performance: 15 Marks

Explain:

- Heap pages.
- Tuple versions.
- Indexes.
- Buffer management.
- Query plans.
- VACUUM.

## Part E — Recovery and Operations: 15 Marks

Explain:

- WAL.
- Checkpoints.
- Crash recovery.
- Backup.
- Replication.
- Autovacuum.

## Part F — Architecture and Advanced Features: 20 Marks

Explain and apply:

- Partitioning.
- Extensions.
- JSONB.
- Full-text search.
- Range types.
- Recursive CTEs.
- LATERAL.
- Exclusion constraints.

## Assessment Interpretation

| Score | Interpretation |
|---:|---|
| 90–100 | Strong conceptual mastery |
| 80–89 | Good mastery with minor gaps |
| 70–79 | Developing engineering understanding |
| 60–69 | Important concepts need revision |
| Below 60 | Revisit foundational modules |

**Important:** A written score is only one measure of mastery.

You must also demonstrate practical understanding, explain your decisions and solve unfamiliar problems.

---

# 🧑‍💻 22. Evidence-Based L1 Completion Requirements

Before marking PostgreSQL L1 complete, collect evidence.

| Evidence | Required demonstration |
|---|---|
| Schema design | Design a relational schema |
| Normalisation | Explain functional dependencies and decomposition |
| SQL | Solve multi-table query problems |
| Integrity | Implement constraints |
| Transactions | Explain transaction behaviour |
| Concurrency | Analyse isolation anomalies |
| Indexing | Explain index selection |
| Query planning | Interpret EXPLAIN output |
| Storage | Explain heap and page structure |
| MVCC | Explain row-version visibility |
| WAL | Explain crash recovery |
| Maintenance | Explain VACUUM and ANALYZE |
| Partitioning | Design a partitioned table |
| Advanced SQL | Use CTEs and window functions |
| JSONB | Query structured documents |
| Full-text search | Build and query a search vector |
| Architecture | Trace a query through PostgreSQL |

### Completion Rule

You cannot claim practical competence simply because you copied SQL from a tutorial.

You must be able to:

1. Write the query yourself.
2. Explain why it works.
3. Predict important edge cases.
4. Test it.
5. Diagnose errors.
6. Justify the design.

---

# 🚀 23. What Comes After L1?

Now we move from conceptual understanding to implementation.

Remember our six mastery levels:

```text
                 DATABASE MASTERY
                        |
             +----------+----------+
             |                     |
             v                     v
          L1 — UNDERSTAND       L2 — IMPLEMENT
             |                     |
             v                     v
       KNOW HOW IT WORKS     BUILD IT YOURSELF
                                   |
                                   v
                              L3 — ENGINEER
                                   |
                                   v
                              DEBUG & OPTIMISE
                                   |
                                   v
                              L4 — EVALUATE
                                   |
                                   v
                              COMPARE & JUSTIFY
                                   |
                                   v
                              L5 — OPERATE
                                   |
                                   v
                              DEPLOY & MAINTAIN
                                   |
                                   v
                              L6 — INNOVATE
                                   |
                                   v
                            RESEARCH & CONTRIBUTE
```

## PostgreSQL L1 Completion

At L1, you should be able to explain:

- What PostgreSQL does.
- How it represents data.
- How it processes queries.
- How it stores data.
- How it handles transactions.
- How it manages concurrent operations.
- How it protects committed changes.
- How its advanced features fit together.

## PostgreSQL L2 — Implement

The next level changes the learning experience.

You will move from understanding individual concepts to independently building and configuring working PostgreSQL systems.

Expected practical areas include:

1. PostgreSQL installation and configuration.
2. Database and schema management.
3. Advanced SQL implementation.
4. Database design and migrations.
5. Application integration.
6. Transaction implementation.
7. Index implementation.
8. JSONB and full-text search implementation.
9. Partitioned database implementation.
10. Automated testing.
11. Query-plan investigation.
12. Practical database projects.

Tier A technologies will eventually require progression through all six levels.

---

# 🏆 24. PostgreSQL L1 Final Declaration

```text
╔══════════════════════════════════════════╗
║                                          ║
║          POSTGRESQL — LEVEL 1            ║
║                                          ║
║            UNDERSTAND                    ║
║                                          ║
║   [ ] Database Foundations               ║
║   [ ] Relational Modelling               ║
║   [ ] SQL Engineering                    ║
║   [ ] Data Integrity                     ║
║   [ ] Transactions                       ║
║   [ ] Concurrency Control                ║
║   [ ] Indexing                           ║
║   [ ] Storage Architecture               ║
║   [ ] WAL and Recovery                   ║
║   [ ] Database Maintenance               ║
║   [ ] Advanced PostgreSQL Features       ║
║   [ ] Complete Architecture              ║
║   [ ] Capstone Assessment                ║
║                                          ║
║          MASTERY: EVIDENCE REQUIRED      ║
║                                          ║
╚══════════════════════════════════════════╝
```

**L1 completion is earned through demonstrated understanding, not merely by reaching the final module.**

---

# ❤️ 25. Final Words — Think Like an Engineer

When you started learning DBMS, you might have thought:

"Database means tables, rows and SQL queries." 😅

But now you have explored a much bigger system.

You have seen how:

- Data modelling controls information structure.
- Constraints protect correctness.
- SQL expresses operations.
- The planner chooses execution strategies.
- Indexes support data access.
- MVCC coordinates row visibility.
- Locks coordinate conflicting operations.
- WAL protects committed changes.
- VACUUM maintains storage health.
- Replication maintains additional database copies.
- Recovery protects against failures.

These concepts are not isolated examination topics.

They are parts of one engineering discipline.

**The goal is not to become someone who memorises PostgreSQL commands. The goal is to become someone who can investigate a database problem, understand its underlying cause and design a technically sound solution.** 🚀

And remember:

A database engineer who knows 500 SQL commands but cannot explain why a query is slow is still missing an important skill. 😂

**Congratulations on reaching the PostgreSQL L1 capstone. Your next challenge is to turn this understanding into working systems.** 🥹💻
