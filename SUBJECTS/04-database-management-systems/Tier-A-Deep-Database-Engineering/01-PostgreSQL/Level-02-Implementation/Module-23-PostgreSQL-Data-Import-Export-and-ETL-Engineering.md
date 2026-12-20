# 📦 Module 23 — PostgreSQL Data Import, Export and ETL Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `23-postgresql-data-import-export-and-etl-engineering.md`

---

# 🎯 1. Mission Brief — Become a Database Data Engineer

Imagine DHritii University has a database containing:

- 100,000 students.
- 15,000 courses.
- 500,000 examination records.
- 2 million attendance records.
- 800,000 payment transactions.

Now the university wants to:

1. Import student records from CSV files.
2. Export examination results to Excel-compatible CSV.
3. Transfer data to an analytics database.
4. Clean incorrect records.
5. Remove duplicates.
6. Transform raw data into useful information.
7. Automate regular data ingestion.

How will we do this?

We need to understand **Data Import, Data Export and ETL**.

## 🧠 Our learning map

```text
               EXTERNAL DATA
                     |
          ┌──────────┼──────────┐
          |          |          |
          v          v          v
         CSV        JSON       TXT
          |          |          |
          └──────────┼──────────┘
                     |
                     v
              DATA INGESTION
                     |
                     v
                STAGING AREA
                     |
                     v
              DATA VALIDATION
                     |
                     v
               TRANSFORMATION
                     |
                     v
                CLEAN DATA
                     |
                     v
              TARGET DATABASE
                     |
                     v
                EXPORT / API
```

By the end of this module, you should be able to:

- Understand data import and export.
- Use PostgreSQL `COPY`.
- Use the `psql` `\copy` command.
- Work with CSV, text and binary formats.
- Import large datasets.
- Export query results.
- Build staging tables.
- Validate incoming data.
- Handle duplicates and malformed records.
- Understand ETL and ELT.
- Design incremental data pipelines.
- Make data-loading operations repeatable.
- Understand bulk-loading performance.
- Build a practical university data ingestion system.

---

# 🧠 2. First Understand — What Is Data Import?

Imagine your college gives you a spreadsheet containing 5,000 student records.

You want those records inside PostgreSQL.

Typing each record manually would be ridiculous. 😭

Instead, you can transfer the entire dataset into a database.

That process is called **data import**.

### Visual example

Your CSV file:

```csv
student_id,student_name,department,marks
101,Aman,CSE,87
102,Riya,ECE,91
103,Kabir,CSE,78
104,Neha,IT,89
```

PostgreSQL table:

| student_id | student_name | department | marks |
|---:|---|---|---:|
| 101 | Aman | CSE | 87 |
| 102 | Riya | ECE | 91 |
| 103 | Kabir | CSE | 78 |
| 104 | Neha | IT | 89 |

The CSV file is the source.

The PostgreSQL table is the destination.

```text
CSV FILE
   |
   | IMPORT
   v
POSTGRESQL TABLE
```

## 2.1 What is data export?

Now reverse the direction.

Suppose you want to download all CSE students into a CSV file.

PostgreSQL retrieves the records and writes them into an external file.

That is called **data export**.

```text
POSTGRESQL TABLE
       |
       | EXPORT
       v
    CSV FILE
```

### Remember this

| Operation | Direction |
|---|---|
| Import | External source → Database |
| Export | Database → External destination |

---

# 🧩 3. Understand Common Data Formats

Before importing data, you must understand the format in which it is stored.

Think of data formats as different languages used by different applications. 🌍

## 3.1 CSV — Comma-Separated Values

CSV is a simple text format used for tabular data.

Example:

```csv
id,name,department
1,Aman,CSE
2,Riya,ECE
3,Kabir,IT
```

Each line represents a record.

Each field is separated by a delimiter, commonly a comma.

### Advantages

- Easy to read.
- Supported by spreadsheets.
- Supported by many programming languages.
- Useful for bulk data transfer.
- Simple to generate.

### Limitations

- Does not inherently describe database data types.
- NULL representation requires care.
- Nested structures are awkward.
- Quoting and escaping rules matter.

## 3.2 Text Format

PostgreSQL's text COPY format is a delimited text representation.

It commonly uses tabs between fields and newlines between rows.

It has its own escaping rules.

It is not identical to CSV.

## 3.3 Binary Format

PostgreSQL also supports a binary COPY format.

It is a PostgreSQL-specific binary representation.

It can be efficient for compatible PostgreSQL-to-PostgreSQL data transfers.

However, it is less portable and should not be treated as a universal file format.

## 3.4 JSON

JSON represents structured data using objects and arrays.

Example:

```json
{
  "student_id": 101,
  "student_name": "Aman",
  "department": "CSE",
  "marks": 87
}
```

JSON is useful for APIs and semi-structured information.

PostgreSQL supports JSON and JSONB columns, but the `COPY` command does not automatically interpret arbitrary JSON objects as relational rows.

You must design an appropriate ingestion process.

### Format comparison

| Format | Human-readable | Portability | Typical use |
|---|---|---|---|
| CSV | Yes | High | Spreadsheet and tabular transfer |
| Text COPY | Yes | Moderate | PostgreSQL-oriented transfer |
| Binary COPY | No | PostgreSQL-specific | Efficient compatible transfer |
| JSON | Yes | High | APIs and semi-structured data |

---

# 🏗️ 4. Prepare Our PostgreSQL Laboratory

We will create a university database.

Create the database if it does not already exist:

```sql
CREATE DATABASE dhritii_data_lab;
```

Connect:

```sql
\c dhritii_data_lab
```

Create a schema:

```sql
CREATE SCHEMA ingestion;
```

Create the student table:

```sql
CREATE TABLE ingestion.students (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    email TEXT,
    marks NUMERIC(5,2)
);
```

Verify:

```sql
\d ingestion.students
```

Now we have a destination for imported records.

---

# 📥 5. PostgreSQL COPY — The Most Important Import/Export Command

PostgreSQL provides a powerful command called `COPY`.

It transfers data between PostgreSQL tables or query results and files or standard input/output.

Its basic structure is:

```sql
COPY table_name
FROM 'file_path'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

For exporting:

```sql
COPY table_name
TO 'file_path'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

### Understand the syntax

| Component | Meaning |
|---|---|
| `COPY` | Starts the transfer |
| Table or query | Data source or destination |
| `FROM` | Import direction |
| `TO` | Export direction |
| `FORMAT CSV` | Selects CSV format |
| `HEADER TRUE` | Handles a CSV header row |

### Important difference

SQL `COPY` runs on the PostgreSQL server.

The PostgreSQL server process must be able to access the specified file.

This distinction becomes important when your database server is on another computer.

---

# 📥 6. Import CSV Using COPY

Create a sample CSV file named:

`students.csv`

Contents:

```csv
student_id,student_name,department,email,marks
101,Aman,CSE,aman@example.test,87.50
102,Riya,ECE,riya@example.test,91.00
103,Kabir,CSE,kabir@example.test,78.00
104,Neha,IT,neha@example.test,89.00
```

Suppose the file is located at:

```text
/tmp/students.csv
```

On the PostgreSQL server, execute:

```sql
COPY ingestion.students
FROM '/tmp/students.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

Verify:

```sql
SELECT *
FROM ingestion.students
ORDER BY student_id;
```

Congratulations! 🎉

You have imported multiple records in one operation.

### Why is this better than individual INSERT statements?

Imagine importing 500,000 records.

Executing 500,000 separate INSERT statements creates unnecessary overhead.

Bulk loading can transfer many records through one COPY operation.

It is generally much more efficient for large tabular datasets.

---

# 🧠 7. COPY vs INSERT — Understand the Difference

Both commands insert data into PostgreSQL, but their use cases differ.

### INSERT

```sql
INSERT INTO ingestion.students (
    student_id,
    student_name,
    department,
    email,
    marks
)
VALUES (
    105,
    'Arjun',
    'CSE',
    'arjun@example.test',
    92.00
);
```

This is useful for normal application operations and smaller batches.

### COPY

```sql
COPY ingestion.students
FROM '/tmp/students.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

This is designed for bulk data transfer.

### Comparison

| Feature | INSERT | COPY |
|---|---|---|
| Individual records | Excellent | Supported through COPY input |
| Large datasets | Often less efficient | Designed for bulk transfer |
| CSV support | Requires application processing | Native support |
| RETURNING | Supported | Not supported as an INSERT-style RETURNING operation |
| ON CONFLICT | Supported | Not directly supported |
| Application integration | Common | Supported through COPY-capable drivers |

### Engineering insight

COPY is not a replacement for every INSERT.

A production application may use INSERT for normal transactional operations and COPY for bulk ingestion.

---

# 💻 8. Server-Side COPY vs Client-Side \copy

This distinction is extremely important.

Suppose PostgreSQL runs on a remote server.

You have a CSV file on your laptop.

You execute:

```sql
COPY ingestion.students
FROM 'C:/Users/Aman/Desktop/students.csv';
```

Will PostgreSQL automatically read the file from your laptop?

Not necessarily.

The SQL `COPY` command accesses files from the PostgreSQL server's perspective.

Your laptop and database server may be different machines.

This is where `\copy` becomes useful.

## 8.1 What is \copy?

`\copy` is a `psql` client-side command.

It reads or writes the file using the machine running the `psql` client.

### Import using \copy

Inside `psql`:

```sql
\copy ingestion.students FROM 'C:/Users/Aman/Desktop/students.csv' WITH (FORMAT CSV, HEADER TRUE)
```

### Export using \copy

```sql
\copy ingestion.students TO 'C:/Users/Aman/Desktop/students_export.csv' WITH (FORMAT CSV, HEADER TRUE)
```

### Visual comparison

```text
SERVER-SIDE COPY
──────────────────────────

POSTGRESQL SERVER
      |
      v
SERVER FILE SYSTEM
      |
      v
DATABASE TABLE


CLIENT-SIDE \copy
──────────────────────────

YOUR COMPUTER
      |
      v
CLIENT FILE SYSTEM
      |
      v
PSQL CLIENT
      |
      v
POSTGRESQL SERVER
      |
      v
DATABASE TABLE
```

### Memory trick

- `COPY` = PostgreSQL server handles the file.
- `\copy` = `psql` client handles the file.

### Important security distinction

Server-side COPY file operations require appropriate server-side file privileges.

`\copy` follows the client's local filesystem permissions instead.

Do not grant elevated database roles merely to make ordinary client-side CSV imports work.

---

# 📤 9. Export Data Using COPY

Now let's export student records.

Server-side export:

```sql
COPY ingestion.students
TO '/tmp/students_export.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

This exports the complete table.

But what if we only want CSE students?

Use a query:

```sql
COPY (
    SELECT
        student_id,
        student_name,
        department,
        marks
    FROM ingestion.students
    WHERE department = 'CSE'
    ORDER BY student_id
)
TO '/tmp/cse_students.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

### Why is this powerful?

You can export:

- Selected columns.
- Filtered records.
- Joined datasets.
- Aggregated reports.
- Query results.

For example:

```sql
COPY (
    SELECT
        department,
        COUNT(*) AS total_students,
        AVG(marks) AS average_marks
    FROM ingestion.students
    GROUP BY department
)
TO '/tmp/department_report.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

This creates a report directly from SQL.

---

# ⚙️ 10. Understand CSV Options

CSV files can contain complicated values.

For example:

```csv
student_id,student_name,department
101,"Aman Singh","Computer Science, Engineering"
102,"Riya","Electronics"
```

Notice the comma inside the department name.

Without quoting, CSV parsing could interpret it as another column.

PostgreSQL provides several COPY options.

## 10.1 FORMAT

```sql
WITH (FORMAT CSV)
```

Selects CSV format.

## 10.2 HEADER

```sql
WITH (FORMAT CSV, HEADER TRUE)
```

Indicates that the first row contains column names during import.

During export, it writes a header row.

## 10.3 DELIMITER

```sql
WITH (
    FORMAT CSV,
    DELIMITER ';',
    HEADER TRUE
)
```

Uses semicolons instead of commas.

## 10.4 QUOTE

```sql
WITH (
    FORMAT CSV,
    QUOTE '"'
)
```

Defines the quoting character.

## 10.5 ESCAPE

Controls how special characters are escaped inside quoted CSV fields.

## 10.6 NULL

```sql
WITH (
    FORMAT CSV,
    NULL ''
)
```

Defines the representation used for SQL NULL in CSV.

Be careful: empty strings and NULL values are not the same thing.

## 10.7 ENCODING

```sql
WITH (
    FORMAT CSV,
    ENCODING 'UTF8'
)
```

Specifies the file encoding.

### Important lesson

CSV is not simply "values separated by commas."

Correct CSV handling requires attention to quoting, delimiters, escaping, encoding and NULL semantics.

---

# ⚠️ 11. NULL vs Empty String During Import

Consider these CSV values:

```csv
student_id,student_name,email
101,Aman,
102,Riya,""
103,Kabir,NULL
```

These values may represent different things depending on the COPY NULL configuration.

- Missing or unquoted empty field may represent NULL under default CSV rules.
- Quoted empty string represents an empty string.
- The literal text `NULL` is a string unless configured as the NULL marker.

For example:

```sql
COPY ingestion.students
FROM '/tmp/students.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    NULL 'NULL'
);
```

Now the literal unquoted `NULL` can be interpreted as SQL NULL.

### Why does this matter?

Imagine a university system where:

- NULL means email not provided.
- Empty string means the student intentionally entered an empty value.

These are not necessarily the same business condition.

Data pipelines must preserve meaning, not merely transfer characters.

---

# 🧱 12. Staging Tables — The Professional Import Pattern

Now let's move beyond basic CSV loading.

Suppose an external university system sends a CSV file.

You cannot blindly insert every incoming record into your main production table.

Why?

Because incoming data might contain:

- Missing names.
- Invalid department values.
- Negative marks.
- Duplicate student IDs.
- Invalid email addresses.
- Unexpected formatting.

We need a temporary processing area.

This is commonly called a **staging area**.

### Visualise a staging table as an airport security checkpoint

```text
        EXTERNAL CSV
             |
             v
       STAGING TABLE
             |
             v
       DATA VALIDATION
             |
       ┌─────┴─────┐
       |           |
       v           v
    VALID        INVALID
       |           |
       v           v
  TARGET TABLE  REJECT AREA
```

The staging table receives raw incoming data.

Validation determines which records can be accepted.

Valid records move into the target table.

Invalid records are investigated or quarantined.

## 12.1 Create a staging table

```sql
CREATE TABLE ingestion.students_staging (
    student_id TEXT,
    student_name TEXT,
    department TEXT,
    email TEXT,
    marks TEXT,
    imported_at TIMESTAMPTZ DEFAULT NOW()
);
```

Why are these fields TEXT?

Because incoming data is not yet trusted.

We first capture the raw values.

Then we validate and convert them.

## 12.2 Import raw CSV

```sql
COPY ingestion.students_staging (
    student_id,
    student_name,
    department,
    email,
    marks
)
FROM '/tmp/students.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

## 12.3 Inspect raw records

```sql
SELECT *
FROM ingestion.students_staging;
```

Now we can inspect and validate the data before moving it into the main table.

---

# 🧪 13. Data Validation and Cleaning

Let's inspect incoming records.

Find empty student names:

```sql
SELECT *
FROM ingestion.students_staging
WHERE student_name IS NULL
   OR BTRIM(student_name) = '';
```

Find invalid departments:

```sql
SELECT *
FROM ingestion.students_staging
WHERE department NOT IN (
    'CSE',
    'ECE',
    'IT',
    'ME'
);
```

Find invalid marks:

```sql
SELECT *
FROM ingestion.students_staging
WHERE marks !~ '^[0-9]+(\.[0-9]+)?$'
   OR marks::NUMERIC < 0
   OR marks::NUMERIC > 100;
```

Important: the `OR` expression above needs to be structured carefully because SQL does not guarantee short-circuit evaluation in the way ordinary programming-language code might.

Do not assume `marks::NUMERIC` is safe merely because the regular-expression condition appears first.

A safer validation approach is to use a guarded conversion.

For example:

```sql
SELECT *
FROM ingestion.students_staging
WHERE CASE
    WHEN marks ~ '^[0-9]+(\.[0-9]+)?$'
    THEN marks::NUMERIC NOT BETWEEN 0 AND 100
    ELSE TRUE
END;
```

This explicitly converts only values matching the expected numeric format.

### Clean whitespace

```sql
UPDATE ingestion.students_staging
SET student_name = BTRIM(student_name);
```

### Convert department to uppercase

```sql
UPDATE ingestion.students_staging
SET department = UPPER(BTRIM(department));
```

### Why clean data?

Because bad input becomes bad stored data if you do not validate it.

A database can enforce many integrity rules, but a robust ingestion pipeline also needs clear business validation.

---

# 🔄 14. Transform and Load Data

Now suppose the staging table contains valid records.

We can transfer them into the final destination.

```sql
INSERT INTO ingestion.students (
    student_id,
    student_name,
    department,
    email,
    marks
)
SELECT
    student_id::BIGINT,
    BTRIM(student_name),
    UPPER(BTRIM(department)),
    NULLIF(BTRIM(email), ''),
    marks::NUMERIC(5,2)
FROM ingestion.students_staging
WHERE student_id ~ '^[0-9]+$'
  AND student_name IS NOT NULL
  AND BTRIM(student_name) <> ''
  AND department IN ('CSE', 'ECE', 'IT', 'ME')
  AND marks ~ '^[0-9]+(\.[0-9]+)?$'
  AND CASE
        WHEN marks ~ '^[0-9]+(\.[0-9]+)?$'
        THEN marks::NUMERIC BETWEEN 0 AND 100
        ELSE FALSE
      END;
```

This performs several operations:

1. Converts student ID to BIGINT.
2. Removes whitespace.
3. Standardises department values.
4. Converts empty email values to NULL.
5. Converts marks to NUMERIC.
6. Filters invalid records.

### Important production consideration

The example demonstrates a transformation pattern.

A real pipeline should also handle duplicate IDs, foreign-key relationships, malformed data, rejected-row reporting and repeatable execution.

---

# 🧠 15. ETL — Extract, Transform, Load

Now we reach a major data engineering concept.

**ETL stands for Extract, Transform, Load.**

Let's understand it using a food-processing factory.

```text
RAW INGREDIENTS
      |
      v
QUALITY CHECK
      |
      v
CLEANING AND PROCESSING
      |
      v
FINAL PACKAGING
```

ETL follows a similar idea.

### Extract

Get data from its source.

Examples:

- CSV files.
- External databases.
- REST APIs.
- Application logs.
- Data exports.
- Other systems.

### Transform

Clean and modify data.

Examples:

- Remove duplicates.
- Standardise names.
- Convert dates.
- Calculate totals.
- Validate records.
- Join datasets.

### Load

Store transformed data in the destination.

Examples:

- PostgreSQL tables.
- Analytics databases.
- Data warehouses.
- Reporting systems.

### Complete ETL pipeline

```text
             SOURCE SYSTEMS
                    |
                    v
                 EXTRACT
                    |
                    v
              RAW DATA AREA
                    |
                    v
                TRANSFORM
                    |
                    v
              VALIDATED DATA
                    |
                    v
                  LOAD
                    |
                    v
              TARGET DATABASE
                    |
                    v
               ANALYTICS
```

### Example

A university receives student information from three departments.

- CSE provides a CSV file.
- ECE provides an API response.
- IT provides another database export.

The ETL pipeline combines them into a standard student dataset.

---

# 🔄 16. ETL vs ELT

Another important concept is ELT.

**ELT means Extract, Load, Transform.**

The main difference is the order of transformation and loading.

### ETL

```text
EXTRACT
   |
   v
TRANSFORM
   |
   v
LOAD
```

### ELT

```text
EXTRACT
   |
   v
LOAD RAW DATA
   |
   v
TRANSFORM INSIDE TARGET
```

### Comparison

| Feature | ETL | ELT |
|---|---|---|
| Transformation | Before loading | After loading |
| Raw data storage | May be temporary or separate | Commonly retained in destination |
| Main advantage | Data cleaned before target load | Uses destination processing capabilities |
| Typical use | Traditional integration pipelines | Modern analytics platforms |
| Flexibility | Depends on transformation design | Raw data can be reprocessed |

### Engineering insight

Neither approach is universally better.

Choose based on:

- Data volume.
- Destination capabilities.
- Transformation complexity.
- Data governance.
- Latency requirements.
- Cost.
- Reprocessing requirements.

---

# 🔁 17. Incremental Data Loading

Imagine a university database contains 10 lakh students.

Every night, the external system sends updated information.

Should we import all 10 lakh records every night?

That would be inefficient.

Instead, we can load only new or changed records.

This is called **incremental loading**.

### Full loading

```text
DAY 1 → 1,000,000 ROWS
DAY 2 → 1,000,000 ROWS
DAY 3 → 1,000,000 ROWS
```

### Incremental loading

```text
DAY 1 → 1,000,000 ROWS
DAY 2 → 2,000 NEW/CHANGED ROWS
DAY 3 → 1,500 NEW/CHANGED ROWS
```

### How can we identify changed records?

Possible methods:

1. Updated timestamp.
2. Increasing transaction ID.
3. Change Data Capture.
4. Source-system change logs.
5. Version numbers.
6. Watermarks.

## 17.1 Updated timestamp example

Suppose the source table contains:

```sql
CREATE TABLE source_students (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT,
    updated_at TIMESTAMPTZ
);
```

We can select records updated after a known watermark:

```sql
SELECT *
FROM source_students
WHERE updated_at > TIMESTAMPTZ '2026-12-19 00:00:00+00';
```

The resulting records can be transferred to a staging table.

### Important issue

Timestamp-based incremental loading can miss changes if:

- Timestamps are not updated reliably.
- Time zones are handled incorrectly.
- Two updates share the same timestamp.
- The source clock is inconsistent.
- A late-arriving record has an older timestamp.

A robust pipeline needs a well-defined watermark and a strategy for late-arriving changes.

---

# 🧠 18. UPSERT — Make Incremental Loading Safer

Suppose the staging table contains both new and existing students.

A normal INSERT may fail when a student ID already exists.

PostgreSQL provides `INSERT ... ON CONFLICT`.

Example:

```sql
INSERT INTO ingestion.students (
    student_id,
    student_name,
    department,
    email,
    marks
)
SELECT
    student_id::BIGINT,
    student_name,
    department,
    email,
    marks::NUMERIC
FROM ingestion.students_staging
WHERE student_id ~ '^[0-9]+$'
ON CONFLICT (student_id)
DO UPDATE SET
    student_name = EXCLUDED.student_name,
    department = EXCLUDED.department,
    email = EXCLUDED.email,
    marks = EXCLUDED.marks;
```

### What does EXCLUDED mean?

It refers to the proposed row that could not be inserted because of a conflict.

PostgreSQL can use its values to update the existing row.

### Visualisation

```text
INCOMING RECORD
      |
      v
CHECK PRIMARY KEY
      |
   ┌──┴──┐
   |     |
   v     v
 NEW   EXISTS
   |     |
   v     v
INSERT UPDATE
```

### Important warning

UPSERT helps make repeated loading safer, but it does not automatically make an entire ETL pipeline idempotent.

You must also consider:

- Duplicate source records.
- Out-of-order updates.
- Late-arriving data.
- Deletes.
- Multiple source systems.
- Transaction boundaries.

---

# 🔐 19. Idempotency — The Secret of Reliable Data Pipelines

Imagine a pipeline imports 10,000 student records.

The process crashes after importing 6,000.

You restart the pipeline.

What happens?

If it blindly inserts everything again, it may produce duplicates or errors.

A reliable pipeline should be designed so that safely repeating an operation does not produce unintended additional effects.

This property is called **idempotency**.

### Simple example

An idempotent UPSERT operation can update or insert a record based on a stable unique key.

```sql
INSERT INTO ingestion.students (
    student_id,
    student_name,
    department
)
VALUES (
    101,
    'Aman',
    'CSE'
)
ON CONFLICT (student_id)
DO UPDATE SET
    student_name = EXCLUDED.student_name,
    department = EXCLUDED.department;
```

Running the same operation repeatedly leaves the row in the same intended state.

### But be careful

Consider:

```sql
UPDATE account_balance
SET balance = balance + 100
WHERE account_id = 1;
```

Running it twice adds 200.

This operation is not idempotent.

A robust financial ingestion pipeline needs transaction IDs or idempotency keys to prevent repeated processing.

### Professional rule

Every important ingestion pipeline should define how retries, duplicates and partial failures are handled.

---

# 🧱 20. Transaction Safety During Bulk Loading

Suppose you are importing 100,000 records.

What if the import fails halfway?

Transaction management determines whether partial work is committed.

Example:

```sql
BEGIN;

COPY ingestion.students
FROM '/tmp/students.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);

COMMIT;
```

If an error occurs before COMMIT, the transaction can be rolled back.

```sql
ROLLBACK;
```

### Important considerations

- COPY normally executes within the current transaction.
- A failed COPY statement aborts its transaction unless handled using a savepoint or another transaction boundary.
- Large transactions can consume resources and hold locks for longer.
- Transaction size should match recovery and operational requirements.

### Production principle

A bulk import should have an explicit failure and recovery strategy.

---

# ⚡ 21. Bulk Loading Performance Engineering

Now let's understand why COPY is useful.

Imagine inserting 1 million records.

There are several approaches:

| Method | General suitability |
|---|---|
| One INSERT per row | Poor choice for large bulk ingestion |
| Multi-row INSERT | Useful for moderate batches |
| COPY | Designed for bulk transfer |
| Application batch processing | Useful for controlled ingestion |
| Parallel loading | Useful when carefully partitioned and coordinated |

### Why COPY is efficient

COPY uses a specialised bulk-transfer pathway.

It avoids some of the overhead associated with executing a separate INSERT command for every row.

However, actual performance depends on:

- Storage speed.
- WAL generation.
- Indexes.
- Constraints.
- Triggers.
- Network bandwidth.
- Dataset size.
- Transaction strategy.
- PostgreSQL configuration.

### Important warning

Do not blindly remove indexes and constraints to improve loading speed.

First determine whether the performance benefit justifies the data-integrity and recovery risks.

For production systems, use a controlled loading strategy and verify all constraints before making data available.

---

# 📊 22. Import Performance Measurement

We should measure performance rather than guessing.

Enable timing in `psql`:

```sql
\timing on
```

Then run:

```sql
COPY ingestion.students
FROM '/tmp/students.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);
```

Observe the execution time.

You can inspect table statistics:

```sql
SELECT
    relname,
    n_live_tup,
    n_dead_tup,
    last_analyze,
    last_autoanalyze
FROM pg_stat_user_tables
WHERE schemaname = 'ingestion';
```

### Important note

Statistics are estimates and can be stale.

After a large import, running ANALYZE may help the planner make better decisions.

```sql
ANALYZE ingestion.students;
```

### Performance experiment

Test the same dataset using:

1. Individual INSERT statements.
2. Multi-row INSERT.
3. COPY.

Record:

- Execution time.
- Row count.
- CPU usage.
- WAL growth.
- Index overhead.

Do not assume the same performance result across different machines.

---

# 📦 23. Import and Export Using pg_dump and pg_restore

COPY transfers table data or query results.

But what if we need a database backup or migration?

PostgreSQL provides:

- `pg_dump`
- `pg_restore`
- `pg_dumpall`

These were introduced in detail in Module 20.

Let's connect them to data engineering.

## 23.1 Export a database

```bash
pg_dump -U postgres -d dhritii_data_lab -F c -f dhritii_backup.dump
```

This creates a custom-format logical backup.

## 23.2 Restore the database

Create the destination database:

```sql
CREATE DATABASE dhritii_restore_lab;
```

Restore:

```bash
pg_restore -U postgres -d dhritii_restore_lab dhritii_backup.dump
```

## 23.3 Export a specific table

```bash
pg_dump -U postgres -d dhritii_data_lab -t ingestion.students -f students.sql
```

### Important distinction

- `COPY` is commonly used for table data movement and bulk transfer.
- `pg_dump` exports database objects and data in a backup-oriented format.
- `pg_restore` restores supported non-plain dump formats.

Do not treat a CSV export as a complete database backup.

A CSV file does not automatically preserve indexes, constraints, triggers, functions or database permissions.

---

# 🧪 24. Practical Laboratory — Complete CSV Import and Export

Let's complete a full workflow.

## Step 1 — Create the destination table

```sql
CREATE TABLE ingestion.exam_results (
    result_id BIGINT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject TEXT NOT NULL,
    marks NUMERIC(5,2) NOT NULL
        CHECK (marks BETWEEN 0 AND 100)
);
```

## Step 2 — Create a CSV file

`exam_results.csv`

```csv
result_id,student_id,subject,marks
1,101,DBMS,88
2,102,OS,91
3,103,DSA,78
4,104,COA,85
```

## Step 3 — Import

```sql
\copy ingestion.exam_results FROM 'exam_results.csv' WITH (FORMAT CSV, HEADER TRUE)
```

## Step 4 — Verify

```sql
SELECT *
FROM ingestion.exam_results
ORDER BY result_id;
```

## Step 5 — Calculate department-independent subject performance

```sql
SELECT
    subject,
    COUNT(*) AS total_students,
    ROUND(AVG(marks), 2) AS average_marks
FROM ingestion.exam_results
GROUP BY subject
ORDER BY subject;
```

## Step 6 — Export the report

```sql
\copy (SELECT subject, COUNT(*) AS total_students, ROUND(AVG(marks), 2) AS average_marks FROM ingestion.exam_results GROUP BY subject ORDER BY subject) TO 'subject_report.csv' WITH (FORMAT CSV, HEADER TRUE)
```

Congratulations! 🎉

You have imported a dataset, queried it and exported an analytical report.

---

# 🧪 25. Practical Laboratory — Rejected Records

A professional ingestion pipeline should not silently discard invalid records.

Create a rejected-records table:

```sql
CREATE TABLE ingestion.rejected_students (
    student_id TEXT,
    student_name TEXT,
    department TEXT,
    email TEXT,
    marks TEXT,
    rejection_reason TEXT,
    rejected_at TIMESTAMPTZ DEFAULT NOW()
);
```

Suppose staging data contains:

```text
101, Aman, CSE, aman@example.test, 87
102, , ECE, riya@example.test, 91
103, Kabir, INVALID, kabir@example.test, 78
104, Neha, IT, neha@example.test, 140
```

A robust pipeline should classify each record.

Example:

```sql
INSERT INTO ingestion.rejected_students (
    student_id,
    student_name,
    department,
    email,
    marks,
    rejection_reason
)
SELECT
    student_id,
    student_name,
    department,
    email,
    marks,
    CASE
        WHEN student_name IS NULL
          OR BTRIM(student_name) = ''
            THEN 'Missing student name'

        WHEN department NOT IN ('CSE', 'ECE', 'IT', 'ME')
            THEN 'Invalid department'

        WHEN marks !~ '^[0-9]+(\.[0-9]+)?$'
            THEN 'Invalid marks format'

        WHEN marks::NUMERIC NOT BETWEEN 0 AND 100
            THEN 'Marks outside valid range'

        ELSE 'Unknown validation failure'
    END
FROM ingestion.students_staging
WHERE
    student_name IS NULL
    OR BTRIM(student_name) = ''
    OR department NOT IN ('CSE', 'ECE', 'IT', 'ME')
    OR marks !~ '^[0-9]+(\.[0-9]+)?$'
    OR CASE
        WHEN marks ~ '^[0-9]+(\.[0-9]+)?$'
        THEN marks::NUMERIC NOT BETWEEN 0 AND 100
        ELSE FALSE
    END;
```

The validation conditions should be tested against the exact source data and column constraints.

For production, use a controlled validation process that avoids unsafe casts and records all rejected rows.

---

# 🧠 26. Data Quality — What Makes Data Trustworthy?

Data quality is not just about whether PostgreSQL accepts a record.

A record can be syntactically valid but semantically wrong.

Example:

```text
student_name = "Aman"
marks = 150
department = "CSE"
```

The database may accept this if the schema does not enforce a marks range.

But 150 marks might be invalid for the examination.

### Important dimensions of data quality

| Dimension | Meaning |
|---|---|
| Accuracy | Is the data correct? |
| Completeness | Are required values present? |
| Consistency | Does data agree across systems? |
| Validity | Does data follow defined rules? |
| Uniqueness | Are duplicates avoided? |
| Timeliness | Is the data sufficiently current? |

### Engineering lesson

Data quality rules should be defined with the business requirements.

A database constraint protects stored data, while an ingestion pipeline validates and explains incoming data.

Both are important.

---

# 🔄 27. ETL Pipeline Reliability

A real ingestion pipeline can fail.

Possible causes:

- Network interruption.
- Invalid CSV.
- Disk exhaustion.
- Database unavailability.
- Duplicate source records.
- Permission errors.
- Schema changes.
- Application crashes.

A reliable pipeline needs more than a COPY command.

### Recommended architecture

```text
             SOURCE DATA
                  |
                  v
             EXTRACT JOB
                  |
                  v
             RAW STORAGE
                  |
                  v
             INGESTION JOB
                  |
                  v
             STAGING TABLE
                  |
                  v
             VALIDATION
                  |
          ┌───────┴────────┐
          |                |
          v                v
       VALID            REJECTED
          |                |
          v                v
       UPSERT          ERROR REPORT
          |
          v
       TARGET DB
          |
          v
       MONITORING
```

### Essential pipeline controls

1. Batch identification.
2. Source file tracking.
3. Row-count verification.
4. Rejected-row reporting.
5. Retry policy.
6. Transaction management.
7. Duplicate detection.
8. Audit logging.
9. Data reconciliation.
10. Monitoring and alerting.

---

# 🧱 28. Build an Ingestion Batch Tracking System

Let's make our pipeline more professional.

Create a batch tracking table:

```sql
CREATE TABLE ingestion.import_batches (
    batch_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source_file TEXT NOT NULL,
    started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    total_rows INTEGER DEFAULT 0,
    accepted_rows INTEGER DEFAULT 0,
    rejected_rows INTEGER DEFAULT 0,
    status TEXT NOT NULL DEFAULT 'RUNNING'
);
```

Example:

```sql
INSERT INTO ingestion.import_batches (
    source_file,
    status
)
VALUES (
    'students_2026_12_20.csv',
    'RUNNING'
)
RETURNING batch_id;
```

After processing:

```sql
UPDATE ingestion.import_batches
SET
    completed_at = NOW(),
    total_rows = 1000,
    accepted_rows = 970,
    rejected_rows = 30,
    status = 'COMPLETED'
WHERE batch_id = 1;
```

### Why is this useful?

Suppose someone asks:

"Why are 30 student records missing?"

You can investigate the batch history.

Without batch tracking, you may not even know which file introduced the problem.

---

# 🏭 29. Industry Case Study — University Result Ingestion

Imagine a university receives examination results from multiple departments.

Each department sends a CSV file.

The files may contain different naming conventions and occasional incorrect values.

### System design

```text
CSE CSV ──────┐
              |
ECE CSV ──────┼──────> INGESTION SERVICE
              |                 |
IT CSV ───────┘                 v
                         STAGING TABLES
                                |
                                v
                          VALIDATION
                                |
                   ┌────────────┴────────────┐
                   |                         |
                   v                         v
              VALID RECORDS             REJECTED RECORDS
                   |                         |
                   v                         v
               UPSERT                   ERROR REVIEW
                   |
                   v
            UNIVERSITY DATABASE
                   |
                   v
              REPORTING SYSTEM
```

### Problems to solve

- Departments send duplicate records.
- Some student IDs do not exist.
- Marks exceed the allowed range.
- Files arrive late.
- The same file is uploaded twice.
- A pipeline crashes during execution.

### Engineering solutions

| Problem | Solution |
|---|---|
| Duplicate file upload | Batch identity and idempotency |
| Invalid marks | Validation rules and constraints |
| Missing student | Foreign-key checks and rejected records |
| Late file | Incremental processing and reconciliation |
| Pipeline crash | Transaction boundaries and retry design |
| Different formats | Normalisation and transformation |
| Incorrect totals | Row-count and aggregate reconciliation |

### Final goal

The system should be able to process data repeatedly, identify failures and preserve data correctness.

---

# 🔐 30. Security During Import and Export

Data files may contain sensitive information.

Examples:

- Student addresses.
- Phone numbers.
- Payment information.
- Examination records.
- Personal identifiers.

Apply these controls:

- Restrict access to exported files.
- Use secure file-transfer channels.
- Avoid placing secrets in scripts.
- Validate untrusted file contents.
- Encrypt sensitive data where required.
- Protect backups.
- Apply least-privilege access.
- Avoid exporting unnecessary columns.
- Delete temporary sensitive files according to policy.

### Important reminder

A database can be secure while an exported CSV file is completely exposed.

Data security must continue beyond the database boundary.

---

# 📝 31. AKTU Examination Preparation

## Important theory questions

**Q1. What is data import?**

Data import is the process of transferring external data into a database.

**Q2. What is data export?**

Data export is the process of transferring database data to an external file or system.

**Q3. What is the COPY command?**

COPY is a PostgreSQL command used to transfer data between tables or query results and files or standard input/output.

**Q4. Differentiate COPY and \copy.**

COPY accesses files from the PostgreSQL server's perspective, whereas `\copy` is a psql client-side command that accesses files from the client machine.

**Q5. What is CSV?**

CSV is a text format that stores tabular data using delimiters and quoting rules.

**Q6. What is ETL?**

ETL means Extract, Transform and Load.

**Q7. What is ELT?**

ELT means Extract, Load and Transform.

**Q8. What is a staging table?**

A staging table temporarily stores incoming data before validation and loading into final destination tables.

**Q9. What is incremental loading?**

Incremental loading transfers only new or changed data instead of repeatedly transferring the complete dataset.

**Q10. What is idempotency?**

Idempotency means repeating an operation does not produce unintended additional effects beyond the intended result.

**Q11. What is bulk loading?**

Bulk loading is the process of inserting a large volume of records efficiently, commonly using COPY.

**Q12. Why is data validation important?**

It prevents malformed, incomplete or semantically invalid data from entering important database tables.

---

# 🧠 32. GATE-Style Conceptual Questions

**Q1.** Which PostgreSQL command is designed for bulk data transfer?

Answer: `COPY`.

**Q2.** Which psql command accesses the client machine's local files?

Answer: `\copy`.

**Q3.** Does CSV inherently preserve PostgreSQL data types?

Answer: No.

**Q4.** What does ETL stand for?

Answer: Extract, Transform, Load.

**Q5.** What does ELT stand for?

Answer: Extract, Load, Transform.

**Q6.** What is the purpose of a staging table?

Answer: Temporary storage and validation of incoming data.

**Q7.** Is a CSV export a complete database backup?

Answer: No.

**Q8.** What is incremental loading?

Answer: Loading only new or changed data.

**Q9.** What is idempotency?

Answer: Safe repetition without unintended additional effects.

**Q10.** Does COPY directly provide INSERT's ON CONFLICT behaviour?

Answer: No.

**Q11.** Which PostgreSQL command can export the result of a query to a file?

Answer: `COPY (SELECT ...) TO ...`.

**Q12.** Why should invalid records be tracked?

Answer: To preserve data quality and support debugging and reconciliation.

---

# 🧪 33. Knowledge Check

### Question 1

Which command is used for PostgreSQL bulk data transfer?

A. UPDATE  
B. COPY  
C. DROP  
D. VACUUM

### Question 2

Which command reads files from the psql client's machine?

A. COPY  
B. \copy  
C. CREATE  
D. GRANT

### Question 3

What does ETL mean?

A. Extract, Transfer, Link  
B. Execute, Transform, Load  
C. Extract, Transform, Load  
D. Export, Transfer, List

### Question 4

What is a staging table used for?

A. Permanent user authentication  
B. Raw data ingestion and validation  
C. Index rebuilding  
D. Server shutdown

### Question 5

Which format is commonly used for tabular file exchange?

A. CSV  
B. EXE  
C. DLL  
D. ELF

### Question 6

What is incremental loading?

A. Reloading the complete database every time  
B. Loading only new or changed data  
C. Deleting old data  
D. Rebuilding all indexes

### Question 7

Does CSV inherently store PostgreSQL column types?

A. Yes  
B. No

### Question 8

What does idempotency protect against?

A. Repeated operations causing unintended duplicate effects  
B. SQL syntax errors only  
C. Database shutdown  
D. Index corruption

### Question 9

Which PostgreSQL command creates a logical database backup?

A. pg_dump  
B. pg_ctl  
C. initdb  
D. pg_isready

### Question 10

What should happen to invalid incoming records?

A. Always delete the source file  
B. Ignore them silently  
C. Track and investigate them  
D. Disable all constraints

**Answer key:** 1-B, 2-B, 3-C, 4-B, 5-A, 6-B, 7-B, 8-A, 9-A, 10-C.

---

# 🏆 34. Independent Engineering Challenges

## Beginner

1. Create a CSV containing 100 students.
2. Import it using COPY.
3. Import another file using `\copy`.
4. Export the student table.
5. Export only CSE students.
6. Export a grouped report.

## Intermediate

7. Build a staging table.
8. Validate incoming records.
9. Identify duplicates.
10. Build a rejected-records table.
11. Transform raw values.
12. Load validated records using INSERT ... SELECT.
13. Use UPSERT.
14. Track import batches.

## Advanced

15. Design an incremental loading strategy.
16. Implement retry-safe processing.
17. Measure COPY performance.
18. Handle malformed CSV records.
19. Reconcile source and destination row counts.
20. Design a repeatable ETL pipeline.
21. Investigate partial failures.
22. Design a secure data export workflow.

## Professional Challenge — DHritii Data Ingestion Engine

Build a small data ingestion system using PostgreSQL.

### Required components

- CSV source files.
- Raw staging tables.
- Data validation.
- Data transformation.
- Rejected-record storage.
- Batch tracking.
- Idempotent loading.
- Incremental ingestion.
- Query-based reporting.
- CSV export.
- Performance measurements.

### Suggested architecture

```text
          EXTERNAL CSV FILES
                  |
                  v
            INGESTION JOB
                  |
                  v
             STAGING AREA
                  |
                  v
            VALIDATION
                  |
          ┌───────┴────────┐
          |                |
          v                v
        VALID            INVALID
          |                |
          v                v
       UPSERT           REJECTED
          |
          v
      TARGET TABLES
          |
          v
       REPORTING
          |
          v
       CSV EXPORT
```

### Required evidence

- Source CSV files.
- SQL table definitions.
- Import commands.
- Validation queries.
- Transformation queries.
- Rejected-row examples.
- Batch tracking records.
- Idempotency test.
- Exported reports.
- Performance comparison.
- Architecture documentation.

---

# 📋 35. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Data import | Import CSV successfully |
| Data export | Export table and query results |
| COPY | Use server-side COPY |
| \copy | Use client-side psql import/export |
| CSV | Understand quoting and NULL handling |
| Staging tables | Capture raw data |
| Validation | Detect malformed records |
| Transformation | Convert and clean values |
| ETL | Build a complete pipeline |
| ELT | Explain the alternative sequence |
| Incremental loading | Process changed records |
| UPSERT | Insert or update safely |
| Idempotency | Test repeated execution |
| Batch tracking | Record ingestion history |
| Performance | Measure bulk loading |
| Security | Protect exported information |

### L2 completion standard

You should be able to build a complete ingestion pipeline without depending on copied commands alone.

You must understand why every stage exists and how the system behaves when something fails.

---

# 🔗 36. Knowledge Bridge — Module 24

We have now learned how to move data between files and PostgreSQL.

But imagine your application starts generating millions of records.

The data grows continuously.

A single database server may eventually face storage, performance and maintenance challenges.

How do we organise data at a much larger scale?

How can we divide a huge table into smaller manageable pieces?

How do we manage historical data efficiently?

This leads us to the next topic.

## 🚀 Next Module 24 — PostgreSQL Partitioning and Large-Scale Data Management

We will explore:

- What partitioning means.
- Why large tables become difficult to manage.
- Declarative partitioning.
- Range partitioning.
- List partitioning.
- Hash partitioning.
- Partition keys.
- Partition pruning.
- Partition constraints.
- Indexes on partitions.
- Partition maintenance.
- Partitioning limitations.
- Time-series data management.
- Historical data retention.
- Practical university attendance partitioning project.
- Performance comparisons.

---

# ❤️ Final Engineering Reminder

A data pipeline is not just a command that moves records from one place to another. 📦

It is a controlled process that must preserve meaning, correctness, security and reliability. 🛡️

Remember these principles:

1. **COPY** is PostgreSQL's powerful bulk-transfer command. ⚡
2. **\copy** works with the psql client's local files. 💻
3. **CSV** needs correct handling of delimiters, quoting and NULL values. 📄
4. **Staging tables** separate raw data from trusted application data. 🧱
5. **ETL** transforms data before loading it into the target. 🔄
6. **ELT** loads raw data before transforming it. 🧠
7. **Incremental loading** avoids unnecessary full-data transfers. 🚀
8. **Idempotency** makes retries safer. 🔐
9. **Data validation** protects the quality of stored information. 🛡️
10. **Monitoring and reconciliation** help prove that the pipeline actually worked. 📊

The professional goal is simple:

**Build a data pipeline that can process millions of records, survive failures, explain rejected data and produce trustworthy results.** ❤️
