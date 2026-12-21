# 🚀 APACHE CASSANDRA
# LEVEL 06 — INNOVATE
## MODULE 01 OF 03 — CASSANDRA SOURCE ARCHITECTURE AND INDEPENDENT TECHNICAL RESEARCH

> 🧠 Mission: Understand how Apache Cassandra is built internally, navigate its source code, trace important execution paths, investigate architectural decisions and develop the ability to conduct independent source-level engineering research.

---

# 🎬 00 — WELCOME TO SOURCE ENGINEERING!

Imagine karo...

Tum ek software engineer ho.

Tumhari company Apache Cassandra use karti hai.

Everything is working fine.

Suddenly, production mein ek strange problem appear hoti hai.

```text
             🚨 PRODUCTION INCIDENT

              Cassandra Cluster
                     |
                     ▼
               Write Requests
                     |
                     ▼
               Latency Rising
                     |
                     ▼
               CPU Increasing
                     |
                     ▼
               Requests Timing Out
                     |
                     ▼
              Root Cause Unknown
```

Tumne configuration check ki.

Logs check kiye.

Metrics check kiye.

Network check kiya.

Storage check kiya.

Lekin problem abhi bhi samajh nahi aa rahi.

Ab tumhe Cassandra ke internal implementation ko investigate karna padega.

Questions:

- Request internally kahan se enter hoti hai?
- Query kaun process karta hai?
- Coordinator kaise select hota hai?
- Replica communication kaise hoti hai?
- Storage engine kaunse methods execute karta hai?
- Thread pools kaise work karte hain?
- Memory allocation kahan hoti hai?
- Failure hone par internal components kaise react karte hain?

Aur yahi hai **Source Engineering**.

## 00.1 Our Engineering Transformation

```text
       DATABASE USER
             |
             ▼
       DATABASE DEVELOPER
             |
             ▼
       DATABASE ENGINEER
             |
             ▼
       SOURCE CODE EXPLORER
             |
             ▼
       INTERNAL ARCHITECTURE
             |
             ▼
       INDEPENDENT RESEARCHER
```

Ab tum sirf database use nahi karoge.

Tum database ke implementation ko understand karoge. 🧠

---

# 🗺️ 01 — MODULE 01 LEARNING MAP

## Module Name

**Cassandra Source Architecture and Independent Technical Research**

## Module Objective

By the end of this module, you should be able to:

1. Navigate a large Java open-source repository.
2. Understand Cassandra's source-code organisation.
3. Understand the Java concepts required for source exploration.
4. Identify major Cassandra architectural components.
5. Trace application requests through internal components.
6. Understand networking and messaging implementation.
7. Investigate concurrency and thread management.
8. Explore storage engine implementation.
9. Understand replication and consistency implementation.
10. Investigate failure detection and cluster membership.
11. Understand JVM memory and runtime concepts.
12. Explore testing architecture.
13. Read and interpret source-code history.
14. Produce technically accurate architecture documentation.
15. Conduct independent source-level research.

## Complete Chapter Map

| Chapter | Topic |
|---|---|
| 01 | Open-Source Software and Source Engineering |
| 02 | Understanding Large Software Repositories |
| 03 | Git and Repository Engineering |
| 04 | Cassandra Source Tree Architecture |
| 05 | Java Foundations for Cassandra Source Engineering |
| 06 | Object-Oriented Design and Software Architecture |
| 07 | Java Concurrency and Thread Engineering |
| 08 | JVM Architecture and Memory Fundamentals |
| 09 | Cassandra Startup and Initialisation |
| 10 | Cassandra Configuration and Runtime Architecture |
| 11 | Cassandra Client Request Execution Pipeline |
| 12 | Query Processing and CQL Internals |
| 13 | Coordinator and Replica Execution |
| 14 | Cassandra Networking and Messaging |
| 15 | Gossip and Cluster Membership Internals |
| 16 | Failure Detection Architecture |
| 17 | Distributed Storage Engine Implementation |
| 18 | Commit Log and Memtable Internals |
| 19 | SSTable Implementation and File Architecture |
| 20 | Compaction Source Architecture |
| 21 | Read Path and Write Path Implementation |
| 22 | Replication and Consistency Implementation |
| 23 | Memory Management and JVM Interaction |
| 24 | Caching, Indexing and Internal Data Structures |
| 25 | Cassandra Testing Architecture |
| 26 | Source-Code Navigation and Call-Graph Analysis |
| 27 | Git History and Architectural Evolution |
| 28 | Source-Level Technical Research Methodology |
| 29 | Independent Architecture Investigation |
| 30 | Module 01 Capstone — Cassandra Source Architecture Explorer |

---

# 🧩 CHAPTER 01 — OPEN-SOURCE SOFTWARE AND SOURCE ENGINEERING

## 1.1 What Is Software?

Let's start from zero.

A computer cannot understand human instructions directly.

We write instructions using programming languages.

For example:

```python
print("Hello World")
```

This tells Python to display a message.

A collection of related instructions forms a program.

Multiple programs and components together may form a software system.

Examples:

- Web browsers.
- Operating systems.
- Databases.
- Mobile applications.
- Games.
- Cloud platforms.

## 1.2 What Is Source Code?

Source code is the human-readable form of a program written in a programming language.

Example:

```java
public class Student {

    String name;

    void introduce() {
        System.out.println("Hello, I am " + name);
    }
}
```

This is Java source code.

A compiler or runtime environment processes the code so that the computer can execute it.

### Source Code vs Running Software

```text
       SOURCE CODE
            |
            ▼
       BUILD PROCESS
            |
            ▼
       COMPILED OUTPUT
            |
            ▼
       RUNNING PROGRAM
            |
            ▼
       ACTUAL BEHAVIOUR
```

The exact build and execution process depends on the language and runtime.

## 1.3 What Is Open Source?

Imagine you create a calculator application.

You publish its source code publicly.

Other developers can inspect the code, report issues and contribute improvements according to the project's licence.

This is the basic idea behind open-source software.

Open-source software allows collaboration around publicly available source code under a defined licence.

Important: Publicly visible source code does not automatically mean unrestricted usage. Always respect the project's licence.

## 1.4 Apache Cassandra as an Open-Source Project

Apache Cassandra is an open-source distributed NoSQL database.

Its source code is publicly available.

Official repository:

https://github.com/apache/cassandra

This repository contains the implementation that eventually becomes the Cassandra software distribution.

You can explore:

- Java implementation.
- Tests.
- Build configuration.
- Documentation.
- Development resources.
- Historical changes.

## 1.5 What Is Source Engineering?

Source engineering means understanding and working with the implementation of a software system.

It includes:

- Reading source code.
- Understanding architecture.
- Following execution paths.
- Investigating bugs.
- Analysing dependencies.
- Understanding internal data structures.
- Writing tests.
- Improving implementations.
- Documenting technical decisions.

### Three Levels of Understanding

| Level | What you understand |
|---|---|
| Usage | How to use a system |
| Architecture | How its components interact |
| Implementation | How those components are actually coded |

Level 06 focuses heavily on the third level.

## 1.6 Why Is Source Engineering Important?

Suppose someone asks:

"How does Cassandra perform a write?"

A beginner may answer:

"It writes data into the database."

A database engineer may explain:

"It uses the Commit Log and Memtable before the data is eventually flushed into SSTables."

A source engineer goes further:

"Let's inspect the relevant classes, methods, data structures and execution path in the selected Cassandra release."

That is the difference.

### 🧪 Practical Exercise 01 — Your First Source Exploration

Open:

https://github.com/apache/cassandra

Identify:

1. Repository name.
2. Programming languages used.
3. Source directories.
4. Test directories.
5. Build files.
6. Documentation.
7. Contribution instructions.

Create:

```text
research/
└── 01-open-source-exploration.md
```

### Challenge

Explain in your own words:

- What is open source?
- What is source code?
- What is a repository?
- What is source engineering?
- Why is Cassandra a suitable project for source-level learning?

---

# 🧩 CHAPTER 02 — UNDERSTANDING LARGE SOFTWARE REPOSITORIES

## 2.1 What Is a Repository?

A repository is a project workspace that stores files and usually maintains their version history.

Think of it as a large college campus.

Different departments have different buildings.

Similarly, software repositories organise different responsibilities into directories and modules.

```text
             SOFTWARE REPOSITORY
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
       SOURCE      TESTS      DOCS
          |          |          |
          ▼          ▼          ▼
       CODE       QUALITY    KNOWLEDGE
```

## 2.2 Why Are Large Repositories Difficult?

Imagine a repository with thousands of files.

You open a random Java file.

You find:

```java
public class SomeComponent {
    // Many methods
}
```

You don't know:

- Who calls this class?
- Why does it exist?
- Which component uses it?
- What happens before it?
- What happens after it?
- Which tests validate it?

This is why random file browsing is inefficient.

You need a systematic strategy.

## 2.3 Repository Exploration Strategy

Use this sequence:

```text
          REPOSITORY ROOT
                 |
                 ▼
          DIRECTORY STRUCTURE
                 |
                 ▼
          BUILD CONFIGURATION
                 |
                 ▼
          MAIN SOURCE MODULES
                 |
                 ▼
          IMPORTANT PACKAGES
                 |
                 ▼
          ENTRY POINTS
                 |
                 ▼
          CALL RELATIONSHIPS
                 |
                 ▼
          TEST COVERAGE
```

## 2.4 What Is a Directory?

A directory is simply a folder that organises files.

Example:

```text
project/
│
├── src/
│   ├── main/
│   └── test/
│
├── docs/
│
└── scripts/
```

A directory structure helps developers understand how responsibilities are organised.

## 2.5 What Is a Module?

A module is a logical unit of a software system.

A module may contain related:

- Classes.
- Interfaces.
- Functions.
- Resources.
- Tests.

Modules help separate responsibilities.

For example, a database might separate:

- Networking.
- Query processing.
- Storage.
- Authentication.
- Administration.

Actual Cassandra package and module boundaries should be determined by examining the selected source release.

## 2.6 What Is a Dependency?

Suppose Class A uses Class B.

Class A depends on Class B.

```text
      CLASS A
         |
         ▼
      CLASS B
```

Dependencies allow software components to collaborate.

But too many dependencies can make a system difficult to understand and maintain.

## 2.7 Understanding Build Files

A build system automates operations such as:

- Compiling source code.
- Resolving dependencies.
- Running tests.
- Packaging software.
- Generating outputs.

Cassandra's build configuration must be inspected in the exact branch you are studying.

Do not assume the build instructions from an older release apply to a newer release.

## 2.8 Repository Exploration Tools

### Linux

List files:

```bash
find . -maxdepth 2 -type f
```

Find Java files:

```bash
find . -type f -name "*.java"
```

Search text:

```bash
grep -R "StorageService" src
```

### GitHub

Useful repository features:

- Code browser.
- Search.
- Commit history.
- Pull requests.
- Issues.
- Blame.
- Releases.

### IDE

Use:

- Go to Definition.
- Find References.
- Call Hierarchy.
- Search Everywhere.
- Type Hierarchy.

## 2.9 The Golden Rule

Do not try to understand an entire large repository in one sitting.

Understand one subsystem at a time.

### 🧪 Practical Exercise 02 — Repository Map

Prepare a map of Cassandra's repository.

Include:

- Major directories.
- Build configuration.
- Source-code organisation.
- Test organisation.
- Documentation location.
- Important development resources.

Deliverable:

`research/02-cassandra-repository-map.md`

---

# 🧩 CHAPTER 03 — GIT AND REPOSITORY ENGINEERING

## 3.1 What Is Version Control?

Imagine writing a 100-page document.

You make changes every day.

One day you accidentally delete an important paragraph.

Without version history, recovering it may be difficult.

Version control records changes so that earlier versions can be inspected and restored.

## 3.2 What Is Git?

Git is a distributed version-control system.

It tracks changes in a project and supports collaboration.

Official documentation:

https://git-scm.com/doc

## 3.3 Important Git Concepts

| Concept | Simple explanation |
|---|---|
| Repository | Project with version history |
| Commit | Recorded change |
| Branch | Independent line of development |
| Merge | Combining changes |
| Rebase | Replaying commits onto another base |
| Remote | Another repository location |
| Clone | Copying a repository |
| Fork | Creating your own GitHub copy |
| Pull Request | Proposing changes for review |
| Conflict | Changes that require manual reconciliation |

## 3.4 Clone Cassandra

```bash
git clone https://github.com/apache/cassandra.git
```

Move into the repository:

```bash
cd cassandra
```

Check status:

```bash
git status
```

Inspect history:

```bash
git log --oneline -10
```

## 3.5 What Is a Commit?

A commit records a set of changes in Git history.

Think of it as a checkpoint.

```text
       COMMIT 01
           |
           ▼
       COMMIT 02
           |
           ▼
       COMMIT 03
           |
           ▼
       COMMIT 04
```

Each commit has an identifier.

You can inspect what changed between commits.

## 3.6 What Is a Branch?

A branch provides an independent development line.

Example:

```bash
git switch -c research/source-exploration
```

You can investigate and experiment without changing the main branch directly.

## 3.7 Why Branching Matters

```text
                  MAIN
                    |
             DEVELOPMENT BASE
                    |
                    ▼
             RESEARCH BRANCH
                    |
          ┌─────────┴─────────┐
          |                   |
          ▼                   ▼
      EXPERIMENT A        EXPERIMENT B
          |                   |
          ▼                   ▼
       ANALYSIS             ANALYSIS
          |                   |
          └─────────┬─────────┘
                    |
                    ▼
             REVIEW DECISION
```

## 3.8 Important Git Commands

Inspect changes:

```bash
git diff
```

Stage changes:

```bash
git add .
```

Create commit:

```bash
git commit -m "Document source architecture"
```

Inspect branches:

```bash
git branch
```

Fetch remote changes:

```bash
git fetch
```

Inspect commit history:

```bash
git log --graph --oneline --all
```

## 3.9 Git Blame

Git blame helps identify which commit last modified particular lines of a file.

Example:

```bash
git blame path/to/File.java
```

It is useful for understanding historical changes.

But remember: blame identifies the change author and commit. It does not automatically explain the original design reasoning.

For that, inspect the commit and related discussion.

## 3.10 Git Bisect

Git bisect helps identify which commit introduced a problem.

Conceptually:

```text
       WORKING VERSION
              |
              |
        UNKNOWN COMMIT
              |
              |
        BROKEN VERSION
```

Git repeatedly narrows the range between a known good and known bad commit.

Useful commands:

```bash
git bisect start
git bisect bad
git bisect good <known-good-commit>
```

Then test the selected commits as instructed by Git.

Finish:

```bash
git bisect reset
```

### 🧪 Practical Exercise 03 — Git Archaeology

Choose an interesting Cassandra source file.

Investigate:

1. When was it introduced?
2. Which commits changed it?
3. What changed?
4. Were tests modified?
5. Was the change associated with an issue?
6. What does the history tell you about the component?

Deliverable:

`research/03-git-history-investigation.md`

---

# 🧩 CHAPTER 04 — CASSANDRA SOURCE TREE ARCHITECTURE

## 4.1 What Is a Source Tree?

A source tree is the organised hierarchy of a project's source files.

Example:

```text
database-project/
│
├── src/
│   ├── main/
│   │   └── java/
│   │
│   └── test/
│
├── documentation/
│
├── scripts/
│
└── build configuration
```

This is an illustrative structure, not a literal copy of Cassandra's directory layout.

## 4.2 Understanding Cassandra's Main Responsibilities

For source exploration, organise the implementation into conceptual areas.

```text
              CASSANDRA
                  |
      ┌───────────┼────────────┐
      |           |            |
      ▼           ▼            ▼
   REQUEST      STORAGE      CLUSTER
  PROCESSING    ENGINE       SERVICES
      |           |            |
      ▼           ▼            ▼
    QUERY       SSTABLE       GOSSIP
    CQL         MEMTABLE      FAILURE
    CLIENT      COMPACTION    REPLICATION
```

This is an architectural learning map.

It does not imply that each area is implemented as one isolated module.

## 4.3 What Is a Package?

In Java, a package groups related classes.

Example:

```java
package com.example.database;
```

Packages help organise code and avoid naming conflicts.

## 4.4 What Is a Class?

A class defines data and behaviour.

```java
class DatabaseNode {

    String nodeName;

    void start() {
        System.out.println("Node started");
    }
}
```

## 4.5 What Is an Interface?

An interface defines a contract.

```java
interface StorageEngine {

    void write(String value);

    String read();
}
```

Different classes can implement this contract.

## 4.6 What Is an Entry Point?

An entry point is where execution begins for a particular program or execution path.

For a Java application, a traditional entry point may be a `main` method.

Large systems can have additional entry points for:

- Network requests.
- Background tasks.
- Scheduled operations.
- Administrative commands.

Do not confuse application startup entry points with request-processing entry points.

## 4.7 How to Explore Cassandra Source

Start with the selected release's source tree.

Then:

1. Identify the startup path.
2. Locate important architectural classes.
3. Search for methods.
4. Find references.
5. Inspect tests.
6. Read historical commits.
7. Build an architecture map.

## 4.8 Source Navigation Checklist

For every class you inspect, record:

| Question | What to discover |
|---|---|
| Purpose | Why does this class exist? |
| State | What data does it maintain? |
| Methods | What operations does it perform? |
| Dependencies | Which classes does it use? |
| Callers | Who invokes it? |
| Tests | How is its behaviour verified? |
| Failure | What happens when something goes wrong? |

### 🧪 Practical Exercise 04 — Cassandra Package Explorer

Choose five important classes from different Cassandra subsystems.

For each class, document:

- Package.
- Responsibility.
- Important methods.
- Dependencies.
- Tests.
- Related components.

Deliverable:

`research/04-source-tree-analysis.md`

---

# 🧩 CHAPTER 05 — JAVA FOUNDATIONS FOR CASSANDRA SOURCE ENGINEERING

Cassandra's implementation is primarily Java-based.

Therefore, Java is not optional for this module.

You don't need to memorise every Java feature.

You need enough understanding to read, reason about and investigate production-quality Java code.

## 5.1 What Is Java?

Java is a programming language.

A Java program is generally compiled into bytecode, which is executed by the Java Virtual Machine.

```text
          JAVA SOURCE
               |
               ▼
             JAVAC
               |
               ▼
          BYTECODE
               |
               ▼
              JVM
               |
               ▼
          EXECUTION
```

## 5.2 Classes and Objects

A class is a blueprint.

An object is an instance created from that blueprint.

Example:

```java
class Student {

    String name;

    void study() {
        System.out.println(name + " is studying");
    }
}
```

Create an object:

```java
Student student = new Student();

student.name = "Aman";

student.study();
```

## 5.3 Constructors

A constructor initialises an object.

```java
class Node {

    String id;

    Node(String id) {
        this.id = id;
    }
}
```

Usage:

```java
Node node = new Node("node-01");
```

## 5.4 Encapsulation

Encapsulation controls how an object's internal state is accessed.

```java
class Account {

    private double balance;

    public void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    public double getBalance() {
        return balance;
    }
}
```

The internal field is private.

External code interacts through methods.

## 5.5 Inheritance

Inheritance allows one class to extend another.

```java
class Node {

    void start() {
        System.out.println("Starting");
    }
}

class CassandraNode extends Node {

}
```

## 5.6 Polymorphism

Polymorphism allows different implementations to be used through a common type.

```java
interface Storage {

    void write(String value);
}

class MemoryStorage implements Storage {

    public void write(String value) {
        System.out.println("Memory write");
    }
}

class DiskStorage implements Storage {

    public void write(String value) {
        System.out.println("Disk write");
    }
}
```

Both classes implement the same interface.

## 5.7 Abstraction

Abstraction exposes important behaviour while hiding unnecessary implementation details.

Think of a car.

You use the steering wheel.

You don't need to understand every internal engine operation to turn the car.

Software abstractions work similarly.

## 5.8 Generics

Generics allow reusable code with type safety.

```java
List<String> names = new ArrayList<>();
```

This list stores strings.

Another example:

```java
List<Integer> numbers = new ArrayList<>();
```

## 5.9 Java Collections

Understand:

- List.
- Set.
- Map.
- Queue.
- Deque.
- Iterators.
- Concurrent collections.

Example:

```java
Map<String, Integer> scores = new HashMap<>();

scores.put("Aman", 95);

System.out.println(scores.get("Aman"));
```

## 5.10 Exception Handling

Exceptions represent abnormal conditions during program execution.

```java
try {

    int result = 10 / 0;

} catch (ArithmeticException exception) {

    System.out.println("Invalid calculation");

}
```

In large systems, exception handling must be understood in context.

Questions:

- Where is the exception thrown?
- Where is it caught?
- Is it propagated?
- Is it logged?
- Does it affect the request?
- Does it trigger retry or recovery?

## 5.11 Immutability

An immutable object cannot have its state changed after construction.

Immutability can make reasoning about shared data easier.

## 5.12 Why These Concepts Matter

While exploring Cassandra, you will encounter:

- Classes with many responsibilities.
- Interfaces defining contracts.
- Generic collections.
- Exceptions.
- Immutable objects.
- Concurrent data structures.
- Complex object relationships.

If these concepts are unfamiliar, source exploration becomes unnecessarily difficult.

### 🧪 Practical Exercise 05 — Java Foundation Laboratory

Build small examples for:

1. Classes and objects.
2. Constructors.
3. Encapsulation.
4. Inheritance.
5. Polymorphism.
6. Interfaces.
7. Generics.
8. Collections.
9. Exceptions.
10. Immutability.

Deliverable:

`labs/java-foundations/`

---

# 🧩 CHAPTER 06 — OBJECT-ORIENTED DESIGN AND SOFTWARE ARCHITECTURE

## 6.1 Why Does Software Need Architecture?

Imagine building a city without planning.

Roads overlap.

Buildings block important paths.

Water pipelines become confusing.

The city becomes difficult to maintain.

Large software systems face similar problems without architecture.

Software architecture describes how major components are organised and how they interact.

## 6.2 Separation of Responsibilities

A well-structured system assigns responsibilities to components.

For example:

```text
        APPLICATION
             |
             ▼
       REQUEST LAYER
             |
             ▼
       BUSINESS LOGIC
             |
             ▼
       STORAGE LAYER
```

This is a simplified layered design.

Cassandra has a more complex distributed architecture, but the principle of understanding component responsibilities remains useful.

## 6.3 Coupling

Coupling describes how strongly components depend on each other.

High coupling can make changes difficult.

## 6.4 Cohesion

Cohesion describes how closely related the responsibilities inside a component are.

A component with a focused purpose generally has stronger cohesion.

## 6.5 Dependency Direction

Understand which components depend on which abstractions.

Ask:

- Does the class depend on a concrete implementation?
- Does it depend on an interface?
- Can the implementation be replaced?
- Does a change affect many components?

## 6.6 Common Design Principles

Study:

- Single Responsibility Principle.
- Open/Closed Principle.
- Liskov Substitution Principle.
- Interface Segregation Principle.
- Dependency Inversion Principle.

These are commonly grouped as SOLID principles.

They are useful reasoning tools, not rules that every existing codebase follows perfectly.

## 6.7 Design Patterns

Understand:

- Factory.
- Builder.
- Strategy.
- Observer.
- Adapter.
- Singleton.
- Decorator.

Do not search for patterns only by name.

Understand the problem each pattern solves.

### 🧪 Practical Exercise 06 — Design Analysis

Choose one Cassandra component.

Investigate:

- Its responsibility.
- Dependencies.
- Interfaces.
- Related classes.
- Design choices.
- Potential maintainability concerns.

Deliverable:

`research/06-object-oriented-design-analysis.md`

---

# 🧩 CHAPTER 07 — JAVA CONCURRENCY AND THREAD ENGINEERING

## 7.1 What Is a Thread?

A thread is an execution path inside a process.

A program may have multiple threads executing different tasks.

Imagine a restaurant:

- One worker receives orders.
- One prepares food.
- One handles payments.
- One delivers orders.

Multiple activities can progress without one person doing everything.

Threads allow similar concurrency in software.

## 7.2 Process vs Thread

| Process | Thread |
|---|---|
| Running program instance | Execution path within a process |
| Has its own process resources | Shares many process resources |
| More isolated | Shares address space |
| Can contain multiple threads | Belongs to a process |

## 7.3 Concurrency

Concurrency means multiple tasks make progress during overlapping periods.

## 7.4 Parallelism

Parallelism means tasks execute simultaneously.

A multi-core processor may execute different threads in parallel.

## 7.5 Thread Creation

```java
Thread worker = new Thread(() -> {

    System.out.println("Worker running");

});

worker.start();
```

## 7.6 Executor Services

Instead of manually creating a thread for every task, applications can use executors.

```java
ExecutorService executor =
    Executors.newFixedThreadPool(4);

executor.submit(() -> {
    System.out.println("Task executed");
});

executor.shutdown();
```

## 7.7 Race Condition

Imagine two threads update the same variable.

Both read the same original value.

Both calculate an update.

One update may overwrite the other.

The result may be incorrect.

This is a race condition.

## 7.8 Synchronisation

Synchronisation controls access to shared state.

```java
synchronized void increment() {
    counter++;
}
```

## 7.9 Deadlock

A deadlock occurs when threads wait indefinitely for resources held by one another.

```text
        THREAD A
            |
            ▼
       HOLDS LOCK 1
            |
            ▼
       WAITS FOR LOCK 2
            |
            ▼
        THREAD B
            |
            ▼
       HOLDS LOCK 2
            |
            ▼
       WAITS FOR LOCK 1
            |
            ▼
          DEADLOCK
```

## 7.10 Thread Safety

A component is thread-safe when its behaviour remains correct under the supported concurrent access patterns.

## 7.11 Atomic Operations

Atomic operations appear indivisible to other threads according to their specified memory semantics.

Java provides atomic classes such as:

```java
AtomicInteger counter = new AtomicInteger(0);

counter.incrementAndGet();
```

## 7.12 Happens-Before Relationship

The Java Memory Model defines ordering and visibility relationships between operations.

A happens-before relationship helps establish when one thread's actions are guaranteed to be visible to another thread.

Study:

- Synchronisation.
- Volatile variables.
- Thread start and join.
- Locks.
- Concurrent utilities.

## 7.13 Why Cassandra Needs Concurrency

Cassandra handles many operations and background tasks.

Concurrency is involved in:

- Request processing.
- Replica communication.
- Storage operations.
- Maintenance.
- Background work.

The exact thread architecture must be investigated in the selected release.

### 🧪 Practical Exercise 07 — Concurrency Laboratory

Write Java programs demonstrating:

1. Race condition.
2. Synchronisation.
3. Deadlock.
4. Atomic variables.
5. Executor services.
6. Thread safety.

Deliverable:

`labs/07-concurrency/`

---

# 🧩 CHAPTER 08 — JVM ARCHITECTURE AND MEMORY FUNDAMENTALS

## 8.1 What Is JVM?

JVM stands for Java Virtual Machine.

It provides the runtime environment for executing Java bytecode.

```text
       JAVA PROGRAM
             |
             ▼
          BYTECODE
             |
             ▼
             JVM
             |
       ┌─────┼─────┐
       |     |     |
       ▼     ▼     ▼
      JIT   GC   RUNTIME
       |     |     |
       └─────┼─────┘
             |
             ▼
         EXECUTION
```

## 8.2 JVM Responsibilities

The JVM manages:

- Bytecode execution.
- Memory areas.
- Class loading.
- Garbage collection.
- Runtime services.
- JIT compilation.

## 8.3 What Is Heap Memory?

The Java heap stores objects and arrays.

Example:

```java
Student student = new Student();
```

The object is allocated in the heap under normal Java object allocation semantics.

## 8.4 What Is Stack Memory?

Each Java thread has its own JVM stack.

Stack frames hold method execution information, including local variables and intermediate results.

## 8.5 Heap vs Stack

| Heap | Stack |
|---|---|
| Stores objects and arrays | Stores method frames |
| Shared within JVM process | Each thread has its own stack |
| Managed by GC | Frames are pushed and popped |
| Can be large | Size depends on configuration |

## 8.6 Garbage Collection

Garbage collection reclaims memory occupied by objects that are no longer reachable.

Example:

```java
Student student = new Student();

student = null;
```

The object may become eligible for garbage collection if no other reachable reference exists.

It is not guaranteed to be collected immediately.

## 8.7 What Is JIT?

JIT stands for Just-In-Time compilation.

The JVM can compile frequently executed bytecode into native machine code to improve execution performance.

## 8.8 Native Memory

A Java process uses more memory than the Java heap alone.

Other memory may include:

- Metaspace.
- Thread stacks.
- Direct buffers.
- Native libraries.
- JVM internal structures.
- Memory-mapped regions.

```text
          JVM PROCESS MEMORY
                  |
       ┌──────────┼──────────┐
       |          |          |
       ▼          ▼          ▼
      HEAP      NON-HEAP   NATIVE
       |          |          |
       ▼          ▼          ▼
    OBJECTS    METASPACE   BUFFERS
                           STACKS
                           LIBRARIES
```

## 8.9 Why This Matters for Cassandra

A Cassandra process may experience memory pressure even when Java heap usage does not appear exceptionally high.

Therefore, source and runtime research must distinguish heap memory from total process memory.

## 8.10 JVM Research Tools

Explore:

- `jcmd`
- `jstack`
- `jmap`
- Java Flight Recorder.
- Java Mission Control.
- VisualVM.

Official references:

https://docs.oracle.com/en/java/

https://openjdk.org/

### 🧪 Practical Exercise 08 — JVM Memory Laboratory

Create a Java program that:

1. Allocates objects.
2. Retains references.
3. Releases references.
4. Creates multiple threads.
5. Produces observable memory activity.

Inspect the process using available JDK tools.

Deliverable:

`research/08-jvm-memory-fundamentals.md`

---

# 🧩 CHAPTER 09 — CASSANDRA STARTUP AND INITIALISATION

## 9.1 What Happens When Cassandra Starts?

You execute the Cassandra startup command.

But a running database needs many components.

Conceptually:

```text
          START CASSANDRA
                 |
                 ▼
            JVM STARTS
                 |
                 ▼
        CONFIGURATION LOADED
                 |
                 ▼
        SERVICES INITIALISED
                 |
                 ▼
        STORAGE INITIALISED
                 |
                 ▼
         NETWORKING READY
                 |
                 ▼
        CLUSTER PARTICIPATION
                 |
                 ▼
          REQUEST HANDLING
```

This is a simplified conceptual lifecycle, not a guaranteed exact startup call sequence.

## 9.2 Why Study Startup?

Startup issues may originate from:

- Invalid configuration.
- Missing directories.
- Incorrect permissions.
- Port conflicts.
- Storage problems.
- JVM configuration.
- Unsupported Java version.
- Network failures.

## 9.3 Startup Entry Point

A Java application may use a `main` method as its initial entry point.

However, a large system can have many additional execution entry points after startup.

Your task is to trace how startup transitions into a functioning database process.

## 9.4 Configuration Loading

Cassandra reads configuration that determines many runtime behaviours.

Examples include:

- Cluster name.
- Listen address.
- RPC address.
- Seed configuration.
- Storage locations.
- Authentication settings.
- Networking settings.

The exact configuration format and options must be checked against the selected Cassandra version.

## 9.5 Service Initialisation

Investigate how different services are constructed and started.

Look for:

- Object construction.
- Service registration.
- Dependency initialisation.
- Background task startup.
- Networking initialisation.

## 9.6 Startup Failure Investigation

Suppose Cassandra fails to start.

Investigate in order:

1. Process exit status.
2. Startup logs.
3. Configuration.
4. File permissions.
5. Java runtime.
6. Network availability.
7. Storage availability.
8. Relevant source path.

### 🧪 Practical Exercise 09 — Startup Flow Investigation

Select a Cassandra release.

Trace the startup implementation using source navigation.

Document:

- Entry point.
- Important classes.
- Configuration loading.
- Service initialisation.
- Network startup.
- Failure handling.

Deliverable:

`research/09-cassandra-startup-flow.md`

---

# 🧩 CHAPTER 10 — CASSANDRA CONFIGURATION AND RUNTIME ARCHITECTURE

## 10.1 What Is Configuration?

Configuration defines how software should operate in a particular environment.

Example:

A web application may need:

- Database URL.
- Port.
- Logging level.
- Authentication settings.

Similarly, Cassandra requires runtime configuration.

## 10.2 Configuration vs Implementation

Configuration controls available behaviour.

Implementation defines how that behaviour is executed.

```text
         CONFIGURATION
                |
                ▼
        RUNTIME COMPONENT
                |
                ▼
          IMPLEMENTATION
                |
                ▼
          ACTUAL BEHAVIOUR
```

## 10.3 Configuration Investigation

When examining an option, ask:

1. Where is it declared?
2. What is its default?
3. How is it parsed?
4. Is it validated?
5. Which component consumes it?
6. Does it affect startup?
7. Does it affect runtime behaviour?
8. What happens when it is invalid?

## 10.4 Example Research

Suppose you investigate a networking configuration property.

Your source investigation should identify:

- Property declaration.
- Default value.
- Parsing logic.
- Validation logic.
- Consumer classes.
- Runtime effect.

Do not assume that a configuration name tells the entire story.

## 10.5 Version Awareness

Cassandra configuration changes across releases.

A property may be:

- Added.
- Removed.
- Renamed.
- Deprecated.
- Given a different default.
- Assigned different semantics.

Always document the selected version.

### 🧪 Practical Exercise 10 — Configuration Tracing

Select three Cassandra configuration properties.

Trace each from declaration to runtime use.

Deliverable:

`research/10-configuration-tracing.md`

---

# 🧩 CHAPTER 11 — CASSANDRA CLIENT REQUEST EXECUTION PIPELINE

This is one of the most important chapters in the module.

## 11.1 What Is a Request?

A request is an operation sent by a client to a server.

Example:

```sql
SELECT *
FROM learning_platform.students
WHERE student_id = 101;
```

The application sends this query to Cassandra.

Cassandra processes it internally and returns a response.

But what happens between those two events?

That is what we are going to investigate.

## 11.2 Conceptual Request Pipeline

```text
              APPLICATION
                   |
                   ▼
               CQL QUERY
                   |
                   ▼
            CLIENT PROTOCOL
                   |
                   ▼
            REQUEST HANDLING
                   |
                   ▼
             QUERY PROCESSING
                   |
                   ▼
               COORDINATOR
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
       REPLICA   REPLICA  REPLICA
          |        |        |
          └────────┼────────┘
                   |
                   ▼
            RESPONSE PROCESSING
                   |
                   ▼
            APPLICATION RESULT
```

This is a simplified logical flow. Actual paths differ depending on query type, protocol, consistency requirements and Cassandra release.

## 11.3 Client Protocol

The client communicates with Cassandra through a supported native transport protocol.

Research:

- Connection handling.
- Protocol messages.
- Request decoding.
- Response encoding.
- Authentication.
- Connection lifecycle.

## 11.4 Request Handling

A request must be accepted and routed to the appropriate processing logic.

Investigate:

- Network event handling.
- Request decoding.
- Validation.
- Dispatch.
- Error handling.

## 11.5 Query Processing

Query processing involves operations such as:

- Parsing.
- Statement preparation.
- Validation.
- Execution.
- Result construction.

Do not assume all queries follow an identical internal path.

## 11.6 Request Completion

After the required work has completed, Cassandra constructs and returns the result.

Possible outcomes:

- Successful result.
- Write acknowledgement.
- Validation error.
- Timeout.
- Unavailable response.
- Other execution failure.

## 11.7 Why This Chapter Matters

Suppose a read request becomes slow.

Possible investigation areas include:

- Client connection.
- Query parsing.
- Coordinator work.
- Replica communication.
- Storage reads.
- Result processing.

Source tracing helps identify the actual path rather than guessing.

### 🧪 Practical Exercise 11 — Request Pipeline Trace

Trace one read request and one write request through the selected Cassandra release.

For each, document:

- Entry point.
- Important classes.
- Important methods.
- Coordinator involvement.
- Replica communication.
- Storage interaction.
- Response processing.

Deliverable:

`research/11-request-execution-pipeline.md`

---

# 🧩 CHAPTER 12 — QUERY PROCESSING AND CQL INTERNALS

## 12.1 What Is Query Processing?

Query processing converts a client query into operations that the database can execute.

Example:

```sql
SELECT name
FROM students
WHERE student_id = 101;
```

The database must understand:

- Which table?
- Which column?
- Which condition?
- Is the query valid?
- Can it be executed?
- What result should be returned?

## 12.2 Parsing

Parsing analyses the query's syntax.

A parser determines whether the query follows the supported grammar.

## 12.3 Validation

Validation checks whether the query is semantically acceptable.

Examples:

- Does the table exist?
- Are referenced columns valid?
- Are required restrictions present?
- Is the requested operation supported?

## 12.4 Prepared Statements

A prepared statement allows a query structure to be prepared and reused with different parameter values.

Example:

```sql
SELECT name
FROM students
WHERE student_id = ?;
```

The parameter is supplied separately.

Research how Cassandra represents, prepares and executes prepared statements in the selected release.

## 12.5 Query Execution

After parsing and validation, the query proceeds through its execution path.

Study:

- Statement representation.
- Query restrictions.
- Execution plans.
- Result construction.
- Error handling.

## 12.6 Why Query Internals Matter

Understanding query internals helps investigate:

- Invalid queries.
- Unexpected validation failures.
- Prepared statement behaviour.
- Query execution overhead.
- Query-specific performance issues.

### 🧪 Practical Exercise 12 — CQL Source Investigation

Choose one SELECT statement and one INSERT statement.

Trace the relevant query processing implementation.

Deliverable:

`research/12-cql-internals.md`

---

# 🧩 CHAPTER 13 — COORDINATOR AND REPLICA EXECUTION

## 13.1 What Is a Coordinator?

In Cassandra, the coordinator is the node handling a particular client request and coordinating the required replica interactions.

Important:

A coordinator is not a permanent cluster master.

Different nodes may coordinate different requests.

## 13.2 What Is a Replica?

A replica is a node that stores a copy of data according to the keyspace's replication configuration.

## 13.3 Conceptual Example

Suppose a partition has three replicas.

```text
             CLIENT
                |
                ▼
          COORDINATOR A
                |
       ┌────────┼────────┐
       |        |        |
       ▼        ▼        ▼
    REPLICA B REPLICA C REPLICA D
```

The coordinator communicates with the required replicas.

## 13.4 Write Execution

Conceptually:

1. Client sends write.
2. Coordinator identifies relevant replicas.
3. Requests are dispatched.
4. Replicas process writes.
5. Responses are collected.
6. Consistency requirements are evaluated.
7. Client receives the result.

Actual implementation includes additional mechanisms and varies by operation and release.

## 13.5 Read Execution

Conceptually:

1. Client sends read.
2. Coordinator identifies relevant replicas.
3. Read requests are dispatched.
4. Replica responses are processed.
5. Consistency requirements are evaluated.
6. Result is returned.

## 13.6 Source Research Questions

- How is the coordinator selected?
- How are replicas identified?
- How are requests dispatched?
- How are responses collected?
- How are timeouts handled?
- How are failures represented?
- How is consistency evaluated?

### 🧪 Practical Exercise 13 — Coordinator Investigation

Trace one coordinator operation through source code.

Deliverable:

`research/13-coordinator-replica-execution.md`

---

# 🧩 CHAPTER 14 — CASSANDRA NETWORKING AND MESSAGING

## 14.1 Why Networking Is Important

Cassandra is distributed.

Its nodes communicate with one another.

Applications also communicate with Cassandra nodes.

Without communication, a distributed cluster cannot perform its normal operations.

## 14.2 Two Major Communication Areas

### Client-to-Node Communication

```text
APPLICATION
     |
     ▼
CASSANDRA NODE
```

### Internode Communication

```text
CASSANDRA A
     |
     ▼
NETWORK
     |
     ▼
CASSANDRA B
```

## 14.3 What Is a Message?

A message carries information from one component to another.

For example:

- Read request.
- Write request.
- Response.
- Administrative operation.
- Internal coordination request.

## 14.4 Serialization

Serialization converts structured data into a representation that can be transmitted or stored.

## 14.5 Deserialization

Deserialization reconstructs structured data from the encoded representation.

```text
      ORIGINAL OBJECT
             |
             ▼
        SERIALIZATION
             |
             ▼
        BYTE SEQUENCE
             |
             ▼
          NETWORK
             |
             ▼
       DESERIALIZATION
             |
             ▼
       RECEIVER OBJECT
```

## 14.6 Connection Management

A network connection has a lifecycle.

Conceptually:

```text
        CONNECTION REQUEST
                |
                ▼
         CONNECTION CREATED
                |
                ▼
           DATA EXCHANGE
                |
                ▼
         CONNECTION CLOSED
```

Actual connection handling may involve pooling, multiplexing and other protocol-specific behaviour.

## 14.7 Timeouts

A timeout limits how long an operation waits for a response or completion.

A timeout does not necessarily prove that the remote operation never executed.

This distinction is important in distributed systems.

## 14.8 Backpressure

Backpressure helps control work when a downstream component cannot process incoming tasks at the rate they arrive.

Example:

```text
        INCOMING WORK
               |
               ▼
          TASK QUEUE
               |
               ▼
        WORKER CAPACITY
               |
               ▼
       QUEUE GROWTH RISK
```

## 14.9 Source Research

Investigate:

- Message definitions.
- Serialization.
- Deserialization.
- Dispatch.
- Routing.
- Response handling.
- Timeout handling.
- Failure handling.

### 🧪 Practical Exercise 14 — Messaging Architecture

Trace one internal message type.

Document:

1. Message definition.
2. Sender.
3. Serialization.
4. Receiver.
5. Processing.
6. Response or error handling.

Deliverable:

`research/14-cassandra-messaging.md`

---

# 🧩 CHAPTER 15 — GOSSIP AND CLUSTER MEMBERSHIP INTERNALS

## 15.1 What Is Cluster Membership?

A Cassandra cluster consists of multiple nodes.

The system needs information about participating nodes and their observed states.

## 15.2 What Is Gossip?

Gossip is a distributed communication mechanism through which nodes exchange cluster-state information.

Think of students sharing updates in a college.

One student tells another about a change.

That student may pass the information further.

Gossip uses a similar distributed-information-sharing idea.

## 15.3 Conceptual Gossip Flow

```text
             NODE A
                |
                ▼
         EXCHANGES STATE
                |
                ▼
             NODE B
                |
                ▼
         EXCHANGES STATE
                |
                ▼
             NODE C
```

This is a simplified conceptual representation.

## 15.4 What Is Node State?

Node state represents information associated with a node.

Examples of information may include:

- Membership.
- Availability observations.
- Status.
- Topology information.
- Other cluster metadata.

The exact state model should be investigated in the selected release.

## 15.5 Why Gossip Matters

It supports distributed cluster-state awareness.

It is important for understanding:

- Node joins.
- Node departures.
- Node failures.
- Topology information.
- Cluster-state propagation.

## 15.6 Source Investigation

Find:

- Gossip-related classes.
- State representations.
- State exchange logic.
- Version or generation handling.
- State updates.
- Related tests.

### 🧪 Practical Exercise 15 — Gossip Investigation

Prepare a technical diagram explaining how Cassandra nodes exchange cluster-state information.

Deliverable:

`research/15-gossip-internals.md`

---

# 🧩 CHAPTER 16 — FAILURE DETECTION ARCHITECTURE

## 16.1 Why Is Failure Detection Necessary?

Imagine three Cassandra nodes.

One node stops responding.

How do other nodes know whether it:

- Crashed?
- Lost network connectivity?
- Became overloaded?
- Is simply responding slowly?

A distributed system cannot always know the exact reason immediately.

It must make observations and form suspicions.

## 16.2 Heartbeats

Heartbeats are periodic signals or messages used to assess whether another component appears responsive.

## 16.3 Failure Detection

A failure detector estimates whether a node may be unavailable.

Cassandra uses the Phi Accrual Failure Detector model.

## 16.4 What Is Phi?

Phi represents a suspicion level derived from observed heartbeat timing.

A higher phi value indicates stronger suspicion that the node is unavailable.

It is not absolute proof of a crash.

## 16.5 Conceptual Example

```text
         NODE A
            |
            ▼
       HEARTBEAT
            |
            ▼
         NODE B
            |
            ▼
      OBSERVE TIMING
            |
            ▼
      CALCULATE PHI
            |
       ┌────┴────┐
       |         |
       ▼         ▼
   RESPONSIVE  SUSPECTED
```

## 16.6 Important Research Topics

- Heartbeat generation.
- Heartbeat observation.
- Timing statistics.
- Phi calculation.
- Failure suspicion.
- Node-state transitions.
- Recovery.
- Related gossip state.

## 16.7 Failure Detection vs Actual Failure

A suspected failure is not necessarily an actual hardware or process failure.

This distinction is essential.

A slow network may cause a node to be suspected even if it is still running.

### 🧪 Practical Exercise 16 — Failure Detector Research

Investigate the Phi Accrual Failure Detector implementation.

Document:

- Important classes.
- Important methods.
- Input observations.
- Suspicion calculation.
- State transitions.
- Limitations.

Deliverable:

`research/16-failure-detection.md`

---

# 🧩 CHAPTER 17 — DISTRIBUTED STORAGE ENGINE IMPLEMENTATION

You have already studied Cassandra's storage engine conceptually.

Now we investigate its implementation.

## 17.1 What Is a Storage Engine?

A storage engine is the part of a database responsible for storing, organising and retrieving data.

## 17.2 Cassandra's Storage Model

Cassandra uses an LSM-tree-oriented storage architecture.

Important components:

- Commit Log.
- Memtable.
- SSTable.
- Compaction.
- Index structures.
- Bloom filters.
- Storage metadata.

## 17.3 Conceptual Write Path

```text
             WRITE REQUEST
                    |
                    ▼
                COMMIT LOG
                    |
                    ▼
                 MEMTABLE
                    |
                    ▼
                  FLUSH
                    |
                    ▼
                 SSTABLE
                    |
                    ▼
                COMPACTION
```

## 17.4 Conceptual Read Path

```text
              READ REQUEST
                    |
                    ▼
             MEMTABLE CHECK
                    |
                    ▼
             SSTABLE LOOKUP
                    |
                    ▼
             INDEX STRUCTURES
                    |
                    ▼
              DATA ACCESS
                    |
                    ▼
             RESULT MERGING
```

These are simplified conceptual flows. Real execution may involve caches, multiple SSTables, indexes and additional coordination.

## 17.5 Why Source Investigation?

Understanding implementation helps answer:

- How is data represented?
- How are writes appended?
- How are memtables allocated?
- How are SSTables written?
- How are reads located?
- How are files merged?
- How are failures handled?

### 🧪 Practical Exercise 17 — Storage Architecture Map

Select one storage operation and trace its source-level execution.

Deliverable:

`research/17-storage-engine-map.md`

---

# 🧩 CHAPTER 18 — COMMIT LOG AND MEMTABLE INTERNALS

## 18.1 Commit Log

The Commit Log records writes durably as part of Cassandra's write path.

Its role is important for recovery.

## 18.2 Why Does Cassandra Need It?

Imagine:

A write reaches the database.

The data is currently held in memory.

Suddenly, the machine crashes.

If there were no durable record of that write, the in-memory state could be lost.

The Commit Log helps Cassandra recover writes that were not yet flushed to SSTables.

## 18.3 Memtable

A Memtable is an in-memory structure that holds recent writes.

When the appropriate flush conditions are met, its contents are written to SSTables.

## 18.4 Commit Log and Memtable Relationship

```text
            WRITE
              |
        ┌─────┴─────┐
        |           |
        ▼           ▼
    COMMIT LOG   MEMTABLE
        |           |
        ▼           ▼
      DURABLE     IN-MEMORY
       RECORD       DATA
                    |
                    ▼
                   FLUSH
                    |
                    ▼
                  SSTABLE
```

## 18.5 Source Research Questions

Commit Log:

- How are records appended?
- How are segments managed?
- How is data synchronised?
- How does replay work?
- How are segments discarded?

Memtable:

- How is data organised?
- How are updates represented?
- How is memory managed?
- How are flushes triggered?
- How is the flush process coordinated?

## 18.6 Important Distinction

Commit Log and Memtable perform different roles.

The Commit Log provides a durable record.

The Memtable provides an in-memory structure for recent data.

Do not treat them as interchangeable storage components.

### 🧪 Practical Exercise 18 — Write Path Research

Trace the Commit Log and Memtable interaction in the selected Cassandra release.

Deliverable:

`research/18-commitlog-memtable.md`

---

# 🧩 CHAPTER 19 — SSTABLE IMPLEMENTATION AND FILE ARCHITECTURE

## 19.1 What Is an SSTable?

SSTable stands for Sorted Strings Table.

It is an immutable on-disk data structure used by Cassandra.

Immutable means that existing SSTable contents are not modified in place like an ordinary mutable data structure.

New data is written through new storage structures.

## 19.2 Why SSTables?

SSTables support efficient storage and retrieval of sorted data.

They are central to Cassandra's storage architecture.

## 19.3 SSTable Components

Depending on the Cassandra version and format, an SSTable may include components associated with:

- Data.
- Primary index.
- Statistics.
- Bloom filter.
- Compression metadata.
- Other metadata.

Exact component names and organisation depend on the SSTable format and release.

## 19.4 Conceptual SSTable Layout

```text
            SSTABLE
               |
      ┌────────┼─────────┐
      |        |         |
      ▼        ▼         ▼
     DATA    INDEX     METADATA
      |        |         |
      ▼        ▼         ▼
   ROW DATA  LOOKUP   STATISTICS
```

This is a conceptual grouping, not a complete literal file specification.

## 19.5 Bloom Filters

A Bloom filter is a probabilistic data structure.

It can help determine whether an element is definitely absent or possibly present.

Important:

A Bloom filter may produce false positives.

It should not produce false negatives when correctly implemented under its intended assumptions.

## 19.6 Compression

Compression reduces stored data size but introduces CPU work.

## 19.7 Index Structures

Indexes help locate relevant data without scanning all stored content.

## 19.8 Source Research Questions

- How are SSTables created?
- How are components named?
- How is metadata stored?
- How are readers constructed?
- How are indexes accessed?
- How are compressed chunks read?
- How are SSTable files validated?

### 🧪 Practical Exercise 19 — SSTable Architecture Research

Inspect the SSTable implementation in your selected Cassandra release.

Document:

- Important classes.
- File components.
- Metadata.
- Reader construction.
- Index access.
- Tests.

Deliverable:

`research/19-sstable-architecture.md`

---

# 🧩 CHAPTER 20 — COMPACTION SOURCE ARCHITECTURE

## 20.1 What Is Compaction?

Compaction is the process of merging SSTables according to a selected compaction strategy.

## 20.2 Why Is It Needed?

Suppose data exists in multiple SSTables.

```text
       SSTABLE A
       SSTABLE B
       SSTABLE C
       SSTABLE D
            |
            ▼
         COMPACTION
            |
            ▼
       NEW SSTABLES
```

Compaction helps manage storage organisation and reconcile versions of data according to Cassandra's storage semantics.

## 20.3 Important Compaction Concepts

Study:

- Compaction strategy.
- Input selection.
- Task creation.
- Data merging.
- Output generation.
- Tombstone handling.
- Resource management.
- File lifecycle.

## 20.4 Compaction Strategies

Earlier levels covered:

- STCS.
- LCS.
- TWCS.
- UCS.

Now investigate their implementation.

Do not assume all strategies use identical selection and execution logic.

## 20.5 Why Compaction Can Be Expensive

Compaction may consume:

- CPU.
- Disk bandwidth.
- Storage capacity.
- Memory.
- Network resources in some related operational scenarios.

## 20.6 Source Investigation

Identify:

1. Compaction strategy definitions.
2. Task-selection logic.
3. Compaction execution.
4. Reader and writer components.
5. Error handling.
6. Completion handling.

### 🧪 Practical Exercise 20 — Compaction Research

Select one compaction strategy.

Trace its implementation and create a source-level execution diagram.

Deliverable:

`research/20-compaction-internals.md`

---

# 🧩 CHAPTER 21 — READ PATH AND WRITE PATH IMPLEMENTATION

## 21.1 Why Study Both Paths?

A database has to store and retrieve information.

Writes put information into the system.

Reads retrieve information.

Both paths involve multiple internal components.

## 21.2 Write Path

Simplified conceptual flow:

```text
          CLIENT WRITE
                |
                ▼
            COORDINATOR
                |
                ▼
             REPLICA
                |
                ▼
           COMMIT LOG
                |
                ▼
             MEMTABLE
                |
                ▼
              FLUSH
                |
                ▼
             SSTABLE
```

## 21.3 Read Path

Simplified conceptual flow:

```text
           CLIENT READ
                |
                ▼
            COORDINATOR
                |
                ▼
             REPLICAS
                |
                ▼
          STORAGE LOOKUP
                |
                ▼
          MEMTABLE/SSTABLE
                |
                ▼
          RESULT RECONCILIATION
                |
                ▼
             RESPONSE
```

## 21.4 Researching the Write Path

Investigate:

- Request dispatch.
- Replica execution.
- Commit Log.
- Memtable.
- Acknowledgement.
- Flush.
- Error handling.

## 21.5 Researching the Read Path

Investigate:

- Replica selection.
- Read command construction.
- Storage lookup.
- SSTable access.
- Data reconciliation.
- Response processing.

## 21.6 Important Research Question

Why does a read request not necessarily access only one SSTable?

Because data can exist across multiple storage structures and may need reconciliation.

The exact read path depends on the data, caches, indexes, replica behaviour and implementation.

### 🧪 Practical Exercise 21 — Read and Write Comparison

Create two execution diagrams based on source-code evidence.

Deliverable:

`research/21-read-write-path.md`

---

# 🧩 CHAPTER 22 — REPLICATION AND CONSISTENCY IMPLEMENTATION

## 22.1 What Is Replication?

Replication means storing copies of data on multiple nodes.

## 22.2 Why Replication?

It supports:

- Fault tolerance.
- Availability.
- Distributed access.
- Data redundancy.

## 22.3 What Is Replication Factor?

Replication Factor defines how many replicas should store each partition within the applicable replication scope.

## 22.4 What Is Consistency Level?

A consistency level determines the acknowledgement requirements for a particular operation.

Examples:

- ONE.
- TWO.
- THREE.
- QUORUM.
- ALL.
- LOCAL_QUORUM.
- EACH_QUORUM.

Exact availability and acknowledgement behaviour depends on the operation and replication topology.

## 22.5 Source Investigation

Study:

- Replica placement.
- Replica selection.
- Consistency-level definitions.
- Required response tracking.
- Read reconciliation.
- Write acknowledgement.
- Timeout handling.

## 22.6 Why This Matters

Suppose a write uses QUORUM.

You should understand not only the formula, but also how the implementation tracks replica responses and decides whether the operation has satisfied its acknowledgement requirement.

### 🧪 Practical Exercise 22 — Consistency Implementation

Trace one read consistency level and one write consistency level through source code.

Deliverable:

`research/22-replication-consistency-implementation.md`

---

# 🧩 CHAPTER 23 — MEMORY MANAGEMENT AND JVM INTERACTION

## 23.1 Why Memory Management Matters

Cassandra is a long-running database process.

Its performance depends on correct memory management.

## 23.2 Java Heap

The heap stores Java objects.

## 23.3 Off-Heap Memory

Some memory used by a process may be allocated outside the ordinary Java heap.

## 23.4 Direct Buffers

Java provides direct buffers that may use memory outside the ordinary heap.

They are useful in some I/O scenarios.

## 23.5 Memory-Mapped Files

Memory-mapped files allow file contents to be accessed through memory-mapping mechanisms.

They can be useful for large data access patterns.

## 23.6 Memory Pressure

Memory pressure can arise from:

- High allocation rates.
- Large object populations.
- Native memory usage.
- Direct buffers.
- Thread stacks.
- Other process allocations.

## 23.7 Source Research Questions

- Which components allocate memory?
- Which data structures are long-lived?
- Which buffers are used?
- How are resources released?
- How are memory limits enforced?
- Which runtime mechanisms affect allocation?

### 🧪 Practical Exercise 23 — Memory Architecture Research

Choose one memory-related Cassandra subsystem.

Document its allocation model and lifecycle.

Deliverable:

`research/23-memory-architecture.md`

---

# 🧩 CHAPTER 24 — CACHING, INDEXING AND INTERNAL DATA STRUCTURES

## 24.1 What Is a Cache?

A cache stores information so that future access may be faster.

Example:

Suppose you repeatedly search for the same information.

Instead of recalculating or retrieving it every time, a system may reuse cached data.

## 24.2 Cache Types in Database Systems

Examples include:

- Key cache.
- Row cache.
- Other internal caches.

The available caches and their implementation vary by Cassandra release and configuration.

## 24.3 Cache Trade-Offs

Caches may improve performance.

But they also consume memory.

```text
          CACHE
            |
      ┌─────┴─────┐
      |           |
      ▼           ▼
   FASTER       MEMORY
   ACCESS       COST
```

## 24.4 Indexing

An index helps locate data more efficiently.

Investigate:

- Primary index structures.
- Secondary indexes.
- Storage Attached Indexing where supported by the selected release.
- Index metadata.
- Index read paths.

## 24.5 Internal Data Structures

Study:

- Arrays.
- Lists.
- Maps.
- Sets.
- Queues.
- Trees.
- Hash structures.
- Concurrent structures.

## 24.6 Why Data Structures Matter

Choosing the wrong data structure can increase:

- Memory consumption.
- CPU cost.
- Lookup time.
- Synchronisation overhead.

### 🧪 Practical Exercise 24 — Data Structure Investigation

Select one internal Cassandra data structure.

Explain:

- Why it is used.
- What it stores.
- How it is accessed.
- Its complexity characteristics.
- Its concurrency requirements.

Deliverable:

`research/24-internal-data-structures.md`

---

# 🧩 CHAPTER 25 — CASSANDRA TESTING ARCHITECTURE

## 25.1 Why Do We Need Tests?

Imagine modifying a database component.

The code compiles.

But does it work correctly?

You need tests to verify expected behaviour.

## 25.2 What Is a Unit Test?

A unit test checks a relatively small unit of functionality.

## 25.3 What Is an Integration Test?

An integration test checks whether multiple components work correctly together.

## 25.4 What Is a Regression Test?

A regression test checks whether a previously corrected problem has returned.

## 25.5 What Is a Performance Test?

A performance test measures system behaviour under a defined workload.

## 25.6 Test Architecture

```text
               TESTING
                  |
        ┌─────────┼─────────┐
        |         |         |
        ▼         ▼         ▼
      UNIT    INTEGRATION PERFORMANCE
        |         |         |
        ▼         ▼         ▼
      SMALL    MULTIPLE   METRICS
      LOGIC    COMPONENTS RESULTS
```

## 25.7 Reading Cassandra Tests

When inspecting a test:

1. Identify the component being tested.
2. Understand test setup.
3. Understand input data.
4. Identify expected behaviour.
5. Inspect assertions.
6. Understand cleanup.
7. Check which bug or behaviour it protects.

## 25.8 Why Tests Are Source Documentation

Tests often reveal intended behaviour more clearly than comments.

They show concrete examples of how a component is expected to behave.

But a test only verifies the cases it actually covers.

### 🧪 Practical Exercise 25 — Test Architecture Investigation

Choose one Cassandra subsystem.

Locate:

- Unit tests.
- Integration tests.
- Regression tests.
- Relevant test utilities.

Document the relationship between implementation and tests.

Deliverable:

`research/25-test-architecture.md`

---

# 🧩 CHAPTER 26 — SOURCE-CODE NAVIGATION AND CALL-GRAPH ANALYSIS

## 26.1 What Is Source Navigation?

Source navigation means moving through a codebase to understand how classes and methods relate.

## 26.2 Go to Definition

Takes you to the declaration of a class, method or symbol.

## 26.3 Find References

Shows where a class or method is used.

## 26.4 Call Hierarchy

Shows method-call relationships.

## 26.5 What Is a Call Graph?

A call graph represents relationships between methods.

Example:

```text
            METHOD A
                |
                ▼
            METHOD B
                |
        ┌───────┴───────┐
        |               |
        ▼               ▼
     METHOD C        METHOD D
```

This diagram is simplified.

Real call graphs can include polymorphism, callbacks, reflection, asynchronous execution and dynamically selected implementations.

## 26.6 Static vs Dynamic Analysis

### Static Analysis

Examines code without executing the program.

Examples:

- Reading source.
- Searching references.
- Analysing dependencies.
- Building approximate call graphs.

### Dynamic Analysis

Examines program behaviour during execution.

Examples:

- Debugging.
- Profiling.
- Logging.
- Runtime tracing.

## 26.7 Why Both Matter

Static analysis shows what may happen.

Dynamic analysis helps reveal what actually happens under a particular execution.

### 🧪 Practical Exercise 26 — Call-Graph Investigation

Select an important method in Cassandra.

Build a simplified call graph using IDE navigation and source references.

Document:

- Caller methods.
- Called methods.
- Dependencies.
- Important branches.
- Runtime uncertainty.

Deliverable:

`research/26-call-graph-analysis.md`

---

# 🧩 CHAPTER 27 — GIT HISTORY AND ARCHITECTURAL EVOLUTION

## 27.1 What Is Architectural Evolution?

Software architecture changes over time.

New features are added.

Old implementations are replaced.

Bugs are fixed.

Performance is improved.

This process is architectural evolution.

## 27.2 Why Study History?

Imagine finding an unusual implementation in a source file.

You may wonder:

"Why did developers write it this way?"

Git history may help explain the decision.

## 27.3 Important Investigation Tools

- `git log`
- `git show`
- `git blame`
- `git diff`
- `git bisect`

## 27.4 Understanding a Commit

A commit may contain:

- Modified files.
- Added methods.
- Removed code.
- Test changes.
- Documentation updates.

## 27.5 Historical Research Workflow

```text
       SELECT COMPONENT
              |
              ▼
        INSPECT HISTORY
              |
              ▼
        FIND KEY COMMITS
              |
              ▼
       READ SOURCE DIFF
              |
              ▼
       INSPECT DISCUSSION
              |
              ▼
       UNDERSTAND REASONING
              |
              ▼
        DOCUMENT EVOLUTION
```

## 27.6 Important Warning

A commit message may not contain the complete reasoning.

Inspect related discussions, issues and pull requests where available.

### 🧪 Practical Exercise 27 — Architectural Evolution Report

Select one Cassandra component.

Identify three important historical changes.

Explain:

- What changed?
- Why did it change?
- What was the previous implementation?
- What was the new implementation?
- Which tests changed?
- What architectural lesson can be learned?

Deliverable:

`research/27-architectural-evolution.md`

---

# 🧩 CHAPTER 28 — SOURCE-LEVEL TECHNICAL RESEARCH METHODOLOGY

Now we move from reading code to conducting research.

## 28.1 What Is Technical Research?

Technical research is a systematic investigation into a technical question or problem.

It aims to produce reliable knowledge, evidence or validated improvements.

## 28.2 Research Is Not Random Exploration

Suppose you ask:

"How does Cassandra handle a write?"

You start reading random Java files.

After two hours, you have opened 40 files.

But you cannot explain the complete flow.

That is exploration without a clear research method.

Instead:

1. Define the question.
2. Identify the relevant subsystem.
3. Find the execution entry point.
4. Follow the important methods.
5. Inspect dependencies.
6. Read tests.
7. Collect source evidence.
8. Document findings.

## 28.3 Research Question

A research question defines what you want to investigate.

Example:

"How does Cassandra coordinate replica responses for a write operation using a selected consistency level?"

## 28.4 Hypothesis

A hypothesis is a testable prediction.

Example:

"The request's completion behaviour depends on whether the required replica responses have been received."

This is a conceptual prediction that must be checked against the implementation.

## 28.5 Evidence

Evidence may include:

- Source files.
- Method definitions.
- Call relationships.
- Tests.
- Git commits.
- Runtime observations.
- Official documentation.

## 28.6 Research Workflow

```text
            QUESTION
               |
               ▼
          DEFINE SCOPE
               |
               ▼
          FIND SOURCE
               |
               ▼
        TRACE EXECUTION
               |
               ▼
        READ TESTS
               |
               ▼
       COLLECT EVIDENCE
               |
               ▼
        FORM FINDINGS
               |
               ▼
        WRITE REPORT
```

## 28.7 Technical Research Notes

For every investigation, maintain:

```text
Research Title:

Cassandra Version:

Research Question:

Subsystem:

Important Source Files:

Important Classes:

Important Methods:

Execution Flow:

Related Tests:

Observed Behaviour:

Evidence:

Limitations:

Open Questions:

Conclusion:
```

## 28.8 Source Evidence

When documenting a claim, provide a source reference.

Example:

```text
Claim:
This class handles a specific storage responsibility.

Evidence:
Repository: apache/cassandra
Branch: selected-release-branch
File: path/to/Example.java
Method: exampleMethod()
```

Do not invent source locations or method names.

Verify every reference in the actual repository.

### 🧪 Practical Exercise 28 — Research Methodology

Choose one subsystem and prepare a structured source investigation using the above format.

Deliverable:

`research/28-source-research-methodology.md`

---

# 🧩 CHAPTER 29 — INDEPENDENT ARCHITECTURE INVESTIGATION

This chapter combines all the skills developed so far.

## 29.1 Choose One Subsystem

Select one:

### Option A — Request Processing

Investigate:

- Client request entry.
- Query processing.
- Coordinator.
- Response handling.

### Option B — Storage Engine

Investigate:

- Commit Log.
- Memtable.
- SSTable.
- Compaction.

### Option C — Cluster Communication

Investigate:

- Gossip.
- Messaging.
- Failure detection.
- Cluster state.

### Option D — Replication

Investigate:

- Replica placement.
- Replica communication.
- Consistency.
- Acknowledgement.

### Option E — JVM and Runtime

Investigate:

- Memory.
- Threading.
- Garbage collection.
- Runtime behaviour.

## 29.2 Research Structure

```text
            SUBSYSTEM
                |
                ▼
           ITS PURPOSE
                |
                ▼
         SOURCE COMPONENTS
                |
                ▼
         EXECUTION PATH
                |
                ▼
          DATA FLOW
                |
                ▼
         DEPENDENCIES
                |
                ▼
        FAILURE HANDLING
                |
                ▼
       PERFORMANCE FACTORS
                |
                ▼
          TEST COVERAGE
                |
                ▼
          FINAL FINDINGS
```

## 29.3 Questions You Must Answer

1. What is the subsystem responsible for?
2. Which classes implement it?
3. Which methods are important?
4. What calls those methods?
5. What dependencies exist?
6. What data structures are used?
7. How does execution proceed?
8. What happens during failure?
9. What affects performance?
10. How is the behaviour tested?
11. What changed across relevant releases?
12. Which questions remain unanswered?

## 29.4 Research Quality Requirements

A strong investigation must:

- Identify the exact Cassandra version.
- Use actual source evidence.
- Separate facts from assumptions.
- Include diagrams.
- Explain execution.
- Include relevant tests.
- Document limitations.
- Avoid unsupported claims.

### 🧪 Practical Exercise 29 — Independent Architecture Report

Complete a detailed report for one selected subsystem.

Deliverable:

`research/29-independent-architecture-investigation.md`

---

# 🏆 CHAPTER 30 — MODULE 01 CAPSTONE

# PROJECT: CASSANDRA SOURCE ARCHITECTURE EXPLORER

Now it is time to use everything.

You will create a technical repository that explains an important Cassandra subsystem using source-code evidence.

## 30.1 Project Mission

Build a source architecture explorer that helps another developer understand:

- What a subsystem does.
- Which classes implement it.
- How methods interact.
- How data moves.
- How execution progresses.
- How failures are handled.
- Which tests validate behaviour.

This project is a research and documentation platform. It does not need to modify Cassandra itself.

## 30.2 Select a Research Track

Choose one major subsystem.

| Track | Research Area |
|---|---|
| A | Request Processing |
| B | Storage Engine |
| C | Networking and Messaging |
| D | Replication and Consistency |
| E | Gossip and Failure Detection |
| F | JVM and Runtime Architecture |

## 30.3 Suggested Repository Structure

```text
cassandra-source-architecture-explorer/
│
├── README.md
│
├── research/
│   │
│   ├── problem-statement.md
│   ├── research-question.md
│   ├── findings.md
│   └── limitations.md
│
├── architecture/
│   │
│   ├── overview.md
│   ├── component-map.md
│   ├── execution-flow.md
│   ├── data-flow.md
│   └── dependencies.md
│
├── source-analysis/
│   │
│   ├── classes.md
│   ├── methods.md
│   ├── interfaces.md
│   ├── call-graph.md
│   └── source-references.md
│
├── tests/
│   │
│   ├── test-map.md
│   └── coverage-analysis.md
│
├── diagrams/
│   │
│   ├── architecture.svg
│   ├── execution-flow.svg
│   └── dependency-map.svg
│
├── experiments/
│
└── documentation/
    │
    ├── glossary.md
    └── technical-report.md
```

## 30.4 Required Deliverables

### 1. Repository Overview

Explain the selected subsystem and its location.

### 2. Architecture Diagram

Show major components and their relationships.

### 3. Source Code Map

List important source files and classes.

### 4. Call Graph

Show important method relationships.

### 5. Execution Flow

Explain how an operation moves through the subsystem.

### 6. Data Flow

Explain how information is passed between components.

### 7. Failure Analysis

Explain important failure conditions and handling mechanisms.

### 8. Test Analysis

Identify relevant tests.

### 9. Version Analysis

Clearly state which Cassandra release was investigated.

### 10. Final Technical Report

Present your conclusions and limitations.

## 30.5 Acceptance Criteria

- [ ] Repository cloned.
- [ ] Cassandra version identified.
- [ ] Selected subsystem defined.
- [ ] Research question written.
- [ ] Important classes identified.
- [ ] Important methods identified.
- [ ] Source references verified.
- [ ] Dependencies mapped.
- [ ] Execution flow documented.
- [ ] Architecture diagram created.
- [ ] Call graph created.
- [ ] Related tests identified.
- [ ] Failure behaviour investigated.
- [ ] Limitations documented.
- [ ] Final report completed.

## 30.6 Evaluation Rubric

| Evaluation Area | Weight |
|---|---:|
| Source-code understanding | 20% |
| Architecture accuracy | 20% |
| Execution-flow explanation | 15% |
| Source evidence | 15% |
| Testing analysis | 10% |
| Diagram quality | 10% |
| Documentation quality | 10% |
| **Total** | **100%** |

A good capstone is not the one with the most diagrams.

It is the one whose diagrams and explanations accurately represent the implementation.

---

# 🧠 31 — ADVANCED INTERVIEW QUESTIONS

## Section A — Open Source and Repository Engineering

**Q1. What is source engineering?**

Source engineering is the process of understanding, investigating and improving software through its implementation.

**Q2. What is a repository?**

A repository stores project files and usually maintains version history.

**Q3. What is Git?**

Git is a distributed version-control system.

**Q4. What is a commit?**

A commit records a set of changes in repository history.

**Q5. What is a branch?**

A branch is an independent line of development.

**Q6. What is Git blame?**

It identifies the commit and author associated with the latest change to particular lines.

**Q7. What is Git bisect?**

It helps identify the commit that introduced a regression by narrowing down a known good-to-bad commit range.

**Q8. Why should large repositories be explored systematically?**

Because random browsing makes it difficult to understand responsibilities, dependencies and execution paths.

## Section B — Java and Architecture

**Q9. What is a class?**

A class defines the structure and behaviour of objects.

**Q10. What is an interface?**

An interface defines a contract that implementing classes provide.

**Q11. What is polymorphism?**

Polymorphism allows different implementations to be used through a common type.

**Q12. What is encapsulation?**

Encapsulation controls access to an object's internal state.

**Q13. What are generics?**

Generics provide reusable type-safe programming structures.

**Q14. What is a dependency?**

A dependency is another component required by a component to perform its work.

**Q15. What is coupling?**

Coupling describes the degree of dependency between components.

## Section C — JVM and Concurrency

**Q16. What is JVM?**

The Java Virtual Machine executes Java bytecode.

**Q17. What is heap memory?**

Memory used for Java objects and arrays.

**Q18. What is stack memory?**

Memory used for thread execution frames and associated method information.

**Q19. What is garbage collection?**

Automatic reclamation of memory occupied by unreachable objects.

**Q20. What is a race condition?**

A condition where behaviour depends on the timing or ordering of concurrent operations.

**Q21. What is deadlock?**

A situation where threads wait indefinitely for resources held by one another.

**Q22. What is thread safety?**

The property of remaining correct under supported concurrent access patterns.

**Q23. What is a thread pool?**

A managed group of reusable worker threads.

## Section D — Cassandra Internals

**Q24. Is Cassandra masterless?**

Cassandra uses a peer-to-peer architecture without a permanent master coordinator.

**Q25. What is a coordinator?**

The node that handles a particular client request and coordinates the necessary replica interactions.

**Q26. What is gossip?**

A distributed mechanism used by nodes to exchange cluster-state information.

**Q27. What is the Phi Accrual Failure Detector?**

A failure detector that calculates a suspicion level based on observed heartbeat timing.

**Q28. What is a Memtable?**

An in-memory structure holding recent writes before flush.

**Q29. What is a Commit Log?**

A durable write record used in Cassandra's write and recovery mechanisms.

**Q30. What is an SSTable?**

An immutable on-disk storage structure.

**Q31. What is compaction?**

A process that merges SSTables according to the selected compaction strategy.

**Q32. What is a Bloom filter?**

A probabilistic structure that can identify definite absence or possible presence of an element.

## Section E — Research

**Q33. What is source-code tracing?**

Following execution through source methods and components.

**Q34. What is a call graph?**

A representation of method-call relationships.

**Q35. What is static analysis?**

Examining code without executing it.

**Q36. What is dynamic analysis?**

Investigating behaviour while a program executes.

**Q37. Why are tests important in source research?**

They provide evidence of intended behaviour for the cases they cover.

**Q38. Why is version identification important?**

Because source implementation and behaviour can change between Cassandra releases.

**Q39. What is a research question?**

A clearly defined question that an investigation aims to answer.

**Q40. Why must source references be included?**

They allow other engineers to verify technical claims.

---

# 💻 32 — PROGRAMMING AND ENGINEERING CHALLENGES

## Challenge 01 — Java Repository Scanner

Create a program that scans a directory and counts:

- Java files.
- Total lines.
- Packages.
- Classes.
- Interfaces.

## Challenge 02 — Class Inventory Generator

Build a tool that generates a Markdown inventory of Java classes.

## Challenge 03 — Method Finder

Create a small source-analysis utility that identifies method declarations in a controlled Java project.

For production-quality analysis, consider using a Java parser instead of relying only on regular expressions.

## Challenge 04 — Dependency Mapper

Create a visual map of dependencies in a small Java project.

## Challenge 05 — Call-Graph Explorer

Build a simplified method-call graph.

## Challenge 06 — Git History Reporter

Build a tool that collects commit history for selected files.

## Challenge 07 — Source Architecture Documentation Generator

Generate Markdown documentation from source-analysis metadata.

## Challenge 08 — Thread Dump Parser

Parse a JVM thread dump and summarise thread states.

## Challenge 09 — Java Memory Experiment

Create a program that demonstrates object allocation and reference retention.

## Challenge 10 — Cassandra Architecture Explorer

Create a technical interface that displays:

- Subsystem.
- Classes.
- Methods.
- Dependencies.
- Execution flow.
- Related tests.

---

# 📝 33 — MODULE 01 KNOWLEDGE ASSESSMENT

## MCQ 01

What is source code?

A. A database backup.

B. Human-readable program instructions.

C. A network packet.

D. A storage partition.

**Correct Answer: B**

## MCQ 02

What is Git?

A. A database engine.

B. A distributed version-control system.

C. A programming language.

D. A JVM tool.

**Correct Answer: B**

## MCQ 03

What does a commit represent?

A. Recorded repository changes.

B. A database query.

C. A network timeout.

D. A Java thread.

**Correct Answer: A**

## MCQ 04

What does an interface define?

A. A contract.

B. A database file.

C. A memory address.

D. A network connection.

**Correct Answer: A**

## MCQ 05

Which Java concept supports reusable type-safe code?

A. Generics.

B. Gossip.

C. Compaction.

D. Replication.

**Correct Answer: A**

## MCQ 06

What is a race condition?

A. Incorrect behaviour dependent on concurrent execution timing.

B. A database backup.

C. A Git branch.

D. A source directory.

**Correct Answer: A**

## MCQ 07

What is the Java heap primarily used for?

A. Storing Java objects and arrays.

B. Storing Git commits.

C. Storing network routes.

D. Storing source documentation.

**Correct Answer: A**

## MCQ 08

What is a coordinator in Cassandra?

A. A permanent master node.

B. A node coordinating a particular client request.

C. A Java compiler.

D. A storage file.

**Correct Answer: B**

## MCQ 09

What is Gossip used for?

A. Exchanging cluster-state information.

B. Compressing SSTables.

C. Compiling Java.

D. Managing Git branches.

**Correct Answer: A**

## MCQ 10

What does a Bloom filter help determine?

A. Definite absence or possible presence.

B. Exact node location.

C. JVM heap size.

D. Git commit order.

**Correct Answer: A**

## MCQ 11

What is an SSTable?

A. Mutable in-memory table.

B. Immutable on-disk storage structure.

C. Java interface.

D. Network protocol.

**Correct Answer: B**

## MCQ 12

What is a call graph?

A. A method-call relationship representation.

B. A storage snapshot.

C. A cluster configuration.

D. A network diagram only.

**Correct Answer: A**

## MCQ 13

What is static analysis?

A. Inspecting code without executing it.

B. Running only performance benchmarks.

C. Deleting source code.

D. Restarting a database.

**Correct Answer: A**

## MCQ 14

Why should Cassandra source versions be documented?

A. Implementation changes across releases.

B. Java has no versions.

C. Git requires it for every command.

D. It increases database replication.

**Correct Answer: A**

## MCQ 15

What is the main objective of the Source Architecture Explorer capstone?

A. Build another database from scratch.

B. Explain a Cassandra subsystem using source-code evidence.

C. Replace Cassandra documentation.

D. Automatically change production configuration.

**Correct Answer: B**

---

# 📚 34 — OFFICIAL DOCUMENTATION AND RESEARCH RESOURCES

Always prefer documentation that matches the exact release you are studying.

## Apache Cassandra

- Source repository: https://github.com/apache/cassandra
- Official documentation: https://cassandra.apache.org/doc/latest/
- Developer information: https://cassandra.apache.org/_/development.html
- Apache Cassandra issue tracker: https://issues.apache.org/jira/projects/CASSANDRA

## Java and JVM

- Java documentation: https://docs.oracle.com/en/java/
- OpenJDK: https://openjdk.org/
- JVM Specification: https://docs.oracle.com/javase/specs/
- Java Flight Recorder: https://docs.oracle.com/en/java/javase/21/jfapi/

## Git

- Git documentation: https://git-scm.com/doc
- Git reference: https://git-scm.com/docs

## Java Development

- IntelliJ IDEA: https://www.jetbrains.com/idea/
- Eclipse IDE: https://eclipseide.org/
- Visual Studio Code: https://code.visualstudio.com/

## Research

- Google Scholar: https://scholar.google.com/
- arXiv: https://arxiv.org/
- ACM Digital Library: https://dl.acm.org/
- IEEE Xplore: https://ieeexplore.ieee.org/

---

# 🗂️ 35 — COMPLETE MODULE 01 LAB TRACKER

| Lab | Topic | Deliverable |
|---|---|---|
| 01 | Open-source exploration | Open-source report |
| 02 | Repository mapping | Repository map |
| 03 | Git archaeology | History investigation |
| 04 | Source tree analysis | Source tree report |
| 05 | Java foundations | Java laboratory |
| 06 | Object-oriented design | Design analysis |
| 07 | Concurrency | Concurrency lab |
| 08 | JVM fundamentals | JVM memory report |
| 09 | Startup investigation | Startup flow |
| 10 | Configuration tracing | Configuration report |
| 11 | Request pipeline | Execution trace |
| 12 | CQL internals | Query research |
| 13 | Coordinator and replicas | Execution analysis |
| 14 | Networking and messaging | Messaging report |
| 15 | Gossip | Gossip research |
| 16 | Failure detection | Failure detector report |
| 17 | Storage engine | Storage map |
| 18 | Commit Log and Memtable | Write-path research |
| 19 | SSTables | SSTable report |
| 20 | Compaction | Compaction report |
| 21 | Read and write paths | Execution comparison |
| 22 | Replication and consistency | Implementation research |
| 23 | Memory architecture | Memory report |
| 24 | Data structures | Data structure analysis |
| 25 | Testing architecture | Test report |
| 26 | Call graphs | Call-graph report |
| 27 | Architectural evolution | Git history report |
| 28 | Research methodology | Research report |
| 29 | Independent investigation | Architecture report |
| 30 | Capstone | Source Architecture Explorer |

---

# 🎯 36 — MODULE 01 COMPLETION CHECKLIST

## Foundation

- [ ] Understand open-source engineering.
- [ ] Understand repository structure.
- [ ] Understand Git.
- [ ] Understand Java fundamentals.
- [ ] Understand object-oriented design.
- [ ] Understand concurrency.
- [ ] Understand JVM fundamentals.

## Cassandra Architecture

- [ ] Understand startup architecture.
- [ ] Trace configuration loading.
- [ ] Trace client request processing.
- [ ] Understand query processing.
- [ ] Understand coordinator execution.
- [ ] Investigate messaging.
- [ ] Understand gossip.
- [ ] Investigate failure detection.
- [ ] Explore storage engine implementation.
- [ ] Explore Commit Log.
- [ ] Explore Memtable.
- [ ] Explore SSTable.
- [ ] Investigate compaction.
- [ ] Investigate read and write paths.
- [ ] Investigate replication and consistency.
- [ ] Understand memory architecture.
- [ ] Explore caching and indexing.

## Source Research

- [ ] Explore test architecture.
- [ ] Build call graphs.
- [ ] Investigate Git history.
- [ ] Document architecture.
- [ ] Verify source references.
- [ ] Complete independent investigation.

## Capstone

- [ ] Select subsystem.
- [ ] Define research question.
- [ ] Identify source files.
- [ ] Map classes and methods.
- [ ] Create architecture diagrams.
- [ ] Trace execution.
- [ ] Analyse tests.
- [ ] Document limitations.
- [ ] Complete technical report.

---

# 🧠 37 — HOW TO STUDY THIS MODULE EFFECTIVELY

Don't treat these 30 chapters like a checklist that must be rushed.

Source engineering requires patience.

Use the following study cycle:

```text
          LEARN CONCEPT
                |
                ▼
          READ EXAMPLE
                |
                ▼
          OPEN SOURCE
                |
                ▼
          TRACE METHODS
                |
                ▼
          READ TESTS
                |
                ▼
          DRAW DIAGRAM
                |
                ▼
          WRITE FINDINGS
                |
                ▼
          EXPLAIN IT
```

## Recommended Learning Pattern

For each chapter:

1. Learn the concept from beginner level.
2. Understand its purpose.
3. Study a small Java example.
4. Find the corresponding Cassandra implementation.
5. Read the relevant tests.
6. Draw a diagram.
7. Write a short explanation.
8. Record unresolved questions.

## Research Notes Rule

Every technical statement in your research should belong to one of three categories:

| Category | Meaning |
|---|---|
| Verified fact | Supported by source or documentation |
| Interpretation | Your explanation based on evidence |
| Hypothesis | A prediction requiring further investigation |

Never present an unverified hypothesis as an established implementation fact.

---

# ❤️ 38 — A MESSAGE FROM YOUR FUNNY SENIOR

Listen, engineer sahab. 😭

Source code dekhkar pehle din hi Cassandra ka architecture samajh aa jayega, aisi expectation mat rakhna.

Kabhi ek method samajhne ke liye tumhe five other classes open karni padengi.

Kabhi ek class ka purpose samajhne ke liye uske tests padhne padenge.

Kabhi code samajhne ke baad bhi tumhe Git history check karni padegi.

And sometimes...

Ek chhota sa method tumhe poori distributed-system architecture ki rabbit hole mein bhej dega. 🐰

But that's normal.

Real engineering mein confusion failure nahi hota.

**Unstructured confusion failure ban sakta hai. Structured investigation learning banati hai.**

Remember:

- Read slowly.
- Verify everything.
- Keep notes.
- Draw diagrams.
- Run experiments when necessary.
- Respect version differences.
- Never invent an explanation when you can inspect the implementation.

Aur haan...

`grep` se poora Cassandra samajhne ki koshish mat karna. 😂

Search is only the beginning.

Understanding requires context.

---

# 🏆 MODULE 01 — COMPLETE

## Apache Cassandra — Level 06: Innovate

**Module:** 01 of 03

**Name:** Cassandra Source Architecture and Independent Technical Research

**Chapters:** 30

**Practical Labs:** 30

**Capstone:** Cassandra Source Architecture Explorer

**Primary Engineering Outcome:**

The ability to explore Cassandra's source code, understand important architectural components, trace execution paths, investigate internal behaviour and produce accurate source-backed technical documentation.

---

## 🚀 WHAT COMES NEXT?

```text
              LEVEL 06 — INNOVATE
                       |
          ┌────────────┼────────────┐
          |            |            |
          ▼            ▼            ▼
       MODULE 01    MODULE 02    MODULE 03
          |            |            |
          ▼            ▼            ▼
       UNDERSTAND   INVESTIGATE    CREATE
          |            |            |
          ▼            ▼            ▼
       SOURCE       DEBUGGING     RESEARCH
       ARCHITECTURE PERFORMANCE   INNOVATION
                       |
                       ▼
               OPEN-SOURCE WORK
```

**Module 01:** Source Architecture and Independent Technical Research — COMPLETE.

**Module 02:** Advanced Debugging, Performance Research and Open Source.

**Module 03:** Independent Research and Innovation Capstone.

The journey continues. From reading the source code to investigating what happens when the source code does not behave as expected. 🔬🚀
