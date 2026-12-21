# ☁️ GOOGLE BIGQUERY
## Complete Technology Study
### Tier C · Technology 08/12

> 🧑‍🏫 **Today's mission:** Understand Google BigQuery from absolute beginner level to practical data-engineering knowledge.
>
> Imagine we're building the data infrastructure of a company together. I'll explain everything as if we're sitting beside each other, experimenting with a real database.
>
> Technical words? We'll decode them.
>
> Complicated architecture? We'll draw it.
>
> SQL? We'll execute it.
>
> Industry problems? We'll solve them.
>
> And yes, we'll have a little fun while doing it. 😭❤️

---

# 🗺️ 0. Complete Learning Map

| # | Topic | What you'll understand |
|---|---|---|
| 01 | Introduction | What BigQuery is and why it exists |
| 02 | Data fundamentals | OLTP, OLAP, databases, warehouses, lakes, lakehouses |
| 03 | Cloud fundamentals | Google Cloud, projects, billing, regions |
| 04 | BigQuery architecture | Storage, compute, serverless execution |
| 05 | Distributed processing | Slots, workers, parallelism, query stages |
| 06 | Resource organization | Organizations, projects, datasets, tables |
| 07 | GoogleSQL | SQL syntax and query fundamentals |
| 08 | Data types | Numeric, string, temporal, JSON, arrays, structs |
| 09 | Tables and views | Standard, temporary, external, materialized, snapshots |
| 10 | Storage optimization | Columnar storage, partitioning, clustering |
| 11 | Query execution | Jobs, query plans, caching, execution stages |
| 12 | Data ingestion | Batch loading, Cloud Storage, load jobs |
| 13 | Streaming ingestion | Storage Write API and real-time data |
| 14 | Data transformation | ETL, ELT, Dataform, SQL transformations |
| 15 | Advanced SQL | CTEs, window functions, arrays, nested data |
| 16 | Automation | Scheduled queries, procedures, scripting |
| 17 | Change Data Capture | Datastream, incremental processing |
| 18 | Data recovery | Time travel, snapshots, clones |
| 19 | External data | External tables, BigLake, Iceberg |
| 20 | Security | IAM, roles, row-level and column-level security |
| 21 | BigQuery ML | Machine learning using SQL |
| 22 | AI and vector search | Embeddings, semantic search, RAG |
| 23 | Geospatial analytics | Geography, coordinates, spatial queries |
| 24 | Cost management | On-demand pricing, slots, reservations |
| 25 | Performance engineering | Query optimization and troubleshooting |
| 26 | Reliability | Replication, availability, disaster recovery |
| 27 | Integrations | Python, APIs, BI, Kafka, applications |
| 28 | Industry architecture | Designing an enterprise data platform |
| 29 | Practical laboratory | Build an e-commerce analytics system |
| 30 | Comparisons | BigQuery vs Snowflake vs Redshift vs Databricks |
| 31 | Interview preparation | Technical questions and answers |
| 32 | Engineering challenges | Practical exercises |
| 33 | Glossary | Important technical vocabulary |
| 34 | Completion checklist | Verify your understanding |

Let's begin! 🚀

---

# 1. 🧠 What Is Google BigQuery?

**Google BigQuery is a fully managed, serverless data analytics platform provided by Google Cloud.**

It allows organizations to:

- Store large amounts of data.
- Execute analytical SQL queries.
- Process massive datasets.
- Build data pipelines.
- Perform machine learning.
- Analyze geographical information.
- Build AI-powered applications.
- Share data with other organizations.

Its main strength is large-scale analytical processing without requiring users to manage traditional database servers.

### 1.1 First, understand the problem

Imagine you're running an online shopping company.

Your company generates thousands or millions of records every day.

```text
              ONLINE SHOPPING COMPANY
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
   CUSTOMERS           ORDERS           PAYMENTS
       |                 |                 |
       v                 v                 v
  Customer Data      Order Data       Payment Data
       |                 |                 |
       +-----------------+-----------------+
                         |
                         v
                  BUSINESS ANALYTICS
```

Management wants answers:

- How much revenue did we generate this year?
- Which city has the most customers?
- Which products are selling poorly?
- Which customers haven't purchased anything recently?
- What is the average order value?
- Which marketing campaign generates the most revenue?

These questions may require processing millions of records across multiple systems.

A traditional application database is not always the ideal environment for these analytical workloads.

BigQuery is designed to handle this type of large-scale analysis.

### 1.2 A simple example

Suppose your company has a table containing 500 million sales records.

You want to calculate total revenue by city.

```sql
SELECT
    city,
    SUM(revenue) AS total_revenue
FROM sales
GROUP BY city;
```

Instead of manually managing a large cluster of database servers, you submit the query to BigQuery.

BigQuery manages the underlying execution infrastructure.

### 1.3 Is BigQuery just a database?

Not exactly.

It provides database and SQL functionality, but its capabilities extend much further.

Think of it as a complete analytical data platform.

It supports:

- Data warehousing.
- Data ingestion.
- SQL transformations.
- Machine learning.
- AI workloads.
- Data governance.
- Data sharing.
- Geospatial analytics.

### 1.4 Who uses it?

Typical users include:

| Role | How they use BigQuery |
|---|---|
| Data Analyst | Business reports and SQL analysis |
| Data Engineer | Data ingestion and transformation |
| Data Scientist | Statistical analysis and ML |
| Backend Developer | Application analytics and data APIs |
| Database Administrator | Security, governance, and resource management |
| Business Analyst | Dashboards and decision-making |

**Remember:** BigQuery is primarily an analytical platform, not a direct replacement for every transactional database.

---

# 2. 🏗️ Data Fundamentals — Understand Why BigQuery Exists

Before learning BigQuery's internal architecture, understand the different ways businesses manage data.

## 2.1 What is a database?

A database is an organized collection of information.

Example:

| Student ID | Name | Department |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | IT |
| 103 | Sneha | ECE |

A database helps applications store, retrieve, modify, and manage information.

Examples:

- PostgreSQL.
- MySQL.
- Oracle Database.
- Microsoft SQL Server.

## 2.2 What is a data warehouse?

A data warehouse is a system designed to collect and analyze information from different sources.

Imagine a company has:

- A customer database.
- A payment database.
- An inventory database.
- A website analytics system.

A warehouse brings relevant information together.

```text
CUSTOMER DATABASE
       |
       v
PAYMENT DATABASE
       |
       v
INVENTORY DATABASE
       |
       v
WEBSITE ANALYTICS
       |
       v
  DATA WAREHOUSE
       |
       v
 BUSINESS REPORTS
```

The purpose is to answer business questions using combined historical information.

## 2.3 OLTP — Online Transaction Processing

OLTP systems handle everyday business transactions.

Examples:

- Creating an account.
- Placing an order.
- Making a payment.
- Updating a customer's address.
- Transferring money.

These operations generally involve small, targeted reads and writes.

Imagine a payment application:

```sql
UPDATE ACCOUNTS
SET BALANCE = BALANCE - 1000
WHERE ACCOUNT_ID = 101;
```

This is an operational transaction.

## 2.4 OLAP — Online Analytical Processing

OLAP systems analyze large quantities of information.

Examples:

- Calculate annual revenue.
- Identify customer trends.
- Analyze product performance.
- Compare sales between regions.
- Forecast future demand.

Example:

```sql
SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    SUM(total_amount) AS revenue
FROM orders
GROUP BY sales_year;
```

This query analyzes many orders to calculate yearly revenue.

### OLTP vs OLAP

| Feature | OLTP | OLAP |
|---|---|---|
| Purpose | Daily operations | Analytical processing |
| Common operations | INSERT, UPDATE, DELETE | SELECT, JOIN, GROUP BY |
| Typical data access | Small and targeted | Large and analytical |
| Main users | Applications and customers | Analysts and decision-makers |
| Example | Payment processing | Revenue analysis |

## 2.5 What is a data lake?

A data lake stores large amounts of information in various formats.

Examples:

- CSV.
- JSON.
- Parquet.
- Images.
- Audio.
- Video.
- Application logs.
- Sensor events.

Unlike a conventional relational table, incoming lake data does not always need a fixed schema before storage.

```text
                  DATA LAKE
                      |
        +-------------+-------------+
        |             |             |
        v             v             v
       CSV           JSON         IMAGES
        |             |             |
        v             v             v
       LOGS          EVENTS        FILES
```

## 2.6 What is a data lakehouse?

A lakehouse combines ideas from data lakes and data warehouses.

It aims to provide:

- Flexible data storage.
- Analytical query capabilities.
- Metadata management.
- Data governance.
- Support for open data formats.

Apache Iceberg is an example of an open table format used in lakehouse architectures.

BigQuery supports working with Apache Iceberg through its BigLake capabilities.

### Quick revision

| Concept | Main purpose |
|---|---|
| Database | Manage application information |
| Data warehouse | Analyze organized business information |
| Data lake | Store diverse data formats |
| Data lakehouse | Combine flexible storage with analytical capabilities |

---

# 3. ☁️ Google Cloud Fundamentals

BigQuery operates within Google Cloud.

Let's understand the environment in which it lives.

## 3.1 What is Google Cloud?

Google Cloud is Google's cloud computing platform.

It provides services such as:

- Virtual machines.
- Storage.
- Databases.
- Networking.
- Data analytics.
- Machine learning.
- AI services.
- Application hosting.

Examples:

| Service | Purpose |
|---|---|
| Compute Engine | Virtual machines |
| Cloud Storage | Object storage |
| BigQuery | Data analytics |
| Cloud SQL | Managed relational databases |
| Pub/Sub | Messaging and event ingestion |
| Dataflow | Stream and batch data processing |
| Vertex AI | AI and machine learning |

## 3.2 What is a Google Cloud project?

A project is a logical container for cloud resources.

Think of a project as a workspace for an application or business environment.

Example:

```text
GOOGLE CLOUD
      |
      +---- PROJECT: RETAIL-PRODUCTION
      |
      +---- PROJECT: RETAIL-DEVELOPMENT
      |
      +---- PROJECT: RETAIL-TESTING
```

Projects help organize:

- Resources.
- Billing.
- Permissions.
- APIs.
- Monitoring.

BigQuery resources are associated with Google Cloud projects.

## 3.3 What is billing?

Cloud resources consume money.

Google Cloud uses billing accounts to manage charges.

A project can be linked to a billing account.

This is important because BigQuery queries and storage may generate charges.

**Important:** The project that owns the queried dataset and the project that pays for query execution do not always have to be the same project.

This distinction becomes important in cross-project analytics.

## 3.4 What is a region?

A region is a geographical location where cloud resources are hosted.

Examples include:

- `us-central1`
- `asia-south1`
- `europe-west1`

A region is different from a zone.

A region contains multiple zones.

### Why does region matter?

Data location affects:

- Data residency.
- Latency.
- Regulatory requirements.
- Availability.
- Cross-region processing.
- Cost and transfer considerations.

BigQuery datasets have a location.

A query involving multiple datasets generally needs compatible locations.

For example, a query cannot freely join arbitrary tables located in unrelated regions.

### Engineering lesson

Choose dataset locations carefully before building production pipelines.

Moving large datasets between regions later can be operationally complicated and may incur charges.

---

# 4. 🏛️ BigQuery Architecture

Now we reach the most important section.

BigQuery uses a serverless architecture with two major technical layers:

1. Storage.
2. Compute.

Supporting services coordinate and manage the platform.

## 4.1 Architecture diagram

```text
                  USERS
                    |
       +------------+------------+
       |            |            |
       v            v            v
     SQL         PYTHON        BI TOOLS
       |            |            |
       +------------+------------+
                    |
                    v
             BIGQUERY SERVICES
                    |
        +-----------+-----------+
        |                       |
        v                       v
   COMPUTE LAYER           STORAGE LAYER
        |                       |
        v                       v
    QUERY ENGINE           COLUMNAR DATA
        |                       |
        v                       v
   EXECUTION WORKERS       TABLE STORAGE
        |                       |
        +-----------+-----------+
                    |
                    v
               QUERY RESULTS
```

This is a conceptual architecture, not a literal deployment diagram.

## 4.2 Storage layer

The storage layer is responsible for storing data.

It handles:

- Table storage.
- Columnar organization.
- Compression.
- Data management.
- Metadata.
- Storage reliability.

You don't manually manage the physical database storage infrastructure.

## 4.3 Compute layer

The compute layer performs analytical work.

It handles:

- SQL execution.
- Filtering.
- Aggregation.
- Joins.
- Sorting.
- Machine learning operations.
- Distributed processing.

BigQuery automatically manages the compute infrastructure used for queries.

## 4.4 Cloud services and control functions

Supporting services coordinate operations such as:

- Authentication.
- Authorization.
- Metadata management.
- Query planning.
- Job management.
- Resource coordination.

These services help make BigQuery a managed platform.

## 4.5 Why separate storage and compute?

Imagine a company has 100 TB of stored information.

One team performs sales analytics.

Another team performs financial analysis.

A third team runs machine learning workloads.

If all these activities were forced to share one fixed database server, they could compete for resources.

Separating storage and compute allows the platform to manage analytical processing independently of persistent storage.

### Important advantage

You can store data without maintaining a permanently running, manually configured database server.

And the platform can allocate compute resources when analytical jobs execute.

## 4.6 Is BigQuery completely serverless?

From the user's infrastructure-management perspective, BigQuery is serverless.

You don't create and maintain database virtual machines for ordinary BigQuery query execution.

However, computation still happens on physical infrastructure.

Serverless means the provider manages the infrastructure allocation and operational complexity.

It does not mean unlimited free computation. 😂

---

# 5. ⚡ Distributed Processing — Slots, Workers, and Parallelism

This section explains how BigQuery handles large analytical queries.

## 5.1 What is distributed processing?

Distributed processing means dividing a large job into smaller tasks and executing those tasks across multiple computing resources.

Imagine you have to check 100 million sales records.

One computer might take considerable time.

Instead, the system can distribute work across multiple workers.

```text
          100 MILLION RECORDS
                   |
                   v
              QUERY ENGINE
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
    WORKER A    WORKER B    WORKER C
       |           |           |
     30M ROWS   30M ROWS   40M ROWS
       |           |           |
       +-----------+-----------+
                   |
                   v
             COMBINE RESULTS
                   |
                   v
              FINAL RESULT
```

This is a simplified example.

## 5.2 What is MPP?

MPP means **Massively Parallel Processing**.

It is an architecture in which large computational workloads are divided among multiple processing resources.

BigQuery uses distributed parallel execution to process analytical queries.

## 5.3 What is a slot?

A BigQuery slot is a virtual compute unit used to execute queries and other supported processing jobs.

Think of a slot as a unit of processing capacity.

It is not literally a CPU core.

A query may use multiple slots depending on:

- Query complexity.
- Amount of data processed.
- Available compute capacity.
- Execution requirements.

### Example

Suppose a query needs to process a large table.

BigQuery may use multiple slots to perform work in parallel.

```text
QUERY
  |
  +---- SLOT 1
  |
  +---- SLOT 2
  |
  +---- SLOT 3
  |
  +---- SLOT 4
  |
  v
COMBINED RESULT
```

You generally do not manually assign individual slots to ordinary queries.

BigQuery manages slot allocation according to the selected pricing and capacity model.

## 5.4 What is a query job?

A job is a unit of work executed by BigQuery.

Examples include:

- Query jobs.
- Load jobs.
- Extract jobs.
- Copy jobs.

When you submit a large query, BigQuery typically creates a query job.

A job has information such as:

- Job ID.
- State.
- Start time.
- Completion time.
- Destination.
- Statistics.
- Errors.

### Job states

Common job states include:

- PENDING.
- RUNNING.
- DONE.

A job marked DONE may have succeeded or failed. You must inspect its error information.

## 5.5 What is a shuffle?

A shuffle is the redistribution of intermediate data between processing workers.

Imagine you want to group sales by city.

Different workers may process different portions of the original table.

To calculate the final city-wise totals, information for the same city may need to be brought together.

```text
WORKER A       WORKER B       WORKER C
   |              |              |
   +--------------+--------------+
                  |
                  v
               SHUFFLE
                  |
          +-------+-------+
          |               |
          v               v
       CITY A           CITY B
          |               |
          v               v
       TOTAL            TOTAL
```

Shuffling can be expensive when large amounts of intermediate data must move between workers.

This is why join and aggregation design matters.

## 5.6 Why distributed processing matters

It allows BigQuery to analyze datasets much larger than a typical developer laptop could process efficiently.

But remember:

More parallel processing does not automatically make every query efficient.

A poorly designed query can still waste substantial resources.

---

# 6. 🗂️ Organizing BigQuery Resources

BigQuery has a hierarchy of resources.

Understanding it is essential.

```text
GOOGLE CLOUD ORGANIZATION
          |
          v
       PROJECT
          |
          v
       DATASET
          |
      +---+---+
      |       |
      v       v
    TABLE    VIEW
      |
      v
    DATA
```

## 6.1 Organization

An organization represents a top-level administrative entity in Google Cloud.

It helps manage projects, users, and organizational policies.

An organization is not mandatory for every individual Google Cloud user.

## 6.2 Project

A project is the main resource container.

Example:

```text
retail-analytics-prod
```

It helps manage:

- Billing.
- APIs.
- IAM permissions.
- Cloud resources.
- Monitoring.

## 6.3 Dataset

A dataset is a container for BigQuery tables, views, routines, and related resources.

Example:

```text
PROJECT: retail-analytics-prod

DATASET: sales
```

The dataset also has a location.

Create a dataset:

```sql
CREATE SCHEMA IF NOT EXISTS
  `retail-analytics-prod.sales`
OPTIONS (
  location = 'US'
);
```

Here:

- `CREATE SCHEMA` creates a dataset.
- The first component is the project ID.
- The second component is the dataset ID.
- `location` specifies its geographical location.

## 6.4 Table

A table stores structured records.

Example:

```sql
CREATE TABLE
  `retail-analytics-prod.sales.customers`
(
  customer_id INT64,
  customer_name STRING,
  city STRING
);
```

## 6.5 Fully qualified table name

BigQuery commonly identifies tables using:

```text
PROJECT_ID.DATASET_ID.TABLE_ID
```

Example:

```text
retail-analytics-prod.sales.customers
```

The backticks allow the complete identifier to be written as one quoted SQL identifier.

## 6.6 Why use multiple datasets?

Imagine a company:

```text
retail-analytics-prod
        |
        +---- raw_data
        |
        +---- cleaned_data
        |
        +---- analytics
        |
        +---- machine_learning
```

This separates responsibilities and makes governance easier.

## 6.7 Development vs production projects

A good engineering practice is to separate environments.

```text
GOOGLE CLOUD
     |
     +---- RETAIL-DEV
     |
     +---- RETAIL-STAGING
     |
     +---- RETAIL-PRODUCTION
```

Why?

Because experimental queries should not accidentally modify production data.

---

# 7. 🧑‍💻 GoogleSQL — BigQuery's Query Language

BigQuery uses **GoogleSQL**, formerly known as Standard SQL.

It is an SQL dialect with extensions for analytical processing.

An SQL dialect is a particular implementation of SQL syntax and behavior.

## 7.1 What is SQL?

SQL means Structured Query Language.

It is used to communicate with relational data systems.

Common SQL operations include:

- SELECT.
- INSERT.
- UPDATE.
- DELETE.
- CREATE.
- ALTER.
- DROP.

## 7.2 GoogleSQL vs Legacy SQL

BigQuery historically supported a legacy SQL dialect.

Modern development should generally use GoogleSQL.

GoogleSQL supports modern features such as:

- Standard SQL syntax.
- Arrays.
- Structs.
- Window functions.
- Scripting.
- Advanced analytical functions.
- JSON operations.

When writing queries in the BigQuery console, use GoogleSQL.

## 7.3 SELECT

Retrieves information.

```sql
SELECT *
FROM `retail-analytics-prod.sales.customers`;
```

`*` means all columns.

## 7.4 Selecting specific columns

```sql
SELECT
  customer_id,
  customer_name
FROM `retail-analytics-prod.sales.customers`;
```

Selecting only required columns is usually better than selecting everything.

Why?

Because unnecessary columns can increase the amount of data processed.

## 7.5 WHERE

Filters records.

```sql
SELECT *
FROM `retail-analytics-prod.sales.customers`
WHERE city = 'Varanasi';
```

Only matching rows are returned.

## 7.6 ORDER BY

Sorts the result.

```sql
SELECT *
FROM `retail-analytics-prod.sales.customers`
ORDER BY customer_id DESC;
```

- ASC = ascending.
- DESC = descending.

## 7.7 LIMIT

Limits the number of returned rows.

```sql
SELECT *
FROM `retail-analytics-prod.sales.customers`
LIMIT 10;
```

Important: LIMIT restricts output rows; it does not necessarily prevent the query from scanning all relevant source data.

## 7.8 DISTINCT

Removes duplicate result values.

```sql
SELECT DISTINCT city
FROM `retail-analytics-prod.sales.customers`;
```

## 7.9 Aggregate functions

Aggregate functions calculate summaries across rows.

| Function | Meaning |
|---|---|
| COUNT | Counts values or rows |
| SUM | Calculates total |
| AVG | Calculates average |
| MIN | Finds minimum |
| MAX | Finds maximum |

Examples:

```sql
SELECT COUNT(*)
FROM `retail-analytics-prod.sales.customers`;
```

```sql
SELECT AVG(total_amount)
FROM `retail-analytics-prod.sales.orders`;
```

## 7.10 GROUP BY

Groups records according to one or more columns.

```sql
SELECT
  city,
  COUNT(*) AS customer_count
FROM `retail-analytics-prod.sales.customers`
GROUP BY city;
```

Imagine the source data:

| Customer | City |
|---|---|
| Aman | Varanasi |
| Rahul | Lucknow |
| Sneha | Varanasi |
| Priya | Delhi |

The result:

| City | Customer count |
|---|---:|
| Varanasi | 2 |
| Lucknow | 1 |
| Delhi | 1 |

## 7.11 HAVING

HAVING filters grouped results.

```sql
SELECT
  city,
  COUNT(*) AS customer_count
FROM `retail-analytics-prod.sales.customers`
GROUP BY city
HAVING COUNT(*) > 1;
```

Difference:

- WHERE filters individual rows before grouping.
- HAVING filters groups after aggregation.

## 7.12 JOIN

A JOIN combines related information from multiple tables.

Suppose:

CUSTOMERS:

| customer_id | name |
|---:|---|
| 101 | Aman |
| 102 | Rahul |

ORDERS:

| order_id | customer_id | amount |
|---:|---:|---:|
| 5001 | 101 | 2500 |
| 5002 | 102 | 4000 |

Query:

```sql
SELECT
  C.name,
  O.order_id,
  O.amount
FROM `retail-analytics-prod.sales.customers` C
JOIN `retail-analytics-prod.sales.orders` O
  ON C.customer_id = O.customer_id;
```

The result combines customer and order information.

## 7.13 JOIN types

| JOIN | Meaning |
|---|---|
| INNER JOIN | Only matching records |
| LEFT JOIN | All left records and matching right records |
| RIGHT JOIN | All right records and matching left records |
| FULL OUTER JOIN | Matching and non-matching records from both sides |
| CROSS JOIN | Combinations of records |

### A very important mistake

Suppose a customer has three orders and four payments.

Joining both collections directly by customer ID may create twelve combinations.

This is called a join explosion or many-to-many multiplication effect.

Always understand the relationship between tables before joining them.

---

# 8. 🔢 BigQuery Data Types

A data type defines what kind of value a column can store.

BigQuery supports multiple categories.

## 8.1 Integer types

`INT64` stores signed 64-bit integer values.

Example:

```sql
customer_id INT64
```

Values:

```text
101
102
103
```

## 8.2 Floating-point type

`FLOAT64` stores approximate floating-point values.

Example:

```sql
temperature FLOAT64
```

Floating-point values may have precision limitations.

For financial amounts, prefer exact decimal types.

## 8.3 Exact numeric types

`NUMERIC` and `BIGNUMERIC` represent exact decimal values within their supported precision and scale.

Example:

```sql
price NUMERIC
```

Why is this important?

Suppose a payment is ₹150.75.

Financial calculations should avoid unnecessary floating-point approximation.

## 8.4 STRING

Stores text.

```sql
customer_name STRING
```

Example:

```text
"Aman Singh"
```

## 8.5 BOOL

Stores Boolean values:

```text
TRUE
FALSE
NULL
```

NULL means unknown or missing, not automatically FALSE.

## 8.6 BYTES

Stores binary information.

Binary information represents raw bytes rather than ordinary human-readable text.

## 8.7 DATE

Stores a calendar date independent of a time zone.

Example:

```text
2026-12-21
```

## 8.8 TIME

Stores a time of day without a date or time zone.

## 8.9 DATETIME

Stores a date and time independent of a time zone.

Example:

```text
2026-12-21 14:30:00
```

## 8.10 TIMESTAMP

Represents an absolute point in time.

BigQuery handles TIMESTAMP values using UTC-based semantics.

When displaying or converting timestamps, time-zone rules matter.

### DATE vs DATETIME vs TIMESTAMP

| Type | Meaning |
|---|---|
| DATE | Calendar date |
| TIME | Time of day |
| DATETIME | Date and time without time-zone semantics |
| TIMESTAMP | Absolute point in time |

## 8.11 GEOGRAPHY

Stores geographical information.

Examples:

- Points.
- Lines.
- Polygons.
- Geographic collections.

We'll explore this in the geospatial section.

## 8.12 JSON

BigQuery supports a native JSON data type.

It stores semi-structured JSON values.

Example:

```sql
CREATE TABLE events (
  event_id INT64,
  event_data JSON
);
```

## 8.13 ARRAY

An ARRAY is an ordered collection of elements of the same data type.

Example:

```sql
SELECT [10, 20, 30] AS numbers;
```

Result:

```text
[10, 20, 30]
```

## 8.14 STRUCT

A STRUCT is a grouped collection of named fields that can have different data types.

Example:

```sql
SELECT
  STRUCT(
    'Aman' AS name,
    20 AS age,
    'Varanasi' AS city
  ) AS student;
```

A STRUCT is similar to a small record or object.

### Why ARRAY and STRUCT matter

Real-world information is often nested.

Example:

```json
{
  "customer_id": 101,
  "name": "Aman",
  "address": {
    "city": "Varanasi",
    "state": "Uttar Pradesh"
  },
  "skills": [
    "C++",
    "Python",
    "SQL"
  ]
}
```

Arrays and structs allow BigQuery to represent nested information without forcing every nested value into a separate flat table.

---

# 9. 📋 Tables, Views, and Other Storage Objects

Let's understand the major types of BigQuery objects.

## 9.1 Standard table

A standard table stores structured data in BigQuery-managed storage.

Example:

```sql
CREATE TABLE
  `retail-analytics-prod.sales.products`
(
  product_id INT64,
  product_name STRING,
  price NUMERIC
);
```

Use standard tables for durable analytical datasets.

## 9.2 Temporary table

A temporary table exists only during the lifetime of the script or session context in which it is created.

Example:

```sql
CREATE TEMP TABLE temp_sales AS
SELECT *
FROM `retail-analytics-prod.sales.orders`;
```

Useful for:

- Intermediate calculations.
- Multi-step scripts.
- Temporary processing.

## 9.3 External table

An external table references data stored outside BigQuery's managed table storage.

Possible sources include supported:

- Cloud Storage files.
- Bigtable data.
- Google Drive data.
- Other supported external sources.

Example:

```sql
CREATE EXTERNAL TABLE
  `retail-analytics-prod.sales.external_orders`
OPTIONS (
  format = 'PARQUET',
  uris = [
    'gs://retail-data/orders/*.parquet'
  ]
);
```

This is a simplified example. Actual configuration depends on the source format, location, and access permissions.

### Why use external tables?

You may want to query files without first loading them into BigQuery-managed storage.

However, external-table performance and supported features can differ from native BigQuery tables.

## 9.4 View

A logical view is a saved SQL query.

Example:

```sql
CREATE VIEW
  `retail-analytics-prod.sales.high_value_orders`
AS
SELECT *
FROM `retail-analytics-prod.sales.orders`
WHERE total_amount > 10000;
```

Query the view:

```sql
SELECT *
FROM `retail-analytics-prod.sales.high_value_orders`;
```

A logical view generally stores the query definition, not a separately maintained copy of all result rows.

## 9.5 Materialized view

A materialized view stores precomputed query results in BigQuery storage.

Example:

```sql
CREATE MATERIALIZED VIEW
  `retail-analytics-prod.sales.daily_revenue`
AS
SELECT
  order_date,
  SUM(total_amount) AS revenue
FROM `retail-analytics-prod.sales.orders`
GROUP BY order_date;
```

It can accelerate suitable repeated analytical queries.

BigQuery has restrictions on supported materialized-view definitions and refresh behavior.

Don't assume every SQL query can be converted directly into a materialized view.

## 9.6 Table clone

A clone creates a writable copy of a table at a particular point in time.

Example:

```sql
CREATE TABLE
  `retail-analytics-prod.sales.orders_dev`
CLONE
  `retail-analytics-prod.sales.orders`;
```

BigQuery can initially share underlying storage between the base table and clone.

Only changed data needs additional storage as modifications occur.

This is a lightweight cloning approach.

## 9.7 Table snapshot

A table snapshot preserves a table's contents at a particular point in time.

Example:

```sql
CREATE SNAPSHOT TABLE
  `retail-analytics-prod.sales.orders_backup`
CLONE
  `retail-analytics-prod.sales.orders`;
```

A snapshot is read-only.

It is useful for:

- Historical preservation.
- Recovery.
- Auditing.
- Migration checkpoints.

## 9.8 Table type comparison

| Object | Stores independent result data? | Writable? | Typical purpose |
|---|---|---|---|
| Standard table | Yes | Yes | Main data storage |
| Temporary table | Yes | Yes | Intermediate work |
| External table | References external data | Generally not like a native table | Query external data |
| Logical view | No separate result copy | No direct row editing | Reusable query |
| Materialized view | Stores precomputed results | Managed by system | Query acceleration |
| Clone | Initially shares storage | Yes | Development and testing |
| Snapshot | Preserves historical contents | No | Recovery and preservation |

---

# 10. 🧱 Storage Optimization — Partitioning and Clustering

Now we enter one of the most important BigQuery performance topics.

Imagine a table containing one billion sales records.

You only need records from December 2026.

Should BigQuery scan every record?

Ideally, no.

Partitioning and clustering help reduce unnecessary scanning.

## 10.1 What is partitioning?

Partitioning divides a table into logical segments called partitions.

A partitioned table can be organized using:

- A DATE column.
- A TIMESTAMP column.
- A DATETIME column.
- Ingestion time.
- Integer ranges.

Example:

```text
SALES TABLE
     |
     +---- JANUARY PARTITION
     |
     +---- FEBRUARY PARTITION
     |
     +---- MARCH PARTITION
     |
     +---- APRIL PARTITION
```

## 10.2 Why partition?

Suppose you want:

```sql
SELECT *
FROM sales
WHERE order_date >= '2026-12-01'
  AND order_date < '2027-01-01';
```

If the table is partitioned by order_date, BigQuery can skip irrelevant partitions.

This is called partition pruning.

## 10.3 Creating a partitioned table

```sql
CREATE TABLE
  `retail-analytics-prod.sales.orders_partitioned`
(
  order_id INT64,
  customer_id INT64,
  order_date DATE,
  total_amount NUMERIC
)
PARTITION BY order_date;
```

This creates a table partitioned by the order_date column.

## 10.4 Ingestion-time partitioning

Sometimes source data does not have a reliable business date.

BigQuery supports ingestion-time partitioning.

It organizes records according to when they are ingested.

Example:

```sql
CREATE TABLE
  `retail-analytics-prod.sales.raw_events`
(
  event_id STRING,
  event_type STRING
)
PARTITION BY _PARTITIONDATE;
```

Here `_PARTITIONDATE` is a pseudocolumn associated with ingestion-time partitioning.

## 10.5 Integer-range partitioning

Partitioning can also use an integer range.

Example:

```sql
CREATE TABLE
  `retail-analytics-prod.sales.customer_segments`
(
  customer_id INT64,
  customer_name STRING
)
PARTITION BY
  RANGE_BUCKET(
    customer_id,
    GENERATE_ARRAY(0, 100000, 10000)
  );
```

This creates integer-range partitions.

## 10.6 Partition pruning

Imagine the table contains:

```text
PARTITION 1: JANUARY
PARTITION 2: FEBRUARY
PARTITION 3: MARCH
PARTITION 4: APRIL
```

Your query requests March.

```text
QUERY: MARCH DATA
        |
        v
CHECK PARTITIONS
        |
  +-----+-----+-----+
  |     |     |     |
  v     v     v     v
 JAN   FEB   MAR   APR
 SKIP  SKIP  SCAN  SKIP
```

The system can skip irrelevant partitions.

This can reduce bytes processed and improve performance.

## 10.7 What is clustering?

Clustering organizes data within a table or its partitions based on selected columns.

For example, a company frequently filters sales using:

- Customer ID.
- Product ID.

A clustered table can organize storage blocks around those columns.

Example:

```sql
CREATE TABLE
  `retail-analytics-prod.sales.orders_clustered`
(
  order_id INT64,
  customer_id INT64,
  product_id INT64,
  order_date DATE,
  total_amount NUMERIC
)
CLUSTER BY customer_id, product_id;
```

BigQuery sorts data into storage blocks based on clustering columns.

The storage blocks are adaptively sized.

## 10.8 What is block pruning?

When a query filters on clustered columns, BigQuery can skip blocks that cannot contain matching records.

This is block pruning.

## 10.9 Partitioning vs clustering

| Partitioning | Clustering |
|---|---|
| Divides table into partitions | Organizes data within storage blocks |
| Often useful for date-based filtering | Useful for selective filtering on chosen columns |
| Prunes entire partitions | Prunes irrelevant blocks |
| Uses partitioning columns | Uses clustering columns |
| Can help control scanned data | Can improve locality and reduce scanning |

## 10.10 Combining both

You can combine partitioning and clustering.

```sql
CREATE TABLE
  `retail-analytics-prod.sales.optimized_orders`
(
  order_id INT64,
  customer_id INT64,
  product_id INT64,
  order_date DATE,
  total_amount NUMERIC
)
PARTITION BY order_date
CLUSTER BY customer_id, product_id;
```

This is useful when queries commonly filter by date and then by customer or product.

## 10.11 Partition expiration

You can configure partitions to expire after a specified period.

This helps manage data retention.

Example:

```sql
ALTER TABLE
  `retail-analytics-prod.sales.orders_partitioned`
SET OPTIONS (
  partition_expiration_days = 365
);
```

Use expiration carefully.

Expired partitions may be deleted, so retention rules must match business and legal requirements.

## 10.12 Why not create hundreds of separate tables?

A common older pattern is table sharding:

```text
SALES_202601
SALES_202602
SALES_202603
```

This creates separate tables for different periods.

BigQuery generally recommends partitioned tables instead of date-sharded tables.

Why?

Because separate tables create additional metadata and management overhead.

**Engineering lesson:** Use partitioning for suitable large analytical tables, not unnecessary manual table splitting.

---

# 11. 🔍 Query Processing — What Happens When You Run SQL?

When you submit a query, BigQuery performs several operations.

Example:

```sql
SELECT
  city,
  SUM(total_amount)
FROM `retail-analytics-prod.sales.orders`
GROUP BY city;
```

Let's follow the journey.

## 11.1 Query submission

You submit SQL using:

- BigQuery Studio.
- BigQuery API.
- Python client library.
- JDBC or ODBC.
- Command-line tools.

## 11.2 Parsing

Parsing checks the SQL syntax.

For example:

```sql
SELECT name FROM customers;
```

The system identifies the SELECT operation, column, and table.

If the SQL syntax is invalid, the query fails.

## 11.3 Semantic analysis

Semantic analysis checks whether the query makes sense.

Questions include:

- Does the table exist?
- Does the column exist?
- Are the data types compatible?
- Does the user have permission?

## 11.4 Query optimization

The query optimizer evaluates possible execution strategies.

It considers:

- Table statistics.
- Partition metadata.
- Clustering information.
- Join operations.
- Data volume.
- Execution costs.

The goal is to produce an efficient execution plan.

## 11.5 Execution graph

BigQuery represents query execution as a distributed graph of stages and steps.

A stage is a logical portion of the query execution.

Example:

```text
SOURCE SCAN
     |
     v
FILTER
     |
     v
JOIN
     |
     v
AGGREGATION
     |
     v
SORT
     |
     v
FINAL RESULT
```

Actual execution may use multiple parallel workers and stages.

## 11.6 Query execution

The compute layer processes the data.

Work can be distributed across multiple slots.

## 11.7 Result delivery

After processing, BigQuery returns the result to the client.

### Complete flow

```text
SQL QUERY
    |
    v
PARSING
    |
    v
SEMANTIC ANALYSIS
    |
    v
QUERY OPTIMIZATION
    |
    v
EXECUTION GRAPH
    |
    v
DISTRIBUTED PROCESSING
    |
    v
RESULT GENERATION
    |
    v
USER / APPLICATION
```

## 11.8 Query cache

BigQuery can reuse eligible cached query results.

This may avoid repeating certain query computations.

However, cached-result reuse depends on eligibility conditions.

For example, changes to source tables or query configuration may prevent reuse.

Do not assume that every repeated query is automatically free.

## 11.9 Query execution details

BigQuery provides execution details through:

- Query history.
- Query execution graph.
- Job statistics.
- INFORMATION_SCHEMA views.
- BigQuery APIs.

These tools help investigate:

- Bytes processed.
- Slot time.
- Execution stages.
- Shuffle activity.
- Expensive operations.
- Errors.

---

# 12. 📦 Data Ingestion — Loading Data Into BigQuery

Data ingestion means bringing information from external sources into a data platform.

Imagine an application generates daily CSV files.

We want those files inside BigQuery.

## 12.1 What is Cloud Storage?

Google Cloud Storage is an object storage service.

It stores objects such as:

- CSV files.
- JSON files.
- Parquet files.
- Images.
- Documents.
- Logs.

A Cloud Storage bucket is a container for objects.

Example:

```text
gs://retail-data-bucket/
       |
       +---- customers.csv
       |
       +---- orders.csv
       |
       +---- products.parquet
```

## 12.2 What is a load job?

A load job imports data from supported sources into a BigQuery table.

BigQuery supports file formats such as:

- CSV.
- JSON.
- Avro.
- Parquet.
- ORC.

## 12.3 Create a destination table

```sql
CREATE TABLE
  `retail-analytics-prod.sales.customers`
(
  customer_id INT64,
  customer_name STRING,
  city STRING,
  age INT64
);
```

## 12.4 Load CSV data

Using the `bq` command-line tool:

```bash
bq load \
  --source_format=CSV \
  --skip_leading_rows=1 \
  retail-analytics-prod:sales.customers \
  gs://retail-data-bucket/customers.csv \
  customer_id:INTEGER,customer_name:STRING,city:STRING,age:INTEGER
```

Let's understand it.

`bq load`

Starts a load operation.

`--source_format=CSV`

Specifies CSV input.

`--skip_leading_rows=1`

Skips the header row.

`retail-analytics-prod:sales.customers`

Identifies the destination.

`gs://...`

Identifies the source file.

The final argument describes the schema.

## 12.5 What is a schema?

A schema describes the structure of a table.

Example:

```text
customer_id      INT64
customer_name    STRING
city             STRING
age              INT64
```

It defines:

- Column names.
- Data types.
- Nullable requirements.
- Nested structures.
- Other column metadata.

## 12.6 What is schema evolution?

Schema evolution means changing a data structure over time.

Example:

Original table:

```text
CUSTOMER_ID
NAME
```

New version:

```text
CUSTOMER_ID
NAME
EMAIL
PHONE
```

Real data pipelines need controlled schema evolution.

A source application may add fields, change data types, or rename columns.

Your ingestion pipeline must handle these changes intentionally.

## 12.7 Loading vs querying external data

Loading copies data into BigQuery-managed storage.

External-table querying accesses data stored outside BigQuery.

| Loading | External table |
|---|---|
| Data stored in BigQuery | Data remains external |
| Native BigQuery storage | External source storage |
| Good for repeated analytical access | Useful for querying without loading |
| Requires ingestion operation | Requires external access configuration |

## 12.8 What is BigQuery Data Transfer Service?

BigQuery Data Transfer Service automates recurring data transfers into BigQuery.

It can support scheduled transfers from supported sources.

Example:

A company wants marketing information transferred every day.

Instead of manually exporting and loading files, it can configure a managed transfer.

It also supports backfills, which means loading historical data to fill gaps.

---

# 13. 🚰 Streaming Ingestion — Storage Write API

Batch loading is useful when data arrives periodically.

But what if events arrive every second?

Example:

```text
USER OPENS APP
      |
      v
USER CLICKS PRODUCT
      |
      v
USER ADDS TO CART
      |
      v
USER MAKES PAYMENT
```

The company wants to analyze events quickly.

This is where streaming ingestion becomes useful.

## 13.1 What is streaming?

Streaming means processing data continuously as events arrive rather than waiting for a large batch.

## 13.2 BigQuery Storage Write API

The Storage Write API provides a way to ingest records into BigQuery using streaming interfaces.

It supports gRPC and REST approaches.

For new streaming workloads, Google recommends evaluating the gRPC API.

## 13.3 Why gRPC?

gRPC is a communication framework that supports efficient service-to-service communication.

It can use compact binary representations and long-lived connections.

The Storage Write API supports stream offsets that can provide exactly-once append behavior when correctly used.

## 13.4 What is exactly-once delivery?

Imagine an application sends the same event twice because a network response was lost.

Without duplicate protection, the database may contain duplicate events.

Exactly-once semantics aim to ensure that the same logical write is not committed multiple times under the defined protocol conditions.

The Storage Write API supports this using stream offsets.

This guarantee depends on the client implementing the required offset and retry behavior correctly.

## 13.5 Storage Write API stream types

Important stream concepts include:

**Default stream**

Provides immediate ingestion behavior and is suitable for many streaming use cases.

**Committed streams**

Writes become visible according to the committed-stream semantics.

**Pending streams**

Writes are buffered and become visible after the streams are finalized and committed.

**Buffered streams**

Support buffered write behavior with visibility and offset semantics defined by the API.

For most beginners, understand the distinction between immediate streaming and pending batch-style commits first.

## 13.6 Streaming architecture

```text
APPLICATION EVENTS
        |
        v
STORAGE WRITE API
        |
        v
BIGQUERY INGESTION
        |
        v
BIGQUERY TABLE
        |
        v
REAL-TIME ANALYTICS
```

## 13.7 Batch vs streaming

| Feature | Batch loading | Streaming ingestion |
|---|---|---|
| Data arrival | Periodic | Continuous |
| Input | Files or batches | Records/events |
| Latency | Depends on schedule | Designed for lower latency |
| Typical use | Daily reports | Application events |
| Main mechanism | Load jobs | Storage Write API |

### Engineering warning

Streaming is not automatically the best choice.

It introduces additional complexity involving:

- Retries.
- Duplicate handling.
- Ordering.
- Schema changes.
- Monitoring.
- Cost.

Choose ingestion architecture based on actual freshness requirements.

---

# 14. 🔄 ETL, ELT, and Data Transformation

Loading data is only the beginning.

Raw information often contains errors and inconsistent formats.

Example:

```text
" aman "
"AMAN"
"Aman"
```

These values may represent the same customer name.

Data transformation standardizes information so it can be analyzed reliably.

## 14.1 ETL

ETL means:

- Extract.
- Transform.
- Load.

```text
SOURCE
   |
   v
EXTRACT
   |
   v
TRANSFORM
   |
   v
LOAD
   |
   v
WAREHOUSE
```

Data is transformed before loading into the destination.

## 14.2 ELT

ELT means:

- Extract.
- Load.
- Transform.

```text
SOURCE
   |
   v
EXTRACT
   |
   v
LOAD
   |
   v
BIGQUERY
   |
   v
TRANSFORM
   |
   v
ANALYTICS
```

Raw information is loaded first.

Transformations happen inside the data platform.

ELT is a common pattern in BigQuery-based architectures.

## 14.3 Bronze, Silver, and Gold

These are common data-engineering layer names.

### Bronze layer

Contains raw or minimally processed information.

Example:

```text
RAW_CUSTOMERS
RAW_ORDERS
RAW_PAYMENTS
```

### Silver layer

Contains cleaned and standardized information.

Example:

```text
CLEAN_CUSTOMERS
VALIDATED_ORDERS
STANDARDIZED_PAYMENTS
```

### Gold layer

Contains business-ready analytical data.

Example:

```text
DAILY_REVENUE
CUSTOMER_LIFETIME_VALUE
PRODUCT_PERFORMANCE
```

Visual:

```text
          🥉 BRONZE
           RAW DATA
               |
               v
          🥈 SILVER
        CLEANED DATA
               |
               v
           🥇 GOLD
       BUSINESS ANALYTICS
```

These are architectural conventions, not mandatory BigQuery object types.

## 14.4 Example transformation

```sql
CREATE OR REPLACE TABLE
  `retail-analytics-prod.cleaned.customers`
AS
SELECT
  customer_id,
  UPPER(TRIM(customer_name)) AS customer_name,
  UPPER(TRIM(city)) AS city
FROM
  `retail-analytics-prod.raw.customers`;
```

### What does TRIM do?

Removes leading and trailing spaces.

### What does UPPER do?

Converts text to uppercase.

### What does CTAS mean?

CTAS stands for Create Table As Select.

It creates a table from the result of a query.

## 14.5 What is Dataform?

Dataform is a Google Cloud service for developing, testing, documenting, and managing SQL-based data transformations in BigQuery.

It helps engineers organize transformations into dependency-aware workflows.

### What is a dependency?

A dependency means one transformation needs another transformation to finish first.

Example:

```text
RAW_ORDERS
     |
     v
CLEAN_ORDERS
     |
     v
DAILY_REVENUE
     |
     v
MONTHLY_REPORT
```

Dataform helps manage these dependencies.

### Why use Dataform?

- Reusable SQL models.
- Version-controlled transformations.
- Dependency management.
- Data assertions.
- Documentation.
- Scheduled execution workflows.

---

# 15. 🧠 Advanced SQL — CTEs, Window Functions, and Nested Data

Now we're moving beyond basic SELECT statements.

These concepts are essential for data-engineering work.

## 15.1 What is a CTE?

CTE means Common Table Expression.

It is a temporary named result defined using the WITH clause.

Example:

```sql
WITH high_value_orders AS (
  SELECT *
  FROM `retail-analytics-prod.sales.orders`
  WHERE total_amount > 10000
)

SELECT *
FROM high_value_orders;
```

Why use it?

It makes complicated SQL easier to read and organize.

Think of a CTE as a named intermediate query result.

## 15.2 Multiple CTEs

```sql
WITH customer_orders AS (
  SELECT
    customer_id,
    COUNT(*) AS order_count
  FROM `retail-analytics-prod.sales.orders`
  GROUP BY customer_id
),

high_value_customers AS (
  SELECT *
  FROM customer_orders
  WHERE order_count >= 5
)

SELECT *
FROM high_value_customers;
```

The second CTE uses the first CTE.

## 15.3 Window functions

A window function calculates a value across related rows without collapsing them into one row per group.

Example:

```sql
SELECT
  customer_id,
  order_id,
  total_amount,
  SUM(total_amount) OVER (
    PARTITION BY customer_id
  ) AS customer_total
FROM `retail-analytics-prod.sales.orders`;
```

### What is PARTITION BY here?

It divides rows into logical groups for the window calculation.

It does not create physical table partitions.

That distinction is important.

## 15.4 ROW_NUMBER

Assigns sequential numbers to rows within a window.

```sql
SELECT
  customer_id,
  order_id,
  ROW_NUMBER() OVER (
    PARTITION BY customer_id
    ORDER BY order_date DESC
  ) AS row_num
FROM `retail-analytics-prod.sales.orders`;
```

Useful for finding the latest order per customer.

## 15.5 RANK and DENSE_RANK

Both rank rows.

The difference appears when values are tied.

Example:

| Score | RANK | DENSE_RANK |
|---:|---:|---:|
| 100 | 1 | 1 |
| 90 | 2 | 2 |
| 90 | 2 | 2 |
| 80 | 4 | 3 |

RANK leaves gaps after ties.

DENSE_RANK does not.

## 15.6 LAG and LEAD

LAG retrieves a value from a preceding row.

LEAD retrieves a value from a following row.

Example:

```sql
SELECT
  order_date,
  total_amount,
  LAG(total_amount) OVER (
    ORDER BY order_date
  ) AS previous_amount
FROM `retail-analytics-prod.sales.orders`;
```

Useful for comparing current and previous values.

## 15.7 Arrays and UNNEST

Remember ARRAY?

Suppose we have:

```text
ORDER_ID = 5001
ITEMS = [Laptop, Mouse, Keyboard]
```

Sometimes we want each array element as an individual row.

BigQuery provides `UNNEST`.

Example:

```sql
SELECT
  order_id,
  item
FROM
  `retail-analytics-prod.sales.orders`,
  UNNEST(items) AS item;
```

### What happened?

The array was expanded into individual rows.

```text
ONE ORDER
   |
   v
[ITEM 1, ITEM 2, ITEM 3]
   |
   v
THREE RESULT ROWS
```

## 15.8 Nested STRUCT values

Example:

```sql
SELECT
  customer.address.city
FROM `retail-analytics-prod.sales.customers`;
```

This accesses the city field inside a nested STRUCT.

## 15.9 MERGE

MERGE performs conditional INSERT, UPDATE, or DELETE operations based on matching conditions.

It is extremely useful for incremental data pipelines.

Example:

```sql
MERGE
  `retail-analytics-prod.cleaned.customers` T
USING
  `retail-analytics-prod.raw.customer_updates` S
ON T.customer_id = S.customer_id

WHEN MATCHED THEN
  UPDATE SET
    customer_name = S.customer_name,
    city = S.city

WHEN NOT MATCHED THEN
  INSERT (
    customer_id,
    customer_name,
    city
  )
  VALUES (
    S.customer_id,
    S.customer_name,
    S.city
  );
```

### What happened?

- Matching customers are updated.
- New customers are inserted.

This is a common upsert pattern.

Upsert means update existing records or insert new ones.

---

# 16. 🤖 Automation — Scheduled Queries, Scripts, and Procedures

Production pipelines should not require someone to manually execute SQL every day.

BigQuery supports automation.

## 16.1 Scheduled queries

A scheduled query executes SQL according to a configured schedule.

Example:

A company wants to calculate daily revenue every morning.

The query can be configured to run automatically.

## 16.2 SQL scripting

BigQuery GoogleSQL supports procedural statements.

This means you can execute multiple statements in one script.

Example:

```sql
DECLARE total_orders INT64;

SET total_orders = (
  SELECT COUNT(*)
  FROM `retail-analytics-prod.sales.orders`
);

SELECT total_orders;
```

### What is DECLARE?

DECLARE creates a variable.

### What is SET?

SET assigns a value to a variable.

## 16.3 IF statements

```sql
DECLARE revenue NUMERIC;

SET revenue = 50000;

IF revenue > 40000 THEN
  SELECT 'High Revenue' AS result;
ELSE
  SELECT 'Normal Revenue' AS result;
END IF;
```

An IF statement chooses which instructions to execute based on a condition.

## 16.4 Loops

A loop repeats instructions.

Example:

```sql
DECLARE counter INT64 DEFAULT 1;

WHILE counter <= 5 DO
  SELECT counter;

  SET counter = counter + 1;
END WHILE;
```

This repeats the operation until the condition becomes false.

## 16.5 Stored procedures

A stored procedure is a reusable program stored in BigQuery.

Example:

```sql
CREATE OR REPLACE PROCEDURE
  `retail-analytics-prod.sales.count_orders`()
BEGIN
  SELECT COUNT(*) AS total_orders
  FROM `retail-analytics-prod.sales.orders`;
END;
```

Execute:

```sql
CALL `retail-analytics-prod.sales.count_orders`();
```

## 16.6 User-defined functions

A UDF is a user-defined function.

It allows reusable custom logic.

Example:

```sql
CREATE TEMP FUNCTION DOUBLE_VALUE(x INT64)
RETURNS INT64
AS (
  x * 2
);

SELECT DOUBLE_VALUE(25);
```

Result:

```text
50
```

## 16.7 Procedure vs UDF

| Stored procedure | UDF |
|---|---|
| Called using CALL | Used inside expressions |
| Can execute multiple statements | Performs a function's defined computation |
| Supports procedural workflows | Returns a value |
| Useful for orchestration logic | Useful for reusable calculations |

---

# 17. 🔄 Change Data Capture — Datastream and Incremental Processing

Imagine a company's operational database receives thousands of updates per hour.

The analytics system needs those changes without repeatedly copying the entire database.

This is where CDC becomes useful.

## 17.1 What is CDC?

CDC means Change Data Capture.

It identifies changes made to a source system.

Examples:

- New customer inserted.
- Customer address updated.
- Order deleted.

## 17.2 Why is CDC useful?

Suppose a source database contains 100 million records.

Only 5,000 records changed today.

Reloading all 100 million records every day may be wasteful.

CDC allows a pipeline to process relevant changes.

## 17.3 What is Datastream?

Google Cloud Datastream is a serverless change data capture and replication service.

It can capture changes from supported source databases and deliver them to supported destinations, including BigQuery through appropriate integration workflows.

## 17.4 CDC architecture

```text
SOURCE DATABASE
      |
      v
CHANGE CAPTURE
      |
      v
GOOGLE CLOUD DATASTREAM
      |
      v
BIGQUERY
      |
      v
ANALYTICS TABLES
```

## 17.5 What is a change log?

A change log records changes that occur in a data system.

Database systems may expose changes through transaction logs or equivalent mechanisms.

CDC tools use these mechanisms to identify what changed.

## 17.6 Incremental processing

Incremental processing means processing only new or changed data instead of rebuilding everything.

Example:

```sql
SELECT *
FROM `retail-analytics-prod.raw.orders`
WHERE updated_at > @last_processed_time;
```

This example uses a timestamp-based incremental approach.

It is not a complete CDC implementation.

A production CDC pipeline must also handle:

- Deletes.
- Duplicate events.
- Out-of-order changes.
- Late-arriving records.
- Schema evolution.
- Checkpoint management.
- Idempotency.

## 17.7 What is idempotency?

An operation is idempotent when repeating it produces the same final result as performing it once.

Example:

Setting a customer's city to Varanasi is idempotent if repeating the same update does not create additional effects.

Idempotency is important because distributed systems retry failed operations.

---

# 18. ⏳ Data Recovery — Time Travel, Snapshots, and Clones

Data engineering includes recovering from mistakes.

Imagine:

```sql
DELETE FROM
  `retail-analytics-prod.sales.customers`
WHERE TRUE;
```

Oops. 😭

The table is now empty.

How do we recover?

BigQuery provides historical data capabilities.

## 18.1 Time Travel

BigQuery Time Travel allows access to historical table data within the supported time-travel window.

It can help recover from:

- Accidental deletion.
- Incorrect updates.
- Unexpected data changes.
- Failed data operations.

Example:

```sql
SELECT *
FROM
  `retail-analytics-prod.sales.customers`
FOR SYSTEM_TIME AS OF
  TIMESTAMP_SUB(
    CURRENT_TIMESTAMP(),
    INTERVAL 1 HOUR
  );
```

This requests the table's historical state approximately one hour earlier.

The historical data must still be within the available retention window.

## 18.2 What is a table snapshot?

A table snapshot preserves a table's contents at a specific point in time.

Example:

```sql
CREATE SNAPSHOT TABLE
  `retail-analytics-prod.sales.customers_snapshot`
CLONE
  `retail-analytics-prod.sales.customers`;
```

The snapshot is read-only.

It can preserve historical data independently of later changes to the source.

## 18.3 What is a table clone?

A table clone creates a writable copy of a table.

Example:

```sql
CREATE TABLE
  `retail-analytics-prod.sales.customers_dev`
CLONE
  `retail-analytics-prod.sales.customers`;
```

BigQuery can initially share storage with the original table.

Additional storage is used for changes as necessary.

## 18.4 Clone vs snapshot

| Clone | Snapshot |
|---|---|
| Writable | Read-only |
| Independent table object | Historical preserved state |
| Useful for development | Useful for recovery and auditing |
| Can be modified | Cannot be modified directly |

## 18.5 Why do we need backups?

Time Travel has retention limits.

Snapshots can preserve selected states.

A complete disaster-recovery plan should also consider:

- Dataset deletion.
- Project deletion.
- Regional failures.
- Replication.
- Exported backups.
- Retention requirements.
- Recovery testing.

Never treat Time Travel as a replacement for a complete backup strategy.

---

# 19. 🌍 External Data, BigLake, and Apache Iceberg

Not all data must be stored directly in BigQuery-managed tables.

Sometimes information remains in external cloud storage.

Let's understand the available concepts.

## 19.1 External tables

An external table references information stored outside BigQuery's managed storage.

Example:

```text
CLOUD STORAGE
      |
      v
PARQUET FILES
      |
      v
EXTERNAL TABLE
      |
      v
BIGQUERY SQL
```

You can query supported external data without first copying all the information into a native table.

## 19.2 What is BigLake?

BigLake provides capabilities for accessing and managing data stored in supported external storage systems through a more unified data platform.

It supports governed access to external data.

A major purpose is to combine the flexibility of data lakes with analytical querying and centralized access controls.

## 19.3 What is Apache Iceberg?

Apache Iceberg is an open table format for large analytical datasets.

A table format defines how table metadata, data files, and snapshots are organized.

Iceberg supports capabilities such as:

- Schema evolution.
- Partition evolution.
- Snapshot-based table state.
- Metadata management.
- Multiple engine interoperability.

## 19.4 BigQuery and Iceberg

BigQuery supports Iceberg-related table workflows through BigLake.

This helps organizations work with open-format data while using BigQuery's analytical capabilities.

## 19.5 Why are open table formats important?

Imagine a company wants to use multiple engines:

```text
             CLOUD STORAGE
                   |
             ICEBERG TABLE
                   |
        +----------+----------+
        |          |          |
        v          v          v
     BIGQUERY   SPARK       OTHER
                            ENGINES
```

An open table format can reduce dependence on a single query engine.

Exact interoperability depends on the supported features and configurations of each engine.

## 19.6 External tables vs native tables

| Native BigQuery table | External table |
|---|---|
| Data stored in BigQuery storage | Data stored externally |
| Managed BigQuery storage | External source controls storage |
| Strong native integration | External access and format limitations |
| Good for repeated analytics | Good for querying external datasets |

---

# 20. 🔐 Security — IAM, Roles, and Data Governance

A production data warehouse contains sensitive information.

Examples:

- Customer addresses.
- Phone numbers.
- Payment records.
- Employee information.
- Business financial data.

Security is essential.

## 20.1 What is IAM?

IAM means Identity and Access Management.

It controls who can access cloud resources and what they can do.

IAM works through:

- Principals.
- Roles.
- Permissions.
- Policies.

## 20.2 What is a principal?

A principal is an identity that can receive permissions.

Examples:

- User account.
- Google group.
- Service account.
- Federated identity.

## 20.3 What is a role?

A role is a collection of permissions.

For example, a BigQuery Data Viewer role provides permissions for viewing data according to its defined scope.

## 20.4 Common BigQuery roles

| Role | Purpose |
|---|---|
| BigQuery Data Viewer | View datasets and data |
| BigQuery Data Editor | Manage data and objects within scope |
| BigQuery Data Owner | Broad dataset-level data management |
| BigQuery User | Create jobs and use relevant BigQuery capabilities |
| BigQuery Job User | Run jobs in a project |
| BigQuery Admin | Broad BigQuery administration |

Roles should be granted at the narrowest appropriate scope.

## 20.5 Dataset-level access

Suppose:

```text
SALES DATASET
      |
      v
SALES ANALYSTS
```

Sales analysts should receive the appropriate permissions for that dataset.

They should not automatically receive access to the entire organization.

## 20.6 Row-level security

Sometimes users should see only certain rows.

Example:

- Delhi employees see Delhi sales.
- Varanasi employees see Varanasi sales.

BigQuery supports row-level access policies.

This restricts which rows users can query.

## 20.7 Column-level security

Some columns contain sensitive information.

Example:

```text
CUSTOMER_ID
CUSTOMER_NAME
PHONE_NUMBER
PAN_NUMBER
```

An analyst may need customer IDs and names but not sensitive identification information.

BigQuery supports column-level access control through policy tags and associated permissions.

## 20.8 Data masking

Data masking hides sensitive values from users who are not authorized to see the original values.

Example:

```text
ORIGINAL:
9876543210

MASKED:
******3210
```

BigQuery supports dynamic data masking through applicable data policies.

## 20.9 Authorized views

An authorized view allows a user to query selected information without receiving direct access to the underlying source dataset.

Example:

```text
PRIVATE CUSTOMER TABLE
          |
          v
     AUTHORIZED VIEW
          |
          v
    PUBLIC REPORTING
```

The view may expose only selected columns.

## 20.10 Service accounts

A service account is an identity used by applications and workloads rather than a human user.

Example:

A scheduled data pipeline needs permission to load records into BigQuery.

Instead of using a developer's personal account, the pipeline can use an appropriately configured service account.

### Security principle

Never give every application administrator-level permissions.

Use least privilege.

---

# 21. 🤖 BigQuery ML — Machine Learning Using SQL

Now for something exciting.

BigQuery can do more than analytics.

It supports machine learning through **BigQuery ML**.

BigQuery ML allows users to create, train, evaluate, and use machine learning models through SQL and supported interfaces.

## 21.1 What is machine learning?

Machine learning is a field of AI in which algorithms learn patterns from data.

Example:

A company wants to predict whether a customer will purchase a product.

It has historical data:

| Customer | Previous purchases | Age | Purchased |
|---|---:|---:|---|
| A | 5 | 20 | Yes |
| B | 1 | 35 | No |
| C | 8 | 25 | Yes |

A machine learning model learns relationships between input features and the target outcome.

## 21.2 What is a feature?

A feature is an input variable used by a model.

Examples:

- Customer age.
- Purchase frequency.
- Average order value.
- Time since last purchase.

## 21.3 What is a label?

A label is the target value the model is trained to predict in supervised learning.

Example:

```text
PURCHASED = YES / NO
```

The model learns to predict the label from features.

## 21.4 What is a model?

A model is the learned computational representation of patterns in training data.

## 21.5 Creating a model

BigQuery ML uses SQL statements such as CREATE MODEL.

Example:

```sql
CREATE OR REPLACE MODEL
  `retail-analytics-prod.ml.purchase_model`
OPTIONS (
  MODEL_TYPE = 'LOGISTIC_REG',
  INPUT_LABEL_COLS = ['purchased']
) AS
SELECT
  age,
  previous_purchases,
  purchased
FROM
  `retail-analytics-prod.ml.training_data`;
```

This creates a logistic regression classification model.

### What is logistic regression?

Logistic regression is a supervised learning algorithm commonly used for classification.

It estimates the probability of a target class.

For example:

```text
P(PURCHASE = YES) = 0.82
```

This means the model estimates an 82% probability of the positive class under its learned model.

## 21.6 Model evaluation

Training a model is not enough.

You must evaluate its performance.

Example:

```sql
SELECT *
FROM ML.EVALUATE(
  MODEL `retail-analytics-prod.ml.purchase_model`
);
```

Evaluation metrics depend on the model type.

For classification, common metrics include:

- Precision.
- Recall.
- Accuracy.
- F1 score.
- ROC AUC.

### Precision

Of the records predicted positive, how many were actually positive?

### Recall

Of all actual positive records, how many did the model correctly identify?

### Accuracy

What proportion of predictions were correct?

## 21.7 Prediction

After training, you can use ML.PREDICT.

Example:

```sql
SELECT *
FROM ML.PREDICT(
  MODEL `retail-analytics-prod.ml.purchase_model`,
  (
    SELECT
      age,
      previous_purchases
    FROM
      `retail-analytics-prod.ml.new_customers`
  )
);
```

This produces predictions for the supplied records.

## 21.8 BigQuery ML model categories

Depending on current support, BigQuery ML includes model types and integrations for:

- Linear regression.
- Logistic regression.
- Boosted trees.
- Random forests.
- Clustering.
- Time-series forecasting.
- Deep neural networks.
- Imported models.
- Remote models.
- Generative AI workflows.

## 21.9 Time-series forecasting

Time-series forecasting predicts future values based on historical observations.

Example:

A company has daily sales information.

```text
MONDAY       ₹10,000
TUESDAY      ₹12,000
WEDNESDAY    ₹11,000
THURSDAY     ₹15,000
```

The model can learn historical patterns and estimate future sales.

## 21.10 Why BigQuery ML matters

Traditional ML workflows often require moving data into a separate environment.

BigQuery ML allows many analytical and ML workflows to operate close to the data.

This can simplify architecture and reduce unnecessary data movement.

---

# 22. 🧬 AI, Embeddings, Vector Search, and RAG

Now let's connect BigQuery with modern AI applications.

## 22.1 What is an embedding?

An embedding is a numerical representation of information.

For example:

```text
"Database management systems"
             |
             v
[0.12, 0.83, -0.21, 0.55, ...]
```

An embedding model transforms text, images, or other information into vectors.

A vector is an ordered collection of numerical values.

## 22.2 Why embeddings?

Imagine these sentences:

```text
"How do I learn SQL?"

"Best way to study database queries?"
```

Their words differ, but their meanings are related.

A semantic embedding model can represent their meanings in a vector space.

This makes semantic similarity search possible.

## 22.3 What is vector search?

Vector search retrieves vectors that are close to a query vector according to a selected distance or similarity measure.

BigQuery provides vector-search functionality.

The `VECTOR_SEARCH` function can search embedding columns.

## 22.4 What is a vector index?

A vector index is an index structure designed to accelerate vector similarity searches.

BigQuery supports vector indexing technologies such as IVF and ScaNN in relevant configurations.

Approximate nearest-neighbor search can trade some search accuracy for speed.

Exact behavior depends on the index and search configuration.

## 22.5 What is RAG?

RAG means Retrieval-Augmented Generation.

It combines information retrieval with language-model generation.

Imagine you build an AI assistant that answers questions using your university notes.

Architecture:

```text
             USER QUESTION
                   |
                   v
            CREATE EMBEDDING
                   |
                   v
            VECTOR SEARCH
                   |
                   v
          RETRIEVE RELEVANT NOTES
                   |
                   v
             BUILD CONTEXT
                   |
                   v
             LLM GENERATION
                   |
                   v
              FINAL ANSWER
```

## 22.6 RAG components

**Document ingestion**

Collect PDFs, text files, and other knowledge sources.

**Chunking**

Divide large documents into smaller meaningful sections.

Why?

Because retrieving a 300-page document for one small question is inefficient.

**Embedding generation**

Convert document chunks into vectors.

**Vector storage**

Store embeddings with their associated document information.

**Retrieval**

Find chunks similar to the user's question.

**Generation**

Provide retrieved context to a language model to generate an answer.

## 22.7 BigQuery AI capabilities

BigQuery offers AI-related functions and integrations for supported generative AI, embedding, and vector-search workflows.

Capabilities evolve, so check the current documentation for:

- Supported models.
- Regional availability.
- IAM requirements.
- Pricing.
- Preview limitations.
- Model integration configuration.

### Important distinction

BigQuery can act as part of an AI data platform.

It is not necessary to treat it as a complete replacement for every model-serving framework or application backend.

---

# 23. 🌍 Geospatial Analytics — Working With Location Data

Now imagine a delivery company.

It wants to know:

- Which delivery vehicle is closest to a customer?
- Which customers are inside a particular region?
- How far apart are two locations?
- Which city has the highest delivery density?

These are geospatial problems.

## 23.1 What is geospatial data?

Geospatial data represents information associated with locations on Earth.

Examples:

- Latitude.
- Longitude.
- Roads.
- Cities.
- Boundaries.
- Delivery routes.

## 23.2 What is GEOGRAPHY?

BigQuery's GEOGRAPHY data type represents geographical features.

It can represent:

- Points.
- Lines.
- Polygons.
- Collections of geographical shapes.

## 23.3 What is a point?

A point represents one geographical location.

Example:

```sql
SELECT ST_GEOGPOINT(82.9739, 25.3176);
```

Important: The arguments are longitude first, then latitude.

## 23.4 What is a polygon?

A polygon represents an enclosed geographical region.

Examples:

- City boundaries.
- Delivery zones.
- Administrative regions.

## 23.5 Distance calculation

BigQuery provides geographical functions such as ST_DISTANCE.

Example:

```sql
SELECT ST_DISTANCE(
  ST_GEOGPOINT(82.9739, 25.3176),
  ST_GEOGPOINT(77.1025, 28.7041)
);
```

This calculates the geographical distance between two points in meters.

## 23.6 Point inside polygon

A business may want to identify whether a delivery location lies inside a service region.

BigQuery provides functions such as ST_CONTAINS for spatial containment tests.

## 23.7 Geospatial use cases

- Delivery route analysis.
- Retail location planning.
- Geographic customer segmentation.
- Vehicle tracking.
- Population analysis.
- Location-based marketing.

---

# 24. 💰 BigQuery Pricing and Cost Management

Now let's discuss something every engineer must understand.

Cloud analytics can become expensive if poorly managed.

BigQuery's pricing includes several dimensions.

## 24.1 Storage pricing

You pay for data stored in BigQuery-managed storage according to the applicable pricing model.

Storage costs depend on factors such as:

- Amount of stored data.
- Storage category.
- Retention.
- Location.
- Pricing rules.

## 24.2 Compute pricing

BigQuery provides two major query-compute pricing approaches:

1. On-demand pricing.
2. Capacity-based pricing.

## 24.3 On-demand pricing

Under on-demand pricing, query charges are primarily based on the amount of data processed.

A query scanning more data can cost more.

This makes bytes processed an important metric.

## 24.4 Capacity-based pricing

Under capacity-based pricing, organizations purchase or allocate compute capacity through slots and reservations.

This can provide more predictable workload capacity and cost management.

## 24.5 What is a reservation?

A reservation is a pool of slots assigned to workloads.

Example:

```text
           ORGANIZATION
                |
       +--------+--------+
       |                 |
       v                 v
  PRODUCTION          TESTING
  RESERVATION         RESERVATION
       |                 |
       v                 v
   PROD JOBS           TEST JOBS
```

This helps isolate workloads.

A testing workload does not have to compete directly with production workloads in the same reservation.

## 24.6 What are editions?

BigQuery capacity-based pricing includes editions such as:

- Standard.
- Enterprise.
- Enterprise Plus.

Editions provide different capabilities and pricing characteristics.

The appropriate edition depends on workload requirements and available features.

## 24.7 What is autoscaling?

Autoscaling adjusts available compute capacity according to workload demand, within configured limits and applicable capacity rules.

It helps handle changing demand without permanently provisioning maximum capacity.

## 24.8 What is BI Engine?

BI Engine is an in-memory analysis service designed to accelerate supported analytical queries, particularly interactive dashboard workloads.

It can cache frequently used data in memory.

## 24.9 How to reduce cost

1. Use partitioned tables where appropriate.
2. Select only required columns.
3. Avoid unnecessary full-table scans.
4. Use dry runs before expensive queries.
5. Monitor bytes processed.
6. Review slot consumption.
7. Use reservations appropriately.
8. Avoid uncontrolled query scheduling.
9. Remove unnecessary stored data.
10. Set appropriate retention policies.

## 24.10 Dry run

A dry run estimates query processing without executing the full query.

It can help estimate bytes processed.

This is particularly useful under on-demand pricing.

## 24.11 Maximum bytes billed

BigQuery supports query configuration options that limit the amount of data a query is allowed to process under applicable billing behavior.

This can help protect against unexpectedly expensive queries.

### Engineering lesson

A query is not production-ready simply because it returns the correct answer.

It should also meet cost, performance, and reliability requirements.

---

# 25. 🚀 Performance Engineering

Let's move from writing SQL to engineering efficient analytical systems.

## 25.1 Avoid SELECT *

Bad:

```sql
SELECT *
FROM `retail-analytics-prod.sales.orders`;
```

Better:

```sql
SELECT
  order_id,
  customer_id,
  total_amount
FROM `retail-analytics-prod.sales.orders`;
```

Why?

The second query requests fewer columns.

BigQuery uses columnar storage, so selecting fewer columns can reduce data read.

## 25.2 Filter partition columns

Suppose a table is partitioned by order_date.

Use a qualifying filter:

```sql
SELECT
  order_id,
  total_amount
FROM `retail-analytics-prod.sales.orders`
WHERE order_date >= DATE '2026-12-01'
  AND order_date < DATE '2027-01-01';
```

This enables partition pruning.

## 25.3 Avoid unnecessary repeated transformations

If the same expensive transformation is repeatedly executed, consider whether a reusable table or materialized view is appropriate.

However, materialization introduces storage and refresh costs.

Measure first.

## 25.4 Optimize joins

Before joining tables:

- Understand the join keys.
- Check uniqueness.
- Estimate row counts.
- Avoid accidental many-to-many multiplication.
- Filter unnecessary data.
- Aggregate where appropriate.

## 25.5 What is data skew?

Data skew occurs when data is distributed unevenly.

Example:

```text
CITY = DELHI       80% OF RECORDS
CITY = VARANASI    10% OF RECORDS
OTHER CITIES       10% OF RECORDS
```

A highly uneven distribution can create processing imbalance in some distributed operations.

## 25.6 What is a query execution graph?

It visualizes the stages and operations performed by a query.

Use it to identify:

- Expensive scans.
- Large shuffles.
- Join bottlenecks.
- Aggregation bottlenecks.
- Stages generating excessive intermediate data.

## 25.7 INFORMATION_SCHEMA

INFORMATION_SCHEMA provides metadata and monitoring views.

Example:

```sql
SELECT
  job_id,
  user_email,
  total_bytes_processed,
  total_slot_ms,
  creation_time
FROM
  `region-us`.INFORMATION_SCHEMA.JOBS_BY_PROJECT
WHERE
  creation_time >= TIMESTAMP_SUB(
    CURRENT_TIMESTAMP(),
    INTERVAL 1 DAY
  )
ORDER BY creation_time DESC;
```

This example examines recent jobs in the US location.

For another dataset location, use the corresponding region-qualified INFORMATION_SCHEMA view.

### What is total_slot_ms?

It represents accumulated slot usage over time for the job.

It is useful when investigating compute consumption.

## 25.8 A proper troubleshooting process

```text
QUERY IS SLOW
      |
      v
CHECK JOB STATISTICS
      |
      v
CHECK BYTES PROCESSED
      |
      v
CHECK EXECUTION GRAPH
      |
      v
CHECK PARTITION PRUNING
      |
      v
CHECK JOINS AND SHUFFLES
      |
      v
IDENTIFY BOTTLENECK
      |
      v
APPLY CONTROLLED CHANGE
      |
      v
MEASURE AGAIN
```

Never increase compute capacity before checking whether the SQL itself is inefficient.

---

# 26. 🛡️ Reliability, Availability, and Disaster Recovery

A production data platform must survive failures.

Let's understand the important concepts.

## 26.1 Availability

Availability means the service can be accessed when required.

## 26.2 Durability

Durability means committed data remains protected against relevant failures according to the service's guarantees.

## 26.3 Replication

Replication means maintaining copies of data or system state across locations or environments.

BigQuery manages data replication within its service architecture.

Organizations can also design cross-region or cross-project recovery strategies using supported features.

## 26.4 Failover

Failover means switching to an alternative environment when the primary environment becomes unavailable.

## 26.5 Disaster recovery

Disaster recovery means restoring service after a major failure.

Two important concepts:

**RPO — Recovery Point Objective**

How much data loss, measured in time, can the business tolerate?

**RTO — Recovery Time Objective**

How long can the business tolerate an interruption?

Example:

```text
RPO = 15 MINUTES
RTO = 1 HOUR
```

The organization targets a maximum acceptable data-loss window of 15 minutes and aims to restore service within one hour.

These are business targets, not automatic BigQuery guarantees.

## 26.6 Recovery planning

A proper plan should consider:

- Dataset locations.
- Table snapshots.
- Time Travel.
- Dataset copies.
- Replication.
- Backup exports.
- IAM recovery.
- Project-level failures.
- Testing.

**Important:** A backup strategy is incomplete until restoration has been tested.

---

# 27. 🔌 Integrating BigQuery With Other Technologies

Real data platforms connect many systems.

BigQuery provides multiple integration options.

## 27.1 Python integration

Python is widely used in data engineering.

Install the client library:

```bash
pip install google-cloud-bigquery
```

Example:

```python
from google.cloud import bigquery

client = bigquery.Client(
    project="retail-analytics-prod"
)

query = """
SELECT
  COUNT(*) AS total_customers
FROM
  `retail-analytics-prod.sales.customers`
"""

job = client.query(query)

for row in job.result():
    print(row.total_customers)
```

### What happened?

1. Created a BigQuery client.
2. Submitted SQL.
3. Created a query job.
4. Waited for completion.
5. Retrieved results.

### Authentication

The application needs valid Google Cloud credentials.

For local development, Application Default Credentials can be configured using supported Google Cloud authentication tools.

For production, use an appropriately configured service account or workload identity.

Do not place service-account private keys directly in source code.

## 27.2 BigQuery API

Applications can interact with BigQuery through supported APIs.

Common uses include:

- Creating jobs.
- Running queries.
- Managing datasets.
- Retrieving metadata.
- Reading query results.

## 27.3 BI tools

BI means Business Intelligence.

Examples:

- Looker.
- Looker Studio.
- Tableau.
- Power BI.

These tools help build:

- Dashboards.
- Charts.
- Reports.
- Business summaries.

## 27.4 Apache Kafka

Apache Kafka is a distributed event-streaming platform.

A company might send application events to Kafka and ingest them into BigQuery through supported connectors or streaming pipelines.

```text
APPLICATION
     |
     v
KAFKA TOPIC
     |
     v
DATA PIPELINE
     |
     v
BIGQUERY
     |
     v
ANALYTICS
```

## 27.5 Pub/Sub

Google Cloud Pub/Sub is a messaging service.

It allows systems to publish and receive messages asynchronously.

It can be used as part of event-driven data ingestion architectures.

## 27.6 Dataflow

Dataflow is Google's managed service for running Apache Beam pipelines.

It supports:

- Batch processing.
- Stream processing.
- Data transformation.
- Windowing.
- Event-time processing.

Example:

```text
APPLICATION EVENTS
       |
       v
    PUB/SUB
       |
       v
   DATAFLOW
       |
       v
   BIGQUERY
```

## 27.7 BigQuery with FastAPI

A modern application may use this architecture:

```text
REACT FRONTEND
      |
      v
FASTAPI BACKEND
      |
      v
BIGQUERY CLIENT
      |
      v
BIGQUERY DATASET
```

The frontend should not directly contain privileged database credentials.

The backend manages authentication, authorization, and query execution.

---

# 28. 🏢 Industry Architecture — Build an Enterprise Data Platform

Let's combine everything.

Imagine an e-commerce company processes millions of customer interactions.

It wants a unified data platform.

## 28.1 Source systems

```text
WEBSITE
MOBILE APP
PAYMENT DATABASE
INVENTORY SYSTEM
CRM
MARKETING PLATFORM
```

Each system generates information in different formats.

## 28.2 Ingestion layer

Use suitable ingestion mechanisms:

- Batch load jobs.
- BigQuery Data Transfer Service.
- Storage Write API.
- Pub/Sub.
- Dataflow.
- Datastream.

## 28.3 Raw data layer

Store original information in raw datasets.

```text
RAW_CUSTOMERS
RAW_ORDERS
RAW_PAYMENTS
RAW_EVENTS
```

## 28.4 Cleaning layer

Transform and validate the data.

Examples:

- Remove duplicate records.
- Normalize names.
- Validate payment amounts.
- Standardize timestamps.
- Handle missing values.
- Resolve invalid references.

## 28.5 Analytical layer

Create business-ready datasets.

```text
CUSTOMER_360
DAILY_REVENUE
PRODUCT_PERFORMANCE
CUSTOMER_RETENTION
PAYMENT_ANALYTICS
```

## 28.6 Machine learning layer

Build models for:

- Sales forecasting.
- Customer churn.
- Product recommendations.
- Fraud detection.
- Demand prediction.

## 28.7 Visualization layer

Connect BI tools.

```text
               BIGQUERY
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
     SALES       FINANCE     PRODUCT
    DASHBOARD   DASHBOARD   DASHBOARD
```

## 28.8 Security layer

Apply:

- IAM.
- Dataset permissions.
- Row-level policies.
- Column-level access.
- Masking.
- Audit logging.

## 28.9 Complete architecture

```text
                 SOURCE SYSTEMS
                       |
         +-------------+-------------+
         |             |             |
         v             v             v
      WEBSITE       PAYMENT       INVENTORY
         |             |             |
         +-------------+-------------+
                       |
                       v
                INGESTION LAYER
                       |
         +-------------+-------------+
         |             |             |
         v             v             v
      BATCH         STREAMING       CDC
         |             |             |
         +-------------+-------------+
                       |
                       v
                  BIGQUERY
                       |
                       v
                 BRONZE LAYER
                   RAW DATA
                       |
                       v
                 SILVER LAYER
                 CLEANED DATA
                       |
                       v
                  GOLD LAYER
              BUSINESS ANALYTICS
                       |
         +-------------+-------------+
         |             |             |
         v             v             v
        BI            ML            AI
         |             |             |
         +-------------+-------------+
                       |
                       v
                BUSINESS DECISIONS
```

This is a conceptual reference architecture. Production deployments also require orchestration, observability, data-quality controls, networking, and governance.

---

# 29. 🧪 Practical Laboratory — Build a Retail Analytics System

Now let's actually use what we learned.

Our objective:

Build a small e-commerce analytics database in BigQuery.

We will create:

- Customers.
- Products.
- Orders.
- Revenue analysis.
- Customer reports.
- A partitioned analytical table.
- A development clone.

## Step 1 — Create the dataset

```sql
CREATE SCHEMA IF NOT EXISTS
  `retail-analytics-prod.retail_lab`
OPTIONS (
  location = 'US'
);
```

Use your own Google Cloud project ID and select a location compatible with your environment.

## Step 2 — Create customers

```sql
CREATE TABLE
  `retail-analytics-prod.retail_lab.customers`
(
  customer_id INT64,
  customer_name STRING,
  city STRING,
  age INT64
);
```

Insert data:

```sql
INSERT INTO
  `retail-analytics-prod.retail_lab.customers`
VALUES
  (101, 'Aman', 'Varanasi', 20),
  (102, 'Rahul', 'Lucknow', 21),
  (103, 'Sneha', 'Delhi', 20),
  (104, 'Priya', 'Jaipur', 22);
```

## Step 3 — Create products

```sql
CREATE TABLE
  `retail-analytics-prod.retail_lab.products`
(
  product_id INT64,
  product_name STRING,
  category STRING,
  price NUMERIC
);
```

Insert data:

```sql
INSERT INTO
  `retail-analytics-prod.retail_lab.products`
VALUES
  (1, 'Laptop', 'Electronics', 55000),
  (2, 'Mouse', 'Accessories', 800),
  (3, 'Keyboard', 'Accessories', 1500),
  (4, 'Monitor', 'Electronics', 12000);
```

## Step 4 — Create orders

```sql
CREATE TABLE
  `retail-analytics-prod.retail_lab.orders`
(
  order_id INT64,
  customer_id INT64,
  product_id INT64,
  quantity INT64,
  order_date DATE,
  total_amount NUMERIC
);
```

Insert:

```sql
INSERT INTO
  `retail-analytics-prod.retail_lab.orders`
VALUES
  (5001, 101, 1, 1, '2026-01-10', 55000),
  (5002, 102, 2, 2, '2026-01-11', 1600),
  (5003, 101, 3, 1, '2026-01-12', 1500),
  (5004, 103, 4, 1, '2026-01-13', 12000),
  (5005, 104, 2, 3, '2026-01-14', 2400);
```

## Step 5 — Customer order analysis

```sql
SELECT
  C.customer_name,
  COUNT(O.order_id) AS total_orders
FROM
  `retail-analytics-prod.retail_lab.customers` C
LEFT JOIN
  `retail-analytics-prod.retail_lab.orders` O
ON
  C.customer_id = O.customer_id
GROUP BY
  C.customer_name
ORDER BY
  total_orders DESC;
```

This calculates the number of orders per customer.

## Step 6 — Product revenue analysis

```sql
SELECT
  P.product_name,
  SUM(O.total_amount) AS total_revenue
FROM
  `retail-analytics-prod.retail_lab.orders` O
JOIN
  `retail-analytics-prod.retail_lab.products` P
ON
  O.product_id = P.product_id
GROUP BY
  P.product_name
ORDER BY
  total_revenue DESC;
```

This calculates revenue by product.

## Step 7 — City-wise revenue

```sql
SELECT
  C.city,
  SUM(O.total_amount) AS city_revenue
FROM
  `retail-analytics-prod.retail_lab.orders` O
JOIN
  `retail-analytics-prod.retail_lab.customers` C
ON
  O.customer_id = C.customer_id
GROUP BY
  C.city
ORDER BY
  city_revenue DESC;
```

This identifies which city generates the most revenue.

## Step 8 — Create a partitioned orders table

```sql
CREATE TABLE
  `retail-analytics-prod.retail_lab.orders_partitioned`
(
  order_id INT64,
  customer_id INT64,
  product_id INT64,
  order_date DATE,
  total_amount NUMERIC
)
PARTITION BY order_date;
```

This organizes the table using order_date partitions.

## Step 9 — Create a development clone

```sql
CREATE TABLE
  `retail-analytics-prod.retail_lab.orders_dev`
CLONE
  `retail-analytics-prod.retail_lab.orders`;
```

Now you can experiment without modifying the original table.

## Step 10 — Create a reporting view

```sql
CREATE VIEW
  `retail-analytics-prod.retail_lab.product_revenue`
AS
SELECT
  P.product_name,
  SUM(O.total_amount) AS total_revenue
FROM
  `retail-analytics-prod.retail_lab.orders` O
JOIN
  `retail-analytics-prod.retail_lab.products` P
ON
  O.product_id = P.product_id
GROUP BY
  P.product_name;
```

Query it:

```sql
SELECT *
FROM
  `retail-analytics-prod.retail_lab.product_revenue`;
```

## Step 11 — Create a customer report

```sql
SELECT
  C.customer_name,
  C.city,
  COUNT(O.order_id) AS order_count,
  SUM(O.total_amount) AS lifetime_revenue
FROM
  `retail-analytics-prod.retail_lab.customers` C
LEFT JOIN
  `retail-analytics-prod.retail_lab.orders` O
ON
  C.customer_id = O.customer_id
GROUP BY
  C.customer_name,
  C.city
ORDER BY
  lifetime_revenue DESC;
```

This creates a simple customer-level business report.

## Step 12 — Experiment safely

Try:

- Filtering customers by city.
- Finding the highest-value order.
- Calculating average order value.
- Ranking customers by revenue.
- Finding the most popular product.
- Creating a monthly sales summary.

### Cost warning

This project uses a small amount of sample data, but BigQuery is a cloud service with usage-based pricing.

Check billing configuration, free-tier eligibility, and query cost before running larger workloads.

---

# 30. ⚔️ BigQuery vs Other Data Platforms

Let's compare BigQuery with the technologies we've studied.

## 30.1 BigQuery vs Snowflake

| Feature | BigQuery | Snowflake |
|---|---|---|
| Provider | Google Cloud | Snowflake |
| Architecture | Serverless analytical platform | Managed cloud data platform |
| Compute concept | Slots and reservations | Virtual warehouses |
| Storage | Managed columnar storage | Managed columnar storage |
| SQL | GoogleSQL | Snowflake SQL |
| Cloud availability | Google Cloud | AWS, Azure, Google Cloud |
| ML | BigQuery ML | Snowflake ML and AI capabilities |
| Data engineering | Strong | Strong |

### Main distinction

BigQuery emphasizes managed serverless analytics and slot-based compute.

Snowflake uses virtual warehouses as its main user-facing compute abstraction.

Both separate storage and compute.

## 30.2 BigQuery vs Amazon Redshift

| Feature | BigQuery | Redshift |
|---|---|---|
| Provider | Google Cloud | AWS |
| Compute | Serverless and capacity-based models | Provisioned and serverless models |
| Storage | Managed | Managed |
| SQL | GoogleSQL | Redshift SQL |
| Ecosystem | Google Cloud | AWS |
| Main purpose | Large-scale analytics | Cloud data warehousing |

## 30.3 BigQuery vs Databricks

| Feature | BigQuery | Databricks |
|---|---|---|
| Main strength | Managed analytics and data platform | Lakehouse and data/AI engineering |
| SQL analytics | Strong | Strong |
| Machine learning | BigQuery ML | ML and AI ecosystem |
| Open table formats | BigLake and Iceberg support | Delta Lake and other open formats |
| Programming | SQL, Python, APIs | Python, SQL, Scala, R, APIs |
| Data engineering | Strong | Strong |

### Important conclusion

No platform is universally best.

Choose based on:

- Workload.
- Data architecture.
- Cloud strategy.
- Team expertise.
- Governance requirements.
- Cost.
- Performance.
- Ecosystem compatibility.

---

# 31. 🎤 Interview Questions and Answers

## Beginner Level

**Q1. What is Google BigQuery?**

Google BigQuery is a fully managed, serverless analytical data platform provided by Google Cloud.

**Q2. What is the main purpose of BigQuery?**

To store, process, and analyze large datasets.

**Q3. What is GoogleSQL?**

Google's SQL dialect used by BigQuery.

**Q4. What is a project?**

A Google Cloud resource container used to organize resources, permissions, APIs, and billing.

**Q5. What is a dataset?**

A logical container for BigQuery tables, views, and related objects.

**Q6. What is a table?**

A structured collection of rows and columns.

**Q7. What is a query job?**

A unit of work submitted to BigQuery for execution.

**Q8. What is a slot?**

A virtual compute unit used to execute BigQuery queries and supported jobs.

**Q9. What is a partitioned table?**

A table divided into partitions using a supported partitioning column or ingestion-time partitioning.

**Q10. What is clustering?**

Organizing data into storage blocks according to selected columns to improve suitable query patterns.

## Intermediate Level

**Q11. What is partition pruning?**

Skipping partitions that cannot contain records requested by a query.

**Q12. What is a shuffle?**

Redistribution of intermediate data between distributed processing workers.

**Q13. What is a materialized view?**

A view that stores precomputed query results in BigQuery storage.

**Q14. What is an external table?**

A table definition that references data stored outside BigQuery-managed storage.

**Q15. What is the Storage Write API?**

An API for streaming records into BigQuery.

**Q16. What is BigQuery Data Transfer Service?**

A managed service for automating supported data transfers into BigQuery.

**Q17. What is Dataform?**

A service for developing, testing, documenting, and managing SQL transformation workflows.

**Q18. What is CDC?**

Change Data Capture, the process of identifying source data changes.

**Q19. What is BigQuery ML?**

A set of capabilities for creating and using machine learning models through BigQuery workflows.

**Q20. What is Time Travel?**

A feature that allows historical access to table data within the supported retention window.

## Advanced Level

**Q21. How does BigQuery separate storage and compute?**

It stores data in managed storage while distributed compute resources process queries independently.

**Q22. Why is columnar storage useful?**

It allows analytical queries to read required columns without necessarily reading every column in a row-oriented layout.

**Q23. What is the difference between partitioning and clustering?**

Partitioning divides data into logical partitions; clustering organizes data within storage blocks based on selected columns.

**Q24. What is the difference between on-demand and capacity-based pricing?**

On-demand pricing is primarily based on data processed by queries, while capacity-based pricing uses allocated compute capacity through slots and reservations.

**Q25. What is the purpose of reservations?**

They group slots into compute pools for workload management and isolation.

**Q26. Why can a JOIN become expensive?**

It may process large inputs, shuffle substantial data, or produce excessive intermediate rows.

**Q27. What is BigLake?**

A set of capabilities for accessing and governing data across supported external storage systems.

**Q28. What is the purpose of Apache Iceberg?**

It provides an open table format for large analytical datasets with metadata, snapshots, and schema evolution.

**Q29. What is vector search?**

Searching for semantically similar records using numerical embeddings and vector similarity.

**Q30. What is the difference between a clone and a snapshot?**

A clone is writable; a snapshot preserves a historical table state and is read-only.

---

# 32. 🧪 Engineering Challenges

Now let's test whether you can apply the concepts.

## Challenge 1 — Architecture

Draw BigQuery's architecture.

Explain:

- Storage.
- Compute.
- Slots.
- Query execution.
- Distributed processing.

## Challenge 2 — Resource organization

Design a project structure for a company with:

- Development.
- Testing.
- Production.

Create suitable datasets for raw data, cleaned data, and analytics.

## Challenge 3 — SQL

Create a query that calculates total revenue by customer city.

Use:

- JOIN.
- SUM.
- GROUP BY.
- ORDER BY.

## Challenge 4 — Partitioning

A table contains 500 million sales records.

Most queries filter by order_date.

Explain how partitioning can reduce unnecessary scanning.

## Challenge 5 — Clustering

A table is frequently queried using customer_id and product_id.

Explain when clustering could help.

## Challenge 6 — Ingestion architecture

A company receives:

- Daily CSV exports.
- Continuous JSON files.
- Application events every second.

Choose suitable ingestion approaches.

## Challenge 7 — CDC

A customer's address changes in the source database.

Explain how the updated value can reach BigQuery through a CDC pipeline.

## Challenge 8 — Query optimization

A query is slow.

Explain how you would investigate:

- Bytes processed.
- Partition pruning.
- Query execution graph.
- Shuffle.
- Join cardinality.
- Slot consumption.

## Challenge 9 — Security

Design roles for:

- Sales Analyst.
- Finance Analyst.
- Data Engineer.
- Administrator.

Apply least privilege.

## Challenge 10 — AI application

Design a RAG system that answers questions using university PDF notes.

Explain:

1. Document extraction.
2. Chunking.
3. Embedding generation.
4. Vector storage.
5. Similarity search.
6. Context construction.
7. LLM response generation.

---

# 33. 📖 Complete Glossary

| Term | Meaning |
|---|---|
| BigQuery | Google's managed analytical data platform |
| GoogleSQL | BigQuery's SQL dialect |
| DBMS | Database Management System |
| OLTP | Online Transaction Processing |
| OLAP | Online Analytical Processing |
| Data warehouse | Analytical data platform |
| Data lake | Storage for diverse data formats |
| Lakehouse | Architecture combining lake and warehouse concepts |
| Google Cloud | Google's cloud computing platform |
| Project | Container for cloud resources |
| Dataset | Container for BigQuery objects |
| Region | Geographical cloud location |
| Storage layer | Persistent data storage |
| Compute layer | Query and data processing |
| Serverless | Provider-managed infrastructure allocation |
| MPP | Massively Parallel Processing |
| Slot | Virtual compute unit |
| Reservation | Pool of BigQuery slots |
| Edition | BigQuery capacity/pricing tier |
| Job | Unit of BigQuery work |
| Shuffle | Redistribution of intermediate data |
| Query plan | Description of query execution |
| GoogleSQL | SQL dialect used by BigQuery |
| INT64 | Signed 64-bit integer |
| FLOAT64 | Approximate floating-point type |
| NUMERIC | Exact decimal type |
| BIGNUMERIC | Higher-precision decimal type |
| STRING | Text data type |
| BOOL | Boolean data type |
| BYTES | Binary data type |
| DATE | Calendar date |
| TIME | Time of day |
| DATETIME | Date and time without time-zone semantics |
| TIMESTAMP | Absolute point in time |
| JSON | Semi-structured JSON data type |
| ARRAY | Ordered collection of elements |
| STRUCT | Grouped named fields |
| GEOGRAPHY | Geographical data type |
| Table | Structured data object |
| View | Saved logical query |
| Materialized view | Stored precomputed query result |
| External table | Table referencing external data |
| Clone | Writable table copy |
| Snapshot | Read-only preserved table state |
| Partitioning | Dividing a table into partitions |
| Clustering | Organizing data into storage blocks |
| Partition pruning | Skipping irrelevant partitions |
| Block pruning | Skipping irrelevant storage blocks |
| Cloud Storage | Google Cloud object storage |
| Load job | Job that loads external data into BigQuery |
| Storage Write API | API for streaming records |
| Data Transfer Service | Managed scheduled data transfer |
| ETL | Extract, Transform, Load |
| ELT | Extract, Load, Transform |
| Dataform | SQL transformation workflow service |
| CTE | Common Table Expression |
| Window function | Function operating over related rows |
| UNNEST | Expands arrays into rows |
| MERGE | Conditional insert/update/delete operation |
| CDC | Change Data Capture |
| Datastream | Managed CDC and replication service |
| IAM | Identity and Access Management |
| Principal | Identity receiving permissions |
| Role | Collection of permissions |
| Row-level security | Controls access to rows |
| Column-level security | Controls access to columns |
| Policy tag | Classification mechanism for column access |
| BigQuery ML | Machine learning capabilities in BigQuery |
| Feature | Input variable for a model |
| Label | Target variable in supervised learning |
| Model | Learned computational representation |
| Embedding | Numerical representation of information |
| Vector search | Similarity search using vectors |
| RAG | Retrieval-Augmented Generation |
| BigLake | Capabilities for external data access and governance |
| Apache Iceberg | Open analytical table format |
| Dataflow | Managed Apache Beam processing service |
| Pub/Sub | Messaging service |
| Data skew | Uneven data distribution |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| BI | Business Intelligence |
| API | Application Programming Interface |

---

# 34. 🏁 Final Completion Checklist

Before declaring BigQuery complete, you should be able to explain these concepts independently.

### Fundamentals
- [ ] What BigQuery is.
- [ ] Why it is called serverless.
- [ ] OLTP vs OLAP.
- [ ] Database vs data warehouse.
- [ ] Data lake vs lakehouse.
- [ ] Google Cloud projects and regions.

### Architecture
- [ ] Storage and compute separation.
- [ ] Distributed processing.
- [ ] Slots.
- [ ] Reservations.
- [ ] Query jobs.
- [ ] Shuffling.
- [ ] Query execution stages.

### SQL and data
- [ ] GoogleSQL.
- [ ] SELECT, WHERE, GROUP BY, HAVING.
- [ ] JOIN types.
- [ ] Data types.
- [ ] ARRAY and STRUCT.
- [ ] JSON.
- [ ] CTEs.
- [ ] Window functions.
- [ ] UNNEST.
- [ ] MERGE.

### Storage and optimization
- [ ] Standard tables.
- [ ] External tables.
- [ ] Views.
- [ ] Materialized views.
- [ ] Clones.
- [ ] Snapshots.
- [ ] Partitioning.
- [ ] Clustering.
- [ ] Partition pruning.
- [ ] Block pruning.

### Data engineering
- [ ] Batch ingestion.
- [ ] Cloud Storage.
- [ ] Load jobs.
- [ ] Storage Write API.
- [ ] Data Transfer Service.
- [ ] ETL and ELT.
- [ ] Dataform.
- [ ] CDC.
- [ ] Datastream.
- [ ] Scheduled queries.
- [ ] Stored procedures.

### Advanced capabilities
- [ ] Time Travel.
- [ ] BigLake.
- [ ] Apache Iceberg.
- [ ] IAM.
- [ ] Row-level security.
- [ ] Column-level security.
- [ ] BigQuery ML.
- [ ] Vector search.
- [ ] RAG.
- [ ] Geospatial analytics.

### Engineering
- [ ] Cost management.
- [ ] Query optimization.
- [ ] Execution graph analysis.
- [ ] Slot consumption.
- [ ] Reliability.
- [ ] Disaster recovery.
- [ ] Python integration.
- [ ] API integration.
- [ ] BI integration.

---

# ❤️ A Final Thought Before We Move Forward

My friend, remember this:

BigQuery is not merely a place where SQL queries run.

It teaches us how modern analytical systems handle enormous amounts of information.

Think about the complete journey:

```text
REAL-WORLD EVENTS
       |
       v
DATA GENERATION
       |
       v
DATA INGESTION
       |
       v
DISTRIBUTED STORAGE
       |
       v
PARALLEL COMPUTATION
       |
       v
DATA TRANSFORMATION
       |
       v
ANALYTICS + MACHINE LEARNING
       |
       v
BUSINESS INTELLIGENCE
       |
       v
BETTER DECISIONS
```

And remember these five engineering principles:

1. **Understand your data before optimizing your queries.**
2. **Use partitioning and clustering to avoid unnecessary scanning.**
3. **Understand compute consumption before choosing a pricing model.**
4. **Treat security and governance as core architecture, not optional decoration.**
5. **Design pipelines to handle failures, retries, duplicate data, and changing schemas.**

Don't become someone who merely memorizes SQL commands.

Become someone who can explain why a query is expensive, why a pipeline is delayed, why a join produces incorrect totals, and how to design a reliable analytical platform.

That's real engineering. ❤️

**Tier C — Technology 08/12: Google BigQuery — Conceptual Study Complete.** 🏆
