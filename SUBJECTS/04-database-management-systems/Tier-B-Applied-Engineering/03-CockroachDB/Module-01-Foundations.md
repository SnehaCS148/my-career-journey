# 🪳 CockroachDB — Module 01
# Foundations & Distributed Database Architecture

> **Understand how a distributed SQL database thinks, stores, replicates, coordinates, and protects information.**

<p align="center">
  <img src="https://img.shields.io/badge/Module-01-6933FF?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Level-Beginner%20%E2%86%92%20Advanced-success?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Focus-Architecture%20%26%20Fundamentals-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Database-CockroachDB-orange?style=for-the-badge" />
</p>

---

# ❤️ Before We Start: Our Learning Agreement

Imagine we're sitting together, learning database engineering.

You ask:

"Why does CockroachDB need Raft?"

I shouldn't reply:

"Raft is a consensus algorithm. We'll study it later."

Arre bhai! 😭 That's exactly how confusion starts.

Instead, I'll explain:

1. What problem consensus solves.
2. Why multiple computers need to agree.
3. What happens if they disagree.
4. What Raft does.
5. What a leader is.
6. What a follower is.
7. What a quorum is.
8. How CockroachDB uses Raft.
9. What happens when a node fails.
10. How you can observe the behaviour yourself.

**That's our standard for every chapter.**

The objective isn't to finish nine chapters quickly. The objective is to understand the technology deeply enough to use it independently.

---

# 🗺️ MODULE 01 — COMPLETE SYLLABUS

| Chapter | Topic | Main Outcome |
|---|---|---|
| 01 | Introduction to Distributed SQL | Understand what CockroachDB is and why it exists |
| 02 | Installation & Development Environment | Run and operate a local CockroachDB cluster |
| 03 | SQL & Relational Data Modelling | Design relational databases and write SQL |
| 04 | Internal Architecture | Understand the internal components and request lifecycle |
| 05 | Distributed Key-Value Storage | Understand keys, ranges, stores, and data distribution |
| 06 | Replication & Consensus | Understand Raft, replicas, quorum, and leases |
| 07 | Transactions & ACID | Understand atomic distributed transactions |
| 08 | MVCC & Transaction Isolation | Understand versions, timestamps, concurrency, and isolation |
| 09 | Integrated Engineering Lab | Build and inspect a distributed student-management database |

**Completion target:** You should be able to explain the architecture, build a working database, execute transactions, inspect its distributed structure, and reason about failure scenarios.

---

# 📘 CHAPTER 01 — INTRODUCTION TO DISTRIBUTED SQL

# 1.1 First, What Is a Database?

Let's begin from zero.

Suppose you create a college management application.

You need to remember:

- Student names.
- Roll numbers.
- Branches.
- Attendance.
- Marks.
- Fees.
- Subjects.

Where will you store all this information?

You could write everything in a text file:

```text
101, Aman, CSE
102, Rahul, IT
103, Priya, ECE
```

Congratulations! You have invented a very primitive storage system. 😂

But problems appear quickly.

What if:

- You need to find one student among ten million?
- Two people update the same record?
- Your application crashes during an update?
- You need to prevent duplicate roll numbers?
- You need to connect students with their courses?
- You need to recover information after a hardware failure?

This is why we use databases.

**A database is an organized collection of information managed by software that provides controlled ways to store, retrieve, update, and manage that information.**

A Database Management System (DBMS) is the software responsible for managing databases.

Examples:

- PostgreSQL.
- MySQL.
- SQLite.
- CockroachDB.
- MongoDB.

A DBMS provides operations such as:

| Operation | Meaning |
|---|---|
| Create | Add new database objects or records |
| Read | Retrieve stored information |
| Update | Modify existing information |
| Delete | Remove information |
| Query | Ask the database to retrieve or process information |
| Transaction | Execute a group of operations as one logical unit |

These four basic data operations are often called CRUD:

- Create.
- Read.
- Update.
- Delete.

## 1.1.1 Database vs DBMS

These two terms are related, but they are not identical.

Imagine:

- Your notebook contains student records.
- The software managing the notebook provides searching, updating, and access control.

The notebook represents the database.

The software managing it represents the DBMS.

In actual systems, a database can contain data, metadata, schemas, indexes, and other database objects.

**Metadata** means information that describes other information.

For example, a table's column names and data types are metadata.

---

# 1.2 What Is a Relational Database?

A relational database organizes information using tables and relationships.

Let's create a simple student table.

### Students

| student_id | name | branch | year |
|---|---|---|---|
| 101 | Aman | CSE | 2 |
| 102 | Rahul | IT | 2 |
| 103 | Priya | ECE | 3 |

A table consists of:

- Columns.
- Rows.

### Column

A column represents one property of the information.

Examples:

- `student_id`
- `name`
- `branch`

A column has a name and a data type.

### Row

A row represents one complete record.

For example:

```text
101 | Aman | CSE | 2
```

This is one student's record.

### Relation

In relational database terminology, a relation is a mathematical concept closely represented by a table.

Relational databases are based on relational principles, particularly the organization of information into relations and the use of keys to connect them.

### Relationship

A relationship represents an association between records in different tables.

Suppose we create:

**Students**

| student_id | name |
|---|---|
| 101 | Aman |
| 102 | Rahul |

**Courses**

| course_id | course_name |
|---|---|
| 1 | DBMS |
| 2 | Operating Systems |

**Enrollments**

| student_id | course_id |
|---|---|
| 101 | 1 |
| 101 | 2 |
| 102 | 1 |

The `Enrollments` table connects students with courses.

This is better than storing every course inside a student's name or creating hundreds of repeated columns.

### Why relationships matter

Without relationships, duplicated information can become difficult to maintain.

Suppose the course name changes from:

```text
Database Management
```

to:

```text
Database Management Systems
```

If the name appears in thousands of unrelated student records, updating it becomes unnecessarily difficult.

A properly designed relational model stores the course information separately and references it through keys.

---

# 1.3 What Is SQL?

SQL stands for Structured Query Language.

It is a language used to communicate with relational database systems.

Think of SQL as the language through which you give instructions to the database.

For example:

```sql
SELECT name
FROM students;
```

This means:

"Database, show me the name column from the students table."

SQL is declarative.

**Declarative** means you describe what result you want rather than manually specifying every internal step needed to obtain it.

Compare:

```text
Imperative approach:
1. Open the file.
2. Read each line.
3. Check the student ID.
4. Copy the matching name.
5. Display the result.
```

Declarative SQL:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

The database decides how to execute the request.

This distinction becomes extremely important when the database contains billions of records.

## 1.3.1 Main categories of SQL

SQL statements are commonly grouped into several categories.

### DDL — Data Definition Language

DDL defines or changes database structures.

Examples:

```sql
CREATE DATABASE college;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name STRING
);

ALTER TABLE students
ADD COLUMN branch STRING;

DROP TABLE students;
```

### DML — Data Manipulation Language

DML modifies data.

Examples:

```sql
INSERT INTO students
VALUES (101, 'Aman', 'CSE');

UPDATE students
SET branch = 'IT'
WHERE student_id = 101;

DELETE FROM students
WHERE student_id = 101;
```

### DQL — Data Query Language

DQL retrieves data.

The most familiar example is:

```sql
SELECT *
FROM students;
```

### DCL — Data Control Language

DCL manages database permissions.

For example:

```sql
GRANT SELECT ON students TO analyst;
```

A privilege is permission to perform a particular action.

### TCL — Transaction Control Language

TCL manages transactions.

Examples:

```sql
BEGIN;

COMMIT;

ROLLBACK;
```

We will understand transactions deeply in Chapter 07.

---

# 1.4 What Is a Traditional Single-Node Database?

Imagine that your entire database runs on one computer.

```text
             APPLICATION
                  |
                  |
                  v
          +---------------+
          |   DATABASE    |
          |    SERVER     |
          +---------------+
                  |
                  v
             DISK STORAGE
```

This computer:

- Accepts SQL requests.
- Executes queries.
- Reads records.
- Writes records.
- Maintains indexes.
- Stores database information.

A single-node database is not necessarily weak.

Modern database servers can be extremely powerful.

For many applications, a single database server is an excellent architecture.

But as applications grow, limitations may appear.

## 1.4.1 Vertical Scaling

Vertical scaling means increasing the resources of an existing machine.

Suppose your database server initially has:

```text
CPU:       4 cores
RAM:       16 GB
Storage:   500 GB
```

You upgrade it:

```text
CPU:       32 cores
RAM:       256 GB
Storage:   8 TB
```

The machine becomes more powerful.

Common resources include:

**CPU:** Performs computations and executes instructions.

**RAM:** Temporary working memory used by running processes.

**Storage:** Persistent space used to save data.

**Network bandwidth:** The amount of data that can be transferred over a network during a period.

### The limitation

There are physical, architectural, and economic limits to how powerful one machine can become.

Vertical scaling can also involve expensive hardware upgrades and operational constraints.

## 1.4.2 Single Point of Failure

A Single Point of Failure (SPOF) is a component whose failure can interrupt the whole service because no adequate alternative exists.

Example:

```text
             APPLICATION
                  |
                  v
             DATABASE
                  |
              CRASH! 💥
                  |
                  v
           APPLICATION DOWN
```

If the only database server fails, the application may become unable to access its data.

A database administrator can design backup and recovery mechanisms, but those are different from automatically maintaining a distributed, replicated database service.

## 1.4.3 Geographic Latency

Suppose your database is located in India.

Your application serves users in:

- India.
- Germany.
- Japan.
- America.

A request from a distant location must travel across a larger network distance.

This can increase latency.

**Latency** is the time required for an operation or request to complete.

A common mistake is assuming that geographic distribution automatically makes every query faster.

It does not.

Distributed systems introduce network communication, and network communication itself costs time.

---

# 1.5 What Is a Distributed System?

Now imagine that instead of one computer, we have several computers cooperating.

```text
          DISTRIBUTED SYSTEM

        +---------+---------+
        |         |         |
        v         v         v
      NODE 1    NODE 2    NODE 3
        |         |         |
        +---------+---------+
                  |
             NETWORK
```

A distributed system consists of multiple independent computers that communicate through a network to perform a shared task.

Each computer is independent.

It has its own:

- CPU.
- Memory.
- Operating system.
- Network interface.
- Processes.

The computers communicate by sending messages.

### What is a node?

A node is an individual participating computer or software instance in a distributed system.

In CockroachDB, a node specifically means a running CockroachDB instance.

### What is a network?

A network connects computers so they can exchange information.

Distributed databases depend heavily on network communication.

### Why use multiple machines?

Because multiple machines can provide:

- More aggregate computing capacity.
- Distributed storage.
- Data replication.
- Failure tolerance.
- Geographic deployment.

But now a new problem appears.

**How do several independent machines maintain one logically correct database?**

That's the central distributed database problem.

---

# 1.6 What Is Horizontal Scaling?

Horizontal scaling means adding more machines to increase system capacity.

Suppose one machine handles a workload of a certain size.

Instead of continuously upgrading that machine, we add additional machines.

```text
BEFORE

       DATABASE
          |
        NODE 1


AFTER

       DATABASE CLUSTER

     +------+------+
     |      |      |
     v      v      v
   NODE 1 NODE 2 NODE 3
```

A cluster is a group of connected machines or processes that cooperate as one system.

Horizontal scaling is useful when:

- A workload grows.
- Storage requirements increase.
- More computing resources are needed.
- Additional failure tolerance is required.

However, adding machines does not automatically make an application faster.

The database must distribute data and workload appropriately.

Poor data distribution can create hotspots.

A hotspot occurs when a particular machine, key range, or resource receives a disproportionate amount of work.

We'll study this in detail in Module 02.

---

# 1.7 What Is a Distributed Database?

A distributed database stores and manages information across multiple connected machines.

Instead of requiring all data to reside on one computer, the system organizes information across multiple machines.

```text
             APPLICATION
                  |
                  v
            DATABASE CLUSTER
                  |
        +---------+---------+
        |         |         |
        v         v         v
      NODE 1    NODE 2    NODE 3
        |         |         |
      DATA A    DATA B    DATA C
```

This is a simplified illustration.

Real distributed databases may also maintain replicated copies of data.

A distributed database must answer several questions:

1. Where is a particular record stored?
2. Which machine should execute a request?
3. How do multiple machines coordinate updates?
4. What happens when one machine fails?
5. How do replicas agree on data?
6. How do transactions span multiple machines?
7. How do applications connect without managing every machine manually?

CockroachDB is designed to address these problems.

---

# 1.8 What Is NoSQL?

Before understanding Distributed SQL, we need to understand NoSQL.

NoSQL is a broad category of database systems that do not rely exclusively on the traditional relational table model.

Different NoSQL systems use different data models.

### Document databases

Store document-like records.

Example:

```json
{
  "student_id": 101,
  "name": "Aman",
  "branch": "CSE"
}
```

A document is a structured collection of fields and values.

### Key-value databases

Store values associated with keys.

Example:

```text
KEY: student:101
VALUE: {"name":"Aman","branch":"CSE"}
```

A key is an identifier used to retrieve its associated value.

### Wide-column databases

Organize data using rows and flexible column families.

### Graph databases

Represent entities as nodes and their relationships as edges.

Example:

```text
AMAN ----STUDIES----> CSE
AMAN ----ENROLLED IN----> DBMS
```

A graph database is useful when relationships are central to the application.

### Important misconception

NoSQL does not mean:

- No consistency.
- No transactions.
- No schema.
- No SQL-like query capabilities.
- Automatically faster.
- Automatically distributed.

Different NoSQL databases provide different guarantees and architectures.

---

# 1.9 What Is Distributed SQL?

Now put the pieces together.

A Distributed SQL database combines:

1. A relational SQL interface.
2. Distributed storage and execution.
3. Transactional guarantees.
4. Replication and coordination.
5. Horizontal scaling capabilities.

In simple language:

**Distributed SQL lets applications work with relational SQL data while the database manages a distributed infrastructure underneath.**

Imagine:

```text
             APPLICATION
                  |
                  v
             SQL REQUEST
                  |
                  v
          DISTRIBUTED SQL DB
                  |
        +---------+---------+
        |         |         |
        v         v         v
      NODE 1    NODE 2    NODE 3
        |         |         |
        +---------+---------+
                  |
          DISTRIBUTED DATA
```

The application does not need to manually decide which machine stores every record.

The database manages data distribution and coordination.

### What makes Distributed SQL difficult?

The database must preserve relational semantics while handling:

- Network failures.
- Node failures.
- Replication.
- Concurrent transactions.
- Distributed queries.
- Data placement.
- Consistency.
- Recovery.

This is much more complex than simply putting a SQL server on three machines.

---

# 1.10 Introducing CockroachDB

CockroachDB is a distributed SQL database built on a transactional, strongly consistent distributed key-value storage architecture.

Let's unpack that sentence.

| Term | Meaning |
|---|---|
| Distributed SQL | SQL database functionality operating across multiple machines |
| Transactional | Supports grouped operations with transaction guarantees |
| Strongly consistent | Provides consistency guarantees that prevent clients from observing arbitrary stale replicated writes |
| Key-value storage | Stores information internally as key-value pairs |
| Architecture | The organization and interaction of system components |

CockroachDB provides a PostgreSQL-compatible SQL interface.

**PostgreSQL compatibility** means CockroachDB supports the PostgreSQL wire protocol and a substantial portion of PostgreSQL's SQL and client ecosystem.

The PostgreSQL wire protocol is the communication protocol used by PostgreSQL-compatible clients and servers.

But compatibility is not identical implementation.

Not every PostgreSQL extension, function, or behaviour is supported.

Always verify compatibility for the features your application requires.

## 1.10.1 Why the name CockroachDB?

A cockroach is known for surviving difficult environments.

The name reflects the database's focus on resilience and surviving infrastructure failures.

No, it doesn't mean the database will crawl across your laptop when your code crashes. 😭🪳

## 1.10.2 Main design goals

### Resilience

Resilience means the ability to continue operating or recover when failures occur.

CockroachDB uses replicated data and distributed coordination to handle supported failure scenarios.

### Horizontal scalability

It can distribute data and workload across multiple nodes.

### Strong consistency

Replicas coordinate changes so the database maintains the required consistency guarantees.

### ACID transactions

Applications can execute transactions while relying on database-level transactional guarantees.

### Geographic distribution

CockroachDB supports multi-region deployment and data-placement features.

### SQL compatibility

Applications can use familiar SQL tools and many PostgreSQL-compatible drivers.

---

# 1.11 CockroachDB vs PostgreSQL vs MySQL vs MongoDB

Let's compare them carefully.

| Feature | PostgreSQL | MySQL | MongoDB | CockroachDB |
|---|---|---|---|---|
| Primary model | Relational | Relational | Document | Relational SQL |
| SQL interface | Yes | Yes | Query API, SQL-like alternatives vary | Yes |
| Distributed architecture | Depends on added architecture | Depends on added architecture | Native distributed deployment options | Core design |
| ACID transactions | Yes | Yes, with transactional storage engines | Yes, within supported transaction model | Yes |
| Horizontal scaling | Requires architectural choices | Requires architectural choices | Sharding and replication | Built-in distributed architecture |
| Multi-region features | Deployment-dependent | Deployment-dependent | Deployment-dependent | Built-in multi-region capabilities |
| PostgreSQL protocol | Native | No | No | Compatible protocol support |

### Is CockroachDB better than PostgreSQL?

That is the wrong question.

The correct question is:

**Which database best satisfies the application's requirements?**

PostgreSQL can be an excellent choice for applications that need a mature relational database without requiring a distributed SQL architecture.

CockroachDB becomes interesting when distributed SQL, strong transactional guarantees, and geographic resilience are important requirements.

### Is CockroachDB better than MongoDB?

Again, different data models solve different problems.

If your application is naturally document-oriented, MongoDB may be suitable.

If you need distributed relational SQL and transactional semantics, CockroachDB may be worth evaluating.

Technology selection must follow workload requirements.

---

# 1.12 When Should You Use CockroachDB?

Consider a global SaaS application.

It has:

- Customers in multiple countries.
- Financial transactions.
- Shared account information.
- High availability requirements.
- Multiple application regions.
- Increasing database workloads.

CockroachDB may be a suitable candidate because its architecture supports distributed SQL and multi-region deployment.

Other potential workloads include:

- Transactional commerce systems.
- Distributed inventory management.
- Financial applications.
- Multi-tenant SaaS platforms.
- Applications requiring geographic data placement.

## When might CockroachDB be unnecessary?

Suppose you're building:

- A small personal blog.
- A local college assignment.
- A simple website with a few users.
- A small application running on one server.

A single-node PostgreSQL or SQLite deployment may be simpler and cheaper.

**Do not introduce distributed systems complexity unless your requirements justify it.**

That is an important engineering principle.

---

# 1.13 Chapter 01 — Complete Mental Model

Let's summarize the entire chapter in one flow.

```text
DATABASE
   |
   v
RELATIONAL DATABASE
   |
   v
SQL
   |
   v
TRADITIONAL DATABASE
   |
   v
DISTRIBUTED SYSTEM
   |
   v
DISTRIBUTED DATABASE
   |
   v
DISTRIBUTED SQL
   |
   v
COCKROACHDB
   |
   +---- SQL interface
   |
   +---- Distributed storage
   |
   +---- Replication
   |
   +---- Transactions
   |
   +---- Strong consistency
   |
   +---- Horizontal scaling
   |
   +---- Multi-region architecture
```

## Chapter 01 — Check Your Understanding

Try answering these without looking above.

1. What is the difference between a database and a DBMS?
2. Why do relational databases use tables?
3. What is SQL?
4. Explain declarative programming using a SQL example.
5. What is vertical scaling?
6. What is horizontal scaling?
7. What is a single point of failure?
8. What makes a system distributed?
9. What is a cluster?
10. What is the difference between NoSQL and Distributed SQL?
11. Why is CockroachDB called a distributed SQL database?
12. Why does adding more machines not automatically make a database faster?
13. Why might PostgreSQL be a better choice for a small application?
14. What does strong consistency mean at a high level?

### Practical challenge 🧑‍💻

Design a database for a college.

Create a diagram containing:

- Students.
- Courses.
- Enrollments.
- Teachers.

Show which tables need relationships.

Then explain why you would use a relational database rather than one giant text file.

### Completion checklist

- [ ] I understand what a database is.
- [ ] I understand relational tables.
- [ ] I can explain SQL.
- [ ] I understand vertical scaling.
- [ ] I understand horizontal scaling.
- [ ] I understand distributed systems.
- [ ] I can explain Distributed SQL.
- [ ] I can explain why CockroachDB exists.
- [ ] I can identify workloads where CockroachDB may be useful.

---

# 📘 CHAPTER 02 — INSTALLATION & DEVELOPMENT ENVIRONMENT

Now we're going to make CockroachDB run on an actual machine.

Enough theory. Let's get our hands dirty. 😎

# 2.1 Understanding the CockroachDB Development Environment

A development environment is the collection of software and configuration required to build, run, and test an application.

For our database experiments, we need:

1. CockroachDB executable.
2. Terminal.
3. Database process.
4. SQL client.
5. Optional database driver.
6. Optional graphical interface.

### What is an executable?

An executable is a program that the operating system can run.

CockroachDB provides a command-line executable named:

```text
cockroach
```

It can start database nodes, connect to databases, and perform administrative tasks.

### What is a terminal?

A terminal is an interface for entering commands.

Examples:

- Windows Terminal.
- PowerShell.
- Linux terminal.
- macOS Terminal.

### What is a CLI?

CLI means Command-Line Interface.

It allows you to interact with software using text commands.

CockroachDB provides a CLI through its `cockroach` executable.

---

# 2.2 CockroachDB Deployment Options

There are different ways to run CockroachDB.

## Option A — CockroachDB Cloud

A managed database service.

The provider manages much of the underlying infrastructure.

You connect your application using database credentials and a connection string.

Useful when:

- You want to experiment without managing database servers.
- You need a hosted database.
- You want to evaluate a cloud deployment.

## Option B — Local Single-Node Cluster

A database running on your own computer.

Useful for:

- SQL practice.
- Application development.
- Learning.
- Unit and integration testing.

A single-node cluster does not provide the same replication-based availability as a properly configured multi-node cluster.

## Option C — Local Multi-Node Cluster

Multiple CockroachDB nodes running on one computer or across several computers.

Useful for learning:

- Replication.
- Raft.
- Range placement.
- Node failure.
- Distributed request routing.

Running multiple nodes on one physical machine does not simulate independent hardware failures.

If the laptop crashes, all local nodes may disappear together.

## Option D — Production Cluster

A cluster deployed on separate infrastructure with appropriate:

- Replication.
- Security.
- Networking.
- Storage.
- Monitoring.
- Backups.
- Failure-domain placement.

A production cluster requires careful design.

---

# 2.3 Installing CockroachDB

Use the official installation instructions:

https://www.cockroachlabs.com/docs/stable/install-cockroachdb

The exact package and installation method depend on your operating system.

Typical installation choices include:

- Linux binaries.
- macOS binaries.
- Windows-compatible distribution options.
- Container images.

After installation, verify that the executable is accessible.

```bash
cockroach version
```

This prints the installed version.

If your terminal says:

```text
command not found
```

or on Windows:

```text
'cockroach' is not recognized
```

the operating system may not be able to find the executable.

This commonly happens when its directory has not been added to the PATH environment variable.

### What is PATH?

PATH is an environment variable containing directories that the operating system searches when you execute a command.

You can either add the CockroachDB executable directory to PATH or run the executable using its full path.

---

# 2.4 Understanding the CockroachDB Process

A process is a running instance of a program.

When you start CockroachDB, the operating system creates a process.

That process:

- Opens network listeners.
- Loads configuration.
- Initializes storage.
- Participates in a cluster.
- Accepts database requests.

A database node is represented by a running CockroachDB instance.

Remember:

**One executable is a program. One running instance is a process. A running CockroachDB instance is a node.**

---

# 2.5 Start a Single-Node Development Cluster

For initial SQL practice, start with a single-node cluster.

A convenient local development command is:

```bash
cockroach start-single-node \
  --insecure \
  --listen-addr=localhost:26257 \
  --http-addr=localhost:8080 \
  --store=./cockroach-data
```

This command is intended for local development, not production.

Let's understand every flag.

### `start-single-node`

Starts a single-node CockroachDB cluster.

It is suitable for development and basic SQL testing.

It disables replication-based multi-node availability.

### `--insecure`

Runs the development cluster without the normal secure transport configuration.

This is for isolated local testing.

Never expose an insecure database to an untrusted network.

### `--listen-addr`

Specifies the network address on which the node listens for connections.

Here:

```text
localhost:26257
```

`localhost` means the local computer.

`26257` is the conventional CockroachDB SQL and node communication port.

### `--http-addr`

Specifies the address used by the HTTP interface, including the DB Console.

Here:

```text
localhost:8080
```

### `--store`

Specifies where CockroachDB stores its persistent database data.

Here:

```text
./cockroach-data
```

A relative path is resolved from the current working directory.

**Important:** The command creates local database files. Do not delete the data directory unless you intentionally want to discard that development cluster's data.

---

# 2.6 What Happens When the Cluster Starts?

A successful startup produces information about:

- Node address.
- SQL address.
- HTTP address.
- Storage location.
- Cluster identity.
- Node identity.

The SQL address is used by database clients.

The HTTP address provides access to the DB Console.

Open the displayed local console address in your browser.

You should be able to inspect information about your local cluster.

### What is the DB Console?

The DB Console is CockroachDB's web-based administrative interface.

It provides information such as:

- Cluster health.
- Node status.
- SQL performance.
- Database objects.
- Jobs.
- Metrics.
- Operational information.

It is useful for understanding what is happening inside a running cluster.

---

# 2.7 Connect to CockroachDB Using SQL

Open a second terminal.

Run:

```bash
cockroach sql \
  --insecure \
  --host=localhost:26257
```

This starts the built-in SQL client.

The SQL client is an interactive program that sends SQL statements to CockroachDB and displays the results.

You should see a SQL prompt.

Now execute:

```sql
SELECT version();
```

This asks the database to return its version information.

Next:

```sql
SHOW DATABASES;
```

This lists databases accessible in the current context.

Exit the shell using:

```sql
\q
```

---

# 2.8 Understanding the SQL Connection

An application does not normally execute SQL by directly accessing database files.

It connects to the database through a network interface.

Example:

```text
PYTHON APPLICATION
       |
       | PostgreSQL-compatible protocol
       |
       v
COCKROACHDB NODE
       |
       v
SQL EXECUTION
```

A connection string describes how the client connects.

Example development connection string:

```text
postgresql://root@localhost:26257/defaultdb?sslmode=disable
```

Break it down:

| Component | Meaning |
|---|---|
| `postgresql://` | PostgreSQL-compatible connection scheme |
| `root` | Database username |
| `localhost` | Database host |
| `26257` | Database port |
| `defaultdb` | Database name |
| `sslmode=disable` | Disables TLS for this local insecure development example |

### What is a host?

A host is the network machine or address where the service runs.

### What is a port?

A port identifies a particular network service endpoint on a host.

A computer can run many network services simultaneously.

Ports help direct traffic to the correct service.

### What is TLS?

Transport Layer Security is a protocol that protects network communication using encryption and authentication mechanisms.

Production database connections should use appropriate secure configuration.

---

# 2.9 Understanding Multi-Node Clusters

Now let's understand the difference between a single-node cluster and a multi-node cluster.

Single-node:

```text
       CLUSTER
          |
        NODE 1
          |
       DATABASE
```

Multi-node:

```text
            CLUSTER
               |
       +-------+-------+
       |       |       |
       v       v       v
     NODE 1  NODE 2  NODE 3
```

In a multi-node cluster, nodes communicate through network connections.

Each node has its own node identity.

A node identity is an identifier assigned to a node within the cluster.

All nodes share a cluster identity.

A cluster identity identifies the cluster to which the nodes belong.

### Why does cluster identity matter?

Imagine accidentally starting a node with an incorrect data directory.

It might create a new cluster instead of joining the existing cluster.

That can produce confusing results.

Always verify the cluster ID and node ID when troubleshooting startup and join problems.

---

# 2.10 Start a Local Multi-Node Development Cluster

For distributed experiments, use the official `cockroach demo` command.

A demo cluster is designed for experimentation and can create a temporary multi-node environment.

For example:

```bash
cockroach demo --nodes 3
```

This starts a local demonstration cluster with three nodes and an interactive SQL shell.

The exact behaviour and options depend on the installed CockroachDB version.

You can inspect available options using:

```bash
cockroach demo --help
```

### Why use `cockroach demo`?

It is convenient for learning because it avoids manually creating every node and configuring all the networking details.

It is particularly useful when experimenting with:

- Multiple nodes.
- Distributed SQL.
- Multi-region simulations.
- Data locality.

### Important limitation

A demo cluster is not a production cluster.

It is intended for experimentation.

Do not treat its performance or failure behaviour as a production benchmark.

---

# 2.11 Understanding the Real Multi-Node Startup Process

For a manually managed self-hosted cluster, nodes are started using:

```bash
cockroach start
```

A simplified startup workflow is:

```text
1. Prepare node storage
        |
        v
2. Start initial nodes
        |
        v
3. Configure join addresses
        |
        v
4. Initialize the cluster
        |
        v
5. Verify node membership
        |
        v
6. Connect using SQL
```

### What is a join address?

A join address tells a node where to contact existing or initial cluster nodes.

### What is initialization?

Initialization is the process that completes the setup of a new multi-node CockroachDB cluster.

The `cockroach init` command performs the one-time initialization.

### What is an advertised address?

An advertised address is the address a node tells other nodes to use when communicating with it.

A node must advertise an address reachable by its peers.

This is especially important in cloud and container deployments.

### Why not manually configure three nodes immediately?

Because learning the SQL interface and internal architecture first is more useful than debugging network configuration before understanding the system.

We'll use a convenient development environment initially and inspect real cluster behaviour as our knowledge grows.

---

# 2.12 Common CLI Commands

Here are useful commands to become familiar with.

| Command | Purpose |
|---|---|
| `cockroach version` | Display version |
| `cockroach help` | Display general help |
| `cockroach start` | Start a cluster node |
| `cockroach start-single-node` | Start a single-node cluster |
| `cockroach init` | Initialize a new multi-node cluster |
| `cockroach sql` | Open SQL client |
| `cockroach demo` | Start a temporary demonstration cluster |
| `cockroach node status` | Inspect node status |
| `cockroach sqlfmt` | Format SQL |
| `cockroach cert` | Generate certificates |

To learn about a specific command:

```bash
cockroach start --help
```

or:

```bash
cockroach sql --help
```

---

# 2.13 Security Warning: Development vs Production

This distinction is extremely important.

A local insecure cluster is convenient for learning.

It is not a secure production deployment.

Production systems should use:

- Secure connections.
- Proper authentication.
- Certificate management where applicable.
- Network restrictions.
- Least-privilege access.
- Secret management.
- Monitoring.

### What is least privilege?

Least privilege means giving a user or service only the permissions required to perform its work.

For example:

A reporting application may need to read data.

It should not automatically be allowed to delete every database table.

### What is a certificate?

A digital certificate helps establish the identity of a system during secure communication.

CockroachDB provides certificate-related CLI functionality for self-hosted secure deployments.

---

# 2.14 Troubleshooting the Development Environment

### Problem 1: Command not found

Possible cause:

- Executable not installed.
- Executable directory missing from PATH.

Solution:

- Verify installation.
- Locate the executable.
- Run it using its full path or configure PATH.

### Problem 2: Port already in use

A port is already being used by another process.

For example, another database may already be listening on port `26257`.

Solution:

- Identify the process using the port.
- Stop the conflicting process if appropriate.
- Or configure a different port.

### Problem 3: Connection refused

The client cannot establish a connection to the specified address.

Possible causes:

- CockroachDB is not running.
- Incorrect hostname.
- Incorrect port.
- Network restrictions.
- Incorrect listening address.

### Problem 4: Cannot open DB Console

Check:

- Whether the node is running.
- Whether the HTTP address is correct.
- Whether the port is accessible.
- Whether a browser proxy or firewall is interfering.

### Problem 5: Data disappears after restarting

Check whether you used:

```text
--store=type=mem
```

An in-memory store is temporary.

Persistent development data requires a suitable disk-backed store.

---

# 2.15 Chapter 02 — Practical Lab

Your task:

1. Install CockroachDB.
2. Verify its version.
3. Start a local single-node cluster.
4. Open the DB Console.
5. Connect using the SQL CLI.
6. Run `SELECT version();`.
7. Run `SHOW DATABASES;`.
8. Start a demo multi-node cluster.
9. Inspect the available node information.
10. Stop the development environment correctly.

### Expected understanding

You should know:

- What a node is.
- What a cluster is.
- What a SQL client is.
- How applications connect.
- What a connection string contains.
- Why local insecure mode is not suitable for production.
- Why a single-node cluster is not equivalent to a replicated multi-node cluster.

### Completion checklist

- [ ] CockroachDB installed.
- [ ] Version verified.
- [ ] Single-node cluster started.
- [ ] DB Console opened.
- [ ] SQL CLI connected.
- [ ] SQL query executed.
- [ ] Demo multi-node cluster started.
- [ ] Connection details understood.
- [ ] Security differences understood.

---

# 📘 CHAPTER 03 — SQL & RELATIONAL DATA MODELLING

Now we are going to build our first proper database.

Imagine you're creating a college management system.

We need to store:

- Students.
- Courses.
- Teachers.
- Enrollments.
- Marks.

Let's design it properly instead of throwing everything into one table and hoping for divine intervention. 😭

# 3.1 Create a Database

A database is a logical container for related database objects.

Create one:

```sql
CREATE DATABASE college;
```

Switch to it:

```sql
USE college;
```

You can verify the current database using:

```sql
SELECT current_database();
```

---

# 3.2 Create a Table

A table stores records using rows and columns.

Let's create students.

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name STRING NOT NULL,
    branch STRING NOT NULL,
    admission_year INT
);
```

Let's explain every part.

### `CREATE TABLE`

Creates a new table.

### `students`

The table name.

### `student_id`

The column name.

### `INT`

An integer data type.

An integer is a whole number without a fractional part.

### `PRIMARY KEY`

A primary key uniquely identifies each row in a table.

For example:

```text
101 = Aman
102 = Rahul
103 = Priya
```

You cannot have two rows with the same primary-key value.

### `STRING`

A text data type supported by CockroachDB.

### `NOT NULL`

Prevents a column from containing a SQL NULL value.

### `admission_year INT`

Defines an integer column that may contain a missing value because no `NOT NULL` constraint was specified.

---

# 3.3 Understanding NULL

NULL is one of the most misunderstood SQL concepts.

NULL does not mean:

- Zero.
- Empty string.
- False.
- A normal missing text value.

NULL represents the absence of a value or an unknown value.

Example:

| student_id | name | phone |
|---|---|---|
| 101 | Aman | 9876543210 |
| 102 | Rahul | NULL |

Rahul's phone number is unknown or not provided.

You cannot correctly test NULL using:

```sql
phone = NULL
```

Instead:

```sql
SELECT *
FROM students
WHERE phone IS NULL;
```

To find non-NULL values:

```sql
SELECT *
FROM students
WHERE phone IS NOT NULL;
```

Why?

SQL uses three-valued logic:

- TRUE.
- FALSE.
- UNKNOWN.

A comparison involving NULL often produces UNKNOWN rather than TRUE or FALSE.

This is why SQL provides `IS NULL` and `IS NOT NULL`.

---

# 3.4 Insert Records

Use INSERT:

```sql
INSERT INTO students
(student_id, name, branch, admission_year)
VALUES
(101, 'Aman', 'CSE', 2025);
```

Insert multiple records:

```sql
INSERT INTO students
(student_id, name, branch, admission_year)
VALUES
(102, 'Rahul', 'IT', 2025),
(103, 'Priya', 'ECE', 2024),
(104, 'Neha', 'CSE', 2025);
```

The database stores each inserted row.

Verify:

```sql
SELECT *
FROM students;
```

---

# 3.5 Retrieve Data Using SELECT

`SELECT` retrieves information.

```sql
SELECT *
FROM students;
```

The `*` means all columns.

To select specific columns:

```sql
SELECT name, branch
FROM students;
```

### WHERE

`WHERE` filters rows according to a condition.

```sql
SELECT *
FROM students
WHERE branch = 'CSE';
```

### Comparison operators

| Operator | Meaning |
|---|---|
| `=` | Equal |
| `<>` | Not equal |
| `!=` | Not equal |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal |
| `<=` | Less than or equal |

Example:

```sql
SELECT *
FROM students
WHERE admission_year >= 2025;
```

### AND

Both conditions must be true.

```sql
SELECT *
FROM students
WHERE branch = 'CSE'
AND admission_year = 2025;
```

### OR

At least one condition must be true.

```sql
SELECT *
FROM students
WHERE branch = 'CSE'
OR branch = 'IT';
```

### NOT

Negates a condition.

```sql
SELECT *
FROM students
WHERE NOT branch = 'CSE';
```

---

# 3.6 ORDER BY

`ORDER BY` sorts query results.

Ascending:

```sql
SELECT *
FROM students
ORDER BY name ASC;
```

Descending:

```sql
SELECT *
FROM students
ORDER BY admission_year DESC;
```

Ascending means smallest-to-largest or A-to-Z, depending on the data type.

Descending means largest-to-smallest or Z-to-A.

---

# 3.7 LIMIT and OFFSET

`LIMIT` restricts how many rows are returned.

```sql
SELECT *
FROM students
LIMIT 2;
```

`OFFSET` skips a specified number of rows.

```sql
SELECT *
FROM students
ORDER BY student_id
LIMIT 2 OFFSET 2;
```

This retrieves two rows after skipping the first two.

Pagination means dividing a large result set into smaller pages.

For production pagination, keyset pagination is often preferable to very large offsets because large offsets can become expensive.

---

# 3.8 Update Records

Use UPDATE:

```sql
UPDATE students
SET branch = 'CSE'
WHERE student_id = 102;
```

This changes Rahul's branch.

### Extremely important warning

Without a WHERE clause:

```sql
UPDATE students
SET branch = 'CSE';
```

You update every row.

Always verify the target rows before executing important updates.

A safe workflow is:

```sql
SELECT *
FROM students
WHERE student_id = 102;

UPDATE students
SET branch = 'CSE'
WHERE student_id = 102;
```

---

# 3.9 Delete Records

Use DELETE:

```sql
DELETE FROM students
WHERE student_id = 104;
```

Without a WHERE clause:

```sql
DELETE FROM students;
```

You delete every row in the table.

The table structure remains, but its records are removed.

Compare:

```sql
DROP TABLE students;
```

This removes the table itself.

---

# 3.10 Primary Keys

A primary key uniquely identifies a record.

Example:

```sql
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name STRING NOT NULL
);
```

Why do we need primary keys?

Imagine two students named Rahul.

A name cannot reliably identify one specific student.

A unique student ID solves this problem.

### Composite primary key

A composite primary key contains more than one column.

Example:

```sql
CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id)
);
```

The combination of student ID and course ID identifies an enrollment.

This prevents the same student from being enrolled in the same course twice under this key design.

---

# 3.11 Foreign Keys

A foreign key establishes a relationship between tables.

Create courses:

```sql
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name STRING NOT NULL
);
```

Now create enrollments:

```sql
CREATE TABLE enrollments (
    student_id INT,
    course_id INT,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);
```

Let's understand.

The `student_id` column references the primary key in the students table.

The `course_id` column references the primary key in the courses table.

### What is referential integrity?

Referential integrity means relationships between records remain valid.

For example, an enrollment should not refer to a student that does not exist.

A foreign-key constraint helps enforce this rule.

---

# 3.12 Constraints

A constraint is a rule that restricts which values can be stored.

Let's understand the common constraints.

### PRIMARY KEY

Uniquely identifies rows.

### NOT NULL

Prevents a column from containing NULL.

### UNIQUE

Prevents duplicate values within the uniqueness scope.

```sql
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    email STRING UNIQUE
);
```

### CHECK

Requires a Boolean condition to be satisfied.

```sql
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    price DECIMAL CHECK (price >= 0)
);
```

### DEFAULT

Provides a value when an INSERT statement does not specify one.

```sql
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    status STRING DEFAULT 'active'
);
```

Insert:

```sql
INSERT INTO users(user_id)
VALUES (1);
```

The status receives the default value.

**Important:** A constraint is enforced by the database, not merely by the application interface.

This is valuable because several applications may write to the same database.

---

# 3.13 Data Types

A data type defines what kind of value a column can store.

Common CockroachDB data types include:

| Data type | Purpose |
|---|---|
| `INT` | Integer numbers |
| `STRING` | Text |
| `BOOL` | True or false |
| `DECIMAL` | Exact decimal arithmetic |
| `FLOAT` | Approximate floating-point values |
| `DATE` | Calendar date |
| `TIMESTAMP` | Date and time |
| `UUID` | Universally unique identifier |
| `JSONB` | Structured JSON data |
| `BYTES` | Binary data |

### INT

```sql
age INT
```

Used for whole numbers.

### DECIMAL

```sql
amount DECIMAL(12,2)
```

Stores decimal values with defined precision and scale.

Precision is the total number of digits.

Scale is the number of digits after the decimal point.

For financial amounts, exact decimal arithmetic is generally preferable to floating-point arithmetic.

### FLOAT

Floating-point types represent approximate real numbers.

They are useful for scientific and measurement calculations, but rounding behaviour makes them unsuitable for many exact financial calculations.

### DATE

```sql
admission_date DATE
```

Stores a calendar date.

### TIMESTAMP

Stores date-and-time information.

Time-zone handling requires careful design.

A timestamp without time zone does not itself represent a globally unambiguous instant in the same way as a UTC-normalized instant.

### UUID

UUID stands for Universally Unique Identifier.

It is a 128-bit identifier designed to provide a very large identifier space.

Example:

```text
550e8400-e29b-41d4-a716-446655440000
```

UUIDs are useful when identifiers need to be generated across multiple systems.

### JSONB

JSONB stores JSON data in a binary-oriented representation.

JSON stands for JavaScript Object Notation.

It is a text-based format for representing structured data using objects, arrays, strings, numbers, booleans, and null values.

Example:

```json
{
  "name": "Aman",
  "skills": ["C", "C++", "Python"]
}
```

JSONB is useful when some fields are flexible or naturally document-shaped.

It does not mean every table should become one giant JSON document.

### BYTES

Stores binary information.

Binary data consists of bytes rather than human-readable text.

---

# 3.14 Relationships Between Tables

There are three common relationship patterns.

## One-to-One

One record relates to one record.

Example:

```text
STUDENT ---- STUDENT_PROFILE
   1              1
```

## One-to-Many

One record relates to multiple records.

Example:

```text
TEACHER
   |
   +---- COURSE 1
   |
   +---- COURSE 2
   |
   +---- COURSE 3
```

## Many-to-Many

Multiple records relate to multiple records.

Example:

```text
STUDENT 1 ---- COURSE A
STUDENT 1 ---- COURSE B
STUDENT 2 ---- COURSE A
STUDENT 2 ---- COURSE C
```

Many-to-many relationships are commonly implemented using an intermediate junction table.

Our `enrollments` table performs that role.

---

# 3.15 JOIN Operations

A JOIN combines rows from multiple tables using a relationship or matching condition.

Suppose:

**Students**

| student_id | name |
|---|---|
| 101 | Aman |
| 102 | Rahul |

**Enrollments**

| student_id | course_id |
|---|---|
| 101 | 1 |
| 101 | 2 |
| 102 | 1 |

Query:

```sql
SELECT
    students.name,
    enrollments.course_id
FROM students
JOIN enrollments
ON students.student_id = enrollments.student_id;
```

The database combines matching records.

### INNER JOIN

Returns rows that match in both sides of the join.

### LEFT JOIN

Returns all rows from the left side and matching rows from the right side.

If there is no match, right-side columns contain NULL.

### RIGHT JOIN

Returns all rows from the right side and matching rows from the left side.

### FULL OUTER JOIN

Returns matching rows plus unmatched rows from both sides.

A JOIN is not simply a visual operation.

The database must choose a physical strategy for combining records.

We'll study distributed joins and their performance in Module 02.

---

# 3.16 Aggregate Functions

Aggregate functions calculate a result from multiple rows.

Examples:

```sql
SELECT COUNT(*)
FROM students;
```

Counts rows.

```sql
SELECT AVG(admission_year)
FROM students;
```

Calculates the average admission year.

Other common aggregate functions include:

- `SUM()`
- `MIN()`
- `MAX()`
- `COUNT()`
- `AVG()`

### GROUP BY

Groups rows based on selected columns.

```sql
SELECT branch, COUNT(*)
FROM students
GROUP BY branch;
```

This calculates the number of students in each branch.

### HAVING

Filters groups after aggregation.

```sql
SELECT branch, COUNT(*)
FROM students
GROUP BY branch
HAVING COUNT(*) > 5;
```

This returns branches with more than five students.

---

# 3.17 Transactions in SQL

A transaction groups several database operations.

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 202;

COMMIT;
```

If the transaction should not proceed:

```sql
ROLLBACK;
```

A transaction helps ensure that related changes are handled together.

We will deeply study transaction coordination and distributed transactions in Chapter 07.

For now, remember:

**A transaction is not merely a group of SQL statements. It is a logical unit of work governed by transactional rules.**

---

# 3.18 A Complete Relational College Database

Let's combine our learning.

```sql
CREATE DATABASE college;
USE college;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name STRING NOT NULL,
    branch STRING NOT NULL,
    admission_year INT
);

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY,
    teacher_name STRING NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name STRING NOT NULL,
    teacher_id INT REFERENCES teachers(teacher_id)
);

CREATE TABLE enrollments (
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    PRIMARY KEY (student_id, course_id)
);
```

Insert sample data:

```sql
INSERT INTO students VALUES
(101, 'Aman', 'CSE', 2025),
(102, 'Rahul', 'IT', 2025),
(103, 'Priya', 'ECE', 2024);

INSERT INTO teachers VALUES
(1, 'Dr Sharma'),
(2, 'Dr Verma');

INSERT INTO courses VALUES
(10, 'DBMS', 1),
(20, 'Operating Systems', 2);

INSERT INTO enrollments VALUES
(101, 10),
(101, 20),
(102, 10),
(103, 20);
```

Retrieve enrollment information:

```sql
SELECT
    students.name,
    courses.course_name
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;
```

This is a real relational data model.

---

# 3.19 Chapter 03 — Engineering Mistakes

### Mistake 1: Using names as primary keys

Names are not reliably unique.

Use a suitable identifier.

### Mistake 2: Storing everything in one table

This can produce duplicated information and update anomalies.

An update anomaly occurs when duplicated information must be changed in multiple places and some copies become inconsistent.

### Mistake 3: Ignoring foreign keys

Applications can accidentally create invalid relationships.

### Mistake 4: Using FLOAT for money

Floating-point values are approximate.

Use an appropriate exact decimal representation for monetary amounts.

### Mistake 5: Ignoring NULL

NULL has special comparison and logical behaviour.

### Mistake 6: Running UPDATE without WHERE

You may accidentally update every row.

### Mistake 7: Overusing JSONB

Flexible storage is useful, but relational columns are often better for structured data that requires constraints, joins, and predictable querying.

---

# 3.20 Chapter 03 — Practice Questions

1. What is a relational database?
2. Explain rows and columns.
3. What is a primary key?
4. What is a foreign key?
5. What is referential integrity?
6. What is NULL?
7. Why does SQL use three-valued logic?
8. Explain UNIQUE and CHECK constraints.
9. Explain DECIMAL versus FLOAT.
10. What is JSONB?
11. Explain one-to-many relationships.
12. Why do we need junction tables?
13. What is an INNER JOIN?
14. What is GROUP BY?
15. What is HAVING?
16. Why should database constraints not exist only in application code?

### Practical challenge

Extend the college database with:

- Attendance.
- Examination results.
- Subjects.
- Departments.

Make sure relationships are correct.

Write at least:

- Five INSERT statements.
- Five SELECT statements.
- Three UPDATE statements.
- Two DELETE statements.
- Three JOIN queries.
- Two aggregate queries.

### Completion checklist

- [ ] Database created.
- [ ] Tables created.
- [ ] Primary keys understood.
- [ ] Foreign keys understood.
- [ ] Constraints understood.
- [ ] NULL understood.
- [ ] SQL CRUD practiced.
- [ ] Relationships designed.
- [ ] JOIN queries executed.
- [ ] Aggregations practiced.
- [ ] Complete college database implemented.

---

# 📘 CHAPTER 04 — COCKROACHDB INTERNAL ARCHITECTURE

Now we enter the engine room.

Up to this point, you've been writing SQL.

But what happens after you execute:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

Does CockroachDB simply search one file?

No.

A distributed SQL database must understand your request, plan its execution, locate the data, coordinate distributed operations, and return the result.

Let's open the hood. 🔧

# 4.1 The Complete Architectural Picture

CockroachDB uses a layered architecture.

A simplified representation:

```text
              APPLICATION
                   |
                   v
          POSTGRESQL-COMPATIBLE
               SQL API
                   |
                   v
          +-------------------+
          |     SQL LAYER     |
          |                   |
          | Parser            |
          | Optimizer         |
          | Physical Planner  |
          | Execution Engine  |
          +-------------------+
                   |
                   v
          +-------------------+
          | TRANSACTION LAYER |
          |                   |
          | Transaction       |
          | Coordination      |
          | MVCC               |
          +-------------------+
                   |
                   v
          +-------------------+
          |   DISTRIBUTION    |
          |       LAYER       |
          |                   |
          | Keyspace           |
          | Ranges             |
          | Routing            |
          +-------------------+
                   |
                   v
          +-------------------+
          |  REPLICATION      |
          |      LAYER        |
          |                   |
          | Raft              |
          | Replicas          |
          | Consensus         |
          +-------------------+
                   |
                   v
          +-------------------+
          |   STORAGE LAYER   |
          |                   |
          | Pebble            |
          | Persistent Data   |
          +-------------------+
```

This diagram is a learning abstraction.

Real CockroachDB internals have additional subsystems and interactions, and transaction coordination spans multiple architectural layers.

---

# 4.2 SQL Layer

The SQL layer is the interface between applications and CockroachDB's underlying storage system.

It converts high-level SQL statements into lower-level operations.

The main SQL sublayers are:

1. SQL API.
2. Parser.
3. Cost-based optimizer.
4. Physical planner.
5. SQL execution engine.

Let's understand each.

## 4.2.1 SQL API

An API is a defined interface through which software components communicate.

CockroachDB exposes a PostgreSQL-compatible SQL API.

A client sends a SQL request through a database connection.

Example:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

The SQL API receives the request.

## 4.2.2 SQL Parser

A parser converts SQL text into a structured representation.

Consider:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

The parser identifies:

```text
SELECT
   |
   +---- COLUMN: name
   |
   +---- FROM: students
   |
   +---- WHERE
            |
            +---- student_id = 101
```

It checks whether the statement follows the expected SQL grammar.

A parser does not necessarily determine the most efficient way to execute the query.

Its main job is understanding the statement's structure.

## 4.2.3 Abstract Syntax Tree

AST means Abstract Syntax Tree.

It is a tree-shaped representation of a program or statement.

The word "abstract" means the representation focuses on the meaningful structure rather than every detail of the original text.

For example:

```sql
SELECT name FROM students;
```

Can be represented conceptually as:

```text
          SELECT
             |
          COLUMN
             |
            name
             |
           FROM
             |
          students
```

The actual internal representation is more sophisticated.

Why use an AST?

Because structured data is easier for software to inspect, transform, validate, and analyze than an unstructured SQL string.

## 4.2.4 Cost-Based Optimizer

The optimizer considers possible execution plans and estimates their costs.

Imagine this query:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

The database could:

**Plan A:** Examine every row.

**Plan B:** Use an appropriate index.

If the table contains millions of records, Plan B may be significantly more efficient.

The optimizer uses information such as:

- Table statistics.
- Estimated row counts.
- Available indexes.
- Filter conditions.
- Join relationships.
- Estimated execution costs.

### What are statistics?

Statistics are information about stored data that helps the optimizer estimate query behaviour.

For example:

- How many rows a table contains.
- How many distinct values a column contains.
- How values are distributed.

Statistics help the database make better decisions.

### What is cardinality?

Cardinality describes the number of distinct values in a column or the number of rows in a result, depending on context.

For example:

```text
branch column:

CSE
CSE
IT
ECE
CSE
```

There are five rows but three distinct branch values.

Understanding cardinality helps explain why some filters and indexes are more selective than others.

## 4.2.5 Logical Query Plan

A logical query plan describes what operations must happen.

For example:

```text
Read students
     |
Filter student_id = 101
     |
Return name
```

It describes the required operations without necessarily specifying exactly which machines execute them.

## 4.2.6 Physical Planner

A physical planner converts logical operations into an executable strategy.

In a distributed database, the plan may involve:

- Local operations.
- Remote operations.
- Data exchange.
- Distributed scans.
- Distributed joins.

A physical plan describes how the database will perform the requested work.

## 4.2.7 SQL Execution Engine

The execution engine runs the physical plan.

It performs the required reads, writes, filtering, joining, and other operations.

It interacts with lower layers to retrieve and modify data.

### Important distinction

The SQL layer understands the request and executes its plan.

The lower distributed storage architecture handles data location, transaction coordination, replication, and persistence.

---

# 4.3 The Transaction Layer

The transaction layer helps coordinate database operations that must behave as one logical unit.

Imagine:

```text
Transaction:
    |
    +---- Read account A
    |
    +---- Subtract ₹1000
    |
    +---- Read account B
    |
    +---- Add ₹1000
    |
    +---- Commit
```

A transaction may involve data stored in multiple ranges.

The transaction layer must coordinate those operations while preserving transactional guarantees.

### What is a transaction coordinator?

A transaction coordinator is the component responsible for coordinating the execution and completion of a transaction.

In CockroachDB, the node receiving a transaction request commonly acts as the gateway node for that transaction.

The gateway node coordinates operations with the nodes responsible for the relevant ranges.

### What is a gateway node?

The gateway node is the node through which the client transaction is initially handled.

It can coordinate requests to other nodes.

The gateway node is not necessarily the node storing every record involved in the transaction.

---

# 4.4 The Distribution Layer

Now suppose our database contains:

```text
student_id = 101
student_id = 102
student_id = 103
student_id = 104
```

The records are not necessarily all stored on one node.

The distribution layer helps organize the keyspace and route operations to the correct ranges.

### What is a key?

A key identifies a value in a key-value storage system.

Example:

```text
student/101/name
```

This key identifies a particular piece of information.

### What is a key-value pair?

A key-value pair consists of:

- A key.
- Its associated value.

Example:

```text
KEY:   student/101/name
VALUE: Aman
```

### What is keyspace?

The keyspace is the collection of keys managed by the database.

CockroachDB represents its underlying distributed data using an ordered keyspace.

### What does ordered mean?

Keys have an ordering.

The database can determine which keys come before or after other keys according to its key-encoding and comparison rules.

This allows it to divide the keyspace into ranges.

---

# 4.5 The Replication Layer

The replication layer maintains copies of data across nodes and coordinates changes between those copies.

Suppose a range has three replicas:

```text
               RANGE A
                  |
          +-------+-------+
          |       |       |
          v       v       v
        NODE 1  NODE 2  NODE 3
        COPY    COPY    COPY
```

If one node becomes unavailable, the remaining replicas may still form a quorum.

### What is replication?

Replication means creating and maintaining additional copies of data.

### What is synchronous replication?

Synchronous replication requires the relevant replication acknowledgement process to complete before the write is considered committed.

This provides stronger consistency guarantees than simply sending updates to copies without waiting.

CockroachDB uses quorum-based replication for replicated ranges.

### What is a replica?

A replica is one copy of a range.

### What is consensus?

Consensus is a protocol-based process by which distributed participants agree on an ordered sequence of operations.

CockroachDB uses Raft for replicated range consensus.

We will study Raft in Chapter 06.

---

# 4.6 The Storage Layer

The storage layer handles persistent storage of the database's underlying data.

CockroachDB uses Pebble as its storage engine.

Pebble is an embedded key-value storage engine.

### What does embedded mean?

An embedded storage engine runs as part of the database process rather than requiring a separate database server for every storage operation.

### What does persistent mean?

Persistent data survives process restarts and ordinary machine reboots, subject to the storage system's durability guarantees.

### What is a storage engine?

A storage engine is the component that manages low-level data storage and retrieval.

It handles tasks such as:

- Writing records.
- Reading records.
- Maintaining on-disk data structures.
- Managing internal storage files.
- Supporting efficient key-value access.

### What is an LSM tree?

LSM stands for Log-Structured Merge-tree.

It is a data structure used by storage engines to organize writes and reads.

A simplified idea:

1. New changes are first buffered in memory.
2. Data is written to persistent storage structures.
3. Immutable sorted files are created.
4. Background compaction merges files to manage storage organization.

An immutable file is a file that is not modified in place after creation.

Compaction is a process of merging and reorganizing storage files.

Pebble uses an LSM-based storage architecture.

The details of storage-engine internals are an advanced topic, but the key point is that CockroachDB does not simply save every SQL row as a separate ordinary text file.

---

# 4.7 What Is an RPC?

RPC stands for Remote Procedure Call.

It is a communication technique in which one process requests an operation from another process over a network.

Imagine Node 1 needs data managed by Node 2.

```text
NODE 1
   |
   | RPC request
   v
NETWORK
   |
   v
NODE 2
   |
   | Performs operation
   v
RESPONSE
```

An RPC makes communication between distributed processes possible through a structured request-response mechanism.

CockroachDB uses RPC communication between nodes.

### Why is RPC important?

Because different parts of a distributed query or transaction may need to execute on different machines.

---

# 4.8 What Is a Gateway Node?

Suppose your application connects to Node 1.

```text
APPLICATION
     |
     v
  NODE 1
     |
     +------ NODE 2
     |
     +------ NODE 3
```

Node 1 receives the request.

It may need to contact other nodes to access the required data.

Node 1 is the gateway for that client request.

### Does every request go to one permanent gateway?

No.

Applications can connect to different nodes.

CockroachDB nodes are designed to expose the SQL interface, allowing requests to be sent to different nodes in the cluster.

A load balancer can distribute client connections across available nodes.

### What is a load balancer?

A load balancer distributes incoming traffic across multiple available servers.

Its purpose may include:

- Distributing connections.
- Improving resource utilization.
- Avoiding a single overloaded endpoint.
- Redirecting traffic away from unavailable nodes.

A load balancer does not replace database transaction coordination.

---

# 4.9 Following a Complete SQL Request

This is one of the most important exercises in this module.

Suppose the application executes:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

Let's follow the request.

### Step 1 — Client connection

The application connects to a CockroachDB node using a compatible SQL driver.

### Step 2 — SQL request

The application sends the query.

### Step 3 — Parsing

The SQL parser checks the statement's structure and produces an AST.

### Step 4 — Optimization

The optimizer evaluates possible execution strategies.

### Step 5 — Physical planning

The physical planner determines how to execute the query.

### Step 6 — Data access

The execution engine requests the required data through the lower database layers.

### Step 7 — Key routing

The distributed key-value layer determines which range contains the relevant key.

### Step 8 — Node communication

If necessary, the request is routed to the node responsible for the range.

### Step 9 — Storage access

The storage engine retrieves the required value.

### Step 10 — Result processing

The execution engine constructs the result.

### Step 11 — Response

The database sends the result to the client.

Visual flow:

```text
APPLICATION
    |
    v
SQL CONNECTION
    |
    v
SQL PARSER
    |
    v
AST
    |
    v
QUERY OPTIMIZER
    |
    v
PHYSICAL PLAN
    |
    v
SQL EXECUTION ENGINE
    |
    v
DISTRIBUTED KV LAYER
    |
    v
RANGE ROUTING
    |
    v
RELEVANT NODE
    |
    v
PEBBLE STORAGE
    |
    v
QUERY RESULT
    |
    v
APPLICATION
```

This is a conceptual execution flow. Real execution may involve parallel operations, caches, multiple ranges, and distributed coordination.

---

# 4.10 A Complete Write Request

Now consider:

```sql
INSERT INTO students
(student_id, name, branch)
VALUES
(105, 'Karan', 'CSE');
```

The write path is more complicated than a simple read.

A simplified sequence:

```text
APPLICATION
    |
    v
SQL PARSER
    |
    v
QUERY PLANNER
    |
    v
SQL EXECUTION
    |
    v
TRANSACTION LAYER
    |
    v
KEY-VALUE WRITE
    |
    v
REPLICATION
    |
    v
QUORUM AGREEMENT
    |
    v
COMMIT
    |
    v
APPLICATION RESPONSE
```

Why does the write need replication?

Because a database designed for distributed resilience should not depend on only one machine's copy of critical data.

The actual commit path involves transaction state, range replication, and storage-level durability.

We will study this thoroughly in Chapters 06 and 07.

---

# 4.11 Architecture Comparison

Let's compare responsibilities.

| Layer | Main Responsibility |
|---|---|
| SQL | Understand and execute SQL |
| Transaction | Coordinate transactional operations |
| Distribution | Locate and route data |
| Replication | Maintain consistent replicas |
| Storage | Persist and retrieve key-value data |

Remember:

The layers are conceptual responsibilities, not necessarily five completely independent processes.

A single CockroachDB node contains components from multiple layers.

---

# 4.12 Chapter 04 — Practical Investigation

Start your local CockroachDB cluster.

Run:

```sql
SELECT version();
```

Inspect databases:

```sql
SHOW DATABASES;
```

Inspect tables:

```sql
SHOW TABLES;
```

Inspect a query plan:

```sql
EXPLAIN
SELECT *
FROM students
WHERE student_id = 101;
```

`EXPLAIN` shows how CockroachDB plans a query.

Do not worry if the output looks unfamiliar initially.

Your task is to identify:

- The query operation.
- The selected table.
- The filter.
- Any index-related information.
- The overall plan structure.

### Questions

1. What is the purpose of the SQL layer?
2. What does the parser produce?
3. What is an AST?
4. Why does the optimizer exist?
5. What is the difference between a logical and physical plan?
6. What does the execution engine do?
7. What is a gateway node?
8. What is RPC?
9. What is the distribution layer responsible for?
10. Why does CockroachDB need a replication layer?
11. What is Pebble?
12. What is an LSM tree?
13. Trace a SELECT request through the architecture.
14. Explain the simplified write path.

### Completion checklist

- [ ] SQL layer understood.
- [ ] Parser understood.
- [ ] AST understood.
- [ ] Optimizer understood.
- [ ] Physical planning understood.
- [ ] Execution engine understood.
- [ ] Transaction layer understood.
- [ ] Distribution layer understood.
- [ ] Replication layer understood.
- [ ] Storage layer understood.
- [ ] RPC understood.
- [ ] Gateway node understood.
- [ ] Read and write paths explained.

---

# 📘 CHAPTER 05 — DISTRIBUTED KEY-VALUE STORAGE

Now we need to understand something surprising.

You write:

```sql
INSERT INTO students
VALUES (101, 'Aman', 'CSE');
```

You see a relational table.

But underneath, CockroachDB organizes data using a distributed key-value representation.

Let's understand that transformation.

# 5.1 What Is a Key-Value Store?

A key-value store organizes information into pairs.

Each pair contains:

- A key.
- A value.

Example:

```text
KEY                     VALUE
---------------------------------------
student/101/name        Aman
student/101/branch      CSE
student/102/name        Rahul
student/102/branch      IT
```

The key identifies the value.

Think of a dictionary:

```python
student = {
    "101": "Aman",
    "102": "Rahul"
}
```

The identifier is used to retrieve the associated information.

A key-value storage system provides a similar basic model, though real database keys and values have more sophisticated encodings and semantics.

---

# 5.2 Why Use Key-Value Storage Internally?

Key-value storage provides a flexible low-level foundation.

A relational database can translate higher-level structures into lower-level keys and values.

For example:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

The SQL layer handles relational semantics.

The lower storage layers handle the encoded key-value representation.

This separation allows the database to expose SQL while using an underlying distributed storage architecture.

---

# 5.3 What Is an Ordered Keyspace?

A keyspace is the complete collection of keys.

In CockroachDB, the underlying keyspace is organized in an ordered manner.

A simplified illustration:

```text
KEY A
KEY B
KEY C
KEY D
KEY E
KEY F
```

The database can determine the ordering of keys.

This matters because ordered keys can be divided into contiguous ranges.

### What does contiguous mean?

Contiguous means connected or adjacent without gaps in the relevant ordered sequence.

A range represents a contiguous section of the keyspace.

---

# 5.4 What Is a Range?

A range is the fundamental unit of data distribution and replication in CockroachDB.

It contains a contiguous section of the ordered keyspace.

Example:

```text
ENTIRE KEYSPACE
----------------------------------

RANGE 1:
[A ---------------- D)

RANGE 2:
[D ---------------- H)

RANGE 3:
[H ---------------- M)

RANGE 4:
[M ---------------- Z)
```

The notation `[A, D)` means:

- Include the starting boundary A.
- Exclude the ending boundary D.

These letters are only an illustration.

Actual CockroachDB range boundaries are encoded keys, not alphabetic labels.

### Why divide the keyspace into ranges?

Because the entire database does not need to be managed by one machine.

Different ranges can be placed on different nodes.

Example:

```text
RANGE 1 ---- NODE 1
RANGE 2 ---- NODE 2
RANGE 3 ---- NODE 3
RANGE 4 ---- NODE 1
```

This distributes the keyspace.

---

# 5.5 What Is a Range Replica?

A range replica is a copy of a particular range maintained on a node.

Suppose Range 1 has three replicas.

```text
                RANGE 1
                   |
          +--------+--------+
          |        |        |
          v        v        v
        NODE 1   NODE 2   NODE 3
        REPLICA  REPLICA  REPLICA
```

The three replicas contain the replicated state of the same range.

This provides redundancy.

### What is redundancy?

Redundancy means maintaining additional copies or resources so that the system can tolerate certain failures.

### Why not keep only one copy?

If the only copy is lost, the database may lose access to the data.

Multiple replicas can help the database remain available after some failures.

---

# 5.6 What Is a Node?

A node is one running CockroachDB instance.

Example:

```text
MACHINE A
   |
   +---- COCKROACHDB NODE 1

MACHINE B
   |
   +---- COCKROACHDB NODE 2

MACHINE C
   |
   +---- COCKROACHDB NODE 3
```

A node has its own:

- Process.
- Network identity.
- CPU resources.
- Memory resources.
- Storage configuration.

A node can manage multiple ranges.

---

# 5.7 What Is a Store?

A store is a storage unit managed by a CockroachDB node.

A node can have one or more stores, depending on its configuration.

```text
NODE 1
  |
  +---- STORE 1
  |       |
  |       +---- RANGE A
  |       +---- RANGE B
  |
  +---- STORE 2
          |
          +---- RANGE C
          +---- RANGE D
```

The store contains the local storage structures used to maintain range data.

### Node vs Store

A node represents the running CockroachDB instance.

A store represents a storage unit managed by that instance.

They are not interchangeable terms.

---

# 5.8 Range Splitting

Suppose one range becomes very large.

A large range may become difficult to manage efficiently as a single unit.

CockroachDB can split ranges into smaller ranges when appropriate.

Before:

```text
           RANGE A
   [----------------------]
```

After:

```text
      RANGE A1       RANGE A2
   [-----------]   [-----------]
```

### Why is splitting useful?

- Smaller units can be distributed independently.
- Data placement can become more flexible.
- Workload distribution can improve.
- The database can manage growing keyspaces.

Range splitting is managed by CockroachDB; applications should not assume they manually assign every row to a range.

---

# 5.9 Range Merging

The reverse process can also occur.

When adjacent ranges are small enough and conditions permit, CockroachDB may merge them.

Before:

```text
RANGE A1 | RANGE A2
```

After:

```text
       RANGE A
```

Why merge?

Because too many unnecessarily small ranges can create metadata and management overhead.

The database balances splitting and merging according to its internal policies.

---

# 5.10 Range Metadata

The database needs information about where ranges are located.

This information is called range metadata.

It helps the system determine:

- Which keys belong to which ranges.
- Where the replicas are located.
- Which nodes participate in the range.
- How requests should be routed.

Without routing information, the database would not know where to send a request for a particular key.

### What is a range descriptor?

A range descriptor is metadata describing a range and its relevant replica information.

The system uses this information for distributed routing and management.

---

# 5.11 Data Distribution

Now let's see how ranges can be spread across nodes.

```text
             CLUSTER
                |
     +----------+----------+
     |          |          |
     v          v          v
   NODE 1     NODE 2     NODE 3
     |          |          |
   RANGE A    RANGE B    RANGE C
     |          |          |
   RANGE D    RANGE E    RANGE F
```

This is an illustrative placement.

Real placements depend on cluster configuration, replication policies, locality constraints, available capacity, and rebalancing.

### What is data locality?

Data locality describes where data is placed relative to a geographic region, machine, or workload.

Keeping frequently accessed data close to the application can reduce communication costs.

### What is rebalancing?

Rebalancing means adjusting data or replica placement across nodes to improve distribution.

It can help address:

- Uneven storage usage.
- Uneven workload.
- Node capacity differences.
- Locality requirements.

---

# 5.12 What Is a Hot Range?

A hot range is a range receiving disproportionately high traffic or work.

Example:

```text
NODE 1:
10% workload

NODE 2:
15% workload

NODE 3:
75% workload
```

Node 3 may be overloaded.

A hotspot can be caused by:

- Poorly distributed keys.
- Highly popular records.
- Sequential key patterns.
- Uneven request distribution.
- Data modelling problems.

### What is a sequential key?

A sequential key increases in a predictable order.

Example:

```text
1
2
3
4
5
6
```

Sequential keys can concentrate new writes into nearby keyspace regions, depending on the table's key encoding and index design.

This can create write hotspots.

We will study key design and hotspot mitigation in Module 02.

---

# 5.13 What Happens When a Range Grows?

A simplified process:

```text
RANGE GROWS
     |
     v
SPLIT CONDITIONS MET
     |
     v
RANGE SPLIT
     |
     v
NEW RANGE METADATA
     |
     v
REPLICATION AND PLACEMENT
     |
     v
DISTRIBUTED MANAGEMENT
```

The database handles the internal mechanics.

Applications should focus on good data modelling and workload patterns.

---

# 5.14 Chapter 05 — Practical Investigation

Use your demo cluster or development environment.

Explore available SQL and administrative interfaces.

You can inspect database metadata through SQL commands such as:

```sql
SHOW DATABASES;
```

```sql
SHOW TABLES;
```

```sql
SHOW CREATE TABLE students;
```

You can inspect available node information using:

```bash
cockroach node status --insecure --host=localhost:26257
```

The exact connection flags depend on the cluster configuration.

For detailed range inspection, consult the current CockroachDB range and debug documentation for your installed release.

Do not assume every internal system table or debug endpoint is a stable application API.

### Questions

1. What is a key-value pair?
2. What is a keyspace?
3. Why is the keyspace ordered?
4. What is a range?
5. Why is a range the unit of replication?
6. What is a replica?
7. Explain node versus store.
8. What is a range descriptor?
9. Why does a database split a range?
10. Why can ranges be merged?
11. What is data locality?
12. What is rebalancing?
13. What is a hot range?
14. Why can sequential keys produce hotspots?

### Completion checklist

- [ ] Key-value storage understood.
- [ ] Ordered keyspace understood.
- [ ] Ranges understood.
- [ ] Replicas understood.
- [ ] Node and store distinguished.
- [ ] Range splitting understood.
- [ ] Range merging understood.
- [ ] Range metadata understood.
- [ ] Data distribution understood.
- [ ] Rebalancing understood.
- [ ] Hot ranges understood.

---

# 📘 CHAPTER 06 — REPLICATION & CONSENSUS

Now we reach one of the most important subjects in distributed systems.

**How do multiple computers agree that the same data has been updated correctly?**

Let's solve this step by step.

# 6.1 The Replication Problem

Imagine you have three machines:

```text
NODE 1
NODE 2
NODE 3
```

Each machine stores a copy of the same range.

Initially:

```text
NODE 1: Balance = ₹5000
NODE 2: Balance = ₹5000
NODE 3: Balance = ₹5000
```

Now someone withdraws ₹1000.

Expected result:

```text
NODE 1: Balance = ₹4000
NODE 2: Balance = ₹4000
NODE 3: Balance = ₹4000
```

But what if:

- Node 1 receives the update.
- Node 2 receives it later.
- Node 3 is disconnected.
- Node 1 crashes.

How does the database decide whether the write succeeded?

This is the replication problem.

---

# 6.2 What Is Replication?

Replication means maintaining copies of data across multiple machines.

A replica is one copy of a particular replicated data unit.

```text
               RANGE A
                  |
          +-------+-------+
          |       |       |
          v       v       v
        NODE 1  NODE 2  NODE 3
```

### Benefits

- Failure tolerance.
- Data redundancy.
- Potentially improved read locality.
- Better availability under supported failure scenarios.

### Costs

- Additional storage.
- Network communication.
- Coordination.
- Additional operational complexity.
- Potential write latency.

Replication is not free.

---

# 6.3 What Is Consistency?

Consistency describes whether operations observe database states that satisfy the system's consistency rules.

For CockroachDB, strong consistency is a central design goal.

Suppose one transaction commits:

```text
Balance = ₹4000
```

A later strongly consistent read should not arbitrarily return an older replicated value as though it were the current committed state.

The database coordinates replicated operations to preserve its consistency guarantees.

### Is consistency the same as availability?

No.

Consistency concerns correctness of observed data.

Availability concerns whether the system can successfully serve requests.

A system can protect consistency by refusing certain operations when it cannot safely coordinate them.

This trade-off is fundamental in distributed systems.

---

# 6.4 What Is Consensus?

Consensus is the process through which distributed participants agree on an ordered sequence of operations.

Imagine three friends maintaining identical notebooks.

One proposes:

```text
Withdraw ₹1000.
```

The group must agree on the operation's position in the shared history.

If each notebook records a different order, the resulting balances may differ.

Consensus provides a way to agree on the replicated operation history.

---

# 6.5 What Is Raft?

Raft is a consensus algorithm used to maintain replicated logs across a group of participants.

CockroachDB uses Raft to replicate data changes for ranges.

A Raft group consists of replicas participating in replication for a particular range.

Each range has its own Raft group.

This is important.

CockroachDB does not use one giant Raft group for the entire cluster.

Different ranges can have independent Raft groups.

---

# 6.6 Raft Roles

Raft uses three roles.

## Leader

The leader coordinates replication of log entries.

## Follower

A follower receives replication messages from the leader.

## Candidate

A candidate participates in leader election by requesting votes.

Diagram:

```text
                LEADER
                   |
          +--------+--------+
          |                 |
          v                 v
       FOLLOWER          FOLLOWER
```

The leader is not a permanent machine.

If the current leader becomes unavailable, a new election may occur.

---

# 6.7 What Is a Raft Log?

A Raft log is an ordered sequence of entries representing operations to be replicated.

Example:

```text
ENTRY 1: Create account
ENTRY 2: Deposit ₹5000
ENTRY 3: Withdraw ₹1000
ENTRY 4: Deposit ₹2000
```

The order matters.

If the operations are applied in different orders, the final state may differ.

For example:

```text
Initial balance = ₹5000

Withdraw ₹1000
Deposit ₹2000

Final = ₹6000
```

The replicated log helps maintain a consistent operation sequence.

---

# 6.8 What Is a Term?

A Raft term is a logical period used by the protocol to organize elections and leadership.

Terms increase as elections occur.

A higher term helps participants recognize newer leadership information.

Raft uses terms to avoid accepting obsolete leadership messages.

---

# 6.9 What Is Leader Election?

Suppose the leader crashes.

```text
        LEADER NODE 1
              |
           CRASH 💥
```

Followers detect that the leader is no longer communicating within the expected period.

One or more participants may begin an election.

A simplified sequence:

```text
LEADER FAILURE
      |
      v
ELECTION TIMEOUT
      |
      v
CANDIDATE STARTS ELECTION
      |
      v
REQUESTS VOTES
      |
      v
MAJORITY VOTE
      |
      v
NEW LEADER
```

Real Raft elections include timeout randomization, term handling, and log freshness checks.

A candidate cannot simply become leader by announcing itself.

It must satisfy the protocol's election rules.

---

# 6.10 What Is a Quorum?

A quorum is the minimum number of replicas required to agree on an operation.

For a group with three replicas:

```text
Total = 3

Majority = 2
```

For five replicas:

```text
Total = 5

Majority = 3
```

The majority formula is:

```text
Quorum = floor(N / 2) + 1
```

Where:

- N is the number of replicas.

### Why majority?

Because two different majorities of the same group must overlap.

Consider three replicas:

```text
Replica A
Replica B
Replica C
```

Possible majorities:

```text
A + B
A + C
B + C
```

Every pair overlaps with every other pair in at least one member.

That overlap helps prevent conflicting decisions.

### Failure tolerance

For an odd-sized replica group:

```text
3 replicas -> 1 failure tolerated
5 replicas -> 2 failures tolerated
7 replicas -> 3 failures tolerated
```

This assumes the remaining replicas can communicate and the relevant protocol conditions are satisfied.

If the group loses quorum, it cannot safely commit new replicated writes.

**A database stopping certain writes to protect consistency is not necessarily a bug. It may be the correct response to insufficient quorum.**

---

# 6.11 What Is a Raft Commit?

A Raft entry becomes committed when the protocol's commitment rules are satisfied.

For a majority-based replicated group, this generally involves replication to a quorum, with additional Raft rules concerning terms and log ordering.

CockroachDB builds transaction and storage durability mechanisms on top of replicated range operations.

Do not confuse:

- An entry being appended.
- An entry being replicated.
- An entry being committed.
- A transaction being committed.

These are related but distinct stages.

---

# 6.12 What Is a Leaseholder?

Now comes a CockroachDB-specific concept.

A leaseholder is the replica holding the lease for a range.

The lease gives that replica authority to coordinate certain operations for that range.

Think of a team.

Everyone has a copy of the team's documents, but one person currently coordinates the team's work.

That person is the leaseholder.

```text
               RANGE A
                  |
          +-------+-------+
          |       |       |
          v       v       v
        NODE 1  NODE 2  NODE 3
        LEASE
        HOLDER
```

### Is leaseholder the same as leader?

They are closely related in CockroachDB.

In the current architecture, the leaseholder and Raft leader are colocated, except briefly during lease transfers.

But the concepts represent different responsibilities:

- Raft leadership coordinates the replicated log.
- The lease controls authority for certain range operations.

Do not treat the words as universally interchangeable.

---

# 6.13 What Is a Lease?

A lease is a time-bounded authority granted to a replica for certain operations.

It helps the database coordinate which replica can serve or coordinate particular range operations.

### Why use leases?

Without a clear authority mechanism, multiple replicas could independently attempt to coordinate conflicting operations.

A lease helps establish a responsible replica.

### What is a lease transfer?

A lease transfer moves the lease to another replica.

Reasons may include:

- Better locality.
- Workload balancing.
- Node maintenance.
- Availability considerations.

Example:

```text
BEFORE

NODE 1 = LEASEHOLDER


AFTER TRANSFER

NODE 2 = LEASEHOLDER
```

The data remains replicated.

The coordination responsibility changes.

---

# 6.14 What Happens When a Node Fails?

Suppose a range has three replicas.

```text
NODE 1
NODE 2
NODE 3
```

Node 1 becomes unavailable.

The remaining nodes:

```text
NODE 2
NODE 3
```

Still form a majority of the original three replicas.

The group may continue operating according to its protocol and availability conditions.

### What if two nodes fail?

Only one replica remains.

The group no longer has a majority.

It cannot safely commit new replicated writes.

This is why the number and placement of replicas matter.

---

# 6.15 Failure Domains and Replica Placement

Suppose three replicas are placed on the same physical server.

```text
SERVER 1
  |
  +---- REPLICA A
  +---- REPLICA B
  +---- REPLICA C
```

If the server fails, all replicas disappear together.

This is poor failure isolation.

A failure domain is a group of infrastructure components that may fail together due to a shared cause.

Examples:

- Server.
- Rack.
- Availability zone.
- Data centre.
- Geographic region.

A robust deployment distributes replicas across appropriate failure domains.

Example:

```text
ZONE A        ZONE B        ZONE C
  |             |             |
NODE 1         NODE 2         NODE 3
  |             |             |
REPLICA A      REPLICA B      REPLICA C
```

Now a failure isolated to one zone may leave a quorum.

Actual placement depends on the deployment topology and replication configuration.

---

# 6.16 Strongly Consistent Replication vs Simple Copying

Let's compare.

### Naive copying

```text
NODE 1 UPDATE
      |
      v
NODE 2 UPDATE LATER
      |
      v
NODE 3 UPDATE EVEN LATER
```

If clients read from different replicas at different times, they may observe different states.

### Quorum-based replication

```text
WRITE REQUEST
      |
      v
RAFT GROUP
      |
      v
REPLICATE LOG ENTRY
      |
      v
QUORUM
      |
      v
COMMIT RULES SATISFIED
```

This allows CockroachDB to coordinate replicated writes and maintain its consistency guarantees.

---

# 6.17 Chapter 06 — Practical Failure Scenarios

Consider a three-replica range.

### Scenario A

One replica fails.

Questions:

1. How many replicas remain?
2. Is a majority still available?
3. Can the group potentially continue committing operations?

### Scenario B

Two replicas fail.

Questions:

1. How many replicas remain?
2. Is quorum available?
3. Why must the database avoid unsafe writes?

### Scenario C

The leader becomes unavailable.

Questions:

1. What is an election?
2. What does a candidate do?
3. Why must a candidate obtain sufficient votes?

### Scenario D

A leaseholder moves.

Questions:

1. What is the leaseholder?
2. Why might a lease transfer be useful?
3. Does moving the lease mean that all replicas move?

### Practical challenge

Draw a five-replica Raft group.

Identify:

- Leader.
- Followers.
- Quorum.
- Failure tolerance.

Then simulate the removal of two replicas.

Explain whether the remaining group can still form a majority.

### Questions

1. What is replication?
2. What is consensus?
3. What is Raft?
4. What is a Raft group?
5. What is a leader?
6. What is a follower?
7. What is a candidate?
8. What is a Raft log?
9. What is a term?
10. What is leader election?
11. What is quorum?
12. Why do majorities overlap?
13. What happens when a group loses quorum?
14. What is a leaseholder?
15. How does a lease differ from a Raft leadership role?
16. What is a failure domain?
17. Why should replicas be distributed across zones?

### Completion checklist

- [ ] Replication understood.
- [ ] Consensus understood.
- [ ] Raft understood.
- [ ] Raft roles understood.
- [ ] Raft log understood.
- [ ] Terms understood.
- [ ] Elections understood.
- [ ] Quorum calculated.
- [ ] Failure tolerance understood.
- [ ] Leaseholder understood.
- [ ] Lease transfer understood.
- [ ] Failure domains understood.

---

# 📘 CHAPTER 07 — TRANSACTIONS & ACID

Now imagine you're building a banking application.

A customer transfers ₹2,000 from account A to account B.

The database must:

1. Subtract ₹2,000 from A.
2. Add ₹2,000 to B.

What if the first operation succeeds but the second fails?

The money disappears.

That's unacceptable.

This is why databases use transactions.

# 7.1 What Is a Transaction?

A transaction is a group of database operations treated as one logical unit of work.

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 202;

COMMIT;
```

The application wants both operations to succeed as one transaction.

If the transaction cannot safely complete, it should not commit partial changes.

---

# 7.2 What Is ACID?

ACID represents four important transactional properties:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Let's understand them deeply.

## 7.2.1 Atomicity

Atomicity means a transaction's changes are committed together or not committed as a partial transaction.

Imagine ordering a pizza.

The restaurant cannot deliver half the ingredients and declare the order completed.

Similarly, a bank transfer should not subtract money without crediting the receiver.

## 7.2.2 Consistency

Consistency means committed transactions preserve the database's defined integrity rules and invariants.

An invariant is a condition that must remain true.

Example:

```sql
CHECK (balance >= 0)
```

This defines a rule that the balance must not become negative.

If the application also requires the total money across accounts to remain constant during a transfer, that business invariant must be preserved by the transaction logic.

A database constraint can enforce some rules directly; others require carefully designed transactional operations.

## 7.2.3 Isolation

Isolation defines how concurrent transactions interact and what data each transaction can observe.

Concurrent means overlapping in time.

Suppose two users attempt to buy the final available product.

The database must coordinate their operations so that the application does not sell the same item twice.

## 7.2.4 Durability

Durability means that once a transaction commits, its committed result is preserved according to the database's durability guarantees.

It should not simply disappear because an application process restarts.

---

# 7.3 Transaction Lifecycle

A simplified transaction lifecycle:

```text
TRANSACTION START
       |
       v
READ REQUIRED DATA
       |
       v
EXECUTE OPERATIONS
       |
       v
CHECK CONFLICTS
       |
       v
COORDINATE REQUIRED WRITES
       |
       v
COMMIT OR RETRY/ABORT
```

The actual distributed transaction lifecycle includes timestamps, transaction records, intents, replication, and coordination across ranges.

---

# 7.4 What Is a Distributed Transaction?

A distributed transaction is a transaction involving data that may be stored across multiple distributed ranges or nodes.

Example:

```text
NODE 1
  |
  +---- Account A

NODE 2
  |
  +---- Account B
```

A transfer changes both accounts.

The database must coordinate the operation across the relevant ranges.

The difficulty is ensuring that the transaction remains atomic and consistent despite network delays and failures.

---

# 7.5 What Is a Transaction Coordinator?

A transaction coordinator manages the coordination of a transaction across the relevant database operations.

In CockroachDB, the gateway node plays an important role in coordinating client transactions.

The coordinator needs to track the transaction's progress and ensure that the database reaches a valid outcome.

---

# 7.6 What Is a Transaction Intent?

A transaction intent is a special provisional record used to represent a write that is part of an ongoing transaction.

Think of it as:

"Someone is attempting to change this value, but the transaction has not yet fully completed."

An intent is not the same as an ordinary committed value.

Other transactions and the database's conflict-resolution mechanisms need to account for it.

### Why are intents useful?

They help the database coordinate concurrent transactions and recover transaction state when needed.

---

# 7.7 What Is a Transaction Record?

A transaction record stores information about the transaction's state and coordination.

It helps the database determine whether a transaction is pending, committed, or aborted.

This becomes important when a node fails during a distributed transaction.

The database needs enough information to resolve incomplete transaction work safely.

---

# 7.8 What Is Commit?

COMMIT asks the database to complete the transaction and make its changes committed.

Example:

```sql
BEGIN;

INSERT INTO students
VALUES (105, 'Karan', 'CSE', 2025);

COMMIT;
```

A successful COMMIT indicates that the transaction completed successfully according to the database's transaction rules.

### What is rollback?

ROLLBACK abandons the transaction's uncommitted changes.

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 101;

ROLLBACK;
```

The uncommitted transaction is abandoned.

---

# 7.9 What Is Transaction Contention?

Contention occurs when concurrent transactions compete over the same data or resources.

Example:

Transaction A:

```sql
UPDATE accounts
SET balance = balance - 100
WHERE account_id = 101;
```

Transaction B:

```sql
UPDATE accounts
SET balance = balance - 200
WHERE account_id = 101;
```

Both transactions modify the same account.

The database must coordinate them.

Depending on the exact situation, one transaction may wait, conflict, or need to retry.

### Why is contention harmful?

High contention can cause:

- Increased latency.
- More transaction retries.
- Lower throughput.
- Reduced application responsiveness.

Throughput means the amount of work completed per unit of time.

---

# 7.10 What Is a Retryable Transaction Error?

A retryable error means the current transaction attempt cannot safely complete in its current execution context, but retrying the transaction may succeed.

For example, CockroachDB can report a serialization retry error.

The application may need to execute the transaction again.

### Why retry the whole transaction?

Because the transaction's earlier reads and decisions may no longer be valid under the correct serial ordering.

Retrying only the final UPDATE could preserve decisions based on outdated reads.

A transaction retry should normally restart the complete logical transaction according to the driver's supported retry pattern.

---

# 7.11 What Is Idempotency?

Idempotency is a property where repeating an operation produces the same intended final effect as performing it once.

Example:

Setting an account status to:

```text
active
```

can be idempotent if repeated.

But:

```text
Add ₹1000
```

is not naturally idempotent.

Executing it twice adds ₹2000.

Why does this matter?

Applications sometimes retry requests because of network failures.

If the first request succeeded but the response was lost, the application might send it again.

Without idempotency protection, the same payment could be processed twice.

### Idempotency key

An idempotency key is a unique identifier associated with a logical request.

The application can store processed request identifiers and avoid applying the same business operation multiple times.

This is an application-level design technique, not a replacement for database transactions.

---

# 7.12 Safe Retry Design

Simplified pseudocode:

```python
while True:
    try:
        with database_transaction() as tx:
            sender = tx.read_account(101)
            receiver = tx.read_account(202)

            tx.update_balance(
                101,
                sender.balance - 1000
            )

            tx.update_balance(
                202,
                receiver.balance + 1000
            )

        break

    except RetryableTransactionError:
        continue
```

This is illustrative pseudocode.

A production implementation must:

- Use the driver's documented transaction API.
- Retry only appropriate retryable errors.
- Apply retry limits and backoff where suitable.
- Avoid repeating external side effects.
- Preserve request idempotency.
- Handle non-retryable errors separately.

### What is exponential backoff?

Exponential backoff increases the delay between repeated attempts.

Example:

```text
Attempt 1: 100 ms
Attempt 2: 200 ms
Attempt 3: 400 ms
Attempt 4: 800 ms
```

Random jitter can be added to avoid many clients retrying at exactly the same time.

---

# 7.13 What Is a Transaction Boundary?

A transaction boundary defines which operations belong to one transaction.

Example:

```sql
BEGIN;

INSERT INTO orders (...);

UPDATE inventory (...);

INSERT INTO payments (...);

COMMIT;
```

All these operations belong to one transaction.

A good transaction boundary should match a logical unit of business work.

Transactions that are unnecessarily large may hold resources longer and increase contention.

Transactions that are too small may fail to protect important business invariants.

---

# 7.14 External Side Effects

Suppose a transaction:

1. Updates a database.
2. Sends an email.
3. Calls a payment API.
4. Commits.

What if the transaction is retried?

The email might be sent twice.

The payment API might be called twice.

A database transaction does not automatically roll back actions performed in external systems.

An external side effect is an action outside the database's transactional control.

Examples:

- Sending an email.
- Charging an external payment gateway.
- Publishing a message.
- Calling another API.

A common solution is the transactional outbox pattern.

### Transactional outbox

The application writes both:

- Its business data.
- An event record.

These writes occur in the same database transaction.

A separate worker reads the event record and performs the external action.

This helps avoid losing events between database commits and message publication.

The worker must still handle duplicate delivery safely.

---

# 7.15 Chapter 07 — Banking Lab

Create accounts:

```sql
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    owner STRING NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    CHECK (balance >= 0)
);
```

Insert records:

```sql
INSERT INTO accounts VALUES
(101, 'Aman', 10000.00),
(202, 'Rahul', 5000.00);
```

Perform a transfer:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 101;

UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 202;

COMMIT;
```

Verify:

```sql
SELECT *
FROM accounts
ORDER BY account_id;
```

Expected:

```text
Aman:  ₹8000
Rahul: ₹7000
```

The total remains:

```text
₹15000
```

### Important improvement

A production banking implementation must also check:

- Account existence.
- Sufficient balance.
- Currency.
- Transaction authorization.
- Duplicate requests.
- Audit records.
- Retry handling.
- Business rules.

The simple SQL example demonstrates transaction grouping, not a complete banking system.

### Questions

1. What is a transaction?
2. Explain ACID.
3. What is a distributed transaction?
4. What is a transaction coordinator?
5. What is a transaction intent?
6. What is a transaction record?
7. What is contention?
8. What is a retryable transaction error?
9. Why retry the entire transaction?
10. What is idempotency?
11. What is an idempotency key?
12. What is exponential backoff?
13. What is a transaction boundary?
14. Why can external side effects be dangerous during retries?
15. What problem does the transactional outbox pattern solve?

### Completion checklist

- [ ] Transactions understood.
- [ ] ACID understood.
- [ ] Distributed transactions understood.
- [ ] Coordinator understood.
- [ ] Transaction intents understood.
- [ ] Transaction records understood.
- [ ] Commit and rollback practiced.
- [ ] Contention understood.
- [ ] Retryable errors understood.
- [ ] Idempotency understood.
- [ ] External side effects understood.
- [ ] Banking transaction implemented.

---

# 📘 CHAPTER 08 — MVCC & TRANSACTION ISOLATION

Now comes a concept that often confuses beginners.

How can multiple users read and modify the same database at the same time without constantly destroying each other's work?

The answer involves concurrency control.

# 8.1 What Is Concurrency?

Concurrency means multiple operations make progress during overlapping periods.

Example:

```text
USER A ---- READ ACCOUNT
USER B ---- UPDATE ACCOUNT
USER C ---- READ ACCOUNT
USER D ---- UPDATE ACCOUNT
```

A database must coordinate these operations.

Without concurrency control, users could observe incorrect results.

---

# 8.2 What Is Concurrency Control?

Concurrency control is the set of mechanisms used to manage simultaneous database operations while preserving correctness.

It helps prevent anomalies caused by conflicting reads and writes.

A concurrency anomaly is an unexpected result caused by interactions between concurrent transactions.

Examples include:

- Dirty reads.
- Non-repeatable reads.
- Phantom reads.
- Lost updates.
- Write skew.

Their exact possibility depends on the database's isolation model.

---

# 8.3 What Is MVCC?

MVCC stands for Multi-Version Concurrency Control.

Instead of representing a logical row as only one immediately overwritten value, the database can maintain multiple versions associated with timestamps.

Imagine:

```text
PRODUCT PRICE

Version 1: ₹500
Version 2: ₹600
Version 3: ₹650
```

A transaction reads the version appropriate for its timestamp and visibility rules.

### Why maintain multiple versions?

Because one transaction may need to read an earlier committed version while another transaction creates a newer version.

MVCC can reduce certain forms of read-write blocking.

### Does MVCC mean the database stores every historical version forever?

No.

Old versions may eventually become eligible for garbage collection.

Garbage collection removes obsolete data versions when they are no longer required for supported operations.

---

# 8.4 What Is a Timestamp?

A timestamp represents an ordered point in time.

In distributed databases, timestamps help determine which versions are visible to a transaction.

Consider:

```text
T1 = 10:00
T2 = 10:05
T3 = 10:10
```

A transaction at T2 may need to observe data committed before its relevant timestamp.

However, distributed systems cannot assume all physical clocks are perfectly synchronized.

This creates a clock problem.

---

# 8.5 What Is Clock Skew?

Clock skew is the difference between the time reported by different clocks.

Example:

```text
NODE 1 CLOCK: 10:00:05
NODE 2 CLOCK: 10:00:02
```

The clocks disagree by three seconds.

If a distributed database relied only on perfectly synchronized physical clocks, it could make incorrect assumptions.

Clock synchronization is difficult because:

- Hardware clocks drift.
- Networks introduce delays.
- Time synchronization services have uncertainty.
- Machines may experience different clock adjustments.

---

# 8.6 What Is an HLC?

HLC means Hybrid Logical Clock.

A hybrid logical clock combines:

1. Physical-clock information.
2. A logical component.

The physical component helps relate the timestamp to real time.

The logical component helps preserve ordering when physical timestamps alone are insufficient.

A simplified conceptual representation:

```text
HLC = (physical_time, logical_counter)
```

If two events have the same physical time, the logical component helps order them.

CockroachDB uses HLC timestamps in its distributed transaction architecture.

### Important distinction

An HLC is not a perfect global clock.

It is a mechanism for assigning and comparing timestamps while respecting distributed ordering rules.

---

# 8.7 What Is a Transaction Timestamp?

A transaction timestamp is used to determine the transaction's position in the database's logical history.

It affects which versions the transaction can observe.

Example:

```text
VERSION A: value = 100
VERSION B: value = 200
```

A transaction reading at an earlier timestamp may see Version A.

A later transaction may see Version B.

The database uses MVCC and transaction rules to determine visibility.

---

# 8.8 What Is a Snapshot?

A snapshot is a consistent view of data at a particular logical point.

Imagine taking a photograph of a moving crowd.

The photograph captures one view.

A database snapshot similarly represents data as visible at a particular point in the database's history.

MVCC helps provide such views.

### Why useful?

- Consistent reads.
- Concurrent transactions.
- Historical reads.
- Transaction isolation.

---

# 8.9 What Is Transaction Isolation?

Isolation defines what effects one transaction can observe from other concurrent transactions.

It is one of the ACID properties.

Different isolation levels provide different guarantees.

CockroachDB supports:

- SERIALIZABLE.
- READ COMMITTED.

SERIALIZABLE is the default.

---

# 8.10 SERIALIZABLE Isolation

Serializable isolation aims to make concurrent transactions behave as if they executed in a valid serial order.

A serial order means transactions execute one after another logically.

Example:

```text
Transaction A
     |
     v
Transaction B
```

Even if they execute concurrently, the database ensures that the result is equivalent to an acceptable serial ordering.

This is a powerful correctness guarantee.

### Why can retries occur?

Two transactions may make decisions based on overlapping data.

The database may discover that their operations cannot safely fit into the required serial ordering as originally executed.

A transaction may need to retry.

This is not necessarily a failure of the database.

It is part of enforcing serializable correctness.

---

# 8.11 READ COMMITTED Isolation

READ COMMITTED is a weaker isolation level than SERIALIZABLE.

It allows each statement to observe data committed before that statement begins.

Consider:

```text
TRANSACTION A STARTS

STATEMENT 1 READS VALUE = 100

TRANSACTION B COMMITS VALUE = 200

STATEMENT 2 READS VALUE = 200
```

Under READ COMMITTED, different statements in the same transaction can observe different committed states.

This can be useful for some application workloads, but it requires careful reasoning about business invariants.

---

# 8.12 Common Concurrency Anomalies

Let's understand the important ones.

## Dirty Read

A dirty read occurs when a transaction reads another transaction's uncommitted changes.

Example:

```text
Transaction A:
UPDATE balance = 1000
(Not committed)

Transaction B:
Reads balance = 1000
```

If Transaction A later rolls back, Transaction B has read a value that never became committed.

## Non-Repeatable Read

A non-repeatable read occurs when a transaction reads the same row twice and sees different committed values.

Example:

```text
READ 1 = ₹500

Another transaction updates value to ₹700.

READ 2 = ₹700
```

## Phantom Read

A phantom read occurs when repeating a query returns a different set of rows because another transaction committed changes affecting the query predicate.

Example:

First query:

```sql
SELECT *
FROM students
WHERE branch = 'CSE';
```

Later, another transaction inserts a new CSE student.

The first transaction repeats the query and sees an additional row.

## Lost Update

A lost update occurs when concurrent updates overwrite each other's effects.

Example:

Initial value:

```text
100
```

Transaction A reads 100.

Transaction B reads 100.

Transaction A writes 150.

Transaction B writes 120.

The update from A may be lost if the application and database do not correctly coordinate the operations.

## Write Skew

Write skew is a concurrency anomaly in which separate transactions make individually valid decisions that collectively violate a business invariant.

Example:

Two doctors are on duty.

Rule:

At least one doctor must remain on duty.

Doctor A checks that Doctor B is on duty and goes off duty.

Doctor B checks that Doctor A is on duty and goes off duty.

Both transactions may make decisions based on the original state.

The final result:

```text
Doctor A: OFF
Doctor B: OFF
```

The invariant is violated.

Serializable isolation is designed to prevent such anomalies by enforcing a valid serial ordering.

---

# 8.13 Historical Reads

CockroachDB supports historical reads using `AS OF SYSTEM TIME`, subject to the availability of the relevant historical data.

Example:

```sql
SELECT *
FROM students
AS OF SYSTEM TIME '-10s';
```

This requests a historical view approximately ten seconds earlier.

### Why useful?

- Inspecting earlier data states.
- Consistent analytical reads.
- Certain backup and recovery workflows.
- Debugging supported historical states.

### Important limitation

Historical reads are constrained by the database's garbage collection and retention configuration.

Old versions are not necessarily available forever.

A historical read is not a replacement for a permanent audit log.

---

# 8.14 MVCC and Storage

Remember our previous chapters?

CockroachDB stores data using keys and values.

MVCC adds version information to stored data.

Conceptually:

```text
KEY: student/101/name

VERSION 1:
Timestamp = T1
Value = Aman

VERSION 2:
Timestamp = T2
Value = Aman Singh
```

The database can use timestamps and transaction visibility rules to determine which version a transaction should observe.

The actual internal key encoding is more sophisticated than this illustration.

---

# 8.15 Why MVCC Matters in Distributed Systems

Imagine a transaction reads one range on Node 1 and another range on Node 2.

Both reads need to represent a logically consistent transaction view.

MVCC and transaction timestamps help coordinate the visibility of data across distributed ranges.

This is essential for distributed transaction correctness.

---

# 8.16 Chapter 08 — Practical Experiment

Create a table:

```sql
CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    balance DECIMAL(12,2)
);
```

Insert data:

```sql
INSERT INTO bank_accounts VALUES
(1, 5000.00),
(2, 3000.00);
```

Inspect current data:

```sql
SELECT *
FROM bank_accounts;
```

Update a value:

```sql
UPDATE bank_accounts
SET balance = 6000
WHERE account_id = 1;
```

Then try a historical read:

```sql
SELECT *
FROM bank_accounts
AS OF SYSTEM TIME '-10s';
```

Whether the older version is available depends on the timing and retention of the relevant data.

### Isolation experiment

Open two separate SQL sessions connected to your development cluster.

In Session A:

```sql
BEGIN;
```

Read a record.

In Session B:

```sql
UPDATE bank_accounts
SET balance = 7000
WHERE account_id = 1;

COMMIT;
```

Return to Session A and investigate the behaviour under the configured isolation level.

Repeat the experiment with READ COMMITTED where appropriate.

Observe how the transaction's visibility differs.

### Questions

1. What is concurrency?
2. What is concurrency control?
3. What is MVCC?
4. Why maintain multiple versions?
5. What is a timestamp?
6. What is clock skew?
7. What is HLC?
8. What is a snapshot?
9. What is SERIALIZABLE isolation?
10. What is READ COMMITTED?
11. What is a dirty read?
12. What is a non-repeatable read?
13. What is a phantom read?
14. What is a lost update?
15. What is write skew?
16. Why can serializable transactions require retries?
17. What is a historical read?
18. Why is MVCC important in distributed systems?

### Completion checklist

- [ ] Concurrency understood.
- [ ] MVCC understood.
- [ ] Versions understood.
- [ ] Timestamps understood.
- [ ] Clock skew understood.
- [ ] HLC understood.
- [ ] Snapshots understood.
- [ ] SERIALIZABLE understood.
- [ ] READ COMMITTED understood.
- [ ] Concurrency anomalies understood.
- [ ] Historical reads practiced.
- [ ] Isolation experiment completed.

---

# 📕 CHAPTER 09 — INTEGRATED ENGINEERING LAB

Time to bring everything together.

We are going to build a small student-management database and inspect how CockroachDB manages it.

This is not yet the large production application from Module 02.

The objective is to demonstrate the concepts learned in Module 01.

# 9.1 Project Overview

## Project: Distributed College Management Database

We will manage:

- Students.
- Teachers.
- Courses.
- Enrollments.
- Examination results.

Our database should support:

- Relational modelling.
- SQL queries.
- Constraints.
- Transactions.
- Distributed execution.
- Basic cluster inspection.

## 9.1.1 Architecture

```text
              COLLEGE APPLICATION
                       |
                       v
                 SQL CLIENT
                       |
                       v
               COCKROACHDB CLUSTER
                       |
          +------------+------------+
          |            |            |
          v            v            v
        NODE 1       NODE 2       NODE 3
          |            |            |
          +------------+------------+
                       |
                DISTRIBUTED DATA
                       |
               REPLICATED RANGES
```

For initial development, a single-node cluster is sufficient to test the schema and SQL.

For distributed experiments, use a multi-node demo cluster.

Remember: a multi-node demo running on one laptop is a learning environment, not a real multi-machine production deployment.

---

# 9.2 Database Schema

Create the database:

```sql
CREATE DATABASE college;
USE college;
```

Create students:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name STRING NOT NULL,
    email STRING UNIQUE,
    branch STRING NOT NULL,
    admission_year INT NOT NULL
);
```

Create teachers:

```sql
CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY,
    full_name STRING NOT NULL,
    department STRING NOT NULL
);
```

Create courses:

```sql
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name STRING NOT NULL,
    teacher_id INT REFERENCES teachers(teacher_id)
);
```

Create enrollments:

```sql
CREATE TABLE enrollments (
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id)
);
```

Create results:

```sql
CREATE TABLE results (
    student_id INT,
    course_id INT,
    marks DECIMAL(5,2) CHECK (marks >= 0 AND marks <= 100),

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);
```

---

# 9.3 Insert Sample Data

```sql
INSERT INTO students VALUES
(101, 'Aman Singh', 'aman@example.com', 'CSE', 2025),
(102, 'Rahul Sharma', 'rahul@example.com', 'IT', 2025),
(103, 'Priya Verma', 'priya@example.com', 'ECE', 2024);
```

```sql
INSERT INTO teachers VALUES
(1, 'Dr Sharma', 'CSE'),
(2, 'Dr Verma', 'IT');
```

```sql
INSERT INTO courses VALUES
(10, 'Database Systems', 1),
(20, 'Operating Systems', 2);
```

```sql
INSERT INTO enrollments VALUES
(101, 10, CURRENT_DATE),
(101, 20, CURRENT_DATE),
(102, 10, CURRENT_DATE),
(103, 20, CURRENT_DATE);
```

```sql
INSERT INTO results VALUES
(101, 10, 88.5),
(101, 20, 79.0),
(102, 10, 91.0),
(103, 20, 84.0);
```

---

# 9.4 Query the Database

Find all students:

```sql
SELECT *
FROM students;
```

Find CSE students:

```sql
SELECT *
FROM students
WHERE branch = 'CSE';
```

Find student courses:

```sql
SELECT
    students.full_name,
    courses.course_name
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;
```

Find examination results:

```sql
SELECT
    students.full_name,
    courses.course_name,
    results.marks
FROM results
JOIN students
    ON results.student_id = students.student_id
JOIN courses
    ON results.course_id = courses.course_id;
```

Calculate average marks:

```sql
SELECT AVG(marks)
FROM results;
```

---

# 9.5 Transaction Lab

Suppose a student changes their course enrollment.

We want to:

1. Remove the old enrollment.
2. Add the new enrollment.

Use a transaction:

```sql
BEGIN;

DELETE FROM enrollments
WHERE student_id = 101
AND course_id = 20;

INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES
(101, 10, CURRENT_DATE);

COMMIT;
```

This example uses an existing enrollment to demonstrate transaction grouping.

In a real system, the business rules would need to define whether duplicate enrollment is permitted, whether the student has prerequisites, and how the old course should be handled.

---

# 9.6 Understand the Architecture Behind the Project

Now trace the work.

When you run:

```sql
SELECT *
FROM students;
```

Ask:

- Which SQL layer component parses the query?
- What does the optimizer decide?
- How is the physical plan executed?
- How does the database locate the required key range?
- Which node stores the relevant replica?
- How does the storage layer retrieve the value?

When you execute a transaction, ask:

- What is the transaction boundary?
- What happens if two transactions update the same student?
- Why does isolation matter?
- Why might a retry occur?

When you inspect a multi-node cluster, ask:

- How many nodes exist?
- Which ranges are replicated?
- How are replicas placed?
- What happens if one node becomes unavailable?
- Can the relevant range still reach quorum?

This is how theoretical understanding becomes engineering understanding.

---

# 9.7 Project Documentation

Create a README for your project containing:

```text
1. Project overview
2. Technology stack
3. Architecture diagram
4. Database schema
5. Entity relationships
6. Installation instructions
7. SQL commands
8. Transaction examples
9. Testing instructions
10. Known limitations
11. Future improvements
```

An Entity Relationship Diagram (ERD) visually represents entities, their attributes, and their relationships.

For this project:

```text
STUDENTS
   |
   | 1
   |
   | M
ENROLLMENTS
   |
   | M
   |
   | 1
COURSES
   |
   | M
   |
   | 1
TEACHERS
```

The results table also relates students to courses.

---

# 9.8 Final Module 01 Assessment

Try answering these questions without reading the module.

## Database Fundamentals

1. What is a DBMS?
2. What is a relational database?
3. What is SQL?
4. Explain vertical scaling.
5. Explain horizontal scaling.
6. What is a distributed system?
7. What is Distributed SQL?
8. Why does CockroachDB exist?

## Installation

9. What is a CockroachDB node?
10. What is a cluster?
11. What is the difference between `start` and `start-single-node`?
12. What is the SQL CLI?
13. What is the DB Console?
14. Why is insecure mode unsuitable for production?
15. What is a connection string?

## SQL and Modelling

16. What is a primary key?
17. What is a foreign key?
18. What is referential integrity?
19. Explain SQL NULL.
20. What is a CHECK constraint?
21. What is a composite primary key?
22. Explain JOIN.
23. What is JSONB?
24. Why should money usually use exact decimal types?

## Architecture

25. What is the SQL layer?
26. What is a parser?
27. What is an AST?
28. What does the optimizer do?
29. What is a physical plan?
30. What is a gateway node?
31. What is RPC?
32. What is Pebble?
33. What is an LSM tree?

## Distributed Storage

34. What is a key-value store?
35. What is an ordered keyspace?
36. What is a range?
37. What is a replica?
38. What is a store?
39. Why does CockroachDB split ranges?
40. What is rebalancing?
41. What is a hotspot?

## Replication and Consensus

42. What is consensus?
43. What is Raft?
44. Explain the three Raft roles.
45. What is a Raft log?
46. What is a term?
47. What is leader election?
48. What is a quorum?
49. How many replicas are required for a majority of five?
50. What happens when a Raft group loses quorum?
51. What is a leaseholder?
52. What is a failure domain?

## Transactions

53. What is a transaction?
54. Explain ACID.
55. What is a distributed transaction?
56. What is a transaction intent?
57. What is contention?
58. Why do retries happen?
59. What is idempotency?
60. Why are external side effects dangerous during retries?

## MVCC and Isolation

61. What is MVCC?
62. Why are multiple versions maintained?
63. What is clock skew?
64. What is an HLC?
65. What is a snapshot?
66. What is SERIALIZABLE isolation?
67. What is READ COMMITTED?
68. What is write skew?
69. What is a historical read?

---

# 🏆 MODULE 01 — FINAL COMPLETION CHECKLIST

## Foundations

- [ ] Database fundamentals.
- [ ] Relational database model.
- [ ] SQL fundamentals.
- [ ] Traditional database architecture.
- [ ] Vertical scaling.
- [ ] Horizontal scaling.
- [ ] Distributed systems.
- [ ] Distributed SQL.
- [ ] CockroachDB introduction.
- [ ] Database comparison and selection.

## Environment

- [ ] CockroachDB installed.
- [ ] CLI understood.
- [ ] Local single-node cluster running.
- [ ] DB Console explored.
- [ ] SQL connection established.
- [ ] Demo multi-node cluster explored.
- [ ] Development security understood.

## SQL

- [ ] Database and schema creation.
- [ ] Table creation.
- [ ] Data types.
- [ ] Primary keys.
- [ ] Foreign keys.
- [ ] Constraints.
- [ ] NULL.
- [ ] CRUD.
- [ ] JOIN.
- [ ] Aggregations.
- [ ] Transaction basics.

## Architecture

- [ ] SQL layer.
- [ ] Parser.
- [ ] AST.
- [ ] Optimizer.
- [ ] Physical planner.
- [ ] Execution engine.
- [ ] Transaction layer.
- [ ] Distribution layer.
- [ ] Replication layer.
- [ ] Storage layer.
- [ ] RPC.
- [ ] Request lifecycle.

## Distributed Storage

- [ ] Key-value model.
- [ ] Ordered keyspace.
- [ ] Ranges.
- [ ] Replicas.
- [ ] Nodes.
- [ ] Stores.
- [ ] Range splitting.
- [ ] Range merging.
- [ ] Metadata.
- [ ] Rebalancing.
- [ ] Hotspots.

## Replication

- [ ] Replication.
- [ ] Consensus.
- [ ] Raft.
- [ ] Raft roles.
- [ ] Raft logs.
- [ ] Terms.
- [ ] Elections.
- [ ] Quorum.
- [ ] Leaseholder.
- [ ] Lease transfer.
- [ ] Failure domains.

## Transactions

- [ ] ACID.
- [ ] Distributed transactions.
- [ ] Transaction coordinator.
- [ ] Transaction intents.
- [ ] Transaction records.
- [ ] Contention.
- [ ] Retries.
- [ ] Idempotency.
- [ ] External side effects.

## MVCC

- [ ] Concurrency.
- [ ] MVCC.
- [ ] Timestamps.
- [ ] Clock skew.
- [ ] HLC.
- [ ] Snapshots.
- [ ] SERIALIZABLE.
- [ ] READ COMMITTED.
- [ ] Concurrency anomalies.
- [ ] Historical reads.

## Project

- [ ] College database designed.
- [ ] SQL schema implemented.
- [ ] Relationships created.
- [ ] Sample data inserted.
- [ ] Queries executed.
- [ ] Transactions tested.
- [ ] Architecture documented.
- [ ] Project README created.

---

# ❤️ FINAL MESSAGE — WHAT YOU SHOULD TAKE AWAY

Look at how much we have covered.

We started with a simple question:

**What is a database?**

Then we moved through:

```text
DATABASE
   |
   v
RELATIONAL MODEL
   |
   v
SQL
   |
   v
DISTRIBUTED SYSTEMS
   |
   v
COCKROACHDB
   |
   v
INTERNAL ARCHITECTURE
   |
   v
DISTRIBUTED KEY-VALUE STORAGE
   |
   v
RANGES AND REPLICAS
   |
   v
RAFT AND CONSENSUS
   |
   v
DISTRIBUTED TRANSACTIONS
   |
   v
MVCC AND ISOLATION
```

These aren't unrelated definitions.

They are pieces of one engineering system.

A SQL query becomes a distributed execution plan.

A relational record becomes encoded key-value data.

A key belongs to a range.

A range has replicas.

Replicas coordinate through Raft.

Transactions coordinate operations across ranges.

MVCC helps manage concurrent versions.

Isolation determines which changes transactions can observe.

That's the mental model I want you to carry forward.

**Don't memorize the architecture diagram. Understand why every component exists.**

And one final reminder:

You don't need to become an expert in one day. Take your time, execute the commands, break things in a safe development environment, investigate the results, and ask questions whenever something feels unclear.

We'll build the engineering intuition one concept at a time. ❤️🪷

**MODULE 01 COMPLETE — Foundations & Distributed Database Architecture.**
