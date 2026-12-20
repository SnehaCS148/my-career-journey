# SQLite L2 — Module 02 🔐
## Database Administration, Connection Management and Security Boundaries 🛡️

> 🏛️ Subject: Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🎯 Tier: A — Deep Engineering  
> 🧠 Level: L2 — Implement  
> 📚 Module: 02 of 05  
> 🐍 Primary language: Python  
> 🏆 Mission: Build a reliable database administration and connection-management layer for real applications.

---

# 1. Welcome to Database Administration 🧠

Imagine you have successfully built a library. 📚

You have books, shelves, tables and a beautiful building. 🏛️

But who manages the library? 🤔

Someone must:

- Open the library. 🚪
- Register new books. 📖
- Maintain records. 📝
- Protect confidential information. 🔐
- Check damaged books. 🩺
- Manage access. 👥
- Maintain the building. 🛠️

A database also needs these responsibilities. 🗄️

Creating a database is only the beginning. 🚀

A real application must manage its database throughout its lifetime. 🔄

That is the purpose of database administration. 🧠

## 1.1 What Is Database Administration? 🎯

Database administration is the process of managing, configuring, maintaining, inspecting and protecting a database system so that applications can use it reliably. 🛡️

For SQLite, administration includes:

- Database initialisation. 🆕
- Database connection management. 🔌
- Database configuration. ⚙️
- File-system access control. 🔐
- Database health inspection. 🩺
- Transaction coordination. 🔄
- Error handling. 🚨
- Backup awareness. 📦
- Maintenance operations. 🧹

Unlike PostgreSQL or MySQL, SQLite normally does not run as a separate database server that you administer through server accounts and network administration interfaces. 🧠

Instead, the application interacts with an embedded database engine, commonly through a database library. 🔌

This changes how administration must be designed. ⚙️

---

# 2. SQLite Administration Architecture 🏗️

Let's visualise the complete relationship. 👀

```text
                 YOUR APPLICATION
                        |
                        v
              APPLICATION SERVICES
                        |
                        v
              DATABASE ACCESS LAYER
                        |
             +----------+----------+
             |                     |
             v                     v
       CONNECTION MANAGER      QUERY MANAGER
             |                     |
             +----------+----------+
                        |
                        v
                 SQLITE CONNECTION
                        |
                        v
                  SQLITE ENGINE
                        |
                        v
                 DATABASE FILE
                        |
                        v
                 OPERATING SYSTEM
```

Think of this architecture as a hospital. 🏥

- The application is the hospital. 🏥
- The database access layer is the reception and coordination system. 🧑🏻‍💻
- The connection manager controls access to the database. 🔌
- The SQLite engine performs database operations. ⚙️
- The operating system controls access to the physical database file. 🔐

Every component has a different responsibility. 🧩

If we mix all responsibilities into one giant Python file, debugging becomes painful. 😂

Our goal is to create a clean and maintainable architecture. 🚀

---

# 3. Database Lifecycle Management 🔄

Before understanding connections, understand the lifecycle of a database. 🧠

A database has a beginning, an active lifetime and an eventual maintenance or retirement process. 📦

## 3.1 The Database Lifecycle

```text
       DATABASE DOES NOT EXIST
                 |
                 v
          INITIALISATION
                 |
                 v
          DATABASE CREATED
                 |
                 v
          CONFIGURATION
                 |
                 v
           APPLICATION USE
                 |
         +-------+-------+
         |               |
         v               v
      NORMAL          ERROR
      OPERATION       OCCURS
         |               |
         |               v
         |          ERROR HANDLING
         |               |
         +-------+-------+
                 |
                 v
          HEALTH INSPECTION
                 |
                 v
          BACKUP / MAINTENANCE
                 |
                 v
           DATABASE RETIRED
```

This is a conceptual lifecycle. 🧠

An application may repeat configuration, health checks and maintenance at different times. 🔄

## 3.2 Database Initialisation 🆕

Initialisation means preparing a database so that an application can use it. ⚙️

It may involve:

1. Checking whether the database file exists. 🔍
2. Creating the required directory. 📁
3. Opening or creating the database. 🗄️
4. Applying connection settings. 🎛️
5. Creating the initial schema. 🧩
6. Checking the schema version. 🔖
7. Verifying database integrity where appropriate. 🩺

Consider this example:

```python
import sqlite3
from pathlib import Path

DATABASE_PATH = Path("data/application.db")


def initialise_database():
    DATABASE_PATH.parent.mkdir(
        parents=True,
        exist_ok=True
    )

    connection = sqlite3.connect(DATABASE_PATH)

    try:
        connection.execute(
            "PRAGMA foreign_keys = ON"
        )

        connection.execute("""
            CREATE TABLE IF NOT EXISTS users (
                id INTEGER PRIMARY KEY,
                username TEXT NOT NULL UNIQUE
            )
        """)

        connection.commit()

    finally:
        connection.close()


if __name__ == "__main__":
    initialise_database()
```

The script prepares the directory, opens the database and creates the initial table. 🚀

## 3.3 Why Use IF NOT EXISTS? 🤔

Consider:

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL
);
```

If the table already exists, SQLite returns an error. 🚨

Now consider:

```sql
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL
);
```

SQLite does not fail merely because the table already exists. 🧠

But remember something important. ⚠️

`IF NOT EXISTS` does not verify that an existing table has the correct structure. 🔍

If the existing table has the wrong columns, the statement does not automatically repair it. 🚨

Schema validation and migrations are separate responsibilities. 🧩

---

# 4. Database Connections — The Most Important Concept of This Module 🔌

Let's understand connections through an everyday example. 😎

Imagine a classroom with one teacher and many students. 🏫

Students need to communicate with the teacher. 👨🏻‍🏫

But they cannot simply shout simultaneously and expect everything to work perfectly. 😂

There must be some coordination. 🧠

A database connection is a communication interface between an application and the database engine. 🔌

## 4.1 What Is a Database Connection? 🎯

A database connection is an object or interface that allows an application to execute database operations and manage transactions. ⚙️

In Python:

```python
import sqlite3

connection = sqlite3.connect("university.db")
```

Here:

- `sqlite3` is the Python module. 🐍
- `connect()` opens a database connection. 🔌
- `connection` is the resulting connection object. 📦

You can use this object to execute SQL statements. 📝

```python
connection.execute("""
    SELECT name
    FROM students
""")
```

The connection also participates in transaction management. 🔄

## 4.2 Connection vs Database File 🧩

Do not confuse these two concepts. ⚠️

| Database file | Database connection |
|---|---|
| Stores persistent database information | Provides access to database operations |
| Exists independently of one connection | Has a lifecycle |
| Usually remains after application exit | Must be closed when no longer needed |
| May be opened by multiple connections | Has its own transaction and configuration state |

Imagine the database file is a house. 🏠

A connection is a door through which an application accesses that house. 🚪

Closing the door does not destroy the house. 😎

Similarly, closing a connection does not normally delete the database file. 🗄️

---

# 5. Opening and Closing Connections 🔓

## 5.1 Opening a Connection

```python
import sqlite3

connection = sqlite3.connect("university.db")
```

The database connection is now available. 🔌

## 5.2 Executing a Query

```python
result = connection.execute(
    "SELECT sqlite_version()"
)

print(result.fetchone())
```

This retrieves the SQLite runtime version associated with the connection. 🔍

## 5.3 Closing a Connection

```python
connection.close()
```

Closing the connection releases its associated resources. 🧹

After closure, trying to execute another statement through that connection raises an error. 🚨

## 5.4 Why Must We Close Connections? 🤔

Imagine leaving 100 doors open in a building even when nobody needs them. 🚪

It wastes resources and creates unnecessary operational complexity. 😵‍💫

Similarly, unclosed database connections can:

- Retain resources. 🧠
- Keep transactions active. 🔄
- Delay lock release. 🔒
- Complicate shutdown. 🚨
- Cause problems during application maintenance. 🛠️

The exact impact depends on the application and the active connection state. ⚙️

**Engineering rule:** Every database connection must have a clearly defined owner and lifecycle. 🎯

---

# 6. Python Context Managers — Safer Resource Management 🐍

Python provides a convenient way to manage resources through context managers. 🧠

Example:

```python
import sqlite3

with sqlite3.connect("university.db") as connection:
    connection.execute("""
        INSERT INTO students (name, age, course)
        VALUES ('Aman', 20, 'CSE')
    """)
```

Now an important detail. ⚠️

The SQLite connection context manager manages transaction completion. 🔄

It commits a successful transaction or rolls it back when an exception occurs. 🛡️

However, it does not automatically close the connection merely because the `with` block ends. ⚠️

This is a common beginner misunderstanding. 🧠

For explicit connection closure, you can use `contextlib.closing`. 🔐

```python
import sqlite3
from contextlib import closing

with closing(
    sqlite3.connect("university.db")
) as connection:

    with connection:
        connection.execute("""
            INSERT INTO students (name, age, course)
            VALUES ('Aman', 20, 'CSE')
        """)
```

Here:

- `closing()` ensures the connection is closed. 🔒
- `with connection` manages the transaction. 🔄

Two different responsibilities are being handled. 🧠

## 6.1 Connection Lifecycle Visualisation

```text
        CREATE CONNECTION
               |
               v
          USE DATABASE
               |
               v
        START TRANSACTION
               |
         +-----+-----+
         |           |
         v           v
       SUCCESS     FAILURE
         |           |
         v           v
       COMMIT      ROLLBACK
         |           |
         +-----+-----+
               |
               v
        CLOSE CONNECTION
               |
               v
         RELEASE RESOURCES
```

This is the lifecycle we want to understand and implement. 🏆

---

# 7. Connection Configuration — Every Connection Has Responsibilities ⚙️

Remember Module 01 and SQLite PRAGMAs? 🎛️

Now we will use those settings as part of connection-management engineering. 🔬

Some settings apply to individual connections, while others affect database-wide behaviour or persist differently. ⚠️

## 7.1 Enable Foreign Keys

```python
connection.execute(
    "PRAGMA foreign_keys = ON"
)
```

Why? 🤔

Because a connection may otherwise permit operations that violate foreign-key relationships when enforcement is disabled. 🚨

For example:

```text
DEPARTMENTS
-----------
id = 1
name = CSE

STUDENTS
--------
id = 101
name = Aman
department_id = 99
```

If department 99 does not exist, the student record violates the intended relationship. 🔗

Foreign-key enforcement helps prevent this inconsistency. 🛡️

Verify:

```python
enabled = connection.execute(
    "PRAGMA foreign_keys"
).fetchone()[0]

print(enabled)
```

A result of `1` means enforcement is enabled for that connection. 🔐

## 7.2 Configure Busy Timeout

```python
connection.execute(
    "PRAGMA busy_timeout = 5000"
)
```

This allows SQLite to wait for certain lock-contention situations before returning a busy error. ⏳

It is not a magic solution for all concurrency problems. ⚠️

A transaction that holds a lock for too long can still create operational problems. 🚨

## 7.3 Configure WAL Mode

```python
mode = connection.execute(
    "PRAGMA journal_mode = WAL"
).fetchone()[0]

print("Journal mode:", mode)
```

WAL is generally a database-level journal-mode setting, not simply a private preference of one connection. 🧠

It changes how transactions interact with the database's write-ahead log. 📝

We will use it in later concurrency and reliability experiments. 🔬

## 7.4 Build a Connection Configuration Function

```python
import sqlite3
from pathlib import Path

DATABASE_PATH = Path("data/application.db")


def create_connection():
    DATABASE_PATH.parent.mkdir(
        parents=True,
        exist_ok=True
    )

    connection = sqlite3.connect(
        DATABASE_PATH,
        timeout=5.0
    )

    connection.execute(
        "PRAGMA foreign_keys = ON"
    )

    connection.execute(
        "PRAGMA busy_timeout = 5000"
    )

    return connection
```

Now the application has one central connection-creation function. 🧠

Instead of scattering configuration commands throughout the project, we have one controlled location. 🎯

---

# 8. Connection Reuse and Connection-Per-Operation Patterns 🔄

Now let's explore an important design decision. 🧠

Should an application open a new database connection for every operation, or reuse existing connections? 🤔

There is no universal answer. ⚖️

It depends on application architecture, workload, transaction ownership and threading model. 🏗️

## 8.1 Connection Per Operation

Imagine:

```text
REQUEST 1
   |
   v
OPEN CONNECTION
   |
   v
EXECUTE QUERY
   |
   v
CLOSE CONNECTION
```

Then another request repeats the process. 🔄

Example:

```python
import sqlite3

def get_student(student_id):
    with sqlite3.connect("university.db") as connection:
        return connection.execute(
            """
            SELECT id, name
            FROM students
            WHERE id = ?
            """,
            (student_id,)
        ).fetchone()
```

Advantages:

- Clear resource ownership. 🧠
- Simple isolation between operations. 🔐
- Reduced risk of accidentally sharing transaction state. 🛡️

Disadvantages:

- Repeated connection setup. 🔄
- Potential overhead under high request volumes. ⏱️
- More complicated coordination if a workflow spans multiple operations. 🧩

## 8.2 Reusing a Connection

```python
import sqlite3

connection = sqlite3.connect("university.db")

try:
    connection.execute(
        "SELECT COUNT(*) FROM students"
    )

    connection.execute(
        "SELECT COUNT(*) FROM departments"
    )

finally:
    connection.close()
```

One connection performs multiple operations. 🔌

Advantages:

- Fewer connection creations. ⚙️
- Convenient for related database operations. 🧩
- Can preserve transaction context across operations. 🔄

Disadvantages:

- Requires careful ownership. 🔐
- Long-lived transactions can cause problems. 🚨
- Shared use across threads requires careful design. 🧵

## 8.3 Which Pattern Should We Use? 🎯

For small Python applications, a connection-per-unit-of-work approach is often a practical starting point. 🐍

A unit of work means a logically related set of database operations that should share a transaction boundary. 🧠

For example, transferring money between two accounts should be treated as one unit of work. 🏦

We should not commit the debit separately from the credit. 🚨

---

# 9. Connection Pooling — Do We Need It for SQLite? 🤔

Connection pooling means maintaining a managed collection of reusable database connections. 📦

Instead of creating a new connection every time, an application borrows an existing connection and returns it when finished. 🔄

Visualise it:

```text
             APPLICATION REQUESTS
                 |   |   |
                 v   v   v
             CONNECTION POOL
                 |
       +---------+---------+
       |         |         |
       v         v         v
    CONN A    CONN B    CONN C
       |         |         |
       +---------+---------+
                 |
                 v
            SQLITE FILE
```

This is a conceptual illustration of pooling. 🧠

## 9.1 Is Pooling Always Necessary? ⚠️

No. 😎

SQLite is embedded, so opening a connection is not equivalent to creating a new remote database-server session over a network. 🔌

For many small applications, a simple and disciplined connection-per-operation approach is sufficient. 🧠

A custom pool may add complexity without delivering meaningful benefits. ⚖️

## 9.2 When Might Managed Reuse Help? 🤔

- Applications with many controlled workers. 👥
- Frameworks with defined request lifecycles. 🌐
- Workloads where connection setup is measured as a meaningful cost. 📊
- Applications requiring explicit resource coordination. 🔐

## 9.3 Important SQLite Limitation

A connection pool does not make SQLite support multiple simultaneous writers to the same database file. ⚠️

SQLite still serialises writes. 🔒

More connections do not automatically mean more write throughput. 🧠

Remember this before designing a complicated pool. 😂

---

# 10. Threading and Connection Ownership 🧵

Now we enter an important software-engineering concept. 🔬

Imagine two workers trying to use the same notebook simultaneously. 📓

One writes a sentence while the other erases it. 😵‍💫

Without coordination, the result can become unpredictable. 🚨

Database connections also need clear ownership rules. 🧠

## 10.1 Python SQLite Thread Check

By default, Python's SQLite connection commonly enforces a thread-affinity rule. 🔐

A connection created in one thread cannot simply be used from another thread when `check_same_thread=True`. ⚠️

Example:

```python
import sqlite3

connection = sqlite3.connect(
    "university.db"
)
```

The default is:

```python
check_same_thread=True
```

If another thread tries to use the same connection, Python can raise a `ProgrammingError`. 🚨

## 10.2 A Safer Starting Pattern

Create a separate connection in each worker thread. 🧵

Conceptually:

```text
             MAIN THREAD
                  |
          +-------+-------+
          |               |
          v               v
       THREAD A        THREAD B
          |               |
          v               v
      CONNECTION A    CONNECTION B
          |               |
          +-------+-------+
                  |
                  v
              SQLITE FILE
```

This separates connection ownership. 🧠

However, it does not eliminate SQLite's database-level write coordination. ⚠️

## 10.3 What About check_same_thread=False? 🤔

Python allows:

```python
connection = sqlite3.connect(
    "university.db",
    check_same_thread=False
)
```

This disables Python's default thread-affinity check. ⚙️

But it does not automatically make arbitrary concurrent access safe. 🚨

Your application must still coordinate operations, transaction boundaries and connection use correctly. 🔐

The SQLite library's threading mode and the Python wrapper's behaviour also matter. 🧠

**Engineering recommendation:** Prefer one connection per worker or a clearly synchronised connection owner unless you have a well-tested reason to share a connection. 🎯

---

# 11. SQLite Security Model — Who Protects the Database? 🛡️

Now we reach one of the biggest differences between SQLite and traditional server databases. 🧠

In PostgreSQL, an administrator can create database roles and grant permissions. 🔐

For example:

```sql
CREATE ROLE analyst;
GRANT SELECT ON students TO analyst;
```

SQLite does not provide an equivalent built-in server-account and role system. ⚠️

Why? 🤔

Because SQLite normally runs inside the application process. 🧩

There is no separate SQLite server account system managing remote client identities. 🧠

## 11.1 SQLite Security Architecture

```text
             APPLICATION
                  |
                  v
          APPLICATION AUTH
                  |
                  v
          APPLICATION LOGIC
                  |
                  v
             SQLITE API
                  |
                  v
           DATABASE FILE
                  |
                  v
          OPERATING SYSTEM
             PERMISSIONS
```

Security responsibilities are distributed across these layers. 🔐

## 11.2 Security Responsibility Table

| Security area | Primary responsibility |
|---|---|
| User authentication | Application |
| Business-level authorisation | Application |
| SQL injection prevention | Application query design |
| Database file access | Operating system |
| Directory permissions | Operating system |
| Encryption key protection | Application and encryption solution |
| Database integrity | SQLite and application constraints |
| Backup protection | Application and operating system |

This distinction is fundamental. 🧠

---

# 12. Operating-System File Permissions 🔐

Imagine your database contains private user notes. 📝

If another user on the machine can freely copy the database file, your application login screen may not protect those notes. 🚨

Why? 🤔

Because that person can potentially access the database file outside your application. ⚠️

## 12.1 Linux Permission Basics 🐧

Inspect:

```bash
ls -l data/application.db
```

Example:

```text
-rw-r--r-- 1 user user 16384 application.db
```

This is illustrative output. 📌

The permission section describes access for:

- File owner. 👤
- Group. 👥
- Other users. 🌍

You can restrict access:

```bash
chmod 600 data/application.db
```

This normally gives read and write permission to the owner only. 🔐

But remember: the database's containing directory also matters. 🧠

A user needs suitable directory permissions to access files inside it. 📁

## 12.2 Windows Permissions 🪟

Windows uses Access Control Lists (ACLs) to manage file and directory permissions. 🔐

You can inspect permissions through PowerShell:

```powershell
Get-Acl .\data\application.db
```

To inspect directory permissions:

```powershell
Get-Acl .\data
```

Restrict access through appropriate Windows security settings or administrative tooling. 🛡️

Do not blindly replace inherited permissions on system or shared directories. ⚠️

---

# 13. SQL Injection — One of the Most Important Application Security Problems 🚨

Let's understand this through a login example. 😈

Suppose an application asks for a username. 👤

The developer writes:

```python
username = input("Username: ")

query = (
    "SELECT * FROM users "
    "WHERE username = '" + username + "'"
)
```

What is the problem? 🤔

The application directly inserts user-provided text into SQL syntax. 🚨

A malicious user may provide input that changes the meaning of the SQL statement. 🧨

This is called SQL injection. 🔥

## 13.1 Unsafe Query

```python
username = input("Username: ")

query = f"""
    SELECT *
    FROM users
    WHERE username = '{username}'
"""

connection.execute(query)
```

The problem is not that f-strings are inherently dangerous. ⚠️

The problem is using untrusted input as part of SQL syntax. 🧠

## 13.2 Safe Parameterised Query

```python
username = input("Username: ")

result = connection.execute(
    """
    SELECT *
    FROM users
    WHERE username = ?
    """,
    (username,)
)

user = result.fetchone()
```

The `?` placeholder represents a value parameter. 🔐

Python's SQLite interface binds the supplied value separately from the SQL statement text. 🧠

The input is treated as data rather than executable SQL syntax. 🛡️

## 13.3 Visual Difference

```text
UNSAFE
------
User Input
    |
    v
String Concatenation
    |
    v
SQL Statement
    |
    v
Database


SAFE
----
SQL Template
    |
    +---------+
              |
User Input    |
    |         |
    v         v
Parameter Binding
    |
    v
Database
```

The safe approach separates SQL structure from user-provided values. 🔐

## 13.4 Parameterise Every Value

Example:

```python
connection.execute(
    """
    INSERT INTO users (username, email)
    VALUES (?, ?)
    """,
    ("aman", "aman@example.com")
)
```

For multiple rows:

```python
users = [
    ("aman", "aman@example.com"),
    ("riya", "riya@example.com"),
    ("dev", "dev@example.com")
]

connection.executemany(
    """
    INSERT INTO users (username, email)
    VALUES (?, ?)
    """,
    users
)
```

This is safer and easier to maintain. 🧠

## 13.5 Can We Parameterise Table Names? 🤔

Ordinary SQL parameters represent values, not arbitrary SQL identifiers. ⚠️

For example, this does not work as intended:

```python
connection.execute(
    "SELECT * FROM ?",
    ("students",)
)
```

For dynamic table names, use a strict allowlist. 🔐

```python
ALLOWED_TABLES = {
    "students",
    "departments"
}


def get_table_count(connection, table_name):
    if table_name not in ALLOWED_TABLES:
        raise ValueError("Invalid table name")

    query = f"SELECT COUNT(*) FROM {table_name}"

    return connection.execute(query).fetchone()[0]
```

Here, the identifier comes from a controlled allowlist rather than arbitrary user input. 🛡️

---

# 14. Database Encryption — Does SQLite Encrypt Data Automatically? 🔑

Short answer: not by default. ⚠️

SQLite's standard database file format does not automatically provide transparent encryption for all database contents. 🔐

This means that someone with sufficient access to the file may be able to inspect its contents using suitable tools. 🚨

## 14.1 Encryption Options

Some available approaches include:

- SQLite Encryption Extension (SEE). 🔐
- SQLCipher. 🛡️
- Application-level encryption for selected fields. 🔑
- Operating-system or storage-level encryption. 💻

These approaches have different security properties and operational trade-offs. ⚖️

## 14.2 Database Encryption vs Field Encryption

Imagine a database contains:

```text
users
-----
id
username
email
medical_notes
```

Whole-database encryption protects the database file when it is accessed without the necessary decryption capability. 🔐

Field-level encryption can protect selected sensitive values independently. 🧩

However, application-level encryption affects searching, indexing and query capabilities. ⚠️

For example, encrypted values may not support ordinary equality searches unless the encryption design specifically supports that operation. 🧠

## 14.3 Important Key Management Rule 🔑

Encryption is only as strong as its key-management process. 🛡️

Avoid storing the encryption key beside the encrypted database in the same unprotected location. 🚨

A practical design may use operating-system credential storage or a dedicated secure key-management mechanism. 🔐

---

# 15. Extension Loading — A Security Boundary 🧩

SQLite supports loadable extensions in suitable builds and configurations. ⚙️

Extensions can add capabilities beyond the core database engine. 🚀

But loading arbitrary extensions can introduce security risks. 🚨

Imagine allowing an unknown executable program to run inside a process that handles sensitive information. 😵‍💫

That is why extension loading must be controlled. 🔐

Python provides extension-loading interfaces, but availability depends on how Python and SQLite were built. 📦

Example:

```python
import sqlite3

connection = sqlite3.connect("university.db")

try:
    connection.enable_load_extension(False)
except sqlite3.Error as error:
    print("Extension control unavailable:", error)

connection.close()
```

The exact support depends on the runtime. 📌

Never load an untrusted extension simply because someone provided a file and said it was useful. 😂

---

# 16. Database Health Inspection — Become a Database Doctor 🩺

Now imagine your application reports:

```text
Database operation failed.
```

You need to investigate. 🔍

You cannot simply restart everything and hope for the best. 😂

A database health inspector can help you understand the condition of the database. 🧠

## 16.1 Important Health Checks

| Check | Purpose |
|---|---|
| SQLite runtime version | Identify runtime compatibility |
| Journal mode | Understand journaling configuration |
| Foreign-key status | Verify connection enforcement |
| Page size | Inspect database page configuration |
| Page count | Inspect allocated database pages |
| Integrity check | Validate structural integrity |
| Foreign-key check | Detect referential violations |
| File existence | Confirm expected database path |
| File permissions | Check access configuration |

## 16.2 Build a Health Inspector

Create:

```text
database_health.py
```

Code:

```python
import sqlite3
from pathlib import Path

DATABASE_PATH = Path("data/application.db")


def inspect_database():
    if not DATABASE_PATH.exists():
        print("Database file does not exist.")
        return

    connection = sqlite3.connect(DATABASE_PATH)

    try:
        print("\nDATABASE HEALTH REPORT")
        print("=" * 40)

        print(
            "SQLite version:",
            sqlite3.sqlite_version
        )

        print(
            "Database:",
            DATABASE_PATH.resolve()
        )

        checks = {
            "journal_mode": "PRAGMA journal_mode",
            "foreign_keys": "PRAGMA foreign_keys",
            "page_size": "PRAGMA page_size",
            "page_count": "PRAGMA page_count",
            "busy_timeout": "PRAGMA busy_timeout"
        }

        for name, query in checks.items():
            result = connection.execute(query).fetchone()
            print(f"{name}: {result[0]}")

        integrity = connection.execute(
            "PRAGMA integrity_check"
        ).fetchall()

        print("Integrity check:", integrity)

        foreign_key_errors = connection.execute(
            "PRAGMA foreign_key_check"
        ).fetchall()

        print(
            "Foreign-key violations:",
            foreign_key_errors
        )

    except sqlite3.Error as error:
        print("Health inspection failed:", error)

    finally:
        connection.close()


if __name__ == "__main__":
    inspect_database()
```

Run:

```bash
python database_health.py
```

This provides a useful initial inspection report. 📊

## 16.3 Understand the Difference Between Health and Availability 🧠

A database can pass an integrity check but still be temporarily unavailable to your application because of locking or file-permission problems. ⚠️

Similarly, a database can be available while containing application-level data errors. 🚨

Therefore:

**Structural integrity, operational availability and business-data correctness are different dimensions.** 🎯

---

# 17. WAL and Database-Related Files 📝

Let's revisit WAL from an operational perspective. 🔬

When SQLite uses Write-Ahead Logging, additional files may appear alongside the database. 📁

Example:

```text
data/
|
+-- application.db
+-- application.db-wal
+-- application.db-shm
```

## 17.1 What Are These Files? 🤔

| File | Purpose |
|---|---|
| `application.db` | Main database file |
| `application.db-wal` | Write-Ahead Log |
| `application.db-shm` | Shared-memory coordination structure |

The WAL contains committed changes that may not yet have been checkpointed into the main database file. 📝

The SHM file coordinates access to the WAL and can be reconstructed. 🧠

## 17.2 Should You Delete These Files Manually? 🚨

No. 😭

Never casually delete WAL or SHM files while a database is in use. ⚠️

SQLite manages their lifecycle. 🔐

Deleting or manipulating them outside SQLite's normal procedures can cause data loss or database problems. 🚨

## 17.3 Checkpointing Awareness

SQLite periodically transfers suitable committed WAL content into the main database file through checkpointing. 🔄

You can inspect or request a checkpoint:

```sql
PRAGMA wal_checkpoint(PASSIVE);
```

Other checkpoint modes include:

- PASSIVE. 🟢
- FULL. 🔵
- RESTART. 🟠
- TRUNCATE. 🔴

Their behaviour differs, particularly regarding waiting and WAL-file truncation. 🧠

We will investigate checkpoint operations in more depth during later reliability and operations modules. 🚀

---

# 18. Error Handling — Build Applications That Do Not Collapse 🚨

Every application encounters errors. ⚠️

The difference between beginner and professional software is how those errors are handled. 🧠

Consider:

```python
connection = sqlite3.connect("application.db")

connection.execute(
    "SELECT * FROM unknown_table"
)
```

This produces an error because the table does not exist. 🚨

A robust application should handle database errors deliberately. 🔐

## 18.1 SQLite Exception Hierarchy

Python exposes several SQLite-related exceptions. 🐍

Important examples include:

| Exception | Typical meaning |
|---|---|
| `sqlite3.Error` | Base SQLite database error |
| `sqlite3.DatabaseError` | Database-related error |
| `sqlite3.IntegrityError` | Integrity constraint violation |
| `sqlite3.OperationalError` | Operational problem |
| `sqlite3.ProgrammingError` | Programming or API usage error |
| `sqlite3.InterfaceError` | Interface-related error |

The precise exception depends on the failure. 🔍

## 18.2 Handle Integrity Errors

```python
import sqlite3

connection = sqlite3.connect("university.db")

try:
    connection.execute("""
        INSERT INTO students (id, name)
        VALUES (1, 'Aman')
    """)

    connection.commit()

except sqlite3.IntegrityError as error:
    connection.rollback()
    print("Integrity problem:", error)

except sqlite3.Error as error:
    connection.rollback()
    print("Database problem:", error)

finally:
    connection.close()
```

The integrity exception may occur because of duplicate keys, missing required values or other constraint violations. 🔐

## 18.3 Why Rollback Matters

Imagine transferring ₹500 from account A to account B. 🏦

You subtract ₹500 from A. 💸

Then the second operation fails before adding ₹500 to B. 🚨

Without a transaction, the data could become inconsistent. 😵‍💫

Rollback allows the application to undo the incomplete transaction. 🔄

We will implement more advanced transaction engineering in Module 04. 🚀

---

# 19. SQLite Error: Database Is Locked 🔒

This is one of the most important practical problems you will encounter. 🧠

Imagine two application components trying to write to the same SQLite database. 👥

```text
          CONNECTION A
                |
                v
          START WRITE
                |
                v
         HOLDS WRITE LOCK
                |
                |
          CONNECTION B
                |
                v
          REQUEST WRITE
                |
                v
          WAIT OR FAIL
```

SQLite supports concurrent readers in many circumstances, but only one writer can modify a particular database file at a time. ⚠️

A second writer may wait or receive a busy error depending on the situation and timeout configuration. ⏳

## 19.1 Example Experiment

Create:

```python
import sqlite3

connection_a = sqlite3.connect(
    "locking_lab.db",
    timeout=1
)

connection_b = sqlite3.connect(
    "locking_lab.db",
    timeout=1
)

connection_a.execute("""
    CREATE TABLE IF NOT EXISTS tasks (
        id INTEGER PRIMARY KEY,
        title TEXT
    )
""")

connection_a.commit()

connection_a.execute("BEGIN IMMEDIATE")

connection_a.execute("""
    INSERT INTO tasks (title)
    VALUES ('Task from A')
""")

try:
    connection_b.execute("""
        INSERT INTO tasks (title)
        VALUES ('Task from B')
    """)

    connection_b.commit()

except sqlite3.OperationalError as error:
    print("Connection B encountered:", error)

finally:
    connection_a.rollback()
    connection_a.close()
    connection_b.close()
```

The exact observed error depends on the environment and SQLite state. 🔍

The experiment demonstrates write-lock contention rather than guaranteeing one specific error message. 🧠

## 19.2 What Is SQLITE_BUSY? 🚦

`SQLITE_BUSY` commonly indicates that an operation cannot proceed because another connection or process is holding a conflicting lock. 🔒

## 19.3 What Is SQLITE_LOCKED? 🔐

`SQLITE_LOCKED` indicates a locking conflict that generally involves a different class of locking condition, such as shared-cache table locking. 🧠

Do not treat these codes as interchangeable. ⚠️

The correct debugging strategy depends on the underlying cause. 🔍

## 19.4 How Should We Respond? 🛠️

1. Identify which operation failed. 🔍
2. Check whether another transaction is active. 🧠
3. Investigate long-running writes. ⏳
4. Verify connection ownership. 🔌
5. Check journal mode. 📝
6. Review busy-timeout configuration. ⚙️
7. Consider bounded retry logic where appropriate. 🔄
8. Fix the underlying transaction design. 🛡️

Do not simply increase the timeout indefinitely. 😂

A badly designed transaction can still block other work. 🚨

---

# 20. Retry Logic — How to Handle Temporary Busy Conditions 🔄

Sometimes a database operation fails because another writer temporarily holds a lock. ⏳

A carefully bounded retry can be appropriate for operations that are safe to retry. 🧠

Example:

```python
import sqlite3
import time


def insert_task(database_path, title, attempts=3):
    for attempt in range(attempts):
        try:
            with sqlite3.connect(
                database_path,
                timeout=1
            ) as connection:

                connection.execute("""
                    INSERT INTO tasks (title)
                    VALUES (?)
                """, (title,))

            return True

        except sqlite3.OperationalError as error:
            if "locked" not in str(error).lower():
                raise

            if attempt == attempts - 1:
                raise

            time.sleep(0.2 * (attempt + 1))

    return False
```

This is an educational starting example. 🧪

A production retry policy should inspect SQLite error codes rather than relying only on matching error-message text. 🔍

It should also use an appropriate overall deadline and account for whether the operation is safe to repeat. 🔐

For example, retrying an operation that sends money twice without idempotency protection is dangerous. 🚨

---

# 21. Build a Database Manager — Combine What We Have Learned 🏗️

Now let's create a small reusable database manager. 😎

Create:

```text
database_manager.py
```

Code:

```python
import sqlite3
from pathlib import Path
from contextlib import closing


class DatabaseManager:

    def __init__(self, database_path):
        self.database_path = Path(database_path)

    def initialise(self):
        self.database_path.parent.mkdir(
            parents=True,
            exist_ok=True
        )

        with closing(self.connect()) as connection:
            with connection:
                connection.execute("""
                    CREATE TABLE IF NOT EXISTS users (
                        id INTEGER PRIMARY KEY,
                        username TEXT NOT NULL UNIQUE
                    )
                """)

    def connect(self):
        connection = sqlite3.connect(
            self.database_path,
            timeout=5
        )

        connection.execute(
            "PRAGMA foreign_keys = ON"
        )

        connection.execute(
            "PRAGMA busy_timeout = 5000"
        )

        return connection

    def create_user(self, username):
        with closing(self.connect()) as connection:
            with connection:
                connection.execute("""
                    INSERT INTO users (username)
                    VALUES (?)
                """, (username,))

    def get_users(self):
        with closing(self.connect()) as connection:
            return connection.execute("""
                SELECT id, username
                FROM users
                ORDER BY id
            """).fetchall()

    def health_check(self):
        with closing(self.connect()) as connection:
            return connection.execute(
                "PRAGMA integrity_check"
            ).fetchall()


if __name__ == "__main__":
    database = DatabaseManager(
        "data/application.db"
    )

    database.initialise()

    database.create_user("aman")

    print("Users:", database.get_users())

    print(
        "Health:",
        database.health_check()
    )
```

Run:

```bash
python database_manager.py
```

You have now created a reusable database-management component. 🥳

## 21.1 Understand the Architecture

```text
            APPLICATION
                 |
                 v
          DatabaseManager
                 |
       +---------+---------+
       |         |         |
       v         v         v
   initialise  connect   health_check
       |         |         |
       |         v         |
       |    CONNECTION     |
       |         |         |
       +---------+---------+
                 |
                 v
              SQLITE
                 |
                 v
           DATABASE FILE
```

This is a small foundation, not a complete production database framework. 📌

It does not yet provide advanced migration handling, structured logging, connection observability or comprehensive concurrency controls. ⚠️

Those responsibilities will be developed throughout L2. 🚀

---

# 22. Practical Laboratory — Database Administration Lab 🧪

Now it is time to move from reading to doing. 😈

Create a project:

```text
sqlite-labs/
└── module-02/
    ├── data/
    ├── scripts/
    ├── experiments/
    ├── reports/
    └── README.md
```

## Lab 01 — Database Lifecycle 🗄️

**Objective:** Implement database creation, initialisation and safe closure. 🧠

Tasks:

1. Create a database directory. 📁
2. Create a database file. 🆕
3. Create two related tables. 🧩
4. Enable foreign keys. 🔗
5. Insert sample records. 📝
6. Close the connection. 🔒
7. Reopen the database and verify persistence. 🔍

**Expected evidence:** Database file and working initialisation script. 🏆

## Lab 02 — Connection Management 🔌

**Objective:** Understand connection ownership and lifecycle. 🧠

Tasks:

1. Create a connection. 🔌
2. Execute a SELECT query. 🔍
3. Execute an INSERT query. ➕
4. Commit the transaction. 🔄
5. Close the connection. 🔒
6. Attempt to reuse the closed connection. 🚨
7. Observe the resulting exception. 🧪

**Expected evidence:** A short experiment report. 📄

## Lab 03 — Security Testing 🛡️

**Objective:** Understand SQL injection and parameterised queries. 🔐

Tasks:

1. Create a users table. 👤
2. Implement an unsafe query for demonstration only. ⚠️
3. Observe why direct SQL concatenation is dangerous. 🔍
4. Replace it with a parameterised query. 🛡️
5. Test unusual input values. 🧪
6. Document the difference. 📝

**Expected evidence:** Secure query implementation and security report. 🏆

## Lab 04 — Connection Contention 🔒

**Objective:** Understand how multiple connections interact. 👥

Tasks:

1. Open two connections. 🔌
2. Start a write transaction on connection A. 📝
3. Attempt a conflicting write from connection B. 🚨
4. Observe the outcome. 🔍
5. Commit or roll back connection A. 🔄
6. Retry connection B's operation. 🧪
7. Record the behaviour. 📊

**Expected evidence:** A connection-contention experiment report. 🏆

## Lab 05 — Database Health Inspector 🩺

**Objective:** Build an automated database health utility. 🧠

Your script must inspect:

- Database existence. 📁
- SQLite runtime version. 🔍
- Journal mode. 📝
- Foreign-key setting. 🔗
- Page size. 📏
- Page count. 📦
- Integrity check. 🩺
- Foreign-key violations. 🔐

**Expected evidence:** A generated health report. 📄

---

# 23. Industry Case Study — DHritii Database Access Architecture 🧠

Imagine DHritii Companion OS has several modules that need local data. 📱

For example:

- Learning module. 🎓
- Notes module. 📝
- Task module. 📌
- User preferences. ⚙️
- Offline synchronisation module. 🌐

Should every module create its own completely uncontrolled database connection? 🤔

That would make configuration, testing and maintenance harder. 😵‍💫

A better approach is to define clear database-access responsibilities. 🧠

## Proposed Architecture

```text
                DHRITII COMPANION OS
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
    LEARNING           NOTES             TASKS
     MODULE            MODULE            MODULE
       |                 |                 |
       +-----------------+-----------------+
                         |
                         v
                DATABASE ACCESS LAYER
                         |
              +----------+----------+
              |                     |
              v                     v
        CONNECTION              QUERY AND
        MANAGEMENT              TRANSACTION
              |                 MANAGEMENT
              +----------+----------+
                         |
                         v
                    SQLITE ENGINE
                         |
                         v
                    LOCAL DATABASE
```

This is a proposed architecture for learning and design, not a statement about the current implementation of DHritii. 📌

## Engineering Responsibilities 🎯

| Component | Responsibility |
|---|---|
| Learning module | Learning-related application logic |
| Notes module | Note-related application logic |
| Database access layer | Controlled persistence interfaces |
| Connection manager | Connection creation and lifecycle |
| Query layer | Safe SQL execution |
| SQLite engine | Database operations |
| Operating system | File access control |

The application should not allow arbitrary modules to manipulate database files without a defined policy. 🔐

---

# 24. Common Engineering Mistakes 🚨

| Mistake | Why it is problematic | Better approach |
|---|---|---|
| Never closing connections | Resources and transactions may remain active | Define clear connection ownership |
| Sharing one connection carelessly | Transaction and thread-safety problems | Use controlled ownership |
| Assuming SQLite has database roles | Misunderstands SQLite security architecture | Implement application authorisation |
| Concatenating SQL input | SQL injection risk | Parameterised queries |
| Assuming busy timeout fixes locking | It does not remove conflicting transactions | Investigate transaction design |
| Deleting WAL files manually | May damage active database operations | Let SQLite manage them |
| Treating integrity check as complete security | Structural health is not access protection | Use layered security |
| Assuming all PRAGMAs are connection-local | Configuration scope differs | Understand each PRAGMA |
| Retrying every failed operation | Can repeat unsafe operations | Use bounded and safe retries |
| Assuming pooling increases writer count | SQLite still serialises writes | Design for its concurrency model |

---

# 25. AKTU and GATE Preparation 🎓

## Short-answer questions 📝

1. Define database connection. 🔌
2. What is database lifecycle management? 🔄
3. Explain the purpose of connection closure. 🔒
4. What is SQL injection? 🚨
5. What is a parameterised query? 🔐
6. Explain the purpose of foreign-key enforcement. 🔗
7. What is `SQLITE_BUSY`? ⏳
8. What is database integrity checking? 🩺
9. Explain SQLite's file-based security model. 🛡️
10. What is a database connection pool? 📦

## Long-answer questions 📚

1. Explain SQLite database administration architecture. 🏗️
2. Describe database connection lifecycle management with a diagram. 🔌
3. Discuss SQL injection and its prevention with examples. 🔐
4. Explain SQLite security boundaries and operating-system permissions. 🛡️
5. Discuss SQLite concurrency problems and busy-error handling. 🔒
6. Explain database health inspection and integrity verification. 🩺

## GATE-oriented conceptual questions 🧠

- What is the relationship between transactions and connection lifecycle? 🔄
- Why does a database connection have its own transaction state? 🔍
- Why does parameter binding prevent SQL injection? 🔐
- Why does increasing the number of connections not guarantee higher write throughput in SQLite? 📊
- How are database-file permissions different from application-level authorisation? 🛡️

---

# 26. Module 02 Mastery Checklist 🏆

| Competency | Required evidence |
|---|---|
| Database lifecycle | Working initialisation system |
| Connection management | Safe open/use/close implementation |
| Transaction awareness | Commit and rollback experiments |
| Connection configuration | Verified PRAGMA settings |
| Connection ownership | Documented design |
| Threading awareness | Connection ownership experiment |
| SQL injection prevention | Parameterised queries |
| Security architecture | File-permission and application-authorisation understanding |
| Error handling | Controlled exception handling |
| Busy conditions | Two-connection contention experiment |
| Health inspection | Working database health utility |
| Database manager | Reusable Python component |

## Mastery Rule 🎯

You should be able to explain why every connection exists, who owns it, when it closes and what happens when an operation fails. 🧠

You should also be able to explain how application security differs from operating-system database-file security. 🔐

Reading the module is not sufficient evidence of implementation mastery. ⚠️

---

# 27. Knowledge Bridge — What Comes Next? 🌉

We can now create databases, manage connections, inspect their health and establish security boundaries. 🧠

But there is another major challenge. 🤔

**How do we design the actual database structure that our application will use?** 🧩

Imagine building a university management system. 🎓

We need to decide:

- What tables should exist? 🗄️
- Which columns should they contain? 📝
- How should students connect to departments? 🔗
- Which values should be unique? 🔐
- Which data should be mandatory? 🚫
- Which indexes should exist? 🌳
- How should the schema evolve when requirements change? 🔄

These are schema-engineering questions. 🧠

Our next mission is:

## MODULE 03 — SCHEMA, DATA MODELLING, CONSTRAINTS AND DATABASE IMPLEMENTATION 🧩

We will build a proper relational database, implement constraints, create indexes, work with advanced SQLite structures and introduce schema migrations. 🚀

---

# FINAL MESSAGE ❤️

A database is not just a file that stores information. 🗄️

It is a system that needs controlled access, predictable configuration, integrity protection and careful lifecycle management. 🔐

Today you learned to think beyond SQL statements and look at the complete application-to-database relationship. 🧠

That is the transition from writing queries to engineering database-backed software. 😎

**SQLite L2 — Module 02: COMPLETE AS LEARNING MATERIAL.** 🏆

**Practical mastery: Pending your laboratory execution and verification.** 🧪
