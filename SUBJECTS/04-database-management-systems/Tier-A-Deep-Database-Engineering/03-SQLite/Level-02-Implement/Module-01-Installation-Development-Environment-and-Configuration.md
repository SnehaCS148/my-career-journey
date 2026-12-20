# SQLite L2 — Module 01 🧰
## Installation, Development Environment and Configuration ⚙️

> 🏛️ Subject: Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🎯 Tier: A — Deep Engineering  
> 🧠 Level: L2 — Implement  
> 📚 Module: 01 of 05  
> 🛠️ Primary language: Python  
> 🐧 Primary environment: Linux / Arch Linux  
> 🪟 Secondary environment: Windows 11  
> 🏆 Mission: Build, configure, verify and document a professional SQLite development environment.

---

# 1. First, Understand What We Are Building 🧠

Imagine you want to build a house. 🏠

Before constructing the walls, you need:

- Land. 🌍
- Construction tools. 🔨
- Electricity. ⚡
- Building materials. 🧱
- A blueprint. 📐

Similarly, before developing a database application, we need a development environment. 💻

A development environment is the collection of software, libraries, tools, configurations and directories that allow us to build and test an application. 🛠️

For SQLite, our environment will look like this:

```text
              SQLITE DEVELOPMENT ENVIRONMENT
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
          SQLITE         PYTHON          TOOLS
             |             |             |
             |             |             |
        SQLite CLI     Python Runtime   DB Browser
        SQLite Engine  sqlite3 Module   Git
        SQLite Library  Application     Editor
             |             |
             +------+------+
                    |
                    v
             SQLITE DATABASE
                    |
                    v
              application.db
```

Think of this as a small software factory. 🏭

Each component has a different responsibility. 🧩

---

# 2. SQLite Is Not Just One Program 🐍

This is our first important concept. 🧠

Many beginners install SQLite and assume that the installed executable is the entire database system. 🤔

That is not quite correct. ⚠️

SQLite has multiple components and ways of being used. 🔬

## 2.1 SQLite Database Engine ⚙️

The SQLite database engine is the software responsible for performing database operations. 🧠

It understands SQL, manages transactions, accesses database pages and communicates with the underlying storage system. 🗄️

For example, when your application executes:

```sql
SELECT * FROM students;
```

The SQLite engine processes the SQL statement and returns the requested results. 🔍

## 2.2 SQLite Library 📦

The SQLite library allows applications to use the database engine through programming interfaces. 🔌

Imagine a Python application needs to access a database. 🐍

It can use the SQLite library through Python's `sqlite3` module. ⚙️

The application does not need to launch a separate SQLite database server. 🚀

## 2.3 SQLite Command-Line Interface 💻

The SQLite CLI is an executable program that allows humans to interact with SQLite databases using a terminal. ⌨️

For example:

```bash
sqlite3 university.db
```

This command opens or creates a database file called `university.db`. 🗄️

You can then execute SQL statements directly. 🔍

## 2.4 Python sqlite3 Module 🐍

Python provides a standard-library module called `sqlite3`. 📦

It allows Python programs to communicate with SQLite. 🔌

Example:

```python
import sqlite3

connection = sqlite3.connect("university.db")

connection.execute("""
    CREATE TABLE IF NOT EXISTS students (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL
    )
""")

connection.commit()
connection.close()
```

Notice something interesting. 👀

We never launched a separate database server. 😎

Python used SQLite through its database integration interface. 🔌

## 2.5 Understand the Relationship

```text
       YOUR PYTHON APPLICATION
                  |
                  v
          Python sqlite3
                  |
                  v
          SQLite C Library
                  |
                  v
           SQLite Engine
                  |
                  v
          Database Storage
                  |
                  v
            university.db
```

This is the fundamental architecture of a typical Python-SQLite application. 🧠

### Important distinction ⚠️

| Component | Responsibility |
|---|---|
| SQLite engine | Executes database operations |
| SQLite library | Provides programming interfaces |
| SQLite CLI | Allows terminal interaction |
| Python sqlite3 | Connects Python with SQLite |
| Database file | Stores persistent database information |
| DB Browser | Provides graphical database inspection |

**Remember:** SQLite is an embedded database engine, not a traditional standalone database server. 🧠

---

# 3. Understand the Installation Architecture 🔬

Before installing anything, understand the two things we need. 🎯

```text
             SQLITE INSTALLATION
                     |
          +----------+----------+
          |                     |
          v                     v
       SQLITE CLI          SQLITE LIBRARY
          |                     |
          v                     v
    Human Interaction      Application Integration
          |                     |
          v                     v
     Terminal SQL          Python / C / Other
```

Why do we need both? 🤔

Because the CLI is useful for manually testing queries, while the library is what applications use to access SQLite. 🔌

For our learning programme, we need both capabilities. 🚀

---

# 4. Installation on Arch Linux 🐧

We'll start with Linux because it is a useful development environment for systems and database engineering. 😎

Open your terminal. 💻

## 4.1 Install SQLite

Execute:

```bash
sudo pacman -S sqlite
```

This installs the SQLite package available through your configured Arch repositories. 📦

## 4.2 Verify Installation

Execute:

```bash
sqlite3 --version
```

You should receive output containing a version number and build information. 🔍

For example, the output may resemble:

```text
3.x.x YYYY-MM-DD ...
```

The exact version depends on the package currently available in your repositories. 📌

## 4.3 Locate the SQLite Executable

Execute:

```bash
which sqlite3
```

This identifies the executable location. 🗺️

You can also use:

```bash
command -v sqlite3
```

## 4.4 Inspect the Installed Package

Execute:

```bash
pacman -Qi sqlite
```

This displays package information such as:

- Installed version. 📦
- Description. 📝
- Dependencies. 🔗
- Installation size. 📏
- Package metadata. 🔍

## 4.5 Check Development Headers

For C programming, SQLite's development header is important. ⚙️

Check:

```bash
find /usr/include -name sqlite3.h
```

The header normally provides the declarations needed by C applications using SQLite. 🧠

You can also inspect the dynamic library:

```bash
ldconfig -p | grep sqlite
```

On systems where `ldconfig` is unavailable or not used for the relevant library cache, inspect the package files instead:

```bash
pacman -Ql sqlite | grep -E 'sqlite3\.h|libsqlite3'
```

### Why does sqlite3.h matter? 🤔

Imagine the SQLite library is a machine inside a factory. 🏭

The header file is its instruction manual for C programmers. 📘

It tells your program which functions are available and how to call them. 🔌

For example:

```c
#include <sqlite3.h>
```

This allows a C program to use SQLite's public C API when compiled and linked correctly. ⚙️

---

# 5. Installation on Windows 11 🪟

Now let's understand Windows installation. 💻

SQLite's official distribution provides command-line tools and library-related files. 📦

## 5.1 Download SQLite

Visit the official SQLite download page:

https://sqlite.org/download.html

Look for the Windows command-line tools package appropriate for your system architecture. 🪟

The archive commonly contains executables such as:

```text
sqlite3.exe
sqldiff.exe
sqlite3_analyzer.exe
```

The exact package contents can vary by release. 📌

## 5.2 Extract the Archive

For example, create:

```text
C:\sqlite\
```

Extract the SQLite command-line tools into that directory. 📁

Your directory may look like:

```text
C:\sqlite\
    sqlite3.exe
    sqldiff.exe
    sqlite3_analyzer.exe
```

## 5.3 Add SQLite to PATH

Why do we need PATH? 🤔

Imagine Windows has a massive library containing thousands of books. 📚

When you type a command, Windows needs to know where to find its executable. 🔍

PATH tells Windows which directories to search for commands. 🗺️

Add:

```text
C:\sqlite
```

to your Windows user or system PATH. ⚙️

After updating PATH, open a new PowerShell window. 🔄

Verify:

```powershell
sqlite3 --version
```

Also check:

```powershell
Get-Command sqlite3
```

If Windows cannot find the command, verify the extracted file and PATH configuration. 🔧

## 5.4 Direct Executable Test

Even before changing PATH, you can run:

```powershell
C:\sqlite\sqlite3.exe --version
```

This helps distinguish an executable problem from a PATH configuration problem. 🧠

---

# 6. Your First Database — From Nothing to Something 🥹

Now we will create an actual database. 🚀

Not a theoretical database. 😎

A real database file on your machine. 🗄️

## 6.1 Create a Project Directory

On Linux:

```bash
mkdir -p ~/sqlite-labs/module-01
cd ~/sqlite-labs/module-01
```

On Windows PowerShell:

```powershell
New-Item -ItemType Directory -Force -Path "$HOME\sqlite-labs\module-01"
Set-Location "$HOME\sqlite-labs\module-01"
```

## 6.2 Create Your First Database

Execute:

```bash
sqlite3 university.db
```

You should enter the SQLite command-line environment. 💻

You may see:

```text
SQLite version ...
Enter ".help" for usage hints.
sqlite>
```

Congratulations. 🎉

You have opened your first SQLite database. 🗄️

## 6.3 Understand What Just Happened

When SQLite opens a database path:

1. It checks whether the database file exists. 🔍
2. If it exists, SQLite opens it. 📂
3. If it does not exist, SQLite normally creates a new database file. 🆕
4. The database is ready for SQL operations. 🚀

The database is not merely a text file containing SQL commands. ⚠️

It is a structured binary database file managed by SQLite. 🧠

## 6.4 Create a Table

Inside the SQLite prompt:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    course TEXT
);
```

Insert a record:

```sql
INSERT INTO students (name, age, course)
VALUES ('Aman', 20, 'CSE');
```

Retrieve it:

```sql
SELECT * FROM students;
```

Expected logical result:

```text
1|Aman|20|CSE
```

Your first database operation is complete. 🥳

## 6.5 Exit the SQLite CLI

Execute:

```text
.exit
```

Your database file remains stored on disk. 💾

That is persistence. 🧠

Even after closing the CLI, your data remains available when you reopen the database. 🔐

---

# 7. SQLite CLI — Your Database Control Room 🎛️

The SQLite CLI provides several special commands called dot commands. ⚙️

These are not ordinary SQL statements. 🧠

They are commands understood by the SQLite command-line program itself. 💻

## 7.1 Important CLI Commands

| Command | Purpose |
|---|---|
| `.help` | Display available CLI commands |
| `.databases` | Show connected databases |
| `.tables` | List tables |
| `.schema` | Display schema definitions |
| `.schema students` | Display one table's definition |
| `.headers on` | Display column headers |
| `.mode column` | Format output in columns |
| `.mode box` | Display boxed output when supported |
| `.timer on` | Display execution timing |
| `.read file.sql` | Execute SQL from a file |
| `.output file.txt` | Redirect output |
| `.output stdout` | Restore terminal output |
| `.import` | Import data from a file |
| `.backup` | Create a database backup |
| `.restore` | Restore a database from a backup |
| `.quit` | Exit the CLI |

Some CLI features and options depend on the SQLite release. 📌

## 7.2 Make Output Readable

Open your database:

```bash
sqlite3 university.db
```

Then:

```text
.headers on
.mode column
```

Execute:

```sql
SELECT * FROM students;
```

Now the output is easier to read. 😎

Example:

```text
id  name  age  course
--  ----  ---  ------
1   Aman  20   CSE
```

## 7.3 Inspect the Database Schema

Execute:

```text
.schema
```

You should see the SQL definition of your database objects. 🔍

## 7.4 Explore the Database

Execute:

```text
.databases
.tables
```

These commands help you inspect the database environment. 🧠

### Important distinction ⚠️

This command:

```sql
SELECT name FROM sqlite_schema;
```

is SQL. 📝

This command:

```text
.tables
```

is a SQLite CLI dot command. 💻

Do not confuse them. 🧠

---

# 8. Database File Paths — Where Does Your Database Actually Live? 🗺️

This concept is extremely important in application development. ⚠️

Suppose your Python code contains:

```python
sqlite3.connect("university.db")
```

Where will the database file be created? 🤔

Answer: ordinarily, relative to the process's current working directory. 📁

Not necessarily beside your Python source file. ⚠️

## 8.1 Understand Relative Paths

Suppose your project looks like:

```text
project/
    app.py
    data/
        university.db
```

If your process starts from:

```text
project/
```

Then:

```python
sqlite3.connect("data/university.db")
```

will refer to:

```text
project/data/university.db
```

But if your process starts from another directory, that relative path can resolve somewhere else. 🚨

## 8.2 Inspect the Current Working Directory

Python:

```python
import os

print(os.getcwd())
```

This displays the current working directory. 🔍

## 8.3 Use a Predictable Project Path

A more reliable approach is to construct the database path relative to your source file. 🧠

```python
from pathlib import Path
import sqlite3

BASE_DIR = Path(__file__).resolve().parent

DATABASE_DIR = BASE_DIR / "data"
DATABASE_DIR.mkdir(parents=True, exist_ok=True)

DATABASE_PATH = DATABASE_DIR / "university.db"

connection = sqlite3.connect(DATABASE_PATH)

print("Database:", DATABASE_PATH)
connection.close()
```

### Why is this better? 🤔

Because the database location is predictable relative to the source file. 🎯

This makes application behaviour more consistent across different launch directories. 🔐

For production systems, the database location may instead come from explicit application configuration. ⚙️

---

# 9. SQLite In-Memory Databases — A Database That Disappears! 🧠

Now comes an interesting feature. 😎

SQLite can create an in-memory database. ⚡

Example:

```python
import sqlite3

connection = sqlite3.connect(":memory:")

connection.execute("""
    CREATE TABLE students (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL
    )
""")

connection.execute("""
    INSERT INTO students (name)
    VALUES ('Aman')
""")

result = connection.execute(
    "SELECT * FROM students"
).fetchall()

print(result)

connection.close()
```

Expected result:

```text
[(1, 'Aman')]
```

When the connection closes, the ordinary `:memory:` database is destroyed. 💨

## 9.1 File Database vs In-Memory Database

| Feature | File-backed | `:memory:` |
|---|---|---|
| Storage | Database file | Memory |
| Persistence | Yes | No |
| Typical purpose | Application data | Tests and temporary work |
| Survives connection closure | Yes | No |
| Requires database file | Yes | No |

## 9.2 Why Do Developers Use In-Memory Databases? 🤔

Imagine you are running 500 automated tests. 🧪

You do not necessarily want every test to modify the same permanent database file. 😵‍💫

An in-memory database can provide a clean temporary database for isolated tests. 🧼

However, remember that each ordinary `:memory:` connection creates its own independent database. ⚠️

Two separate connections do not automatically share the same in-memory database. 🔍

SQLite also supports named shared in-memory databases through URI connections when the appropriate connection configuration is used. 🧠

Example:

```python
import sqlite3

uri = "file:shared_memory_db?mode=memory&cache=shared"

connection_a = sqlite3.connect(uri, uri=True)
connection_b = sqlite3.connect(uri, uri=True)

connection_a.execute("""
    CREATE TABLE messages (
        id INTEGER PRIMARY KEY,
        content TEXT
    )
""")

connection_a.commit()

connection_b.execute("""
    INSERT INTO messages (content)
    VALUES ('Hello from connection B')
""")

connection_b.commit()

print(
    connection_a.execute(
        "SELECT * FROM messages"
    ).fetchall()
)

connection_a.close()
connection_b.close()
```

The database remains alive while at least one connection to that named in-memory database remains open. 🔗

Shared-cache behaviour has additional concurrency considerations, so it is not a universal replacement for file-backed databases. ⚠️

---

# 10. SQLite PRAGMA — The Configuration Control Panel 🎛️

Now we enter a particularly important part of SQLite engineering. 🔬

SQLite provides special statements called PRAGMAs. ⚙️

They allow applications and developers to inspect or configure many database behaviours. 🧠

Think of PRAGMA as a control panel for your database. 🎛️

```text
             SQLITE DATABASE
                    |
                    v
             CONFIGURATION
                    |
          +---------+---------+
          |         |         |
          v         v         v
       JOURNAL   SECURITY   PERFORMANCE
          |         |         |
          v         v         v
        WAL      Foreign    Cache
                 Keys       Settings
```

Some PRAGMAs are connection-specific, some affect the database file, and others have different persistence rules. ⚠️

Do not assume every setting behaves identically. 🧠

## 10.1 Inspect SQLite Version

```sql
SELECT sqlite_version();
```

This returns the SQLite runtime version. 🔍

## 10.2 Inspect Journal Mode

```sql
PRAGMA journal_mode;
```

Possible results include:

```text
delete
```

or:

```text
wal
```

The actual result depends on the current database configuration. 📌

## 10.3 Enable WAL Mode

```sql
PRAGMA journal_mode = WAL;
```

SQLite returns the resulting journal mode. 🔍

WAL stands for Write-Ahead Logging. 📝

In WAL mode, committed changes are initially recorded in the WAL file rather than immediately replacing the corresponding database pages in the main database file. 🧠

We explored its internal mechanics in L1 Module 05. 🔬

Here, our objective is to configure and verify it. ⚙️

## 10.4 Enable Foreign-Key Enforcement

```sql
PRAGMA foreign_keys = ON;
```

Verify:

```sql
PRAGMA foreign_keys;
```

Expected result:

```text
1
```

A value of `1` indicates that foreign-key enforcement is enabled for the current connection. 🔐

**Important:** Foreign-key enforcement must be enabled separately for each relevant connection. ⚠️

## 10.5 Configure Busy Timeout

```sql
PRAGMA busy_timeout = 5000;
```

This configures SQLite to wait up to approximately 5000 milliseconds when encountering certain database-lock contention conditions before returning a busy error. ⏳

It does not eliminate locking. ⚠️

It simply allows SQLite to wait before giving up. 🧠

## 10.6 Inspect Page Size

```sql
PRAGMA page_size;
```

SQLite stores database information in pages. 📦

The page size affects storage organisation and certain performance characteristics. ⚙️

## 10.7 Inspect Page Count

```sql
PRAGMA page_count;
```

This returns the number of pages in the database file's main database. 🔍

You can use it with page size to estimate the main database's allocated page space:

```text
Approximate main database page space =
Page Count × Page Size
```

This is not the same as total filesystem usage of the database and associated WAL or journal files. ⚠️

## 10.8 Configure Cache Size

```sql
PRAGMA cache_size = -2000;
```

A negative value expresses the cache size in kibibytes. 📏

This example requests an approximate 2000 KiB page-cache allocation. 🧠

It is a configuration request, not a promise of exact physical memory consumption. ⚠️

## 10.9 Inspect Synchronous Mode

```sql
PRAGMA synchronous;
```

Possible numeric settings include:

| Value | Meaning |
|---|---|
| 0 | OFF |
| 1 | NORMAL |
| 2 | FULL |
| 3 | EXTRA |

The practical durability implications depend on the journal mode and the storage environment. 🔐

Avoid disabling durability settings in real applications without understanding the consequences. 🚨

## 10.10 Inspect Automatic Vacuum Configuration

```sql
PRAGMA auto_vacuum;
```

Common values:

| Value | Meaning |
|---|---|
| 0 | NONE |
| 1 | FULL |
| 2 | INCREMENTAL |

Changing auto-vacuum behaviour on an existing database can require additional steps, including VACUUM in applicable cases. 🧹

---

# 11. Build a SQLite Configuration Inspector 🩺

Now we will combine several concepts into one useful tool. 😎

Instead of manually executing ten PRAGMA statements every time, we can write a Python utility that inspects the database configuration. 🐍

Create:

```text
sqlite_config_inspector.py
```

Code:

```python
import sqlite3
from pathlib import Path

DATABASE_PATH = Path("university.db")


def inspect_database():
    connection = sqlite3.connect(DATABASE_PATH)

    try:
        print("=" * 45)
        print("SQLITE DATABASE CONFIGURATION")
        print("=" * 45)

        print(
            "SQLite Version:",
            sqlite3.sqlite_version
        )

        print(
            "Database Path:",
            DATABASE_PATH.resolve()
        )

        pragmas = [
            "journal_mode",
            "foreign_keys",
            "busy_timeout",
            "page_size",
            "page_count",
            "cache_size",
            "synchronous",
            "auto_vacuum"
        ]

        for pragma in pragmas:
            result = connection.execute(
                f"PRAGMA {pragma}"
            ).fetchone()

            print(f"{pragma}: {result[0]}")

    finally:
        connection.close()


if __name__ == "__main__":
    inspect_database()
```

Run:

```bash
python sqlite_config_inspector.py
```

You should see a report containing the SQLite runtime version and selected database settings. 📊

### Why is this tool useful? 🤔

Imagine you are debugging an application on another developer's machine. 🧑‍💻

You want to know:

- Is WAL enabled? 📝
- Are foreign keys enabled? 🔗
- What page size is being used? 📏
- What is the busy timeout? ⏳

Instead of manually checking everything, your diagnostic tool reports the information. 🩺

### Engineering note ⚠️

The inspector above uses a fixed list of known PRAGMA names. 🧠

Never construct arbitrary SQL from untrusted user input. 🔐

PRAGMA identifiers cannot be safely parameterised like ordinary SQL values, so keep them controlled by your application. 🛡️

---

# 12. SQLite Python Environment — Understanding the Integration 🐍

Now we need to understand how Python communicates with SQLite. 🔌

## 12.1 Is sqlite3 a Separate Package? 🤔

Python includes a standard-library module named `sqlite3`. 📦

It is normally available in a standard Python installation built with SQLite support. 🐍

You do not generally need to install a third-party package simply to use basic SQLite functionality in Python. 🎯

Verify:

```bash
python -c "import sqlite3; print(sqlite3.sqlite_version)"
```

This reports the SQLite runtime version used by Python's module. 🔍

## 12.2 Important Version Difference

There are two possible SQLite versions you might inspect. ⚠️

```bash
sqlite3 --version
```

and:

```bash
python -c "import sqlite3; print(sqlite3.sqlite_version)"
```

These versions may differ. 🧠

Why? 🤔

Because the CLI executable and Python module can use different SQLite library builds. 📦

That is why professional developers verify the runtime used by the actual application. 🔬

## 12.3 Check Python's SQLite Module

Execute:

```bash
python -c "import sqlite3; print(sqlite3.version if hasattr(sqlite3, 'version') else 'Module version attribute unavailable')"
```

Note that the Python `sqlite3.version` attribute was deprecated and removed in newer Python versions. ⚠️

The important runtime indicator for database feature compatibility is:

```python
sqlite3.sqlite_version
```

---

# 13. Build Your First Structured SQLite Project 🏗️

Let's stop creating random files in random directories. 😂

Professional projects need structure. 📁

Create:

```text
sqlite-labs/
|
+-- module-01/
|   |
|   +-- data/
|   |   +-- university.db
|   |
|   +-- scripts/
|   |   +-- create_database.py
|   |   +-- inspect_database.py
|   |   +-- sqlite_config_inspector.py
|   |
|   +-- sql/
|   |   +-- schema.sql
|   |
|   +-- reports/
|   |
|   +-- README.md
```

Each directory has a clear responsibility. 🧩

| Directory | Responsibility |
|---|---|
| `data/` | Local development database |
| `scripts/` | Python utilities |
| `sql/` | SQL scripts |
| `reports/` | Experiment results |
| `README.md` | Documentation |

For real projects, database files containing personal or production data should not casually be committed to Git. 🔐

We will learn database repository hygiene and migrations in later modules. 🚀

---

# 14. Practical Lab — Create a Database Initialisation Script 🧪

Now we will build a reusable database initialisation script. 🐍

Create:

```text
create_database.py
```

Code:

```python
import sqlite3
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent

DATA_DIR = BASE_DIR / "data"
DATA_DIR.mkdir(parents=True, exist_ok=True)

DATABASE_PATH = DATA_DIR / "university.db"


def initialise_database():
    connection = sqlite3.connect(DATABASE_PATH)

    try:
        connection.execute("PRAGMA foreign_keys = ON")
        connection.execute("PRAGMA busy_timeout = 5000")

        connection.execute("""
            CREATE TABLE IF NOT EXISTS departments (
                id INTEGER PRIMARY KEY,
                name TEXT NOT NULL UNIQUE
            )
        """)

        connection.execute("""
            CREATE TABLE IF NOT EXISTS students (
                id INTEGER PRIMARY KEY,
                name TEXT NOT NULL,
                department_id INTEGER,
                FOREIGN KEY (department_id)
                    REFERENCES departments(id)
            )
        """)

        connection.commit()

        print("Database initialised successfully.")
        print("Location:", DATABASE_PATH)

    except sqlite3.Error as error:
        connection.rollback()
        print("Database initialisation failed:", error)
        raise

    finally:
        connection.close()


if __name__ == "__main__":
    initialise_database()
```

Run:

```bash
python create_database.py
```

Expected message:

```text
Database initialised successfully.
```

Now inspect the generated database through the SQLite CLI. 🔍

```bash
sqlite3 data/university.db
```

Then:

```text
.tables
.schema
```

You should see both tables. 🥳

### What did we implement? 🧠

We created:

1. A predictable database path. 🗺️
2. Automatic directory creation. 📁
3. A database connection. 🔌
4. Connection-specific configuration. ⚙️
5. Relational tables. 🧩
6. A foreign-key relationship. 🔗
7. Transaction commit and rollback handling. 🔐
8. Connection cleanup. 🧹

This is the beginning of a reusable application database layer. 🚀

---

# 15. Database Integrity — Verify That Your Database Is Healthy 🩺

Creating a database is one thing. 🔧

Checking whether it is structurally healthy is another. 🧠

SQLite provides integrity-checking facilities. 🩺

Execute:

```sql
PRAGMA integrity_check;
```

A healthy database normally returns:

```text
ok
```

This checks database structural integrity. 🔍

Now check foreign-key consistency:

```sql
PRAGMA foreign_key_check;
```

If there are no reported violations, the result contains no rows. 🔐

### Important distinction ⚠️

`integrity_check` and `foreign_key_check` serve different purposes. 🧠

- `integrity_check` checks database structure and related consistency conditions. 🩺
- `foreign_key_check` reports foreign-key constraint violations. 🔗

One does not replace the other. 🎯

---

# 16. SQLite Extensions and Feature Availability 🧩

SQLite can be extended with additional functionality. 🚀

However, not every extension is automatically available in every SQLite build. ⚠️

Examples include:

| Extension / Feature | Purpose |
|---|---|
| FTS5 | Full-text search |
| R-Tree | Spatial indexing |
| JSON functions | JSON processing |
| ICU | Additional Unicode and internationalisation capabilities |
| Custom extensions | Application-specific database functionality |

Some functionality is built into many modern SQLite releases, while other functionality depends on compile-time configuration or extension availability. 📌

## Inspect Compile Options

Execute:

```sql
PRAGMA compile_options;
```

This shows compile-time options used in the SQLite build. 🔍

## Inspect SQLite Version

```sql
SELECT sqlite_version();
```

Why does this matter? 🤔

Because a query that works on one machine might fail on another if the required feature is missing or the SQLite version is older. 🚨

Professional application development requires runtime compatibility checks. 🧠

---

# 17. Database Environment Security 🔐

A database file can contain sensitive information. ⚠️

Because SQLite is file-based, access to the underlying file is an important part of its security model. 🗄️

Consider:

```text
Application
    |
    v
SQLite Database File
    |
    v
Operating System Permissions
```

If an unauthorised user can freely read or copy the database file, application-level login controls alone may not protect the stored data. 🚨

## Important security practices 🛡️

- Restrict database file permissions. 🔐
- Avoid exposing database files through public web directories. 🌐
- Never construct SQL using untrusted string concatenation. 🚫
- Use parameterised SQL. 🧠
- Keep backups protected. 📦
- Avoid committing sensitive database files to public repositories. 🔒
- Control extension loading. 🧩
- Protect encryption keys where encryption is used. 🔑

### Encryption clarification ⚠️

The default SQLite library does not automatically provide transparent database-file encryption. 🔐

Solutions such as SQLCipher and SQLite Encryption Extension (SEE) are separate options with their own integration and licensing considerations. 🧩

We will investigate security architecture in greater detail in Module 02. 🚀

---

# 18. Common Installation and Environment Problems 🚨

A real engineer does not panic when a command fails. 😎

We investigate the cause. 🔬

| Problem | Possible cause | Investigation |
|---|---|---|
| `sqlite3: command not found` | CLI missing or PATH incorrect | Check installation and PATH |
| Python import error | Python build lacks SQLite support or environment issue | Inspect Python installation |
| Database appears in wrong directory | Relative path resolved elsewhere | Check current working directory |
| `database is locked` | Conflicting database activity | Inspect transactions and connections |
| Foreign key violation not detected | Foreign keys disabled for connection | Check `PRAGMA foreign_keys` |
| Feature not recognised | Unsupported SQLite runtime version or build | Check runtime version and compile options |
| Database file permission error | OS permissions or ownership | Inspect file and directory permissions |
| Database file unexpectedly recreated | Wrong path or deleted file | Verify resolved database path |

## Debugging method 🧠

Use this sequence:

```text
ERROR OCCURS
     |
     v
READ ERROR MESSAGE
     |
     v
CHECK ENVIRONMENT
     |
     v
CHECK DATABASE PATH
     |
     v
CHECK SQLITE VERSION
     |
     v
CHECK CONFIGURATION
     |
     v
REPRODUCE THE PROBLEM
     |
     v
IDENTIFY ROOT CAUSE
     |
     v
APPLY AND VERIFY FIX
```

Never randomly change five settings and hope the problem disappears. 😂

Change one variable at a time whenever possible. 🔬

---

# 19. Industry Engineering Scenario — Local-First Companion Applications 📱

Imagine DHritii Companion OS is running on a user's laptop. 💻

The application needs to store:

- User preferences. ⚙️
- Learning progress. 🎓
- Local notes. 📝
- Offline tasks. 📌
- Synchronisation state. 🌐

The internet may become unavailable. 📡

Should the entire application stop working? 🤔

Not necessarily. 😎

A local SQLite database can allow selected application functions to continue operating offline. 🧠

Consider this architecture:

```text
              DHritii Application
                       |
                       v
                Application Layer
                       |
                       v
                 SQLite Storage
                       |
             +---------+---------+
             |         |         |
             v         v         v
          Notes      Tasks    Learning
             |         |         |
             +---------+---------+
                       |
                       v
                Local Persistence
                       |
                       v
              Synchronisation Queue
                       |
                       v
                 Remote Backend
```

This is a conceptual architecture, not a claim that DHritii already implements these components. 📌

SQLite is responsible for local persistence. 🗄️

The application is responsible for synchronisation policy, conflict handling, authentication and remote communication. 🌍

This distinction is important. 🧠

A database does not automatically solve distributed synchronisation problems. ⚠️

We will implement relevant local application patterns later in Module 04. 🚀

---

# 20. Advanced Thinking — Why Do We Need Configuration Verification? 🧠

Suppose two developers run the same application code. 👥

Developer A has:

```text
SQLite version: X
Journal mode: WAL
Foreign keys: ON
```

Developer B has:

```text
SQLite version: Y
Journal mode: DELETE
Foreign keys: OFF
```

The application may behave differently under certain operations. ⚠️

For example:

- A foreign-key violation may be rejected in one environment but not the other. 🔗
- Locking behaviour can differ depending on journal mode. 🔄
- New SQL syntax may work only on a sufficiently recent SQLite version. 📚
- Durability characteristics depend partly on synchronous configuration. 🔐

Therefore, environment verification is not administrative busywork. 🎯

It is a core engineering responsibility. 🧠

---

# 21. Knowledge Check — Think Like an Engineer 🧩

Try answering without looking at the explanations above. 😎

### Question 1

Is SQLite CLI the same thing as the SQLite database engine? 🤔

**Answer:** No. The CLI is a terminal program that uses the SQLite engine to interact with databases. 🧠

### Question 2

Does SQLite require a separate database server process? 🤔

**Answer:** No. Its normal embedded architecture allows applications to use the database engine directly through a library. 🐍

### Question 3

What happens when an ordinary `:memory:` database connection closes? 🤔

**Answer:** Its in-memory database is destroyed when its final connection closes. 💨

### Question 4

Why might SQLite CLI and Python report different SQLite versions? 🤔

**Answer:** They may use different SQLite library builds. 📦

### Question 5

Does `PRAGMA foreign_keys = ON` automatically configure every future connection? 🤔

**Answer:** No. Foreign-key enforcement is configured per connection. 🔐

### Question 6

What is the difference between a relative and absolute database path? 🤔

**Answer:** A relative path is resolved against the process's current working directory, whereas an absolute path identifies a location independently of that working directory. 🗺️

### Question 7

Does WAL allow unlimited simultaneous writers? 🤔

**Answer:** No. SQLite still permits only one writer at a time for a database file. ⚠️

### Question 8

Does the default SQLite library automatically encrypt every database file? 🤔

**Answer:** No. Database-file encryption requires an additional solution or implementation. 🔐

---

# 22. Practical Challenge — Your First Environment Audit 🏆

Now comes your assignment. 😈

Build a small utility named:

```text
sqlite_environment_audit.py
```

It must:

1. Detect the Python version. 🐍
2. Detect the SQLite runtime version. 🔍
3. Display the current working directory. 📁
4. Display the resolved database path. 🗺️
5. Create a database if it does not exist. 🗄️
6. Display journal mode. 📝
7. Display foreign-key status. 🔗
8. Display page size. 📏
9. Display page count. 📦
10. Run an integrity check. 🩺
11. Close the database connection safely. 🔐

### Bonus challenges ⭐

- Detect whether the database is using WAL mode. 📝
- Record the results in a report file. 📄
- Detect whether a selected optional SQLite feature is available. 🧩
- Add useful error messages. 🚨
- Make the script work on both Linux and Windows. 🐧

### Submission evidence 📸

Keep:

```text
reports/
    environment-audit.txt
```

Also preserve:

- Your Python script. 🐍
- Your SQLite database. 🗄️
- Terminal output. 💻
- A short explanation of your findings. 🧠

---

# 23. AKTU and GATE Preparation 🎓

Although L2 is implementation-focused, we will connect practical knowledge to examination concepts. 📚

## Important short-answer questions

1. Define SQLite and explain its embedded architecture. 🧠
2. Differentiate SQLite CLI and SQLite library. ⚙️
3. What is an in-memory database? 🗄️
4. Explain SQLite PRAGMA statements. 🎛️
5. What is Write-Ahead Logging? 📝
6. Explain the role of foreign-key enforcement. 🔗
7. What is the purpose of the SQLite database file? 📦
8. Differentiate file-backed and in-memory databases. ⚖️

## Long-answer questions

1. Explain SQLite architecture with a neat diagram. 🏗️
2. Describe the process of installing and configuring SQLite. ⚙️
3. Explain SQLite connection management and database lifecycle. 🔌
4. Discuss important SQLite PRAGMA settings. 🎛️
5. Explain how SQLite integrates with Python applications. 🐍

## GATE-oriented concepts

Focus on:

- Database architecture. 🧠
- Transactions and ACID. 🔐
- Concurrency control. 👥
- Storage and indexing. 🌳
- SQL semantics. 📝
- Database integrity. 🔗

Do not memorise only the commands. Understand why the database behaves the way it does. 🎯

---

# 24. Module 01 Mastery Checklist 🏆

Before proceeding to Module 02, verify the following:

| Competency | Required evidence |
|---|---|
| SQLite installation | Working CLI |
| Version inspection | Correct runtime identification |
| Database creation | Persistent database file |
| CLI operations | Successful schema and table inspection |
| Python integration | Working sqlite3 application |
| Path management | Predictable database location |
| In-memory database | Successful temporary database experiment |
| PRAGMA configuration | Verified configuration settings |
| Integrity inspection | Successful integrity check |
| Project structure | Organised project directory |
| Environment audit | Working audit utility |

### Mastery levels 🎯

| Level | Your capability |
|---|---|
| Beginner | Can install and open SQLite |
| Developing | Can create databases and execute SQL |
| Competent | Can integrate SQLite with Python |
| Strong | Can inspect and configure database environments |
| Independent | Can diagnose environment and configuration problems |

The goal is to reach the Independent level. 🚀

---

# 25. Knowledge Bridge — What Comes Next? 🌉

You now understand how to install SQLite, create a database, use its CLI, configure its runtime and connect it with Python. 🧠

But one important question remains. 🤔

**How should an application manage its database throughout its lifetime?** 🔍

Consider a real application:

- It starts. 🚀
- It opens a database. 🔌
- It performs operations. 📝
- Multiple components may access the database. 👥
- It encounters errors. 🚨
- It needs to close connections safely. 🔒
- It may need maintenance and health checks. 🩺

These are database administration and connection-management responsibilities. ⚙️

That brings us to:

## NEXT — MODULE 02 🔐

**SQLite Database Administration, Connection Management and Security Boundaries** 🛡️

We will investigate database lifecycle management, safe connection handling, security boundaries, operational inspection and application-level database administration. 🚀

---

# FINAL MESSAGE ❤️

Remember one thing. 🧠

A professional engineer is not someone who knows 500 commands. 😎

A professional engineer understands what happens when a command executes, why it behaves that way, what can go wrong and how to prove that the system is working correctly. 🔬

Today, you did not just install SQLite. 🐍

You built the foundation of your database engineering environment. 🏗️

**Module 01 — Implementation Foundation: COMPLETE AS LEARNING MATERIAL.** 🏆

**Practical mastery: Pending your laboratory execution and verification.** 🧪
