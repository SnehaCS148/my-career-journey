# 🧩 Module 24 — PostgreSQL Partitioning and Large-Scale Data Management

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `24-postgresql-partitioning-and-large-scale-data-management.md`

---

# 🎯 1. Mission Brief — When a Table Becomes a Monster!

Imagine DHritii University has an attendance system.

Every student generates attendance records for multiple classes.

After several years, the database looks like this:

```text
ATTENDANCE TABLE
──────────────────────────────

2023 →  8,00,000 records
2024 → 12,00,000 records
2025 → 18,00,000 records
2026 → 25,00,000 records

TOTAL → 63,00,000 records
```

Now imagine the university wants attendance records from December 2026.

A database may have to consider a very large table, depending on the query, indexes, statistics and execution plan.

Another problem appears when the university wants to archive old attendance records.

Deleting millions of old rows can generate substantial work.

What if we could organise the table into smaller physical storage units while keeping one logical table for applications?

That's partitioning! 🎉

## 🧠 Our learning map

```text
             ATTENDANCE DATA
                    |
                    v
             PARTITIONED TABLE
                    |
          ┌─────────┼─────────┐
          |         |         |
          v         v         v
       PARTITION  PARTITION  PARTITION
          2024      2025      2026
          |         |         |
          v         v         v
        STORAGE   STORAGE   STORAGE
```

The application can query the parent table while PostgreSQL determines which partitions are relevant.

## 🎯 Module objectives

By the end of this module, you should be able to:

- Understand database partitioning.
- Differentiate partitioning and sharding.
- Understand parent and child partitions.
- Implement declarative partitioning.
- Use range partitioning.
- Use list partitioning.
- Use hash partitioning.
- Understand partition keys.
- Understand partition bounds.
- Implement partition pruning.
- Manage partition indexes.
- Understand partition constraints.
- Add and remove partitions.
- Handle historical data.
- Understand partition maintenance.
- Design time-based partitioning.
- Compare partitioned and non-partitioned tables.
- Build a practical university attendance partitioning system.

---

# 🧠 2. First Understand — What Is Partitioning?

Let's understand it with a school-library example.

Imagine your school library has 100,000 books.

All books are stored in one enormous room.

Finding books, organising shelves and removing old editions becomes increasingly difficult.

Now divide the library into sections:

```text
             SCHOOL LIBRARY
                    |
        ┌───────────┼───────────┐
        |           |           |
        v           v           v
     SECTION A  SECTION B   SECTION C
     Science     Maths       History
```

All sections belong to one library.

Similarly, partitioning divides a large logical table into smaller physical tables called partitions.

### Technical definition

**Partitioning is a database technique in which a large logical table is divided into smaller physical tables based on a partitioning strategy and partition key.**

In PostgreSQL, the original table is called the **partitioned table** or parent table.

Its individual pieces are called **partitions**.

### Important distinction

Partitioning does not mean creating unrelated tables and manually managing them as separate application entities.

PostgreSQL provides declarative partitioning, where the parent table represents the logical dataset and the database routes rows to the appropriate partitions.

---

# 🏗️ 3. How PostgreSQL Partitioning Works

Consider a table:

```sql
CREATE TABLE attendance (
    attendance_id BIGINT,
    student_id BIGINT,
    attendance_date DATE,
    status TEXT
);
```

Without partitioning:

```text
                 ATTENDANCE
                      |
          ┌───────────┼───────────┐
          |           |           |
          v           v           v
       2024 DATA   2025 DATA   2026 DATA
          |           |           |
          └───────────┴───────────┘
                 ONE TABLE
```

This is a conceptual representation of rows in one table, not separate partitions.

With partitioning:

```text
              ATTENDANCE
              PARENT TABLE
                    |
        ┌───────────┼───────────┐
        |           |           |
        v           v           v
     ATT_2024    ATT_2025    ATT_2026
     PARTITION   PARTITION   PARTITION
```

Each partition stores a subset of the parent table's rows.

The application can query:

```sql
SELECT *
FROM attendance
WHERE attendance_date >= DATE '2026-01-01'
  AND attendance_date < DATE '2027-01-01';
```

PostgreSQL can determine that only the relevant partition or partitions need to be scanned.

This optimisation is called **partition pruning**.

---

# ⚖️ 4. Partitioning vs Sharding vs Replication

These three concepts are related to scaling, but they solve different problems.

| Concept | Main idea | Typical purpose |
|---|---|---|
| Partitioning | Divide a logical table into partitions | Manage large tables |
| Sharding | Distribute data across independent database nodes | Horizontal distribution |
| Replication | Maintain copies of data | Availability and data distribution |

### Visual comparison

```text
PARTITIONING
────────────
ONE DATABASE
     |
     v
PARTITIONED TABLE
     |
 ┌───┼───┐
 P1  P2  P3


SHARDING
────────
MULTIPLE DATABASE NODES
     |
 ┌───┼───┐
 DB1 DB2 DB3


REPLICATION
───────────
SOURCE DATABASE
     |
 ┌───┴───┐
COPY 1  COPY 2
```

### Important engineering lesson

Partitioning does not automatically distribute a table across multiple computers.

PostgreSQL declarative partitioning normally operates within one database cluster.

Sharding is a different architectural problem.

---

# 🧩 5. Three Main Partitioning Strategies

PostgreSQL declarative partitioning supports three primary strategies:

1. Range partitioning.
2. List partitioning.
3. Hash partitioning.

Let's understand each with a practical example.

## 5.1 Range Partitioning

Range partitioning divides data according to ranges of values.

Imagine university attendance records are divided by year.

```text
ATTENDANCE
    |
    ├── 2024
    |
    ├── 2025
    |
    └── 2026
```

A range partition might contain dates from January to December.

Example:

```sql
CREATE TABLE attendance (
    attendance_id BIGINT,
    student_id BIGINT,
    attendance_date DATE,
    status TEXT
)
PARTITION BY RANGE (attendance_date);
```

Create the 2026 partition:

```sql
CREATE TABLE attendance_2026
PARTITION OF attendance
FOR VALUES FROM ('2026-01-01')
TO ('2027-01-01');
```

Create the 2027 partition:

```sql
CREATE TABLE attendance_2027
PARTITION OF attendance
FOR VALUES FROM ('2027-01-01')
TO ('2028-01-01');
```

### Important rule

PostgreSQL range partition bounds use:

- Lower bound: inclusive.
- Upper bound: exclusive.

Therefore:

```text
2026-01-01 ≤ attendance_date < 2027-01-01
```

The date `2027-01-01` belongs to the next partition.

### Visualisation

```text
2026 PARTITION
────────────────────────────
01 Jan 2026          31 Dec 2026
     |                    |
     v                    v
     [--------------------)

2027 PARTITION
────────────────────────────
01 Jan 2027          31 Dec 2027
     |                    |
     v                    v
     [--------------------)
```

This prevents overlap between adjacent range partitions.

---

## 5.2 List Partitioning

List partitioning divides records according to specific values.

Imagine the university stores students by department.

```text
STUDENTS
    |
    ├── CSE
    ├── ECE
    ├── IT
    └── ME
```

Create the parent table:

```sql
CREATE TABLE students (
    student_id BIGINT,
    student_name TEXT,
    department TEXT
)
PARTITION BY LIST (department);
```

Create partitions:

```sql
CREATE TABLE students_cse
PARTITION OF students
FOR VALUES IN ('CSE');
```

```sql
CREATE TABLE students_ece
PARTITION OF students
FOR VALUES IN ('ECE');
```

```sql
CREATE TABLE students_it
PARTITION OF students
FOR VALUES IN ('IT');
```

```sql
CREATE TABLE students_me
PARTITION OF students
FOR VALUES IN ('ME');
```

### Visualisation

```text
             STUDENTS
                 |
        ┌────────┼────────┐
        |        |        |
        v        v        v
       CSE      ECE      IT
        |        |        |
        v        v        v
    PARTITION PARTITION PARTITION

                 |
                 v
                ME
```

### When is list partitioning useful?

- Department-based records.
- Country-based datasets.
- Region-based data.
- Category-based records.
- Business-unit datasets.

### Important warning

List partitioning works best when partition categories are reasonably stable.

Creating thousands of partitions for highly variable categories can make maintenance unnecessarily complicated.

---

## 5.3 Hash Partitioning

Hash partitioning distributes rows across a fixed number of partitions using a hash function applied to the partition key.

Imagine you have 100,000 student records.

You want to distribute them across four partitions.

Instead of manually assigning students, PostgreSQL calculates a hash-based routing result.

```text
              STUDENTS
                  |
                  v
             HASH FUNCTION
                  |
         ┌────────┼────────┐
         |        |        |
         v        v        v
      PARTITION PARTITION PARTITION
          0        1         2
                  |
                  v
              PARTITION 3
```

Create the parent table:

```sql
CREATE TABLE student_activity (
    activity_id BIGINT,
    student_id BIGINT,
    activity_type TEXT
)
PARTITION BY HASH (student_id);
```

Create four partitions:

```sql
CREATE TABLE activity_p0
PARTITION OF student_activity
FOR VALUES WITH (MODULUS 4, REMAINDER 0);
```

```sql
CREATE TABLE activity_p1
PARTITION OF student_activity
FOR VALUES WITH (MODULUS 4, REMAINDER 1);
```

```sql
CREATE TABLE activity_p2
PARTITION OF student_activity
FOR VALUES WITH (MODULUS 4, REMAINDER 2);
```

```sql
CREATE TABLE activity_p3
PARTITION OF student_activity
FOR VALUES WITH (MODULUS 4, REMAINDER 3);
```

### Understand MODULUS and REMAINDER

- MODULUS determines the partitioning modulus.
- REMAINDER identifies the partition's hash remainder.

With four partitions, the possible remainders are:

```text
0, 1, 2, 3
```

Every row is routed to one of these partitions based on the hash calculation.

### When is hash partitioning useful?

- Distributing records across a fixed number of partitions.
- Avoiding a single large partition when access is keyed by the hash column.
- Distributing workloads where values are not naturally grouped by date or category.

### Important limitation

Hash partitioning does not guarantee that every partition contains exactly the same number of rows.

Hash distribution is designed to spread values, not guarantee perfect balance.

---

# 🧠 6. Compare the Three Partitioning Strategies

| Feature | Range | List | Hash |
|---|---|---|---|
| Partition basis | Value ranges | Specific values | Hash result |
| Example | Dates | Departments | Student IDs |
| Best suited for | Time-based data | Categories | Even-ish distribution |
| Query pruning | Range predicates | Matching values | Partition-key predicates |
| Partition count | Depends on ranges | Depends on categories | Usually fixed |
| Main challenge | Missing ranges | New categories | Distribution and key selection |

### How to choose?

Ask one question:

**What property naturally separates my data into useful groups?**

- Date or numeric intervals → Range.
- Fixed categories → List.
- Hash-distributed identifiers → Hash.

Do not partition simply because a technique looks impressive.

Partitioning should solve an actual workload or maintenance problem.

---

# 🧱 7. Partition Key — The Most Important Design Decision

A partition key is the column or set of columns used to determine which partition receives a row.

Examples:

```sql
PARTITION BY RANGE (attendance_date)
```

```sql
PARTITION BY LIST (department)
```

```sql
PARTITION BY HASH (student_id)
```

The partition key influences:

- Row routing.
- Partition pruning.
- Constraint design.
- Unique-key design.
- Query performance.
- Maintenance strategy.

### Example

Suppose 90% of your queries look like this:

```sql
SELECT *
FROM attendance
WHERE attendance_date = DATE '2026-12-20';
```

Partitioning by `attendance_date` may be a sensible choice.

But if most queries search by `student_id`, date partitioning may not prune partitions for those queries.

### Engineering principle

Choose partition keys based on actual access patterns and lifecycle requirements, not merely on which column contains the most values.

---

# ⚙️ 8. Declarative Partitioning vs Inheritance-Based Partitioning

PostgreSQL historically supported partitioning through table inheritance and custom routing logic.

Modern PostgreSQL provides declarative partitioning.

### Declarative partitioning

You define the strategy directly:

```sql
CREATE TABLE attendance (
    attendance_id BIGINT,
    attendance_date DATE
)
PARTITION BY RANGE (attendance_date);
```

PostgreSQL manages row routing.

### Inheritance-based partitioning

Older designs used:

- Parent and child tables.
- CHECK constraints.
- Inheritance.
- Routing triggers or application logic.
- Custom maintenance.

### Comparison

| Feature | Declarative | Inheritance-based |
|---|---|---|
| Native partition syntax | Yes | No |
| Automatic row routing | Yes | Usually custom |
| Partition pruning | Native support | Different constraint-exclusion mechanisms |
| Simpler maintenance | Generally | More manual |
| Modern default choice | Yes | Special legacy use cases |

### Recommendation

Use declarative partitioning for new PostgreSQL partitioning designs unless you have a specific reason to use inheritance.

---

# 🧪 9. Complete Practical Lab — University Attendance Partitioning

Now let's build a real partitioned table.

We will use monthly range partitions.

Why monthly?

Because attendance records are naturally time-based, and the university may frequently query recent periods or archive historical periods.

## Step 1 — Create the parent table

```sql
CREATE TABLE university_attendance (
    attendance_id BIGINT GENERATED ALWAYS AS IDENTITY,
    student_id BIGINT NOT NULL,
    attendance_date DATE NOT NULL,
    course_id BIGINT NOT NULL,
    status TEXT NOT NULL
)
PARTITION BY RANGE (attendance_date);
```

Notice that the parent table has no explicit primary key.

Why?

In PostgreSQL, a UNIQUE or PRIMARY KEY constraint on a partitioned table must include all partition-key columns.

We will revisit this important rule shortly.

## Step 2 — Create January 2026 partition

```sql
CREATE TABLE attendance_2026_01
PARTITION OF university_attendance
FOR VALUES FROM ('2026-01-01')
TO ('2026-02-01');
```

## Step 3 — Create February 2026 partition

```sql
CREATE TABLE attendance_2026_02
PARTITION OF university_attendance
FOR VALUES FROM ('2026-02-01')
TO ('2026-03-01');
```

## Step 4 — Create March 2026 partition

```sql
CREATE TABLE attendance_2026_03
PARTITION OF university_attendance
FOR VALUES FROM ('2026-03-01')
TO ('2026-04-01');
```

## Step 5 — Insert records through the parent table

```sql
INSERT INTO university_attendance (
    student_id,
    attendance_date,
    course_id,
    status
)
VALUES
    (101, '2026-01-15', 201, 'PRESENT'),
    (102, '2026-02-10', 202, 'ABSENT'),
    (103, '2026-03-20', 203, 'PRESENT');
```

Notice something interesting.

We inserted records into the parent table.

PostgreSQL automatically routed each row to the correct partition.

### Visualisation

```text
INSERT INTO university_attendance
                  |
                  v
           PARTITION ROUTER
                  |
        ┌─────────┼─────────┐
        |         |         |
        v         v         v
      JAN       FEB       MAR
      2026      2026      2026
```

## Step 6 — Query the parent table

```sql
SELECT *
FROM university_attendance
ORDER BY attendance_date;
```

The query returns rows from the relevant partitions as one logical table.

## Step 7 — Inspect the physical partition

```sql
SELECT *
FROM attendance_2026_01;
```

This directly accesses one partition.

---

# 🔍 10. Partition Pruning — The Performance Superpower

Partition pruning is one of the main reasons partitioning can improve query efficiency.

Imagine there are 60 monthly partitions.

You want records from March 2026.

Without effective pruning, PostgreSQL might need to consider many partitions.

With partition pruning, it can eliminate partitions that cannot contain matching records.

### Visualisation

```text
              60 PARTITIONS
                    |
                    v
              QUERY FILTER
                    |
                    v
          attendance_date = March
                    |
        ┌───────────┼───────────┐
        |           |           |
        v           v           v
      JAN          FEB          MAR
       ❌           ❌            ✅

        OTHER PARTITIONS
             ❌
```

### Example query

```sql
EXPLAIN
SELECT *
FROM university_attendance
WHERE attendance_date >= DATE '2026-03-01'
  AND attendance_date < DATE '2026-04-01';
```

Inspect the execution plan.

You may see only the March partition in the plan.

### Important concept

Partition pruning eliminates partitions that cannot contain matching rows.

It does not mean the remaining partition requires no scanning or indexing.

The selected partition may still use:

- Sequential scan.
- Index scan.
- Bitmap scan.

The query planner decides.

### Important warning

Partitioning does not automatically make every query faster.

If a query does not filter on the partition key, PostgreSQL may need to consider many or all partitions.

---

# 🧠 11. Partition Pruning at Planning Time and Execution Time

PostgreSQL can prune partitions in different phases.

## Planning-time pruning

When PostgreSQL knows the filter values during planning, it can eliminate irrelevant partitions before execution.

Example:

```sql
SELECT *
FROM university_attendance
WHERE attendance_date = DATE '2026-01-15';
```

## Execution-time pruning

Some partition elimination decisions can happen during execution when parameter values become available.

This is useful for parameterised queries and certain execution plans.

### Important detail

The exact pruning behaviour depends on the query, plan type, parameter values and PostgreSQL version.

Use:

```sql
EXPLAIN (ANALYZE, VERBOSE)
SELECT *
FROM university_attendance
WHERE attendance_date = DATE '2026-01-15';
```

Look for partition scans and execution details.

Remember that EXPLAIN ANALYZE executes the query.

---

# 🔑 12. Primary Keys and Unique Constraints on Partitioned Tables

This is a very important PostgreSQL-specific rule.

Suppose you create:

```sql
CREATE TABLE attendance (
    attendance_id BIGINT PRIMARY KEY,
    attendance_date DATE NOT NULL
)
PARTITION BY RANGE (attendance_date);
```

PostgreSQL rejects this design because the primary key does not include the partition key.

### Why?

PostgreSQL must enforce uniqueness across the entire partitioned table.

A local unique index on each partition cannot independently guarantee that the same `attendance_id` does not appear in another partition.

### Correct design

```sql
CREATE TABLE attendance (
    attendance_id BIGINT,
    attendance_date DATE NOT NULL,
    student_id BIGINT NOT NULL,
    PRIMARY KEY (attendance_id, attendance_date)
)
PARTITION BY RANGE (attendance_date);
```

Now the primary key includes the partition key.

### Important consequence

This guarantees uniqueness of the pair:

```text
(attendance_id, attendance_date)
```

It does not independently guarantee global uniqueness of `attendance_id`.

### Alternative identifier strategy

You may use a globally unique identifier such as UUID, but a UNIQUE constraint on the partitioned table must still include the partition key under the ordinary declarative partitioning rules.

If global uniqueness of an ID independent of the partition key is essential, design a separate mechanism to enforce it.

For example, a separate registry table can own the global identifier.

---

# 📚 13. Indexes on Partitioned Tables

Indexes are important for query performance.

PostgreSQL supports indexes on partitioned tables.

When you create an index on the partitioned parent, PostgreSQL creates corresponding partition indexes.

Example:

```sql
CREATE INDEX idx_attendance_student
ON university_attendance(student_id);
```

This creates a partitioned index structure with corresponding indexes on the partitions.

### Why is this useful?

Imagine queries search for one student within the relevant date range.

The query can benefit from:

1. Partition pruning based on date.
2. Index lookup based on student ID.

### Combined query

```sql
SELECT *
FROM university_attendance
WHERE attendance_date >= DATE '2026-01-01'
  AND attendance_date < DATE '2026-02-01'
  AND student_id = 101;
```

The planner may prune irrelevant partitions and use an appropriate index.

### Important engineering rule

Do not create indexes without considering the actual workload.

Every additional index consumes storage and adds write-maintenance overhead.

---

# 🧩 14. Composite Partition Keys

PostgreSQL supports partitioning using multiple columns in supported partitioning strategies.

Example:

```sql
CREATE TABLE university_events (
    event_id BIGINT,
    event_date DATE,
    department TEXT,
    description TEXT
)
PARTITION BY RANGE (event_date, department);
```

For range partitioning, bounds must follow the ordering semantics of the partition key columns.

Composite range partitioning can become more complex than simple date partitioning.

Do not use it unless the workload and data distribution justify the added complexity.

### Important principle

A partition key is part of the physical data organisation strategy.

More columns do not automatically mean better partitioning.

---

# 🧱 15. Default Partitions

What happens when a row does not match any defined partition?

For example:

```sql
INSERT INTO university_attendance (
    student_id,
    attendance_date,
    course_id,
    status
)
VALUES (
    104,
    '2028-07-15',
    204,
    'PRESENT'
);
```

If no partition covers July 2028, PostgreSQL raises an error.

You can create a default partition.

```sql
CREATE TABLE attendance_default
PARTITION OF university_attendance
DEFAULT;
```

### Visualisation

```text
             PARENT TABLE
                  |
       ┌──────────┼──────────┐
       |          |          |
       v          v          v
      JAN        FEB        MAR
       |
       |
       v
     DEFAULT
       |
       v
  UNMATCHED ROWS
```

### Why use a default partition?

It can catch records that do not match existing partition bounds.

However, it can also hide a partition-maintenance mistake.

For example, if the monthly partition for April was never created, April records might silently accumulate in the default partition.

### Professional recommendation

Monitor default partitions and investigate unexpected growth.

---

# 🛠️ 16. Add a New Partition

Suppose the university wants to store April 2026 records.

Create the partition:

```sql
CREATE TABLE attendance_2026_04
PARTITION OF university_attendance
FOR VALUES FROM ('2026-04-01')
TO ('2026-05-01');
```

Now April records can be inserted through the parent table.

### Important operational consideration

Creating partitions in advance prevents ingestion jobs from failing when a new time period begins.

Many production systems schedule partition creation before the next period arrives.

---

# 🧹 17. Detach and Drop Old Partitions

Imagine the university wants to archive attendance records from 2024.

One option is to delete old rows individually.

```sql
DELETE FROM university_attendance
WHERE attendance_date < DATE '2025-01-01';
```

For millions of rows, this can generate substantial WAL, dead tuples and vacuum work.

If the data is stored in a dedicated partition, detaching or dropping the partition may be more efficient.

### Detach partition

```sql
ALTER TABLE university_attendance
DETACH PARTITION attendance_2025;
```

This example assumes the named partition exists.

### Drop partition

```sql
DROP TABLE attendance_2025;
```

### Visualisation

```text
BEFORE
─────────────────────────
ATTENDANCE
    |
    ├── 2024
    ├── 2025
    └── 2026


AFTER ARCHIVING
─────────────────────────
ATTENDANCE
    |
    ├── 2025
    └── 2026

2024 → DETACHED / ARCHIVED
```

### Important warning

Dropping a partition deletes its data.

Detaching a partition preserves the table as an independent table.

Use the correct operation for the archival requirement.

---

# ⚠️ 18. DROP vs DETACH vs TRUNCATE

These operations have different meanings.

| Operation | Meaning |
|---|---|
| DROP TABLE partition | Deletes the table and its data |
| DETACH PARTITION | Removes the table from the partition hierarchy |
| TRUNCATE partition | Removes rows while retaining the table structure |

### Example — Empty a partition

```sql
TRUNCATE TABLE attendance_2026_01;
```

### Example — Detach it

```sql
ALTER TABLE university_attendance
DETACH PARTITION attendance_2026_01;
```

### Example — Delete it

```sql
DROP TABLE attendance_2026_01;
```

### Production lesson

Choose based on whether the data must be retained, archived or permanently deleted.

---

# 🧠 19. Partition Maintenance

Partitioning is not a one-time task.

Time-based systems need regular maintenance.

A university attendance system might use monthly partitions.

At the beginning of every month, it should ensure the next partition exists.

### Maintenance workflow

```text
        MONTH END
            |
            v
    CHECK FUTURE PARTITION
            |
       ┌────┴────┐
       |         |
       v         v
     EXISTS   MISSING
       |         |
       v         v
    CONTINUE   CREATE
                 |
                 v
             VERIFY
```

### Recommended maintenance tasks

- Create future partitions.
- Monitor partition sizes.
- Inspect partition counts.
- Check index health.
- Analyse query performance.
- Archive historical data.
- Monitor default partition growth.
- Verify partition bounds.
- Document retention policies.

### Important principle

A partitioned table without a maintenance strategy can become harder to operate than an ordinary table.

---

# 📊 20. Inspect Partition Metadata

PostgreSQL provides system catalogues for inspecting partition relationships.

## List partitions

```sql
SELECT
    parent.relname AS parent_table,
    child.relname AS partition_table
FROM pg_inherits
JOIN pg_class AS parent
    ON pg_inherits.inhparent = parent.oid
JOIN pg_class AS child
    ON pg_inherits.inhrelid = child.oid
ORDER BY parent.relname, child.relname;
```

## Inspect partition definitions

```sql
SELECT
    inhrelid::REGCLASS AS partition_name,
    inhparent::REGCLASS AS parent_name
FROM pg_inherits;
```

## Inspect partition sizes

```sql
SELECT
    relid::REGCLASS AS partition_name,
    pg_size_pretty(
        pg_total_relation_size(relid)
    ) AS total_size
FROM pg_partition_tree('university_attendance');
```

`pg_partition_tree` is available in modern PostgreSQL versions.

### Inspect the tree

```sql
SELECT *
FROM pg_partition_tree('university_attendance');
```

This helps you understand the hierarchy of partitioned tables and their partitions.

---

# ⚡ 21. Partitioning Does Not Guarantee Better Performance

This is a very important professional lesson.

Partitioning can improve performance for some workloads, but it can also add overhead.

Imagine a table with only 1,000 records.

Creating 100 partitions is probably unnecessary.

Why?

Because PostgreSQL must manage additional table metadata, planning work and maintenance.

### When partitioning may help

- Very large tables.
- Time-based retention.
- Queries that filter on partition keys.
- Bulk archival or deletion.
- Workloads that benefit from partition pruning.
- Operational separation of historical data.

### When partitioning may hurt

- Small tables.
- Excessive partition counts.
- Queries that scan many partitions.
- Poor partition-key selection.
- Unnecessary complexity.
- High planning overhead.

### Engineering principle

Partitioning is a workload and lifecycle optimisation technique, not a universal performance switch.

---

# 🏭 22. Industry Case Study — DHritii Learning Analytics

Imagine DHritii generates learning activity events continuously.

Each event contains:

```text
event_id
student_id
course_id
event_type
event_timestamp
```

After several years, the event table becomes enormous.

The analytics team mostly queries recent activity.

The operations team needs to archive historical data.

### Proposed architecture

```text
             DHritii EVENTS
                   |
                   v
           RANGE PARTITIONING
                   |
       ┌───────────┼───────────┐
       |           |           |
       v           v           v
     2024        2025        2026
       |           |           |
       v           v           v
   ARCHIVAL    HISTORICAL    ACTIVE
```

### Design decisions

| Requirement | Possible approach |
|---|---|
| Recent event queries | Time-based range partitions |
| Historical archival | Detach old partitions |
| Student-specific search | Index student ID |
| New month preparation | Automated partition creation |
| Retention policy | Drop eligible archived partitions |
| Reporting | Query parent table with date filters |

### Questions an engineer must answer

1. How many partitions should exist?
2. Should partitions be monthly or weekly?
3. How large should each partition become?
4. Which columns should be indexed?
5. How long should historical records be retained?
6. Can old partitions be archived?
7. How will partition creation be automated?
8. What happens if the next partition is missing?
9. How will query plans be monitored?
10. How will uniqueness be enforced?

The correct answer depends on workload, volume and operational requirements.

---

# 🧪 23. Advanced Laboratory — Compare Partitioned and Non-Partitioned Tables

Now let's perform an experiment.

Create a normal table:

```sql
CREATE TABLE attendance_normal (
    attendance_id BIGINT,
    student_id BIGINT,
    attendance_date DATE,
    status TEXT
);
```

Create a partitioned table:

```sql
CREATE TABLE attendance_partitioned (
    attendance_id BIGINT,
    student_id BIGINT,
    attendance_date DATE,
    status TEXT
)
PARTITION BY RANGE (attendance_date);
```

Create two partitions:

```sql
CREATE TABLE attendance_partitioned_2025
PARTITION OF attendance_partitioned
FOR VALUES FROM ('2025-01-01')
TO ('2026-01-01');
```

```sql
CREATE TABLE attendance_partitioned_2026
PARTITION OF attendance_partitioned
FOR VALUES FROM ('2026-01-01')
TO ('2027-01-01');
```

Generate test data in a disposable environment.

```sql
INSERT INTO attendance_normal
SELECT
    g,
    (g % 10000) + 1,
    DATE '2025-01-01' + ((g % 730)::INTEGER),
    CASE
        WHEN g % 2 = 0 THEN 'PRESENT'
        ELSE 'ABSENT'
    END
FROM generate_series(1, 500000) AS g;
```

Insert equivalent records into the partitioned table:

```sql
INSERT INTO attendance_partitioned
SELECT
    g,
    (g % 10000) + 1,
    DATE '2025-01-01' + ((g % 730)::INTEGER),
    CASE
        WHEN g % 2 = 0 THEN 'PRESENT'
        ELSE 'ABSENT'
    END
FROM generate_series(1, 500000) AS g;
```

### Compare queries

Normal table:

```sql
EXPLAIN ANALYZE
SELECT COUNT(*)
FROM attendance_normal
WHERE attendance_date >= DATE '2026-01-01'
  AND attendance_date < DATE '2027-01-01';
```

Partitioned table:

```sql
EXPLAIN ANALYZE
SELECT COUNT(*)
FROM attendance_partitioned
WHERE attendance_date >= DATE '2026-01-01'
  AND attendance_date < DATE '2027-01-01';
```

### What should you observe?

Inspect:

- Number of scanned partitions.
- Rows scanned.
- Planning time.
- Execution time.
- Buffer usage.

Do not assume the partitioned table will always be faster.

The result depends on the execution plan, indexes, cache state, hardware and data distribution.

---

# 🧠 24. Subpartitioning

PostgreSQL supports partitioning a partitioned table further.

This is called subpartitioning.

Imagine attendance is first partitioned by year and then by department.

```text
             ATTENDANCE
             RANGE: YEAR
                  |
         ┌────────┴────────┐
         |                 |
       2025              2026
         |                 |
    ┌────┼────┐       ┌────┼────┐
    |    |    |       |    |    |
   CSE  ECE   IT     CSE  ECE   IT
```

Example:

```sql
CREATE TABLE attendance_by_year (
    attendance_id BIGINT,
    attendance_date DATE,
    department TEXT,
    student_id BIGINT
)
PARTITION BY RANGE (attendance_date);
```

Create a yearly partition that is itself partitioned:

```sql
CREATE TABLE attendance_2026
PARTITION OF attendance_by_year
FOR VALUES FROM ('2026-01-01')
TO ('2027-01-01')
PARTITION BY LIST (department);
```

Create child partitions:

```sql
CREATE TABLE attendance_2026_cse
PARTITION OF attendance_2026
FOR VALUES IN ('CSE');
```

```sql
CREATE TABLE attendance_2026_ece
PARTITION OF attendance_2026
FOR VALUES IN ('ECE');
```

### Important caution

Subpartitioning increases design and maintenance complexity.

It should be used only when the additional partitioning dimension provides a measurable operational or query benefit.

---

# 🔐 25. Partitioning and Security

Partitions are not independent security boundaries automatically.

Access to a parent partitioned table generally provides access through the parent according to the applicable privileges.

Direct access to individual partition tables is a separate consideration.

### Important practices

- Restrict direct access to child partitions when appropriate.
- Grant application permissions on the intended parent table.
- Consider row-level security where applicable.
- Avoid exposing sensitive historical partitions unnecessarily.
- Monitor partition ownership and privileges.
- Validate archival and deletion permissions.

### Important reminder

Partitioning organises storage and query execution.

It is not automatically a data-security mechanism.

---

# ⚠️ 26. Common Partitioning Mistakes

| Mistake | Consequence | Better approach |
|---|---|---|
| Partitioning a tiny table | Unnecessary complexity | Measure first |
| Wrong partition key | Poor pruning | Analyse query workload |
| Too many partitions | Planning and maintenance overhead | Choose appropriate granularity |
| Missing future partitions | Inserts can fail | Create partitions in advance |
| No default-partition monitoring | Unexpected data accumulation | Monitor unmatched rows |
| Assuming global uniqueness | Duplicate IDs across partitions | Include partition key or use another strategy |
| Forgetting indexes | Slow queries within selected partitions | Index according to workload |
| Dropping historical partitions casually | Permanent data loss | Archive and verify first |
| Assuming partitioning means sharding | Incorrect architecture | Understand node boundaries |
| Ignoring partition maintenance | Operational failures | Automate maintenance |

---

# 📝 27. AKTU Examination Preparation

## Important theory questions

**Q1. Define database partitioning.**

Database partitioning divides a large logical table into smaller physical tables called partitions.

**Q2. What is a partition key?**

A partition key is the column or columns used to determine which partition stores a row.

**Q3. Name the three major PostgreSQL partitioning strategies.**

Range, List and Hash.

**Q4. What is range partitioning?**

It divides records according to ranges of partition-key values.

**Q5. What is list partitioning?**

It divides records according to specified discrete values.

**Q6. What is hash partitioning?**

It distributes records among partitions using a hash-based calculation on the partition key.

**Q7. What is partition pruning?**

Partition pruning eliminates partitions that cannot contain rows matching a query condition.

**Q8. What is a default partition?**

A default partition stores rows that do not match any explicitly defined partition.

**Q9. What is declarative partitioning?**

Declarative partitioning is PostgreSQL's native syntax for defining partitioning strategies and partition bounds.

**Q10. Differentiate partitioning and sharding.**

Partitioning divides data within a database table structure, whereas sharding distributes data across independent database nodes.

**Q11. What is subpartitioning?**

Subpartitioning divides an existing partition into smaller partitions using another partitioning strategy.

**Q12. Why is partition maintenance necessary?**

It ensures that partitions are available, correctly organised and managed according to data-retention requirements.

---

# 🧠 28. GATE-Style Conceptual Questions

**Q1.** Which partitioning strategy is most suitable for monthly attendance records?

Answer: Range partitioning.

**Q2.** Which strategy is suitable for a fixed set of department categories?

Answer: List partitioning.

**Q3.** Which strategy uses a hash function to route rows?

Answer: Hash partitioning.

**Q4.** What does partition pruning eliminate?

Answer: Partitions that cannot contain rows matching the query.

**Q5.** Does PostgreSQL range partitioning include the upper bound?

Answer: No, the upper bound is exclusive.

**Q6.** Does partitioning automatically distribute data across multiple machines?

Answer: No.

**Q7.** Can a primary key on a partitioned table omit the partition key?

Answer: No, for the ordinary declarative partitioned-table uniqueness constraint.

**Q8.** Does partitioning guarantee faster execution for every query?

Answer: No.

**Q9.** What is the purpose of a default partition?

Answer: To accept rows that do not match explicit partition bounds.

**Q10.** Can a partition be detached without immediately dropping its data?

Answer: Yes.

---

# 🧪 29. Knowledge Check

### Question 1

Which partitioning strategy divides data using value ranges?

A. Hash  
B. Range  
C. List  
D. Replication

### Question 2

Which strategy is suitable for fixed department categories?

A. List  
B. Hash  
C. Range  
D. Sharding

### Question 3

Which strategy uses a hash calculation?

A. Range  
B. List  
C. Hash  
D. Index

### Question 4

What is a partition key?

A. Database password  
B. Column used to route rows  
C. Index filename  
D. Server address

### Question 5

What is partition pruning?

A. Deleting partitions  
B. Removing irrelevant partitions from query consideration  
C. Dropping indexes  
D. Removing database users

### Question 6

What is the upper bound behaviour of a PostgreSQL range partition?

A. Inclusive  
B. Exclusive  
C. Always NULL  
D. Random

### Question 7

Does partitioning automatically create multiple database servers?

A. Yes  
B. No

### Question 8

What happens when a row matches no explicit partition and no default partition exists?

A. PostgreSQL always inserts it into the first partition  
B. Insert fails  
C. PostgreSQL creates a partition automatically  
D. The row is silently discarded

### Question 9

What does DETACH PARTITION do?

A. Deletes all data immediately  
B. Removes a partition from the hierarchy  
C. Rebuilds every index  
D. Shuts down PostgreSQL

### Question 10

Which design is generally better for a table storing several years of time-series events?

A. Range partitioning by time  
B. Random list partitioning  
C. No partition key  
D. One partition per row

**Answer key:** 1-B, 2-A, 3-C, 4-B, 5-B, 6-B, 7-B, 8-B, 9-B, 10-A.

---

# 🏆 30. Independent Engineering Challenges

## Beginner Challenges

1. Create a range-partitioned attendance table.
2. Create three monthly partitions.
3. Insert records through the parent table.
4. Verify row routing.
5. Create a list-partitioned student table.
6. Create a hash-partitioned activity table.
7. Inspect partition metadata.

## Intermediate Challenges

8. Create indexes on a partitioned table.
9. Verify partition pruning with EXPLAIN.
10. Create a default partition.
11. Add a future partition.
12. Detach an old partition.
13. Compare partition sizes.
14. Implement a retention strategy.
15. Test a partitioned primary key.

## Advanced Challenges

16. Compare partitioned and non-partitioned query plans.
17. Investigate partition pruning at execution time.
18. Design a subpartitioned table.
19. Automate future partition creation.
20. Detect missing partitions.
21. Design an archival workflow.
22. Benchmark different partition granularities.

## Professional Challenge — DHritii Large-Scale Attendance Engine

Build a partitioned attendance database.

### Requirements

- Parent attendance table.
- Monthly range partitions.
- Student ID indexes.
- Partition-aware queries.
- EXPLAIN plan analysis.
- Automated future partition creation.
- Default-partition monitoring.
- Historical archival.
- Retention policy.
- Partition-size reporting.
- Data integrity checks.

### Required evidence

- Parent table definition.
- Partition definitions.
- Sample data.
- Query execution plans.
- Partition-pruning verification.
- Index definitions.
- Partition maintenance script.
- Archival report.
- Performance comparison.
- Engineering design document.

---

# 📋 31. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Partitioning fundamentals | Explain parent and child tables |
| Range partitioning | Create date partitions |
| List partitioning | Partition by department |
| Hash partitioning | Distribute student records |
| Partition key | Justify selection |
| Declarative partitioning | Build native partition hierarchy |
| Partition pruning | Verify using EXPLAIN |
| Indexes | Create and inspect partition indexes |
| Unique constraints | Understand partition-key requirement |
| Default partition | Handle unmatched rows |
| Partition maintenance | Create future partitions |
| Archival | Detach historical partitions |
| Performance | Compare execution plans |
| Subpartitioning | Build a nested partition hierarchy |
| Security | Understand partition access |

### L2 completion standard

You should be able to design and implement a partitioned PostgreSQL table, explain why the partition key was selected and maintain the partition lifecycle independently.

---

# 🔗 32. Knowledge Bridge — Module 25

Congratulations! 🎉

You can now organise a large logical PostgreSQL table into smaller physical partitions.

But there is another important engineering question.

Imagine a university application has a table containing:

- Student details.
- Course information.
- Attendance.
- Results.
- JSON-based learning events.
- Frequently accessed session information.

Not every type of information needs the same storage or query strategy.

Sometimes we need to combine relational data with flexible document-like structures.

Sometimes we need specialised database capabilities without moving to an entirely different database system.

This leads us to the next module.

## 🚀 Next Module 25 — PostgreSQL Extensions and Advanced Database Capabilities

We will explore:

- PostgreSQL extension architecture.
- `CREATE EXTENSION`.
- Extension installation and management.
- `pg_stat_statements`.
- `pg_trgm`.
- `citext`.
- PostGIS introduction.
- `uuid-ossp` and UUID generation alternatives.
- Extension security.
- Extension upgrades.
- Extension dependencies.
- Extension compatibility.
- Custom database capabilities.
- Practical extension-based engineering labs.

---

# ❤️ Final Engineering Reminder

Partitioning is about organising large datasets intelligently. 🧩

Remember these principles:

1. **Partitioning divides one logical table into smaller physical partitions.** 🧱
2. **Range partitioning works with value intervals.** 📅
3. **List partitioning works with specific categories.** 🗂️
4. **Hash partitioning distributes rows using hash-based routing.** 🔀
5. **The partition key determines where rows belong.** 🔑
6. **Partition pruning eliminates irrelevant partitions from a query plan.** ⚡
7. **Partitioning does not automatically mean sharding.** 🌐
8. **Indexes are still important inside partitions.** 🔍
9. **Unique constraints must include the partition key.** 🛡️
10. **Partition creation, archival and deletion require maintenance planning.** 🛠️

Your engineering objective is not to create as many partitions as possible.

It is to organise data so that querying, retention, maintenance and operational recovery become easier and more predictable. ❤️
