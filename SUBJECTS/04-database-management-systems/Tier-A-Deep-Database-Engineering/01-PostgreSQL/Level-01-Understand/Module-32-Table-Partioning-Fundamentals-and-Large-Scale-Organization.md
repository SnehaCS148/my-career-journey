# PostgreSQL L1 — Module 32: Table Partitioning Fundamentals and Large-Scale Data Organisation 🧩

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** 31 — Full-Text Search and Search Engine Engineering  
> **Next Module:** 33 — PostgreSQL Extensions and Ecosystem

---

# 🎯 1. Mission Briefing — When a Table Becomes Too Large

Imagine you are building an e-commerce platform. 🛒

Initially, your database contains 1,000 orders.

Everything works smoothly.

After some time:

- 1 lakh orders.
- 10 lakh orders.
- 1 crore orders.
- 10 crore orders.

Your orders table keeps growing.

A simplified structure might look like this:

| order_id | customer_id | order_date | amount |
|---:|---:|---|---:|
| 1 | 101 | 2025-01-05 | 2500 |
| 2 | 102 | 2025-01-06 | 1800 |
| 3 | 103 | 2025-02-02 | 4500 |
| 4 | 104 | 2025-03-10 | 1200 |
| ... | ... | ... | ... |
| 100000000 | 501 | 2026-12-10 | 9000 |

Now suppose your application frequently asks:

```sql
SELECT *
FROM orders
WHERE order_date >= DATE '2026-01-01'
  AND order_date < DATE '2026-02-01';
```

The application needs only January 2026 orders.

But the table contains years of historical data.

Can we organise the table so PostgreSQL can avoid scanning irrelevant portions?

Yes.

We can use **table partitioning**.

Our mission is to understand how PostgreSQL divides a large logical table into smaller physical pieces while allowing applications to query it as one table. 🧠

---

# 🌉 2. Knowledge Bridge — Partitioning Is Not a Replacement for Indexing

Before learning partitioning, remember Module 07 and Module 08.

We learned about:

- B-tree indexes.
- Hash indexes.
- GIN indexes.
- GiST indexes.
- SP-GiST indexes.
- BRIN indexes.

These indexes help PostgreSQL locate relevant rows efficiently.

But partitioning solves a different problem.

## 2.1 Imagine a University Library

Suppose a library has 1 million books.

One organisation method is to put every book into one giant room.

Another method is to organise books into separate sections:

```text
                  LIBRARY
                     |
          +----------+----------+
          |          |          |
          v          v          v
       SCIENCE    HISTORY    COMPUTER
          |          |          |
          v          v          v
       BOOKS      BOOKS      BOOKS
```

If a student wants a computer science book, the librarian can focus on the computer section.

This is the basic intuition behind partitioning.

## 2.2 Partitioning vs Indexing

| Feature | Indexing | Partitioning |
|---|---|---|
| Main purpose | Locate rows efficiently | Divide a table into smaller pieces |
| Data organisation | Adds an access structure | Organises rows into partitions |
| Physical data separation | Does not generally split the table into partitions | Yes |
| Query optimisation | Index scans and related strategies | Partition pruning and partition-specific access |
| Maintenance | Index creation, rebuild and maintenance | Partition creation, removal and maintenance |
| Typical use | Frequent filtering and lookup | Large datasets with natural data boundaries |

### Important Concept

A partitioned table can also have indexes.

Partitioning and indexing are complementary techniques.

```text
             LARGE DATABASE TABLE
                      |
                      v
                 PARTITIONING
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       PARTITION 1 PARTITION 2 PARTITION 3
          |           |           |
          v           v           v
        INDEX       INDEX       INDEX
```

**Remember:** Partitioning organises the data. Indexing helps locate data within the relevant structures.

---

# 🧩 3. What Is Table Partitioning?

Table partitioning is a database technique in which one logical table is divided into smaller physical tables called partitions.

The application interacts with the parent table.

PostgreSQL stores rows in the appropriate child partition according to the partitioning strategy.

For example:

```text
                    ORDERS
                 PARENT TABLE
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       ORDERS_2024 ORDERS_2025 ORDERS_2026
          |           |           |
          v           v           v
        2024 DATA   2025 DATA   2026 DATA
```

From the application's perspective, `orders` remains one logical table.

PostgreSQL routes rows to the correct partition.

## 3.1 Parent Table

The parent table defines:

- Column structure.
- Partitioning strategy.
- Partition key.
- Partition relationships.

## 3.2 Child Partition

A child partition stores a subset of the parent's rows.

Each partition has its own physical storage.

A partition is itself a table, but its rows are controlled by the parent partitioning structure.

## 3.3 Important Terminology

| Term | Meaning |
|---|---|
| Partitioned table | Logical parent table |
| Partition | Individual child table storing a subset of rows |
| Partition key | Column or expression used to determine partition placement |
| Partition bound | Rule defining which rows belong to a partition |
| Partition pruning | Avoiding partitions that cannot satisfy a query |
| Default partition | Partition for rows not matching explicit partitions |
| Partition hierarchy | Parent-child organisation of partitions |

---

# 🏗️ 4. PostgreSQL Partitioning Strategies

PostgreSQL supports three declarative partitioning strategies:

1. RANGE partitioning.
2. LIST partitioning.
3. HASH partitioning.

Each solves a different data-organisation problem.

```text
                 PARTITIONING
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        RANGE       LIST        HASH
          |           |           |
          v           v           v
        Values     Categories   Hash-based
        in ranges  or labels    distribution
```

Let's understand each one.

---

# 📅 5. RANGE Partitioning — Dividing Data Into Ranges

RANGE partitioning divides rows according to ranges of values.

Imagine an orders table.

You want:

- 2024 orders in one partition.
- 2025 orders in another.
- 2026 orders in another.

This is an excellent use case for RANGE partitioning.

## 5.1 Visualisation

```text
                 ORDERS TABLE
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        2024        2025        2026
       PARTITION   PARTITION   PARTITION
```

Each partition accepts rows whose partition key falls within its defined range.

## 5.2 Create a Range-Partitioned Table

```sql
CREATE TABLE orders (
    order_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    order_date DATE NOT NULL,
    total_amount NUMERIC(12,2) NOT NULL
)
PARTITION BY RANGE (order_date);
```

Notice:

```sql
PARTITION BY RANGE (order_date)
```

This tells PostgreSQL to partition records based on order_date.

## 5.3 Create Partitions

Create a partition for 2025:

```sql
CREATE TABLE orders_2025
PARTITION OF orders
FOR VALUES FROM ('2025-01-01')
TO ('2026-01-01');
```

Create a partition for 2026:

```sql
CREATE TABLE orders_2026
PARTITION OF orders
FOR VALUES FROM ('2026-01-01')
TO ('2027-01-01');
```

Create a partition for 2027:

```sql
CREATE TABLE orders_2027
PARTITION OF orders
FOR VALUES FROM ('2027-01-01')
TO ('2028-01-01');
```

### Important: RANGE Boundaries

PostgreSQL uses:

```text
FROM (lower_bound) TO (upper_bound)
```

The lower boundary is inclusive.

The upper boundary is exclusive.

Mathematically:

```text
[lower_bound, upper_bound)
```

For example:

```text
2025-01-01 <= order_date < 2026-01-01
```

This avoids overlap between adjacent yearly partitions.

## 5.4 Insert Records

```sql
INSERT INTO orders
VALUES
    (1, 101, '2025-03-15', 2500),
    (2, 102, '2026-06-20', 4500),
    (3, 103, '2027-02-10', 1800);
```

PostgreSQL automatically routes each row to the appropriate partition.

You do not need to specify the child table manually.

## 5.5 Query the Parent Table

```sql
SELECT *
FROM orders
WHERE order_date >= DATE '2026-01-01'
  AND order_date < DATE '2027-01-01';
```

The application queries the parent table.

PostgreSQL can identify which partitions are relevant.

This is one of the biggest advantages of partitioning.

## 5.6 What Happens If No Partition Exists?

Suppose you insert:

```sql
INSERT INTO orders
VALUES
    (4, 104, '2028-05-01', 3500);
```

But you have created partitions only through 2027.

PostgreSQL raises an error because no partition accepts the row.

This is why partition maintenance is important.

---

# 🗂️ 6. LIST Partitioning — Dividing Data by Categories

RANGE partitioning uses value ranges.

LIST partitioning uses explicitly listed values.

Imagine a university system with departments:

- CSE.
- ECE.
- ME.
- Civil.

We can create one partition per department.

## 6.1 Visualisation

```text
               STUDENTS
                   |
         +---------+---------+
         |         |         |
         v         v         v
        CSE       ECE       ME
      PARTITION PARTITION PARTITION
```

## 6.2 Create a List-Partitioned Table

```sql
CREATE TABLE students (
    student_id INTEGER NOT NULL,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    admission_year INTEGER NOT NULL
)
PARTITION BY LIST (department);
```

## 6.3 Create Partitions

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
CREATE TABLE students_me
PARTITION OF students
FOR VALUES IN ('ME');
```

## 6.4 Insert Data

```sql
INSERT INTO students
VALUES
    (1, 'Aman', 'CSE', 2025),
    (2, 'Riya', 'ECE', 2025),
    (3, 'Arjun', 'ME', 2026);
```

PostgreSQL routes each row according to the department.

## 6.5 Query a Particular Category

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

PostgreSQL can prune partitions that cannot contain CSE records.

### When Is LIST Partitioning Useful?

- Regional categories.
- Department categories.
- Product categories.
- Tenant groups.
- Status-based datasets, where the number of categories is manageable.

Do not create hundreds or thousands of partitions just because categories exist.

Partition design must consider planning overhead and maintenance complexity.

---

# 🎲 7. HASH Partitioning — Distributing Data Using a Hash

Now imagine you have millions of users.

You want to distribute them across four partitions.

But there is no natural date range or small set of categories.

HASH partitioning can help.

PostgreSQL applies a hash function to the partition key and maps the result to a partition.

## 7.1 Visualisation

```text
                 USERS TABLE
                      |
                      v
                 HASH FUNCTION
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
      PARTITION 0 PARTITION 1 PARTITION 2
          |
          v
      PARTITION 3
```

This is conceptual: the actual routing is determined by PostgreSQL's hash partitioning implementation and partition modulus/remainder definitions.

## 7.2 Create a Hash-Partitioned Table

```sql
CREATE TABLE users (
    user_id BIGINT NOT NULL,
    username TEXT NOT NULL,
    email TEXT NOT NULL
)
PARTITION BY HASH (user_id);
```

## 7.3 Create Four Partitions

```sql
CREATE TABLE users_p0
PARTITION OF users
FOR VALUES WITH (MODULUS 4, REMAINDER 0);
```

```sql
CREATE TABLE users_p1
PARTITION OF users
FOR VALUES WITH (MODULUS 4, REMAINDER 1);
```

```sql
CREATE TABLE users_p2
PARTITION OF users
FOR VALUES WITH (MODULUS 4, REMAINDER 2);
```

```sql
CREATE TABLE users_p3
PARTITION OF users
FOR VALUES WITH (MODULUS 4, REMAINDER 3);
```

## 7.4 Insert Data

```sql
INSERT INTO users
VALUES
    (101, 'Aman', 'aman@example.com'),
    (102, 'Riya', 'riya@example.com'),
    (103, 'Arjun', 'arjun@example.com');
```

PostgreSQL chooses the appropriate partition automatically.

## 7.5 Query by Partition Key

```sql
SELECT *
FROM users
WHERE user_id = 101;
```

Because the query specifies the partition key, PostgreSQL can determine the relevant partition.

### Important

HASH partitioning does not mean that every partition receives exactly the same number of rows.

Hash distribution aims to distribute values across partitions, but actual distribution depends on the data and hash values.

---

# ⚖️ 8. RANGE vs LIST vs HASH

Let's compare the three strategies.

| Feature | RANGE | LIST | HASH |
|---|---|---|---|
| Partition basis | Value ranges | Explicit values | Hash of partition key |
| Example | Dates, numeric ranges | Departments, regions | User IDs |
| Best suited for | Time-series and ordered data | Category-based data | Distribution without natural ranges |
| Easy historical removal | Yes, especially with time ranges | Depends on category design | Usually less natural |
| Partition pruning | Possible | Possible | Possible |
| Boundary management | Requires range definitions | Requires category definitions | Requires modulus/remainder definitions |

### How to Choose?

Ask yourself:

**Question 1:** Does the data have natural ranges?

Choose RANGE.

**Question 2:** Does the data belong to a small number of categories?

Choose LIST.

**Question 3:** Do you want to distribute records using a key without meaningful range categories?

Consider HASH.

Never choose a strategy simply because it sounds advanced.

Choose based on the workload.

---

# 🔪 9. Partition Pruning — The Real Performance Benefit

Partitioning is useful only when the database can take advantage of the partition boundaries.

One of its most important optimisations is partition pruning.

Partition pruning means eliminating partitions that cannot contain rows satisfying the query condition.

## 9.1 Example

Suppose we have:

```text
ORDERS
  |
  +-- orders_2024
  |
  +-- orders_2025
  |
  +-- orders_2026
  |
  +-- orders_2027
```

Now execute:

```sql
SELECT *
FROM orders
WHERE order_date >= DATE '2026-01-01'
  AND order_date < DATE '2027-01-01';
```

Only the 2026 partition is relevant.

Conceptually:

```text
              QUERY: 2026 ORDERS
                      |
                      v
                PARTITION PRUNING
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        2024        2025        2026
       REMOVED     REMOVED      SCANNED
```

This can reduce the amount of data PostgreSQL needs to examine.

## 9.2 Partition Pruning Is Not the Same as Indexing

Partition pruning eliminates entire partitions.

An index scan locates matching rows within a relation.

They can work together.

For example:

```text
                 QUERY
                   |
                   v
            PARTITION PRUNING
                   |
                   v
             RELEVANT PARTITION
                   |
                   v
                INDEX SCAN
                   |
                   v
              MATCHING ROWS
```

## 9.3 Inspect Partition Pruning

Use:

```sql
EXPLAIN
SELECT *
FROM orders
WHERE order_date >= DATE '2026-01-01'
  AND order_date < DATE '2027-01-01';
```

Look for the relevant child partition scan nodes.

Depending on the plan and execution-time pruning, you may see details such as:

- Append.
- Bitmap Heap Scan.
- Index Scan.
- Seq Scan.
- Subplans Removed.

Do not expect one fixed plan.

The planner chooses based on statistics, costs and query structure.

---

# 🧠 10. Static and Dynamic Partition Pruning

Partition pruning can occur at different stages.

## 10.1 Planning-Time Pruning

The planner knows the relevant partition boundaries and query values during planning.

Example:

```sql
SELECT *
FROM orders
WHERE order_date = DATE '2026-05-01';
```

PostgreSQL can identify the relevant range partition.

## 10.2 Execution-Time Pruning

Sometimes the value becomes known only during execution.

For example, a parameterised query may receive its value when the statement executes.

PostgreSQL can perform partition pruning at execution time in supported situations.

### Important

Partition pruning is not guaranteed for every query.

Its effectiveness depends on:

- Partition key.
- Query predicates.
- Expression forms.
- Parameter values.
- Partitioning strategy.
- Planner capabilities.

Use EXPLAIN and EXPLAIN ANALYZE to verify actual behaviour.

---

# 🏗️ 11. Multi-Level Partitioning — Partition Inside a Partition

What if a company has millions of orders per year and wants to organise them by year and region?

We can use subpartitioning.

Imagine:

```text
                  ORDERS
               RANGE: YEAR
                    |
          +---------+---------+
          |                   |
          v                   v
       2025 PARTITION      2026 PARTITION
          |                   |
       LIST: REGION         LIST: REGION
          |                   |
      +---+---+           +---+---+
      |       |           |       |
      v       v           v       v
     NORTH  SOUTH        NORTH  SOUTH
```

This is multi-level partitioning.

## 11.1 Create a Multi-Level Parent

```sql
CREATE TABLE regional_orders (
    order_id BIGINT NOT NULL,
    order_date DATE NOT NULL,
    region TEXT NOT NULL,
    amount NUMERIC(12,2) NOT NULL
)
PARTITION BY RANGE (order_date);
```

Create the 2026 yearly partition, itself partitioned by region:

```sql
CREATE TABLE regional_orders_2026
PARTITION OF regional_orders
FOR VALUES FROM ('2026-01-01')
TO ('2027-01-01')
PARTITION BY LIST (region);
```

Create regional child partitions:

```sql
CREATE TABLE regional_orders_2026_north
PARTITION OF regional_orders_2026
FOR VALUES IN ('NORTH');
```

```sql
CREATE TABLE regional_orders_2026_south
PARTITION OF regional_orders_2026
FOR VALUES IN ('SOUTH');
```

Now PostgreSQL routes data through two partitioning levels.

### Important Design Warning

More partition levels do not automatically mean better performance.

A very deep partition hierarchy can increase:

- Planning complexity.
- Maintenance effort.
- Operational overhead.
- Number of relations.

Use multi-level partitioning only when the workload justifies it.

---

# 🧱 12. Default Partition — Handling Unexpected Values

Suppose your LIST partitioned students table contains:

- CSE.
- ECE.
- ME.

What happens when a student belongs to Civil Engineering?

No partition accepts the row.

You can create a DEFAULT partition.

Example:

```sql
CREATE TABLE students_other
PARTITION OF students
DEFAULT;
```

Now departments not matched by existing LIST partitions can be stored there.

### Visualisation

```text
                 STUDENTS
                     |
        +------------+------------+
        |            |            |
        v            v            v
       CSE          ECE           ME
        |
        +-------------------------+
                                  |
                                  v
                           DEFAULT PARTITION
```

### Important

A default partition is not automatically a good permanent storage location for all unexpected values.

It can accumulate data and complicate later partition creation.

When adding a new partition, PostgreSQL may need to verify that the default partition does not contain rows belonging to the new partition's range or list.

Plan default-partition management carefully.

---

# 🔐 13. Constraints and Unique Keys in Partitioned Tables

This is one of the most important engineering limitations to understand.

Suppose we create:

```sql
CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    order_date DATE NOT NULL
)
PARTITION BY RANGE (order_date);
```

PostgreSQL generally requires a partitioned table's PRIMARY KEY or UNIQUE constraint to include all partition-key columns.

Why?

Because individual partitions have their own physical indexes.

A uniqueness check restricted to one partition would not necessarily detect a duplicate value stored in another partition.

For example:

```text
PARTITION 2025
order_id = 100

PARTITION 2026
order_id = 100
```

If the unique key does not include the partition key, enforcing global uniqueness across all partitions becomes more complicated.

A typical design is:

```sql
CREATE TABLE orders (
    order_id BIGINT NOT NULL,
    order_date DATE NOT NULL,
    customer_id BIGINT NOT NULL,
    PRIMARY KEY (order_id, order_date)
)
PARTITION BY RANGE (order_date);
```

The primary key includes the partition key.

### Important Application Consequence

If your application requires `order_id` to be globally unique independently of `order_date`, you need a suitable design.

Possible approaches include:

- Globally unique identifiers.
- A separate identity registry table with a unique constraint.
- A suitable non-partitioned key-management structure.
- A different partitioning key/design.

Do not assume a partitioned table automatically provides arbitrary global uniqueness.

---

# 📇 14. Indexes on Partitioned Tables

Partitioned tables support indexes.

When you create an index on the partitioned parent table, PostgreSQL creates corresponding partition indexes on its partitions.

Example:

```sql
CREATE INDEX idx_orders_customer
ON orders (customer_id);
```

This creates a partitioned index structure with matching indexes on the existing partitions.

New partitions created through normal declarative partition attachment or creation can have corresponding index structures maintained.

## 14.1 Why Indexes Still Matter

Partition pruning can identify the correct partition.

But the selected partition may itself contain millions of rows.

An index can then help locate the required records.

Example:

```sql
SELECT *
FROM orders
WHERE order_date >= DATE '2026-01-01'
  AND order_date < DATE '2027-01-01'
  AND customer_id = 101;
```

PostgreSQL can:

1. Prune irrelevant partitions.
2. Use an appropriate index in the relevant partition.
3. Retrieve matching records.

## 14.2 Inspect Indexes

```sql
SELECT
    schemaname,
    tablename,
    indexname
FROM pg_indexes
WHERE tablename LIKE 'orders%';
```

This helps inspect indexes associated with the partition tables.

---

# 🧹 15. Partition Maintenance — Adding and Removing Data Safely

Partitioning introduces a maintenance responsibility.

For example, a system that creates monthly partitions must ensure future partitions exist before incoming data arrives.

## 15.1 Add a New Partition

```sql
CREATE TABLE orders_2028
PARTITION OF orders
FOR VALUES FROM ('2028-01-01')
TO ('2029-01-01');
```

## 15.2 Remove an Old Partition

```sql
DROP TABLE orders_2024;
```

When a partition is dropped, its data is removed as well.

For a partition attached to a parent, PostgreSQL updates the partition hierarchy accordingly.

## 15.3 Detach a Partition

You can detach a partition from its parent.

```sql
ALTER TABLE orders
DETACH PARTITION orders_2025;
```

This removes the partition relationship.

The detached table remains available as a normal table.

For concurrent detachment:

```sql
ALTER TABLE orders
DETACH PARTITION orders_2025 CONCURRENTLY;
```

Concurrent detachment has additional restrictions and cannot be used in a transaction block.

It may also require a later finalisation step in specific circumstances.

Check the PostgreSQL version documentation before using operational DDL in production.

## 15.4 Why Detach Before Drop?

Suppose historical data must be archived.

A safer workflow may be:

```text
       OLD PARTITION
             |
             v
          DETACH
             |
             v
      INDEPENDENT TABLE
             |
        +----+----+
        |         |
        v         v
      ARCHIVE   DROP LATER
```

You can detach the partition, export or archive the data, verify the archive, and then decide whether to delete the old table.

This is useful for data-retention workflows.

---

# 🚀 16. Partition Pruning vs Data Archiving

These are different ideas.

Partition pruning improves query efficiency by skipping irrelevant partitions.

Archiving moves or preserves old data outside the active operational dataset.

For example:

```text
                 ORDERS
                    |
       +------------+------------+
       |            |            |
       v            v            v
     2024          2025          2026
       |            |            |
       v            v            v
    ARCHIVE       ACTIVE        ACTIVE
```

A system might detach the 2024 partition and move it into an archive database or storage system.

But merely creating a partition does not automatically archive it.

Partitioning is an organisation mechanism.

Archiving is a separate operational process.

---

# 🏢 17. Real Industry Case Study — High-Volume Event Platform

Imagine DHritii Companion OS collects application events.

Examples:

- User login.
- Lesson opened.
- Quiz completed.
- Code execution started.
- Notification delivered.
- Agent task completed.

Millions of events may accumulate over time.

An event table could look like:

```sql
CREATE TABLE application_events (
    event_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    event_type TEXT NOT NULL,
    event_time TIMESTAMPTZ NOT NULL,
    payload JSONB NOT NULL DEFAULT '{}'::JSONB
)
PARTITION BY RANGE (event_time);
```

Why RANGE partitioning?

Because event_time is naturally ordered.

We can create monthly partitions.

```sql
CREATE TABLE application_events_2026_12
PARTITION OF application_events
FOR VALUES FROM ('2026-12-01 00:00:00+00')
TO ('2027-01-01 00:00:00+00');
```

Create an index:

```sql
CREATE INDEX idx_events_user_time
ON application_events (user_id, event_time);
```

Search one user's events:

```sql
SELECT *
FROM application_events
WHERE user_id = 101
  AND event_time >= TIMESTAMPTZ '2026-12-01 00:00:00+00'
  AND event_time < TIMESTAMPTZ '2027-01-01 00:00:00+00';
```

The query can benefit from:

- Partition pruning using event_time.
- Index access using user_id and event_time.
- Reduced scanning of historical partitions.

### Production Considerations

A real event platform must also consider:

- Partition creation automation.
- Late-arriving events.
- Data retention.
- Backups.
- Replication.
- Index maintenance.
- Vacuum and autovacuum.
- Partition count.
- Monitoring.
- Schema evolution.

Partitioning alone does not solve these operational problems.

---

# 🧪 18. Complete Practical Laboratory — Monthly Event Store

Let's build a small partitioned event database.

## Step 1 — Create the Parent Table

```sql
CREATE TABLE events (
    event_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    event_time DATE NOT NULL,
    event_type TEXT NOT NULL,
    event_data JSONB DEFAULT '{}'::JSONB
)
PARTITION BY RANGE (event_time);
```

## Step 2 — Create Monthly Partitions

```sql
CREATE TABLE events_january
PARTITION OF events
FOR VALUES FROM ('2026-01-01')
TO ('2026-02-01');
```

```sql
CREATE TABLE events_february
PARTITION OF events
FOR VALUES FROM ('2026-02-01')
TO ('2026-03-01');
```

```sql
CREATE TABLE events_march
PARTITION OF events
FOR VALUES FROM ('2026-03-01')
TO ('2026-04-01');
```

## Step 3 — Insert Events

```sql
INSERT INTO events
VALUES
    (
        1,
        101,
        '2026-01-05',
        'LOGIN',
        '{"device":"desktop"}'
    ),
    (
        2,
        102,
        '2026-02-10',
        'LESSON_COMPLETED',
        '{"lesson_id":25}'
    ),
    (
        3,
        101,
        '2026-03-15',
        'QUIZ_COMPLETED',
        '{"score":90}'
    );
```

## Step 4 — Query January Events

```sql
SELECT *
FROM events
WHERE event_time >= DATE '2026-01-01'
  AND event_time < DATE '2026-02-01';
```

## Step 5 — Inspect the Plan

```sql
EXPLAIN
SELECT *
FROM events
WHERE event_time >= DATE '2026-01-01'
  AND event_time < DATE '2026-02-01';
```

## Step 6 — Create an Index

```sql
CREATE INDEX idx_events_user
ON events (user_id);
```

## Step 7 — Query a Specific User

```sql
SELECT *
FROM events
WHERE event_time >= DATE '2026-01-01'
  AND event_time < DATE '2026-04-01'
  AND user_id = 101;
```

## Step 8 — Inspect the Partition Structure

```sql
SELECT
    parent.relname AS parent_table,
    child.relname AS partition_table
FROM pg_inherits
JOIN pg_class parent
    ON pg_inherits.inhparent = parent.oid
JOIN pg_class child
    ON pg_inherits.inhrelid = child.oid
WHERE parent.relname = 'events';
```

This inspects inheritance relationships used by PostgreSQL partitioning.

---

# 🧯 19. Common Partitioning Mistakes

| Mistake | Why it matters | Better approach |
|---|---|---|
| Creating too many partitions | Planning and maintenance overhead increases | Choose a sensible partition granularity |
| Choosing the wrong partition key | Queries may not benefit from pruning | Analyse common filtering patterns |
| Forgetting future partitions | Inserts can fail | Automate partition creation |
| Assuming partitioning replaces indexes | Relevant partitions may still be large | Use suitable local indexes |
| Assuming partitioning guarantees faster queries | Small tables may not benefit | Benchmark actual workloads |
| Ignoring global uniqueness | Duplicate identifiers can exist across partitions unless properly constrained | Design keys carefully |
| Creating huge default partitions | New partition creation can become difficult | Monitor and manage default data |
| Using deep partition hierarchies unnecessarily | Increases operational complexity | Keep the hierarchy simple |
| Ignoring late-arriving data | Historical inserts may target missing partitions | Plan backfill and default-partition handling |
| Dropping partitions without verification | Historical records may be permanently lost | Archive and validate before removal |

---

# 🔍 20. Performance Engineering — When Does Partitioning Help?

Partitioning is not a magic performance button.

It is useful when the workload aligns with the partitioning strategy.

## Good Candidates

- Very large event tables.
- Time-series datasets.
- Historical transaction tables.
- Large logs.
- Data-retention workloads.
- Tables frequently queried by a partition key.

## Weak Candidates

- Small tables.
- Tables with no useful partition key.
- Tables where most queries access all partitions.
- Tables that require arbitrary global uniqueness not supported by the chosen key design.
- Workloads where partition-management complexity exceeds the benefit.

## A Simple Decision Framework

```text
            IS THE TABLE LARGE?
                    |
             +------+------+
             |             |
            NO            YES
             |             |
             v             v
       NORMAL TABLE    QUERY PATTERNS?
                           |
                   +-------+-------+
                   |       |       |
                   v       v       v
                 RANGE   LIST    HASH
                   |       |       |
                   +-------+-------+
                           |
                           v
                    BENCHMARK
                           |
                           v
                   JUSTIFIED DESIGN?
```

Before partitioning, understand:

1. Table size.
2. Query patterns.
3. Partition-key selectivity.
4. Retention requirements.
5. Insert patterns.
6. Update and delete patterns.
7. Index requirements.
8. Operational complexity.

---

# 🎓 21. AKTU Examination Preparation

## Important Definitions

**1. Table Partitioning**

Table partitioning is the process of dividing a large logical table into smaller physical tables called partitions.

**2. Partitioned Table**

A logical parent table that defines a partitioning strategy and manages child partitions.

**3. Partition Key**

The column or expression used to determine the partition in which a row is stored.

**4. Range Partitioning**

A partitioning method in which records are divided according to specified ranges of values.

**5. List Partitioning**

A partitioning method in which records are divided according to explicitly listed values.

**6. Hash Partitioning**

A partitioning method in which records are distributed according to a hash of the partition key.

**7. Partition Pruning**

An optimisation that skips partitions that cannot contain rows satisfying the query conditions.

**8. Default Partition**

A partition that stores rows not matched by other explicitly defined partitions.

**9. Subpartitioning**

The process of partitioning an existing partition to create a multi-level partition hierarchy.

## Important Questions

1. Define table partitioning and explain its advantages.
2. Differentiate partitioning and indexing.
3. Explain RANGE partitioning with SQL syntax.
4. Explain LIST partitioning with an example.
5. Explain HASH partitioning with an example.
6. Differentiate RANGE, LIST and HASH partitioning.
7. What is partition pruning?
8. Explain static and execution-time partition pruning.
9. What is a partition key?
10. Explain default partitions.
11. Explain multi-level partitioning.
12. Explain indexes on partitioned tables.
13. Explain unique constraints on partitioned tables.
14. Explain partition maintenance.
15. Differentiate DROP PARTITION and DETACH PARTITION workflows.
16. Explain the use of partitioning in event-management systems.

---

# 🧠 22. GATE-Style Conceptual Questions

### Question 1

Which partitioning strategy is most suitable for dividing orders by year?

**Answer:** RANGE partitioning.

### Question 2

Which strategy divides records using explicitly listed categories?

**Answer:** LIST partitioning.

### Question 3

Which strategy distributes rows based on a hash of the partition key?

**Answer:** HASH partitioning.

### Question 4

What is partition pruning?

**Answer:** Eliminating partitions that cannot contain rows matching a query.

### Question 5

Does partitioning automatically create an index on every partition key?

**Answer:** No.

### Question 6

Can a partitioned table also have indexes?

**Answer:** Yes.

### Question 7

What happens if an inserted row does not match any existing partition and there is no default partition?

**Answer:** PostgreSQL raises an error.

### Question 8

Are RANGE partition boundaries inclusive at both ends?

**Answer:** No. The lower boundary is inclusive and the upper boundary is exclusive.

### Question 9

Does HASH partitioning guarantee perfectly equal row counts?

**Answer:** No.

### Question 10

Can a partitioned table have a PRIMARY KEY that excludes its partition key?

**Answer:** PostgreSQL's partitioned-table uniqueness constraints generally require all partition-key columns to be included.

---

# 🏆 23. Independent Engineering Challenges

### Challenge A — Yearly Order Management

Create an orders table partitioned by year.

Insert data across multiple years and inspect partition routing.

### Challenge B — Department Management

Create a student table partitioned by department using LIST partitioning.

### Challenge C — User Distribution

Create a user table with four HASH partitions.

### Challenge D — Partition Pruning

Compare execution plans for queries that filter by the partition key and queries that do not.

### Challenge E — Multi-Level Partitioning

Create a table partitioned by year and then by region.

### Challenge F — Default Partition

Create a default partition and investigate how unexpected categories are handled.

### Challenge G — Historical Archival

Detach an old partition, verify its contents and design an archival workflow.

### Challenge H — Index Integration

Create indexes on a partitioned table and inspect the partition-level indexes.

### Challenge I — Event Store

Build a monthly event database with JSONB event payloads.

### Challenge J — Retention Engineering

Design a policy for retaining recent events while archiving or removing older partitions.

---

# 🏁 24. Mastery Checklist

| Competency | Evidence |
|---|---|
| Partitioning fundamentals | Explain parent and child partitions |
| RANGE | Create date-range partitions |
| LIST | Create category partitions |
| HASH | Create hash partitions |
| Partition keys | Select appropriate keys |
| Partition pruning | Explain and inspect pruning |
| Default partition | Handle unmatched records |
| Multi-level partitioning | Build a hierarchy |
| Partition indexes | Create and inspect indexes |
| Uniqueness | Understand partition-key restrictions |
| Maintenance | Add, detach and remove partitions |
| Performance | Analyse execution plans |
| Architecture | Design an event-partitioning strategy |

**Mastery standard:** You should be able to choose an appropriate partitioning strategy, create and populate partitions, explain partition pruning, integrate indexes and design a safe partition-maintenance workflow.

---

# 🔗 25. Knowledge Bridge — Next Module

We have now learned how PostgreSQL organises large datasets.

But PostgreSQL has another powerful capability.

It can be extended with additional functionality.

Imagine your application needs:

- Additional data types.
- Specialised indexing.
- Cryptographic functions.
- Geographic operations.
- Advanced monitoring.
- Vector similarity search.

Does PostgreSQL need to implement every possible feature in its core engine?

No.

PostgreSQL supports an extension ecosystem.

## Next Module 33 — PostgreSQL Extensions and Ecosystem

Topics:

1. What are PostgreSQL extensions?
2. Extension architecture.
3. CREATE EXTENSION.
4. DROP EXTENSION.
5. Extension dependencies.
6. Extension installation.
7. pgcrypto.
8. uuid-ossp.
9. pg_trgm.
10. PostGIS.
11. pg_stat_statements.
12. hstore.
13. citext.
14. vector extensions.
15. Extension security and compatibility.
16. Building a practical extension-enabled database.

---

# ❤️ Final Engineering Thought

A beginner sees a giant database table and thinks:

"Bas, table bahut badi ho gayi." 😭

A database engineer asks:

- What is the access pattern?
- Can the data be divided by time?
- Are categories stable?
- Would hash distribution help?
- Can partition pruning eliminate unnecessary work?
- How will partitions be maintained?
- What happens when historical data must be archived?

**Remember:** Partitioning is not about making one table look like many tables. It is about organising large datasets around the way applications actually use and maintain them. 🚀
