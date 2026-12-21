# 🦆 DuckDB
## Complete Technology Guide — Foundations, Architecture, Data Engineering & Practical Applications

> 🌸 **Technology mission:** Understand how DuckDB works, why it is different from traditional databases, how its analytical engine processes data, how to work with real-world data formats, and how to use it in Python, data engineering, analytics, and modern lakehouse architectures.

---

# 🗺️ 00. What Are We Learning?

Before touching SQL, let's understand the territory.

DuckDB is an analytical database management system designed for efficient data analysis.

It is particularly useful when you need to:

- Analyze large datasets.
- Run complex SQL queries.
- Process CSV files.
- Query Parquet files.
- Read JSON data.
- Analyze Python DataFrames.
- Build local analytical applications.
- Perform data transformation.
- Work with data lake and lakehouse formats.
- Build reproducible data-analysis pipelines.

But why do we need another database when MySQL, PostgreSQL, TiDB, and Elasticsearch already exist?

Because different databases solve different problems.

Imagine a company storing millions of orders.

It needs two different kinds of work.

**Work A: Operational transactions**

- A customer places an order.
- Inventory decreases.
- Payment status changes.
- Customer details are updated.

**Work B: Analytical processing**

- Calculate monthly revenue.
- Find the best-selling products.
- Compare sales across cities.
- Calculate customer lifetime value.
- Analyze trends over millions of records.

The first category is generally associated with OLTP.

The second category is generally associated with OLAP.

DuckDB is designed primarily for the second category.

---

# 01. 🧠 Database Fundamentals — Understanding the Problem DuckDB Solves

Before learning DuckDB, we need to understand analytical databases.

## 1.1 What is a Database?

A database is an organized collection of information that can be stored, retrieved, modified, and managed.

Example: An online shopping platform might store:

```text
Customers
Products
Orders
Payments
Inventory
Delivery Records
```

A database management system, or DBMS, is the software responsible for managing that information.

Examples:

- PostgreSQL
- MySQL
- TiDB
- SQLite
- DuckDB

A DBMS provides facilities such as:

- Data storage.
- Query execution.
- Transaction management.
- Data integrity.
- Indexing.
- Access control.

Different DBMSs are optimized for different workloads.

## 1.2 What is a Relational Database?

A relational database organizes information into tables.

A table contains:

- Rows: individual records.
- Columns: properties of those records.

Example:

| order_id | customer | amount | city |
|---:|---|---:|---|
| 101 | Aman | 500 | Varanasi |
| 102 | Riya | 800 | Delhi |
| 103 | Rahul | 300 | Lucknow |

This is a relational representation of order data.

SQL, or Structured Query Language, is used to communicate with relational databases.

```sql
SELECT *
FROM orders;
```

This retrieves rows from the `orders` table.

DuckDB is a relational database and supports SQL.

## 1.3 What is OLTP?

OLTP stands for **Online Transaction Processing**.

It describes systems that process operational transactions.

Examples:

- Banking transfers.
- User registration.
- Shopping orders.
- Inventory updates.
- Payment processing.

Typical OLTP characteristics:

| Characteristic | Explanation |
|---|---|
| Many small operations | Frequently inserting or updating individual records |
| High concurrency | Many users operating simultaneously |
| Short transactions | Operations generally complete quickly |
| Point lookups | Finding one customer or order |
| Data consistency | Business rules must be preserved |

Example:

```sql
UPDATE inventory
SET quantity = quantity - 1
WHERE product_id = 101;
```

This is an operational update.

An application might execute thousands of similar operations every second.

Databases such as PostgreSQL, MySQL, and TiDB are commonly used for these workloads.

## 1.4 What is OLAP?

OLAP stands for **Online Analytical Processing**.

It describes workloads that analyze large amounts of data.

Examples:

- Monthly revenue reports.
- Sales forecasting.
- Customer segmentation.
- Business intelligence.
- Data exploration.
- Statistical analysis.

Typical OLAP characteristics:

| Characteristic | Explanation |
|---|---|
| Large scans | Reading many rows |
| Complex queries | Joins, aggregations, and calculations |
| Analytical focus | Discovering patterns and trends |
| Fewer but heavier queries | Queries may process millions of records |
| Column-oriented processing | Reading selected columns efficiently |

Example:

```sql
SELECT
    city,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY city
ORDER BY total_revenue DESC;
```

This query analyzes order data and calculates revenue for every city.

If the table contains 100 million rows, the database may need to process a substantial amount of data.

That is the type of workload DuckDB is designed to handle efficiently.

## 1.5 OLTP vs OLAP

| Feature | OLTP | OLAP |
|---|---|---|
| Main purpose | Operational transactions | Data analysis |
| Typical query | Find one order | Analyze millions of orders |
| Workload | Many small operations | Fewer, complex operations |
| Data access | Frequently selected rows | Frequently selected columns |
| Updates | Often individual records | Often bulk transformations |
| Example | Payment processing | Revenue analysis |
| Common databases | PostgreSQL, MySQL, TiDB | DuckDB, analytical warehouses |

Neither is universally better.

They are designed around different requirements.

---

# 02. 🦆 What Exactly Is DuckDB?

## 2.1 Introduction

DuckDB is an open-source relational analytical database management system.

Its defining characteristic is that it primarily runs **inside the application process** rather than requiring a separate database server.

This architecture is called an **embedded database architecture**.

Let's understand that carefully.

### Traditional client-server database

Consider a typical PostgreSQL application.

```text
Application
    |
    | Network connection
    |
    v
PostgreSQL Server
    |
    v
Database Storage
```

The application communicates with a separate database server.

The database server is an independent process.

A process is a running instance of a program managed by the operating system.

### DuckDB embedded architecture

With DuckDB:

```text
Python Application
       |
       v
   DuckDB Library
       |
       v
   Database Engine
       |
       v
   Database File
```

The database engine runs inside the Python application's process.

There is no separate database server required for ordinary in-process usage.

This is a fundamental architectural difference.

## 2.2 What does embedded mean?

Embedded does not mean that the database is hidden inside a website or physically built into a laptop.

It means the database engine is integrated into the host application as a library.

A library is reusable software code that another program can call.

For example:

```python
import duckdb

result = duckdb.sql("SELECT 10 + 20")

result.show()
```

The Python application calls DuckDB directly.

There is no need to start a separate PostgreSQL-style server for this example.

## 2.3 Why is this useful?

Imagine you want to analyze a CSV file.

With a traditional server database, you might need to:

1. Install the database server.
2. Configure the server.
3. Create a database.
4. Connect to it.
5. Import the CSV.
6. Execute queries.

With DuckDB, you can often query the file directly:

```sql
SELECT *
FROM 'sales.csv';
```

That's it.

No separate database server setup.

No mandatory import step.

No complicated infrastructure for a small analytical task.

Of course, larger production workflows still need appropriate storage, access controls, monitoring, and resource management.

## 2.4 Is DuckDB an in-memory database?

This is a common misunderstanding.

**DuckDB is not limited to in-memory operation.**

It supports:

1. In-memory databases.
2. Persistent databases stored on disk.

An in-memory database stores its working database state in memory and does not persist it as a normal database file.

A persistent database saves its state to disk.

### In-memory example

```python
import duckdb

con = duckdb.connect(":memory:")

con.execute("""
    CREATE TABLE students (
        id INTEGER,
        name VARCHAR
    )
""")
```

The database exists in memory.

When the process ends, this in-memory database does not remain as a normal persistent database file.

### Persistent database example

```python
import duckdb

con = duckdb.connect("college.duckdb")

con.execute("""
    CREATE TABLE students (
        id INTEGER,
        name VARCHAR
    )
""")
```

DuckDB creates or opens a database file named:

```text
college.duckdb
```

The database can be reopened later.

```python
con.close()

con = duckdb.connect("college.duckdb")
```

The table remains available.

### Important distinction

DuckDB uses memory for computation and caching, but it also supports disk-based storage and larger-than-memory workloads.

A dataset does not necessarily have to fit entirely into RAM.

---

# 03. 🏛️ DuckDB Architecture

Now let's look inside the engine.

We will study its major architectural components and how a query moves through them.

## 3.1 High-Level Architecture

```text
                 Host Application
                  Python / R / CLI
                        |
                        v
                  DuckDB Library
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       SQL Parser     API Layer    Extensions
          |
          v
      Binder
          |
          v
     Logical Planner
          |
          v
      Optimizer
          |
          v
     Physical Planner
          |
          v
    Vectorized Execution
          |
          v
     Storage / File Readers
          |
          +-------------+
                        |
                        v
             Result / DataFrame / Arrow
```

This is a conceptual architecture. The actual implementation contains additional internal components and execution details.

Let's understand every stage.

## 3.2 Host Application

The host application is the program that uses DuckDB.

Examples:

- Python application.
- R application.
- Java program.
- C++ application.
- DuckDB command-line interface.

A host application sends SQL queries to DuckDB and receives results.

## 3.3 SQL Parser

A parser converts SQL text into a structured representation that the database can understand.

Consider:

```sql
SELECT name
FROM students
WHERE marks > 80;
```

The parser identifies:

- SELECT clause.
- Selected column.
- FROM clause.
- Table name.
- WHERE condition.
- Comparison expression.

The parser builds a structured representation of the query.

This process is called parsing.

A parser also detects syntax errors.

For example:

```sql
SELEC name FROM students;
```

`SELEC` is invalid SQL syntax.

The parser reports an error instead of executing the statement.

## 3.4 Binder

The binder resolves the names and types used in a query.

Suppose:

```sql
SELECT student_name
FROM students;
```

The binder checks:

- Does the `students` table exist?
- Does `student_name` exist?
- Is the column accessible?
- What is its data type?
- Is the expression valid?

A data type defines what kind of value a column can contain.

Examples:

- INTEGER
- BIGINT
- VARCHAR
- BOOLEAN
- DATE
- TIMESTAMP
- DECIMAL

If the table does not contain `student_name`, binding fails.

This is different from a syntax error.

The SQL may be syntactically correct but refer to a nonexistent column.

## 3.5 Logical Query Plan

A logical plan describes the operations needed to produce the result.

Example:

```sql
SELECT city, SUM(amount)
FROM orders
WHERE amount > 1000
GROUP BY city;
```

The logical operations are:

1. Read order data.
2. Filter rows where amount exceeds 1000.
3. Group rows by city.
4. Calculate the sum.
5. Return the result.

The logical plan describes what must happen without fully specifying the physical execution method.

## 3.6 Query Optimizer

The optimizer improves the execution plan.

For example, consider:

```sql
SELECT *
FROM orders
WHERE city = 'Delhi'
AND amount > 1000;
```

The optimizer may determine that filtering early reduces the number of rows processed by later operations.

An optimizer applies transformations such as:

- Filter pushdown.
- Projection pushdown.
- Join reordering.
- Expression simplification.
- Common subexpression elimination.
- Other cost-based or rule-based optimizations.

Let's understand these.

### Filter pushdown

A filter is a condition that removes unwanted rows.

Filter pushdown moves filtering closer to the data source.

Instead of reading everything and filtering later:

```text
Read all data
     |
     v
Filter rows
     |
     v
Return results
```

The engine may push the filter into the scan operation:

```text
Read only matching data
          |
          v
       Results
```

This can reduce data processing.

### Projection pushdown

Projection means selecting particular columns.

Suppose the file contains:

```text
id
name
city
age
salary
phone
address
email
```

But your query is:

```sql
SELECT name, city
FROM employees;
```

Projection pushdown allows the engine to avoid reading unnecessary columns when the source format and query plan support it.

### Join reordering

A join connects rows from different tables.

Suppose a query joins four tables.

Different join orders can produce very different amounts of intermediate data.

The optimizer can consider alternative join sequences.

A good join order can reduce processing and memory consumption.

## 3.7 Physical Plan

The physical plan determines how the logical operations will actually execute.

For example, a join may use:

- Hash Join.
- Merge Join.
- Other supported physical strategies.

A scan may read from:

- A native DuckDB table.
- A CSV file.
- A Parquet file.
- An attached database.
- Another supported data source.

The physical plan is the executable strategy.

## 3.8 Execution Engine

The execution engine performs the selected operations.

DuckDB uses a vectorized query execution model.

This is one of its most important architectural features.

Let's understand it properly.

---

# 04. ⚡ Vectorized Query Execution

## 4.1 What is row-oriented execution?

Imagine a table containing:

| id | marks |
|---:|---:|
| 1 | 70 |
| 2 | 80 |
| 3 | 90 |
| 4 | 60 |

A simple row-oriented processing model processes one row at a time.

Conceptually:

```text
Process Row 1
Process Row 2
Process Row 3
Process Row 4
```

The engine repeatedly performs operations for individual records.

This can introduce overhead when processing huge analytical datasets.

## 4.2 What is vectorized execution?

Vectorized execution processes a batch of values together.

A vector is a collection of values processed as a unit.

Instead of:

```text
70
80
90
60
```

the engine can operate on a batch:

```text
[70, 80, 90, 60]
```

For example, calculating:

```sql
SELECT marks * 2
FROM students;
```

Conceptually, the engine can multiply a vector of marks rather than repeatedly invoking the complete execution machinery for one row.

This reduces per-value overhead.

## 4.3 What is SIMD?

SIMD stands for Single Instruction, Multiple Data.

It is a processor capability that allows one instruction to operate on multiple data values simultaneously.

Imagine adding numbers:

```text
A = [1, 2, 3, 4]
B = [5, 6, 7, 8]
```

The desired result:

```text
[6, 8, 10, 12]
```

SIMD instructions can perform operations across multiple values in parallel within a processor instruction.

Vectorized database execution and SIMD are related concepts, but they are not identical.

Vectorized execution organizes database work into batches.

SIMD is one hardware capability that can accelerate operations on those batches.

## 4.4 Why is vectorized execution useful?

Analytical queries often perform the same calculation across many records.

Examples:

- SUM
- AVG
- COUNT
- Filtering
- Comparisons
- Arithmetic
- String operations

Processing batches reduces repeated execution overhead.

This is one reason DuckDB performs well on analytical workloads.

## 4.5 What is parallel execution?

Parallel execution means using multiple CPU threads to perform different parts of a task at the same time.

A thread is a sequence of instructions that can be scheduled by the operating system.

For example, suppose we analyze four independent data partitions.

```text
CPU Thread 1 -> Partition A
CPU Thread 2 -> Partition B
CPU Thread 3 -> Partition C
CPU Thread 4 -> Partition D
```

The results can later be combined.

Parallel execution can improve performance when the workload can be divided effectively.

However, not every query scales linearly with thread count.

Some operations require synchronization, memory, or final aggregation.

## 4.6 Parallelism vs concurrency

These terms are different.

**Concurrency** means multiple operations make progress during overlapping periods.

**Parallelism** means multiple operations execute simultaneously on different execution resources.

A system can be concurrent without every operation executing in parallel.

---

# 05. 🧱 Storage Architecture and Data Layout

Let's understand how DuckDB stores data.

## 5.1 Row-oriented vs column-oriented storage

### Row-oriented storage

Data belonging to one record is stored together.

Conceptually:

```text
Row 1: ID, Name, City, Age
Row 2: ID, Name, City, Age
Row 3: ID, Name, City, Age
```

This is useful when applications frequently access complete records.

### Column-oriented storage

Values belonging to the same column are stored together.

Conceptually:

```text
ID:   1, 2, 3
Name: Aman, Riya, Rahul
City: Delhi, Varanasi, Lucknow
Age:  20, 21, 19
```

This is useful for analytical queries that access selected columns across many records.

DuckDB uses a columnar-vectorized analytical execution design and a compressed columnar native storage format.

## 5.2 Why columnar storage helps analytics

Imagine a table with 50 columns and 100 million rows.

Your query needs only:

```sql
SELECT AVG(salary)
FROM employees;
```

A row-oriented approach may involve reading records containing many unrelated fields.

A columnar layout can focus on the salary column.

This can reduce unnecessary I/O and improve compression.

I/O means input/output operations, such as reading data from storage.

## 5.3 Compression

Compression reduces the amount of space needed to store data.

Imagine:

```text
Original:
A, A, A, A, A, A, A
```

Repeated values can be represented more compactly than storing each one independently.

Columnar data often provides useful compression opportunities because values in a column share similar types and may have repeated patterns.

Benefits include:

- Reduced storage consumption.
- Reduced data transfer.
- Potentially faster analytical reads.

Compression also requires CPU work to encode and decode data, so it involves trade-offs.

## 5.4 What is a Row Group?

A row group is a logical collection of rows stored together in a columnar data format such as Parquet.

Row groups help organize large datasets into manageable units.

They can also enable parallel processing.

For example:

```text
Parquet File
    |
    +---- Row Group 1
    |
    +---- Row Group 2
    |
    +---- Row Group 3
```

A query may process different row groups independently.

## 5.5 What is a Zonemap?

A zonemap stores summary information about a data region, commonly including minimum and maximum values for columns.

Imagine a row group containing ages:

```text
20, 21, 25, 30, 35
```

Its age statistics may be:

```text
Minimum = 20
Maximum = 35
```

Now consider:

```sql
SELECT *
FROM employees
WHERE age > 80;
```

If the entire row group has a maximum age of 35, it cannot contain matching rows.

The engine can skip reading that region.

This is called zone-map-based data skipping.

It reduces unnecessary reads.

**Important:** A zonemap is not the same as a traditional B-tree index.

It stores summaries about data regions rather than a separate ordered entry for every indexed row.

## 5.6 What is predicate pushdown in Parquet?

Parquet is a columnar file format.

It stores metadata and statistics that allow engines to avoid reading unnecessary data.

Suppose:

```sql
SELECT name
FROM 'employees.parquet'
WHERE salary > 100000;
```

DuckDB may be able to:

1. Read only the required columns.
2. Use Parquet metadata to skip irrelevant row groups.
3. Apply filters close to the file scan.
4. Return matching records.

This combines projection pushdown and filter pushdown.

## 5.7 Does DuckDB store everything in RAM?

No.

DuckDB can work with persistent disk storage and can process datasets larger than available memory through its execution and temporary-storage mechanisms.

However, memory still matters.

Operations such as:

- Hash joins.
- Sorting.
- Aggregation.
- Large intermediate results.

may require significant working memory.

Good data design and query optimization remain important.

---

# 06. 📁 Understanding Data Formats

This is one of DuckDB's most important areas.

DuckDB can work directly with many common data formats.

Let's understand each one.

## 6.1 CSV

CSV stands for Comma-Separated Values.

It is a text-based tabular data format.

Example:

```csv
id,name,city,marks
1,Aman,Varanasi,90
2,Riya,Delhi,85
3,Rahul,Lucknow,88
```

Each line represents a record.

Commas separate values.

CSV is widely used for:

- Spreadsheet exports.
- Data exchange.
- Simple datasets.
- Reports.

### Read CSV in DuckDB

```sql
SELECT *
FROM 'students.csv';
```

DuckDB can automatically detect many CSV properties.

You can also use:

```sql
SELECT *
FROM read_csv('students.csv');
```

### Create a table from CSV

```sql
CREATE TABLE students AS
SELECT *
FROM read_csv('students.csv');
```

This reads the CSV and creates a native DuckDB table.

### CSV limitations

CSV is convenient but has weaknesses:

- It does not naturally preserve rich data types.
- It lacks a standard schema mechanism.
- Large text files can be expensive to parse.
- It does not provide columnar compression.
- Nested structures are awkward to represent.

CSV is excellent for interchange, but not always the best format for large analytical datasets.

## 6.2 Parquet

Apache Parquet is a columnar file format designed for efficient analytical storage.

It is commonly used in data lakes and analytical pipelines.

Example:

```sql
SELECT *
FROM 'sales.parquet';
```

No mandatory import step is needed for a simple query.

### Why is Parquet useful?

It supports:

- Columnar storage.
- Compression.
- Metadata.
- Statistics.
- Efficient analytical reads.
- Nested data types.

### CSV vs Parquet

| Feature | CSV | Parquet |
|---|---|---|
| Format | Text | Binary columnar |
| Schema | Usually inferred or external | Embedded schema metadata |
| Compression | External or whole-file compression | Column-level/encoding-based compression |
| Column selection | Generally requires parsing records | Can read selected columns |
| Analytics | Often less efficient | Designed for analytics |
| Human readability | Easy | Not directly human-readable |

### Convert CSV to Parquet

```sql
COPY (
    SELECT *
    FROM 'sales.csv'
)
TO 'sales.parquet'
(FORMAT PARQUET);
```

This creates a Parquet file.

### Why should data engineers learn Parquet?

Because Parquet is widely used in:

- Apache Spark.
- Data lakes.
- Cloud analytics.
- Machine-learning pipelines.
- Data warehouses.
- DuckDB workflows.

## 6.3 JSON

JSON stands for JavaScript Object Notation.

It is a text-based format for representing structured information.

Example:

```json
{
  "student_id": 101,
  "name": "Aman",
  "skills": ["Python", "SQL", "C++"],
  "active": true
}
```

Unlike a simple CSV record, JSON can naturally represent nested objects and arrays.

### Read JSON

```sql
SELECT *
FROM 'students.json';
```

DuckDB supports JSON data through its JSON functionality.

### Extract JSON values

For JSON stored in a column:

```sql
SELECT
    json_extract_string(
        profile,
        '$.name'
    ) AS student_name
FROM student_profiles;
```

A JSON path specifies where a value is located.

Here:

```text
$.name
```

means the `name` property at the root of the JSON object.

### JSON use cases

- API responses.
- Application logs.
- Event records.
- Semi-structured data.
- Nested records.

## 6.4 Apache Arrow

Apache Arrow is a columnar in-memory data format designed for efficient data exchange.

The phrase **in-memory** means that the data representation exists in RAM rather than being stored only as a file.

Arrow helps different data tools exchange data efficiently.

For example:

```text
Python
  |
  v
Pandas / Polars
  |
  v
Apache Arrow
  |
  v
DuckDB
```

DuckDB integrates with Arrow.

This can reduce unnecessary copying between compatible in-memory representations.

### Why is Arrow important?

Without an efficient shared representation, transferring data between libraries may involve:

1. Serializing values.
2. Copying data.
3. Converting types.
4. Rebuilding data structures.

Arrow provides a standardized columnar representation that can make these transfers more efficient.

## 6.5 Excel

DuckDB can work with spreadsheet data through supported extensions and integrations.

Excel files are commonly used for business reports and manual data exchange.

However, spreadsheet formats are not ideal as the primary storage format for large analytical systems.

A common workflow is:

```text
Excel
  |
  v
DuckDB
  |
  v
SQL Transformation
  |
  v
Parquet / CSV / Database
```

## 6.6 Apache Iceberg

Apache Iceberg is an open table format for large analytical datasets.

An open table format defines how table metadata, snapshots, and data files are organized so multiple compatible engines can work with the same logical table.

Iceberg helps manage datasets stored in data lakes.

It provides capabilities such as:

- Table metadata.
- Snapshots.
- Schema evolution.
- Partition evolution.
- Time travel.
- Concurrent table access through supported catalog and commit mechanisms.

### What is schema evolution?

Schema evolution means changing a table's structure over time.

For example:

Version 1:

```text
id
name
```

Version 2:

```text
id
name
email
```

A data platform should be able to manage schema changes without rebuilding every historical file manually.

### What is time travel?

Time travel means querying an earlier version of a table.

This is useful for:

- Auditing.
- Historical analysis.
- Reproducing reports.
- Recovering earlier logical states.

DuckDB supports working with Apache Iceberg through its Iceberg integration and supported interfaces.

Exact read/write capabilities depend on the integration and version.

## 6.7 Delta Lake

Delta Lake is an open table format that adds transaction-log-based table management to data lakes.

It supports features such as:

- ACID transactions.
- Schema enforcement.
- Schema evolution.
- Time travel.
- Data versioning.

DuckDB supports working with Delta Lake through its supported integration.

## 6.8 DuckLake

Now meet a project with a name that sounds like DuckDB's cousin. 😂

DuckLake is a lakehouse table format designed around SQL-managed metadata.

Let's understand why it exists.

Traditional data lake tables often store metadata in files alongside data files.

Managing transactions, metadata changes, and concurrent writes can become complex.

DuckLake uses a SQL database as a catalog to manage table metadata.

A catalog is a service or database that records information about datasets and their organization.

Conceptually:

```text
             DuckDB
                |
                v
           DuckLake
                |
          +-----+-----+
          |           |
          v           v
       Catalog    Object Storage
          |           |
          v           v
     Table Metadata  Data Files
```

DuckLake aims to provide:

- SQL-managed table metadata.
- ACID transactions.
- Snapshots.
- Time travel.
- Schema management.
- Data lake storage.

**DuckDB and DuckLake are not the same thing.**

DuckDB is a database engine.

DuckLake is a lakehouse table format that DuckDB can work with.

## 6.9 Quick comparison of data formats

| Format | Primary purpose |
|---|---|
| CSV | Simple tabular data exchange |
| JSON | Semi-structured data exchange |
| Parquet | Columnar analytical storage |
| Arrow | In-memory columnar data exchange |
| Excel | Spreadsheet data |
| Iceberg | Open lakehouse table management |
| Delta Lake | Transactional data lake table management |
| DuckLake | SQL-managed lakehouse table format |

---

# 07. 🧰 DuckDB Deployment Models

DuckDB can run in several ways.

Do not assume that embedded means it can never be used remotely.

Its ecosystem has evolved.

## 7.1 In-Process Mode

This is DuckDB's traditional deployment model.

```text
Application
    |
    v
DuckDB Library
    |
    v
Local Database
```

The database engine runs inside the application process.

Use cases:

- Local analytics.
- Python data science.
- Desktop applications.
- ETL scripts.
- Data transformation.
- Offline analysis.

## 7.2 CLI Mode

CLI stands for Command-Line Interface.

It allows you to interact with DuckDB from a terminal.

Example:

```bash
duckdb
```

You can then run SQL:

```sql
SELECT 6 * 7 AS answer;
```

Or open a persistent database:

```bash
duckdb analytics.duckdb
```

The database file is created if it does not already exist.

## 7.3 Python Mode

DuckDB provides a Python client.

Install it:

```bash
pip install duckdb
```

Use it:

```python
import duckdb

result = duckdb.sql("""
    SELECT 6 * 7 AS answer
""")

result.show()
```

This is particularly useful for data engineering and data science.

## 7.4 R Mode

DuckDB also provides an R client.

R is widely used for statistics, research, and data analysis.

DuckDB can integrate with R data frames and related data structures.

## 7.5 WebAssembly Mode

WebAssembly, commonly called Wasm, is a portable binary instruction format that allows programs to run in compatible environments such as web browsers.

DuckDB can run in browsers through DuckDB-Wasm.

Conceptually:

```text
Browser
   |
   v
WebAssembly Runtime
   |
   v
DuckDB-Wasm
   |
   v
Local / Remote Analytical Data
```

This allows certain SQL analytics to run directly in the browser.

Possible uses:

- Interactive dashboards.
- Browser-based data exploration.
- Local analytics tools.
- Educational SQL playgrounds.

Browser execution has environment-specific limits involving memory, file access, and network permissions.

## 7.6 Quack — DuckDB's Client-Server Protocol

Now this is an important modern development.

Historically, DuckDB was primarily an embedded database.

Quack introduces a remote client-server communication model.

Quack allows one DuckDB instance to connect to another DuckDB instance over HTTP or HTTPS.

Conceptually:

```text
Local DuckDB Client
        |
        | Quack Protocol
        |
        v
Remote DuckDB Server
        |
        v
Database Storage
```

Both client and server are DuckDB instances.

### Why does Quack matter?

It can be useful when:

- Multiple clients need remote access.
- Multiple writers need access to one native DuckDB database.
- Computation should happen close to remote data.
- A powerful server should process data while clients receive results.

### What is RPC?

RPC means Remote Procedure Call.

It is a communication mechanism through which one program requests an operation from another program over a network.

Quack uses this kind of client-server interaction.

### Is Quack the same as PostgreSQL?

No.

Quack is DuckDB's remote protocol.

It allows DuckDB instances to communicate with each other.

It does not turn DuckDB into PostgreSQL or make their operational behavior identical.

---

# 08. 🐍 DuckDB with Python — The Most Important Integration

If you are learning data engineering, this section deserves special attention.

Python and DuckDB work together extremely well.

## 8.1 Installation

```bash
pip install duckdb
```

Verify:

```python
import duckdb

print(duckdb.__version__)
```

## 8.2 Create an in-memory connection

```python
import duckdb

con = duckdb.connect(":memory:")
```

`con` is a connection object.

A connection object represents the interface through which your Python program communicates with DuckDB.

## 8.3 Execute SQL

```python
result = con.execute("""
    SELECT
        'Aman' AS name,
        20 AS age
""")

print(result.fetchall())
```

`fetchall()` retrieves all remaining result rows.

## 8.4 Create a table

```python
con.execute("""
    CREATE TABLE students (
        student_id INTEGER,
        name VARCHAR,
        marks INTEGER
    )
""")
```

## 8.5 Insert data

```python
con.execute("""
    INSERT INTO students VALUES
    (1, 'Aman', 90),
    (2, 'Riya', 85),
    (3, 'Rahul', 88)
""")
```

## 8.6 Query data

```python
result = con.execute("""
    SELECT *
    FROM students
    WHERE marks > 85
""")

print(result.fetchall())
```

## 8.7 Use Python variables safely

Use parameterized queries rather than constructing SQL through string concatenation.

Example:

```python
student_id = 1

result = con.execute(
    """
    SELECT *
    FROM students
    WHERE student_id = ?
    """,
    [student_id]
)

print(result.fetchall())
```

Parameterized queries separate SQL structure from input values.

This helps prevent SQL injection.

## 8.8 What is a Relation in DuckDB?

A Relation is a queryable representation of data in DuckDB's Python API.

Example:

```python
import duckdb

relation = duckdb.sql("""
    SELECT 10 AS number
""")
```

The relation can be used in another query:

```python
duckdb.sql("""
    SELECT number * 2 AS result
    FROM relation
""").show()
```

This allows queries to be built incrementally.

## 8.9 What is lazy evaluation?

Lazy evaluation means computation is postponed until the result is actually requested.

Instead of immediately calculating every intermediate result, the system may retain a query representation and execute it when needed.

For example:

```python
relation = duckdb.sql("""
    SELECT 100 AS number
""")
```

The relation represents the query.

Calling:

```python
relation.show()
```

requests the result.

This is useful because it allows DuckDB to optimize query composition.

Not every Python API call behaves lazily; statements that modify the database and explicit execution methods have their own execution behavior.

## 8.10 Convert results into Pandas

Pandas is a Python library for data manipulation and analysis.

A DataFrame is a two-dimensional tabular data structure.

```python
df = con.execute("""
    SELECT *
    FROM students
""").df()

print(df)
```

Now the result is available as a Pandas DataFrame.

## 8.11 Query a Pandas DataFrame directly

```python
import pandas as pd
import duckdb

df = pd.DataFrame({
    "name": ["Aman", "Riya", "Rahul"],
    "marks": [90, 85, 88]
})

result = duckdb.sql("""
    SELECT *
    FROM df
    WHERE marks >= 88
""")

result.show()
```

DuckDB can query compatible DataFrames directly.

This is useful because you do not always need to import a DataFrame into a separate persistent table before analyzing it.

## 8.12 DuckDB with Polars

Polars is a DataFrame library designed for efficient data processing.

DuckDB can integrate with Polars data.

Example:

```python
import polars as pl
import duckdb

df = pl.DataFrame({
    "city": ["Delhi", "Delhi", "Varanasi"],
    "sales": [100, 200, 150]
})

duckdb.sql("""
    SELECT
        city,
        SUM(sales) AS revenue
    FROM df
    GROUP BY city
""").show()
```

## 8.13 DuckDB with Apache Arrow

Arrow provides efficient columnar data interchange.

DuckDB can query Arrow-compatible data structures.

This is particularly useful when combining:

- Python.
- Pandas.
- Polars.
- Data engineering tools.
- Machine-learning pipelines.

---

# 09. 🔍 Querying Files Without Importing Them

This is one of DuckDB's most exciting features.

Traditional database workflows often begin by importing external data.

DuckDB can frequently query supported files directly.

## 9.1 Direct CSV Query

```sql
SELECT *
FROM 'sales.csv';
```

## 9.2 Direct Parquet Query

```sql
SELECT *
FROM 'sales.parquet';
```

## 9.3 Direct JSON Query

```sql
SELECT *
FROM 'events.json';
```

## 9.4 Why is direct querying useful?

Imagine receiving a folder:

```text
sales/
  |
  +-- january.parquet
  |
  +-- february.parquet
  |
  +-- march.parquet
```

You want total revenue.

You do not necessarily need to create a database table first.

DuckDB can query multiple files using supported file patterns.

Conceptually:

```sql
SELECT
    SUM(amount) AS total_revenue
FROM 'sales/*.parquet';
```

The exact glob pattern and file-reader behavior depend on the query and environment.

## 9.5 What is globbing?

Globbing is pattern matching used to select multiple file paths.

Examples:

```text
*.csv
```

Matches CSV files in a directory.

```text
sales/*.parquet
```

Matches Parquet files inside the sales directory.

This is useful for processing datasets split across many files.

## 9.6 What is schema inference?

Schema inference means automatically determining the structure and data types of a dataset.

Suppose a CSV contains:

```csv
id,name,age
1,Aman,20
2,Riya,21
```

DuckDB may infer:

```text
id   -> INTEGER
name -> VARCHAR
age  -> INTEGER
```

This avoids manually defining every column for simple use cases.

However, automatic inference can make incorrect assumptions when data is inconsistent.

For production pipelines, inspect the inferred schema and define types explicitly when necessary.

---

# 10. 🧮 Advanced Analytical SQL

DuckDB supports a rich SQL dialect.

Let's understand the analytical operations that make it useful.

## 10.1 Aggregation

Aggregation calculates summaries over multiple records.

```sql
SELECT
    city,
    COUNT(*) AS total_orders,
    SUM(amount) AS revenue,
    AVG(amount) AS average_order
FROM orders
GROUP BY city;
```

Common aggregate functions:

| Function | Purpose |
|---|---|
| COUNT | Counts values or rows |
| SUM | Calculates a total |
| AVG | Calculates an average |
| MIN | Finds the minimum |
| MAX | Finds the maximum |
| MEDIAN | Finds the middle value |
| STDDEV | Measures standard deviation |
| QUANTILE | Calculates a quantile |

A quantile is a value below which a given proportion of observations falls.

For example, the 90th percentile is a value at or below which 90% of observations lie.

## 10.2 Window Functions

Window functions calculate values across related rows without collapsing the rows into one result.

Example:

```sql
SELECT
    employee_id,
    department,
    salary,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS department_average
FROM employees;
```

Every employee remains in the result.

The additional column contains the department average.

### ROW_NUMBER

```sql
SELECT
    employee_id,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS position
FROM employees;
```

Assigns a sequence number to each row.

### RANK

```sql
RANK() OVER (
    ORDER BY salary DESC
)
```

Assigns equal ranks to tied values and leaves gaps after ties.

### DENSE_RANK

Assigns equal ranks to tied values without leaving gaps.

### Running total

```sql
SELECT
    order_date,
    amount,
    SUM(amount) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total
FROM orders;
```

A running total accumulates values as rows are processed in order.

## 10.3 Common Table Expressions

A CTE is a named query result created using `WITH`.

```sql
WITH high_value_orders AS (
    SELECT *
    FROM orders
    WHERE amount > 5000
)
SELECT *
FROM high_value_orders;
```

It improves readability by separating a complicated query into understandable pieces.

## 10.4 Recursive CTEs

A recursive CTE refers to its own result.

It can process hierarchical data.

Example use cases:

- Employee reporting structures.
- Category trees.
- Organizational hierarchies.
- Graph-like relationships.

## 10.5 Complex and Nested Data Types

DuckDB supports more than simple scalar values.

Scalar means an individual value such as an integer or string.

DuckDB also supports complex types such as:

- LIST.
- STRUCT.
- MAP.
- ARRAY.

### LIST

A LIST stores multiple values of the same element type.

Conceptually:

```text
[Python, SQL, C++]
```

### STRUCT

A STRUCT contains named fields.

Conceptually:

```text
{
  name: Aman,
  age: 20
}
```

### MAP

A MAP stores key-value associations.

Conceptually:

```text
{
  "city": "Varanasi",
  "country": "India"
}
```

These types are useful for nested and semi-structured datasets.

---

# 11. 🔌 Extensions — Making DuckDB More Powerful

## 11.1 What is an extension?

An extension is an optional software component that adds functionality to DuckDB.

Think of extensions as plugins.

The core database provides the foundational engine.

Extensions add capabilities such as:

- Additional file formats.
- Cloud storage access.
- Database connectors.
- Functions.
- Data types.
- Specialized operations.

## 11.2 Why use extensions?

A database cannot include every possible integration in its core engine.

Extensions keep the core system modular.

A modular system can add capabilities without making every installation carry every feature.

## 11.3 Installing an extension

Example:

```sql
INSTALL httpfs;
```

This installs the HTTP filesystem extension.

Load it:

```sql
LOAD httpfs;
```

The extension enables supported HTTP and cloud-storage access capabilities.

## 11.4 What is httpfs?

HTTPFS is an extension that enables access to supported remote file systems and endpoints.

It can be useful for accessing data over:

- HTTP.
- HTTPS.
- S3-compatible object storage.
- Other supported remote-storage integrations.

## 11.5 What is an object store?

Object storage is a storage service that stores data as objects rather than exposing a traditional hierarchical file system.

Examples include:

- Amazon S3.
- Google Cloud Storage.
- Azure Blob Storage.

Object storage is commonly used for large analytical datasets.

## 11.6 Extension installation vs loading

These are different operations.

```sql
INSTALL httpfs;
```

Downloads or installs the extension.

```sql
LOAD httpfs;
```

Makes the installed extension available in the current DuckDB session.

Some extensions may be autoloaded in supported configurations.

For controlled production environments, understand extension provenance, compatibility, and security before enabling extensions.

## 11.7 Core and community extensions

DuckDB has a modular extension ecosystem.

Extensions may be distributed through official repositories or community-maintained channels.

A community extension is not automatically equivalent to a core extension in support or maintenance guarantees.

Before installing an extension, evaluate:

- Maintainer.
- Source code.
- Version compatibility.
- Security.
- Release history.
- License.
- Dependencies.

---

# 12. 🔐 Transactions and Concurrency

DuckDB supports transactions and ACID guarantees.

But its concurrency model is important to understand.

## 12.1 What is ACID?

ACID describes four important transaction properties.

### Atomicity

A transaction succeeds completely or is rolled back.

### Consistency

A transaction preserves database rules and constraints.

### Isolation

Concurrent transactions should not observe inappropriate intermediate states.

### Durability

Committed changes are preserved according to the database's durability guarantees.

## 12.2 What is MVCC?

MVCC stands for Multi-Version Concurrency Control.

It allows transactions to work with appropriate versions of data.

Instead of forcing every reader to wait for every writer, the database maintains information needed to provide transactionally consistent views.

## 12.3 What is optimistic concurrency control?

Optimistic concurrency control assumes that conflicting modifications are relatively uncommon.

Transactions can proceed without acquiring every possible lock in advance.

The database checks for conflicts when changes are committed or validated.

If two transactions modify the same row incompatibly, a transaction may fail with a conflict.

## 12.4 DuckDB concurrency model

This is a crucial operational distinction.

In normal in-process mode:

- One process can read and write a database.
- Multiple threads within that process can execute concurrent operations.
- DuckDB uses MVCC and optimistic concurrency control.
- Concurrent modifications to separate rows or compatible data can succeed.
- Conflicting modifications to the same rows can produce transaction conflicts.

For the native database file:

- Multiple processes can access it in read-only mode.
- Multiple independent processes should not simply open the same file for concurrent writes in the traditional in-process mode.

Quack provides a remote client-server option for coordinated multi-client read/write access.

DuckLake with a supported central catalog is another option for multi-instance concurrent access.

Do not treat an ordinary local `.duckdb` file as a general-purpose multi-process database server.

## 12.5 Transaction example

```sql
BEGIN TRANSACTION;

INSERT INTO orders
VALUES (101, 1, 500);

UPDATE inventory
SET quantity = quantity - 1
WHERE product_id = 10;

COMMIT;
```

If the transaction should be aborted:

```sql
ROLLBACK;
```

## 12.6 When does DuckDB concurrency work well?

It works particularly well for analytical workloads where:

- Reads are common.
- Writes are often bulk operations.
- Conflicting updates are limited.
- Computation is performed inside one process.

If your application needs many independent services simultaneously writing to one shared operational database, carefully evaluate whether DuckDB's deployment model is appropriate.

---

# 13. 🧠 DuckDB vs Other Databases

Now let's compare the systems we have studied.

## 13.1 DuckDB vs SQLite

Both can be embedded into applications.

But their primary design goals differ.

| Feature | DuckDB | SQLite |
|---|---|---|
| Primary focus | Analytics | General embedded database use |
| Execution style | Columnar-vectorized analytical execution | Primarily row-oriented execution |
| Analytical SQL | Strong analytical focus | Supports SQL but has different optimization priorities |
| File-based storage | Yes | Yes |
| Embedded usage | Yes | Yes |
| Common use | Data analysis and transformation | Application-local data storage |

Think:

- SQLite is excellent for many application-local transactional workloads.
- DuckDB is designed primarily for analytical processing.

## 13.2 DuckDB vs PostgreSQL

| Feature | DuckDB | PostgreSQL |
|---|---|---|
| Default architecture | In-process | Client-server |
| Primary focus | Analytics | General-purpose relational database |
| Analytical execution | Vectorized, columnar-oriented | Row-oriented storage with powerful analytical SQL |
| Concurrent application writes | Model-dependent; not its original primary use case | Designed for multi-client transactional workloads |
| File analytics | Direct support for many formats | Usually requires additional tooling or extensions |
| Common role | Analytics engine | Application database |

PostgreSQL can perform analytics extremely well in many workloads.

DuckDB is not automatically faster for every query.

Workload characteristics determine the appropriate choice.

## 13.3 DuckDB vs MySQL

MySQL is commonly used for application transaction processing.

DuckDB is primarily optimized for analytical processing.

| Feature | DuckDB | MySQL |
|---|---|---|
| Primary focus | Analytics | OLTP |
| Default architecture | Embedded | Client-server |
| File analytics | Direct querying | Typically requires additional data-loading or integration tools |
| Vectorized analytical engine | Yes | Different execution architecture |
| Typical usage | Analysis, ETL, data science | Application backends |

## 13.4 DuckDB vs TiDB

Now the comparison we especially need.

| Feature | DuckDB | TiDB |
|---|---|---|
| Primary focus | Analytical workloads | Distributed transactional SQL and HTAP |
| Architecture | Primarily embedded | Distributed cluster |
| Compute | Inside host process by default | Separate SQL server nodes |
| Storage | Native database file and supported external table formats | Distributed TiKV and optional TiFlash |
| Scaling | Local resources or supported remote/lakehouse architecture | Horizontal distributed cluster |
| Data format support | CSV, Parquet, JSON, and others | SQL tables with TiDB storage architecture |
| High availability | Depends on deployment and storage architecture | Distributed replication and cluster mechanisms |
| Common use | Data analysis and transformation | Operational applications and distributed data services |

### Can DuckDB replace TiDB?

Not generally.

If you need:

- Distributed SQL.
- High-volume transactional application workloads.
- Multi-node storage replication.
- Distributed fault tolerance.
- Large-scale transactional concurrency.

TiDB is designed for those requirements.

If you need:

- Local analytics.
- Data science.
- Fast SQL over files.
- ETL.
- Analytical transformations.

DuckDB is a natural candidate.

### Can they work together?

Absolutely.

Imagine:

```text
                 Application
                      |
                      v
                     TiDB
                      |
                Export / CDC
                      |
                      v
                Parquet / Data Lake
                      |
                      v
                    DuckDB
                      |
                      v
              Analytical Reports
```

TiDB can manage operational data.

DuckDB can analyze exported or replicated analytical datasets.

This is a useful architectural combination.

---

# 14. 🌊 DuckDB and Modern Data Lake Architecture

Let's understand where DuckDB fits in modern data engineering.

## 14.1 What is a Data Lake?

A data lake is a storage architecture that keeps large quantities of raw or processed data in scalable storage.

It can contain:

- CSV files.
- Parquet files.
- JSON files.
- Logs.
- Images.
- Other data assets.

Data lakes are commonly built on object storage.

## 14.2 What is a Data Warehouse?

A data warehouse is a system designed to organize data for analytical queries and reporting.

It typically contains structured, processed, and integrated data.

## 14.3 What is a Lakehouse?

A lakehouse combines aspects of data lakes and data warehouses.

It uses scalable data-lake storage while adding table-management capabilities such as:

- Schema enforcement.
- Transactions.
- Metadata management.
- Snapshots.
- Reliable table operations.

Formats such as Apache Iceberg, Delta Lake, and DuckLake support lakehouse-style table management.

## 14.4 What is ETL?

ETL means:

- Extract.
- Transform.
- Load.

### Extract

Read data from a source.

Example: MySQL customer records.

### Transform

Clean, validate, combine, or calculate values.

Example:

- Remove invalid records.
- Normalize dates.
- Calculate revenue.
- Join customer and order data.

### Load

Write the transformed result into a destination.

Example:

- Parquet files.
- A warehouse.
- Another database.

## 14.5 What is ELT?

ELT means:

- Extract.
- Load.
- Transform.

The source data is loaded into the analytical destination first.

Transformation happens afterward within the destination system.

This can be useful when the analytical engine has sufficient processing capabilities.

## 14.6 DuckDB in ETL

Example:

```sql
COPY (
    SELECT
        city,
        SUM(amount) AS revenue
    FROM 'orders/*.parquet'
    GROUP BY city
)
TO 'city_revenue.parquet'
(FORMAT PARQUET);
```

This reads multiple Parquet files, aggregates revenue, and writes the result to a new Parquet file.

DuckDB can act as an analytical transformation engine.

---

# 15. 📈 Performance Engineering

Fast database queries do not happen by magic.

Let's understand how to investigate performance.

## 15.1 What is EXPLAIN?

`EXPLAIN` displays the execution plan.

An execution plan is the strategy chosen by the database to perform a query.

```sql
EXPLAIN
SELECT
    city,
    SUM(amount)
FROM orders
GROUP BY city;
```

It helps you understand:

- Data scans.
- Filters.
- Joins.
- Aggregations.
- Sorting.
- Estimated cardinality.

Cardinality describes the number of rows represented or produced by an operation.

## 15.2 What is EXPLAIN ANALYZE?

`EXPLAIN ANALYZE` executes a query and reports actual execution information.

```sql
EXPLAIN ANALYZE
SELECT
    city,
    SUM(amount)
FROM orders
GROUP BY city;
```

This helps compare estimated behavior with actual runtime behavior.

Be careful: it executes the statement.

For a modifying statement, the modification may actually occur.

## 15.3 What is memory pressure?

Memory pressure occurs when a workload needs more memory than is comfortably available.

Possible causes:

- Large hash joins.
- Large sorting operations.
- Huge intermediate results.
- High query concurrency.
- Large aggregations.

DuckDB supports larger-than-memory processing, but this does not mean memory is irrelevant.

Operations may spill intermediate data to temporary storage when necessary.

Spilling means writing intermediate work to disk instead of keeping all of it in RAM.

This can reduce memory requirements but may increase execution time.

## 15.4 What is predicate pushdown?

We introduced this earlier.

It means applying filters closer to the data source.

Example:

```sql
SELECT *
FROM 'sales.parquet'
WHERE region = 'North';
```

The engine may use file metadata and supported scan optimizations to avoid reading unnecessary data.

## 15.5 What is projection pushdown?

It means reading only the columns required by a query.

Example:

```sql
SELECT customer_name
FROM 'customers.parquet';
```

The query does not need every column in the file.

## 15.6 Query only the columns you need

Avoid:

```sql
SELECT *
FROM huge_dataset;
```

Prefer:

```sql
SELECT
    customer_id,
    revenue
FROM huge_dataset;
```

This reduces unnecessary work.

## 15.7 Choose Parquet for repeated analytical scans

If you repeatedly analyze a large dataset, Parquet may be more efficient than CSV because it is columnar and contains metadata useful for data skipping.

Example conversion:

```sql
COPY (
    SELECT *
    FROM 'raw_sales.csv'
)
TO 'sales.parquet'
(FORMAT PARQUET);
```

Then query:

```sql
SELECT
    region,
    SUM(revenue)
FROM 'sales.parquet'
GROUP BY region;
```

## 15.8 Parallelism and file layout

DuckDB can parallelize processing across suitable data regions and files.

For Parquet workloads, row-group organization affects available parallelism.

If a dataset contains too few large row groups, available CPU threads may not all receive enough independent work.

If it contains too many tiny files, file-management overhead can become excessive.

Data layout matters.

---

# 16. 🧪 Hands-On Installation and First Project

Let's actually run DuckDB.

## 16.1 Install DuckDB Python Package

```bash
pip install duckdb
```

For a clean environment:

```bash
python -m venv .venv
```

Activate the environment according to your operating system.

Then:

```bash
pip install duckdb
```

## 16.2 Verify Installation

```python
import duckdb

print(duckdb.__version__)

duckdb.sql("SELECT 6 * 7 AS answer").show()
```

Expected result:

```text
42
```

Congratulations. Your Duck has learned multiplication. 🦆😂

## 16.3 Create a Project

```text
duckdb-learning/
│
├── data/
│   ├── students.csv
│   ├── orders.csv
│   └── products.json
│
├── scripts/
│   ├── basic_queries.py
│   ├── analytics.py
│   └── export_data.py
│
├── output/
│
├── database/
│   └── college.duckdb
│
├── README.md
└── requirements.txt
```

## 16.4 Create Sample Data

Create `students.csv`:

```csv
student_id,name,department,marks,city
1,Aman,CSE,90,Varanasi
2,Riya,IT,85,Delhi
3,Rahul,CSE,88,Lucknow
4,Neha,ECE,92,Kanpur
5,Arjun,CSE,76,Varanasi
```

## 16.5 Read the CSV

```python
import duckdb

con = duckdb.connect("database/college.duckdb")

result = con.execute("""
    SELECT *
    FROM 'data/students.csv'
""")

print(result.fetchall())
```

## 16.6 Calculate Department Averages

```sql
SELECT
    department,
    AVG(marks) AS average_marks
FROM 'data/students.csv'
GROUP BY department;
```

## 16.7 Find Top Students

```sql
SELECT
    name,
    marks
FROM 'data/students.csv'
ORDER BY marks DESC
LIMIT 3;
```

## 16.8 Create a Native Table

```sql
CREATE TABLE students AS
SELECT *
FROM 'data/students.csv';
```

Now the data is stored inside the native DuckDB database.

## 16.9 Export to Parquet

```sql
COPY (
    SELECT *
    FROM students
)
TO 'output/students.parquet'
(FORMAT PARQUET);
```

## 16.10 Query the Parquet File

```sql
SELECT *
FROM 'output/students.parquet';
```

You have now performed a complete mini analytical workflow:

```text
CSV
 |
 v
DuckDB
 |
 v
SQL Analysis
 |
 v
Native Database
 |
 v
Parquet Export
```

---

# 17. 🏭 Real-World DuckDB Use Cases

Let's connect the technology to actual engineering work.

## 17.1 Data Science

A data scientist receives datasets and needs to explore them.

DuckDB can:

- Read CSV and Parquet.
- Join datasets.
- Calculate statistics.
- Filter records.
- Prepare features.
- Export processed data.

## 17.2 Data Engineering

A data engineer builds pipelines that transform raw data into clean datasets.

DuckDB can perform:

- ETL.
- ELT.
- Data validation.
- File transformation.
- Aggregation.
- Data-quality checks.

## 17.3 Business Intelligence

A company wants reports about:

- Revenue.
- Customer growth.
- Sales by region.
- Product performance.
- Marketing campaigns.

DuckDB can process analytical datasets and supply results to visualization tools.

## 17.4 Log Analysis

Applications generate logs.

Logs may be stored as JSON or Parquet.

DuckDB can query and aggregate those records.

Example:

```sql
SELECT
    status_code,
    COUNT(*) AS requests
FROM 'application_logs.parquet'
GROUP BY status_code
ORDER BY requests DESC;
```

## 17.5 Machine Learning Preparation

Machine learning models require data preparation.

DuckDB can help with:

- Joining feature datasets.
- Filtering training records.
- Aggregating historical behavior.
- Preparing training tables.
- Exporting Parquet datasets.

A feature is an input variable used by a machine-learning model.

For example, customer age, purchase count, and average spending may be features in a prediction model.

## 17.6 Local Analytics Applications

Imagine building a desktop application that lets users open a large CSV file and execute SQL queries.

DuckDB is an excellent candidate because it can run embedded in the application.

## 17.7 Browser-Based Analytics

DuckDB-Wasm can support SQL analysis directly in compatible browser environments.

This can be useful for interactive applications where users analyze local or accessible remote datasets without requiring every query to run on a centralized server.

---

# 18. ⚠️ Limitations and Engineering Trade-offs

Now listen carefully.

Every database has strengths and limitations.

A good engineer understands both.

## 18.1 DuckDB is not automatically a distributed database

Traditional in-process DuckDB does not behave like TiDB's distributed cluster.

It does not automatically distribute a native `.duckdb` database across multiple storage nodes with Raft replication.

If you need distributed transactional storage and automatic multi-node fault tolerance, you must evaluate a different architecture.

DuckDB's ecosystem includes Quack and lakehouse integrations, but these should not be confused with TiDB's native distributed storage architecture.

## 18.2 Multi-process writing requires care

In traditional in-process mode, DuckDB's native database file is designed around one read-write process.

Multiple processes can access the database in read-only mode.

For multi-client read/write access, evaluate:

- Quack.
- DuckLake with a suitable catalog.
- A separate transactional database.
- An architecture where DuckDB processes files produced by upstream systems.

Do not let multiple independent application processes casually write to the same native database file.

## 18.3 Not every workload benefits from columnar analytics

A query that retrieves one individual record may not benefit from a columnar analytical design in the same way as a large aggregation.

The database should match the workload.

## 18.4 Memory still matters

DuckDB can spill data to disk for larger-than-memory workloads.

But complex queries still require adequate CPU, memory, and storage.

## 18.5 Concurrency conflicts

Concurrent writes that modify the same rows can cause transaction conflicts.

Applications must handle appropriate retries.

## 18.6 File-format limitations

External file formats have their own limitations.

For example:

- CSV has weak schema guarantees.
- Parquet is not an ordinary mutable transactional database table.
- JSON can contain inconsistent structures.
- Iceberg and Delta integrations have version-specific feature support.

Understand the guarantees of the underlying format.

## 18.7 Extensions introduce dependencies

Extensions add capabilities but also introduce:

- Version compatibility requirements.
- Installation dependencies.
- Security considerations.
- Additional maintenance.

Do not install arbitrary extensions in production without reviewing their origin and behavior.

---

# 19. 🧠 DuckDB Engineering Decision Guide

Which tool should you choose?

| Requirement | Suitable direction |
|---|---|
| Analyze a local CSV | DuckDB |
| Query Parquet files | DuckDB |
| Explore JSON records | DuckDB |
| Process Pandas data | DuckDB |
| Build an analytical ETL pipeline | DuckDB |
| Store application-local relational data | SQLite or DuckDB depending on workload |
| Serve many concurrent transactional application users | PostgreSQL, MySQL, or another suitable OLTP system |
| Distributed SQL with horizontal storage scaling | TiDB |
| Search full-text documents | Elasticsearch or another search engine |
| Analyze huge historical datasets in a lakehouse | DuckDB with suitable lakehouse storage, or a distributed analytical platform |
| Browser-based local SQL analytics | DuckDB-Wasm |
| Remote multi-client DuckDB access | Evaluate Quack |
| Shared lakehouse tables across engines | Evaluate DuckLake, Iceberg, or Delta Lake |

These are starting points, not universal rules.

Actual architecture depends on scale, consistency, concurrency, cost, and operational requirements.

---

# 20. 🏗️ Technology Learning Roadmap

Now that you understand what DuckDB is, here is the learning sequence.

We will use three modules, just as we did for TiDB.

## Module 01 — Foundations & Architecture

We will study:

1. Database fundamentals and analytical workloads.
2. DuckDB architecture.
3. Embedded database internals.
4. SQL execution lifecycle.
5. Vectorized execution.
6. Columnar storage.
7. Native database storage.
8. Memory and disk execution.
9. CSV, Parquet, JSON, and Arrow.
10. DuckDB CLI and Python API.
11. Transactions and MVCC.
12. Concurrency model.
13. Query plans and execution fundamentals.
14. Extensions and configuration.
15. Practical foundation labs.

**Goal:** Understand DuckDB internally and become comfortable using it.

## Module 02 — Applied & Advanced Engineering

We will study:

1. Advanced SQL.
2. Analytical query engineering.
3. Complex data types.
4. Window functions.
5. Nested and semi-structured data.
6. Python integration.
7. Pandas and Polars integration.
8. Arrow interoperability.
9. File-based data engineering.
10. Parquet optimization.
11. Partitioned datasets.
12. Remote object storage.
13. Extensions.
14. Query optimization.
15. Performance benchmarking.
16. ETL and ELT pipelines.
17. DuckDB and lakehouse integration.
18. Practical analytical engineering project.

**Goal:** Build useful analytical applications and data-processing pipelines.

## Module 03 — Production & Industry Engineering

We will study:

1. Deployment models.
2. Persistent database management.
3. Concurrency and multi-client access.
4. Quack remote protocol.
5. DuckLake architecture.
6. Iceberg and Delta Lake integration.
7. Cloud storage architecture.
8. Backup and recovery strategies.
9. Data consistency.
10. Security and extension management.
11. Monitoring and observability.
12. Performance and capacity planning.
13. Failure handling.
14. Data pipeline reliability.
15. Production deployment patterns.
16. Cost optimization.
17. Industry architecture project.

**Goal:** Understand how DuckDB fits into real production data platforms.

---

# 21. 🎯 Complete Practical Engineering Project

We will build a mini analytical platform.

## Project: Student & E-Commerce Analytics Engine

The project will combine two datasets:

1. Student performance.
2. E-commerce sales.

### Required capabilities

- Read CSV.
- Read JSON.
- Read Parquet.
- Query Pandas DataFrames.
- Perform JOIN operations.
- Calculate aggregates.
- Use window functions.
- Build analytical views.
- Export Parquet.
- Create a persistent DuckDB database.
- Integrate Python.
- Measure query performance.

### Project architecture

```text
            Raw Data Sources
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
      CSV        JSON       Parquet
       |           |           |
       +-----------+-----------+
                   |
                   v
                DuckDB
                   |
          +--------+--------+
          |        |        |
          v        v        v
        Clean   Analytics  Reports
          |        |        |
          +--------+--------+
                   |
                   v
             Export Results
                   |
                   v
          Parquet / Pandas / CSV
```

### Suggested repository structure

```text
duckdb-analytics-engine/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── database/
│   └── analytics.duckdb
│
├── src/
│   ├── ingestion/
│   ├── transformation/
│   ├── analytics/
│   └── export/
│
├── notebooks/
│
├── tests/
│
├── reports/
│
├── requirements.txt
│
└── README.md
```

### Engineering requirements

1. The application must support persistent database storage.
2. Raw data must remain separate from processed data.
3. Transformations must be reproducible.
4. Important queries must be documented.
5. Data types must be validated.
6. Missing values must be handled deliberately.
7. Query performance must be measured.
8. Exported datasets must be validated.
9. The project must include automated tests.
10. The README must explain the complete architecture.

---

# 22. 🎤 Interview Questions

These questions test the core ideas introduced in this technology guide.

### Fundamentals

**Q1. What is DuckDB?**

DuckDB is an open-source relational analytical database management system designed primarily for efficient OLAP workloads.

**Q2. What does embedded database mean?**

The database engine runs inside the host application's process rather than requiring a separate database server.

**Q3. Is DuckDB only an in-memory database?**

No. It supports both in-memory operation and persistent disk-based databases.

**Q4. What is OLAP?**

Online Analytical Processing: executing queries that analyze large quantities of data.

**Q5. What is the difference between OLTP and OLAP?**

OLTP focuses on operational transactions; OLAP focuses on analytical queries.

### Architecture

**Q6. What is vectorized execution?**

Processing batches of values together rather than repeatedly processing one value through the complete execution machinery.

**Q7. What is SIMD?**

Single Instruction, Multiple Data — a processor capability for applying one instruction to multiple data values.

**Q8. What does the query optimizer do?**

It transforms and selects execution strategies intended to reduce query cost.

**Q9. What is a logical query plan?**

A representation of the logical operations needed to answer a query.

**Q10. What is a physical query plan?**

A description of the concrete operators and execution strategy selected by the database.

### Storage and Formats

**Q11. Why is columnar storage useful for analytics?**

It allows queries to read selected columns efficiently and often provides better compression.

**Q12. What is Parquet?**

A compressed columnar file format designed for analytical workloads.

**Q13. What is Arrow?**

An in-memory columnar data format for efficient data interchange.

**Q14. What is a row group?**

A collection of rows organized together within a columnar file such as Parquet.

**Q15. What is a zonemap?**

Metadata containing value summaries, such as minimum and maximum values, that can help skip irrelevant data regions.

### Python and Data Engineering

**Q16. How do you install DuckDB in Python?**

```bash
pip install duckdb
```

**Q17. Can DuckDB query Pandas DataFrames?**

Yes, through its Python integration.

**Q18. What is lazy evaluation?**

Delaying computation until the result is requested.

**Q19. What is ETL?**

Extract, Transform, Load.

**Q20. What is ELT?**

Extract, Load, Transform.

### Concurrency and Deployment

**Q21. What is MVCC?**

Multi-Version Concurrency Control, a technique for managing concurrent transactions using multiple versions of data.

**Q22. What is optimistic concurrency control?**

A concurrency strategy that allows operations to proceed and detects conflicting modifications rather than locking every possible conflict in advance.

**Q23. What is Quack?**

DuckDB's remote protocol that allows DuckDB instances to communicate using a client-server architecture.

**Q24. Can multiple processes freely write to the same native DuckDB file?**

Not in the ordinary in-process read-write model. Use an appropriate supported multi-client architecture such as Quack or DuckLake with a suitable catalog.

**Q25. Is DuckDB a replacement for TiDB?**

Not generally. Their primary architectural goals and workload assumptions are different.

---

# 23. 📚 Technical Glossary

| Term | Meaning |
|---|---|
| DBMS | Database Management System |
| Relational Database | Database organizing information into tables |
| SQL | Structured Query Language |
| OLTP | Online Transaction Processing |
| OLAP | Online Analytical Processing |
| Embedded Database | Database engine running inside a host process |
| Host Application | Program using the database |
| Process | Running instance of a program |
| Thread | Execution sequence scheduled by the operating system |
| Parser | Component converting SQL text into a structured representation |
| Binder | Resolves table names, column names, and types |
| Logical Plan | Logical operations required by a query |
| Physical Plan | Concrete execution strategy |
| Query Optimizer | Component selecting and improving execution plans |
| Vectorized Execution | Processing batches of values together |
| SIMD | Single Instruction, Multiple Data |
| Parallelism | Simultaneous execution across multiple processing resources |
| Concurrency | Multiple operations making progress during overlapping periods |
| Columnar Storage | Storage organized by columns |
| Row-oriented Storage | Storage organized by rows |
| Compression | Reducing the space needed to represent data |
| Row Group | Collection of rows in a columnar file |
| Zonemap | Data-region summary used for data skipping |
| Projection Pushdown | Avoiding unnecessary columns |
| Filter Pushdown | Applying filtering closer to the data source |
| Cardinality | Number of rows represented by an operation |
| CSV | Comma-Separated Values |
| Parquet | Columnar analytical file format |
| JSON | JavaScript Object Notation |
| Arrow | In-memory columnar data interchange format |
| Iceberg | Open table format for data lakes |
| Delta Lake | Transactional data lake table format |
| DuckLake | SQL-managed lakehouse table format |
| Catalog | Metadata service or database describing datasets |
| Data Lake | Scalable storage for raw and processed data |
| Data Warehouse | System designed for analytical data and reporting |
| Lakehouse | Architecture combining data-lake storage with table-management features |
| Schema Evolution | Changing a dataset's structure over time |
| Time Travel | Querying an earlier table or dataset version |
| ETL | Extract, Transform, Load |
| ELT | Extract, Load, Transform |
| DataFrame | Two-dimensional tabular data structure |
| Pandas | Python data-analysis library |
| Polars | DataFrame library for efficient data processing |
| Lazy Evaluation | Delaying computation until results are requested |
| Relation | Queryable representation of data in DuckDB's API |
| Extension | Optional component adding database functionality |
| Object Storage | Storage system organized around objects |
| HTTPFS | Extension supporting HTTP and remote file access |
| WebAssembly | Portable binary instruction format for compatible runtimes |
| DuckDB-Wasm | DuckDB compiled for WebAssembly environments |
| Quack | DuckDB remote client-server protocol |
| RPC | Remote Procedure Call |
| MVCC | Multi-Version Concurrency Control |
| Optimistic Concurrency Control | Concurrency strategy detecting conflicts during transaction processing |
| ACID | Atomicity, Consistency, Isolation, Durability |
| Transaction | Logical unit of database work |
| Transaction Conflict | Incompatible concurrent modification |
| In-Memory Database | Database operating without ordinary persistent database-file storage |
| Persistent Database | Database whose state is saved to durable storage |
| Spill to Disk | Writing intermediate computation to disk when memory is insufficient |
| Zonemap Pruning | Skipping data regions based on stored statistics |

---

# 24. ✅ Complete Technology Checklist

Before moving into the three detailed modules, make sure you can explain the following.

## Fundamentals
- [ ] Explain what DuckDB is.
- [ ] Explain OLTP and OLAP.
- [ ] Explain embedded database architecture.
- [ ] Distinguish in-memory and persistent storage.
- [ ] Compare DuckDB with SQLite, PostgreSQL, MySQL, and TiDB.

## Architecture
- [ ] Understand the SQL parser.
- [ ] Understand the binder.
- [ ] Explain logical and physical plans.
- [ ] Explain query optimization.
- [ ] Explain vectorized execution.
- [ ] Explain SIMD.
- [ ] Explain parallelism.
- [ ] Understand columnar storage.

## Storage and Data Formats
- [ ] Understand native DuckDB storage.
- [ ] Explain CSV.
- [ ] Explain Parquet.
- [ ] Explain JSON.
- [ ] Explain Arrow.
- [ ] Understand row groups.
- [ ] Understand zonemaps.
- [ ] Explain Iceberg.
- [ ] Explain Delta Lake.
- [ ] Explain DuckLake.

## Integrations
- [ ] Install DuckDB in Python.
- [ ] Execute SQL.
- [ ] Work with persistent databases.
- [ ] Query Pandas DataFrames.
- [ ] Understand Polars integration.
- [ ] Understand Arrow integration.
- [ ] Understand extensions.
- [ ] Understand HTTPFS.
- [ ] Understand DuckDB-Wasm.
- [ ] Understand Quack.

## Transactions and Concurrency
- [ ] Explain ACID.
- [ ] Understand MVCC.
- [ ] Explain optimistic concurrency.
- [ ] Understand write conflicts.
- [ ] Understand the multi-process access limitations of native database files.

## Engineering
- [ ] Query CSV files directly.
- [ ] Query Parquet files directly.
- [ ] Export analytical results.
- [ ] Explain ETL and ELT.
- [ ] Read execution plans.
- [ ] Understand performance optimization.
- [ ] Design a small analytical application.

---

# 🌸 Final Words — Understanding the Duck

My friend, remember something.

DuckDB is not powerful because it has a huge cluster of servers standing behind it.

Its strength comes from a different engineering decision:

**Bring a powerful analytical database engine close to the application and the data.**

That simple idea changes how we approach data processing.

You can open a dataset, write SQL, join files, calculate statistics, prepare machine-learning data, and build analytical pipelines without first creating a large database infrastructure.

But wisdom in engineering means knowing when a tool is appropriate.

Use DuckDB where analytical processing shines.

Use a distributed transactional database when your application requires distributed operational storage and concurrency.

And when two tools solve different parts of the same problem, let them work together.

> 🌸 A wise engineer does not ask which tool is the strongest. A wise engineer asks which tool is right for the problem.

## 🏁 Our Learning Sequence

| Stage | Technology | Learning focus |
|---|---|---|
| Previous | TiDB | Distributed SQL and production database engineering |
| Current | DuckDB | Embedded analytical databases and data engineering |
| Next | Milvus | Vector databases and similarity search |

**DuckDB Technology README: complete.** 🦆❤️

Next, we will begin **DuckDB Module 01 — Foundations & Architecture**, where we will go much deeper into the internal engine, execution pipeline, storage structures, transactions, concurrency, and the exact mechanics behind the concepts introduced here.

No concept will be left as a mysterious heading.
