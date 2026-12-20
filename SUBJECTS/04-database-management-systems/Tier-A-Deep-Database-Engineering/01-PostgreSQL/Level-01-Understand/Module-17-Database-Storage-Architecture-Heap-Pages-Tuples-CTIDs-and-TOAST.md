# PostgreSQL L1 — Module 17: Database Storage Architecture, Heap Pages, Tuples, CTIDs and TOAST 🏗️

> **Tier:** A — Deep Engineering  
> **Mastery level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous module:** Module 16 — MVCC Maintenance, VACUUM, ANALYZE and Autovacuum Engineering  
> **Next module:** Module 18 — PostgreSQL System Catalogues, Information Schema and Database Metadata Engineering

---

# 🎯 1. Learning Mission — Entering the PostgreSQL Storage Warehouse

Imagine you are building a university management application. 🏫

It stores:

- 100,000 student records.
- 10,000 course records.
- 500,000 examination results.
- Thousands of profile photographs.
- Documents and other large values.

You execute:

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    name TEXT,
    email TEXT,
    marks NUMERIC(5,2)
);
```

Then:

```sql
INSERT INTO students
VALUES (101, 'Aman', 'aman@example.com', 89.50);
```

You can query the record:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

But where is this row physically stored?

Is PostgreSQL storing each row as an independent file?

Does it create one file per student?

How does it locate a particular row?

What happens when a row is updated?

Where does a 100 MB document go?

These questions take us beyond SQL and into database storage engineering. 🔬

## 1.1 Our Warehouse Analogy

Imagine PostgreSQL as a huge warehouse.

| Warehouse | PostgreSQL |
|---|---|
| Entire warehouse | Database cluster |
| Storage section | Database relation |
| Shelf | Database page |
| Package | Tuple |
| Package location reference | Tuple Identifier |
| Shelf directory | Line pointer array |
| Package information label | Tuple header |
| Oversized package storage area | TOAST relation |

This analogy will help us understand the storage architecture without losing technical accuracy.

## 1.2 Learning Targets

By the end of this module, you should be able to:

1. Explain PostgreSQL's physical storage hierarchy. 🏗️
2. Understand relations and their physical files. 📁
3. Explain heap storage. 🧱
4. Understand PostgreSQL database pages. 📄
5. Identify page headers, line pointers and tuple data. 🔍
6. Explain tuple headers and MVCC metadata. 🧬
7. Understand TIDs and CTIDs. 📍
8. Explain why CTID is not a permanent row identifier. ⚠️
9. Understand TOAST and large-value storage. 📦
10. Inspect PostgreSQL storage information using SQL. 🧪
11. Connect physical storage with indexes, VACUUM and WAL. 🔗

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Before entering physical storage, let's connect our previous learning. 🔗

| Previous module | What we learned | Connection to storage |
|---|---|---|
| Module 05 | SQL execution pipeline | The executor accesses physical database structures |
| Module 07 | B-Tree indexing | Index entries help locate table tuples |
| Module 08 | Index types | Different index structures reference stored data |
| Module 09 | Constraints | Data integrity is enforced over stored values |
| Module 10 | Transactions | Transaction changes affect stored tuple versions |
| Module 11 | MVCC | Multiple tuple versions can coexist |
| Module 14 | Locks | Concurrent changes coordinate access to storage |
| Module 15 | WAL | Storage modifications generate recovery information |
| Module 16 | VACUUM and Autovacuum | Obsolete tuple versions are reclaimed |

Three concepts are particularly important:

- **Heap:** The primary table storage structure for ordinary PostgreSQL tables. 🧱
- **Index:** A separate structure that helps locate rows efficiently. 🔍
- **Tuple:** A stored row version. 📄

Remember:

An index is not the table itself.

It is a separate data structure that helps PostgreSQL find table data.

---

# 🏗️ 3. PostgreSQL Physical Storage Hierarchy

Let's start at the top.

PostgreSQL stores database information using a hierarchy of storage structures.

```text
POSTGRESQL INSTANCE
        |
        v
DATABASE CLUSTER
        |
        +----------------------+
        |                      |
        v                      v
    DATABASE A             DATABASE B
        |
        v
      SCHEMA
        |
        v
      TABLE
        |
        v
   TABLE STORAGE
        |
        v
    HEAP PAGES
        |
        v
      TUPLES
        |
        v
   ROW DATA
```

This is a conceptual hierarchy.

A PostgreSQL database cluster contains multiple databases managed by one PostgreSQL instance.

A schema is a namespace inside a database.

A table is a relation.

An ordinary table's heap storage is organised into pages.

## 3.1 What Is a Relation?

In PostgreSQL terminology, a relation is a database object with storage or relation-like structure.

Examples include:

- Tables.
- Indexes.
- Materialized views.
- Sequences.
- Some other storage-backed objects.

Not every object called a view has its own heap storage.

For example, a normal SQL view generally stores a query definition rather than an independent copy of its result rows.

## 3.2 What Is a Heap?

A heap is PostgreSQL's ordinary table storage structure.

It stores table tuples in pages.

The word heap here does not mean a binary heap data structure used in algorithms.

It refers to a database storage organisation.

**Important:** PostgreSQL heap tables do not generally maintain rows in primary-key order.

If you insert student IDs in this order:

```text
105, 101, 109, 102
```

you should not assume the table's physical storage will permanently follow that order.

SQL query results have no guaranteed ordering unless you explicitly use `ORDER BY`.

## 3.3 What Is a Tablespace?

A tablespace allows database objects to be stored in a different filesystem location.

For example:

```sql
CREATE TABLESPACE fast_storage
LOCATION '/database/fast_storage';
```

The location must exist and have appropriate ownership and permissions.

Tablespaces provide a way to control where PostgreSQL stores relation files.

They do not automatically make a database faster.

Storage characteristics, workload and configuration determine actual performance.

---

# 📁 4. How PostgreSQL Stores Table Files

PostgreSQL stores relation data in files inside its data directory or associated tablespace locations.

Each relation has an internal identifier called a **relfilenode**.

The relfilenode helps PostgreSQL identify the physical storage file associated with a relation.

## 4.1 Find the Data Directory

```sql
SHOW data_directory;
```

This shows the PostgreSQL data directory.

The actual location depends on your installation.

## 4.2 Find a Table's Relation Identifier

```sql
SELECT
    oid,
    relname,
    relkind,
    relfilenode
FROM pg_class
WHERE relname = 'students';
```

This query inspects the system catalogue.

Important columns:

| Column | Meaning |
|---|---|
| `oid` | Object identifier |
| `relname` | Relation name |
| `relkind` | Type of relation |
| `relfilenode` | Current physical storage identifier in applicable cases |

A relation's OID and relfilenode are not interchangeable.

A relation can have a different physical storage identifier after certain operations, such as a table rewrite.

Also, not every relation uses an ordinary independent heap file.

## 4.3 PostgreSQL Relation Forks

A PostgreSQL relation can have multiple physical forks.

The important ones are:

| Fork | Purpose |
|---|---|
| Main fork | Main relation data |
| FSM fork | Free Space Map |
| VM fork | Visibility Map |
| Init fork | Initialisation fork used for unlogged relations |

Let's understand these.

### Main Fork

The main fork stores the primary relation pages.

For an ordinary table, this is where the heap pages are stored.

For an index, it stores index pages.

### Free Space Map (FSM)

The Free Space Map tracks available free space in relation pages.

PostgreSQL uses it to help find pages that may have room for new tuple data.

### Visibility Map (VM)

The Visibility Map tracks page-level visibility information.

It is important for vacuum optimisation and index-only scans.

We will connect this to our earlier indexing and MVCC lessons.

### Init Fork

The init fork is associated with unlogged relations.

It allows PostgreSQL to restore an unlogged relation to its initial state after a crash.

It is not used for every ordinary logged table.

---

# 📄 5. What Is a PostgreSQL Database Page?

Now we enter the main storage unit.

A PostgreSQL database page is a fixed-size block of storage.

The default PostgreSQL block size is commonly:

```text
8192 bytes = 8 KB
```

However, the block size is a build-time property and can vary.

You can inspect it:

```sql
SHOW block_size;
```

Or:

```sql
SELECT current_setting('block_size');
```

## 5.1 Why Use Pages?

Imagine storing millions of individual rows directly as separate filesystem operations.

That would be inefficient.

Instead, PostgreSQL organises data into pages.

Pages allow PostgreSQL to manage storage, caching and I/O in manageable blocks.

A page is also the basic unit used by many internal storage operations.

## 5.2 Warehouse Shelf Analogy

Imagine one shelf can hold a limited amount of material.

```text
SHELF — 8 KB

+----------------------------------+
| Package A                        |
| Package B                        |
| Package C                        |
| Package D                        |
| Free Space                       |
+----------------------------------+
```

A PostgreSQL page similarly contains metadata, tuple references, tuple data and free space.

The exact layout is more sophisticated.

---

# 🧩 6. Anatomy of a PostgreSQL Heap Page

Now let's inspect the structure.

A standard PostgreSQL heap page is organised conceptually like this:

```text
+--------------------------------------+
|                                      |
|          PAGE HEADER                 |
|                                      |
+--------------------------------------+
|                                      |
|          LINE POINTERS              |
|                                      |
|       ItemId 1                       |
|       ItemId 2                       |
|       ItemId 3                       |
|       ItemId 4                       |
|                                      |
+--------------------------------------+
|                                      |
|                                      |
|           FREE SPACE                 |
|                                      |
|                                      |
+--------------------------------------+
|                                      |
|          TUPLE DATA                  |
|                                      |
|       Tuple 4                        |
|       Tuple 3                        |
|       Tuple 2                        |
|       Tuple 1                        |
|                                      |
+--------------------------------------+
```

This diagram is simplified and not drawn to scale.

The important components are:

1. Page header.
2. Line pointer array.
3. Free space.
4. Tuple storage area.

Let's explore each one.

---

# 🧠 7. Page Header — The Page's Control Centre

Every standard PostgreSQL page begins with a page header.

The header stores information about the page's internal state.

Important fields include:

- `pd_lsn`
- `pd_checksum`
- `pd_flags`
- `pd_lower`
- `pd_upper`
- `pd_special`
- `pd_pagesize_version`
- `pd_prune_xid`

Let's understand the important ones.

## 7.1 pd_lsn

This stores the LSN associated with the page's latest relevant WAL change.

It helps connect a data page with the WAL stream.

Remember Module 15?

We learned that WAL records have Log Sequence Numbers.

The page's LSN helps PostgreSQL reason about recovery and page changes.

## 7.2 pd_checksum

This field is associated with page checksums when enabled.

Page checksums help detect certain forms of page corruption.

A checksum is not a complete protection against every possible storage failure.

## 7.3 pd_lower

This indicates the boundary between the page header and the line pointer array's free region.

## 7.4 pd_upper

This indicates the upper boundary of free space before the tuple data area.

## 7.5 pd_special

This indicates the beginning of special space.

For ordinary heap pages, there is typically no separate access-method special area, so the special-space boundary is at the page end.

Some index page formats use special space for access-method-specific information.

## 7.6 Why Are pd_lower and pd_upper Important?

Imagine a page as a room.

- `pd_lower` marks where the directory has ended.
- `pd_upper` marks where the stored packages begin.
- The space between them is available for growth.

```text
PAGE
+---------------------------+
| HEADER                    |
+---------------------------+
| LINE POINTERS             |
+---------------------------+
|                           |
|      FREE SPACE           |
|                           |
+---------------------------+
| TUPLE DATA                |
+---------------------------+
```

The page can accommodate new data while sufficient free space remains.

---

# 📍 8. Line Pointers — The Page's Internal Directory

Now imagine a warehouse where packages are stored at different positions.

You do not want to search the entire shelf blindly.

You maintain a directory that tells you where each package is located.

PostgreSQL uses line pointers for a similar purpose.

A line pointer is an item identifier in the page's line pointer array.

It identifies the location and state of a tuple item within that page.

## 8.1 Example

Imagine a page containing four tuple references:

```text
LINE POINTER ARRAY

+------------------+
| ItemId 1         | -----> Tuple A
+------------------+
| ItemId 2         | -----> Tuple B
+------------------+
| ItemId 3         | -----> Tuple C
+------------------+
| ItemId 4         | -----> Tuple D
+------------------+
```

The line pointer stores information such as the tuple's offset and length, along with status information.

The actual tuple bytes are stored elsewhere in the page.

## 8.2 Why Are Line Pointers Useful?

They help PostgreSQL locate tuple data within a page.

They also allow tuple storage positions to change without necessarily changing the line pointer's logical slot.

For example, page compaction can move tuple bytes while updating the relevant line pointer.

This is one reason a tuple's physical byte offset and its item identifier are different concepts.

## 8.3 Line Pointer States

PostgreSQL uses several line pointer states.

The important conceptual states include:

- Unused.
- Normal.
- Redirect.
- Dead.

A redirect item can be relevant to HOT update chains.

We will study HOT updates later in our engineering progression.

---

# 📦 9. Tuple Storage — Where Row Data Lives

Now we reach the actual row data.

A tuple is PostgreSQL's internal representation of a stored row version.

For example:

```sql
INSERT INTO students
VALUES (
    101,
    'Aman',
    'aman@example.com',
    89.50
);
```

The logical row contains:

```text
student_id = 101
name       = Aman
email      = aman@example.com
marks      = 89.50
```

PostgreSQL stores this information using an internal tuple representation.

A tuple contains:

1. A tuple header.
2. Attribute data.
3. Potential alignment padding.
4. Other representation details depending on data types and storage.

The exact layout is not simply a sequence of text values separated by commas.

It is a binary storage representation.

---

# 🧬 10. Tuple Header — MVCC Information Inside a Row

Remember MVCC?

PostgreSQL needs to determine:

- Which transaction created a tuple version.
- Which transaction deleted or superseded it.
- Whether the tuple is visible to a particular snapshot.
- Whether the tuple has certain internal properties.

Tuple headers store important metadata for this purpose.

A PostgreSQL heap tuple header contains fields such as:

| Field | Purpose |
|---|---|
| `t_xmin` | Transaction ID associated with tuple insertion |
| `t_xmax` | Transaction ID associated with deletion or update-related marking |
| `t_cid` | Command identifier information |
| `t_ctid` | Tuple identifier or update-chain reference |
| `t_infomask` | Tuple state flags |
| `t_infomask2` | Additional tuple flags and attribute information |
| `t_hoff` | Offset to the user-data area |

These are internal implementation details.

## 10.1 xmin

`xmin` identifies the transaction associated with inserting the tuple version.

Example:

```text
Transaction 500 inserts a row.

Tuple xmin = 500
```

This helps PostgreSQL evaluate visibility.

## 10.2 xmax

`xmax` stores transaction-related information associated with deleting or updating a tuple version.

For a tuple that has not been deleted or superseded, the field may be unset or may contain other transaction-related state.

Do not interpret every non-zero `xmax` as proof that a tuple is already dead.

Visibility rules are more complex.

## 10.3 ctid

`ctid` identifies the tuple's physical location using a block number and an item number.

For example:

```text
(12, 4)
```

This means:

- Block number: 12.
- Item number: 4.

We will explore this in detail shortly.

## 10.4 infomask

The tuple header contains flags that describe tuple properties and transaction-related state.

These flags help PostgreSQL interpret tuple metadata efficiently.

## 10.5 t_hoff

This identifies where the tuple's user-data portion begins.

The header can contain optional information and alignment requirements.

Therefore, PostgreSQL cannot always assume that the user-data area starts at one fixed byte offset.

---

# 🧠 11. How Are Column Values Stored Inside a Tuple?

Let's examine a simple table.

```sql
CREATE TABLE student_profile (
    id INTEGER,
    name TEXT,
    age INTEGER,
    active BOOLEAN
);
```

A logical row might be:

```text
(101, 'Aman', 20, TRUE)
```

A beginner may imagine PostgreSQL stores it like this:

```text
101|Aman|20|TRUE
```

But that is not the actual storage representation.

PostgreSQL stores typed values in a binary representation.

## 11.1 Attribute Layout

A tuple's user-data area contains attribute values.

However, the physical layout is influenced by:

- Data type representation.
- Alignment requirements.
- NULL values.
- Variable-length data.
- Storage settings.
- Tuple header information.

## 11.2 Alignment

Some data types require alignment to particular byte boundaries.

For example, a value may need to begin at a 4-byte or 8-byte aligned position.

PostgreSQL can insert padding bytes to satisfy alignment requirements.

This is why the physical tuple size may not equal the simple sum of the visible column sizes.

## 11.3 NULL Values

NULL values are represented using tuple metadata rather than by storing the ordinary data value.

The tuple header can contain a NULL bitmap when required.

The NULL bitmap indicates which attributes are NULL.

This avoids treating NULL as a normal zero-length or zero-valued field.

## 11.4 Variable-Length Data

Types such as TEXT and BYTEA can contain variable-length data.

Their internal representation differs from fixed-size values such as INTEGER.

Some larger values may be compressed or stored externally through TOAST.

We will explore that shortly.

---

# 📐 12. Why Does Tuple Layout Matter?

Imagine two tables.

### Table A

```sql
CREATE TABLE compact_table (
    id INTEGER,
    age INTEGER
);
```

### Table B

```sql
CREATE TABLE flexible_table (
    id INTEGER,
    description TEXT,
    metadata JSONB,
    attachment BYTEA
);
```

These tables have very different storage characteristics.

Table A contains relatively simple fixed-size values.

Table B may contain large variable-length values.

Its storage behaviour can involve compression, external storage and TOAST relations.

Understanding tuple layout helps engineers investigate:

- Table size.
- Row width.
- Cache utilisation.
- Page density.
- Storage overhead.
- Large-value handling.
- Update behaviour.

---

# 📍 13. What Is a Tuple Identifier (TID)?

A TID identifies a tuple's location in a PostgreSQL heap relation.

It consists of two components:

```text
TID = (BLOCK NUMBER, ITEM NUMBER)
```

For example:

```text
(12, 4)
```

means:

```text
Block 12
Item 4
```

The block identifies a heap page.

The item number identifies a line pointer inside that page.

## 13.1 TID Visualisation

```text
HEAP RELATION
      |
      v
+-------------+
| PAGE 0      |
+-------------+
| PAGE 1      |
+-------------+
| PAGE 2      |
+-------------+
| PAGE 3      |
+-------------+
| PAGE 4      |
+-------------+

PAGE 2
+-------------+
| Item 1      |
| Item 2      |
| Item 3      |
| Item 4      |
+-------------+

TID = (2, 4)
```

This is a conceptual example.

The block and item values identify a tuple location in the relation.

## 13.2 Why Are TIDs Useful?

TIDs are important for:

- Index-to-heap navigation.
- Tuple identification.
- Heap access.
- Internal update and visibility mechanisms.
- Low-level storage investigation.

A PostgreSQL index commonly stores information that allows the executor to locate corresponding heap tuples.

---

# ⚠️ 14. What Is CTID?

PostgreSQL exposes a system column named `ctid`.

It identifies the physical location of a particular row version within its table.

You can inspect it:

```sql
SELECT
    ctid,
    student_id,
    name
FROM students;
```

Example output:

```text
 ctid  | student_id | name
-------+------------+------
 (0,1) | 101        | Aman
 (0,2) | 102        | Riya
 (1,1) | 103        | Arjun
```

These values are illustrative.

Your actual values will depend on the table's physical storage.

## 14.1 Is CTID a Permanent Row ID?

No.

This is extremely important.

CTID identifies a physical tuple version location.

It is not a permanent logical identifier.

A row's CTID can change after:

- UPDATE operations that create a new tuple version.
- Table rewrites.
- VACUUM FULL.
- Other storage-reorganising operations.

## 14.2 Why Can UPDATE Change CTID?

Consider:

```sql
SELECT
    ctid,
    student_id,
    name
FROM students
WHERE student_id = 101;
```

Suppose the row has:

```text
ctid = (0, 1)
```

Now execute:

```sql
UPDATE students
SET name = 'Aman Singh'
WHERE student_id = 101;
```

PostgreSQL commonly creates a new tuple version.

The new version can occupy a different location.

The old tuple's update-chain metadata can point toward the newer version.

Therefore, the current row version may have a different CTID.

## 14.3 Should Applications Use CTID as a Primary Key?

Absolutely not.

Use a stable logical identifier instead.

For example:

```sql
student_id BIGINT PRIMARY KEY
```

A primary key identifies the logical entity.

CTID identifies a physical tuple location.

These solve completely different problems.

---

# 🔗 15. How Do Indexes Find Rows in Heap Storage?

Now connect physical storage to our earlier indexing modules.

Imagine this query:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

If a suitable index exists, PostgreSQL may use it to locate the matching heap tuple.

Conceptually:

```text
             SQL QUERY
                 |
                 v
          INDEX SEARCH
                 |
                 v
         INDEX ENTRY FOUND
                 |
                 v
          HEAP TID FOUND
                 |
                 v
          HEAP PAGE READ
                 |
                 v
          LINE POINTER FOUND
                 |
                 v
            TUPLE READ
                 |
                 v
        MVCC VISIBILITY CHECK
                 |
                 v
          ROW RETURNED
```

This is a simplified execution path.

The actual process can involve buffer caching, bitmap scans, index-only scans and additional visibility checks.

## 15.1 Why Is This Important?

An index does not generally store every complete row as a duplicate copy of the heap table.

It stores index-specific search information and references that help locate matching tuples.

The executor must still apply the relevant visibility and qualification rules.

## 15.2 Index-Only Scan Connection

Remember Module 07?

An index-only scan can return data from the index without visiting the heap for every matching tuple, provided the required columns are available in the index and visibility information allows it.

PostgreSQL's Visibility Map helps determine whether heap visibility checks can be skipped for particular pages.

This connects directly to VACUUM.

---

# 👁️ 16. Visibility Map — How PostgreSQL Tracks Page Visibility

The Visibility Map is a separate structure associated with a relation.

It tracks two important page-level properties:

- All-visible.
- All-frozen.

Let's understand them.

## 16.1 All-Visible

A page is marked all-visible when all tuples on that page are visible to all current and future transactions under the relevant visibility rules.

This helps PostgreSQL optimise index-only scans.

If a page is marked all-visible, PostgreSQL may avoid visiting the heap to verify tuple visibility.

## 16.2 All-Frozen

A page marked all-frozen contains tuples whose transaction IDs have been frozen according to PostgreSQL's rules.

This helps VACUUM avoid repeatedly examining pages that do not require further freezing work.

## 16.3 Visualisation

```text
HEAP TABLE

+---------------------+
| PAGE 0              |
| All-visible         |
| All-frozen          |
+---------------------+
| PAGE 1              |
| Not all-visible     |
+---------------------+
| PAGE 2              |
| All-visible         |
+---------------------+
```

The actual Visibility Map stores compact page-level information.

It does not store the visibility status of every tuple individually.

## 16.4 Why Does VACUUM Matter Here?

VACUUM can update visibility information when it determines that page contents satisfy the relevant conditions.

This is another reason routine maintenance improves query performance.

---

# 📦 17. What Is TOAST?

Now imagine a student uploads a profile document.

The database stores:

```text
student_id = 101
name       = Aman
document   = A very large binary value
```

What if the document is several megabytes?

PostgreSQL pages are commonly 8 KB.

Storing very large values directly inside ordinary heap tuples would create serious storage and access problems.

PostgreSQL therefore provides a mechanism called:

**TOAST — The Oversized-Attribute Storage Technique.**

TOAST handles large variable-length values.

It can compress values and store large values outside the main heap tuple.

## 17.1 Why Is TOAST Necessary?

Imagine a row contains:

```text
id          = 101
name        = Aman
description = 20 KB
document    = 5 MB
```

A single heap tuple cannot simply grow without limit.

TOAST helps PostgreSQL handle large values while keeping the main heap storage more manageable.

## 17.2 TOAST Strategies

PostgreSQL supports several storage strategies for eligible variable-length attributes.

| Strategy | General behaviour |
|---|---|
| PLAIN | No compression or out-of-line storage |
| EXTENDED | Compression and out-of-line storage can be used |
| EXTERNAL | Out-of-line storage without compression |
| MAIN | Prefer inline storage and compression; out-of-line storage can still be used when necessary |

The default strategy for many variable-length types is EXTENDED.

The actual behaviour depends on the data type and storage configuration.

## 17.3 TOAST Visualisation

```text
                 TABLE: STUDENTS
                       |
                       v
             +---------------------+
             | student_id = 101    |
             | name = Aman         |
             | document = TOAST REF|
             +---------------------+
                       |
                       v
                 TOAST RELATION
                       |
              +--------+--------+
              |        |        |
              v        v        v
           CHUNK 1  CHUNK 2  CHUNK 3
              |        |        |
              +--------+--------+
                       |
                       v
               LARGE VALUE RECONSTRUCTED
```

This is a conceptual representation.

A TOAST relation stores large values in chunks.

The main table stores a reference to the external value when out-of-line storage is used.

## 17.4 Is Every Large Value Stored Outside the Heap?

No.

PostgreSQL first considers the tuple's storage requirements and the configured storage strategy.

A value may remain inline, be compressed, or be stored out of line.

TOAST is not a rule that sends every TEXT or JSONB value to another relation.

---

# 🧪 18. Practical Laboratory — Understanding TOAST

Let's create a table with a large text column.

```sql
CREATE TABLE toast_lab (
    id BIGINT PRIMARY KEY,
    description TEXT
);
```

Insert a large value:

```sql
INSERT INTO toast_lab
VALUES (
    1,
    repeat('PostgreSQL storage engineering ', 10000)
);
```

Inspect the table:

```sql
SELECT
    id,
    pg_column_size(description)
FROM toast_lab;
```

Inspect the total relation size:

```sql
SELECT
    pg_size_pretty(pg_relation_size('toast_lab')) AS main_relation_size,
    pg_size_pretty(pg_total_relation_size('toast_lab')) AS total_relation_size;
```

### Understand the Difference

`pg_relation_size()` reports the size of the specified relation fork, normally the main fork when called without a fork argument.

`pg_total_relation_size()` includes the table's associated indexes and TOAST storage, as well as applicable auxiliary storage.

For a table with large external values, the difference can be significant.

Inspect its TOAST relation:

```sql
SELECT
    c.relname AS table_name,
    c.reltoastrelid::regclass AS toast_relation
FROM pg_class AS c
WHERE c.relname = 'toast_lab';
```

If the table has a TOAST relation, PostgreSQL will report its relation name.

The exact storage outcome depends on the value, tuple size and storage strategy.

---

# 🔍 19. Practical Laboratory — Inspect Heap Pages

PostgreSQL provides low-level extensions and utilities for examining page contents.

One useful extension is `pageinspect`.

It allows database engineers to inspect internal page structures.

It is a diagnostic tool, not something every application needs.

## 19.1 Install the Extension

On a suitable PostgreSQL installation:

```sql
CREATE EXTENSION pageinspect;
```

You need the necessary privileges and extension files installed.

## 19.2 Create a Small Table

```sql
CREATE TABLE page_lab (
    id INTEGER,
    name TEXT
);
```

Insert sample rows:

```sql
INSERT INTO page_lab
SELECT
    value,
    'student_' || value
FROM generate_series(1, 100) AS value;
```

## 19.3 Inspect the Page Header

```sql
SELECT *
FROM page_header(
    get_raw_page('page_lab', 0)
);
```

This can expose fields such as:

- Page LSN.
- Checksum.
- Flags.
- Lower boundary.
- Upper boundary.
- Special-space boundary.
- Page size and version information.
- Pruning-related information.

## 19.4 Inspect Heap Page Items

```sql
SELECT *
FROM heap_page_items(
    get_raw_page('page_lab', 0)
);
```

This can show information about line pointers and tuple storage.

The exact output includes implementation-level fields that may vary by PostgreSQL version.

## 19.5 Inspect Tuple Information

You can examine values such as:

- `lp`
- `lp_off`
- `lp_len`
- `lp_flags`
- `t_xmin`
- `t_xmax`
- `t_ctid`
- `t_infomask`
- `t_hoff`

These fields connect directly to our tuple-header and line-pointer lessons.

### Important Safety Rule

`pageinspect` exposes internal storage details.

Use it on disposable learning tables.

Do not modify database pages manually.

---

# 🧪 20. Practical Laboratory — CTID Investigation

Let's observe CTID changes.

## 20.1 Create a Table

```sql
CREATE TABLE ctid_lab (
    id INTEGER PRIMARY KEY,
    name TEXT
);
```

## 20.2 Insert Data

```sql
INSERT INTO ctid_lab
VALUES
(1, 'Aman'),
(2, 'Riya'),
(3, 'Arjun');
```

## 20.3 Inspect CTIDs

```sql
SELECT
    ctid,
    id,
    name
FROM ctid_lab
ORDER BY id;
```

Record the output.

## 20.4 Update One Row

```sql
UPDATE ctid_lab
SET name = 'Aman Singh'
WHERE id = 1;
```

Inspect again:

```sql
SELECT
    ctid,
    id,
    name
FROM ctid_lab
ORDER BY id;
```

Observe whether the CTID changed.

A new tuple version is normally created, but the exact physical location depends on storage conditions and HOT-update eligibility.

## 20.5 Understand the Result

If CTID changes, that demonstrates why CTID should not be used as a permanent logical identifier.

If it does not change in a particular experiment, do not conclude that CTID is stable.

Physical storage behaviour depends on the update path and page conditions.

---

# 🏢 21. Industry Case Study — A Database Full of Large User Documents

Imagine a document-management platform.

It stores:

- User IDs.
- File names.
- File descriptions.
- Document metadata.
- Large binary documents.

An engineer notices:

```text
Main table size: 200 MB
Total table size: 8 GB
```

Why is the total size so much larger?

One possible reason is substantial TOAST storage.

The engineer should investigate:

1. Whether large values are stored out of line.
2. Whether TOAST compression is effective.
3. Whether the application needs to retrieve large values in every query.
4. Whether large files should instead be stored in external object storage.
5. Whether the database should retain only metadata and an object-storage reference.

## 21.1 Database vs Object Storage

A database can store binary values using BYTEA and TOAST.

However, very large files may be better managed using dedicated object storage, depending on application requirements.

For example:

```text
APPLICATION
    |
    v
POSTGRESQL
    |
    +----------------------+
    |                      |
    v                      v
FILE METADATA          OBJECT STORAGE
    |                      |
    v                      v
FILE NAME              LARGE DOCUMENT
FILE SIZE              BINARY CONTENT
FILE HASH              FILE CONTENT
OBJECT KEY
```

The database can store metadata, access rules and object references.

The object storage system stores the large file itself.

This is an architectural trade-off, not a universal rule.

---

# ⚠️ 22. Common Beginner Mistakes

| Misunderstanding | Correct understanding |
|---|---|
| PostgreSQL stores one file per row | Tables are stored using relation files and pages |
| Heap means binary heap | PostgreSQL heap is an ordinary table storage structure |
| Every page is always exactly 8 KB | 8 KB is common, but build-time block size can vary |
| Every row is permanently stored at one location | Tuple versions can move or be rewritten |
| CTID is a permanent primary key | CTID identifies a physical tuple version location |
| Indexes contain the entire table | Indexes store search structures and tuple references or relevant indexed values |
| VACUUM removes every old tuple immediately | Visibility horizons can delay cleanup |
| TOAST stores every TEXT value externally | TOAST is used when storage requirements and strategy require it |
| Page headers contain user data | Page headers contain page-management metadata |
| A large row always occupies one page | Large values can be compressed or stored out of line |
| Visibility Map stores every tuple's visibility | It tracks page-level visibility properties |

---

# 🧠 23. Engineering Connections — One Storage System, Many Components

Let's connect the major concepts.

## 23.1 Heap and Index

The heap stores table tuples.

The index helps locate them.

## 23.2 Heap and MVCC

The heap contains tuple versions with transaction-related metadata.

MVCC uses that metadata to determine visibility.

## 23.3 Heap and VACUUM

VACUUM reclaims space occupied by obsolete tuple versions.

## 23.4 Heap and WAL

Changes to heap pages generate WAL information.

WAL supports crash recovery.

## 23.5 Heap and Visibility Map

The Visibility Map tracks page-level visibility information.

This can help optimise index-only scans.

## 23.6 Heap and TOAST

TOAST allows large variable-length values to be compressed or stored outside the main heap tuple.

### Complete Architecture Diagram

```text
                    SQL QUERY
                        |
                        v
                 QUERY EXECUTOR
                        |
              +---------+---------+
              |                   |
              v                   v
           INDEX               HEAP TABLE
              |                   |
              v                   v
           HEAP TID           HEAP PAGES
                                  |
                  +---------------+---------------+
                  |               |               |
                  v               v               v
              PAGE HEADER    LINE POINTERS    TUPLE DATA
                                                  |
                                                  v
                                             TUPLE HEADER
                                                  |
                                                  v
                                               MVCC DATA
                                                  |
                                  +---------------+---------------+
                                  |                               |
                                  v                               v
                              WAL RECORDS                    TOAST STORAGE
                                  |
                                  v
                            CRASH RECOVERY

                  VACUUM AND VISIBILITY MAP
                       MAINTAIN STORAGE
```

This is a conceptual relationship diagram rather than a literal execution sequence.

---

# 🎓 24. AKTU Semester Examination Preparation

These are important concepts to revise for university examinations. 📚

## Important Definitions

**1. Heap**

PostgreSQL's ordinary table storage structure that stores tuples in pages.

**2. Database Page**

A fixed-size block used to organise database storage.

**3. Tuple**

PostgreSQL's internal representation of a stored row version.

**4. Page Header**

Metadata at the beginning of a page that describes its structure and state.

**5. Line Pointer**

An item identifier that locates tuple data within a page.

**6. Tuple Header**

Internal metadata associated with a tuple, including transaction-related information.

**7. TID**

A tuple identifier consisting of a block number and item number.

**8. CTID**

A PostgreSQL system column identifying the physical location of a particular row version.

**9. TOAST**

The Oversized-Attribute Storage Technique used to manage large variable-length values.

**10. Visibility Map**

A page-level structure that tracks all-visible and all-frozen information.

## Important Questions

1. Explain PostgreSQL physical storage architecture.
2. Explain the database storage hierarchy.
3. What is a heap relation?
4. Explain PostgreSQL page architecture.
5. Draw and explain the structure of a heap page.
6. Explain page-header fields.
7. What are line pointers?
8. Explain the structure of a heap tuple.
9. Explain the role of xmin and xmax.
10. What is a Tuple Identifier?
11. Explain CTID and its limitations.
12. Explain how indexes locate heap tuples.
13. What is the Visibility Map?
14. Explain TOAST and its purpose.
15. Differentiate main relation storage and TOAST storage.
16. Explain the relationship between VACUUM and Visibility Map.

## Diagram Practice

Practise drawing:

- PostgreSQL physical storage hierarchy.
- Relation forks.
- Heap page layout.
- Tuple header.
- Line pointer array.
- TID structure.
- Index-to-heap lookup.
- Visibility Map.
- TOAST architecture.

---

# 🧠 25. GATE Preparation — Conceptual Reasoning

Focus on these important reasoning patterns. 🎯

| Question pattern | Concept |
|---|---|
| A table is stored in blocks | Database pages |
| A page contains references and tuple data | Line pointer array and tuple area |
| A row version has transaction metadata | Tuple header |
| An index identifies a heap location | TID |
| Physical row location changes | CTID is not a stable logical identifier |
| Large variable-length value | TOAST |
| Heap page visibility optimisation | Visibility Map |
| Old tuple versions remain | MVCC |
| Obsolete tuple cleanup | VACUUM |
| Page modification must survive crash | WAL |

### Question 1

What are the two main components of a TID?

**Answer:** Block number and item number.

### Question 2

Does CTID represent a permanent logical identity?

**Answer:** No, it identifies a physical tuple version location.

### Question 3

What is the purpose of a line pointer?

**Answer:** It identifies the location and state of tuple data within a page.

### Question 4

Why does PostgreSQL use TOAST?

**Answer:** To manage large variable-length values through compression and/or out-of-line storage.

### Question 5

What is the purpose of the Visibility Map?

**Answer:** It tracks page-level visibility properties that support maintenance and query optimisation.

### Question 6

Does a heap table guarantee primary-key ordering?

**Answer:** No, heap storage does not guarantee logical row ordering.

---

# 🧪 26. Independent Engineering Challenges

Now let's test whether you can investigate storage without simply memorising definitions. 😎

## Challenge A — The Missing Row Location

An engineer stores a row's CTID in an external application and expects it to identify that row permanently.

After a table rewrite, the application cannot find the row using the old CTID.

Explain why this happened and propose a correct design.

## Challenge B — The Large Table Mystery

A table has a relatively small main relation size but a very large total relation size.

Investigate the possible role of TOAST and associated indexes.

## Challenge C — The Slow Query

An index scan finds a TID, but PostgreSQL still needs to check the heap tuple.

Explain the relationship between heap visibility and index-only scans.

## Challenge D — The Page Inspector

Using `pageinspect`, investigate:

- Page header.
- Line pointer.
- Tuple offset.
- Tuple length.
- xmin.
- xmax.
- CTID.

Explain what each field represents.

## Challenge E — The Growing Row

A table contains frequently updated variable-length columns.

Explain how row versions, page space, TOAST and VACUUM can interact.

## Challenge F — The Storage Architecture Diagram

Draw the journey from a SQL query to an index lookup, heap page access, tuple visibility check and row return.

---

# 🏆 27. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Storage hierarchy | Explain cluster, database, schema and relation |
| Heap storage | Explain ordinary table storage |
| Database pages | Explain page-based organisation |
| Relation forks | Identify main, FSM, VM and init forks |
| Page header | Explain important header fields |
| Line pointers | Explain their role in locating tuple data |
| Tuple structure | Explain tuple headers and attribute data |
| MVCC metadata | Explain xmin and xmax conceptually |
| TID | Interpret block and item identifiers |
| CTID | Explain its physical and temporary nature |
| Index integration | Explain index-to-heap navigation |
| Visibility Map | Explain all-visible and all-frozen |
| TOAST | Explain large-value storage |
| Storage inspection | Use pageinspect on a learning table |
| Size investigation | Distinguish relation size and total relation size |

**Mastery rule:** You should be able to explain how PostgreSQL moves from an index entry to a heap tuple, how that tuple is physically organised inside a page, and why large values may be stored through TOAST. 🧠

---

# 🔗 28. Knowledge Bridge — What Comes Next?

We have now explored PostgreSQL's physical storage architecture. 🚀

We know that tables are stored through relations and pages, tuples contain MVCC metadata, indexes help locate heap tuples, and TOAST manages oversized values.

But there is one question left:

**How does PostgreSQL itself remember the definitions of all these objects?** 🤔

For example:

- How does PostgreSQL know which tables exist?
- Where does it store column definitions?
- How does it remember index definitions?
- How can it identify a table's owner?
- How does it know which constraints belong to a table?
- How can database tools discover the structure of an unfamiliar database?

The answer is PostgreSQL's metadata system.

## Next Module 18

**PostgreSQL System Catalogues, Information Schema and Database Metadata Engineering**

We will explore:

1. What database metadata means.
2. System catalogues.
3. `pg_class`.
4. `pg_namespace`.
5. `pg_attribute`.
6. `pg_type`.
7. `pg_constraint`.
8. `pg_index`.
9. `pg_database`.
10. `pg_roles`.
11. Information Schema.
12. System catalogues vs Information Schema.
13. Discovering unknown database schemas.
14. Building a database metadata explorer.

---

# ❤️ Final Thought — SQL Shows You the Data, Storage Engineering Shows You the Machine

Think of PostgreSQL as a warehouse management system. 🏭

- Relations are storage sections. 🏢
- Heap pages are shelves. 🗄️
- Tuples are packages. 📦
- Page headers are shelf-management information. 🧾
- Line pointers are the internal directory. 📍
- Tuple headers contain important MVCC metadata. 🧬
- CTIDs identify physical tuple locations. 🔍
- Indexes help locate tuples. 🧭
- Visibility Maps help optimise visibility checks. 👁️
- TOAST manages oversized values. 📦

The most important engineering lesson is:

**A database row is not simply a line of text stored somewhere on disk; it is a structured tuple managed through pages, metadata, transaction visibility and storage-management mechanisms.** ⚡

And now you officially know that PostgreSQL has shelves, packages, directories and oversized luggage storage. 😂🧳
