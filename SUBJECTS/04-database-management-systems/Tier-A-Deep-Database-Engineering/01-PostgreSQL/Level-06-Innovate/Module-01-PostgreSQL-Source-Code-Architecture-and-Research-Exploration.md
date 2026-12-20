# Module 01 — PostgreSQL Source-Code Architecture and Research Exploration 🔬

**Subject:** Database Management Systems & Database Engineering  
**Technology:** PostgreSQL  
**Tier:** A — Deep Engineering  
**Mastery Level:** L6 — Innovate  
**Module:** 01 of 03  
**Filename:** `01-postgresql-source-code-architecture-and-research-exploration.md`

---

# 1. Welcome to the PostgreSQL Engineering Laboratory! 🧪

Until now, you have learned how to use PostgreSQL, build database applications, investigate performance, manage production systems and operate databases.

Now comes a different challenge. 😎

Imagine that PostgreSQL is a car.

You already know how to:

- Drive it.
- Refuel it.
- Maintain it.
- Diagnose common problems.
- Compare it with other cars.
- Operate it under difficult conditions.

But what if you want to understand how the engine itself works?

You would need to open the hood, identify its components, understand how they communicate and study the engineering behind them.

That is exactly what we are going to do with PostgreSQL. 🔧

## Our new mission

We will explore:

1. What source code actually is.
2. How PostgreSQL is developed.
3. How its Git repository is organised.
4. How to build PostgreSQL from source.
5. How to navigate its C implementation.
6. How its internal components communicate.
7. How SQL becomes an executable query plan.
8. How transactions, storage, buffers and WAL connect.
9. How to investigate implementation decisions.
10. How to write reproducible technical research.

By the end, you should be able to open a large unfamiliar codebase and begin investigating it independently.

---

# 2. First Principle — What Is Source Code? 🧠

Let's start with something simple.

You write:

```sql
SELECT * FROM students;
```

PostgreSQL understands this SQL statement and returns the requested rows.

But PostgreSQL itself is a software program.

Somebody had to write the instructions that allow it to:

- Read SQL.
- Understand SQL syntax.
- Validate database objects.
- Select an execution strategy.
- Access stored data.
- Manage memory.
- Coordinate transactions.
- Return results.

Those instructions are called **source code**.

## 2.1 A simple analogy

Imagine giving instructions to a robot.

```text
Human instruction:
Open the door.

Robot instructions:
1. Read the command.
2. Understand the requested action.
3. Check whether the door exists.
4. Activate the motor.
5. Detect whether the door opened.
6. Report the result.
```

A programmer writes instructions in a programming language so a computer can perform these operations.

A database engine is a much more complicated program, but the underlying idea is similar.

## 2.2 Source code versus executable software

Consider this simplified pipeline:

```text
       HUMAN-READABLE CODE
               │
               ▼
          SOURCE CODE
               │
               ▼
            COMPILER
               │
               ▼
          OBJECT FILES
               │
               ▼
         LINKING PROCESS
               │
               ▼
        EXECUTABLE PROGRAM
               │
               ▼
          RUNNING SERVER
```

Let's understand each stage.

| Component | Meaning |
|---|---|
| Source code | Instructions written by developers |
| Compiler | Translates source code into machine-level object code |
| Object file | Compiled representation of a source file |
| Linker | Combines object files and required libraries |
| Executable | Program that the operating system can run |
| Runtime process | Executing instance of the program |

PostgreSQL is primarily implemented in C, with additional languages and tools used throughout its development and testing infrastructure.

C is a compiled programming language.

That means PostgreSQL's C source files are compiled into executable components.

## 2.3 What is a programming language?

A programming language provides rules for expressing instructions.

For example:

**C:**

```c
#include <stdio.h>

int main(void)
{
    printf("Hello PostgreSQL Engineering!\n");
    return 0;
}
```

This program prints a message.

**SQL:**

```sql
SELECT 'Hello PostgreSQL Engineering!';
```

This asks a database engine to evaluate an SQL query.

C and SQL serve different purposes.

C is used to implement much of the database engine itself, while SQL is the language applications and users use to interact with the database.

### Important distinction

```text
SQL
 │
 ▼
Database commands and queries
 │
 ▼
PostgreSQL engine
 │
 ▼
C implementation and other internal components
 │
 ▼
Operating system and hardware
```

SQL is not directly converted into C every time you execute a query.

PostgreSQL has an existing implementation that interprets, plans and executes SQL statements.

---

# 3. What Is an Open-Source Repository? 🌍

PostgreSQL is open-source software.

This means its source code is available under its licence, and people can inspect, use, modify and redistribute it subject to the licence terms.

But where is all this code stored?

In a **repository**.

A repository is a managed collection of project files and their version history.

Imagine a large engineering library:

```text
POSTGRESQL ENGINEERING LIBRARY
          │
          ├── Source code
          ├── Header files
          ├── Documentation
          ├── Build configuration
          ├── Tests
          ├── Development tools
          └── Version history
```

A repository contains much more than code.

It also preserves the history of how the project evolved.

## 3.1 What is Git?

Git is a distributed version-control system.

It helps developers:

- Track file changes.
- Compare versions.
- Create branches.
- Collaborate.
- Review modifications.
- Recover previous versions.
- Understand project history.

Imagine writing an assignment.

You save:

```text
assignment-final.txt
assignment-final-2.txt
assignment-final-final.txt
assignment-final-actually-final.txt
```

😂 That is a terrible version-control strategy.

Git provides a structured way to manage changes.

## 3.2 What is a commit?

A commit records a set of changes in Git history.

A simplified history:

```text
Commit A
   │
   ▼
Commit B
   │
   ▼
Commit C
   │
   ▼
Commit D
```

Each commit has information such as:

- Commit identifier.
- Author information.
- Timestamp.
- Commit message.
- Changed files.
- Parent commit relationship.

You can inspect this history to understand when and how an implementation changed.

## 3.3 What is a branch?

A branch is a movable reference to a line of development.

For example:

```text
                 main
                  │
                  A
                  │
                  B
                  │
                  C
                  │
                  D
                  │
                 E
                  \
                   \
                    F ── G
                     \
                  feature branch
```

A developer can create a separate branch to experiment without directly modifying the main development line.

Branches are especially useful when preparing patches for a mature open-source project.

---

# 4. PostgreSQL's Official Source Repository 🔍

We will use the PostgreSQL source repository as our engineering laboratory.

Important locations:

- Official Git repository: `https://git.postgresql.org/git/postgresql.git`
- GitHub mirror: `https://github.com/postgres/postgres`

The GitHub repository is a mirror.

For real upstream development, you must understand the PostgreSQL project's own development and contribution processes rather than assuming that every GitHub workflow is the official submission route.

## 4.1 Clone the repository

Open your terminal.

```bash
git clone https://github.com/postgres/postgres.git
```

This downloads the repository into your current directory.

Enter it:

```bash
cd postgres
```

Check the repository:

```bash
git status
```

You should see information about the working tree.

A clean working tree means Git does not currently detect uncommitted modifications.

Inspect recent commits:

```bash
git log -5 --oneline
```

This displays the five most recent commits in compact form.

Inspect the current branch:

```bash
git branch --show-current
```

Inspect repository remotes:

```bash
git remote -v
```

## 4.2 What is HEAD?

In Git, `HEAD` normally identifies the currently checked-out commit through the current branch reference.

Think of it as your current position in the project's history.

```text
A ─── B ─── C ─── D
                  ▲
                 HEAD
```

If you switch to another branch or commit, HEAD changes accordingly.

## 4.3 Why record the exact commit?

Suppose you inspect a function and discover some behaviour.

Six months later, another developer examines the same function.

The source code may have changed.

If you recorded the exact commit, the other developer can reproduce your investigation against the same source version.

This is called reproducibility.

For every source-code investigation, record:

```text
Project: PostgreSQL
Repository: postgres
Branch:
Commit:
PostgreSQL version:
Operating system:
Compiler:
Build configuration:
Investigation date:
```

This small habit will save you considerable debugging time later.

---

# 5. Understanding the PostgreSQL Repository Structure 🏗️

Now comes the interesting part.

Open the PostgreSQL source directory.

```bash
ls
```

You will find directories and files related to:

- Backend implementation.
- Client utilities.
- Common libraries.
- Interfaces.
- Documentation.
- Build configuration.
- Tests.
- Supporting tools.

A simplified repository map:

```text
postgres/
│
├── doc/
│
├── src/
│   ├── backend/
│   ├── bin/
│   ├── common/
│   ├── include/
│   ├── interfaces/
│   ├── pl/
│   ├── port/
│   └── test/
│
├── configure
├── configure.ac
├── GNUmakefile.in
├── Makefile
└── README
```

The exact contents can vary with the checked-out version and generated build files.

Let's understand the important directories.

## 5.1 `src/backend/`

This contains much of PostgreSQL's server-side implementation.

It is one of the most important areas for our journey.

Some major areas:

```text
src/backend/
│
├── access/
├── catalog/
├── commands/
├── executor/
├── lib/
├── main/
├── optimizer/
├── parser/
├── postmaster/
├── replication/
├── storage/
├── tcop/
├── utils/
└── bootstrap/
```

We will study these gradually.

## 5.2 `src/include/`

This contains header files.

Header files commonly declare:

- Functions.
- Data structures.
- Constants.
- Types.
- Interfaces between components.

For example, a C source file may implement a function while a header declares its interface.

A simplified example:

**Header file:**

```c
int calculate_total(int a, int b);
```

**Source file:**

```c
int calculate_total(int a, int b)
{
    return a + b;
}
```

The declaration tells other code how to call the function.

The implementation defines what the function actually does.

PostgreSQL uses many headers and shared interfaces to organise its large codebase.

## 5.3 `src/test/`

This directory contains testing infrastructure.

Testing is extremely important in database engineering.

A change that appears harmless may affect:

- Query results.
- Transaction correctness.
- Concurrency.
- Recovery.
- Data integrity.
- Performance.
- Platform compatibility.

We will explore the testing infrastructure in Module 02.

## 5.4 `src/bin/`

This contains client-side programs and utilities.

PostgreSQL provides tools such as:

- `psql`
- `pg_dump`
- `pg_restore`
- `pg_basebackup`
- `pg_ctl`
- `initdb`

Their implementation and supporting code are part of the wider project.

## 5.5 `src/interfaces/`

This contains interface-related components, including client communication libraries such as libpq.

Applications use client libraries to communicate with PostgreSQL.

---

# 6. PostgreSQL's Major Internal Components 🧩

Before reading thousands of source lines, understand the architecture.

We will explore PostgreSQL as a collection of cooperating subsystems.

## 6.1 The parser — Understanding SQL language

Imagine writing:

```sql
SELECT name
FROM students
WHERE marks > 80;
```

PostgreSQL first needs to understand the structure of this statement.

The parser checks whether the SQL follows the grammar.

It identifies elements such as:

- SELECT.
- FROM.
- WHERE.
- Column names.
- Table names.
- Operators.
- Expressions.

A simplified example:

```text
SQL TEXT
   │
   ▼
PARSER
   │
   ▼
STRUCTURED REPRESENTATION
```

The parser does not directly decide which index is best.

Its job is to recognise the statement's grammatical structure.

Relevant source area:

`src/backend/parser/`

## 6.2 Parse analysis — Understanding meaning

A statement can be syntactically correct but semantically invalid.

Example:

```sql
SELECT unknown_column
FROM students;
```

The syntax may be valid, but the column may not exist.

Parse analysis resolves database objects and checks semantic details such as:

- Table references.
- Column references.
- Data types.
- Operators.
- Function references.
- Permissions and related semantic requirements.

Conceptually:

```text
SQL GRAMMAR
     │
     ▼
PARSED STRUCTURE
     │
     ▼
SEMANTIC ANALYSIS
     │
     ▼
VALIDATED QUERY REPRESENTATION
```

## 6.3 Query rewriter — Transforming query representation

PostgreSQL has a query-rewriting stage.

It can transform queries according to rules and features such as:

- Views.
- Rules.
- Certain query transformations.

For example, querying a view involves working with the view's underlying definition.

The rewriter helps transform the query representation before planning.

Relevant source area:

`src/backend/rewrite/`

## 6.4 Planner — Choosing an execution strategy

Imagine asking:

"How should PostgreSQL find all students with marks greater than 80?"

Possible approaches:

**Approach A — Sequential scan**

Read table rows and evaluate the condition.

**Approach B — Index scan**

Use a suitable index to locate qualifying rows.

Which approach is better?

It depends on:

- Table size.
- Number of matching rows.
- Index availability.
- Statistics.
- Estimated I/O.
- Estimated CPU cost.
- Other plan considerations.

The planner evaluates candidate strategies and chooses a plan.

Relevant source area:

`src/backend/optimizer/`

## 6.5 Executor — Running the selected plan

The planner produces an execution plan.

The executor performs the operations represented by that plan.

For example:

```text
Seq Scan on students
        │
        ▼
Evaluate marks > 80
        │
        ▼
Return matching rows
```

Relevant source area:

`src/backend/executor/`

## 6.6 Storage and access methods

PostgreSQL needs to read and modify stored data.

This involves components such as:

- Heap storage.
- Index access methods.
- Buffer management.
- Storage management.
- WAL.
- Transaction visibility.

Important source areas include:

- `src/backend/access/`
- `src/backend/storage/`

We will study their implementation in greater detail later.

---

# 7. The Complete SQL Execution Journey 🚀

Let's connect everything.

Suppose you execute:

```sql
SELECT
    name,
    marks
FROM students
WHERE marks >= 80
ORDER BY marks DESC;
```

Here is a simplified conceptual journey:

```text
                  SQL QUERY
                     │
                     ▼
              ┌──────────────┐
              │    PARSER    │
              │ Understand   │
              │ SQL grammar  │
              └──────┬───────┘
                     │
                     ▼
              ┌──────────────┐
              │ PARSE ANALYSIS│
              │ Resolve names│
              │ Check meaning│
              └──────┬───────┘
                     │
                     ▼
              ┌──────────────┐
              │   REWRITER   │
              │ Apply query  │
              │ transformations
              └──────┬───────┘
                     │
                     ▼
              ┌──────────────┐
              │   PLANNER    │
              │ Choose plan  │
              └──────┬───────┘
                     │
                     ▼
              ┌──────────────┐
              │   EXECUTOR   │
              │ Run plan     │
              └──────┬───────┘
                     │
                     ▼
             STORAGE / INDEX / BUFFER
                     │
                     ▼
                RESULT ROWS
```

This diagram is intentionally simplified.

Real PostgreSQL execution has additional details, including utility statement handling, portal management, executor lifecycle, parallel execution, error paths and interactions between subsystems.

## 7.1 Observe the execution plan

Create a small table:

```sql
CREATE TABLE source_lab_students (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    marks INTEGER NOT NULL
);
```

Insert sample data:

```sql
INSERT INTO source_lab_students (name, marks)
VALUES
    ('Aarav', 92),
    ('Riya', 76),
    ('Kabir', 85),
    ('Meera', 64),
    ('Ishaan', 89);
```

Now inspect the plan:

```sql
EXPLAIN
SELECT name, marks
FROM source_lab_students
WHERE marks >= 80
ORDER BY marks DESC;
```

You may see plan nodes such as:

```text
Sort
  -> Seq Scan
       Filter: (marks >= 80)
```

The exact plan depends on the PostgreSQL version, statistics, data distribution and configuration.

The important point is that `EXPLAIN` exposes the plan selected by PostgreSQL.

It does not reveal the complete source-code execution path by itself.

That is what we will investigate in this module.

---

# 8. Understanding C Source Code — Your First Steps 👨‍💻

PostgreSQL is primarily written in C.

Before exploring the engine, you need basic C reading skills.

You do not need to become a C expert before starting source exploration.

But you should understand:

- Variables.
- Functions.
- Pointers.
- Structures.
- Arrays.
- Header files.
- Enums.
- Macros.
- Conditional compilation.
- Function calls.
- Memory allocation.
- Return values.
- Error handling.

## 8.1 Functions

A function is a reusable block of instructions.

Example:

```c
int add_numbers(int a, int b)
{
    return a + b;
}
```

This function:

1. Receives two integers.
2. Adds them.
3. Returns the result.

When exploring PostgreSQL, you will frequently encounter function declarations and calls.

## 8.2 Structures

A C structure groups related data.

Example:

```c
struct Student
{
    int id;
    int marks;
};
```

You can think of a structure as a small container holding related fields.

PostgreSQL uses many structures to represent:

- Queries.
- Expressions.
- Execution plans.
- Relations.
- Transactions.
- Memory contexts.
- Storage metadata.

## 8.3 Pointers

Pointers store memory addresses.

Example:

```c
int value = 10;

int *pointer = &value;
```

Here:

- `value` stores 10.
- `&value` represents the address of the variable.
- `pointer` stores that address.
- `*pointer` accesses the value at that address.

PostgreSQL uses pointers extensively because it manages complex data structures and memory.

Do not panic when you see pointers.

Read them slowly and identify what object they refer to.

## 8.4 Header files

Example:

`student.h`

```c
#ifndef STUDENT_H
#define STUDENT_H

struct Student
{
    int id;
    int marks;
};

int calculate_total(int a, int b);

#endif
```

The corresponding implementation:

`student.c`

```c
#include "student.h"

int calculate_total(int a, int b)
{
    return a + b;
}
```

The header declares the interface.

The source file provides the implementation.

PostgreSQL's headers are much more complex, but the principle is similar.

---

# 9. Important PostgreSQL Source-Code Concepts 🧠

When reading the source, you will encounter concepts that are less common in ordinary application programming.

Let's introduce some of them.

## 9.1 Memory contexts

PostgreSQL uses a memory-context system to manage groups of memory allocations.

Imagine a classroom:

```text
CLASSROOM
   │
   ├── Student Group A
   │      ├── Notebook
   │      ├── Pen
   │      └── Book
   │
   ├── Student Group B
   │      ├── Notebook
   │      └── Book
   │
   └── Student Group C
          └── Notebook
```

If Group A finishes its activity, you may want to release all its temporary resources together.

Memory contexts provide structured allocation and cleanup.

They are especially useful in a long-running database server where many operations create temporary data.

Important source area:

`src/backend/utils/mmgr/`

## 9.2 Error handling

A database engine must handle failures safely.

Examples:

- Invalid SQL.
- Missing tables.
- Permission failures.
- Storage errors.
- Constraint violations.
- Transaction conflicts.

PostgreSQL uses an internal error-reporting framework.

You will encounter macros such as:

```c
ereport(ERROR,
        (errmsg("Example error")));
```

This is not ordinary C error handling.

PostgreSQL has its own error and transaction-control conventions, so source-code investigations must understand how these mechanisms interact.

## 9.3 Process architecture

PostgreSQL uses a process-based server architecture.

A client connection is typically handled by a backend process.

The postmaster supervises the server and participates in connection management and process lifecycle.

There are also background processes and parallel workers.

Conceptually:

```text
                POSTMASTER
                    │
       ┌────────────┼─────────────┐
       ▼            ▼             ▼
    Backend 1    Backend 2    Background
       │            │          Processes
       ▼            ▼
    Client A     Client B
```

This connects directly to L1 and L2.

Relevant source areas include:

- `src/backend/postmaster/`
- `src/backend/main/`

## 9.4 Shared memory

Processes need to coordinate and access shared state.

PostgreSQL uses shared-memory facilities for structures such as shared buffers and other coordination data.

This is different from ordinary private memory belonging to one process.

## 9.5 Buffer manager

The buffer manager manages PostgreSQL's shared buffer cache.

Imagine a library:

- Disk is the storage room.
- Shared buffers are the books currently available at the reading desk.
- A backend requests a page.
- PostgreSQL checks whether it is already available.
- If necessary, the page is read into a buffer.

This connects to the buffer cache concepts studied in L1.

Relevant source area:

`src/backend/storage/buffer/`

## 9.6 WAL

WAL records changes required for crash recovery and supports replication.

Conceptually:

```text
DATABASE CHANGE
      │
      ▼
WAL RECORD GENERATION
      │
      ▼
WAL BUFFER
      │
      ▼
WAL STORAGE
      │
      ▼
RECOVERY / REPLICATION
```

The exact write and durability behaviour depends on transaction settings, commit behaviour and configuration.

Relevant source area:

`src/backend/access/transam/`

## 9.7 MVCC

MVCC allows transactions to work with snapshots and row versions.

The source implementation involves transaction visibility, tuple headers, snapshots and related mechanisms.

It is not one isolated function.

You will investigate it through multiple connected components.

---

# 10. Building PostgreSQL from Source on Arch Linux 🐧

Now we move from reading source code to building it.

A source build produces a PostgreSQL installation from the source repository you checked out.

This is important because later you will want to debug the actual development build.

## 10.1 Install development tools

On Arch Linux:

```bash
sudo pacman -Syu
```

Install common build tools:

```bash
sudo pacman -S --needed \
    base-devel \
    git \
    gcc \
    clang \
    gdb \
    readline \
    zlib \
    perl \
    bison \
    flex \
    pkgconf
```

Some dependencies are optional for a basic build.

The required dependencies depend on the PostgreSQL configuration options and version.

Do not remove your existing PostgreSQL installation simply to begin source exploration.

We will use an isolated installation prefix.

## 10.2 Configure the source build

Enter the cloned repository:

```bash
cd postgres
```

Create an installation directory:

```bash
mkdir -p "$HOME/opt/postgresql-source"
```

Configure:

```bash
./configure \
    --prefix="$HOME/opt/postgresql-source" \
    --enable-debug \
    --enable-cassert
```

### What do these options mean?

**`--prefix`**

Defines the installation location.

This avoids replacing system PostgreSQL files.

**`--enable-debug`**

Enables debugging-oriented build support.

**`--enable-cassert`**

Enables assertion checks that help detect violated internal assumptions.

Assertions can add overhead and are intended for development and testing rather than ordinary production deployment.

Configuration can fail if a required dependency is missing.

Read the error rather than blindly repeating the command.

## 10.3 Compile PostgreSQL

```bash
make -j2
```

This compiles the source.

Why `-j2`?

It allows two parallel build jobs.

For a machine with limited RAM, starting with a small job count is safer.

## 10.4 Run regression tests

```bash
make check
```

This runs PostgreSQL's basic regression tests using the build's test infrastructure.

A successful result provides evidence that the build passes those tests in your environment.

It does not prove that every PostgreSQL feature is correct.

## 10.5 Install the development build

```bash
make install
```

The installation goes into the configured prefix.

It should not overwrite your system installation when the prefix is kept separate.

## 10.6 Verify the built binary

```bash
"$HOME/opt/postgresql-source/bin/postgres" --version
```

Inspect the available command-line tools:

```bash
"$HOME/opt/postgresql-source/bin/psql" --version
```

You have now built a PostgreSQL development installation from source. 🎉

---

# 11. Create an Isolated Development Cluster 🧪

We do not want to experiment on valuable database data.

Create a separate cluster for source-code experiments.

## 11.1 Create the data directory

```bash
mkdir -p "$HOME/pg-source-lab/data"
```

## 11.2 Initialise the cluster

```bash
"$HOME/opt/postgresql-source/bin/initdb" \
    -D "$HOME/pg-source-lab/data"
```

This creates a new PostgreSQL cluster.

Remember:

`initdb` initialises a cluster; it does not create an ordinary SQL database.

## 11.3 Start the server

```bash
"$HOME/opt/postgresql-source/bin/pg_ctl" \
    -D "$HOME/pg-source-lab/data" \
    -l "$HOME/pg-source-lab/server.log" \
    -o "-p 55432" \
    start
```

We use port `55432` to reduce the chance of conflicting with another local PostgreSQL instance.

## 11.4 Connect

```bash
"$HOME/opt/postgresql-source/bin/psql" \
    -p 55432 \
    -d postgres
```

Check the version:

```sql
SELECT version();
```

## 11.5 Stop the development server

```bash
"$HOME/opt/postgresql-source/bin/pg_ctl" \
    -D "$HOME/pg-source-lab/data" \
    stop
```

Always use the appropriate server controls to stop the development instance.

Do not remove its data directory while it is running.

---

# 12. Learning to Navigate a Large C Codebase 🔎

Now that the repository exists, we need to learn how to explore it efficiently.

Reading source code line by line from the beginning is not a good strategy.

A better approach is to start with a concept or function and follow its relationships.

## 12.1 Search for files

Find parser-related files:

```bash
find src/backend/parser -maxdepth 2 -type f
```

Find C source files:

```bash
find src/backend -name '*.c'
```

Find header files:

```bash
find src/include -name '*.h'
```

## 12.2 Search for symbols

If `ripgrep` is installed:

```bash
rg "standard_ExecutorStart" src/
```

Search for declarations or uses:

```bash
rg "ExecutorStart" src/backend src/include
```

A search result is a starting point.

It does not automatically tell you whether a match is a declaration, definition, call site or comment.

Inspect the surrounding code.

## 12.3 Understand function relationships

Suppose you find:

```c
ExecutorStart(...)
```

You should investigate:

1. Where is it declared?
2. Where is it implemented?
3. Who calls it?
4. What parameters does it receive?
5. What structures does it access?
6. What functions does it call?
7. What happens when it fails?
8. What tests exercise the behaviour?

This is called tracing an execution path.

## 12.4 Useful tools

| Tool | Purpose |
|---|---|
| `rg` | Fast text and symbol search |
| `grep` | Search text |
| `find` | Locate files |
| `less` | Read source files |
| `git log` | Inspect history |
| `git blame` | Inspect line history |
| `git diff` | Compare modifications |
| `gdb` | Debug program execution |
| `ctags` | Navigate symbols |
| `clangd` | C language navigation and assistance |

You do not need all of them immediately.

Start with Git, `rg`, `less` and your preferred editor.

---

# 13. Reading PostgreSQL Function Implementations 🧩

Let's learn how to read a function systematically.

Suppose a function looks like this:

```c
static void
example_function(int value)
{
    if (value < 0)
        return;

    process_value(value);
}
```

We can break it down:

| Element | Meaning |
|---|---|
| `static` | Internal linkage in this translation unit |
| `void` | No return value |
| `example_function` | Function name |
| `int value` | Parameter |
| `if` | Conditional execution |
| `return` | Exit function |
| `process_value` | Another function call |

Real PostgreSQL functions may use macros, complex structures and specialised error-handling patterns.

Do not try to understand every macro immediately.

Instead:

1. Identify the function.
2. Identify its parameters.
3. Identify its return type.
4. Read the first few statements.
5. Follow important calls.
6. Understand error paths.
7. Locate relevant data structures.

## 13.1 Understand structures before chasing pointers

Suppose a function receives:

```c
Query *query;
```

This tells us that `query` is a pointer to a `Query` structure.

The next step is to find the structure definition.

Search:

```bash
rg "typedef struct Query|struct Query" src/include
```

The exact declaration may be in a header or related source location.

Inspect the fields.

This helps you understand what information the function receives and modifies.

## 13.2 Macros

PostgreSQL uses macros extensively.

Example:

```c
#define MAX_STUDENTS 100
```

The preprocessor replaces the macro name with its defined value during preprocessing.

PostgreSQL uses macros for:

- Error reporting.
- Assertions.
- List handling.
- Type operations.
- Platform compatibility.
- Internal convenience functions.

A macro may look like a function call but behave differently.

When investigating one, find its definition before assuming its semantics.

---

# 14. Following the Query Execution Path in Source Code 🔬

This is the central investigation of Module 01.

We will connect an ordinary SQL query with the actual source implementation.

## 14.1 Start with the query lifecycle

PostgreSQL's frontend/backend processing includes several important layers.

A simplified journey:

```text
CLIENT
  │
  ▼
CONNECTION / BACKEND
  │
  ▼
QUERY RECEIPT
  │
  ▼
RAW PARSING
  │
  ▼
PARSE ANALYSIS
  │
  ▼
QUERY REWRITING
  │
  ▼
PLANNING
  │
  ▼
EXECUTION
  │
  ▼
RESULT DELIVERY
```

Some details differ between simple-query and extended-query protocol flows.

We will initially study the conceptual path and later trace specific functions.

## 14.2 Query processing entry points

The source areas worth exploring include:

- `src/backend/tcop/`
- `src/backend/parser/`
- `src/backend/rewrite/`
- `src/backend/optimizer/`
- `src/backend/executor/`

The `tcop` area is especially useful for understanding traffic-cop and query-processing control flow.

A useful starting point is to search for relevant functions:

```bash
rg "exec_simple_query" src/backend
```

Then inspect the implementation and follow its function calls.

Another useful search:

```bash
rg "pg_parse_query" src/backend
```

Do not assume that one function represents the entire query lifecycle.

Different protocol paths, statement types and execution modes can follow different routes.

## 14.3 Parser investigation

Start by exploring:

```text
src/backend/parser/
```

Look for parser grammar and parser-related implementation files.

PostgreSQL uses grammar-generation tooling in its build process.

The parser's job is to transform SQL text into structured representations.

Research questions:

- Where is the grammar defined?
- How is the parser generated?
- How are tokens recognised?
- What structures represent parsed statements?
- How are syntax errors reported?

## 14.4 Planner investigation

Explore:

```text
src/backend/optimizer/
```

Questions:

- Where are planning entry points?
- How are relations represented?
- How are paths generated?
- How are costs estimated?
- How is the final plan selected?
- How are join alternatives considered?

The planner is large.

Do not attempt to understand all optimisation algorithms in one sitting.

Begin with one simple SELECT statement and follow the high-level path.

## 14.5 Executor investigation

Explore:

```text
src/backend/executor/
```

Questions:

- Where does executor startup occur?
- How are plan nodes represented?
- How are rows produced?
- How are scans executed?
- How are joins executed?
- How are executor resources released?

Connect your findings with familiar plan nodes such as:

- Seq Scan.
- Index Scan.
- Nested Loop.
- Hash Join.
- Sort.
- Aggregate.

## 14.6 Source investigation report

Prepare a document:

`query-execution-investigation.md`

Use this structure:

```text
# Query Execution Investigation

## PostgreSQL Version

## Git Commit

## SQL Statement

## Protocol Path

## Parser Entry Point

## Parse Analysis

## Query Rewriting

## Planner Entry Point

## Executor Entry Point

## Important Functions

## Important Structures

## Execution Observations

## Source References

## Questions for Further Investigation
```

Do not invent a function relationship because it appears logical.

Verify each relationship in the source.

---

# 15. How to Investigate PostgreSQL's Internal Components 🧠

Now we will create a component research map.

This is not a demand to understand every component immediately.

It is a guide for future exploration.

## 15.1 Parser

Directory:

`src/backend/parser/`

Research:

- Grammar.
- Token handling.
- Raw parse trees.
- Parse analysis.
- Expression transformation.

## 15.2 Query planner

Directory:

`src/backend/optimizer/`

Research:

- Query planning.
- Path generation.
- Cost estimation.
- Join planning.
- Plan creation.
- Statistics usage.

## 15.3 Executor

Directory:

`src/backend/executor/`

Research:

- Executor lifecycle.
- Plan states.
- Scan nodes.
- Join nodes.
- Tuple processing.
- Resource cleanup.

## 15.4 Storage and access methods

Directories:

- `src/backend/access/`
- `src/backend/storage/`

Research:

- Heap access.
- Index access methods.
- Buffer manager.
- Storage manager.
- Relation files.
- Page management.

## 15.5 Transaction management

Relevant area:

`src/backend/access/transam/`

Research:

- Transaction state.
- Commit processing.
- Snapshots.
- WAL.
- Recovery.
- Checkpoint-related behaviour.

## 15.6 Vacuum and maintenance

Relevant areas include:

- `src/backend/access/heap/`
- `src/backend/commands/`
- `src/backend/postmaster/`

Research:

- Vacuum implementation.
- Heap tuple cleanup.
- Freezing.
- Autovacuum launcher.
- Worker processes.

A subsystem may span multiple directories, so directory names should not be treated as complete architectural boundaries.

---

# 16. Source-Code Research — How to Read Commit History 📜

Source code tells you what the implementation currently does.

Git history can help explain why it was changed.

Imagine finding a function that has a complicated condition.

You want to know:

- Why was this condition added?
- Which problem was it solving?
- Was there a performance issue?
- Was a correctness bug fixed?
- Did the implementation change across releases?

Git history is extremely useful here.

## 16.1 Inspect recent changes

```bash
git log --oneline -20
```

## 16.2 Inspect a particular file's history

```bash
git log --oneline -- src/backend/executor/execMain.c
```

The exact path may differ depending on what you are investigating.

## 16.3 Inspect a commit

```bash
git show COMMIT_ID
```

Replace `COMMIT_ID` with an actual commit hash.

## 16.4 Inspect line history

```bash
git blame src/backend/executor/execMain.c
```

This shows which commits last modified particular lines.

Important warning:

`git blame` identifies the commit associated with a line, not necessarily the original author of the design idea or the person responsible for the entire behaviour.

Follow the related history before drawing conclusions.

## 16.5 Research workflow

```text
FIND INTERESTING CODE
        │
        ▼
IDENTIFY FUNCTION
        │
        ▼
INSPECT CURRENT IMPLEMENTATION
        │
        ▼
CHECK GIT HISTORY
        │
        ▼
READ RELATED COMMIT
        │
        ▼
UNDERSTAND ORIGINAL MOTIVATION
        │
        ▼
WRITE INVESTIGATION NOTES
```

---

# 17. Understanding Build Systems and Configuration ⚙️

When you compile PostgreSQL, the build system controls how source files become executable software.

PostgreSQL uses configuration scripts and Makefiles.

Important files include:

- `configure`
- `configure.ac`
- `GNUmakefile.in`
- Various `Makefile` files.

## 17.1 What is configuration?

A software project may support multiple operating systems, compilers and optional dependencies.

Configuration checks which features are available.

For example:

- Is a compiler installed?
- Is a required library available?
- Which platform features are supported?
- Which optional capabilities can be enabled?

The configuration process generates build settings.

## 17.2 What is Make?

Make is a build automation tool.

It reads Makefiles to determine how targets should be built.

Example:

```makefile
hello:
	echo "Hello"
```

Run:

```bash
make hello
```

Make executes the command associated with the target.

PostgreSQL's build system is much more complex because it handles many components and platform configurations.

## 17.3 Debug build versus release build

A debug-oriented build may include:

- Debugging symbols.
- Additional assertions.
- Diagnostic support.
- Less aggressive optimisation, depending on configuration.

A production-oriented build generally prioritises deployment requirements and performance.

The exact differences depend on build configuration.

For L6 investigations, debug-friendly builds are valuable because they make source-level debugging easier.

---

# 18. Introduction to GDB — Seeing Code Execute 🐛

Reading source code is useful.

Watching a program execute is even more informative.

GDB is the GNU Debugger.

It allows you to inspect program execution.

You can:

- Set breakpoints.
- Step through instructions.
- Inspect variables.
- View call stacks.
- Examine memory.
- Continue execution.

We will study debugging more deeply in Module 02.

For now, understand the basic workflow.

## 18.1 Start GDB

You can use GDB with a suitable debug-enabled executable.

For a PostgreSQL development server:

```bash
gdb --args \
    "$HOME/opt/postgresql-source/bin/postgres" \
    -D "$HOME/pg-source-lab/data" \
    -p 55432
```

Start the program inside GDB:

```gdb
run
```

Set a breakpoint:

```gdb
break main
```

However, a server process may create additional processes and follow different execution paths.

A breakpoint in one process is not automatically a breakpoint in every backend process.

Debugging PostgreSQL therefore requires understanding its process architecture.

## 18.2 Useful GDB commands

```gdb
break function_name
```

Set a breakpoint.

```gdb
run
```

Start execution.

```gdb
next
```

Execute the next source line without stepping into function calls.

```gdb
step
```

Step into a function call.

```gdb
continue
```

Resume execution.

```gdb
backtrace
```

Show the current call stack.

```gdb
print variable_name
```

Inspect a variable.

```gdb
quit
```

Exit GDB.

Some debugging commands require a running program and suitable debug symbols.

---

# 19. Technical Research — Thinking Like a Systems Engineer 🔬

A source-code engineer must ask better questions.

Suppose you observe:

```text
A query takes longer after an upgrade.
```

A weak investigation says:

"PostgreSQL became slower."

A strong investigation asks:

1. Which exact PostgreSQL versions are being compared?
2. Is the query identical?
3. Is the schema identical?
4. Are statistics comparable?
5. Are indexes identical?
6. Is the dataset identical?
7. Are configuration settings identical?
8. Is the hardware identical?
9. Is the workload identical?
10. Is the difference reproducible?

This is experimental thinking.

## 19.1 Fact, hypothesis and conclusion

Keep these separate:

| Category | Example |
|---|---|
| Observation | Query execution time increased |
| Hypothesis | Planner selected a less efficient plan |
| Experiment | Compare execution plans and statistics |
| Result | Plan changed after the upgrade |
| Conclusion | The plan change is associated with the measured regression |
| Further research | Determine why the planner selected that plan |

A result may support a hypothesis without proving every possible cause.

## 19.2 Use a research notebook

For each investigation:

```text
Research ID:

Research Question:

Background:

PostgreSQL Version:

Git Commit:

Environment:

Initial Observation:

Hypothesis:

Experimental Method:

Commands:

Results:

Interpretation:

Limitations:

Conclusion:

Next Questions:
```

This habit is valuable in open-source work, university research and professional engineering.

---

# 20. Practical Lab 01 — Explore the Repository 🧪

### Objective

Understand the top-level PostgreSQL source layout.

### Tasks

Clone the repository:

```bash
git clone https://github.com/postgres/postgres.git
cd postgres
```

Inspect the top-level files:

```bash
ls
```

Inspect the backend:

```bash
find src/backend -maxdepth 1 -type d
```

Inspect the include directory:

```bash
find src/include -maxdepth 1 -type d
```

Inspect the test directory:

```bash
find src/test -maxdepth 1 -type d
```

### Questions

1. What is the purpose of `src/backend/`?
2. What is the purpose of `src/include/`?
3. Why does a large software project need tests?
4. Why are build files required?
5. Why should you record the exact Git commit?

### Deliverable

Create:

`repository-structure-investigation.md`

Include the directories you inspected and your explanation of their responsibilities.

---

# 21. Practical Lab 02 — Find the Query Processing Components 🔍

### Objective

Locate important SQL-processing implementation areas.

Explore:

```bash
ls src/backend/parser
```

```bash
ls src/backend/rewrite
```

```bash
ls src/backend/optimizer
```

```bash
ls src/backend/executor
```

Search for query-processing functions:

```bash
rg "exec_simple_query" src/backend
```

```bash
rg "pg_parse_query" src/backend
```

Search for executor-related symbols:

```bash
rg "ExecutorStart" src/backend src/include
```

### Tasks

For each function you investigate:

1. Locate its implementation.
2. Locate its declaration if applicable.
3. Identify its callers.
4. Identify important parameters.
5. Identify the structures it uses.
6. Read relevant comments.
7. Record any uncertainties.

### Deliverable

Create:

`query-processing-source-map.md`

Do not guess function relationships.

Record only relationships verified in the source.

---

# 22. Practical Lab 03 — Build PostgreSQL from Source 🛠️

### Objective

Compile a local development version.

Follow the build steps from Section 10.

After building, verify:

```bash
"$HOME/opt/postgresql-source/bin/postgres" --version
```

Then run:

```bash
make check
```

Record:

- Build configuration.
- Compiler version.
- Build duration.
- Test result.
- Any warnings.
- Any failures.
- Relevant environment details.

### Deliverable

Create:

`postgresql-source-build-report.md`

A failed build is not automatically a failed learning exercise.

A correctly diagnosed build failure can be useful evidence.

---

# 23. Practical Lab 04 — Investigate One SQL Query 🧠

### Objective

Connect SQL execution concepts with PostgreSQL's source layout.

Use:

```sql
SELECT name, marks
FROM source_lab_students
WHERE marks >= 80
ORDER BY marks DESC;
```

First inspect the plan:

```sql
EXPLAIN
SELECT name, marks
FROM source_lab_students
WHERE marks >= 80
ORDER BY marks DESC;
```

Then investigate:

- Parser directory.
- Parse analysis.
- Query rewriting.
- Planner directory.
- Executor directory.
- Relevant function definitions.
- Relevant structures.

You are not expected to understand the entire implementation yet.

The objective is to build a verified map of the query's major processing stages.

### Deliverable

Create:

`query-execution-source-investigation.md`

---

# 24. Practical Lab 05 — Explore Git History 📜

### Objective

Understand why an implementation changed.

Choose one source file related to the component you are studying.

Inspect its history:

```bash
git log --oneline -- path/to/source-file.c
```

Select a commit:

```bash
git show COMMIT_ID
```

Inspect line history:

```bash
git blame path/to/source-file.c
```

### Investigation questions

1. What changed?
2. Which lines were modified?
3. What was the commit message?
4. Was a test added?
5. Was documentation changed?
6. What problem was the change intended to address?
7. What questions remain unanswered?

### Deliverable

Create:

`postgresql-commit-history-investigation.md`

---

# 25. Industry Relevance — Why This Skill Matters 🏢

Source-code exploration is not limited to PostgreSQL.

The same skills apply to many engineering domains.

| Domain | Source-code investigation example |
|---|---|
| Operating systems | Investigate scheduler behaviour |
| Databases | Investigate query execution |
| Compilers | Investigate optimisation passes |
| Networking | Investigate packet processing |
| Android | Investigate framework behaviour |
| Distributed systems | Investigate replication |
| Storage systems | Investigate filesystem operations |
| Programming runtimes | Investigate garbage collection |

The common skill is learning how to understand a complex system through its implementation.

This is why L6 is valuable beyond one database technology.

---

# 26. AKTU and GATE Academic Connections 🎓

Although this module focuses on source-code engineering, several concepts connect with academic CSE foundations.

## AKTU-oriented questions

**Q1. What is source code?**

Source code is a human-readable representation of program instructions written in a programming language.

**Q2. What is a compiler?**

A compiler translates source code into a lower-level representation, commonly object code or machine code, depending on the language and toolchain.

**Q3. What is a repository?**

A repository is a managed collection of project files and version history.

**Q4. What is Git?**

Git is a distributed version-control system used to track and manage changes in software projects.

**Q5. Differentiate source files and header files in C.**

Source files generally contain function implementations, while header files commonly contain declarations, types, macros and interfaces.

**Q6. What is debugging?**

Debugging is the systematic process of investigating and correcting defects in software.

**Q7. What is regression testing?**

Regression testing checks whether software changes have unintentionally broken previously working behaviour.

## GATE-oriented conceptual questions

**Q1. What is the difference between a compiler and a linker?**

A compiler translates source code into object code, while a linker combines object files and required libraries into a program.

**Q2. What is the purpose of a function declaration?**

It tells the compiler about a function's interface, including its return type and parameters.

**Q3. What does a pointer store in C?**

A pointer stores a memory address.

**Q4. Why are structures useful in systems programming?**

They group related data fields into a single composite type.

**Q5. Why is source-code version identification important in research?**

Because implementation behaviour can change across commits and releases, so an investigation must be reproducible against a known source version.

---

# 27. Knowledge Check — Can You Navigate the Engine? 🧩

Answer without looking at the earlier explanations.

1. What is source code?
2. What is the difference between source code and an executable?
3. What is a Git repository?
4. What is a commit?
5. What is a branch?
6. What does HEAD represent?
7. Why is `src/backend/` important?
8. What is the purpose of `src/include/`?
9. What is the difference between a parser and a planner?
10. What is parse analysis?
11. What does the query rewriter do?
12. What is the executor responsible for?
13. What are C pointers?
14. Why does PostgreSQL use memory contexts?
15. What is the purpose of shared buffers?
16. Why does PostgreSQL generate WAL?
17. What is a debug build?
18. What does GDB do?
19. Why is Git history useful?
20. What makes a source-code investigation reproducible?

---

# 28. Module 01 Mastery Checklist ✅

## Source-code fundamentals

- [ ] I understand source code and compiled software.
- [ ] I understand repositories, commits and branches.
- [ ] I can inspect Git history.
- [ ] I can identify the exact source commit.
- [ ] I can navigate PostgreSQL's repository.

## PostgreSQL architecture

- [ ] I understand the parser's role.
- [ ] I understand parse analysis.
- [ ] I understand query rewriting.
- [ ] I understand planning.
- [ ] I understand execution.
- [ ] I understand the relationship between storage, buffers and WAL.
- [ ] I can connect source areas to database concepts.

## Development environment

- [ ] I can clone PostgreSQL.
- [ ] I can configure a source build.
- [ ] I can compile PostgreSQL.
- [ ] I can run basic regression tests.
- [ ] I can install an isolated development build.
- [ ] I can start and stop an isolated cluster.

## Source navigation

- [ ] I can search for functions.
- [ ] I can locate structures.
- [ ] I can inspect header files.
- [ ] I can follow function calls.
- [ ] I can inspect commit history.
- [ ] I can record verified source references.

## Research

- [ ] I can write an investigation question.
- [ ] I can separate observations from hypotheses.
- [ ] I can document my environment.
- [ ] I can reproduce my investigation.
- [ ] I can explain limitations.

---

# 29. Module 01 Deliverables — Your Source-Code Research Portfolio 📁

Create the following structure:

```text
postgresql-l6-module-01/
│
├── README.md
│
├── 01-repository-exploration/
│   └── repository-structure-investigation.md
│
├── 02-architecture/
│   ├── postgresql-component-map.md
│   └── query-processing-source-map.md
│
├── 03-build/
│   └── postgresql-source-build-report.md
│
├── 04-query-investigation/
│   └── query-execution-source-investigation.md
│
├── 05-git-history/
│   └── postgresql-commit-history-investigation.md
│
└── 06-research-notes/
    └── source-code-research-notebook.md
```

Do not create empty reports merely to satisfy the folder structure.

Each file should contain actual investigation evidence.

---

# 30. Final Challenge — Become the Source-Code Investigator 🔥

You are given this situation:

A developer reports that a particular SQL query behaves differently after a PostgreSQL upgrade.

Your task is to investigate it.

You must:

1. Record both PostgreSQL versions.
2. Identify the exact source commits.
3. Reproduce the query behaviour.
4. Inspect the execution plans.
5. Identify relevant parser, planner or executor components.
6. Locate important functions and structures.
7. Inspect the implementation history.
8. Record your observations.
9. Form a hypothesis.
10. Identify what additional experiments are required.

You are not required to produce a code patch in this module.

That belongs to the next engineering stage.

Your success is measured by the quality and reproducibility of your investigation.

---

# 31. Module 01 Completion Standard 🏆

You have completed Module 01 when you can independently:

- Explore the PostgreSQL source repository.
- Explain its major internal components.
- Build an isolated development version.
- Navigate important C implementation files.
- Connect SQL processing concepts to source areas.
- Inspect Git history.
- Follow a verified execution path.
- Produce a structured research report.

The objective is not to memorise thousands of functions.

The objective is to know how to investigate them.

That is a much more powerful skill.

---

# 32. Next Module — Module 02: Bug Reproduction, Regression Testing, Benchmarking and Patch Development 🐛

Now that you can navigate PostgreSQL's source code, we need to learn how to investigate actual defects.

In Module 02, we will explore:

1. What makes software behaviour a bug.
2. How to create a minimal reproducible example.
3. How PostgreSQL's regression tests work.
4. How to investigate failing tests.
5. How to use GDB.
6. How to understand assertions and debug builds.
7. How to design repeatable benchmarks.
8. How to compare performance before and after changes.
9. How to prepare a small patch.
10. How to validate a proposed implementation change.

The transition will be:

```text
MODULE 01
Understand the source
       │
       ▼
MODULE 02
Investigate and improve behaviour
       │
       ▼
MODULE 03
Contribute improvements to the community
```

And remember:

You do not need to understand the entire PostgreSQL engine today.

Even experienced developers investigate one function, one test or one execution path at a time.

**One source file, one experiment, one discovery at a time.** 🧠🔬

---

**End of PostgreSQL L6 — Module 01.** 🎓

**Status:** Learning material delivered; practical mastery pending.  
**Next:** PostgreSQL L6 — Module 02: Bug Reproduction, Regression Testing, Benchmarking and Patch Development.
