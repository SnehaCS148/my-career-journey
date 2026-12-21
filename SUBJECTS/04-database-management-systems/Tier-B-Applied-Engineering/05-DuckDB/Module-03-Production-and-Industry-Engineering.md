# 🦆 DuckDB — Module 03
# Production & Industry Engineering

> 🪷 **Our mission:** Learn how to take a DuckDB-powered application from a working development project to a reliable, secure, maintainable, and production-ready data system.

---

# 🧭 00. Module Overview

## What have we learned so far?

| Module | Main Focus | Engineering Outcome |
|---|---|---|
| Module 01 | Foundations & Architecture | Understand how DuckDB works internally |
| Module 02 | Applied & Advanced Engineering | Build analytical queries and data pipelines |
| Module 03 | Production & Industry Engineering | Deploy, operate, secure, monitor, and maintain real systems |

Now imagine that you have developed a student analytics application.

It works perfectly on your laptop.

You run:

```bash
python main.py
```

And everything works.

Beautiful. Happy developer. 😎

But tomorrow:

- Another user accesses the application.
- The database file becomes corrupted after an unexpected failure.
- The input file suddenly changes its schema.
- A query consumes too much memory.
- The disk becomes full.
- A scheduled pipeline runs twice.
- An attacker submits malicious SQL.
- A new version of DuckDB changes some behavior.
- Your application must be deployed to a cloud server.

Now what?

This is where production engineering begins.

## Complete learning map

| No. | Topic | Main Engineering Question |
|---|---|---|
| 01 | Production Architecture | How should a DuckDB application be structured? |
| 02 | Deployment Models | Where and how should DuckDB run? |
| 03 | Application Integration | How do applications safely use DuckDB? |
| 04 | Server Architecture | When do we need a server or remote access? |
| 05 | Quack | How can DuckDB support client-server access? |
| 06 | DuckLake | How can multiple clients work with shared analytical tables? |
| 07 | Storage Architecture | How should production data be stored? |
| 08 | Data Lifecycle | How should data move through its lifetime? |
| 09 | Schema Evolution | How do we handle changing data structures? |
| 10 | Database Migrations | How do we safely change database structures? |
| 11 | Reliability Engineering | How do we prevent and recover from failures? |
| 12 | Backup & Recovery | How do we protect important data? |
| 13 | Disaster Recovery | What happens when an entire environment fails? |
| 14 | Security Architecture | How do we protect data and execution? |
| 15 | Authentication & Authorization | Who can access the application and what can they do? |
| 16 | Resource Management | How do we control CPU, RAM, disk, and concurrency? |
| 17 | Observability | How do we understand what happens inside production? |
| 18 | Performance Operations | How do we diagnose production slowdowns? |
| 19 | CI/CD | How do we test and release database applications? |
| 20 | Infrastructure Engineering | How do we manage environments and deployments? |
| 21 | Data Governance | How do we maintain trustworthy and traceable data? |
| 22 | Cost Engineering | How do we control infrastructure and processing costs? |
| 23 | Scaling Strategies | How do we handle increasing data and users? |
| 24 | Production Troubleshooting | How do we investigate real failures? |
| 25 | Industry System Design | How do we design complete DuckDB-based systems? |
| 26 | Capstone Project | Build and deploy a production-oriented analytics platform |

Let's begin. 🚀

---

# 01. Production Architecture

## 1.1 What is production architecture?

Production architecture describes how the different components of a real application are organized and communicate with one another.

A small development application might look like this:

```text
Python Script
     |
     ▼
  DuckDB
     |
     ▼
  CSV File
```

This is perfectly reasonable for a personal analytical script.

But a larger application may need:

- A frontend.
- A backend API.
- Authentication.
- Database access.
- Background processing.
- File storage.
- Monitoring.
- Automated backups.

Its architecture becomes more complex.

## 1.2 The application layer

The application layer contains the code that implements the business functionality.

Examples:

- Student management.
- E-commerce reporting.
- Financial analytics.
- Machine-learning dataset preparation.

A Python application may use DuckDB through its Python client.

```text
       Python Application
               |
               ▼
          DuckDB API
               |
               ▼
          DuckDB Engine
```

The application decides which queries should run and what their results mean.

DuckDB performs the database operations.

### Why separate application logic from SQL logic?

Imagine putting every SQL statement, authentication rule, validation function, and API handler inside one enormous Python file.

Initially, it may work.

Later:

- Changing one query breaks another feature.
- Testing becomes difficult.
- Reusing logic becomes complicated.
- Debugging becomes painful.

We avoid this through separation of concerns.

**Separation of concerns** means dividing a system into components that have clearly defined responsibilities.

Example:

```text
Application
│
├── API Layer
│   ├── Routes
│   └── Request Validation
│
├── Service Layer
│   ├── Student Service
│   └── Analytics Service
│
├── Data Access Layer
│   ├── Repository
│   └── SQL Queries
│
├── Database
│   └── DuckDB
│
└── Infrastructure
    ├── Logging
    ├── Configuration
    └── Monitoring
```

## 1.3 What is a repository layer?

A repository is an application component responsible for accessing and manipulating stored data.

Instead of writing SQL directly inside every API endpoint, we place database operations in a separate component.

Example:

```python
# repositories/student_repository.py

class StudentRepository:

    def __init__(self, connection):
        self.connection = connection

    def get_student_count(self):
        return self.connection.execute("""
            SELECT COUNT(*)
            FROM students
        """).fetchone()[0]
```

The service layer can use this repository:

```python
# services/student_service.py

class StudentService:

    def __init__(self, repository):
        self.repository = repository

    def get_summary(self):
        count = self.repository.get_student_count()

        return {
            "total_students": count
        }
```

Why is this useful?

Because business logic no longer needs to know every detail about how SQL is executed.

It also becomes easier to test individual components.

**Important:** A repository layer is an application architecture pattern, not a mandatory DuckDB feature.

---

## 1.4 The API layer

API stands for Application Programming Interface.

An API defines how one software component communicates with another.

For example, a frontend might request student analytics from a backend.

```text
Frontend
   |
   | HTTP Request
   ▼
Backend API
   |
   ▼
Service Layer
   |
   ▼
Repository
   |
   ▼
DuckDB
```

HTTP is a communication protocol used to exchange requests and responses between systems.

A REST API is an architectural style commonly implemented using HTTP methods and resource-oriented endpoints.

Example:

```http
GET /api/students/summary
```

The backend might return:

```json
{
  "total_students": 500,
  "average_marks": 78.5,
  "top_performer": "Aman"
}
```

The frontend receives the JSON response and displays the information.

### Should the frontend connect directly to DuckDB?

Usually, a browser-based frontend should communicate with a controlled backend API rather than receive unrestricted database access.

Why?

- The database file must remain protected.
- SQL execution needs controlled boundaries.
- Authentication and authorization must be enforced.
- Large results should be managed.
- Resource usage needs limits.

For browser-only analytical applications, DuckDB-Wasm is another option, but its execution and storage environment are different from a server-side database.

---

# 02. Deployment Models

## 2.1 What is deployment?

Deployment means making an application available in the environment where it is intended to run.

Development environment:

```text
Your Laptop
    |
    ▼
Python
    |
    ▼
DuckDB
```

Production environment:

```text
Cloud Server
    |
    ▼
Application
    |
    ▼
DuckDB
    |
    ▼
Persistent Storage
```

The application may run on your laptop, a virtual machine, a container, or a cloud environment.

The correct deployment model depends on the workload.

---

## 2.2 In-process deployment

DuckDB is designed primarily as an embedded database engine.

Embedded means the database runs inside the same process as the application using it.

A process is an independently running program with its own memory space and operating-system resources.

Example:

```text
┌───────────────────────────────┐
│       Python Process          │
│                               │
│   ┌───────────────────────┐   │
│   │    Application        │   │
│   └───────────┬───────────┘   │
│               │               │
│   ┌───────────▼───────────┐   │
│   │    DuckDB Engine      │   │
│   └───────────┬───────────┘   │
└───────────────┼───────────────┘
                |
                ▼
          Database File
```

There is no separate database server process required.

### Advantages

1. Simple deployment.
2. No database network round trip for local operations.
3. Direct access to Python data structures.
4. Easy local development.
5. Useful for analytical applications and pipelines.

### Limitations

The database engine shares the host application's process resources.

If the application crashes, its active DuckDB session also ends.

The database itself is not automatically lost, because persistent data is stored on disk, but uncommitted operations may be rolled back during recovery.

### When should we choose it?

Use in-process DuckDB when:

- One application controls database access.
- Analytical workloads dominate.
- Data is local or accessible through supported storage integrations.
- Multiple unrelated processes do not need unrestricted write access to the same native database file.

---

## 2.3 Command-line deployment

DuckDB also provides a command-line interface (CLI).

A CLI is a program controlled through terminal commands.

Example:

```bash
duckdb analytics.duckdb
```

You can execute SQL:

```sql
SELECT COUNT(*)
FROM sales;
```

You can also execute a SQL file:

```bash
duckdb analytics.duckdb < queries.sql
```

This is useful for:

- Automated scripts.
- Manual database inspection.
- Batch processing.
- Scheduled jobs.
- Development and debugging.

A command-line process can be invoked by a scheduler or another application.

---

## 2.4 Container deployment

A container packages an application and its dependencies into an isolated execution environment.

Docker is a common container platform.

Think of a container as a standardized box containing:

- Application code.
- Required libraries.
- Runtime.
- Configuration.
- Startup instructions.

The host operating system supplies the underlying kernel.

A container is not a complete virtual machine.

### Why use containers?

Imagine that your application works on your laptop but fails on another developer's machine because the Python version or package versions are different.

Containers help make environments reproducible.

### Example Dockerfile

```dockerfile
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /app/data

CMD ["python", "main.py"]
```

Explanation:

- `FROM` selects the base image.
- `WORKDIR` sets the working directory.
- `COPY` copies files into the image.
- `RUN` executes commands while building the image.
- `CMD` defines the default startup command.

### What is a Docker image?

An image is the packaged template from which containers are created.

### What is a Docker volume?

A volume provides storage that exists independently of a container's writable layer.

This distinction matters for DuckDB.

Suppose your container stores:

```text
/app/analytics.duckdb
```

If the container is deleted and the file existed only inside its disposable writable layer, the data may disappear.

A persistent volume protects the database file from ordinary container replacement.

Example:

```bash
docker run \
  -v duckdb_data:/app/data \
  my-analytics-app
```

The application should place persistent database data inside the mounted directory.

### Production container rules

- Pin application dependency versions.
- Use persistent storage.
- Avoid running as root when unnecessary.
- Do not bake credentials into images.
- Limit CPU and memory appropriately.
- Send logs to a managed logging destination.
- Define health checks where useful.
- Test shutdown and restart behavior.

---

## 2.5 Virtual machines

A virtual machine (VM) is a software-created computer environment with its own operating system.

Unlike a typical container, a VM includes a guest operating system.

VMs are useful when you need:

- Stronger operating-system isolation.
- Independent machine configuration.
- Specialized system packages.
- Control over the entire environment.

A DuckDB application can run inside a VM like any other application.

However, do not assume a VM automatically solves database concurrency, backup, or security problems.

Those still require correct architecture.

---

## 2.6 Serverless deployment

Serverless means the cloud platform manages much of the server infrastructure.

The application runs in response to events or requests.

Examples:

- Scheduled jobs.
- File-upload events.
- API requests.
- Queue messages.

A serverless function might:

1. Receive a new Parquet file.
2. Start a DuckDB connection.
3. Calculate summary statistics.
4. Write a report.
5. Exit.

### Important storage issue

Many serverless environments have temporary local filesystems.

Temporary storage may disappear when an execution environment is discarded.

Therefore, never assume that a local DuckDB file is permanently stored just because the function completed successfully.

A typical architecture:

```text
Cloud Storage
      |
      ▼
New File Event
      |
      ▼
Serverless Function
      |
      ▼
DuckDB Processing
      |
      ▼
Parquet Report
      |
      ▼
Cloud Storage
```

For this model, external durable storage is often more appropriate than relying on a temporary local database file.

---

# 03. Application Integration & Lifecycle Management

## 3.1 Database lifecycle

Lifecycle management means controlling how a database connection or application resource is created, used, and released.

A typical connection lifecycle:

```text
Application Starts
       |
       ▼
Open Connection
       |
       ▼
Execute Queries
       |
       ▼
Process Results
       |
       ▼
Commit / Rollback
       |
       ▼
Close Connection
       |
       ▼
Application Stops
```

Why does this matter?

An unclosed connection can retain resources longer than intended.

A failed transaction may leave a connection unsuitable for further operations until the failure is handled.

Good resource management prevents such problems.

---

## 3.2 Connection management in Python

Example:

```python
import duckdb

def get_student_count():

    con = duckdb.connect("analytics.duckdb")

    try:
        return con.execute("""
            SELECT COUNT(*)
            FROM students
        """).fetchone()[0]

    finally:
        con.close()
```

The `finally` block ensures cleanup runs even if the query raises an exception.

### Should we create a new connection for every query?

Not necessarily.

Repeatedly opening and closing connections can add overhead.

For a long-running application, it may be better to manage connections according to the framework's lifecycle and concurrency requirements.

But do not blindly share one connection among all concurrent requests.

A connection is not an unrestricted multi-threaded request queue.

---

## 3.3 Connection factories

A connection factory is a function or component responsible for creating connections consistently.

Example:

```python
import duckdb
import os

DATABASE_PATH = os.getenv(
    "DUCKDB_PATH",
    "analytics.duckdb"
)

def create_connection(read_only=False):

    return duckdb.connect(
        DATABASE_PATH,
        read_only=read_only
    )
```

Benefits:

- Centralized configuration.
- Consistent database path.
- Easier testing.
- Controlled read-only behavior.

### Why read-only connections?

A read-only connection prevents the application from intentionally modifying the database through that connection.

It is useful for:

- Reporting services.
- Read-only analytics.
- Inspecting production data.
- Separating read and write responsibilities.

However, read-only mode is not a complete security sandbox. File access and other capabilities must also be controlled at the operating-system and application levels.

---

## 3.4 FastAPI integration

FastAPI is a Python framework for building APIs.

Let's create a small example.

```python
from fastapi import FastAPI, HTTPException
import duckdb

app = FastAPI()

DATABASE_PATH = "analytics.duckdb"

def get_connection():
    return duckdb.connect(
        DATABASE_PATH,
        read_only=True
    )

@app.get("/students/count")
def student_count():

    con = get_connection()

    try:
        result = con.execute("""
            SELECT COUNT(*)
            FROM students
        """).fetchone()[0]

        return {
            "student_count": result
        }

    except duckdb.Error as error:

        raise HTTPException(
            status_code=500,
            detail="Database operation failed"
        ) from error

    finally:
        con.close()
```

### What is an endpoint?

An endpoint is a particular API address that performs a defined operation.

Here:

```text
GET /students/count
```

is an endpoint.

### What is request handling?

Request handling means receiving a request, validating it, performing the required work, and returning a response.

### Important production concerns

This example is educational, not a complete production implementation.

A production API also needs:

- Authentication.
- Authorization.
- Request limits.
- Input validation.
- Query timeouts or workload controls where appropriate.
- Error monitoring.
- Controlled database paths.
- Deployment-specific concurrency design.

---

# 04. Server Architecture

## 4.1 Why do we sometimes need a database server?

Suppose five independent applications need to read and write the same database.

If each application opens the same ordinary DuckDB native file in read-write mode from a separate process, we have an unsupported concurrency design.

A database server solves a different problem.

It acts as a central process that controls access to shared database state.

```text
       Client A
          |
       Client B
          |
       Client C
          |
          ▼
   Database Server
          |
          ▼
     Database File
```

The server owns the database access.

Clients communicate with it over a supported protocol.

---

## 4.2 What is a client-server architecture?

A client is a program requesting a service.

A server is a program providing that service.

For databases:

- Client: sends SQL queries.
- Server: executes the queries and returns results.

A network protocol defines how the communication happens.

This architecture supports centralized access control, coordination, and resource management.

---

## 4.3 DuckDB's traditional embedded model versus server model

| Characteristic | Embedded DuckDB | Server-style DuckDB |
|---|---|---|
| Database engine | Inside application | Separate server process |
| Communication | Local API | Network protocol |
| Main use | Embedded analytics | Shared client access |
| Process ownership | Application process | Server process |
| Multiple independent clients | Requires an appropriate architecture | Supported through the server protocol |
| Network overhead | Usually absent for local execution | Present |
| Operational requirements | Application lifecycle | Server lifecycle and network security |

DuckDB's architecture has expanded beyond its original in-process model.

The server-style approach is available through Quack.

---

# 05. Quack — Client-Server DuckDB

## 5.1 What is Quack?

Quack is DuckDB's remote protocol for communication between DuckDB instances.

It allows one DuckDB instance to act as a server and other DuckDB instances to connect as clients.

In simple language:

One DuckDB controls the database.

Other DuckDB clients send it queries.

```text
       DuckDB Client A
              |
              |
       DuckDB Client B
              |
              ▼
        Quack Protocol
              |
              ▼
       DuckDB Server
              |
              ▼
        Native Database
```

### Why does Quack exist?

The ordinary in-process model is excellent when one process controls the database.

But some applications need:

- Multiple independent clients.
- Shared read-write access.
- Remote database execution.
- Centralized database ownership.

Quack addresses these requirements.

---

## 5.2 What is RPC?

RPC means Remote Procedure Call.

It is a communication model in which one program requests an operation from another program over a communication channel.

For example:

```text
Client:
"Execute this SQL query."

Server:
"Here is the result."
```

The client behaves as though it is calling a remote operation.

The network communication is handled underneath.

Quack uses an HTTP-based communication protocol.

HTTP is familiar infrastructure, which makes it easier to work with standard networking components such as firewalls and reverse proxies.

---

## 5.3 Start a Quack server

The following examples illustrate the current documented Quack workflow.

The exact installation and command availability depend on the installed DuckDB version.

In a DuckDB session:

```sql
INSTALL quack;
LOAD quack;
```

Start a server listening locally:

```sql
CALL quack_serve(
    'quack:localhost',
    token = 'replace_with_a_secure_secret'
);
```

The server returns connection information.

### What does localhost mean?

`localhost` refers to the same machine on which the program is running.

A server listening only on localhost is not directly accessible from other machines through an external network interface.

This is useful for local development.

---

## 5.4 Connect a client

On another DuckDB client:

```sql
INSTALL quack;
LOAD quack;
```

Then connect:

```sql
CONNECT 'quack:localhost'
(
    TOKEN 'replace_with_a_secure_secret'
);
```

Now the client can access the server's exposed database session.

Example:

```sql
SELECT *
FROM hello;
```

The client sends the query to the server.

The server executes it and returns the result.

---

## 5.5 Understanding Quack's network behavior

A production deployment must understand the following terms.

### Port

A port is a logical communication endpoint on a machine.

It helps the operating system deliver incoming network traffic to the correct service.

Quack's default port is 9494.

### TLS

TLS stands for Transport Layer Security.

It encrypts network communication and helps authenticate the server.

Without secure transport, sensitive data may be exposed to network observers.

### Reverse proxy

A reverse proxy is a server that receives incoming requests and forwards them to an internal application server.

Examples of reverse-proxy software include Nginx and Caddy.

Architecture:

```text
Internet
   |
   ▼
Reverse Proxy
   |
   | HTTPS / TLS
   |
   ▼
Quack Server
   |
   ▼
DuckDB Database
```

A reverse proxy can handle:

- TLS termination.
- Request routing.
- Network restrictions.
- Access logging.
- Connection limits.

### Authentication token

A token is a credential that proves the client possesses an authorized secret.

A production token should be:

- Random.
- Difficult to guess.
- Stored securely.
- Rotated when necessary.
- Never committed to source control.

---

## 5.6 Is Quack automatically production-ready?

Do not make that assumption.

The current DuckDB documentation describes Quack as a developing protocol and notes that it remains in beta, even though DuckDB 2.0 includes substantial improvements.

That means you should evaluate:

- Protocol stability.
- Security requirements.
- Operational maturity.
- Compatibility.
- Failure behavior.
- Performance under your workload.

For an experimental or controlled environment, it may be useful.

For a critical production workload, verify the current stability status and support requirements before adopting it.

---

## 5.7 When should you choose Quack?

Consider Quack when:

- Multiple DuckDB clients need shared access.
- You want a central database server.
- Remote clients need to execute DuckDB queries.
- You want to retain DuckDB's native database format.

Do not choose it merely because server architecture sounds more professional.

A simple embedded deployment is often the better engineering decision.

---

# 06. DuckLake — Shared Analytical Data Architecture

## 6.1 Why do we need DuckLake?

Imagine a company has five analytical applications.

Each application needs access to the same analytical dataset.

The company wants:

- Shared tables.
- Multiple readers and writers.
- Table metadata.
- Reliable updates.
- Historical snapshots.
- Scalable storage.

A collection of independent Parquet files is not enough to provide every table-management capability.

This is where lakehouse formats become useful.

DuckLake is an open lakehouse table format designed to work with DuckDB and other compatible systems.

---

## 6.2 Understand the architecture

DuckLake separates data storage from catalog metadata.

A catalog stores information about:

- Tables.
- Schemas.
- Snapshots.
- Data files.
- Table changes.

The data itself can be stored in files such as Parquet.

Conceptual architecture:

```text
        DuckDB Client A
               |
        DuckDB Client B
               |
        DuckDB Client C
               |
               ▼
          DuckLake
               |
       ┌───────┴────────┐
       ▼                ▼
   Catalog         Data Storage
       |                |
       ▼                ▼
 PostgreSQL         Parquet Files
```

### Why PostgreSQL?

PostgreSQL can serve as a transactional catalog backend.

It coordinates metadata operations and concurrent changes.

DuckDB instances can then interact with shared DuckLake tables through the supported catalog and storage configuration.

---

## 6.3 What is a snapshot?

A snapshot represents a consistent state of a table at a particular point in time.

Imagine:

```text
Snapshot 1:
1000 records

Snapshot 2:
1200 records

Snapshot 3:
1150 records
```

Each snapshot represents a table state.

Snapshots are useful for:

- Reproducing previous results.
- Tracking changes.
- Recovering earlier logical table states.
- Supporting time-travel-style analytical workflows.

---

## 6.4 What is metadata?

Metadata means information describing other data.

For a database table, metadata might include:

```text
Table Name: sales

Columns:
sale_id
customer_id
revenue

Data Files:
part-001.parquet
part-002.parquet

Current Snapshot:
Snapshot 3
```

Metadata allows the system to understand how multiple files belong to one logical table.

Without it, an application may have to manually track every file and its meaning.

---

## 6.5 DuckLake versus Quack

This is an important distinction.

| Feature | Quack | DuckLake |
|---|---|---|
| Main purpose | Remote DuckDB client-server communication | Shared lakehouse table format |
| Database engine | DuckDB server | Compatible engines using DuckLake |
| Native DuckDB database file | Yes | Not its defining storage model |
| Metadata catalog | Server owns native database state | Separate catalog |
| Data storage | Native DuckDB storage | External data files such as Parquet |
| Multi-client access | Through remote server | Through supported catalog coordination |
| Interoperability | DuckDB-focused protocol | Open format designed for multiple engines |

### Which one should you choose?

Choose Quack when you want a remote DuckDB server.

Choose DuckLake when you want shared, catalog-managed analytical tables in a lakehouse architecture.

They solve related but different problems.

---

# 07. Production Storage Architecture

## 7.1 Storage is not just saving a file

Production storage design decides:

- Where data lives.
- How it is organized.
- How it is protected.
- How it is accessed.
- How long it is retained.
- How it is recovered.

DuckDB supports its native database format and external analytical files.

Choosing the correct one is an architectural decision.

---

## 7.2 Native DuckDB database

Example:

```python
import duckdb

con = duckdb.connect("production.duckdb")
```

DuckDB creates or opens a persistent database file.

The file contains the database's managed data and catalog information.

### When to use it

- Application-owned analytical database.
- Local analytical workflows.
- Embedded applications.
- Controlled read-write ownership.

### Important operational rule

Do not treat the native database file like an ordinary text file.

Do not casually edit its bytes or copy it while it is actively being modified and assume the result is a consistent backup.

Use proper database-aware backup or export procedures.

---

## 7.3 Parquet-based storage

Parquet stores data in a columnar file format.

Example:

```sql
COPY (
    SELECT *
    FROM sales
)
TO 'sales.parquet'
(FORMAT PARQUET);
```

You can query it later:

```sql
SELECT *
FROM 'sales.parquet';
```

Advantages:

- Portable analytical data.
- Efficient column selection.
- Compression.
- Compatibility with analytical tools.

Limitations:

- A Parquet file alone is not a full transactional database.
- Coordinating concurrent updates requires additional architecture.
- Metadata and table-level management may need a lakehouse format.

---

## 7.4 Object storage

Object storage stores data as objects identified by keys.

Examples:

- Amazon S3.
- Google Cloud Storage.
- Azure Blob Storage.

Conceptual structure:

```text
analytics-bucket/
│
├── raw/
│   ├── sales/
│   └── customers/
│
├── processed/
│   ├── sales/
│   └── customers/
│
└── reports/
    ├── daily/
    └── monthly/
```

Object storage is useful for large analytical datasets because it separates data storage from the compute machine.

### Why separate storage and compute?

Suppose your processing server is replaced.

If data lives only on that server's local disk, replacement becomes complicated.

If data lives in durable object storage, another compatible compute environment can access it.

This is called storage-compute separation.

---

## 7.5 Local disk versus network storage

A local disk is attached to the machine running the application.

Network storage is accessed through a network.

They have different performance and reliability characteristics.

| Characteristic | Local Storage | Network/Object Storage |
|---|---|---|
| Access path | Local I/O | Network requests |
| Latency | Often lower | Depends on network |
| Shared access | Limited by storage design | Designed for shared access patterns |
| Scaling | Machine-dependent | Often independently scalable |
| Failure domain | Machine/storage dependent | Provider and service dependent |

**Important:** Do not assume that placing a native DuckDB database file on arbitrary shared network storage makes multiple concurrent writers safe.

The storage system and database concurrency model must be compatible.

---

# 08. Data Lifecycle Management

## 8.1 What is a data lifecycle?

A data lifecycle describes the stages through which data passes from creation to eventual deletion.

Example:

```text
Data Created
     |
     ▼
Data Ingested
     |
     ▼
Data Validated
     |
     ▼
Data Processed
     |
     ▼
Data Published
     |
     ▼
Data Archived
     |
     ▼
Data Deleted
```

Every stage has operational responsibilities.

---

## 8.2 Raw data

Raw data is the original data as received from its source.

Example:

```text
raw/sales_2026_12_21.csv
```

Why preserve it?

Because cleaning and transformation may introduce mistakes.

Keeping the original input helps reproduce and investigate results.

However, raw data may contain sensitive information, so retention and access must follow the relevant security and legal requirements.

---

## 8.3 Staging data

Staging data is temporary or intermediate data prepared before publication.

Example:

```text
staging/cleaned_sales.parquet
```

Staging allows the pipeline to:

- Validate input.
- Inspect intermediate results.
- Reconcile record counts.
- Recover from failures.
- Avoid publishing incomplete output.

---

## 8.4 Curated data

Curated data is data that has passed defined processing and quality rules.

Example:

```text
curated/sales/
```

It is intended for reuse by reports, dashboards, or analytical applications.

A curated dataset should have a documented schema and clear ownership.

---

## 8.5 Archiving

Archiving means moving older data into a storage tier intended for long-term retention.

Archived data may be accessed less frequently.

Example:

```text
active/2026/
archive/2022/
archive/2023/
```

Archiving can reduce the cost of active storage.

But archived data must remain discoverable and recoverable according to retention requirements.

---

## 8.6 Retention policies

A retention policy defines how long particular categories of data should be kept.

Example:

```text
Application Logs:
90 days

Raw Temporary Exports:
30 days

Financial Records:
As required by applicable policy and law
```

These are illustrative values, not universal legal rules.

Retention depends on:

- Business requirements.
- Privacy obligations.
- Regulatory requirements.
- Storage costs.
- Audit requirements.

Deleting data can also have legal and operational consequences.

---

# 09. Schema Evolution

## 9.1 What is schema evolution?

A schema defines the structure of a dataset.

For example:

```text
student_id INTEGER
name VARCHAR
marks INTEGER
```

Schema evolution means changing that structure over time.

Suppose a new application version introduces:

```text
student_id
name
marks
department
```

The dataset now has an additional column.

How should existing data and applications handle it?

That is the schema-evolution problem.

---

## 9.2 Additive schema changes

An additive change introduces a new column without removing existing fields.

Example:

```sql
ALTER TABLE students
ADD COLUMN department VARCHAR;
```

This is often easier to manage than removing or changing existing fields.

However, consumers must still be able to handle the new schema.

---

## 9.3 Breaking schema changes

A breaking change modifies the structure in a way that existing consumers cannot safely handle.

Examples:

- Renaming a column.
- Removing a column.
- Changing a data type incompatibly.
- Changing the meaning of a field.
- Changing a key's uniqueness assumptions.

Suppose an application expects:

```sql
SELECT student_name
FROM students;
```

You rename the column to:

```text
name
```

The old query fails.

This is a compatibility problem.

---

## 9.4 Backward compatibility

Backward compatibility means a new version continues to support older consumers or data formats where required.

For example, a new API version may continue returning an old field while introducing a replacement.

A compatibility strategy prevents all consumers from needing to upgrade simultaneously.

---

## 9.5 Forward compatibility

Forward compatibility means an older consumer can tolerate certain changes introduced by a newer producer.

For example, a JSON consumer that ignores unknown optional fields may continue working when new fields are added.

Whether this works depends on the consumer's parsing rules.

---

## 9.6 Schema contracts

A schema contract is an explicit agreement about a dataset's structure and meaning.

It may define:

- Column names.
- Data types.
- Nullability.
- Primary identifiers.
- Valid ranges.
- Units.
- Timestamp conventions.
- Update frequency.

Example:

```yaml
dataset: sales

columns:
  sale_id:
    type: integer
    nullable: false

  revenue:
    type: decimal
    nullable: false

  sale_date:
    type: date
    nullable: false
```

This example is a conceptual contract.

A real system may use JSON Schema, Avro, Protobuf, or another schema-management approach depending on the data format.

### Why contracts matter

Without contracts, a source system can silently change:

```text
revenue = decimal
```

to:

```text
revenue = string
```

Your query may then fail or produce incorrect results.

Contracts make expectations explicit and testable.

---

# 10. Database Migrations

## 10.1 What is a migration?

A database migration is a controlled change to database structure or data.

Examples:

- Creating a table.
- Adding a column.
- Creating an index.
- Changing a constraint.
- Moving data into a new structure.

A migration is not simply editing SQL manually in production.

It is a versioned and repeatable change.

---

## 10.2 Why version migrations?

Imagine your database starts with:

```text
Version 1:
students(id, name)
```

Later:

```text
Version 2:
students(id, name, email)
```

Later:

```text
Version 3:
students(id, name, email, department)
```

You need to know which structural changes have already been applied.

A migration-history table can record this.

```sql
CREATE TABLE IF NOT EXISTS schema_migrations (
    version INTEGER PRIMARY KEY,
    applied_at TIMESTAMP
);
```

Example migration:

```sql
ALTER TABLE students
ADD COLUMN email VARCHAR;
```

After successful execution, record the migration version.

---

## 10.3 Migration ordering

Migrations should execute in a defined sequence.

```text
001_create_students.sql
002_add_email.sql
003_add_department.sql
004_create_indexes.sql
```

A migration runner checks which versions have already been applied.

It executes only the pending migrations.

### Why not rerun every migration?

Because some operations are not safely repeatable.

For example, adding a column that already exists may fail.

A migration system needs:

- Version tracking.
- Ordered execution.
- Failure handling.
- Testing.
- Recovery planning.

---

## 10.4 Expand-and-contract migration

This is a technique for making breaking schema changes safer.

Suppose the old column is:

```text
student_name
```

You want:

```text
name
```

Instead of immediately removing the old field:

**Step 1 — Expand**

Add the new column.

**Step 2 — Transition**

Update application code to support both fields.

**Step 3 — Backfill**

Copy existing values into the new column.

**Step 4 — Verify**

Check that both representations match.

**Step 5 — Switch**

Make the application use the new column.

**Step 6 — Contract**

Remove the old column only after old consumers are no longer using it.

This reduces the risk of a sudden incompatible change.

---

## 10.5 DuckDB and migration tooling

DuckDB supports many common schema operations, but migration behavior depends on the exact SQL operation and version.

You can manage migrations using:

- SQL migration files.
- Python migration runners.
- Application-specific migration tools.
- Version-controlled scripts.

Do not assume that every migration tool designed for PostgreSQL automatically supports DuckDB.

Always test migration compatibility with the target DuckDB version.

---

# 11. Reliability Engineering

## 11.1 What is reliability?

Reliability is the ability of a system to perform its required functions correctly over time.

A reliable analytical system should:

- Produce correct results.
- Preserve committed data.
- Handle expected failures.
- Recover safely.
- Avoid silent corruption.
- Provide meaningful errors.

A query returning a result is not sufficient proof of reliability.

---

## 11.2 Failure modes

A failure mode describes one way a system can fail.

Examples:

| Failure | Possible Impact |
|---|---|
| Application crash | Active operation interrupted |
| Process termination | Uncommitted work lost |
| Disk full | Writes or temporary operations fail |
| Invalid input | Ingestion fails |
| Schema mismatch | Query fails |
| Permission denied | File cannot be accessed |
| Network interruption | Remote operation fails |
| Hardware failure | Storage may become unavailable |
| Software bug | Incorrect output |
| Bad deployment | Application stops working |

A reliable design identifies likely failure modes before they occur.

---

## 11.3 ACID in production

ACID describes transaction properties.

### Atomicity

A transaction is all-or-nothing.

### Consistency

Declared integrity rules remain satisfied.

### Isolation

Concurrent transactions do not expose invalid intermediate states beyond the database's isolation guarantees.

### Durability

Committed transactions survive failures covered by the database's durability model.

DuckDB supports transactional operations.

But remember:

ACID does not mean your complete application is automatically reliable.

For example, a transaction cannot automatically undo:

- A file uploaded to cloud storage.
- An email sent to a customer.
- A payment processed by an external service.

Those operations need additional coordination.

---

## 11.4 Write-Ahead Logging

WAL stands for Write-Ahead Log.

It is a log of database changes that helps support transactional durability and recovery.

The basic principle is that the required log information is persisted before corresponding changes are treated as durable database updates.

Conceptually:

```text
Transaction
    |
    ▼
Write-Ahead Log
    |
    ▼
Commit
    |
    ▼
Database Checkpoint
```

### What is a checkpoint?

A checkpoint synchronizes accumulated changes from the WAL into the main database storage.

Example:

```sql
CHECKPOINT;
```

This is a database operation.

It should not be confused with an application pipeline checkpoint.

### Why does the WAL matter?

Suppose the application crashes after a transaction commits but before the database has fully checkpointed all changes into its main storage.

The recovery process can use the WAL to restore a consistent committed state.

The exact recovery behavior depends on the storage and transaction implementation.

---

## 11.5 Crash recovery

Crash recovery means restoring the database to a valid state after an unexpected termination.

A simplified process:

```text
Application Running
        |
        ▼
Unexpected Crash
        |
        ▼
Database Reopened
        |
        ▼
Recovery Processing
        |
        ▼
Consistent Database State
```

Important distinction:

- Committed work should be preserved according to durability guarantees.
- Uncommitted work should not become a committed result.
- External side effects may require separate recovery.

Never manually delete WAL files to "fix" a database unless following a documented recovery procedure.

That can make a recoverable situation worse.

---

## 11.6 Failure isolation

Failure isolation means limiting how far one failure can spread.

Example:

Suppose a report-generation task fails.

It should not necessarily crash the complete API server.

A good architecture separates:

- Request processing.
- Background jobs.
- Database access.
- External storage.
- Report generation.

This reduces the blast radius.

**Blast radius** means the extent of damage caused by a failure.

---

# 12. Backup and Recovery Engineering

## 12.1 What is a backup?

A backup is a recoverable copy of important data.

Backups protect against:

- Accidental deletion.
- Application bugs.
- Storage failure.
- Operator mistakes.
- Unwanted modifications.
- Certain security incidents.

A backup is not the same as a replica.

A replica is another copy that may be actively synchronized with the primary system.

If an incorrect change is replicated immediately, the replica may contain the same incorrect data.

A historical backup may preserve an earlier correct state.

---

## 12.2 Logical backup

A logical backup exports database information into a portable representation.

For example:

```sql
COPY (
    SELECT *
    FROM students
)
TO 'students_backup.parquet'
(FORMAT PARQUET);
```

This preserves the selected table data.

But it does not automatically preserve the entire database's:

- Views.
- Macros.
- Constraints.
- Indexes.
- Catalog structure.
- Configuration.

A complete logical backup needs a deliberate export strategy.

---

## 12.3 Physical backup

A physical backup preserves the database's underlying storage representation.

The backup method must be compatible with the database's current activity and consistency requirements.

Do not assume that copying an actively modified database file with an ordinary filesystem copy command always produces a consistent backup.

Use a database-aware backup procedure supported by the deployed DuckDB version and environment.

Where an application must use filesystem-level snapshots, ensure the database is placed into an appropriate consistent state and follow the relevant documented procedure.

---

## 12.4 Backup verification

A backup is useful only if it can be restored.

A backup verification process should:

1. Confirm that the backup exists.
2. Confirm that its size is plausible.
3. Verify its integrity using the supported procedure.
4. Restore it into an isolated environment.
5. Execute test queries.
6. Compare expected record counts.
7. Validate important business totals.

Example validation:

```sql
SELECT COUNT(*)
FROM students;
```

And:

```sql
SELECT SUM(revenue)
FROM sales;
```

These checks help detect missing or unexpected data.

---

## 12.5 Backup strategies

### Full backup

Copies all required database information.

Advantages:

- Simple recovery.
- Straightforward restoration.

Disadvantages:

- More storage.
- More time for large datasets.

### Incremental backup

Stores changes since a previous backup.

Advantages:

- Less data written per backup.
- Efficient for large systems.

Disadvantages:

- Restoration can require multiple backup components.
- Backup-chain management becomes more complex.

### Differential backup

Stores changes since the last full backup.

It is another approach to balancing backup size and restoration complexity.

The availability of incremental or differential procedures depends on the chosen backup system and deployment architecture.

---

## 12.6 Recovery Point Objective (RPO)

RPO means Recovery Point Objective.

It describes the maximum acceptable amount of data loss measured in time.

Example:

```text
RPO = 1 hour
```

This means the system should be designed so that a failure does not require losing more than approximately one hour of data.

It is a business requirement, not an automatic DuckDB setting.

## 12.7 Recovery Time Objective (RTO)

RTO means Recovery Time Objective.

It describes the maximum acceptable time to restore service after a failure.

Example:

```text
RTO = 4 hours
```

The organization aims to restore the system within four hours.

### RPO versus RTO

| Term | Question |
|---|---|
| RPO | How much recent data can we afford to lose? |
| RTO | How long can the system remain unavailable? |

---

# 13. Disaster Recovery

## 13.1 What is a disaster?

A disaster is a major event that makes the normal production environment unavailable or unusable.

Examples:

- Cloud region failure.
- Hardware destruction.
- Severe ransomware incident.
- Accidental deletion of storage.
- Major application deployment failure.

Disaster recovery is the planned process of restoring operations after such an event.

---

## 13.2 Recovery architecture

A simple recovery architecture:

```text
          Primary Environment
                  |
                  ▼
           DuckDB Database
                  |
                  ▼
             Backup Job
                  |
                  ▼
          Remote Backup Storage
                  |
                  ▼
           Recovery Environment
                  |
                  ▼
          Restored Application
```

The recovery environment should not depend entirely on the failed environment.

For example, storing the only backup on the same machine as the database is not sufficient protection against complete machine loss.

---

## 13.3 Recovery runbook

A runbook is a documented set of operational steps for handling a known situation.

Example:

```text
INCIDENT:
Primary database unavailable.

STEP 1:
Stop new write operations.

STEP 2:
Identify the latest verified backup.

STEP 3:
Provision a clean recovery environment.

STEP 4:
Restore the backup.

STEP 5:
Run integrity and business validation queries.

STEP 6:
Reconnect the application.

STEP 7:
Monitor the recovered service.

STEP 8:
Document the incident.
```

Why document this?

During an emergency, engineers should not need to invent a recovery strategy while under pressure.

---

## 13.4 Recovery drills

A recovery drill is a planned exercise that tests the recovery procedure.

For example, restore a backup into a temporary environment and verify that the application can query it.

A drill reveals:

- Missing dependencies.
- Incorrect credentials.
- Incomplete backups.
- Broken scripts.
- Missing configuration.
- Unrealistic recovery-time assumptions.

A backup strategy that has never been tested is not a verified recovery strategy.

---

# 14. Security Architecture

## 14.1 Understand DuckDB's security boundary

This is one of the most important topics in the module.

DuckDB is an embedded analytical engine.

It runs inside the host process and operates with the privileges of that process.

That means the embedding application and its operating-system environment are responsible for the security boundary.

Do not assume that DuckDB automatically behaves like a traditional network database with separate internal user accounts and privilege isolation.

### What is a security boundary?

A security boundary separates trusted operations from untrusted operations.

For an embedded DuckDB application, the host application and its operating-system permissions play a major role in defining that boundary.

---

## 14.2 Untrusted SQL

SQL is executable logic.

A query can do more than retrieve rows.

Depending on enabled capabilities and configuration, SQL can:

- Read files.
- Write files.
- Access network resources.
- Load extensions.
- Consume CPU.
- Consume memory.
- Create large intermediate results.

Therefore, accepting arbitrary user-supplied SQL is dangerous.

Bad architecture:

```text
Public User
     |
     ▼
SQL Text
     |
     ▼
DuckDB
```

Better architecture:

```text
Public User
     |
     ▼
Application API
     |
     ▼
Input Validation
     |
     ▼
Approved Query Templates
     |
     ▼
DuckDB
```

### What is sandboxing?

Sandboxing means restricting an application or operation so that it cannot freely access the surrounding environment.

Possible sandboxing mechanisms include:

- Containers.
- Virtual machines.
- Operating-system permission restrictions.
- Browser execution environments such as WebAssembly.

If users must execute arbitrary SQL, do not rely only on SQL validation.

Use a proper isolation strategy.

---

## 14.3 SQL injection

SQL injection happens when untrusted input changes the structure or meaning of a SQL statement.

Bad:

```python
username = input("Username: ")

query = (
    "SELECT * FROM users "
    f"WHERE username = '{username}'"
)

con.execute(query)
```

An attacker may enter input containing SQL syntax.

Correct:

```python
username = input("Username: ")

con.execute(
    "SELECT * FROM users WHERE username = ?",
    [username]
)
```

This binds the value separately from the SQL statement.

### Important limitation

SQL parameters represent values.

They do not automatically make arbitrary table names or column names safe.

For dynamic identifiers:

1. Define an allowlist of permitted names.
2. Validate the selected identifier.
3. Construct the query using only the approved identifier.
4. Never accept arbitrary SQL fragments.

---

## 14.4 Filesystem security

A DuckDB application may access external files.

Suppose an API allows a user to submit a path:

```text
/api/analyze?file=students.csv
```

A malicious user may try:

```text
../../private/credentials.txt
```

This is a path traversal attack.

### Defenses

- Do not accept unrestricted file paths.
- Restrict access to approved directories.
- Resolve and validate canonical paths.
- Use operating-system permissions.
- Separate uploaded files from sensitive application files.
- Avoid running the database process with unnecessary privileges.

---

## 14.5 Network security

Remote connections require secure communication.

Important concepts:

**Encryption:** Converts readable data into a protected representation.

**TLS:** Provides encrypted network communication and server authentication.

**Authentication:** Verifies who or what is connecting.

**Authorization:** Determines what an authenticated identity is permitted to do.

**Firewall:** Controls which network traffic is allowed.

**Reverse proxy:** Receives external requests and forwards permitted traffic to an internal service.

A secure architecture might look like:

```text
User
 |
 ▼
HTTPS
 |
 ▼
Reverse Proxy
 |
 ├── Authentication
 ├── Rate Limiting
 └── Network Rules
 |
 ▼
Application
 |
 ▼
DuckDB
```

---

## 14.6 Secrets management

A secret is sensitive authentication information.

Examples:

- Passwords.
- API tokens.
- Database credentials.
- Cloud access keys.

Never store secrets in source code.

Bad:

```python
API_KEY = "real-secret-value"
```

Better:

```python
import os

API_KEY = os.environ["API_KEY"]
```

For production, use an appropriate secret-management service.

Also:

- Rotate credentials.
- Restrict who can access them.
- Avoid logging them.
- Remove secrets from error messages.
- Never commit real credentials to GitHub.

---

## 14.7 Least privilege

Least privilege means granting only the permissions required for a particular operation.

Example:

A report-generation component may need to read analytical tables but not modify them.

A file-ingestion worker may need to write to a staging directory but not access the application's secret files.

Separate responsibilities and permissions.

---

# 15. Resource Management

## 15.1 Why resource management matters

A database query consumes resources.

The main resources are:

- CPU.
- RAM.
- Disk.
- Network bandwidth.
- File descriptors.
- Temporary storage.

A resource is anything the application needs to perform work.

Production engineering means ensuring that one workload does not consume resources without appropriate limits.

---

## 15.2 CPU management

CPU is responsible for executing instructions.

DuckDB supports parallel query execution.

Example:

```sql
SET threads = 4;
```

This sets the number of execution threads for the relevant database configuration.

More threads may improve performance when the query contains enough parallel work.

But too many threads may cause:

- CPU contention.
- Scheduling overhead.
- Increased memory use.
- Competition with other application tasks.

### CPU contention

CPU contention occurs when multiple workloads compete for limited processor capacity.

Example:

```text
API Requests
     |
     ▼
DuckDB Query
     |
     ▼
CPU Cores
     ▲
     |
Background Jobs
```

If the API and background jobs consume all available CPU, interactive requests may become slow.

---

## 15.3 Memory management

Memory is used for:

- Query vectors.
- Hash tables.
- Sort operations.
- Aggregations.
- Intermediate results.
- Caching.

Configure DuckDB's managed memory limit:

```sql
SET memory_limit = '4GB';
```

This is not a strict cap on every byte consumed by the complete application process.

Python objects, other native libraries, operating-system memory, and some allocations outside DuckDB's managed buffer system also consume RAM.

### Memory pressure

Memory pressure occurs when workloads compete for more memory than the system can comfortably provide.

Possible symptoms:

- Increased spilling.
- Slower queries.
- Allocation failures.
- Operating-system swapping.
- Process termination.

### What is swapping?

Swapping means moving memory pages between RAM and storage to free physical memory.

It can help the operating system continue operating under memory pressure, but it is generally much slower than using RAM directly.

---

## 15.4 Disk management

DuckDB uses disk for:

- Persistent database storage.
- WAL data.
- Temporary query data.
- Exported files.
- Logs.

A full disk can cause serious failures.

Monitor:

- Database file size.
- WAL size.
- Temporary-directory usage.
- Backup size.
- Available disk space.

Do not wait until the filesystem reaches 100% utilization.

---

## 15.5 Temporary storage

DuckDB may spill intermediate query data to disk when required.

Configure a temporary directory:

```sql
SET temp_directory = '/data/duckdb-temp';
```

The application must have appropriate access to this directory.

In production, temporary storage should be:

- Writable.
- Large enough for expected workloads.
- Located on suitable storage.
- Monitored.
- Protected from unintended sharing.

---

## 15.6 Resource quotas

A resource quota is a limit on resource consumption.

Examples:

```text
Maximum API request size: 10 MB

Maximum concurrent reports: 4

Maximum query execution time: 60 seconds

Maximum uploaded file size: 100 MB
```

These are application-level examples.

The actual values should be determined through workload measurement and business requirements.

DuckDB settings alone are not a complete application-level quota system.

---

# 16. Observability & Monitoring

## 16.1 What is observability?

Observability is the ability to understand a system's internal behavior by examining the information it produces.

It helps answer:

- Why is the application slow?
- Which query failed?
- How much data was processed?
- When did the failure start?
- Which component caused the problem?

Observability commonly combines:

1. Logs.
2. Metrics.
3. Traces.

---

## 16.2 Logging

A log is a recorded event.

Example:

```text
2026-12-21 10:00:00 INFO Pipeline started
2026-12-21 10:00:02 INFO Records read: 500000
2026-12-21 10:00:04 WARNING Invalid records: 25
2026-12-21 10:00:10 INFO Pipeline completed
```

### Log levels

| Level | Meaning |
|---|---|
| DEBUG | Detailed diagnostic information |
| INFO | Normal operational events |
| WARNING | Unexpected but potentially recoverable condition |
| ERROR | An operation failed |
| CRITICAL | Severe failure requiring urgent attention |

### Python logging

```python
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)

logging.info("Pipeline started")
logging.warning("Some records were rejected")
logging.error("Database operation failed")
```

### DuckDB logging

DuckDB provides its own logging facilities.

A documented workflow includes:

```sql
CALL enable_logging(storage = 'memory');

SELECT *
FROM duckdb_logs;
```

Disable logging:

```sql
CALL disable_logging();
```

Clear the current log:

```sql
CALL truncate_duckdb_logs();
```

The logging level can also be configured.

Be careful: database logs may contain sensitive information, including query text or credentials.

Do not enable verbose logging indiscriminately in sensitive production environments.

---

## 16.3 Metrics

A metric is a numerical measurement collected over time.

Examples:

```text
query_duration_seconds = 1.25

rows_processed = 500000

pipeline_failures = 2

database_size_bytes = 500000000
```

Metrics help identify trends.

For example:

```text
Monday: Query latency = 1 second
Tuesday: Query latency = 2 seconds
Wednesday: Query latency = 8 seconds
```

This suggests a performance regression or changing workload.

### Useful production metrics

| Metric | Why It Matters |
|---|---|
| Query duration | Detect slow queries |
| Query failure count | Detect reliability problems |
| Rows processed | Understand workload size |
| Memory usage | Detect memory pressure |
| Disk usage | Prevent storage exhaustion |
| Pipeline duration | Track processing performance |
| Invalid records | Monitor data quality |
| Export size | Understand output growth |
| Backup age | Verify backup freshness |

---

## 16.4 Tracing

A trace follows one request through multiple components.

Example:

```text
HTTP Request
    |
    ▼
API Handler
    |
    ▼
Service Layer
    |
    ▼
Repository
    |
    ▼
DuckDB Query
    |
    ▼
Response
```

A trace helps identify where time is spent.

Suppose:

```text
Total request time: 4 seconds

API processing: 0.1 seconds
Service processing: 0.2 seconds
Database query: 3.5 seconds
Serialization: 0.2 seconds
```

The database query is the main bottleneck.

Tracing prevents developers from optimizing the wrong component.

---

## 16.5 Health checks

A health check determines whether an application is functioning sufficiently to serve its intended role.

Example:

```python
def database_health_check(con):

    con.execute("SELECT 1")

    return {
        "database": "healthy"
    }
```

A production health system may distinguish:

**Liveness:** Is the process alive?

**Readiness:** Is the application ready to receive traffic?

**Dependency health:** Are required external services available?

A database health check should not run an enormous analytical query on every request.

Keep health checks cheap and predictable.

---

# 17. Production Performance Operations

## 17.1 Performance regression

A performance regression occurs when a previously acceptable operation becomes slower or consumes more resources after a change.

Possible causes:

- Larger datasets.
- Different data distribution.
- Changed query.
- New software version.
- Missing or changed statistics.
- Storage slowdown.
- Resource contention.
- Different file layout.

### Example

Yesterday:

```text
Query duration = 2 seconds
```

Today:

```text
Query duration = 30 seconds
```

Do not immediately increase the number of threads.

First investigate.

---

## 17.2 Query profiling workflow

A disciplined process:

**Step 1 — Reproduce**

Run the same query against representative data.

**Step 2 — Measure**

Use:

```sql
EXPLAIN ANALYZE
SELECT *
FROM sales
WHERE category = 'Electronics';
```

**Step 3 — Inspect**

Look for:

- Expensive scans.
- Large intermediate results.
- Unexpected joins.
- Excessive sorting.
- Poor cardinality estimates.
- Repeated computation.

**Step 4 — Form a hypothesis**

Example:

"The query reads every column even though only two are required."

**Step 5 — Change one thing**

Rewrite the query to select only the required columns.

**Step 6 — Benchmark again**

Compare the results under equivalent conditions.

**Step 7 — Verify correctness**

Ensure the optimized query returns the same intended result.

---

## 17.3 Query timeouts

A query timeout is a limit on how long an operation is allowed to run.

It protects an application from indefinitely waiting on an expensive operation.

A timeout may be implemented at:

- Application level.
- API gateway level.
- Query execution level where supported.
- Job scheduler level.

Do not assume a web-request timeout automatically stops the underlying database operation.

The application must ensure that cancellation and cleanup are handled correctly.

---

## 17.4 Workload isolation

Workload isolation means separating workloads so that one does not unfairly interfere with another.

Example:

```text
Production Application
        |
        ├── Interactive Queries
        |
        └── Background Analytics
```

Interactive queries may need low latency.

Background reports may process large datasets.

Running both without limits can cause contention.

Possible strategies:

- Separate processes.
- Separate machines.
- Scheduled execution windows.
- Queue-based background processing.
- Separate database deployments.
- Resource quotas.

The correct choice depends on the deployment model.

---

# 18. CI/CD for DuckDB Applications

## 18.1 What is CI?

CI stands for Continuous Integration.

It is the practice of automatically validating code changes when developers submit or integrate them.

A CI workflow may:

1. Install dependencies.
2. Run unit tests.
3. Run SQL integration tests.
4. Validate migrations.
5. Check formatting.
6. Build the application.

---

## 18.2 What is CD?

CD can mean Continuous Delivery or Continuous Deployment.

Continuous Delivery means the application is kept in a releasable state.

Continuous Deployment means validated changes are automatically deployed to production.

Both practices automate the release process.

---

## 18.3 GitHub Actions example

GitHub Actions is an automation platform that runs workflows in response to repository events.

Example:

```yaml
name: DuckDB Application CI

on:
  push:
    branches: [main]

  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Setup Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          pip install -r requirements.txt

      - name: Run tests
        run: |
          pytest -v
```

This workflow:

- Retrieves the repository.
- Installs Python.
- Installs project dependencies.
- Runs automated tests.

For long-lived production systems, review and pin third-party action versions according to your organization's supply-chain security policy.

---

## 18.4 Database testing in CI

A CI environment should use isolated test data.

Example:

```python
import duckdb

def test_database_query():

    con = duckdb.connect(":memory:")

    con.execute("""
        CREATE TABLE sales (
            revenue INTEGER
        )
    """)

    con.execute("""
        INSERT INTO sales VALUES
        (100),
        (200)
    """)

    result = con.execute("""
        SELECT SUM(revenue)
        FROM sales
    """).fetchone()[0]

    assert result == 300

    con.close()
```

Why use `:memory:`?

Because the test creates a temporary in-memory database.

It does not need to modify the developer's real database file.

---

## 18.5 Migration testing

Do not test only application code.

Test database migrations too.

A migration test should:

1. Create an empty database.
2. Apply migrations in order.
3. Verify the expected schema.
4. Insert representative data.
5. Run important queries.
6. Verify compatibility.

Also test migrations against realistic existing data.

A migration that succeeds on an empty database may fail when existing rows violate a new constraint.

---

## 18.6 Deployment pipeline

A simple production pipeline:

```text
Developer Push
      |
      ▼
GitHub Repository
      |
      ▼
CI Tests
      |
      ▼
Build Application
      |
      ▼
Staging Deployment
      |
      ▼
Smoke Tests
      |
      ▼
Production Approval
      |
      ▼
Production Deployment
      |
      ▼
Monitoring
```

### What is staging?

Staging is an environment designed to resemble production.

It helps test the application before the production release.

### What is a smoke test?

A smoke test is a quick check that the most important functions of a newly deployed system work.

Example:

```text
Application starts
Database opens
Health endpoint responds
Critical analytical query succeeds
```

---

# 19. Infrastructure Engineering

## 19.1 What is infrastructure?

Infrastructure is the collection of computing resources needed to run an application.

Examples:

- Virtual machines.
- Containers.
- Storage.
- Networks.
- Databases.
- Monitoring systems.
- Secrets-management services.

A production DuckDB application depends on more than its database file.

---

## 19.2 Infrastructure as Code

Infrastructure as Code (IaC) means defining infrastructure configuration using machine-readable files.

Instead of manually clicking through cloud dashboards, engineers describe resources in code.

Examples of IaC tools include:

- Terraform.
- OpenTofu.
- AWS CloudFormation.

IaC helps make environments reproducible.

It also makes infrastructure changes reviewable through version control.

---

## 19.3 Environment separation

A professional application commonly has multiple environments.

```text
Development
     |
     ▼
Testing
     |
     ▼
Staging
     |
     ▼
Production
```

Each environment should have appropriate:

- Database paths.
- Credentials.
- Storage locations.
- Resource limits.
- Logging settings.
- Access permissions.

Never accidentally point a development test at the production database.

---

## 19.4 Configuration management

Configuration controls how an application behaves without changing its source code.

Example:

```python
import os

DATABASE_PATH = os.getenv(
    "DATABASE_PATH",
    "analytics.duckdb"
)

THREADS = int(
    os.getenv("DUCKDB_THREADS", "4")
)
```

Development configuration:

```text
DATABASE_PATH=dev.duckdb
DUCKDB_THREADS=2
```

Production configuration:

```text
DATABASE_PATH=/data/production.duckdb
DUCKDB_THREADS=8
```

Do not hard-code environment-specific values throughout the application.

---

## 19.5 Deployment health

A deployment is not successful merely because the process starts.

Verify:

- Application startup.
- Database availability.
- Required extensions.
- Storage permissions.
- Configuration.
- Network connectivity.
- Query correctness.
- Health endpoints.
- Monitoring.

A deployment should be validated before being considered complete.

---

# 20. Data Governance

## 20.1 What is data governance?

Data governance is the set of policies, responsibilities, and processes used to manage data correctly.

It answers questions such as:

- Who owns this dataset?
- What does each column mean?
- Who can access it?
- How accurate is it?
- Where did it come from?
- How long should it be retained?

Governance is not simply a database feature.

It is an organizational and technical responsibility.

---

## 20.2 Data lineage

Data lineage describes where data came from and how it was transformed.

Example:

```text
Original Sales CSV
        |
        ▼
Raw Sales Table
        |
        ▼
Cleaned Sales Table
        |
        ▼
Revenue Calculation
        |
        ▼
Monthly Revenue Report
```

If the monthly report contains an incorrect value, lineage helps trace it back to the source.

A lineage record might contain:

```text
Dataset: monthly_revenue

Source:
sales_2026_12.csv

Transformation:
Group by month and category

Generated:
2026-12-21

Pipeline Version:
1.4.0
```

---

## 20.3 Data provenance

Data provenance describes the origin and history of a particular data item or dataset.

It may include:

- Source system.
- Source file.
- Import timestamp.
- Processing job.
- Transformation version.
- Responsible application.

Lineage usually emphasizes the flow and transformations of data.

Provenance emphasizes its origin and history.

The concepts overlap.

---

## 20.4 Data quality dimensions

Data quality can be evaluated using several dimensions.

### Accuracy

Does the data correctly represent reality?

### Completeness

Are required values present?

### Consistency

Do related records agree with each other?

### Validity

Does the data follow defined rules?

### Uniqueness

Are records unique where uniqueness is expected?

### Timeliness

Is the data sufficiently up to date?

Example:

```text
Student ID: 101
Marks: 150
```

If marks must be between 0 and 100, this record violates validity.

---

## 20.5 Auditability

Auditability means being able to reconstruct and inspect important operations.

A production pipeline may record:

- Who initiated a job.
- Which input was processed.
- Which version of the code ran.
- When processing started and ended.
- How many records were read.
- How many records were rejected.
- Which output was produced.

This is valuable for debugging, compliance, and business accountability.

---

# 21. Cost Engineering

## 21.1 Why think about cost?

A technically excellent system can still be financially inefficient.

Cloud costs may include:

- Compute time.
- Storage.
- Network transfer.
- API requests.
- Backup storage.
- Monitoring.
- Data retrieval.

Cost engineering means controlling these costs without sacrificing required functionality.

---

## 21.2 Storage cost

Suppose a dataset occupies:

```text
CSV: 100 GB
Parquet: 25 GB
```

The Parquet representation may use less storage because of columnar encoding and compression.

Actual savings depend on the data and compression settings.

Storage costs can also be reduced through:

- Compression.
- Retention policies.
- Archiving.
- Removing obsolete temporary files.
- Avoiding unnecessary copies.

---

## 21.3 Compute cost

Suppose a cloud machine costs ₹10 per hour.

A job that runs for five hours costs more than one that runs for one hour, assuming the same hourly price and billing conditions.

Optimization may reduce cost by:

- Avoiding unnecessary scans.
- Selecting fewer columns.
- Reducing duplicate processing.
- Using appropriate compression.
- Scheduling large workloads efficiently.

But optimization has a cost too.

Do not spend days improving a query that runs once a year and consumes negligible resources.

Prioritize based on actual impact.

---

## 21.4 Network cost

Remote data access may incur network-transfer costs.

Repeatedly downloading the same large dataset can be expensive.

Potential improvements:

- Keep compute close to the data.
- Cache reusable results where appropriate.
- Avoid unnecessary exports.
- Read only required columns.
- Use efficient file formats.

---

## 21.5 Cost monitoring

Track:

```text
Compute Cost
Storage Cost
Network Cost
Backup Cost
Monitoring Cost
```

Then associate costs with workloads.

This helps answer:

"Which analytical pipeline is responsible for the largest infrastructure expense?"

---

# 22. Scaling Strategies

## 22.1 What is scaling?

Scaling means increasing a system's ability to handle greater workload.

A workload may grow because of:

- More records.
- Larger files.
- More queries.
- More users.
- More frequent reports.
- More complex transformations.

Two common scaling approaches are vertical and horizontal scaling.

---

## 22.2 Vertical scaling

Vertical scaling means increasing the resources of one machine.

Examples:

- More CPU cores.
- More RAM.
- Faster storage.

```text
Before:
4 CPU Cores
8 GB RAM

After:
16 CPU Cores
64 GB RAM
```

DuckDB can benefit from additional CPU and memory for suitable analytical workloads.

Advantages:

- Relatively simple architecture.
- Less coordination between machines.
- Good for workloads that fit one powerful machine.

Limitations:

- Hardware has practical limits.
- Larger machines can be expensive.
- One machine remains an important failure domain.

---

## 22.3 Horizontal scaling

Horizontal scaling means distributing work across multiple machines.

Example:

```text
Worker A
   |
Worker B
   |
Worker C
   |
   ▼
Shared Storage
```

This can increase processing capacity.

But distributing a workload introduces new problems:

- Coordination.
- Data partitioning.
- Network transfer.
- Consistency.
- Failure handling.
- Scheduling.

DuckDB is not automatically a distributed SQL engine merely because multiple instances are running.

A distributed architecture requires explicit coordination and supported storage or query-execution patterns.

---

## 22.4 Workload partitioning

Partitioning a workload means dividing it into independent pieces.

Example:

```text
2026 Sales Dataset
        |
   ┌────┼────┐
   ▼    ▼    ▼
  Q1   Q2   Q3-Q4
   |    |     |
   ▼    ▼     ▼
Worker A
Worker B
Worker C
   |
   ▼
Combined Result
```

If each partition can be processed independently, multiple workers may handle the work concurrently.

However, the final combination must preserve correctness.

For example, averaging averages is generally incorrect unless the groups have equal weights.

For a global average, combine sums and counts:

```text
Global Average =
Total Sum / Total Count
```

This is a simple example of designing mathematically correct parallel aggregation.

---

## 22.5 When should you move beyond DuckDB?

Consider another architecture when requirements include:

- Very high concurrent transactional write rates.
- Large distributed query execution.
- Multi-region transactional access.
- Advanced centralized user and privilege management.
- Complex high-availability requirements.

Possible alternatives or complementary systems include:

- PostgreSQL.
- ClickHouse.
- Apache Spark.
- Distributed lakehouse platforms.

This does not mean DuckDB is weak.

It means engineering requires matching the tool to the workload.

---

# 23. Production Troubleshooting

Now comes the part where engineers earn their coffee. ☕😂

Let's study real problems.

## Problem 1: Database file cannot be opened

Possible causes:

- Incorrect path.
- Missing permissions.
- Missing parent directory.
- Another process has incompatible access.
- Storage unavailable.

Investigation:

```python
import os

path = "analytics.duckdb"

print(os.path.abspath(path))
print(os.path.exists(path))
print(os.path.isdir(os.path.dirname(os.path.abspath(path))))
```

Check filesystem permissions and the actual connection error.

Do not immediately delete the database file.

---

## Problem 2: Query suddenly becomes slow

Possible causes:

- Larger dataset.
- More expensive join.
- Unexpected many-to-many relationship.
- Memory pressure.
- Disk spilling.
- Storage slowdown.
- Increased CPU contention.

Investigation:

```sql
EXPLAIN ANALYZE
SELECT
    category,
    SUM(revenue)
FROM sales
GROUP BY category;
```

Compare:

- Rows scanned.
- Rows produced.
- Operator timing.
- Query plan.
- Resource consumption.

---

## Problem 3: Out-of-memory failure

Possible causes:

- Huge joins.
- Large sort operations.
- Excessive materialization.
- Large Python result sets.
- Too many simultaneous jobs.

Possible responses:

1. Inspect the query plan.
2. Reduce unnecessary columns.
3. Filter early where semantically valid.
4. Avoid fetching enormous results into Python.
5. Use appropriate temporary storage.
6. Limit concurrent heavy workloads.
7. Reconsider the machine's memory allocation.

Do not simply increase memory limits beyond physical capacity.

---

## Problem 4: Duplicate records after retry

Possible cause:

The pipeline inserted data before failing, then repeated the same insertion during retry.

Possible solution:

- Assign unique batch IDs.
- Track processed batches.
- Deduplicate by stable business keys.
- Use transactional publication.
- Make the operation idempotent.

---

## Problem 5: Schema mismatch

Input file:

```text
student_id,name,marks
```

New input:

```text
student_id,name,marks,department
```

The pipeline assumes an exact schema.

Possible solution:

1. Inspect the new schema.
2. Compare it with the expected contract.
3. Determine whether the new column is allowed.
4. Update transformation logic if appropriate.
5. Run compatibility tests.
6. Publish only after validation.

---

## Problem 6: Disk is full

Possible causes:

- Large temporary query files.
- Uncontrolled exports.
- Old backups.
- Growing database files.
- Accumulated logs.

Investigation:

Check disk usage and identify the largest directories.

Do not delete active WAL or temporary files while a database operation is using them.

First identify ownership and lifecycle.

---

## Problem 7: Application crashes during a query

Investigate:

- Application logs.
- DuckDB error output.
- Operating-system logs.
- Memory pressure.
- Process termination reason.
- Input data.
- Query plan.

Determine whether the process crashed, the query failed, or the operating system terminated the application.

These are different failure types.

---

## Problem 8: Multiple processes cannot write

This may be an architecture problem rather than a bug.

The ordinary native DuckDB file model does not support unrestricted concurrent read-write access from independent processes.

Possible solutions:

- Keep write ownership in one process.
- Use a supported remote server architecture such as Quack.
- Use DuckLake with a suitable catalog.
- Use a separate transactional database for shared writes.

---

# 24. Industry System Design

Let's now apply the module to complete system architectures.

## 24.1 E-commerce Analytics Platform

### Requirements

- Process sales data.
- Calculate product revenue.
- Generate customer reports.
- Store historical data.
- Support dashboards.

### Architecture

```text
E-commerce Application
          |
          ▼
      Source DB
          |
          ▼
    Data Extraction
          |
          ▼
     Raw Storage
          |
          ▼
       DuckDB
          |
     ┌────┴────┐
     ▼         ▼
  Analytics  Validation
     |
     ▼
   Parquet
     |
     ▼
 Dashboard API
     |
     ▼
  Frontend
```

### Engineering decisions

- Use the transactional source database for application transactions.
- Use DuckDB for analytical transformations.
- Store historical datasets in Parquet.
- Validate input before publishing.
- Track pipeline versions.
- Monitor query duration and data quality.

---

## 24.2 Machine Learning Dataset Platform

### Requirements

Prepare data for model training.

### Architecture

```text
CSV / Parquet / JSON
         |
         ▼
      DuckDB
         |
         ▼
   Data Cleaning
         |
         ▼
 Feature Engineering
         |
         ▼
  Training Dataset
         |
         ▼
   Python / ML Model
```

### What is feature engineering?

Feature engineering is the process of creating or transforming input variables used by a machine-learning model.

Example:

Original data:

```text
purchase_date
purchase_amount
```

Derived features:

```text
purchase_month
purchase_year
purchase_amount_category
```

DuckDB can perform much of this transformation through SQL.

The output can be passed to Python machine-learning libraries.

---

## 24.3 Log Analytics Platform

### Requirements

- Process application logs.
- Identify error trends.
- Calculate service-level statistics.
- Detect abnormal behavior.

### Architecture

```text
Application Logs
       |
       ▼
JSON / Parquet
       |
       ▼
    DuckDB
       |
       ▼
  Aggregation
       |
       ▼
 Error Reports
       |
       ▼
 Monitoring Dashboard
```

### Important metrics

- Error count.
- Error rate.
- Request duration.
- Service name.
- Timestamp.
- Failure category.

For time-based reports, define timezone handling consistently.

A timestamp without a clear timezone convention can produce misleading results.

---

## 24.4 IoT Analytics Platform

IoT means Internet of Things.

It describes connected physical devices that collect and exchange information.

Examples:

- Temperature sensors.
- Smart meters.
- Industrial equipment.
- Vehicle sensors.

### Requirements

Process millions of measurements.

### Architecture

```text
IoT Devices
     |
     ▼
Message / Data Ingestion
     |
     ▼
Object Storage
     |
     ▼
Parquet Files
     |
     ▼
DuckDB
     |
     ▼
Time-Series Analytics
     |
     ▼
Reports / Alerts
```

### Engineering concerns

- Late-arriving records.
- Duplicate events.
- Device clock differences.
- Missing measurements.
- Large ingestion volumes.
- Retention requirements.

DuckDB can provide analytical processing, while a message broker or ingestion service can handle real-time event delivery where required.

---

# 25. Complete Capstone Project
# 🚀 Production-Ready Student Analytics Platform

Now let's build a system that combines the three DuckDB modules.

We are not building another tiny script that only prints a query result.

We are building an application with:

- Structured architecture.
- Database management.
- Data ingestion.
- Data validation.
- Analytical queries.
- API endpoints.
- Logging.
- Error handling.
- Tests.
- Containerization.
- Backup planning.
- Production configuration.

---

## 25.1 Project objective

Create a student analytics service that:

1. Imports student records.
2. Validates the incoming dataset.
3. Removes duplicates according to defined rules.
4. Calculates academic performance.
5. Produces subject-wise rankings.
6. Exposes analytics through an API.
7. Exports Parquet reports.
8. Records operational logs.
9. Runs automated tests.
10. Can be deployed in a container.

---

## 25.2 Architecture

```text
               FRONTEND
                   |
                   ▼
               FASTAPI
                   |
          ┌────────┴────────┐
          ▼                 ▼
    API Validation     Authentication
          |
          ▼
      SERVICES
          |
          ▼
     REPOSITORIES
          |
          ▼
        DUCKDB
          |
    ┌─────┴──────┐
    ▼            ▼
 Raw Data     Analytics
    |            |
    ▼            ▼
Validation    Reports
    |            |
    ▼            ▼
Parquet      Parquet
    |
    ▼
Persistent Storage
```

---

## 25.3 Project structure

```text
student-analytics-platform/
│
├── app/
│   ├── main.py
│   │
│   ├── api/
│   │   └── routes.py
│   │
│   ├── core/
│   │   ├── config.py
│   │   └── logging.py
│   │
│   ├── database/
│   │   └── connection.py
│   │
│   ├── repositories/
│   │   └── student_repository.py
│   │
│   ├── services/
│   │   ├── ingestion.py
│   │   └── analytics.py
│   │
│   └── schemas/
│       └── student.py
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── database/
│
├── reports/
│
├── tests/
│   ├── test_database.py
│   ├── test_analytics.py
│   └── test_ingestion.py
│
├── Dockerfile
├── requirements.txt
└── README.md
```

---

## 25.4 Dependencies

`requirements.txt`

```text
duckdb
fastapi
uvicorn
pandas
pyarrow
pydantic
pytest
```

For production, lock tested dependency versions.

---

## 25.5 Configuration

`app/core/config.py`

```python
import os

DATABASE_PATH = os.getenv(
    "DATABASE_PATH",
    "data/database/students.duckdb"
)

RAW_DATA_PATH = os.getenv(
    "RAW_DATA_PATH",
    "data/raw"
)

PROCESSED_DATA_PATH = os.getenv(
    "PROCESSED_DATA_PATH",
    "data/processed"
)

REPORT_PATH = os.getenv(
    "REPORT_PATH",
    "reports"
)
```

This keeps environment-specific paths outside the business logic.

---

## 25.6 Database connection

`app/database/connection.py`

```python
import duckdb

from app.core.config import DATABASE_PATH

def get_connection(read_only=False):

    return duckdb.connect(
        DATABASE_PATH,
        read_only=read_only
    )
```

This centralizes database connection creation.

---

## 25.7 Logging configuration

`app/core/logging.py`

```python
import logging

def configure_logging():

    logging.basicConfig(
        level=logging.INFO,
        format=(
            "%(asctime)s "
            "%(levelname)s "
            "%(name)s "
            "%(message)s"
        )
    )
```

---

## 25.8 Ingestion service

`app/services/ingestion.py`

```python
import logging

from app.database.connection import get_connection

logger = logging.getLogger(__name__)

def ingest_students(file_path):

    con = get_connection()

    try:

        con.execute(
            """
            CREATE OR REPLACE TABLE raw_students AS
            SELECT *
            FROM read_csv_auto(?)
            """,
            [file_path]
        )

        count = con.execute(
            """
            SELECT COUNT(*)
            FROM raw_students
            """
        ).fetchone()[0]

        logger.info(
            "Imported %s records",
            count
        )

        return count

    except Exception:

        logger.exception(
            "Student ingestion failed"
        )

        raise

    finally:
        con.close()
```

---

## 25.9 Data validation service

`app/services/analytics.py`

```python
from app.database.connection import get_connection

def validate_students():

    con = get_connection()

    try:

        con.execute("""
            CREATE OR REPLACE TABLE valid_students AS

            SELECT
                TRY_CAST(student_id AS INTEGER)
                    AS student_id,

                TRIM(name) AS name,

                TRIM(subject) AS subject,

                TRY_CAST(marks AS INTEGER)
                    AS marks,

                TRY_CAST(semester AS INTEGER)
                    AS semester

            FROM raw_students

            WHERE
                TRY_CAST(student_id AS INTEGER)
                    IS NOT NULL

                AND name IS NOT NULL

                AND TRY_CAST(marks AS INTEGER)
                    BETWEEN 0 AND 100

                AND TRY_CAST(semester AS INTEGER)
                    IS NOT NULL
        """)

        return con.execute("""
            SELECT COUNT(*)
            FROM valid_students
        """).fetchone()[0]

    finally:
        con.close()
```

---

## 25.10 Analytics repository

`app/repositories/student_repository.py`

```python
from app.database.connection import get_connection

def get_student_rankings():

    con = get_connection(read_only=True)

    try:

        return con.execute("""
            SELECT
                student_id,
                name,
                AVG(marks) AS average_marks,

                RANK() OVER (
                    ORDER BY AVG(marks) DESC
                ) AS ranking

            FROM valid_students

            GROUP BY
                student_id,
                name

            ORDER BY ranking
        """).fetchall()

    finally:
        con.close()
```

---

## 25.11 API endpoint

`app/api/routes.py`

```python
from fastapi import APIRouter

from app.repositories.student_repository import (
    get_student_rankings
)

router = APIRouter()

@router.get("/students/rankings")
def student_rankings():

    rows = get_student_rankings()

    return {
        "rankings": [
            {
                "student_id": row[0],
                "name": row[1],
                "average_marks": row[2],
                "ranking": row[3]
            }
            for row in rows
        ]
    }
```

---

## 25.12 Main application

`app/main.py`

```python
from fastapi import FastAPI

from app.api.routes import router
from app.core.logging import configure_logging

configure_logging()

app = FastAPI(
    title="Student Analytics Platform",
    version="1.0.0"
)

app.include_router(
    router,
    prefix="/api"
)

@app.get("/health")
def health():

    return {
        "status": "healthy"
    }
```

Run:

```bash
uvicorn app.main:app --host 127.0.0.1 --port 8000
```

For production, bind to an appropriate interface behind a secured deployment architecture, and configure authentication, network restrictions, and resource controls.

---

## 25.13 Automated tests

`tests/test_database.py`

```python
import duckdb

def test_database_connection():

    con = duckdb.connect(":memory:")

    result = con.execute(
        "SELECT 1"
    ).fetchone()[0]

    assert result == 1

    con.close()
```

Run:

```bash
pytest -v
```

---

## 25.14 Dockerfile

```dockerfile
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p \
    /app/data/database \
    /app/data/raw \
    /app/data/processed \
    /app/reports

EXPOSE 8000

CMD [
    "uvicorn",
    "app.main:app",
    "--host",
    "0.0.0.0",
    "--port",
    "8000"
]
```

Build:

```bash
docker build -t student-analytics .
```

Run:

```bash
docker run \
  -p 8000:8000 \
  -v student-data:/app/data \
  -v student-reports:/app/reports \
  student-analytics
```

The named volumes preserve data and reports outside the disposable container layer.

---

## 25.15 Production hardening checklist for the capstone

The example is a functional architectural starting point, not a finished secure production service.

Before real deployment, implement:

- Authentication.
- Authorization.
- Request-size limits.
- Controlled file uploads.
- Path validation.
- Parameterized queries.
- Safe database connection lifecycle.
- Controlled concurrent workloads.
- Schema validation.
- Migration tracking.
- Backup automation.
- Restore testing.
- Centralized logs.
- Query profiling.
- Monitoring.
- Resource limits.
- Dependency pinning.
- TLS.
- Secret management.
- Deployment health checks.

Also decide whether the deployment is a single-process embedded application or requires a shared database server architecture.

Do not allow multiple independent application processes to write to the same ordinary native DuckDB database file.

---

# 26. Production Readiness Assessment

A system is not production-ready simply because the developer can run it successfully.

Evaluate it across these dimensions.

| Area | Readiness Question |
|---|---|
| Architecture | Are responsibilities clearly separated? |
| Storage | Is persistent data stored safely? |
| Deployment | Can the application be reproduced? |
| Concurrency | Is the access model supported? |
| Security | Is untrusted input controlled? |
| Reliability | Are failures handled? |
| Backup | Can the database be restored? |
| Monitoring | Can operational problems be detected? |
| Performance | Are workloads measured? |
| Testing | Are critical behaviors verified? |
| Migrations | Can schema changes be applied safely? |
| Governance | Is data traceable and documented? |
| Cost | Are resource costs understood? |
| Recovery | Is there a tested incident procedure? |

---

# 27. Production Engineering Challenges 🧠

These challenges are designed to test whether you can apply the concepts rather than simply repeat their definitions.

## Level 1 — Architecture

1. Draw the architecture of an embedded DuckDB application.
2. Explain the difference between a client and a server.
3. Design a repository layer for student records.
4. Explain why an API should not expose unrestricted SQL execution.
5. Compare container and virtual-machine deployment.

## Level 2 — Deployment

6. Build a Docker image for a DuckDB Python application.
7. Add persistent storage to the container.
8. Configure separate development and production database paths.
9. Explain the risks of temporary serverless storage.
10. Design a deployment health check.

## Level 3 — Server and Lakehouse

11. Explain how Quack enables remote DuckDB clients.
12. Design a secure Quack network architecture.
13. Compare Quack and DuckLake.
14. Explain why a collection of Parquet files is not automatically a lakehouse table.
15. Design a shared analytical dataset architecture.

## Level 4 — Reliability

16. Design a backup strategy for a DuckDB application.
17. Explain RPO and RTO using an actual business scenario.
18. Write a recovery runbook.
19. Explain the role of WAL and checkpointing.
20. Design a retry-safe data pipeline.

## Level 5 — Security

21. Demonstrate SQL injection in an unsafe example.
22. Rewrite the example using parameterized queries.
23. Design a file-upload security policy.
24. Explain least privilege.
25. Design a secrets-management strategy.

## Level 6 — Observability

26. Add structured logging to a pipeline.
27. Record query execution duration.
28. Design a dashboard for database health.
29. Explain logs, metrics, and traces.
30. Investigate a query that becomes ten times slower.

## Level 7 — Production

31. Design a database migration system.
32. Implement an expand-and-contract schema migration.
33. Create a CI workflow.
34. Add automated database tests.
35. Design a disaster-recovery exercise.

## Level 8 — System Design

36. Design an e-commerce analytics platform.
37. Design a machine-learning dataset preparation platform.
38. Design an IoT analytics architecture.
39. Design a multi-client analytical service.
40. Explain when DuckDB should be replaced or complemented by another database system.

---

# 28. Interview Preparation

## Architecture

**Q1. Is DuckDB a traditional database server?**

DuckDB is primarily an embedded analytical database engine. It can also participate in server-style deployments through Quack.

**Q2. What is in-process database execution?**

The database engine runs inside the host application's process rather than requiring a separate database server.

**Q3. Why use a repository layer?**

To separate database-access logic from application business logic.

**Q4. What is the difference between embedded and client-server architecture?**

Embedded execution occurs inside the application process. Client-server architecture separates the database service from its clients and uses a communication protocol.

## Deployment

**Q5. Why use Docker?**

To package an application and its dependencies into a reproducible deployment environment.

**Q6. Why are persistent volumes important?**

They keep important data outside a disposable container's writable layer.

**Q7. What is serverless computing?**

A cloud execution model where the platform manages much of the underlying server infrastructure.

## Quack and DuckLake

**Q8. What is Quack?**

A remote communication protocol that allows DuckDB clients to connect to a DuckDB server.

**Q9. What is DuckLake?**

An open lakehouse table format that separates data storage from catalog metadata.

**Q10. Are Quack and DuckLake the same?**

No. Quack provides remote DuckDB communication; DuckLake provides catalog-managed analytical tables.

## Reliability

**Q11. What is WAL?**

Write-Ahead Logging, a mechanism used to record database changes for transactional durability and recovery.

**Q12. What is a checkpoint?**

A database operation that synchronizes accumulated changes into the main database storage.

**Q13. What is RPO?**

Recovery Point Objective: the acceptable amount of data loss measured in time.

**Q14. What is RTO?**

Recovery Time Objective: the acceptable time required to restore service.

## Security

**Q15. Why is executing arbitrary SQL dangerous?**

SQL can perform powerful operations such as file access, network access, extension loading, and resource-intensive computation.

**Q16. What is SQL injection?**

An attack where untrusted input changes the structure or meaning of a SQL statement.

**Q17. What is least privilege?**

Granting only the permissions necessary for a component to perform its task.

## Operations

**Q18. What is observability?**

The ability to understand internal system behavior through logs, metrics, and traces.

**Q19. What is a performance regression?**

A change that causes a previously acceptable operation to become slower or more resource-intensive.

**Q20. Why test database backups?**

Because the existence of a backup does not prove that it can be restored successfully.

---

# 29. Complete Technical Glossary

| Term | Explanation |
|---|---|
| Production | Environment where real application workloads operate |
| Architecture | Organization of system components |
| Embedded Database | Database engine running inside an application process |
| Process | Independently running program |
| Thread | Execution path within a process |
| Client | Program requesting a service |
| Server | Program providing a service |
| API | Interface through which software components communicate |
| REST | Architectural style commonly used for HTTP APIs |
| Repository | Component responsible for data access |
| Separation of Concerns | Dividing responsibilities into independent components |
| Container | Isolated application execution environment |
| Docker Image | Packaged template used to create containers |
| Docker Volume | Persistent storage managed outside a container's writable layer |
| Virtual Machine | Software-defined computer with its own guest operating system |
| Serverless | Cloud execution model with managed infrastructure |
| Quack | DuckDB remote client-server protocol |
| RPC | Remote Procedure Call |
| HTTP | Hypertext Transfer Protocol |
| TLS | Transport Layer Security |
| Reverse Proxy | Server forwarding incoming requests to another service |
| Port | Logical network communication endpoint |
| DuckLake | Open lakehouse table format |
| Catalog | Metadata system describing tables and datasets |
| Snapshot | Consistent table state at a point in time |
| Object Storage | Storage system based on objects and keys |
| Data Lifecycle | Stages data passes through |
| Raw Data | Original unprocessed input |
| Staging Data | Intermediate data used during processing |
| Curated Data | Validated and prepared data |
| Retention Policy | Rule defining how long data is kept |
| Schema Evolution | Controlled changes to data structure |
| Schema Contract | Explicit agreement about dataset structure and meaning |
| Backward Compatibility | Supporting older consumers |
| Forward Compatibility | Tolerating certain newer producer changes |
| Migration | Controlled database schema or data change |
| Migration Version | Identifier for an applied database change |
| Expand-and-Contract | Technique for safely transitioning schemas |
| Reliability | Ability to operate correctly over time |
| Failure Mode | A possible way a system can fail |
| Blast Radius | Extent of damage caused by a failure |
| WAL | Write-Ahead Log |
| Checkpoint | Synchronization of database changes into main storage |
| Crash Recovery | Restoring a consistent database after unexpected termination |
| Backup | Recoverable copy of data |
| Replica | Another copy that may be synchronized with a primary |
| Logical Backup | Backup using exported logical data |
| Physical Backup | Backup preserving underlying storage representation |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| Disaster Recovery | Process for restoring operations after a major failure |
| Runbook | Documented operational procedure |
| Recovery Drill | Test of a recovery procedure |
| Security Boundary | Separation between trusted and untrusted operations |
| Sandboxing | Restricting an operation's access to its environment |
| SQL Injection | Attack that manipulates SQL through untrusted input |
| Path Traversal | Attempt to access files outside an intended directory |
| Authentication | Verification of identity |
| Authorization | Permission to perform an action |
| Least Privilege | Granting only required permissions |
| Observability | Ability to understand internal system behavior |
| Logging | Recording application events |
| Metric | Numerical system measurement |
| Trace | Record of a request's path through components |
| Health Check | Test of application or dependency availability |
| Performance Regression | Degradation in performance |
| Workload Isolation | Separating workloads to reduce interference |
| CI | Continuous Integration |
| CD | Continuous Delivery or Continuous Deployment |
| Staging | Pre-production testing environment |
| Smoke Test | Quick verification of critical functionality |
| Infrastructure | Computing resources needed by an application |
| IaC | Infrastructure as Code |
| Configuration | Settings controlling application behavior |
| Data Governance | Policies and responsibilities for managing data |
| Data Lineage | Flow and transformations of data |
| Data Provenance | Origin and history of data |
| Data Quality | Fitness of data for its intended use |
| Auditability | Ability to inspect and reconstruct operations |
| Vertical Scaling | Increasing resources of one machine |
| Horizontal Scaling | Distributing work across multiple machines |
| Partitioning | Dividing data or workload into separate parts |
| CPU Contention | Multiple workloads competing for processor capacity |
| Memory Pressure | Demand for more memory than comfortably available |
| Swapping | Moving memory pages between RAM and storage |
| Resource Quota | Defined resource-consumption limit |
| Cost Engineering | Managing infrastructure and processing costs |

---

# 30. Module 03 Completion Checklist

Read this carefully.

You are ready to finish Module 03 when you can demonstrate these abilities.

## Production Architecture

- [ ] Explain embedded and client-server architecture.
- [ ] Design an application with separate API, service, and repository layers.
- [ ] Understand connection lifecycle management.
- [ ] Explain when read-only connections are appropriate.
- [ ] Understand how a frontend should access analytical data.

## Deployment

- [ ] Deploy a Python application using DuckDB.
- [ ] Build a Docker image.
- [ ] Configure persistent storage.
- [ ] Explain container versus VM deployment.
- [ ] Understand serverless storage limitations.
- [ ] Separate development, testing, staging, and production configuration.

## Shared Database Architecture

- [ ] Explain Quack.
- [ ] Explain RPC and HTTP communication.
- [ ] Understand TLS and reverse proxies.
- [ ] Explain Quack's current maturity limitations.
- [ ] Explain DuckLake architecture.
- [ ] Distinguish Quack from DuckLake.
- [ ] Understand the native-file concurrency boundary.

## Storage & Data Lifecycle

- [ ] Compare native DuckDB storage and Parquet.
- [ ] Explain object storage.
- [ ] Design raw, staging, and curated data layers.
- [ ] Define a retention policy.
- [ ] Explain schema evolution.
- [ ] Design a schema contract.

## Reliability

- [ ] Explain ACID.
- [ ] Explain WAL and checkpointing.
- [ ] Understand crash recovery.
- [ ] Design retry-safe operations.
- [ ] Implement migration tracking.
- [ ] Explain expand-and-contract migration.

## Backup & Recovery

- [ ] Distinguish logical and physical backups.
- [ ] Design a backup schedule.
- [ ] Verify a backup.
- [ ] Restore a database.
- [ ] Define RPO and RTO.
- [ ] Write a recovery runbook.
- [ ] Perform a recovery drill.

## Security

- [ ] Explain DuckDB's embedded security boundary.
- [ ] Prevent SQL injection.
- [ ] Validate filesystem access.
- [ ] Protect secrets.
- [ ] Understand authentication and authorization.
- [ ] Apply least privilege.
- [ ] Understand sandboxing.

## Observability & Operations

- [ ] Configure application logging.
- [ ] Understand DuckDB logging.
- [ ] Identify useful production metrics.
- [ ] Explain distributed tracing.
- [ ] Implement health checks.
- [ ] Diagnose slow queries.
- [ ] Understand workload isolation.
- [ ] Monitor memory and disk usage.

## Delivery & Industry Engineering

- [ ] Create a CI workflow.
- [ ] Test SQL and migrations.
- [ ] Build a containerized application.
- [ ] Understand infrastructure as code.
- [ ] Explain data lineage and provenance.
- [ ] Estimate infrastructure costs.
- [ ] Compare vertical and horizontal scaling.
- [ ] Design an end-to-end analytical platform.

---

# 🏁 Final Architecture: The Complete DuckDB Engineering Journey

We have now covered the three modules.

Let's connect the complete picture.

```text
                    DATA SOURCES
                         |
          ┌──────────────┼──────────────┐
          ▼              ▼              ▼
         CSV            JSON          PARQUET
          |              |              |
          └──────────────┼──────────────┘
                         |
                         ▼
                 DATA INGESTION
                         |
                         ▼
                VALIDATION & CLEANING
                         |
                         ▼
                 DATA TRANSFORMATION
                         |
                         ▼
                    DUCKDB
                         |
            ┌────────────┼────────────┐
            ▼            ▼            ▼
          JOINS        WINDOWS     AGGREGATION
            |            |            |
            └────────────┼────────────┘
                         |
                         ▼
                  ANALYTICAL DATA
                         |
           ┌─────────────┼─────────────┐
           ▼             ▼             ▼
        PYTHON         PARQUET        ARROW
           |             |             |
           └─────────────┼─────────────┘
                         |
                         ▼
                  APPLICATION API
                         |
                         ▼
                     FRONTEND
                         |
                         ▼
                      USERS

        PRODUCTION INFRASTRUCTURE AROUND IT

        ┌──────────────────────────────────┐
        │ Security                         │
        │ Logging & Monitoring             │
        │ Backup & Recovery                │
        │ CI/CD                            │
        │ Resource Management              │
        │ Data Governance                  │
        │ Cost Management                  │
        │ Deployment & Operations          │
        └──────────────────────────────────┘
```

---

# 🪷 A Final Engineering Lesson

There is a difference between knowing a technology and being able to take responsibility for a system built with it.

A beginner asks:

"How do I execute this SQL query?"

A developing engineer asks:

"How can I process this dataset efficiently?"

An experienced engineer asks:

"Is this result correct? Can I reproduce it? What happens if the job fails? Can another process access the data safely? How do I recover? What does it cost? How will I know when something goes wrong?"

That final set of questions is what production engineering teaches.

And one little reminder:

**Do not choose a complicated architecture just to look like a senior engineer.** 😂

If an embedded DuckDB application solves the problem reliably, use it.

If you need shared access, choose a supported architecture.

If your workload needs a distributed database, recognize that requirement instead of forcing DuckDB into a role it was not designed to fill.

The best engineer is not the person who uses the most technologies.

It is the person who understands the trade-offs and chooses the right tool.

🦚 **Module 03 complete — and with it, the DuckDB Foundations → Applied Engineering → Production Engineering learning path.** ❤️
