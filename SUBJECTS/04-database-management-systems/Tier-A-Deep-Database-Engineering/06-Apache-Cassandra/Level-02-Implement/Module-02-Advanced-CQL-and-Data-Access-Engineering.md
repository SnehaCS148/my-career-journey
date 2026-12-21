# 🚀 APACHE CASSANDRA
# LEVEL 02 — IMPLEMENT 🛠️
## MODULE 02 — ADVANCED CQL AND DATA ACCESS ENGINEERING

> 🧠 From writing database queries to engineering efficient data access patterns.

**Difficulty:** Beginner → Intermediate → Advanced  
**Primary focus:** Advanced CQL, prepared statements, data types, indexing, pagination, batches, lightweight transactions and query engineering.  
**Database:** Apache Cassandra  
**Programming:** Python, Java, TypeScript / Node.js

---

# 🌟 00. WELCOME TO MODULE 02!

Imagine karo tum ek online learning platform bana rahe ho.

Platform par:

- 10,000 students hain.
- 500 courses hain.
- Har student ki learning history hai.
- Har course ke lessons hain.
- Students daily activities perform karte hain.
- Har activity database mein save hoti hai.

Ab imagine karo:

Tumhe ek student ki complete learning history dikhani hai.

Tumhare database mein millions of activity records hain.

Question:

**Kya tum simply `SELECT * FROM activities` likhkar saara data fetch kar loge?**

Technically, kuch situations mein query execute ho sakti hai, lekin kya woh efficient hogi? Kya woh application ke workload ke liye suitable hogi? Kya woh large-scale system mein perform karegi?

Yahi difference hai:

```text
BEGINNER APPROACH
"Query kaise likhte hain?"
          |
          v
INTERMEDIATE APPROACH
"Query kaise execute hoti hai?"
          |
          v
ENGINEERING APPROACH
"Is workload ke liye correct
data access pattern kya hai?"
```

Module 02 ka mission third approach develop karna hai. 😎

## 🎯 Module completion target

By the end of this module, you should be able to:

1. Understand advanced CQL operations.
2. Design queries around partition keys and clustering columns.
3. Use prepared statements correctly.
4. Work with Cassandra collections and complex types.
5. Understand TTL and timestamps.
6. Understand tombstones and deletion implications.
7. Implement pagination.
8. Understand batch statements.
9. Implement lightweight transactions.
10. Understand secondary indexes and SAI.
11. Identify inefficient queries.
12. Design query-specific tables.
13. Measure data-access performance.
14. Build a Query Engineering Laboratory.

---

# 🧭 01. COMPLETE MODULE LEARNING MAP

```text
           MODULE 02
    ADVANCED CQL ENGINEERING
                 |
    +------------+-------------+
    |            |             |
    v            v             v
  CQL         DATA TYPES     QUERY DESIGN
    |            |             |
    v            v             v
 Prepared      Collections   Partition keys
 Statements    Tuples        Clustering
 Parameters    UDTs          Access patterns
    |            |             |
    +------------+-------------+
                 |
    +------------+-------------+
    |            |             |
    v            v             v
 PAGINATION    BATCHES        LWT
    |            |             |
    v            v             v
 Large data    Write groups   Conditional
 retrieval     and tradeoffs  operations
    |            |             |
    +------------+-------------+
                 |
                 v
          INDEXING & SAI
                 |
                 v
         QUERY ENGINEERING
                 |
                 v
          🏆 FINAL PROJECT
```

## Complete chapter structure

| Chapter | Topic |
|---|---|
| 01 | Understanding Advanced CQL |
| 02 | Query-First Data Modelling |
| 03 | Primary Keys and Query Restrictions |
| 04 | Prepared Statements and Parameter Binding |
| 05 | Advanced INSERT, SELECT, UPDATE and DELETE |
| 06 | Cassandra Data Types |
| 07 | Collections: List, Set and Map |
| 08 | Tuples and User-Defined Types |
| 09 | TTL and Timestamp Engineering |
| 10 | Tombstones and Deletion Behaviour |
| 11 | Pagination and Large Result Sets |
| 12 | Batch Statements |
| 13 | Lightweight Transactions and Conditional Writes |
| 14 | Secondary Indexing and Storage-Attached Indexing |
| 15 | Query Filtering and ALLOW FILTERING |
| 16 | Data Access Pattern Engineering |
| 17 | Query Performance and Debugging |
| 18 | Application-Level Data Access Architecture |
| 19 | Industry Engineering Challenges |
| 20 | Final Project — Query Engineering Laboratory |

---

# 🧩 CHAPTER 01 — UNDERSTANDING ADVANCED CQL

## 1.1 What is CQL?

CQL stands for Cassandra Query Language.

It is the language used to interact with Cassandra.

You already know basic operations:

```sql
CREATE TABLE
INSERT
SELECT
UPDATE
DELETE
```

But CQL is not simply SQL with a different name.

CQL has been designed around Cassandra's distributed architecture and data model.

### SQL vs CQL: A conceptual difference

Imagine a relational database.

You might design normalised tables and use joins to combine data.

Cassandra usually follows a different approach.

You identify the queries your application needs and design tables to serve those queries efficiently.

```text
RELATIONAL APPROACH

          TABLE A
             |
             | JOIN
             |
          TABLE B
             |
             v
          RESULT


CASSANDRA APPROACH

        QUERY REQUIREMENT
               |
               v
         DESIGN TABLE
               |
               v
       STORE QUERY-READY DATA
               |
               v
        EXECUTE QUERY
```

### Important distinction

Cassandra supports CQL syntax that resembles SQL, but it does not provide the same relational execution model.

For example:

- Arbitrary joins are not supported.
- Foreign-key constraints are not provided like in relational databases.
- Query design is strongly influenced by the primary key.
- Data duplication is often intentional.
- Transactions have different semantics.

## 1.2 What is a query?

A query is a request made to a database.

Example:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

Break it down:

| Part | Meaning |
|---|---|
| `SELECT` | What information do we want? |
| `name` | Which column? |
| `FROM students` | From which table? |
| `WHERE` | Under what condition? |
| `student_id = 101` | Which student? |

## 1.3 Types of CQL statements

| Category | Purpose | Examples |
|---|---|---|
| DDL | Define database structure | CREATE, ALTER, DROP |
| DML | Modify data | INSERT, UPDATE, DELETE |
| DQL | Retrieve data | SELECT |
| TCL-like concepts | Conditional and batch operations | LWT, BATCH |

The last row is a conceptual grouping, not a claim that Cassandra implements the same transaction-control language as SQL databases.

## 1.4 Query execution mental model

```text
       APPLICATION
            |
            v
       CQL STATEMENT
            |
            v
       DRIVER PROCESSING
            |
            v
       CASSANDRA NODE
            |
            v
      QUERY COORDINATION
            |
            v
      RELEVANT PARTITIONS
            |
            v
       RESULT / RESPONSE
            |
            v
       APPLICATION DATA
```

The coordinator node handles the request and communicates with the relevant replicas.

The exact execution path depends on the query, data model, consistency level and cluster topology.

---

# 🧩 CHAPTER 02 — QUERY-FIRST DATA MODELLING

This is one of the most important chapters in the entire Cassandra curriculum.

Read it carefully. 🧠

## 2.1 What does query-first modelling mean?

Imagine you are building a student learning platform.

Before creating tables, list the questions your application needs to answer.

For example:

1. Find a student by ID.
2. Find all courses of a student.
3. Find recent activity of a student.
4. Find students enrolled in a particular course.
5. Find course details by course ID.

These are called **access patterns**.

An access pattern describes how an application needs to read or write data.

### The correct engineering sequence

```text
          APPLICATION IDEA
                 |
                 v
          IDENTIFY QUERIES
                 |
                 v
          IDENTIFY ACCESS
             PATTERNS
                 |
                 v
          DESIGN PRIMARY KEY
                 |
                 v
          DESIGN TABLES
                 |
                 v
          IMPLEMENT QUERIES
                 |
                 v
          TEST PERFORMANCE
```

### Wrong approach

```text
Create random tables
       |
       v
Write random queries
       |
       v
Discover queries are inefficient
       |
       v
Redesign everything 😭
```

### Better approach

```text
Understand requirements
       |
       v
List queries
       |
       v
Design tables
       |
       v
Validate queries
       |
       v
Implement application
```

## 2.2 One query, one table: Is it a rule?

You may hear that Cassandra follows one-table-per-query design.

This is a useful modelling principle, but not a strict universal rule.

The actual goal is:

**Create tables that efficiently support the application's required access patterns.**

Sometimes one table can serve multiple related queries.

Sometimes multiple tables are necessary.

## 2.3 Example: Student platform

Required queries:

```text
Q1: Find student by ID.

Q2: Find courses of a student.

Q3: Find recent activity of a student.

Q4: Find enrolled students of a course.
```

Possible table design:

```text
students_by_id
student_courses_by_student
student_activity_by_student
students_by_course
```

Why four tables?

Because each table is designed around a specific access pattern.

### Data duplication is intentional

The same student or course information may appear in multiple tables.

That is called denormalisation.

In Cassandra, denormalisation is often used to make reads efficient.

But duplication introduces responsibilities:

- Keeping copies consistent.
- Handling partial write failures.
- Updating multiple tables.
- Designing repair or reconciliation workflows.

---

# 🧩 CHAPTER 03 — PRIMARY KEYS AND QUERY RESTRICTIONS

## 3.1 Why is the primary key important?

In Cassandra, the primary key determines how rows are partitioned and identified.

Let's understand the two major components:

```text
          PRIMARY KEY
               |
       +-------+-------+
       |               |
       v               v
 PARTITION KEY    CLUSTERING
                    COLUMNS
```

### Partition key

Determines the partition to which a row belongs.

Cassandra uses the partition key and partitioner to determine data placement.

### Clustering columns

Determine how rows are organised within a partition.

They also help define row uniqueness when combined with the partition key.

## 3.2 Simple primary key

```sql
CREATE TABLE students (
    student_id UUID PRIMARY KEY,
    name TEXT,
    course TEXT
);
```

Here:

`student_id` is the partition key.

There are no separate clustering columns.

## 3.3 Composite primary key

```sql
CREATE TABLE student_activity (
    student_id UUID,
    activity_time TIMESTAMP,
    activity_id UUID,
    activity_type TEXT,
    PRIMARY KEY (student_id, activity_time, activity_id)
);
```

Interpretation:

```text
PRIMARY KEY
    |
    +-- PARTITION KEY
    |       |
    |       v
    |    student_id
    |
    +-- CLUSTERING COLUMNS
            |
            +-- activity_time
            |
            +-- activity_id
```

The partition key is `student_id`.

The clustering columns are `activity_time` and `activity_id`.

## 3.4 Multiple partition-key columns

Cassandra also supports composite partition keys.

Example:

```sql
CREATE TABLE course_activity (
    course_id UUID,
    activity_day DATE,
    activity_time TIMESTAMP,
    activity_id UUID,
    PRIMARY KEY (
        (course_id, activity_day),
        activity_time,
        activity_id
    )
);
```

Here:

- Partition key: `(course_id, activity_day)`
- Clustering columns: `activity_time`, `activity_id`

The parentheses matter!

## 3.5 Query restrictions

Suppose:

```sql
CREATE TABLE students (
    student_id UUID PRIMARY KEY,
    name TEXT,
    course TEXT
);
```

This is a natural lookup:

```sql
SELECT *
FROM students
WHERE student_id = ?;
```

But this query is not equivalent:

```sql
SELECT *
FROM students
WHERE name = 'Aman';
```

`name` is not part of the primary key.

Cassandra may reject the query unless an appropriate index or filtering option makes it valid.

### Golden rule

Always understand which columns belong to:

- Partition key.
- Clustering key.
- Indexes.

Before writing a query.

## 3.6 Clustering order

Example:

```sql
CREATE TABLE student_activity (
    student_id UUID,
    activity_time TIMESTAMP,
    activity_id UUID,
    activity_type TEXT,
    PRIMARY KEY (
        student_id,
        activity_time,
        activity_id
    )
) WITH CLUSTERING ORDER BY (
    activity_time DESC,
    activity_id ASC
);
```

This defines the default on-disk clustering order for rows in a partition.

A query can retrieve a student's activities in descending timestamp order.

```sql
SELECT *
FROM student_activity
WHERE student_id = ?;
```

The query should use the partition key.

## 3.7 Range queries

Clustering columns support range-oriented access within a partition.

Example:

```sql
SELECT *
FROM student_activity
WHERE student_id = ?
AND activity_time >= ?
AND activity_time < ?;
```

This is an important pattern for time-based activity retrieval.

However, the query must respect the table's clustering-column restrictions and ordering.

## 3.8 Partition design matters

A partition that grows without limits can become problematic.

Imagine a table storing all activities for one extremely active student in one partition.

```text
student_id = 101
      |
      v
ONE PARTITION
      |
 +----+----+----+----+
 |    |    |    |    |
 v    v    v    v    v
 A1   A2   A3   A4  ... millions
```

Potential issues:

- Large partitions.
- Uneven data distribution.
- Slow reads.
- Operational overhead.
- Hot partitions.

One solution may be bucketing the partition key by time.

For example:

```text
(student_id, activity_month)
```

The correct bucket size depends on expected data volume and access patterns.

---

# 🧩 CHAPTER 04 — PREPARED STATEMENTS AND PARAMETER BINDING

## 4.1 What is a prepared statement?

Imagine your application repeatedly asks:

"Find student whose ID is X."

The query structure stays the same.

Only the student ID changes.

Instead of constructing a new query string every time, prepare a query template and bind values.

```text
         QUERY TEMPLATE
                |
                v
        PREPARED STATEMENT
                |
       +--------+--------+
       |        |        |
       v        v        v
     ID 101   ID 102   ID 103
       |        |        |
       v        v        v
    EXECUTE  EXECUTE  EXECUTE
```

## 4.2 Why prepared statements?

Benefits include:

- Reusable query definitions.
- Parameter binding.
- Reduced query-string construction.
- Better protection against query-string injection caused by unsafe value concatenation.
- Driver-side prepared statement caching.

Prepared statements do not automatically solve every security problem. Table names, column names and other CQL identifiers generally cannot be safely supplied as ordinary bound values.

## 4.3 Python implementation

```python
query = """
    SELECT student_id, name, course
    FROM students
    WHERE student_id = ?
"""

prepared = session.prepare(query)

result = session.execute(
    prepared,
    [student_id]
)

for row in result:
    print(row.name, row.course)
```

### Explanation

`session.prepare(query)`

Prepares the query.

`?`

Represents a bind marker.

`session.execute(prepared, values)`

Executes the prepared statement using supplied values.

## 4.4 Node.js implementation

```javascript
const query = `
    SELECT student_id, name
    FROM students
    WHERE student_id = ?
`;

const result = await client.execute(
    query,
    [studentId],
    { prepare: true }
);

console.log(result.first());
```

## 4.5 Java implementation

```java
var prepared = session.prepare("""
    SELECT student_id, name
    FROM students
    WHERE student_id = ?
""");

var bound = prepared.bind(studentId);

var result = session.execute(bound);
```

## 4.6 Bind markers and data types

A bind marker receives a value compatible with the target CQL column type.

Examples:

| CQL Type | Application Value |
|---|---|
| TEXT | String |
| INT | Integer |
| BIGINT | Long integer |
| UUID | UUID object or supported UUID representation |
| BOOLEAN | Boolean |
| TIMESTAMP | Supported date/time object |

Driver type mappings vary.

Always check the documentation of the selected driver.

## 4.7 Why not construct query strings manually?

Bad:

```python
query = (
    "SELECT * FROM students WHERE name = '"
    + student_name
    + "'"
)
```

Better:

```python
query = """
    SELECT *
    FROM students
    WHERE student_id = ?
"""

prepared = session.prepare(query)
```

The better approach separates query structure from user-provided values.

---

# 🧩 CHAPTER 05 — ADVANCED INSERT, SELECT, UPDATE AND DELETE

## 5.1 INSERT

Example:

```sql
INSERT INTO students (
    student_id,
    name,
    course
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    'Aman',
    'CSE'
);
```

### Important behaviour

Cassandra writes are generally upsert-oriented.

That means an `INSERT` can create a row or update the specified cells of an existing row.

It does not behave exactly like a relational database insert that necessarily fails when a primary key already exists.

## 5.2 INSERT IF NOT EXISTS

```sql
INSERT INTO students (
    student_id,
    name,
    course
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    'Aman',
    'CSE'
)
IF NOT EXISTS;
```

This performs a conditional insert using a lightweight transaction.

It is more expensive than an ordinary insert and should be used when the conditional guarantee is actually required.

## 5.3 UPDATE

```sql
UPDATE students
SET course = 'Computer Science'
WHERE student_id =
11111111-1111-1111-1111-111111111111;
```

Important:

An `UPDATE` can create a row if it does not already exist, provided the necessary primary-key values are supplied.

This is part of Cassandra's upsert behaviour.

## 5.4 DELETE

```sql
DELETE FROM students
WHERE student_id =
11111111-1111-1111-1111-111111111111;
```

A delete in Cassandra generally creates a tombstone rather than immediately removing all underlying stored bytes.

We will investigate this in Chapter 10.

## 5.5 DELETE a specific column

```sql
DELETE course
FROM students
WHERE student_id =
11111111-1111-1111-1111-111111111111;
```

This deletes the selected cell.

## 5.6 SELECT with LIMIT

```sql
SELECT *
FROM students
WHERE student_id = ?
LIMIT 10;
```

`LIMIT` restricts the number of rows returned.

It does not replace good partition design.

## 5.7 COUNT

Cassandra supports `COUNT`, but counting very large datasets can be expensive.

Avoid treating:

```sql
SELECT COUNT(*)
FROM students;
```

as a cheap way to calculate application-wide statistics over enormous tables.

For high-volume systems, maintain suitable aggregates or use an appropriate analytics pipeline.

---

# 🧩 CHAPTER 06 — CASSANDRA DATA TYPES

Cassandra supports several data types.

Let's group them.

```text
              CQL DATA TYPES
                    |
       +------------+------------+
       |            |            |
       v            v            v
   PRIMITIVE    COLLECTIONS    COMPLEX
       |            |            |
       v            v            v
     INT          LIST          TUPLE
     TEXT         SET           UDT
     BOOLEAN      MAP
     UUID
     TIMESTAMP
```

## 6.1 Numeric types

| Type | Meaning |
|---|---|
| TINYINT | 8-bit integer |
| SMALLINT | 16-bit integer |
| INT | 32-bit integer |
| BIGINT | 64-bit integer |
| VARINT | Variable-precision integer |
| FLOAT | 32-bit floating-point |
| DOUBLE | 64-bit floating-point |
| DECIMAL | Variable-precision decimal |

## 6.2 Text types

| Type | Meaning |
|---|---|
| TEXT | Text data |
| VARCHAR | Alias for TEXT |
| ASCII | ASCII text |

## 6.3 Other useful types

| Type | Meaning |
|---|---|
| BOOLEAN | True or false |
| UUID | UUID identifier |
| TIMEUUID | Time-based UUID |
| TIMESTAMP | Date and time |
| DATE | Calendar date |
| TIME | Time of day |
| BLOB | Binary data |
| INET | IP address |
| DURATION | Duration value |
| COUNTER | Counter value |

## 6.4 Example table

```sql
CREATE TABLE product_details (
    product_id UUID PRIMARY KEY,
    name TEXT,
    price DECIMAL,
    available BOOLEAN,
    stock INT,
    created_at TIMESTAMP
);
```

### Engineering considerations

Choose types based on:

- Meaning of data.
- Required precision.
- Application representation.
- Driver compatibility.
- Storage and query requirements.

Do not store every value as text simply because strings feel easy.

---

# 🧩 CHAPTER 07 — COLLECTIONS: LIST, SET AND MAP

Collections let you store multiple values in one column.

Let's use a real-life analogy.

Imagine a student profile.

A student has:

- Multiple skills.
- Multiple hobbies.
- Several preferences.

Collections help represent bounded groups of related values.

## 7.1 LIST

A list stores an ordered collection of values and can contain duplicate values.

Example:

```sql
CREATE TABLE student_skills (
    student_id UUID PRIMARY KEY,
    skills LIST<TEXT>
);
```

Insert:

```sql
INSERT INTO student_skills (
    student_id,
    skills
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    ['Python', 'Java', 'Python']
);
```

Concept:

```text
LIST
 |
 +-- Python
 |
 +-- Java
 |
 +-- Python
```

Order and duplicates matter.

## 7.2 SET

A set stores unique values.

Example:

```sql
CREATE TABLE student_languages (
    student_id UUID PRIMARY KEY,
    languages SET<TEXT>
);
```

Insert:

```sql
INSERT INTO student_languages (
    student_id,
    languages
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    {'Python', 'Java', 'C++'}
);
```

Concept:

```text
SET
 |
 +-- Python
 |
 +-- Java
 |
 +-- C++
```

Duplicate values are not retained as separate set elements.

## 7.3 MAP

A map stores key-value pairs.

Example:

```sql
CREATE TABLE student_preferences (
    student_id UUID PRIMARY KEY,
    preferences MAP<TEXT, TEXT>
);
```

Insert:

```sql
INSERT INTO student_preferences (
    student_id,
    preferences
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    {
        'theme': 'dark',
        'language': 'English',
        'editor': 'VSCode'
    }
);
```

Visualise:

```text
MAP
 |
 +-- theme     -> dark
 |
 +-- language  -> English
 |
 +-- editor    -> VSCode
```

## 7.4 Updating collections

Add an item to a set:

```sql
UPDATE student_languages
SET languages = languages + {'Rust'}
WHERE student_id =
11111111-1111-1111-1111-111111111111;
```

Remove an item:

```sql
UPDATE student_languages
SET languages = languages - {'Java'}
WHERE student_id =
11111111-1111-1111-1111-111111111111;
```

Add or replace a map entry:

```sql
UPDATE student_preferences
SET preferences['theme'] = 'light'
WHERE student_id =
11111111-1111-1111-1111-111111111111;
```

## 7.5 Collection limitations

Collections are not unlimited child tables.

Potential problems:

- Large collections.
- Frequent modifications.
- High write amplification.
- Unbounded growth.
- Expensive reads.
- Difficult independent access to individual elements.

### When should you avoid collections?

Imagine one student can generate millions of activities.

Should all activities be stored inside one list?

No! 😭

Use a separate activity table with an appropriate partition and clustering design.

### Golden rule

Collections are best suited to relatively small, bounded groups of related values.

---

# 🧩 CHAPTER 08 — TUPLES AND USER-DEFINED TYPES

## 8.1 What is a tuple?

A tuple is a fixed-length sequence of typed values.

Example:

```sql
CREATE TABLE student_measurements (
    student_id UUID PRIMARY KEY,
    measurement TUPLE<TEXT, INT, BOOLEAN>
);
```

Conceptually:

```text
TUPLE
 |
 +-- "score"
 |
 +-- 95
 |
 +-- true
```

A tuple's fields have fixed positions and types.

Tuples are not equivalent to general-purpose JSON documents.

## 8.2 User-Defined Types

A User-Defined Type (UDT) allows you to define a reusable structured type.

Example:

```sql
CREATE TYPE IF NOT EXISTS address (
    city TEXT,
    state TEXT,
    postal_code TEXT
);
```

Use it in a table:

```sql
CREATE TABLE student_profiles (
    student_id UUID PRIMARY KEY,
    name TEXT,
    home_address FROZEN<address>
);
```

Insert:

```sql
INSERT INTO student_profiles (
    student_id,
    name,
    home_address
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    'Aman',
    {
        city: 'Varanasi',
        state: 'Uttar Pradesh',
        postal_code: '221001'
    }
);
```

## 8.3 What does FROZEN mean?

This is important.

A frozen collection or UDT is treated as one value at the enclosing column level.

A non-frozen collection supports operations on its elements.

A frozen value cannot be modified through individual element updates in the same way.

### Conceptual comparison

```text
NON-FROZEN COLLECTION

Collection
    |
    +-- Element A
    +-- Element B
    +-- Element C

Individual element operations may be supported.


FROZEN VALUE

Single logical value
        |
        v
Entire value is treated as one unit
```

The exact restrictions depend on the type and Cassandra version.

---

# 🧩 CHAPTER 09 — TTL AND TIMESTAMP ENGINEERING

Now let's explore two extremely useful Cassandra concepts.

## 9.1 What is TTL?

TTL stands for Time To Live.

It specifies how long data should remain live before expiring.

Imagine an OTP record.

It should not remain useful forever.

Similarly:

- Temporary sessions.
- Temporary verification codes.
- Short-lived cache records.
- Expiring activity metadata.

TTL can be useful for such records.

## 9.2 Example

```sql
CREATE TABLE temporary_sessions (
    session_id UUID PRIMARY KEY,
    user_id UUID,
    session_token TEXT
);
```

Insert with TTL:

```sql
INSERT INTO temporary_sessions (
    session_id,
    user_id,
    session_token
)
VALUES (
    22222222-2222-2222-2222-222222222222,
    11111111-1111-1111-1111-111111111111,
    'temporary-token'
)
USING TTL 3600;
```

`3600` seconds = 1 hour.

## 9.3 Visualisation

```text
          RECORD CREATED
                 |
                 v
          TTL = 3600 SEC
                 |
                 v
          TIME PASSES
                 |
                 v
          TTL EXPIRES
                 |
                 v
          VALUE BECOMES
             EXPIRED
```

Important:

Expiration does not necessarily mean physical bytes are immediately erased from disk.

The expired value becomes logically unavailable and is eventually cleaned through storage maintenance such as compaction.

## 9.4 Check remaining TTL

```sql
SELECT
    session_id,
    TTL(session_token)
FROM temporary_sessions
WHERE session_id =
22222222-2222-2222-2222-222222222222;
```

The `TTL()` function reports the remaining TTL for a selected column value where applicable.

## 9.5 Apply TTL during update

```sql
UPDATE temporary_sessions
USING TTL 1800
SET session_token = 'new-token'
WHERE session_id =
22222222-2222-2222-2222-222222222222;
```

This applies a TTL to the updated value.

Be careful: TTL behaviour applies to written cells, not automatically to every cell in a row in every situation.

## 9.6 What happens when TTL expires?

The value becomes expired and is treated as deleted.

Cassandra uses tombstone-related mechanisms to preserve deletion information until it is safe to remove obsolete data.

We will understand this in the next chapter.

## 9.7 What is a timestamp in Cassandra?

Cassandra uses write timestamps to resolve conflicts between writes.

These are not simply the same thing as the `TIMESTAMP` data type stored in an application column.

Two different concepts:

| Concept | Meaning |
|---|---|
| CQL TIMESTAMP column | Application date/time value |
| Write timestamp | Metadata used for write conflict resolution |

This distinction is extremely important.

## 9.8 USING TIMESTAMP

Example:

```sql
UPDATE students
USING TIMESTAMP 1760000000000000
SET course = 'CSE'
WHERE student_id =
11111111-1111-1111-1111-111111111111;
```

Cassandra write timestamps are expressed in microseconds since the Unix epoch.

Normally, the driver/server supplies write timestamps according to the configured behaviour.

Manually supplying timestamps requires careful design because incorrect timestamps can cause newer application updates to lose to older timestamped writes.

---

# 🧩 CHAPTER 10 — TOMBSTONES AND DELETION BEHAVIOUR

## 10.1 What is a tombstone?

Imagine a notebook.

You erase a line, but another copy of the notebook still contains that line.

If you simply remove the line from one copy, the old value might reappear when copies are reconciled.

Distributed databases need to communicate deletion information.

Cassandra uses tombstones.

A tombstone is a marker that records that data has been deleted or expired.

## 10.2 Why do tombstones exist?

Cassandra is distributed.

Data can exist on multiple replicas.

A deletion must be propagated and reconciled correctly.

```text
            REPLICA A
           OLD VALUE
               |
               v
             DELETE
               |
               v
           TOMBSTONE
               |
       +-------+-------+
       |               |
       v               v
   REPLICA B       REPLICA C
       |               |
       +-------+-------+
               |
               v
        DELETION RECONCILED
```

## 10.3 Types of deletion markers

Conceptually, Cassandra uses different deletion metadata for:

- Deleted cells.
- Deleted rows.
- Deleted partitions.
- Range tombstones.
- Expired cells.

You do not need to memorise internal representations immediately.

Understand the core purpose first.

## 10.4 Why can too many tombstones be problematic?

Imagine reading a partition with thousands of deleted values.

Cassandra must examine deletion metadata to determine which values are still live.

Large numbers of tombstones can increase read work.

Potential problems:

- Slower reads.
- Increased disk usage before cleanup.
- More compaction work.
- Tombstone-related read warnings or failures.

## 10.5 Tombstones and compaction

Tombstones are not always removed immediately.

Compaction can eventually remove obsolete data when Cassandra determines it is safe to do so.

The exact conditions depend on:

- Grace periods.
- Replica repair state.
- Compaction strategy.
- Data overlap.
- Tombstone metadata.

Never reduce tombstone grace settings without understanding the risk of deleted data reappearing on replicas that have missed deletions.

## 10.6 Engineering practices

Avoid:

- Massive unbounded collection updates.
- Unnecessary repeated deletes.
- Extremely short TTLs without understanding write patterns.
- Poor partition designs.
- Ignoring repair operations.
- Assuming deletion immediately frees disk space.

---

# 🧩 CHAPTER 11 — PAGINATION AND LARGE RESULT SETS

## 11.1 Why do we need pagination?

Imagine a student activity table contains 1 million records.

The frontend needs to display 20 records at a time.

Should the backend load all one million records?

No!

Pagination divides data retrieval into manageable pages.

```text
       1,000,000 RECORDS
                |
                v
          PAGINATION
                |
       +--------+--------+
       |        |        |
       v        v        v
     PAGE 1   PAGE 2   PAGE 3
       20       20       20
```

## 11.2 Page size

Page size controls how many rows are retrieved in a page.

For example:

```text
PAGE SIZE = 20

Request 1 -> 20 rows
Request 2 -> Next 20 rows
Request 3 -> Next 20 rows
```

Page size is not necessarily a guarantee of exactly that many rows in every response.

The driver manages paging based on available results and server responses.

## 11.3 Cassandra driver paging

Drivers can fetch results incrementally.

A query result may be represented by:

- Current page.
- Paging state.
- Next-page availability.

Exact APIs vary by language and driver.

## 11.4 Python paging example

The traditional Python driver exposes page-related information through its result and execution interfaces.

Conceptual example:

```python
statement = SimpleStatement(
    """
    SELECT student_id, activity_time, activity_type
    FROM student_activity
    WHERE student_id = ?
    """,
    fetch_size=20
)

result = session.execute(
    statement,
    [student_id]
)

for row in result:
    print(row.activity_type)
```

The driver can fetch additional pages as iteration proceeds.

For more explicit page control, inspect the driver's `current_rows`, `has_more_pages` and `fetch_next_page()` behaviour.

## 11.5 Node.js paging example

```javascript
const query = `
    SELECT student_id, activity_time, activity_type
    FROM student_activity
    WHERE student_id = ?
`;

const result = await client.execute(
    query,
    [studentId],
    {
        prepare: true,
        fetchSize: 20
    }
);

console.log(result.rows);
```

The Node.js driver supports paging state and page fetching through its result and execution APIs.

## 11.6 Paging state

A paging state is an opaque value used to continue retrieving a query's result.

Conceptually:

```text
          FIRST REQUEST
                |
                v
            PAGE 1
                |
                v
          PAGING STATE
                |
                v
          SECOND REQUEST
                |
                v
            PAGE 2
```

Important:

- Treat paging state as opaque.
- Do not construct it manually.
- Keep it associated with the same query and relevant parameters.
- Do not expose it without considering integrity and security.
- Validate any client-supplied paging token.
- Understand that paging state is not a general-purpose random-access cursor.

## 11.7 Why Cassandra does not use ordinary OFFSET pagination

In relational systems, you may encounter:

```sql
LIMIT 20 OFFSET 100;
```

Cassandra does not provide ordinary SQL-style `OFFSET` pagination.

Instead, it uses paging mechanisms.

For deep pagination, consider your access pattern carefully.

Sometimes a time-based or keyset-style query is more appropriate.

---

# 🧩 CHAPTER 12 — BATCH STATEMENTS

## 12.1 What is a batch?

A batch groups multiple mutation statements into one batch request.

Example:

```sql
BEGIN BATCH

INSERT INTO students (
    student_id,
    name,
    course
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    'Aman',
    'CSE'
);

INSERT INTO students (
    student_id,
    name,
    course
)
VALUES (
    22222222-2222-2222-2222-222222222222,
    'Riya',
    'ECE'
);

APPLY BATCH;
```

## 12.2 Types of batches

### Logged batch

The default batch type.

Cassandra uses batchlog mechanisms to help ensure the batch's mutations are eventually delivered.

### Unlogged batch

Does not use the batchlog in the same way.

It is useful in specific cases where the application does not require logged-batch behaviour.

### Counter batch

Used for counter mutations.

Counter batches have special restrictions.

## 12.3 Single-partition batch

A batch that modifies rows within the same partition can be efficient for grouping related writes.

Example:

```sql
BEGIN BATCH

INSERT INTO student_activity (
    student_id,
    activity_time,
    activity_id,
    activity_type
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    '2026-12-21T10:00:00Z',
    33333333-3333-3333-3333-333333333333,
    'LOGIN'
);

INSERT INTO student_activity (
    student_id,
    activity_time,
    activity_id,
    activity_type
)
VALUES (
    11111111-1111-1111-1111-111111111111,
    '2026-12-21T10:01:00Z',
    44444444-4444-4444-4444-444444444444,
    'COURSE_OPENED'
);

APPLY BATCH;
```

Both mutations belong to the same student partition.

## 12.4 Why large cross-partition batches are dangerous

Imagine:

```text
BATCH
 |
 +-- Partition A
 |
 +-- Partition B
 |
 +-- Partition C
 |
 +-- Partition D
```

A large batch across many partitions can introduce:

- Coordination overhead.
- Batchlog overhead.
- Latency.
- Increased resource consumption.
- Operational pressure.

## 12.5 Batch is not a SQL transaction

Very important.

A Cassandra batch is not a general-purpose relational transaction.

Logged batches provide atomicity guarantees for the mutations in the batch, but do not provide general relational isolation semantics.

Do not assume a batch makes unrelated application operations behave like a serialisable SQL transaction.

### Golden rule

Use batches for appropriate related mutations, not simply to send every database write together.

---

# 🧩 CHAPTER 13 — LIGHTWEIGHT TRANSACTIONS AND CONDITIONAL WRITES

## 13.1 What is a conditional write?

Imagine two users try to claim the same username at the same time.

Both applications check:

"Is this username available?"

Both see that it is available.

Both attempt to insert.

Without an appropriate conditional operation, both may believe they succeeded.

This is a race condition.

## 13.2 Race condition visualisation

```text
         USER A          USER B
            |               |
            v               v
       CHECK NAME       CHECK NAME
            |               |
            v               v
         AVAILABLE       AVAILABLE
            |               |
            +-------+-------+
                    |
                    v
             BOTH TRY INSERT
```

We need an operation that checks and writes conditionally.

## 13.3 IF NOT EXISTS

Example:

```sql
INSERT INTO usernames (
    username,
    user_id
)
VALUES (
    'aman_dev',
    11111111-1111-1111-1111-111111111111
)
IF NOT EXISTS;
```

The operation attempts the insert only if the primary-key row does not already exist.

## 13.4 IF conditions

Example:

```sql
UPDATE student_accounts
SET status = 'ACTIVE'
WHERE student_id =
11111111-1111-1111-1111-111111111111
IF status = 'PENDING';
```

The update succeeds only if the existing status matches the condition.

## 13.5 What is LWT?

LWT stands for Lightweight Transaction.

Cassandra uses Paxos-based coordination for conditional updates.

It provides linearizable conditional operation semantics for the relevant data item.

### Conceptual flow

```text
          CONDITIONAL WRITE
                 |
                 v
           PAXOS PROCESS
                 |
          +------+------+
          |             |
          v             v
       CONDITION      CONDITION
        TRUE?          FALSE?
          |             |
          v             v
      APPLY WRITE    NO UPDATE
```

This is a simplified conceptual view, not the complete Paxos message sequence.

## 13.6 Why are LWTs expensive?

They require additional coordination compared with ordinary writes.

Potential costs:

- Higher latency.
- More network round trips.
- Additional coordination.
- Contention under concurrent access.

## 13.7 When should you use LWT?

Appropriate examples:

- Unique username registration.
- Conditional state transitions.
- Claiming a resource.
- Preventing duplicate creation.
- Updating a record only when a condition holds.

Avoid using LWT for every ordinary write.

## 13.8 SERIAL consistency

Cassandra provides serial consistency levels for LWT operations.

Important terms:

- SERIAL.
- LOCAL_SERIAL.

These control serial consistency behaviour.

They are not interchangeable with ordinary read consistency levels such as ONE or QUORUM.

Learn how serial consistency interacts with the cluster topology and operation requirements.

---

# 🧩 CHAPTER 14 — SECONDARY INDEXING AND STORAGE-ATTACHED INDEXING

## 14.1 Why do indexes exist?

Imagine a library.

You want to find a book.

Without a catalogue, you may need to inspect every shelf.

An index provides an additional way to locate information.

```text
             TABLE
               |
               v
          INDEX STRUCTURE
               |
               v
         MATCHING ROWS
```

## 14.2 Primary-key lookup

A query using the partition key is Cassandra's natural data access path.

Example:

```sql
SELECT *
FROM students
WHERE student_id = ?;
```

This is usually the preferred approach when it matches the application's access pattern.

## 14.3 Secondary indexes

Cassandra supports secondary indexes for queries that use non-primary-key columns.

Example:

```sql
CREATE INDEX IF NOT EXISTS students_course_idx
ON students (course);
```

Query:

```sql
SELECT *
FROM students
WHERE course = 'CSE';
```

However, a secondary index does not automatically make every query efficient.

Index usefulness depends on:

- Data distribution.
- Selectivity.
- Query workload.
- Cluster size.
- Cardinality.
- Version and implementation.

## 14.4 Storage-Attached Indexing (SAI)

SAI is an indexing implementation available in Apache Cassandra 5.0.

It provides more advanced indexing capabilities than older legacy secondary-index approaches.

Example:

```sql
CREATE CUSTOM INDEX IF NOT EXISTS students_course_sai
ON students (course)
USING 'StorageAttachedIndex';
```

Then:

```sql
SELECT *
FROM students
WHERE course = 'CSE';
```

The exact supported index types and query combinations should be verified against the target Cassandra version.

## 14.5 Index selection

Before creating an index, ask:

1. Is this a frequent query?
2. Is the indexed column selective?
3. How many records match?
4. Is the workload read-heavy?
5. What is the write overhead?
6. Would another query-specific table be better?
7. Is SAI available and appropriate?

## 14.6 Index vs query-specific table

Consider:

You frequently retrieve all students enrolled in a course.

Two possible approaches:

**Approach A:** Index the course column.

**Approach B:** Create a dedicated table:

```sql
CREATE TABLE students_by_course (
    course TEXT,
    student_id UUID,
    student_name TEXT,
    PRIMARY KEY (course, student_id)
);
```

Query:

```sql
SELECT *
FROM students_by_course
WHERE course = 'CSE';
```

The second approach provides an explicit access pattern.

Neither approach is universally superior.

Evaluate the real workload and operational trade-offs.

---

# 🧩 CHAPTER 15 — QUERY FILTERING AND ALLOW FILTERING

## 15.1 What is filtering?

Filtering means examining candidate data and selecting rows that satisfy conditions.

Some queries cannot be efficiently served through the table's primary-key structure.

Cassandra may reject such queries.

## 15.2 Example

Table:

```sql
CREATE TABLE students (
    student_id UUID PRIMARY KEY,
    name TEXT,
    course TEXT
);
```

Query:

```sql
SELECT *
FROM students
WHERE course = 'CSE';
```

`course` is not part of the primary key.

Without a suitable index or another supported access path, this query may be rejected.

## 15.3 ALLOW FILTERING

You may see:

```sql
SELECT *
FROM students
WHERE course = 'CSE'
ALLOW FILTERING;
```

This allows Cassandra to execute queries that may require filtering beyond the efficient primary-key access path.

But it can be expensive.

## 15.4 Why is it dangerous?

Imagine Cassandra needs to examine a very large amount of data to return only a few records.

```text
         1,000,000 ROWS
                |
                v
          FILTER RECORDS
                |
                v
         MATCHING 10 ROWS
```

The result contains only 10 rows, but the database may have needed to inspect much more data.

### Important

`ALLOW FILTERING` is not automatically bad in every possible situation.

For a small, bounded dataset or controlled workload, it may be acceptable.

But never use it as a shortcut to avoid designing a proper data model.

---

# 🧩 CHAPTER 16 — DATA ACCESS PATTERN ENGINEERING

Now combine everything.

We will design a learning platform database around its actual queries.

## 16.1 Identify the requirements

StudentHub needs:

1. Student profile by ID.
2. Courses by student ID.
3. Student activity by ID and time.
4. Students by course.
5. Course information by course ID.

## 16.2 Create a table for each access pattern

### Table A — Students by ID

```sql
CREATE TABLE students_by_id (
    student_id UUID PRIMARY KEY,
    name TEXT,
    email TEXT,
    created_at TIMESTAMP
);
```

Query:

```sql
SELECT *
FROM students_by_id
WHERE student_id = ?;
```

### Table B — Courses by student

```sql
CREATE TABLE courses_by_student (
    student_id UUID,
    course_id UUID,
    course_name TEXT,
    enrolled_at TIMESTAMP,
    PRIMARY KEY (student_id, course_id)
);
```

Query:

```sql
SELECT *
FROM courses_by_student
WHERE student_id = ?;
```

### Table C — Activity by student and month

```sql
CREATE TABLE activity_by_student_month (
    student_id UUID,
    activity_month DATE,
    activity_time TIMESTAMP,
    activity_id UUID,
    activity_type TEXT,
    PRIMARY KEY (
        (student_id, activity_month),
        activity_time,
        activity_id
    )
) WITH CLUSTERING ORDER BY (
    activity_time DESC,
    activity_id ASC
);
```

Query:

```sql
SELECT *
FROM activity_by_student_month
WHERE student_id = ?
AND activity_month = ?;
```

### Table D — Students by course

```sql
CREATE TABLE students_by_course (
    course_id UUID,
    student_id UUID,
    student_name TEXT,
    enrolled_at TIMESTAMP,
    PRIMARY KEY (course_id, student_id)
);
```

Query:

```sql
SELECT *
FROM students_by_course
WHERE course_id = ?;
```

### Table E — Course by ID

```sql
CREATE TABLE courses_by_id (
    course_id UUID PRIMARY KEY,
    course_name TEXT,
    description TEXT,
    instructor TEXT
);
```

Query:

```sql
SELECT *
FROM courses_by_id
WHERE course_id = ?;
```

## 16.3 Why multiple tables?

Because the application asks different questions.

```text
             STUDENTHUB
                  |
       +----------+----------+
       |          |          |
       v          v          v
    STUDENT     COURSES    ACTIVITY
       |          |          |
       v          v          v
    BY ID     BY STUDENT  BY STUDENT
                            AND MONTH
```

## 16.4 Denormalisation challenge

Suppose a student's name changes.

The name may appear in:

- `students_by_id`.
- `students_by_course`.
- Other query-specific tables.

You must decide how updates are propagated.

This is a fundamental engineering responsibility in denormalised database systems.

## 16.5 Data modelling document

Every serious project should document:

| Query ID | Access Pattern | Table | Partition Key |
|---|---|---|---|
| Q1 | Student by ID | students_by_id | student_id |
| Q2 | Courses by student | courses_by_student | student_id |
| Q3 | Activity by month | activity_by_student_month | student_id, activity_month |
| Q4 | Students by course | students_by_course | course_id |
| Q5 | Course by ID | courses_by_id | course_id |

This document helps developers understand why each table exists.

---

# 🧩 CHAPTER 17 — QUERY PERFORMANCE AND DEBUGGING

## 17.1 Query correctness vs query efficiency

A query can return correct results but still be inefficient.

Example:

```text
CORRECT RESULT
      |
      v
DOES IT SCALE?
      |
      v
DOES IT USE THE RIGHT
PARTITION DESIGN?
      |
      v
WHAT IS ITS LATENCY?
      |
      v
WHAT IS ITS RESOURCE COST?
```

## 17.2 Important performance terms

| Term | Meaning |
|---|---|
| Latency | Time taken to complete a request |
| Throughput | Number of operations handled per unit time |
| P50 | Median latency |
| P95 | Latency below which 95% of observations fall |
| P99 | Latency below which 99% of observations fall |
| Hot partition | Partition receiving disproportionately high traffic |
| Cardinality | Number of distinct values |
| Selectivity | How narrowly a condition identifies records |
| Tombstone | Deletion or expiration marker |
| Compaction | Process that merges SSTables and manages obsolete data |

## 17.3 Query performance investigation

When a query becomes slow, investigate:

1. Is the partition key correct?
2. Is the partition too large?
3. Is the partition receiving excessive traffic?
4. Is the query using an appropriate index?
5. Are tombstones affecting reads?
6. Is the result set too large?
7. Is the driver paging correctly?
8. Are network conditions affecting latency?
9. Is the cluster under resource pressure?
10. Are retries increasing the total request time?

## 17.4 Measure latency

Example Python:

```python
import time

start = time.perf_counter()

result = session.execute(
    prepared,
    [student_id]
)

elapsed = time.perf_counter() - start

print(
    f"Query latency: {elapsed * 1000:.2f} ms"
)
```

This measures client-observed execution time for that call.

It is not a complete database performance benchmark.

For serious benchmarking:

- Warm up the application.
- Use representative data.
- Use realistic concurrency.
- Record many observations.
- Report percentiles.
- Separate client overhead from database execution.
- Repeat experiments.
- Compare identical workloads.

---

# 🧩 CHAPTER 18 — APPLICATION-LEVEL DATA ACCESS ARCHITECTURE

Let's connect query engineering to application architecture.

## 18.1 Why should queries not be everywhere?

Imagine:

- React component contains CQL.
- API route contains CQL.
- Authentication module contains CQL.
- Dashboard module contains CQL.

Soon your code becomes difficult to maintain.

Instead, centralise database access.

```text
             API ROUTES
                 |
                 v
            SERVICES
                 |
                 v
           REPOSITORIES
                 |
                 v
         PREPARED QUERIES
                 |
                 v
          CASSANDRA DRIVER
                 |
                 v
             CASSANDRA
```

## 18.2 Repository responsibilities

A repository should:

- Contain database access logic.
- Execute prepared statements.
- Map results into application objects.
- Encapsulate table-specific operations.
- Handle database-related exceptions appropriately.

## 18.3 Service responsibilities

A service should:

- Apply business rules.
- Coordinate multiple repositories.
- Validate business conditions.
- Manage application workflows.
- Decide how failures should affect the user-facing operation.

## 18.4 Example repository

```python
class StudentRepository:

    def __init__(self, session):
        self.session = session

        self.find_query = session.prepare("""
            SELECT student_id, name, course
            FROM students_by_id
            WHERE student_id = ?
        """)

    def find_by_id(self, student_id):

        rows = self.session.execute(
            self.find_query,
            [student_id]
        )

        return rows.one()
```

## 18.5 Example service

```python
class StudentService:

    def __init__(self, repository):
        self.repository = repository

    def get_student(self, student_id):

        student = self.repository.find_by_id(
            student_id
        )

        if student is None:
            return None

        return student
```

This separation makes code easier to test and maintain.

---

# 🧪 19. PRACTICAL LABS

Theory khatam? Bilkul nahi. Ab actual engineering. 😂

## LAB 01 — Query-First Modelling

**Goal:** Learn to design tables around application queries.

Tasks:

1. Write 10 application queries.
2. Identify partition keys.
3. Identify clustering columns.
4. Design tables.
5. Explain why each table exists.
6. Document duplicated fields.

Deliverable:

`access-patterns.md`

## LAB 02 — Primary Key Engineering

Tasks:

1. Create simple primary keys.
2. Create composite primary keys.
3. Create composite partition keys.
4. Use clustering columns.
5. Test valid queries.
6. Investigate rejected queries.
7. Document partition design.

Deliverable:

`primary-key-lab/`

## LAB 03 — Prepared Statements

Tasks:

1. Prepare SELECT.
2. Prepare INSERT.
3. Bind different values.
4. Reuse prepared statements.
5. Test invalid parameter types.
6. Compare query-string construction with binding.

Deliverable:

`prepared-statements-lab/`

## LAB 04 — Collections

Tasks:

1. Create LIST.
2. Create SET.
3. Create MAP.
4. Insert values.
5. Update values.
6. Remove values.
7. Investigate collection limitations.

Deliverable:

`collections-lab/`

## LAB 05 — UDTs and Tuples

Tasks:

1. Create a UDT.
2. Use it in a table.
3. Insert a UDT value.
4. Retrieve it.
5. Experiment with frozen values.
6. Create a tuple column.
7. Compare both concepts.

Deliverable:

`complex-types-lab/`

## LAB 06 — TTL

Tasks:

1. Insert data with TTL.
2. Check remaining TTL.
3. Wait for expiration.
4. Retrieve the record.
5. Inspect the resulting behaviour.
6. Document TTL implications.

Deliverable:

`ttl-lab/`

## LAB 07 — Tombstones

Tasks:

1. Insert test records.
2. Delete selected values.
3. Delete complete rows.
4. Observe deletion behaviour.
5. Study tombstone concepts.
6. Inspect relevant logs and metrics.

Deliverable:

`tombstone-study.md`

## LAB 08 — Pagination

Tasks:

1. Insert representative records.
2. Configure page size.
3. Retrieve first page.
4. Fetch additional pages.
5. Implement API pagination.
6. Validate paging state handling.

Deliverable:

`pagination-lab/`

## LAB 09 — Batch Statements

Tasks:

1. Create related records.
2. Execute a logged batch.
3. Execute an unlogged batch.
4. Study single-partition batches.
5. Investigate cross-partition overhead.
6. Document counter batch restrictions.

Deliverable:

`batch-lab/`

## LAB 10 — Lightweight Transactions

Tasks:

1. Test `IF NOT EXISTS`.
2. Test conditional UPDATE.
3. Test concurrent operations.
4. Inspect applied/not-applied results.
5. Compare normal writes and LWT.
6. Measure latency.

Deliverable:

`lwt-lab/`

## LAB 11 — Indexing

Tasks:

1. Create a secondary index.
2. Test indexed queries.
3. Investigate index limitations.
4. Create an SAI index where supported.
5. Compare query behaviour.
6. Document write overhead.

Deliverable:

`indexing-lab/`

## LAB 12 — Query Performance

Tasks:

1. Generate representative test data.
2. Execute queries.
3. Record latency.
4. Compare partition designs.
5. Investigate large partitions.
6. Report P50, P95 and P99.

Deliverable:

`performance-report.md`

---

# 🏆 20. FINAL PROJECT — QUERY ENGINEERING LABORATORY

## Project name

**Cassandra Query Engineering Laboratory**

## Objective

Build a developer-oriented application that demonstrates different CQL access patterns and their engineering trade-offs.

A developer should be able to:

- Create tables.
- Execute prepared statements.
- Insert records.
- Retrieve records.
- Update records.
- Delete records.
- Use collections.
- Work with TTL.
- Implement pagination.
- Test batches.
- Test LWT.
- Experiment with indexing.
- Measure query latency.

## 20.1 Project architecture

```text
              QUERY ENGINEERING LAB
                       |
          +------------+------------+
          |            |            |
          v            v            v
       QUERY UI     API LAYER    TEST ENGINE
          |            |            |
          +------------+------------+
                       |
                       v
                QUERY SERVICES
                       |
                       v
               REPOSITORY LAYER
                       |
                       v
                CASSANDRA DRIVER
                       |
                       v
                   CASSANDRA
```

## 20.2 Suggested technology stack

| Layer | Technology |
|---|---|
| Frontend | React |
| Language | TypeScript |
| Backend | FastAPI |
| Database | Apache Cassandra |
| Driver | Compatible Cassandra driver |
| Testing | Pytest |
| API testing | HTTPX |
| Containerisation | Docker |
| Visualisation | Charts and query diagrams |

## 20.3 Required modules

### Query Builder

- Define query templates.
- Display query structure.
- Select bind parameters.
- Execute prepared queries.

### Data Explorer

- View student records.
- View activity records.
- Retrieve data using partition keys.
- Navigate paginated results.

### TTL Explorer

- Insert expiring values.
- Display remaining TTL.
- Explain expiration behaviour.

### Batch Laboratory

- Execute related mutations.
- Compare batch types.
- Record execution time.

### LWT Laboratory

- Test conditional writes.
- Display applied status.
- Demonstrate concurrent claims.

### Index Laboratory

- Compare primary-key lookup.
- Test indexed access.
- Investigate SAI.
- Document limitations.

### Performance Laboratory

- Execute repeated queries.
- Record latency.
- Calculate percentiles.
- Compare different data models.

## 20.4 Repository structure

```text
cassandra-query-engineering-lab/
│
├── frontend/
│   └── src/
│
├── backend/
│   ├── api/
│   ├── services/
│   ├── repositories/
│   ├── database/
│   └── tests/
│
├── database/
│   ├── schema/
│   ├── queries/
│   └── seed/
│
├── experiments/
│   ├── prepared-statements/
│   ├── collections/
│   ├── ttl/
│   ├── pagination/
│   ├── batches/
│   ├── lwt/
│   └── indexing/
│
├── benchmarks/
│
├── docs/
│   ├── architecture.md
│   ├── data-model.md
│   ├── access-patterns.md
│   ├── performance-report.md
│   └── troubleshooting.md
│
├── infrastructure/
│   └── compose.yaml
│
├── .env.example
├── .gitignore
└── README.md
```

## 20.5 Engineering deliverables

- Working application.
- Documented schema.
- Query catalogue.
- Access-pattern document.
- Prepared statement implementation.
- Pagination implementation.
- TTL experiment.
- Batch experiment.
- LWT experiment.
- Indexing experiment.
- Performance report.
- Automated tests.
- Architecture documentation.

### Implementation quality target

Aim for approximately 3,000+ meaningful implementation lines where justified by the actual project.

Do not inflate the codebase.

The project must demonstrate actual working functionality, meaningful tests and sound data-access decisions.

---

# 🔬 21. INDUSTRY ENGINEERING CHALLENGES

These challenges are designed to train real engineering judgement.

## Challenge 01 — The Giant Partition

Your application stores all activities of a user in a single partition.

After months of usage, that partition becomes very large.

Investigate:

- Why can large partitions be problematic?
- What is a time bucket?
- How can partition keys be redesigned?
- How do you choose a bucket size?
- How do you handle retrieval across multiple buckets?

Expected direction:

Use a deliberate partitioning strategy based on workload and expected data growth.

## Challenge 02 — The Unbounded Collection

Your application stores all user notifications in one list.

After a year, some users have millions of notifications.

Investigate:

- Why is an unbounded collection unsuitable?
- How do separate rows improve access?
- How should notifications be partitioned?
- How should old notifications be retained or expired?

## Challenge 03 — Too Many Tombstones

A workload frequently deletes data and applies short TTLs.

Read latency starts increasing.

Investigate:

- Tombstone creation.
- Tombstone scanning.
- Compaction.
- Repair.
- Grace periods.
- Data retention policies.

## Challenge 04 — Expensive Conditional Writes

Your application uses LWT for every database update.

Performance becomes poor.

Investigate:

- Paxos coordination.
- Contention.
- Ordinary writes vs conditional writes.
- Which operations actually require conditional guarantees?

## Challenge 05 — The Dangerous Batch

Your backend places hundreds of unrelated writes into one logged batch.

Investigate:

- Batchlog behaviour.
- Cross-partition coordination.
- Request latency.
- Resource consumption.
- Better write patterns.

## Challenge 06 — The Filtering Shortcut

A developer uses `ALLOW FILTERING` for a frequently executed query.

The application slows down as data grows.

Investigate:

- Partition-key design.
- Indexing.
- Query-specific tables.
- Data duplication.
- Workload distribution.

## Challenge 07 — The Pagination Bug

Your API sends paging state to the frontend.

A user modifies the token and submits it.

Investigate:

- Why paging state should be treated as opaque.
- How to validate request tokens.
- How to protect integrity.
- How to bind a paging token to its query context.

---

# 🧠 22. ADVANCED ENGINEERING TOPICS

After mastering the main chapters, explore:

1. Prepared statement metadata.
2. Driver prepared statement caching.
3. Query idempotence.
4. Speculative execution.
5. Driver retry policies.
6. Serial consistency.
7. Paxos concepts.
8. Tombstone thresholds.
9. Compaction interaction with TTL.
10. SAI internals.
11. Index selectivity.
12. Partition bucketing.
13. Query latency distribution.
14. Token-aware query routing.
15. Multi-table write coordination.
16. Data reconciliation strategies.
17. Denormalised data maintenance.
18. High-cardinality data modelling.
19. Read amplification.
20. Write amplification.

---

# 🎤 23. INTERVIEW QUESTIONS

## Beginner 🟢

1. What is CQL?
2. What is query-first modelling?
3. What is a partition key?
4. What is a clustering column?
5. What is a prepared statement?
6. What is a bind marker?
7. What is a collection?
8. What is TTL?
9. What is a tombstone?
10. What is pagination?

## Intermediate 🟡

11. Why does Cassandra use denormalisation?
12. Why are query-specific tables useful?
13. What is the difference between LIST, SET and MAP?
14. What is a UDT?
15. What is the purpose of FROZEN?
16. How does TTL work?
17. Why are tombstones created?
18. What are logged and unlogged batches?
19. What is an LWT?
20. What does `ALLOW FILTERING` do?

## Advanced 🔴

21. Why can an unbounded partition become problematic?
22. How would you design a time-series access pattern?
23. How do you prevent duplicate resource claims?
24. What is Paxos's role in lightweight transactions?
25. Why are cross-partition batches expensive?
26. How do you choose between an index and a query-specific table?
27. What is Storage-Attached Indexing?
28. Why is paging state opaque?
29. How can TTL increase tombstone pressure?
30. How would you investigate a slow Cassandra query?

---

# 💻 24. CODING CHALLENGES

## Challenge 01 — Prepared Student Lookup

Implement a function:

```python
get_student(student_id)
```

Requirements:

- Use a prepared statement.
- Bind the ID.
- Return the record.
- Handle missing records.

## Challenge 02 — Student Activity Pagination

Implement:

```python
get_student_activities(
    student_id,
    activity_month
)
```

Requirements:

- Use the correct partition key.
- Retrieve results incrementally.
- Support subsequent pages.

## Challenge 03 — Temporary Verification Record

Implement a temporary record with a suitable TTL.

Requirements:

- Insert temporary data.
- Read remaining TTL.
- Document expiration behaviour.

## Challenge 04 — Conditional Username Registration

Implement:

```python
register_username(username, user_id)
```

Requirements:

- Use `IF NOT EXISTS`.
- Detect whether the operation was applied.
- Handle concurrent requests.

## Challenge 05 — Query-Specific Data Modelling

Design a database for:

- User profiles.
- User activities.
- Course enrolments.
- Course details.
- Recent notifications.

Provide the access-pattern document.

## Challenge 06 — Performance Comparison

Compare:

- Primary-key lookup.
- Indexed lookup.
- Filtering-based query.
- Query-specific table.

Use representative data and report measured results.

---

# 🧪 25. KNOWLEDGE CHECKPOINT

Answer these without looking at the README.

1. What is query-first data modelling?
2. Why does Cassandra encourage denormalisation?
3. What is the difference between partition key and clustering column?
4. What is a composite partition key?
5. What is a prepared statement?
6. Why are bind markers useful?
7. What is an upsert?
8. What is the difference between LIST and SET?
9. What is a MAP?
10. What is a UDT?
11. What does FROZEN mean?
12. What is TTL?
13. What is a write timestamp?
14. What is a tombstone?
15. Why can tombstones affect read performance?
16. What is paging state?
17. What is a logged batch?
18. Why should batches not be used as general-purpose transactions?
19. What is an LWT?
20. Why does LWT use Paxos?
21. What is a secondary index?
22. What is SAI?
23. What does `ALLOW FILTERING` do?
24. What is a hot partition?
25. How would you design a student activity table?

## Self-assessment

| Correct answers | Level |
|---|---|
| 0–5 | Revisit fundamentals |
| 6–10 | Basic understanding |
| 11–15 | Developing understanding |
| 16–20 | Strong understanding |
| 21–25 | Ready for advanced engineering |

---

# 📚 26. OFFICIAL LEARNING RESOURCES

Use official documentation for version-specific behaviour.

### Apache Cassandra

- [Apache Cassandra Documentation](https://cassandra.apache.org/doc/latest/)
- [Cassandra CQL Reference](https://cassandra.apache.org/doc/latest/cassandra/developing/cql/)
- [Cassandra Data Modelling](https://cassandra.apache.org/doc/latest/cassandra/developing/data-modeling/)
- [Cassandra Storage-Attached Indexing](https://cassandra.apache.org/doc/latest/cassandra/developing/cql/indexing/sai/)
- [Cassandra Architecture](https://cassandra.apache.org/doc/latest/cassandra/architecture/)

### Python

- [Python Driver Documentation](https://docs.datastax.com/en/developer/python-driver/)

### Java

- [Java Driver Documentation](https://docs.datastax.com/en/developer/java-driver/)

### Node.js

- [Node.js Driver Repository](https://github.com/datastax/nodejs-driver)

**Version note:** The CQL syntax, driver APIs and indexing capabilities can differ across Cassandra releases. Examples in this module use broadly established CQL concepts; verify features against the exact target version. SAI examples specifically target Cassandra 5.0 and compatible deployments.

---

# 📖 27. GLOSSARY

| Term | Meaning |
|---|---|
| CQL | Cassandra Query Language |
| Access Pattern | How an application reads or writes data |
| Query-First Modelling | Designing tables around known queries |
| Partition Key | Determines partition placement |
| Clustering Column | Determines row organisation within a partition |
| Composite Key | Key consisting of multiple columns |
| Denormalisation | Intentional duplication of data |
| Prepared Statement | Reusable query template |
| Bind Marker | Placeholder for a query value |
| Upsert | Insert or update behaviour |
| LIST | Ordered collection that permits duplicates |
| SET | Collection of unique elements |
| MAP | Key-value collection |
| Tuple | Fixed-length typed sequence |
| UDT | User-Defined Type |
| FROZEN | Treats a collection or UDT as one value |
| TTL | Time To Live |
| Write Timestamp | Metadata used in write conflict resolution |
| Tombstone | Deletion or expiration marker |
| Paging | Incremental retrieval of query results |
| Paging State | Opaque continuation information |
| Logged Batch | Batch using batchlog mechanisms |
| Unlogged Batch | Batch without logged-batch guarantees |
| LWT | Lightweight Transaction |
| Paxos | Consensus protocol used for LWT coordination |
| Secondary Index | Index on a non-primary-key column |
| SAI | Storage-Attached Indexing |
| Filtering | Examining candidate data against query conditions |
| Hot Partition | Partition receiving disproportionate workload |
| Selectivity | How narrowly a condition identifies records |
| Latency | Time taken to complete a request |

---

# 🏁 28. MODULE 02 COMPLETION CHECKLIST

## Advanced CQL

- [ ] I understand CQL architecture.
- [ ] I understand query-first modelling.
- [ ] I can design primary keys.
- [ ] I understand clustering columns.
- [ ] I can write valid partition-key queries.

## Prepared Statements

- [ ] I understand query templates.
- [ ] I can bind parameters.
- [ ] I can reuse prepared statements.
- [ ] I understand driver-specific behaviour.

## Data Types

- [ ] I understand primitive types.
- [ ] I can use LIST.
- [ ] I can use SET.
- [ ] I can use MAP.
- [ ] I understand tuples.
- [ ] I can create UDTs.
- [ ] I understand FROZEN.

## TTL and Tombstones

- [ ] I can insert records with TTL.
- [ ] I understand expiration.
- [ ] I understand write timestamps.
- [ ] I understand tombstones.
- [ ] I understand tombstone and compaction interaction.

## Pagination

- [ ] I understand page size.
- [ ] I can fetch subsequent pages.
- [ ] I understand paging state.
- [ ] I can design an API around paging.

## Batches and LWT

- [ ] I understand logged batches.
- [ ] I understand unlogged batches.
- [ ] I understand counter batch restrictions.
- [ ] I understand conditional writes.
- [ ] I understand LWT.
- [ ] I understand Paxos at a conceptual level.

## Indexing

- [ ] I understand secondary indexes.
- [ ] I understand SAI.
- [ ] I can evaluate indexing choices.
- [ ] I understand filtering limitations.
- [ ] I can explain when `ALLOW FILTERING` is unsuitable.

## Engineering

- [ ] I can document access patterns.
- [ ] I can design query-specific tables.
- [ ] I can identify hot partitions.
- [ ] I can measure query latency.
- [ ] I can investigate slow queries.
- [ ] I can justify database design decisions.

## Final project

- [ ] Query Engineering Laboratory completed.
- [ ] All core experiments documented.
- [ ] Automated tests passing.
- [ ] Performance report created.
- [ ] Architecture documented.

---

# 🌌 29. FINAL CONCEPT MAP

```text
                 ADVANCED CQL
                      |
                      v
             QUERY-FIRST MODELLING
                      |
                      v
                PRIMARY KEYS
                      |
             +--------+--------+
             |                 |
             v                 v
        PARTITION KEY    CLUSTERING KEY
             |                 |
             +--------+--------+
                      |
                      v
                QUERY DESIGN
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       PREPARED     COLLECTIONS   INDEXING
       STATEMENTS      |           |
          |            |           |
          +------------+-----------+
                       |
             +---------+---------+
             |         |         |
             v         v         v
           PAGING    BATCHES     LWT
             |         |         |
             +---------+---------+
                       |
                       v
                 PERFORMANCE
                       |
                       v
                DATA ACCESS
                 ENGINEERING
```

---

# 💙 30. FINAL MESSAGE

Aaj tak tum query ko ek command ki tarah dekh rahe the.

Ab tumhe query ko ek engineering decision ki tarah dekhna hai.

Jab tum likhte ho:

```sql
SELECT *
FROM student_activity
WHERE student_id = ?;
```

Tumhe ye bhi samajhna chahiye:

- Student ID partition key kyun hai?
- Data kitna bada ho sakta hai?
- Clustering order kya hona chahiye?
- Pagination kaise work karegi?
- Kya partition hot ho sakta hai?
- Query ka latency profile kya hai?
- Data expire hoga ya permanently rahega?

Yahi actual database engineering hai. 🧠

Remember:

```text
MODULE 01
I CAN CONNECT TO CASSANDRA. 🔌

MODULE 02
I CAN ENGINEER DATA ACCESS. 🧠

MODULE 03
I WILL DESIGN THE APPLICATION. 🏗️

MODULE 04
I WILL BUILD THE FULL-STACK SYSTEM. 💻

MODULE 05
I WILL ENGINEER REAL-WORLD APPLICATIONS. 🚀
```

## 🚀 NEXT MISSION

# LEVEL 02 — MODULE 03
## APPLICATION ARCHITECTURE AND CASSANDRA INTEGRATION

Next, we will learn:

- Layered architecture.
- Repository pattern.
- Service layer.
- Dependency injection.
- FastAPI integration.
- Cassandra-backed REST APIs.
- Application lifecycle management.
- Testing database-backed services.
- Reliability and failure handling.

**Queries likhna seekh liya. Ab un queries ke around maintainable software architecture banayenge.** 😎💻🔥
