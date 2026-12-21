# 🚀 APACHE CASSANDRA
# LEVEL 06 — INNOVATE
## Source Architecture, Advanced Debugging, Open Source and Independent Research

> 🎯 Mission: Move beyond using Apache Cassandra. Understand its source code, investigate its internal behaviour, solve engineering problems, contribute to open source and develop independent distributed-systems research.

---

# 🎬 00 — WELCOME TO THE FINAL LEVEL

Imagine karo...

Tum ek software engineer ho.

Tumhari company Apache Cassandra use karti hai.

Ek din production mein unusual problem appear hoti hai.

```text
              🚨 UNEXPECTED SYSTEM BEHAVIOUR

             Cassandra Cluster
                    |
                    ▼
             Write Latency Rising
                    |
                    ▼
             CPU Usage Increasing
                    |
                    ▼
             Request Timeouts
                    |
                    ▼
             Normal Monitoring
             Cannot Explain It
```

Tumne:

- Cluster configuration inspect kar li.
- Logs analyse kar liye.
- Metrics compare kar liye.
- Network verify kar liya.
- Storage performance inspect kar li.

Lekin problem ka root cause abhi bhi unknown hai.

Ab kya?

Ek normal application developer shayad issue report karega.

Ek experienced database engineer deeper investigation karega.

Lekin ek source-level engineer Cassandra ke internal execution path ko explore karega.

Woh questions poochega:

- Request internally kaise execute ho rahi hai?
- Which Java classes are involved?
- Thread pools kaise interact kar rahe hain?
- Storage engine mein kya ho raha hai?
- Kya concurrency issue hai?
- Kya memory allocation unexpected behaviour produce kar raha hai?
- Kya source code mein bug hai?
- Kya performance issue reproduce kiya ja sakta hai?

Aur yahi Level 06 ka starting point hai. 🧠

## The Engineering Evolution

```text
LEVEL 01 — UNDERSTAND
       |
       ▼
"What is Cassandra?"

LEVEL 02 — IMPLEMENT
       |
       ▼
"How do I build applications?"

LEVEL 03 — ENGINEER
       |
       ▼
"How does distributed architecture work?"

LEVEL 04 — EVALUATE
       |
       ▼
"Is Cassandra the right engineering choice?"

LEVEL 05 — OPERATE
       |
       ▼
"How do I operate it reliably?"

LEVEL 06 — INNOVATE
       |
       ▼
"How can I understand, debug and improve Cassandra?"
```

Level 06 is where you stop being only a technology user.

You begin becoming someone who can investigate and improve the technology itself.

---

# 🗺️ 01 — COMPLETE LEVEL 06 ROADMAP

## Level Name: INNOVATE

**Total Modules:** 03

**Learning Direction:**

```text
                  LEVEL 06
                   INNOVATE
                      |
          ┌───────────┼───────────┐
          |           |           |
          ▼           ▼           ▼
       MODULE 01   MODULE 02   MODULE 03
          |           |           |
          ▼           ▼           ▼
        EXPLORE     INVESTIGATE  CREATE
          |           |           |
          ▼           ▼           ▼
       SOURCE       DEBUGGING    RESEARCH
       ARCHITECTURE PERFORMANCE  INNOVATION
          |           |           |
          ▼           ▼           ▼
       UNDERSTAND    IMPROVE      CONTRIBUTE
          |           |           |
          └───────────┼───────────┘
                      |
                      ▼
              INDEPENDENT ENGINEER
```

## MODULE 01 — Cassandra Source Architecture and Independent Technical Research

**Core question:**

How is Apache Cassandra actually implemented internally?

Topics:

1. Open-source project architecture.
2. Git and repository engineering.
3. Cassandra source-code organisation.
4. Java architecture foundations.
5. Request execution pipeline.
6. Native transport and networking.
7. Coordinator and replica execution.
8. Internal messaging.
9. Thread pools and concurrency.
10. Storage engine internals.
11. Commit Log implementation.
12. Memtable implementation.
13. SSTable implementation.
14. Compaction internals.
15. Read and write execution.
16. Consistency implementation.
17. Failure detection internals.
18. Memory management.
19. JVM internals.
20. Source-code navigation.
21. Call-stack analysis.
22. Technical documentation.
23. Independent architecture research.

**Module Outcome:**

You can navigate Cassandra's source code and explain important internal execution paths with evidence.

## MODULE 02 — Advanced Debugging, Performance Research and Open Source

**Core question:**

How do we identify, reproduce, investigate and fix complex Cassandra engineering problems?

Topics:

1. Advanced debugging fundamentals.
2. JVM debugging.
3. Java profiling.
4. Thread dumps.
5. Heap dumps.
6. Garbage collection analysis.
7. CPU profiling.
8. Memory profiling.
9. I/O investigation.
10. Network debugging.
11. Concurrency investigation.
12. Deadlocks and race conditions.
13. Performance benchmarking.
14. Benchmark methodology.
15. Regression detection.
16. Source-level bug investigation.
17. Test engineering.
18. Cassandra issue investigation.
19. GitHub issue workflows.
20. Patch development.
21. Pull request preparation.
22. Code review.
23. Open-source contribution.
24. Performance optimisation research.

**Module Outcome:**

You can investigate complex engineering problems, build reproducible experiments and contribute technically meaningful fixes.

## MODULE 03 — Independent Research and Innovation Capstone

**Core question:**

Can you independently identify an important problem, research it, implement a solution and defend your engineering decisions?

Topics:

1. Research fundamentals.
2. Problem identification.
3. Literature review.
4. Technical research questions.
5. Hypothesis formation.
6. Research methodology.
7. Experimental design.
8. Baseline implementation.
9. Prototype development.
10. Distributed systems experimentation.
11. Benchmarking.
12. Statistical analysis.
13. Result interpretation.
14. Reproducibility.
15. Research documentation.
16. Technical writing.
17. Independent engineering project.
18. Open-source research contribution.
19. Final demonstration.
20. Research defence.

**Module Outcome:**

You can independently conduct a technical investigation and produce an evaluated engineering or research contribution.

---

# 🎯 02 — WHAT WILL YOU BE ABLE TO DO AFTER LEVEL 06?

At the end of this level, you should be able to:

### Source Engineering

- Understand the structure of a large Java open-source project.
- Navigate the Cassandra source repository.
- Trace a request through important internal components.
- Identify major storage engine components.
- Understand the relationship between source code and runtime behaviour.
- Read existing tests and understand their purpose.
- Document internal execution flows.

### Debugging

- Investigate JVM behaviour.
- Analyse thread dumps.
- Interpret heap dumps.
- Profile CPU and memory.
- Investigate concurrency issues.
- Reproduce bugs.
- Identify performance bottlenecks.
- Use debugging evidence instead of guessing.

### Performance Research

- Design controlled benchmarks.
- Establish performance baselines.
- Measure throughput and latency.
- Compare experimental results.
- Identify regressions.
- Understand benchmark limitations.
- Explain performance trade-offs.

### Open Source

- Explore a real open-source repository.
- Read project contribution guidelines.
- Investigate GitHub issues.
- Reproduce reported bugs.
- Write tests.
- Prepare patches.
- Submit pull requests.
- Respond to code reviews.
- Maintain technical discussions.

### Independent Research

- Identify research problems.
- Read technical papers.
- Form hypotheses.
- Design experiments.
- Analyse results.
- Document limitations.
- Publish reproducible findings.
- Build an independent engineering project.

---

# 🧠 03 — HOW THIS LEVEL WILL CHANGE YOUR ENGINEERING THINKING

A major objective is changing how you approach technical problems.

Consider this example.

## Problem: Cassandra Read Latency Has Increased

### Beginner Thinking

"Maybe the database is slow."

### Database Engineer Thinking

"Let's inspect partitions, replicas, SSTables, compaction and read patterns."

### Source Engineer Thinking

"Let's trace the read execution path and identify which internal component is responsible."

### Research Engineer Thinking

"Let's reproduce the behaviour, establish a baseline, investigate possible causes, test a hypothesis and quantify the impact of a proposed change."

```text
        OBSERVED PROBLEM
               |
               ▼
        FORM A QUESTION
               |
               ▼
       UNDERSTAND SYSTEM
               |
               ▼
       INSPECT SOURCE CODE
               |
               ▼
       BUILD REPRODUCTION
               |
               ▼
       COLLECT EVIDENCE
               |
               ▼
       FORM HYPOTHESIS
               |
               ▼
       RUN EXPERIMENT
               |
               ▼
       EVALUATE RESULTS
               |
               ▼
       PROPOSE IMPROVEMENT
```

This is the engineering mindset we want to develop.

---

# 📦 MODULE 01 — CASSANDRA SOURCE ARCHITECTURE AND INDEPENDENT TECHNICAL RESEARCH

# 🔬 CHAPTER 01 — UNDERSTANDING OPEN-SOURCE ENGINEERING

## 1.1 What Is Open Source?

Imagine someone develops a calculator application.

They publish its source code publicly.

Other developers can:

- Read the implementation.
- Understand how it works.
- Report bugs.
- Propose improvements.
- Contribute code.
- Discuss technical decisions.

This is the basic idea behind open-source software.

Apache Cassandra is an open-source distributed database project.

Its source code is publicly available.

Official repository:

https://github.com/apache/cassandra

## 1.2 Source Code vs Application Usage

When using Cassandra, you interact with its exposed interfaces.

For example:

```sql
SELECT *
FROM students
WHERE student_id = 101;
```

But internally, this query passes through multiple components.

```text
CQL QUERY
   |
   ▼
REQUEST HANDLING
   |
   ▼
QUERY PROCESSING
   |
   ▼
COORDINATION
   |
   ▼
REPLICA COMMUNICATION
   |
   ▼
STORAGE ENGINE
   |
   ▼
RESULT PROCESSING
   |
   ▼
CLIENT RESPONSE
```

Source engineering means understanding how these operations are implemented.

## 1.3 What Is a Repository?

A repository stores the files, history and metadata associated with a software project.

It may contain:

- Source code.
- Tests.
- Documentation.
- Build configuration.
- Scripts.
- Development tools.
- Contribution instructions.

## 1.4 Why Large Repositories Feel Difficult

A large repository may contain thousands of files.

You cannot understand it by opening files randomly.

Instead, use structured exploration:

1. Understand the repository layout.
2. Identify entry points.
3. Find important packages.
4. Understand dependencies.
5. Trace execution paths.
6. Read tests.
7. Explore implementation details.

### Practical Exercise

Open the Cassandra repository.

Identify:

- Main source directory.
- Test directories.
- Build configuration.
- Documentation.
- Contribution instructions.
- Important package names.

Deliverable:

`research/repository-exploration.md`

---

# 🔬 CHAPTER 02 — GIT AND REPOSITORY ENGINEERING

## 2.1 What Is Git?

Git is a distributed version-control system.

It tracks changes to files and allows developers to collaborate.

Imagine writing a book.

You make changes every day.

Git helps you understand:

- What changed?
- Who changed it?
- When did it change?
- Why did it change?
- Which version existed before?

## 2.2 Important Git Concepts

| Concept | Meaning |
|---|---|
| Repository | Project with version history |
| Commit | Recorded change |
| Branch | Independent development line |
| Merge | Combine changes |
| Rebase | Replay commits on another base |
| Remote | Another repository location |
| Clone | Copy a repository |
| Fork | Personal copy of another repository |
| Pull Request | Proposed change for review |
| Conflict | Incompatible changes requiring resolution |

## 2.3 Essential Commands

Clone:

```bash
git clone https://github.com/apache/cassandra.git
```

Inspect status:

```bash
git status
```

Inspect history:

```bash
git log --oneline -10
```

Create a branch:

```bash
git switch -c research/source-exploration
```

Inspect changes:

```bash
git diff
```

Commit:

```bash
git add .
git commit -m "Document Cassandra source architecture"
```

## 2.4 Why Branches Matter

Never experiment directly on an important shared branch.

Use a dedicated branch.

```text
              MAIN
                |
                |
        SOURCE EXPLORATION
                |
                ▼
          EXPERIMENTAL WORK
                |
                ▼
          REVIEWED CHANGES
                |
                ▼
           MERGE DECISION
```

## 2.5 Repository History as a Learning Resource

Git history helps you understand how software evolves.

You can investigate:

- Why a class changed.
- When a feature was introduced.
- Which bug was fixed.
- What tests were added.
- Which design decision was modified.

This is extremely valuable when researching an unfamiliar codebase.

### Lab 01 — Repository Archaeology

Investigate a historical change in Cassandra.

Document:

1. Original problem.
2. Files modified.
3. Implementation changes.
4. Tests added or modified.
5. Technical reasoning.
6. Possible limitations.

Deliverable:

`research/repository-history-investigation.md`

---

# 🔬 CHAPTER 03 — UNDERSTANDING THE CASSANDRA SOURCE TREE

## 3.1 What Is a Source Tree?

A source tree is the organised structure of a project's source files and directories.

Think of it like a college campus.

Different departments have different buildings.

Similarly, a large software project separates responsibilities into packages and modules.

## 3.2 Source Exploration Strategy

Start with the repository root.

Explore:

```text
apache-cassandra/
│
├── src/
│
├── test/
│
├── doc/
│
├── build files
│
├── scripts/
│
└── development resources
```

This is a conceptual representation.

Actual directory names and organisation can vary between Cassandra releases.

## 3.3 Package Exploration

Look for major architectural responsibilities:

- Database startup.
- Client communication.
- Query processing.
- Coordination.
- Messaging.
- Storage.
- Replication.
- Compaction.
- Failure detection.
- Authentication.
- Administration.

Do not assume a package name tells the entire story.

Read the classes and their relationships.

## 3.4 Finding Code Efficiently

Useful commands:

```bash
find src -type f -name "*.java"
```

Search for a class or method:

```bash
grep -R "class StorageService" src
```

Search for a method:

```bash
grep -R "methodName" src
```

For larger investigations, use an IDE's symbol search, references and call hierarchy.

## 3.5 Reading a Java Class

When opening a class, ask:

1. What is its responsibility?
2. Which classes does it depend on?
3. Which methods are important?
4. Who calls these methods?
5. Which tests cover this behaviour?
6. What state does it maintain?
7. What can go wrong?

### Lab 02 — Source Tree Mapping

Create a map of important Cassandra source components.

Deliverable:

`research/cassandra-source-tree-map.md`

---

# 🔬 CHAPTER 04 — JAVA FOUNDATIONS FOR SOURCE ENGINEERING

Cassandra is primarily implemented in Java.

To understand its internals, Java knowledge is essential.

## 4.1 Classes and Objects

A class defines a structure and behaviour.

An object is an instance of a class.

Example:

```java
class DatabaseNode {

    String nodeName;

    void start() {
        System.out.println("Node started");
    }
}
```

Create an object:

```java
DatabaseNode node = new DatabaseNode();

node.nodeName = "node-01";

node.start();
```

## 4.2 Interfaces

An interface defines a contract that implementing classes must follow.

```java
interface Storage {

    void write(String data);

    String read();
}
```

Different implementations can follow the same contract.

This is useful in large systems because components can interact through defined abstractions.

## 4.3 Inheritance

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

## 4.4 Polymorphism

Polymorphism allows different implementations to be accessed through a shared type.

This is important when analysing extensible architectures.

## 4.5 Generics

Generics allow classes and methods to work with defined types.

```java
List<String> names = new ArrayList<>();
```

## 4.6 Collections

Understand:

- List.
- Set.
- Map.
- Queue.
- Concurrent collections.

Distributed database implementations frequently use collections for internal data structures and coordination.

## 4.7 Exceptions

Understand:

- Checked exceptions.
- Runtime exceptions.
- Error handling.
- Exception propagation.
- Failure recovery.

## 4.8 Java Concurrency

Important concepts:

- Threads.
- Executors.
- Locks.
- Synchronisation.
- Atomic variables.
- Futures.
- Thread safety.
- Concurrent data structures.

## 4.9 Java Memory Model

Understand:

- Heap.
- Stack.
- Object references.
- Visibility.
- Happens-before relationships.
- Synchronisation.
- Memory consistency.

## 4.10 Java Performance

Study:

- Object allocation.
- Garbage collection.
- Memory pressure.
- CPU utilisation.
- Thread scheduling.
- Lock contention.

### Lab 03 — Java Internals Preparation

Build small programs demonstrating:

1. Inheritance.
2. Interfaces.
3. Generics.
4. Collections.
5. Threads.
6. Synchronisation.
7. Concurrent collections.
8. Memory allocation.

Deliverable:

`labs/java-source-engineering/`

---

# 🔬 CHAPTER 05 — CASSANDRA STARTUP AND INITIALISATION

## 5.1 What Happens When Cassandra Starts?

You execute a command to start Cassandra.

But a running database requires many internal components to initialise.

Conceptually:

```text
       START CASSANDRA
              |
              ▼
       INITIALISE JVM
              |
              ▼
       LOAD CONFIGURATION
              |
              ▼
       INITIALISE SERVICES
              |
              ▼
       PREPARE STORAGE
              |
              ▼
       INITIALISE NETWORKING
              |
              ▼
       JOIN CLUSTER
              |
              ▼
       READY FOR REQUESTS
```

This is a simplified conceptual sequence, not a guaranteed exact call order.

## 5.2 Why Study Startup?

Startup problems can originate from:

- Invalid configuration.
- Missing files.
- Storage problems.
- Network issues.
- Port conflicts.
- JVM problems.
- Incompatible software.
- Incorrect permissions.

Understanding startup internals helps you investigate these issues systematically.

## 5.3 Source Investigation

Explore:

- Main entry point.
- Configuration loading.
- Service initialisation.
- Storage initialisation.
- Messaging setup.
- Cluster membership.

Use call hierarchy and breakpoints to trace execution.

## 5.4 Build an Execution Timeline

Create a timeline showing important initialisation stages.

Support it with:

- Source references.
- Method names.
- Relevant classes.
- Logs.
- Observations.

### Lab 04 — Cassandra Startup Investigation

Trace the startup path in a selected Cassandra release.

Deliverable:

`research/cassandra-startup-flow.md`

---

# 🔬 CHAPTER 06 — CASSANDRA REQUEST EXECUTION PIPELINE

This is one of the most important chapters.

## 6.1 What Happens When an Application Sends a Query?

Consider:

```sql
SELECT *
FROM learning_platform.students
WHERE student_id = 101;
```

The application sends this query to Cassandra.

But Cassandra must perform multiple internal operations.

## 6.2 Conceptual Request Flow

```text
             APPLICATION
                  |
                  ▼
             CQL REQUEST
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
          ┌───────┼───────┐
          |       |       |
          ▼       ▼       ▼
        REPLICA REPLICA REPLICA
          |       |       |
          └───────┼───────┘
                  |
                  ▼
          RESULT PROCESSING
                  |
                  ▼
            CLIENT RESPONSE
```

This diagram is conceptual.

The exact execution path depends on the query type, Cassandra release, transport, consistency level and execution options.

## 6.3 What Is a Coordinator?

The coordinator is the Cassandra node that handles a particular client request and coordinates the required replica interactions.

It is not a permanent master node.

Different nodes may coordinate different requests.

## 6.4 Query Processing

Study:

- Query parsing.
- Statement preparation.
- Validation.
- Query execution.
- Result construction.

## 6.5 Replica Communication

Study:

- Replica selection.
- Request dispatch.
- Messaging.
- Response collection.
- Consistency evaluation.

## 6.6 Request Completion

The coordinator processes replica responses according to the operation's consistency requirements and returns a result or error.

## 6.7 Why This Matters

Suppose a request becomes slow.

Potential causes may exist in:

- Client communication.
- Query processing.
- Coordinator work.
- Replica communication.
- Storage.
- Response processing.

Source-level investigation helps distinguish these possibilities.

### Lab 05 — Request Execution Trace

Trace one read request through important source components.

Document:

- Entry point.
- Important methods.
- Coordinator involvement.
- Replica communication.
- Storage access.
- Response handling.

Deliverable:

`research/read-request-execution.md`

---

# 🔬 CHAPTER 07 — CASSANDRA NETWORKING AND MESSAGING INTERNALS

## 7.1 Why Networking Matters

Cassandra is distributed.

Its nodes must communicate.

Applications must communicate with nodes.

Therefore, networking is a core part of its architecture.

## 7.2 Two Important Communication Areas

### Client Communication

Application to Cassandra.

### Internode Communication

Cassandra node to Cassandra node.

```text
       APPLICATION
            |
            ▼
       CASSANDRA A
            |
            ▼
       INTERNAL MESSAGE
            |
            ▼
       CASSANDRA B
```

## 7.3 Messaging

Distributed nodes exchange messages for:

- Read requests.
- Write requests.
- Responses.
- Cluster operations.
- Replication-related work.
- Maintenance activities.

## 7.4 Important Concepts

Study:

- Message creation.
- Serialization.
- Deserialization.
- Message routing.
- Timeouts.
- Connection management.
- Backpressure.
- Message delivery failures.

## 7.5 Serialization

Serialization converts structured data into a representation suitable for transmission or storage.

Deserialization performs the reverse transformation.

## 7.6 Backpressure

Backpressure is a mechanism or design approach that prevents an overloaded component from receiving more work than it can safely handle.

Imagine:

```text
INCOMING REQUESTS
       |
       ▼
   PROCESSOR
       |
       ▼
  PROCESSING CAPACITY
       |
       ▼
   QUEUE GROWING
       |
       ▼
   OVERLOAD RISK
```

Backpressure and overload handling are important areas of distributed-system engineering.

### Lab 06 — Messaging Architecture Research

Investigate how Cassandra handles an important internode message type.

Document:

- Message definition.
- Serialization.
- Sender.
- Receiver.
- Processing.
- Error handling.

Deliverable:

`research/cassandra-messaging.md`

---

# 🔬 CHAPTER 08 — THREAD POOLS AND CONCURRENCY

## 8.1 What Is a Thread?

A thread is an execution path within a process.

A program may use multiple threads to perform different tasks concurrently.

## 8.2 Why Cassandra Uses Concurrency

A distributed database processes many operations.

Concurrency allows independent work to progress without requiring one single execution path for everything.

## 8.3 Thread Pool

A thread pool manages a collection of reusable worker threads.

Instead of creating a new thread for every operation, tasks can be submitted to an existing pool.

Conceptual model:

```text
          TASKS
       /    |    \
      ▼     ▼     ▼
    TASK  TASK  TASK
       \    |    /
        ▼   ▼   ▼
       THREAD POOL
       /    |    \
      ▼     ▼     ▼
    WORKER WORKER WORKER
```

## 8.4 Concurrency vs Parallelism

Concurrency means multiple tasks make progress during overlapping periods.

Parallelism means multiple tasks execute simultaneously.

They are related but not identical.

## 8.5 Race Condition

A race condition occurs when the outcome depends on the timing or interleaving of concurrent operations.

## 8.6 Deadlock

A deadlock occurs when multiple execution paths wait indefinitely for resources held by one another.

## 8.7 Lock Contention

Lock contention occurs when multiple threads compete for the same lock.

It can reduce throughput and increase latency.

## 8.8 Important Topics

- Java threads.
- Executor services.
- Synchronisation.
- Locks.
- Atomic operations.
- Concurrent collections.
- Futures.
- Thread scheduling.
- Queueing.
- Deadlocks.
- Race conditions.

### Lab 07 — Concurrency Investigation

Build small Java programs demonstrating:

1. Race conditions.
2. Deadlocks.
3. Lock contention.
4. Atomic operations.
5. Executor services.

Then investigate relevant Cassandra source components.

Deliverable:

`labs/concurrency-engineering/`

---

# 🔬 CHAPTER 09 — STORAGE ENGINE SOURCE ARCHITECTURE

You already studied the conceptual storage engine in earlier levels.

Now we move from concepts to implementation.

## 9.1 Storage Engine Components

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

This is a simplified write-path representation.

## 9.2 Commit Log

The Commit Log provides a durable record of writes before the corresponding memtable data is fully flushed to SSTables.

Research:

- Commit-log segments.
- Append operations.
- Segment management.
- Synchronisation.
- Replay.
- Failure handling.

## 9.3 Memtable

A Memtable is an in-memory structure that holds recently written data before flush.

Research:

- Memtable implementation.
- Allocation.
- Ordering.
- Flush triggers.
- Memory lifecycle.

## 9.4 SSTables

SSTables are immutable on-disk data structures.

Research:

- File components.
- Index structures.
- Data layout.
- Bloom filters.
- Compression.
- Metadata.
- Reading and writing.

## 9.5 Compaction

Compaction merges SSTables according to the configured compaction strategy.

Research:

- Compaction tasks.
- Input selection.
- Output generation.
- Resource usage.
- Tombstone handling.
- File lifecycle.

## 9.6 Why Source-Level Storage Research Matters

You can investigate questions such as:

- Why does a particular operation allocate so much memory?
- Why does compaction consume unexpected resources?
- How is an SSTable reader constructed?
- How are indexes used?
- What happens when storage files are unavailable?

### Lab 08 — Storage Engine Source Mapping

Map important classes and methods involved in a selected storage operation.

Deliverable:

`research/storage-engine-source-map.md`

---

# 🔬 CHAPTER 10 — REPLICATION AND CONSISTENCY IMPLEMENTATION

## 10.1 Concept vs Implementation

Earlier, you learned replication factor and consistency levels.

Now investigate how these concepts are implemented.

## 10.2 Important Areas

- Replica selection.
- Replica placement.
- Consistency-level evaluation.
- Coordinator behaviour.
- Read response handling.
- Write response handling.
- Hints.
- Repair.
- Replica synchronisation.

## 10.3 Research Question

How does Cassandra determine whether enough replica responses have arrived to satisfy a request?

Investigate:

- Consistency-level definitions.
- Required response counts.
- Datacenter scope.
- Response tracking.
- Timeout behaviour.

## 10.4 Important Warning

Do not assume every consistency level has identical behaviour for every operation.

Read, write, serial and local consistency levels have distinct semantics.

Always investigate the selected Cassandra version.

### Lab 09 — Consistency Source Investigation

Trace a selected consistency level through its implementation.

Deliverable:

`research/consistency-implementation.md`

---

# 🔬 CHAPTER 11 — FAILURE DETECTION AND CLUSTER MEMBERSHIP

## 11.1 Why Failure Detection Exists

A distributed system cannot always distinguish a crashed node from a slow or unreachable node.

Failure detection therefore operates using observations and assumptions.

## 11.2 Heartbeats

Nodes exchange information to assess whether other nodes appear reachable.

## 11.3 Phi Accrual Failure Detector

Cassandra uses a Phi Accrual Failure Detector model.

It produces a suspicion level based on observed heartbeat timing behaviour.

A higher phi value indicates stronger suspicion that a node is unavailable.

It is not an absolute proof of node failure.

## 11.4 Gossip

Gossip is a distributed communication mechanism used to exchange cluster-state information.

## 11.5 Research Areas

- Heartbeat generation.
- Heartbeat observation.
- Failure suspicion.
- Gossip state.
- Cluster membership.
- Node state transitions.
- Recovery behaviour.

### Lab 10 — Failure Detection Research

Explain how Cassandra detects and represents suspected node failure.

Deliverable:

`research/failure-detection-internals.md`

---

# 🔬 CHAPTER 12 — MEMORY MANAGEMENT AND JVM INTERNALS

## 12.1 Why Memory Matters

Cassandra is a Java application.

Java uses a managed memory environment.

Understanding JVM memory is essential for advanced debugging and performance work.

## 12.2 JVM Memory Areas

Simplified overview:

```text
                  JVM
                   |
        ┌──────────┴──────────┐
        |                     |
        ▼                     ▼
      HEAP                 NON-HEAP
        |                     |
        ▼                     ▼
   Java Objects          Metaspace
   Arrays                Code Cache
```

Thread stacks and other native memory areas also exist outside the ordinary Java heap.

## 12.3 Heap

The heap stores Java objects and is managed by garbage collection.

## 12.4 Garbage Collection

Garbage collection reclaims memory occupied by objects that are no longer reachable.

Different collectors have different behaviour and trade-offs.

## 12.5 Native Memory

Not all memory used by a Java process belongs to the Java heap.

Additional memory may be used by:

- Thread stacks.
- Direct buffers.
- Native libraries.
- JVM internals.
- Memory-mapped files.

## 12.6 Why Heap Size Is Not Process Memory

Imagine:

```text
PROCESS MEMORY
      |
      ├── Java Heap
      |
      ├── Metaspace
      |
      ├── Thread Stacks
      |
      ├── Direct Buffers
      |
      ├── Native Memory
      |
      └── Other Allocations
```

This is why monitoring only heap usage is insufficient.

## 12.7 Research Topics

- JVM allocation.
- Object lifecycle.
- Garbage collection.
- Memory pressure.
- Heap fragmentation concepts.
- Direct memory.
- Native memory.
- Memory-mapped files.

### Lab 11 — JVM Memory Research

Run a Java program that allocates objects and observe memory behaviour.

Compare:

- Heap usage.
- Process memory.
- Garbage collection activity.

Deliverable:

`research/jvm-memory-analysis.md`

---

# 🔬 CHAPTER 13 — SOURCE CODE TESTING ARCHITECTURE

## 13.1 Why Tests Matter

Source code may look correct but still behave incorrectly.

Tests provide evidence that selected behaviours satisfy expected conditions.

## 13.2 Common Test Types

- Unit tests.
- Integration tests.
- System tests.
- Regression tests.
- Performance tests.
- Property-based tests.

## 13.3 Unit Testing

Tests a relatively small unit of functionality.

## 13.4 Integration Testing

Tests interaction between multiple components.

## 13.5 Regression Testing

Checks whether a previously working behaviour has broken after a change.

## 13.6 Reading Existing Tests

When investigating a Cassandra component:

1. Locate the implementation.
2. Locate related tests.
3. Understand test setup.
4. Understand assertions.
5. Identify edge cases.
6. Run the relevant tests.
7. Observe failures.

## 13.7 Test Quality

A good test should be:

- Reproducible.
- Understandable.
- Focused.
- Reliable.
- Meaningful.
- Maintainable.

### Lab 12 — Test Architecture Exploration

Select a Cassandra component and map its associated test coverage.

Deliverable:

`research/cassandra-test-architecture.md`

---

# 🔬 CHAPTER 14 — INDEPENDENT SOURCE ARCHITECTURE RESEARCH

Now combine everything from Module 01.

Choose one subsystem:

- Request execution.
- Networking.
- Storage.
- Compaction.
- Replication.
- Failure detection.
- JVM memory.

Perform a structured investigation.

## Required Research Format

```text
1. SUBSYSTEM NAME

2. PURPOSE

3. IMPORTANT CLASSES

4. IMPORTANT METHODS

5. DEPENDENCIES

6. EXECUTION FLOW

7. DATA FLOW

8. FAILURE HANDLING

9. PERFORMANCE CONSIDERATIONS

10. TEST COVERAGE

11. VERSION-SPECIFIC OBSERVATIONS

12. OPEN QUESTIONS
```

## Module 01 Capstone

### PROJECT: CASSANDRA SOURCE ARCHITECTURE EXPLORER

Build a technical repository that explains one major Cassandra subsystem using source evidence.

Required output:

- Architecture diagram.
- Source tree map.
- Important classes.
- Method relationships.
- Execution flow.
- Test coverage.
- Failure behaviour.
- Performance observations.
- Technical documentation.

Suggested repository:

```text
cassandra-source-explorer/
│
├── README.md
│
├── architecture/
│   ├── overview.md
│   ├── execution-flow.md
│   └── component-map.md
│
├── source-analysis/
│   ├── classes.md
│   ├── methods.md
│   └── dependencies.md
│
├── diagrams/
│
├── tests/
│
└── research/
    └── findings.md
```

### Acceptance Criteria

- [ ] Cassandra source repository explored.
- [ ] Relevant release identified.
- [ ] Important source components mapped.
- [ ] Execution path documented.
- [ ] Important classes inspected.
- [ ] Tests identified.
- [ ] Architecture diagram created.
- [ ] Technical observations supported by source evidence.
- [ ] Version limitations documented.

---

# 🛠️ MODULE 02 — ADVANCED DEBUGGING, PERFORMANCE RESEARCH AND OPEN SOURCE

# 🧪 CHAPTER 15 — ADVANCED DEBUGGING FUNDAMENTALS

## 15.1 What Is Debugging?

Debugging is the systematic process of identifying, reproducing, understanding and resolving software defects or unexpected behaviour.

Simple example:

Your program should calculate:

```text
10 + 20 = 30
```

But it returns:

```text
10 + 20 = 300
```

Debugging helps determine why.

## 15.2 Debugging vs Guessing

Guessing:

"Maybe memory is the problem."

Engineering:

"Let's collect memory metrics, inspect heap behaviour, reproduce the workload and compare the evidence."

## 15.3 Debugging Workflow

```text
          OBSERVE PROBLEM
                 |
                 ▼
          REPRODUCE ISSUE
                 |
                 ▼
          COLLECT EVIDENCE
                 |
                 ▼
          FORM HYPOTHESIS
                 |
                 ▼
          TEST HYPOTHESIS
                 |
                 ▼
          IDENTIFY CAUSE
                 |
                 ▼
          IMPLEMENT FIX
                 |
                 ▼
          VERIFY FIX
                 |
                 ▼
          REGRESSION TEST
```

## 15.4 Important Debugging Principles

- Reproduce before fixing.
- Preserve evidence.
- Change one variable at a time where practical.
- Avoid unverified assumptions.
- Understand the failure boundary.
- Validate the fix.
- Test related behaviour.

---

# 🧪 CHAPTER 16 — DEBUGGING WITH AN IDE

## 16.1 What Is a Debugger?

A debugger allows you to inspect program execution.

It can help you:

- Pause execution.
- Inspect variables.
- Step through methods.
- Inspect call stacks.
- Evaluate expressions.
- Identify unexpected state.

## 16.2 Breakpoints

A breakpoint pauses execution at a selected location.

## 16.3 Step Over

Executes the current line without entering the called method.

## 16.4 Step Into

Enters a method to inspect its execution.

## 16.5 Step Out

Continues until the current method returns.

## 16.6 Call Stack

A call stack shows the chain of method calls that led to the current execution point.

Example:

```text
MAIN
 |
 ▼
REQUEST HANDLER
 |
 ▼
QUERY PROCESSOR
 |
 ▼
STORAGE METHOD
 |
 ▼
CURRENT BREAKPOINT
```

## 16.7 Debugging a Large Codebase

Do not place breakpoints everywhere.

Start with:

1. The known entry point.
2. Relevant method.
3. Expected state.
4. Actual state.
5. Important dependencies.

### Lab 13 — Debugging Practice

Create a Java application with an intentional bug.

Use an IDE debugger to identify:

- Incorrect variable.
- Unexpected method call.
- Invalid state.
- Root cause.

Deliverable:

`labs/debugging/`

---

# 🧪 CHAPTER 17 — THREAD DUMPS AND CONCURRENCY DEBUGGING

## 17.1 What Is a Thread Dump?

A thread dump captures the state and stack traces of threads in a running JVM.

It can help identify:

- Blocked threads.
- Waiting threads.
- Deadlocks.
- Lock contention.
- Long-running operations.

## 17.2 Generating a Thread Dump

A common Java tool is:

```bash
jcmd <pid> Thread.print
```

Another option on suitable JVM installations:

```bash
jstack <pid>
```

Tool availability and options depend on the JVM and environment.

## 17.3 Understanding Thread States

Common Java thread states:

- NEW.
- RUNNABLE.
- BLOCKED.
- WAITING.
- TIMED_WAITING.
- TERMINATED.

## 17.4 Deadlock Detection

Look for threads waiting for locks held by other threads.

A deadlock may involve a circular dependency.

```text
THREAD A
   |
   ▼
WAITING FOR LOCK B
   |
   ▼
THREAD B
   |
   ▼
WAITING FOR LOCK A
   |
   ▼
DEADLOCK
```

## 17.5 Concurrency Investigation

Collect:

- Thread dump.
- CPU metrics.
- Lock information.
- Application logs.
- Relevant workload details.

### Lab 14 — Thread Dump Analysis

Generate a thread dump from a controlled Java application.

Identify:

- Runnable threads.
- Blocked threads.
- Waiting threads.
- Potential deadlocks.

Deliverable:

`research/thread-dump-analysis.md`

---

# 🧪 CHAPTER 18 — HEAP DUMPS AND MEMORY DEBUGGING

## 18.1 What Is a Heap Dump?

A heap dump captures information about objects and memory usage within a JVM heap.

## 18.2 Why Heap Dumps Matter

They can help investigate:

- Memory leaks.
- Unexpected object retention.
- Large object populations.
- High memory consumption.
- Object reference chains.

## 18.3 Generating a Heap Dump

Example:

```bash
jcmd <pid> GC.heap_dump /tmp/heap.hprof
```

This operation can affect a running process and may require substantial disk space.

Use a suitable environment and follow operational safety procedures.

## 18.4 Memory Leak

A memory leak occurs when memory remains unnecessarily reachable and cannot be reclaimed even though the application no longer needs it.

## 18.5 Retained Objects

A retained object is an object kept reachable through references.

Investigate:

- Reference chains.
- Static references.
- Collections.
- Caches.
- Listeners.
- Long-lived objects.

## 18.6 Tools

Examples:

- Eclipse Memory Analyzer.
- Java Flight Recorder.
- VisualVM.
- JDK diagnostic tools.

Official resources:

https://eclipse.dev/mat/

https://visualvm.github.io/

### Lab 15 — Heap Analysis

Create a Java program that intentionally retains objects.

Generate a heap dump.

Investigate:

- Object counts.
- Retained memory.
- Reference paths.
- Potential leak source.

Deliverable:

`research/heap-analysis.md`

---

# 🧪 CHAPTER 19 — CPU PROFILING AND PERFORMANCE INVESTIGATION

## 19.1 What Is CPU Profiling?

CPU profiling helps identify where a program spends execution time.

## 19.2 Why Profile?

Imagine a service uses high CPU.

Possible causes:

- Excessive computation.
- Expensive serialization.
- Repeated allocation.
- Lock contention.
- Unnecessary processing.
- Unexpected loops.

Profiling helps identify hotspots.

## 19.3 CPU Flame Graphs

A flame graph visualises sampled stack traces.

Wider regions generally represent more sampled activity.

Conceptual diagram:

```text
                MAIN
        ┌────────┴────────┐
        |                 |
      METHOD A          METHOD B
        |                 |
     ┌──┴──┐           ┌──┴──┐
     |     |           |     |
   READ  WRITE        PARSE  WAIT
```

A flame graph is not a simple timeline.

Its width represents aggregated sample frequency, not necessarily sequential execution duration.

## 19.4 Profiling Tools

Study:

- Java Flight Recorder.
- Java Mission Control.
- async-profiler.
- JFR-based analysis.

Resources:

https://github.com/async-profiler/async-profiler

https://openjdk.org/jeps/328

## 19.5 CPU Investigation Workflow

1. Establish workload.
2. Record baseline.
3. Start profiling.
4. Collect samples.
5. Inspect hotspots.
6. Identify relevant methods.
7. Form a hypothesis.
8. Test an optimisation.
9. Compare results.

### Lab 16 — CPU Profiling

Profile a Java application performing a controlled workload.

Deliver:

- Baseline.
- Profiling configuration.
- Flame graph.
- Hotspot analysis.
- Proposed improvement.

---

# 🧪 CHAPTER 20 — GARBAGE COLLECTION RESEARCH

## 20.1 Why Garbage Collection Matters

Java automatically manages memory.

But garbage collection consumes resources and can affect latency.

## 20.2 GC Events

Study:

- Collection frequency.
- Collection duration.
- Allocation rate.
- Heap occupancy.
- Pause behaviour.

## 20.3 GC Logging

Modern JVMs provide unified logging options.

An illustrative configuration:

```bash
-Xlog:gc*:file=gc.log:time,uptime,level,tags
```

Check compatibility with the selected JDK.

## 20.4 GC Research Questions

- Which collector is being used?
- How often does collection occur?
- How long do pauses last?
- What is the allocation rate?
- Is memory pressure sustained?
- Are long pauses correlated with request latency?

## 20.5 Important Warning

A high GC count does not automatically mean the garbage collector is misconfigured.

Interpret GC data alongside workload, allocation rate, heap size and latency.

### Lab 17 — GC Behaviour Investigation

Run the same workload under two suitable JVM configurations.

Compare:

- Allocation.
- GC activity.
- Pause behaviour.
- Throughput.
- Latency.

Document the limitations of the experiment.

---

# 🧪 CHAPTER 21 — NETWORK AND I/O DEBUGGING

## 21.1 Why Network Debugging?

Distributed systems depend on communication.

Network issues can produce:

- Timeouts.
- Retries.
- Latency.
- Connection failures.
- Packet loss.
- Throughput reduction.

## 21.2 Important Concepts

- TCP connections.
- Connection establishment.
- Retransmissions.
- Latency.
- Bandwidth.
- Packet loss.
- Socket buffers.
- DNS.
- Routing.

## 21.3 Useful Linux Tools

```bash
ss -tuna
```

Inspect sockets.

```bash
ip route
```

Inspect routing.

```bash
ping <host>
```

Basic connectivity testing.

```bash
traceroute <host>
```

Inspect network path where supported.

```bash
iostat -xz 1
```

Inspect storage I/O statistics where sysstat is installed.

```bash
vmstat 1
```

Inspect system activity.

## 21.4 Storage Investigation

Study:

- IOPS.
- Throughput.
- Latency.
- Queue depth.
- Filesystem capacity.
- Disk saturation.

## 21.5 Correlation

A useful investigation connects multiple observations.

Example:

```text
REQUEST LATENCY RISES
         |
         ▼
DISK LATENCY RISES
         |
         ▼
QUEUE DEPTH INCREASES
         |
         ▼
STORAGE BOTTLENECK SUSPECTED
```

Correlation is not proof of causation.

You still need controlled investigation.

### Lab 18 — Network and Storage Diagnosis

Create a controlled workload and observe network and disk behaviour.

Deliverable:

`research/network-io-investigation.md`

---

# 🧪 CHAPTER 22 — PERFORMANCE BENCHMARKING

## 22.1 What Is Benchmarking?

Benchmarking measures system performance under defined conditions.

## 22.2 Why Benchmarking Matters

Suppose someone claims:

"New implementation is 30% faster."

You should ask:

- Faster under which workload?
- Which hardware?
- Which Cassandra version?
- Which JVM?
- Which configuration?
- How many runs?
- What is the variance?
- Was the comparison fair?

## 22.3 Benchmark Components

A benchmark should document:

- Hardware.
- Software versions.
- Workload.
- Dataset.
- Configuration.
- Warm-up.
- Measurement period.
- Repetition.
- Metrics.
- Environmental conditions.

## 22.4 Important Metrics

### Throughput

Operations completed per unit time.

### Latency

Time taken to complete an operation.

### P50

Median latency.

### P95

Latency below which approximately 95% of observations fall.

### P99

Latency below which approximately 99% of observations fall.

### Error Rate

Fraction of requests that fail.

## 22.5 Why Percentiles Matter

Imagine:

```text
MOST REQUESTS: 5 ms

SOME REQUESTS: 20 ms

FEW REQUESTS: 800 ms
```

An average alone may hide poor tail latency.

Percentiles help expose slow requests.

## 22.6 Benchmarking Tools

### Cassandra Stress

Cassandra provides `cassandra-stress` for workload generation and performance testing.

### Java Microbenchmark Harness

JMH is used for JVM microbenchmarks.

https://github.com/openjdk/jmh

### Other Tools

- YCSB.
- Custom application benchmarks.
- Workload replay tools.

Always match the benchmark tool to the question being investigated.

## 22.7 Benchmark Pitfalls

- Different hardware.
- Different JVM settings.
- Insufficient warm-up.
- Background compaction.
- Dataset differences.
- Cache effects.
- Network variability.
- Too few runs.
- Measuring the wrong metric.

### Lab 19 — Cassandra Benchmark Baseline

Create a reproducible benchmark for a defined Cassandra workload.

Record:

- Environment.
- Configuration.
- Dataset.
- Workload.
- Throughput.
- P50.
- P95.
- P99.
- Error rate.

Deliverable:

`benchmarks/baseline-report.md`

---

# 🧪 CHAPTER 23 — PERFORMANCE REGRESSION ANALYSIS

## 23.1 What Is a Regression?

A regression occurs when a change makes previously acceptable behaviour worse.

Example:

```text
BEFORE CHANGE

P99 = 20 ms

AFTER CHANGE

P99 = 90 ms
```

The new implementation has worse P99 latency under the measured conditions.

## 23.2 Regression Investigation

Ask:

1. What changed?
2. When did behaviour change?
3. Is the regression reproducible?
4. Is it caused by code or environment?
5. Which metric changed?
6. Which component is responsible?
7. Can the change be isolated?

## 23.3 A/B Benchmark Comparison

Compare:

- Baseline version.
- Candidate version.

Keep all other conditions as similar as possible.

## 23.4 Statistical Caution

Do not conclude that a small performance difference is meaningful without considering:

- Measurement noise.
- Variability.
- Sample size.
- Confidence.
- Repeated runs.

### Lab 20 — Regression Investigation

Compare two controlled implementations or versions.

Produce:

- Benchmark results.
- Regression analysis.
- Evidence.
- Hypothesis.
- Conclusion.

---

# 🧪 CHAPTER 24 — INVESTIGATING REAL CASSANDRA ISSUES

## 24.1 What Is an Issue?

An issue is a tracked problem, request or discussion item in a project's issue-management system.

Apache Cassandra uses its project issue tracker.

Project:

https://issues.apache.org/jira/projects/CASSANDRA

## 24.2 Common Issue Categories

- Bug.
- Performance issue.
- Documentation problem.
- Feature request.
- Test failure.
- Compatibility issue.
- Regression.

## 24.3 Reading an Issue

Extract:

- Problem description.
- Affected version.
- Environment.
- Reproduction steps.
- Expected behaviour.
- Actual behaviour.
- Logs.
- Related discussions.
- Proposed fix.

## 24.4 Issue Reproduction

A bug report without reproduction is difficult to investigate.

Build a minimal reproduction.

```text
REPORTED ISSUE
      |
      ▼
UNDERSTAND ENVIRONMENT
      |
      ▼
BUILD TEST CASE
      |
      ▼
REPRODUCE FAILURE
      |
      ▼
INSPECT SOURCE
      |
      ▼
IDENTIFY CAUSE
```

## 24.5 Selecting Beginner-Friendly Issues

Prefer issues with:

- Clear descriptions.
- Reproducible behaviour.
- Small scope.
- Relevant tests.
- Well-defined expected results.

Do not choose an issue only because its title looks easy.

### Lab 21 — Real Issue Investigation

Select one Cassandra issue.

Document:

- Problem.
- Affected version.
- Reproduction.
- Source components.
- Current status.
- Potential solution.

---

# 🧪 CHAPTER 25 — PATCH DEVELOPMENT AND TEST ENGINEERING

## 25.1 What Is a Patch?

A patch is a set of proposed source changes.

It may fix a bug, improve performance or implement a feature.

## 25.2 Patch Engineering Workflow

```text
       IDENTIFY ISSUE
             |
             ▼
       REPRODUCE ISSUE
             |
             ▼
       UNDERSTAND SOURCE
             |
             ▼
       WRITE TEST
             |
             ▼
       IMPLEMENT FIX
             |
             ▼
       RUN TESTS
             |
             ▼
       REVIEW DIFF
             |
             ▼
       PREPARE PATCH
```

## 25.3 Test Before Fix

When possible, write a test that demonstrates the incorrect behaviour.

Then implement a change that makes the test pass.

This helps protect against incomplete fixes.

## 25.4 Regression Tests

A fix should not break unrelated functionality.

Run relevant tests.

The exact test commands depend on the Cassandra branch, build system and project instructions.

## 25.5 Code Review

A reviewer may examine:

- Correctness.
- Readability.
- Performance.
- Concurrency.
- Compatibility.
- Test coverage.
- Maintainability.
- Documentation.

## 25.6 Patch Quality

A good patch should be:

- Focused.
- Tested.
- Understandable.
- Minimal where possible.
- Consistent with project conventions.
- Supported by evidence.

### Lab 22 — Patch Engineering

Develop a small patch for a controlled Java project or a suitable Cassandra issue.

Deliver:

- Issue description.
- Reproduction.
- Test.
- Patch.
- Test output.
- Technical explanation.

---

# 🧪 CHAPTER 26 — OPEN-SOURCE CONTRIBUTION ENGINEERING

## 26.1 What Is an Open-Source Contribution?

An open-source contribution is a meaningful improvement proposed to a public software project.

It can include:

- Code.
- Tests.
- Documentation.
- Bug reports.
- Research.
- Reproduction cases.
- Performance analysis.

## 26.2 Contribution Workflow

```text
        EXPLORE PROJECT
              |
              ▼
         READ GUIDELINES
              |
              ▼
         SELECT ISSUE
              |
              ▼
       DISCUSS APPROACH
              |
              ▼
       BUILD REPRODUCTION
              |
              ▼
        IMPLEMENT CHANGE
              |
              ▼
         RUN TESTS
              |
              ▼
        SUBMIT PR
              |
              ▼
          CODE REVIEW
              |
              ▼
       REVISE IF REQUIRED
              |
              ▼
         MERGE DECISION
```

## 26.3 Contribution Types

### Documentation Contribution

Improve unclear or outdated documentation.

### Test Contribution

Add missing regression coverage.

### Bug Fix

Resolve an identified defect.

### Performance Contribution

Improve measurable performance without compromising correctness.

### Research Contribution

Provide useful experimental evidence for a technical issue.

## 26.4 Pull Request Quality

A strong pull request includes:

- Clear title.
- Problem description.
- Technical reasoning.
- Implementation summary.
- Tests performed.
- Compatibility notes.
- Relevant issue reference.

## 26.5 Review Etiquette

- Be respectful.
- Explain decisions.
- Respond to technical feedback.
- Avoid defensive discussions.
- Revise code when justified.
- Ask precise questions.

## 26.6 Contribution Is Not Only Merged Code

A useful reproduction case, technical investigation or documentation improvement can also be valuable.

However, contribution acceptance is decided by the project maintainers.

### Lab 23 — Open-Source Contribution Preparation

Prepare a contribution package for one selected issue.

Deliver:

- Issue analysis.
- Proposed approach.
- Test plan.
- Patch or documentation change.
- Pull request description.

---

# 🧪 CHAPTER 27 — AUTOMATED TESTING AND CI

## 27.1 What Is CI?

CI stands for Continuous Integration.

It automatically checks changes when developers submit code.

## 27.2 Typical CI Pipeline

```text
       CODE CHANGE
            |
            ▼
       BUILD PROJECT
            |
            ▼
       RUN TESTS
            |
            ▼
       CHECK STYLE
            |
            ▼
       RUN VALIDATION
            |
            ▼
       REPORT RESULTS
```

## 27.3 Why CI Matters

Manual testing can miss mistakes.

Automated testing creates repeatable validation.

## 27.4 Test Layers

- Fast unit tests.
- Integration tests.
- Regression tests.
- Full test suites.
- Performance tests.

## 27.5 Test Selection

Large projects may have expensive test suites.

Developers should understand:

- Relevant focused tests.
- Broader validation.
- Full-suite requirements.
- CI-specific behaviour.

Do not claim a change is fully tested when only one small test has passed.

### Lab 24 — CI Pipeline Analysis

Study the Cassandra repository's CI workflows.

Document:

- Build stages.
- Test stages.
- Validation.
- Failure reporting.
- Required checks.

Deliverable:

`research/cassandra-ci-analysis.md`

---

# 🧪 CHAPTER 28 — ADVANCED PERFORMANCE OPTIMISATION

## 28.1 What Is Optimisation?

Optimisation improves a system's behaviour according to a measurable objective.

Examples:

- Reduce latency.
- Increase throughput.
- Reduce CPU consumption.
- Reduce memory usage.
- Reduce storage overhead.

## 28.2 Optimisation Is a Trade-Off

A change may improve one metric and worsen another.

Example:

```text
CHANGE A

Throughput: Better
Memory: Higher
Latency: Similar
```

The right decision depends on the workload and operational objectives.

## 28.3 Optimisation Workflow

1. Define the problem.
2. Establish baseline.
3. Identify bottleneck.
4. Form hypothesis.
5. Implement a controlled change.
6. Benchmark.
7. Compare results.
8. Evaluate correctness.
9. Document trade-offs.

## 28.4 Avoid Premature Optimisation

Do not optimise code simply because it looks complicated.

First establish whether it is a real bottleneck.

## 28.5 Performance Research Report

Every optimisation should document:

- Baseline.
- Change.
- Expected impact.
- Actual impact.
- Measurement methodology.
- Trade-offs.
- Limitations.

### Lab 25 — Performance Optimisation Experiment

Select a small Java component.

Optimise one measurable bottleneck.

Produce a reproducible benchmark comparison.

---

# 🧪 CHAPTER 29 — TECHNICAL COMMUNICATION AND CODE REVIEW

Source engineering is not complete without communicating the work.

## 29.1 Why Communication Matters

Imagine you discover a complex bug.

You understand the cause.

But nobody else can understand your explanation.

Your work becomes difficult to review or maintain.

## 29.2 Technical Writing

Learn to document:

- Problem.
- Evidence.
- Root cause.
- Implementation.
- Test results.
- Limitations.
- Future work.

## 29.3 Code Review Skills

Learn to review:

- Correctness.
- Naming.
- Complexity.
- Error handling.
- Concurrency.
- Testing.
- Performance.
- Compatibility.

## 29.4 Writing a Useful Technical Report

Recommended structure:

```text
TITLE

ABSTRACT

PROBLEM

BACKGROUND

METHODOLOGY

IMPLEMENTATION

EXPERIMENTS

RESULTS

DISCUSSION

LIMITATIONS

CONCLUSION

REFERENCES
```

### Lab 26 — Technical Review Exercise

Review a small Java pull request.

Identify:

- Correctness issues.
- Missing tests.
- Design concerns.
- Performance concerns.
- Documentation gaps.

Deliverable:

`research/code-review-report.md`

---

# 🧪 CHAPTER 30 — MODULE 02 CAPSTONE

## PROJECT: CASSANDRA ADVANCED DEBUGGING AND PERFORMANCE RESEARCH LAB

Build a reproducible engineering laboratory.

### Project Objectives

- Reproduce a technical problem.
- Collect diagnostic evidence.
- Analyse source code.
- Profile execution.
- Build a benchmark.
- Test an improvement.
- Document results.

### Suggested Architecture

```text
cassandra-debugging-lab/
│
├── README.md
│
├── environment/
│
├── reproduction/
│
├── source-analysis/
│
├── profiling/
│   ├── cpu/
│   ├── memory/
│   └── gc/
│
├── benchmarks/
│   ├── baseline/
│   └── candidate/
│
├── tests/
│
├── patches/
│
├── reports/
│
└── docs/
```

### Required Deliverables

1. Problem statement.
2. Reproduction environment.
3. Source investigation.
4. Diagnostic evidence.
5. Profiling report.
6. Benchmark baseline.
7. Proposed improvement.
8. Regression tests.
9. Performance comparison.
10. Final technical report.

### Acceptance Criteria

- [ ] Issue selected.
- [ ] Environment documented.
- [ ] Reproduction completed.
- [ ] Relevant source code inspected.
- [ ] Diagnostic evidence collected.
- [ ] Profiling performed.
- [ ] Benchmark established.
- [ ] Hypothesis documented.
- [ ] Experiment performed.
- [ ] Results evaluated.
- [ ] Tests completed.
- [ ] Final report written.

---

# 🔭 MODULE 03 — INDEPENDENT RESEARCH AND INNOVATION CAPSTONE

# 🧠 CHAPTER 31 — WHAT IS TECHNICAL RESEARCH?

## 31.1 Research Is More Than Reading

Suppose you want to understand why a database becomes slower under high write workloads.

Reading documentation is useful.

Reading source code is useful.

But research requires something more:

You need a question, a method, evidence and a conclusion.

## 31.2 What Is Research?

Research is a systematic investigation designed to answer a question or generate new knowledge.

It may:

- Explain an unknown behaviour.
- Evaluate a technical claim.
- Compare alternatives.
- Identify limitations.
- Develop an improvement.
- Produce new evidence.

## 31.3 Engineering vs Research

| Engineering | Research |
|---|---|
| Builds solutions | Investigates questions |
| Uses known requirements | Explores unknowns |
| Focuses on implementation | Focuses on evidence and conclusions |
| Measures system behaviour | Tests hypotheses |
| Delivers a working system | Delivers knowledge, evidence or a validated improvement |

They overlap significantly.

A strong research project often includes substantial engineering.

## 31.4 Research Mindset

Instead of asking:

"Can I make Cassandra faster?"

Ask:

"Under which workload conditions does the selected implementation exhibit a measurable performance bottleneck, and can a proposed change improve it without compromising correctness?"

The second question is testable.

---

# 🧠 CHAPTER 32 — IDENTIFYING A RESEARCH PROBLEM

## 32.1 What Is a Research Problem?

A research problem is a clearly defined question or limitation that requires systematic investigation.

Examples:

- Unexpected latency under a particular workload.
- High memory usage.
- Inefficient resource utilisation.
- Difficult-to-reproduce failure behaviour.
- Limited observability of an internal component.

## 32.2 Where Do Research Problems Come From?

- GitHub issues.
- Project discussions.
- Technical papers.
- Source-code exploration.
- Benchmark results.
- Production incidents.
- Documentation gaps.
- Developer experience.
- Unresolved engineering questions.

## 32.3 Problem Selection Criteria

Evaluate:

1. Relevance.
2. Technical significance.
3. Feasibility.
4. Available resources.
5. Reproducibility.
6. Measurability.
7. Originality.
8. Potential impact.

## 32.4 Problem Statement

A good problem statement describes:

- Current behaviour.
- Desired behaviour.
- Observed limitation.
- Scope.
- Why it matters.

### Example

"Under a defined write-heavy workload, the selected Cassandra configuration exhibits increasing tail latency as compaction activity grows. This research investigates the relationship between workload characteristics, compaction behaviour and request latency."

This is an example research direction, not a claim that every Cassandra deployment experiences this behaviour.

### Lab 27 — Research Problem Discovery

Identify five possible Cassandra research problems.

Evaluate each using the criteria above.

Select one for deeper investigation.

Deliverable:

`research/problem-discovery.md`

---

# 🧠 CHAPTER 33 — LITERATURE REVIEW

## 33.1 What Is a Literature Review?

A literature review studies existing research and technical material related to your problem.

It helps you understand:

- What is already known?
- What methods have been used?
- Which problems remain unresolved?
- What limitations exist?
- How can your research add value?

## 33.2 Sources

Use:

- Academic papers.
- Official documentation.
- Source code.
- Engineering blogs.
- Project discussions.
- Benchmark reports.
- Technical specifications.

## 33.3 Evaluating a Source

Ask:

- Who produced it?
- When was it published?
- Which software version does it discuss?
- What evidence supports its claims?
- Is the methodology clear?
- Are limitations documented?

## 33.4 Research Notes

Create a table:

| Source | Main Idea | Method | Findings | Limitations |
|---|---|---|---|---|
| Paper A | Storage optimisation | Benchmark | Reported improvement | Limited workload |
| Paper B | Distributed coordination | Analysis | Behaviour explained | Version-specific |
| Documentation | Configuration | Reference | Supported options | Not experimental |

These entries are placeholders; use real sources in your completed review.

## 33.5 Avoiding Plagiarism

- Cite sources.
- Paraphrase accurately.
- Use quotations only when necessary.
- Separate your observations from published claims.
- Do not claim another person's results as your own.

### Lab 28 — Literature Review

Collect at least five relevant technical sources.

Produce a structured review.

Deliverable:

`research/literature-review.md`

---

# 🧠 CHAPTER 34 — RESEARCH QUESTIONS AND HYPOTHESES

## 34.1 What Is a Research Question?

A research question defines what your investigation aims to answer.

Example:

"How does increasing write concurrency affect tail latency under a fixed Cassandra workload?"

## 34.2 What Is a Hypothesis?

A hypothesis is a testable prediction.

Example:

"Increasing write concurrency beyond the available processing capacity will increase queueing and tail latency."

This is a prediction to test, not an assumed fact.

## 34.3 Independent Variable

The variable deliberately changed.

Example:

Write concurrency.

## 34.4 Dependent Variable

The measured outcome.

Example:

P99 latency.

## 34.5 Controlled Variables

Variables kept consistent.

Examples:

- Hardware.
- Cassandra version.
- Dataset.
- JVM.
- Network.
- Configuration.

## 34.6 Hypothesis Structure

```text
RESEARCH QUESTION
        |
        ▼
TESTABLE PREDICTION
        |
        ▼
INDEPENDENT VARIABLE
        |
        ▼
DEPENDENT VARIABLE
        |
        ▼
CONTROLLED CONDITIONS
        |
        ▼
EXPERIMENT
```

### Lab 29 — Hypothesis Development

Write:

- One research question.
- One primary hypothesis.
- Independent variables.
- Dependent variables.
- Controlled variables.
- Expected observations.

Deliverable:

`research/hypothesis.md`

---

# 🧠 CHAPTER 35 — EXPERIMENTAL DESIGN

## 35.1 What Is an Experiment?

An experiment is a controlled procedure used to investigate a question.

## 35.2 Why Controlled Conditions Matter

Imagine testing two implementations.

Version A runs on a powerful server.

Version B runs on an older laptop.

Can you confidently compare their performance?

No.

Too many variables differ.

## 35.3 Baseline

A baseline is the reference measurement used for comparison.

## 35.4 Experimental Groups

You may compare:

- Existing implementation.
- Modified implementation.

Keep other conditions as consistent as possible.

## 35.5 Repeated Experiments

A single measurement may be misleading.

Repeat experiments to understand variability.

## 35.6 Experimental Record

Document:

- Date.
- Software version.
- Hardware.
- Configuration.
- Workload.
- Dataset.
- Procedure.
- Results.
- Deviations.

## 35.7 Reproducibility

Another engineer should be able to follow your documented process and obtain reasonably comparable results under equivalent conditions.

### Lab 30 — Experiment Design

Create a full experimental plan for your selected research question.

Deliverable:

`research/experimental-design.md`

---

# 🧠 CHAPTER 36 — DISTRIBUTED SYSTEMS RESEARCH METHODS

## 36.1 Why Distributed Systems Are Difficult to Research

Distributed systems introduce additional variables:

- Network latency.
- Partial failure.
- Concurrency.
- Replica behaviour.
- Message ordering.
- Node placement.
- Timing differences.
- Resource contention.

## 36.2 Important Research Areas

### Consistency

Investigate how operations behave under different consistency requirements.

### Availability

Investigate how the system behaves when components become unavailable.

### Replication

Investigate replica placement and synchronisation.

### Coordination

Investigate communication and agreement between components.

### Failure Detection

Investigate how nodes detect suspected failures.

### Storage

Investigate write and read behaviour.

## 36.3 Research Through Failure Injection

Controlled failure injection can help investigate distributed behaviour.

Examples:

- Node interruption.
- Network latency.
- Packet loss.
- Process restart.
- Resource pressure.

Always use an isolated, controlled environment.

## 36.4 Research Safety

Never assume a distributed-system experiment is harmless.

Define:

- Experiment scope.
- Failure boundary.
- Data safety.
- Recovery procedure.
- Abort conditions.

### Lab 31 — Distributed Failure Experiment

Investigate one failure scenario in a disposable Cassandra cluster.

Document:

- Hypothesis.
- Topology.
- Failure injection.
- Observations.
- Recovery.
- Conclusions.

---

# 🧠 CHAPTER 37 — DATA COLLECTION AND STATISTICAL ANALYSIS

## 37.1 Why Data Collection Matters

Research conclusions must be supported by observations.

## 37.2 Data Types

Examples:

- Latency measurements.
- Throughput.
- CPU usage.
- Memory.
- Disk I/O.
- Network traffic.
- Error counts.
- Thread activity.

## 37.3 Descriptive Statistics

Study:

- Mean.
- Median.
- Minimum.
- Maximum.
- Standard deviation.
- Percentiles.

## 37.4 Mean vs Median

Imagine these measurements:

```text
5 ms
6 ms
5 ms
7 ms
100 ms
```

The mean is influenced by the large observation.

The median better represents the middle observation.

Both may be useful, but they answer different questions.

## 37.5 Variance

Variance describes how widely observations differ from their mean.

High variability may indicate unstable measurements or changing system conditions.

## 37.6 Statistical Caution

Do not overstate conclusions from small datasets.

Consider:

- Sample size.
- Measurement noise.
- Outliers.
- Repeated trials.
- Confidence intervals.
- Experimental independence.

## 37.7 Visualisation

Useful graphs:

- Time-series plots.
- Histograms.
- Box plots.
- Throughput comparisons.
- Latency percentiles.
- Resource utilisation charts.

### Lab 32 — Research Data Analysis

Collect benchmark data and produce:

- Summary statistics.
- Latency distribution.
- Throughput comparison.
- Variability analysis.
- Technical interpretation.

Deliverable:

`research/data-analysis/`

---

# 🧠 CHAPTER 38 — BUILDING AN INDEPENDENT PROTOTYPE

## 38.1 What Is a Prototype?

A prototype is an early implementation used to explore or validate an idea.

It does not necessarily need to be production-ready.

## 38.2 Why Build Prototypes?

A prototype helps answer:

- Is the idea technically feasible?
- Does it solve the identified problem?
- What limitations appear?
- Which design assumptions fail?

## 38.3 Example Prototype Ideas

### Prototype A — Cassandra Workload Analysis Tool

Collect workload characteristics and produce an analysis report.

### Prototype B — SSTable Research Explorer

Inspect selected SSTable metadata and visualise relevant information.

### Prototype C — Benchmark Comparison Framework

Compare performance measurements across controlled experiments.

### Prototype D — Cluster Failure Behaviour Simulator

Model selected failure scenarios and their expected effects.

### Prototype E — Source Architecture Explorer

Create an interactive map of selected source components and relationships.

### Prototype F — Cassandra Diagnostic Report Generator

Combine diagnostic inputs into a structured technical report.

## 38.4 Prototype Quality

A research prototype should have:

- Clear scope.
- Defined assumptions.
- Reproducible execution.
- Tests.
- Documentation.
- Known limitations.

### Lab 33 — Independent Prototype

Build a prototype addressing your selected research problem.

Deliverable:

`prototype/`

---

# 🧠 CHAPTER 39 — RESEARCH VALIDATION AND REPRODUCIBILITY

## 39.1 What Is Validation?

Validation evaluates whether your implementation or research findings actually support the intended claim.

## 39.2 Why Validation Matters

Imagine your prototype claims:

"Latency improved by 25%."

You must establish:

- What was measured?
- Which baseline was used?
- Were conditions equivalent?
- Was the result repeatable?
- Was correctness preserved?

## 39.3 Validation Methods

- Unit tests.
- Integration tests.
- Repeated benchmarks.
- Comparative experiments.
- Failure testing.
- Independent reproduction.

## 39.4 Reproducibility Package

Include:

```text
reproducibility/
│
├── README.md
├── environment.md
├── versions.md
├── configuration/
├── scripts/
├── datasets/
├── benchmark-commands.md
├── raw-results/
└── analysis/
```

Do not publish secrets or confidential datasets.

## 39.5 Negative Results

An experiment that fails to support your hypothesis can still be valuable.

A good research report explains what happened rather than changing the conclusion to make the experiment look successful.

### Lab 34 — Reproducibility Review

Ask another person to follow your documented experiment.

Record:

- Missing instructions.
- Environment differences.
- Reproduction success.
- Result differences.
- Improvements required.

---

# 🧠 CHAPTER 40 — WRITING A TECHNICAL RESEARCH PAPER

## 40.1 Why Technical Writing?

Research becomes useful when others can understand and evaluate it.

## 40.2 Standard Structure

### Title

Clearly identifies the subject.

### Abstract

Summarises the problem, method and findings.

### Introduction

Explains the background and motivation.

### Related Work

Discusses existing research.

### Problem Statement

Defines the problem.

### Methodology

Explains the investigation.

### Implementation

Describes the prototype or technical changes.

### Experiments

Documents the evaluation.

### Results

Presents observations.

### Discussion

Interprets findings.

### Limitations

Explains what the work does not establish.

### Conclusion

Summarises the contribution.

### References

Lists the sources used.

## 40.3 Writing Rules

- Use precise language.
- Separate evidence from opinion.
- Cite external material.
- Include reproducible methods.
- Explain limitations.
- Avoid unsupported performance claims.

### Lab 35 — Research Paper Draft

Prepare a technical research report based on your capstone.

Deliverable:

`paper/research-paper.md`

---

# 🧠 CHAPTER 41 — PRESENTATION AND RESEARCH DEFENCE

## 41.1 What Is Research Defence?

Research defence is the process of explaining and justifying your work before technical reviewers.

You must demonstrate:

- Understanding.
- Evidence.
- Methodology.
- Correctness.
- Limitations.
- Independent reasoning.

## 41.2 Questions You Should Be Able to Answer

1. Why did you choose this problem?
2. What was already known?
3. What is your research question?
4. What was your hypothesis?
5. How did you design the experiment?
6. Which variables did you control?
7. How did you measure performance?
8. How did you validate results?
9. What are the limitations?
10. What would you investigate next?

## 41.3 Presentation Structure

```text
PROBLEM
   |
   ▼
BACKGROUND
   |
   ▼
RESEARCH QUESTION
   |
   ▼
METHODOLOGY
   |
   ▼
IMPLEMENTATION
   |
   ▼
EXPERIMENTS
   |
   ▼
RESULTS
   |
   ▼
CONCLUSION
```

### Lab 36 — Research Defence

Prepare a presentation and defend your project before another engineer or reviewer.

Deliverable:

`presentation/research-defence.md`

---

# 🏆 42 — FINAL LEVEL 06 CAPSTONE

# PROJECT: INDEPENDENT APACHE CASSANDRA ENGINEERING AND RESEARCH INITIATIVE

This is the final project of the entire Cassandra learning roadmap.

## 42.1 Mission

Identify a meaningful technical problem related to Cassandra.

Investigate it.

Understand the relevant implementation.

Develop a solution or prototype.

Evaluate it using reproducible experiments.

Publish your findings.

Where appropriate, contribute the improvement to the Apache Cassandra project.

## 42.2 Research Directions

Choose one major direction.

### Track A — Storage Engine Innovation

Possible subjects:

- SSTable reading.
- Compaction behaviour.
- Storage efficiency.
- Memory allocation.
- Read-path optimisation.

### Track B — Distributed Systems Engineering

Possible subjects:

- Replication.
- Consistency.
- Failure detection.
- Coordination.
- Network behaviour.

### Track C — Performance Engineering

Possible subjects:

- Tail latency.
- Throughput.
- CPU utilisation.
- JVM memory.
- Thread contention.
- Benchmarking methodology.

### Track D — Developer and Operations Tooling

Possible subjects:

- Diagnostic automation.
- Source navigation.
- Monitoring analysis.
- Backup verification.
- Recovery tooling.
- Developer productivity.

### Track E — Testing and Reliability

Possible subjects:

- Regression testing.
- Failure injection.
- Reproducibility.
- Test coverage.
- Reliability experiments.

## 42.3 Project Architecture

```text
              RESEARCH INITIATIVE
                       |
          ┌────────────┼────────────┐
          |            |            |
          ▼            ▼            ▼
       RESEARCH    IMPLEMENTATION  EVALUATION
          |            |            |
          ▼            ▼            ▼
      LITERATURE    PROTOTYPE     EXPERIMENTS
          |            |            |
          └────────────┼────────────┘
                       |
                       ▼
                  VALIDATION
                       |
                       ▼
                 DOCUMENTATION
                       |
                       ▼
                 PUBLICATION
                       |
                       ▼
              OPEN-SOURCE REVIEW
```

## 42.4 Recommended Repository Structure

```text
cassandra-independent-research/
│
├── README.md
│
├── problem/
│   ├── problem-statement.md
│   └── research-questions.md
│
├── literature/
│   ├── papers/
│   ├── technical-docs/
│   └── literature-review.md
│
├── architecture/
│   ├── source-analysis.md
│   ├── execution-flow.md
│   └── diagrams/
│
├── implementation/
│   ├── prototype/
│   ├── source-changes/
│   └── tests/
│
├── experiments/
│   ├── methodology.md
│   ├── configurations/
│   ├── scripts/
│   └── results/
│
├── benchmarks/
│   ├── baseline/
│   └── candidate/
│
├── analysis/
│   ├── statistics/
│   ├── visualisations/
│   └── interpretation.md
│
├── documentation/
│   ├── limitations.md
│   ├── reproducibility.md
│   └── technical-notes.md
│
├── paper/
│   └── research-paper.md
│
├── presentation/
│   └── research-defence.md
│
└── references/
    └── bibliography.md
```

## 42.5 Final Project Deliverables

1. Research problem statement.
2. Literature review.
3. Research questions.
4. Hypothesis.
5. Source-code investigation.
6. Architecture documentation.
7. Experimental methodology.
8. Prototype or implementation.
9. Automated tests.
10. Baseline benchmark.
11. Experimental results.
12. Statistical analysis.
13. Technical report.
14. Reproducibility package.
15. Research presentation.
16. Final engineering demonstration.

## 42.6 Acceptance Criteria

- [ ] Problem is clearly defined.
- [ ] Existing work is reviewed.
- [ ] Research question is testable.
- [ ] Hypothesis is documented.
- [ ] Relevant source code is analysed.
- [ ] Prototype is implemented.
- [ ] Tests are available.
- [ ] Baseline is measured.
- [ ] Experiments are reproducible.
- [ ] Results are analysed.
- [ ] Limitations are documented.
- [ ] Technical report is complete.
- [ ] Project is demonstrated.
- [ ] Future research directions are identified.

---

# 🎤 43 — ADVANCED INTERVIEW AND RESEARCH QUESTIONS

## Source Architecture

**Q1. Why is source-code exploration important?**

It helps engineers understand implementation behaviour, investigate bugs and evaluate architectural decisions.

**Q2. What is a coordinator in Cassandra?**

A node handling a particular client request and coordinating the required replica interactions.

**Q3. Is a Cassandra coordinator a permanent master?**

No. Cassandra is peer-to-peer, and different nodes can coordinate different requests.

**Q4. What is a call stack?**

A representation of active method calls during program execution.

**Q5. What is serialization?**

Converting structured data into a representation suitable for transmission or storage.

**Q6. What is backpressure?**

A mechanism or design approach used to control incoming work when downstream processing capacity is limited.

**Q7. What is the role of a Memtable?**

It holds recent writes in memory before they are flushed to SSTables.

**Q8. What is the Commit Log?**

A durable write record used as part of Cassandra's write durability and recovery mechanisms.

**Q9. What is an SSTable?**

An immutable on-disk storage structure used by Cassandra.

**Q10. What is the Phi Accrual Failure Detector?**

A failure detector that calculates a suspicion level based on observed heartbeat timing.

## Debugging and Performance

**Q11. What is a thread dump?**

A snapshot of JVM thread states and stack traces.

**Q12. What is a heap dump?**

A snapshot of Java heap objects and their references.

**Q13. What is a memory leak?**

Unnecessary memory retention that prevents memory from being reclaimed.

**Q14. What is CPU profiling?**

Collecting execution information to identify CPU hotspots.

**Q15. What is a flame graph?**

A visualisation of aggregated stack-trace samples.

**Q16. Why is P99 important?**

It describes tail latency and helps reveal slow requests hidden by averages.

**Q17. What is a performance regression?**

A change that makes measured performance worse under comparable conditions.

**Q18. What is benchmarking?**

Measuring system performance under a defined methodology and workload.

**Q19. Why should benchmarks be repeated?**

To understand variability and avoid relying on a potentially misleading single measurement.

**Q20. What is JMH?**

Java Microbenchmark Harness, a framework for JVM microbenchmarking.

## Open Source

**Q21. What is a pull request?**

A proposal to merge changes into a repository after review.

**Q22. Why write a regression test?**

To protect against the recurrence of previously identified incorrect behaviour.

**Q23. What is a minimal reproduction?**

A small test case that demonstrates a reported problem with unnecessary complexity removed.

**Q24. Why is code review important?**

It helps identify correctness, design, maintainability and testing issues.

**Q25. Is every open-source contribution code?**

No. Documentation, testing, issue reproduction and technical research can also be contributions.

## Research

**Q26. What is a hypothesis?**

A testable prediction about an expected outcome.

**Q27. What is a baseline?**

A reference measurement used for comparison.

**Q28. What is a controlled variable?**

A factor kept consistent during an experiment.

**Q29. What is reproducibility?**

The ability to repeat an investigation using documented procedures and obtain reasonably comparable findings under equivalent conditions.

**Q30. What is a literature review?**

A structured examination of existing research and technical knowledge.

**Q31. Why document limitations?**

To communicate what the evidence does not establish.

**Q32. What is statistical variability?**

Differences among observations that may arise from natural variation or measurement conditions.

**Q33. What is independent research?**

Research conducted by an investigator who defines and executes the investigation with appropriate methodological independence.

**Q34. Can negative experimental results be valuable?**

Yes. They can reject a hypothesis, expose limitations and guide future investigation.

**Q35. What is an engineering prototype?**

An early implementation used to explore or validate a technical idea.

**Q36. What is a research contribution?**

New evidence, an explanation, a validated implementation or an improvement that advances technical understanding.

---

# 💻 44 — PROGRAMMING AND ENGINEERING CHALLENGES

## Challenge 01 — Source Code Explorer

Build a tool that:

- Scans Java files.
- Identifies classes.
- Lists methods.
- Produces a package summary.
- Generates a source architecture report.

## Challenge 02 — Call Graph Explorer

Create a simplified tool that extracts method relationships from a controlled Java project.

## Challenge 03 — Thread Dump Analyser

Build a parser that:

- Identifies thread states.
- Counts blocked threads.
- Finds repeated stack frames.
- Generates a report.

## Challenge 04 — Heap Analysis Reporter

Process exported heap-analysis information and summarise object populations and retained memory.

## Challenge 05 — Benchmark Comparison Tool

Compare two benchmark datasets.

Calculate:

- Throughput difference.
- Median latency difference.
- P95 difference.
- P99 difference.
- Variability.

## Challenge 06 — Regression Detector

Build a tool that compares benchmark results with a stored baseline.

Use configurable thresholds and report possible regressions.

## Challenge 07 — Cassandra Issue Tracker

Build a small application that stores:

- Issue ID.
- Title.
- Version.
- Severity.
- Reproduction status.
- Investigation status.
- Proposed fix.

## Challenge 08 — Reproduction Environment Manager

Build scripts that document and validate:

- Java version.
- Cassandra version.
- Configuration.
- Dependencies.
- Workload.

## Challenge 09 — Research Result Visualiser

Create charts from benchmark datasets.

Include:

- Latency distributions.
- Throughput.
- CPU.
- Memory.

## Challenge 10 — Research Report Generator

Generate a Markdown report from experiment metadata and measured results.

---

# 📝 45 — FINAL KNOWLEDGE ASSESSMENT

## MCQ 01

What is source-code exploration primarily used for?

A. Only changing colours in the application.

B. Understanding implementation and internal behaviour.

C. Increasing database storage automatically.

D. Replacing all tests.

**Answer: B**

## MCQ 02

What is a call stack?

A. Database backup.

B. Active method-call sequence.

C. Network topology.

D. Storage index.

**Answer: B**

## MCQ 03

Which Java tool can generate thread information?

A. jcmd.

B. CQLSH.

C. nodetool only.

D. Git.

**Answer: A**

## MCQ 04

What does a heap dump help investigate?

A. Network routing only.

B. JVM heap objects and memory retention.

C. Database schema only.

D. DNS configuration.

**Answer: B**

## MCQ 05

What does a CPU profiler help identify?

A. Source-code license.

B. Execution hotspots.

C. Database credentials.

D. Backup retention.

**Answer: B**

## MCQ 06

What is a performance baseline?

A. A reference measurement.

B. A database password.

C. A source-code branch.

D. A network port.

**Answer: A**

## MCQ 07

What does P99 represent?

A. The average of all requests.

B. A latency percentile.

C. The maximum CPU usage.

D. Number of replicas.

**Answer: B**

## MCQ 08

Why should a benchmark control hardware and workload?

A. To make results more comparable.

B. To remove all tests.

C. To increase source-code size.

D. To hide performance differences.

**Answer: A**

## MCQ 09

What is a regression test?

A. A test intended to detect previously fixed behaviour breaking again.

B. A test that deletes all data.

C. A performance graph.

D. A deployment script.

**Answer: A**

## MCQ 10

What is a pull request?

A. A proposed repository change.

B. A Cassandra consistency level.

C. A JVM memory area.

D. A backup file.

**Answer: A**

## MCQ 11

What is a research hypothesis?

A. A testable prediction.

B. A guaranteed result.

C. A source-code licence.

D. A random opinion.

**Answer: A**

## MCQ 12

What is a literature review?

A. A source-code compilation.

B. A structured study of existing research.

C. A database snapshot.

D. A benchmark command.

**Answer: B**

## MCQ 13

Why repeat experiments?

A. To understand variability.

B. To avoid documenting results.

C. To guarantee a preferred result.

D. To eliminate all uncertainty.

**Answer: A**

## MCQ 14

What is reproducibility?

A. Repeating an investigation using documented methods.

B. Deleting previous results.

C. Changing all experimental variables.

D. Avoiding independent validation.

**Answer: A**

## MCQ 15

Can negative results be valuable?

A. No.

B. Yes, when they provide useful evidence.

C. Only if hidden.

D. Only when published without methodology.

**Answer: B**

---

# 📚 46 — OFFICIAL DOCUMENTATION AND RESEARCH RESOURCES

Use documentation matching the exact Cassandra branch and Java version being investigated.

## Apache Cassandra

- Official documentation: https://cassandra.apache.org/doc/latest/
- Source repository: https://github.com/apache/cassandra
- Apache Cassandra issue tracker: https://issues.apache.org/jira/projects/CASSANDRA
- Apache Cassandra developer information: https://cassandra.apache.org/_/development.html

## Java and JVM

- OpenJDK: https://openjdk.org/
- Java documentation: https://docs.oracle.com/en/java/
- Java Virtual Machine Specification: https://docs.oracle.com/javase/specs/jvms/se21/html/
- Java Flight Recorder: https://docs.oracle.com/en/java/javase/21/jfapi/
- Java Mission Control: https://www.oracle.com/java/technologies/jdk-mission-control.html

## Debugging and Profiling

- async-profiler: https://github.com/async-profiler/async-profiler
- Eclipse Memory Analyzer: https://eclipse.dev/mat/
- VisualVM: https://visualvm.github.io/
- JMH: https://github.com/openjdk/jmh

## Benchmarking

- YCSB: https://github.com/brianfrankcooper/YCSB
- Apache Cassandra repository and tooling: https://github.com/apache/cassandra

## Open Source

- Apache Software Foundation: https://www.apache.org/
- Apache Contributor Guide: https://www.apache.org/dev/
- Git documentation: https://git-scm.com/doc
- GitHub documentation: https://docs.github.com/

## Research

- Google Scholar: https://scholar.google.com/
- arXiv: https://arxiv.org/
- ACM Digital Library: https://dl.acm.org/
- IEEE Xplore: https://ieeexplore.ieee.org/

---

# 🧭 47 — COMPLETE LEVEL 06 LABORATORY TRACK

| Lab | Subject | Deliverable |
|---|---|---|
| 01 | Repository archaeology | Repository history investigation |
| 02 | Source tree mapping | Source tree map |
| 03 | Java foundations | Java source engineering lab |
| 04 | Startup investigation | Startup flow |
| 05 | Request execution | Read request trace |
| 06 | Messaging internals | Messaging research |
| 07 | Concurrency | Concurrency lab |
| 08 | Storage source mapping | Storage engine map |
| 09 | Consistency implementation | Consistency research |
| 10 | Failure detection | Failure detection research |
| 11 | JVM memory | Memory analysis |
| 12 | Test architecture | Test architecture report |
| 13 | IDE debugging | Debugging lab |
| 14 | Thread dump analysis | Thread dump report |
| 15 | Heap analysis | Heap report |
| 16 | CPU profiling | CPU profile report |
| 17 | Garbage collection | GC analysis |
| 18 | Network and I/O | Network/I/O report |
| 19 | Benchmark baseline | Benchmark report |
| 20 | Regression analysis | Regression report |
| 21 | Issue investigation | Issue report |
| 22 | Patch development | Patch package |
| 23 | Open-source contribution | Contribution package |
| 24 | CI analysis | CI report |
| 25 | Optimisation | Performance experiment |
| 26 | Code review | Review report |
| 27 | Problem discovery | Research problem list |
| 28 | Literature review | Literature review |
| 29 | Hypothesis | Hypothesis document |
| 30 | Experimental design | Experiment plan |
| 31 | Distributed failure research | Failure experiment |
| 32 | Statistical analysis | Research data report |
| 33 | Prototype development | Prototype |
| 34 | Reproducibility | Reproduction review |
| 35 | Technical paper | Research paper |
| 36 | Research defence | Presentation |

---

# 🏁 48 — FINAL LEVEL COMPLETION CHECKLIST

## Module 01 — Source Architecture

- [ ] Understand open-source engineering.
- [ ] Explore Cassandra repository.
- [ ] Understand Git workflows.
- [ ] Understand Java architecture.
- [ ] Explore Cassandra startup.
- [ ] Trace request execution.
- [ ] Investigate networking.
- [ ] Understand messaging.
- [ ] Investigate concurrency.
- [ ] Explore storage implementation.
- [ ] Investigate replication.
- [ ] Understand failure detection.
- [ ] Explore JVM memory.
- [ ] Investigate test architecture.
- [ ] Complete source architecture capstone.

## Module 02 — Debugging and Open Source

- [ ] Understand advanced debugging.
- [ ] Use an IDE debugger.
- [ ] Analyse thread dumps.
- [ ] Analyse heap dumps.
- [ ] Perform CPU profiling.
- [ ] Investigate garbage collection.
- [ ] Debug network and storage issues.
- [ ] Establish benchmarks.
- [ ] Investigate performance regressions.
- [ ] Explore Cassandra issues.
- [ ] Build a patch.
- [ ] Understand CI.
- [ ] Participate in code review.
- [ ] Prepare an open-source contribution.
- [ ] Complete debugging and performance capstone.

## Module 03 — Independent Research

- [ ] Identify a research problem.
- [ ] Conduct literature review.
- [ ] Define research questions.
- [ ] Form hypotheses.
- [ ] Design experiments.
- [ ] Investigate distributed-system behaviour.
- [ ] Collect data.
- [ ] Analyse statistics.
- [ ] Build a prototype.
- [ ] Validate results.
- [ ] Document limitations.
- [ ] Prepare a research paper.
- [ ] Prepare a presentation.
- [ ] Defend the research.
- [ ] Complete independent innovation capstone.

---

# 🏆 49 — THE COMPLETE CASSANDRA LEARNING JOURNEY

Let's look at the full roadmap one last time.

```text
                   APACHE CASSANDRA
                 DATABASE ENGINEERING
                          |
                          |
              ┌───────────┴───────────┐
              |                      |
              ▼                      |
          LEVEL 01                   |
          UNDERSTAND                 |
              |                      |
              ▼                      |
          LEVEL 02                   |
          IMPLEMENT                  |
              |                      |
              ▼                      |
          LEVEL 03                   |
          ENGINEER                   |
              |                      |
              ▼                      |
          LEVEL 04                   |
          EVALUATE                   |
              |                      |
              ▼                      |
          LEVEL 05                   |
          OPERATE                    |
              |                      |
              ▼                      |
          LEVEL 06                   |
          INNOVATE                   |
              |                      |
              ▼                      |
       INDEPENDENT ENGINEERING
              |
              ▼
       OPEN-SOURCE CONTRIBUTION
              |
              ▼
        TECHNICAL RESEARCH
              |
              ▼
       DISTRIBUTED SYSTEMS
          ENGINEERING
```

## All Six Levels

| Level | Name | Primary Objective |
|---|---|---|
| 01 | Understand | Learn database and Cassandra foundations |
| 02 | Implement | Build Cassandra-backed applications |
| 03 | Engineer | Understand distributed database internals |
| 04 | Evaluate | Make evidence-based architecture decisions |
| 05 | Operate | Deploy, monitor, secure and recover Cassandra |
| 06 | Innovate | Research, debug, improve and contribute to Cassandra |

## Level 06 Final Outcomes

| Domain | Expected Capability |
|---|---|
| Source Code | Navigate and understand implementation |
| Architecture | Explain internal execution |
| Debugging | Investigate complex failures |
| Profiling | Analyse CPU and memory |
| Performance | Conduct controlled benchmarks |
| Testing | Build meaningful regression tests |
| Open Source | Prepare and contribute patches |
| Research | Form and test hypotheses |
| Innovation | Develop independent prototypes |
| Communication | Publish technical findings |

---

# ❤️ 50 — A FINAL MESSAGE BEFORE THE END

Let's take a moment.

At the beginning of this roadmap, you were learning what a database was.

Then you explored:

- How databases store information.
- How Cassandra distributes data.
- How applications communicate with it.
- How replicas maintain data.
- How consistency works.
- How storage engines operate.
- How to compare database technologies.
- How to deploy clusters.
- How to monitor performance.
- How to secure production systems.
- How to recover from failures.

And now...

You are learning how to investigate the implementation itself.

That's a significant change in engineering maturity.

```text
                  THE JOURNEY

          👶 LEARN THE CONCEPT
                   |
                   ▼
          🧑‍💻 BUILD THE SYSTEM
                   |
                   ▼
          🧠 UNDERSTAND THE DESIGN
                   |
                   ▼
          🔍 INVESTIGATE THE FAILURE
                   |
                   ▼
          🛠️ IMPROVE THE IMPLEMENTATION
                   |
                   ▼
          🔬 TEST YOUR HYPOTHESIS
                   |
                   ▼
          🌍 CONTRIBUTE TO OPEN SOURCE
                   |
                   ▼
          🚀 CREATE SOMETHING NEW
```

Remember these principles:

1. Never confuse reading source code with understanding source code.
2. Never confuse a passing test with complete correctness.
3. Never confuse one benchmark result with scientific evidence.
4. Never optimise without identifying a measurable bottleneck.
5. Never submit a patch without understanding its impact.
6. Never claim research findings beyond what your evidence supports.
7. Never hide experimental limitations.
8. Always document how another engineer can reproduce your work.

And most importantly:

**You do not need to know everything before beginning research. You need to know how to investigate what you do not know.**

That's what independent engineering is about. ❤️

---

# 🎓 LEVEL 06 — COMPLETE

**Level:** 06 — INNOVATE

**Total Modules:** 03

**Module 01:** Cassandra Source Architecture and Independent Technical Research.

**Module 02:** Advanced Debugging, Performance Research and Open Source.

**Module 03:** Independent Research and Innovation Capstone.

**Final Capstone:** Independent Apache Cassandra Engineering and Research Initiative.

**Expected Engineering Outcome:**

The ability to independently explore Cassandra's source code, investigate complex technical problems, develop and validate improvements, contribute to open source and conduct reproducible engineering research.

# 🏆 END OF LEVEL 06

# 🎉 END OF THE APACHE CASSANDRA SIX-LEVEL LEARNING ROADMAP

**UNDERSTAND → IMPLEMENT → ENGINEER → EVALUATE → OPERATE → INNOVATE**

From learning the database...

To understanding how the database itself is built. 🚀
