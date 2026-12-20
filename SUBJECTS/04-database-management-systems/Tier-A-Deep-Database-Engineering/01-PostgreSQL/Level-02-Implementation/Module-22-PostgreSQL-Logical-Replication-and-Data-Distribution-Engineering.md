# 🔄 Module 22 — PostgreSQL Logical Replication and Data Distribution Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `22-postgresql-logical-replication-and-data-distribution-engineering.md`

---

# 🎯 1. Mission Brief — Replicate Only What You Need!

Imagine DHritii has a university database containing these tables:

```text
university_db
│
├── students
├── teachers
├── courses
├── enrollments
├── payments
├── examination_results
├── attendance
├── audit_logs
└── internal_settings
```

Now suppose the university has three different systems:

1. 🎓 Student Portal — needs student and course information.
2. 📊 Analytics System — needs examination results and enrolment information.
3. 💳 Payment System — needs selected payment-related information.

Should we physically replicate the entire database to every system?

Not necessarily!

The analytics system might not need payment records, and the student portal certainly does not need internal database audit information.

What if PostgreSQL could publish changes from selected tables and let other databases subscribe to them?

That is the idea behind **logical replication**.

## 🧠 The big picture

```text
                UNIVERSITY DATABASE
                        |
             ┌──────────┼──────────┐
             |          |          |
             v          v          v
          STUDENTS    COURSES    RESULTS
             |          |          |
             └────┬─────┘          |
                  |                |
                  v                v
             PUBLICATION       PUBLICATION
                  |                |
                  v                v
             SUBSCRIBER        SUBSCRIBER
                  |                |
                  v                v
             STUDENT PORTAL   ANALYTICS DB
```

Instead of copying every physical database change, logical replication transfers selected logical data changes.

### 🎮 Our mission

By the end of this module, you should be able to:

- Understand logical replication architecture.
- Differentiate physical and logical replication.
- Explain publisher and subscriber.
- Create publications.
- Create subscriptions.
- Understand logical replication slots.
- Perform initial table synchronization.
- Understand replica identity.
- Replicate INSERT, UPDATE and DELETE operations.
- Understand row filters and column lists.
- Understand schema compatibility.
- Monitor logical replication.
- Troubleshoot replication failures.
- Understand conflict scenarios.
- Understand logical decoding.
- Design a multi-database data distribution system.

---

# 🧠 2. First Understand — What Does Logical Mean?

Let's understand the word *logical* before touching PostgreSQL.

Imagine a school library.

It has thousands of books.

A teacher wants to share only the science books with another school.

There are two possible approaches.

### Approach A — Copy the entire library

```text
        COMPLETE LIBRARY
               |
               v
        COPY EVERY BOOK
               |
               v
        SECOND LIBRARY
```

This resembles the idea of maintaining a physical copy of the entire database cluster.

### Approach B — Share selected books

```text
        COMPLETE LIBRARY
               |
               v
        SELECT SCIENCE BOOKS
               |
               v
        SHARE SELECTED BOOKS
               |
               v
        SECOND LIBRARY
```

This is closer to the idea of logical replication.

The publisher identifies which logical data changes should be published, and the subscriber receives those changes.

### What does logical replication actually transfer?

PostgreSQL decodes WAL into logical change information.

Instead of applying physical page-level changes directly to a physical standby, the subscriber applies logical row changes to its own tables.

For example:

```sql
INSERT INTO students(student_id, student_name)
VALUES (101, 'Aman');
```

The logical replication system can transmit the corresponding logical INSERT operation to a subscriber.

The subscriber applies that change to its corresponding table.

### Important distinction

Logical replication is not simply copying SQL statements from one server to another.

PostgreSQL uses logical decoding to interpret WAL changes and transmit logical replication messages.

---

# 🏗️ 3. Logical Replication Architecture

Logical replication introduces four important components:

1. Publisher.
2. Publication.
3. Subscription.
4. Subscriber.

Let's understand them individually.

## 3.1 Publisher

The publisher is the PostgreSQL database server that provides changes for replication.

Imagine the university database.

It contains student records, courses and examination results.

It publishes selected changes to other databases.

## 3.2 Publication

A publication defines which changes and tables are available for subscribers.

Think of it as a subscription catalogue.

Example:

```text
PUBLICATION: university_publication

Included tables:
    students
    courses
    examination_results
```

A publication can specify which DML operations are published.

## 3.3 Subscription

A subscription represents the subscriber's configuration for receiving changes from a publisher.

It contains information such as:

- Connection details.
- Publication names.
- Subscription options.
- Replication state.

## 3.4 Subscriber

The subscriber is the PostgreSQL database that receives and applies published changes.

It has corresponding tables that receive replicated rows.

### Complete architecture

```text
               PUBLISHER DATABASE
                       |
                       v
                 PUBLICATION
                       |
                       v
              LOGICAL DECODING
                       |
                       v
               LOGICAL CHANGES
                       |
                       v
                 SUBSCRIPTION
                       |
                       v
               SUBSCRIBER DATABASE
                       |
                       v
               APPLY CHANGES
```

### Memory trick 🧠

- **Publisher:** Who shares the data?
- **Publication:** What data is shared?
- **Subscription:** What does the receiver subscribe to?
- **Subscriber:** Who receives the data?

Simple enough to remember during an exam and a production incident. 😄

---

# ⚖️ 4. Physical Replication vs Logical Replication

This is one of the most important comparisons in PostgreSQL.

| Feature | Physical replication | Logical replication |
|---|---|---|
| Replication model | Physical WAL changes | Logical data changes |
| Main purpose | Physical standby | Selective data distribution |
| Replication scope | Physical cluster | Selected published data |
| Table selection | No individual table selection | Yes |
| Standby role | Physical standby | Independent subscriber database |
| Read/write behaviour | Standby normally read-only | Subscriber can have independent writes, subject to conflict risks |
| Initial setup | Physical base backup | Table synchronization |
| WAL mechanism | Physical WAL streaming | Logical decoding of WAL |
| Schema changes | Physical database changes are replicated through WAL | DDL is not automatically replicated |
| Typical use | High availability and disaster recovery | Data distribution and integration |

### Visual comparison

```text
PHYSICAL REPLICATION
────────────────────────────────

PRIMARY CLUSTER
      |
      v
 PHYSICAL WAL
      |
      v
 STANDBY CLUSTER


LOGICAL REPLICATION
────────────────────────────────

PUBLISHER DATABASE
      |
      v
 SELECTED TABLES
      |
      v
 LOGICAL CHANGES
      |
      v
 SUBSCRIBER DATABASE
```

### Important engineering lesson

Physical and logical replication solve different problems.

Logical replication is not a universal replacement for physical replication.

A production architecture may use both.

---

# 🧩 5. Understand the Data Flow — From INSERT to Subscriber

Let's follow one student's registration.

The application executes on the publisher:

```sql
INSERT INTO students(student_id, student_name, department)
VALUES (101, 'Aman', 'CSE');
```

Assume `students` is included in a publication.

What happens?

### Step-by-step visualisation

```text
STEP 1
APPLICATION INSERT
       |
       v
PUBLISHER DATABASE


STEP 2
WAL RECORD GENERATED
       |
       v
WAL STORAGE


STEP 3
LOGICAL DECODING
       |
       v
INTERPRET ROW CHANGE


STEP 4
LOGICAL REPLICATION STREAM
       |
       v
SUBSCRIBER CONNECTION


STEP 5
SUBSCRIBER APPLIES CHANGE
       |
       v
STUDENT ROW APPEARS
```

The publisher generates WAL as part of normal database operation.

Logical decoding interprets relevant WAL information into logical changes.

The logical replication worker transmits those changes to the subscriber.

The subscriber applies the changes to its corresponding table.

### Important distinction

Logical replication transfers logical row changes, not the original application request or arbitrary SQL statement text.

---

# ⚙️ 6. Prepare the Laboratory

We will create two independent PostgreSQL databases.

For this laboratory, assume two PostgreSQL servers.

| Property | Publisher | Subscriber |
|---|---|---|
| Address | `192.168.1.10` | `192.168.1.20` |
| Port | `5432` | `5432` |
| Database | `university_source` | `university_replica` |
| Role | Publisher | Subscriber |

These addresses are illustrative private-network addresses.

You can also use two separate PostgreSQL instances on one development machine if their ports and data directories are configured correctly.

### Check PostgreSQL version

On both servers:

```sql
SELECT version();
```

### Check database identity

```sql
SELECT current_database();
```

### Check WAL level on publisher

```sql
SHOW wal_level;
```

Logical replication requires:

```conf
wal_level = logical
```

### Additional publisher settings

```conf
max_replication_slots = 10
max_wal_senders = 10
```

These values are illustrative and should be sized for the actual workload.

### Why `wal_level = logical`?

Logical replication needs additional information in WAL to support logical decoding.

The `logical` level enables this functionality.

### Check configuration

```sql
SELECT
    name,
    setting,
    context,
    pending_restart
FROM pg_settings
WHERE name IN (
    'wal_level',
    'max_replication_slots',
    'max_wal_senders'
);
```

If `wal_level` changes, a PostgreSQL restart is required.

---

# 🔐 7. Create the Publisher Database and Tables

Connect to the publisher.

Create a test database if it does not already exist.

```sql
CREATE DATABASE university_source;
```

Connect to it:

```sql
\c university_source
```

Create a schema:

```sql
CREATE SCHEMA university;
```

Create the student table:

```sql
CREATE TABLE university.students (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    email TEXT UNIQUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

Create the courses table:

```sql
CREATE TABLE university.courses (
    course_id BIGINT PRIMARY KEY,
    course_name TEXT NOT NULL,
    credits INTEGER NOT NULL
);
```

Create the examination results table:

```sql
CREATE TABLE university.examination_results (
    result_id BIGINT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    marks NUMERIC(5,2) NOT NULL
);
```

Insert sample data:

```sql
INSERT INTO university.students
    (student_id, student_name, department, email)
VALUES
    (101, 'Aman', 'CSE', 'aman@example.test'),
    (102, 'Riya', 'ECE', 'riya@example.test'),
    (103, 'Kabir', 'CSE', 'kabir@example.test');
```

Insert courses:

```sql
INSERT INTO university.courses
    (course_id, course_name, credits)
VALUES
    (201, 'Data Structures', 4),
    (202, 'Database Management Systems', 4),
    (203, 'Operating Systems', 3);
```

Insert results:

```sql
INSERT INTO university.examination_results
    (result_id, student_id, course_id, marks)
VALUES
    (301, 101, 201, 87.50),
    (302, 102, 202, 91.00),
    (303, 103, 203, 78.00);
```

### Verify publisher data

```sql
SELECT *
FROM university.students
ORDER BY student_id;
```

We now have a publisher database containing three tables.

---

# 🧱 8. Create the Replication Role

The subscriber needs permission to connect to the publisher and access the required publication data.

Create a dedicated role:

```sql
CREATE ROLE logical_replication_user
WITH LOGIN REPLICATION PASSWORD 'Replace-With-Strong-Test-Password';
```

Verify:

```sql
SELECT
    rolname,
    rolcanlogin,
    rolreplication
FROM pg_roles
WHERE rolname = 'logical_replication_user';
```

### Important security principle

Use a dedicated replication role instead of your normal application account.

Protect its credentials and restrict its network access.

### Grant database connection permission

```sql
GRANT CONNECT
ON DATABASE university_source
TO logical_replication_user;
```

### Grant schema usage

```sql
GRANT USAGE
ON SCHEMA university
TO logical_replication_user;
```

### Grant SELECT on the published tables

```sql
GRANT SELECT
ON TABLE
    university.students,
    university.courses,
    university.examination_results
TO logical_replication_user;
```

These permissions are important for the initial table synchronization process.

The role also needs the appropriate replication connection permission.

---

# 🔒 9. Configure pg_hba.conf

Find the publisher's authentication configuration:

```sql
SHOW hba_file;
```

Add a rule similar to:

```conf
host university_source logical_replication_user 192.168.1.20/32 scram-sha-256
```

This permits the specified role to authenticate from the subscriber's address.

Reload configuration:

```sql
SELECT pg_reload_conf();
```

### Important distinction

The replication connection used for logical replication connects to a database.

This differs from the special physical replication connection form.

Do not confuse the database name in the logical replication connection with the special `replication` database field used in physical replication authentication rules.

---

# 📢 10. Create a Publication

Now we decide what the publisher shares.

Connect to `university_source`.

Create a publication:

```sql
CREATE PUBLICATION university_publication
FOR TABLE
    university.students,
    university.courses;
```

Congratulations! 🎉

You have created a publication containing two tables.

### Visualisation

```text
UNIVERSITY_SOURCE
       |
       |
       ├── students
       |
       ├── courses
       |
       └── examination_results
                |
                v
         PUBLICATION
                |
          ┌─────┴─────┐
          |           |
          v           v
       students    courses
```

The `examination_results` table is not included.

Therefore, its changes are not published by this publication.

### Inspect publications

```sql
SELECT *
FROM pg_publication;
```

### Inspect published tables

```sql
SELECT *
FROM pg_publication_tables;
```

### Important detail

A publication belongs to a particular database.

It is not a cluster-wide publication that automatically covers every database.

### Publish all tables

PostgreSQL also supports:

```sql
CREATE PUBLICATION all_tables_publication
FOR ALL TABLES;
```

This requires the appropriate privileges.

It publishes eligible tables in the current database, subject to PostgreSQL's publication rules.

Use it carefully because it can expose much more data than intended.

---

# 🔄 11. What Operations Can a Publication Include?

A publication can specify which DML operations are published.

The available operation categories are:

- INSERT
- UPDATE
- DELETE
- TRUNCATE

Example:

```sql
CREATE PUBLICATION insert_update_publication
FOR TABLE university.students
WITH (
    publish = 'insert, update'
);
```

This publication includes INSERT and UPDATE changes for the specified table.

It does not publish DELETE or TRUNCATE operations.

### Visualisation

```text
STUDENT TABLE
     |
     ├── INSERT   ✅
     |
     ├── UPDATE   ✅
     |
     ├── DELETE   ❌
     |
     └── TRUNCATE ❌
```

### Important warning

If a publisher deletes a row but the publication does not publish DELETE operations, the subscriber does not receive that deletion through this publication.

The subscriber can therefore retain rows that no longer exist on the publisher.

Publication operation selection must match the intended data consistency model.

---

# 🧱 12. Prepare the Subscriber Database

Now move to the subscriber server.

Create a database:

```sql
CREATE DATABASE university_replica;
```

Connect:

```sql
\c university_replica
```

Create the schema:

```sql
CREATE SCHEMA university;
```

Create matching tables:

```sql
CREATE TABLE university.students (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    email TEXT UNIQUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

```sql
CREATE TABLE university.courses (
    course_id BIGINT PRIMARY KEY,
    course_name TEXT NOT NULL,
    credits INTEGER NOT NULL
);
```

### Why do we create tables first?

A subscription normally expects corresponding target tables to exist.

Logical replication does not automatically reproduce every aspect of the publisher's schema.

It replicates logical data changes into compatible subscriber tables.

### Important distinction

The subscriber's table structure must be compatible with the replicated data.

However, the subscriber can have additional local structures in supported configurations.

---

# 🔗 13. Create a Subscription

Now comes the exciting part.

Connect to the subscriber database.

Create a subscription:

```sql
CREATE SUBSCRIPTION university_subscription
CONNECTION
'host=192.168.1.10
 port=5432
 dbname=university_source
 user=logical_replication_user
 password=REPLACE_ME'
PUBLICATION university_publication;
```

This is an illustrative command.

For production, use protected credential handling and avoid exposing passwords in shell history, SQL logs or source control.

### What happens after subscription creation?

PostgreSQL normally performs two important activities:

1. Initial table synchronization.
2. Continuous replication of subsequent changes.

### Visualisation

```text
PUBLISHER
    |
    v
PUBLICATION
    |
    v
SUBSCRIPTION CREATED
    |
    v
INITIAL TABLE SYNCHRONIZATION
    |
    v
COPY EXISTING ROWS
    |
    v
STREAM NEW CHANGES
    |
    v
SUBSCRIBER UPDATED
```

### Important detail

Initial table synchronization and continuous replication are separate stages.

The initial copy establishes the subscriber's starting data.

Subsequent logical changes keep it updated.

---

# 📦 14. Initial Table Synchronization

Imagine the publisher already has 100,000 student records.

The subscriber's table is empty.

If logical replication only transferred changes occurring after subscription creation, the subscriber would never receive the old records.

Therefore, PostgreSQL performs an initial table synchronization.

### Visualisation

```text
PUBLISHER TABLE
       |
       v
100,000 EXISTING ROWS
       |
       v
INITIAL COPY
       |
       v
SUBSCRIBER TABLE
       |
       v
100,000 ROWS
```

After initial synchronization, ongoing changes are applied.

### Important concept

PostgreSQL uses synchronization workers for initial table synchronization.

The subscription's replication process also coordinates ongoing changes so that the subscriber reaches a consistent starting point.

### Inspect subscription tables

On the subscriber:

```sql
SELECT *
FROM pg_subscription_rel;
```

The exact internal states and details depend on the PostgreSQL version.

### Verify copied data

```sql
SELECT COUNT(*)
FROM university.students;
```

And:

```sql
SELECT COUNT(*)
FROM university.courses;
```

Compare with the publisher.

---

# 🧪 15. First Logical Replication Test

Now we will verify the complete system.

On the publisher:

```sql
INSERT INTO university.students
    (student_id, student_name, department, email)
VALUES
    (104, 'Neha', 'CSE', 'neha@example.test');
```

On the subscriber:

```sql
SELECT *
FROM university.students
WHERE student_id = 104;
```

If replication is healthy, the new row will appear.

### Test UPDATE

On the publisher:

```sql
UPDATE university.students
SET department = 'Information Technology'
WHERE student_id = 104;
```

On the subscriber:

```sql
SELECT *
FROM university.students
WHERE student_id = 104;
```

### Test DELETE

Our first publication includes the default DML operations.

On the publisher:

```sql
DELETE FROM university.students
WHERE student_id = 104;
```

On the subscriber:

```sql
SELECT *
FROM university.students
WHERE student_id = 104;
```

The row should disappear after the subscriber applies the DELETE change.

### Test a table that is not published

On the publisher:

```sql
INSERT INTO university.examination_results
    (result_id, student_id, course_id, marks)
VALUES
    (304, 101, 202, 95.00);
```

The subscriber will not receive this row through `university_publication` because the examination results table was not included.

This demonstrates selective replication.

---

# 🧠 16. Replica Identity — Why Does PostgreSQL Need It?

This is one of the most important logical replication concepts.

Imagine a publisher has this table:

```sql
CREATE TABLE university.student_notes (
    note_id BIGINT,
    student_name TEXT,
    note TEXT
);
```

Suppose the publisher executes:

```sql
UPDATE university.student_notes
SET note = 'Updated note'
WHERE note_id = 10;
```

How will the subscriber identify which row must be updated?

It needs a way to identify the old row.

This is called **replica identity**.

### Simple analogy

Imagine a school has 500 students named Aman.

If you tell the office:

"Update Aman’s record."

Which Aman?

You need a unique identifier, such as a student ID.

Replica identity provides the information PostgreSQL needs to identify rows for logical replication.

### Default replica identity

PostgreSQL normally uses the table's primary key as replica identity when one exists.

For tables without a primary key, the default replica identity is generally insufficient for UPDATE and DELETE replication.

### Inspect replica identity

```sql
SELECT
    c.relname,
    c.relreplident
FROM pg_class AS c
JOIN pg_namespace AS n
    ON n.oid = c.relnamespace
WHERE n.nspname = 'university'
  AND c.relkind = 'r';
```

Common values include:

| Value | Meaning |
|---|---|
| `d` | Default |
| `n` | Nothing |
| `f` | Full |
| `i` | Using an index |

### Configure REPLICA IDENTITY USING INDEX

Create a suitable unique index:

```sql
CREATE UNIQUE INDEX student_notes_replica_key
ON university.student_notes(note_id);
```

Then:

```sql
ALTER TABLE university.student_notes
REPLICA IDENTITY USING INDEX student_notes_replica_key;
```

The index must satisfy PostgreSQL's requirements for replica identity.

### Configure REPLICA IDENTITY FULL

```sql
ALTER TABLE university.student_notes
REPLICA IDENTITY FULL;
```

This instructs PostgreSQL to use the old row's full column values as replica identity information.

### Important trade-off

FULL can increase WAL and replication message volume, especially for wide rows.

A suitable primary key or unique replica identity index is generally preferable.

### Critical principle

For logical replication, row identification is essential for UPDATE and DELETE operations.

---

# 🔄 17. What Happens When the Subscriber Already Has Data?

Suppose the publisher contains:

| student_id | student_name |
|---|---|
| 101 | Aman |
| 102 | Riya |

The subscriber already contains:

| student_id | student_name |
|---|---|
| 101 | Existing Aman |

Now the subscription starts its initial synchronization.

What happens?

The initial copy can encounter an existing primary-key conflict.

Logical replication does not automatically merge arbitrary conflicting data.

### Possible consequences

- Initial synchronization can fail.
- Replication can stop applying changes.
- Manual reconciliation may be required.

### Professional practice

Prepare the subscriber's tables correctly before initial synchronization.

Do not assume that creating a subscription safely merges two independently populated databases.

---

# 🧩 18. Row Filters — Replicate Only Selected Rows

Now let's make logical replication more interesting.

Suppose the university has students from multiple departments.

The analytics system only needs CSE students.

Can we publish only selected rows?

Yes, PostgreSQL supports row filters in publications.

Example:

```sql
CREATE PUBLICATION cse_students_publication
FOR TABLE university.students
WHERE (department = 'CSE');
```

This publication includes rows satisfying the filter.

### Visualisation

```text
             STUDENTS TABLE
                    |
        ┌───────────┼───────────┐
        |           |           |
        v           v           v
       CSE         ECE          ME
        |           |           |
        v           X           X
    PUBLISHED
```

### Important behaviour

The row filter determines which rows are published according to the publication rules.

For UPDATE and DELETE operations, the old and new row values matter.

A change that moves a row into or out of the filter can have different replication effects.

For example:

```sql
UPDATE university.students
SET department = 'ECE'
WHERE student_id = 101;
```

If the row previously matched the CSE filter but no longer does, the subscriber needs to reflect that the row is no longer part of the published dataset.

PostgreSQL's logical replication protocol and publication semantics handle these transitions.

### Important version note

Row filters were introduced in PostgreSQL 15.

Check your server version before using them.

---

# 🧩 19. Column Lists — Replicate Only Selected Columns

PostgreSQL also supports publication column lists.

Suppose the original table contains:

```text
students
│
├── student_id
├── student_name
├── department
├── email
├── phone_number
└── internal_notes
```

The analytics system only needs:

- student_id
- student_name
- department

A publication can specify a column list.

Example:

```sql
CREATE PUBLICATION student_public_data
FOR TABLE university.students (
    student_id,
    student_name,
    department
);
```

### Visualisation

```text
SOURCE TABLE
    |
    ├── student_id       ✅
    ├── student_name     ✅
    ├── department       ✅
    ├── email            ❌
    ├── phone_number     ❌
    └── internal_notes   ❌
             |
             v
      SELECTED COLUMNS
             |
             v
         SUBSCRIBER
```

### Important limitations

- Column lists were introduced in PostgreSQL 15.
- The subscriber must have compatible columns for the published data.
- UPDATE and DELETE replication have additional requirements involving replica identity.
- A column list is not a replacement for proper access control.
- Publication filtering must be reviewed carefully when sensitive information is involved.

### Engineering principle

Data minimisation is a useful architectural goal.

Replicate only the information the receiving system genuinely needs.

---

# 🧠 20. Logical Replication Slots

Remember replication slots from Module 21?

They are important here too.

Logical replication uses logical replication slots to retain WAL needed by logical decoding and the subscriber.

### Visualisation

```text
             PUBLISHER
                 |
                 v
               WAL
                 |
                 v
          LOGICAL SLOT
                 |
                 v
         LOGICAL DECODING
                 |
                 v
         SUBSCRIBER STREAM
```

### Why are logical slots necessary?

Suppose the subscriber disconnects.

The publisher continues generating WAL.

The subscriber needs to resume from the correct logical replication position.

The logical replication slot helps retain the required WAL and track decoding progress.

### Inspect replication slots

```sql
SELECT
    slot_name,
    slot_type,
    database,
    active,
    restart_lsn,
    confirmed_flush_lsn
FROM pg_replication_slots;
```

Logical replication slots normally have:

```text
slot_type = logical
```

### Important fields

| Field | Meaning |
|---|---|
| `slot_name` | Slot identifier |
| `slot_type` | Physical or logical |
| `database` | Associated database for a logical slot |
| `active` | Whether a consumer is connected |
| `restart_lsn` | Oldest WAL position still required |
| `confirmed_flush_lsn` | Consumer-confirmed logical progress |

### Why can this become dangerous?

An abandoned logical replication slot can retain WAL.

```text
SUBSCRIBER DISCONNECTED
          |
          v
SLOT RETAINS WAL
          |
          v
WAL DIRECTORY GROWS
          |
          v
DISK SPACE DECREASES
          |
          v
POTENTIAL OUTAGE
```

### Professional rule

Monitor logical slots, WAL retention and inactive subscriptions.

Never manually delete WAL files to solve a replication-slot problem.

---

# 🧭 21. How Does Logical Decoding Work?

Now let's explore the mechanism underneath logical replication.

PostgreSQL writes WAL records as database changes occur.

Logical decoding interprets relevant WAL information into a logical representation of changes.

### Simplified pipeline

```text
SQL CHANGE
    |
    v
WAL RECORDS
    |
    v
LOGICAL DECODING
    |
    v
LOGICAL CHANGE EVENTS
    |
    v
OUTPUT PLUGIN
    |
    v
LOGICAL REPLICATION CLIENT
```

### What is an output plugin?

An output plugin translates decoded database changes into a particular logical output format.

PostgreSQL's built-in logical replication uses its own logical replication output mechanism.

Other logical decoding consumers can use supported output plugins.

### Why is this important?

Logical decoding is not only useful for built-in logical replication.

It can support other data integration architectures.

Examples include:

- Change Data Capture (CDC).
- Event-driven data pipelines.
- Search index synchronisation.
- Data warehouse ingestion.
- External streaming systems.

### Important distinction

Logical decoding is a lower-level capability.

Logical replication is a built-in PostgreSQL feature that uses logical decoding for publisher–subscriber data replication.

---

# 🧪 22. Explore Logical Decoding Using a Test Slot

This is an advanced laboratory.

Use a disposable database.

Create a logical decoding slot with the built-in `pgoutput` plugin:

```sql
SELECT *
FROM pg_create_logical_replication_slot(
    'logical_lab_slot',
    'pgoutput'
);
```

Inspect:

```sql
SELECT *
FROM pg_replication_slots
WHERE slot_name = 'logical_lab_slot';
```

### Important warning

Creating a logical slot does not automatically create a normal table subscription.

The slot must be consumed by an appropriate logical replication client or protocol workflow.

Do not create abandoned slots on a production system.

They can retain WAL.

### Further exploration

PostgreSQL provides tools such as:

- `pg_recvlogical`
- `pg_logical_slot_get_changes`
- `pg_logical_slot_peek_changes`

The exact output depends on the selected output plugin and decoding configuration.

For a `pgoutput` slot, use a compatible logical replication protocol client rather than assuming generic textual decoding functions will return ordinary SQL statements.

---

# ⚙️ 23. Logical Replication Worker Architecture

Logical replication uses background workers to manage replication tasks.

Important worker categories include:

- Apply worker.
- Table synchronization worker.
- Parallel apply workers in supported configurations.

### Apply worker

The apply worker receives logical changes and applies them to subscriber tables.

### Table synchronization worker

It helps perform initial table synchronization for a table.

### Parallel apply

PostgreSQL supports parallel logical replication apply in applicable configurations and versions.

Parallelism can improve throughput, but it also introduces scheduling and ordering considerations.

### Visualisation

```text
               SUBSCRIPTION
                    |
                    v
               APPLY WORKER
                    |
          ┌─────────┼─────────┐
          |         |         |
          v         v         v
       TABLE A   TABLE B   TABLE C
          |         |         |
          v         v         v
       APPLIED   APPLIED   APPLIED
```

This is a conceptual illustration rather than a guarantee that every table always has an independent worker.

### Inspect worker activity

On the subscriber:

```sql
SELECT
    pid,
    backend_type,
    application_name,
    state,
    wait_event_type,
    wait_event
FROM pg_stat_activity
WHERE backend_type ILIKE '%logical%';
```

Available backend types and details vary by PostgreSQL version.

---

# 📊 24. Monitor Logical Replication

Logical replication must be monitored from both publisher and subscriber.

## 24.1 Publisher — Publications

```sql
SELECT *
FROM pg_publication;
```

```sql
SELECT *
FROM pg_publication_tables;
```

## 24.2 Publisher — Logical replication slots

```sql
SELECT
    slot_name,
    slot_type,
    database,
    active,
    restart_lsn,
    confirmed_flush_lsn
FROM pg_replication_slots
WHERE slot_type = 'logical';
```

## 24.3 Subscriber — Subscriptions

```sql
SELECT *
FROM pg_subscription;
```

## 24.4 Subscriber — Subscription statistics

```sql
SELECT *
FROM pg_stat_subscription;
```

## 24.5 Subscriber — Table synchronization

```sql
SELECT *
FROM pg_subscription_rel;
```

### What should you monitor?

| Metric or state | Why it matters |
|---|---|
| Subscription enabled | Whether replication is enabled |
| Apply worker state | Whether changes are being applied |
| Slot activity | Whether the consumer is connected |
| Confirmed flush LSN | Logical progress acknowledged by consumer |
| Table synchronization state | Whether initial copy is complete |
| WAL retention | Risk of disk exhaustion |
| Replication errors | Data application may be blocked |
| Subscriber conflicts | Changes may fail to apply |

### Important lesson

A subscription can exist while replication is not progressing.

Always inspect its state and logs rather than checking only whether the subscription object exists.

---

# ⚠️ 25. What Happens If Subscriber and Publisher Data Conflict?

Logical replication does not automatically merge arbitrary conflicting changes.

Imagine the publisher contains:

```text
student_id = 101
student_name = Aman
```

The subscriber independently inserts:

```text
student_id = 101
student_name = Riya
```

Now the publisher sends an INSERT for student ID 101.

The subscriber encounters a primary-key conflict.

### What can happen?

The apply operation can fail.

The subscription may stop progressing until the conflict is resolved.

### Important principle

For a standard single-publisher, single-subscriber replication design, avoid independently modifying replicated rows on the subscriber.

### Common architecture

```text
PUBLISHER
    |
    v
REPLICATED TABLES
    |
    v
SUBSCRIBER
    |
    v
READ-ONLY APPLICATION USE
```

If the subscriber also needs local writes, design a deliberate data ownership and conflict strategy.

Do not assume PostgreSQL automatically resolves simultaneous writes from multiple publishers.

---

# 🔄 26. Can We Replicate Changes in Both Directions?

This is a common question.

Can Server A publish to Server B while Server B also publishes to Server A?

It is possible to configure bidirectional logical replication patterns, but that does not automatically make them safe multi-primary systems.

### Why?

Imagine both systems update the same student record.

```text
SERVER A                 SERVER B
   |                         |
   v                         v
MARKS = 90               MARKS = 95
   |                         |
   └──────────┬──────────────┘
              |
              v
        CONFLICT
```

PostgreSQL logical replication does not provide a general automatic conflict-resolution system for arbitrary multi-writer updates.

You need deliberate strategies for:

- Data ownership.
- Conflict detection.
- Unique identifier generation.
- Loop prevention.
- Conflict resolution.
- Transaction ordering.
- Failure recovery.

### Professional recommendation

For most beginner and intermediate systems, begin with one authoritative publisher per replicated dataset.

Move toward multi-writer architecture only when the conflict model is explicitly designed and tested.

---

# 🧱 27. Schema Changes and DDL Replication

This is a very important production topic.

Suppose the publisher executes:

```sql
ALTER TABLE university.students
ADD COLUMN phone_number TEXT;
```

Will this DDL automatically appear on the subscriber?

**No.**

PostgreSQL logical replication does not automatically replicate ordinary schema changes as DDL.

The subscriber's schema must be managed separately.

### Visualisation

```text
PUBLISHER
    |
    | ALTER TABLE
    v
NEW COLUMN CREATED


SUBSCRIBER
    |
    v
OLD TABLE STRUCTURE
```

Now the schemas are different.

Depending on the change and subsequent replicated data, replication may fail or produce unexpected behaviour.

### Professional migration strategy

Use a coordinated schema migration.

For example:

**Phase 1 — Expand**

Add a compatible nullable column to the subscriber and publisher using a controlled migration process.

**Phase 2 — Verify**

Ensure both schemas are compatible.

**Phase 3 — Deploy application changes**

Update applications to use the new column safely.

**Phase 4 — Contract**

Remove obsolete structures only after all dependent systems have migrated.

### Important principle

Schema migrations and logical replication must be coordinated.

Do not treat DDL as automatically replicated.

---

# 🔢 28. Why Sequence Values Need Special Attention

PostgreSQL identity columns and serial columns commonly use sequences.

Consider:

```sql
CREATE TABLE university.sequence_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT
);
```

When an INSERT occurs, PostgreSQL generates an identifier using an identity sequence.

However, logical replication of table rows does not automatically replicate the corresponding sequence state.

### Why does this matter?

Imagine the publisher has generated IDs up to 500.

The subscriber has received rows through logical replication.

But its local sequence state may not have advanced to the same position.

If the subscriber begins inserting independently, it could generate a conflicting ID.

### Engineering principle

If the subscriber will accept local writes, sequence and identifier generation must be managed deliberately.

Possible approaches include:

- Explicit sequence synchronisation.
- Separate identifier ranges.
- UUID-based identifiers.
- Application-generated unique IDs.
- A central ID-generation service.

For a read-only subscriber, sequence state is often not operationally important.

---

# 🧠 29. Logical Replication and Truncate

PostgreSQL publications can include TRUNCATE operations.

For example:

```sql
CREATE PUBLICATION truncate_publication
FOR TABLE university.students
WITH (
    publish = 'insert, update, delete, truncate'
);
```

A TRUNCATE on the publisher can be replicated when included in the publication and supported by the applicable subscriber configuration.

### Important caution

TRUNCATE is a bulk operation.

It is not equivalent to a normal row-by-row DELETE.

Be extremely careful when publishing it to production subscribers.

### Example

On the publisher:

```sql
TRUNCATE TABLE university.students;
```

If TRUNCATE is published and the subscription is configured appropriately, the subscriber's corresponding table is also truncated.

---

# 🏗️ 30. Replication Filtering and Data Distribution Architecture

Now let's combine what we have learned.

Imagine DHritii has:

- One central university database.
- A student portal database.
- An analytics database.
- A reporting database.

### Proposed architecture

```text
                  CENTRAL PUBLISHER
                         |
              ┌──────────┼──────────┐
              |          |          |
              v          v          v
          PUBLICATION A PUBLICATION B PUBLICATION C
              |          |          |
              v          v          v
          STUDENT DB  ANALYTICS DB REPORTING DB
```

### Example data allocation

| Subscriber | Required data |
|---|---|
| Student portal | Students and courses |
| Analytics | Students and examination results |
| Reporting | Courses and aggregated reporting source tables |

### Important architectural decision

Not every subscriber should receive every table.

Data distribution should be based on:

- Business requirements.
- Data ownership.
- Security.
- Consistency requirements.
- Network capacity.
- Update frequency.
- Operational complexity.

### Security reminder

A publication filter is not a substitute for a complete data security strategy.

Protect network access, roles, credentials and subscriber access independently.

---

# 🧪 31. Practical Laboratory — Row Filtering

Use a disposable publisher and subscriber.

Create a publication:

```sql
CREATE PUBLICATION cse_only_publication
FOR TABLE university.students
WHERE (department = 'CSE');
```

Create a corresponding subscriber table.

Create a subscription for the publication.

Verify initial data.

Then insert a CSE student:

```sql
INSERT INTO university.students
    (student_id, student_name, department)
VALUES
    (105, 'Arjun', 'CSE');
```

Check the subscriber.

Then insert an ECE student:

```sql
INSERT INTO university.students
    (student_id, student_name, department)
VALUES
    (106, 'Meera', 'ECE');
```

Check the subscriber again.

### Expected observation

The subscriber should receive the row matching the publication filter, not the unrelated ECE row.

### Experiment

Update a published student's department from CSE to ECE.

Observe how the subscriber reflects the row leaving the published dataset.

Document the result.

---

# 🧪 32. Practical Laboratory — Column List

On the publisher, create a publication that includes selected columns.

```sql
CREATE PUBLICATION public_student_columns
FOR TABLE university.students (
    student_id,
    student_name,
    department
);
```

Create a compatible subscriber table.

Create a subscription.

Inspect the replicated values.

### Your challenge

Add a new source column named `internal_notes`.

Verify that the column is not automatically added to the subscriber's schema.

Document how the source and subscriber schema must be coordinated.

---

# 🧪 33. Practical Laboratory — Logical Replication Failure Investigation

In a disposable environment, investigate these scenarios.

| Scenario | Investigation |
|---|---|
| Publisher unreachable | Network and connection configuration |
| Incorrect password | Role and authentication |
| Publication missing | Publication metadata |
| Subscriber table missing | Schema preparation |
| Primary-key conflict | Subscriber data reconciliation |
| Missing replica identity | Table replica identity |
| Slot inactive | Subscription connection |
| WAL accumulation | Slot retention and consumer health |
| DDL mismatch | Schema migration |
| Subscription disabled | Subscription configuration |

### Useful commands

Inspect publications:

```sql
SELECT *
FROM pg_publication;
```

Inspect subscriptions:

```sql
SELECT *
FROM pg_subscription;
```

Inspect slots:

```sql
SELECT *
FROM pg_replication_slots;
```

Inspect subscription statistics:

```sql
SELECT *
FROM pg_stat_subscription;
```

Inspect table synchronization:

```sql
SELECT *
FROM pg_subscription_rel;
```

Review PostgreSQL server logs for the actual failure reason.

---

# 🏭 34. Industry Case Study — DHritii Data Distribution

Imagine DHritii's learning platform has grown.

Its central PostgreSQL database stores:

- User accounts.
- Course information.
- Student enrolments.
- Examination results.
- Payments.
- Learning activity.

Different systems need different subsets of information.

### Architecture

```text
                    DHritii CORE
                         |
                         v
                    PUBLISHER DB
                         |
           ┌─────────────┼─────────────┐
           |             |             |
           v             v             v
      PUBLICATION 1 PUBLICATION 2 PUBLICATION 3
           |             |             |
           v             v             v
      STUDENT DB    ANALYTICS DB   REPORTING DB
```

### Data responsibilities

| System | Responsibility |
|---|---|
| Core publisher | Authoritative application data |
| Student database | Selected student-facing data |
| Analytics database | Analytical data ingestion |
| Reporting database | Reporting-oriented data |

### Important engineering decisions

1. Which database owns each record?
2. Which tables should be published?
3. Which columns are sensitive?
4. What replication lag is acceptable?
5. How will DDL changes be coordinated?
6. How will subscriber conflicts be handled?
7. What happens if a subscriber disconnects?
8. How will logical slots be monitored?
9. How will data correctness be verified?
10. How will the architecture recover from a failed migration?

### Success condition

A good data distribution architecture should deliver only the data required by each system while preserving clear ownership and predictable consistency behaviour.

---

# ⚠️ 35. Common Logical Replication Mistakes

| Mistake | Consequence | Better approach |
|---|---|---|
| Assuming DDL replicates | Schema mismatch | Coordinate migrations |
| Missing primary key | UPDATE/DELETE replication problems | Configure suitable replica identity |
| Existing conflicting subscriber rows | Initial copy or apply failure | Prepare subscriber carefully |
| Ignoring logical slots | WAL retention and disk exhaustion | Monitor slots |
| Publishing every table unnecessarily | Excessive data exposure | Use selective publications |
| Ignoring row filters | Incorrect subscriber dataset | Test filter transitions |
| Assuming sequence state replicates | Potential duplicate identifiers | Synchronise or redesign ID generation |
| Independent subscriber writes | Conflicts | Define ownership |
| Assuming multi-master is automatic | Divergent data | Design conflict management |
| Ignoring worker status | Silent replication delay | Monitor subscription statistics |
| Treating replication as backup | Data loss risk | Maintain independent backups |

---

# 🔐 36. Production Security Checklist

Logical replication can expose important business data.

Apply these controls:

- Dedicated replication accounts.
- Strong password authentication.
- TLS for untrusted networks.
- Restricted `pg_hba.conf` rules.
- Appropriate publication privileges.
- Subscriber access controls.
- Protected connection credentials.
- Monitoring for unexpected replication connections.
- Least-privilege database access.
- Independent backup and recovery strategy.

### Important reminder

If a publication includes a sensitive column, the subscriber can receive that information.

Design publications as data-sharing boundaries, not as a replacement for complete database security.

---

# 📝 37. AKTU Examination Preparation

## Important theory questions

### Q1. Define logical replication.

Logical replication is a PostgreSQL mechanism that transfers selected logical data changes from a publisher to a subscriber.

### Q2. What is a publisher?

A publisher is the PostgreSQL database that makes selected changes available for replication.

### Q3. What is a publication?

A publication defines which tables and DML operations are available for logical replication.

### Q4. What is a subscriber?

A subscriber is the PostgreSQL database that receives and applies published changes.

### Q5. What is a subscription?

A subscription defines the subscriber's connection and configuration for receiving published changes.

### Q6. What is logical decoding?

Logical decoding interprets WAL information and produces a logical representation of database changes.

### Q7. What is replica identity?

Replica identity identifies the information PostgreSQL uses to locate rows for UPDATE and DELETE replication.

### Q8. What is initial table synchronization?

It is the process of copying existing table data to the subscriber before ongoing changes are applied.

### Q9. Does logical replication automatically replicate DDL?

No, ordinary DDL changes are not automatically replicated.

### Q10. Does logical replication automatically replicate sequence state?

No, sequence state is not automatically replicated as normal table-row changes.

### Q11. What is a logical replication slot?

A logical replication slot tracks decoding progress and retains required WAL for a logical replication consumer.

### Q12. Differentiate physical and logical replication.

Physical replication transfers physical WAL-level changes to maintain a physical standby, whereas logical replication transfers selected logical data changes to a subscriber.

---

# 🧠 38. GATE-Style Conceptual Questions

**Q1.** Which PostgreSQL WAL level is required for logical replication?

**Answer:** `logical`.

**Q2.** Which object specifies the tables available for logical replication?

**Answer:** Publication.

**Q3.** Which object receives published changes?

**Answer:** Subscription.

**Q4.** What identifies rows for logical UPDATE and DELETE replication?

**Answer:** Replica identity.

**Q5.** Does PostgreSQL logical replication automatically replicate DDL?

**Answer:** No.

**Q6.** Does logical replication automatically copy sequence state?

**Answer:** No.

**Q7.** What is the purpose of initial table synchronization?

**Answer:** To copy existing table data to the subscriber.

**Q8.** Can logical replication publish selected tables?

**Answer:** Yes.

**Q9.** Can a publication include only selected DML operations?

**Answer:** Yes.

**Q10.** What is the purpose of a logical replication slot?

**Answer:** To maintain logical decoding progress and retain required WAL.

**Q11.** Is logical replication equivalent to automatic multi-master replication?

**Answer:** No.

**Q12.** Does a publication belong to an individual PostgreSQL database?

**Answer:** Yes.

---

# 🧠 39. Knowledge Check

Try these before checking the answer key. 😈

### Question 1

Which PostgreSQL feature defines what data is published?

A. Subscription  
B. Publication  
C. Replication slot  
D. Checkpoint

### Question 2

Which object receives published changes?

A. Publisher  
B. Publication  
C. Subscriber  
D. Checkpointer

### Question 3

Which WAL level supports logical replication?

A. Minimal  
B. Replica  
C. Logical  
D. Archive

### Question 4

Which feature helps identify rows for UPDATE and DELETE replication?

A. Replica identity  
B. Checkpoint  
C. VACUUM  
D. Sequence cache

### Question 5

Does logical replication automatically replicate ordinary DDL?

A. Yes  
B. No

### Question 6

What is the purpose of initial table synchronization?

A. Delete publisher data  
B. Copy existing table data  
C. Reset all sequences  
D. Create a new primary

### Question 7

Does logical replication automatically replicate sequence state?

A. Yes  
B. No

### Question 8

What can happen if a subscriber already has conflicting primary-key values during initial synchronization?

A. Automatic merge is guaranteed  
B. Replication can fail  
C. Publisher shuts down  
D. WAL is deleted

### Question 9

Can publications support row filters in PostgreSQL 15 and later?

A. Yes  
B. No

### Question 10

Does logical replication automatically provide general multi-master conflict resolution?

A. Yes  
B. No

### Question 11

Which system view provides subscription information?

A. `pg_subscription`  
B. `pg_database`  
C. `pg_settings`  
D. `pg_tablespace`

### Question 12

What can happen when an abandoned logical replication slot retains WAL?

A. Disk usage can grow  
B. All indexes disappear  
C. Database automatically shrinks  
D. SQL syntax changes

**Answer key:** 1-B, 2-C, 3-C, 4-A, 5-B, 6-B, 7-B, 8-B, 9-A, 10-B, 11-A, 12-A.

---

# 🧪 40. Independent Engineering Challenges

## Beginner Challenges

1. Explain publisher and subscriber.
2. Explain publication and subscription.
3. Differentiate physical and logical replication.
4. Explain logical decoding.
5. Create a publication.
6. Create a subscription.
7. Inspect `pg_publication`.
8. Inspect `pg_subscription`.

## Intermediate Challenges

9. Configure logical replication between two PostgreSQL instances.
10. Replicate selected tables.
11. Test INSERT, UPDATE and DELETE.
12. Configure row filters.
13. Configure column lists.
14. Understand replica identity.
15. Inspect logical replication slots.
16. Monitor subscription progress.
17. Coordinate a schema migration.

## Advanced Challenges

18. Investigate initial synchronization failures.
19. Reproduce a primary-key conflict in a disposable environment.
20. Investigate WAL retention from an inactive slot.
21. Explore logical decoding.
22. Compare physical and logical replication under different workloads.
23. Design a read-only analytics subscriber.
24. Design a multi-database data distribution architecture.

## Professional Challenge — DHritii Logical Data Distribution Lab

Build a small data distribution system.

### Requirements

- One publisher database.
- At least two subscriber databases.
- Dedicated replication role.
- Multiple publications.
- Selective table replication.
- Row filtering.
- Column-list experiment.
- Logical replication monitoring.
- Slot monitoring.
- Schema migration procedure.
- Conflict investigation.
- Data validation.

### Suggested topology

```text
              DHritii PUBLISHER
                      |
          ┌───────────┴───────────┐
          |                       |
          v                       v
     PUBLICATION A           PUBLICATION B
          |                       |
          v                       v
     STUDENT DB              ANALYTICS DB
```

### Required evidence

- Publisher configuration.
- Subscriber configuration.
- Publication definitions.
- Subscription definitions.
- Initial synchronization results.
- INSERT/UPDATE/DELETE test results.
- Row-filter test results.
- Replica identity inspection.
- Replication slot status.
- Schema migration documentation.
- Failure investigation report.

---

# 🏆 41. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Logical replication | Explain architecture |
| Publisher | Create and configure |
| Publication | Publish selected tables |
| Subscriber | Configure receiving database |
| Subscription | Create and inspect |
| Initial synchronization | Verify initial copy |
| Logical decoding | Explain mechanism |
| Replica identity | Configure and inspect |
| DML replication | Test INSERT/UPDATE/DELETE |
| Row filtering | Publish selected rows |
| Column lists | Publish selected columns |
| Logical slots | Inspect and monitor |
| Worker monitoring | Inspect subscription state |
| Schema migration | Coordinate publisher/subscriber changes |
| Conflict handling | Investigate failed apply |
| Data distribution | Design multi-database architecture |

### Mastery levels

- **L1 — Understand:** Explain logical replication concepts.
- **L2 — Implement:** Configure a publisher and subscriber.
- **L3 — Engineer:** Diagnose conflicts, slot retention and schema mismatches.
- **L4 — Evaluate:** Choose logical or physical replication based on workload and consistency requirements.

---

# 🔗 42. Knowledge Bridge — Module 23

Congratulations! 🎉

You can now distinguish physical replication from logical replication and build a basic publisher–subscriber architecture.

But there is another major challenge.

Imagine the subscriber is an analytics database.

It receives millions of changes.

The analytics team wants to transform the data, combine information from several systems and feed a reporting pipeline.

Replication alone does not solve the complete data engineering problem.

We need to understand how PostgreSQL connects with external systems, exports data, imports large datasets and participates in data pipelines.

## Next Module 23 — PostgreSQL Data Import, Export and ETL Engineering

We will explore:

- `COPY` and `\copy`.
- CSV, text and binary formats.
- `pg_dump` and `pg_restore`.
- Bulk loading.
- Large dataset ingestion.
- Import validation.
- Data transformation.
- ETL and ELT.
- Staging tables.
- Incremental ingestion.
- Idempotent loading.
- Data quality checks.
- External data pipelines.
- Performance optimisation.
- Practical university data warehouse ingestion project.

---

# ❤️ Final Engineering Reminder

Logical replication is about distributing selected database changes between independent PostgreSQL databases. 🔄

Remember these principles:

**1. Publisher provides changes; subscriber receives them.** 📡

**2. Publication defines what data and operations are shared.** 📢

**3. Subscription defines how the subscriber receives changes.** 🔗

**4. Logical decoding converts WAL information into logical changes.** 🧠

**5. Replica identity is important for UPDATE and DELETE operations.** 🔑

**6. Initial table synchronization copies existing data.** 📦

**7. DDL and sequence state are not automatically replicated as normal table changes.** ⚠️

**8. Logical replication slots can retain WAL and consume disk space.** 💾

**9. Independent writes on subscribers require deliberate conflict and ownership design.** 🛡️

**10. Physical and logical replication solve different engineering problems.** 🚀

Your goal is not to copy everything everywhere.

Your goal is to distribute exactly the data each system needs, while preserving clear ownership, consistency and operational control. ❤️
