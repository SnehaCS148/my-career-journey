# 🧩 Module 25 — PostgreSQL Extensions and Advanced Database Capabilities

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `25-postgresql-extensions-and-advanced-database-capabilities.md`

---

# 🎯 1. Mission Brief — Give PostgreSQL New Superpowers!

Imagine DHritii is growing into a complete learning platform. 🚀

Its database now needs to support:

- 🔍 Fast text searching.
- 📝 Searching words even when users make small spelling mistakes.
- 🌍 Storing geographical locations.
- 📊 Monitoring expensive SQL queries.
- 🔑 Generating unique identifiers.
- 🔤 Case-insensitive text operations.
- 🧠 Specialised data-processing capabilities.

Can we implement every feature ourselves?

We could, but reinventing existing database functionality would waste development time. 😵

PostgreSQL solves this problem through **Extensions**.

## 🧠 Visualise PostgreSQL as a smartphone

```text
                 POSTGRESQL
                CORE DATABASE
                      |
       ┌──────────────┼──────────────┐
       |              |              |
       v              v              v
   SQL ENGINE       STORAGE       TRANSACTIONS
       |              |              |
       └──────────────┼──────────────┘
                      |
                 EXTENSIONS
                      |
       ┌──────────────┼──────────────┐
       |              |              |
       v              v              v
   FULL-TEXT       MONITORING     GEO-SPATIAL
    SEARCH          TOOLS          FEATURES
       |              |              |
       v              v              v
     pg_trgm    pg_stat_statements  PostGIS
```

PostgreSQL provides a core database engine, while extensions add additional database functionality.

### 🎯 Our mission

By the end of this module, you should be able to:

- Understand PostgreSQL extensions.
- Explain extension architecture.
- Install and manage extensions.
- Use `CREATE EXTENSION`.
- Inspect installed extensions.
- Understand extension dependencies.
- Use `pg_stat_statements`.
- Use `pg_trgm` for fuzzy text matching.
- Understand `citext`.
- Understand PostGIS and spatial databases.
- Explore UUID generation extensions.
- Understand extension security.
- Upgrade extensions safely.
- Investigate extension compatibility.
- Build a practical extension-based university search system.

---

# 🧠 2. First Understand — What Is a PostgreSQL Extension?

Let's begin with a simple example.

Imagine you buy a smartphone.

It already provides:

- Calling.
- Messaging.
- Camera.
- Internet access.
- Basic settings.

Now you install an application that provides navigation.

Another application provides photo editing.

Another application provides music streaming.

The smartphone's core operating system remains the foundation, but its capabilities increase.

PostgreSQL extensions follow a similar idea.

### Technical definition

A **PostgreSQL extension** is a packaged collection of additional database objects and functionality that can be installed into a PostgreSQL database.

Depending on the extension, it may provide:

- Functions.
- Operators.
- Data types.
- Index operator classes.
- Index access methods.
- Foreign-data wrappers.
- Background workers.
- Hooks into PostgreSQL functionality.
- Supporting objects and configuration.

Not every extension provides all these components.

### Example

The `pg_trgm` extension provides functionality for working with text trigrams.

The `pg_stat_statements` extension provides SQL statement execution statistics.

PostGIS provides advanced geospatial database capabilities.

### Important distinction

An extension is not necessarily a separate database server.

It extends the capabilities of PostgreSQL.

---

# 🏗️ 3. Understand the Extension Architecture

Let's understand how extensions fit into PostgreSQL.

```text
                POSTGRESQL SERVER
                       |
          ┌────────────┼────────────┐
          |            |            |
          v            v            v
       SQL ENGINE    STORAGE     EXECUTION
          |            |            |
          └────────────┼────────────┘
                       |
                EXTENSION SYSTEM
                       |
          ┌────────────┼────────────┐
          |            |            |
          v            v            v
       FUNCTIONS    DATA TYPES    OPERATORS
          |            |            |
          └────────────┼────────────┘
                       |
                 DATABASE OBJECTS
```

### What happens when you install an extension?

PostgreSQL generally performs these operations:

1. Finds the extension's installation metadata.
2. Checks whether the required files are available.
3. Executes the extension installation script.
4. Creates the extension's database objects.
5. Records the installed extension in PostgreSQL's system catalogue.

Some extensions also require server-side configuration, shared libraries or additional operating-system packages.

### Important concept

Installing the extension package on the operating system and enabling the extension inside a database are different operations.

This distinction is extremely important.

---

# 🧩 4. Extension Installation Has Two Layers

Imagine you want to install PostGIS.

There are two separate questions:

1. Are PostGIS files installed on the server?
2. Is PostGIS enabled in the database?

These are not the same thing.

## Layer 1 — Server-side installation

The PostgreSQL server needs the extension's required files.

These may include:

- Control files.
- SQL installation scripts.
- Shared libraries.
- Supporting executables or resources.

The installation method depends on your operating system and PostgreSQL distribution.

## Layer 2 — Database-level activation

Once the extension files are available, you can enable the extension inside a database.

Example:

```sql
CREATE EXTENSION pg_trgm;
```

Now the extension's database objects become available in that database.

### Visualisation

```text
       OPERATING SYSTEM
              |
              v
      INSTALL EXTENSION
          PACKAGE
              |
              v
       POSTGRESQL SERVER
              |
              v
        EXTENSION FILES
              |
              v
       CREATE EXTENSION
              |
              v
        TARGET DATABASE
              |
              v
       EXTENSION ENABLED
```

### Remember this

**Server installation makes the extension available.**

**CREATE EXTENSION enables it in a particular database.**

---

# 🛠️ 5. Your First Extension — CREATE EXTENSION

Let's work with a simple extension.

Connect to your practice database:

```sql
\c dhritii_data_lab
```

Install:

```sql
CREATE EXTENSION IF NOT EXISTS pg_trgm;
```

What does this command mean?

| Component | Meaning |
|---|---|
| `CREATE EXTENSION` | Install extension objects into the database |
| `IF NOT EXISTS` | Avoid an error if it is already installed |
| `pg_trgm` | Extension name |

Verify:

```sql
SELECT *
FROM pg_extension;
```

You should find `pg_trgm` if the installation succeeded.

### Important detail

`IF NOT EXISTS` does not verify that an already-installed extension has the version or configuration you expect.

It only avoids the duplicate-installation error.

---

# 🔍 6. Explore Installed Extensions

PostgreSQL provides system catalogues and views for extension management.

## 6.1 List installed extensions

```sql
SELECT
    extname,
    extversion,
    extnamespace::REGNAMESPACE AS extension_schema
FROM pg_extension
ORDER BY extname;
```

### Understand the columns

| Column | Meaning |
|---|---|
| `extname` | Extension name |
| `extversion` | Installed extension version |
| `extnamespace` | Schema associated with extension objects |

## 6.2 List available extensions

```sql
SELECT
    name,
    default_version,
    installed_version,
    comment
FROM pg_available_extensions
ORDER BY name;
```

This view shows extensions known to the current server installation.

An extension can be available but not installed in your current database.

## 6.3 Inspect available extension versions

```sql
SELECT
    name,
    version,
    installed
FROM pg_available_extension_versions
ORDER BY name, version;
```

This helps identify available extension versions and whether a particular version is installed.

### Visual comparison

```text
AVAILABLE EXTENSIONS
        |
        ├── pg_trgm
        ├── citext
        ├── pg_stat_statements
        └── postgis

INSTALLED IN CURRENT DATABASE
        |
        ├── pg_trgm
        └── citext
```

Availability and installation are separate states.

---

# 🧠 7. Extension Scope — Database-Level or Server-Level?

This is a common beginner confusion.

Suppose you have three databases:

```text
POSTGRESQL CLUSTER
       |
   ┌───┼────┐
   |   |    |
   v   v    v
  DB1 DB2  DB3
```

You execute:

```sql
\c database_one
CREATE EXTENSION pg_trgm;
```

The extension is installed in `database_one`.

It is not automatically installed in `database_two` or `database_three`.

### Important distinction

- Extension files are made available at the PostgreSQL server installation level.
- Extension objects are installed into an individual database.
- Some extensions additionally require shared server configuration.

### Example

```sql
\c database_one
CREATE EXTENSION citext;
```

```sql
\c database_two
CREATE EXTENSION citext;
```

These are two separate database-level installations.

---

# 🔍 8. Extension 1 — pg_trgm: Fuzzy Text Matching

Now let's explore a very useful extension.

Imagine a student searches for:

```text
"Postgres"
```

But the course title is:

```text
"PostgreSQL Database Engineering"
```

Or a student searches for:

```text
"databse"
```

But the actual course name contains:

```text
"Database Management Systems"
```

Exact matching may fail.

Can PostgreSQL find similar text?

Yes!

The `pg_trgm` extension provides trigram-based text similarity functionality.

## 8.1 What is a trigram?

A trigram is a sequence of three consecutive characters.

Consider:

```text
CAT
```

Its basic three-character sequence is:

```text
CAT
```

Now consider:

```text
DATABASE
```

Its three-character sequences are:

```text
DAT
ATA
TAB
ABA
BAS
ASE
```

PostgreSQL's `pg_trgm` uses trigram representations with its own padding and tokenisation rules.

The simple examples above illustrate the central idea.

### Visualisation

```text
DATABASE
   |
   v
D A T A B A S E
|---|
  |---|
    |---|
      |---|
        |---|
          |---|
```

Each three-character window contributes to a similarity representation.

Two strings with many overlapping trigrams may be considered similar.

## 8.2 Install pg_trgm

```sql
CREATE EXTENSION IF NOT EXISTS pg_trgm;
```

## 8.3 Understand similarity()

```sql
SELECT similarity(
    'database',
    'databse'
);
```

The function returns a similarity score.

The score is between 0 and 1 under the standard trigram similarity calculation.

A higher value indicates greater trigram similarity.

## 8.4 Compare several strings

```sql
SELECT
    similarity('database', 'databse') AS close_match,
    similarity('database', 'football') AS distant_match;
```

Observe the difference.

## 8.5 Find similar course names

Create a practice table:

```sql
CREATE TABLE courses (
    course_id BIGINT PRIMARY KEY,
    course_name TEXT NOT NULL
);
```

Insert sample records:

```sql
INSERT INTO courses VALUES
(1, 'Database Management Systems'),
(2, 'Data Structures and Algorithms'),
(3, 'Operating Systems'),
(4, 'Computer Networks'),
(5, 'Database Engineering');
```

Now search:

```sql
SELECT
    course_name,
    similarity(course_name, 'Databse') AS score
FROM courses
ORDER BY score DESC;
```

The closest matches should rank higher.

### Important distinction

Trigram similarity is not the same as understanding the meaning of a sentence.

It measures character-sequence similarity, not semantic similarity.

A search for "car" and "automobile" may have low trigram similarity even though they have related meanings.

---

# ⚡ 9. pg_trgm Operators

`pg_trgm` provides useful operators.

## Similarity operator: % 

```sql
SELECT
    'database' % 'databse';
```

This checks whether similarity exceeds the configured similarity threshold.

Inspect the threshold:

```sql
SHOW pg_trgm.similarity_threshold;
```

You can adjust it for your session:

```sql
SET pg_trgm.similarity_threshold = 0.3;
```

A lower threshold generally allows more loosely similar matches.

A higher threshold requires greater similarity.

## Word similarity

The extension also provides word-oriented similarity functions and operators.

Example:

```sql
SELECT word_similarity(
    'database',
    'advanced database engineering'
);
```

This helps compare a string with matching portions of another string.

### Important lesson

The best similarity threshold depends on the dataset and search experience.

A threshold that works for course titles may not work for names or addresses.

---

# 🔍 10. Indexing Fuzzy Search with pg_trgm

Suppose your courses table has 10 million records.

Running similarity calculations against every row may become expensive.

We need an appropriate index.

`pg_trgm` supports specialised index operator classes for:

- GIN.
- GiST.

## 10.1 GIN trigram index

```sql
CREATE INDEX idx_courses_name_trgm
ON courses
USING GIN (course_name gin_trgm_ops);
```

This can accelerate supported trigram-based searches.

Example:

```sql
SELECT *
FROM courses
WHERE course_name % 'databse';
```

## 10.2 GiST trigram index

```sql
CREATE INDEX idx_courses_name_gist
ON courses
USING GIST (course_name gist_trgm_ops);
```

GiST can support similarity searches and nearest-match ordering through supported distance operations.

Example:

```sql
SELECT
    course_name,
    course_name <-> 'databse' AS distance
FROM courses
ORDER BY distance
LIMIT 5;
```

### GIN vs GiST

| Feature | GIN | GiST |
|---|---|---|
| Trigram filtering | Supported | Supported |
| Similarity operations | Supported | Supported |
| Nearest-match distance ordering | Not the same KNN capability | Supports KNN-style distance ordering |
| Index behaviour | Inverted index | Generalised search tree |
| Best choice | Depends on filtering workload | Useful for distance-oriented search |

### Engineering lesson

Never select an index type simply because it sounds faster.

Benchmark using your real search queries and data distribution.

---

# 🔤 11. Extension 2 — citext: Case-Insensitive Text

Imagine a user registers with:

```text
Aman@example.com
```

Later, the user logs in using:

```text
aman@example.com
```

Should these values be treated as equal?

For many applications, case-insensitive comparison is useful.

PostgreSQL's `citext` extension provides a case-insensitive character string type.

## 11.1 Install citext

```sql
CREATE EXTENSION IF NOT EXISTS citext;
```

## 11.2 Create a table

```sql
CREATE TABLE user_accounts (
    user_id BIGINT PRIMARY KEY,
    email CITEXT UNIQUE
);
```

Insert:

```sql
INSERT INTO user_accounts
VALUES (
    1,
    'Aman@example.com'
);
```

Try inserting:

```sql
INSERT INTO user_accounts
VALUES (
    2,
    'aman@example.com'
);
```

The UNIQUE constraint treats the case-insensitive values as equal under the applicable `citext` behaviour, so this conflicts.

## 11.3 Case-insensitive search

```sql
SELECT *
FROM user_accounts
WHERE email = 'AMAN@EXAMPLE.COM';
```

This can match the stored value.

### Visualisation

```text
AMAN@EXAMPLE.COM
aman@example.com
Aman@Example.Com
        |
        v
 CASE-INSENSITIVE
    COMPARISON
        |
        v
   TREATED AS EQUAL
```

### Important caveat

`citext` uses case-folding behaviour associated with database locale settings.

It should not be treated as a universal solution for every internationalised text comparison.

Unicode case handling, collation and application-level normalisation still matter.

Also, email address standards have nuanced local-part semantics.

Do not assume every email provider treats every possible address as case-insensitive.

---

# 🔑 12. Extension 3 — UUID Generation

UUID stands for **Universally Unique Identifier**.

It provides a 128-bit identifier.

Example:

```text
550e8400-e29b-41d4-a716-446655440000
```

UUIDs are useful when identifiers need to be generated independently across systems.

For example:

- Distributed applications.
- Event identifiers.
- API resources.
- Synchronised records.
- Multi-service architectures.

## 12.1 Native UUID data type

PostgreSQL already provides a native `UUID` data type.

You do not need an extension just to store UUID values.

Example:

```sql
CREATE TABLE uuid_demo (
    id UUID PRIMARY KEY,
    description TEXT
);
```

## 12.2 Built-in UUID generation

Modern PostgreSQL versions provide native UUID generation functions.

For example:

```sql
SELECT gen_random_uuid();
```

This generates a random version-4 UUID.

Availability and UUID generation functions should be checked against the PostgreSQL version being used.

## 12.3 uuid-ossp extension

PostgreSQL also provides the `uuid-ossp` extension for additional UUID generation algorithms.

Install:

```sql
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
```

Example:

```sql
SELECT uuid_generate_v4();
```

Other UUID generation functions include name-based and time-based variants.

### Important distinction

- UUID is a PostgreSQL data type.
- UUID generation is a function capability.
- `uuid-ossp` is an optional extension.
- Modern PostgreSQL also has built-in UUID generation capabilities.

Do not install `uuid-ossp` automatically when native functionality already satisfies the requirement.

---

# 📊 13. Extension 4 — pg_stat_statements: Query Monitoring

Now let's move into database performance engineering.

Imagine DHritii has 1,000 users.

The application executes thousands of SQL statements.

Some queries are fast.

Some are slow.

Some are executed millions of times.

How can we identify the expensive query patterns?

This is where `pg_stat_statements` becomes useful.

It tracks planning and execution statistics for SQL statements.

### Visualisation

```text
          APPLICATION
                |
                v
         SQL STATEMENTS
                |
        ┌───────┼────────┐
        |       |        |
        v       v        v
      QUERY A QUERY B  QUERY C
        |       |        |
        └───────┼────────┘
                |
                v
        pg_stat_statements
                |
                v
         QUERY STATISTICS
                |
                v
         PERFORMANCE REVIEW
```

## 13.1 Important installation detail

Unlike some simple extensions, `pg_stat_statements` requires server-level configuration.

The shared library must be loaded through:

```conf
shared_preload_libraries = 'pg_stat_statements'
```

If other libraries are already configured, preserve them in the comma-separated list.

For example:

```conf
shared_preload_libraries = 'pg_stat_statements,other_library'
```

A server restart is required after changing this setting.

Inspect:

```sql
SHOW shared_preload_libraries;
```

Then enable the extension in the target database:

```sql
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
```

### Remember

```text
SERVER CONFIGURATION
        +
SERVER RESTART
        +
CREATE EXTENSION
        =
pg_stat_statements READY
```

## 13.2 Inspect query statistics

```sql
SELECT
    query,
    calls,
    total_exec_time,
    mean_exec_time,
    rows
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```

### Understand the fields

| Field | Meaning |
|---|---|
| `query` | Representative query text |
| `calls` | Number of executions |
| `total_exec_time` | Cumulative execution time |
| `mean_exec_time` | Average execution time |
| `rows` | Total rows retrieved or affected across calls |

The exact available columns depend on PostgreSQL and extension versions.

## 13.3 Find frequently executed queries

```sql
SELECT
    query,
    calls,
    mean_exec_time
FROM pg_stat_statements
ORDER BY calls DESC
LIMIT 10;
```

A query that takes only a few milliseconds may still be important if it executes millions of times.

## 13.4 Find expensive cumulative workloads

```sql
SELECT
    query,
    calls,
    total_exec_time
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```

This identifies statements that consume substantial cumulative execution time.

### Important distinction

- Slowest individual execution.
- Highest average execution time.
- Highest cumulative execution time.
- Highest execution frequency.

These are different performance questions.

### Security note

Query text can contain sensitive literals depending on configuration and statement handling.

Restrict access to monitoring data appropriately.

---

# 🧠 14. Understand Query Normalisation

Consider:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

And:

```sql
SELECT *
FROM students
WHERE student_id = 102;
```

These queries have the same general structure.

`pg_stat_statements` can group structurally equivalent statements using query identifiers.

This helps us understand query patterns rather than treating every literal value as a completely separate query.

Example:

```text
SELECT * FROM students WHERE student_id = 101;

SELECT * FROM students WHERE student_id = 102;

                  |
                  v

        NORMALISED QUERY PATTERN
                  |
                  v

        EXECUTION STATISTICS
```

### Why is this useful?

Suppose a query executes 2 million times.

Instead of manually investigating millions of SQL statements, you can analyse its aggregated execution statistics.

This is particularly useful in production performance monitoring.

---

# 🌍 15. Extension 5 — PostGIS: Geospatial Database Engineering

Now let's explore something interesting.

Imagine DHritii wants to build:

- Nearby learning centres.
- Campus navigation.
- University location search.
- Distance-based services.
- Geographic analytics.

A normal text column containing coordinates is not enough for advanced geographic operations.

We need geospatial capabilities.

PostGIS extends PostgreSQL with spatial data types, functions, indexes and operations.

### Technical definition

**PostGIS is a PostgreSQL extension that adds support for storing, querying, indexing and analysing geographic and geometric data.**

### Visualisation

```text
             POSTGRESQL
                  |
                  v
                POSTGIS
                  |
       ┌──────────┼──────────┐
       |          |          |
       v          v          v
     POINT      LINE       POLYGON
       |          |          |
       v          v          v
   LOCATION    ROUTE      CAMPUS AREA
```

## 15.1 Install PostGIS

The PostGIS server-side package must first be installed using the appropriate operating-system package manager or PostgreSQL distribution.

Then, in the target database:

```sql
CREATE EXTENSION postgis;
```

Verify:

```sql
SELECT PostGIS_Full_Version();
```

## 15.2 Understand spatial data

A geographic location can be represented as a point.

Example:

```text
POINT(longitude latitude)
```

A road can be represented as a line.

A campus boundary can be represented as a polygon.

### Examples

| Geometry | Example |
|---|---|
| POINT | University entrance |
| LINESTRING | Road or route |
| POLYGON | Campus boundary |
| MULTIPOINT | Multiple campus facilities |
| MULTIPOLYGON | Multiple geographic regions |

## 15.3 Create a location table

```sql
CREATE TABLE learning_centres (
    centre_id BIGINT PRIMARY KEY,
    centre_name TEXT NOT NULL,
    location GEOGRAPHY(POINT, 4326)
);
```

The `geography` type is useful for many earth-surface measurements.

The SRID 4326 identifies the commonly used WGS 84 geographic coordinate reference system.

## 15.4 Insert a point

```sql
INSERT INTO learning_centres
VALUES (
    1,
    'DHritii Learning Centre',
    ST_SetSRID(
        ST_MakePoint(82.9739, 25.3176),
        4326
    )::GEOGRAPHY
);
```

Notice the coordinate order:

```text
ST_MakePoint(longitude, latitude)
```

This is a common source of mistakes.

## 15.5 Calculate distance

```sql
SELECT
    centre_name,
    ST_Distance(
        location,
        ST_SetSRID(
            ST_MakePoint(82.98, 25.32),
            4326
        )::GEOGRAPHY
    ) AS distance_meters
FROM learning_centres;
```

This calculates distance in metres for the geography measurement.

### Important distinction: Geometry vs Geography

| Feature | Geometry | Geography |
|---|---|---|
| Coordinate interpretation | Planar coordinate system | Earth-based geographic coordinates |
| Typical operations | Planar spatial calculations | Earth-surface calculations |
| Units | Depends on coordinate reference system | Commonly metres for distance |
| Performance | Often efficient for suitable projected systems | Can be more computationally expensive |

### Engineering lesson

Choosing geometry or geography depends on the coordinate system and the accuracy required for the application.

---

# 🗺️ 16. Spatial Indexing with PostGIS

Imagine the university stores 5 million geographical locations.

A query asks:

"Find all learning centres within 5 kilometres."

Without an appropriate index, spatial filtering can become expensive.

PostGIS commonly uses GiST indexes for spatial indexing.

Create:

```sql
CREATE INDEX idx_learning_centres_location
ON learning_centres
USING GIST (location);
```

Now use:

```sql
SELECT
    centre_name
FROM learning_centres
WHERE ST_DWithin(
    location,
    ST_SetSRID(
        ST_MakePoint(82.98, 25.32),
        4326
    )::GEOGRAPHY,
    5000
);
```

This searches for locations within 5,000 metres.

### Why ST_DWithin?

It is designed to test whether two geometries or geographies are within a specified distance.

It can use suitable spatial indexes.

### Important distinction

`ST_Distance` calculates distance.

`ST_DWithin` tests whether the distance is within a specified threshold.

Use the appropriate operation for the query.

---

# 🧩 17. Extension Dependencies

Now imagine extension A requires extension B.

Can you remove B while A is still using it?

Not safely.

PostgreSQL tracks extension dependencies.

### Example

An extension may depend on objects created by another extension.

```text
EXTENSION A
     |
     v
DEPENDS ON
     |
     v
EXTENSION B
```

Inspect dependencies through PostgreSQL system catalogues when investigating complex installations.

A useful command is:

```sql
DROP EXTENSION extension_name RESTRICT;
```

RESTRICT is the default behaviour.

It prevents dropping an extension when dependent objects outside the extension would be affected.

### CASCADE

```sql
DROP EXTENSION extension_name CASCADE;
```

CASCADE can remove dependent objects as well.

### Important warning

Do not use CASCADE casually in production.

It can remove more database objects than expected.

---

# 🔄 18. Upgrade Extensions

Suppose `pg_trgm` is installed at an older version.

A newer extension version becomes available.

Can we simply reinstall it?

No.

PostgreSQL provides extension upgrade mechanisms.

Inspect:

```sql
SELECT
    name,
    installed_version,
    default_version
FROM pg_available_extensions
WHERE name = 'pg_trgm';
```

If an upgrade path is available:

```sql
ALTER EXTENSION pg_trgm UPDATE;
```

Or specify a target version:

```sql
ALTER EXTENSION pg_trgm
UPDATE TO 'target_version';
```

Replace `target_version` with an actual version available on your server.

### Important conditions

- The target version must be available.
- A valid upgrade script path must exist.
- Server-side extension files must be installed.
- Dependencies must be compatible.
- Application behaviour must be tested.

### Visualisation

```text
OLD EXTENSION VERSION
          |
          v
   CHECK UPGRADE PATH
          |
          v
   INSTALL NEW FILES
          |
          v
   ALTER EXTENSION UPDATE
          |
          v
   VERIFY DATABASE OBJECTS
```

### Professional principle

Extension upgrades are database changes.

Plan, test and document them like other production migrations.

---

# 🔐 19. Extension Security

Extensions can add powerful functionality.

Some extensions execute native code inside PostgreSQL server processes.

This means extension security matters.

### Risks

- Untrusted extension code.
- Excessive privileges.
- Vulnerable shared libraries.
- Unsafe configuration.
- Incompatible extension versions.
- Unexpected object creation.
- Privilege escalation through poorly designed functions.

### Security checklist

1. Install extensions from trusted sources.
2. Verify package provenance.
3. Keep PostgreSQL and extensions updated.
4. Restrict privileged extension installation.
5. Review extension ownership.
6. Audit SECURITY DEFINER functions.
7. Review search_path behaviour.
8. Avoid granting unnecessary privileges.
9. Test upgrades before production deployment.
10. Monitor extension-related errors.

### Important distinction

PostgreSQL supports trusted and untrusted extension installation classifications.

Whether a non-superuser can install an extension depends on its trust classification and the applicable database privileges.

Never assume every extension can be installed by an ordinary database role.

---

# ⚙️ 20. CREATE EXTENSION Options

PostgreSQL provides several useful installation options.

## Install in a particular schema

```sql
CREATE EXTENSION citext
WITH SCHEMA public;
```

This is useful when the extension supports relocatable installation.

Not every extension can be installed into an arbitrary schema.

## Install a particular version

```sql
CREATE EXTENSION pg_trgm
VERSION '1.6';
```

Use an actual available version.

## Inspect extension configuration

```sql
SELECT *
FROM pg_extension;
```

## Update extension

```sql
ALTER EXTENSION pg_trgm UPDATE;
```

## Drop extension

```sql
DROP EXTENSION pg_trgm;
```

## Drop with dependencies

```sql
DROP EXTENSION pg_trgm CASCADE;
```

### Important lesson

Extension installation, updating and removal should be treated as controlled schema-management operations.

---

# 🧪 21. Practical Laboratory — DHritii Smart Course Search

Now let's combine multiple extensions.

Our objective is to build a course-search system.

Users should be able to:

- Search course titles.
- Find approximately matching spellings.
- Search without worrying about letter case.
- Monitor expensive queries.

## Step 1 — Enable extensions

```sql
CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE EXTENSION IF NOT EXISTS citext;

CREATE EXTENSION IF NOT EXISTS pg_stat_statements;
```

Remember: `pg_stat_statements` also requires the server-level preload configuration discussed earlier.

## Step 2 — Create a course table

```sql
CREATE TABLE dhritii_courses (
    course_id BIGINT PRIMARY KEY,
    course_name TEXT NOT NULL,
    category CITEXT NOT NULL,
    description TEXT
);
```

## Step 3 — Insert sample data

```sql
INSERT INTO dhritii_courses VALUES
(
    1,
    'Database Management Systems',
    'Computer Science',
    'Relational databases and SQL engineering'
),
(
    2,
    'Data Structures and Algorithms',
    'Computer Science',
    'Core programming and algorithmic thinking'
),
(
    3,
    'Operating Systems',
    'Computer Science',
    'Processes, memory and operating system design'
),
(
    4,
    'Computer Networks',
    'Computer Science',
    'Networking protocols and communication'
);
```

## Step 4 — Create a trigram index

```sql
CREATE INDEX idx_dhritii_courses_name_trgm
ON dhritii_courses
USING GIN (course_name gin_trgm_ops);
```

## Step 5 — Search approximately

```sql
SELECT
    course_name,
    similarity(course_name, 'Databse Management') AS score
FROM dhritii_courses
ORDER BY score DESC
LIMIT 5;
```

## Step 6 — Search case-insensitively

```sql
SELECT *
FROM dhritii_courses
WHERE category = 'computer science';
```

## Step 7 — Inspect query statistics

```sql
SELECT
    calls,
    mean_exec_time,
    total_exec_time,
    query
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
```

### Expected engineering result

You now have:

- Fuzzy text matching.
- Case-insensitive category comparisons.
- Query performance monitoring.

You have extended PostgreSQL without building every feature from scratch.

---

# 🧪 22. Practical Laboratory — Extension Installation Audit

Build an extension inventory.

Run:

```sql
SELECT
    name,
    default_version,
    installed_version,
    comment
FROM pg_available_extensions
ORDER BY name;
```

Now answer:

1. Which extensions are available?
2. Which extensions are installed?
3. Which extensions have different available and installed versions?
4. Which extensions require server configuration?
5. Which extensions need operating-system packages?
6. Which extensions should be enabled in the application database?

Create a documentation table:

```sql
CREATE TABLE extension_inventory (
    extension_name TEXT PRIMARY KEY,
    installed_version TEXT,
    purpose TEXT,
    requires_restart BOOLEAN,
    security_reviewed BOOLEAN DEFAULT FALSE,
    last_reviewed TIMESTAMPTZ DEFAULT NOW()
);
```

Record your extension inventory.

This is a useful practice for real database administration.

---

# 🏭 23. Industry Case Study — DHritii Database Capability Architecture

Imagine DHritii has become a large learning platform.

Different subsystems require different database capabilities.

| Requirement | Possible extension |
|---|---|
| Fuzzy course search | pg_trgm |
| Case-insensitive identifiers or categories | citext |
| Query execution statistics | pg_stat_statements |
| Geographic search | PostGIS |
| Additional UUID algorithms | uuid-ossp |

### Architecture

```text
                DHritii PLATFORM
                       |
                       v
                POSTGRESQL CORE
                       |
          ┌────────────┼────────────┐
          |            |            |
          v            v            v
       SEARCH       MONITORING    LOCATION
          |            |            |
          v            v            v
       pg_trgm    pg_stat_statements PostGIS
          |
          v
        citext
```

### Engineering decisions

Before adding an extension, ask:

1. Does PostgreSQL already provide this functionality?
2. Does an extension solve the problem better?
3. Is the extension maintained?
4. Is it compatible with our PostgreSQL version?
5. Does it require a server restart?
6. Does it require native shared libraries?
7. Does it introduce security risks?
8. How will we upgrade it?
9. How will we test it?
10. What happens if we need to remove it?

### Professional lesson

Extensions should be selected based on real requirements, compatibility and operational cost.

Do not install every available extension just because you can.

---

# ⚠️ 24. Common Extension Management Mistakes

| Mistake | Consequence | Better approach |
|---|---|---|
| Installing OS package but not CREATE EXTENSION | Objects unavailable in database | Complete both installation layers |
| Assuming extension is cluster-wide | Other databases lack extension objects | Enable it separately in each database |
| Forgetting shared_preload_libraries | Extension features may not work | Configure and restart where required |
| Installing untrusted extension code | Security exposure | Verify source and package provenance |
| Using CASCADE blindly | Unexpected dependent objects removed | Inspect dependencies first |
| Assuming all extensions are relocatable | Installation failure | Check extension metadata |
| Ignoring version compatibility | Upgrade or runtime failure | Test supported versions |
| Installing unnecessary extensions | More maintenance and risk | Install only required capabilities |
| Ignoring extension upgrades | Security and compatibility issues | Maintain upgrade procedures |
| Assuming extensions are always portable | Environment-specific failures | Document server-side dependencies |

---

# 📝 25. AKTU Examination Preparation

## Important theory questions

**Q1. Define a PostgreSQL extension.**

A PostgreSQL extension is a packaged collection of additional database functionality that can be installed into a PostgreSQL database.

**Q2. What is CREATE EXTENSION?**

It is the SQL command used to install extension objects into the current database.

**Q3. Differentiate available and installed extensions.**

Available extensions have supporting files present on the server, whereas installed extensions have been enabled in a particular database.

**Q4. What is pg_trgm?**

It is an extension that provides trigram-based text similarity functionality.

**Q5. What is a trigram?**

A trigram is a sequence of three consecutive characters.

**Q6. What is citext?**

It is a PostgreSQL extension that provides a case-insensitive character string data type.

**Q7. What is PostGIS?**

PostGIS is an extension that provides advanced geospatial database capabilities.

**Q8. What is pg_stat_statements?**

It is an extension that collects statistics about SQL statement planning and execution.

**Q9. What is uuid-ossp?**

It is an extension that provides additional UUID generation functions.

**Q10. What is an extension dependency?**

It is a relationship in which one database object or extension requires another object or extension.

**Q11. What is ALTER EXTENSION UPDATE?**

It updates an installed extension to an available target version using a supported upgrade path.

**Q12. Why is extension security important?**

Extensions can add powerful functionality and may execute code inside PostgreSQL server processes.

---

# 🧠 26. GATE-Style Conceptual Questions

**Q1.** Which command installs an extension into the current database?

Answer: `CREATE EXTENSION`.

**Q2.** Which catalogue records installed extensions?

Answer: `pg_extension`.

**Q3.** Which view lists extensions available on the server?

Answer: `pg_available_extensions`.

**Q4.** Which extension supports trigram-based similarity?

Answer: `pg_trgm`.

**Q5.** Which extension provides a case-insensitive text type?

Answer: `citext`.

**Q6.** Which extension provides geospatial database capabilities?

Answer: PostGIS.

**Q7.** Which extension collects SQL statement statistics?

Answer: `pg_stat_statements`.

**Q8.** Does CREATE EXTENSION normally install an extension into every database in the cluster?

Answer: No.

**Q9.** Which configuration parameter is important for preloading pg_stat_statements?

Answer: `shared_preload_libraries`.

**Q10.** Does UUID storage itself require uuid-ossp?

Answer: No. PostgreSQL provides a native UUID data type.

**Q11.** Which command updates an installed extension?

Answer: `ALTER EXTENSION ... UPDATE`.

**Q12.** What does DROP EXTENSION CASCADE potentially remove?

Answer: Dependent objects affected by dropping the extension.

---

# 🧪 27. Knowledge Check

### Question 1

What is a PostgreSQL extension?

A. A separate operating system  
B. Additional database functionality  
C. A backup file  
D. A network protocol

### Question 2

Which command enables an extension in a database?

A. CREATE TABLE  
B. CREATE EXTENSION  
C. CREATE DATABASE  
D. CREATE USER

### Question 3

Which extension supports trigram similarity?

A. citext  
B. pg_trgm  
C. PostGIS  
D. uuid-ossp

### Question 4

What is a trigram?

A. Three consecutive characters  
B. Three database servers  
C. Three tables  
D. Three indexes

### Question 5

Which extension provides case-insensitive text?

A. pg_trgm  
B. citext  
C. PostGIS  
D. pg_stat_statements

### Question 6

Which extension is used for geospatial operations?

A. PostGIS  
B. uuid-ossp  
C. citext  
D. pg_trgm

### Question 7

Which extension monitors SQL statement statistics?

A. pg_trgm  
B. citext  
C. pg_stat_statements  
D. PostGIS

### Question 8

Does installing an extension into one database automatically install it into every database?

A. Yes  
B. No

### Question 9

Which configuration parameter is used to preload pg_stat_statements?

A. max_connections  
B. shared_preload_libraries  
C. work_mem  
D. search_path

### Question 10

Which command upgrades an extension?

A. ALTER EXTENSION  
B. UPDATE TABLE  
C. REINDEX DATABASE  
D. VACUUM FULL

**Answer key:** 1-B, 2-B, 3-B, 4-A, 5-B, 6-A, 7-C, 8-B, 9-B, 10-A.

---

# 🏆 28. Independent Engineering Challenges

## Beginner Challenges

1. Inspect available extensions.
2. Install `pg_trgm`.
3. Install `citext`.
4. Inspect `pg_extension`.
5. Compare similarity scores.
6. Create a case-insensitive column.
7. Generate UUID values.

## Intermediate Challenges

8. Build fuzzy course search.
9. Create a GIN trigram index.
10. Compare GIN and GiST trigram indexes.
11. Configure `pg_stat_statements`.
12. Find expensive SQL statements.
13. Install PostGIS in a practice environment.
14. Store geographic points.
15. Calculate distances.
16. Create a spatial index.

## Advanced Challenges

17. Build an extension inventory.
18. Investigate extension dependencies.
19. Test extension upgrade paths.
20. Investigate server preload requirements.
21. Review extension privileges.
22. Compare native PostgreSQL functionality with extension functionality.
23. Document an extension deployment strategy.

## Professional Challenge — DHritii PostgreSQL Capability Lab

Build a database that uses multiple extensions.

### Requirements

- Fuzzy course search.
- Case-insensitive categories.
- Query monitoring.
- UUID generation.
- Geographic learning-centre records.
- Spatial distance search.
- Extension inventory.
- Extension version audit.
- Upgrade documentation.
- Security review.

### Required evidence

- Extension installation commands.
- Extension catalogue output.
- Search queries.
- Index definitions.
- Query execution plans.
- Spatial query results.
- Extension inventory.
- Upgrade test report.
- Security review.
- Architecture documentation.

---

# 📋 29. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Extension fundamentals | Explain extension architecture |
| Installation layers | Distinguish server files and database activation |
| CREATE EXTENSION | Install an extension |
| Extension catalogues | Inspect available and installed extensions |
| pg_trgm | Implement fuzzy matching |
| Trigram indexing | Create GIN and GiST indexes |
| citext | Implement case-insensitive comparisons |
| UUID | Generate and store UUID values |
| pg_stat_statements | Inspect query statistics |
| PostGIS | Store and query geographic data |
| Extension dependencies | Investigate dependencies |
| Extension upgrades | Execute a supported upgrade |
| Security | Review extension permissions and provenance |
| Compatibility | Document version requirements |

### L2 completion standard

You should be able to identify a database capability requirement, select an appropriate extension, install it, implement its functionality and maintain it safely.

---

# 🔗 30. Knowledge Bridge — Module 26

Congratulations! 🎉

You now understand how PostgreSQL extensions expand the database engine's capabilities.

We have explored:

- Fuzzy text matching.
- Case-insensitive text.
- Query monitoring.
- UUID generation.
- Geospatial processing.

But there is another challenge.

Imagine DHritii now stores millions of JSON learning events, configuration records and flexible user-generated documents.

Some data does not naturally fit into rigid relational columns.

How can PostgreSQL store and query this semi-structured information efficiently?

This brings us to the next module.

## 🚀 Next Module 26 — JSON, JSONB and Semi-Structured Data Engineering

We will explore:

- JSON fundamentals.
- JSON vs JSONB.
- JSON operators.
- JSON functions.
- JSON arrays.
- Nested JSON documents.
- JSONB indexing.
- GIN indexes.
- JSON validation.
- Generated columns.
- Relational vs document modelling.
- JSON performance engineering.
- Practical DHritii learning-event storage project.

---

# ❤️ Final Engineering Reminder

PostgreSQL extensions allow us to expand the database engine without reinventing every capability ourselves. 🧩

Remember these principles:

1. **An extension adds database functionality.** 🚀
2. **Server-side installation and CREATE EXTENSION are separate steps.** 🛠️
3. **Extensions are normally enabled separately in each database.** 🗂️
4. **pg_trgm provides trigram-based text similarity.** 🔍
5. **citext supports case-insensitive text operations.** 🔤
6. **pg_stat_statements provides SQL execution statistics.** 📊
7. **PostGIS adds geospatial capabilities.** 🌍
8. **PostgreSQL already has a native UUID type.** 🔑
9. **Extension upgrades require compatible files and supported upgrade paths.** 🔄
10. **Extension security and maintenance are part of database engineering.** 🛡️

The professional goal is not to install the maximum number of extensions.

It is to select the right capabilities, understand their dependencies and operate them safely. ❤️
