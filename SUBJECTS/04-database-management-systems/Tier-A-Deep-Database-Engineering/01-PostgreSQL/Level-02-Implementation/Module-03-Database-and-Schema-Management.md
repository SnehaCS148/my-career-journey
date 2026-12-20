# Module 03 — Database and Schema Management 🏗️

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Phase:** A — Environment and Database Administration  
> **Module:** 03 of 36  
> **Previous Module:** 02 — PostgreSQL Server Administration Fundamentals  
> **Next Module:** 04 — Roles, Users, Privileges and Access Control

---

# 🎯 1. Mission Briefing — Organise Your Database World

Imagine that you are building a large software company. 🏢

Your company has multiple departments:

- Student Management.
- Finance.
- Human Resources.
- Learning Management.
- Analytics.
- Administration.

Would you put every document, file and record into one enormous folder?

Probably not. 😂

You would organise information into departments, folders and clearly named resources.

A database system needs similar organisation.

PostgreSQL provides several levels of logical organisation:

- Server instance.
- Database.
- Schema.
- Database objects.
- Tables and their rows.

Our mission is to understand and implement this hierarchy.

## 1.1 What Will You Build?

By the end of this module, you will create a multi-schema database for a learning platform.

It will contain separate namespaces for:

- User management.
- Course management.
- Learning activity.
- Reporting.

You will also learn how to:

- Create databases.
- Rename databases.
- Change database ownership.
- Configure database-level settings.
- Create schemas.
- Move objects between schemas.
- Manage schema ownership.
- Understand `search_path`.
- Inspect database objects.
- Delete databases and schemas safely.

**Our goal is to organise PostgreSQL like an engineer, not like someone throwing files into random folders.** 😭

---

# 🧠 2. Understand the PostgreSQL Organisation Hierarchy

First, let's build the mental model.

Imagine PostgreSQL as a university campus. 🎓

```text
                 POSTGRESQL SERVER
                         |
             +-----------+-----------+
             |           |           |
             v           v           v
        DATABASE A  DATABASE B  DATABASE C
             |
             v
          SCHEMAS
             |
      +------+------+------+
      |      |      |      |
      v      v      v      v
    users  courses  logs  reports
      |      |      |      |
      v      v      v      v
    TABLES  TABLES TABLES  VIEWS
      |      |      |      |
      v      v      v      v
     ROWS   ROWS   ROWS   RESULTS
```

This is the logical organisation of a PostgreSQL installation.

Let's understand every level.

## 2.1 Server Instance

A PostgreSQL server instance is a running PostgreSQL server managing a database cluster.

It handles:

- Client connections.
- SQL execution.
- Transactions.
- Storage operations.
- Background processes.
- Recovery.
- Database management.

A single PostgreSQL instance can manage multiple databases.

## 2.2 Database

A database is a logical container for database objects.

For example:

```text
PostgreSQL Server
    |
    +-- university_db
    |
    +-- ecommerce_db
    |
    +-- learning_platform_db
    |
    +-- banking_db
```

Each database has its own collection of schemas and objects.

A normal PostgreSQL connection works within one database at a time.

You cannot directly write an ordinary query that treats another database on the same instance as if it were a schema in the current database.

Cross-database access requires an appropriate mechanism, such as:

- `postgres_fdw`.
- `dblink`.
- An application connecting to multiple databases.
- Data replication or data integration.

We will explore database connectivity and extensions in later modules.

## 2.3 Schema

A schema is a namespace inside a database.

A namespace helps organise and identify database objects.

For example:

```text
learning_platform_db
        |
        +-- users
        |     |
        |     +-- accounts
        |     +-- profiles
        |
        +-- courses
        |     |
        |     +-- courses
        |     +-- lessons
        |
        +-- learning
        |     |
        |     +-- progress
        |     +-- submissions
        |
        +-- analytics
              |
              +-- course_reports
              +-- activity_summary
```

Notice something interesting:

The `courses` schema contains a table also named `courses`.

That is completely valid because a schema and a table are different object types.

Its fully qualified name is:

```sql
courses.courses
```

The first `courses` identifies the schema.

The second `courses` identifies the table.

## 2.4 Database Objects

A schema can contain objects such as:

- Tables.
- Views.
- Materialised views.
- Indexes.
- Sequences.
- Functions.
- Procedures.
- Types.
- Domains.
- Operators.
- Other supported database objects.

A schema is not a physical folder containing independent files for every table.

It is a logical namespace represented through PostgreSQL's catalogues.

---

# 🏢 3. Database vs Schema vs Table — Never Confuse Them

Let's use a simple analogy.

Imagine a university campus:

| PostgreSQL concept | University analogy |
|---|---|
| Server instance | Entire university campus |
| Database | One university |
| Schema | One department |
| Table | One register |
| Row | One student's entry |
| Column | One attribute of a student |

Visualise:

```text
               UNIVERSITY CAMPUS
                       |
                       v
                  DATABASE
                       |
            +----------+----------+
            |          |          |
            v          v          v
         CSE DEPT    ECE DEPT   MECH DEPT
            |          |          |
            v          v          v
         STUDENTS   STUDENTS   STUDENTS
            |          |          |
            v          v          v
         RECORDS    RECORDS    RECORDS
```

All three departments can have a table called `students`.

Their names are different when qualified:

```sql
cse.students
ece.students
mech.students
```

This is one of the most useful purposes of schemas.

## 3.1 Quick Comparison

| Feature | Database | Schema | Table |
|---|---|---|---|
| Main purpose | Logical database container | Object namespace | Store structured records |
| Contains | Schemas and other database-level objects | Tables, views, functions, etc. | Rows and columns |
| Created using | `CREATE DATABASE` | `CREATE SCHEMA` | `CREATE TABLE` |
| Connection scope | One database per normal connection | Current database | Inside a schema |
| Can contain rows directly? | No | No | Yes |

---

# 🏗️ 4. Creating a Database

Now let's implement the first operation.

Suppose we are building a learning platform.

We need a database called:

```text
dhritii_learning
```

## 4.1 Basic Syntax

```sql
CREATE DATABASE database_name;
```

Our implementation:

```sql
CREATE DATABASE dhritii_learning;
```

Expected result:

```text
CREATE DATABASE
```

The database is now created.

## 4.2 Verify Database Creation

Execute:

```sql
SELECT
    datname
FROM pg_database
ORDER BY datname;
```

`pg_database` is a PostgreSQL system catalogue containing database metadata.

You should find:

```text
dhritii_learning
```

You can also use the psql meta-command:

```text
\l
```

## 4.3 Connect to the New Database

Inside `psql`:

```text
\c dhritii_learning
```

Expected prompt:

```text
dhritii_learning=#
```

Verify through SQL:

```sql
SELECT current_database();
```

Expected result:

```text
dhritii_learning
```

### Important Concept

`CREATE DATABASE` creates a database.

It does not automatically switch your existing connection into that database.

You must establish a connection to the newly created database separately.

---

# 🧩 5. CREATE DATABASE — Important Options

PostgreSQL supports several options when creating databases.

Let's understand the important ones.

## 5.1 Database Owner

A database has an owner.

The owner normally has extensive control over that database.

Example:

```sql
CREATE DATABASE dhritii_learning
OWNER = postgres;
```

Here:

- Database name: `dhritii_learning`.
- Owner: `postgres`.

In real applications, we will usually create dedicated roles instead of using the superuser as the permanent application owner.

We will implement that properly in Module 04.

## 5.2 Encoding

Encoding defines how text data is represented.

A common choice is:

```sql
CREATE DATABASE dhritii_learning
ENCODING = 'UTF8';
```

UTF-8 is widely used for multilingual text.

For example, our platform may store:

- English.
- Hindi.
- Japanese.
- Korean.
- Emoji.
- Other Unicode characters.

Encoding compatibility also depends on the database template and locale configuration.

## 5.3 Template

PostgreSQL can create a new database by copying a template database.

Example:

```sql
CREATE DATABASE dhritii_learning
TEMPLATE = template0;
```

Let's understand templates.

PostgreSQL normally provides template databases such as:

- `template0`.
- `template1`.

A new database is commonly created by cloning a template.

Think of a template as a starter blueprint. 📐

```text
             TEMPLATE DATABASE
                     |
                     v
              CREATE DATABASE
                     |
          +----------+----------+
          |                     |
          v                     v
       DATABASE A           DATABASE B
          |                     |
          v                     v
       Independent           Independent
        database              database
```

`template0` is a clean template intended for creating databases with different locale or encoding settings when supported by the configuration.

Do not casually modify system template databases.

## 5.4 Locale and Collation

Locale-related settings influence language-sensitive behaviour such as:

- Sorting.
- Character classification.
- Text comparison.
- Case conversion.

PostgreSQL supports locale-related database creation options such as:

- `LC_COLLATE`.
- `LC_CTYPE`.
- Locale provider and collation-related settings, depending on version.

For example:

```sql
CREATE DATABASE example_db
TEMPLATE = template0
ENCODING = 'UTF8';
```

Do not blindly copy locale values from another operating system.

Available locales and provider behaviour differ between Windows and Linux.

## 5.5 A More Complete Example

```sql
CREATE DATABASE dhritii_learning
    WITH
    OWNER = postgres
    TEMPLATE = template0
    ENCODING = 'UTF8';
```

This is a valid illustrative creation statement when the template and locale requirements are compatible with the cluster.

For the initial learning environment, the simple form is usually sufficient.

---

# 🔍 6. Inspect Database Metadata

A database engineer must know how to inspect what already exists.

Let's explore PostgreSQL's database catalogue.

## 6.1 List All Databases

```sql
SELECT
    datname
FROM pg_database
ORDER BY datname;
```

## 6.2 Inspect Database Owner

```sql
SELECT
    d.datname,
    pg_get_userbyid(d.datdba) AS owner
FROM pg_database AS d
ORDER BY d.datname;
```

## 6.3 Inspect Database Encoding

```sql
SELECT
    datname,
    pg_encoding_to_char(encoding) AS encoding
FROM pg_database
ORDER BY datname;
```

## 6.4 Inspect Database Size

```sql
SELECT
    datname,
    pg_size_pretty(pg_database_size(datname)) AS database_size
FROM pg_database
ORDER BY pg_database_size(datname) DESC;
```

This helps identify which databases consume more storage.

## 6.5 Inspect the Current Database

```sql
SELECT
    current_database(),
    current_user,
    current_schema();
```

These functions answer three different questions:

- Which database is currently selected?
- Which role is connected?
- Which schema is currently active?

---

# ✏️ 7. ALTER DATABASE — Modify an Existing Database

Creating a database is only the beginning.

Sometimes requirements change.

For example:

- The database needs a different owner.
- Its name must change.
- A default setting needs to be configured.
- A database-specific connection limit must be applied.

PostgreSQL provides `ALTER DATABASE`.

## 7.1 Rename a Database

Suppose the original name is:

```text
dhritii_learning
```

We want:

```text
dhritii_academy
```

Execute:

```sql
ALTER DATABASE dhritii_learning
RENAME TO dhritii_academy;
```

Important conditions:

- You must have the required ownership or administrative privileges.
- You cannot rename the database while connected to it.
- Existing sessions connected to the database can prevent the rename.

Therefore, connect to another database first.

For example:

```text
\c postgres
```

Then:

```sql
ALTER DATABASE dhritii_learning
RENAME TO dhritii_academy;
```

## 7.2 Change Database Owner

```sql
ALTER DATABASE dhritii_academy
OWNER TO postgres;
```

In production, a dedicated database-owner role is generally preferable to a superuser.

## 7.3 Set a Connection Limit

```sql
ALTER DATABASE dhritii_academy
CONNECTION LIMIT 50;
```

This configures a per-database connection limit.

Important:

The connection limit is subject to PostgreSQL's reserved connection behaviour and other server-wide limits.

It is not a replacement for proper connection management.

## 7.4 Set Database-Level Configuration

Suppose we want a default `work_mem` value for new sessions connected to this database.

```sql
ALTER DATABASE dhritii_academy
SET work_mem = '16MB';
```

This setting is applied as a default for new sessions connecting to that database.

It does not automatically change the setting inside every already-existing session.

Check:

```sql
SELECT
    datname,
    datconfig
FROM pg_database
WHERE datname = 'dhritii_academy';
```

The `datconfig` field stores database-specific configuration settings.

You can inspect a current session's effective value with:

```sql
SHOW work_mem;
```

## 7.5 Reset a Database-Level Setting

```sql
ALTER DATABASE dhritii_academy
RESET work_mem;
```

This removes the database-specific override.

The session then receives its effective value from the remaining configuration sources.

## 7.6 ALTER DATABASE Summary

| Operation | SQL |
|---|---|
| Rename | `ALTER DATABASE old_name RENAME TO new_name` |
| Change owner | `ALTER DATABASE db OWNER TO role` |
| Set connection limit | `ALTER DATABASE db CONNECTION LIMIT 50` |
| Set parameter | `ALTER DATABASE db SET work_mem = '16MB'` |
| Reset parameter | `ALTER DATABASE db RESET work_mem` |

---

# 🗑️ 8. DROP DATABASE — Delete a Database

Now we reach a dangerous operation.

Suppose a practice database is no longer needed.

We can remove it using:

```sql
DROP DATABASE database_name;
```

Example:

```sql
DROP DATABASE old_practice_db;
```

This removes the database and its contents.

That means its tables, records, views and other database objects are removed too.

### ⚠️ Important Safety Rule

`DROP DATABASE` is destructive.

Never execute it against a database unless you have verified:

- Its exact name.
- Its purpose.
- Whether its data is required.
- Whether a backup exists.
- Whether dependent applications still use it.

## 8.1 Why Can't You Drop the Database You Are Connected To?

Suppose you are currently connected to:

```text
dhritii_learning
```

You cannot normally execute:

```sql
DROP DATABASE dhritii_learning;
```

from that same database connection.

First connect to another database:

```text
\c postgres
```

Then execute:

```sql
DROP DATABASE dhritii_learning;
```

## 8.2 DROP DATABASE IF EXISTS

A safer script for an optional database deletion is:

```sql
DROP DATABASE IF EXISTS old_practice_db;
```

This avoids an error if the database does not exist.

However, it does not make the operation non-destructive.

## 8.3 DROP DATABASE WITH FORCE

Modern PostgreSQL versions support:

```sql
DROP DATABASE old_practice_db
WITH (FORCE);
```

This attempts to terminate eligible existing connections before dropping the database.

Important:

- The command is version-dependent.
- It cannot overcome every condition that prevents a drop.
- Prepared transactions, active logical replication slots and subscriptions, or other restrictions may still prevent the operation.
- Terminating sessions can interrupt application work.

Do not use `FORCE` as a casual cleanup option.

---

# 🧠 9. What Is a Schema?

Now we move to the second major concept.

A database can contain multiple schemas.

A schema is a namespace used to organise database objects.

Let's imagine a learning platform.

```text
               DHritii LEARNING DATABASE
                           |
       +-------------------+-------------------+
       |                   |                   |
       v                   v                   v
    USERS                COURSES             LEARNING
       |                   |                   |
       v                   v                   v
   accounts             courses              progress
   profiles             lessons              submissions
   settings             modules              attempts
```

Each schema separates a logical part of the application.

This improves:

- Organisation.
- Object naming.
- Ownership management.
- Privilege separation.
- Maintainability.

## 9.1 The Default Public Schema

A newly created PostgreSQL database commonly includes a schema named:

```text
public
```

You can inspect schemas using:

```text
\dn
```

Or SQL:

```sql
SELECT
    schema_name
FROM information_schema.schemata
ORDER BY schema_name;
```

The `public` schema is not a separate database.

It is a schema inside the current database.

## 9.2 Create a Schema

Basic syntax:

```sql
CREATE SCHEMA schema_name;
```

Example:

```sql
CREATE SCHEMA users;
```

Create additional schemas:

```sql
CREATE SCHEMA courses;

CREATE SCHEMA learning;

CREATE SCHEMA analytics;
```

Inspect:

```text
\dn
```

You should now see the schemas you created.

---

# 🏗️ 10. CREATE SCHEMA — Ownership and Authorisation

A schema has an owner.

The owner controls the schema and can manage its objects subject to PostgreSQL's ownership and privilege rules.

## 10.1 Create Schema with an Owner

```sql
CREATE SCHEMA users
AUTHORIZATION postgres;
```

This creates the schema with `postgres` as its owner.

The role must exist, and the executing role must have the necessary authority.

## 10.2 Create Schema Using IF NOT EXISTS

```sql
CREATE SCHEMA IF NOT EXISTS analytics;
```

This avoids an error if a schema with that name already exists.

However, it does not verify that the existing schema has the owner, privileges or structure you intended.

Always inspect existing objects when correctness matters.

## 10.3 Create a Schema and an Object

PostgreSQL supports creating a schema and placing an object inside it through schema-qualified naming.

For example:

```sql
CREATE SCHEMA university;

CREATE TABLE university.students (
    student_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);
```

The table is created inside the `university` schema.

---

# 🔎 11. Schema-Qualified Names

This is one of the most important concepts in this module.

Suppose two schemas contain a table called `students`.

```text
DATABASE
   |
   +-- university
   |      |
   |      +-- students
   |
   +-- training
          |
          +-- students
```

Both tables can exist simultaneously.

But how do we identify the correct one?

Use a schema-qualified name.

```sql
SELECT *
FROM university.students;
```

Or:

```sql
SELECT *
FROM training.students;
```

The full name is:

```text
schema_name.object_name
```

This avoids ambiguity.

## 11.1 Why Is Qualification Important?

Consider:

```sql
SELECT *
FROM students;
```

Which `students` table does PostgreSQL use?

The answer depends on the active `search_path`.

We will understand that shortly.

For important production queries, explicit schema qualification can make object resolution clearer and safer.

---

# 🧪 12. Practical Lab — Build a Multi-Schema Database

Let's create our first properly organised database.

We will use:

```text
dhritii_learning
```

If you already created it earlier, connect to it rather than creating it again.

## Step 1 — Connect to the Database

```text
\c dhritii_learning
```

Verify:

```sql
SELECT current_database();
```

## Step 2 — Create Application Schemas

```sql
CREATE SCHEMA users;

CREATE SCHEMA courses;

CREATE SCHEMA learning;

CREATE SCHEMA analytics;
```

## Step 3 — Create User Tables

```sql
CREATE TABLE users.accounts (
    user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

```sql
CREATE TABLE users.profiles (
    profile_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    bio TEXT,

    CONSTRAINT fk_profiles_user
        FOREIGN KEY (user_id)
        REFERENCES users.accounts(user_id)
);
```

## Step 4 — Create Course Tables

```sql
CREATE TABLE courses.courses (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    published BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

```sql
CREATE TABLE courses.lessons (
    lesson_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_id BIGINT NOT NULL,
    title TEXT NOT NULL,
    lesson_order INTEGER NOT NULL,

    CONSTRAINT fk_lessons_course
        FOREIGN KEY (course_id)
        REFERENCES courses.courses(course_id),

    CONSTRAINT uq_course_lesson_order
        UNIQUE (course_id, lesson_order),

    CONSTRAINT chk_lesson_order
        CHECK (lesson_order > 0)
);
```

## Step 5 — Create Learning Progress

```sql
CREATE TABLE learning.progress (
    progress_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL,
    lesson_id BIGINT NOT NULL,
    completed BOOLEAN NOT NULL DEFAULT FALSE,
    completed_at TIMESTAMPTZ,

    CONSTRAINT fk_progress_user
        FOREIGN KEY (user_id)
        REFERENCES users.accounts(user_id),

    CONSTRAINT fk_progress_lesson
        FOREIGN KEY (lesson_id)
        REFERENCES courses.lessons(lesson_id),

    CONSTRAINT uq_user_lesson
        UNIQUE (user_id, lesson_id)
);
```

## Step 6 — Create an Analytics View

```sql
CREATE VIEW analytics.user_progress_summary AS
SELECT
    user_id,
    COUNT(*) AS total_lessons,
    COUNT(*) FILTER (WHERE completed) AS completed_lessons
FROM learning.progress
GROUP BY user_id;
```

## Step 7 — Inspect the Structure

Inside `psql`:

```text
\dn
```

Inspect individual tables:

```text
\d users.accounts
```

```text
\d courses.courses
```

```text
\d learning.progress
```

Inspect the view:

```text
\dv analytics.*
```

Your database now has a basic multi-schema architecture.

---

# 🧭 13. The Search Path — How PostgreSQL Finds Objects

Now comes one of the most important PostgreSQL concepts.

Suppose you execute:

```sql
SELECT *
FROM accounts;
```

You did not specify a schema.

How does PostgreSQL know which `accounts` table you mean?

It uses the search path.

The `search_path` parameter specifies the schemas PostgreSQL searches when resolving unqualified object names.

Think of it as a list of folders PostgreSQL checks in order. 📂

## 13.1 Inspect the Current Search Path

Execute:

```sql
SHOW search_path;
```

A common default is:

```text
"$user", public
```

This means PostgreSQL may search:

1. A schema matching the current role name, if it exists and is usable.
2. The `public` schema.

The actual result depends on the role and configuration.

## 13.2 Change the Search Path

Suppose you want PostgreSQL to search the `users` schema first.

Execute:

```sql
SET search_path TO users, public;
```

Now an unqualified query:

```sql
SELECT *
FROM accounts;
```

can resolve to:

```sql
users.accounts
```

provided that the object exists and the role has the required access.

## 13.3 Multiple Schemas

You can configure:

```sql
SET search_path TO users, courses, learning, public;
```

PostgreSQL searches these schemas according to their order.

If multiple schemas contain an object with the same name, the first matching object in the search path is selected.

## 13.4 Inspect the Current Schema

Execute:

```sql
SELECT current_schema();
```

This returns the first schema in the search path that exists and is usable.

## 13.5 Inspect All Active Schemas

```sql
SELECT current_schemas(true);
```

This returns the effective schema search list, including implicit schemas where applicable.

## 13.6 Reset the Search Path

```sql
RESET search_path;
```

This restores the session parameter to its default effective value.

## 13.7 Set a Default Search Path for a Role

```sql
ALTER ROLE postgres
SET search_path = users, public;
```

This affects new sessions for that role.

It does not automatically change the search path in an already-existing session.

## 13.8 Set a Default Search Path for a Database

```sql
ALTER DATABASE dhritii_learning
SET search_path = users, courses, public;
```

This establishes a database-level default for new sessions connected to that database.

Role-specific settings can also influence the final effective configuration.

Always inspect the result:

```sql
SHOW search_path;
```

---

# ⚠️ 14. Search Path and Security

This is where a seemingly simple feature becomes important.

Imagine an application uses:

```sql
SELECT *
FROM accounts;
```

The application assumes it is reading:

```text
users.accounts
```

But if an untrusted user can create objects in a schema searched before `users`, object resolution may not behave as intended.

This can create security risks, especially for applications using privileged database functions or executing unqualified SQL.

## 14.1 Safer Approaches

Use explicit qualification:

```sql
SELECT *
FROM users.accounts;
```

Control who can create objects in schemas included in trusted search paths.

Review schema privileges.

Avoid placing untrusted schemas ahead of trusted application schemas.

For security-sensitive functions, carefully consider function execution settings such as `SECURITY DEFINER` and a controlled `search_path`.

We will study role and schema privileges in Module 04.

---

# 🔄 15. ALTER SCHEMA — Modify a Schema

Schemas can also be modified.

## 15.1 Rename a Schema

```sql
ALTER SCHEMA users
RENAME TO user_management;
```

The schema's objects remain associated with the renamed schema.

Their fully qualified names change accordingly.

For example:

```text
users.accounts
```

becomes:

```text
user_management.accounts
```

Applications using the old schema-qualified name must be updated.

## 15.2 Change Schema Owner

```sql
ALTER SCHEMA user_management
OWNER TO postgres;
```

The new owner must be a valid role, and the executing role must have the required privileges.

## 15.3 Move a Table Between Schemas

Suppose the table is currently:

```text
public.students
```

You want it inside:

```text
university.students
```

Execute:

```sql
ALTER TABLE public.students
SET SCHEMA university;
```

This changes the table's schema.

It does not copy the table into a second independent table.

It changes the namespace association of the existing object.

## 15.4 Move a View

```sql
ALTER VIEW public.student_summary
SET SCHEMA analytics;
```

The view now belongs to the `analytics` schema.

## 15.5 Move Other Object Types

PostgreSQL supports schema movement for various object types through their respective `ALTER` commands.

The exact syntax depends on the object type.

Do not assume that every database object supports identical schema-movement syntax.

---

# 🗑️ 16. DROP SCHEMA — Delete a Schema

Now let's understand schema deletion.

Basic syntax:

```sql
DROP SCHEMA schema_name;
```

But there is an important condition.

A schema containing objects normally cannot be dropped using the basic command.

## 16.1 DROP SCHEMA RESTRICT

```sql
DROP SCHEMA analytics RESTRICT;
```

`RESTRICT` prevents deletion when dependent objects exist.

It is the default behaviour when neither `RESTRICT` nor `CASCADE` is specified.

## 16.2 DROP SCHEMA CASCADE

```sql
DROP SCHEMA analytics CASCADE;
```

This removes the schema and dependent objects within its dependency scope.

For example, it can remove:

- Tables.
- Views.
- Functions.
- Other dependent objects.

This is destructive.

Always inspect the schema before using `CASCADE`.

## 16.3 DROP SCHEMA IF EXISTS

```sql
DROP SCHEMA IF EXISTS old_schema;
```

This avoids an error when the schema does not exist.

## 16.4 Why CASCADE Is Dangerous

Imagine:

```text
analytics
   |
   +-- monthly_report
   |
   +-- user_summary
   |
   +-- revenue_view
```

Dropping the schema with `CASCADE` can remove those objects.

A schema may contain much more than you remember.

Inspect it first.

For example:

```sql
SELECT
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
WHERE table_schema = 'analytics'
ORDER BY table_name;
```

---

# 🔍 17. Inspect Schemas and Their Objects

A database engineer should be able to inspect a database without relying entirely on a GUI.

## 17.1 List Schemas

```sql
SELECT
    schema_name
FROM information_schema.schemata
ORDER BY schema_name;
```

## 17.2 List Schema Owners

```sql
SELECT
    n.nspname AS schema_name,
    pg_get_userbyid(n.nspowner) AS owner
FROM pg_namespace AS n
ORDER BY n.nspname;
```

`pg_namespace` is a PostgreSQL system catalogue containing namespace information.

## 17.3 List Tables by Schema

```sql
SELECT
    schemaname,
    tablename,
    tableowner
FROM pg_tables
ORDER BY schemaname, tablename;
```

## 17.4 List Views

```sql
SELECT
    schemaname,
    viewname,
    viewowner
FROM pg_views
ORDER BY schemaname, viewname;
```

## 17.5 List Objects from a Specific Schema

```sql
SELECT
    n.nspname AS schema_name,
    c.relname AS object_name,
    c.relkind AS object_type
FROM pg_class AS c
JOIN pg_namespace AS n
    ON n.oid = c.relnamespace
WHERE n.nspname = 'users'
ORDER BY c.relname;
```

Some common `relkind` values include:

| Value | Meaning |
|---|---|
| `r` | Ordinary table |
| `p` | Partitioned table |
| `v` | View |
| `m` | Materialised view |
| `i` | Index |
| `S` | Sequence |
| `f` | Foreign table |

PostgreSQL catalogue details are version-dependent and should be checked against the installed version.

---

# 🧪 18. Practical Lab — Database Organisation Challenge

Let's now perform a complete organisation exercise.

Our objective is to create a database for a university.

## Step 1 — Create the Database

Connect to an administrative database:

```sql
CREATE DATABASE university_management;
```

## Step 2 — Connect to It

```text
\c university_management
```

## Step 3 — Create Department Schemas

```sql
CREATE SCHEMA cse;

CREATE SCHEMA ece;

CREATE SCHEMA administration;

CREATE SCHEMA reporting;
```

## Step 4 — Create CSE Students

```sql
CREATE TABLE cse.students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    roll_number VARCHAR(20) UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    semester INTEGER NOT NULL CHECK (semester BETWEEN 1 AND 8),
    email TEXT UNIQUE NOT NULL
);
```

## Step 5 — Create ECE Students

```sql
CREATE TABLE ece.students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    roll_number VARCHAR(20) UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    semester INTEGER NOT NULL CHECK (semester BETWEEN 1 AND 8),
    email TEXT UNIQUE NOT NULL
);
```

Notice that both schemas contain a `students` table.

There is no naming conflict because the schema-qualified names differ.

## Step 6 — Insert Data

```sql
INSERT INTO cse.students (
    roll_number,
    full_name,
    semester,
    email
)
VALUES
    ('CSE001', 'Aarav Sharma', 3, 'aarav@example.com'),
    ('CSE002', 'Riya Verma', 3, 'riya@example.com');
```

```sql
INSERT INTO ece.students (
    roll_number,
    full_name,
    semester,
    email
)
VALUES
    ('ECE001', 'Kabir Singh', 3, 'kabir@example.com'),
    ('ECE002', 'Ananya Gupta', 3, 'ananya@example.com');
```

## Step 7 — Query Each Schema

```sql
SELECT *
FROM cse.students;
```

```sql
SELECT *
FROM ece.students;
```

## Step 8 — Create a Reporting View

```sql
CREATE VIEW reporting.all_students AS
SELECT
    'CSE' AS department,
    roll_number,
    full_name,
    semester
FROM cse.students

UNION ALL

SELECT
    'ECE' AS department,
    roll_number,
    full_name,
    semester
FROM ece.students;
```

Now query:

```sql
SELECT *
FROM reporting.all_students
ORDER BY department, roll_number;
```

You have created a simple multi-schema university database.

---

# 🧠 19. Advanced Concept — Database Isolation

Let's understand an important PostgreSQL design principle.

Two databases in the same PostgreSQL instance are separate database environments.

For example:

```text
POSTGRESQL INSTANCE
        |
        +-- university_management
        |       |
        |       +-- cse
        |       +-- ece
        |       +-- reporting
        |
        +-- ecommerce
        |       |
        |       +-- customers
        |       +-- orders
        |
        +-- learning_platform
                |
                +-- users
                +-- courses
                +-- learning
```

A normal connection is established to one database.

Schemas do not cross database boundaries.

For example, if connected to `university_management`, you can access:

```sql
SELECT *
FROM cse.students;
```

But this does not work as ordinary schema-qualified access:

```sql
SELECT *
FROM ecommerce.customers;
```

Here PostgreSQL interprets `ecommerce` as a schema name in the current database.

It does not interpret it as another database.

## 19.1 Why Separate Databases?

Separate databases may be useful for:

- Application isolation.
- Independent development environments.
- Different application systems.
- Different backup and restore strategies.
- Database-level configuration.
- Access boundaries.

However, creating a separate database for every small feature is not automatically good architecture.

Database boundaries introduce operational and integration complexity.

The choice depends on application requirements.

---

# 🏢 20. Industry Architecture — Multi-Schema Application Design

Let's design a realistic learning platform.

Suppose DHritii has the following functional areas:

1. User management.
2. Course management.
3. Learning progress.
4. Assessments.
5. Analytics.

One database can organise these areas into schemas.

```text
              DHritii LEARNING DATABASE
                           |
        +------------------+------------------+
        |                  |                  |
        v                  v                  v
      users              courses            learning
        |                  |                  |
        v                  v                  v
    accounts             courses             progress
    profiles             lessons             submissions
    settings             modules             attempts
        |                  |                  |
        +------------------+------------------+
                           |
                           v
                       analytics
                           |
                           v
                    REPORTING VIEWS
```

## 20.1 Why This Architecture Helps

### Separation of Responsibility

User-related objects remain inside `users`.

Course-related objects remain inside `courses`.

Learning activity remains inside `learning`.

### Easier Object Discovery

An engineer can quickly identify where an object belongs.

### Clearer Privilege Management

A role can receive access to selected schemas.

We will implement this in Module 04.

### Better Maintainability

Schema organisation can help large projects remain understandable.

### Important Limitation

Schemas are namespaces, not independent database servers.

They do not automatically isolate resource consumption, backups or failure domains.

The entire database still belongs to the same database instance and cluster.

---

# ⚠️ 21. Common Beginner Mistakes

Let's identify mistakes before they become habits.

| Mistake | Why it is wrong | Better approach |
|---|---|---|
| Confusing database and schema | They are different hierarchy levels | Understand the object hierarchy |
| Creating every object in `public` | Can become difficult to organise | Use deliberate schema organisation |
| Forgetting `search_path` | Unqualified names may resolve unexpectedly | Inspect or qualify object names |
| Renaming a connected database | PostgreSQL normally prevents it | Connect elsewhere first |
| Dropping a database casually | Deletes all its contents | Verify and back up first |
| Using `CASCADE` without inspection | Removes dependent objects | Inspect dependencies first |
| Treating schemas as physical folders | They are logical namespaces | Understand catalogue representation |
| Assuming schemas provide isolation | They share the same database | Use appropriate database/security boundaries |
| Assuming IF NOT EXISTS validates structure | It only avoids a duplicate-object error | Inspect the existing object |
| Ignoring schema ownership | Can create privilege-management problems | Assign deliberate ownership |

---

# 🔐 22. Security Preview — Schema Ownership and Privileges

We will explore security in depth in Module 04.

For now, understand three important concepts.

## 22.1 Ownership

Every schema has an owner.

The owner has control over that schema, subject to PostgreSQL's privilege and ownership rules.

## 22.2 USAGE Privilege

`USAGE` on a schema allows a role to look up objects within that schema, subject to the relevant object privileges.

It does not automatically grant permission to read every table.

## 22.3 CREATE Privilege

`CREATE` on a schema allows a role to create objects within that schema, subject to other required permissions.

Example:

```sql
GRANT USAGE ON SCHEMA courses TO postgres;
```

Example:

```sql
GRANT CREATE ON SCHEMA courses TO postgres;
```

These commands are illustrative because `postgres` is normally already highly privileged.

In Module 04, we will create dedicated roles and implement proper privilege boundaries.

---

# 🧪 23. Independent Engineering Challenge

Now build a database organisation system without copying the complete laboratory.

## Challenge A — Database Creation

Create:

```text
engineering_university
```

## Challenge B — Schema Design

Create these schemas:

```text
students
faculty
academics
examinations
reporting
```

## Challenge C — Table Creation

Create at least one table inside each schema.

Suggested objects:

| Schema | Table |
|---|---|
| students | profiles |
| faculty | teachers |
| academics | courses |
| examinations | results |
| reporting | audit_summary |

## Challenge D — Namespace Testing

Create two tables with the same name in different schemas.

For example:

```text
students.records
faculty.records
```

Insert different records and query both tables.

## Challenge E — Search Path

Change your search path.

Verify which table is selected when you use an unqualified name.

## Challenge F — Schema Modification

Rename one schema.

Move one table to another schema.

Verify the resulting object names.

## Challenge G — Metadata Inspection

Write SQL queries that identify:

- All databases.
- All schemas.
- Schema owners.
- All tables.
- All views.
- Database sizes.

## Challenge H — Safety Investigation

Before dropping a practice schema, inspect its objects.

Explain which objects would be affected by `DROP SCHEMA ... CASCADE`.

Do not perform destructive operations on valuable data.

---

# 🎓 24. AKTU and GATE Preparation

## Short Answer Questions

1. Define a database.
2. Define a schema.
3. Differentiate a database and a schema.
4. What is the `public` schema?
5. What is a schema-qualified name?
6. What is `search_path`?
7. What is the purpose of `CREATE DATABASE`?
8. What is the purpose of `ALTER DATABASE`?
9. What is the difference between `DROP SCHEMA RESTRICT` and `CASCADE`?
10. What is database ownership?

## Long Answer Questions

1. Explain PostgreSQL database organisation.
2. Explain the relationship between server instance, database, schema and table.
3. Explain database creation and modification.
4. Explain schema creation and modification.
5. Explain PostgreSQL schema search path.
6. Explain the importance of schema-based application organisation.
7. Explain database metadata inspection using system catalogues.

## SQL Practice Questions

**Question 1:** Create a database named `college_db`.

**Question 2:** Create schemas `cse`, `ece` and `mechanical`.

**Question 3:** Create a table named `students` in two different schemas.

**Question 4:** Display all schemas in the current database.

**Question 5:** Display the owner of every database.

**Question 6:** Change the search path to `cse, public`.

**Question 7:** Rename a schema.

**Question 8:** Move a table from one schema to another.

**Question 9:** Display the size of every database.

**Question 10:** Explain why a normal connection cannot directly access another database using ordinary schema-qualified naming.

---

# 🧠 25. Concept Mastery Quiz

### Q1. Can two schemas contain tables with the same name?

**Answer:** Yes, because schema-qualified names identify the objects separately.

### Q2. Can one PostgreSQL instance manage multiple databases?

**Answer:** Yes.

### Q3. Can a normal PostgreSQL connection simultaneously execute ordinary SQL against multiple databases as if they were schemas?

**Answer:** No. A normal connection is established to one database.

### Q4. What does `search_path` control?

**Answer:** It controls the schemas searched when PostgreSQL resolves unqualified object names.

### Q5. Does creating a schema create a new database?

**Answer:** No. It creates a namespace inside the current database.

### Q6. Does dropping a schema with CASCADE remove dependent objects?

**Answer:** Yes, within the dependency scope of the schema drop.

### Q7. Can you normally rename the database to which your current session is connected?

**Answer:** No. Connect to another database first.

### Q8. Does schema separation automatically provide physical resource isolation?

**Answer:** No. Schemas share the same database environment.

### Q9. Does `IF NOT EXISTS` guarantee that an existing schema has the desired owner?

**Answer:** No. It only avoids an error if the schema already exists.

### Q10. Which system catalogue stores schema metadata?

**Answer:** `pg_namespace`.

---

# 📊 26. Module 03 Mastery Rubric

| Competency | Evidence |
|---|---|
| Database concepts | Explain server, database and schema hierarchy |
| Database creation | Create a database independently |
| Database modification | Rename and modify database settings |
| Database inspection | Query database catalogues |
| Schema creation | Create multiple schemas |
| Schema modification | Rename and move objects |
| Schema deletion | Understand RESTRICT and CASCADE |
| Namespace resolution | Configure and inspect search_path |
| Object inspection | List tables and views by schema |
| Architecture | Design a multi-schema database |

## Completion Criteria

You can mark this module complete when you can:

- Create and inspect a database.
- Explain the database hierarchy.
- Create multiple schemas.
- Create schema-qualified objects.
- Understand database ownership.
- Modify database properties.
- Inspect schema metadata.
- Configure and verify `search_path`.
- Move objects between schemas.
- Explain destructive schema operations.
- Build a multi-schema practice database.

Remember: reading the document is not practical completion.

You must execute the exercises and verify the results.

---

# 🔗 27. Knowledge Bridge — Module 04

We now have a properly organised database.

But one important question remains.

**Who is allowed to access each part of this database?** 🔐

Imagine a university:

- Students can view their own academic information.
- Teachers can manage their course information.
- Administrators can manage selected university records.
- Database administrators can perform database maintenance.

Should everyone receive the same permissions?

Absolutely not.

That is why PostgreSQL provides roles and privileges.

## Next Module — Module 04: Roles, Users, Privileges and Access Control

We will learn:

1. PostgreSQL roles.
2. LOGIN and NOLOGIN.
3. Role membership.
4. Role inheritance.
5. Database privileges.
6. Schema privileges.
7. Table privileges.
8. Sequence privileges.
9. Ownership.
10. GRANT and REVOKE.
11. Default privileges.
12. Least-privilege architecture.
13. Application-specific database roles.
14. Read-only and administrative roles.

We will build a realistic role-based access-control system.

---

# ❤️ 28. Final Engineering Lesson

Remember this simple hierarchy:

```text
POSTGRESQL INSTANCE
        |
        v
     DATABASE
        |
        v
      SCHEMA
        |
        v
  DATABASE OBJECTS
        |
        v
       DATA
```

A database engineer must know where information belongs before deciding how it should be accessed.

Good database organisation makes systems easier to understand, maintain and secure.

And please, don't create 47 schemas just because you discovered `CREATE SCHEMA` today. 😂

Architecture is about meaningful separation, not collecting schema names like Pokémon. 😭

**Module 03 — Database and Schema Management: Organise data before complexity organises itself.** 🚀
