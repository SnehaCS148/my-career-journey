# 🏛️ MICROSOFT SQL SERVER
## Complete Technology Study | Tier C — Technology 02/12

> ❤️ Understand the engine. Understand the architecture. Understand why enterprises trust their data to it.

---

# 🧭 CONTENT MAP

| No. | Section | What we'll learn |
|---|---|---|
| 01 | Introduction | What SQL Server is |
| 02 | History and evolution | How Microsoft developed it |
| 03 | Database fundamentals | Relational database concepts |
| 04 | Problems solved | Why organizations use SQL Server |
| 05 | Product ecosystem | SQL Server, Azure SQL, and related products |
| 06 | Editions and licensing | Express, Developer, Standard, Enterprise |
| 07 | Architecture | How SQL Server works internally |
| 08 | Instance architecture | Instances, databases, schemas |
| 09 | Memory architecture | Buffer Pool, Plan Cache, Memory Grants |
| 10 | Process architecture | SQLOS, workers, schedulers, tasks |
| 11 | Storage architecture | MDF, NDF, LDF, pages, extents |
| 12 | System databases | master, model, msdb, tempdb |
| 13 | Transaction architecture | ACID, transaction logs, checkpoints |
| 14 | T-SQL | SQL Server's programming language |
| 15 | Data types and constraints | How data is represented and validated |
| 16 | Indexing | Clustered, nonclustered, columnstore |
| 17 | Query processing | Parser, optimizer, execution engine |
| 18 | Execution plans | Understanding query performance |
| 19 | Concurrency | Locks, latches, deadlocks, isolation |
| 20 | Advanced features | Views, procedures, triggers, partitioning |
| 21 | Security | Authentication, authorization, encryption |
| 22 | High availability | Always On, clustering, replication |
| 23 | Backup and recovery | Full, differential, log backups |
| 24 | Performance engineering | Query Store, DMVs, monitoring |
| 25 | Developer ecosystem | SSMS, Azure Data Studio alternatives, tools |
| 26 | Python integration | Building applications with SQL Server |
| 27 | Modern capabilities | JSON, vector data, AI-related features |
| 28 | Industry applications | Where SQL Server is used |
| 29 | Advantages and limitations | Honest engineering evaluation |
| 30 | Competitor comparison | SQL Server vs Oracle, PostgreSQL, MySQL |
| 31 | Engineering scenarios | Choosing SQL Server |
| 32 | Interview preparation | Technical questions |
| 33 | Practical challenges | Hands-on exercises |
| 34 | Glossary and checklist | Revision and completion |

---

# 01. 🌱 INTRODUCTION TO MICROSOFT SQL SERVER

## 1.1 What is Microsoft SQL Server?

**Microsoft SQL Server is a relational database management system (RDBMS) developed by Microsoft.**

It provides software for:

- Storing structured information.
- Retrieving records.
- Modifying data.
- Executing transactions.
- Managing concurrent users.
- Securing database objects.
- Backing up and recovering information.
- Processing analytical and transactional queries.

In simple words:

Imagine a university has 20,000 students.

It needs to store:

- Student details.
- Course registrations.
- Examination results.
- Attendance.
- Faculty information.
- Fee payments.

SQL Server can manage this information through a structured database.

### What does RDBMS mean?

RDBMS means Relational Database Management System.

A relational database organizes information into tables.

Example:

**STUDENTS**

| student_id | name | branch | semester |
|---:|---|---|---:|
| 101 | Aman | CSE | 3 |
| 102 | Rahul | ECE | 3 |
| 103 | Sneha | CSE | 5 |

A table contains rows and columns.

- Row = one record.
- Column = one attribute.
- Table = a structured collection of related records.

Tables can be connected using keys.

For example, a student's ID can connect the student table with an examination table.

### What makes SQL Server different?

SQL Server uses a Microsoft-developed extension of SQL called **Transact-SQL (T-SQL)**.

T-SQL adds programming and database-management capabilities to ordinary SQL.

It supports:

- Variables.
- Conditional statements.
- Loops.
- Stored procedures.
- Functions.
- Error handling.
- Transactions.
- Database administration commands.

We'll explore all of these.

## 1.2 What is a database engine?

A database engine is the software responsible for processing database operations.

It performs tasks such as:

1. Accepting database connections.
2. Understanding SQL statements.
3. Choosing execution strategies.
4. Reading and writing data.
5. Managing transactions.
6. Handling concurrent access.
7. Maintaining database consistency.

The SQL Server Database Engine is the central component of SQL Server.

Think of it as the actual machinery inside a factory.

The management interface is useful, but the engine performs the real work. 😂

---

# 02. 🕰️ HISTORY AND EVOLUTION

## 2.1 Where did SQL Server originate?

SQL Server's early development was connected to a collaboration between Microsoft, Sybase, and Ashton-Tate during the 1980s.

The early SQL Server product was released in 1989.

Microsoft later developed its own SQL Server product line.

Over the years, SQL Server evolved into a major enterprise database platform.

## 2.2 Important milestones

| Period | Development |
|---|---|
| 1980s | Initial collaborative development |
| 1989 | Early SQL Server release |
| 1990s | Microsoft expands its independent SQL Server platform |
| 2000 | SQL Server 2000 |
| 2005 | Major improvements to programmability and administration |
| 2008 | Expanded enterprise data management capabilities |
| 2012 | Always On availability technologies |
| 2014 | In-memory OLTP improvements |
| 2016 | JSON support and major security and analytics enhancements |
| 2017 | SQL Server becomes available on Linux |
| 2019 | Intelligent Query Processing improvements |
| 2022 | Continued cloud integration and intelligent processing |
| 2025 | SQL Server 2025 (17.x), including modern AI-oriented and vector capabilities |

### What does cross-platform mean?

Historically, SQL Server was strongly associated with Windows.

SQL Server 2017 introduced support for Linux.

Cross-platform availability means that supported SQL Server versions can run on more than one operating system.

However, not every SQL Server feature is available on every platform.

Always check the platform-specific feature matrix.

## 2.3 SQL Server 2025

Our technology study uses SQL Server 2025 as the current major reference generation.

Some important developments include:

- Native vector data type.
- Vector functions.
- Continued JSON capabilities.
- Query Store improvements.
- Intelligent Query Processing enhancements.
- Security improvements.
- AI-oriented database features.
- Improvements to developer tooling.

Older versions remain common in enterprises.

Therefore, when working with SQL Server, always identify the actual installed version before using a feature.

---

# 03. 🧱 DATABASE FUNDAMENTALS

Before entering the architecture, let's understand the foundation.

## 3.1 Primary key

A primary key uniquely identifies a record.

Example:

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Rahul |

`student_id` can be the primary key.

```sql
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100)
);
```

A primary key:

- Must uniquely identify each row.
- Cannot contain NULL.
- Can contain one or multiple columns.

A primary key containing multiple columns is called a composite primary key.

## 3.2 Foreign key

A foreign key establishes a relationship between tables.

```sql
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,

    FOREIGN KEY (CourseID)
        REFERENCES Courses(CourseID)
);
```

The foreign key ensures that a referenced course exists.

## 3.3 Normalization

Normalization organizes relational data to reduce unnecessary duplication and prevent data anomalies.

Suppose we store this:

| StudentID | Name | Course1 | Course2 |
|---|---|---|---|
| 101 | Aman | DBMS | OS |
| 102 | Rahul | DBMS | NULL |

This design becomes difficult to maintain when students can enroll in many courses.

A better design separates:

- Students.
- Courses.
- Enrollments.

### First Normal Form (1NF)

Each field contains a single value according to the relational design; repeating groups are eliminated.

### Second Normal Form (2NF)

The table is in 1NF, and every non-key attribute depends on the whole candidate key rather than only part of a composite key.

### Third Normal Form (3NF)

The table is in 2NF, and non-key attributes do not depend transitively on a candidate key.

These concepts are not exclusive to SQL Server. They are relational database principles.

## 3.4 What is ACID?

ACID describes four important transaction properties.

| Property | Meaning |
|---|---|
| Atomicity | All required operations succeed together or are rolled back |
| Consistency | Transactions preserve defined integrity rules |
| Isolation | Concurrent transactions follow defined interaction rules |
| Durability | Committed changes survive failures covered by the recovery design |

Imagine transferring ₹500.

```text
Account A: -500
Account B: +500
```

Both changes belong to one transaction.

If the second operation fails, the transaction should not leave the first operation committed as an incomplete transfer.

SQL Server supports transaction processing through its Database Engine.

---

# 04. 🎯 WHAT PROBLEMS DOES SQL SERVER SOLVE?

## 4.1 Transaction processing

SQL Server can handle business operations such as:

- Payment processing.
- Order placement.
- Inventory updates.
- Employee salary calculations.
- Account management.

These operations often require reliable transactions.

## 4.2 Concurrent users

Concurrency means multiple users or processes accessing the database during overlapping periods.

Example:

```text
User A ──────┐
User B ──────┤
User C ──────┼──── SQL SERVER
User D ──────┤
User E ──────┘
```

SQL Server uses locks, latches, and row-versioning mechanisms to manage concurrent work.

## 4.3 Data integrity

SQL Server provides constraints that enforce data rules.

Examples:

- Unique student IDs.
- Valid foreign-key relationships.
- Required values.
- Numeric limits.
- Check conditions.

## 4.4 Business analytics

SQL Server supports analytical operations such as:

- Aggregation.
- Reporting queries.
- Data warehousing.
- Columnstore processing.
- Integration with Microsoft analytics tools.

## 4.5 Enterprise application management

Organizations can use SQL Server as a database platform for business applications that need structured storage, transactions, security, and administration.

---

# 05. 🌍 SQL SERVER PRODUCT ECOSYSTEM

This section is important because Microsoft offers several products that sound similar.

Let's separate them.

## 5.1 SQL Server

SQL Server is the database platform that can be installed and managed in supported environments.

It can run on:

- Windows.
- Linux.
- Supported container environments.
- Virtual machines.
- Physical servers.

## 5.2 Azure SQL Database

Azure SQL Database is a managed relational database service in Microsoft Azure.

Managed means Microsoft handles much of the underlying infrastructure and database maintenance.

For example, users generally don't manage the operating system or physical database server in the same way as a self-managed SQL Server installation.

It is designed for cloud database workloads.

## 5.3 Azure SQL Managed Instance

Azure SQL Managed Instance is a managed Azure service designed to provide broad SQL Server engine compatibility while reducing infrastructure administration.

It is particularly useful when migrating existing SQL Server workloads that need more instance-level compatibility than Azure SQL Database provides.

## 5.4 SQL Server on Azure Virtual Machines

This means SQL Server runs inside a virtual machine hosted by Azure.

You get cloud infrastructure but retain more operating-system and database-server control.

You are responsible for more administration than with fully managed Azure SQL Database.

## 5.5 SQL Server vs Azure SQL

| Area | SQL Server self-managed | Azure SQL Database |
|---|---|---|
| Infrastructure | You manage it | Microsoft manages most infrastructure |
| Operating system | You manage it | Abstracted from the customer |
| Database engine | SQL Server | SQL Server engine technology |
| Scaling | Infrastructure-dependent | Managed service options |
| Administration | More direct control | More managed operations |
| Deployment | On-premises, VM, supported containers | Azure managed service |

## 5.6 Other important Microsoft data products

### SQL Server Integration Services (SSIS)

SSIS is used for data integration and transformation.

It can move data between sources and destinations.

For example:

```text
CSV FILE
   |
   v
SSIS PACKAGE
   |
   v
TRANSFORM DATA
   |
   v
SQL SERVER TABLE
```

### SQL Server Analysis Services (SSAS)

SSAS provides analytical data models and analytical processing capabilities.

It supports workloads involving multidimensional and tabular models.

### SQL Server Reporting Services (SSRS)

SSRS historically provides paginated reporting capabilities.

Paginated reports are designed to display information in a structured, printable format.

Product packaging and deployment options have evolved; Power BI Report Server is relevant in the modern Microsoft reporting ecosystem.

### Power BI

Power BI is Microsoft's business intelligence platform.

It helps users analyze and visualize data through reports and dashboards.

### Important distinction

These products are related, but they are not interchangeable.

- Database Engine stores and processes database data.
- SSIS integrates and transforms data.
- SSAS provides analytical models.
- SSRS provides reporting capabilities.
- Power BI provides business intelligence and visualization.

---

# 06. 🧾 SQL SERVER EDITIONS AND LICENSING

SQL Server has multiple editions.

An edition determines the available features, capacity limits, and licensing conditions.

## 6.1 Express Edition

Express is a free edition intended for lightweight applications, development, and learning.

It has resource and database-size limitations.

For SQL Server 2025, Express has a maximum relational database size of 50 GB per database.

It is useful for:

- Small applications.
- Learning SQL Server.
- Development.
- Lightweight local projects.

## 6.2 Developer Edition

Developer editions are designed for development and testing.

SQL Server 2025 introduces:

- Enterprise Developer.
- Standard Developer.

Enterprise Developer includes Enterprise functionality for development and testing.

Standard Developer includes Standard functionality for development and testing.

**Developer editions are not licensed for production use.**

This distinction matters. A free development license is not permission to run the same edition in a commercial production environment.

## 6.3 Standard Edition

Standard Edition targets organizations needing enterprise database capabilities without the full Enterprise feature set.

It is suitable for many business applications.

## 6.4 Enterprise Edition

Enterprise Edition provides the broadest SQL Server feature set.

It is designed for demanding enterprise workloads requiring advanced performance, availability, security, and scalability capabilities.

## 6.5 Edition comparison

| Edition | Typical purpose | Cost model |
|---|---|---|
| Express | Small applications and learning | Free |
| Standard Developer | Development and testing | Free under development licensing |
| Enterprise Developer | Development and testing | Free under development licensing |
| Standard | Business production | Commercial |
| Enterprise | Advanced enterprise production | Commercial |

Licensing is not determined only by edition.

SQL Server licensing can involve:

- Per-core licensing.
- Server plus Client Access License (CAL) models where available.
- Subscription terms.
- Software Assurance.
- Virtualization rights.
- Cloud-specific terms.

Always check the current licensing guide and applicable agreement.

---

# 07. 🏛️ SQL SERVER ARCHITECTURE

Now we're entering the internal architecture.

Imagine a user executes:

```sql
SELECT *
FROM Students
WHERE StudentID = 101;
```

How does SQL Server process this request?

Let's understand the major components.

## 7.1 High-level architecture

```text
             CLIENT APPLICATION
                     |
                     v
              T-SQL REQUEST
                     |
                     v
             RELATIONAL ENGINE
                     |
          ┌──────────┴──────────┐
          |                     |
          v                     v
       PARSER               OPTIMIZER
          |                     |
          └──────────┬──────────┘
                     |
                     v
              QUERY EXECUTOR
                     |
                     v
               STORAGE ENGINE
                     |
          ┌──────────┴──────────┐
          |                     |
          v                     v
      BUFFER POOL          TRANSACTION LOG
          |                     |
          v                     v
      DATA FILES            LOG FILES
```

This is a conceptual diagram. Actual SQL Server internals involve additional subsystems and more complex execution paths.

## 7.2 What is the Relational Engine?

The Relational Engine is responsible for understanding and executing relational queries.

Its responsibilities include:

- Parsing SQL.
- Binding names to database objects.
- Optimizing queries.
- Generating execution plans.
- Coordinating query execution.

## 7.3 What is the Storage Engine?

The Storage Engine manages the physical and logical access to stored data.

It is responsible for operations such as:

- Reading data pages.
- Writing data pages.
- Managing indexes.
- Managing buffer-cache interactions.
- Handling storage-level operations.

## 7.4 What is TDS?

TDS stands for **Tabular Data Stream**.

It is the protocol used for communication between SQL Server clients and the database engine.

For example:

```text
Python Application
       |
       v
Database Driver
       |
       v
TDS Protocol
       |
       v
SQL SERVER
```

The driver packages requests and interprets responses using the protocol.

## 7.5 What is a SQL Server instance?

A SQL Server instance is an installed and running Database Engine environment.

An instance manages its own:

- Databases.
- Connections.
- Memory resources.
- Background work.
- Configuration.
- Security context.

One machine can host multiple SQL Server instances, subject to resource and deployment considerations.

## 7.6 Default instance vs named instance

A default instance uses the default instance identity on a machine.

A named instance has a specific name.

Example:

```text
SERVER01
```

Default instance.

```text
SERVER01\DEVELOPMENT
```

Named instance.

A named instance can help separate environments or workloads, although it does not automatically provide physical isolation.

## 7.7 Database vs instance

| Instance | Database |
|---|---|
| Running Database Engine environment | Logical database container |
| Manages connections and databases | Stores related objects and data |
| Has memory and process resources | Has data and transaction-log files |
| Can host multiple databases | Belongs to an instance in a self-managed SQL Server deployment |

---

# 08. 🧠 MEMORY ARCHITECTURE

Memory is essential for database performance.

SQL Server uses memory to reduce expensive storage operations.

## 8.1 What is Buffer Pool?

The Buffer Pool is the memory area used to cache database pages.

A page read from a database file can be stored in memory.

If another query needs the same page, SQL Server may reuse the cached copy.

This reduces physical disk I/O.

## 8.2 What is a buffer?

A buffer is an in-memory representation of a database page.

SQL Server's standard database pages are 8 KB.

The buffer pool manages these pages.

## 8.3 Logical read vs physical read

A logical read occurs when SQL Server accesses a page through the buffer cache.

A physical read occurs when the required page must be read from storage into memory.

Example:

```text
Query requests a page
        |
        v
Check Buffer Pool
        |
    ┌───┴───┐
    |       |
  Found   Missing
    |       |
    v       v
 Use RAM  Read from disk
```

A query that performs many logical reads may still be inefficient even if it performs few physical reads.

## 8.4 Dirty pages

A dirty page is a cached database page that has been modified in memory but not yet written to the corresponding datafile.

SQL Server eventually writes dirty pages to persistent storage.

This operation is managed by background processes such as the Lazy Writer and Checkpoint processes.

## 8.5 Plan Cache

SQL Server can cache compiled execution plans.

Why?

Compiling and optimizing a query requires work.

If an eligible statement is executed repeatedly, plan reuse can reduce repeated compilation overhead.

However, a cached plan is not guaranteed to remain suitable for every parameter value or data distribution.

## 8.6 Memory Grants

Some query operators need additional memory for operations such as:

- Sorting.
- Hash joins.
- Hash aggregation.

SQL Server requests memory grants for these operations.

An insufficient grant may cause operations to spill to tempdb.

An excessive grant may reduce the memory available for other queries.

## 8.7 Columnstore memory

Columnstore processing uses memory for operations such as compression, segment processing, and analytical query execution.

Its memory requirements differ from ordinary rowstore workloads.

## 8.8 Memory architecture summary

```text
             SQL SERVER MEMORY
                    |
        ┌───────────┼───────────┐
        |           |           |
        v           v           v
   Buffer Pool   Plan Cache   Query Memory
        |           |           |
    Data Pages   Plans       Sort / Hash
```

SQL Server manages memory dynamically within its configured limits.

Administrators can configure memory limits to prevent SQL Server from consuming memory needed by the operating system and other applications.

---

# 09. ⚙️ PROCESS ARCHITECTURE AND SQLOS

## 9.1 What is SQLOS?

SQLOS is the internal operating-system abstraction and resource-management layer used by SQL Server.

It helps SQL Server manage:

- Scheduling.
- Workers.
- Memory.
- I/O.
- Synchronization.
- Other internal resources.

Think of it as a miniature resource-management environment designed for the Database Engine.

## 9.2 What is a scheduler?

A scheduler manages work assigned to a SQL Server execution environment.

SQL Server uses cooperative scheduling mechanisms.

A scheduler coordinates workers so that tasks can use CPU resources.

## 9.3 What is a worker?

A worker is an execution resource that performs database work.

For example, a worker may execute part of a query.

## 9.4 What is a task?

A task represents a unit of work scheduled for execution.

A worker executes tasks.

The relationship can be understood as:

```text
SQL REQUEST
    |
    v
TASK
    |
    v
WORKER
    |
    v
SCHEDULER
    |
    v
CPU EXECUTION
```

This is simplified. SQL Server has additional execution and scheduling details.

## 9.5 What is a session?

A session represents a client's logical connection context to SQL Server.

A session can have:

- Login information.
- Session settings.
- Transaction state.
- Request information.

## 9.6 What is a request?

A request is an operation being executed within a session.

A single session can execute multiple requests over its lifetime.

## 9.7 Background tasks

SQL Server uses background workers for internal activities.

Examples include:

- Checkpoint.
- Lazy Writer.
- Log Writer.
- Recovery.
- Monitoring.
- Cleanup.

Their exact implementation and names can differ across versions and configurations.

---

# 10. 💾 STORAGE ARCHITECTURE

This is one of the most important SQL Server topics.

SQL Server stores database information in files.

The major file categories are:

1. Data files.
2. Transaction log files.

## 10.1 MDF file

MDF means the primary database data file.

It stores database objects and data.

Example:

```text
University.mdf
```

A database generally has one primary data file.

## 10.2 NDF file

NDF means a secondary data file.

A database can have additional secondary data files.

They can be organized into filegroups.

Example:

```text
University.mdf
University_Archive.ndf
University_Indexes.ndf
```

## 10.3 LDF file

LDF means a transaction log file.

It stores transaction log records.

These records help SQL Server recover database changes.

Example:

```text
University_log.ldf
```

### Data files vs log files

| Data file | Transaction log file |
|---|---|
| Stores database pages | Stores log records |
| Uses MDF/NDF extensions conventionally | Uses LDF conventionally |
| Contains table and index structures | Contains transaction history needed for recovery |
| Organized through pages and extents | Organized through log records and virtual log files |

## 10.4 What is a filegroup?

A filegroup is a logical container used to organize database data files.

Example:

```text
UNIVERSITY DATABASE
        |
        ├── PRIMARY FILEGROUP
        |       |
        |       └── University.mdf
        |
        ├── ARCHIVE FILEGROUP
        |       |
        |       └── Archive.ndf
        |
        └── INDEX FILEGROUP
                |
                └── Indexes.ndf
```

Filegroups help organize storage and support certain backup and administration strategies.

They do not automatically guarantee better performance.

## 10.5 What is a page?

A page is the fundamental storage unit used by SQL Server for database data.

A standard SQL Server database page is 8 KB.

Pages contain information such as:

- Table rows.
- Index entries.
- Allocation metadata.
- Other internal structures.

SQL Server performs data-file I/O at the page level.

## 10.6 What is an extent?

An extent is a group of eight physically contiguous 8 KB pages.

Therefore:

```text
1 Page   = 8 KB
1 Extent = 8 × 8 KB
         = 64 KB
```

SQL Server uses extents to manage storage allocation efficiently.

## 10.7 Types of extents

### Uniform extent

All eight pages belong to one object.

### Mixed extent

Pages can belong to different objects.

Modern SQL Server versions generally use uniform extent allocation for user database allocations, with specific exceptions for allocation structures.

## 10.8 Storage hierarchy

```text
DATABASE
   |
   v
FILEGROUP
   |
   v
DATA FILE
   |
   v
EXTENT
   |
   v
PAGE
   |
   v
ROW / INDEX DATA
```

## 10.9 What is a heap?

A heap is a table that does not have a clustered index.

Rows are stored in data pages without the ordering structure provided by a clustered index.

A heap can still have nonclustered indexes.

## 10.10 What is a clustered table?

A clustered table has a clustered index.

Its leaf-level index pages contain the table's data rows.

There can be only one clustered index per table because the table's rows can have only one clustered index organization.

## 10.11 What is a row?

A row represents one record in a table.

SQL Server stores row data within database pages.

Rows may also involve additional storage structures for large values or overflow data.

---

# 11. 🗃️ SQL SERVER SYSTEM DATABASES

SQL Server creates system databases that support the instance.

Let's understand the four most important ones.

## 11.1 master

The master database stores instance-level metadata and configuration information.

It includes information about:

- Logins.
- Database identities.
- System configuration.
- Database file locations.
- Other instance metadata.

If master is damaged, the SQL Server instance can be seriously affected.

## 11.2 model

The model database acts as a template for newly created databases.

When SQL Server creates a database, it uses model as part of the initialization process.

## 11.3 msdb

The msdb database stores information used by SQL Server Agent and other management components.

Examples include:

- Scheduled jobs.
- Job history.
- Backup and restore history.
- Maintenance plans.
- Database Mail configuration information.

## 11.4 tempdb

tempdb is a temporary system database.

It stores temporary working information used by SQL Server.

Examples:

- Temporary tables.
- Table variables and internal work structures.
- Sort operations.
- Hash operations.
- Intermediate query results.
- Row-versioning information in supported configurations.

### Why is tempdb important?

Imagine a query needs to sort millions of records.

The operation may require more memory than the available memory grant.

SQL Server may spill intermediate work to tempdb.

If tempdb is poorly configured or heavily contended, query performance can suffer.

### Temporary table example

```sql
CREATE TABLE #TemporaryStudents (
    StudentID INT,
    StudentName VARCHAR(100)
);

INSERT INTO #TemporaryStudents
VALUES (101, 'Aman');

SELECT *
FROM #TemporaryStudents;
```

The `#` indicates a local temporary table.

SQL Server manages its lifetime and storage through tempdb.

## 11.5 System database summary

| Database | Purpose |
|---|---|
| master | Instance-level metadata |
| model | Template for new databases |
| msdb | Jobs, schedules, history, and management information |
| tempdb | Temporary and internal working data |

System databases should be included in appropriate backup and recovery planning.

---

# 12. 🔄 TRANSACTION ARCHITECTURE

Let's understand how SQL Server protects data during transactions.

## 12.1 What is a transaction?

A transaction is a logical group of database operations.

Example:

```sql
BEGIN TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 500
WHERE AccountID = 101;

UPDATE Accounts
SET Balance = Balance + 500
WHERE AccountID = 102;

COMMIT TRANSACTION;
```

Both updates belong to one transaction.

## 12.2 COMMIT

COMMIT makes the transaction's changes permanent according to the database's transaction and durability configuration.

```sql
COMMIT TRANSACTION;
```

## 12.3 ROLLBACK

ROLLBACK reverses uncommitted transaction changes.

```sql
ROLLBACK TRANSACTION;
```

## 12.4 SAVE TRANSACTION

SQL Server supports named savepoints within transactions.

```sql
BEGIN TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 100
WHERE AccountID = 101;

SAVE TRANSACTION BeforeSecondUpdate;

UPDATE Accounts
SET Balance = Balance + 100
WHERE AccountID = 102;

ROLLBACK TRANSACTION BeforeSecondUpdate;

COMMIT TRANSACTION;
```

A savepoint rollback does not end the entire transaction.

## 12.5 Transaction log

The transaction log records changes needed to support transaction recovery.

SQL Server uses write-ahead logging.

### What is Write-Ahead Logging?

Write-Ahead Logging (WAL) means the relevant log records must be made durable before modified data pages are written to the data files.

This allows SQL Server to recover database state after failures.

Simplified:

```text
UPDATE DATA
     |
     v
CHANGE IN MEMORY
     |
     v
GENERATE LOG RECORDS
     |
     v
FLUSH REQUIRED LOG
     |
     v
COMMIT COMPLETES
     |
     v
DATA PAGE WRITTEN LATER
```

The actual commit process depends on the transaction and durability configuration.

## 12.6 Log Writer

The Log Writer component flushes transaction log records from memory to the transaction log file.

It is critical to transaction durability.

## 12.7 Checkpoint

A checkpoint helps reduce the amount of recovery work required after a failure.

It coordinates writing dirty pages to data files and records checkpoint information in the transaction log.

A checkpoint does not replace transaction logging.

## 12.8 Recovery phases

After a crash, SQL Server performs recovery using the transaction log.

Conceptually, recovery includes:

1. Analysis.
2. Redo.
3. Undo.

### Analysis

Determines the database state and relevant transactions at the recovery point.

### Redo

Reapplies logged changes that need to be reflected in database pages.

### Undo

Reverses incomplete transactions that were not committed.

This is how SQL Server restores transactional consistency.

---

# 13. 💻 TRANSACT-SQL (T-SQL)

Now we start programming.

SQL Server uses T-SQL.

T-SQL extends SQL with procedural and administrative capabilities.

## 13.1 SQL vs T-SQL

SQL is the standard declarative language family used by relational databases.

T-SQL is Microsoft's extension with additional syntax and functionality.

It includes:

- Variables.
- Control flow.
- Error handling.
- Stored procedures.
- Functions.
- Transaction commands.
- System administration statements.

## 13.2 SQL statement categories

### DDL — Data Definition Language

Defines database structures.

```sql
CREATE
ALTER
DROP
TRUNCATE
```

Example:

```sql
CREATE TABLE Students (
    StudentID INT,
    StudentName VARCHAR(100)
);
```

### DML — Data Manipulation Language

Changes table data.

```sql
INSERT
UPDATE
DELETE
MERGE
```

Example:

```sql
INSERT INTO Students
VALUES (101, 'Aman');
```

### DQL — Data Query Language

Common educational classification for retrieval statements.

```sql
SELECT
```

### DCL — Data Control Language

Manages permissions.

```sql
GRANT
REVOKE
DENY
```

### TCL — Transaction Control Language

Manages transactions.

```sql
BEGIN TRANSACTION
COMMIT
ROLLBACK
SAVE TRANSACTION
```

## 13.3 Creating a database

```sql
CREATE DATABASE UniversityDB;
```

Select it:

```sql
USE UniversityDB;
```

`USE` changes the current database context for the connection.

## 13.4 Creating a table

```sql
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    Branch VARCHAR(30),
    Semester INT
);
```

## 13.5 Inserting data

```sql
INSERT INTO Students
(StudentID, StudentName, Email, Branch, Semester)
VALUES
(101, 'Aman', 'aman@example.com', 'CSE', 3);
```

Insert multiple records:

```sql
INSERT INTO Students
(StudentID, StudentName, Email, Branch, Semester)
VALUES
(102, 'Rahul', 'rahul@example.com', 'ECE', 3),
(103, 'Sneha', 'sneha@example.com', 'CSE', 5),
(104, 'Priya', 'priya@example.com', 'IT', 4);
```

## 13.6 Retrieving records

```sql
SELECT *
FROM Students;
```

Select particular columns:

```sql
SELECT StudentID, StudentName
FROM Students;
```

## 13.7 Filtering

```sql
SELECT *
FROM Students
WHERE Branch = 'CSE';
```

Multiple conditions:

```sql
SELECT *
FROM Students
WHERE Branch = 'CSE'
AND Semester = 3;
```

## 13.8 Sorting

```sql
SELECT *
FROM Students
ORDER BY Semester ASC;
```

Ascending order:

```sql
ORDER BY Semester ASC;
```

Descending order:

```sql
ORDER BY Semester DESC;
```

## 13.9 Updating

```sql
UPDATE Students
SET Semester = 4
WHERE StudentID = 101;
```

Always understand the WHERE condition before executing an UPDATE.

Without WHERE, every row may be updated.

## 13.10 Deleting

```sql
DELETE FROM Students
WHERE StudentID = 104;
```

Without WHERE, all rows are deleted.

## 13.11 Aggregate functions

Aggregate functions calculate summaries over sets of rows.

```sql
SELECT COUNT(*)
FROM Students;
```

```sql
SELECT AVG(Semester)
FROM Students;
```

```sql
SELECT MAX(Semester)
FROM Students;
```

```sql
SELECT MIN(Semester)
FROM Students;
```

```sql
SELECT SUM(Semester)
FROM Students;
```

## 13.12 GROUP BY

Groups rows by one or more columns.

```sql
SELECT Branch, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Branch;
```

## 13.13 HAVING

Filters grouped results.

```sql
SELECT Branch, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Branch
HAVING COUNT(*) > 1;
```

WHERE filters individual rows before grouping.

HAVING filters groups after grouping.

## 13.14 JOIN operations

A JOIN combines data from multiple tables using a relationship or matching condition.

Create courses:

```sql
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100)
);
```

Create enrollments:

```sql
CREATE TABLE Enrollments (
    StudentID INT,
    CourseID INT
);
```

### INNER JOIN

Returns matching records.

```sql
SELECT
    s.StudentName,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentID = e.StudentID
INNER JOIN Courses c
    ON e.CourseID = c.CourseID;
```

### LEFT JOIN

Returns all rows from the left table and matching rows from the right table.

```sql
SELECT
    s.StudentName,
    e.CourseID
FROM Students s
LEFT JOIN Enrollments e
    ON s.StudentID = e.StudentID;
```

### RIGHT JOIN

Returns all rows from the right table and matching rows from the left table.

### FULL OUTER JOIN

Returns matched and unmatched rows from both tables.

### CROSS JOIN

Produces combinations of rows from both inputs.

Three rows joined with four rows can produce twelve combinations.

## 13.15 Subqueries

A subquery is a query nested inside another query.

```sql
SELECT StudentName
FROM Students
WHERE Semester = (
    SELECT MAX(Semester)
    FROM Students
);
```

The inner query calculates the maximum semester.

The outer query finds the students having that semester.

## 13.16 Common Table Expressions

A Common Table Expression (CTE) is a named query expression defined using WITH.

It can make complex queries easier to understand.

```sql
WITH CSEStudents AS (
    SELECT *
    FROM Students
    WHERE Branch = 'CSE'
)
SELECT *
FROM CSEStudents;
```

A CTE is not automatically a permanently stored table.

Its scope is the statement that follows its definition.

## 13.17 Window functions

Window functions calculate values across a set of related rows without collapsing the result into one row per group.

Example:

```sql
SELECT
    StudentName,
    Branch,
    Semester,
    ROW_NUMBER() OVER (
        PARTITION BY Branch
        ORDER BY Semester DESC
    ) AS RowNumber
FROM Students;
```

### ROW_NUMBER

Assigns a unique sequential number within the window.

### RANK

Assigns ranking values while leaving gaps after ties.

### DENSE_RANK

Assigns ranking values without gaps after ties.

### PARTITION BY

Divides rows into groups for window calculations.

### ORDER BY

Defines the order used inside the window.

Window functions are widely used in analytics and reporting.

## 13.18 Variables

T-SQL supports variables.

```sql
DECLARE @StudentID INT;

SET @StudentID = 101;

SELECT *
FROM Students
WHERE StudentID = @StudentID;
```

The `@` symbol identifies a local variable.

## 13.19 Conditional statements

```sql
DECLARE @Marks INT = 85;

IF @Marks >= 40
BEGIN
    PRINT 'Pass';
END
ELSE
BEGIN
    PRINT 'Fail';
END;
```

## 13.20 Loops

T-SQL supports WHILE loops.

```sql
DECLARE @Counter INT = 1;

WHILE @Counter <= 5
BEGIN
    PRINT @Counter;

    SET @Counter = @Counter + 1;
END;
```

Loops are useful for certain procedural operations, but set-based SQL is usually preferable for operations that can be expressed over many rows.

## 13.21 What is GO?

`GO` is a batch separator recognized by tools such as SQL Server Management Studio and sqlcmd.

It is not a T-SQL statement sent directly to the Database Engine.

Example:

```sql
CREATE DATABASE UniversityDB;
GO

USE UniversityDB;
GO
```

The client tool splits the script into batches at GO.

## 13.22 Stored procedures

A stored procedure is a named database routine containing SQL statements and procedural logic.

Example:

```sql
CREATE PROCEDURE GetStudent
    @StudentID INT
AS
BEGIN
    SELECT *
    FROM Students
    WHERE StudentID = @StudentID;
END;
GO
```

Execute it:

```sql
EXEC GetStudent @StudentID = 101;
```

Benefits:

- Reusable database logic.
- Centralized operations.
- Parameterized execution.
- Permission management.
- Application/database separation.

## 13.23 Functions

A function returns a value or a table, depending on its type.

Example:

```sql
CREATE FUNCTION GetStudentCount()
RETURNS INT
AS
BEGIN
    DECLARE @Total INT;

    SELECT @Total = COUNT(*)
    FROM Students;

    RETURN @Total;
END;
GO
```

Use it:

```sql
SELECT dbo.GetStudentCount();
```

## 13.24 Triggers

A trigger executes automatically in response to specified database events.

Example:

```sql
CREATE TRIGGER trg_StudentInsert
ON Students
AFTER INSERT
AS
BEGIN
    PRINT 'Student inserted';
END;
GO
```

SQL Server uses logical `inserted` and `deleted` tables inside DML triggers.

These represent rows affected by the triggering statement.

Important: A single INSERT statement can insert multiple rows. Write triggers to handle sets of rows rather than assuming one row per execution.

## 13.25 Error handling

T-SQL supports TRY...CATCH.

```sql
BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE Students
    SET Semester = 4
    WHERE StudentID = 101;

    COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
```

This helps handle errors and perform rollback when necessary.

---

# 14. 🧬 DATA TYPES AND CONSTRAINTS

A data type defines the kind of value a column can store.

## 14.1 Integer types

| Type | Description |
|---|---|
| TINYINT | Small non-negative integer |
| SMALLINT | Small signed integer |
| INT | Standard signed integer |
| BIGINT | Large signed integer |

Example:

```sql
StudentID INT;
```

## 14.2 Decimal and numeric

Used for precise decimal values.

```sql
Price DECIMAL(10,2);
```

This means:

- Precision = 10 digits.
- Scale = 2 digits after the decimal point.

Use DECIMAL or NUMERIC for values requiring exact decimal arithmetic, such as money-related calculations.

## 14.3 Floating-point

`FLOAT` and `REAL` store approximate numeric values.

They are useful for scientific or engineering calculations where approximate representation is acceptable.

They are generally not appropriate for exact financial calculations.

## 14.4 Character types

- CHAR: fixed-length non-Unicode text.
- VARCHAR: variable-length non-Unicode text.
- NCHAR: fixed-length Unicode text.
- NVARCHAR: variable-length Unicode text.

Example:

```sql
StudentName NVARCHAR(100);
```

The `N` prefix in Unicode string literals is useful when storing Unicode text:

```sql
INSERT INTO Students(StudentName)
VALUES (N'नमस्ते');
```

## 14.5 Date and time

Important types:

- DATE.
- TIME.
- DATETIME.
- DATETIME2.
- DATETIMEOFFSET.
- SMALLDATETIME.

`DATETIME2` is generally preferred over the older DATETIME for new applications because it provides a broader date range and configurable fractional-second precision.

`DATETIMEOFFSET` stores date/time with an offset from UTC.

## 14.6 Binary data

- BINARY.
- VARBINARY.
- VARBINARY(MAX).

These store binary values.

## 14.7 Large objects

`VARCHAR(MAX)` and `NVARCHAR(MAX)` can store large character values.

`VARBINARY(MAX)` can store large binary values.

## 14.8 UNIQUEIDENTIFIER

Stores a GUID.

GUID means Globally Unique Identifier.

Example:

```sql
DECLARE @ID UNIQUEIDENTIFIER = NEWID();

SELECT @ID;
```

A GUID is often used as an identifier across distributed systems.

However, random GUID clustered keys can create index fragmentation and page-split concerns. Choose identifier strategy based on the workload.

## 14.9 Constraints

Constraints enforce rules.

| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Unique row identifier |
| FOREIGN KEY | Enforces reference integrity |
| UNIQUE | Prevents duplicate key values |
| NOT NULL | Prevents missing values |
| CHECK | Enforces a condition |
| DEFAULT | Supplies a default value |

Example:

```sql
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(150) UNIQUE,
    Salary DECIMAL(12,2)
        CHECK (Salary >= 0),
    Department NVARCHAR(50)
        DEFAULT 'General'
);
```

---

# 15. 🔎 INDEXING IN SQL SERVER

Indexes help SQL Server find records efficiently.

Imagine a book with 1,000 pages.

Instead of reading every page, you use the index.

Database indexes serve a similar purpose.

## 15.1 Clustered index

A clustered index organizes the table's data rows according to its index key structure.

Its leaf level contains the table data.

A table can have only one clustered index.

Example:

```sql
CREATE CLUSTERED INDEX IX_Students_ID
ON Students(StudentID);
```

A clustered index is not simply a separate copy of the table. It defines the table's data organization.

## 15.2 Nonclustered index

A nonclustered index is a separate index structure containing key values and row locators.

Example:

```sql
CREATE NONCLUSTERED INDEX IX_Students_Branch
ON Students(Branch);
```

The row locator identifies where the corresponding data can be found.

For a clustered table, the clustered key is used as the row locator in a nonclustered index.

For a heap, a RID is used.

RID means Row Identifier.

## 15.3 Composite index

An index containing multiple key columns.

```sql
CREATE INDEX IX_Students_Branch_Semester
ON Students(Branch, Semester);
```

The key-column order matters.

An index beginning with Branch is naturally useful for queries that filter on Branch.

## 15.4 Covering index

A covering index contains all the columns needed by a particular query, either as index keys or included columns.

Example:

```sql
CREATE INDEX IX_Students_Branch
ON Students(Branch)
INCLUDE (StudentName, Semester);
```

The INCLUDE clause adds non-key columns at the leaf level.

It can reduce the need for additional table or clustered-index lookups.

## 15.5 Filtered index

A filtered index contains only rows satisfying a predicate.

Example:

```sql
CREATE INDEX IX_ActiveStudents
ON Students(StudentID)
WHERE IsActive = 1;
```

This can be useful when queries frequently target a specific subset of rows.

## 15.6 Columnstore index

A columnstore index stores data in a column-oriented format.

Instead of storing all columns together by row, it organizes column values into column segments.

This is useful for analytical workloads that scan large numbers of records but access relatively few columns.

### Rowstore vs columnstore

```text
ROWSTORE

Aman | CSE | 3
Rahul | ECE | 3
Sneha | CSE | 5


COLUMNSTORE

Names:     Aman, Rahul, Sneha
Branches:  CSE, ECE, CSE
Semesters: 3, 3, 5
```

Columnstore indexes can improve analytical processing through compression and efficient column scans.

## 15.7 Clustered columnstore index

A clustered columnstore index stores the table primarily in columnstore form.

It is useful for many data-warehouse workloads.

## 15.8 Nonclustered columnstore index

A nonclustered columnstore index provides a column-oriented representation alongside an underlying rowstore table.

It can support analytical queries over operational tables.

## 15.9 Index disadvantages

Indexes consume storage.

They must be maintained when relevant data changes.

Too many indexes can slow down:

- INSERT.
- UPDATE.
- DELETE.

An index is not automatically useful simply because a column appears in a WHERE clause.

Measure the workload and examine execution plans.

---

# 16. 🧠 QUERY PROCESSING ARCHITECTURE

Let's understand what happens when SQL Server receives a query.

```sql
SELECT StudentName
FROM Students
WHERE StudentID = 101;
```

## 16.1 Parsing

The parser checks SQL syntax.

It identifies the statement's structure.

## 16.2 Binding

Binding resolves names and references.

For example:

- Does the table exist?
- Does the column exist?
- Is the reference valid?
- Are the relevant permissions available?

## 16.3 Query optimization

The Query Optimizer evaluates possible execution strategies.

It uses estimates and statistics to select a plan.

## 16.4 Execution plan

An execution plan describes the operators and access methods SQL Server uses to execute the query.

Example:

```text
SELECT
  |
  v
CLUSTERED INDEX SEEK
```

This is an illustrative plan.

## 16.5 What is an index seek?

An index seek navigates an index to locate a relevant range or key.

It can be efficient when the predicate is selective and matches the index structure.

## 16.6 What is an index scan?

An index scan reads a range or the entirety of an index.

It may be appropriate when many rows are needed.

## 16.7 What is a table scan?

A table scan reads the relevant pages of a heap.

A full scan is not automatically bad. If a query needs a large portion of the table, scanning may be the cheapest option.

## 16.8 What is a nested loop join?

A nested loop join repeatedly searches one input using rows from another input.

It can be efficient when one input is small and the other has a useful access path.

## 16.9 What is a hash join?

A hash join builds a hash structure from one input and uses it to match rows from another input.

It is commonly useful for larger join workloads.

## 16.10 What is a merge join?

A merge join combines inputs ordered by the join keys.

It can be efficient when both inputs are already suitably ordered or can be efficiently ordered.

## 16.11 What are statistics?

Statistics describe data distribution.

For example:

- Number of rows.
- Distinct values.
- Value distribution.
- Density estimates.

The optimizer uses statistics to estimate the number of rows returned by operations.

Poor or stale statistics can lead to poor plan choices.

---

# 17. 🧾 EXECUTION PLANS AND QUERY STORE

## 17.1 What is an execution plan?

An execution plan is a representation of the operations SQL Server performs to execute a query.

It can show:

- Index seeks.
- Scans.
- Joins.
- Sorts.
- Filters.
- Aggregations.
- Data movement and other operators.

## 17.2 Estimated execution plan

An estimated plan is produced without actually executing the query.

In SSMS, you can request it using the estimated-plan command.

It helps inspect the optimizer's proposed strategy.

## 17.3 Actual execution plan

An actual execution plan includes runtime information collected during query execution.

It can reveal:

- Actual rows.
- Actual executions.
- Warnings.
- Runtime behavior.

The actual plan is often more useful when diagnosing a real query problem.

## 17.4 What is Query Store?

Query Store records query-related performance information over time.

It can capture:

- Query text.
- Execution plans.
- Runtime statistics.
- Plan changes.
- Performance history.

Why is this useful?

Imagine a query performed well yesterday but became slow after a deployment.

Query Store can help investigate whether the execution plan changed.

## 17.5 Plan regression

Plan regression occurs when a query begins performing worse after switching to a less suitable execution plan.

Query Store provides tools for investigating and managing certain plan-regression situations.

Plan forcing should be used carefully and monitored.

---

# 18. 🔒 CONCURRENCY, LOCKING, AND ISOLATION

Imagine two users attempt to modify the same bank account.

SQL Server must coordinate their actions.

## 18.1 What is locking?

A lock is a mechanism that controls access to a database resource.

SQL Server uses locks on resources such as:

- Rows or keys.
- Pages.
- Tables.
- Other internal resources.

## 18.2 Shared lock

A shared lock is commonly used to protect data being read under locking-based isolation.

Multiple compatible shared locks can coexist.

## 18.3 Exclusive lock

An exclusive lock protects a resource being modified.

It prevents incompatible operations from accessing that resource while the lock is held.

## 18.4 Update lock

An update lock is used in certain read-before-write scenarios to help reduce particular deadlock patterns.

## 18.5 Intent locks

Intent locks indicate that a transaction intends to acquire locks at a lower level within a hierarchy.

They help SQL Server coordinate locking across different resource granularities.

## 18.6 Lock escalation

Lock escalation occurs when SQL Server replaces many fine-grained locks with a coarser lock, such as a table lock, under supported conditions.

This can reduce lock-management overhead but may increase blocking.

## 18.7 What is a latch?

A latch protects internal in-memory structures from concurrent modification.

A lock primarily protects logical database resources.

A latch protects internal memory structures.

Do not confuse the two.

## 18.8 What is blocking?

Blocking occurs when one request must wait because another transaction holds an incompatible lock.

Example:

```text
Transaction A
     |
     v
Holds lock on Row 101
     |
     |
Transaction B
     |
     v
Needs Row 101
     |
     v
WAITING
```

Long-running transactions can create serious blocking problems.

## 18.9 What is a deadlock?

A deadlock occurs when transactions form a circular waiting dependency.

```text
Transaction A holds Resource 1
Transaction A waits for Resource 2

Transaction B holds Resource 2
Transaction B waits for Resource 1
```

SQL Server detects deadlocks and selects a victim transaction to roll back.

Applications must handle deadlock error 1205 and retry suitable operations safely.

## 18.10 Isolation levels

SQL Server supports:

### READ UNCOMMITTED

Allows reading uncommitted changes.

This can produce dirty reads.

### READ COMMITTED

Prevents dirty reads.

It is the default isolation level.

Depending on database configuration, it can use locking or row-versioning behavior.

### REPEATABLE READ

Holds relevant read locks until the transaction completes, preventing rows already read from being modified by another transaction.

It does not prevent every phantom-row scenario.

### SERIALIZABLE

Provides stronger isolation by protecting key ranges as needed.

It prevents phantom inserts into relevant ranges but can increase blocking.

### SNAPSHOT

Provides transaction-level consistency using row versions.

It requires the relevant database option to be enabled.

### READ COMMITTED SNAPSHOT

When enabled, READ COMMITTED uses statement-level row-versioned reads.

It reduces reader-writer blocking in suitable workloads.

## 18.11 Dirty read

A dirty read happens when a transaction reads data modified by another transaction that has not committed.

## 18.12 Non-repeatable read

A non-repeatable read occurs when a transaction reads the same row twice and gets different committed values because another transaction modified the row between reads.

## 18.13 Phantom read

A phantom read occurs when repeating a query returns additional or missing rows because another transaction inserted or deleted rows matching the query condition.

---

# 19. ⚙️ ADVANCED DATABASE FEATURES

## 19.1 Views

A view is a stored query that behaves like a virtual table.

```sql
CREATE VIEW CSEStudents AS
SELECT StudentID, StudentName
FROM Students
WHERE Branch = 'CSE';
```

Query:

```sql
SELECT *
FROM CSEStudents;
```

A conventional view does not automatically store an independent copy of its query results.

## 19.2 Indexed views

An indexed view is a view whose result is stored through an associated index.

It can improve selected workloads by storing precomputed results.

Indexed views have important requirements and restrictions.

They should not be treated as ordinary views with a free performance upgrade.

## 19.3 Sequences

A sequence generates numeric values.

```sql
CREATE SEQUENCE StudentSequence
START WITH 1
INCREMENT BY 1;
```

Use it:

```sql
SELECT NEXT VALUE FOR StudentSequence;
```

Sequence values are not guaranteed to be gap-free.

## 19.4 Identity columns

Identity columns generate numeric values automatically.

```sql
CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(100)
);
```

`IDENTITY(1,1)` means:

- Start at 1.
- Increment by 1.

Identity values are not guaranteed to be consecutive.

## 19.5 Synonyms

A synonym provides an alternative name for a database object.

```sql
CREATE SYNONYM StudentRecords
FOR dbo.Students;
```

It can simplify references but does not automatically grant permissions.

## 19.6 Partitioning

Partitioning divides a large table or index into smaller logical pieces.

Example:

```text
TRANSACTIONS
    |
    ├── Partition 2024
    ├── Partition 2025
    └── Partition 2026
```

Partitioning can help with:

- Large-table management.
- Data retention.
- Partition switching.
- Maintenance operations.
- Certain query patterns.

Partitioning does not automatically make every query faster.

## 19.7 Partition elimination

Partition elimination means SQL Server avoids accessing partitions that cannot contain the required rows.

Example:

```sql
SELECT *
FROM Transactions
WHERE TransactionDate >= '2026-01-01';
```

If the table is partitioned by date and the query is written appropriately, older partitions may be eliminated.

## 19.8 Full-Text Search

Full-Text Search supports linguistic searches over text columns.

It is different from ordinary B-tree indexing.

It can support:

- Word searches.
- Phrase searches.
- Prefix searches.
- Linguistic matching.
- Ranking of results.

It is useful for document and text-search workloads.

## 19.9 JSON support

SQL Server supports JSON-related operations.

JSON stands for JavaScript Object Notation.

It is a text-based data interchange format.

Example:

```json
{
  "studentId": 101,
  "name": "Aman",
  "branch": "CSE"
}
```

SQL Server provides functions such as:

- `ISJSON`.
- `JSON_VALUE`.
- `JSON_QUERY`.
- `JSON_MODIFY`.
- `OPENJSON`.

Example:

```sql
DECLARE @Data NVARCHAR(MAX) =
N'{
    "studentId": 101,
    "name": "Aman",
    "branch": "CSE"
}';

SELECT JSON_VALUE(@Data, '$.name');
```

This returns the name value.

JSON is useful for semi-structured data, but it does not automatically replace relational schema design.

---

# 20. 🔐 SECURITY ARCHITECTURE

Database security protects information from unauthorized access and modification.

## 20.1 Authentication

Authentication verifies who is connecting.

SQL Server supports:

- Windows Authentication.
- SQL Server Authentication.
- Microsoft Entra authentication in supported environments and products.

## 20.2 Windows Authentication

Uses Windows identity and authentication mechanisms.

It is commonly used in Windows-based enterprise environments.

## 20.3 SQL Server Authentication

Uses SQL Server-managed login credentials.

Example:

```text
Login: app_user
Password: ********
```

## 20.4 Authorization

Authorization determines which operations an authenticated identity can perform.

## 20.5 Logins vs users

A login is an instance-level security principal used to authenticate to SQL Server.

A database user is a database-level security principal that maps to a login or another supported identity mechanism.

Simplified:

```text
LOGIN
  |
  v
DATABASE USER
  |
  v
DATABASE PERMISSIONS
```

A login can be granted access to multiple databases through appropriate database users and permissions.

## 20.6 Roles

Roles group permissions.

Examples:

- `db_datareader`.
- `db_datawriter`.
- `db_owner`.

Avoid granting `db_owner` simply because an application needs to read and write records.

Use least privilege.

## 20.7 GRANT, DENY, REVOKE

GRANT gives permission.

DENY explicitly denies permission.

REVOKE removes a previously granted or denied permission entry.

Example:

```sql
GRANT SELECT
ON dbo.Students
TO app_reader;
```

## 20.8 Row-Level Security

Row-Level Security (RLS) restricts which rows a user can access.

For example:

An employee may only view records belonging to their department.

RLS uses security policies and predicate functions.

## 20.9 Dynamic Data Masking

Dynamic Data Masking changes how selected data is presented to users without changing the stored underlying value.

For example:

A phone number may be partially masked.

It is not a replacement for proper authorization or encryption.

## 20.10 Transparent Data Encryption

Transparent Data Encryption (TDE) encrypts supported database files at rest.

It helps protect datafiles and backup files from certain forms of unauthorized access.

Key management is critical.

## 20.11 Always Encrypted

Always Encrypted is designed to protect sensitive column data from certain exposure risks, including database administrators who should not access plaintext values.

Encryption and decryption can occur in the client application using supported drivers and key-management arrangements.

It has feature and query limitations.

## 20.12 Auditing

SQL Server auditing can record selected database and server activities.

It helps with:

- Security monitoring.
- Compliance.
- Investigation.
- Accountability.

---

# 21. 🛡️ HIGH AVAILABILITY AND DISASTER RECOVERY

Let's imagine a database server suddenly fails.

A company cannot simply tell customers:

"Sorry, our server is sleeping. Come back tomorrow." 😂

High availability and disaster recovery help organizations plan for these situations.

## 21.1 High availability

High availability means designing systems to minimize downtime.

## 21.2 Disaster recovery

Disaster recovery focuses on restoring service after a major failure.

It may involve a separate site, region, or environment.

## 21.3 Failover Cluster Instance

A Failover Cluster Instance (FCI) is a SQL Server installation configured across Windows Server Failover Cluster nodes.

It uses shared storage.

Conceptually:

```text
          SQL SERVER SERVICE
                  |
          ┌───────┴───────┐
          |               |
          v               v
        NODE A          NODE B
          |               |
          └───────┬───────┘
                  |
             SHARED STORAGE
```

If the active node fails, the SQL Server instance can start on another eligible cluster node.

FCI protects against certain server or node failures.

It does not create an independent copy of the database on separate storage.

## 21.4 Always On Availability Groups

Availability Groups are a major SQL Server high-availability and disaster-recovery feature.

An Availability Group protects a set of selected user databases.

Conceptually:

```text
              APPLICATION
                   |
                   v
             PRIMARY REPLICA
                   |
              REDO STREAM
                   |
          ┌────────┴────────┐
          |                 |
          v                 v
      SECONDARY A       SECONDARY B
```

### Primary replica

Hosts the primary databases and accepts normal read-write workload.

### Secondary replica

Maintains copies of the availability databases through redo processing.

Secondary replicas can support certain read-only workloads and backup operations depending on configuration and licensing.

## 21.5 Synchronous commit

In synchronous-commit mode, the primary waits for required acknowledgement from the synchronous secondary according to the configured commit behavior.

This can help minimize data loss during supported automatic failover scenarios.

It can add transaction latency.

## 21.6 Asynchronous commit

In asynchronous-commit mode, the primary does not wait for the secondary to harden every transaction's log record before acknowledging the commit to the application.

This reduces dependency on secondary acknowledgement but can result in data loss if the primary fails before the secondary receives the relevant log records.

## 21.7 Automatic failover

Automatic failover can occur under supported configurations when the primary becomes unavailable and the secondary is synchronized and eligible.

## 21.8 Manual failover

A planned failover is initiated by an administrator.

It is used for maintenance and controlled role transitions.

## 21.9 FCI vs Availability Groups

| Feature | FCI | Availability Group |
|---|---|---|
| Main purpose | Instance-level availability | Database-level availability and DR |
| Storage | Shared storage | Separate database copies on replicas |
| Failover unit | SQL Server instance | Availability replica |
| Secondary database copy | Same shared database storage | Maintained through log replication |
| Read scale | Not the primary purpose | Supported by suitable secondary replicas |

These technologies can be combined in more complex architectures.

## 21.10 Log shipping

Log shipping periodically backs up transaction logs from a primary database and restores them on a secondary database.

It is useful for certain disaster-recovery and reporting scenarios.

It is not the same as synchronous replication.

## 21.11 Replication

SQL Server replication distributes data and database objects between systems.

Important types include:

- Snapshot replication.
- Transactional replication.
- Merge replication.

### Snapshot replication

Copies a snapshot of selected data and objects.

### Transactional replication

Distributes changes from a publisher to subscribers.

### Merge replication

Allows supported changes at multiple locations to be synchronized through merge processes.

Replication is not automatically a high-availability solution or a replacement for backups.

---

# 22. 💾 BACKUP AND RECOVERY

Backups protect data against loss.

SQL Server provides multiple backup types.

## 22.1 Full backup

A full backup contains the database data required to restore that backup.

Example:

```sql
BACKUP DATABASE UniversityDB
TO DISK = 'C:\SQLBackups\UniversityDB_Full.bak'
WITH INIT;
```

`WITH INIT` overwrites the target backup media set according to the backup configuration.

Be careful: it can overwrite existing backup content in the destination file.

## 22.2 Differential backup

A differential backup contains changes made since the most recent relevant full backup.

Example:

```sql
BACKUP DATABASE UniversityDB
TO DISK = 'C:\SQLBackups\UniversityDB_Diff.bak'
WITH DIFFERENTIAL;
```

## 22.3 Transaction log backup

A transaction log backup captures log records needed for supported point-in-time recovery.

It requires a recovery model that supports log backups.

Example:

```sql
BACKUP LOG UniversityDB
TO DISK = 'C:\SQLBackups\UniversityDB_Log.trn';
```

## 22.4 Recovery models

SQL Server supports three recovery models.

### SIMPLE

SQL Server automatically reclaims log space after the required checkpoint conditions.

It does not support transaction log backups for point-in-time recovery.

### FULL

Supports transaction log backups and point-in-time recovery when the required backup chain is maintained.

### BULK_LOGGED

Reduces logging for certain bulk operations under supported conditions.

It still requires careful backup planning.

## 22.5 Backup chain

A backup chain is the sequence of backups and logs required to restore a database to a target point.

For example:

```text
FULL BACKUP
     |
     v
DIFFERENTIAL BACKUP
     |
     v
LOG BACKUP 1
     |
     v
LOG BACKUP 2
     |
     v
LOG BACKUP 3
```

The actual restore sequence depends on the backup chain and target recovery time.

## 22.6 Restore

Example:

```sql
RESTORE DATABASE UniversityDB
FROM DISK = 'C:\SQLBackups\UniversityDB_Full.bak'
WITH NORECOVERY;
```

`NORECOVERY` leaves the database in a state where additional backups can be applied.

Finish recovery:

```sql
RESTORE DATABASE UniversityDB
WITH RECOVERY;
```

## 22.7 Point-in-time recovery

Point-in-time recovery restores a database to a specific time within the available log backup chain.

Example:

An accidental deletion occurred at 10:30.

You may want to recover the database to 10:29.

SQL Server supports point-in-time restoration when the required backups, log chain, and recovery conditions are available.

## 22.8 Tail-log backup

A tail-log backup attempts to capture the remaining transaction log records before restoring a damaged database.

It can be important when recovering from failures.

Whether it is possible depends on the state of the database and log.

## 22.9 Backup verification

A backup file existing does not prove that your recovery plan works.

Use validation and test restores.

```sql
RESTORE VERIFYONLY
FROM DISK = 'C:\SQLBackups\UniversityDB_Full.bak';
```

This checks certain backup integrity properties.

It does not replace a real restore test.

**Production rule:** A backup strategy is incomplete until recovery has been tested.

---

# 23. ⚡ PERFORMANCE ENGINEERING AND MONITORING

Now let's talk about keeping a database healthy.

## 23.1 Latency

Latency measures the time taken to complete an operation.

Example:

```text
Request sent: 10:00:00.000
Response received: 10:00:00.050

Latency = 50 milliseconds
```

## 23.2 Throughput

Throughput measures the amount of work completed in a given time.

Examples:

- Queries per second.
- Transactions per second.
- Rows processed per second.

## 23.3 CPU bottleneck

A CPU bottleneck occurs when processor capacity limits query execution.

Possible causes:

- Inefficient queries.
- Excessive parallelism.
- Expensive calculations.
- Too many concurrent requests.

## 23.4 Memory bottleneck

A memory bottleneck occurs when available memory cannot support the workload efficiently.

Possible symptoms:

- Excessive physical reads.
- Memory grant waits.
- Buffer pool pressure.
- Spills to tempdb.

## 23.5 I/O bottleneck

An I/O bottleneck occurs when storage operations cannot keep up with database demand.

Possible causes:

- Slow storage.
- Random I/O pressure.
- Excessive logging.
- Poor file placement.
- Insufficient throughput.

## 23.6 What is a wait statistic?

A wait statistic describes time SQL Server spends waiting for a resource or event.

Examples:

- Lock waits.
- I/O waits.
- Memory grant waits.
- Network waits.
- Internal synchronization waits.

Wait statistics help identify where to investigate.

They are not automatic proof of the root cause.

## 23.7 Dynamic Management Views

Dynamic Management Views (DMVs) expose SQL Server operational and diagnostic information.

They are useful for:

- Active requests.
- Sessions.
- Memory usage.
- Wait statistics.
- Index information.
- Query execution.
- Server health.

Example:

```sql
SELECT *
FROM sys.dm_exec_requests;
```

This displays active requests.

Another example:

```sql
SELECT
    session_id,
    status,
    login_name
FROM sys.dm_exec_sessions;
```

DMV permissions and available columns vary by SQL Server version and security configuration.

## 23.8 Query Store

Query Store helps maintain query performance history.

It can be used to detect plan changes and investigate regressions.

## 23.9 Extended Events

Extended Events is a lightweight event-monitoring infrastructure.

It can capture selected SQL Server events for diagnostics.

Examples include:

- Deadlocks.
- Long-running queries.
- Errors.
- Query execution details.

It is generally preferred over older SQL Trace and SQL Profiler approaches for many modern diagnostic scenarios.

## 23.10 Performance checklist

- [ ] Inspect actual execution plans.
- [ ] Check Query Store.
- [ ] Review statistics.
- [ ] Investigate wait statistics.
- [ ] Examine blocking.
- [ ] Check deadlocks.
- [ ] Review index usage.
- [ ] Monitor CPU and memory.
- [ ] Inspect storage latency.
- [ ] Measure before changing configuration.

---

# 24. 🧰 DEVELOPER AND ADMINISTRATION TOOLS

## 24.1 SQL Server Management Studio (SSMS)

SSMS is Microsoft's primary graphical administration and development tool for SQL Server.

It supports:

- Query execution.
- Database creation.
- Object management.
- Security administration.
- Backup and restore.
- Execution-plan inspection.
- Server configuration.

## 24.2 Visual Studio

Visual Studio can be used for database development and integration with Microsoft development workflows.

## 24.3 sqlcmd

`sqlcmd` is a command-line tool for executing SQL Server commands and scripts.

Example:

```bash
sqlcmd -S localhost -E
```

`-S` specifies the server.

`-E` uses integrated authentication.

## 24.4 SQL Server Agent

SQL Server Agent is a job-scheduling and automation service.

It can run:

- Scheduled SQL scripts.
- Maintenance jobs.
- Backup jobs.
- Alerts.
- Operational tasks.

SQL Server Agent availability depends on edition and deployment type.

## 24.5 Database Mail

Database Mail allows SQL Server to send email messages through configured mail profiles.

It is commonly used for notifications and job alerts.

## 24.6 DACPAC and SQL database projects

A DACPAC is a deployment package representing a SQL Server database schema model.

It can be used in database deployment and schema comparison workflows.

SQL database projects help manage database schema as source-controlled development artifacts.

## 24.7 Migration tools

Microsoft provides tools such as:

- Data Migration Assistant for supported migration assessments.
- Azure Database Migration Service.
- SQL Server migration and upgrade tooling.

The appropriate tool depends on the source platform and target service.

---

# 25. 🐍 PYTHON INTEGRATION WITH SQL SERVER

Now let's connect Python to SQL Server.

## 25.1 Why connect Python?

Imagine developing a FastAPI backend.

Python handles:

- API routes.
- Business logic.
- Authentication.
- Validation.
- Application services.

SQL Server handles persistent relational data.

```text
CLIENT
  |
  v
FASTAPI
  |
  v
PYTHON DATABASE DRIVER
  |
  v
TDS
  |
  v
SQL SERVER
  |
  v
DATABASE TABLES
```

## 25.2 Install a Python driver

A common option is `pyodbc`.

```bash
pip install pyodbc
```

`pyodbc` is a Python interface using ODBC.

ODBC means Open Database Connectivity.

It is a standard interface that allows applications to communicate with supported database drivers.

You also need a compatible Microsoft ODBC Driver for SQL Server installed on your system.

## 25.3 Basic connection

```python
import pyodbc

connection = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=UniversityDB;"
    "UID=app_user;"
    "PWD=your_password;"
    "Encrypt=yes;"
    "TrustServerCertificate=no;"
)

print("Connected to SQL Server!")

connection.close()
```

The certificate must be trusted and configured appropriately.

Do not disable certificate verification in production just to make a connection work.

## 25.4 Insert records

```python
import pyodbc

connection = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=UniversityDB;"
    "UID=app_user;"
    "PWD=your_password;"
    "Encrypt=yes;"
    "TrustServerCertificate=no;"
)

cursor = connection.cursor()

cursor.execute(
    """
    INSERT INTO Students
        (StudentID, StudentName, Branch, Semester)
    VALUES (?, ?, ?, ?)
    """,
    105,
    "Priya",
    "CSE",
    3
)

connection.commit()

cursor.close()
connection.close()
```

The question marks are parameter placeholders used by pyodbc.

Passing parameters separately helps avoid SQL injection and handles values safely.

## 25.5 Retrieve records

```python
import pyodbc

connection = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=UniversityDB;"
    "UID=app_user;"
    "PWD=your_password;"
    "Encrypt=yes;"
    "TrustServerCertificate=no;"
)

cursor = connection.cursor()

cursor.execute(
    """
    SELECT StudentID, StudentName, Branch
    FROM Students
    WHERE Branch = ?
    """,
    "CSE"
)

for row in cursor.fetchall():
    print(row)

cursor.close()
connection.close()
```

## 25.6 Connection pooling

Connection pooling reuses established connections.

It avoids the overhead of repeatedly creating new database connections.

ODBC pooling is commonly managed by the underlying ODBC driver manager.

In a production FastAPI application, connection lifecycle, pool configuration, and concurrency must be designed carefully.

## 25.7 SQLAlchemy integration

SQLAlchemy is a Python SQL toolkit and ORM.

ORM stands for Object-Relational Mapper.

An ORM maps database tables and rows to programming-language objects.

Install:

```bash
pip install sqlalchemy pyodbc
```

A connection URL may look like:

```python
from sqlalchemy import create_engine

engine = create_engine(
    "mssql+pyodbc://app_user:password@localhost/UniversityDB"
    "?driver=ODBC+Driver+18+for+SQL+Server"
    "&Encrypt=yes"
    "&TrustServerCertificate=no"
)
```

Production applications should keep secrets outside source code and use suitable credential management.

---

# 26. 🤖 MODERN SQL SERVER CAPABILITIES

SQL Server is evolving beyond traditional relational workloads.

Let's explore some newer capabilities.

## 26.1 JSON

SQL Server supports storing and processing JSON data.

It can extract values, modify JSON documents, and transform JSON into relational rows.

This is useful when an application needs flexible attributes alongside relational data.

## 26.2 Vector data type

SQL Server 2025 introduces a native VECTOR data type.

A vector is an ordered collection of numbers.

Example:

```text
[0.12, 0.85, -0.24, 0.41]
```

A vector can represent an embedding.

## 26.3 What is an embedding?

An embedding is a numeric representation of information produced by a machine-learning model.

For example, a text embedding can represent semantic characteristics of a sentence.

Sentences with similar meanings may have embeddings that are close under a suitable similarity metric.

## 26.4 What is vector search?

Vector search finds vectors similar to a supplied query vector.

Example:

```text
Question:
"How do I reset my password?"

Search stored document embeddings
             |
             v
Find semantically similar documents
             |
             v
Return relevant results
```

SQL Server 2025 includes vector functions such as:

- `VECTOR_DISTANCE`.
- `VECTOR_SEARCH`.
- `VECTOR_NORM`.

Availability and limitations depend on the SQL Server version and supported platform.

Do not assume every SQL Server release has the same vector functionality.

## 26.5 What is RAG?

RAG stands for Retrieval-Augmented Generation.

It is an AI architecture that retrieves relevant information and supplies it to a language model before generating a response.

A simplified flow:

```text
USER QUESTION
      |
      v
CREATE QUERY EMBEDDING
      |
      v
VECTOR SEARCH
      |
      v
RETRIEVE RELEVANT DOCUMENTS
      |
      v
SEND CONTEXT TO AI MODEL
      |
      v
GENERATE ANSWER
```

SQL Server's vector capabilities can support parts of such systems.

The embedding model and generation model are separate components.

## 26.6 Vector search limitations

Vector storage does not automatically mean a database is the best choice for every vector workload.

Evaluate:

- Dataset size.
- Dimensions.
- Search latency.
- Recall.
- Index support.
- Filtering.
- Update frequency.
- Operational complexity.

For specialized high-scale vector workloads, compare SQL Server with dedicated vector search systems.

## 26.7 AI integration

SQL Server 2025 continues Microsoft's work on AI-related data capabilities.

These features can help developers build applications that combine structured data, text, and vector representations.

Feature availability depends on the exact release and deployment.

---

# 27. 🏢 INDUSTRY APPLICATIONS

## 27.1 Banking

Potential workloads:

- Customer accounts.
- Payments.
- Transaction records.
- Loan management.
- Financial reporting.

SQL Server's transaction and security features can support suitable banking applications.

## 27.2 Healthcare

Potential workloads:

- Patient administration.
- Appointments.
- Billing.
- Medical application data.
- Reporting.

Healthcare systems need careful privacy, security, and compliance design.

## 27.3 Retail

Potential workloads:

- Products.
- Orders.
- Customers.
- Inventory.
- Sales reporting.

## 27.4 Manufacturing

Potential workloads:

- Production tracking.
- Inventory.
- Equipment records.
- Supplier management.
- Operational reporting.

## 27.5 Human Resource Management

Potential workloads:

- Employee records.
- Payroll.
- Attendance.
- Recruitment.
- Performance records.

## 27.6 Enterprise applications

SQL Server is part of a large Microsoft enterprise ecosystem.

It can integrate with:

- .NET applications.
- Microsoft Entra.
- Azure.
- Power BI.
- Microsoft development tools.

---

# 28. ⚖️ ADVANTAGES AND LIMITATIONS

Let's be honest. No database wins every competition.

## 28.1 Advantages

### Strong Microsoft ecosystem

SQL Server integrates closely with Microsoft development and infrastructure technologies.

### Mature T-SQL

It provides extensive SQL and procedural programming capabilities.

### Enterprise features

It offers availability, security, administration, and performance capabilities.

### Strong tooling

SSMS provides a rich graphical environment.

### Developer support

SQL Server has drivers and integration options for languages such as:

- C#.
- Java.
- Python.
- JavaScript.
- Go.

### Hybrid deployment options

SQL Server can run in supported self-managed environments and integrate with Azure services.

### Analytical capabilities

Columnstore indexes and related features support analytical workloads.

## 28.2 Limitations

### Commercial licensing

Production use can involve significant licensing costs.

### Microsoft ecosystem dependence

Organizations relying heavily on proprietary Microsoft features may face migration complexity.

### Resource consumption

SQL Server can require substantial memory, CPU, and storage resources.

### Operational complexity

Large production deployments require skilled database administration.

### Linux feature differences

Not all SQL Server features available on Windows are available on Linux.

### Scaling trade-offs

SQL Server's scaling architecture differs from horizontally distributed NoSQL databases.

It is not automatically the best solution for every globally distributed high-throughput workload.

---

# 29. 🥊 COMPETITOR COMPARISON

## 29.1 SQL Server vs Oracle

| Area | SQL Server | Oracle |
|---|---|---|
| Developer | Microsoft | Oracle Corporation |
| SQL dialect | T-SQL | Oracle SQL |
| Procedural language | T-SQL | PL/SQL |
| Primary ecosystem | Microsoft | Oracle |
| Database architecture | Relational engine | Relational engine |
| High availability | Availability Groups, FCI | RAC, Data Guard |
| Administration | SSMS and Microsoft tools | Oracle Enterprise Manager and other tools |
| Licensing | Commercial with free editions | Commercial with free options |
| Cloud ecosystem | Azure | Oracle Cloud and other environments |

Both are mature enterprise relational database systems.

Neither is universally superior.

## 29.2 SQL Server vs PostgreSQL

| Area | SQL Server | PostgreSQL |
|---|---|---|
| Licensing | Commercial editions and free developer/Express options | Open source |
| SQL dialect | T-SQL | PostgreSQL SQL |
| Ecosystem | Microsoft | Open-source ecosystem |
| Extensibility | SQL Server capabilities | Rich extensions |
| Tooling | SSMS | pgAdmin and many others |
| Deployment | Windows, Linux, cloud | Broad platform support |

## 29.3 SQL Server vs MySQL

| Area | SQL Server | MySQL |
|---|---|---|
| Developer | Microsoft | Oracle |
| Category | Relational | Relational |
| Main language | T-SQL | MySQL SQL |
| Ecosystem | Microsoft | Web and open-source ecosystem |
| Enterprise tooling | Extensive | Broad tooling |
| Typical workloads | Enterprise applications | Web and application backends |

## 29.4 SQL Server vs MariaDB

Both are relational databases, but they have different architectures, ecosystems, licensing, and feature sets.

Compare the actual workload rather than selecting based on a generic performance claim.

---

# 30. 🧩 ENGINEERING SCENARIOS

Now let's behave like engineers.

## Scenario 01 — University Management System

Requirements:

- Student records.
- Course registration.
- Examination results.
- Fee payments.
- Reporting.

SQL Server can be a suitable choice.

Why?

- Relational data model.
- Transaction support.
- Strong constraints.
- Application integration.
- Reporting ecosystem.

## Scenario 02 — Small personal project

Requirements:

- Simple CRUD API.
- Low budget.
- Limited infrastructure.
- Minimal administration.

SQL Server Express or PostgreSQL may be appropriate.

The decision depends on the platform, size, and licensing requirements.

## Scenario 03 — Enterprise ERP

Requirements:

- Complex business data.
- Transaction processing.
- Security.
- Reporting.
- Microsoft infrastructure integration.

SQL Server is a reasonable candidate.

## Scenario 04 — Globally distributed key-value workload

Requirements:

- Very high request volume.
- Global distribution.
- Simple key-based access.
- Managed infrastructure.

DynamoDB or another distributed database may be more suitable.

## Scenario 05 — Massive analytical warehouse

Requirements:

- Large analytical datasets.
- Cloud-scale processing.
- Separation of storage and compute.
- Extensive reporting.

Snowflake or BigQuery may be better candidates.

## Scenario 06 — Graph relationship analysis

Requirements:

- Complex connected entities.
- Relationship traversal.
- Graph algorithms.

A graph database may be more natural.

### Engineering lesson

Choose a database based on:

1. Data model.
2. Access patterns.
3. Consistency requirements.
4. Availability requirements.
5. Performance.
6. Cost.
7. Operational complexity.
8. Team expertise.

---

# 31. 🎤 INTERVIEW QUESTIONS

## Beginner

1. What is Microsoft SQL Server?
2. What is an RDBMS?
3. What is T-SQL?
4. What is a primary key?
5. What is a foreign key?
6. What is normalization?
7. What is a database instance?
8. What is the difference between a database and an instance?
9. What is a schema?
10. What is a stored procedure?

## Architecture

11. Explain SQL Server architecture.
12. What is the Relational Engine?
13. What is the Storage Engine?
14. What is SQLOS?
15. What is the Buffer Pool?
16. What is Plan Cache?
17. What is a Memory Grant?
18. What is a scheduler?
19. What is a worker?
20. What is TDS?

## Storage

21. What is an MDF file?
22. What is an NDF file?
23. What is an LDF file?
24. What is a filegroup?
25. What is a page?
26. What is an extent?
27. What is a heap?
28. What is a clustered table?
29. Explain tempdb.
30. What are system databases?

## Transactions

31. Explain ACID.
32. What is a transaction log?
33. What is Write-Ahead Logging?
34. What is a checkpoint?
35. What is recovery?
36. What is COMMIT?
37. What is ROLLBACK?
38. What is a savepoint?
39. What is the difference between redo and undo?
40. What is a recovery model?

## Indexing and Performance

41. What is a clustered index?
42. What is a nonclustered index?
43. What is a covering index?
44. What is a filtered index?
45. What is a columnstore index?
46. What is an execution plan?
47. What is Query Store?
48. What is a query-plan regression?
49. What are statistics?
50. What is a wait statistic?

## Concurrency

51. What is locking?
52. What is blocking?
53. What is a deadlock?
54. What is lock escalation?
55. What is a latch?
56. What is SNAPSHOT isolation?
57. What is READ COMMITTED SNAPSHOT?
58. What is a dirty read?
59. What is a phantom read?
60. What is row versioning?

## Enterprise

61. What is Always On Availability Groups?
62. What is a Failover Cluster Instance?
63. What is synchronous commit?
64. What is asynchronous commit?
65. What is log shipping?
66. What is transactional replication?
67. What is RMAN's SQL Server equivalent? Explain backup tooling.
68. What is point-in-time recovery?
69. What is TDE?
70. What is Always Encrypted?

---

# 32. 🧪 PRACTICAL ENGINEERING CHALLENGES

## Challenge 01 — SQL Foundations

Create:

- Students.
- Courses.
- Enrollments.
- Departments.

Write queries for:

1. All students.
2. Students belonging to CSE.
3. Student count by branch.
4. Students enrolled in multiple courses.
5. Courses without enrollments.
6. Highest semester.
7. Average semester by branch.

## Challenge 02 — T-SQL Programming

Write:

- A stored procedure to create a student.
- A function to count students.
- A trigger to record insert activity.
- A CTE to filter students.
- A window function to rank students by semester.

## Challenge 03 — Transaction Management

Build a banking transaction.

Demonstrate:

- BEGIN TRANSACTION.
- COMMIT.
- ROLLBACK.
- Error handling.
- Concurrent update conflicts.

## Challenge 04 — Index Engineering

Create a table with 100,000 records.

Compare:

- Heap.
- Clustered index.
- Nonclustered index.
- Composite index.

Measure:

- Execution time.
- Logical reads.
- Execution plans.
- Index storage.
- Insert/update overhead.

## Challenge 05 — Backup and Recovery

Build a backup plan using:

- Full backup.
- Differential backup.
- Transaction log backup.
- Restore.
- Point-in-time recovery.

Test the restore procedure.

## Challenge 06 — Python Backend

Build a FastAPI application with:

- SQL Server connection.
- Connection lifecycle management.
- Student CRUD.
- Parameterized SQL.
- Transaction handling.
- Exception handling.
- Environment-based secrets.

## Challenge 07 — Production Diagnosis

Investigate a hypothetical slow query.

Identify:

- Missing or unsuitable indexes.
- Bad execution plans.
- Blocking.
- Memory pressure.
- I/O bottlenecks.
- Statistics issues.

Write a short incident report explaining your findings.

---

# 33. 📖 COMPLETE GLOSSARY

| Term | Meaning |
|---|---|
| SQL Server | Microsoft's relational database platform |
| RDBMS | Relational Database Management System |
| T-SQL | Transact-SQL |
| Instance | Running SQL Server Database Engine environment |
| Database | Logical container for database objects |
| Schema | Namespace for database objects |
| MDF | Primary data file |
| NDF | Secondary data file |
| LDF | Transaction log file |
| Filegroup | Logical grouping of data files |
| Page | 8 KB database storage unit |
| Extent | Eight contiguous database pages |
| Buffer Pool | Memory cache for database pages |
| Plan Cache | Cache of compiled execution plans |
| SQLOS | SQL Server's internal resource-management layer |
| Scheduler | Coordinates work execution |
| Worker | Execution resource |
| Task | Unit of scheduled work |
| TDS | Tabular Data Stream |
| tempdb | Temporary system database |
| master | Instance metadata database |
| model | Template database |
| msdb | Management and job metadata database |
| Transaction | Logical unit of database work |
| WAL | Write-Ahead Logging |
| Checkpoint | Recovery-related database operation |
| Clustered Index | Index structure containing table data |
| Nonclustered Index | Separate index structure with row locators |
| Columnstore | Column-oriented storage structure |
| Heap | Table without a clustered index |
| Query Optimizer | Chooses an execution strategy |
| Execution Plan | Representation of query execution operations |
| Query Store | Query and performance history feature |
| DMV | Dynamic Management View |
| Extended Events | Event-based diagnostic infrastructure |
| Lock | Protects logical data resources |
| Latch | Protects internal in-memory structures |
| Deadlock | Circular transaction dependency |
| Blocking | Waiting due to an incompatible lock |
| Snapshot Isolation | Transaction-level row-versioned consistency |
| RCSI | Read Committed Snapshot Isolation |
| Always On | SQL Server availability feature family |
| FCI | Failover Cluster Instance |
| AG | Availability Group |
| Replica | Instance hosting an availability copy |
| Failover | Transition to another eligible system |
| Log Shipping | Backup and restore-based log transfer |
| SSMS | SQL Server Management Studio |
| SSIS | SQL Server Integration Services |
| SSAS | SQL Server Analysis Services |
| SSRS | SQL Server Reporting Services |
| TDE | Transparent Data Encryption |
| RLS | Row-Level Security |
| DACPAC | Data-tier application package |
| JSON | JavaScript Object Notation |
| Vector | Ordered numeric array |
| Embedding | Numeric representation generated from data |
| RAG | Retrieval-Augmented Generation |

---

# 34. 🏁 COMPLETION CHECKLIST

## Foundations
- [ ] Understand SQL Server and RDBMS.
- [ ] Understand its history.
- [ ] Understand editions.
- [ ] Understand SQL Server vs Azure SQL.
- [ ] Understand relational fundamentals.

## Architecture
- [ ] Understand the Relational Engine.
- [ ] Understand the Storage Engine.
- [ ] Understand instances.
- [ ] Understand Buffer Pool.
- [ ] Understand SQLOS.
- [ ] Understand workers and schedulers.

## Storage
- [ ] Understand MDF, NDF, LDF.
- [ ] Understand filegroups.
- [ ] Understand pages and extents.
- [ ] Understand heaps.
- [ ] Understand tempdb.
- [ ] Understand system databases.

## Programming
- [ ] Understand T-SQL.
- [ ] Perform CRUD operations.
- [ ] Write joins and subqueries.
- [ ] Use CTEs.
- [ ] Use window functions.
- [ ] Create stored procedures.
- [ ] Create functions.
- [ ] Understand triggers.
- [ ] Handle errors and transactions.

## Advanced Engineering
- [ ] Understand indexes.
- [ ] Understand query optimization.
- [ ] Understand Query Store.
- [ ] Understand locking and isolation.
- [ ] Understand high availability.
- [ ] Understand backup and recovery.
- [ ] Understand security.
- [ ] Connect Python to SQL Server.

## Industry Readiness
- [ ] Understand performance bottlenecks.
- [ ] Understand production monitoring.
- [ ] Understand licensing considerations.
- [ ] Complete practical challenges.
- [ ] Explain when SQL Server is an appropriate choice.

---

# ❤️ FINAL LESSON — THINK LIKE A DATABASE ENGINEER

Let's visualize one application request.

A student opens a university application and requests their examination results.

What happens?

```text
             STUDENT
                |
                v
          WEB APPLICATION
                |
                v
             FASTAPI
                |
                v
         PYTHON DATABASE DRIVER
                |
                v
           TDS PROTOCOL
                |
                v
         SQL SERVER INSTANCE
                |
                v
          T-SQL PROCESSING
                |
                v
          QUERY OPTIMIZER
                |
                v
           EXECUTION PLAN
                |
                v
           STORAGE ENGINE
                |
          ┌─────┴─────┐
          |           |
          v           v
      BUFFER POOL   DATA FILES
          |           |
          └─────┬─────┘
                |
                v
          QUERY RESULTS
                |
                v
          APPLICATION
                |
                v
             STUDENT
```

Behind a simple request, SQL Server may perform:

- Authentication.
- Permission checking.
- SQL parsing.
- Query optimization.
- Index navigation.
- Page reads.
- Lock management.
- Transaction processing.
- Result generation.

That's a lot of engineering hiding behind one innocent-looking SELECT statement. 😂

Remember three things:

**1. A database is not just storage.** It is a system that manages access, correctness, and recovery.

**2. A fast query is not necessarily a good database design.** You must also consider writes, concurrency, storage, and maintenance.

**3. A production database must be recoverable.** A database that works today but cannot recover tomorrow is not a reliable system.

You don't need to memorize every internal component in one sitting.

Understand the purpose of each component, experiment with it, and connect it to the larger architecture.

That's how you become an engineer rather than someone who only remembers SQL syntax. ❤️

---

# 🏆 TIER C — TECHNOLOGY 02/12

## MICROSOFT SQL SERVER — COMPLETE TECHNOLOGY STUDY

**Learning objective:** Understand SQL Server as an enterprise relational database platform, from basic relational concepts to internal architecture, development, administration, availability, and production engineering.

**Next technology: Apache CouchDB — Distributed Document Database.** 🚀
