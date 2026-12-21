# 🚀 REDIS LEVEL 06 — MODULE 01
# SOURCE ARCHITECTURE & INDEPENDENT TECHNICAL RESEARCH

### Repository Engineering · C Source Code · Server Architecture · Command Execution · Internal Data Structures · Memory Management · Expiration · Persistence · Replication · Source-Level Research

> 🧠 **MODULE MISSION:** Understand how Redis is implemented internally by exploring its actual source code, tracing execution paths, investigating internal data structures, studying memory management and developing the ability to independently research unfamiliar software systems.

---

# 🌍 00. WELCOME TO MODULE 01

Imagine karo tum Redis use kar rahe ho.

Tum terminal open karte ho:

```redis
SET username "Aman"
GET username
```

Redis response deta hai:

```text
OK
"Aman"
```

Simple lag raha hai na? 😎

Lekin Redis ke andar actually kya hua?

Tumne ek command bheji.

Redis ne:

1. Client request receive ki.
2. Network data process kiya.
3. Request parse ki.
4. Command identify ki.
5. Arguments validate kiye.
6. Correct command implementation execute ki.
7. Database mein key locate ya create ki.
8. Value represent karne ke liye internal object use kiya.
9. Memory allocation aur bookkeeping handle ki.
10. Client ko response bheja.

Aur ye sirf ek simple `SET` operation ka conceptual journey hai!

**Module 01 mein hum isi invisible engineering ko visible banayenge.** 🔬

## 00.1 Surface-Level Understanding vs Source-Level Understanding

| Surface-Level Knowledge | Source-Level Knowledge |
|---|---|
| SET command creates a key | How SET is dispatched and executed |
| GET returns a value | How the key is looked up and the value is encoded |
| EXPIRE sets a TTL | How expiration metadata is maintained |
| Redis stores data in memory | How internal objects and allocations work |
| RDB creates snapshots | How snapshot creation is implemented |
| Replication copies data | How replication streams and offsets work |

Example:

```redis
SET age 20
```

A beginner knows the command.

A database engineer investigates:

```text
COMMAND RECEIVED
       |
       v
COMMAND IDENTIFIED
       |
       v
ARGUMENTS VALIDATED
       |
       v
DATABASE SELECTED
       |
       v
KEY LOOKUP
       |
       v
VALUE REPRESENTATION
       |
       v
MEMORY OPERATIONS
       |
       v
DATABASE UPDATE
       |
       v
RESPONSE GENERATED
```

The exact functions and execution path must be verified against the Redis version being studied.

## 00.2 What You Will Build

By the end of this module, you will develop:

# 🏆 REDIS INTERNAL ARCHITECTURE EXPLORER

An engineering research toolkit that helps you:

- Explore Redis source-code organisation.
- Understand build configuration.
- Map important source files.
- Trace command execution.
- Study internal objects.
- Investigate memory behaviour.
- Analyse expiration and eviction.
- Explore persistence.
- Investigate replication.
- Document architecture relationships.
- Generate source-level research reports.

You will also maintain a dedicated technical research notebook.

---

# 🗺️ 01. COMPLETE MODULE LEARNING MAP

```text
             MODULE 01
       SOURCE ARCHITECTURE
                 |
      +----------+----------+
      |                     |
      v                     v
 REPOSITORY              SOURCE CODE
 EXPLORATION             FUNDAMENTALS
      |                     |
      v                     v
 BUILD SYSTEM          C ARCHITECTURE
      |                     |
      +----------+----------+
                 |
                 v
          REDIS SERVER
          ARCHITECTURE
                 |
                 v
         COMMAND EXECUTION
                 |
                 v
         INTERNAL OBJECTS
                 |
                 v
         MEMORY MANAGEMENT
                 |
                 v
         EXPIRATION / EVICTION
                 |
                 v
            PERSISTENCE
                 |
                 v
          REPLICATION / CLUSTER
                 |
                 v
          INDEPENDENT RESEARCH
                 |
                 v
          ARCHITECTURE EXPLORER
```

## Chapter Breakdown

| Chapter | Topic | Primary Skill |
|---|---|---|
| 01 | Open-Source Repository Architecture | Navigate large repositories |
| 02 | C Programming for Source Investigation | Understand systems-level code |
| 03 | Redis Source-Code Architecture | Understand server organisation |
| 04 | Redis Server Initialisation and Event Loop | Understand server lifecycle |
| 05 | Command Execution Internals | Trace commands from request to response |
| 06 | Redis Internal Data Structures | Understand object representations |
| 07 | Memory Management Internals | Investigate allocation and memory usage |
| 08 | Expiration and Eviction Internals | Understand key lifecycle |
| 09 | Persistence Internals | Investigate RDB and AOF |
| 10 | Replication and Cluster Internals | Understand distributed behaviour |
| 11 | Source-Level Research Methodology | Investigate unfamiliar implementations |
| 12 | Redis Internal Architecture Explorer | Integrate knowledge into a research toolkit |

---

# 🧰 02. CHAPTER 01 — OPEN-SOURCE REPOSITORY ARCHITECTURE

## 🎯 Chapter Mission

Learn how large software projects are organised and how to navigate an unfamiliar repository confidently.

## 2.1 What Is Source Code?

Think of a mobile application.

You see:

- Buttons.
- Screens.
- Animations.
- Settings.
- Data.

But developers create these features using programming instructions.

Those instructions are called source code.

Example:

```c
#include <stdio.h>

int main(void) {
    printf("Hello Redis Engineering!\n");
    return 0;
}
```

This is a small C program.

A large project such as Redis contains many source files that work together.

## 2.2 What Is a Repository?

A repository is a project workspace that contains files and version-control information.

It may include:

```text
PROJECT/
│
├── src/
├── tests/
├── docs/
├── scripts/
├── configuration files
└── build files
```

A repository is more than a folder.

When managed through Git, it also records the project's development history.

## 2.3 Why Large Projects Use Multiple Files

Imagine writing an entire operating system inside one file.

😭 That file would become a nightmare.

Large projects divide responsibilities into smaller components.

For example:

```text
                 SOFTWARE PROJECT
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       NETWORK       DATABASE       MEMORY
          |             |             |
          v             v             v
       network.c     db.c         memory.c
```

Each component has a defined responsibility, although real software modules often interact with one another.

Benefits:

- Better organisation.
- Easier debugging.
- Reusability.
- Independent development.
- Easier testing.
- Better maintainability.

## 2.4 Source Files and Header Files

C projects commonly use two important file types.

### Source File: `.c`

Contains function implementations and executable logic.

Example:

```c
#include "calculator.h"

int add(int a, int b) {
    return a + b;
}
```

### Header File: `.h`

Contains declarations and interfaces.

Example:

```c
#ifndef CALCULATOR_H
#define CALCULATOR_H

int add(int a, int b);

#endif
```

### How They Connect

```text
          calculator.h
                |
          DECLARES FUNCTION
                |
                v
          calculator.c
                |
          IMPLEMENTS FUNCTION
                |
                v
          OTHER SOURCE FILES
                |
                v
           USE THE FUNCTION
```

Important distinction:

A declaration tells the compiler about an interface.

An implementation provides the actual behaviour.

## 2.5 What Is a Build System?

Source code cannot always be executed directly.

For a compiled language such as C, source files must be compiled and linked into an executable.

A build system automates this process.

```text
          SOURCE FILES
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
```

### Compiler

Converts source code into object code.

### Linker

Combines compiled objects and required libraries into an executable.

### Build System

Coordinates compilation, linking and other build operations.

Examples include:

- Make.
- CMake.
- Ninja.

The actual Redis build process depends on the version and platform.

## 2.6 What Is a Dependency?

A dependency is an external or internal component that another component requires.

Example:

```text
             YOUR PROGRAM
                  |
                  v
              LIBRARY A
                  |
                  v
              LIBRARY B
```

Dependencies may include:

- Libraries.
- Build tools.
- Compiler versions.
- Runtime components.
- Development utilities.

A reproducible build requires understanding these dependencies.

## 2.7 What Is Version Control?

Imagine five developers editing the same project.

How do we know:

- Who changed a file?
- What changed?
- Why did it change?
- How can we recover an earlier version?

Git helps manage these questions.

Important concepts:

| Term | Meaning |
|---|---|
| Repository | Version-controlled project |
| Commit | Recorded change |
| Branch | Independent development line |
| Tag | Named reference, often used for releases |
| Merge | Combine development histories |
| Diff | Show changes |
| Checkout | Switch to a revision or branch |
| Rebase | Reapply commits onto another base |

## 2.8 Understanding a Commit

A commit records a snapshot of tracked project changes along with metadata.

Example:

```text
Commit A
   |
   v
Commit B
   |
   v
Commit C
   |
   v
Commit D
```

This history helps engineers investigate how an implementation evolved.

## 2.9 Clone the Redis Repository

Official repository:

[Redis Source Repository](https://github.com/redis/redis?utm_source=chatgpt.com)

Clone:

```bash
git clone https://github.com/redis/redis.git
```

Enter the directory:

```bash
cd redis
```

Inspect status:

```bash
git status
```

Inspect recent commits:

```bash
git log -10 --oneline
```

Inspect branches:

```bash
git branch -a
```

Inspect tags:

```bash
git tag --list
```

## 2.10 Version Discipline

Very important! ⚠️

Redis internals can change between releases.

Never write:

"Redis always implements this operation using function X."

Unless you have verified that statement for the version under investigation.

Record:

```text
Redis Version:
Git Commit:
Operating System:
Compiler:
Build Configuration:
Date of Investigation:
```

For repeatable research, pin the exact commit.

Example:

```bash
git rev-parse HEAD
```

This gives the current commit identifier.

## 2.11 Repository Exploration

Useful commands:

```bash
ls
```

List files.

```bash
find . -maxdepth 2 -type d
```

Inspect directory structure.

```bash
git ls-files
```

List tracked files.

```bash
git grep "redisServer"
```

Search tracked source files.

```bash
git log --oneline -- src/
```

Inspect history related to a directory.

## 2.12 Source Navigation Strategy

Do not randomly open hundreds of files.

Use this process:

```text
          START WITH README
                  |
                  v
          UNDERSTAND BUILD
                  |
                  v
          INSPECT DIRECTORIES
                  |
                  v
          IDENTIFY ENTRY POINTS
                  |
                  v
          SEARCH SYMBOLS
                  |
                  v
          TRACE FUNCTIONS
                  |
                  v
          DOCUMENT RELATIONSHIPS
```

## Practical Labs 🧪

1. Clone Redis.
2. Inspect repository directories.
3. Identify source and header files.
4. Inspect build files.
5. Understand Git branches.
6. Inspect commit history.
7. Compare two commits.
8. Search a symbol using Git.
9. Record the exact Redis version.
10. Create a repository architecture map.

## Chapter Challenge 🧩

You are given an unfamiliar C repository containing 500 source files.

Design a systematic approach to discover:

- Its entry point.
- Build process.
- Main modules.
- Test infrastructure.
- Dependency structure.

Do not read all 500 files one by one.

---

# 💻 03. CHAPTER 02 — C PROGRAMMING FOR SOURCE INVESTIGATION

## 🎯 Chapter Mission

Develop enough systems-programming understanding to read, navigate and reason about Redis C source code.

You do not need to memorise the entire C language.

You need to understand the concepts that frequently appear in systems software.

## 3.1 Why C?

C provides low-level control over:

- Memory.
- Pointers.
- Data representation.
- Structures.
- Arrays.
- Functions.
- System interfaces.

These capabilities make C important in operating systems, databases and infrastructure software.

## 3.2 Variables and Data Types

Example:

```c
int age = 20;
float price = 10.5;
char grade = 'A';
```

A variable stores a value of a particular type.

Common types:

| Type | Purpose |
|---|---|
| `int` | Integer |
| `char` | Character or byte-sized integer type |
| `float` | Floating-point number |
| `double` | Higher-precision floating-point number |
| `void` | No value type |
| `size_t` | Unsigned type used for object sizes |

Redis source code uses many standard and project-specific types.

Understand the type before interpreting an expression.

## 3.3 Functions

A function groups reusable operations.

```c
int multiply(int a, int b) {
    return a * b;
}
```

Function call:

```c
int result = multiply(5, 4);
```

In a large codebase, following function calls is one of the most important research skills.

## 3.4 Pointers

This is extremely important. 🧠

A pointer stores the address of an object.

Example:

```c
int number = 10;

int *ptr = &number;
```

Understand:

- `number`: the actual integer.
- `&number`: address of the integer.
- `ptr`: pointer holding that address.
- `*ptr`: value accessed through the pointer.

Visualisation:

```text
             number
              |
          VALUE: 10
              |
           ADDRESS
              |
              v
              ptr
       STORES THE ADDRESS
```

Pointers allow functions to access and manipulate objects indirectly.

## 3.5 Pointers and Functions

Example:

```c
void update(int *value) {
    *value = 50;
}

int main(void) {
    int number = 10;

    update(&number);

    return 0;
}
```

The function receives an address and changes the original integer.

This is useful when investigating code that modifies objects through pointers.

## 3.6 Structures

A structure combines multiple fields into one type.

```c
struct User {
    int id;
    int age;
};
```

Create an object:

```c
struct User user;

user.id = 101;
user.age = 20;
```

Visualise:

```text
             USER STRUCTURE
                   |
          +--------+--------+
          |                 |
          v                 v
         id                age
         101               20
```

Structures are widely used in systems software.

## 3.7 Typedef

`typedef` creates an alternative name for a type.

```c
typedef unsigned long long Counter;
```

Now:

```c
Counter requests = 100;
```

Large codebases may use typedefs to make internal APIs easier to read.

Do not assume a typedef's underlying type without inspecting its declaration.

## 3.8 Arrays

```c
int values[4] = {10, 20, 30, 40};
```

Arrays store elements in contiguous memory.

Conceptually:

```text
INDEX       0     1     2     3
            |     |     |     |
VALUE      10    20    30    40
```

Understand:

- Indexing.
- Bounds.
- Memory layout.
- Pointer relationships.

## 3.9 Dynamic Memory Allocation

Static or automatic storage is not always suitable for objects whose size or lifetime changes at runtime.

C provides dynamic allocation functions.

### malloc

```c
int *numbers = malloc(5 * sizeof(int));
```

Requests memory for five integers.

### calloc

```c
int *numbers = calloc(5, sizeof(int));
```

Allocates memory and initialises the allocated bytes to zero.

### realloc

```c
numbers = realloc(numbers, 10 * sizeof(int));
```

Attempts to resize an allocation.

### free

```c
free(numbers);
```

Releases allocated memory.

Always handle allocation failure and avoid using pointers after their objects have been freed.

A safer `realloc` pattern:

```c
int *temporary = realloc(numbers, 10 * sizeof(int));

if (temporary != NULL) {
    numbers = temporary;
} else {
    /* Handle allocation failure. */
}
```

## 3.10 Stack vs Heap

Two important memory regions.

### Stack

Commonly used for automatic local variables and function-call information.

### Heap

Commonly used for dynamically allocated objects.

```text
           PROCESS MEMORY
                 |
        +--------+--------+
        |                 |
        v                 v
       STACK             HEAP
        |                 |
        v                 v
    LOCAL DATA        DYNAMIC DATA
```

Actual process memory layout is more complex and depends on the operating system and executable.

## 3.11 Linked Lists

A linked list consists of nodes connected through pointers.

```text
+------+------+
|  10  |  --+---->
+------+------+
             +------+------+
             |  20  |  --+---->
             +------+------+
                          +------+------+
                          |  30  | NULL |
                          +------+------+
```

Each node stores data and a pointer to another node.

Understand:

- Node allocation.
- Traversal.
- Insertion.
- Deletion.
- Pointer ownership.
- Memory release.

## 3.12 Hash Tables

A hash table maps keys to storage locations using a hash function.

```text
              KEY
               |
               v
          HASH FUNCTION
               |
               v
            HASH VALUE
               |
               v
           BUCKET INDEX
               |
               v
           DATA STORAGE
```

Important concepts:

- Hash function.
- Bucket.
- Collision.
- Chaining.
- Resizing.
- Load factor.

Redis uses hash-table-based structures in important internal components.

## 3.13 Bitwise Operations

Systems programming frequently uses bitwise operations.

Example:

```c
unsigned int flags = 0;

flags |= 1u;
flags |= 4u;
```

Important operators:

| Operator | Meaning |
|---|---|
| `&` | Bitwise AND |
| `\|` | Bitwise OR |
| `^` | Bitwise XOR |
| `~` | Bitwise NOT |
| `<<` | Left shift |
| `>>` | Right shift |

These are useful for understanding flags, masks and compact representations.

## 3.14 Function Pointers

A function pointer stores a function address.

```c
int add(int a, int b) {
    return a + b;
}

int (*operation)(int, int) = add;

int result = operation(5, 10);
```

Function pointers are useful for understanding callback-based architectures and dispatch systems.

## 3.15 Preprocessor Macros

Example:

```c
#define MAX_CONNECTIONS 1000
```

Macros are processed before compilation.

Understand:

- `#define`
- `#include`
- `#ifdef`
- `#ifndef`
- Conditional compilation.

When reading Redis source code, macro expansion may affect what the compiler actually sees.

## 3.16 C Source Reading Checklist

Before investigating a function, identify:

- Parameter types.
- Return type.
- Pointer ownership.
- Object lifetime.
- Allocation behaviour.
- Error paths.
- Side effects.
- Called functions.
- Global state dependencies.

## Practical Labs 🧪

1. Write a pointer demonstration.
2. Implement a linked list.
3. Implement a hash table.
4. Implement dynamic resizing.
5. Create a structure-based object.
6. Implement a function-pointer dispatcher.
7. Investigate memory allocation failures.
8. Use a debugger to inspect pointers.
9. Compile with warnings enabled.
10. Run a suitable memory checker.

## Chapter Challenge 🧩

You encounter:

```c
void updateUser(struct User *user) {
    user->age = 25;
}
```

Explain:

1. What does the pointer represent?
2. Why is `->` used?
3. Does the function modify the original object?
4. What happens if the pointer is invalid?
5. What should the caller guarantee?

---

# 🏗️ 04. CHAPTER 03 — REDIS SOURCE-CODE ARCHITECTURE

## 🎯 Chapter Mission

Understand the major architectural components of Redis and how they interact.

## 4.1 What Is Software Architecture?

Software architecture describes how a software system is organised.

It identifies:

- Components.
- Responsibilities.
- Interfaces.
- Dependencies.
- Communication paths.
- Data flow.

Think of a college.

It has:

- Administration.
- Library.
- Examination department.
- Classrooms.
- Laboratories.

Each department has a responsibility, but all departments work together.

Software systems follow a similar organisational principle.

## 4.2 Redis as a Software System

At a high level, Redis includes components responsible for:

- Networking.
- Command processing.
- Database operations.
- Data structures.
- Memory management.
- Persistence.
- Replication.
- Cluster operations.
- Modules.
- Configuration.

These are conceptual responsibilities, not necessarily one-to-one source directories.

## 4.3 Major Architectural Relationships

```text
                  REDIS SERVER
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
    NETWORK         COMMANDS         CONFIG
       |               |               |
       v               v               v
    CLIENTS         EXECUTION       SETTINGS
                       |
          +------------+------------+
          |            |            |
          v            v            v
       DATABASE     MEMORY      PERSISTENCE
          |            |            |
          +------------+------------+
                       |
                       v
                DISTRIBUTED SYSTEMS
                       |
                 +-----+-----+
                 |           |
                 v           v
             REPLICATION   CLUSTER
```

## 4.4 What Is a Server?

A server is software that receives requests and provides services.

Redis server receives client requests and performs database operations.

It may run as:

- A local process.
- A container.
- A virtual machine.
- A cloud-managed service.

In this module, the primary focus is the Redis server implementation.

## 4.5 What Is a Client?

A client is a program that communicates with Redis.

Examples:

- redis-cli.
- Python application.
- Node.js application.
- Java application.

A client sends requests and receives responses.

## 4.6 Client-Server Communication

```text
              CLIENT
                 |
                 | REQUEST
                 v
             NETWORK
                 |
                 v
            REDIS SERVER
                 |
                 | RESPONSE
                 v
             NETWORK
                 |
                 v
              CLIENT
```

Redis commonly uses RESP, the Redis Serialization Protocol, for client-server communication.

## 4.7 What Is an Event-Driven Architecture?

An event-driven system responds to events.

Examples:

- New connection arrives.
- Data becomes readable.
- Data becomes writable.
- A timer becomes due.

Imagine a receptionist.

Instead of continuously asking every visitor whether they need help, the receptionist responds when someone arrives.

An event-driven server follows a related idea.

## 4.8 Event Loop

An event loop repeatedly processes events and schedules the relevant work.

Simplified conceptual flow:

```text
              EVENT LOOP
                   |
                   v
             WAIT FOR EVENTS
                   |
                   v
            EVENT AVAILABLE?
                   |
                   v
             PROCESS EVENT
                   |
                   v
            UPDATE STATE
                   |
                   v
              NEXT CYCLE
```

The actual Redis event-loop implementation and supported event mechanisms should be examined in the selected source version.

## 4.9 Why Event-Driven Design Matters

It can help a server manage many network connections without requiring one dedicated operating-system thread per connection.

However, event-driven design does not mean every operation is free of blocking or that every Redis activity happens in one execution context.

Background operations, threads and subsystem-specific behaviour must be investigated separately.

## 4.10 Architecture Research Exercise

Create a component relationship table.

| Component | Responsibility | Research Question |
|---|---|---|
| Networking | Client communication | How is input received? |
| Parser | Request interpretation | How is RESP decoded? |
| Dispatcher | Command routing | How is a command selected? |
| Database | Key-value operations | How is a key located? |
| Memory | Allocation and accounting | How are objects allocated? |
| Persistence | Data recovery files | How is RDB/AOF handled? |
| Replication | Data synchronisation | How are updates propagated? |
| Cluster | Distributed keyspace | How are slots managed? |

## Practical Labs 🧪

1. Create a Redis architecture diagram.
2. Identify networking-related source files.
3. Identify database-related source files.
4. Find server-level structures.
5. Identify configuration components.
6. Trace relationships between two subsystems.
7. Document an architectural dependency.
8. Compare architecture documentation with source implementation.

## Chapter Challenge 🧩

Suppose the Redis client can connect successfully, but the `GET` operation fails.

Which architectural components could be involved?

Create a hypothesis map without assuming the networking layer is responsible.

---

# ⚙️ 05. CHAPTER 04 — REDIS SERVER INITIALISATION AND EVENT LOOP

## 🎯 Chapter Mission

Understand what happens when Redis starts and how it reaches a state where it can process client requests.

## 5.1 What Happens When You Start Redis?

You execute:

```bash
redis-server
```

The operating system starts the process.

But the server cannot immediately serve requests without preparing its internal state.

It must initialise relevant components.

## 5.2 Server Lifecycle

A simplified lifecycle:

```text
             PROCESS START
                   |
                   v
           INITIALISE STATE
                   |
                   v
          PROCESS CONFIGURATION
                   |
                   v
         INITIALISE SUBSYSTEMS
                   |
                   v
         LOAD REQUIRED DATA
                   |
                   v
        PREPARE NETWORK LISTENERS
                   |
                   v
           START EVENT LOOP
                   |
                   v
          ACCEPT CLIENT REQUESTS
                   |
                   v
              RUNNING
```

This is a conceptual model. The precise ordering must be traced from the selected version's startup implementation.

## 5.3 Configuration Loading

Redis can be configured through configuration files and command-line options.

Examples include:

- Port.
- Bind addresses.
- Persistence.
- Memory limits.
- Authentication.
- Logging.
- Replication.

A configuration value can affect the behaviour of several subsystems.

Research questions:

- When is a configuration value parsed?
- Where is it stored?
- Which components consume it?
- Can it be changed at runtime?
- Does the change require persistence?

## 5.4 Server State

A running server maintains state.

Examples:

- Client connections.
- Database information.
- Configuration.
- Replication state.
- Statistics.
- Memory information.

Source investigation should identify the structures that hold important server state.

## 5.5 Listening Sockets

A server needs a way to accept network connections.

A listening socket represents an endpoint where the operating system can deliver connection requests.

Conceptually:

```text
             REDIS PROCESS
                   |
                   v
            LISTENING SOCKET
                   |
                   v
            INCOMING CONNECTION
                   |
                   v
              CLIENT STATE
```

Study:

- Socket creation.
- Binding.
- Listening.
- Accepting connections.
- Connection lifecycle.
- Error handling.

## 5.6 File Descriptors

A file descriptor is an integer handle used by a process to refer to an operating-system resource.

It can represent:

- A socket.
- A file.
- A pipe.
- Other supported resources.

Network servers use file descriptors extensively.

## 5.7 Event Registration

The event subsystem needs to know which resources should be monitored.

Examples:

- Readable socket.
- Writable socket.
- Timer event.

Research:

- How events are registered.
- How events are dispatched.
- How client connections are represented.
- How event callbacks are invoked.

## 5.8 Timers and Scheduled Work

Some operations depend on time.

Examples:

- Periodic maintenance.
- Expiration processing.
- Statistics updates.
- Background task coordination.

Do not assume every timer is implemented in the same way.

Identify the actual mechanism in the version being investigated.

## 5.9 Server Lifecycle Research

Trace:

1. Process entry.
2. Configuration processing.
3. State initialisation.
4. Subsystem initialisation.
5. Network setup.
6. Event-loop startup.
7. Client acceptance.

Record actual function names and source locations from your selected commit.

## Practical Labs 🧪

1. Start Redis from the terminal.
2. Inspect process information.
3. Inspect listening ports.
4. Inspect open file descriptors.
5. Trace startup source code.
6. Identify configuration processing.
7. Locate event-loop implementation.
8. Document the lifecycle.

## Chapter Challenge 🧩

Redis starts successfully, but no client can connect.

Construct an investigation tree covering:

- Process state.
- Configuration.
- Listening socket.
- Network.
- Client connectivity.

---

# 📡 06. CHAPTER 05 — COMMAND EXECUTION INTERNALS

## 🎯 Chapter Mission

Trace how a client command travels through Redis and reaches its implementation.

This is one of the most important chapters in the entire module.

## 6.1 What Is a Command?

A command is an instruction sent to Redis.

Examples:

```redis
SET name "Aman"
GET name
DEL name
EXPIRE name 60
```

Each command has:

- A name.
- Arguments.
- Expected behaviour.
- Validation rules.
- Execution logic.
- Response semantics.

## 6.2 What Is RESP?

RESP stands for Redis Serialization Protocol.

It defines how Redis clients and servers encode and exchange data.

Example request:

```text
*3
$3
SET
$4
name
$4
Aman
```

Conceptually, this represents:

```text
["SET", "name", "Aman"]
```

The actual protocol supports several data types and versions.

## 6.3 Why Is a Protocol Needed?

Imagine two people communicating.

One sends:

"20 30 ADD"

The other cannot reliably understand the message unless they agree on a format.

A protocol provides shared rules.

RESP defines how Redis requests and responses are represented.

## 6.4 Command Processing Pipeline

```text
                 CLIENT
                    |
                    v
              RESP REQUEST
                    |
                    v
             NETWORK INPUT
                    |
                    v
             REQUEST PARSING
                    |
                    v
             COMMAND IDENTIFY
                    |
                    v
             COMMAND VALIDATION
                    |
                    v
             COMMAND DISPATCH
                    |
                    v
              COMMAND EXECUTE
                    |
                    v
             RESPONSE GENERATION
                    |
                    v
                  CLIENT
```

This diagram is a conceptual guide, not a guarantee that every implementation stage corresponds to a separate function.

## 6.5 Request Parsing

Parsing means interpreting incoming bytes according to a defined format.

Example:

```text
*2
$3
GET
$4
name
```

The parser must determine:

- Number of arguments.
- Argument lengths.
- Argument contents.
- Protocol validity.

## 6.6 Command Lookup

After parsing, Redis needs to identify which command should be executed.

A command table or associated command metadata helps connect command names to implementations.

Research:

- How command names are registered.
- How command lookup works.
- How command metadata is stored.
- How command aliases are handled.
- How subcommands are represented.

## 6.7 Argument Validation

Not every command accepts every input.

Example:

```redis
EXPIRE username invalid_value
```

The expiration argument is invalid.

Redis must detect invalid input and return an appropriate error.

Validation may include:

- Argument count.
- Argument types.
- Numeric conversion.
- Key specifications.
- Command flags.
- Permission checks.

## 6.8 Command Execution

After dispatch and validation, the command's implementation performs the required operation.

For example, a write command may:

- Find an existing key.
- Create or update an object.
- Apply expiration.
- Update database state.
- Produce a reply.

Exact implementation details must be investigated from source.

## 6.9 Command Flags and Metadata

Commands may carry metadata describing behaviour.

Depending on the version, relevant metadata can describe:

- Read/write characteristics.
- Key access.
- Administrative behaviour.
- Blocking behaviour.
- Execution properties.

Study the actual command definitions and documentation for the selected version.

## 6.10 Key Extraction

A command may access one or more keys.

For example:

```redis
MGET key1 key2 key3
```

Redis needs to understand which arguments represent keys.

This information is relevant to:

- Command execution.
- Cluster routing.
- Key-access analysis.
- Client tooling.

## 6.11 Reply Generation

After execution, Redis constructs a response.

Example:

```redis
SET name Aman
```

Response:

```text
OK
```

Example:

```redis
GET missing-key
```

Response:

```text
(nil)
```

The exact wire representation is defined by RESP.

## 6.12 Trace a SET Command

Research objective:

Trace `SET` from incoming request to its implementation.

Create a document:

```markdown
# SET Command Execution Research

## Redis Version

Record exact version and commit.

## Request

SET research:key value

## Source Entry

Record the relevant parser or request-processing location.

## Command Lookup

Record the command definition and dispatch path.

## Validation

Record argument and permission checks.

## Implementation

Record the command implementation.

## Database Interaction

Explain the key update operation.

## Memory Interaction

Explain object creation or replacement.

## Response

Explain how the reply is generated.

## Evidence

Add source references and experiment results.
```

## 6.13 Trace a GET Command

Investigate:

- Request parsing.
- Command lookup.
- Key extraction.
- Database lookup.
- Expiration checks.
- Object access.
- Response generation.

## Practical Labs 🧪

1. Capture a RESP request.
2. Understand RESP array encoding.
3. Locate command definitions.
4. Locate SET implementation.
5. Locate GET implementation.
6. Trace command dispatch.
7. Investigate argument validation.
8. Study key extraction.
9. Trace reply generation.
10. Document both SET and GET.

## Chapter Challenge 🧩

A client sends:

```redis
SET age twenty
```

Assume the command succeeds.

Now a client sends:

```redis
EXPIRE age invalid
```

Explain how request parsing, command identification, argument validation and error response generation differ from successful execution.

---

# 🧱 07. CHAPTER 06 — REDIS INTERNAL DATA STRUCTURES

## 🎯 Chapter Mission

Understand how Redis represents values internally rather than assuming every Redis data type has one fixed implementation.

## 7.1 What Is a Data Structure?

A data structure is a way to organise data so that operations can be performed efficiently.

Examples:

- Array.
- Linked list.
- Hash table.
- Tree.
- Heap.

Different data structures offer different performance characteristics.

## 7.2 Abstract Data Type vs Internal Representation

This distinction is extremely important.

A Redis user sees:

```redis
HSET user:1 name Aman
HGET user:1 name
```

The user thinks in terms of a hash.

But the internal representation may use a different structure depending on data characteristics and Redis version.

```text
             REDIS HASH
                 |
                 v
          ABSTRACT BEHAVIOUR
                 |
                 v
          INTERNAL REPRESENTATION
                 |
           +-----+-----+
           |           |
           v           v
        COMPACT     GENERAL
      REPRESENTATION REPRESENTATION
```

A Redis data type describes the operations and behaviour exposed to clients.

An internal encoding describes how the data is represented in memory.

## 7.3 Redis Objects

Redis uses internal object representations.

A conceptual object model contains information such as:

- Type.
- Encoding.
- Reference information.
- Value representation.

The exact structure and fields should be verified in the selected source version.

## 7.4 Strings

Redis strings can represent:

- Text.
- Numbers.
- Binary data.

Do not assume a Redis string is always a conventional C null-terminated character array.

Redis has its own dynamic string implementation.

Research:

- String representation.
- Length management.
- Allocation.
- Growth.
- Binary safety.
- Encoding.

## 7.5 Dynamic Strings

A dynamic string can grow as data changes.

Conceptually:

```text
       CURRENT STRING
       +-------------+
       |  "HELLO"    |
       +-------------+
              |
          APPEND DATA
              |
              v
       UPDATED STRING
       +-------------+
       | "HELLO WORLD"|
       +-------------+
```

Investigate:

- Length.
- Capacity.
- Allocation.
- Reallocation.
- Buffer growth.

## 7.6 Lists

Redis lists provide ordered collections.

Possible internal implementation strategies may change across versions.

Research:

- List object representation.
- Node or packed representation where applicable.
- Insertion.
- Removal.
- Traversal.
- Memory overhead.

## 7.7 Hashes

Hashes store field-value relationships.

Example:

```redis
HSET user:1 name Aman age 20
```

Conceptually:

```text
            HASH OBJECT
                 |
        +--------+--------+
        |                 |
        v                 v
      name               age
        |                 |
        v                 v
      Aman                20
```

Research:

- Field storage.
- Value storage.
- Compact representation.
- Conversion conditions.
- Lookup complexity.

## 7.8 Sets

Sets represent collections of unique members.

Example:

```redis
SADD skills C Python Java
```

Conceptually:

```text
               SET
                |
        +-------+-------+
        |       |       |
        v       v       v
        C     Python   Java
```

Research:

- Uniqueness.
- Internal encoding.
- Membership checks.
- Insertion.
- Removal.

## 7.9 Sorted Sets

Sorted sets associate members with scores.

Example:

```redis
ZADD leaderboard 100 playerA
ZADD leaderboard 200 playerB
```

Conceptually:

```text
          SORTED SET
               |
        +------+------+
        |             |
        v             v
      playerA       playerB
        |             |
        v             v
       100           200
```

Research:

- Member lookup.
- Score ordering.
- Internal structures.
- Range operations.
- Memory trade-offs.

## 7.10 Hash Tables

Hash tables provide efficient key-based lookup under suitable conditions.

Important concepts:

- Hash function.
- Bucket array.
- Collision.
- Resizing.
- Rehashing.
- Load factor.

Visualisation:

```text
                KEY
                 |
                 v
            HASH FUNCTION
                 |
                 v
             BUCKET INDEX
                 |
                 v
          +------+------+------+
          |      |      |      |
          v      v      v      v
        DATA   DATA   DATA   DATA
```

The exact internal representation used by a particular Redis subsystem must be established from its source.

## 7.11 Compact Representations

Compact representations can reduce overhead for small collections.

However, compact storage may have different performance characteristics from general-purpose representations.

Research:

- Memory savings.
- Access cost.
- Conversion conditions.
- Threshold configuration.
- Version differences.

## 7.12 Encoding Transitions

Some Redis data structures can change their internal representation as they grow or their contents change.

Example:

```text
            SMALL COLLECTION
                  |
                  v
           COMPACT ENCODING
                  |
                  v
           SIZE / CONTENT CHANGE
                  |
                  v
          REPRESENTATION CONVERSION
                  |
                  v
          GENERAL REPRESENTATION
```

This is a conceptual example, not a universal transition rule for every Redis data type.

## 7.13 Data Structure Research Table

| Data Type | Research Focus |
|---|---|
| String | Dynamic string representation |
| List | Internal sequence representation |
| Hash | Field-value storage |
| Set | Uniqueness and lookup |
| Sorted Set | Ordered score representation |
| Stream | Internal entry organisation |
| Hash Table | Buckets and rehashing |
| Redis Object | Type and encoding metadata |

## 7.14 Complexity Analysis

Understand Big-O notation.

| Complexity | Meaning |
|---|---|
| O(1) | Constant time |
| O(log N) | Logarithmic growth |
| O(N) | Linear growth |
| O(N log N) | Linearithmic growth |
| O(N²) | Quadratic growth |

A data structure may provide different complexities for different operations.

Do not assume the same complexity for insertion, lookup and deletion.

## Practical Labs 🧪

1. Investigate Redis object types.
2. Study string representation.
3. Compare small and large strings.
4. Investigate hash representation.
5. Study set operations.
6. Investigate sorted-set structures.
7. Study hash-table implementation.
8. Investigate resizing.
9. Measure memory usage.
10. Compare internal representation across versions.

## Chapter Challenge 🧩

Two Redis hashes contain the same logical fields.

One has a few small fields, while the other contains many large fields.

Why might their internal memory representation differ?

Investigate the version-specific conditions and provide source-code evidence.

---

# 🧠 08. CHAPTER 07 — MEMORY MANAGEMENT INTERNALS

## 🎯 Chapter Mission

Understand how Redis allocates memory, manages objects and reports memory consumption.

## 8.1 What Is Memory Management?

Every running program needs memory.

Redis uses memory to store:

- Keys.
- Values.
- Data structures.
- Metadata.
- Client state.
- Buffers.
- Internal bookkeeping.

Memory management controls how memory is requested, used, tracked and released.

## 8.2 Warehouse Analogy

Imagine Redis as a warehouse.

```text
              WAREHOUSE
                  |
       +----------+----------+
       |          |          |
       v          v          v
     KEYS       VALUES     METADATA
       |          |          |
       +----------+----------+
                  |
                  v
             MEMORY SPACE
```

When a new object is created, space must be allocated.

When an object is removed, memory may become available for reuse.

## 8.3 Memory Allocation

Memory allocation means requesting memory for an object.

In C:

```c
int *value = malloc(sizeof(int));
```

The allocator attempts to provide memory.

If allocation fails, the program must handle the failure.

Redis uses allocator abstractions and implementation-specific memory-management mechanisms.

Do not assume every Redis allocation directly calls the standard C `malloc`.

## 8.4 Memory Ownership

A critical systems-programming concept.

Who is responsible for releasing an allocated object?

Example:

```text
           FUNCTION A
               |
               v
          ALLOCATES OBJECT
               |
               v
           FUNCTION B
               |
               v
           USES OBJECT
               |
               v
         OWNERSHIP DECISION
               |
               v
           RELEASE MEMORY
```

Incorrect ownership can cause:

- Memory leaks.
- Double frees.
- Use-after-free.
- Invalid memory access.

## 8.5 Memory Leak

A memory leak occurs when allocated memory is no longer properly reachable or released even though it is no longer needed.

Example:

```c
void example(void) {
    int *data = malloc(100 * sizeof(int));

    if (data == NULL) {
        return;
    }

    /* Missing free(data). */
}
```

Repeated execution may cause memory consumption to increase.

## 8.6 Use-After-Free

A use-after-free occurs when a program accesses memory after it has been released.

Example:

```c
int *value = malloc(sizeof(int));

if (value == NULL) {
    return 1;
}

*value = 10;

free(value);

/* Invalid access: */
printf("%d\n", *value);
```

This is a serious programming error.

## 8.7 Double Free

A double free happens when memory is released more than once.

Example:

```c
free(value);
free(value);
```

This is invalid and can corrupt allocator state.

## 8.8 Memory Accounting

Redis reports different memory measurements.

Important concepts:

- Logical memory usage.
- Resident memory.
- Peak memory.
- Dataset memory.
- Allocator overhead.
- Client memory.

Inspect:

```redis
INFO memory
```

Useful fields include:

```text
used_memory
used_memory_rss
used_memory_peak
maxmemory
mem_fragmentation_ratio
```

Field availability and interpretation should be checked against the selected Redis version.

## 8.9 Logical Memory vs RSS

### Logical Memory

Memory accounted for by Redis.

### RSS

Resident Set Size.

It represents physical memory currently resident for the process.

These values can differ.

```text
            PROCESS MEMORY
                  |
        +---------+---------+
        |                   |
        v                   v
   REDIS ACCOUNTING       OS RSS
        |                   |
        v                   v
   USED MEMORY          RESIDENT MEMORY
```

A difference between them can arise from allocator behaviour and other process memory factors.

## 8.10 Memory Fragmentation

Imagine you have a bookshelf.

Books are repeatedly inserted and removed.

You may end up with empty spaces between books.

Memory allocators can experience analogous fragmentation.

Fragmentation can affect how efficiently allocated memory corresponds to resident memory.

## 8.11 Copy-on-Write

Copy-on-Write, or COW, is a memory-management technique.

It allows processes to initially share memory pages and create private copies when writes occur.

Redis background operations may interact with COW depending on the operation and platform.

Conceptual model:

```text
             SHARED MEMORY
                   |
          +--------+--------+
          |                 |
          v                 v
       PROCESS A         PROCESS B
          |                 |
          |                 |
          +--------+--------+
                   |
             WRITE OCCURS
                   |
                   v
           PRIVATE PAGE COPY
```

The actual behaviour depends on the operating system and memory-management conditions.

## 8.12 Why COW Matters

During background persistence, memory pages modified after process creation may require copying.

This can increase memory pressure.

Research:

- When background processes are created.
- How memory pages are shared.
- What causes page copying.
- How workload affects COW.
- How memory metrics change.

## 8.13 Memory Experiments

Experiment A:

Create many small keys.

Experiment B:

Create fewer large values with similar total payload size.

Measure:

- `used_memory`.
- `used_memory_rss`.
- Number of keys.
- Key sizes.
- Memory overhead.

Compare the results.

Do not assume equal raw payload size produces equal Redis memory usage.

## 8.14 Memory Research Workflow

```text
             DEFINE DATASET
                   |
                   v
             CREATE OBJECTS
                   |
                   v
             COLLECT METRICS
                   |
                   v
             CHANGE ONE VARIABLE
                   |
                   v
             COLLECT AGAIN
                   |
                   v
             COMPARE RESULTS
                   |
                   v
             EXPLAIN DIFFERENCE
```

## Practical Labs 🧪

1. Inspect INFO memory.
2. Measure key memory.
3. Compare small and large values.
4. Investigate allocator statistics.
5. Study fragmentation.
6. Build a memory measurement script.
7. Investigate COW.
8. Analyse background persistence memory.
9. Study memory leak examples.
10. Run a suitable memory diagnostic tool.

## Chapter Challenge 🧩

Redis reports:

```text
used_memory     = 2 GB
used_memory_rss = 2.8 GB
```

Explain:

1. What each value represents.
2. Why they may differ.
3. Why the difference alone does not prove a memory leak.
4. Which additional measurements you would collect.

---

# ⏳ 09. CHAPTER 08 — EXPIRATION AND EVICTION INTERNALS

## 🎯 Chapter Mission

Understand how Redis handles keys that expire and how memory pressure can trigger key removal.

## 9.1 What Is TTL?

TTL stands for Time To Live.

It defines how long a key remains valid before expiration.

Example:

```redis
SET session:101 "active"
EXPIRE session:101 60
```

The key receives an expiration time of 60 seconds.

## 9.2 Expiration Metadata

Redis must maintain information about expiring keys.

Conceptually:

```text
              DATABASE
                  |
          +-------+-------+
          |               |
          v               v
       KEYSPACE       EXPIRATION DATA
          |               |
          v               v
       KEY VALUE       TTL INFORMATION
```

Research the actual expiration representation and relevant structures in the selected version.

## 9.3 Passive Expiration

Passive expiration occurs when a key is accessed and Redis discovers that its expiration time has passed.

Conceptually:

```text
              GET KEY
                 |
                 v
          KEY EXISTS?
                 |
                 v
          CHECK EXPIRATION
                 |
          +------+------+
          |             |
          v             v
       VALID          EXPIRED
          |             |
          v             v
       RETURN         REMOVE /
       VALUE          TREAT AS ABSENT
```

## 9.4 Active Expiration

Redis also performs active expiration work.

This allows expired keys to be discovered without waiting for clients to access every key.

The exact algorithm and scheduling behaviour are version-specific.

Research:

- Sampling.
- Expiration cycles.
- Work limits.
- CPU trade-offs.
- Memory reclamation.

## 9.5 Logical Expiration vs Physical Memory Reclamation

Important distinction.

A key may already be logically expired even if its memory has not yet been physically reclaimed.

This is why expiration behaviour should not be understood only through memory measurements.

## 9.6 What Is Eviction?

Eviction means removing keys according to a configured memory policy when memory pressure requires it.

Inspect:

```redis
CONFIG GET maxmemory
CONFIG GET maxmemory-policy
```

Available policies depend on Redis version.

Common policy families include:

- No eviction.
- All-keys LRU.
- Volatile LRU.
- All-keys LFU.
- Volatile LFU.
- Random eviction.
- TTL-oriented eviction.

Always inspect the actual available policy names for the selected version.

## 9.7 LRU

LRU stands for Least Recently Used.

The idea:

Keys that have not been accessed recently may be better candidates for removal.

Redis uses an approximation rather than requiring a perfect global LRU ordering.

## 9.8 LFU

LFU stands for Least Frequently Used.

The idea:

Keys accessed less frequently may be better eviction candidates.

Frequency and recency represent different workload characteristics.

## 9.9 Random Eviction

Random eviction chooses candidates randomly.

It may be useful in specific workloads but does not prioritise recency or frequency.

## 9.10 Expiration vs Eviction

| Expiration | Eviction |
|---|---|
| Based on expiration time | Based on memory policy |
| TTL determines validity | Memory pressure influences removal |
| Can occur during access or active expiration work | Occurs when memory policy requires room |
| Key is logically expired | Key may still be logically valid before removal |

## 9.11 Memory Pressure Experiment

In a disposable Redis instance:

1. Configure a suitable memory limit.
2. Create test keys.
3. Monitor memory.
4. Generate additional writes.
5. Observe eviction statistics.
6. Compare different policies.
7. Record results.

Useful inspection:

```redis
INFO memory
INFO stats
```

Never perform destructive eviction experiments on a production dataset.

## Practical Labs 🧪

1. Create expiring keys.
2. Observe TTL.
3. Study passive expiration.
4. Study active expiration.
5. Inspect expiration statistics.
6. Configure a test eviction policy.
7. Simulate memory pressure.
8. Compare LRU and LFU behaviour.
9. Analyse expired versus evicted keys.
10. Write an expiration research report.

## Chapter Challenge 🧩

A key has a TTL of zero or less when inspected.

But memory usage has not immediately decreased.

Explain why logical expiration and physical memory reclamation are not necessarily simultaneous.

---

# 💾 10. CHAPTER 09 — PERSISTENCE INTERNALS

## 🎯 Chapter Mission

Understand how Redis stores data on disk and how its persistence mechanisms are implemented.

## 10.1 Why Persistence?

Redis primarily works with in-memory data.

But memory is not a permanent storage medium.

If the process or machine fails, unsaved data may be lost.

Persistence provides mechanisms for saving data so that it can be restored later.

## 10.2 RDB

RDB creates point-in-time snapshots of the dataset.

Example command:

```redis
SAVE
```

This performs a synchronous save operation.

Another command:

```redis
BGSAVE
```

Requests a background save.

Use care when running persistence commands in production.

## 10.3 RDB Conceptual Flow

```text
             REDIS DATASET
                    |
                    v
              SAVE REQUEST
                    |
                    v
             SNAPSHOT PROCESS
                    |
                    v
             SERIALISE DATA
                    |
                    v
             WRITE RDB FILE
                    |
                    v
             PERSISTENCE FILE
```

Research:

- Snapshot creation.
- Dataset traversal.
- Object encoding.
- File format.
- Background process behaviour.
- Error handling.
- Completion state.

## 10.4 AOF

AOF stands for Append Only File.

It records write operations so they can be replayed during recovery.

Conceptual flow:

```text
             WRITE COMMAND
                   |
                   v
            DATABASE UPDATE
                   |
                   v
            AOF RECORDING
                   |
                   v
            FILE OPERATIONS
                   |
                   v
              PERSISTENCE
```

Actual ordering and durability behaviour depend on the configured Redis version and implementation.

## 10.5 AOF Rewrite

As commands accumulate, an AOF may grow.

Rewrite produces a more compact representation of the current dataset.

Conceptually:

```text
           LARGE AOF HISTORY
                  |
                  v
             REWRITE REQUEST
                  |
                  v
          CURRENT DATASET STATE
                  |
                  v
           NEW AOF REPRESENTATION
```

Modern Redis versions can use multipart AOF structures and manifest files.

Do not assume every version uses one simple `appendonly.aof` file.

## 10.6 fsync

`fsync` is an operating-system interface used to request synchronisation of file data and relevant metadata to storage.

Redis AOF policies control how frequently durability-related synchronisation is requested.

Common policy concepts include:

- Always.
- Every second.
- No explicit periodic fsync request by Redis.

These have different performance and durability trade-offs.

## 10.7 Persistence Trade-Offs

| Factor | RDB | AOF |
|---|---|---|
| Main purpose | Snapshot | Write-operation recording |
| Recovery | Load snapshot | Replay recorded operations |
| File behaviour | Snapshot generation | Append and rewrite |
| Performance | Depends on snapshot operations | Depends on write and fsync policy |
| Recovery point | Snapshot time | Depends on AOF durability |
| File size | Often compact | Can grow without rewrite |

This is a conceptual comparison; actual behaviour depends on configuration and version.

## 10.8 Background Saving and COW

Background persistence can involve process creation and copy-on-write behaviour.

Investigate:

- Fork behaviour.
- Shared pages.
- Memory modifications.
- Child-process execution.
- Save completion.
- Error handling.

## 10.9 Persistence Research

Study:

1. Where persistence is initiated.
2. How the dataset is traversed.
3. How data is serialised.
4. How files are written.
5. How errors are handled.
6. How background operations are tracked.
7. How recovery loads persisted data.

## Practical Labs 🧪

1. Create an RDB snapshot.
2. Inspect RDB file metadata.
3. Trace snapshot source implementation.
4. Enable AOF in a test instance.
5. Observe AOF growth.
6. Investigate AOF rewrite.
7. Compare fsync policies.
8. Observe background persistence.
9. Investigate COW behaviour.
10. Document persistence execution paths.

## Chapter Challenge 🧩

A Redis server successfully created an RDB snapshot yesterday.

Today, the application has written many additional values.

Explain why the old snapshot does not automatically contain those new writes.

Compare how AOF could change the recovery picture.

---

# 🌐 11. CHAPTER 10 — REPLICATION AND CLUSTER INTERNALS

## 🎯 Chapter Mission

Understand how Redis distributes data and coordinates multiple server instances.

## 11.1 Why Distributed Systems?

Imagine one Redis server.

It has limited resources.

What happens when:

- More users arrive?
- More data is written?
- The machine fails?
- The workload exceeds available capacity?

Distributed systems use multiple machines or processes to handle these requirements.

## 11.2 Primary-Replica Architecture

A primary accepts writes and propagates data to replicas.

Conceptually:

```text
                PRIMARY
                   |
        +----------+----------+
        |                     |
        v                     v
     REPLICA A             REPLICA B
```

Redis replication is generally asynchronous.

Therefore, replicas may temporarily lag behind the primary.

## 11.3 Replication Stream

The primary sends a stream of updates to replicas.

Research:

- Replication handshake.
- Initial synchronisation.
- Incremental synchronisation.
- Replication offsets.
- Backlog.
- Network transfer.
- Replica state.

## 11.4 Replication Offset

A replication offset represents progress through the replication stream.

Conceptually:

```text
PRIMARY OFFSET:  10000
REPLICA OFFSET:   9800
```

The difference suggests that the replica has not yet processed all the data represented by the primary's offset.

A single offset comparison is not a complete diagnosis of replication health.

## 11.5 Full Synchronisation

A replica may need a full synchronisation when incremental synchronisation is not possible.

This can involve:

- Initial dataset transfer.
- Snapshot creation or transfer.
- Loading data.
- Applying subsequent updates.

The exact procedure depends on the Redis version and replication state.

## 11.6 Partial Resynchronisation

When possible, Redis can resume replication from a previous state using the replication backlog and offsets.

Research:

- Conditions for partial resynchronisation.
- Replication identifiers.
- Backlog availability.
- Offset validation.

## 11.7 Redis Cluster

Redis Cluster distributes the keyspace across multiple primary nodes.

It uses 16,384 hash slots.

Conceptually:

```text
             REDIS CLUSTER
                    |
       +------------+------------+
       |            |            |
       v            v            v
    PRIMARY A   PRIMARY B   PRIMARY C
       |            |            |
       v            v            v
    REPLICA A   REPLICA B   REPLICA C
```

The hash slots are distributed across primaries.

## 11.8 Hash Slots

Redis Cluster uses hash-slot calculation to determine where keys belong.

A simplified conceptual representation:

```text
                 KEY
                  |
                  v
              HASHING
                  |
                  v
              HASH SLOT
                  |
                  v
             PRIMARY NODE
```

Hash tags can influence slot calculation for keys that share a selected substring.

## 11.9 Cluster Bus

Redis Cluster nodes communicate with one another through a cluster communication channel.

Research:

- Node communication.
- Cluster messages.
- Node state.
- Failure detection.
- Topology updates.
- Slot ownership.

Do not confuse the cluster bus with the normal client request connection.

## 11.10 Failure Detection

Cluster nodes monitor one another.

Research:

- PFAIL.
- FAIL.
- Failure reports.
- Quorum-related decisions.
- Node state transitions.

These concepts must be understood in the context of the version's Cluster implementation.

## 11.11 Failover

Failover is the process through which a replica may be promoted when a primary is considered failed.

Research:

- Failure detection.
- Election.
- Promotion.
- Configuration updates.
- Client redirection.
- Recovery of the old primary.

## 11.12 Replication vs Sharding

| Replication | Sharding |
|---|---|
| Copies data | Partitions data |
| Supports availability and read scaling scenarios | Distributes keyspace |
| Primary-replica relationship | Multiple data-owning partitions |
| May have replication lag | Requires distributed routing |

Redis Cluster combines sharding with replica-based availability mechanisms.

## Practical Labs 🧪

1. Create a primary-replica setup.
2. Inspect INFO replication.
3. Observe replication offsets.
4. Investigate initial synchronisation.
5. Study partial resynchronisation.
6. Inspect replication backlog.
7. Build a Redis Cluster laboratory.
8. Inspect hash-slot ownership.
9. Study cluster bus behaviour.
10. Investigate a controlled failover.

## Chapter Challenge 🧩

A Redis replica is connected but behind the primary.

Explain:

- What replication offsets represent.
- Why asynchronous replication can lag.
- What information you would inspect.
- Why replica connectivity alone does not prove complete synchronisation.

---

# 🔬 12. CHAPTER 11 — SOURCE-LEVEL RESEARCH METHODOLOGY

## 🎯 Chapter Mission

Develop a repeatable method for investigating unfamiliar software internals.

This chapter connects all previous chapters.

## 12.1 What Is Technical Research?

Technical research means investigating a question systematically using evidence.

It is not simply reading documentation and repeating what someone else wrote.

It includes:

- Asking questions.
- Forming hypotheses.
- Studying implementations.
- Designing experiments.
- Collecting observations.
- Analysing results.
- Documenting conclusions.

## 12.2 Start With a Question

Weak question:

"How does Redis work?"

Better question:

"How does the selected Redis version represent a small hash internally, and what happens when the hash grows beyond its compact representation threshold?"

The second question can be investigated.

## 12.3 Form a Hypothesis

A hypothesis is a testable explanation.

Example:

"I expect that the internal representation changes when the collection exceeds a configured threshold."

This is not yet a proven fact.

It must be checked against source code and experiments.

## 12.4 Source-Code Investigation

Use:

```bash
git grep "symbol_name"
```

Inspect a source file:

```bash
less src/example.c
```

Search for function definitions and declarations.

Use an editor's symbol navigation.

Build a call graph manually or with suitable static-analysis tooling.

## 12.5 What Is a Call Graph?

A call graph shows relationships between functions.

Example:

```text
             main()
                |
                v
          initialise()
                |
                v
          startServer()
                |
                v
           processEvents()
                |
                v
          processCommand()
                |
                v
          executeCommand()
```

This helps trace the path through a program.

A real call graph may contain:

- Multiple callers.
- Conditional paths.
- Function pointers.
- Macros.
- Indirect calls.

Therefore, a manually drawn graph should identify assumptions and uncertainty.

## 12.6 What Is Data Flow?

Data flow describes how data moves through a program.

Example:

```text
         CLIENT INPUT
               |
               v
          PARSED ARGUMENT
               |
               v
           VALIDATED DATA
               |
               v
          DATABASE UPDATE
               |
               v
           STORED OBJECT
```

## 12.7 What Is Control Flow?

Control flow describes the order in which program instructions execute.

It includes:

- Function calls.
- Conditional branches.
- Loops.
- Returns.
- Error paths.

## 12.8 What Is a State Transition?

A state transition is a change from one system state to another.

Example:

```text
       DISCONNECTED
             |
          CONNECT
             |
             v
        CONNECTED
             |
          REQUEST
             |
             v
        PROCESSING
             |
          RESPONSE
             |
             v
        CONNECTED
```

State-transition diagrams are especially useful for:

- Client lifecycle.
- Replication.
- Persistence.
- Cluster operations.

## 12.9 Evidence Collection

Every important technical claim should have evidence.

Evidence may include:

- Source file and line range.
- Function definition.
- Relevant test.
- Reproducible command.
- Debugger observation.
- Benchmark output.
- Version information.

## 12.10 Source Research Template

```markdown
# Technical Research Note

## Research Title

## Question

What am I trying to understand?

## Redis Version

## Git Commit

## Environment

## Relevant Source Files

## Important Functions

## Call Graph

## Data Flow

## Control Flow

## Hypothesis

## Investigation Steps

## Experiments

## Observations

## Evidence

## Conclusion

## Limitations

## Further Questions
```

## 12.11 Avoid Common Research Mistakes

❌ Reading code without understanding the surrounding architecture.

❌ Assuming function names fully explain behaviour.

❌ Ignoring error-handling paths.

❌ Ignoring version differences.

❌ Treating one benchmark run as proof.

❌ Assuming source comments are always current.

❌ Drawing conclusions without reproducible evidence.

❌ Copying diagrams without checking the implementation.

## Practical Labs 🧪

1. Trace one function through three callers.
2. Create a call graph.
3. Create a data-flow diagram.
4. Document a state transition.
5. Compare source and documentation.
6. Investigate an error path.
7. Form a hypothesis.
8. Design an experiment.
9. Record evidence.
10. Prepare a technical research note.

## Chapter Challenge 🧩

You find a function named `processCommand`.

Can you conclude that it executes every Redis command?

Explain why function names alone are insufficient and what evidence you would collect to understand its actual responsibilities.

---

# 🏆 13. CHAPTER 12 — CAPSTONE: REDIS INTERNAL ARCHITECTURE EXPLORER

## 🎯 Mission

Build a practical research toolkit that connects repository exploration, source navigation and technical documentation.

# Project: Redis Internal Architecture Explorer

## 13.1 Project Vision

The toolkit should help a developer explore Redis source architecture without repeatedly performing the same manual research tasks.

It should answer:

- Which Redis version am I investigating?
- Which commit is checked out?
- What is the repository structure?
- Where are important source files?
- Which symbols are relevant?
- What is the relationship between source components?
- Which research notes exist?
- What has already been investigated?
- Which architectural questions remain unanswered?

## 13.2 Main Components

### Component 01 — Repository Inspector

Responsibilities:

- Detect repository path.
- Read Git metadata.
- Identify branch.
- Identify current commit.
- Detect repository status.
- List source directories.

### Component 02 — Source Explorer

Responsibilities:

- Search source files.
- Search symbols.
- Identify C and header files.
- Collect source locations.
- Generate searchable source indexes.

### Component 03 — Build Environment Inspector

Responsibilities:

- Detect compiler.
- Detect build tools.
- Record build options.
- Inspect available build targets.
- Record environment metadata.

### Component 04 — Architecture Mapper

Responsibilities:

- Group source files.
- Organise subsystem metadata.
- Store architecture relationships.
- Generate component maps.

Architecture relationships should be manually verified or clearly labelled as inferred.

### Component 05 — Command Research Manager

Responsibilities:

- Store command names.
- Record source locations.
- Record command metadata.
- Maintain execution-path notes.
- Link related experiments.

### Component 06 — Data Structure Research Manager

Responsibilities:

- Store data-type research.
- Record internal representations.
- Track version-specific findings.
- Store memory experiments.

### Component 07 — Memory Research Manager

Responsibilities:

- Store memory observations.
- Record dataset characteristics.
- Compare experiments.
- Generate memory reports.

### Component 08 — Persistence Research Manager

Responsibilities:

- Store RDB research.
- Store AOF research.
- Record relevant source locations.
- Track experiments.

### Component 09 — Distributed Systems Research Manager

Responsibilities:

- Store replication research.
- Store Cluster research.
- Document state transitions.
- Record source relationships.

### Component 10 — Research Report Generator

Responsibilities:

- Generate Markdown reports.
- Export architecture notes.
- Produce experiment summaries.
- Maintain source references.

## 13.3 Suggested API

```text
GET  /api/repository/status

GET  /api/repository/structure

GET  /api/repository/version

GET  /api/repository/commit

GET  /api/source/search

GET  /api/source/symbols

GET  /api/architecture/components

GET  /api/architecture/relationships

POST /api/research/notes

GET  /api/research/notes

POST /api/research/experiments

GET  /api/research/experiments

GET  /api/reports/architecture

GET  /api/reports/memory

GET  /api/reports/persistence
```

These are proposed API endpoints, not existing Redis APIs.

## 13.4 Suggested Repository Structure

```text
redis-internal-architecture-explorer/
│
├── README.md
├── pyproject.toml
├── .env.example
├── .gitignore
│
├── src/
│   └── redis_architect/
│       │
│       ├── core/
│       │   ├── config.py
│       │   ├── exceptions.py
│       │   └── models.py
│       │
│       ├── repository/
│       │   ├── inspector.py
│       │   ├── git_metadata.py
│       │   ├── structure.py
│       │   └── version.py
│       │
│       ├── source/
│       │   ├── scanner.py
│       │   ├── search.py
│       │   ├── symbols.py
│       │   └── references.py
│       │
│       ├── build/
│       │   ├── environment.py
│       │   ├── compiler.py
│       │   └── targets.py
│       │
│       ├── architecture/
│       │   ├── components.py
│       │   ├── relationships.py
│       │   ├── mapper.py
│       │   └── diagrams.py
│       │
│       ├── research/
│       │   ├── notes.py
│       │   ├── experiments.py
│       │   ├── evidence.py
│       │   └── references.py
│       │
│       ├── commands/
│       │   ├── catalogue.py
│       │   ├── execution_paths.py
│       │   └── metadata.py
│       │
│       ├── memory/
│       │   ├── observations.py
│       │   ├── experiments.py
│       │   └── reports.py
│       │
│       ├── persistence/
│       │   ├── rdb.py
│       │   ├── aof.py
│       │   └── reports.py
│       │
│       ├── distributed/
│       │   ├── replication.py
│       │   ├── cluster.py
│       │   └── state_transitions.py
│       │
│       ├── reports/
│       │   ├── architecture.py
│       │   ├── research.py
│       │   └── export.py
│       │
│       └── api/
│           ├── app.py
│           ├── repository.py
│           ├── source.py
│           ├── architecture.py
│           └── research.py
│
├── tests/
│   ├── unit/
│   ├── integration/
│   └── fixtures/
│
├── docs/
│   ├── architecture.md
│   ├── source-navigation.md
│   ├── research-methodology.md
│   └── findings/
│
├── research/
│   ├── commands/
│   ├── data-structures/
│   ├── memory/
│   ├── persistence/
│   └── distributed/
│
└── scripts/
```

## 13.5 Implementation Technology

| Layer | Technology | Purpose |
|---|---|---|
| Source Under Investigation | Redis C source | Core research |
| Research Tool | Python | Automation |
| Repository Integration | Git | Source metadata |
| Source Parsing | Text search / suitable parsers | Code exploration |
| API | FastAPI | Research interface |
| Testing | Pytest | Automated validation |
| Diagrams | Mermaid | Architecture visualisation |
| Storage | SQLite | Research metadata |
| Documentation | Markdown | Research records |
| Environment | Linux | Source investigation |
| Build | GCC / Clang and project build tools | Compile Redis |

A source parser should not be treated as a complete substitute for a compiler or semantic analysis.

## 13.6 Capstone Acceptance Criteria

The project must:

1. Detect a Redis repository.
2. Read Git metadata.
3. Identify the exact commit.
4. Scan source files.
5. Search source symbols.
6. Maintain research notes.
7. Record source references.
8. Store experiments.
9. Generate architecture documentation.
10. Generate research reports.
11. Pass automated tests.

---

# 📏 14. MANDATORY IMPLEMENTATION REQUIREMENT — 3,500+ MEANINGFUL LOC

Module 01 has a minimum implementation target of:

# 3,500+ MEANINGFUL LINES OF CODE

Suggested allocation:

| Component | Target LOC |
|---|---:|
| Repository Inspector | 350+ |
| Source Explorer | 450+ |
| Build Environment Inspector | 250+ |
| Architecture Mapper | 450+ |
| Command Research Manager | 350+ |
| Data Structure Research Manager | 300+ |
| Memory Research Manager | 350+ |
| Persistence Research Manager | 300+ |
| Distributed Systems Research Manager | 300+ |
| Testing and Utilities | 500+ |
| **Total** | **3,600+ LOC** |

These are implementation targets, not completed-code claims.

## What Counts as Meaningful LOC?

✅ Functional implementation.

✅ Source scanning.

✅ Git integration.

✅ Architecture mapping.

✅ Research storage.

✅ Experiment management.

✅ Report generation.

✅ Error handling.

✅ Automated tests.

❌ Blank lines.

❌ Artificial padding.

❌ Duplicate code.

❌ Repeated meaningless boilerplate.

❌ Comments used instead of implementation.

**The target must be verified from actual project code.**

---

# 🧪 15. COMPLETE PRACTICAL LABORATORY

## Repository Engineering

1. Clone Redis.
2. Inspect Git metadata.
3. Identify source directories.
4. Identify header files.
5. Inspect build configuration.
6. Build Redis.
7. Run Redis.
8. Inspect version.
9. Explore commit history.
10. Record repository architecture.

## C Engineering

11. Understand pointers.
12. Understand structures.
13. Study dynamic allocation.
14. Implement a linked list.
15. Implement a hash table.
16. Study function pointers.
17. Investigate macros.
18. Inspect memory ownership.
19. Compile with warnings.
20. Debug a C program.

## Redis Architecture

21. Identify server entry points.
22. Trace startup.
23. Investigate configuration loading.
24. Study client lifecycle.
25. Investigate network listeners.
26. Trace event handling.
27. Map internal components.
28. Document architecture relationships.

## Command Internals

29. Capture RESP requests.
30. Study request parsing.
31. Find command definitions.
32. Trace SET.
33. Trace GET.
34. Study argument validation.
35. Investigate command metadata.
36. Study key extraction.
37. Trace response generation.

## Data Structures

38. Investigate Redis objects.
39. Study strings.
40. Study lists.
41. Study hashes.
42. Study sets.
43. Study sorted sets.
44. Investigate hash tables.
45. Study compact representations.
46. Investigate conversion.
47. Compare memory usage.

## Memory Management

48. Inspect INFO memory.
49. Study allocation.
50. Investigate ownership.
51. Study fragmentation.
52. Investigate COW.
53. Compare RSS and used memory.
54. Measure object memory.
55. Investigate memory leaks.

## Expiration and Eviction

56. Study TTL.
57. Investigate passive expiration.
58. Investigate active expiration.
59. Inspect eviction policies.
60. Simulate memory pressure.
61. Compare LRU and LFU.
62. Analyse expiration statistics.

## Persistence

63. Create RDB snapshots.
64. Trace RDB implementation.
65. Enable AOF.
66. Study AOF rewrite.
67. Compare fsync policies.
68. Investigate background saving.
69. Analyse COW effects.

## Distributed Systems

70. Build primary-replica setup.
71. Inspect replication offsets.
72. Study full synchronisation.
73. Investigate partial synchronisation.
74. Inspect replication backlog.
75. Build Redis Cluster.
76. Study hash slots.
77. Investigate cluster bus.
78. Observe failover.

## Research and Capstone

79. Create research notes.
80. Generate architecture documentation.
81. Build repository inspector.
82. Build source explorer.
83. Build command research manager.
84. Build memory research manager.
85. Build persistence research manager.
86. Build distributed research manager.
87. Generate reports.
88. Run automated tests.
89. Validate research evidence.
90. Demonstrate the completed explorer.

---

# 📚 16. TECHNICAL RESEARCH NOTEBOOK

Maintain a dedicated notebook.

Suggested repository:

```text
redis-source-research/
│
├── README.md
│
├── repository/
│   ├── structure.md
│   ├── build-system.md
│   └── version-history.md
│
├── c-fundamentals/
│   ├── pointers.md
│   ├── structures.md
│   ├── memory.md
│   └── function-pointers.md
│
├── architecture/
│   ├── server.md
│   ├── initialisation.md
│   └── event-loop.md
│
├── command-execution/
│   ├── resp.md
│   ├── set.md
│   └── get.md
│
├── data-structures/
│   ├── strings.md
│   ├── lists.md
│   ├── hashes.md
│   ├── sets.md
│   └── sorted-sets.md
│
├── memory/
│   ├── allocation.md
│   ├── fragmentation.md
│   └── copy-on-write.md
│
├── expiration/
│   ├── ttl.md
│   └── eviction.md
│
├── persistence/
│   ├── rdb.md
│   └── aof.md
│
├── distributed/
│   ├── replication.md
│   └── cluster.md
│
└── experiments/
    ├── methodology.md
    ├── results.md
    └── findings.md
```

## Mandatory Research Note Format

Every research note must include:

```markdown
# Research Topic

## Objective

## Redis Version

## Git Commit

## Environment

## Relevant Source Files

## Important Functions

## Architecture Diagram

## Call Graph

## Data Flow

## Control Flow

## Experiment

## Observations

## Evidence

## Conclusion

## Limitations

## Open Questions
```

## Source Reference Discipline

Whenever you record a technical claim, include enough information for another engineer to verify it.

Example:

```text
Repository:
redis/redis

Commit:
<exact commit hash>

File:
src/<verified-file>.c

Symbol:
<verified-function>

Relevant Lines:
<verified line range>
```

Do not invent source paths or line numbers.

Use the exact source version you have checked out.

---

# 🧰 17. RECOMMENDED TOOLCHAIN

| Tool | Purpose |
|---|---|
| Git | Version control |
| GCC | C compiler |
| Clang | Alternative compiler |
| Make | Build automation |
| GDB | Debugging |
| LLDB | Debugging alternative |
| Valgrind | Memory diagnostics |
| AddressSanitizer | Memory error detection |
| UndefinedBehaviorSanitizer | Undefined behaviour detection |
| perf | Performance profiling |
| grep | Text search |
| Git grep | Search tracked repository files |
| ctags | Symbol navigation |
| clangd | C/C++ language intelligence |
| Mermaid | Architecture diagrams |
| Python | Research automation |
| Pytest | Python testing |
| Docker | Isolated environments |

Not every tool is required for every investigation. Choose tools based on the operating system, build configuration and research objective.

---

# 🛡️ 18. RESEARCH QUALITY AND SAFETY RULES

Source-level engineering requires discipline.

## Rule 01 — Pin Your Version

Never mix findings from different Redis releases without documenting the differences.

## Rule 02 — Never Assume

A function name is not proof of its complete behaviour.

Inspect implementation and callers.

## Rule 03 — Build Before Investigating

A working build helps validate that your environment is correct.

## Rule 04 — Separate Facts From Hypotheses

Clearly label:

- Verified behaviour.
- Suspected behaviour.
- Experimental observation.
- Unresolved questions.

## Rule 05 — Protect Production Data

Use disposable instances for experiments that modify data, configuration or persistence state.

## Rule 06 — Do Not Modify Upstream Source Casually

Keep your research changes in separate branches.

## Rule 07 — Preserve Reproducibility

Record commands, configuration, environment and commit identifiers.

## Rule 08 — Validate Every Diagram

A diagram should represent the actual implementation or clearly state that it is conceptual.

---

# 🎓 19. INTERVIEW AND KNOWLEDGE VALIDATION

## Repository Architecture

1. What is a source-code repository?
2. Why are projects divided into modules?
3. What is the difference between `.c` and `.h`?
4. What does a compiler do?
5. What does a linker do?
6. What is a build system?
7. What is a dependency?
8. What is a Git commit?
9. What is a branch?
10. Why should source research use a pinned commit?

## C Programming

11. What is a pointer?
12. What is pointer dereferencing?
13. What is a structure?
14. What is `typedef`?
15. What is dynamic memory allocation?
16. What is the difference between `malloc` and `calloc`?
17. What does `realloc` do?
18. What is a memory leak?
19. What is use-after-free?
20. What is a function pointer?

## Redis Architecture

21. What is server architecture?
22. What is a client-server model?
23. What is an event-driven architecture?
24. What is an event loop?
25. Why does Redis need configuration loading?
26. What is a listening socket?
27. What is a file descriptor?
28. What is a server lifecycle?
29. What is subsystem initialisation?
30. Why is architecture mapping useful?

## Command Execution

31. What is RESP?
32. What is request parsing?
33. What is command dispatch?
34. What is command validation?
35. What is command metadata?
36. What is key extraction?
37. How is command execution investigated?
38. Why are error paths important?
39. What is response generation?
40. Why can the same command have different internal execution paths?

## Data Structures

41. What is a Redis object?
42. What is an internal encoding?
43. What is a dynamic string?
44. What is a hash table?
45. What is rehashing?
46. What is a compact representation?
47. Why can representation change?
48. What is a sorted set?
49. What is algorithmic complexity?
50. Why is internal memory overhead important?

## Memory Management

51. What is memory allocation?
52. What is memory ownership?
53. What is memory fragmentation?
54. What is RSS?
55. What is used_memory?
56. Why can RSS exceed Redis-accounted memory?
57. What is copy-on-write?
58. What is a double free?
59. What is a memory leak?
60. Why are background operations relevant to memory usage?

## Expiration and Persistence

61. What is TTL?
62. What is passive expiration?
63. What is active expiration?
64. What is eviction?
65. What is LRU?
66. What is LFU?
67. What is RDB?
68. What is AOF?
69. What is AOF rewrite?
70. What is fsync?

## Distributed Systems

71. What is replication?
72. What is asynchronous replication?
73. What is replication offset?
74. What is replication backlog?
75. What is full synchronisation?
76. What is partial resynchronisation?
77. What are Redis Cluster hash slots?
78. What is a cluster bus?
79. What is failover?
80. What is the difference between replication and sharding?

## Research Engineering

81. What is a research hypothesis?
82. What is a controlled experiment?
83. What is a call graph?
84. What is data flow?
85. What is control flow?
86. What is a state transition?
87. Why is source-version discipline important?
88. What is reproducibility?
89. Why should conclusions include evidence?
90. How would you investigate an unfamiliar subsystem?

---

# 📋 20. MODULE 01 COMPLETION CHECKLIST

## Chapter 01 — Repository Architecture

- [ ] Redis repository cloned.
- [ ] Repository structure explored.
- [ ] Build system understood.
- [ ] Source/header distinction understood.
- [ ] Git history explored.
- [ ] Exact commit recorded.
- [ ] Architecture map created.

## Chapter 02 — C Fundamentals

- [ ] Variables and types.
- [ ] Pointers.
- [ ] Structures.
- [ ] Arrays.
- [ ] Dynamic allocation.
- [ ] Stack and heap.
- [ ] Linked lists.
- [ ] Hash tables.
- [ ] Function pointers.
- [ ] Preprocessor macros.

## Chapter 03 — Redis Architecture

- [ ] Client-server architecture.
- [ ] Major subsystems.
- [ ] Networking.
- [ ] Command processing.
- [ ] Database architecture.
- [ ] Memory architecture.
- [ ] Persistence architecture.
- [ ] Distributed architecture.

## Chapter 04 — Server Lifecycle

- [ ] Process startup.
- [ ] Configuration.
- [ ] Initialisation.
- [ ] Listening sockets.
- [ ] File descriptors.
- [ ] Event loop.
- [ ] Client lifecycle.

## Chapter 05 — Command Execution

- [ ] RESP.
- [ ] Request parsing.
- [ ] Command lookup.
- [ ] Argument validation.
- [ ] Command dispatch.
- [ ] SET trace.
- [ ] GET trace.
- [ ] Response generation.

## Chapter 06 — Data Structures

- [ ] Redis objects.
- [ ] Strings.
- [ ] Lists.
- [ ] Hashes.
- [ ] Sets.
- [ ] Sorted sets.
- [ ] Hash tables.
- [ ] Internal encodings.
- [ ] Representation transitions.

## Chapter 07 — Memory

- [ ] Allocation.
- [ ] Ownership.
- [ ] Fragmentation.
- [ ] RSS.
- [ ] Memory accounting.
- [ ] Copy-on-Write.
- [ ] Memory experiments.

## Chapter 08 — Expiration and Eviction

- [ ] TTL.
- [ ] Expiration metadata.
- [ ] Passive expiration.
- [ ] Active expiration.
- [ ] Eviction.
- [ ] LRU.
- [ ] LFU.
- [ ] Memory pressure experiments.

## Chapter 09 — Persistence

- [ ] RDB.
- [ ] Snapshot creation.
- [ ] Background saving.
- [ ] AOF.
- [ ] AOF rewrite.
- [ ] fsync.
- [ ] Persistence internals.

## Chapter 10 — Distributed Systems

- [ ] Replication.
- [ ] Replication offsets.
- [ ] Full synchronisation.
- [ ] Partial synchronisation.
- [ ] Replication backlog.
- [ ] Cluster slots.
- [ ] Cluster bus.
- [ ] Failover.

## Chapter 11 — Research Methodology

- [ ] Research questions.
- [ ] Hypotheses.
- [ ] Call graphs.
- [ ] Data flow.
- [ ] Control flow.
- [ ] State transitions.
- [ ] Evidence collection.
- [ ] Reproducible experiments.

## Chapter 12 — Capstone

- [ ] Repository Inspector.
- [ ] Source Explorer.
- [ ] Build Environment Inspector.
- [ ] Architecture Mapper.
- [ ] Command Research Manager.
- [ ] Data Structure Research Manager.
- [ ] Memory Research Manager.
- [ ] Persistence Research Manager.
- [ ] Distributed Research Manager.
- [ ] Research Report Generator.
- [ ] Automated tests.
- [ ] 3,500+ meaningful LOC verified.

---

# 🏁 21. FINAL ENGINEERING ASSESSMENT

Before declaring Module 01 complete, demonstrate the following.

### Assessment A — Source Navigation

Given an unfamiliar Redis source file, identify:

- Its responsibility.
- Important functions.
- Dependencies.
- Callers.
- Related structures.

### Assessment B — Command Execution

Trace one command from request reception to response generation.

### Assessment C — Data Structures

Explain one Redis data type's logical behaviour and internal representation for the exact version investigated.

### Assessment D — Memory

Conduct an experiment comparing memory consumption for two different dataset designs.

### Assessment E — Persistence

Explain and trace one RDB or AOF execution path.

### Assessment F — Distributed Systems

Explain one replication or Cluster state transition using source evidence.

### Assessment G — Independent Research

Select a question that is not directly answered by the tutorial.

Investigate it and publish a reproducible technical report.

### Assessment H — Capstone

Demonstrate the Redis Internal Architecture Explorer.

---

# ❤️ 22. FINAL MESSAGE — THINK LIKE A SOURCE ENGINEER

Ek baat yaad rakhna.

Source code dekhkar initially confusion hona completely normal hai.

Tum ek function open karoge.

Uske andar five more functions milenge.

Un five functions ke andar ten more dependencies.

😭 Congratulations! Tum database engineering ke rabbit hole mein enter kar chuke ho.

But panic nahi karna.

A large codebase ko ek din mein understand nahi kiya jaata.

You understand it layer by layer.

```text
              UNKNOWN SOURCE CODE
                       |
                       v
                IDENTIFY FILE
                       |
                       v
               UNDERSTAND SYMBOL
                       |
                       v
                TRACE FUNCTION
                       |
                       v
                FOLLOW CALLS
                       |
                       v
               UNDERSTAND STATE
                       |
                       v
                RUN EXPERIMENT
                       |
                       v
                VERIFY FINDINGS
                       |
                       v
                DOCUMENT KNOWLEDGE
```

Your objective is not to memorise every Redis function.

Your objective is to understand how to investigate any unfamiliar function, subsystem or behaviour.

# 🏆 MODULE 01 FINAL MISSION

**Build the Redis Internal Architecture Explorer.**

But before building the complete project, achieve this first milestone:

1. Clone the Redis source repository.
2. Record its exact commit.
3. Build the selected Redis version.
4. Locate the command implementation for `SET`.
5. Trace its execution path.
6. Identify the database interaction.
7. Investigate the internal object representation.
8. Record the relevant memory operations.
9. Draw the complete execution diagram.
10. Write a source-backed technical report.

If you can do this independently, you have taken your first genuine step into database source engineering.

**Don't just learn what Redis does. Learn how Redis makes it happen.** 🔬🚀

---

# 🎓 MODULE 01 — COMPLETION GATE

- [ ] All 12 chapters studied.
- [ ] All practical laboratories completed.
- [ ] Source research notebook maintained.
- [ ] Redis version and commit documented.
- [ ] Command execution trace verified.
- [ ] Internal data structures researched.
- [ ] Memory experiments completed.
- [ ] Expiration and eviction researched.
- [ ] Persistence internals investigated.
- [ ] Distributed systems internals investigated.
- [ ] Capstone implemented.
- [ ] Automated tests passed.
- [ ] 3,500+ meaningful LOC achieved and verified.
- [ ] Final technical report published.

**MODULE 01 IS COMPLETE ONLY WHEN YOUR SOURCE INVESTIGATION, IMPLEMENTATION, TESTS AND RESEARCH FINDINGS ARE SUPPORTED BY REPRODUCIBLE EVIDENCE.**
