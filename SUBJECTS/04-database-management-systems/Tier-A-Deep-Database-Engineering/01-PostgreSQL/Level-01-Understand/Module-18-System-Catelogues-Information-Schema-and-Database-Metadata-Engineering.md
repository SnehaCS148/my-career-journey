# PostgreSQL L1 — Module 18: System Catalogues, Information Schema and Database Metadata Engineering 🕵️‍♂️

> **Tier:** A — Deep Engineering  
> **Mastery level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous module:** Module 17 — Database Storage Architecture, Heap Pages, Tuples and TOAST  
> **Next module:** Module 19 — PostgreSQL Views, Materialized Views, Rules and Database Object Dependencies

---

# 🎯 1. Learning Mission — The Database Detective

Imagine a company gives you access to an unfamiliar PostgreSQL database. 🏢

The database contains hundreds of tables, thousands of columns, indexes, constraints, users, schemas and other objects.

But there is a problem.

**Nobody gives you the database documentation.** 😭

Your manager says:

"Find out how this database is structured, which tables are important, what relationships exist and which users have access."

You cannot manually open every table.

You need to investigate the database programmatically.

For example, you need answers to questions like:

- Which tables exist? 🔍
- Which schemas contain those tables? 🗂️
- Which columns belong to each table? 📄
- What are their data types? 🔠
- Which columns are primary keys? 🔑
- Which tables have foreign keys? 🔗
- Which indexes exist? ⚡
- Who owns each database object? 👤
- Which roles have access? 🔐
- Which views depend on other tables? 🧩

Where does PostgreSQL store this information?

The answer is **database metadata**, primarily exposed through PostgreSQL's system catalogues and the SQL-standard Information Schema.

These mechanisms are essential for database administration, migration tools, ORMs, schema explorers, monitoring systems and automated engineering workflows.

## 1.1 Our Detective Analogy

Imagine the database is a giant company.

| Company | PostgreSQL |
|---|---|
| Employee directory | Role metadata |
| Department directory | Schema metadata |
| Building inventory | Relation metadata |
| Room inventory | Column metadata |
| Security policy register | Privilege metadata |
| Connection directory | Database metadata |
| Company blueprint | Database metadata system |

You are not investigating the actual business records.

You are investigating the database's structure and configuration.

That distinction is important.

## 1.2 Learning Targets

By the end of this module, you should be able to:

1. Define database metadata. 🧠
2. Explain system catalogues. 📚
3. Understand `pg_catalog`. 🔍
4. Explore `pg_class`. 🏗️
5. Explore `pg_namespace`. 🗂️
6. Explore `pg_attribute`. 📄
7. Explore `pg_type`. 🔠
8. Explore `pg_constraint`. 🔐
9. Explore `pg_index`. ⚡
10. Explore `pg_database` and role catalogues. 👥
11. Understand Information Schema. 📋
12. Compare Information Schema and system catalogues. ⚖️
13. Discover an unfamiliar database programmatically. 🕵️
14. Build a small database metadata explorer. 🛠️

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Let's connect our previous learning. 🔗

| Previous module | What we learned | Connection to metadata |
|---|---|---|
| Module 04 | PostgreSQL architecture | The database maintains internal object information |
| Module 07 | Indexing | Index definitions are represented in metadata |
| Module 09 | Constraints | Constraint definitions are recorded in catalogues |
| Module 15 | WAL | Internal changes to database structures are logged as required |
| Module 16 | VACUUM and ANALYZE | Maintenance statistics and relation metadata can be inspected |
| Module 17 | Heap pages and tuples | Physical relation information is connected to catalogue entries |

Remember:

- **User data:** Information stored by your application. 📦
- **Metadata:** Information describing the database structure and configuration. 🧾
- **System catalogues:** PostgreSQL's internal metadata tables. 📚
- **Information Schema:** A standardised set of metadata views. 📋

Let's explore them.

---

# 🧠 3. What Is Database Metadata?

Metadata means **data about data**.

Let's use a simple example.

Suppose a table contains:

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    age INTEGER
);
```

The actual student information might be:

| student_id | name | email | age |
|---:|---|---|---:|
| 101 | Aman | aman@example.com | 20 |
| 102 | Riya | riya@example.com | 21 |

This is application data.

But PostgreSQL also needs to know:

- The table is named `students`.
- It has four columns.
- `student_id` is BIGINT.
- `name` is TEXT.
- `student_id` is a primary key.
- `name` cannot be NULL.
- `email` has a uniqueness rule.
- The table belongs to a particular schema.
- The table has an owner.

This is metadata.

## 3.1 Data vs Metadata

| Application data | Metadata |
|---|---|
| Student name | Column name |
| Student age | Column data type |
| Student email | UNIQUE constraint definition |
| Student marks | Table definition |
| Student record | Primary-key definition |
| Actual order | Index definition |

### Remember This

Application data tells us **what the application stores**.

Metadata tells us **how the database organises and manages that information**.

---

# 🏛️ 4. What Are PostgreSQL System Catalogues?

PostgreSQL maintains internal tables that describe database objects.

These tables are called **system catalogues**.

They store information about:

- Databases.
- Schemas.
- Tables.
- Columns.
- Data types.
- Indexes.
- Constraints.
- Functions.
- Operators.
- Roles.
- Dependencies.
- Access privileges.
- Other database objects.

Most PostgreSQL system catalogues are available through the `pg_catalog` schema.

## 4.1 What Is pg_catalog?

`pg_catalog` is a PostgreSQL system schema containing system catalogues and many built-in functions and operators.

Inspect the schema:

```sql
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name = 'pg_catalog';
```

You can also list its relations:

```sql
SELECT
    tablename
FROM pg_catalog.pg_tables
WHERE schemaname = 'pg_catalog'
ORDER BY tablename;
```

Some system objects are not ordinary tables, so this query is not a complete inventory of everything in `pg_catalog`.

## 4.2 Can We Query System Catalogues?

Yes.

For example:

```sql
SELECT *
FROM pg_catalog.pg_tables;
```

Or:

```sql
SELECT *
FROM pg_catalog.pg_class;
```

These are normal SQL queries against PostgreSQL's metadata structures.

However, system catalogue fields can be implementation-specific.

Their structure and meaning may evolve across PostgreSQL versions.

---

# 🏗️ 5. The Most Important Catalogue — pg_class

Let's start with one of the most important system catalogues.

`pg_class` stores information about relations.

Remember Module 17?

We learned that relations include tables and indexes.

`pg_class` describes many relation-like objects.

It contains information such as:

- Relation name.
- Namespace.
- Relation type.
- Owner.
- Persistence.
- Physical storage identifier.
- Estimated row count.
- Relation size-related metadata.

## 5.1 Explore pg_class

```sql
SELECT *
FROM pg_class
LIMIT 5;
```

This returns a large collection of catalogue information.

For a more useful result:

```sql
SELECT
    oid,
    relname,
    relkind,
    relnamespace,
    relowner,
    relfilenode
FROM pg_class
LIMIT 20;
```

## 5.2 Important pg_class Columns

| Column | Meaning |
|---|---|
| `oid` | Object identifier |
| `relname` | Relation name |
| `relnamespace` | OID of the containing namespace |
| `reltype` | Associated row type OID, where applicable |
| `relowner` | Owner role OID |
| `relkind` | Type of relation |
| `relpersistence` | Persistence category |
| `relfilenode` | Physical storage identifier in applicable cases |
| `reltuples` | Estimated number of rows |
| `relpages` | Estimated number of pages |

The values in these fields are often OIDs or estimates rather than human-readable names.

We will learn how to join catalogues to interpret them.

## 5.3 Understanding relkind

One particularly useful field is `relkind`.

It identifies the kind of relation.

Common values include:

| Value | Meaning |
|---|---|
| `r` | Ordinary table |
| `i` | Ordinary index |
| `S` | Sequence |
| `t` | TOAST table |
| `v` | View |
| `m` | Materialized view |
| `c` | Composite type relation |
| `f` | Foreign table |
| `p` | Partitioned table |
| `I` | Partitioned index |

These codes help database tools distinguish object types.

## 5.4 Find Ordinary Tables

```sql
SELECT
    oid,
    relname,
    relkind
FROM pg_class
WHERE relkind = 'r'
ORDER BY relname;
```

This finds ordinary tables represented by `relkind = 'r'`.

Partitioned tables require separate consideration because they use `relkind = 'p'`.

## 5.5 Find Indexes

```sql
SELECT
    oid,
    relname,
    relkind
FROM pg_class
WHERE relkind = 'i'
ORDER BY relname;
```

This finds ordinary indexes.

Partitioned indexes have a different relation kind.

---

# 🗂️ 6. pg_namespace — Discovering Schemas

Remember schemas from Module 04?

A schema is a namespace inside a database.

It groups database objects and helps avoid naming conflicts.

For example:

```text
DATABASE: university
│
├── public
│   ├── students
│   └── courses
│
├── academic
│   ├── examinations
│   └── results
│
└── finance
    ├── invoices
    └── payments
```

PostgreSQL records schema information through `pg_namespace`.

## 6.1 Explore Schemas

```sql
SELECT *
FROM pg_namespace;
```

For a cleaner result:

```sql
SELECT
    oid,
    nspname,
    nspowner
FROM pg_namespace
ORDER BY nspname;
```

Important columns:

| Column | Meaning |
|---|---|
| `oid` | Schema object identifier |
| `nspname` | Schema name |
| `nspowner` | Owner role OID |

## 6.2 Find Tables Along With Their Schemas

Now let's combine `pg_class` and `pg_namespace`.

```sql
SELECT
    n.nspname AS schema_name,
    c.relname AS relation_name,
    c.relkind
FROM pg_class AS c
JOIN pg_namespace AS n
    ON n.oid = c.relnamespace
WHERE c.relkind IN ('r', 'p')
ORDER BY
    n.nspname,
    c.relname;
```

What happened here?

- `pg_class` gave us relation information.
- `pg_namespace` gave us schema information.
- `relnamespace` connected a relation to its schema.

This is your first important catalogue join.

---

# 📄 7. pg_attribute — Discovering Table Columns

Now imagine you discover a table named `students`.

You know the table exists.

But you don't know its columns.

How can you investigate?

The answer is `pg_attribute`.

It stores attribute information for relations and other applicable objects.

For tables, attributes correspond to columns.

## 7.1 Explore pg_attribute

```sql
SELECT *
FROM pg_attribute
LIMIT 10;
```

A more useful query:

```sql
SELECT
    attrelid,
    attname,
    atttypid,
    attnum,
    attnotnull
FROM pg_attribute
WHERE attrelid = 'students'::regclass
AND attnum > 0
AND NOT attisdropped
ORDER BY attnum;
```

## 7.2 Important Columns

| Column | Meaning |
|---|---|
| `attrelid` | Relation OID |
| `attname` | Attribute name |
| `atttypid` | Data type OID |
| `attnum` | Attribute number |
| `attnotnull` | Whether the column is marked NOT NULL |
| `atttypmod` | Type modifier information |
| `attlen` | Type storage length metadata |
| `attisdropped` | Whether the column has been dropped |

### Why Filter attnum > 0?

System catalogues can contain special attributes.

For ordinary user-defined table columns, positive attribute numbers are the relevant ones.

### Why Filter attisdropped?

PostgreSQL can retain internal metadata for dropped columns.

Filtering them out gives a cleaner view of active columns.

## 7.3 Discover Columns of Every Table

```sql
SELECT
    n.nspname AS schema_name,
    c.relname AS table_name,
    a.attname AS column_name,
    a.attnum AS column_position,
    a.attnotnull AS is_not_null
FROM pg_class AS c
JOIN pg_namespace AS n
    ON n.oid = c.relnamespace
JOIN pg_attribute AS a
    ON a.attrelid = c.oid
WHERE c.relkind IN ('r', 'p')
AND a.attnum > 0
AND NOT a.attisdropped
AND n.nspname NOT IN ('pg_catalog', 'information_schema')
ORDER BY
    n.nspname,
    c.relname,
    a.attnum;
```

This is already becoming a useful database schema explorer.

---

# 🔠 8. pg_type — Understanding Data Types

Remember Module 03?

We studied:

- INTEGER.
- BIGINT.
- TEXT.
- BOOLEAN.
- NUMERIC.
- JSONB.
- UUID.
- Arrays.
- Domains.
- Composite types.

But how does PostgreSQL represent type definitions internally?

It uses the `pg_type` system catalogue.

## 8.1 Explore pg_type

```sql
SELECT *
FROM pg_type
LIMIT 10;
```

For a simpler result:

```sql
SELECT
    oid,
    typname,
    typtype,
    typcategory,
    typnamespace,
    typisdefined
FROM pg_type
ORDER BY typname
LIMIT 50;
```

## 8.2 Important Columns

| Column | Meaning |
|---|---|
| `oid` | Type identifier |
| `typname` | Type name |
| `typtype` | Type classification |
| `typcategory` | Broad type category |
| `typnamespace` | Containing schema OID |
| `typisdefined` | Whether the type is fully defined |
| `typlen` | Internal storage-length metadata |
| `typbyval` | Whether values are passed by value in applicable internal contexts |

## 8.3 Understanding typtype

Common type classifications include:

| Value | Meaning |
|---|---|
| `b` | Base type |
| `c` | Composite type |
| `d` | Domain |
| `e` | Enum |
| `p` | Pseudo-type |
| `r` | Range |
| `m` | Multirange |

These classifications help PostgreSQL and database tools understand type behaviour.

## 8.4 Find Column Names With Human-Readable Types

Let's combine `pg_attribute` and `pg_type`.

```sql
SELECT
    a.attname AS column_name,
    format_type(a.atttypid, a.atttypmod) AS data_type
FROM pg_attribute AS a
WHERE a.attrelid = 'students'::regclass
AND a.attnum > 0
AND NOT a.attisdropped
ORDER BY a.attnum;
```

The `format_type()` function converts internal type identifiers and modifiers into readable SQL type descriptions.

For example, it can display types such as:

```text
bigint
character varying(100)
numeric(5,2)
timestamp with time zone
```

---

# 🔐 9. pg_constraint — Discovering Database Constraints

Now let's inspect the rules that protect database integrity.

Suppose we have:

```sql
CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL UNIQUE
);

CREATE TABLE enrollments (
    enrollment_id BIGINT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id INTEGER REFERENCES courses(course_id)
);
```

How can we discover these constraints without reading the original CREATE TABLE statements?

Use `pg_constraint`.

## 9.1 Explore pg_constraint

```sql
SELECT *
FROM pg_constraint;
```

A more useful query:

```sql
SELECT
    conname,
    contype,
    conrelid::regclass AS table_name,
    confrelid::regclass AS referenced_table,
    convalidated,
    condeferrable,
    condeferred
FROM pg_constraint;
```

## 9.2 Important Columns

| Column | Meaning |
|---|---|
| `oid` | Constraint identifier |
| `conname` | Constraint name |
| `connamespace` | Containing namespace |
| `contype` | Constraint type |
| `conrelid` | Table on which the constraint exists |
| `confrelid` | Referenced relation for foreign keys |
| `conkey` | Referencing column attribute numbers |
| `confkey` | Referenced column attribute numbers |
| `convalidated` | Whether the constraint has been validated |
| `condeferrable` | Whether the constraint is deferrable |
| `condeferred` | Whether it is initially deferred |

## 9.3 Understanding contype

| Value | Meaning |
|---|---|
| `p` | Primary key |
| `u` | Unique |
| `f` | Foreign key |
| `c` | Check |
| `x` | Exclusion |

These codes help us classify constraints.

## 9.4 Find Primary Keys and Foreign Keys

```sql
SELECT
    conname,
    contype,
    conrelid::regclass AS table_name,
    confrelid::regclass AS referenced_table
FROM pg_constraint
WHERE contype IN ('p', 'f')
ORDER BY table_name, conname;
```

This helps reveal relationships between tables.

## 9.5 Find the Actual Column Names of Constraints

The constraint catalogue stores attribute numbers in `conkey` and `confkey`.

We can resolve them using `pg_attribute`.

For a simple single-column or composite foreign key, this query provides a useful starting point:

```sql
SELECT
    con.conname AS constraint_name,
    con.conrelid::regclass AS table_name,
    src.attname AS referencing_column,
    con.confrelid::regclass AS referenced_table,
    dst.attname AS referenced_column
FROM pg_constraint AS con
JOIN LATERAL unnest(con.conkey)
    WITH ORDINALITY AS src_key(attnum, ord)
    ON TRUE
JOIN LATERAL unnest(con.confkey)
    WITH ORDINALITY AS dst_key(attnum, ord)
    ON dst_key.ord = src_key.ord
JOIN pg_attribute AS src
    ON src.attrelid = con.conrelid
   AND src.attnum = src_key.attnum
JOIN pg_attribute AS dst
    ON dst.attrelid = con.confrelid
   AND dst.attnum = dst_key.attnum
WHERE con.contype = 'f'
ORDER BY
    table_name,
    constraint_name,
    src_key.ord;
```

This is useful because composite foreign keys can involve multiple columns.

The ordinality value preserves the correspondence between the referencing and referenced column positions.

---

# ⚡ 10. pg_index — Discovering Indexes

Remember our indexing modules?

We learned:

- B-Tree.
- Hash.
- GIN.
- GiST.
- SP-GiST.
- BRIN.
- Composite indexes.
- Partial indexes.
- Expression indexes.

Now let's discover their definitions.

PostgreSQL stores index metadata through `pg_index`, with the index relation itself represented in `pg_class`.

## 10.1 Explore pg_index

```sql
SELECT *
FROM pg_index;
```

A more readable query:

```sql
SELECT
    indexrelid::regclass AS index_name,
    indrelid::regclass AS table_name,
    indisunique,
    indisprimary,
    indisvalid,
    indnkeyatts,
    indnatts
FROM pg_index;
```

## 10.2 Important Columns

| Column | Meaning |
|---|---|
| `indexrelid` | Index relation OID |
| `indrelid` | Indexed table relation OID |
| `indisunique` | Whether the index is unique |
| `indisprimary` | Whether it supports a primary key |
| `indisvalid` | Whether the index is valid for normal query planning |
| `indisready` | Whether the index is ready for inserts and updates |
| `indnkeyatts` | Number of key attributes |
| `indnatts` | Total number of index attributes, including included attributes |

## 10.3 Find Indexes for One Table

```sql
SELECT
    indexrelid::regclass AS index_name,
    indisunique,
    indisprimary,
    indisvalid
FROM pg_index
WHERE indrelid = 'students'::regclass;
```

## 10.4 Find Index Definitions

Use PostgreSQL's `pg_indexes` view:

```sql
SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'students';
```

This is often more convenient when you want a human-readable CREATE INDEX definition.

---

# 🗄️ 11. pg_database — Discovering Databases

A PostgreSQL cluster can contain multiple databases.

The `pg_database` catalogue stores information about databases.

Inspect it:

```sql
SELECT
    oid,
    datname,
    datdba,
    encoding,
    datcollate,
    datctype,
    datallowconn,
    datistemplate
FROM pg_database
ORDER BY datname;
```

Important columns:

| Column | Meaning |
|---|---|
| `oid` | Database identifier |
| `datname` | Database name |
| `datdba` | Database owner role OID |
| `encoding` | Character encoding |
| `datcollate` | Collation configuration |
| `datctype` | Character classification configuration |
| `datallowconn` | Whether connections are allowed |
| `datistemplate` | Whether the database is marked as a template |

Remember that some database properties are cluster-level rather than specific to one database connection.

Also, catalogue visibility and privileges determine what information a role can inspect.

---

# 👥 12. pg_roles and pg_authid — Understanding Database Roles

PostgreSQL uses roles to manage identity and access.

A role can:

- Log in.
- Own database objects.
- Create databases, if permitted.
- Create roles, if permitted.
- Receive privileges.
- Inherit privileges from other roles.

We studied authentication and authorisation in Module 04.

Now let's inspect role metadata.

## 12.1 Explore pg_roles

```sql
SELECT
    rolname,
    rolsuper,
    rolinherit,
    rolcreaterole,
    rolcreatedb,
    rolcanlogin,
    rolreplication
FROM pg_roles
ORDER BY rolname;
```

## 12.2 Important Columns

| Column | Meaning |
|---|---|
| `rolname` | Role name |
| `rolsuper` | Superuser status |
| `rolinherit` | Inheritance behaviour |
| `rolcreaterole` | Whether role creation is allowed |
| `rolcreatedb` | Whether database creation is allowed |
| `rolcanlogin` | Whether the role can log in |
| `rolreplication` | Whether replication-related privileges are granted |

`pg_roles` is a publicly readable view exposing role information with sensitive authentication data excluded.

## 12.3 What About pg_authid?

`pg_authid` contains lower-level role information, including authentication-related fields.

Access is restricted because those fields can contain sensitive password-verifier information.

Never expose authentication metadata unnecessarily.

For ordinary role inspection, prefer `pg_roles`.

---

# 📋 13. What Is Information Schema?

So far, we have explored PostgreSQL-specific system catalogues.

But SQL is a standardised language.

Different database systems have their own internal metadata structures.

For example:

- PostgreSQL uses its own system catalogues.
- MySQL has its own metadata structures.
- SQL Server exposes its own catalogue views.
- Oracle provides its own data dictionary.

If every application had to understand every vendor's internal catalogue structure, portability would become difficult.

The SQL standard defines a metadata interface called **Information Schema**.

Information Schema provides standardised views that describe database objects.

In PostgreSQL, these views are available under:

```text
information_schema
```

## 13.1 Why Is Information Schema Useful?

It provides a more portable way to discover common database metadata.

For example:

```sql
SELECT *
FROM information_schema.tables;
```

Or:

```sql
SELECT *
FROM information_schema.columns;
```

These views are useful for:

- Schema inspection.
- Database migration tools.
- Application introspection.
- Cross-database tooling.
- Documentation generation.
- Metadata reporting.

---

# 🔍 14. Important Information Schema Views

Let's explore the most useful views.

## 14.1 information_schema.tables

Lists accessible tables and views.

```sql
SELECT
    table_catalog,
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
ORDER BY
    table_schema,
    table_name;
```

## 14.2 information_schema.columns

Lists accessible column metadata.

```sql
SELECT
    table_schema,
    table_name,
    column_name,
    ordinal_position,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY
    table_name,
    ordinal_position;
```

This is one of the most useful metadata queries for application developers.

## 14.3 information_schema.table_constraints

Lists table constraints.

```sql
SELECT
    constraint_schema,
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
ORDER BY
    table_schema,
    table_name;
```

## 14.4 information_schema.key_column_usage

Provides information about columns involved in key constraints.

```sql
SELECT
    table_schema,
    table_name,
    column_name,
    constraint_name,
    ordinal_position
FROM information_schema.key_column_usage
ORDER BY
    table_name,
    constraint_name,
    ordinal_position;
```

## 14.5 information_schema.referential_constraints

Provides information about referential constraints.

```sql
SELECT *
FROM information_schema.referential_constraints;
```

## 14.6 information_schema.views

Provides information about accessible views.

```sql
SELECT
    table_schema,
    table_name,
    view_definition
FROM information_schema.views
ORDER BY
    table_schema,
    table_name;
```

The exact visibility of view definitions can depend on ownership and privileges.

---

# ⚖️ 15. System Catalogues vs Information Schema

Now the important comparison.

| Property | System catalogues | Information Schema |
|---|---|---|
| Main purpose | PostgreSQL internal metadata | Standardised SQL metadata interface |
| Portability | PostgreSQL-specific | Designed for SQL-standard portability |
| Detail level | Rich PostgreSQL-specific details | Common standardised metadata |
| Internal implementation information | More extensive | Usually more limited |
| Typical schema | `pg_catalog` | `information_schema` |
| Common users | DBAs, database engineers, PostgreSQL tooling | Application developers, portable tooling |

## 15.1 When Should You Use System Catalogues?

Use system catalogues when you need PostgreSQL-specific information.

Examples:

- Relation storage identifiers.
- Index validity.
- PostgreSQL-specific relation types.
- Internal dependency information.
- Detailed role properties.
- Vacuum-related catalogue information.

## 15.2 When Should You Use Information Schema?

Use Information Schema when you need common structural metadata through a more standardised interface.

Examples:

- Table names.
- Column names.
- Data types.
- Common constraint definitions.
- Basic schema documentation.

## 15.3 A Practical Rule

**Use Information Schema for portable metadata discovery and system catalogues for PostgreSQL-specific engineering investigations.**

Neither is universally better.

Choose the interface based on the information you actually need.

---

# 🧩 16. How Do OIDs Connect System Catalogues?

You may have noticed something.

Many system catalogues contain numeric identifiers called OIDs.

For example:

- `pg_class.oid`
- `pg_namespace.oid`
- `pg_type.oid`
- `pg_database.oid`

What is their purpose?

An OID is an object identifier used by PostgreSQL to identify catalogue objects.

Instead of storing a complete human-readable object name everywhere, PostgreSQL can store an identifier that references another catalogue entry.

## 16.1 Example

Imagine:

```text
pg_class
--------------------------------
oid  | relname    | relnamespace
--------------------------------
5001 | students   | 2200
5002 | courses    | 2200
```

And:

```text
pg_namespace
----------------------------
oid  | nspname
----------------------------
2200 | public
```

The relation's `relnamespace` value connects it to the schema's OID.

The actual identifiers above are illustrative.

## 16.2 Resolve an OID Into a Name

PostgreSQL provides a convenient `regclass` type.

For example:

```sql
SELECT
    'students'::regclass;
```

This resolves the relation name using the current search path.

Another example:

```sql
SELECT
    oid,
    relname,
    relnamespace::regnamespace
FROM pg_class
WHERE relname = 'students';
```

The `regnamespace` type provides a readable schema representation.

Other useful OID alias types include:

- `regclass`
- `regtype`
- `regnamespace`
- `regrole`
- `regprocedure`

These are especially useful when exploring PostgreSQL catalogues.

### Important Note

OIDs are internal object identifiers, not universal permanent identifiers that should be used as application-level primary keys.

They can change when objects are recreated or moved through migration processes.

---

# 🧭 17. Discovering an Unfamiliar Database — The Detective Workflow

Now let's combine everything.

Imagine your manager gives you an unfamiliar database called:

```text
company_platform
```

You need to understand its structure.

Here is a practical investigation sequence.

## Step 1 — Discover Schemas

```sql
SELECT
    schema_name
FROM information_schema.schemata
ORDER BY schema_name;
```

## Step 2 — Discover Tables

```sql
SELECT
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
WHERE table_schema NOT IN (
    'pg_catalog',
    'information_schema'
)
ORDER BY
    table_schema,
    table_name;
```

## Step 3 — Discover Columns

```sql
SELECT
    table_schema,
    table_name,
    column_name,
    data_type,
    is_nullable,
    ordinal_position
FROM information_schema.columns
WHERE table_schema NOT IN (
    'pg_catalog',
    'information_schema'
)
ORDER BY
    table_schema,
    table_name,
    ordinal_position;
```

## Step 4 — Discover Primary and Foreign Keys

```sql
SELECT
    conname,
    contype,
    conrelid::regclass AS table_name,
    confrelid::regclass AS referenced_table
FROM pg_constraint
WHERE contype IN ('p', 'f')
ORDER BY conrelid, conname;
```

## Step 5 — Discover Indexes

```sql
SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
ORDER BY
    schemaname,
    tablename;
```

## Step 6 — Discover Roles

```sql
SELECT
    rolname,
    rolcanlogin,
    rolsuper,
    rolcreatedb,
    rolcreaterole
FROM pg_roles
ORDER BY rolname;
```

## Step 7 — Discover Table Ownership

```sql
SELECT
    n.nspname AS schema_name,
    c.relname AS table_name,
    pg_get_userbyid(c.relowner) AS owner
FROM pg_class AS c
JOIN pg_namespace AS n
    ON n.oid = c.relnamespace
WHERE c.relkind IN ('r', 'p')
AND n.nspname NOT IN (
    'pg_catalog',
    'information_schema'
)
ORDER BY
    n.nspname,
    c.relname;
```

## Step 8 — Understand Dependencies

PostgreSQL also maintains dependency information.

The `pg_depend` catalogue records dependencies between database objects.

This becomes particularly useful when investigating:

- Views depending on tables.
- Constraints depending on relations.
- Objects depending on types.
- Schema migration impact.
- DROP operations.

We will study dependency engineering more deeply in the next modules.

---

# 🧪 18. Practical Laboratory — Build Your Own Database Metadata Explorer

Now we move from learning to engineering. 🧑‍💻

We will create a small university database and investigate its structure.

## 18.1 Create the Laboratory Database

```sql
CREATE DATABASE metadata_lab;
```

Connect:

```sql
\c metadata_lab
```

## 18.2 Create a Schema

```sql
CREATE SCHEMA university;
```

## 18.3 Create Tables

```sql
CREATE TABLE university.students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    age INTEGER CHECK (age >= 16)
);
```

```sql
CREATE TABLE university.courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL
);
```

```sql
CREATE TABLE university.enrollments (
    enrollment_id BIGINT PRIMARY KEY,
    student_id BIGINT NOT NULL
        REFERENCES university.students(student_id),
    course_id INTEGER NOT NULL
        REFERENCES university.courses(course_id),
    enrollment_date DATE DEFAULT CURRENT_DATE
);
```

## 18.4 Create Additional Indexes

```sql
CREATE INDEX idx_students_name
ON university.students(name);
```

```sql
CREATE INDEX idx_enrollments_student
ON university.enrollments(student_id);
```

## 18.5 Discover the Schema

Run:

```sql
SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'university'
ORDER BY table_name;
```

## 18.6 Discover Columns

```sql
SELECT
    table_name,
    column_name,
    data_type,
    is_nullable,
    ordinal_position
FROM information_schema.columns
WHERE table_schema = 'university'
ORDER BY table_name, ordinal_position;
```

## 18.7 Discover Constraints

```sql
SELECT
    conname,
    contype,
    conrelid::regclass AS table_name,
    confrelid::regclass AS referenced_table
FROM pg_constraint
WHERE connamespace = 'university'::regnamespace
ORDER BY conrelid, conname;
```

## 18.8 Discover Indexes

```sql
SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'university'
ORDER BY tablename, indexname;
```

## 18.9 Discover Column Types Through System Catalogues

```sql
SELECT
    c.relname AS table_name,
    a.attname AS column_name,
    format_type(a.atttypid, a.atttypmod) AS data_type
FROM pg_class AS c
JOIN pg_namespace AS n
    ON n.oid = c.relnamespace
JOIN pg_attribute AS a
    ON a.attrelid = c.oid
WHERE n.nspname = 'university'
AND c.relkind IN ('r', 'p')
AND a.attnum > 0
AND NOT a.attisdropped
ORDER BY c.relname, a.attnum;
```

### Deliverable

Prepare a database metadata report containing:

1. Schema inventory.
2. Table inventory.
3. Column inventory.
4. Data type information.
5. Primary-key information.
6. Foreign-key relationships.
7. Index definitions.
8. Table ownership.
9. Object dependencies.

This is a small version of what database documentation and schema-discovery tools do.

---

# 🏢 19. Industry Application — Database Schema Discovery Tools

Imagine you are building a database migration tool.

A user connects their PostgreSQL database.

Your tool must automatically discover:

- Tables.
- Columns.
- Data types.
- Constraints.
- Indexes.
- Sequences.
- Views.
- Ownership.
- Dependencies.

How can you do that?

You query system catalogues and Information Schema.

## 19.1 ORM Connection

Object-Relational Mapping tools often need to understand database structure.

For example, a migration tool may compare:

```text
EXPECTED SCHEMA
       |
       v
ACTUAL DATABASE SCHEMA
       |
       v
   COMPARISON
       |
       v
 MIGRATION PLAN
```

It needs metadata to determine whether:

- A table is missing.
- A column has changed type.
- A constraint is missing.
- An index needs to be created.
- A migration may break dependencies.

## 19.2 Database Documentation Generator

A documentation generator can inspect metadata and automatically produce:

- Table descriptions.
- Column lists.
- Relationship diagrams.
- Index reports.
- Constraint documentation.
- Schema inventories.

## 19.3 Security Audit Tool

A security auditing tool may inspect:

- Database roles.
- Role memberships.
- Ownership.
- Object privileges.
- Public access.
- Unnecessary superuser privileges.

Metadata is therefore important for both application development and database security.

---

# 🔐 20. Metadata and Security — Important Limitations

Metadata visibility is affected by privileges.

Not every user can see every piece of database information.

For example:

- Some Information Schema views filter objects according to accessibility.
- Some catalogue views expose only information the current role is allowed to inspect.
- Sensitive role authentication details are restricted.
- Object definitions may have visibility restrictions.

Therefore, a metadata explorer must handle permission limitations.

## 20.1 Why Does This Matter?

Imagine a schema explorer connects using a restricted application role.

It may not discover every object visible to a superuser.

That does not necessarily mean the objects do not exist.

It may mean the current role cannot access the relevant metadata.

### Engineering Rule

Always distinguish between:

**Object does not exist** and **object is not visible to the current role**.

These are different conclusions.

---

# ⚠️ 21. Common Beginner Mistakes

| Mistake | Correct understanding |
|---|---|
| Metadata is application data | Metadata describes database objects and configuration |
| `pg_class` contains only tables | It describes multiple relation types |
| Every relation has the same `relkind` | Different object types have different codes |
| `pg_attribute` contains only visible columns | Dropped and system attributes may also appear |
| Every OID is a permanent global identifier | OIDs identify catalogue objects within PostgreSQL's object system |
| Information Schema exposes every internal detail | It provides standardised metadata with limited implementation detail |
| `pg_roles` exposes password verifiers | It intentionally excludes sensitive authentication data |
| `pg_constraint` stores readable column names directly | It stores attribute-number references that can be resolved through catalogues |
| All metadata is visible to every user | Privileges affect metadata visibility |
| Index definitions and table definitions are stored in one catalogue | Several catalogues work together to describe an object |

---

# 🧠 22. Engineering Connections — How Metadata Powers PostgreSQL Tools

Let's connect metadata with the engineering systems you may build in the future.

## 22.1 Database Migration Tools

They inspect the current schema and compare it with the expected schema.

## 22.2 ORM Frameworks

They can inspect database definitions to map tables and columns to application models.

## 22.3 Database Administration Tools

They use metadata to display:

- Schemas.
- Tables.
- Indexes.
- Constraints.
- Roles.
- Storage information.

## 22.4 Monitoring Systems

They combine metadata with runtime statistics to understand database health.

## 22.5 Security Tools

They inspect role configuration, ownership and privileges.

## 22.6 Schema Visualisation Tools

They inspect foreign keys and object relationships to generate ER diagrams.

### Complete Metadata Architecture

```text
                   POSTGRESQL DATABASE
                           |
                           v
                   METADATA SYSTEM
                           |
              +------------+------------+
              |                         |
              v                         v
        SYSTEM CATALOGUES        INFORMATION SCHEMA
              |                         |
              v                         v
          PostgreSQL                 Standardised
          specific data              metadata views
              |                         |
              +------------+------------+
                           |
                           v
                   DATABASE TOOLING
                           |
       +-------------------+-------------------+
       |                   |                   |
       v                   v                   v
   SCHEMA EXPLORER     MIGRATION TOOL      SECURITY AUDIT
       |                   |                   |
       v                   v                   v
  DB DOCUMENTATION    SCHEMA CHANGES       PRIVILEGE REPORT
```

This is the foundation of database introspection engineering.

---

# 🎓 23. AKTU Semester Examination Preparation

These concepts are useful for database architecture and metadata-related theory questions. 📚

## Important Definitions

**1. Database Metadata**

Information describing the structure, properties and configuration of database objects.

**2. System Catalogue**

An internal PostgreSQL catalogue containing information about database objects.

**3. pg_catalog**

The PostgreSQL system schema containing system catalogues and built-in database objects.

**4. pg_class**

A system catalogue describing relations such as tables and indexes.

**5. pg_namespace**

A system catalogue describing schemas.

**6. pg_attribute**

A system catalogue describing relation attributes and columns.

**7. pg_type**

A system catalogue describing data types.

**8. pg_constraint**

A system catalogue describing constraints.

**9. pg_index**

A system catalogue describing index metadata.

**10. Information Schema**

A set of standardised SQL metadata views.

**11. OID**

An object identifier used by PostgreSQL to identify catalogue objects.

## Important Questions

1. What is database metadata?
2. Explain PostgreSQL system catalogues.
3. Explain the role of `pg_catalog`.
4. Explain `pg_class` and its important fields.
5. Explain `pg_namespace`.
6. Explain `pg_attribute`.
7. Explain `pg_type`.
8. Explain `pg_constraint`.
9. Explain `pg_index`.
10. What is Information Schema?
11. Differentiate system catalogues and Information Schema.
12. Explain the purpose of OIDs.
13. How can database tables and columns be discovered programmatically?
14. Explain the role of metadata in database administration.
15. Explain how metadata is used by database migration tools.

## Diagram Practice

Practise drawing:

- PostgreSQL metadata architecture.
- System catalogue relationships.
- `pg_class` and `pg_namespace` relationship.
- `pg_attribute` and `pg_type` relationship.
- Constraint discovery architecture.
- System catalogues vs Information Schema.
- Database schema discovery workflow.

---

# 🧠 24. GATE Preparation — Conceptual Reasoning

Focus on these important reasoning patterns. 🎯

| Question pattern | Concept |
|---|---|
| Discover table definitions | System catalogues or Information Schema |
| Find relation type | `pg_class.relkind` |
| Find schema name | `pg_namespace` |
| Find column information | `pg_attribute` |
| Resolve data types | `pg_type` and `format_type()` |
| Discover constraints | `pg_constraint` |
| Discover indexes | `pg_index` |
| Discover roles | `pg_roles` |
| Portable metadata discovery | Information Schema |
| PostgreSQL-specific metadata | System catalogues |

### Question 1

Which catalogue stores information about relations?

**Answer:** `pg_class`.

### Question 2

Which catalogue stores schema information?

**Answer:** `pg_namespace`.

### Question 3

Which catalogue describes relation attributes?

**Answer:** `pg_attribute`.

### Question 4

Which catalogue describes PostgreSQL data types?

**Answer:** `pg_type`.

### Question 5

Which catalogue stores constraint metadata?

**Answer:** `pg_constraint`.

### Question 6

What is the main advantage of Information Schema?

**Answer:** It provides a standardised metadata interface designed for SQL portability.

### Question 7

Can a restricted database role see every metadata object?

**Answer:** Not necessarily; metadata visibility can depend on privileges.

---

# 🧪 25. Independent Engineering Challenges

Now let's see whether you can think like a database engineer instead of simply memorising catalogue names. 😎

## Challenge A — The Missing Table

A database administrator says a table exists, but your metadata explorer cannot find it.

Investigate possible explanations:

- Wrong database connection.
- Wrong schema.
- Insufficient privileges.
- Different relation type.
- Incorrect table name.
- Case-sensitive quoted identifier.

Prepare a diagnostic sequence.

## Challenge B — The Unknown Data Type

You discover a column whose internal type identifier is numeric.

Use `pg_type` and `format_type()` to resolve the human-readable type.

Explain why internal OIDs are not the same as type names.

## Challenge C — The Foreign-Key Map

Use `pg_constraint`, `pg_attribute` and relation metadata to generate a report of all foreign-key relationships.

Support composite foreign keys.

## Challenge D — The Missing Index

A developer claims a table has an index, but the query planner is not using it.

Use `pg_index` and `pg_indexes` to inspect the index definition and validity.

Explain why an index existing does not guarantee that the planner will use it.

## Challenge E — The Security Audit

Create a report showing:

- Role names.
- Login capability.
- Superuser status.
- Database creation privileges.
- Object ownership.

Explain why `pg_roles` is safer for ordinary role inspection than directly querying sensitive authentication metadata.

## Challenge F — The Database Blueprint

Create a complete schema inventory for the university database from Lab 18.

Your report must include tables, columns, types, primary keys, foreign keys, indexes and ownership.

---

# 🏆 26. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Metadata | Explain data about data |
| System catalogues | Explain their purpose |
| pg_catalog | Identify the system schema |
| pg_class | Discover relations |
| pg_namespace | Discover schemas |
| pg_attribute | Discover columns |
| pg_type | Discover data types |
| pg_constraint | Discover constraints |
| pg_index | Discover index metadata |
| pg_database | Discover databases |
| pg_roles | Discover role information |
| Information Schema | Use standardised metadata views |
| OIDs | Understand catalogue references |
| Catalogue joins | Combine metadata sources |
| Schema discovery | Investigate an unfamiliar database |
| Security awareness | Understand metadata visibility restrictions |

**Mastery rule:** You should be able to connect to an unfamiliar PostgreSQL database and generate a useful structural report without manually opening every table. 🧠

---

# 🔗 27. Knowledge Bridge — What Comes Next?

We now know how PostgreSQL stores and exposes information about its own database objects. 🚀

But metadata can describe more than tables and columns.

PostgreSQL also supports views and materialized views.

Imagine you have a complicated query that joins students, courses and examination results.

Instead of writing the entire query repeatedly, you can define a view.

A view behaves like a reusable query interface.

A materialized view goes further by storing the query result.

This introduces another important engineering question:

**How can we create reusable database interfaces, store precomputed query results and manage dependencies between database objects?** 🤔

## Next Module 19

**PostgreSQL Views, Materialized Views, Rules and Database Object Dependencies**

We will explore:

1. What is a database view?
2. How views work internally.
3. Simple and complex views.
4. View security.
5. Updatable views.
6. Materialized views.
7. Refreshing materialized views.
8. Concurrent refresh.
9. Indexes on materialized views.
10. PostgreSQL rewrite rules.
11. Object dependencies.
12. Dependency inspection using `pg_depend`.
13. DROP behaviour and CASCADE.
14. Real-world reporting architecture.

---

# ❤️ Final Thought — Metadata Is the Database's Own Documentation

Imagine someone gives you a machine without a manual. 🛠️

You could spend hours guessing how everything works.

But if the machine exposes a structured blueprint, you can investigate its components systematically.

PostgreSQL provides exactly this kind of structural information through its metadata system.

- `pg_class` tells you about relations. 🏗️
- `pg_namespace` tells you about schemas. 🗂️
- `pg_attribute` tells you about columns. 📄
- `pg_type` tells you about data types. 🔠
- `pg_constraint` tells you about integrity rules. 🔐
- `pg_index` tells you about indexes. ⚡
- `pg_roles` tells you about roles. 👥
- Information Schema provides a standardised metadata interface. 📋

**The real engineering skill is not memorising catalogue names; it is learning how to investigate an unfamiliar database, connect metadata structures and derive reliable information from them.** 🧠

And congratulations — you have now become a database detective. 🕵️‍♂️😂
