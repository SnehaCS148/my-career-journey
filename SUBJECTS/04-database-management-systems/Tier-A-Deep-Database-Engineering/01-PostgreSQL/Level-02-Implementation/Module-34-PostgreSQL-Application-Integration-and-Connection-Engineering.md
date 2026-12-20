# 🐘 Module 34 — PostgreSQL Application Integration and Connection Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `34-postgresql-application-integration-and-connection-engineering.md`

---

# 🎯 1. Mission Brief — Connect Your Application to PostgreSQL

Imagine you are building DHritii Companion OS. 🚀

Your application has:

- React frontend.
- FastAPI backend.
- PostgreSQL database.
- Redis caching.
- Background workers.
- AI services.
- Authentication and authorization.

A student clicks **Save Progress**.

What happens behind the scenes? 🤔

```text
       👨‍🎓 STUDENT
            |
            v
      REACT FRONTEND
            |
            | HTTP REQUEST
            v
       FASTAPI BACKEND
            |
            v
       DATABASE LAYER
            |
            v
        CONNECTION
            |
            v
        POSTGRESQL
            |
            v
       DATA COMMITTED
            |
            v
      RESPONSE TO USER
```

The frontend should not directly connect to PostgreSQL.

The backend acts as the trusted application layer between the frontend and database.

But how does the backend communicate with PostgreSQL?

How does it establish connections?

How does it execute SQL?

How does it prevent SQL injection?

How does it handle concurrent requests?

These are the questions we will answer.

## 🧠 Our mission

By completing this module, you should be able to:

- Understand application-to-database architecture.
- Understand database drivers.
- Understand the PostgreSQL wire protocol.
- Connect Python applications to PostgreSQL.
- Use Psycopg.
- Understand SQLAlchemy.
- Understand connection lifecycle.
- Implement connection pooling.
- Manage database transactions from applications.
- Use parameterised SQL.
- Prevent SQL injection.
- Understand prepared statements.
- Implement synchronous and asynchronous database access.
- Integrate PostgreSQL with FastAPI.
- Handle connection failures and timeouts.
- Design repository and service layers.
- Perform database integration testing.
- Build a production-oriented database integration architecture.

---

# 🏗️ 2. First Concept — Why Do Applications Need Database Drivers?

Imagine two people speaking different languages.

Person A speaks Hindi.

Person B speaks Japanese.

They cannot communicate directly unless they understand a common language or use a translator.

Applications and database servers have a similar problem.

Your Python application understands Python objects and functions.

PostgreSQL understands its database protocol and SQL commands.

Something must translate between the application and database.

That component is called a **database driver**.

### Definition

A database driver is a software component that enables an application to communicate with a database using the database's supported communication protocol.

### Visualisation — The Translator

```text
       PYTHON APPLICATION
                |
                | Python objects
                v
          DATABASE DRIVER
                |
                | PostgreSQL protocol
                v
          POSTGRESQL SERVER
                |
                | SQL execution
                v
           QUERY RESULT
                |
                v
          DATABASE DRIVER
                |
                | Python objects
                v
       PYTHON APPLICATION
```

The driver handles communication details such as:

- Opening connections.
- Sending commands.
- Transmitting parameter values.
- Receiving results.
- Converting database values into application types.
- Reporting errors.
- Managing transaction commands.

### Examples of PostgreSQL drivers

| Language | Common driver |
|---|---|
| Python | Psycopg |
| Java | PostgreSQL JDBC Driver |
| JavaScript / TypeScript | node-postgres (`pg`) |
| Go | pgx |
| Rust | tokio-postgres |
| PHP | PDO_PGSQL |
| C# | Npgsql |
| Ruby | pg |

Different programming languages use different driver implementations.

The underlying database server can still be the same PostgreSQL server.

---

# 🔌 3. Understand the PostgreSQL Wire Protocol

Let's understand what happens when an application connects to PostgreSQL.

PostgreSQL uses a client-server communication protocol.

This protocol defines how clients and servers exchange messages.

The communication commonly happens over TCP/IP.

### Basic connection information

A typical PostgreSQL connection uses:

| Parameter | Example | Meaning |
|---|---|---|
| Host | `localhost` | Database server address |
| Port | `5432` | PostgreSQL TCP port |
| Database | `dhritii_lab` | Target database |
| Username | `app_user` | Database login role |
| Password | Secret value | Authentication credential |
| SSL mode | `verify-full` | TLS verification policy |

### Connection flow

```text
       PYTHON APPLICATION
                |
                v
        CREATE CONNECTION
                |
                v
         TCP CONNECTION
                |
                v
       POSTGRESQL STARTUP
                |
                v
         AUTHENTICATION
                |
                v
        SESSION INITIALISED
                |
                v
          SQL EXECUTION
                |
                v
           QUERY RESULT
```

### Important concepts

**TCP connection:** Establishes network communication between client and server.

**Authentication:** Verifies the identity of the database role.

**Authorization:** Determines what the authenticated role is allowed to do.

**TLS:** Protects communication against interception and tampering when correctly configured.

**SQL execution:** PostgreSQL parses, plans and executes the submitted statement.

### Important distinction

A successful TCP connection does not automatically mean authentication succeeded.

Similarly, successful authentication does not mean the role has permission to access every table.

Remember:

```text
NETWORK CONNECTIVITY
        |
        v
AUTHENTICATION
        |
        v
AUTHORIZATION
        |
        v
SQL EXECUTION
```

Each stage can fail independently.

---

# 🧠 4. Application Architecture — Who Talks to Whom?

Let's design a clean backend architecture.

Suppose a student submits a coding challenge.

The frontend sends an HTTP request.

The backend validates the request and performs database operations.

### Recommended conceptual architecture

```text
                 REACT FRONTEND
                       |
                       v
                  FASTAPI ROUTER
                       |
                       v
                REQUEST VALIDATION
                       |
                       v
                 SERVICE LAYER
                       |
                       v
               REPOSITORY / DATA LAYER
                       |
                       v
                DATABASE DRIVER
                       |
                       v
                   POSTGRESQL
```

### Understand each layer

| Layer | Responsibility |
|---|---|
| Frontend | Collect user input and display results |
| Router | Receive HTTP requests and define endpoints |
| Validation | Validate request structure and values |
| Service | Implement application business rules |
| Repository | Encapsulate database operations |
| Driver | Communicate with PostgreSQL |
| Database | Store and process persistent data |

### Why separate these layers?

Imagine your application contains 100 endpoints.

If every endpoint contains complex SQL, transaction handling and business rules, maintaining the application becomes difficult.

Separating responsibilities improves:

- Testability.
- Reusability.
- Debugging.
- Security.
- Maintainability.
- Database technology flexibility.

This is an architectural choice, not a mandatory rule for every small application.

---

# 🐍 5. Install PostgreSQL Driver for Python

We will use Psycopg 3.

Psycopg is a PostgreSQL adapter for Python.

It allows Python applications to communicate with PostgreSQL.

Install it:

```bash
pip install "psycopg[binary]"
```

Verify installation:

```bash
python -c "import psycopg; print(psycopg.__version__)"
```

### Why use Psycopg?

It supports:

- PostgreSQL connections.
- SQL execution.
- Parameterised queries.
- Transactions.
- Query results.
- Asynchronous operations.
- Connection pooling through related Psycopg components.

### Important distinction

Psycopg is a driver.

SQLAlchemy is a higher-level SQL toolkit and ORM.

Alembic is a migration tool.

They solve related but different problems.

```text
           PYTHON APPLICATION
                   |
        ┌──────────┼──────────┐
        |          |          |
        v          v          v
     PSYCOPG   SQLALCHEMY   ALEMBIC
        |          |          |
        v          v          v
     DRIVER     TOOLKIT    MIGRATIONS
        |          |          |
        └──────────┴──────────┘
                   |
                   v
               POSTGRESQL
```

---

# 🔐 6. Secure Database Configuration

Before connecting, we need database credentials.

A connection string may look like this:

```text
postgresql://app_user:password@localhost:5432/dhritii_lab
```

But hardcoding passwords directly in source code is a bad security practice.

Consider this:

```python
DATABASE_URL = "postgresql://admin:mysecret123@localhost:5432/dhritii"
```

If you upload this file to GitHub, your database credentials may become public.

Not a good career move. 😂

## 6.1 Use environment variables

Example:

```python
import os

DATABASE_URL = os.environ["DATABASE_URL"]
```

Set the environment variable in your development environment.

PowerShell:

```powershell
$env:DATABASE_URL = "postgresql://app_user:password@localhost:5432/dhritii_lab"
```

Linux:

```bash
export DATABASE_URL='postgresql://app_user:password@localhost:5432/dhritii_lab'
```

For production, use an appropriate secret manager or deployment-platform secret mechanism.

### Security checklist

- Never commit database passwords.
- Use a dedicated application role.
- Avoid SUPERUSER for normal application connections.
- Restrict network access.
- Use TLS for remote connections.
- Prefer certificate and hostname verification where appropriate.
- Rotate credentials according to security policy.
- Restrict access to environment configuration.
- Never print complete connection strings containing secrets in logs.

### Important

A `.env` file is a configuration convenience.

It is not automatically a secure secret-management system.

---

# 🔌 7. Your First Python-to-PostgreSQL Connection

Let's establish a connection.

```python
import os
import psycopg

DATABASE_URL = os.environ["DATABASE_URL"]

with psycopg.connect(DATABASE_URL) as conn:
    with conn.cursor() as cur:
        cur.execute("SELECT version();")

        result = cur.fetchone()

        print(result[0])
```

### Understand the code

`import psycopg`

Imports the PostgreSQL driver.

`psycopg.connect()`

Establishes a database connection.

`conn.cursor()`

Creates a cursor for executing SQL commands.

`cur.execute()`

Sends SQL to PostgreSQL.

`cur.fetchone()`

Retrieves one result row.

`conn.close()`

The connection context manager handles connection cleanup when the context exits.

### Visualisation

```text
        psycopg.connect()
                |
                v
           CONNECTION
                |
                v
          CREATE CURSOR
                |
                v
          EXECUTE SQL
                |
                v
          FETCH RESULT
                |
                v
        EXIT CONNECTION CONTEXT
                |
                v
         COMMIT / CLEANUP
```

### Important transaction behaviour

Psycopg connection context managers manage transactions.

When the context exits successfully, pending transaction work is committed.

When an exception escapes the context, the transaction is rolled back.

The connection is then closed.

This is different from a reusable connection-pool context, which returns a connection to the pool rather than permanently closing it.

---

# 🧭 8. Understand the Cursor

A cursor is an interface used to execute SQL statements and retrieve their results.

Imagine a restaurant.

The database is the kitchen.

The application is the customer.

The cursor is the waiter who submits the order and brings the result.

### Basic cursor workflow

```text
APPLICATION
     |
     v
CREATE CURSOR
     |
     v
EXECUTE SQL
     |
     v
POSTGRESQL EXECUTES
     |
     v
RESULT SET
     |
     v
FETCH ROWS
     |
     v
APPLICATION
```

Example:

```python
import os
import psycopg

with psycopg.connect(
    os.environ["DATABASE_URL"]
) as conn:

    with conn.cursor() as cur:

        cur.execute("""
            SELECT
                student_id,
                student_name,
                email
            FROM students
        """)

        rows = cur.fetchall()

        for row in rows:
            print(row)
```

### Important cursor methods

| Method | Purpose |
|---|---|
| `execute()` | Execute SQL |
| `fetchone()` | Fetch one row |
| `fetchmany()` | Fetch a limited number of rows |
| `fetchall()` | Fetch all remaining rows |
| `close()` | Close the cursor |

### When should you use `fetchall()`?

For a small result set, it is convenient.

For millions of rows, fetching everything into application memory can be dangerous.

Prefer pagination, server-side cursor techniques or controlled batch processing depending on the workload.

---

# 🛡️ 9. SQL Injection — One of the Most Important Security Concepts

Imagine a login form.

The user enters:

```text
aman@example.com
```

The backend constructs a query:

```python
query = (
    "SELECT * FROM users "
    "WHERE email = '" + email + "'"
)
```

This is dangerous.

Why?

Because user-controlled input is being inserted directly into SQL syntax.

An attacker may supply input that changes the meaning of the query.

This vulnerability is called **SQL injection**.

### Visualisation — Unsafe Query Construction

```text
      USER INPUT
           |
           v
     STRING CONCATENATION
           |
           v
      SQL STATEMENT
           |
           v
       DATABASE
           |
           v
     INJECTION RISK
```

## 9.1 Unsafe example

```python
email = user_input

query = (
    "SELECT * FROM users "
    f"WHERE email = '{email}'"
)

cur.execute(query)
```

Never construct SQL this way using untrusted values.

## 9.2 Safe parameterised query

```python
cur.execute(
    """
    SELECT
        user_id,
        email
    FROM users
    WHERE email = %s
    """,
    (email,)
)
```

Psycopg sends parameter values separately from the SQL command structure.

The database driver handles the correct value representation.

### Important syntax

Psycopg uses `%s` placeholders for positional parameters.

Even when the value is an integer, use the placeholder rather than manually formatting the SQL string.

Example:

```python
cur.execute(
    """
    SELECT *
    FROM students
    WHERE student_id = %s
    """,
    (student_id,)
)
```

### Remember

Parameterised SQL is the primary defence for passing untrusted values into SQL statements.

---

# ⚠️ 10. SQL Parameters vs SQL Identifiers

There is a subtle but important distinction.

SQL values can be parameterised.

SQL identifiers such as table names and column names are not ordinary value parameters.

This is invalid as a way to dynamically choose a table:

```python
cur.execute(
    "SELECT * FROM %s",
    (table_name,)
)
```

For dynamic identifiers, Psycopg provides SQL composition utilities.

Example:

```python
from psycopg import sql

table_name = "students"

query = sql.SQL(
    "SELECT * FROM {}"
).format(
    sql.Identifier(table_name)
)

cur.execute(query)
```

### Understand the difference

| Input | Safe handling |
|---|---|
| Email value | Parameter |
| Student ID | Parameter |
| Marks value | Parameter |
| Table name | SQL identifier composition |
| Column name | SQL identifier composition |
| Sort direction | Strict allowlist or safe SQL composition |

### Engineering rule

Never allow arbitrary user input to become SQL syntax.

---

# 🧱 11. INSERT, UPDATE and DELETE Through Python

Let's perform CRUD operations from the application.

## 11.1 INSERT

```python
cur.execute(
    """
    INSERT INTO students (
        student_name,
        email
    )
    VALUES (%s, %s)
    RETURNING student_id
    """,
    ("Aman", "aman@example.com")
)

student_id = cur.fetchone()[0]
```

`RETURNING` gives the generated identifier without requiring another query.

## 11.2 UPDATE

```python
cur.execute(
    """
    UPDATE students
    SET student_name = %s
    WHERE student_id = %s
    RETURNING student_id
    """,
    ("Aman Singh", student_id)
)

updated_row = cur.fetchone()
```

If `updated_row` is `None`, no row matched the condition.

This is important because a successful SQL statement does not necessarily mean a row was modified.

## 11.3 DELETE

```python
cur.execute(
    """
    DELETE FROM students
    WHERE student_id = %s
    RETURNING student_id
    """,
    (student_id,)
)

deleted_row = cur.fetchone()
```

### Important lesson

Always understand how many rows your application expects to change.

Do not assume an UPDATE or DELETE operation succeeded merely because no database exception occurred.

---

# 🔄 12. Transaction Management from Applications

Remember ACID and transaction management from Module 18?

Now we apply those concepts to backend code.

Imagine a student purchases a premium course.

The application must:

1. Create a payment record.
2. Create an enrollment.
3. Update account status.

These related database changes should succeed or fail together when they belong to the same database transaction.

### Without a transaction

```text
CREATE PAYMENT
      |
      v
CREATE ENROLLMENT
      |
      v
UPDATE ACCOUNT
      |
      v
ERROR OCCURS
      |
      v
PARTIAL DATABASE STATE
```

This can create inconsistent business data.

### With a transaction

```text
          BEGIN
            |
            v
       CREATE PAYMENT
            |
            v
      CREATE ENROLLMENT
            |
            v
       UPDATE ACCOUNT
            |
            v
       ALL SUCCESSFUL?
          /       \
        YES       NO
         |         |
         v         v
      COMMIT    ROLLBACK
```

## 12.1 Transaction example with Psycopg

```python
import os
import psycopg

DATABASE_URL = os.environ["DATABASE_URL"]

with psycopg.connect(DATABASE_URL) as conn:

    with conn.cursor() as cur:

        cur.execute(
            """
            INSERT INTO payments (
                student_id,
                amount,
                status
            )
            VALUES (%s, %s, %s)
            """,
            (101, 499, "pending")
        )

        cur.execute(
            """
            INSERT INTO enrollments (
                student_id,
                course_id
            )
            VALUES (%s, %s)
            """,
            (101, 501)
        )

        cur.execute(
            """
            UPDATE students
            SET account_status = %s
            WHERE student_id = %s
            """,
            ("premium", 101)
        )
```

If all statements complete successfully, the connection context commits the transaction.

If an exception escapes the context, it rolls back the transaction.

### Important distinction

A database transaction cannot automatically roll back an external payment gateway charge.

For distributed workflows involving external services, use appropriate idempotency, outbox, reconciliation and compensation strategies.

---

# 🔐 13. Database Connection Lifecycle

A database connection is a resource.

It consumes server resources and has a lifecycle.

```text
       CONNECTION REQUEST
               |
               v
        CONNECTION CREATED
               |
               v
         AUTHENTICATION
               |
               v
        SESSION AVAILABLE
               |
               v
         QUERY EXECUTION
               |
               v
       TRANSACTION COMPLETE
               |
               v
        CONNECTION RELEASED
```

### Why connection management matters

Imagine 1,000 users access your application simultaneously.

If every request creates a brand-new PostgreSQL connection and keeps it open unnecessarily, the database can become overloaded.

Connection management helps control:

- Connection count.
- Connection creation overhead.
- Resource utilisation.
- Query concurrency.
- Application latency.
- Database availability.

This leads us to a very important concept.

---

# 🏊 14. Connection Pooling

Connection pooling is the reuse of established database connections.

Instead of creating a new database connection for every request, the application obtains a connection from a managed pool.

### Restaurant analogy

Imagine a restaurant with 10 waiters.

If every new customer requires hiring a new waiter, the restaurant becomes chaotic.

Instead, a fixed group of waiters serves customers repeatedly.

A connection pool works similarly.

### Without pooling

```text
REQUEST 1 ───── CONNECTION 1
REQUEST 2 ───── CONNECTION 2
REQUEST 3 ───── CONNECTION 3
REQUEST 4 ───── CONNECTION 4
REQUEST 5 ───── CONNECTION 5
```

### With pooling

```text
REQUESTS
   |
   v
CONNECTION POOL
   |
   ├── CONNECTION 1
   ├── CONNECTION 2
   ├── CONNECTION 3
   └── CONNECTION 4
```

Multiple requests reuse a controlled set of connections over time.

### Benefits

- Reduced connection-establishment overhead.
- Controlled database connection count.
- Better resource management.
- More predictable application behaviour.
- Improved handling of concurrent requests.

### Important warning

A connection pool does not magically make queries faster.

If every connection executes an expensive query, pooling cannot eliminate the underlying workload.

Pool size must be chosen based on:

- PostgreSQL capacity.
- Application worker count.
- Request concurrency.
- Query duration.
- Memory consumption.
- Other services using the database.

---

# ⚙️ 15. Psycopg Connection Pool

Psycopg provides a connection-pooling package.

Install it:

```bash
pip install "psycopg[pool]"
```

Example:

```python
import os

from psycopg_pool import ConnectionPool

DATABASE_URL = os.environ["DATABASE_URL"]

pool = ConnectionPool(
    conninfo=DATABASE_URL,
    min_size=2,
    max_size=10,
    open=False,
)

pool.open()

with pool.connection() as conn:

    with conn.cursor() as cur:

        cur.execute("SELECT version()")

        print(cur.fetchone()[0])

pool.close()
```

### Understand the configuration

| Parameter | Meaning |
|---|---|
| `conninfo` | Database connection information |
| `min_size` | Minimum pool size |
| `max_size` | Maximum pool size |
| `open` | Controls whether the pool opens immediately |

The values are illustrative for a learning environment.

They are not universal production settings.

### Important lifecycle consideration

A production application should generally create its pool during application startup and close it during application shutdown.

Do not create and destroy a connection pool for every HTTP request.

---

# 🔢 16. Calculate Connection Pool Capacity

Let's understand why pool sizing matters.

Suppose:

```text
FastAPI application instances = 4

Maximum pool size per instance = 10
```

Potential application connections:

```text
4 × 10 = 40 connections
```

Now add:

```text
Background workers = 5 connections
Monitoring = 2 connections
Administrative reserve = 5 connections
```

Potential total:

```text
40 + 5 + 2 + 5 = 52 connections
```

This is a simplified capacity calculation.

Real systems also account for other services, administrative connections, reserved slots and deployment overlap.

### Golden lesson

If you have 5 application instances and each creates a pool of 20 connections, your database may receive up to 100 application connections.

Always calculate total pool capacity across all application instances.

---

# 🔁 17. External Pooler vs Application Pool

There are two commonly discussed pooling layers.

## Application-level pooling

The application manages a reusable set of connections.

Example:

- Psycopg connection pool.
- SQLAlchemy connection pool.

## External connection pooling

A separate service manages PostgreSQL client connections.

Example:

- PgBouncer.

### Architecture

```text
        APPLICATION INSTANCES
                  |
                  v
         APPLICATION POOLS
                  |
                  v
             PGBOUNCER
                  |
                  v
             POSTGRESQL
```

External pooling can help when many application clients need to share a smaller number of PostgreSQL server connections.

### PgBouncer pooling modes

| Mode | Behaviour |
|---|---|
| Session pooling | Server connection assigned for the client session |
| Transaction pooling | Server connection assigned for a transaction |
| Statement pooling | Server connection assigned for a statement, with restrictions |

### Important transaction-pooling caveat

Transaction pooling can affect session-dependent behaviour.

Examples include:

- Session-level `SET` state.
- Temporary tables.
- Session advisory locks.
- Some prepared-statement behaviours.
- Session-specific assumptions.

Always verify compatibility with the selected PgBouncer version and configuration.

---

# 🧰 18. SQLAlchemy — Application-Level Database Toolkit

Now let's move beyond raw Psycopg.

SQLAlchemy is a popular Python SQL toolkit and ORM.

ORM stands for **Object Relational Mapper**.

It provides a way to map Python classes and objects to relational database structures.

### Example mapping

```text
PYTHON CLASS
     |
     v
SQLALCHEMY ORM
     |
     v
DATABASE TABLE
```

Imagine:

```python
class Student:
    student_id = 101
    student_name = "Aman"
```

The ORM maps this object to a row in a relational database.

### SQLAlchemy provides

- SQL expression language.
- ORM.
- Connection management.
- Transaction support.
- Database dialects.
- Connection pooling.
- Integration with PostgreSQL drivers.

### Important distinction

SQLAlchemy does not replace PostgreSQL.

It provides an application-side abstraction for interacting with relational databases.

---

# 🏗️ 19. SQLAlchemy Engine

The SQLAlchemy Engine is the central interface for database connectivity.

It combines:

- Database dialect.
- Connection pool.
- DBAPI driver.

Example:

```python
import os

from sqlalchemy import create_engine

DATABASE_URL = os.environ["DATABASE_URL"]

engine = create_engine(
    DATABASE_URL,
    pool_size=5,
    max_overflow=5,
    pool_pre_ping=True,
)
```

### Understand the parameters

| Parameter | Meaning |
|---|---|
| `pool_size` | Number of persistent pooled connections |
| `max_overflow` | Additional temporary connections allowed |
| `pool_pre_ping` | Tests a pooled connection before checkout |

The exact behaviour depends on the configured pool implementation.

### Why `pool_pre_ping`?

Imagine a connection remains idle for a long time.

The database or network may close it.

When the application tries to reuse it, the operation may fail.

`pool_pre_ping` checks the connection before handing it to the application and can invalidate stale connections.

It does not guarantee that the connection cannot fail immediately after checkout.

Applications still need appropriate error handling.

---

# 🧱 20. SQLAlchemy Core — Execute SQL Safely

SQLAlchemy Core provides SQL construction and execution facilities.

Example:

```python
from sqlalchemy import text

with engine.connect() as connection:

    result = connection.execute(
        text("""
            SELECT
                student_id,
                student_name
            FROM students
            WHERE student_id = :student_id
        """),
        {"student_id": 101},
    )

    rows = result.fetchall()

    for row in rows:
        print(row)
```

Notice the placeholder:

```text
:student_id
```

SQLAlchemy binds the parameter separately.

This is safer than concatenating user input into SQL.

### Transaction behaviour

`engine.connect()` provides a connection.

SQLAlchemy uses autobegin behaviour when a transaction is needed.

For automatic commit or rollback around a transaction, use:

```python
with engine.begin() as connection:

    connection.execute(
        text("""
            UPDATE students
            SET account_status = :status
            WHERE student_id = :student_id
        """),
        {
            "status": "premium",
            "student_id": 101,
        },
    )
```

On successful completion, the transaction commits.

If an exception escapes the context, it rolls back.

---

# 🧬 21. SQLAlchemy ORM — Working with Python Objects

Let's define a simple model.

```python
from sqlalchemy import String
from sqlalchemy.orm import (
    DeclarativeBase,
    Mapped,
    mapped_column,
)


class Base(DeclarativeBase):
    pass


class Student(Base):
    __tablename__ = "students"

    student_id: Mapped[int] = mapped_column(
        primary_key=True,
    )

    student_name: Mapped[str] = mapped_column(
        String,
        nullable=False,
    )

    email: Mapped[str] = mapped_column(
        String,
        unique=True,
        nullable=False,
    )
```

Create a session factory:

```python
from sqlalchemy.orm import sessionmaker

SessionLocal = sessionmaker(
    bind=engine,
    expire_on_commit=False,
)
```

Insert a student:

```python
with SessionLocal.begin() as session:

    student = Student(
        student_name="Aman",
        email="aman@example.com",
    )

    session.add(student)
```

SQLAlchemy handles the database interaction through its engine and configured driver.

### Why use ORM?

ORM can improve:

- Object-oriented application integration.
- Model organisation.
- Relationship handling.
- Reusable query construction.
- Maintainability.

### But ORM is not magic

You still need to understand:

- SQL.
- Joins.
- Indexes.
- Transactions.
- Query plans.
- Database constraints.
- N+1 query problems.
- Concurrency.

A developer who understands SQL can use an ORM much more effectively.

---

# ⚡ 22. Synchronous vs Asynchronous Database Access

Now let's understand a very important backend concept.

Imagine a request needs data from PostgreSQL.

The database takes 200 milliseconds to respond.

What happens while the application waits?

## Synchronous execution

The current thread waits for the operation to complete.

```text
REQUEST A
    |
    v
DATABASE QUERY
    |
    v
WAIT 200 ms
    |
    v
RESULT
```

## Asynchronous execution

The application can suspend the current coroutine while waiting for I/O.

The event loop can run other eligible work.

```text
REQUEST A
    |
    v
ASYNC DATABASE QUERY
    |
    v
AWAIT RESULT
    |
    ├── REQUEST B EXECUTES
    |
    ├── REQUEST C EXECUTES
    |
    v
REQUEST A RESUMES
    |
    v
RESULT
```

### Important distinction

Asynchronous programming does not make PostgreSQL execute an individual query faster automatically.

It can improve application concurrency when requests spend significant time waiting for I/O.

### Synchronous Psycopg example

```python
import psycopg

with psycopg.connect(
    DATABASE_URL
) as conn:

    with conn.cursor() as cur:
        cur.execute("SELECT 1")

        print(cur.fetchone())
```

### Asynchronous Psycopg example

```python
import asyncio
import psycopg


async def main():

    async with await psycopg.AsyncConnection.connect(
        DATABASE_URL
    ) as conn:

        async with conn.cursor() as cur:

            await cur.execute("SELECT 1")

            result = await cur.fetchone()

            print(result)


asyncio.run(main())
```

### Important lesson

Use asynchronous database access when the application architecture benefits from it.

Do not assume that every asynchronous system is automatically faster.

---

# 🚀 23. FastAPI and PostgreSQL Integration

Now let's combine everything.

FastAPI is a Python framework for building APIs.

We will connect it to PostgreSQL through SQLAlchemy.

### Architecture

```text
          REACT FRONTEND
                 |
                 v
             HTTP REQUEST
                 |
                 v
              FASTAPI
                 |
                 v
          DEPENDENCY INJECTION
                 |
                 v
          SQLALCHEMY SESSION
                 |
                 v
            CONNECTION POOL
                 |
                 v
             POSTGRESQL
```

## 23.1 Install dependencies

```bash
pip install fastapi uvicorn sqlalchemy psycopg
```

## 23.2 Create database configuration

File:

```text
app/database.py
```

Code:

```python
import os

from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

DATABASE_URL = os.environ["DATABASE_URL"]

engine = create_engine(
    DATABASE_URL,
    pool_size=5,
    max_overflow=5,
    pool_pre_ping=True,
)

SessionLocal = sessionmaker(
    bind=engine,
    autoflush=False,
    expire_on_commit=False,
)
```

## 23.3 Create database dependency

File:

```text
app/dependencies.py
```

Code:

```python
from collections.abc import Generator

from sqlalchemy.orm import Session

from app.database import SessionLocal


def get_db() -> Generator[Session, None, None]:

    db = SessionLocal()

    try:
        yield db

    finally:
        db.close()
```

### Understand the dependency

FastAPI can call this dependency when a request needs a database session.

The session is closed when the dependency finishes.

The underlying connection is returned to the pool when appropriate.

## 23.4 Create a simple API

File:

```text
app/main.py
```

Code:

```python
from fastapi import Depends, FastAPI
from sqlalchemy import text
from sqlalchemy.orm import Session

from app.dependencies import get_db

app = FastAPI()


@app.get("/health/database")
def database_health(
    db: Session = Depends(get_db),
):
    result = db.execute(
        text("SELECT 1")
    ).scalar_one()

    return {
        "database": "connected",
        "result": result,
    }
```

Run the application:

```bash
uvicorn app.main:app --reload
```

Open the health endpoint:

```text
http://127.0.0.1:8000/health/database
```

Expected response:

```json
{
    "database": "connected",
    "result": 1
}
```

This is a simple connectivity check.

It is not a complete database-health assessment.

---

# 🧠 24. FastAPI Transaction Boundaries

A common mistake is to perform complex transaction handling inside every route.

Instead, define clear transaction ownership.

For example:

```python
from fastapi import Depends
from sqlalchemy import text
from sqlalchemy.orm import Session


def register_student(
    db: Session,
    student_name: str,
    email: str,
):

    with db.begin():

        db.execute(
            text("""
                INSERT INTO students (
                    student_name,
                    email
                )
                VALUES (
                    :student_name,
                    :email
                )
            """),
            {
                "student_name": student_name,
                "email": email,
            },
        )
```

The function owns the transaction boundary in this example.

However, be careful when calling this function from code that already has an active transaction.

SQLAlchemy sessions do not allow arbitrary nested top-level transaction ownership.

For nested transactional behaviour, investigate savepoints and `begin_nested()`.

### Engineering rule

Decide clearly which layer owns transaction boundaries.

Avoid accidental commits scattered throughout your application.

---

# 🧰 25. Repository Pattern — Separate Database Operations

Imagine your application has 50 services.

If every service contains SQL queries, maintaining database logic becomes difficult.

The repository pattern provides an abstraction around data access.

### Architecture

```text
          API ROUTER
               |
               v
          SERVICE LAYER
               |
               v
         REPOSITORY LAYER
               |
               v
          SQLALCHEMY
               |
               v
           POSTGRESQL
```

### Example repository

File:

```text
app/repositories/student_repository.py
```

Code:

```python
from sqlalchemy import text
from sqlalchemy.orm import Session


class StudentRepository:

    def get_by_id(
        self,
        db: Session,
        student_id: int,
    ):

        result = db.execute(
            text("""
                SELECT
                    student_id,
                    student_name,
                    email
                FROM students
                WHERE student_id = :student_id
            """),
            {
                "student_id": student_id,
            },
        )

        return result.mappings().one_or_none()
```

### Example service

```python
from sqlalchemy.orm import Session

from app.repositories.student_repository import (
    StudentRepository,
)


class StudentService:

    def __init__(self):
        self.repository = StudentRepository()

    def get_student(
        self,
        db: Session,
        student_id: int,
    ):

        student = self.repository.get_by_id(
            db,
            student_id,
        )

        if student is None:
            return None

        return student
```

### Why use this architecture?

The repository handles data access.

The service handles business rules.

The router handles HTTP communication.

This separation improves testability and maintainability.

For smaller applications, a simpler structure may be sufficient.

Do not introduce unnecessary abstractions just to make the folder structure look professional. 😂

---

# 🔄 26. Handling Connection Failures

Real networks fail.

Database servers restart.

Connections become stale.

Storage systems experience problems.

Your application must handle failures safely.

### Common failure categories

| Failure | Possible reason |
|---|---|
| Connection refused | PostgreSQL is not accepting connections |
| Authentication failure | Incorrect credentials or authentication configuration |
| Connection timeout | Server or network is not responding within the timeout |
| Connection reset | Network or server closed the connection |
| Too many connections | Available connection capacity exhausted |
| Serialization failure | Concurrent transaction conflict |
| Deadlock detected | Transaction lock cycle |
| Statement timeout | Query exceeded configured time limit |

### Basic exception handling

```python
import psycopg

try:

    with psycopg.connect(
        DATABASE_URL,
        connect_timeout=5,
    ) as conn:

        with conn.cursor() as cur:

            cur.execute("SELECT 1")

            print(cur.fetchone())

except psycopg.OperationalError as error:

    print("Database connection or operational error")

    raise
```

### Important

Do not expose raw database exception details to end users.

Return a suitable application-level error response.

Log the technical details securely for investigation.

Never log passwords or sensitive parameter values unnecessarily.

---

# ⏳ 27. Timeout Engineering

Timeouts protect applications from waiting indefinitely.

Several timeout categories matter.

## Connection timeout

Limits how long the client waits while establishing a connection.

Psycopg example:

```python
conn = psycopg.connect(
    DATABASE_URL,
    connect_timeout=5,
)
```

## Statement timeout

PostgreSQL can limit statement execution time.

```sql
SET statement_timeout = '10s';
```

## Lock timeout

Limits waiting to acquire a lock.

```sql
SET lock_timeout = '3s';
```

## Idle-in-transaction timeout

PostgreSQL can terminate sessions that remain idle inside a transaction longer than the configured limit.

```sql
SET idle_in_transaction_session_timeout = '30s';
```

### Important distinction

| Timeout | What it limits |
|---|---|
| Connection timeout | Establishing a connection |
| Statement timeout | Statement execution duration |
| Lock timeout | Waiting for a lock |
| Idle transaction timeout | Idle time inside an open transaction |

A statement timeout does not replace connection timeout.

A lock timeout does not limit total transaction duration.

Choose settings according to workload requirements.

---

# 🔁 28. Retry Engineering

Suppose an application receives a serialization failure.

Should it retry?

Sometimes, yes.

But retrying every database error blindly is dangerous.

### Appropriate retry candidates

Some transient failures may be retryable:

- Serialization failure (`40001`).
- Deadlock detected (`40P01`), when application logic permits retry.
- Temporary connection failures, subject to operation outcome and idempotency.

### Important distinction

A connection can fail after PostgreSQL has committed a transaction but before the client receives confirmation.

The application may not know whether the transaction succeeded.

Blindly retrying an INSERT could create duplicate business operations.

### Idempotency

An operation is idempotent when repeated execution has the same intended effect as executing it once.

For payment and order creation, use appropriate idempotency keys and unique constraints.

### Retry flow

```text
         DATABASE OPERATION
                 |
                 v
              SUCCESS?
              /     \
            YES      NO
             |        |
             v        v
          RETURN   CLASSIFY ERROR
                      |
                      v
               RETRYABLE?
                 /     \
               YES      NO
                |        |
                v        v
          CHECK SAFETY  FAIL
                |
                v
         RETRY FULL UNIT
```

### Golden rule

Retry the complete transaction when the failure requires a transaction restart.

Do not retry only the last SQL statement if earlier statements were part of the same failed transaction.

Use bounded retries, backoff and jitter.

---

# 🧪 29. Prepared Statements and Query Reuse

A prepared statement separates statement preparation from repeated execution.

It can reduce repeated parsing and planning work in suitable workloads.

Example SQL:

```sql
PREPARE student_lookup(BIGINT) AS
SELECT
    student_id,
    student_name,
    email
FROM students
WHERE student_id = $1;
```

Execute:

```sql
EXECUTE student_lookup(101);
```

Remove it:

```sql
DEALLOCATE student_lookup;
```

### Important distinction

Prepared statements are not the same thing as parameterised queries, although they are related.

Parameterised queries safely separate values from SQL structure.

Prepared statements can additionally support reuse of a prepared execution definition.

PostgreSQL may choose custom or generic plans depending on circumstances and configuration.

Drivers and connection pools can also have their own prepared-statement behaviour.

Do not assume every driver executes every parameterised query as a persistent named prepared statement.

---

# ⚡ 30. Async FastAPI and Async SQLAlchemy

Now let's explore asynchronous database integration.

SQLAlchemy provides an asynchronous interface.

For PostgreSQL, a common async driver is `asyncpg`.

Install:

```bash
pip install sqlalchemy asyncpg
```

An asynchronous SQLAlchemy URL looks like:

```text
postgresql+asyncpg://app_user:password@localhost:5432/dhritii_lab
```

Create an async engine:

```python
import os

from sqlalchemy.ext.asyncio import (
    create_async_engine,
    async_sessionmaker,
)

DATABASE_URL = os.environ["ASYNC_DATABASE_URL"]

engine = create_async_engine(
    DATABASE_URL,
    pool_size=5,
    max_overflow=5,
)

AsyncSessionLocal = async_sessionmaker(
    engine,
    expire_on_commit=False,
)
```

### Async session dependency

```python
from collections.abc import AsyncGenerator

from sqlalchemy.ext.asyncio import AsyncSession

from app.database import AsyncSessionLocal


async def get_async_db() -> AsyncGenerator[
    AsyncSession,
    None,
]:

    async with AsyncSessionLocal() as session:

        yield session
```

### Async endpoint

```python
from fastapi import Depends, FastAPI
from sqlalchemy import text
from sqlalchemy.ext.asyncio import AsyncSession

from app.dependencies import get_async_db

app = FastAPI()


@app.get("/health/async-database")
async def async_database_health(
    db: AsyncSession = Depends(get_async_db),
):

    result = await db.execute(
        text("SELECT 1")
    )

    return {
        "database": "connected",
        "result": result.scalar_one(),
    }
```

### Important

Do not use synchronous database operations directly inside an asynchronous endpoint if they block the event loop.

Choose a consistent synchronous or asynchronous database architecture for the relevant execution path.

---

# 🧪 31. Database Integration Testing

A database integration test verifies that application code works with an actual database.

Unit tests can mock database operations.

But mocks cannot prove that SQL executes correctly in PostgreSQL.

For that, we need integration tests.

### Testing architecture

```text
          TEST FUNCTION
                |
                v
          APPLICATION CODE
                |
                v
          DATABASE DRIVER
                |
                v
          TEST POSTGRESQL
                |
                v
          ASSERT RESULT
```

### Example using pytest

Install:

```bash
pip install pytest
```

Test:

```python
def test_database_connection(engine):

    with engine.connect() as connection:

        result = connection.exec_driver_sql(
            "SELECT 1"
        )

        assert result.scalar_one() == 1
```

This example assumes a test fixture named `engine` is provided.

### What should be tested?

- Database connectivity.
- CRUD operations.
- Constraints.
- Transactions.
- Rollbacks.
- Duplicate-key errors.
- Foreign-key behaviour.
- Application queries.
- Migration execution.
- Connection-pool behaviour.
- Concurrent operations.

### Important

Use a dedicated test database.

Do not run destructive integration tests against production data.

---

# 🧰 32. Test Isolation Strategies

A test suite should not leave unexpected data behind.

Common strategies include:

## Strategy A — Transaction rollback

Run each test inside a transaction and roll it back.

This can be efficient, but application code and connection management must be arranged so that all test operations participate in the intended transaction.

## Strategy B — Disposable database

Create a temporary database or PostgreSQL instance for the test run.

This provides stronger isolation but has more setup overhead.

## Strategy C — Truncate test data

Reset relevant tables between tests.

Be careful with foreign keys, triggers and test parallelism.

### Important lesson

Test isolation is not just cleaning tables.

It also includes controlling:

- Connections.
- Transactions.
- Schema state.
- Sequences.
- Concurrent tests.
- External side effects.

---

# 🏗️ 33. Complete DHritii Backend Database Architecture

Now let's combine the module concepts.

```text
                    STUDENT
                       |
                       v
                 REACT FRONTEND
                       |
                       v
                  FASTAPI API
                       |
          ┌────────────┼────────────┐
          |            |            |
          v            v            v
       AUTH          ROUTERS      VALIDATION
          |            |            |
          └────────────┼────────────┘
                       |
                       v
                 SERVICE LAYER
                       |
             ┌─────────┴─────────┐
             |                   |
             v                   v
       REPOSITORIES         BUSINESS RULES
             |
             v
       SQLALCHEMY / PSYCOPG
             |
             v
        CONNECTION POOL
             |
             v
          POSTGRESQL
             |
       ┌─────┼───────────┐
       |     |           |
       v     v           v
     USERS  COURSES   LEARNING DATA
```

### Operational components

```text
       APPLICATION
             |
             v
       CONNECTION POOL
             |
             v
         POSTGRESQL
             |
      ┌──────┼────────┐
      |      |        |
      v      v        v
   BACKUP  MONITOR  REPLICATION
      |      |        |
      └──────┼────────┘
             |
             v
        OPERATIONS
```

### Architectural responsibilities

| Component | Responsibility |
|---|---|
| FastAPI | HTTP API |
| SQLAlchemy | SQL toolkit and ORM |
| Psycopg / asyncpg | PostgreSQL drivers |
| Alembic | Schema migrations |
| PostgreSQL | Persistent relational storage |
| PgBouncer | External connection pooling, if needed |
| Redis | Optional caching and other supported workloads |
| pytest | Automated testing |

---

# 🧯 34. Real-World Troubleshooting Scenarios

| Symptom | Possible cause | Investigation |
|---|---|---|
| API returns database errors | Connection or SQL failure | Inspect application logs |
| Requests wait for connections | Pool exhaustion | Inspect pool metrics |
| Database reports too many connections | Excessive client connections | Calculate total pool capacity |
| API becomes slow under load | Blocking I/O or database saturation | Inspect traces and query metrics |
| Duplicate payment records | Unsafe retry behaviour | Add idempotency controls |
| SQL injection vulnerability | Unsafe SQL construction | Use parameterised SQL |
| Transactions remain open | Incorrect transaction lifecycle | Inspect session and transaction age |
| Stale pooled connection | Network or server closed connection | Use health checks and error handling |
| Slow ORM query | N+1 or inefficient loading | Inspect generated SQL |
| Integration tests fail intermittently | Shared state or poor isolation | Improve test isolation |
| Migration works locally but fails in production | Different data or schema state | Test realistic database states |
| Async API stalls | Blocking synchronous operations | Review event-loop usage |

---

# 🧠 35. N+1 Query Problem — A Common ORM Performance Trap

Imagine you want to display 100 students and their departments.

A naïve ORM implementation might execute:

1. One query to fetch students.
2. One additional query for each student's department.

That means:

```text
1 query + 100 queries = 101 queries
```

This is the N+1 query problem.

### Visualisation

```text
         FETCH 100 STUDENTS
                 |
                 v
            ONE QUERY
                 |
       ┌─────────┼─────────┐
       |         |         |
       v         v         v
   DEPARTMENT DEPARTMENT DEPARTMENT
      QUERY      QUERY      QUERY
       |         |          |
       └─────────┴──────────┘
                 |
                 v
          MANY DATABASE CALLS
```

### Why is it bad?

Each query introduces overhead.

When the number of parent records grows, the number of database round trips can increase rapidly.

### Solutions

- Eager loading.
- Joined loading.
- Select-in loading.
- Explicit joins.
- Batch retrieval.
- Carefully designed query projections.

### Engineering lesson

ORM convenience should never replace query-performance understanding.

Always inspect the SQL generated by important ORM operations.

---

# 📊 36. Application and Database Performance Are Different

Suppose an API request takes 2 seconds.

Does that mean PostgreSQL spent 2 seconds executing SQL?

Not necessarily.

The total time may include:

```text
HTTP REQUEST
     |
     v
REQUEST VALIDATION      50 ms
     |
     v
WAIT FOR CONNECTION    800 ms
     |
     v
DATABASE QUERY         200 ms
     |
     v
APPLICATION LOGIC      300 ms
     |
     v
RESPONSE SERIALISATION 100 ms
     |
     v
NETWORK RESPONSE       550 ms
```

Illustrative total:

```text
50 + 800 + 200 + 300 + 100 + 550 = 2000 ms
```

The SQL query itself consumed only 200 milliseconds.

Optimising SQL alone would not solve the largest bottleneck.

This is why application tracing and database monitoring should work together.

---

# 🔐 37. Production Security Checklist

Before deploying an application that connects to PostgreSQL, verify:

| Security control | Requirement |
|---|---|
| Credentials | Stored securely |
| Database role | Least privilege |
| SQL execution | Parameterised |
| Network | Restricted access |
| TLS | Correctly configured |
| Connection pool | Capacity controlled |
| Error handling | Sensitive details hidden from users |
| Logs | No exposed secrets |
| Transactions | Explicitly managed |
| Timeouts | Appropriate limits |
| Migrations | Dedicated execution privileges |
| Backups | Recovery tested |
| Monitoring | Sensitive query data protected |
| Application identity | Properly authenticated and authorised |

---

# 🧪 38. Complete Practical Project — DHritii Student API

Build a small FastAPI application connected to PostgreSQL.

## Project structure

```text
dhritii-student-api/
├── app/
│   ├── main.py
│   ├── database.py
│   ├── dependencies.py
│   ├── models.py
│   ├── schemas.py
│   ├── repositories/
│   │   └── student_repository.py
│   ├── services/
│   │   └── student_service.py
│   └── routers/
│       └── students.py
├── migrations/
├── tests/
│   ├── test_database.py
│   └── test_students.py
├── alembic.ini
├── requirements.txt
└── .gitignore
```

## Required features

### Feature 1 — Database connectivity

Create a PostgreSQL engine and connection pool.

### Feature 2 — Student registration

Create student records using parameterised SQL or SQLAlchemy.

### Feature 3 — Student lookup

Retrieve students using their IDs.

### Feature 4 — Student update

Update student information with appropriate validation.

### Feature 5 — Student deletion

Delete a student while respecting foreign-key relationships.

### Feature 6 — Transaction management

Ensure related database changes succeed or fail together.

### Feature 7 — Connection management

Use a reusable connection pool.

### Feature 8 — Error handling

Handle connection failures and database constraint violations.

### Feature 9 — Migrations

Use Alembic to manage schema evolution.

### Feature 10 — Integration tests

Test against a dedicated PostgreSQL database.

### Feature 11 — Security

Use a dedicated database role and parameterised queries.

### Feature 12 — Observability

Log request identifiers and database operation timings without exposing secrets.

---

# 🧪 39. Independent Experiments

Perform these experiments to develop practical engineering intuition.

## Experiment A — Basic connection

Connect Python to PostgreSQL and execute:

```sql
SELECT current_database();
```

## Experiment B — Parameter binding

Insert and retrieve records using Psycopg parameters.

## Experiment C — Transaction rollback

Execute an INSERT and deliberately raise an exception before commit.

Verify that the inserted row does not persist.

Use a disposable test database.

## Experiment D — Connection pool

Configure a small pool and issue multiple concurrent application requests.

Observe pool utilisation and waiting behaviour.

## Experiment E — SQL injection

Compare an unsafe string-concatenation example with a parameterised implementation.

Perform this only against a disposable test database.

## Experiment F — ORM query inspection

Inspect SQL generated by SQLAlchemy.

Compare it with equivalent manually written SQL.

## Experiment G — N+1 detection

Create a relationship between students and departments.

Compare lazy loading with eager loading.

## Experiment H — Async database access

Build synchronous and asynchronous endpoints.

Compare their behaviour under concurrent I/O-bound workloads.

## Experiment I — Failure handling

Temporarily stop a disposable PostgreSQL server and observe application behaviour.

Restart the server and verify recovery.

## Experiment J — Integration testing

Run database integration tests using an isolated PostgreSQL test database.

---

# 📝 40. AKTU Examination Preparation

## Important theory questions

**Q1. What is a database driver?**

A database driver is software that enables an application to communicate with a database using its supported protocol.

**Q2. What is Psycopg?**

Psycopg is a PostgreSQL adapter for Python.

**Q3. What is SQLAlchemy?**

SQLAlchemy is a Python SQL toolkit and Object Relational Mapper.

**Q4. What is connection pooling?**

Connection pooling is the reuse of established database connections to reduce connection overhead and control resource usage.

**Q5. What is SQL injection?**

SQL injection is a vulnerability in which untrusted input changes the intended structure or meaning of an SQL statement.

**Q6. What is a parameterised query?**

A parameterised query separates SQL structure from supplied values.

**Q7. What is a database cursor?**

A cursor provides an interface for executing SQL statements and retrieving query results.

**Q8. What is transaction management?**

Transaction management controls the execution, commit and rollback of related database operations.

**Q9. Differentiate synchronous and asynchronous database access.**

Synchronous access waits for an operation to complete, while asynchronous access allows the application to suspend waiting work and execute other eligible tasks.

**Q10. What is the repository pattern?**

It is an architectural pattern that encapsulates data-access operations behind a separate interface.

**Q11. What is the N+1 query problem?**

It occurs when retrieving a collection of records triggers additional queries for related data, resulting in excessive database round trips.

**Q12. What is an ORM?**

An Object Relational Mapper maps application objects and classes to relational database structures.

---

# 🧩 41. GATE-Style Conceptual Questions

**Q1.** What component allows Python to communicate with PostgreSQL?

Answer: A PostgreSQL database driver such as Psycopg.

**Q2.** Which Python library commonly manages SQLAlchemy migrations?

Answer: Alembic.

**Q3.** Does connection pooling eliminate query execution costs?

Answer: No.

**Q4.** Does asynchronous execution automatically reduce individual SQL query execution time?

Answer: No.

**Q5.** Which Psycopg placeholder is commonly used for positional parameters?

Answer: `%s`.

**Q6.** Can ordinary value parameters be used to dynamically replace SQL table identifiers?

Answer: No.

**Q7.** What does `fetchone()` return?

Answer: One result row, or `None` if no row remains.

**Q8.** What does a connection pool manage?

Answer: Reusable database connections.

**Q9.** Can a connection fail after the database commits but before the client receives confirmation?

Answer: Yes.

**Q10.** What is the N+1 query problem?

Answer: Excessive additional queries generated while loading related records.

---

# 🧠 42. Knowledge Check

### Question 1

What allows a Python application to communicate with PostgreSQL?

A. CSS  
B. Database driver  
C. HTML  
D. JSON

### Question 2

Which is a PostgreSQL Python driver?

A. Psycopg  
B. Alembic  
C. Grafana  
D. Redis

### Question 3

What is connection pooling?

A. Reusing database connections  
B. Compressing SQL  
C. Deleting old tables  
D. Encrypting indexes

### Question 4

Which is the safe approach for passing user-supplied SQL values?

A. String concatenation  
B. Parameterised queries  
C. Raw interpolation  
D. Shell execution

### Question 5

Which component maps Python classes to relational database structures?

A. ORM  
B. DNS  
C. HTTP  
D. CSS

### Question 6

What does `fetchone()` do?

A. Fetches one result row  
B. Deletes one row  
C. Creates a table  
D. Commits a transaction

### Question 7

What does asynchronous database access primarily help with?

A. Managing I/O waiting efficiently  
B. Automatically creating indexes  
C. Removing SQL constraints  
D. Increasing database storage

### Question 8

Which tool provides an external PostgreSQL connection-pooling service?

A. PgBouncer  
B. pg_dump  
C. Alembic  
D. pg_restore

### Question 9

What is the N+1 query problem?

A. Too many unnecessary related-data queries  
B. Database encryption  
C. Index corruption  
D. Backup failure

### Question 10

Does a successful SQL statement always mean at least one row was modified?

A. Yes  
B. No

**Answer key:** 1-B, 2-A, 3-A, 4-B, 5-A, 6-A, 7-A, 8-A, 9-A, 10-B.

---

# 🏆 43. Independent Engineering Challenges

## Beginner Challenges

1. Install Psycopg.
2. Connect Python to PostgreSQL.
3. Execute `SELECT version()`.
4. Create a cursor.
5. Retrieve query results.
6. Insert a student record.
7. Update a student record.
8. Delete a student record.
9. Use parameterised SQL.
10. Explain connection lifecycle.

## Intermediate Challenges

11. Implement transaction management.
12. Configure a Psycopg connection pool.
13. Calculate total pool capacity across application instances.
14. Build a SQLAlchemy Engine.
15. Define SQLAlchemy models.
16. Create a SQLAlchemy session factory.
17. Integrate PostgreSQL with FastAPI.
18. Implement the repository pattern.
19. Handle connection errors.
20. Implement statement and lock timeouts.

## Advanced Challenges

21. Implement asynchronous PostgreSQL access.
22. Compare sync and async API behaviour.
23. Detect an N+1 query problem.
24. Implement a safe retry strategy.
25. Introduce idempotency for a business operation.
26. Build PostgreSQL integration tests.
27. Configure test database isolation.
28. Implement structured database error logging.
29. Integrate Alembic into the application.
30. Design an application database architecture document.

## Professional Challenge — DHritii Database Integration Layer

Build a reusable database integration layer for DHritii Companion OS.

### Required features

- PostgreSQL driver integration.
- SQLAlchemy engine.
- Connection pooling.
- Database session management.
- Repository layer.
- Service layer.
- FastAPI dependency integration.
- Parameterised SQL.
- Transaction boundaries.
- Async database access where justified.
- Error handling.
- Retry strategy.
- Integration testing.
- Migration integration.
- Monitoring and logging.
- Secure credential management.

### Required evidence

- Database configuration.
- Connection-management implementation.
- CRUD repository.
- Service implementation.
- FastAPI endpoint.
- Migration scripts.
- Integration tests.
- Connection-pool test.
- SQL injection prevention demonstration.
- N+1 query investigation.
- Architecture diagram.
- Operational documentation.

---

# 📋 44. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Database driver | Explain application/database communication |
| Wire protocol | Explain client-server connection stages |
| Psycopg | Connect and execute SQL |
| Cursor | Execute and retrieve results |
| Parameterisation | Implement safe parameterised SQL |
| SQL injection | Explain and prevent injection |
| CRUD integration | Implement application-side CRUD |
| Transactions | Commit and roll back safely |
| Connection lifecycle | Manage connections correctly |
| Connection pooling | Configure a reusable pool |
| Pool capacity | Calculate aggregate connection demand |
| SQLAlchemy | Build an Engine and Session |
| ORM | Map application models to tables |
| FastAPI | Integrate PostgreSQL into an API |
| Async access | Implement asynchronous database operations |
| Repository pattern | Separate data access from business logic |
| Retry handling | Handle transient failures safely |
| Testing | Build database integration tests |
| Observability | Record useful operational information |

### L2 completion standard

You should be able to independently integrate PostgreSQL into a Python backend, manage connections and transactions, write secure database operations, diagnose integration failures and implement an application architecture suitable for a growing system.

---

# 🔗 45. Knowledge Bridge — Module 35

Congratulations! 🎉

You have now connected PostgreSQL to real application architecture. 🐍

You understand drivers, sessions, connection pooling, SQLAlchemy, FastAPI, transaction boundaries, parameterised queries and integration testing. 🧠

But now imagine DHritii receives 50,000 requests in a short period.

The application starts making repeated queries.

Some operations are expensive.

Background workers compete with API requests.

Database connections become a limited resource.

How do we make the entire system handle load reliably? 🤔

That takes us to the next engineering challenge.

## 🚀 Next Module 35 — PostgreSQL Performance Engineering, Benchmarking and Capacity Planning

We will explore:

- Performance engineering fundamentals.
- Workload characterisation.
- Throughput and latency.
- Percentile latency: p50, p95 and p99.
- Benchmarking methodology.
- pgbench.
- Concurrent workloads.
- Connection-pool tuning.
- Query bottleneck analysis.
- CPU, memory and storage capacity.
- Database scaling considerations.
- Load testing.
- Stress testing.
- Performance regression testing.
- Capacity forecasting.
- Bottleneck identification.
- DHritii database performance laboratory.

---

# ❤️ Final Engineering Reminder

A backend application is not simply a collection of API endpoints connected to a database. 🧠

It is a coordinated system of protocols, drivers, connections, transactions, queries, resource management and failure-handling mechanisms. ⚙️

Remember:

1. **Database drivers connect applications to database servers.** 🔌
2. **Psycopg provides PostgreSQL connectivity for Python.** 🐍
3. **SQLAlchemy provides SQL toolkit and ORM capabilities.** 🧱
4. **Alembic manages schema migrations.** 📜
5. **Parameterised queries protect SQL values from injection.** 🛡️
6. **Transactions protect related database operations.** 🔄
7. **Connection pools reuse established connections.** 🏊
8. **Pool capacity must be calculated across all application instances.** 📊
9. **Async programming improves I/O concurrency, not necessarily individual query speed.** ⚡
10. **Repository and service layers separate responsibilities.** 🏗️
11. **Retries require careful idempotency and error classification.** 🔁
12. **Integration tests verify actual database behaviour.** 🧪

And one final engineering truth:

**A beginner celebrates when the database connection works; an engineer starts asking what happens when 10,000 users connect simultaneously, the network disappears, and PostgreSQL restarts in the middle of a transaction.** 😂❤️
