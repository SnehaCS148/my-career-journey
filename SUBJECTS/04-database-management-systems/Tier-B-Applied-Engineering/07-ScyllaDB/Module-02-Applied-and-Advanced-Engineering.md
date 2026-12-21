# 🦂 ScyllaDB — Module 02
## Applied & Advanced Engineering

> **From database fundamentals to building real-world applications with ScyllaDB.**
>
> 🧠 Understand the engineering decisions.  
> 💻 Write practical CQL.  
> 🐍 Integrate Python applications.  
> 🔬 Investigate database performance.  
> 🏗️ Design production-oriented data models.  
> 🚀 Build an application that uses ScyllaDB properly.

**Difficulty:** Intermediate → Advanced  
**Prerequisite:** ScyllaDB Module 01  
**Primary technologies:** ScyllaDB, CQL, Python, Docker  
**Main objective:** Learn how to design, implement, query, integrate, and optimize ScyllaDB applications.

---

# 🗺️ 0. MODULE ROADMAP

This module contains the following learning areas:

| Chapter | Topic | Main outcome |
|---|---|---|
| 01 | Application-driven data modeling | Convert application requirements into database schemas |
| 02 | Advanced primary-key design | Design partitions, clustering, bucketing, and ordering |
| 03 | CQL query engineering | Write efficient queries and understand query restrictions |
| 04 | CRUD and mutation behavior | Understand inserts, updates, deletes, and upserts |
| 05 | Collections and advanced data types | Work with lists, sets, maps, tuples, and UDTs |
| 06 | Batch operations | Understand atomicity, batching, and performance trade-offs |
| 07 | TTL and expiration | Build temporary-data and retention systems |
| 08 | Counters | Implement appropriate counter-based workloads |
| 09 | Indexing | Understand global indexes, local indexes, and materialized views |
| 10 | Lightweight transactions | Implement conditional operations and concurrency control |
| 11 | Change Data Capture | Capture and process database changes |
| 12 | Application architecture | Design services that communicate with ScyllaDB |
| 13 | Python integration | Implement database operations using Python |
| 14 | Async programming and concurrency | Understand asynchronous application workflows |
| 15 | Advanced drivers | Prepared statements, pooling, paging, routing, retries |
| 16 | Vector search | Understand embeddings and similarity retrieval |
| 17 | Full-text search | Build text-search applications |
| 18 | Application architecture patterns | Build feeds, messaging, sessions, and event storage |
| 19 | Performance engineering | Diagnose slow queries and resource bottlenecks |
| 20 | Storage optimization | Understand compaction, compression, TTL, and tombstones |
| 21 | Benchmarking | Measure throughput, latency, and scalability |
| 22 | Schema evolution | Change database schemas safely |
| 23 | Testing and debugging | Test correctness, failures, and application behavior |
| 24 | Advanced practical project | Build a complete application |
| 25 | Engineering challenges | Solve realistic database problems |
| 26 | Interview preparation | Test advanced understanding |
| 27 | Glossary and completion | Consolidate everything learned |

---

# 🌸 CHAPTER 01 — APPLICATION-DRIVEN DATA MODELING

## 1.1 What does data modeling mean?

Data modeling is the process of deciding how information should be organized and stored in a database.

Imagine building a messaging application.

It must store:

- Users.
- Conversations.
- Messages.
- Participants.
- Message delivery information.
- Read receipts.
- Attachments.
- User activity.

You cannot simply throw all this information into one giant table and hope everything works.

You must decide:

1. What information needs to be stored?
2. How should it be grouped?
3. How will the application retrieve it?
4. How frequently will records be updated?
5. How much data can one partition contain?
6. How will the data be distributed?

These decisions collectively form your data model.

## 1.2 What is an access pattern?

An access pattern describes a specific way an application needs to retrieve or modify data.

Suppose our messaging application needs these operations:

| ID | Access pattern |
|---|---|
| AP-01 | Find a user using their user ID |
| AP-02 | Find conversations belonging to a user |
| AP-03 | Retrieve messages from a conversation |
| AP-04 | Retrieve the latest messages |
| AP-05 | Retrieve messages sent by a particular user |
| AP-06 | Find unread messages for a conversation |
| AP-07 | Retrieve a message using its message ID |

Each requirement represents a different access pattern.

Why do we identify them before creating tables?

Because ScyllaDB is optimized for partition-oriented queries.

A relational database often lets you begin with entities and relationships, then construct many different queries using joins.

ScyllaDB encourages you to identify the queries first and design tables that serve those queries efficiently.

**Golden rule: Design your tables around the queries your application actually performs.**

## 1.3 The difference between entities and access patterns

An entity represents something in your application.

Examples:

- User.
- Message.
- Product.
- Order.
- Device.

An access pattern represents an operation performed on those entities.

For example:

```text
ENTITY:
    User

ACCESS PATTERNS:
    Find user by ID
    Find user by email
    Find users by city
    Find user's recent activity
```

One entity can require multiple access patterns.

Those access patterns may require multiple tables.

## 1.4 Why one table may not be enough

Consider this table:

```sql
CREATE TABLE messaging.messages (
    message_id UUID PRIMARY KEY,
    conversation_id UUID,
    sender_id UUID,
    message_time TIMESTAMP,
    content TEXT
);
```

It looks reasonable.

But consider the queries:

```text
Find messages by conversation.
Find messages by sender.
Find messages by time.
Find latest messages in a conversation.
```

The table's primary key is `message_id`.

That means the partitioning design is centered on individual message IDs.

It does not naturally group messages by conversation.

A query such as:

```sql
SELECT *
FROM messaging.messages
WHERE conversation_id = ...;
```

does not automatically become efficient just because the column exists.

We need a better data model.

## 1.5 Query-specific tables

We can create separate tables for separate access patterns.

```text
MESSAGES BY CONVERSATION
        |
        +-- Partition: conversation_id

MESSAGES BY SENDER
        |
        +-- Partition: sender_id

MESSAGE BY ID
        |
        +-- Partition: message_id
```

Each table has a specific responsibility.

This technique is called **denormalization**.

## 1.6 What is denormalization?

Denormalization means storing overlapping or duplicated information to make required queries efficient.

Example:

`messages_by_conversation`

| conversation_id | message_time | message_id | sender_id | content |
|---|---|---|---|---|
| 100 | 10:00 | M1 | U1 | Hello |
| 100 | 10:05 | M2 | U2 | Hi |

`messages_by_sender`

| sender_id | message_time | message_id | conversation_id | content |
|---|---|---|---|---|
| U1 | 10:00 | M1 | 100 | Hello |
| U2 | 10:05 | M2 | 100 | Hi |

The message is represented in two different tables.

Why?

Because each table supports a different query.

### Advantages

- Efficient access patterns.
- Less need for expensive filtering.
- Predictable query behavior.
- Reduced application-side processing.

### Disadvantages

- More storage consumption.
- Multiple writes for one logical operation.
- More complicated update handling.
- Possibility of inconsistent copies.

## 1.7 What is write amplification at the application level?

Suppose one message must be written into three tables.

```text
NEW MESSAGE
     |
     +----> messages_by_conversation
     |
     +----> messages_by_sender
     |
     +----> messages_by_id
```

One logical application operation creates three database mutations.

This is application-level write amplification.

It is not exactly the same thing as storage-engine write amplification, which describes additional physical writes caused by storage operations such as compaction.

Both matter when estimating performance.

## 1.8 The denormalization consistency problem

Imagine:

1. The application writes the message to `messages_by_conversation`.
2. The write succeeds.
3. The application crashes before writing `messages_by_sender`.

Now the tables disagree.

```text
messages_by_conversation:
    Message M1 exists

messages_by_sender:
    Message M1 missing
```

This is a consistency problem created by maintaining duplicated representations.

Possible solutions include:

- Carefully designed batch operations when their scope and semantics fit.
- Idempotent retryable writes.
- CDC-driven projections.
- Reconciliation jobs.
- Application-level outbox patterns.

We will understand these mechanisms later.

## 1.9 What is an outbox pattern?

The outbox pattern is an application architecture technique used to reliably publish changes to downstream systems.

Imagine an application updates an order and must also notify a message broker.

Two separate operations can fail independently:

```text
Database update succeeds.
Message publishing fails.
```

The outbox pattern stores the business update and an event record in the same supported atomic database operation.

A background publisher later reads the event record and publishes it.

In ScyllaDB, the exact implementation must respect its transaction and batch constraints. Do not assume arbitrary multi-partition writes can be made into a relational-style global transaction.

The important idea is:

**Store the intention to publish alongside the application change, then publish it reliably.**

---

# 🧱 CHAPTER 02 — ADVANCED PRIMARY-KEY DESIGN

Module 01 introduced primary keys. Now let's learn how to design them intelligently.

## 2.1 Primary-key structure

A ScyllaDB primary key contains:

1. Partition key.
2. Optional clustering columns.

Example:

```sql
PRIMARY KEY (
    conversation_id,
    message_time,
    message_id
)
```

Here:

- `conversation_id` = partition key.
- `message_time` = first clustering column.
- `message_id` = second clustering column.

All rows with the same conversation ID belong to the same partition.

Rows inside the partition are ordered using the clustering columns.

## 2.2 Composite partition keys

A composite partition key uses multiple columns to identify a partition.

Example:

```sql
PRIMARY KEY (
    (user_id, activity_date),
    event_time,
    event_id
)
```

Partition key:

```text
(user_id, activity_date)
```

Clustering columns:

```text
event_time, event_id
```

This creates partitions based on both the user and the date.

Example:

```text
(user_id = 101, activity_date = 2026-12-21)
(user_id = 101, activity_date = 2026-12-22)
(user_id = 102, activity_date = 2026-12-21)
```

These are three separate partitions.

## 2.3 What is bucketing?

Bucketing means dividing a large logical collection of records into smaller groups using an additional partition-key component.

Example:

Instead of storing all events for a user in one partition:

```text
user_id = 101
    |
    +-- Millions of events
```

We use daily buckets:

```text
user_id = 101
    |
    +-- 21 December
    |      +-- Events
    |
    +-- 22 December
    |      +-- Events
    |
    +-- 23 December
           +-- Events
```

A bucket can be:

- Daily.
- Hourly.
- Monthly.
- Based on a numeric range.
- Based on a sequence number.

### How do you choose the bucket size?

Estimate:

- Events generated per second.
- Average record size.
- Expected retention.
- Query time ranges.
- Partition size limits.
- Number of concurrent requests.

For example, if one device generates 100 events per second, a daily partition may become too large.

A smaller time bucket might be appropriate.

Do not choose a bucket size because it looks neat in a diagram. Choose it using workload measurements.

## 2.4 What is a time-series workload?

A time-series workload stores information associated with time.

Examples:

- Temperature readings.
- Application metrics.
- Sensor events.
- Financial market observations.
- Server logs.

Typical access patterns include:

```text
Get readings for device A today.
Get readings between 10 AM and 11 AM.
Get the latest 100 readings.
```

A suitable model could be:

```sql
CREATE TABLE telemetry.readings_by_device_day (
    device_id UUID,
    reading_date DATE,
    reading_time TIMESTAMP,
    event_id UUID,
    temperature DOUBLE,
    humidity DOUBLE,
    PRIMARY KEY (
        (device_id, reading_date),
        reading_time,
        event_id
    )
) WITH CLUSTERING ORDER BY (
    reading_time DESC,
    event_id ASC
);
```

Explanation:

- Device ID identifies the device.
- Reading date divides data into daily partitions.
- Reading time orders readings.
- Event ID distinguishes readings with identical timestamps.

## 2.5 What is a clustering order?

Clustering order determines how rows are sorted inside a partition.

Example:

```sql
WITH CLUSTERING ORDER BY (
    reading_time DESC
);
```

`DESC` means descending.

Newest timestamps appear first.

This is useful for retrieving recent readings.

If the application primarily reads the oldest records first, ascending order may be more appropriate.

## 2.6 Composite clustering keys

You can use more than one clustering column.

Example:

```sql
PRIMARY KEY (
    (conversation_id),
    message_date,
    message_time,
    message_id
)
```

Ordering happens according to the clustering-key sequence.

This allows the application to use a structured hierarchy:

```text
Conversation
    |
    +-- Date
          |
          +-- Time
                |
                +-- Message ID
```

## 2.7 What is a static column?

A static column stores a value shared by rows in the same partition.

Example:

```sql
CREATE TABLE messaging.conversation_messages (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    conversation_title TEXT STATIC,
    content TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time,
        message_id
    )
);
```

Here, `conversation_title` is static.

All rows in the same conversation partition share the static value.

This is useful when the value belongs to the partition rather than to each individual message.

Be careful: updating a static column changes the shared partition-level value.

## 2.8 What is a compound primary key?

A compound primary key is a primary key containing multiple components.

For example:

```sql
PRIMARY KEY (
    (department_id, semester),
    student_id
)
```

It has:

- Composite partition key: department ID and semester.
- Clustering key: student ID.

Do not confuse:

- Composite partition key: multiple partition-key columns.
- Composite primary key: a primary key with multiple components.

## 2.9 Avoiding hot partitions

A hot partition receives disproportionately high traffic.

Suppose all global notifications are stored using:

```text
partition_key = "GLOBAL"
```

Every write targets the same logical partition.

This may create a bottleneck.

A better design might distribute notifications by recipient:

```text
partition_key = user_id
```

But even that can produce a hot partition if one user receives millions of events.

Possible approaches:

- Time-based bucketing.
- Sequence-based bucketing.
- Hash-based distribution.
- Splitting high-volume entities.
- Separating workloads.

The correct solution depends on query requirements.

## 2.10 Partition-size estimation

Suppose a device generates:

- 20 readings per second.
- Each logical row averages 200 bytes.
- One daily partition.

Approximate rows per day:

```text
20 × 60 × 60 × 24

= 1,728,000 rows
```

Approximate raw row payload:

```text
1,728,000 × 200 bytes

= 345,600,000 bytes

≈ 345.6 MB
```

This is only a rough estimate.

Actual storage depends on:

- Primary-key encoding.
- Cell metadata.
- Timestamps.
- Tombstones.
- SSTable structures.
- Compression.
- Indexes.
- Additional columns.

The lesson is to estimate partitions before deploying the schema.

---

# 💻 CHAPTER 03 — CQL QUERY ENGINEERING

Now we will move beyond basic INSERT and SELECT statements.

## 3.1 Why query design matters

A query can be syntactically valid but operationally expensive.

For example:

```sql
SELECT *
FROM telemetry.readings_by_device_day;
```

This requests every row.

If the table contains billions of records, this is not a sensible application query.

A good query should retrieve only the information the application needs.

## 3.2 Partition-key queries

A partition-key query targets a specific partition.

Example:

```sql
SELECT *
FROM telemetry.readings_by_device_day
WHERE device_id = ?
AND reading_date = ?;
```

Both partition-key components are supplied.

The database can identify the target partition.

## 3.3 Clustering-range queries

A clustering-range query retrieves a subset of rows within a partition.

Example:

```sql
SELECT *
FROM telemetry.readings_by_device_day
WHERE device_id = ?
AND reading_date = ?
AND reading_time >= ?
AND reading_time < ?;
```

This retrieves readings within a time range.

The partition key identifies the partition, while the clustering condition identifies the required portion of it.

## 3.4 What is the IN operator?

The `IN` operator allows multiple values to be specified for supported query conditions.

Example:

```sql
SELECT *
FROM messaging.conversations_by_user
WHERE user_id = ?
AND conversation_id IN (?, ?, ?);
```

It is useful for a limited number of known values.

However, large `IN` queries can increase coordination and resource usage.

Do not use `IN` as a substitute for a proper data model.

## 3.5 What is LIMIT?

`LIMIT` restricts how many rows a query returns.

Example:

```sql
SELECT *
FROM messaging.messages_by_conversation
WHERE conversation_id = ?
LIMIT 50;
```

This requests at most 50 rows.

It does not mean that every operation required to produce those rows has zero cost.

The database still needs to locate and process the relevant data.

## 3.6 What is ALLOW FILTERING?

ScyllaDB restricts queries that cannot be served efficiently by the table's primary-key structure or a suitable index.

`ALLOW FILTERING` permits certain otherwise-rejected queries to perform filtering operations.

Example:

```sql
SELECT *
FROM college.students
WHERE city = 'Varanasi'
ALLOW FILTERING;
```

If `city` is not supported by an appropriate index or primary-key access path, the query may need to examine a large amount of data.

### Why is ALLOW FILTERING dangerous?

Imagine a table with 100 million rows.

The application wants 10 records.

The database may have to examine far more records than it returns.

This is expensive.

**ALLOW FILTERING is not a performance optimization. It is permission to execute certain filtering queries that may be costly.**

Use it only when you understand the data size and query cost.

## 3.7 What is SELECT DISTINCT?

`DISTINCT` retrieves distinct partition-key values in supported query forms.

Example:

```sql
SELECT DISTINCT user_id
FROM messaging.conversations_by_user;
```

It should not be treated as a general-purpose analytics engine for arbitrary large datasets.

## 3.8 What is token-based querying?

ScyllaDB supports token-related query capabilities for working with partition token ranges.

A token is the numerical representation used in partition distribution.

Example:

```sql
SELECT *
FROM college.students
WHERE token(student_id) > token(?);
```

Token-range queries can be useful for specialized tasks such as controlled data traversal.

However, they are not a substitute for normal application access patterns.

The partitioner, token type, and supported query form must match the schema.

## 3.9 What is pagination?

Pagination means retrieving a large result set in smaller portions.

Imagine retrieving 1 million records.

Returning all 1 million at once would consume excessive memory and network resources.

Instead:

```text
Page 1 -> 1,000 rows
Page 2 -> 1,000 rows
Page 3 -> 1,000 rows
...
```

CQL drivers support paging.

The driver maintains paging state and requests additional pages as needed.

Important distinction:

**Paging is not the same as SQL OFFSET pagination.**

It uses a continuation state to continue retrieving a result set.

### Python paging example

```python
statement = session.prepare("""
    SELECT *
    FROM messaging.messages_by_conversation
    WHERE conversation_id = ?
""")

statement.fetch_size = 100

result = session.execute(
    statement,
    (conversation_id,)
)

for row in result:
    print(row)
```

The driver fetches result pages according to the configured fetch size.

The application can also access paging state when it needs to expose pagination through an API.

Do not assume paging state is permanently valid or suitable for storing indefinitely. Its use is tied to the driver's query and execution context.

## 3.10 What is filtering at the application level?

Sometimes an application retrieves a bounded result set and filters it in Python.

Example:

```python
matching = [
    row
    for row in rows
    if row.status == "ACTIVE"
]
```

This can be reasonable when the result set is small and bounded.

It becomes dangerous when the application retrieves millions of rows just to find a few matching records.

The database and application should each do the work they are suited for.

---

# ✍️ CHAPTER 04 — CRUD AND MUTATION ENGINEERING

CRUD stands for:

- Create.
- Read.
- Update.
- Delete.

Let's examine how these operations behave in ScyllaDB.

## 4.1 INSERT and upsert

Example:

```sql
INSERT INTO college.students (
    student_id,
    name,
    semester
)
VALUES (?, ?, ?);
```

An INSERT in ScyllaDB generally behaves as an upsert.

An upsert means:

- Create the row if it does not exist.
- Update the specified columns if the row already exists.

Example:

Initial data:

```text
student_id = 101
name = Aman
semester = 3
```

Execute:

```sql
INSERT INTO college.students (
    student_id,
    name
)
VALUES (
    101,
    'Aman Singh'
);
```

The specified name is updated.

The omitted semester column is not automatically reset by this INSERT.

## 4.2 UPDATE

Example:

```sql
UPDATE college.students
SET semester = 4
WHERE student_id = ?;
```

An UPDATE can create a row if the specified primary key does not already exist.

This is another important difference from many relational-database assumptions.

The database applies the specified column mutation to the identified row.

## 4.3 Partial updates

You can update only selected columns.

```sql
UPDATE college.students
SET city = 'Lucknow'
WHERE student_id = ?;
```

Other columns remain unchanged.

This is useful when the application modifies one attribute without rewriting the complete record.

## 4.4 DELETE a column

You can delete an individual column value.

```sql
DELETE city
FROM college.students
WHERE student_id = ?;
```

This is different from deleting the complete row.

## 4.5 DELETE a row

```sql
DELETE FROM college.students
WHERE student_id = ?;
```

This deletes the row identified by the primary key.

Internally, deletion is represented through tombstone-related mechanisms.

The physical storage cleanup happens later.

## 4.6 Idempotency

An operation is idempotent if repeating it produces the same final result as performing it once, under the defined conditions.

Example:

```sql
UPDATE college.students
SET semester = 4
WHERE student_id = ?;
```

Repeating the same assignment generally leaves the same final semester value.

Now consider a counter increment:

```text
likes = likes + 1
```

Repeating this operation changes the value again.

It is not idempotent.

### Why does this matter?

Suppose a network request times out.

The client does not know whether the database processed it.

If the client retries:

- An idempotent operation may safely be repeated under the relevant conditions.
- A non-idempotent operation may produce duplicate effects.

This is why retry policies must understand operation semantics.

## 4.7 Timestamps and conflict resolution

Distributed databases need to reconcile concurrent updates.

ScyllaDB uses mutation timestamps as part of its conflict-resolution behavior.

For example:

```text
Replica A:
    city = Varanasi
    timestamp = 100

Replica B:
    city = Lucknow
    timestamp = 110
```

When the replicas reconcile these versions, timestamp ordering is relevant.

This is commonly described as last-write-wins behavior.

However, the phrase can be misleading.

It is based on mutation timestamps, not necessarily the wall-clock time at which a human clicked a button.

Clock synchronization, client-generated timestamps, and concurrent mutations require careful consideration.

Avoid casually assigning custom timestamps unless you understand their effects.

---

# 🧺 CHAPTER 05 — COLLECTIONS AND ADVANCED DATA TYPES

ScyllaDB supports collection types.

Collections allow multiple related values to be stored inside one column.

## 5.1 LIST

A LIST is an ordered collection that can contain repeated values.

Example:

```sql
CREATE TABLE college.student_skills (
    student_id UUID PRIMARY KEY,
    skills LIST<TEXT>
);
```

Insert:

```sql
INSERT INTO college.student_skills (
    student_id,
    skills
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    ['Python', 'C++', 'SQL']
);
```

The order of list elements matters.

Repeated values are allowed.

## 5.2 SET

A SET is a collection of unique values.

Example:

```sql
CREATE TABLE college.student_subjects (
    student_id UUID PRIMARY KEY,
    subjects SET<TEXT>
);
```

Insert:

```sql
INSERT INTO college.student_subjects (
    student_id,
    subjects
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    {'DBMS', 'DSA', 'OS'}
);
```

A set does not preserve insertion order as an application-level sequence.

It is useful when uniqueness matters and ordering does not.

## 5.3 MAP

A MAP stores key-value pairs.

Example:

```sql
CREATE TABLE college.student_metadata (
    student_id UUID PRIMARY KEY,
    metadata MAP<TEXT, TEXT>
);
```

Insert:

```sql
INSERT INTO college.student_metadata (
    student_id,
    metadata
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    {
        'branch': 'CSE',
        'city': 'Varanasi'
    }
);
```

Conceptually:

```text
metadata
   |
   +-- branch -> CSE
   |
   +-- city   -> Varanasi
```

## 5.4 Collection updates

Example:

```sql
UPDATE college.student_subjects
SET subjects = subjects + {'CN'}
WHERE student_id = ?;
```

This adds an element to the set.

Remove an element:

```sql
UPDATE college.student_subjects
SET subjects = subjects - {'OS'}
WHERE student_id = ?;
```

The exact collection operations supported depend on the collection type and statement form.

## 5.5 When should collections be used?

Collections are suitable for relatively small, bounded groups of related values.

Examples:

- A few tags.
- A small set of preferences.
- A limited number of attributes.

Avoid using collections as an unlimited list of events.

For example, storing every message ever sent by a user inside one LIST is a poor design.

Why?

- The collection can grow excessively.
- Updates become expensive.
- Reads may retrieve unnecessary values.
- Partition and cell sizes can become problematic.

For large or independently queried records, use separate rows and tables.

## 5.6 What is a tuple?

A tuple is a fixed-size ordered group of typed values.

Example:

```sql
CREATE TABLE college.student_location (
    student_id UUID PRIMARY KEY,
    location TUPLE<TEXT, TEXT>
);
```

A value might represent:

```text
("Varanasi", "Uttar Pradesh")
```

A tuple has a fixed structure and positional meaning.

It is useful for compact grouped values when a separate user-defined type is unnecessary.

## 5.7 What is a User-Defined Type?

A User-Defined Type (UDT) lets you define a custom structured type.

Example:

```sql
CREATE TYPE college.address (
    city TEXT,
    state TEXT,
    pincode TEXT
);
```

Now use it in a table:

```sql
CREATE TABLE college.student_addresses (
    student_id UUID PRIMARY KEY,
    address FROZEN<address>
);
```

A value can be:

```sql
INSERT INTO college.student_addresses (
    student_id,
    address
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    {
        city: 'Varanasi',
        state: 'Uttar Pradesh',
        pincode: '221001'
    }
);
```

A UDT is useful for grouping related attributes.

## 5.8 What does FROZEN mean?

A frozen value is stored and treated as one serialized value for update purposes.

For a frozen collection or UDT, the application generally replaces the whole value rather than independently updating its internal components using the same semantics as a non-frozen collection.

Example:

```text
FROZEN<address>
```

means the address is treated as one value.

This can be useful for bounded structures.

It is not automatically the best choice for every nested data model.

---

# 📦 CHAPTER 06 — BATCH OPERATIONS

A batch groups multiple mutations into one CQL request.

But let's clear up a very common misconception:

**Batch does not mean "make everything faster."**

Sometimes a batch makes the system slower.

## 6.1 What is a batch?

Example:

```sql
BEGIN BATCH

INSERT INTO college.students (
    student_id,
    name
)
VALUES (
    550e8400-e29b-41d4-a716-446655440000,
    'Aman'
);

UPDATE college.students
SET semester = 4
WHERE student_id =
    550e8400-e29b-41d4-a716-446655440000;

APPLY BATCH;
```

The database receives a group of mutations together.

## 6.2 Why use batches?

Possible reasons:

- Grouping related mutations.
- Applying supported atomic mutation groups.
- Reducing request overhead in suitable cases.
- Maintaining related records under the batch's supported semantics.

## 6.3 What is atomicity?

Atomicity means an operation behaves as one indivisible unit: either the supported operation commits as a whole or it does not.

CQL batches have specific atomicity and scope semantics.

Do not assume a batch is equivalent to a relational database transaction spanning arbitrary rows, tables, partitions, and nodes.

## 6.4 What is a logged batch?

A logged batch uses batch-log mechanisms to support recovery of the batch's mutations if a failure occurs during execution.

It is useful when multiple mutations must be applied together according to supported batch semantics.

But the batch log adds coordination and write overhead.

## 6.5 What is an unlogged batch?

An unlogged batch avoids the batch-log mechanism.

It is useful for grouping mutations when the stronger batch-log recovery behavior is unnecessary.

However, it should not be treated as an atomic transaction across independent partitions.

## 6.6 What is a counter batch?

A counter batch is a special type of batch used with counter mutations.

Counter operations have special semantics and cannot be mixed arbitrarily with ordinary mutations.

Use the appropriate CQL counter-batch syntax supported by the server.

## 6.7 Same-partition batching

When multiple mutations belong to the same partition, grouping them may be useful.

Example:

```text
Partition: conversation_id = 100

Mutation 1: Message metadata
Mutation 2: Message body
Mutation 3: Message status
```

This can reduce coordination compared with a batch spanning unrelated partitions.

Even same-partition batches should be kept reasonably small.

## 6.8 Why large batches are dangerous

Imagine a batch containing 50,000 mutations across thousands of partitions.

The coordinator must manage a large amount of work.

Potential problems include:

- High memory usage.
- Network overhead.
- Increased latency.
- Batch-log pressure.
- Uneven node workload.
- Request timeouts.

Use batches for their actual consistency and grouping requirements, not as a bulk-ingestion shortcut.

For high-volume ingestion, use controlled concurrent writes with prepared statements and appropriate backpressure.

---

# ⏳ CHAPTER 07 — TTL AND DATA RETENTION

TTL stands for Time To Live.

It defines how long data should remain valid before expiration.

## 7.1 Why does TTL exist?

Many applications create temporary information.

Examples:

- Login sessions.
- OTP-related state.
- Temporary tokens.
- Cache-like records.
- Short-lived device state.
- Temporary verification requests.

Keeping all this data forever wastes storage.

TTL allows records or cells to expire automatically.

## 7.2 TTL in CQL

Example:

```sql
INSERT INTO messaging.sessions (
    session_id,
    user_id,
    created_at
)
VALUES (?, ?, ?)
USING TTL 3600;
```

`3600` means 3,600 seconds.

That is one hour.

## 7.3 What is default_time_to_live?

A table can have a default TTL.

Example:

```sql
CREATE TABLE messaging.temporary_sessions (
    session_id UUID PRIMARY KEY,
    user_id UUID,
    created_at TIMESTAMP
)
WITH default_time_to_live = 86400;
```

`86400` seconds equals 24 hours.

Writes to this table use the configured default TTL unless overridden appropriately.

## 7.4 What happens after expiration?

The value becomes expired and is no longer returned as live data.

However, the physical bytes are not necessarily removed immediately.

The storage engine eventually cleans up expired data through its normal mechanisms, including compaction.

## 7.5 TTL and tombstones

Expiration is associated with tombstone-related storage behavior.

If many records expire together, tombstone accumulation can affect reads and compaction.

This is why TTL design must consider:

- Data volume.
- Expiration distribution.
- Compaction strategy.
- Partition size.
- Read patterns.

## 7.6 TTL in Python

```python
prepared = session.prepare("""
    INSERT INTO messaging.sessions (
        session_id,
        user_id,
        created_at
    )
    VALUES (?, ?, ?)
    USING TTL ?
""")

session.execute(
    prepared,
    (
        session_id,
        user_id,
        created_at,
        3600
    )
)
```

Use a suitable TTL value and validate application input.

## 7.7 TTL design exercise

Imagine a login session should remain valid for seven days.

Calculate:

```text
7 × 24 × 60 × 60

= 604,800 seconds
```

The TTL would be:

```sql
USING TTL 604800
```

Remember that database expiration does not replace application-level authentication checks.

---

# 🔢 CHAPTER 08 — COUNTER COLUMNS

A counter is a special column type designed for incrementing and decrementing values.

## 8.1 What is a counter?

Imagine a post with a like count.

```text
post_id = 101
likes = 500
```

A new like arrives.

The counter becomes:

```text
likes = 501
```

ScyllaDB supports counter columns for this kind of operation.

## 8.2 Create a counter table

```sql
CREATE TABLE social.post_likes (
    post_id UUID PRIMARY KEY,
    like_count COUNTER
);
```

A counter table has special restrictions.

For example, counter tables cannot freely mix ordinary non-primary-key columns with counter columns as if they were normal tables.

## 8.3 Increment a counter

```sql
UPDATE social.post_likes
SET like_count = like_count + 1
WHERE post_id = ?;
```

## 8.4 Decrement a counter

```sql
UPDATE social.post_likes
SET like_count = like_count - 1
WHERE post_id = ?;
```

## 8.5 Counter limitations

Counters are not ordinary integers.

Important characteristics:

- Counter updates have special distributed semantics.
- Counter operations are not ordinary idempotent assignments.
- Counter mutations have restrictions on batching.
- Counter values should not be treated as transactional business ledgers.
- Repeated retries can create unexpected increments.

For financial balances, do not casually replace a carefully designed transactional accounting model with a counter.

## 8.6 When are counters useful?

Potential examples:

- Approximate engagement counts.
- Activity counters.
- High-level statistics where the counter semantics are appropriate.

Always evaluate correctness requirements before using them.

---

# 🔎 CHAPTER 09 — INDEXING AND MATERIALIZED VIEWS

Now we reach one of the most important advanced topics.

## 9.1 What is an index?

An index is an additional data structure that helps locate records using a particular value.

Imagine a textbook with 1,000 pages.

You want to find the topic "Operating Systems."

Without an index, you may need to inspect page after page.

With an index, you can locate the relevant page much faster.

Database indexes solve a similar problem.

## 9.2 Why do we need indexes in ScyllaDB?

Consider:

```sql
CREATE TABLE college.students (
    student_id UUID PRIMARY KEY,
    name TEXT,
    city TEXT,
    branch TEXT
);
```

The partition key is `student_id`.

Now the application asks:

```sql
SELECT *
FROM college.students
WHERE city = 'Varanasi';
```

The table's primary-key design does not naturally locate all records by city.

An index can provide another lookup path.

## 9.3 Global secondary indexes

A global secondary index creates an additional access path for a non-primary-key value.

Example:

```sql
CREATE INDEX students_city_idx
ON college.students (city);
```

Now a query can use the indexed column:

```sql
SELECT *
FROM college.students
WHERE city = 'Varanasi';
```

### How does it work conceptually?

The index maintains a searchable representation of indexed values and their associated rows.

Conceptually:

```text
CITY INDEX

Varanasi
   |
   +-- Student 101
   +-- Student 105
   +-- Student 110

Lucknow
   |
   +-- Student 102
   +-- Student 109
```

This allows the database to locate rows by city without relying only on the original primary-key access pattern.

### What is the cost?

An index is not free.

It requires:

- Storage.
- Index maintenance.
- Additional write work.
- Memory and CPU resources.
- Operational monitoring.

An index can improve a read pattern while increasing write cost.

## 9.4 Local secondary indexes

A local secondary index is designed to provide an additional lookup path within a partition.

This means the partition key is already known, and the index helps locate records inside that partition.

Conceptual example:

```text
Conversation 100
    |
    +-- Message 1 (status = SENT)
    +-- Message 2 (status = READ)
    +-- Message 3 (status = SENT)
```

The application knows the conversation ID and wants messages with a particular status.

A local index can help support such a query when the supported index definition and restrictions match.

## 9.5 Global vs local index

| Feature | Global index | Local index |
|---|---|---|
| Search scope | Across table partitions | Within a partition |
| Partition key | May not be supplied by application query | Partition key is part of query |
| Main use | Search by another column | Search within known partition |
| Design concern | Distributed index access | Partition-local lookup |

Exact supported syntax and capabilities depend on ScyllaDB version and index implementation.

## 9.6 What is a materialized view?

A materialized view is a database-maintained alternate representation of table data.

Imagine a table organized by conversation.

But the application also needs to retrieve messages by sender.

A materialized view can provide another representation with a different primary-key structure, subject to its schema restrictions.

Example base table:

```sql
CREATE TABLE messaging.messages_by_conversation (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender_id UUID,
    content TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time,
        message_id
    )
);
```

Conceptual view:

```sql
CREATE MATERIALIZED VIEW messaging.messages_by_sender AS
    SELECT *
    FROM messaging.messages_by_conversation
    WHERE sender_id IS NOT NULL
      AND conversation_id IS NOT NULL
      AND message_time IS NOT NULL
      AND message_id IS NOT NULL
    PRIMARY KEY (
        sender_id,
        message_time,
        conversation_id,
        message_id
    );
```

The view provides an alternate access path organized by sender.

This example is illustrative: materialized-view primary-key rules, required restrictions, and support should be checked against the exact server version before execution.

## 9.7 Materialized view vs application-maintained table

| Feature | Materialized view | Application-maintained table |
|---|---|---|
| Maintenance | Database-managed | Application-managed |
| Update logic | Database view mechanism | Application logic |
| Flexibility | Restricted by view rules | More flexible schema design |
| Failure handling | Database implementation | Application must handle consistency |
| Complexity | Less application duplication logic | More application responsibility |

## 9.8 When should you use indexes?

Use indexes when:

- The access pattern is real and important.
- The index supports the query shape.
- The expected data distribution is suitable.
- The write overhead is acceptable.
- You have tested the performance.

Do not create indexes on every column.

That is the database equivalent of adding 25 mirrors to a room and expecting it to become larger. 😂

## 9.9 Index selection exercise

Your application stores products.

Required queries:

1. Find product by product ID.
2. Find products by category.
3. Find products by brand.
4. Find latest products in a category.

Think about:

- Which queries deserve primary-key-based tables?
- Which could use indexes?
- Which may require separate query-specific tables?

Do not assume that a single index can efficiently solve every access pattern.

---

# 🔐 CHAPTER 10 — LIGHTWEIGHT TRANSACTIONS

Now let's understand conditional database operations.

## 10.1 The duplicate username problem

Imagine two users trying to register:

```text
username = aman
```

Client A checks whether the username exists.

It does not.

Client B checks whether the username exists.

It also does not.

Both attempt to insert it.

This is a race condition.

## 10.2 What is a race condition?

A race condition occurs when the outcome depends on the timing or ordering of concurrent operations.

Example:

```text
CLIENT A                CLIENT B

Check username          Check username
Available               Available

Insert username         Insert username
```

The application needs a mechanism to make the conditional decision safely.

## 10.3 What is a lightweight transaction?

A Lightweight Transaction (LWT) is a conditional operation mechanism.

It allows a mutation to occur only if a specified condition is satisfied.

Example:

```sql
INSERT INTO accounts.usernames (
    username,
    user_id
)
VALUES (
    'aman',
    550e8400-e29b-41d4-a716-446655440000
)
IF NOT EXISTS;
```

The insert succeeds only if the row does not already exist.

## 10.4 What is compare-and-set?

Compare-and-set is a concurrency-control operation.

It means:

1. Compare the current value with an expected value.
2. Apply the update only if the condition matches.

Example:

```sql
UPDATE accounts.users
SET status = 'APPROVED'
WHERE user_id = ?
IF status = 'PENDING';
```

The update occurs only if the current status is `PENDING`.

This prevents the application from blindly overwriting a state that has already changed.

## 10.5 Linearizability

LWT provides linearizable semantics for supported conditional operations.

Linearizability means an operation appears to take effect at one instant between its invocation and completion, while respecting real-time ordering.

This is stronger than ordinary eventual convergence.

## 10.6 Why are LWTs more expensive?

LWT requires additional distributed coordination.

It uses a consensus-based protocol for conditional operations.

This can increase:

- Network communication.
- Coordination work.
- Latency.
- Resource consumption.

Use LWT where correctness requires conditional atomicity.

Do not use it for every ordinary write.

## 10.7 LWT with Python

```python
prepared = session.prepare("""
    INSERT INTO accounts.usernames (
        username,
        user_id
    )
    VALUES (?, ?)
    IF NOT EXISTS
""")

result = session.execute(
    prepared,
    ("aman", user_id)
)

row = result.one()

if row and row.applied:
    print("Username successfully registered")
else:
    print("Username already exists")
```

The exact result metadata should be checked with the driver version in use.

---

# 📡 CHAPTER 11 — CHANGE DATA CAPTURE

This is an extremely useful feature for building event-driven applications.

## 11.1 What is CDC?

CDC stands for Change Data Capture.

It is a mechanism for capturing changes made to database tables.

Imagine an order table.

Initially:

```text
order_id = 101
status = CREATED
```

Later:

```text
order_id = 101
status = PAID
```

Then:

```text
order_id = 101
status = SHIPPED
```

A notification service may need to know about these changes.

CDC helps expose the change history through a CDC log table.

## 11.2 Why do applications need CDC?

A database update may need to trigger another system.

Examples:

- Send a notification.
- Update a search index.
- Feed an analytics pipeline.
- Synchronize another database.
- Update a cache.
- Trigger a downstream workflow.

Without CDC, the application may need to manually publish events after every database operation.

That can create a dual-write problem.

## 11.3 What is a dual-write problem?

A dual-write problem occurs when an application must update two independent systems.

Example:

```text
Application
    |
    +----> ScyllaDB
    |
    +----> Message Broker
```

Suppose:

1. ScyllaDB update succeeds.
2. Message broker publishing fails.

Now the database and downstream system disagree.

Or the reverse can happen.

CDC can help by recording database changes and allowing downstream consumers to process them.

## 11.4 Enable CDC

Example:

```sql
CREATE TABLE commerce.orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID,
    status TEXT,
    total DECIMAL
)
WITH cdc = {
    'enabled': true
};
```

This enables CDC for the base table, subject to the feature support and configuration of the deployed ScyllaDB version.

The database maintains an associated CDC log table.

## 11.5 What is a CDC log table?

A CDC log table stores change records associated with mutations to the base table.

Conceptually:

```text
BASE TABLE

Order 101 -> CREATED
Order 101 -> PAID
Order 101 -> SHIPPED

             |
             v

CDC LOG TABLE

Event 1 -> Order created
Event 2 -> Order paid
Event 3 -> Order shipped
```

The CDC log includes information required to interpret changes, such as operation metadata and changed values.

The exact schema is generated by ScyllaDB.

## 11.6 What is a preimage?

A preimage is the state of a row before a mutation.

Suppose:

```text
Before:
status = CREATED
```

The application changes it to:

```text
After:
status = PAID
```

A CDC preimage can preserve the previous state where configured and supported.

This is useful when a consumer needs to understand what changed.

## 11.7 What is a postimage?

A postimage is the state after a mutation.

Together, preimage and postimage information can help consumers understand a transition.

The exact CDC record representation depends on the ScyllaDB version and CDC configuration.

## 11.8 CDC retention

CDC records do not remain available forever by default.

The CDC log has a configured TTL.

Consumers must process changes within the retention window or implement appropriate recovery mechanisms.

If a consumer falls too far behind, older CDC records may expire.

## 11.9 CDC consumer architecture

A typical architecture:

```text
APPLICATION
    |
    v
SCYLLADB BASE TABLE
    |
    v
CDC LOG TABLE
    |
    v
CDC CONSUMER
    |
    +----------------+
    |                |
    v                v
NOTIFICATION      ANALYTICS
SERVICE           PIPELINE
```

## 11.10 What is a CDC consumer?

A CDC consumer is an application or service that reads change records and performs downstream work.

It should understand:

- Event ordering.
- Duplicate delivery possibilities.
- Checkpointing.
- Retry behavior.
- Expiration.
- Recovery after downtime.

## 11.11 What is checkpointing?

Checkpointing means recording how far a consumer has successfully processed a stream.

Example:

```text
Events:
E1 E2 E3 E4 E5 E6 E7

Last processed:
E5
```

The consumer records that E5 has been processed.

After a restart, it can resume from an appropriate position.

The checkpoint mechanism must match the CDC reader's semantics and ensure progress is not incorrectly advanced before successful processing.

## 11.12 What is at-least-once processing?

At-least-once processing means an event may be delivered more than once, but the consumer is designed to process it successfully at least once.

For example:

```text
Event E1 delivered
Consumer processes E1
Consumer crashes before checkpoint
E1 delivered again
```

The consumer sees E1 twice.

Therefore, consumers should be idempotent where possible.

## 11.13 CDC vs event sourcing

These are related but different ideas.

**CDC:** Captures changes made to database tables.

**Event sourcing:** Stores business events as the primary source of truth.

For example:

```text
AccountOpened
MoneyDeposited
MoneyWithdrawn
```

The current account state is derived from those events.

CDC can help distribute changes from a database.

It does not automatically turn an ordinary database table into a fully designed event-sourcing system.

---

# 🐍 CHAPTER 12 — APPLICATION ARCHITECTURE WITH SCYLLADB

Now let's connect database engineering with backend engineering.

## 12.1 What is a backend service?

A backend service is a program that handles application logic and communicates with databases or other systems.

Example:

```text
Mobile App
    |
    v
FastAPI Backend
    |
    v
ScyllaDB
```

The mobile application does not need direct database credentials.

The backend controls access and validates requests.

## 12.2 Why should applications use a service layer?

A service layer is the part of an application responsible for coordinating business operations.

Example:

```text
HTTP Request
    |
    v
API Route
    |
    v
Service Layer
    |
    v
Repository Layer
    |
    v
ScyllaDB
```

Let's understand each component.

**API route:** Receives an HTTP request and returns an HTTP response.

**Service layer:** Implements business rules.

**Repository layer:** Encapsulates database access.

**Database:** Stores and retrieves records.

This separation makes the application easier to test and maintain.

## 12.3 What is a repository pattern?

A repository is an abstraction that provides application code with methods for database operations.

Instead of writing CQL inside every API route, the application uses reusable functions.

Example:

```python
class StudentRepository:
    def __init__(self, session):
        self.session = session

    def get_student(self, student_id):
        return self.session.execute(
            self.get_statement,
            (student_id,)
        ).one()
```

This keeps database logic in one place.

## 12.4 What is connection lifecycle management?

The database connection should not be created and destroyed for every HTTP request.

Instead:

1. Create the cluster connection during application startup.
2. Prepare frequently used statements.
3. Reuse the session.
4. Close resources during application shutdown.

This is called connection lifecycle management.

## 12.5 What is a connection pool?

A connection pool maintains reusable connections to the database.

It reduces connection setup overhead and helps manage concurrency.

The driver manages the underlying connection pool.

The application should avoid creating an uncontrolled number of independent cluster sessions.

## 12.6 What is a timeout?

A timeout defines how long the application is willing to wait for an operation.

Example:

```text
Request sent
    |
    v
Wait for database
    |
    v
Timeout reached
    |
    v
Application handles failure
```

Timeouts prevent requests from waiting indefinitely.

A timeout does not necessarily mean the database did not execute the operation.

The operation may have succeeded while the response was lost.

This is why retry logic must be designed carefully.

---

# 🐍 CHAPTER 13 — PYTHON INTEGRATION

Let's build a real Python integration.

## 13.1 Install the driver

```bash
pip install scylla-driver
```

Use a driver version compatible with your ScyllaDB deployment and Python version.

The driver exposes APIs from the Cassandra-compatible Python driver ecosystem, with ScyllaDB-specific optimizations where supported.

## 13.2 Project structure

```text
scylla-python-app/
│
├── app/
│   ├── __init__.py
│   ├── database.py
│   ├── repositories/
│   │   └── student_repository.py
│   ├── services/
│   │   └── student_service.py
│   └── main.py
│
├── tests/
│   └── test_students.py
│
├── requirements.txt
└── README.md
```

## 13.3 Database connection

`database.py`:

```python
from cassandra.cluster import Cluster
import os


class Database:
    def __init__(self):
        self.cluster = None
        self.session = None

    def connect(self):
        hosts = os.getenv(
            "SCYLLA_HOSTS",
            "127.0.0.1"
        ).split(",")

        self.cluster = Cluster(hosts)

        self.session = self.cluster.connect()

        self.session.set_keyspace("college")

        return self.session

    def close(self):
        if self.cluster:
            self.cluster.shutdown()
```

Explanation:

- `Cluster` configures the database connection.
- `connect()` establishes a session.
- `set_keyspace()` selects the default keyspace.
- `shutdown()` closes driver resources.

For production, connection configuration should also include appropriate authentication, TLS, contact points, timeouts, and load-balancing settings.

## 13.4 Prepared statements

A prepared statement is a query prepared by the database and driver so it can be executed repeatedly with different parameter values.

Example:

```python
class StudentRepository:
    def __init__(self, session):
        self.session = session

        self.get_student_statement = (
            session.prepare("""
                SELECT *
                FROM students
                WHERE student_id = ?
            """)
        )

        self.insert_student_statement = (
            session.prepare("""
                INSERT INTO students (
                    student_id,
                    name,
                    branch,
                    semester,
                    city
                )
                VALUES (?, ?, ?, ?, ?)
            """)
        )
```

### Why prepared statements?

They provide several benefits:

1. The query can be prepared and reused.
2. Values are bound separately.
3. The driver can use routing metadata.
4. Less query parsing work is repeated.
5. They reduce the risk of unsafe query construction.

Prepared statements do not automatically fix poor partition design.

## 13.5 Insert a student

```python
from uuid import UUID


class StudentRepository:
    def __init__(self, session):
        self.session = session

        self.insert_statement = session.prepare("""
            INSERT INTO students (
                student_id,
                name,
                branch,
                semester,
                city
            )
            VALUES (?, ?, ?, ?, ?)
        """)

    def create_student(
        self,
        student_id,
        name,
        branch,
        semester,
        city
    ):
        return self.session.execute(
            self.insert_statement,
            (
                student_id,
                name,
                branch,
                semester,
                city
            )
        )
```

## 13.6 Retrieve a student

```python
class StudentRepository:
    def __init__(self, session):
        self.session = session

        self.get_statement = session.prepare("""
            SELECT *
            FROM students
            WHERE student_id = ?
        """)

    def get_student(self, student_id):
        return self.session.execute(
            self.get_statement,
            (student_id,)
        ).one()
```

The `.one()` method returns one row when available, otherwise `None`.

## 13.7 Update a student

```python
self.update_statement = session.prepare("""
    UPDATE students
    SET semester = ?
    WHERE student_id = ?
""")
```

Execute:

```python
session.execute(
    self.update_statement,
    (4, student_id)
)
```

## 13.8 Delete a student

```python
self.delete_statement = session.prepare("""
    DELETE FROM students
    WHERE student_id = ?
""")
```

Execute:

```python
session.execute(
    self.delete_statement,
    (student_id,)
)
```

## 13.9 Use UUID correctly

CQL UUID columns should be bound using UUID objects.

Example:

```python
from uuid import UUID

student_id = UUID(
    "550e8400-e29b-41d4-a716-446655440000"
)
```

Avoid depending on accidental string conversions.

---

# ⚡ CHAPTER 14 — ASYNCHRONOUS PROGRAMMING AND CONCURRENCY

This is where backend engineering becomes more interesting.

## 14.1 What is synchronous execution?

In synchronous execution, a caller waits for an operation to complete before continuing.

Example:

```python
result = database_query()

print(result)
```

The next line executes after the query returns.

## 14.2 What is asynchronous execution?

Asynchronous execution allows a program to suspend waiting work and continue with other tasks.

Imagine:

```text
Task A: Waiting for database
Task B: Processing another request
Task C: Sending notification
```

Instead of blocking the entire execution flow while Task A waits, the program can make progress on other work.

## 14.3 What is async/await?

Python provides `async` and `await` syntax for asynchronous programming.

Example:

```python
import asyncio


async def get_data():
    await asyncio.sleep(1)
    return "Data loaded"


async def main():
    result = await get_data()
    print(result)


asyncio.run(main())
```

`async def` defines a coroutine function.

`await` suspends the current coroutine until the awaited operation completes.

It does not automatically make every operation faster.

## 14.4 What is a coroutine?

A coroutine is a function that can suspend and resume execution.

It is commonly used for asynchronous operations.

Example:

```python
async def fetch_user():
    return {"name": "Aman"}
```

Calling this function creates a coroutine object that must be awaited or scheduled.

## 14.5 Does the ScyllaDB Python driver support asyncio?

Do not assume the traditional synchronous ScyllaDB Python driver API is an `asyncio` API.

The driver exposes asynchronous query execution through its own future-based mechanisms.

For example:

```python
future = session.execute_async(
    "SELECT * FROM students"
)

rows = future.result()
```

This is asynchronous driver execution, but `.result()` blocks the current caller until completion.

For a truly non-blocking application, integrate the driver's completion mechanism with the application's event loop or use an appropriate supported asynchronous integration.

## 14.6 What is concurrency?

Concurrency means multiple operations are in progress during overlapping time periods.

Example:

```text
Request A: -----------
Request B:    ----------
Request C:       --------
```

These requests overlap.

Concurrency is not identical to parallelism.

## 14.7 What is parallelism?

Parallelism means multiple operations execute simultaneously on different processing resources.

For example, two CPU cores can execute different tasks at the same time.

### Concurrency vs parallelism

| Concurrency | Parallelism |
|---|---|
| Tasks overlap in progress | Tasks execute simultaneously |
| May use one CPU core | Usually uses multiple execution resources |
| Scheduling and coordination | Simultaneous execution |
| Useful for I/O-heavy workloads | Useful for CPU-heavy workloads |

## 14.8 Why is asynchronous database access useful?

A backend may receive thousands of HTTP requests.

Many requests spend time waiting for database responses.

Asynchronous execution can allow the application to serve other requests while those operations are pending.

However, asynchronous code does not remove database limits.

The application still needs:

- Connection limits.
- Backpressure.
- Timeouts.
- Retry policies.
- Resource management.

## 14.9 What is backpressure?

Backpressure is a mechanism that controls incoming work when the system is already busy.

Imagine 100,000 requests arriving while the database can process only 20,000 per second.

Without control, queues may grow and latency may become enormous.

Backpressure can limit concurrency, reject excess work, or slow producers.

---

# 🔌 CHAPTER 15 — ADVANCED DRIVER ENGINEERING

The database driver is not just a connector.

It plays a major role in application performance.

## 15.1 Connection pooling

A connection pool maintains reusable connections.

It reduces the cost of repeatedly establishing network connections.

The driver manages connection creation and reuse.

## 15.2 Prepared statements and routing keys

A routing key is the partition-key information used by a driver to determine where a request should go.

When a prepared statement includes the required partition-key values, a ScyllaDB-aware driver can use routing metadata.

This helps direct requests more intelligently.

## 15.3 Shard-aware routing

Shard-aware routing means the driver understands the shard layout of a ScyllaDB node and can direct requests to the relevant shard connection.

Why is this useful?

A node may contain several shards.

Without shard awareness, a request may arrive through a connection associated with a different shard and require additional internal forwarding.

Shard awareness can reduce this extra routing work.

## 15.4 Tablet-aware routing

Tablet-aware routing uses tablet placement information to help identify the nodes responsible for a partition.

It can improve routing decisions in tablet-based clusters.

The exact capability depends on driver and server compatibility.

## 15.5 Request timeout

A timeout defines the maximum waiting period for a particular operation.

Example:

```python
result = session.execute(
    statement,
    parameters,
    timeout=5
)
```

This example uses a five-second timeout where supported by the driver API.

Timeouts should be selected based on the application's latency objectives.

## 15.6 Retry policies

A retry policy decides whether an operation should be attempted again after certain failures.

Potential reasons include:

- Temporary overload.
- Unavailable replicas.
- Network interruption.
- Request timeout.

Not every failure should trigger a retry.

## 15.7 What is exponential backoff?

Exponential backoff increases the waiting time between retry attempts.

Example:

```text
Retry 1: Wait 100 ms
Retry 2: Wait 200 ms
Retry 3: Wait 400 ms
Retry 4: Wait 800 ms
```

This helps prevent all clients from retrying simultaneously.

## 15.8 What is jitter?

Jitter adds randomness to retry delays.

Without jitter, thousands of clients may retry at exactly the same intervals.

They can create repeated traffic spikes.

With jitter, retries become more distributed over time.

Example:

```text
Client A: 230 ms
Client B: 310 ms
Client C: 270 ms
```

## 15.9 What is retry amplification?

Retry amplification happens when failed requests generate additional retry traffic.

Imagine:

```text
10,000 original requests
       |
       v
Database overloaded
       |
       v
10,000 retries
       |
       v
More overload
       |
       v
More retries
```

The system becomes trapped in a retry storm.

Use:

- Bounded retries.
- Exponential backoff.
- Jitter.
- Circuit breakers.
- Concurrency limits.
- Idempotency checks.

## 15.10 What is a circuit breaker?

A circuit breaker is an application-level reliability pattern.

It temporarily stops requests to a failing dependency.

It commonly has three states:

**Closed:** Requests are allowed.

**Open:** Requests are rejected or handled through fallback logic.

**Half-open:** A limited number of test requests are allowed to determine whether the dependency recovered.

This prevents applications from continuously overwhelming an unhealthy database.

## 15.11 What is a circuit-breaker example?

```text
Normal operation
     |
     v
Failures increase
     |
     v
Circuit opens
     |
     v
Requests temporarily stopped
     |
     v
Wait period
     |
     v
Half-open test
     |
     +----> Success -> Closed
     |
     +----> Failure -> Open
```

A circuit breaker belongs to application reliability engineering; it is not a substitute for ScyllaDB's internal fault handling.

---

# 🧠 CHAPTER 16 — VECTOR SEARCH WITH SCYLLADB

Now let's connect ScyllaDB with AI applications.

This topic is especially useful when building retrieval systems, semantic search, and AI-powered applications.

## 16.1 What is a vector?

A vector is an ordered collection of numerical values.

Example:

```text
[0.12, 0.87, -0.34, 0.51]
```

A vector can represent information produced by an embedding model.

## 16.2 What is an embedding?

An embedding is a numerical representation of an item.

An embedding model transforms content such as text into a vector.

Example:

```text
"How does a database work?"
            |
            v
      Embedding Model
            |
            v
[0.12, 0.87, -0.34, 0.51]
```

Similar meanings can produce vectors that are close under a chosen similarity measure.

Embeddings are not human-readable summaries.

They are numerical representations learned by a model.

## 16.3 Why use vector search?

Traditional keyword search finds records based on matching terms.

Vector search finds records based on similarity between numerical representations.

Example:

Query:

```text
"How can I make my application faster?"
```

A vector search system may retrieve a document about:

```text
Database performance optimization
```

even if the exact words differ.

This is called semantic retrieval.

## 16.4 Similarity measures

### A. Cosine similarity

Cosine similarity measures the angle between two vectors.

Conceptually:

```text
cosine_similarity(A, B)
```

It focuses on directional similarity.

For non-zero vectors, the value is commonly between -1 and 1.

Higher values indicate greater directional similarity.

### B. Euclidean distance

Euclidean distance measures straight-line distance between vectors.

For vectors A and B:

```text
distance = sqrt(
    (A1 - B1)^2 +
    (A2 - B2)^2 +
    ...
)
```

Smaller distances indicate closer vectors.

### C. Dot product

The dot product multiplies corresponding vector elements and sums the results.

It can be used as a similarity score.

Its interpretation depends on vector normalization and the embedding model.

## 16.5 What is ANN?

ANN stands for Approximate Nearest Neighbor.

It is a technique for finding vectors that are likely to be among the closest matches without comparing every vector exhaustively.

Why approximate?

Suppose you have 100 million embeddings.

Comparing a query vector with every stored vector may be too expensive.

An approximate search index helps locate likely candidates faster.

The trade-off is that it may not return the mathematically exact nearest neighbors.

## 16.6 What is HNSW?

HNSW stands for Hierarchical Navigable Small World.

It is a graph-based approximate nearest-neighbor indexing algorithm.

The index organizes vectors into a navigable graph.

Search traverses this graph to find nearby candidates.

Conceptually:

```text
              QUERY VECTOR
                    |
                    v
               GRAPH ENTRY
                    |
          +---------+---------+
          |                   |
          v                   v
       VECTOR A            VECTOR B
          |                   |
          v                   v
       VECTOR C            VECTOR D
          |
          v
       TOP RESULTS
```

HNSW is commonly used in vector-search systems.

## 16.7 Vector search in ScyllaDB

ScyllaDB provides vector-search functionality in supported releases and deployment configurations.

It can store embeddings alongside application data and support similarity-based retrieval.

Example schema concept:

```sql
CREATE TABLE ai.documents (
    document_id UUID PRIMARY KEY,
    title TEXT,
    content TEXT,
    embedding VECTOR<FLOAT, 384>
);
```

The vector dimension here is 384.

The embedding model used by the application must produce vectors with the same dimension.

The exact vector data type, indexing syntax, supported dimensions, and query operators must be checked against the deployed ScyllaDB version.

## 16.8 Creating a vector index

A vector index is a specialized index that helps find similar vectors.

A simplified ScyllaDB vector-index definition is:

```sql
CREATE CUSTOM INDEX documents_embedding_idx
ON ai.documents (embedding)
USING 'vector_index';
```

The actual feature prerequisites and supported index configuration depend on the ScyllaDB release and whether the deployment has the required vector-search capabilities enabled.

## 16.9 Vector search query

A vector search query uses a query embedding to retrieve nearby stored vectors.

The ScyllaDB vector-search query syntax uses ANN-related CQL capabilities.

A conceptual example is:

```sql
SELECT document_id, title
FROM ai.documents
ORDER BY embedding ANN OF ?
LIMIT 10;
```

This is illustrative. Verify the exact vector-search syntax and supported filtering options for the deployed release.

## 16.10 What is top-k retrieval?

Top-k retrieval means returning the best k results.

If:

```text
k = 5
```

The search returns the five highest-ranked candidates.

The ranking criterion depends on the configured distance or similarity metric.

## 16.11 What is recall?

Recall measures how many of the true relevant nearest neighbors are returned by an approximate search.

Conceptually:

```text
Recall@K =
Correct nearest neighbors returned
----------------------------------
True nearest neighbors expected
```

A search index may be faster but have lower recall.

Engineers must balance:

- Search latency.
- Recall.
- Memory.
- Index size.
- Throughput.

## 16.12 What is RAG?

RAG stands for Retrieval-Augmented Generation.

It is an AI architecture in which relevant information is retrieved before an LLM generates an answer.

Example:

```text
USER QUESTION
      |
      v
EMBEDDING MODEL
      |
      v
VECTOR SEARCH
      |
      v
RELEVANT DOCUMENTS
      |
      v
LLM CONTEXT
      |
      v
GENERATED ANSWER
```

ScyllaDB can participate in a retrieval architecture where its supported vector-search capabilities fit the workload.

It is important to distinguish:

- Vector database: stores and searches embeddings.
- Embedding model: converts content into vectors.
- LLM: generates responses.
- RAG pipeline: coordinates retrieval and generation.

ScyllaDB does not automatically provide the embedding model or LLM.

## 16.13 Vector search limitations and design decisions

Before using ScyllaDB for vector search, evaluate:

- Dataset size.
- Vector dimensions.
- Index memory requirements.
- Search recall.
- Query latency.
- Filtering requirements.
- Update frequency.
- Deployment feature availability.
- Operational complexity.

A specialized vector database may be more appropriate for some workloads.

The correct database is the one that meets the measured application requirements.

---

# 🔍 CHAPTER 17 — FULL-TEXT SEARCH

Vector search and full-text search solve different problems.

Let's understand the difference.

## 17.1 What is full-text search?

Full-text search finds records by matching words or terms in text.

Example:

A support-ticket system contains:

```text
Ticket 1:
"Database connection timeout"

Ticket 2:
"Unable to connect to server"

Ticket 3:
"Application crashes during startup"
```

A user searches:

```text
connection timeout
```

Full-text search finds relevant documents based on indexed text.

## 17.2 What is tokenization?

Tokenization splits text into smaller units called tokens.

Example:

```text
"ScyllaDB is fast"
```

Possible tokens:

```text
ScyllaDB
is
fast
```

Search systems use text-analysis processes to prepare content for indexing.

## 17.3 What is an inverted index?

An inverted index maps terms to the documents containing them.

Example:

```text
Term: database
    |
    +-- Document 1
    +-- Document 5
    +-- Document 9

Term: timeout
    |
    +-- Document 1
    +-- Document 7
```

This makes term-based search efficient.

## 17.4 What is BM25?

BM25 is a ranking algorithm used in information retrieval.

It estimates how relevant a document is to a query.

It considers factors including:

- How frequently a query term appears in a document.
- How common the term is across the collection.
- Document length.

A document containing a useful rare term may rank higher than one containing only common terms.

## 17.5 Full-text search in ScyllaDB

ScyllaDB offers full-text search in supported Vector and Text Search configurations.

It can index text columns and rank matching results using BM25.

Availability depends on the deployed version and product configuration.

For example, the current ScyllaDB Cloud documentation identifies full-text search as requiring the appropriate Vector and Text Search feature configuration.

Do not assume every self-managed ScyllaDB installation automatically includes it.

## 17.6 Full-text search vs vector search

| Feature | Full-text search | Vector search |
|---|---|---|
| Main principle | Term matching | Numerical similarity |
| Input | Words and phrases | Embedding vector |
| Strength | Exact vocabulary and terms | Semantic similarity |
| Example | Find "connection timeout" | Find conceptually similar troubleshooting content |
| Ranking | BM25 or other text ranking | Vector distance or similarity |

## 17.7 Hybrid search

Hybrid search combines lexical and semantic retrieval.

Example:

```text
USER QUERY
    |
    +---------------------+
    |                     |
    v                     v
FULL-TEXT SEARCH      VECTOR SEARCH
    |                     |
    v                     v
KEYWORD RESULTS       SEMANTIC RESULTS
    |                     |
    +----------+----------+
               |
               v
        RESULT FUSION
               |
               v
          FINAL RESULTS
```

This can improve retrieval when exact terms and semantic meaning are both important.

Result fusion may use:

- Score normalization.
- Reciprocal Rank Fusion.
- Weighted scoring.
- A separate reranker.

## 17.8 What is Reciprocal Rank Fusion?

Reciprocal Rank Fusion (RRF) combines ranked result lists.

Instead of comparing incompatible raw scores directly, it uses the rank positions of documents.

A simplified formula is:

```text
RRF(document) =
    Σ 1 / (k + rank)
```

Where:

- `rank` is the document's position in one result list.
- `k` is a smoothing constant.
- The scores from multiple lists are added.

This is useful when combining full-text and vector-search rankings.

---

# 🏗️ CHAPTER 18 — APPLICATION DESIGN PATTERNS

Now let's design practical systems.

## 18.1 User profile storage

Requirements:

- Find a user by ID.
- Update profile information.
- Retrieve basic account details.

Schema:

```sql
CREATE TABLE accounts.users (
    user_id UUID PRIMARY KEY,
    username TEXT,
    email TEXT,
    city TEXT,
    created_at TIMESTAMP
);
```

The primary key supports direct lookup by user ID.

If the application also needs lookup by email, consider a separate query-specific table or an appropriate supported index.

Do not assume the original primary key supports every lookup.

## 18.2 Messaging system

Requirements:

- Retrieve messages by conversation.
- Retrieve newest messages first.
- Retrieve messages by sender.

Create separate query-oriented tables:

```sql
CREATE TABLE messaging.messages_by_conversation (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender_id UUID,
    content TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time,
        message_id
    )
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

And:

```sql
CREATE TABLE messaging.messages_by_sender (
    sender_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    conversation_id UUID,
    content TEXT,
    PRIMARY KEY (
        sender_id,
        message_time,
        message_id
    )
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

The application must maintain both representations reliably.

## 18.3 Activity feed

An activity feed stores events such as:

- User followed another user.
- User published a post.
- User liked a post.
- User joined a group.

A feed table can be organized by recipient:

```sql
CREATE TABLE social.feed_by_user (
    user_id UUID,
    event_time TIMESTAMP,
    event_id UUID,
    event_type TEXT,
    actor_id UUID,
    content TEXT,
    PRIMARY KEY (
        user_id,
        event_time,
        event_id
    )
) WITH CLUSTERING ORDER BY (
    event_time DESC,
    event_id ASC
);
```

This supports retrieving recent events for a user.

However, highly active users may require partition bucketing.

## 18.4 Session storage

Session records are temporary application state.

Example:

```sql
CREATE TABLE accounts.sessions (
    session_id UUID PRIMARY KEY,
    user_id UUID,
    created_at TIMESTAMP,
    device_name TEXT
);
```

Insert with TTL:

```sql
INSERT INTO accounts.sessions (
    session_id,
    user_id,
    created_at,
    device_name
)
VALUES (?, ?, ?, ?)
USING TTL 86400;
```

This gives the session a 24-hour TTL.

## 18.5 IoT telemetry

A telemetry system stores frequent measurements from devices.

A possible schema:

```sql
CREATE TABLE iot.device_readings (
    device_id UUID,
    reading_date DATE,
    reading_time TIMESTAMP,
    reading_id UUID,
    temperature DOUBLE,
    humidity DOUBLE,
    PRIMARY KEY (
        (device_id, reading_date),
        reading_time,
        reading_id
    )
) WITH CLUSTERING ORDER BY (
    reading_time DESC,
    reading_id ASC
);
```

The date bucket limits partition growth.

## 18.6 Product catalog

A product application may need:

- Find product by ID.
- Find products by category.
- Find products by brand.
- Retrieve category products by update time.

These access patterns may require different tables.

Example:

```sql
CREATE TABLE commerce.products_by_category (
    category_id UUID,
    updated_at TIMESTAMP,
    product_id UUID,
    product_name TEXT,
    brand TEXT,
    price DECIMAL,
    PRIMARY KEY (
        category_id,
        updated_at,
        product_id
    )
) WITH CLUSTERING ORDER BY (
    updated_at DESC,
    product_id ASC
);
```

## 18.7 Shopping cart

A shopping cart is a collection of products belonging to a user.

One possible design:

```sql
CREATE TABLE commerce.cart_items (
    user_id UUID,
    product_id UUID,
    quantity INT,
    added_at TIMESTAMP,
    PRIMARY KEY (
        user_id,
        product_id
    )
);
```

The partition key is the user ID.

The clustering column is the product ID.

This supports retrieving all items in a user's cart.

## 18.8 Which pattern should you choose?

| Application requirement | Possible data-model pattern |
|---|---|
| User profile lookup | User ID as partition key |
| Messages by conversation | Conversation ID partition |
| Messages by sender | Sender ID partition |
| Device telemetry | Device and time bucket |
| User activity feed | User and time ordering |
| Temporary session | Session ID with TTL |
| Product by category | Category partition |
| Shopping cart | User partition and product clustering |

These are starting patterns, not universal schemas.

Real designs must consider volume, partition size, query frequency, and consistency.

---

# 📊 CHAPTER 19 — PERFORMANCE ENGINEERING

Now we learn how to investigate performance rather than guessing.

## 19.1 What is latency?

Latency is the time taken for an operation to complete.

Example:

```text
Request sent: 10:00:00.000
Response:     10:00:00.008
```

Latency:

```text
8 milliseconds
```

## 19.2 What is throughput?

Throughput measures how many operations a system completes per unit of time.

Example:

```text
100,000 operations per second
```

## 19.3 What is tail latency?

Tail latency describes the slowest portion of requests.

Imagine 100,000 requests:

| Percentile | Latency |
|---|---:|
| p50 | 2 ms |
| p90 | 5 ms |
| p95 | 8 ms |
| p99 | 20 ms |
| p99.9 | 100 ms |

### What does p99 mean?

The 99th percentile means 99% of observed requests completed at or below that latency.

The remaining 1% took longer.

Why is this important?

A service may have an average latency of 3 ms while some users experience 100 ms delays.

Average latency alone can hide poor user experience.

## 19.4 What is read amplification?

Read amplification occurs when one logical read requires reading or examining multiple storage structures or more data than the application ultimately needs.

Example:

```text
One logical query
     |
     +--> SSTable 1
     |
     +--> SSTable 2
     |
     +--> SSTable 3
     |
     +--> SSTable 4
```

The database performs additional read work.

Bloom filters, indexes, caching, and compaction help manage this.

## 19.5 What is write amplification?

Write amplification means the database performs more physical write work than the logical data changes requested by the application.

For example, compaction rewrites data into new SSTables.

That creates additional disk writes.

## 19.6 What is space amplification?

Space amplification means the physical storage consumed is greater than the logical live data size.

Reasons include:

- Old versions of records.
- Tombstones.
- Compaction temporary files.
- Replicas.
- Snapshots.
- Storage-format overhead.

## 19.7 Three amplification concepts

| Type | Meaning |
|---|---|
| Read amplification | Extra work during reads |
| Write amplification | Extra physical writes |
| Space amplification | Extra storage consumption |

Database optimization frequently involves balancing these three.

## 19.8 How to diagnose slow queries

Suppose an API request takes 500 ms.

Do not immediately blame ScyllaDB.

Investigate:

1. API processing time.
2. Network latency.
3. Driver queueing.
4. Database request latency.
5. Replica coordination.
6. Disk I/O.
7. CPU utilization.
8. Query data volume.
9. Partition size.
10. Retry behavior.

## 19.9 What is a slow-query investigation?

A systematic investigation should include:

```text
SYMPTOM
  |
  v
MEASURE LATENCY
  |
  v
IDENTIFY SLOW COMPONENT
  |
  v
INSPECT QUERY
  |
  v
INSPECT PARTITION DESIGN
  |
  v
INSPECT NODE METRICS
  |
  v
TEST HYPOTHESIS
  |
  v
APPLY CHANGE
  |
  v
BENCHMARK AGAIN
```

## 19.10 Common performance problems

| Problem | Possible cause |
|---|---|
| High read latency | Large partitions, tombstones, disk pressure |
| High write latency | CPU pressure, replication delays, network issues |
| Uneven node load | Hot partitions or skewed distribution |
| Increasing disk usage | Compaction backlog, retention, snapshots |
| High CPU | Expensive queries, compaction, high request volume |
| Frequent timeouts | Overload, network issues, poor request design |
| Growing queues | Insufficient processing capacity or backpressure |

---

# 💽 CHAPTER 20 — STORAGE OPTIMIZATION

Storage engineering is not simply about buying a larger SSD.

We must understand how the database writes and reorganizes data.

## 20.1 What is compaction strategy?

A compaction strategy determines which SSTables should be merged and when.

ScyllaDB supports several strategies.

The current documentation identifies:

- Incremental Compaction Strategy (ICS).
- Leveled Compaction Strategy (LCS).
- Time-Window Compaction Strategy (TWCS).

Size-Tiered Compaction Strategy (STCS) is deprecated in current documentation and is an alias for ICS.

## 20.2 Incremental Compaction Strategy

ICS is the default compaction strategy in current ScyllaDB documentation.

It organizes SSTables into sorted runs and incrementally manages compaction work.

It is designed to reduce temporary space amplification while maintaining efficient compaction behavior.

A general starting point for workloads that do not have a special compaction requirement is ICS.

## 20.3 Leveled Compaction Strategy

LCS organizes SSTables into levels.

Conceptually:

```text
LEVEL 0
   |
   v
LEVEL 1
   |
   v
LEVEL 2
   |
   v
LEVEL 3
```

The strategy attempts to control overlap between SSTables.

This can reduce read amplification for suitable workloads.

The trade-off is additional compaction work and write amplification.

## 20.4 Time-Window Compaction Strategy

TWCS organizes data into time windows.

Example:

```text
Window 1: 00:00–01:00
Window 2: 01:00–02:00
Window 3: 02:00–03:00
```

It is designed for time-series workloads where data arrives in chronological groups and often expires by age.

For example:

- IoT readings.
- Metrics.
- Logs.
- Time-based event records.

TWCS works best when the workload's timestamp and TTL behavior are compatible with its assumptions.

## 20.5 Choosing a compaction strategy

| Workload | Starting consideration |
|---|---|
| General workloads | ICS |
| Read-sensitive workloads | Evaluate LCS |
| Time-series with time-based retention | Evaluate TWCS |

Never change compaction settings without understanding the workload and testing the consequences.

## 20.6 What is compression?

Compression reduces the amount of storage required to represent data.

Instead of storing every value in its original form, the system encodes the information more compactly.

For example:

```text
Original:
AAAAAAAABBBBBBBBBBCCCCCC

Compressed:
A8B10C6
```

This is a simplified illustration of run-length encoding.

Real database compression algorithms are much more sophisticated.

ScyllaDB supports SSTable compression configuration.

Compression can reduce disk usage and sometimes disk I/O, but it also consumes CPU resources.

## 20.7 What is a compression ratio?

Compression ratio compares original data size with compressed data size.

Example:

```text
Original data = 1 GB
Compressed data = 400 MB
```

Compression ratio:

```text
1 GB / 400 MB = 2.5
```

The compressed data is 2.5 times smaller than the original representation under this simplified calculation.

Actual results depend on the dataset.

## 20.8 Why is compression not always faster?

Compressed data must be decompressed when read.

This consumes CPU.

If CPU is already saturated, compression may increase latency.

The correct setting depends on the balance between CPU capacity and storage performance.

## 20.9 Why should you avoid manual major compaction?

Major compaction can force extensive SSTable merging.

It may consume:

- CPU.
- Disk bandwidth.
- Temporary disk space.
- I/O capacity.

It can interfere with application workloads.

Let the database's normal compaction mechanisms work unless you have a well-understood operational reason to intervene.

---

# 🧪 CHAPTER 21 — BENCHMARKING AND PERFORMANCE TESTING

You cannot claim a database is fast because one query ran quickly on your laptop. 😂

Performance must be measured under controlled conditions.

## 21.1 What is benchmarking?

Benchmarking is the process of measuring a system under a defined workload.

A useful benchmark specifies:

- Hardware.
- Database version.
- Dataset size.
- Read/write ratio.
- Number of clients.
- Concurrency.
- Request shape.
- Consistency level.
- Test duration.

Without these details, performance numbers are difficult to compare.

## 21.2 What is concurrency in a benchmark?

Concurrency is the number of operations in progress at overlapping times.

For example:

```text
10 concurrent requests
100 concurrent requests
1,000 concurrent requests
```

Increasing concurrency may improve throughput until the system reaches a resource bottleneck.

After that, latency may rise sharply.

## 21.3 What is a workload generator?

A workload generator is software that produces database operations for testing.

ScyllaDB provides tools such as `cassandra-stress` and ScyllaDB's own workload-testing ecosystem.

A simplified example:

```bash
cassandra-stress write \
    n=100000 \
    -node 127.0.0.1
```

The exact command options and workload support depend on the installed tool version.

## 21.4 What is a warm-up phase?

A warm-up phase runs a workload before measurements begin.

Why?

Because initial operations may be affected by:

- Cache population.
- Connection establishment.
- Query preparation.
- JIT behavior in client components.
- Initial storage activity.

A warm-up helps reduce the impact of startup effects on the measured results.

## 21.5 What is a baseline?

A baseline is the initial performance measurement used for comparison.

Example:

```text
Baseline:
p99 latency = 20 ms

After optimization:
p99 latency = 8 ms
```

The change can be evaluated against the baseline.

## 21.6 What is a controlled experiment?

A controlled experiment changes one major variable at a time.

Example:

Test A:

```text
Partition bucket = 1 day
```

Test B:

```text
Partition bucket = 1 hour
```

Keep the other conditions as similar as possible.

This helps determine whether the changed bucket size affected performance.

## 21.7 Benchmark checklist

- [ ] Use a representative dataset.
- [ ] Record the database version.
- [ ] Record hardware specifications.
- [ ] Record consistency levels.
- [ ] Record the read/write ratio.
- [ ] Warm up the workload.
- [ ] Measure throughput.
- [ ] Measure p50 latency.
- [ ] Measure p95 latency.
- [ ] Measure p99 latency.
- [ ] Monitor CPU.
- [ ] Monitor disk.
- [ ] Monitor memory.
- [ ] Monitor compaction.
- [ ] Repeat the test.
- [ ] Compare against the baseline.

---

# 🔄 CHAPTER 22 — SCHEMA EVOLUTION AND MIGRATIONS

Applications change.

Your database schema must evolve with them.

## 22.1 What is schema evolution?

Schema evolution means modifying the database structure over time.

For example:

Initial schema:

```sql
CREATE TABLE college.students (
    student_id UUID PRIMARY KEY,
    name TEXT
);
```

Later, the application needs:

```text
email
city
```

You may add columns:

```sql
ALTER TABLE college.students
ADD email TEXT;
```

And:

```sql
ALTER TABLE college.students
ADD city TEXT;
```

## 22.2 What is a migration?

A migration is a controlled change to database schema or data.

Examples:

- Creating a table.
- Adding a column.
- Creating an index.
- Creating a new query-specific table.
- Changing application data representation.

Migrations should be version-controlled.

## 22.3 What is backward compatibility?

Backward compatibility means a new system version continues to support older clients or data formats.

Suppose version 1 of your application uses:

```text
name
```

Version 2 introduces:

```text
first_name
last_name
```

If you immediately remove `name`, older application instances may fail.

A safer migration can be:

1. Add the new columns.
2. Deploy code that understands both representations.
3. Backfill historical data.
4. Switch reads to the new representation.
5. Switch writes to the new representation.
6. Verify old clients are no longer needed.
7. Remove the old column only when safe and supported.

## 22.4 What is a backfill?

A backfill is a process that populates newly introduced fields or tables using existing records.

Example:

You add:

```text
city
```

to an existing application model.

Older records do not contain it.

A backfill process reads the existing records and populates the new representation where possible.

## 22.5 What is an expand-and-contract migration?

This is a migration technique that reduces compatibility risks.

### Expand phase

Add the new schema while preserving the old schema.

### Transition phase

Deploy application code that supports both.

### Backfill phase

Populate the new data.

### Contract phase

Remove the old representation after all consumers have migrated.

This is useful for systems with multiple application instances running during deployment.

## 22.6 Why should schema changes be tested?

Schema changes may affect:

- Query compatibility.
- Index behavior.
- Storage usage.
- Application serialization.
- Migration time.
- Replication and repair operations.

Test migrations against realistic data before production deployment.

---

# 🧪 CHAPTER 23 — TESTING AND DEBUGGING

A working query does not prove an application is correct.

We need systematic tests.

## 23.1 Unit testing

A unit test checks a small piece of application logic.

Example:

```python
def calculate_ttl(days):
    return days * 24 * 60 * 60


def test_calculate_ttl():
    assert calculate_ttl(1) == 86400
```

This test does not need a database.

## 23.2 Integration testing

An integration test checks whether multiple components work together.

For example:

```text
Python repository
       |
       v
ScyllaDB driver
       |
       v
ScyllaDB container
```

The test verifies actual database operations.

## 23.3 End-to-end testing

An end-to-end test checks a complete application workflow.

Example:

```text
HTTP Request
    |
    v
FastAPI Endpoint
    |
    v
Service Layer
    |
    v
Repository
    |
    v
ScyllaDB
    |
    v
HTTP Response
```

## 23.4 What is a test fixture?

A fixture prepares reusable test resources.

Examples:

- A database session.
- A test keyspace.
- A test user.
- A temporary dataset.

## 23.5 What is test isolation?

Test isolation means one test should not accidentally depend on another test's data.

For example, one test should not fail simply because another test deleted its record.

Possible approaches:

- Unique test identifiers.
- Dedicated test keyspaces.
- Controlled cleanup.
- Disposable database environments.

## 23.6 What is fault injection?

Fault injection deliberately introduces failures to observe system behavior.

Examples:

- Stop a database container.
- Introduce network latency.
- Interrupt a connection.
- Simulate a node failure.
- Make a downstream service unavailable.

This helps validate failure handling.

## 23.7 What should you test?

- Successful reads.
- Successful writes.
- Missing records.
- Duplicate requests.
- Invalid input.
- Timeouts.
- Retries.
- Database unavailability.
- TTL expiration.
- CDC consumer recovery.
- Schema compatibility.
- Large result sets.

---

# 🏆 CHAPTER 24 — ADVANCED PRACTICAL PROJECT

# Project: Real-Time University Communication Platform

Now let's put everything together.

We will build a backend database layer for a university communication application.

It will support:

- User profiles.
- Conversations.
- Messages.
- Recent activity.
- Temporary sessions.
- Search metadata.
- Database change events.

## 24.1 Architecture

```text
                 WEB / MOBILE CLIENT
                         |
                         v
                    FASTAPI
                         |
             +-----------+-----------+
             |                       |
             v                       v
       AUTHENTICATION           BUSINESS LOGIC
             |                       |
             +-----------+-----------+
                         |
                         v
                   REPOSITORY LAYER
                         |
                         v
                  SCYLLADB CLUSTER
                         |
        +----------------+----------------+
        |                |                |
        v                v                v
      USERS          MESSAGES           FEEDS
        |                |                |
        +----------------+----------------+
                         |
                         v
                    CDC LOGS
                         |
              +----------+----------+
              |                     |
              v                     v
        NOTIFICATION             ANALYTICS
          SERVICE                PIPELINE
```

## 24.2 Project requirements

### User management

- Create user.
- Retrieve user by ID.
- Update profile.

### Conversation management

- Create conversation.
- Retrieve conversation participants.
- Retrieve conversation metadata.

### Messaging

- Send message.
- Retrieve latest messages.
- Retrieve messages by sender.

### Activity

- Store activity events.
- Retrieve latest activity for a user.

### Sessions

- Create session.
- Expire session using TTL.

### Event processing

- Capture selected database changes.
- Consume CDC records.
- Publish downstream notifications.

## 24.3 Create keyspaces

For a local single-node development environment:

```sql
CREATE KEYSPACE companion_messaging
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};
```

For production, use an appropriate topology-aware replication strategy.

## 24.4 Users table

```sql
CREATE TABLE companion_messaging.users (
    user_id UUID PRIMARY KEY,
    username TEXT,
    email TEXT,
    display_name TEXT,
    city TEXT,
    created_at TIMESTAMP
);
```

Access pattern:

```text
Find user by user_id
```

## 24.5 Conversations by user

```sql
CREATE TABLE companion_messaging.conversations_by_user (
    user_id UUID,
    updated_at TIMESTAMP,
    conversation_id UUID,
    title TEXT,
    PRIMARY KEY (
        user_id,
        updated_at,
        conversation_id
    )
) WITH CLUSTERING ORDER BY (
    updated_at DESC,
    conversation_id ASC
);
```

Access pattern:

```text
Retrieve recent conversations for a user.
```

## 24.6 Messages by conversation

```sql
CREATE TABLE companion_messaging.messages_by_conversation (
    conversation_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    sender_id UUID,
    content TEXT,
    message_type TEXT,
    PRIMARY KEY (
        conversation_id,
        message_time,
        message_id
    )
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

Access pattern:

```text
Retrieve messages from one conversation.
```

## 24.7 Messages by sender

```sql
CREATE TABLE companion_messaging.messages_by_sender (
    sender_id UUID,
    message_time TIMESTAMP,
    message_id UUID,
    conversation_id UUID,
    content TEXT,
    PRIMARY KEY (
        sender_id,
        message_time,
        message_id
    )
) WITH CLUSTERING ORDER BY (
    message_time DESC,
    message_id ASC
);
```

Access pattern:

```text
Retrieve messages sent by a user.
```

## 24.8 Sessions table

```sql
CREATE TABLE companion_messaging.sessions (
    session_id UUID PRIMARY KEY,
    user_id UUID,
    device_name TEXT,
    created_at TIMESTAMP
);
```

Insert:

```sql
INSERT INTO companion_messaging.sessions (
    session_id,
    user_id,
    device_name,
    created_at
)
VALUES (?, ?, ?, ?)
USING TTL 86400;
```

## 24.9 Enable CDC for an event-producing table

Example:

```sql
CREATE TABLE companion_messaging.message_events (
    event_id UUID PRIMARY KEY,
    conversation_id UUID,
    sender_id UUID,
    event_type TEXT,
    event_time TIMESTAMP
)
WITH cdc = {
    'enabled': true
};
```

This creates a CDC-enabled base table.

The CDC consumer can process changes and publish notifications.

## 24.10 Repository structure

```text
university-communication/
│
├── README.md
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── database.py
│   │   │
│   │   ├── api/
│   │   │   ├── users.py
│   │   │   ├── conversations.py
│   │   │   └── messages.py
│   │   │
│   │   ├── repositories/
│   │   │   ├── user_repository.py
│   │   │   ├── conversation_repository.py
│   │   │   └── message_repository.py
│   │   │
│   │   ├── services/
│   │   │   ├── user_service.py
│   │   │   └── message_service.py
│   │   │
│   │   └── workers/
│   │       └── cdc_consumer.py
│   │
│   ├── tests/
│   │   ├── test_users.py
│   │   ├── test_messages.py
│   │   └── test_database.py
│   │
│   └── requirements.txt
│
├── database/
│   ├── schema.cql
│   └── seed.cql
│
├── docker/
│   └── compose.yaml
│
└── docs/
    ├── architecture.md
    ├── data-model.md
    └── access-patterns.md
```

## 24.11 Acceptance criteria

Your project is complete when:

- Users can be created and retrieved.
- Conversations can be listed by user.
- Messages can be inserted.
- Recent messages can be retrieved efficiently.
- Messages can be queried by sender.
- Sessions expire through TTL.
- CDC records can be inspected and consumed.
- Python uses prepared statements.
- Database connections are reused.
- Errors and timeouts are handled.
- Integration tests pass.
- Data-model decisions are documented.

---

# 🧠 CHAPTER 25 — ADVANCED ENGINEERING CHALLENGES

Try to solve these without immediately checking the answers.

## Challenge 1: The giant partition

A user generates 10 million events.

All events are stored under:

```text
partition_key = user_id
```

**Question:** What problems could occur?

Think about:

- Partition size.
- Read latency.
- Compaction.
- Repair.
- Hot partitions.

**Possible solution:** Introduce time-based or sequence-based bucketing if the application's query patterns permit it.

## Challenge 2: The duplicated message

A message is stored in three tables.

The first write succeeds, the second fails, and the third succeeds.

**Question:** How do you recover consistency?

Consider:

- Idempotent retries.
- CDC.
- Reconciliation.
- Application-level write tracking.

## Challenge 3: The retry storm

Your API experiences database timeouts.

Every client retries immediately.

The database receives even more requests.

**Question:** What should you implement?

Consider:

- Exponential backoff.
- Jitter.
- Retry limits.
- Circuit breakers.
- Backpressure.

## Challenge 4: The disappearing session

A session expires earlier than expected.

**Question:** What should you inspect?

Consider:

- TTL values.
- Table default TTL.
- Write behavior.
- Whether the application accidentally overwrites TTL-bearing cells.
- Time calculations.

## Challenge 5: The expensive index

Your write throughput drops after adding multiple indexes.

**Question:** Why?

Indexes require additional maintenance work and storage.

Measure the read benefit against the write overhead.

## Challenge 6: Duplicate registration

Two users attempt to claim the same username.

**Question:** How do you prevent both from succeeding?

Use an appropriate conditional operation such as `IF NOT EXISTS`.

## Challenge 7: CDC consumer outage

The CDC consumer is offline for several hours.

When it restarts, older CDC records have expired.

**Question:** How can you prevent this situation?

Consider:

- CDC retention.
- Consumer lag monitoring.
- Checkpointing.
- Recovery procedures.
- Reconciliation.

## Challenge 8: Vector-search quality

Your vector search returns results quickly but misses relevant documents.

**Question:** What should you investigate?

Consider:

- Embedding model.
- Vector normalization.
- Similarity metric.
- Index configuration.
- Recall.
- Filtering.
- Dataset quality.

---

# 🎤 CHAPTER 26 — INTERVIEW QUESTIONS

## Beginner to intermediate

1. What is application-driven data modeling?
2. What is an access pattern?
3. Why does ScyllaDB encourage query-first modeling?
4. What is denormalization?
5. What is bucketing?
6. What is a composite partition key?
7. What is a clustering order?
8. What is a static column?
9. Why are hot partitions problematic?
10. What is the difference between an upsert and a conventional insert?

## CQL and data modeling

11. What does ALLOW FILTERING do?
12. Why should ALLOW FILTERING be used carefully?
13. What is the difference between a LIST, SET, and MAP?
14. What is a UDT?
15. What does FROZEN mean?
16. What is TTL?
17. What happens when data expires?
18. What is a counter column?
19. What is the difference between a logged and unlogged batch?
20. Why are huge batches problematic?

## Advanced database features

21. What is a secondary index?
22. What is a global secondary index?
23. What is a local secondary index?
24. What is a materialized view?
25. What is a lightweight transaction?
26. What is compare-and-set?
27. What is linearizability?
28. What is CDC?
29. What is a CDC log table?
30. What is the difference between CDC and event sourcing?

## Application engineering

31. What is a database driver?
32. What is connection pooling?
33. What is a prepared statement?
34. What is shard-aware routing?
35. What is tablet-aware routing?
36. What is idempotency?
37. Why are retries dangerous?
38. What is exponential backoff?
39. What is jitter?
40. What is a circuit breaker?

## AI and search

41. What is an embedding?
42. What is vector similarity?
43. What is approximate nearest-neighbor search?
44. What is HNSW?
45. What is recall@k?
46. What is RAG?
47. What is full-text search?
48. What is BM25?
49. What is hybrid search?
50. What is Reciprocal Rank Fusion?

## Performance and engineering

51. What is tail latency?
52. What is read amplification?
53. What is write amplification?
54. What is space amplification?
55. What is a benchmark baseline?
56. Why is warm-up necessary?
57. What is schema evolution?
58. What is an expand-and-contract migration?
59. What is fault injection?
60. How would you investigate a slow ScyllaDB query?

---

# 📚 CHAPTER 27 — COMPLETE GLOSSARY

| Term | Explanation |
|---|---|
| Access pattern | A required way to read or modify application data |
| Data model | Structure and organization of stored information |
| Denormalization | Maintaining duplicated data for efficient access |
| Bucketing | Dividing data into bounded groups |
| Composite partition key | Partition key containing multiple columns |
| Clustering column | Primary-key component that orders rows inside a partition |
| Static column | Value shared by rows in a partition |
| Hot partition | Partition receiving disproportionately high traffic |
| Upsert | Insert if missing, otherwise update specified values |
| Idempotency | Repeating an operation produces the same final result |
| Collection | Column storing multiple related values |
| LIST | Ordered collection allowing duplicates |
| SET | Collection of unique values |
| MAP | Key-value collection |
| Tuple | Fixed-size ordered group of typed values |
| UDT | User-Defined Type |
| FROZEN | Value treated as one serialized unit |
| Batch | Group of CQL mutations |
| Logged batch | Batch using batch-log recovery mechanisms |
| Unlogged batch | Batch without batch-log recovery behavior |
| TTL | Time To Live |
| Tombstone | Marker representing deletion or expiration |
| Counter | Special increment/decrement column |
| Index | Additional lookup structure |
| Secondary index | Index providing an alternate query path |
| Materialized view | Database-maintained alternate table representation |
| LWT | Conditional lightweight transaction |
| Compare-and-set | Update only if a condition matches |
| Linearizability | Strong guarantee about operation ordering and visibility |
| CDC | Change Data Capture |
| Preimage | Row state before a mutation |
| Postimage | Row state after a mutation |
| Checkpoint | Recorded position in a processing stream |
| At-least-once | Processing model where an event may be delivered repeatedly |
| Repository | Application abstraction for database operations |
| Connection pool | Reusable collection of connections |
| Prepared statement | Query prepared for repeated execution with bound parameters |
| Routing key | Partition-key data used to route requests |
| Backpressure | Control of incoming work under load |
| Circuit breaker | Pattern that temporarily stops calls to a failing dependency |
| Exponential backoff | Retry delays that increase exponentially |
| Jitter | Randomized variation in retry delays |
| Embedding | Numerical representation of content |
| Vector | Ordered numerical values |
| ANN | Approximate Nearest Neighbor |
| HNSW | Hierarchical Navigable Small World |
| Recall@K | Fraction of true nearest neighbors returned among top K |
| RAG | Retrieval-Augmented Generation |
| BM25 | Text relevance-ranking algorithm |
| Inverted index | Mapping from terms to documents |
| Hybrid search | Combination of lexical and vector retrieval |
| RRF | Reciprocal Rank Fusion |
| Tail latency | Latency of the slowest portion of requests |
| Read amplification | Extra work required to perform reads |
| Write amplification | Extra physical writing caused by logical mutations |
| Space amplification | Additional physical storage overhead |
| Benchmark | Controlled performance measurement |
| Baseline | Initial measurement used for comparison |
| Schema evolution | Gradual modification of database structure |
| Backfill | Populating new data structures from existing data |
| Fault injection | Deliberately introducing failures for testing |

---

# 🏁 CHAPTER 28 — MODULE COMPLETION CHECKLIST

## Data modeling

- [ ] Identify application entities.
- [ ] Identify access patterns.
- [ ] Design query-oriented tables.
- [ ] Understand denormalization.
- [ ] Design composite partition keys.
- [ ] Implement bucketing.
- [ ] Estimate partition sizes.
- [ ] Avoid hot partitions.
- [ ] Understand static columns.

## CQL engineering

- [ ] Write partition-key queries.
- [ ] Write clustering-range queries.
- [ ] Understand `IN`.
- [ ] Understand `LIMIT`.
- [ ] Understand `ALLOW FILTERING`.
- [ ] Implement pagination.
- [ ] Understand token queries.
- [ ] Implement partial updates.
- [ ] Understand upsert behavior.

## Advanced data types

- [ ] Use LIST.
- [ ] Use SET.
- [ ] Use MAP.
- [ ] Understand tuples.
- [ ] Create UDTs.
- [ ] Understand FROZEN.
- [ ] Use TTL.
- [ ] Understand counter restrictions.

## Advanced features

- [ ] Understand logged batches.
- [ ] Understand unlogged batches.
- [ ] Create appropriate indexes.
- [ ] Understand materialized views.
- [ ] Implement conditional updates.
- [ ] Enable CDC.
- [ ] Understand CDC retention.
- [ ] Design an idempotent CDC consumer.

## Python application engineering

- [ ] Connect through Python.
- [ ] Use prepared statements.
- [ ] Reuse database connections.
- [ ] Implement CRUD repositories.
- [ ] Handle timeouts.
- [ ] Understand retries.
- [ ] Implement backoff and jitter.
- [ ] Understand asynchronous execution.
- [ ] Write integration tests.

## Advanced retrieval

- [ ] Understand embeddings.
- [ ] Understand similarity measures.
- [ ] Understand ANN.
- [ ] Understand HNSW.
- [ ] Understand recall.
- [ ] Understand RAG.
- [ ] Understand BM25.
- [ ] Understand hybrid search.

## Performance engineering

- [ ] Measure throughput.
- [ ] Measure p50, p95, and p99 latency.
- [ ] Understand amplification.
- [ ] Understand compaction strategies.
- [ ] Understand compression.
- [ ] Run a benchmark.
- [ ] Investigate slow queries.
- [ ] Test schema migrations.

## Practical project

- [ ] Build user storage.
- [ ] Build conversation storage.
- [ ] Build message storage.
- [ ] Implement Python repositories.
- [ ] Implement TTL sessions.
- [ ] Enable CDC.
- [ ] Write integration tests.
- [ ] Document access patterns.
- [ ] Explain design trade-offs.

---

# 🦚 FINAL LESSON — THINK BEYOND THE QUERY

Let's finish with one complete example.

Your application sends a new message:

```text
Conversation ID: 100
Sender ID: 101
Message: "Hello!"
```

What should happen?

```text
             USER SENDS MESSAGE
                     |
                     v
               FASTAPI BACKEND
                     |
                     v
               VALIDATE REQUEST
                     |
                     v
              MESSAGE SERVICE
                     |
                     v
             PREPARED CQL QUERY
                     |
                     v
             SCYLLADB DRIVER
                     |
                     v
              COORDINATOR NODE
                     |
                     v
             PARTITION IDENTIFIED
                     |
                     v
             MESSAGE PERSISTED
                     |
           +---------+---------+
           |                   |
           v                   v
   BY CONVERSATION         BY SENDER
       TABLE                  TABLE
           |                   |
           +---------+---------+
                     |
                     v
                CDC EVENT
                     |
          +----------+----------+
          |                     |
          v                     v
    NOTIFICATION             ANALYTICS
       SERVICE                SERVICE
```

Now imagine the application times out.

You should ask:

- Did the database actually process the write?
- Is retrying safe?
- Are the operations idempotent?
- Could the duplicated tables become inconsistent?
- Can CDC help downstream systems?
- How will the application recover?

Imagine the message table becomes slow.

You should ask:

- Is the partition too large?
- Is the partition hot?
- Are too many SSTables involved?
- Is compaction falling behind?
- Is the driver routing correctly?
- Are requests being retried excessively?

Imagine you want to add semantic search.

You should ask:

- Which embedding model will generate vectors?
- What vector dimension does it produce?
- Which similarity measure is appropriate?
- Is ScyllaDB's vector-search capability available in the target deployment?
- What recall and latency are required?
- Would a specialized vector database be more suitable?

**That is the mindset we are building.**

A good engineer doesn't merely ask:

"Which CQL command should I write?"

A good engineer asks:

"Why is this the right data model? What will happen when the dataset grows? What happens when a node fails? How can I prove that this design meets the application's requirements?"

🌱 Understand the problem.  
🧠 Design the solution.  
💻 Implement it.  
🔬 Measure it.  
🛠️ Improve it.

And please, don't become the engineer who adds an index to every column, puts ten thousand records in one batch, and then blames the database. 😂❤️

**Module 02 is complete when you can design and implement an application data model, explain its trade-offs, and demonstrate its behavior through tests and measurements.**
