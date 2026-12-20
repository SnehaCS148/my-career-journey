# 🔌 Module 28 — PostgreSQL Application Integration and Database Access Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `28-postgresql-application-integration-and-database-access-engineering.md`

---

# 🎯 1. Mission Brief — Connect PostgreSQL to Real Applications

Imagine DHritii has a registration page. 📱

A student enters:

- Name.
- Email.
- Password.
- Department.

The student clicks **Register**.

What happens next? 🤔

Does the frontend directly open a PostgreSQL database connection?

Usually, no.

A typical web application uses a backend service between the frontend and the database. 🧠

### Visualise the complete journey

```text
             👤 STUDENT
                 |
                 v
          🌐 FRONTEND UI
                 |
                 v
          HTTP REQUEST
                 |
                 v
          ⚙️ BACKEND API
                 |
                 v
         DATABASE DRIVER
                 |
                 v
        CONNECTION POOL
                 |
                 v
          🐘 POSTGRESQL
                 |
                 v
          QUERY EXECUTION
                 |
                 v
          DATABASE RESULT
                 |
                 v
          BACKEND RESPONSE
                 |
                 v
            FRONTEND UI
                 |
                 v
          👤 STUDENT
```

This is the basic application-database communication architecture.

## 🎯 Our mission

By the end of this module, you should be able to:

- Understand application-database architecture.
- Understand database drivers.
- Understand database connections and sessions.
- Connect Python applications to PostgreSQL.
- Connect Java applications using JDBC.
- Connect Node.js applications.
- Understand Go and Rust database integration.
- Execute parameterised SQL queries.
- Prevent SQL injection.
- Manage transactions inside applications.
- Implement connection pooling.
- Understand connection pool sizing.
- Handle database errors.
- Implement safe retry strategies.
- Understand idempotency.
- Design repository and data-access layers.
- Test application-database integration.
- Build a practical DHritii backend service.

---

# 🧠 2. First Understand — What Is Application Integration?

Imagine a restaurant. 🍽️

A customer places an order with the waiter.

The waiter communicates with the kitchen.

The kitchen prepares the food.

The waiter brings the food to the customer.

The customer does not normally enter the kitchen and cook the food themselves. 😄

A software application often follows a similar arrangement.

| Restaurant | Software application |
|---|---|
| Customer | Frontend user |
| Waiter | Backend API |
| Kitchen communication system | Database driver |
| Kitchen | PostgreSQL |
| Food order | SQL query |
| Prepared food | Query result |

### Technical definition

**Application-database integration is the process of connecting an application to a database so that the application can execute queries, manage transactions and retrieve or modify persistent data.**

A database driver provides the communication interface between the application and PostgreSQL.

---

# 🏗️ 3. Understand the Application Architecture

Let's build a simple architecture.

Suppose DHritii has:

- React frontend.
- Python FastAPI backend.
- PostgreSQL database.

The architecture could look like this:

```text
┌─────────────────────────────┐
│        REACT FRONTEND       │
│                             │
│  Registration Form          │
│  Login Page                 │
│  Student Dashboard          │
└──────────────┬──────────────┘
               |
               | HTTPS / HTTP
               v
┌─────────────────────────────┐
│       FASTAPI BACKEND       │
│                             │
│  API Routes                 │
│  Authentication             │
│  Business Logic             │
│  Validation                 │
│  Database Access Layer      │
└──────────────┬──────────────┘
               |
               | PostgreSQL Protocol
               v
┌─────────────────────────────┐
│        POSTGRESQL           │
│                             │
│  Tables                     │
│  Indexes                    │
│  Transactions               │
│  Constraints                │
│  Data                       │
└─────────────────────────────┘
```

## 3.1 Frontend

The frontend is responsible for user interaction.

Examples:

- Displaying registration forms.
- Showing course lists.
- Collecting user input.
- Displaying API responses.

The frontend should not receive privileged database credentials.

## 3.2 Backend

The backend performs application logic.

Examples:

- Validating registration requests.
- Checking authentication.
- Enforcing business rules.
- Executing SQL.
- Managing transactions.
- Returning responses.

## 3.3 Database

PostgreSQL stores persistent application data.

Examples:

- User accounts.
- Course information.
- Enrolments.
- Learning events.
- Payment records.

### Golden rule

**The backend normally communicates with PostgreSQL; the browser normally communicates with the backend.**

This separation protects database credentials and centralises business logic.

---

# 🧩 4. What Is a Database Driver?

Imagine your application speaks Python.

PostgreSQL does not understand Python source code as a database communication protocol.

Your application needs a component that knows how to communicate with PostgreSQL.

That component is a database driver.

### Technical definition

A **database driver** is a software library that implements the communication and data-conversion mechanisms required for an application to interact with a database.

### Examples

| Language | Common PostgreSQL driver/library |
|---|---|
| Python | Psycopg |
| Java | PostgreSQL JDBC Driver |
| JavaScript / Node.js | node-postgres (`pg`) |
| Go | pgx |
| Rust | SQLx or tokio-postgres |
| PHP | PDO_PGSQL |
| C# | Npgsql |
| Ruby | pg |

### Visualisation

```text
       PYTHON APPLICATION
               |
               v
          PSYCOPG
               |
               v
      POSTGRESQL PROTOCOL
               |
               v
         POSTGRESQL
```

The driver handles details such as:

- Connection establishment.
- Authentication exchange.
- Query submission.
- Parameter transmission.
- Result retrieval.
- Type conversion.
- Error reporting.

### Important distinction

A driver is not the database itself.

It is the application's communication layer.

---

# 🔌 5. Understand a Database Connection

A database connection is a communication relationship between an application client and a PostgreSQL server.

A typical connection requires:

| Parameter | Meaning |
|---|---|
| Host | Database server address |
| Port | PostgreSQL listening port |
| Database | Target database name |
| Username | Database role |
| Password | Authentication credential |
| SSL settings | Transport-security configuration |

Example connection information:

```text
Host: localhost
Port: 5432
Database: dhritii_data_lab
Username: app_user
Password: stored securely
```

### What happens when a connection opens?

```text
APPLICATION
     |
     v
DRIVER INITIALISED
     |
     v
NETWORK CONNECTION
     |
     v
POSTGRESQL SERVER
     |
     v
AUTHENTICATION
     |
     v
DATABASE SESSION
     |
     v
QUERY EXECUTION
```

PostgreSQL generally creates a backend process for a client session.

This is an important architectural detail when designing connection pools.

## 5.1 Connection vs Session

These terms are related but not identical.

A connection is the communication channel.

A session is the server-side database interaction context associated with that connection.

A session can hold:

- Session settings.
- Temporary tables.
- Prepared statements.
- Transaction state.
- Session-level advisory locks.

### Important lesson

A database connection is not just a socket.

It can carry state that survives across multiple queries.

This becomes very important when connections are reused.

---

# ⚙️ 6. Install and Prepare Your Application Environment

We will use Python as our first implementation language.

The same concepts will later be applied to other languages.

## 6.1 Create a project

```text
dhritii-db-service/
│
├── app/
│   ├── __init__.py
│   ├── main.py
│   ├── database.py
│   ├── repositories/
│   │   └── student_repository.py
│   └── services/
│       └── student_service.py
│
├── tests/
│   └── test_students.py
│
├── .env
├── .gitignore
└── requirements.txt
```

## 6.2 Create a virtual environment

Windows PowerShell:

```powershell
py -m venv .venv
```

Activate:

```powershell
.venv\Scripts\Activate.ps1
```

Linux:

```bash
python -m venv .venv
source .venv/bin/activate
```

## 6.3 Install dependencies

```bash
pip install "psycopg[binary]" python-dotenv fastapi uvicorn
```

For this learning environment, Psycopg 3 with its binary package is convenient.

For production, choose and pin a supported installation method appropriate to your deployment environment.

---

# 🔐 7. Database Credentials — Never Hardcode Secrets

Imagine you write:

```python
password = "my_database_password"
```

And upload the project to GitHub.

Now your database password may be exposed.

That is a security problem. 😵

Instead, use environment variables or a secret-management system.

## 7.1 Create a .env file

```env
DATABASE_HOST=localhost
DATABASE_PORT=5432
DATABASE_NAME=dhritii_data_lab
DATABASE_USER=app_user
DATABASE_PASSWORD=replace_with_local_secret
```

## 7.2 Add .env to .gitignore

```gitignore
.env
.venv/
__pycache__/
*.pyc
```

### Important security lesson

Adding `.env` to `.gitignore` does not remove a secret that was already committed.

If a secret is exposed:

1. Rotate the credential.
2. Remove it from future source history where appropriate.
3. Check logs and repository exposure.
4. Investigate possible unauthorised access.

For production, use the hosting platform's secret-management facilities or a dedicated secret manager.

---

# 🐍 8. Python + PostgreSQL Using Psycopg

Now let's connect a Python application to PostgreSQL.

## 8.1 Create a database role

Run this as an appropriately privileged database administrator:

```sql
CREATE ROLE app_user
LOGIN
PASSWORD 'replace_with_a_secure_password';
```

Grant database connection access:

```sql
GRANT CONNECT
ON DATABASE dhritii_data_lab
TO app_user;
```

Connect to the target database and grant schema access:

```sql
GRANT USAGE
ON SCHEMA public
TO app_user;
```

For the learning project, grant required table privileges explicitly.

```sql
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO app_user;
```

For future tables created by the relevant object-owning role:

```sql
ALTER DEFAULT PRIVILEGES
IN SCHEMA public
GRANT SELECT, INSERT, UPDATE, DELETE
ON TABLES
TO app_user;
```

For identity sequences or other sequences that the application needs:

```sql
GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO app_user;
```

Default sequence privileges can also be configured for future sequences.

### Important caveat

`ALTER DEFAULT PRIVILEGES` applies to future objects created by the specified owner role.

If your migrations run as a different role, configure default privileges for that role.

---

# 🔌 9. First Python Database Connection

Create `app/database.py`.

```python
import os

import psycopg
from dotenv import load_dotenv

load_dotenv()

def get_connection():
    return psycopg.connect(
        host=os.environ["DATABASE_HOST"],
        port=os.environ["DATABASE_PORT"],
        dbname=os.environ["DATABASE_NAME"],
        user=os.environ["DATABASE_USER"],
        password=os.environ["DATABASE_PASSWORD"],
    )
```

Now create a simple test.

```python
from app.database import get_connection

with get_connection() as connection:
    with connection.cursor() as cursor:
        cursor.execute("SELECT version()")
        result = cursor.fetchone()

        print(result[0])
```

### What happens?

1. Python loads database configuration.
2. Psycopg creates a connection.
3. PostgreSQL authenticates the role.
4. Python executes SQL.
5. PostgreSQL returns the result.
6. The connection context manages transaction completion and closure.

### Important Psycopg detail

The connection context manager commits a successful transaction and rolls it back when an exception escapes the block.

It also closes the connection when the context exits.

This is convenient for short-lived examples.

For high-throughput applications, connection pooling is usually more appropriate.

---

# 📦 10. Understand Cursor and Connection

Two important Psycopg concepts are:

- Connection.
- Cursor.

### Connection

Represents the database session.

### Cursor

Provides an interface for executing SQL and retrieving query results.

Visualise:

```text
        PYTHON APPLICATION
                |
                v
          CONNECTION
                |
       ┌────────┼────────┐
       |        |        |
       v        v        v
    CURSOR 1 CURSOR 2 CURSOR 3
       |        |        |
       v        v        v
      SQL      SQL      SQL
```

A connection can create multiple cursors.

Cursors on the same connection share the underlying database session and transaction context.

## 10.1 Execute a query

```python
with get_connection() as connection:
    with connection.cursor() as cursor:
        cursor.execute(
            "SELECT current_database()"
        )

        print(cursor.fetchone())
```

## 10.2 Fetch one row

```python
cursor.fetchone()
```

## 10.3 Fetch multiple rows

```python
cursor.fetchmany(10)
```

## 10.4 Fetch all rows

```python
cursor.fetchall()
```

### Important performance lesson

Avoid loading millions of records into application memory with `fetchall()`.

For large datasets, consider:

- Pagination.
- Bounded batch fetching.
- Server-side cursors where appropriate.
- Streaming.
- Query-side aggregation.

---

# 🛡️ 11. SQL Injection — One of the Most Important Security Lessons

Imagine a login application constructs SQL like this:

```python
username = input("Username: ")

query = (
    "SELECT * FROM users "
    f"WHERE username = '{username}'"
)
```

This is dangerous.

Why?

Because user input becomes part of the SQL command itself.

An attacker may supply crafted SQL syntax rather than an ordinary username.

This vulnerability is called **SQL Injection**.

## 11.1 Unsafe query

```python
query = (
    "SELECT * FROM users "
    f"WHERE username = '{username}'"
)
```

Never use this pattern for untrusted values.

## 11.2 Safe parameterised query

```python
cursor.execute(
    "SELECT * FROM users WHERE username = %s",
    (username,)
)
```

Psycopg sends the query and parameter values through its parameter-binding mechanism.

The input is treated as data rather than executable SQL syntax.

### Visual comparison

```text
UNSAFE
USER INPUT
    |
    v
STRING CONCATENATION
    |
    v
SQL COMMAND
    |
    v
INJECTION RISK


SAFE
SQL TEMPLATE
    +
PARAMETER VALUE
    |
    v
DRIVER PARAMETER BINDING
    |
    v
POSTGRESQL
    |
    v
VALUE TREATED AS DATA
```

### Important rule

**Never build SQL queries by concatenating untrusted values into SQL strings.**

---

# 🧩 12. Parameterised Queries for Different Operations

Let's practise.

## 12.1 INSERT

```python
cursor.execute(
    """
    INSERT INTO students (
        student_name,
        department
    )
    VALUES (%s, %s)
    RETURNING student_id
    """,
    ("Aman", "CSE")
)

student_id = cursor.fetchone()[0]
```

## 12.2 SELECT

```python
cursor.execute(
    """
    SELECT *
    FROM students
    WHERE student_id = %s
    """,
    (101,)
)

student = cursor.fetchone()
```

## 12.3 UPDATE

```python
cursor.execute(
    """
    UPDATE students
    SET department = %s
    WHERE student_id = %s
    """,
    ("IT", 101)
)
```

## 12.4 DELETE

```python
cursor.execute(
    """
    DELETE FROM students
    WHERE student_id = %s
    """,
    (101,)
)
```

### Important distinction: values vs identifiers

Parameters are for data values.

They are not general-purpose placeholders for SQL identifiers.

For example, this is not valid identifier substitution:

```python
cursor.execute(
    "SELECT * FROM %s",
    ("students",)
)
```

For dynamic identifiers, use safe identifier composition.

Psycopg provides SQL composition tools.

Example:

```python
from psycopg import sql

table_name = "students"

query = sql.SQL(
    "SELECT * FROM {}"
).format(
    sql.Identifier(table_name)
)

cursor.execute(query)
```

Only use identifiers that your application has deliberately validated or selected from an allowed set.

---

# 🔄 13. Transaction Management Inside Applications

Now imagine a student enrols in a course.

The application needs to:

1. Insert an enrolment record.
2. Decrease available seats.
3. Record an audit event.

Should these operations succeed independently?

Not necessarily.

Suppose the enrolment is inserted but the seat update fails.

The database would contain inconsistent business state.

We need a transaction.

## 13.1 Transaction example

```python
with get_connection() as connection:
    with connection.cursor() as cursor:

        cursor.execute(
            """
            INSERT INTO enrolments (
                student_id,
                course_id
            )
            VALUES (%s, %s)
            """,
            (101, 201)
        )

        cursor.execute(
            """
            UPDATE courses
            SET available_seats = available_seats - 1
            WHERE course_id = %s
              AND available_seats > 0
            """,
            (201,)
        )

        if cursor.rowcount != 1:
            raise RuntimeError(
                "Course unavailable"
            )
```

If an exception escapes the connection context, the transaction is rolled back.

If the block completes successfully, it is committed.

### Visualisation

```text
          BEGIN TRANSACTION
                  |
                  v
          INSERT ENROLMENT
                  |
                  v
           UPDATE COURSE
                  |
                  v
          CHECK ROW COUNT
                  |
          ┌───────┴────────┐
          |                |
          v                v
        SUCCESS           FAILURE
          |                |
          v                v
        COMMIT           ROLLBACK
          |                |
          v                v
      SAVE DATA       UNDO CHANGES
```

### Important improvement

For production enrolment systems, a robust design should also:

- Use a foreign key from enrolment to course.
- Enforce unique student-course enrolment.
- Protect seat allocation against concurrent requests.
- Check affected row counts.
- Handle retryable transaction failures.

A transaction alone does not automatically solve every concurrency problem.

---

# ⚡ 14. Prevent Overbooking with Atomic SQL

Suppose a course has only one available seat.

Two students try to enrol simultaneously.

A weak application might do this:

```text
READ AVAILABLE SEATS
       |
       v
CHECK SEATS > 0
       |
       v
DECREASE SEATS
```

Two requests could read the same available seat before either updates it.

This creates a race condition.

A safer approach is to perform the check and update in one SQL statement.

```python
cursor.execute(
    """
    UPDATE courses
    SET available_seats = available_seats - 1
    WHERE course_id = %s
      AND available_seats > 0
    RETURNING available_seats
    """,
    (201,)
)

result = cursor.fetchone()

if result is None:
    raise RuntimeError(
        "No seats available"
    )
```

PostgreSQL handles concurrent updates using its transaction and locking mechanisms.

Only a request that successfully updates the row receives a returned result.

### Important lesson

Prefer atomic database operations over application-side read-modify-write sequences when protecting shared state.

---

# 🧱 15. What Is Connection Pooling?

Now imagine DHritii has 10,000 users.

Every user sends requests to the backend.

Should the backend create a new PostgreSQL connection for every individual request?

That would be inefficient.

Opening a connection involves:

- Network setup.
- Authentication.
- Session initialisation.
- Resource allocation.
- Connection cleanup.

Repeatedly doing this can create unnecessary overhead.

The solution is **connection pooling**.

### Technical definition

A connection pool is a managed collection of reusable database connections that applications borrow and return instead of repeatedly creating new connections.

### Visualise a swimming pool

Imagine a swimming pool containing 20 reusable boats. 🚤

Customers borrow an available boat.

When finished, they return it.

The next customer can reuse it.

Connection pooling works similarly.

```text
             APPLICATION REQUESTS
              |   |   |   |   |
              v   v   v   v   v
          ┌──────────────────────┐
          │   CONNECTION POOL    │
          │                      │
          │   [Conn 1]           │
          │   [Conn 2]           │
          │   [Conn 3]           │
          │   [Conn 4]           │
          │   [Conn 5]           │
          └──────────┬───────────┘
                     |
                     v
                POSTGRESQL
```

### Benefits

- Reuses existing connections.
- Reduces connection-establishment overhead.
- Controls the number of database sessions.
- Helps manage concurrent application requests.
- Provides connection acquisition timeouts.

---

# ⚙️ 16. Implement Connection Pooling with Psycopg

Psycopg 3 provides connection-pooling support through its pool package.

Install:

```bash
pip install "psycopg[pool]"
```

Create a pool:

```python
from psycopg_pool import ConnectionPool

pool = ConnectionPool(
    conninfo=(
        "host=localhost "
        "port=5432 "
        "dbname=dhritii_data_lab "
        "user=app_user "
        "password=replace_with_local_secret"
    ),
    min_size=2,
    max_size=10,
    timeout=10
)
```

Use the pool:

```python
with pool.connection() as connection:
    with connection.cursor() as cursor:
        cursor.execute(
            "SELECT current_database()"
        )

        print(cursor.fetchone())
```

Close the pool during application shutdown:

```python
pool.close()
```

### Understand the parameters

| Parameter | Meaning |
|---|---|
| `min_size` | Minimum number of connections maintained |
| `max_size` | Maximum pool connections |
| `timeout` | Maximum waiting time for a connection |

The precise options available depend on the installed Psycopg pool version.

### Production recommendation

Do not create a new pool inside every HTTP request.

Create the pool as part of the application's lifecycle and reuse it.

---

# 🧠 17. How Big Should a Connection Pool Be?

This is a very important engineering question.

Suppose:

- 4 application instances.
- Each instance has a pool maximum of 20 connections.

The theoretical maximum application connections is:

```text
4 × 20 = 80 connections
```

If PostgreSQL has a connection budget of 100, you must still reserve capacity for:

- Administrators.
- Background workers.
- Monitoring.
- Migrations.
- Other services.
- Operational access.

### Formula

```text
TOTAL APPLICATION CONNECTIONS
=
APPLICATION INSTANCES
×
POOL MAXIMUM PER INSTANCE
```

### Example

| Application instances | Pool maximum | Potential connections |
|---:|---:|---:|
| 1 | 10 | 10 |
| 2 | 10 | 20 |
| 4 | 15 | 60 |
| 8 | 20 | 160 |

### Important lesson

A bigger pool is not automatically faster.

Too many connections can increase:

- Memory usage.
- Process overhead.
- Scheduling overhead.
- Lock contention.
- Competition for CPU and I/O.

Pool size should be measured against workload, database capacity and application concurrency.

---

# 🔄 18. Application Pooling vs PgBouncer

You may encounter two kinds of connection pooling.

## Application-level pool

A library inside your application manages connections.

Examples:

- Psycopg pool.
- HikariCP.
- node-postgres Pool.
- pgxpool.

## External pooler

A separate service sits between applications and PostgreSQL.

One well-known example is PgBouncer.

### Architecture

```text
      APPLICATION 1
            |
      APPLICATION 2
            |
      APPLICATION 3
            |
            v
      ┌──────────────┐
      │  PGBOUNCER   │
      │              │
      │ CONNECTION   │
      │    POOL      │
      └──────┬───────┘
             |
             v
        POSTGRESQL
```

### PgBouncer pooling modes

| Mode | Behaviour |
|---|---|
| Session pooling | Server connection assigned for the client session |
| Transaction pooling | Server connection assigned for a transaction |
| Statement pooling | Server connection assigned for one statement, with restrictions |

### Important warning

Transaction pooling can change the assumptions applications make about session state.

Features such as session-level settings, temporary tables, session advisory locks and prepared-statement behaviour need careful compatibility testing.

Do not assume every application can switch from session pooling to transaction pooling without changes.

---

# ☕ 19. Java + PostgreSQL Using JDBC

Now let's connect Java.

JDBC stands for **Java Database Connectivity**.

It is a standard Java API for interacting with relational databases.

PostgreSQL provides a JDBC driver.

## 19.1 Add the driver dependency

For Maven:

```xml
<dependency>
    <groupId>org.postgresql</groupId>
    <artifactId>postgresql</artifactId>
    <version>REPLACE_WITH_COMPATIBLE_VERSION</version>
</dependency>
```

Use a current compatible driver version and pin it through your dependency-management process.

## 19.2 Establish a connection

```java
import java.sql.Connection;
import java.sql.DriverManager;

public class DatabaseDemo {

    public static void main(String[] args)
            throws Exception {

        String url =
            "jdbc:postgresql://localhost:5432/dhritii_data_lab";

        String username = System.getenv("DATABASE_USER");
        String password = System.getenv("DATABASE_PASSWORD");

        try (
            Connection connection =
                DriverManager.getConnection(
                    url,
                    username,
                    password
                )
        ) {
            System.out.println(
                connection.getCatalog()
            );
        }
    }
}
```

## 19.3 Execute a parameterised query

Use `PreparedStatement`.

```java
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

String query = """
    SELECT student_id, student_name
    FROM students
    WHERE department = ?
    """;

try (
    PreparedStatement statement =
        connection.prepareStatement(query)
) {

    statement.setString(1, "CSE");

    try (
        ResultSet resultSet =
            statement.executeQuery()
    ) {

        while (resultSet.next()) {

            System.out.println(
                resultSet.getString("student_name")
            );
        }
    }
}
```

### Understand the JDBC components

| Component | Purpose |
|---|---|
| `DriverManager` | Obtains a database connection |
| `Connection` | Represents a database session |
| `PreparedStatement` | Executes parameterised SQL |
| `ResultSet` | Represents query results |

### Important lesson

For production Java applications, use a connection pool such as HikariCP rather than repeatedly opening physical connections.

---

# 🟨 20. Node.js + PostgreSQL Using node-postgres

Imagine DHritii uses a TypeScript backend.

The `pg` package, commonly called node-postgres, is a popular PostgreSQL client.

Install:

```bash
pnpm add pg
```

For TypeScript projects, add the appropriate type definitions if required by your setup:

```bash
pnpm add -D @types/pg
```

## 20.1 Create a connection pool

```javascript
import pg from "pg";

const { Pool } = pg;

const pool = new Pool({
    host: process.env.DATABASE_HOST,
    port: Number(process.env.DATABASE_PORT),
    database: process.env.DATABASE_NAME,
    user: process.env.DATABASE_USER,
    password: process.env.DATABASE_PASSWORD,
    max: 10
});
```

## 20.2 Execute a query

```javascript
const result = await pool.query(
    `
    SELECT student_id, student_name
    FROM students
    WHERE department = $1
    `,
    ["CSE"]
);

console.log(result.rows);
```

Notice the placeholder:

```text
$1
```

PostgreSQL's node-postgres driver uses positional parameter placeholders.

## 20.3 Insert a student

```javascript
const result = await pool.query(
    `
    INSERT INTO students (
        student_name,
        department
    )
    VALUES ($1, $2)
    RETURNING student_id
    `,
    ["Aman", "CSE"]
);

console.log(result.rows[0].student_id);
```

## 20.4 Close the pool

```javascript
await pool.end();
```

### Important distinction

Psycopg uses `%s` placeholders.

Node-postgres uses `$1`, `$2`, and so on.

JDBC `PreparedStatement` uses `?`.

The placeholder syntax depends on the driver.

---

# 🦀 21. Go + PostgreSQL Using pgx

Go is popular for backend services, networking systems and infrastructure software.

The `pgx` library provides PostgreSQL-specific functionality.

Install:

```bash
go get github.com/jackc/pgx/v5
```

## 21.1 Connect to PostgreSQL

```go
package main

import (
    "context"
    "fmt"
    "os"

    "github.com/jackc/pgx/v5"
)

func main() {

    conn, err := pgx.Connect(
        context.Background(),
        os.Getenv("DATABASE_URL"),
    )

    if err != nil {
        panic(err)
    }

    defer conn.Close(context.Background())

    var databaseName string

    err = conn.QueryRow(
        context.Background(),
        "SELECT current_database()",
    ).Scan(&databaseName)

    if err != nil {
        panic(err)
    }

    fmt.Println(databaseName)
}
```

## 21.2 Use parameterised SQL

```go
var studentName string

err := conn.QueryRow(
    context.Background(),
    `
    SELECT student_name
    FROM students
    WHERE student_id = $1
    `,
    101,
).Scan(&studentName)
```

### Important lesson

Go applications commonly use `pgxpool` for pooled connections.

A single connection is appropriate for simple demonstrations, not necessarily for a concurrent production service.

---

# 🦀 22. Rust + PostgreSQL Using SQLx

Rust provides strong type-safety features and is useful for systems and backend engineering.

SQLx is an asynchronous SQL toolkit that supports PostgreSQL.

A minimal dependency declaration may look like:

```toml
[dependencies]
sqlx = {
    version = "0.8",
    features = [
        "runtime-tokio",
        "postgres"
    ]
}
tokio = {
    version = "1",
    features = ["full"]
}
```

Use versions compatible with the current project and dependency ecosystem.

## 22.1 Create a connection pool

```rust
use sqlx::postgres::PgPoolOptions;

#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {

    let pool = PgPoolOptions::new()
        .max_connections(10)
        .connect(
            &std::env::var("DATABASE_URL")
                .expect("DATABASE_URL must be set")
        )
        .await?;

    let database_name: String =
        sqlx::query_scalar(
            "SELECT current_database()"
        )
        .fetch_one(&pool)
        .await?;

    println!("{}", database_name);

    Ok(())
}
```

## 22.2 Execute a parameterised query

```rust
let student_name: String =
    sqlx::query_scalar(
        """
        SELECT student_name
        FROM students
        WHERE student_id = $1
        """
    )
    .bind(101_i64)
    .fetch_one(&pool)
    .await?;
```

### Important lesson

The database concepts remain the same across programming languages.

Only the driver API and application-language syntax change.

---

# 🧠 23. Compare Database Access Across Languages

| Concept | Python | Java | Node.js | Go | Rust |
|---|---|---|---|---|---|
| Driver | Psycopg | JDBC driver | node-postgres | pgx | SQLx |
| Connection | `connect()` | `getConnection()` | `Pool` / client | `Connect()` | `PgPool` |
| Parameter syntax | `%s` | `?` | `$1` | `$1` | `$1` |
| Result retrieval | Cursor | ResultSet | `rows` | Scan | Fetch methods |
| Pooling | Psycopg pool | HikariCP | `Pool` | pgxpool | PgPool |

### The big lesson

The PostgreSQL protocol and database principles remain consistent.

Your programming language determines how you interact with them.

---

# 🧱 24. Database Access Layer — Keep SQL Organised

Imagine every API route contains SQL queries.

After several months, the project might contain hundreds of SQL statements scattered throughout the application.

This creates maintenance problems.

A better approach is to separate database access from business logic.

One common pattern is the **Repository Pattern**.

### Technical definition

A repository provides an abstraction for accessing and manipulating application data.

It keeps persistence-related operations separate from other business logic.

### Visualisation

```text
          API ROUTE
              |
              v
         SERVICE LAYER
              |
              v
       REPOSITORY LAYER
              |
              v
       DATABASE DRIVER
              |
              v
          POSTGRESQL
```

## 24.1 Student repository

Create:

`app/repositories/student_repository.py`

```python
def get_student_by_id(connection, student_id):

    with connection.cursor() as cursor:

        cursor.execute(
            """
            SELECT
                student_id,
                student_name,
                department
            FROM students
            WHERE student_id = %s
            """,
            (student_id,)
        )

        return cursor.fetchone()
```

## 24.2 Student service

Create:

`app/services/student_service.py`

```python
from app.repositories.student_repository import (
    get_student_by_id
)

def fetch_student(connection, student_id):

    if student_id <= 0:
        raise ValueError(
            "Invalid student ID"
        )

    return get_student_by_id(
        connection,
        student_id
    )
```

### Why separate them?

The repository knows how to retrieve data.

The service knows the business rules.

The API route knows how to handle HTTP requests.

This separation makes testing and maintenance easier.

---

# ⚙️ 25. Build a FastAPI Database Service

Let's combine our learning.

Create:

`app/main.py`

```python
from fastapi import FastAPI, HTTPException
from psycopg_pool import ConnectionPool

app = FastAPI()

pool = ConnectionPool(
    conninfo=(
        "host=localhost "
        "port=5432 "
        "dbname=dhritii_data_lab "
        "user=app_user "
        "password=replace_with_local_secret"
    ),
    min_size=2,
    max_size=10
)

@app.get("/health/database")
def database_health():

    try:

        with pool.connection() as connection:

            with connection.cursor() as cursor:

                cursor.execute(
                    "SELECT 1"
                )

                result = cursor.fetchone()

        return {
            "database": "connected",
            "result": result[0]
        }

    except Exception:
        raise HTTPException(
            status_code=503,
            detail="Database unavailable"
        )

@app.on_event("shutdown")
def shutdown():

    pool.close()
```

Run:

```bash
uvicorn app.main:app --reload
```

The endpoint:

```text
/health/database
```

checks whether the application can successfully communicate with PostgreSQL.

### Production note

This example is a learning implementation.

For a production service:

- Use application lifespan management.
- Read credentials from secure configuration.
- Configure connection and statement timeouts.
- Log errors without exposing secrets.
- Separate readiness from liveness.
- Avoid returning raw database errors.
- Monitor pool exhaustion.
- Configure TLS where required.

---

# 🛡️ 26. Database Error Handling

Database operations can fail.

Examples:

- Connection refused.
- Authentication failure.
- Unique constraint violation.
- Foreign-key violation.
- Deadlock.
- Serialization failure.
- Query timeout.
- Disk or storage failure.

A professional application must distinguish these failures.

### Common SQLSTATE codes

| SQLSTATE | Meaning |
|---|---|
| `23505` | Unique violation |
| `23503` | Foreign-key violation |
| `23502` | Not-null violation |
| `23514` | Check violation |
| `40001` | Serialization failure |
| `40P01` | Deadlock detected |
| `08006` | Connection failure |

The exact error class and available fields depend on the driver.

## 26.1 Handle a unique violation in Python

```python
import psycopg
from psycopg.errors import UniqueViolation

try:

    with get_connection() as connection:

        with connection.cursor() as cursor:

            cursor.execute(
                """
                INSERT INTO students (
                    student_name,
                    department
                )
                VALUES (%s, %s)
                """,
                ("Aman", "CSE")
            )

except UniqueViolation:

    print(
        "Student record already exists"
    )
```

### Important principle

Do not expose raw SQL errors or internal database details to ordinary users.

Return a suitable application-level error.

---

# 🔄 27. Retry Strategies — When Should an Application Retry?

Imagine two transactions update the same database records.

A deadlock occurs.

PostgreSQL aborts one transaction.

Should the application try again?

Sometimes, yes.

But retries must be carefully designed.

### Common retryable situations

- Serialization failure (`40001`).
- Deadlock (`40P01`), depending on the operation.
- Temporary connection failures where the outcome is known or can be safely reconciled.

### Non-retryable examples

- Invalid input.
- Permission denied.
- Missing required data.
- Unique constraint violation caused by a genuine duplicate request.

### Important rule

Retry the complete transaction, not just the final failed statement.

A transaction may have read information that is no longer valid.

### Retry visualisation

```text
       START TRANSACTION
               |
               v
         EXECUTE WORK
               |
               v
          COMMIT?
               |
       ┌───────┴────────┐
       |                |
       v                v
    SUCCESS           FAILURE
       |                |
       v                v
     RETURN       CLASSIFY ERROR
                        |
                ┌───────┴────────┐
                |                |
                v                v
             RETRYABLE        PERMANENT
                |                |
                v                v
          RETRY FULL TX      RETURN ERROR
```

Use:

- A bounded retry count.
- Exponential backoff.
- Random jitter.
- Clear logging.
- An overall request deadline.

Never retry indefinitely.

---

# 🔑 28. Idempotency — The Secret of Reliable APIs

Imagine a student clicks "Pay" once.

The browser sends a payment request.

The network becomes slow.

The student clicks again.

Now the backend receives two requests.

Should the system create two payments?

Absolutely not. 😵

This is where **idempotency** becomes important.

### Technical definition

An operation is idempotent if repeating the same operation under the defined conditions produces the same intended final effect as performing it once.

### Example

Suppose a client sends:

```text
Idempotency-Key: payment-abc-123
```

The backend stores this key with the operation result.

If the same request arrives again, the backend can return the previous result instead of creating another payment.

### Database implementation idea

```sql
CREATE TABLE idempotency_records (
    idempotency_key TEXT PRIMARY KEY,
    request_hash TEXT NOT NULL,
    response_payload JSONB,
    status TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

The unique key prevents duplicate records for the same idempotency identifier.

### Important design requirements

- Validate the idempotency key.
- Associate it with the correct user or operation scope.
- Store a request fingerprint.
- Detect reuse of the same key with a different request.
- Store the operation outcome.
- Handle concurrent duplicate requests.
- Define expiration and retention policies.

### Important distinction

Idempotency is not the same as retrying.

Retrying means attempting an operation again.

Idempotency makes repeated attempts safe under the designed rules.

---

# 🧠 29. Application Transactions and External Services

Imagine a user purchases a course.

The application needs to:

1. Create an order.
2. Contact a payment provider.
3. Update payment status.
4. Enrol the student.

Can PostgreSQL wrap all these operations in one ordinary transaction?

No.

An ordinary PostgreSQL transaction cannot automatically roll back an external payment provider's action.

This is a distributed-systems problem.

### One useful pattern: Transactional Outbox

The application stores the business change and an event record in the same PostgreSQL transaction.

A separate worker reads the outbox and publishes the event.

### Architecture

```text
           APPLICATION
                |
                v
        POSTGRESQL TRANSACTION
                |
          ┌─────┴──────┐
          |            |
          v            v
      ORDER ROW     OUTBOX ROW
          |            |
          └─────┬──────┘
                |
                v
              COMMIT
                |
                v
          OUTBOX WORKER
                |
                v
        EXTERNAL MESSAGE SYSTEM
                |
                v
         PAYMENT / OTHER SERVICE
```

### Why is this useful?

The order and the event record are committed atomically in PostgreSQL.

If the transaction rolls back, both disappear.

If it commits, the event remains available for processing.

### Important caveat

The outbox worker may publish an event more than once.

Consumers should therefore use idempotent processing.

This pattern improves reliability but does not create one global ACID transaction across independent services.

---

# 🧪 30. Application-Database Testing

A database-backed application needs more than unit tests.

We should test actual database interactions.

### Types of testing

| Test type | Purpose |
|---|---|
| Unit test | Test isolated application logic |
| Integration test | Test application with PostgreSQL |
| Repository test | Test database-access methods |
| Migration test | Verify schema changes |
| Concurrency test | Test simultaneous operations |
| Failure test | Verify recovery and error handling |
| Performance test | Measure query and application behaviour |

## 30.1 Basic integration test example

```python
def test_database_connection():

    with get_connection() as connection:

        with connection.cursor() as cursor:

            cursor.execute(
                "SELECT 1"
            )

            result = cursor.fetchone()

    assert result == (1,)
```

## 30.2 Test an insert and rollback

```python
def test_student_insert_rollback():

    with get_connection() as connection:

        with connection.cursor() as cursor:

            cursor.execute(
                """
                INSERT INTO students (
                    student_name,
                    department
                )
                VALUES (%s, %s)
                RETURNING student_id
                """,
                ("Test Student", "CSE")
            )

            student_id = cursor.fetchone()[0]

            assert student_id is not None

            connection.rollback()
```

### Important caveat

After calling `rollback()`, the test connection is back outside the transaction.

Use a dedicated test database and clean test data to avoid interfering with development or production records.

### Professional recommendation

Run integration tests against a real PostgreSQL instance.

Mocking a database driver alone cannot prove that SQL syntax, constraints, transactions and PostgreSQL-specific behaviour work correctly.

---

# ⚡ 31. Application Performance Engineering

A fast database query does not automatically mean a fast API.

Consider this request:

```text
USER REQUEST
    |
    v
BACKEND VALIDATION
    |
    v
WAIT FOR CONNECTION
    |
    v
DATABASE QUERY
    |
    v
RESULT CONVERSION
    |
    v
SERIALISATION
    |
    v
HTTP RESPONSE
```

The total response time includes multiple stages.

### Important metrics

| Metric | Meaning |
|---|---|
| Connection acquisition time | Time waiting for a pooled connection |
| Connection establishment time | Time required to open a new connection |
| Query execution time | Time spent executing SQL |
| Transaction duration | Time from transaction start to completion |
| Result processing time | Time to convert database rows |
| API response time | Total request-processing time |

### Common performance problems

- Opening connections for every request.
- Excessively large connection pools.
- Slow SQL queries.
- Missing indexes.
- Fetching too many rows.
- N+1 query patterns.
- Long-running transactions.
- Excessive network round trips.
- Unnecessary ORM queries.
- Large result serialisation.

### What is the N+1 query problem?

Imagine fetching 100 courses.

The application first runs one query to fetch the courses.

Then it runs another query for each course to fetch its lessons.

Total:

```text
1 query + 100 queries = 101 queries
```

This can become expensive.

A better design may use:

- JOINs.
- Batch queries.
- Preloading.
- Appropriate aggregation.

But do not blindly join every relation either; remember the join fan-out issues from Module 11.

---

# 🔐 32. Production Database Security

A production application should follow least privilege.

### Avoid this

```sql
GRANT ALL PRIVILEGES
ON DATABASE dhritii_data_lab
TO app_user;
```

Do not grant superuser access to normal application accounts.

### Better principles

- Use dedicated application roles.
- Separate migration privileges from runtime privileges.
- Grant only required table and sequence permissions.
- Protect connection credentials.
- Use TLS where appropriate.
- Restrict network access.
- Rotate credentials.
- Monitor authentication failures.
- Avoid exposing database ports publicly without a strong reason.
- Use parameterised SQL.
- Review database logs for sensitive information.

### Role separation example

```text
       DATABASE ADMIN
              |
              v
       MIGRATION ROLE
              |
              v
       SCHEMA CHANGES


       APPLICATION ROLE
              |
              v
       NORMAL CRUD ACCESS
```

A runtime application role should not normally have permission to alter the production schema.

---

# 🏭 33. Industry Case Study — DHritii Backend Architecture

Imagine DHritii contains these backend services:

- Authentication service.
- Learning service.
- Course service.
- Search service.
- Event-processing service.
- Notification service.

Each service may need database access.

A possible architecture:

```text
                  DHritii PLATFORM
                         |
          ┌──────────────┼──────────────┐
          |              |              |
          v              v              v
      AUTH SERVICE   COURSE SERVICE  LEARNING SERVICE
          |              |              |
          v              v              v
       DB POOL         DB POOL         DB POOL
          |              |              |
          └──────────────┼──────────────┘
                         |
                         v
                    POSTGRESQL
```

### Architecture decisions

Before connecting every service to the database, ask:

1. Which service owns each table?
2. Which role should each service use?
3. How many connections can each service consume?
4. Are migrations executed separately?
5. How are credentials rotated?
6. How are transactions managed?
7. What happens during a database outage?
8. How are retryable failures handled?
9. How is duplicate request processing prevented?
10. How are queries monitored?

### Important architecture principle

If several services share one database, define ownership and access boundaries carefully.

Do not allow every service unrestricted access to every table simply because they use the same PostgreSQL server.

---

# 🧪 34. Complete Practical Project — DHritii Student API

Now let's combine the concepts into one practical implementation.

## Step 1 — Create a table

```sql
CREATE TABLE api_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    department TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

## Step 2 — Create the application role

```sql
CREATE ROLE dhritii_api
LOGIN
PASSWORD 'replace_with_a_secure_password';
```

Grant connection:

```sql
GRANT CONNECT
ON DATABASE dhritii_data_lab
TO dhritii_api;
```

Grant schema access:

```sql
GRANT USAGE
ON SCHEMA public
TO dhritii_api;
```

Grant table access:

```sql
GRANT SELECT, INSERT
ON api_students
TO dhritii_api;
```

Grant identity sequence access:

```sql
GRANT USAGE, SELECT
ON SEQUENCE api_students_student_id_seq
TO dhritii_api;
```

The actual sequence name can vary if you use a different table or identity-column definition.

## Step 3 — Create the repository

```python
def create_student(
    connection,
    student_name,
    email,
    department
):

    with connection.cursor() as cursor:

        cursor.execute(
            """
            INSERT INTO api_students (
                student_name,
                email,
                department
            )
            VALUES (%s, %s, %s)
            RETURNING student_id
            """,
            (
                student_name,
                email,
                department
            )
        )

        return cursor.fetchone()[0]
```

## Step 4 — Create the API

```python
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from psycopg.errors import UniqueViolation

from app.database import pool

app = FastAPI()

class StudentRequest(BaseModel):
    student_name: str
    email: str
    department: str

@app.post("/students")
def register_student(
    request: StudentRequest
):

    try:

        with pool.connection() as connection:

            with connection.cursor() as cursor:

                cursor.execute(
                    """
                    INSERT INTO api_students (
                        student_name,
                        email,
                        department
                    )
                    VALUES (%s, %s, %s)
                    RETURNING student_id
                    """,
                    (
                        request.student_name,
                        request.email,
                        request.department
                    )
                )

                student_id = cursor.fetchone()[0]

        return {
            "student_id": student_id,
            "message": "Student registered"
        }

    except UniqueViolation:

        raise HTTPException(
            status_code=409,
            detail="Email already registered"
        )
```

## Step 5 — Test the endpoint

Start the API:

```bash
uvicorn app.main:app --reload
```

Send a POST request:

```json
{
  "student_name": "Aman",
  "email": "aman@example.com",
  "department": "CSE"
}
```

Expected response:

```json
{
  "student_id": 1,
  "message": "Student registered"
}
```

The generated ID depends on the current sequence state.

### Important production improvements

The example demonstrates database integration, but a production implementation should also include:

- Centralised connection-pool lifecycle management.
- Request validation and normalisation.
- Authentication and authorisation.
- Secure secret configuration.
- Structured logging.
- Error handling for connection failures.
- Database statement timeouts.
- Rate limiting where appropriate.
- Integration tests.
- Migration management.
- Observability.

---

# ⚠️ 35. Common Application Integration Mistakes

| Mistake | Consequence | Better approach |
|---|---|---|
| Connecting frontend directly to PostgreSQL | Credential exposure and security risk | Use a backend service |
| Hardcoding credentials | Secret leakage | Environment or secret manager |
| Creating a new connection for every query | Connection overhead | Use pooling |
| Creating a pool per request | Resource exhaustion | Reuse application-level pool |
| Concatenating user input into SQL | SQL injection | Parameterised queries |
| Retrying every error | Duplicate operations or wasted work | Classify failures |
| Retrying only the last statement | Incorrect transaction assumptions | Retry the complete transaction |
| Using oversized pools | Database resource pressure | Measure and tune |
| Keeping transactions open too long | Locks and vacuum interference | Keep transaction scope short |
| Exposing raw SQL errors | Information leakage | Map errors to safe application responses |
| Fetching every row into memory | Memory pressure | Pagination or bounded fetching |
| Using one powerful database role everywhere | Excessive privilege | Separate roles by responsibility |
| Ignoring idempotency | Duplicate business operations | Use idempotency keys and constraints |
| Testing only with mocks | Missing database-specific failures | Run PostgreSQL integration tests |

---

# 📝 36. AKTU Examination Preparation

## Important theory questions

**Q1. Define application-database integration.**

It is the process of connecting an application to a database to execute queries and manage persistent data.

**Q2. What is a database driver?**

A database driver is a software library that provides the communication interface between an application and a database.

**Q3. What is JDBC?**

JDBC stands for Java Database Connectivity, a Java API used for database access.

**Q4. What is Psycopg?**

Psycopg is a PostgreSQL adapter for Python applications.

**Q5. What is a database connection?**

A database connection is a communication relationship between an application client and a database server.

**Q6. What is connection pooling?**

Connection pooling is the reuse of managed database connections instead of repeatedly creating new ones.

**Q7. What is SQL injection?**

SQL injection is a security vulnerability in which untrusted input changes the intended structure or meaning of an SQL statement.

**Q8. How can SQL injection be prevented?**

Use parameterised queries and avoid constructing SQL by concatenating untrusted input.

**Q9. What is a repository pattern?**

It is an architectural pattern that separates data-access operations from other application logic.

**Q10. What is idempotency?**

Idempotency means repeating an operation under defined conditions produces the same intended final effect as performing it once.

**Q11. What is a connection pool timeout?**

It is the maximum time an application waits to obtain an available connection from a pool.

**Q12. Why are transactions important in applications?**

Transactions ensure related database operations are committed or rolled back together.

---

# 🧠 37. GATE-Style Conceptual Questions

**Q1.** Which component allows a Python application to communicate with PostgreSQL?

Answer: A PostgreSQL database driver such as Psycopg.

**Q2.** Which Java API provides database connectivity?

Answer: JDBC.

**Q3.** What is the purpose of connection pooling?

Answer: Reusing database connections and controlling connection usage.

**Q4.** Which SQL technique helps prevent SQL injection?

Answer: Parameterised queries.

**Q5.** Can a SQL parameter generally replace a table name?

Answer: No. SQL parameters represent values, not arbitrary identifiers.

**Q6.** What does a connection pool maximum control?

Answer: The maximum number of connections managed by that pool.

**Q7.** Does increasing the connection pool size always improve performance?

Answer: No.

**Q8.** Which SQLSTATE identifies a serialization failure?

Answer: `40001`.

**Q9.** Which SQLSTATE identifies a deadlock?

Answer: `40P01`.

**Q10.** What is idempotency useful for?

Answer: Preventing duplicate effects when operations are repeated.

**Q11.** Should an application normally retry an entire failed serializable transaction?

Answer: Yes, when the failure is a retryable serialization failure and the operation is safe to retry.

**Q12.** Can a normal PostgreSQL transaction automatically roll back an external payment-provider operation?

Answer: No.

---

# 🧪 38. Knowledge Check

### Question 1

Which component connects Python applications to PostgreSQL?

A. JDBC  
B. Psycopg  
C. HikariCP  
D. pg_trgm

### Question 2

Which Java API is used for database connectivity?

A. JDBC  
B. JSONB  
C. GIN  
D. MVCC

### Question 3

What is connection pooling?

A. Creating a new database for every request  
B. Reusing managed connections  
C. Deleting idle tables  
D. Encrypting SQL statements

### Question 4

Which technique helps prevent SQL injection?

A. String concatenation  
B. Parameterised queries  
C. Removing indexes  
D. Increasing max_connections

### Question 5

Which PostgreSQL driver is commonly used in Node.js?

A. Psycopg  
B. node-postgres  
C. JDBC  
D. Npgsql

### Question 6

What is the purpose of a repository layer?

A. Render frontend components  
B. Separate data access from other business logic  
C. Replace PostgreSQL  
D. Encrypt every table

### Question 7

What does SQLSTATE 23505 represent?

A. Deadlock  
B. Unique violation  
C. Serialization failure  
D. Connection timeout

### Question 8

What is the main purpose of idempotency?

A. Faster indexing  
B. Safe repeated operations  
C. Automatic backups  
D. Query ranking

### Question 9

Should a connection pool be created for every HTTP request?

A. Yes  
B. No

### Question 10

Can an ordinary PostgreSQL transaction automatically undo an external payment?

A. Yes  
B. No

**Answer key:** 1-B, 2-A, 3-B, 4-B, 5-B, 6-B, 7-B, 8-B, 9-B, 10-B.

---

# 🏆 39. Independent Engineering Challenges

## Beginner Challenges

1. Install Psycopg.
2. Connect Python to PostgreSQL.
3. Execute `SELECT 1`.
4. Retrieve database version.
5. Insert a student.
6. Fetch a student.
7. Update a student.
8. Delete a student.
9. Use parameterised SQL.
10. Test transaction rollback.

## Intermediate Challenges

11. Create a Python connection pool.
12. Build a FastAPI health endpoint.
13. Connect Java using JDBC.
14. Connect Node.js using `pg`.
15. Connect Go using pgx.
16. Connect Rust using SQLx.
17. Build a repository layer.
18. Handle unique violations.
19. Implement bounded retry logic.
20. Test connection-pool exhaustion.

## Advanced Challenges

21. Implement an idempotent registration endpoint.
22. Build a concurrent enrolment service.
23. Add database statement timeouts.
24. Implement integration tests.
25. Design application role permissions.
26. Investigate N+1 queries.
27. Measure API and query latency separately.
28. Build an outbox-based event publisher.
29. Document connection-pool sizing.
30. Perform a database failure-recovery exercise.

## Professional Challenge — DHritii Database Service

Build a working backend service using PostgreSQL.

### Required features

- Student registration.
- Student retrieval.
- Student update.
- Course listing.
- Course enrolment.
- Transaction-safe seat allocation.
- Connection pooling.
- Parameterised SQL.
- Structured error handling.
- Idempotent operation support.
- Integration tests.
- Database role separation.
- Performance monitoring.

### Required evidence

- Database schema.
- Application source code.
- Dependency configuration.
- Environment configuration template.
- Connection-pool settings.
- Repository implementation.
- Service implementation.
- API endpoints.
- SQL parameterisation examples.
- Integration test results.
- Error-handling tests.
- Architecture diagram.
- Security review.
- Performance report.

---

# 📋 40. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Application architecture | Explain frontend, backend and database roles |
| Database drivers | Connect using a supported driver |
| Connections | Establish and close sessions |
| Cursors | Execute queries and retrieve results |
| Parameterised SQL | Prevent SQL injection |
| Transactions | Commit and roll back application operations |
| Python integration | Implement Psycopg access |
| Java integration | Implement JDBC access |
| Node.js integration | Implement node-postgres access |
| Go integration | Implement pgx access |
| Rust integration | Implement SQLx access |
| Connection pooling | Configure and reuse a pool |
| Error handling | Classify database failures |
| Retry strategies | Retry eligible transactions safely |
| Idempotency | Prevent duplicate business effects |
| Repository pattern | Separate database access |
| Integration testing | Test against real PostgreSQL |
| Security | Apply least privilege |
| Performance | Measure application and database latency |

### L2 completion standard

You should be able to independently build an application service that connects to PostgreSQL, safely executes queries, manages transactions, uses connection pooling, handles failures and passes integration tests.

---

# 🔗 41. Knowledge Bridge — Module 29

Congratulations! 🎉

You can now connect PostgreSQL to multiple programming languages and build application-level database services. 🔌

But there is one major challenge remaining.

Imagine DHritii has a database schema containing hundreds of tables.

The product team requests:

- A new student profile field.
- A new course relationship.
- A new learning-event table.
- A change to an existing constraint.

How should the application update its database schema without losing existing data or breaking running application versions?

We need controlled schema evolution.

## 🚀 Next Module 29 — Database Migrations and Schema Evolution Engineering

We will explore:

- Why database migrations are necessary.
- Version-controlled schema changes.
- Migration files.
- Alembic fundamentals.
- Migration up and down operations.
- Schema version tracking.
- Safe production migrations.
- Expand-and-contract migration strategy.
- Backward-compatible deployments.
- Data backfills.
- Migration locking.
- Failed migration recovery.
- Migration testing.
- PostgreSQL DDL transaction behaviour.
- Practical DHritii database migration system.

---

# ❤️ Final Engineering Reminder

Application integration is the bridge between database theory and real software engineering. 🌉

Remember these principles:

1. **Applications use database drivers to communicate with PostgreSQL.** 🔌
2. **Backend services normally protect database credentials from frontend clients.** 🛡️
3. **Connections represent stateful database sessions.** 🧠
4. **Connection pools reuse connections and control resource consumption.** ⚡
5. **Parameterised queries help prevent SQL injection.** 🔐
6. **Transactions protect related database operations.** 🔄
7. **Atomic SQL operations help prevent concurrency bugs.** 🎯
8. **Retries must distinguish temporary failures from permanent failures.** 🧩
9. **Idempotency protects important operations from duplicate effects.** 🔑
10. **Integration tests should use a real PostgreSQL environment.** 🧪
11. **Database permissions should follow least privilege.** 🛡️
12. **Application performance includes more than SQL execution time.** 🚀

The real engineering milestone is not simply connecting Python to PostgreSQL. 😄

It is building an application that remains correct, secure and reliable when hundreds of users interact with the database simultaneously. ❤️
