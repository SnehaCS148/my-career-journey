# SQLite L6 — Innovate 🧬
## Module 01 — SQLite Source-Code Architecture and Research Exploration 🔬

**Suggested filename:** `01-sqlite-source-code-architecture-and-research-exploration.md` 📄

**Learning tier:** Tier A — Deep Engineering 🏆  
**Mastery level:** L6 — Innovate 🧬  
**Technology:** SQLite 🗄️  
**Module:** 01 of 05 🎯  
**Prerequisites:** SQLite L1–L5, basic C programming and data structures 📚

---

# 1. Welcome to the SQLite Source-Code Laboratory! 🧪

Imagine karo tum ek smartphone application open karte ho. 📱

Application mein tum apna learning progress save karte ho.

```text
You click SAVE
       |
       v
Application sends SQL
       |
       v
SQLite processes SQL
       |
       v
Data gets stored
       |
       v
Application confirms SAVE
```

Ab tak tumne ye process application developer ki nazar se samjha hai. 😎

Lekin ab ek interesting question hai:

**SQLite ke andar exactly kya hota hai jab application SQL statement execute karti hai?** 🤔

Kya SQLite directly SQL ko disk par write kar deta hai?

Nahi! 😂

SQL processing ke beech multiple internal components participate karte hain.

For example:

- Tokenizer SQL text ko tokens mein divide karta hai. 🔤
- Parser SQL grammar ko understand karta hai. 🧩
- Query planner execution strategy select karta hai. 🧠
- Code generator executable instructions prepare karta hai. ⚙️
- VDBE instructions execute karta hai. 🚀
- B-tree subsystem database structures manage karta hai. 🌳
- Pager subsystem database pages aur storage coordination handle karta hai. 💾
- VFS operating-system file operations provide karta hai. 🖥️

Aaj hum in components ke actual implementation ko explore karna start karenge.

---

# 2. What Is Source-Code Engineering? 💻

## 2.1 Source Code Kya Hota Hai?

Source code woh human-readable instructions hain jinhe developers programming languages mein likhte hain.

Example:

```c
#include <stdio.h>

int main(void) {
    printf("Hello, SQLite!\n");
    return 0;
}
```

Ye C language ka program hai.

Compiler is source code ko machine-executable form mein translate karta hai.

### Source Code to Executable

```text
        C SOURCE CODE
              |
              v
           COMPILER
              |
              v
         OBJECT FILES
              |
              v
            LINKER
              |
              v
          EXECUTABLE
              |
              v
           RUNNING
           PROGRAM
```

SQLite bhi C language mein implemented hai.

Isliye SQLite internals explore karne ke liye C language ki understanding important hai.

## 2.2 Source-Code Engineering vs Application Development

| Application development | Source-code engineering |
|---|---|
| Existing database use karna | Database implementation study karna |
| SQL queries likhna | SQL processing implementation investigate karna |
| Index create karna | Index structures ka source study karna |
| Transaction execute karna | Transaction implementation trace karna |
| Errors handle karna | Error generation and propagation investigate karna |

Dono skills important hain.

Application developer SQLite ko use karta hai, jabki source-code engineer SQLite ke internal behaviour ko deeply investigate karta hai.

---

# 3. C Programming Foundations Required for SQLite Internals 🧠

Bhai, ab hum ek important foundation establish karenge. 🧱

SQLite source code mein enter karne se pehle C programming ke kuch concepts comfortable hone chahiye.

## 3.1 Variables and Data Types

Variable ek named storage location hota hai.

```c
int age = 20;
float temperature = 36.5f;
char grade = 'A';
```

SQLite source code mein variables different information represent karte hain.

For example:

- Page numbers.
- Memory addresses.
- Record lengths.
- Transaction states.
- Error codes.

## 3.2 Functions

Function reusable instructions ka group hota hai.

```c
int add(int a, int b) {
    return a + b;
}
```

SQLite source code mein thousands of function definitions aur function calls milenge.

Example conceptual call:

```text
sqlite3_prepare_v2()
        |
        v
SQL preparation
        |
        v
Internal processing
```

Actual internal call path statement type aur SQLite version ke according vary kar sakta hai.

## 3.3 Pointers

Pointer ek variable hai jo memory address store karta hai.

```c
int value = 100;
int *ptr = &value;
```

Here:

- `value` stores 100.
- `&value` means address of value.
- `ptr` stores that address.
- `*ptr` accesses the value at that address.

SQLite mein pointers bahut important hain because database engine memory structures ko extensively use karta hai.

## 3.4 Structures

Structure related information ko ek group mein organise karta hai.

```c
struct Student {
    int id;
    int age;
};
```

SQLite source mein structures internal objects represent karte hain.

For example, SQLite has structures associated with:

- Database connections.
- Prepared statements.
- Database pages.
- B-tree cursors.
- Virtual-machine instructions.

Exact fields and definitions source version ke saath change ho sakte hain.

## 3.5 Memory Allocation

Programs ko runtime par memory allocate karni pad sakti hai.

```c
#include <stdlib.h>

int main(void) {
    int *number = malloc(sizeof(int));

    if (number == NULL) {
        return 1;
    }

    *number = 100;

    free(number);

    return 0;
}
```

SQLite internal memory management ke liye apne allocation interfaces aur configurable memory-management mechanisms provide karta hai.

Important concepts:

- Allocation.
- Deallocation.
- Ownership.
- Lifetime.
- Memory leaks.
- Buffer boundaries.
- Alignment.

## 3.6 Macros and Preprocessor

C preprocessor compilation se pehle source code ko process karta hai.

Example:

```c
#define MAX_VALUE 100

int value = MAX_VALUE;
```

SQLite source mein macros ka extensive use hota hai.

You will encounter:

- Conditional compilation.
- Feature configuration.
- Platform-specific code.
- Internal helper macros.
- Debugging macros.

**Important:** Macro ko ordinary function samajhkar read mat karna; macro expansion ke rules different hote hain.

---

# 4. Understanding the SQLite Source Repository 🌍

Ab hum actual SQLite source repository explore karenge.

Official resources:

- [SQLite Official Source Repository](https://sqlite.org/src/?utm_source=chatgpt.com)
- [SQLite Source Documentation](https://sqlite.org/docs.html?utm_source=chatgpt.com)
- [SQLite Architecture Documentation](https://sqlite.org/arch.html?utm_source=chatgpt.com)
- [SQLite Download Page](https://sqlite.org/download.html?utm_source=chatgpt.com)

## 4.1 SQLite Uses Fossil

SQLite ka official source repository Fossil version-control system use karta hai.

Fossil is a distributed version-control system.

Git aur Fossil dono version-control systems hain, lekin unke commands aur project workflows different hain.

| Feature | Git | Fossil |
|---|---|---|
| Version control | Yes | Yes |
| Distributed history | Yes | Yes |
| Branching | Yes | Yes |
| Commit history | Yes | Yes |
| Project workflow | Git-centric ecosystem | Integrated project features |

Git tumhare personal research projects aur many open-source repositories ke liye useful rahega.

Fossil SQLite ke official repository workflow ko understand karne ke liye important hai.

## 4.2 Explore SQLite Repository

Start by visiting the official repository.

Observe:

1. Main source tree.
2. Historical changes.
3. Check-in information.
4. Branches.
5. Project documentation.
6. Test-related material.
7. Development discussions.

Do not start editing random files immediately. 😂

Pehle repository ko samjho.

## 4.3 Source Distribution vs Repository

There are two useful ways to access SQLite source:

**Source repository:** Development history aur project organisation understand karne ke liye.

**Source distribution:** SQLite ko build aur integrate karne ke liye packaged source obtain karne ke liye.

SQLite also provides an amalgamation distribution.

---

# 5. What Is SQLite Amalgamation? 🧩

Imagine karo ek software project mein hundreds of source files hain.

Application developer ke liye har individual source file manually integrate karna inconvenient ho sakta hai.

SQLite provides an amalgamation that combines much of its implementation into a single C source file.

Conceptually:

```text
          SQLITE SOURCE COMPONENTS
                     |
        +------------+------------+
        |            |            |
        v            v            v
      PARSER        BTREE        PAGER
        |            |            |
        +------------+------------+
                     |
                     v
             SOURCE GENERATION
                     |
                     v
               AMALGAMATION
                     |
                     v
                 sqlite3.c
```

The amalgamation is particularly useful for application integration.

However, source research may be easier when examining the original component organisation.

**Remember:** The amalgamation is not a different database engine; it is another source-distribution form of SQLite.

---

# 6. SQLite Internal Architecture — The Big Picture 🏗️

Now comes the heart of this module.

Let's understand how SQLite processes a SQL statement.

## 6.1 The Main Architecture

```text
                 APPLICATION
                      |
                      v
               SQLITE C API
                      |
                      v
                  TOKENIZER
                      |
                      v
                   PARSER
                      |
                      v
             SEMANTIC ANALYSIS
                      |
                      v
                QUERY PLANNER
                      |
                      v
              CODE GENERATOR
                      |
                      v
                    VDBE
                      |
                      v
                  BTREE
                      |
                      v
                   PAGER
                      |
                      v
                    VFS
                      |
                      v
              OPERATING SYSTEM
                      |
                      v
                STORAGE DEVICE
```

This is a conceptual view of major subsystems, not a promise that every statement follows one identical linear path.

Now let's open each component.

---

# 7. Component 01 — SQLite C API 📡

## 7.1 What Is an API?

API means Application Programming Interface.

It provides a defined way for one software component to communicate with another.

Imagine tum restaurant mein food order karte ho.

You do not enter the kitchen and control every cooking operation.

You interact with the waiter.

The waiter acts as an interface.

Similarly, applications interact with SQLite through its public API.

## 7.2 Important SQLite APIs

Examples include:

| API | Purpose |
|---|---|
| `sqlite3_open()` | Open a database connection |
| `sqlite3_open_v2()` | Open using additional flags |
| `sqlite3_prepare_v2()` | Prepare an SQL statement |
| `sqlite3_step()` | Advance statement execution |
| `sqlite3_column_text()` | Read a text result |
| `sqlite3_bind_int()` | Bind an integer parameter |
| `sqlite3_finalize()` | Finalize a prepared statement |
| `sqlite3_close()` | Close a database connection |

## 7.3 Prepared Statement Lifecycle

Consider:

```sql
SELECT name
FROM students
WHERE id = ?;
```

The placeholder `?` represents a parameter.

A simplified lifecycle:

```text
          SQL STATEMENT
                |
                v
         PREPARE STATEMENT
                |
                v
          BIND PARAMETERS
                |
                v
         EXECUTE WITH STEP
                |
                v
          READ RESULT ROWS
                |
                v
          FINALIZE STATEMENT
```

The prepared statement API separates SQL preparation from execution.

This is important for both application design and source-code investigation.

---

# 8. Component 02 — Tokenizer 🔤

Before SQLite can understand SQL grammar, it must identify individual tokens.

Imagine this SQL:

```sql
SELECT name
FROM students
WHERE id = 10;
```

The tokenizer identifies elements such as:

```text
SELECT
name
FROM
students
WHERE
id
=
10
;
```

These elements are called tokens.

## 8.1 Why Tokenization Is Needed

A computer cannot directly understand a long SQL string as a structured language.

Tokenization breaks it into recognisable units.

## 8.2 Token Categories

Common categories include:

- Keywords.
- Identifiers.
- Numeric literals.
- String literals.
- Operators.
- Punctuation.

For example:

```sql
WHERE age >= 18
```

Possible token sequence:

```text
KEYWORD: WHERE
IDENTIFIER: age
OPERATOR: >=
NUMBER: 18
```

## 8.3 Practical Exercise

Study the following:

```sql
SELECT id, name
FROM students
WHERE age >= 18
ORDER BY name;
```

Identify:

1. Keywords.
2. Identifiers.
3. Operators.
4. Numeric literals.
5. Punctuation.

This develops the habit of reading SQL as a language rather than plain text.

---

# 9. Component 03 — Parser 🧩

Tokenization tells SQLite which tokens exist.

Parsing determines how those tokens fit together according to SQL grammar.

Imagine these words:

```text
Student
Reads
Book
```

You can identify the words, but grammar tells you how they form a meaningful sentence.

The SQL parser performs a similar job.

## 9.1 What Is Grammar?

Grammar defines valid structures in a language.

For example, a simplified SELECT grammar might look like:

```text
SELECT_STATEMENT
       |
       v
SELECT
       |
       v
SELECT_LIST
       |
       v
FROM_CLAUSE
       |
       v
OPTIONAL_WHERE
       |
       v
OPTIONAL_ORDER_BY
```

Actual SQLite SQL grammar is considerably more complex.

## 9.2 Abstract Syntax Tree

A parser may represent the structure of a statement using tree-like structures.

Example:

```sql
SELECT name
FROM students
WHERE age > 18;
```

Conceptual representation:

```text
             SELECT
                |
       +--------+--------+
       |        |        |
    COLUMN    TABLE    FILTER
      name   students    |
                         |
                       age > 18
```

This is a simplified syntax-tree illustration, not an exact dump of SQLite's internal parser structures.

## 9.3 Parser Responsibilities

- Recognise valid syntax.
- Detect syntax errors.
- Build structured representations.
- Preserve statement information.
- Support subsequent processing.

---

# 10. Component 04 — Semantic Analysis 🧠

A query can be syntactically valid but semantically incorrect.

Example:

```sql
SELECT unknown_column
FROM students;
```

The SQL structure may be syntactically valid.

But if `unknown_column` does not exist, the statement has a semantic problem.

## 10.1 Syntax vs Semantics

| Syntax | Semantics |
|---|---|
| Grammar and structure | Meaning and validity |
| Is the statement structurally valid? | Does the referenced object exist? |
| Token arrangement | Column and table resolution |
| Grammar errors | Name and type-related errors |

## 10.2 Semantic Analysis Responsibilities

Study:

- Table resolution.
- Column resolution.
- Expression analysis.
- Function resolution.
- Type and affinity interactions.
- Name ambiguity.
- Scope of references.
- Schema dependencies.

This stage connects SQL language structure with actual database objects.

---

# 11. Component 05 — Query Planner and Optimiser 🚀

Suppose your database contains one million student records.

You execute:

```sql
SELECT *
FROM students
WHERE student_id = 500;
```

How should SQLite locate the matching record?

One possibility is to inspect records sequentially.

Another possibility is to use an appropriate index.

The query planner evaluates possible execution strategies.

## 11.1 The Search Problem

Imagine finding a name in a notebook.

**Method A:** Read every page from beginning to end.

**Method B:** Use an alphabetical index to jump closer to the required location.

Database indexes provide a similar optimisation opportunity.

## 11.2 Query Planning Responsibilities

- Analyse available access paths.
- Consider indexes.
- Estimate operation costs.
- Select join strategies.
- Determine sorting and grouping approaches.
- Generate an execution strategy.

## 11.3 EXPLAIN QUERY PLAN

You can inspect query-plan information using:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE student_id = 500;
```

Example conceptual output:

```text
SEARCH students USING INDEX ...
```

The actual output depends on the schema, data, statistics and SQLite version.

Important:

`EXPLAIN QUERY PLAN` helps investigate the selected plan, but it is not a complete runtime profiler.

---

# 12. Component 06 — VDBE: Virtual Database Engine ⚙️

This is one of the most interesting SQLite components.

VDBE means Virtual Database Engine.

Think of it as a virtual machine that executes SQLite's generated bytecode instructions.

## 12.1 What Is Bytecode?

Bytecode is an intermediate instruction representation executed by a virtual machine.

Instead of executing SQL text directly, SQLite generates instructions for the VDBE.

Conceptual example:

```text
SQL:
SELECT name FROM students WHERE id = 10;

              |
              v

       GENERATED BYTECODE
              |
              v

       OPEN TABLE/CURSOR
              |
              v

       LOCATE RECORD
              |
              v

       READ COLUMN
              |
              v

       RETURN RESULT
```

The exact instructions and control flow depend on the query and SQLite version.

## 12.2 Why Use a Virtual Machine?

A virtual machine gives SQLite a structured execution environment.

It can execute database operations through defined instructions rather than directly interpreting every high-level SQL expression as an independent operation.

## 12.3 VDBE Research Topics

- VDBE program representation.
- Opcode definitions.
- Instruction execution.
- Registers.
- Cursors.
- Control-flow instructions.
- Error handling.
- Statement lifecycle.
- Bytecode inspection.

## 12.4 Practical Exercise

Execute:

```sql
EXPLAIN
SELECT name
FROM students
WHERE id = 10;
```

Unlike `EXPLAIN QUERY PLAN`, this exposes lower-level VDBE instruction information.

Try to identify:

- Instruction addresses.
- Opcodes.
- Operands.
- Control-flow relationships.

Do not expect every opcode to make sense immediately.

Source exploration is a gradual process. 🧠

---

# 13. Component 07 — B-Tree Subsystem 🌳

Now let's connect source code to the data structures you studied in previous modules.

SQLite uses B-tree structures for its database tables and indexes.

## 13.1 What Is a B-Tree?

A B-tree is a balanced search-tree structure designed to organise data efficiently.

Imagine a library catalogue.

Instead of checking every book individually, you use organised categories to narrow down your search.

A B-tree provides a similar organisation for database keys.

## 13.2 Simplified B-Tree

```text
                 [40 | 80]
                /    |    \
               /     |     \
              v      v      v

          [10|20] [50|60] [90|100]
```

The diagram is illustrative, not a valid specification of SQLite's exact on-disk page layout.

## 13.3 SQLite B-Tree Responsibilities

- Search records.
- Insert records.
- Delete records.
- Navigate pages.
- Maintain tree structure.
- Handle page balancing.
- Support table and index access.

## 13.4 Table B-Tree vs Index B-Tree

SQLite uses different B-tree organisation for table and index storage.

Important concepts:

- Rowid tables.
- WITHOUT ROWID tables.
- Table B-tree pages.
- Index B-tree pages.
- Interior pages.
- Leaf pages.
- Record payload.
- Overflow pages.

## 13.5 Research Exercise

Create a small database:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT
);

INSERT INTO students VALUES
(1, 'Aman'),
(2, 'Riya'),
(3, 'Kabir');

CREATE INDEX idx_students_name
ON students(name);
```

Now inspect:

```sql
PRAGMA page_size;
PRAGMA page_count;
PRAGMA index_list('students');
```

Your goal is to connect SQL-level objects with the underlying storage architecture.

These PRAGMAs expose metadata, not a complete visual dump of internal B-tree structures.

---

# 14. Component 08 — Pager Subsystem 💾

The Pager is responsible for coordinating database-page access and important aspects of storage and transaction management.

Imagine a building with thousands of rooms.

You do not want every visitor independently controlling the building's physical infrastructure.

You need a manager coordinating access.

The Pager plays an important coordination role in SQLite's storage architecture.

## 14.1 What Is a Database Page?

A database page is a unit of storage used by SQLite.

Instead of treating the database as an unstructured sequence of individual bytes, SQLite organises it into pages.

Conceptually:

```text
DATABASE FILE
      |
      +---- PAGE 1
      |
      +---- PAGE 2
      |
      +---- PAGE 3
      |
      +---- PAGE 4
      |
      +---- PAGE 5
```

## 14.2 Pager Responsibilities

Study:

- Page retrieval.
- Page caching.
- Page modification.
- Transaction coordination.
- Journal interaction.
- WAL interaction.
- Database file access.
- Page consistency.
- Recovery-related behaviour.

## 14.3 Pager vs B-Tree

| B-Tree | Pager |
|---|---|
| Organises database records | Coordinates page access |
| Handles tree navigation | Handles page caching and storage coordination |
| Manages tree structures | Interacts with journal and database files |
| Provides logical record access | Provides page-level infrastructure |

They work together, but they are not the same subsystem.

---

# 15. Component 09 — Virtual File System (VFS) 🖥️

How does SQLite communicate with the operating system?

For this purpose, SQLite provides a Virtual File System abstraction.

## 15.1 What Is an Abstraction?

Imagine you know how to operate a television remote.

You do not need to understand the internal electronics of every television model.

The remote provides a common interaction interface.

Similarly, SQLite's VFS abstraction provides standardised file-system operations to the database engine.

## 15.2 VFS Responsibilities

Depending on the implementation, VFS interfaces support operations related to:

- Opening files.
- Reading data.
- Writing data.
- Synchronising storage.
- File locking.
- File size.
- Deleting files.
- Time and system information.
- Shared-memory operations where supported.

## 15.3 Why VFS Matters

Different operating systems have different file-system interfaces.

The VFS abstraction helps SQLite support multiple platforms without rewriting the entire database engine for each platform.

## 15.4 Research Topics

- `sqlite3_vfs`.
- `sqlite3_file`.
- File-control operations.
- Locking methods.
- Platform-specific implementations.
- Custom VFS implementations.

---

# 16. How All Components Work Together 🔗

Let's connect everything.

Suppose an application executes:

```sql
UPDATE students
SET name = 'Aman Singh'
WHERE id = 10;
```

A simplified conceptual execution journey:

```text
          APPLICATION
               |
               v
            SQLITE API
               |
               v
            TOKENIZER
               |
               v
             PARSER
               |
               v
       SEMANTIC PROCESSING
               |
               v
         QUERY PLANNING
               |
               v
         CODE GENERATION
               |
               v
             VDBE
               |
               v
            BTREE
               |
               v
             PAGER
               |
               v
              VFS
               |
               v
          FILE OPERATIONS
               |
               v
           STORAGE
```

Different execution paths may involve additional components and different internal calls.

The key lesson is that SQLite is not simply a function that writes SQL data to a file.

It is a sophisticated database engine with multiple interacting subsystems.

---

# 17. Building SQLite From Source 🛠️

Now we move from theory to actual engineering.

## 17.1 Why Build From Source?

Building SQLite yourself helps you understand:

- Compiler configuration.
- Source organisation.
- Build dependencies.
- Debugging builds.
- Feature configuration.
- Executable generation.
- Library integration.

## 17.2 Prepare Your Environment

You will need:

- A C compiler.
- A supported build environment.
- SQLite source distribution.
- Terminal.
- Basic debugging tools.

On Arch Linux, check:

```bash
gcc --version
make --version
```

If these tools are missing:

```bash
sudo pacman -S --needed base-devel
```

Use the official SQLite source download page to obtain a source archive.

Do not assume that an arbitrary downloaded archive is the same as the latest official source checkout.

## 17.3 Build SQLite Using Its Source Distribution

After extracting the source archive, enter its directory.

For an official autoconf-style source distribution, a common build sequence is:

```bash
./configure
make
```

The exact build instructions depend on the selected source package and platform.

Check the package's included build documentation before proceeding.

## 17.4 Verify the Build

Run:

```bash
./sqlite3 --version
```

The resulting executable should report its SQLite version.

You can also inspect compile-time information through SQLite:

```sql
PRAGMA compile_options;
```

This reveals compile-time options reported by that build.

## 17.5 Debug Build vs Release Build

A release build is generally configured for normal deployment and performance.

A debug build is useful for investigating internal behaviour.

Debug configurations may enable:

- Assertions.
- Extra checks.
- Debug symbols.
- Diagnostic behaviour.

Exact configuration options depend on the source version and build system.

---

# 18. Source-Code Navigation Techniques 🧭

A major challenge for beginners is understanding where to look.

Do not randomly open files.

Use a structured navigation strategy.

## 18.1 Start With a Question

Example:

> How does SQLite prepare an SQL statement?

Now search for the public API involved.

```text
sqlite3_prepare_v2()
```

Then investigate:

1. Its public declaration.
2. Its implementation.
3. Functions it calls.
4. Important data structures.
5. Error paths.
6. Related tests.

## 18.2 Function Call Investigation

```text
PUBLIC API
    |
    v
FUNCTION A
    |
    v
FUNCTION B
    |
    v
FUNCTION C
    |
    v
INTERNAL OPERATION
```

This is a conceptual investigation pattern, not an exact SQLite call graph.

## 18.3 Useful Navigation Tools

| Tool | Purpose |
|---|---|
| `grep` | Search source text |
| `find` | Locate files |
| `less` | Read source files |
| `ctags` | Navigate symbols |
| `gdb` | Debug C programs |
| `nm` | Inspect symbols |
| `objdump` | Inspect compiled object information |

Example:

```bash
grep -R "sqlite3_prepare_v2" .
```

For large repositories, a faster source-search utility such as `rg` can also be useful.

---

# 19. Practical Lab 01 — Your First Source-Code Investigation 🔬

## Objective

Understand how an application begins interacting with SQLite.

## Step 1 — Create a Simple Database Program

```c
#include <stdio.h>
#include <sqlite3.h>

int main(void) {
    sqlite3 *db = NULL;

    int result = sqlite3_open(
        "research.db",
        &db
    );

    if (result != SQLITE_OK) {
        fprintf(
            stderr,
            "Database open failed: %s\n",
            sqlite3_errmsg(db)
        );

        sqlite3_close(db);
        return 1;
    }

    printf("Database opened successfully.\n");

    sqlite3_close(db);

    return 0;
}
```

## Step 2 — Compile

Assuming SQLite development headers and library are installed:

```bash
gcc main.c -o research_app -lsqlite3
```

## Step 3 — Execute

```bash
./research_app
```

## Step 4 — Investigate

Now investigate the public API:

```text
sqlite3_open()
```

Find:

- Where it is declared.
- What parameters it accepts.
- What it returns.
- What connection object it creates.
- What happens when opening fails.

## Step 5 — Document

Write a short research note:

```text
Research Question:
How does SQLite open a database connection?

Observed API:
sqlite3_open()

Input:
Database filename and connection pointer.

Output:
SQLite result code.

Investigation:
Source declaration, implementation and internal call path.

Conclusion:
Document the verified behaviour.
```

The exact internal call path should be established from the source version you inspect.

---

# 20. Practical Lab 02 — SQL to VDBE Investigation ⚙️

## Objective

Understand the difference between SQL text, query plans and VDBE instructions.

Create a database:

```sql
CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT,
    price REAL
);

INSERT INTO products VALUES
(1, 'Keyboard', 1200),
(2, 'Mouse', 500),
(3, 'Monitor', 8500);
```

Run:

```sql
EXPLAIN QUERY PLAN
SELECT name
FROM products
WHERE id = 2;
```

Then run:

```sql
EXPLAIN
SELECT name
FROM products
WHERE id = 2;
```

## Compare the Two

| Command | What it helps inspect |
|---|---|
| `EXPLAIN QUERY PLAN` | High-level query-plan information |
| `EXPLAIN` | VDBE instruction information |

Your assignment:

1. Record the outputs.
2. Identify instruction addresses.
3. Identify opcodes.
4. Observe control-flow instructions.
5. Research unfamiliar opcodes.
6. Write your interpretation.

Do not assume an opcode name alone explains the entire execution behaviour.

---

# 21. Practical Lab 03 — B-Tree and Page Metadata Investigation 🌳

Create a database containing enough records to make the storage structure interesting.

```sql
CREATE TABLE inventory (
    id INTEGER PRIMARY KEY,
    product_name TEXT,
    quantity INTEGER
);

CREATE INDEX idx_inventory_name
ON inventory(product_name);
```

Inspect:

```sql
PRAGMA page_size;
PRAGMA page_count;
PRAGMA freelist_count;

PRAGMA index_list('inventory');
```

## Investigation Questions

- What is the configured page size?
- How many database pages are allocated?
- How many pages are currently on the freelist?
- What indexes exist?
- How does the query planner use an index?
- What changes when records are inserted or deleted?

For deeper structural investigation, study SQLite's documented database file format.

Official reference: [SQLite Database File Format](https://sqlite.org/fileformat2.html?utm_source=chatgpt.com)

---

# 22. Practical Lab 04 — Trace the Storage Architecture 💾

## Objective

Understand how database pages relate to storage operations.

Study these concepts in sequence:

```text
SQL STATEMENT
      |
      v
VDBE INSTRUCTION
      |
      v
BTREE OPERATION
      |
      v
PAGE ACCESS
      |
      v
PAGER
      |
      v
VFS
      |
      v
FILE SYSTEM
```

Your research task:

1. Understand the B-tree subsystem's responsibilities.
2. Understand the Pager's role.
3. Identify how the VFS abstracts file operations.
4. Study how journaling interacts with page modification.
5. Explain how the architecture supports transactional behaviour.

Do not assume every SQL statement causes an immediate physical disk write.

SQLite uses caching and transaction mechanisms that influence when storage operations occur.

---

# 23. Research Notebook — Your First Engineering Documentation 📘

Create:

`research-notes/sqlite-source-architecture.md`

Use this structure:

```markdown
# SQLite Source Architecture Research

## 1. Research Objective

Understand the internal architecture of SQLite.

## 2. Source Version

Record the exact SQLite source version.

## 3. Build Environment

Operating system:
Compiler:
Compiler version:
Build configuration:

## 4. Architecture Components

Tokenizer:
Parser:
Semantic processing:
Query planner:
Code generator:
VDBE:
B-tree:
Pager:
VFS:

## 5. Source Investigation

Important files:
Important functions:
Important structures:

## 6. Practical Observations

Observed behaviour:
Commands executed:
Relevant output:

## 7. Research Findings

Verified findings:

## 8. Unresolved Questions

Questions requiring further investigation:

## 9. References

Official documentation:
Source references:
```

This notebook will become part of your long-term source-code research portfolio.

---

# 24. Source-Code Research Rules ⚠️

Before moving deeper into SQLite internals, remember these rules.

### Rule 1 — Always Record the Version

SQLite internals evolve.

A function, macro or implementation detail may change between releases.

### Rule 2 — Distinguish Documentation From Observation

If documentation says one thing and your experiment appears to show something else, investigate further.

Do not immediately assume either is wrong.

### Rule 3 — Do Not Guess Function Behaviour

Read declarations, implementation and tests.

### Rule 4 — Understand Memory Ownership

C programming requires careful attention to allocation, lifetime and deallocation.

### Rule 5 — Use Controlled Experiments

Do not investigate experimental storage behaviour using valuable production data.

### Rule 6 — Do Not Treat Internal APIs as Stable Public APIs

SQLite's documented public API has stability commitments that do not automatically apply to internal implementation details.

### Rule 7 — Document Uncertainty

If you have not verified a conclusion, label it as a hypothesis.

---

# 25. AKTU and GATE Knowledge Bridge 🎓

Although L6 is focused on source engineering, your academic foundations remain useful.

## Important Conceptual Questions

1. What is source-code engineering?
2. What is the difference between source code and executable code?
3. What is a compiler?
4. Explain pointers in C.
5. What is a structure in C?
6. What is tokenization?
7. Explain parsing.
8. Differentiate syntax and semantic analysis.
9. What is a query optimiser?
10. What is bytecode?
11. Explain a virtual machine.
12. What is a B-tree?
13. Differentiate B-tree and B-tree index usage in a database context.
14. What is a database page?
15. Explain the role of a Pager.
16. What is a Virtual File System?
17. Why does SQLite use an abstraction for file operations?
18. Differentiate `EXPLAIN` and `EXPLAIN QUERY PLAN`.
19. What is an amalgamation?
20. Why is source-version tracking important?

## Higher-Level Thinking Questions

1. Why is a database engine divided into subsystems?
2. How does parsing differ from query planning?
3. Why does a virtual machine help execute database operations?
4. Why is B-tree storage suitable for database workloads?
5. How does the Pager differ from the B-tree subsystem?
6. Why does an embedded database need a VFS abstraction?
7. Why should source-code research use reproducible experiments?

---

# 26. Module 01 Knowledge Check 🧩

Answer these without looking at the explanations.

### Question 1

Which component identifies individual SQL tokens?

A. Pager  
B. Tokenizer  
C. VFS  
D. B-tree  

**Answer: B — Tokenizer.** 🔤

### Question 2

Which component executes SQLite's generated bytecode?

A. VDBE  
B. VFS  
C. Compiler  
D. Pager  

**Answer: A — VDBE.** ⚙️

### Question 3

Which subsystem organises database records using B-tree structures?

A. Tokenizer  
B. VFS  
C. B-tree subsystem  
D. SQL API  

**Answer: C — B-tree subsystem.** 🌳

### Question 4

What does the VFS abstraction provide?

A. SQL grammar  
B. File-system interaction abstraction  
C. Query result formatting  
D. SQL normalisation  

**Answer: B — File-system interaction abstraction.** 🖥️

### Question 5

What is SQLite amalgamation?

A. A database backup format  
B. A collection of SQL queries  
C. A combined source-code distribution  
D. A new storage engine  

**Answer: C — A combined source-code distribution.** 🧩

---

# 27. Module 01 Final Engineering Assignment 🏆

## Assignment Name

**SQLite Internal Architecture Explorer** 🔬

### Objective

Build a technical research portfolio explaining how SQLite processes an SQL statement.

### Required Deliverables

| Deliverable | Description |
|---|---|
| Source repository map | Explain the repository organisation |
| Build report | Document the build environment |
| API investigation | Study a public SQLite API |
| Parser research | Explain tokenisation and parsing |
| Query research | Study query-planning behaviour |
| VDBE research | Interpret selected instructions |
| B-tree research | Explain record organisation |
| Pager research | Explain page-management responsibilities |
| VFS research | Explain file-system abstraction |
| Final report | Connect all subsystems |

### Evaluation

| Area | Weight |
|---|---:|
| Source-code understanding | 20% |
| Architecture explanation | 20% |
| Practical investigation | 20% |
| Technical documentation | 15% |
| Correctness and evidence | 15% |
| Independent reasoning | 10% |
| **Total** | **100%** |

These weights are proposed assessment criteria.

---

# 28. Module 01 Mastery Checklist 🏅

Before marking this module complete, verify that you can:

- [ ] Explain what source-code engineering means.
- [ ] Understand basic C source structures.
- [ ] Explain pointers and structures.
- [ ] Understand SQLite's official source repository.
- [ ] Distinguish Fossil and Git.
- [ ] Explain SQLite amalgamation.
- [ ] Build SQLite from source.
- [ ] Identify major internal components.
- [ ] Explain the SQL tokenizer.
- [ ] Explain parsing.
- [ ] Understand semantic analysis.
- [ ] Explain query planning.
- [ ] Understand VDBE bytecode.
- [ ] Explain B-tree responsibilities.
- [ ] Explain the Pager subsystem.
- [ ] Explain VFS.
- [ ] Investigate public API behaviour.
- [ ] Read source code systematically.
- [ ] Record reproducible research observations.
- [ ] Produce an architecture research report.

---

# 29. Knowledge Bridge to Module 02 🐛

Congratulations! 🥹

You have now established the foundation for investigating SQLite's internal source architecture.

You understand the major components and have started connecting theoretical concepts to actual implementation.

But now imagine something interesting happens.

A developer reports:

```text
SQLite returned an unexpected result
for a particular SQL statement.
```

You understand the architecture.

You know where query processing happens.

You know how to navigate the source.

But can you reproduce the issue?

Can you identify the conditions that trigger it?

Can you construct a minimal test case?

Can you create a regression test?

That is our next challenge.

## Next Module

**SQLite L6 — Module 02: Bug Reproduction, Regression Testing and Defect Investigation** 🐛

We will learn:

1. How to analyse bug reports.
2. How to reproduce defects.
3. How to create minimal test cases.
4. How to debug SQLite internals.
5. How to investigate memory and execution problems.
6. How to write regression tests.
7. How to validate technical fixes.

---

# FINAL MESSAGE ❤️

Bhai, ek important baat yaad rakhna. 🥹

Ab tum database ko sirf SQL queries ke through nahi dekh rahe.

Tum uske andar chalne wale software architecture, algorithms, memory structures aur storage mechanisms ko samajhna start kar rahe ho. 🧠

Initially source code confusing lagega.

Functions bahut saare honge.

Pointers thode scary lagenge.

Aur kabhi-kabhi ek function se doosre function tak jaate-jaate tum bhool jaoge ki originally investigate kya kar rahe the. 😂

That's normal.

Professional source-code exploration requires patience, structured investigation and consistent documentation. 🔬

**Read the code → Follow the execution → Verify the behaviour → Document the evidence.** 🚀

## SQLITE L6 — MODULE 01 LEARNING MATERIAL COMPLETE 🎉
