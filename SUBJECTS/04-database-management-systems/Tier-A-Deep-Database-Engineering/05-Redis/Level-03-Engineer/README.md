# 🔴 REDIS LEVEL 03 — ENGINEER
## Deep Internals · Memory Engineering · Persistence · Distributed Redis

> 🧠 **Level Mission:** Redis ko sirf use nahi karna — Redis ke internal mechanisms ko understand, inspect, benchmark, debug aur engineer karna.

Welcome to Redis Level 03! 🚀

Ab tak tum Redis ke user the.

Ab tum Redis ke engineer banne wale ho. 😎

Level 01 mein tumne Redis ke fundamentals, architecture, memory aur data structures samjhe.

Level 02 mein tumne Redis ko real applications ke saath integrate kiya — caching, rate limiting, sessions, queues, Streams, background workers aur application architecture.

Lekin ab ek interesting question:

**Redis ke andar actually hota kya hai?**

- Jab tum `SET user:1 Aman` execute karte ho, Redis internally kya karta hai?
- Redis memory mein data ko kaise organise karta hai?
- Redis itni fast performance kaise achieve karta hai?
- Redis crash ho jaye toh data recover kaise hota hai?
- Ek Redis server doosre Redis server ko data kaise replicate karta hai?
- Primary server fail ho jaye toh replica primary kaise banta hai?
- Redis Cluster data ko multiple nodes mein kaise distribute karta hai?
- Network failure ke time distributed Redis consistency kaise maintain karta hai?

In sab questions ka engineering-level answer isi level mein milega.

---

# 🗺️ 1. REDIS MASTERY ROADMAP

Redis ka complete learning journey six levels mein divided hai.

```text
                    REDIS MASTERY JOURNEY
                             │
              ┌──────────────┴──────────────┐
              │                             │
        L01 — UNDERSTAND              L02 — IMPLEMENT
        Redis Fundamentals            Application Engineering
              │                             │
              └──────────────┬──────────────┘
                             │
                       L03 — ENGINEER
                    Redis Internal Systems
                             │
              ┌──────────────┼──────────────┐
              │              │              │
          M01              M02             M03
       Internals         Memory &       Distributed
       & Source          Persistence      Systems
              │              │              │
              └──────────────┼──────────────┘
                             │
                       L04 — EVALUATE
                    Database Evaluation
                             │
                       L05 — OPERATE
                    Production Operations
                             │
                       L06 — INNOVATE
                    Advanced Innovation
```

### Six mastery levels

| Level | Name | Main Objective |
|---|---|---|
| L01 | Understand | Redis fundamentals and internal concepts |
| L02 | Implement | Build Redis-powered applications |
| L03 | Engineer | Understand internals and distributed mechanisms |
| L04 | Evaluate | Compare databases, architectures and trade-offs |
| L05 | Operate | Production operations and reliability |
| L06 | Innovate | Advanced systems, extensions and research |

**Current destination: L03 — ENGINEER.**

---

# 🎯 2. WHAT WILL YOU LEARN?

At the end of Level 03, you should be able to:

1. Trace a Redis command through its internal execution lifecycle.
2. Understand Redis server architecture and source-code organisation.
3. Explain event loops and non-blocking I/O.
4. Understand command parsing and RESP protocol communication.
5. Investigate Redis memory consumption.
6. Understand object encoding and memory-efficient representations.
7. Explain expiration and eviction mechanisms.
8. Understand RDB snapshots and AOF persistence.
9. Investigate recovery and persistence trade-offs.
10. Benchmark Redis performance scientifically.
11. Understand replication and replication backlogs.
12. Explain Redis Sentinel and automatic failover.
13. Understand Redis Cluster architecture and hash slots.
14. Investigate consistency and network partition scenarios.
15. Build multi-node Redis environments.
16. Diagnose replication lag and distributed failures.
17. Understand the limitations of Redis distributed architecture.

This is not just an academic checklist.

These are concepts used by backend engineers, database engineers, infrastructure engineers and distributed-systems developers.

---

# 📚 3. LEVEL 03 MODULE STRUCTURE

| Module | Title | Main Focus | Implementation Target |
|---|---|---|---:|
| M01 | Redis Internal Architecture & Source Engineering | Server internals, event loop, command execution, source research | 3,000+ LOC |
| M02 | Memory Engineering, Persistence & Performance Internals | Memory, encoding, expiration, eviction, RDB, AOF, benchmarking | 3,000+ LOC |
| M03 | Distributed Redis Engineering | Replication, Sentinel, Cluster, failover, consistency, recovery | 3,000+ LOC |
| **Total** | **Redis Level 03** | **Deep Redis Engineering** | **9,000+ LOC** |

⚠️ LOC means meaningful implementation code, tests, utilities and engineering tools.

It does NOT mean writing 9,000 lines of comments or repeating the same boilerplate.

These are implementation targets, not claims that the code has already been written or tested.

---

# 🧩 MODULE 01 — REDIS INTERNAL ARCHITECTURE & SOURCE ENGINEERING

## Mission

Understand how Redis works internally, from the moment a client sends a command until the server executes it and returns a response.

Imagine Redis as a restaurant.

🍔 Client = Customer  
📝 Command = Order  
🚪 Network = Restaurant entrance  
👨‍🍳 Redis command executor = Chef  
🧠 Redis memory = Kitchen storage  
📦 Response = Prepared food

You send an order.

The restaurant receives it, understands it, processes it and returns the result.

Redis follows a similar lifecycle.

```text
          CLIENT APPLICATION
                  │
                  │ Redis Command
                  ▼
             TCP CONNECTION
                  │
                  ▼
            SOCKET HANDLING
                  │
                  ▼
             EVENT LOOP
                  │
                  ▼
          COMMAND PARSING
                  │
                  ▼
          COMMAND DISPATCH
                  │
                  ▼
          COMMAND EXECUTION
                  │
                  ▼
             REDIS DATA
                  │
                  ▼
          RESPONSE GENERATION
                  │
                  ▼
               CLIENT
```

Now let's investigate every component.

---

## M01.01 — Redis Server Architecture

### 1. What is a Redis server?

A Redis server is a running program that accepts client requests, processes commands and manages in-memory data.

Example:

```bash
redis-server
```

This command starts the Redis server using its default configuration.

A client can connect using:

```bash
redis-cli
```

Then execute:

```redis
SET student:name Aman
GET student:name
```

But internally, these simple commands involve multiple components.

### 2. Server-side components

Study the responsibilities of:

- Server process
- Client connections
- Networking layer
- Event loop
- Command table
- Command execution layer
- Database/keyspace management
- Memory allocator
- Persistence subsystem
- Replication subsystem
- Background threads
- Configuration subsystem

### 3. Redis process model

Understand:

- Process vs thread
- Main thread responsibilities
- Background I/O threads
- Background persistence operations
- Operating-system scheduling
- Context switching
- CPU utilisation

Important distinction:

Redis is commonly described as single-threaded because its core command execution is primarily handled by one main thread.

However, modern Redis versions can use additional threads for selected networking and background operations.

Do not simplify this into the incorrect statement that Redis never uses threads.

### 4. Source-code investigation

Study the official Redis source repository.

Repository:

https://github.com/redis/redis

Learn how to navigate:

- `src/`
- Server initialization code
- Networking implementation
- Command implementation
- Data structure implementation
- Persistence implementation
- Replication implementation
- Cluster implementation
- Tests and documentation

**Important:** Source filenames and implementation details can change between Redis releases. Always inspect the source corresponding to the Redis version you are studying.

### Practical lab

Create a source investigation notebook.

For each component, record:

```text
Component:
Source file:
Main responsibility:
Important functions:
Input:
Output:
Dependencies:
Related components:
Experiment:
Observed behaviour:
```

Do not just read source code passively.

Trace real execution paths.

---

## M01.02 — Redis Event Loop and Non-Blocking I/O

### First understand the problem

Imagine 100 students asking one teacher questions.

A traditional approach might be:

1. Student asks a question.
2. Teacher waits for the student to finish.
3. Teacher answers.
4. Teacher accepts another question.

This creates unnecessary waiting.

Now imagine the teacher receives questions, tracks which students need attention and handles whichever interaction is ready.

That is closer to event-driven programming.

### What is an event loop?

An event loop continuously checks for events and processes work when it becomes ready.

Typical events include:

- New client connection
- Incoming client data
- Writable network socket
- Timer event
- Connection closure

Simplified illustration:

```text
              EVENT LOOP
                   │
                   ▼
            CHECK READY EVENTS
                   │
          ┌────────┼────────┐
          │        │        │
       Client A  Client B  Client C
          │        │        │
          ▼        ▼        ▼
        READ     WRITE    PROCESS
          │        │        │
          └────────┼────────┘
                   │
                   ▼
              NEXT CYCLE
```

### Topics to master

1. Blocking I/O
2. Non-blocking I/O
3. Synchronous vs asynchronous execution
4. Event-driven architecture
5. File descriptors
6. Socket readiness
7. Read events
8. Write events
9. Event registration
10. Timers
11. Event-loop scheduling
12. Head-of-line blocking

### Why does non-blocking I/O matter?

Suppose one client sends a request.

If the server blocks while waiting for that client's network operation, other clients may experience unnecessary delays.

Non-blocking I/O allows the server to manage multiple connections without waiting synchronously on every socket operation.

### Practical experiment

Create a Python TCP server.

Version A:

- Blocking socket
- Sequential client handling

Version B:

- Non-blocking sockets
- Event-based connection management

Version C:

- Multiple concurrent clients
- Response latency measurement

Compare:

| Metric | Blocking server | Non-blocking server |
|---|---|---|
| Concurrent clients | Limited by design | Better connection handling |
| Waiting behaviour | Can block | Uses readiness events |
| Complexity | Lower | Higher |
| Resource management | Simple initially | Requires careful lifecycle handling |

Do not assume non-blocking automatically means faster in every situation.

Measure actual behaviour.

---

## M01.03 — Redis Command Execution Lifecycle

This is one of the most important topics in Level 03.

Let's investigate:

```redis
SET user:1 Aman
```

### Step 1 — Client sends command

The client sends the command over its connection.

Redis clients generally communicate using RESP.

### Step 2 — Network layer receives data

The server receives bytes through the client socket.

### Step 3 — Protocol parsing

Redis interprets the incoming bytes and identifies command arguments.

### Step 4 — Command lookup

Redis identifies the command implementation associated with `SET`.

### Step 5 — Command validation

The server checks relevant conditions:

- Correct number of arguments
- Valid options
- Appropriate command permissions
- Applicable command restrictions

### Step 6 — Command execution

The command implementation performs the requested operation.

### Step 7 — Data modification

The key and value are stored in Redis's database structures.

### Step 8 — Response generation

Redis prepares a RESP response.

### Step 9 — Response transmission

The response is sent to the client.

```text
       SET user:1 Aman
                │
                ▼
          RECEIVE BYTES
                │
                ▼
           PARSE RESP
                │
                ▼
         IDENTIFY COMMAND
                │
                ▼
          VALIDATE INPUT
                │
                ▼
          EXECUTE COMMAND
                │
                ▼
           UPDATE DATA
                │
                ▼
          BUILD RESPONSE
                │
                ▼
          SEND TO CLIENT
```

### Concepts to study

- Command registration
- Command metadata
- Command table
- Argument parsing
- Command dispatch
- Validation
- Execution functions
- Error generation
- Response encoding
- Command execution timing

### Engineering challenge

Trace at least these commands through the source code:

```redis
SET
GET
DEL
EXPIRE
TTL
HSET
HGET
LPUSH
RPOP
ZADD
ZRANGE
```

For each command identify:

1. How Redis recognises it.
2. How arguments are parsed.
3. Which implementation executes it.
4. Which internal data structure is involved.
5. What response is generated.
6. What errors can occur.

---

## M01.04 — RESP Protocol Engineering

### What is a protocol?

Imagine two people communicating.

One speaks Hindi, the other understands English.

Without a common language, communication becomes difficult.

A communication protocol defines how two systems exchange information.

Redis uses RESP: Redis Serialization Protocol.

### Why RESP exists

RESP defines how Redis clients encode commands and how Redis servers encode responses.

Example command:

```redis
PING
```

A RESP array containing one bulk string can represent it as:

```text
*1
$4
PING
```

Now consider:

```redis
SET user:name Aman
```

Its RESP representation is:

```text
*3
$3
SET
$9
user:name
$4
Aman
```

### RESP concepts

Study:

- Arrays
- Simple strings
- Errors
- Integers
- Bulk strings
- Null values
- RESP2
- RESP3
- Push messages
- Protocol parsing
- Serialization
- Binary-safe communication

### Practical project: Mini RESP Parser

Build a parser that can:

- Read RESP arrays.
- Parse bulk strings.
- Handle integers.
- Detect malformed input.
- Support nested arrays where applicable.
- Handle incomplete network buffers.
- Return meaningful parsing errors.

Example Python interface:

```python
class RESPParser:
    def parse(self, data: bytes):
        ...

    def parse_array(self, data: bytes):
        ...

    def parse_bulk_string(self, data: bytes):
        ...

    def parse_integer(self, data: bytes):
        ...
```

Your parser is an educational implementation, not a replacement for the production Redis protocol implementation.

---

## M01.05 — Redis Keyspace and Internal Data Organisation

Redis stores data using keys and associated values.

Example:

```redis
SET user:101 Aman
HSET user:101:profile city Delhi age 20
```

Study:

- Keyspace
- Database dictionaries
- Key lookup
- Hash tables
- Hashing
- Collision handling
- Dictionary resizing
- Key deletion
- Database selection
- Key expiration metadata
- Internal object representation

### Visualise a Redis keyspace

```text
              REDIS DATABASE
                     │
             ┌───────┴───────┐
             │               │
          KEYSPACE         METADATA
             │               │
       ┌─────┼─────┐         │
       │     │     │         │
     user  order  cache     TTL
       │     │     │
       ▼     ▼     ▼
      DATA  DATA  DATA
```

Understand why Redis can provide efficient key lookups and why memory layout, hashing and resizing matter.

---

## M01.06 — Redis Data Structure Internals

Level 01 taught you how Redis data structures behave.

Now investigate how they are represented internally.

Study:

### Strings

- String object representation
- Simple Dynamic Strings (SDS)
- Capacity and length
- Memory allocation
- String encoding

### Hashes

- Hash table representation
- Compact representations
- Encoding transitions
- Field lookup

### Lists

- List implementation
- Quicklist
- Packed nodes
- Memory locality
- List operation complexity

### Sets

- Hash table representation
- Integer set representation
- Encoding conversion

### Sorted Sets

- Skip lists
- Hash table support
- Ordered lookup
- Score-based operations
- Memory and complexity trade-offs

### Streams

- Stream entries
- Radix-tree-based organisation
- Consumer groups
- Pending entries
- Internal indexing

### Important engineering question

Why does Redis sometimes choose compact representations for smaller data and different representations for larger data?

Answer:

Because memory efficiency and operation efficiency are not always achieved using the same representation.

---

## M01.07 — Redis Atomicity and Execution Guarantees

Study:

- Atomic command execution
- MULTI
- EXEC
- WATCH
- Optimistic concurrency
- Lua scripts
- Redis Functions
- Command isolation
- Transaction errors
- Long-running scripts

### Important distinction

Atomicity does not mean every operation automatically provides full ACID transaction semantics.

Redis transactions have their own execution and error behaviour.

Understand the difference between:

```redis
MULTI
SET account:1 500
INCR account:2
EXEC
```

And an atomic server-side script.

### Practical challenge

Implement a wallet transfer operation:

```text
Account A: 1000
Account B: 500

Transfer: 200

Expected:
Account A: 800
Account B: 700
```

Then investigate what happens if:

- Two transfers happen concurrently.
- One account does not exist.
- The balance is insufficient.
- The client disconnects.
- A script encounters an error.

---

## M01.08 — Source Code Reading and Debugging

Reading source code is a skill.

Do not try to understand an entire codebase in one sitting.

Use a layered approach.

```text
LAYER 1 — ENTRY POINT
       Where does execution begin?

LAYER 2 — INITIALISATION
       How is the server configured?

LAYER 3 — NETWORKING
       How does the server receive commands?

LAYER 4 — EXECUTION
       How are commands processed?

LAYER 5 — STORAGE
       How is data represented?

LAYER 6 — PERSISTENCE
       How is data saved?

LAYER 7 — DISTRIBUTION
       How is data replicated?
```

### Source investigation tools

- Git
- GitHub
- GDB
- LLDB
- Valgrind
- AddressSanitizer
- Linux `strace`
- Linux `perf`
- Redis CLI
- Redis INFO
- Redis MONITOR
- Redis LATENCY
- Redis SLOWLOG

Learn when each tool is appropriate.

### M01 Engineering Projects

| Project | Description |
|---|---|
| P01 — Redis Source Explorer | Source-code navigation and component documentation |
| P02 — Mini RESP Parser | Educational RESP parser |
| P03 — Redis Command Tracer | Trace command lifecycle |
| P04 — Event Loop Lab | Blocking vs non-blocking server |
| P05 — Redis Protocol Client | Build a minimal protocol-speaking client |
| P06 — Internal Data Structure Lab | Explore internal representations |
| P07 — Redis Debugging Toolkit | Diagnostics and execution investigation |
| P08 — Atomic Wallet Engine | Atomic transaction experiments |

### M01 Acceptance Criteria

- [ ] Explain Redis server architecture.
- [ ] Explain event-driven I/O.
- [ ] Trace command execution.
- [ ] Understand RESP2 and RESP3 fundamentals.
- [ ] Explain Redis keyspace organisation.
- [ ] Investigate internal data structures.
- [ ] Understand command atomicity.
- [ ] Navigate relevant Redis source files.
- [ ] Build a working RESP parser.
- [ ] Build a command tracing utility.
- [ ] Complete source investigation documentation.
- [ ] Write meaningful tests for all projects.

---

# 🧩 MODULE 02 — MEMORY ENGINEERING, PERSISTENCE & PERFORMANCE INTERNALS

## Mission

Understand how Redis manages memory, stores data, saves data to disk and maintains performance under different workloads.

Redis is an in-memory database.

That means RAM is central to its performance.

But RAM is limited.

If you have a laptop with 8 GB RAM, you cannot store unlimited data inside it.

Redis faces the same engineering challenge.

**Memory must be measured, managed and protected.**

---

## M02.01 — Understanding Computer Memory

Before studying Redis memory, understand the basics.

### What is RAM?

RAM is temporary working memory used by a computer.

Imagine a study table.

- Books on the table = data currently in RAM.
- Books in the cupboard = data stored on disk.
- Your hands = CPU operations.

When you need something quickly, keeping it on the table is convenient.

But your table has limited space.

RAM behaves similarly.

### Study these concepts

- RAM
- Virtual memory
- Physical memory
- Heap memory
- Stack memory
- Memory allocation
- Memory deallocation
- Pointers
- Memory fragmentation
- Page cache
- Copy-on-write
- Memory-mapped files
- Operating-system memory accounting

### Memory hierarchy

```text
           FASTEST
              │
             CPU
              │
           CPU CACHE
              │
             RAM
              │
          SSD / NVMe
              │
             HDD
              │
           SLOWEST
```

Redis primarily relies on RAM for its data operations.

Disk-based persistence provides durability mechanisms.

---

## M02.02 — Redis Memory Consumption

Redis memory usage is not equal to the raw size of your values.

Suppose you store:

```redis
SET username Aman
```

The actual memory cost includes more than four characters.

It may include:

- Key representation
- Value representation
- Object metadata
- Dictionary entry
- Allocator overhead
- Internal pointers
- Expiration metadata where applicable

Therefore:

```text
Actual Redis memory consumption
       ≠
Raw application payload size
```

### Study

- `INFO MEMORY`
- `MEMORY USAGE`
- `MEMORY STATS`
- `MEMORY DOCTOR`
- `CONFIG GET maxmemory`
- `CONFIG SET maxmemory`
- `used_memory`
- `used_memory_rss`
- `used_memory_peak`
- `mem_fragmentation_ratio`

### Memory experiment

Store 10,000 keys.

Then:

1. Inspect memory before insertion.
2. Insert small strings.
3. Measure memory.
4. Insert larger strings.
5. Measure again.
6. Delete some keys.
7. Measure memory.
8. Compare Redis-reported memory with operating-system RSS.

Record the results.

Never assume that deleting a key immediately returns all memory to the operating system.

Memory allocators may retain freed memory for reuse.

---

## M02.03 — Redis Object Encoding and Memory Optimisation

### What is encoding?

Encoding describes how information is represented internally.

Imagine storing a phone number.

You could store it as:

```text
"12345"
```

Or as an integer-like representation.

Different representations have different memory and operation characteristics.

Redis can use different internal encodings for its data structures.

### Study

- Redis objects
- Object types
- Object encodings
- SDS
- Integer encoding
- Compact representations
- Hash encoding
- Set encoding
- List encoding
- Sorted-set encoding
- Encoding conversion
- Memory locality

### Important principle

An encoding optimised for a small collection may not be the best representation for a large collection.

Redis can change representations as data grows.

### Engineering experiment

Create multiple datasets:

- Small hashes
- Large hashes
- Small sets
- Large sets
- Small sorted sets
- Large sorted sets

Inspect:

```redis
OBJECT ENCODING mykey
MEMORY USAGE mykey
```

Compare the results.

Document the encoding changes and their memory implications.

---

## M02.04 — Memory Fragmentation

### What is fragmentation?

Imagine you have a cupboard with many small empty spaces.

You may have enough total free space, but it is not arranged efficiently.

Memory fragmentation is a similar problem.

### Redis fragmentation

Study:

- Internal fragmentation
- External fragmentation
- Allocator fragmentation
- RSS vs used memory
- Memory reuse
- Defragmentation
- Active defragmentation

Important metrics:

```redis
INFO MEMORY
```

Investigate:

```text
used_memory
used_memory_rss
mem_fragmentation_ratio
allocator_allocated
allocator_active
allocator_resident
```

### Practical experiment

1. Insert many keys.
2. Delete selected keys.
3. Insert keys with different sizes.
4. Observe memory metrics.
5. Repeat under different workloads.
6. Compare the results.

Do not judge fragmentation using one metric alone.

---

## M02.05 — Expiration Internals

Level 01 introduced TTL.

Now investigate how expiration works internally.

Example:

```redis
SET session:101 active EX 60
```

The key should expire after approximately 60 seconds.

But Redis cannot continuously inspect every key every millisecond.

That would be expensive.

Redis uses expiration mechanisms that balance correctness and resource consumption.

### Study

- Expiration metadata
- Absolute expiration timestamps
- Passive expiration
- Active expiration
- Expiration cycles
- Time-based deletion
- Lazy deletion
- Expiration overhead
- Clock-related considerations

### Passive expiration

A key is checked when an operation accesses it.

If it has expired, Redis can treat it as expired and remove it.

### Active expiration

Redis periodically samples keys with expiration metadata to discover expired keys.

### Visualisation

```text
           KEY WITH TTL
                │
                ▼
          TIME PASSES
                │
         ┌──────┴──────┐
         │             │
      ACCESS        PERIODIC
       KEY           CHECK
         │             │
         ▼             ▼
     EXPIRED?       EXPIRED?
         │             │
         └──────┬──────┘
                │
                ▼
          REMOVE KEY
```

### Lab

Create 100,000 expiring keys.

Investigate:

- Expiration timing
- Memory usage
- CPU consumption
- Expiration under load
- Behaviour when many keys expire together

---

## M02.06 — Redis Eviction Policies

### What happens when Redis reaches its memory limit?

Suppose you have a cupboard with a fixed capacity.

A new book arrives, but there is no space.

You must decide what to remove.

Redis faces a similar situation when its configured memory limit is reached.

Eviction policies determine which keys may be removed to make room.

### Study the policies

- `noeviction`
- `allkeys-lru`
- `allkeys-lfu`
- `allkeys-random`
- `volatile-lru`
- `volatile-lfu`
- `volatile-random`
- `volatile-ttl`

### Understand the differences

| Policy | General behaviour |
|---|---|
| noeviction | Reject writes that require additional memory |
| allkeys-lru | Evict keys using an LRU approximation |
| allkeys-lfu | Evict keys using an LFU approximation |
| allkeys-random | Randomly evict keys |
| volatile-lru | LRU-style eviction among keys with expiration |
| volatile-lfu | LFU-style eviction among keys with expiration |
| volatile-random | Random eviction among expiring keys |
| volatile-ttl | Prefer keys with shorter remaining TTL |

### LRU vs LFU

LRU = Least Recently Used.

It considers how recently a key was accessed.

LFU = Least Frequently Used.

It considers how frequently a key is accessed.

Example:

```text
KEY A → accessed 100 times yesterday
KEY B → accessed 2 times, recently

LRU and LFU may make different eviction decisions.
```

Redis implementations use approximations and policy-specific behaviour.

### Practical experiment

Run the same workload using:

1. LRU
2. LFU
3. Random
4. No eviction

Measure:

- Cache hit ratio
- Miss ratio
- Latency
- Eviction count
- Memory usage

Determine which policy suits your workload.

---

## M02.07 — Redis Persistence Fundamentals

Redis stores data in memory, but what happens if the machine restarts?

Without persistence, in-memory data may be lost.

Persistence provides mechanisms to save data to durable storage.

Redis primarily offers two major persistence approaches:

1. RDB snapshots
2. AOF logging

### RDB — Redis Database Backup

RDB creates point-in-time snapshots of the dataset.

Imagine taking a photograph of your study table.

You capture its state at one particular moment.

That is the basic idea of a snapshot.

### Study

- RDB snapshots
- Snapshot scheduling
- Background saving
- `BGSAVE`
- RDB file generation
- Snapshot consistency
- Copy-on-write
- Fork behaviour
- RDB recovery

Example:

```redis
BGSAVE
```

This requests a background RDB save.

### RDB advantages

- Compact snapshot files
- Useful for backups
- Efficient dataset restoration
- Suitable for periodic snapshots

### RDB limitations

- Changes since the latest snapshot may be lost after a failure.
- Snapshot generation has CPU and memory implications.
- Snapshot frequency affects recovery-point objectives.

---

## M02.08 — AOF Persistence

AOF means Append Only File.

Instead of relying only on periodic snapshots, Redis records write operations in an append-only log.

Imagine writing every important change in a diary.

```text
10:00 — Account created
10:05 — Balance increased
10:10 — Payment completed
10:15 — New transaction recorded
```

After a crash, Redis can reconstruct data by replaying the recorded operations.

### Study

- AOF file
- Write commands
- Append behaviour
- `appendfsync`
- `always`
- `everysec`
- `no`
- AOF rewrite
- AOF recovery
- Truncated AOF handling
- Manifest and multi-part AOF files in modern Redis versions

### AOF durability modes

| Mode | Behaviour | Trade-off |
|---|---|---|
| always | Synchronise after every write | Stronger durability, higher overhead |
| everysec | Synchronise approximately once per second | Common performance/durability balance |
| no | Let the operating system decide when to flush | Less predictable durability |

Exact failure-loss windows depend on operating-system and storage behaviour.

### AOF rewrite

AOF files can grow over time.

Redis can rewrite the log into a more compact representation of the current dataset.

Example configuration and inspection:

```redis
CONFIG GET appendonly
INFO PERSISTENCE
```

Study the persistence commands supported by your Redis version.

---

## M02.09 — RDB vs AOF

| Feature | RDB | AOF |
|---|---|---|
| Basic approach | Snapshot | Operation log |
| File nature | Dataset snapshot | Append-only history |
| Recovery | Load snapshot | Replay log |
| Durability | Depends on snapshot frequency | Depends on fsync policy |
| File size | Often compact | Can grow without rewriting |
| Primary use | Backup and snapshots | More granular write durability |

Redis can use both persistence mechanisms together.

Do not assume one universally replaces the other.

The correct configuration depends on:

- Acceptable data loss
- Recovery time
- Storage capacity
- Write throughput
- Operational complexity

---

## M02.10 — Crash Recovery and Data Integrity

A database is not truly engineered until you understand failure.

Study:

- Unexpected process termination
- Machine restart
- Storage failure
- Incomplete persistence files
- AOF recovery
- RDB loading
- Backup verification
- Restore testing
- Corruption detection
- Recovery procedures
- Recovery Point Objective (RPO)
- Recovery Time Objective (RTO)

### RPO

How much recent data can the system afford to lose?

### RTO

How long can the system take to recover?

Example:

```text
RPO = 5 minutes
RTO = 15 minutes
```

These are example targets, not Redis guarantees.

### Recovery experiment

1. Populate Redis with test data.
2. Enable persistence.
3. Trigger persistence.
4. Stop Redis cleanly.
5. Restart Redis.
6. Verify dataset integrity.
7. Repeat with controlled failure scenarios.
8. Compare recovery behaviour.

Never perform destructive failure experiments against important production data.

---

## M02.11 — Copy-on-Write and Fork Behaviour

Redis persistence can involve process forking.

Understand:

- `fork()`
- Parent and child processes
- Copy-on-write memory pages
- Page copying
- Memory pressure
- Snapshot generation
- Background AOF rewrite
- Operating-system behaviour

### Simple explanation

Imagine two students sharing the same notebook.

Initially, both read the same pages.

If one student changes a page, a separate copy may be created for that modified page.

This resembles copy-on-write.

In Redis, the parent and child processes can initially share memory pages.

As pages are modified, the operating system may need to copy them.

This can increase memory usage during persistence operations.

### Engineering challenge

Observe memory before, during and after a background save.

Compare:

- `used_memory`
- RSS
- Child process behaviour
- Memory pressure
- Save duration

---

## M02.12 — Redis Performance Engineering

Now comes the fun part. ⚡

Your application works.

But is it fast?

Does it remain fast when 10,000 users arrive?

Does it remain reliable when requests become unpredictable?

### Understand performance metrics

- Throughput
- Requests per second
- Latency
- Average latency
- Median latency
- p95 latency
- p99 latency
- CPU usage
- Memory usage
- Network throughput
- Connection count
- Error rate

### Latency percentiles

Suppose 1,000 requests are executed.

p95 latency represents the latency threshold at or below which approximately 95% of those observations fall.

p99 describes the corresponding 99th percentile.

Why are these important?

Because an average can hide slow requests.

Example:

```text
Request latency:

5 ms
6 ms
5 ms
7 ms
8 ms
500 ms
```

Average latency may not adequately communicate the slow request experience.

### Study Redis benchmarking

Use:

```bash
redis-benchmark
```

Explore:

- GET benchmarks
- SET benchmarks
- Pipeline benchmarks
- Concurrent clients
- Data sizes
- Request counts
- Latency distribution
- Network effects

### Benchmark properly

A good benchmark records:

```text
Redis version:
Machine:
CPU:
RAM:
Operating system:
Network:
Dataset:
Client count:
Pipeline depth:
Command mix:
Warm-up duration:
Test duration:
Throughput:
p50 latency:
p95 latency:
p99 latency:
Errors:
```

Do not compare two benchmarks without documenting their environments.

---

## M02.13 — Performance Bottleneck Investigation

Study the difference between:

- CPU bottleneck
- Memory bottleneck
- Network bottleneck
- Disk bottleneck
- Client-side bottleneck
- Slow commands
- Excessive connection creation
- Large responses
- Expensive scripts
- Hot keys

### Useful diagnostic commands

```redis
INFO
SLOWLOG GET 20
LATENCY LATEST
LATENCY DOCTOR
CLIENT LIST
MEMORY DOCTOR
```

Understand when each command helps.

### Hot-key problem

Imagine a classroom where 100 students are asking the same one student for answers.

That one student becomes overloaded.

In Redis, a hot key receives a disproportionately high number of requests.

Study:

- Hot-key detection
- Workload distribution
- Request aggregation
- Application caching
- Key partitioning
- Read replicas
- Data duplication trade-offs

---

## M02.14 — Performance Optimisation Strategies

Study:

1. Pipelining
2. Connection pooling
3. Efficient data modelling
4. Smaller responses
5. Appropriate data structures
6. Avoiding expensive commands
7. Avoiding unnecessary round trips
8. Efficient TTL strategies
9. Memory optimisation
10. Workload-aware eviction
11. Batch processing
12. Monitoring slow commands

### Engineering challenge

Build two versions of the same application.

Version A:

- One network request per command.
- No batching.
- Repeated connection creation.

Version B:

- Connection pooling.
- Pipelining.
- Efficient command grouping.

Measure both.

Document the difference.

### M02 Engineering Projects

| Project | Description |
|---|---|
| P01 — Redis Memory Profiler | Inspect memory consumption |
| P02 — Encoding Explorer | Investigate internal encodings |
| P03 — Expiration Simulator | Explore TTL and expiration |
| P04 — Eviction Benchmark | Compare eviction policies |
| P05 — RDB Persistence Lab | Experiment with snapshots |
| P06 — AOF Persistence Lab | Investigate append-only logging |
| P07 — Recovery Testing Toolkit | Test restoration and integrity |
| P08 — Redis Benchmark Suite | Measure throughput and latency |
| P09 — Memory Fragmentation Lab | Investigate allocator behaviour |
| P10 — Performance Diagnostic Toolkit | Identify workload bottlenecks |

### M02 Acceptance Criteria

- [ ] Explain Redis memory consumption.
- [ ] Understand memory fragmentation.
- [ ] Inspect internal data encodings.
- [ ] Explain active and passive expiration.
- [ ] Understand all major eviction policies.
- [ ] Configure and investigate RDB.
- [ ] Configure and investigate AOF.
- [ ] Explain copy-on-write.
- [ ] Perform persistence recovery experiments.
- [ ] Understand RPO and RTO.
- [ ] Benchmark Redis workloads.
- [ ] Measure p95 and p99 latency.
- [ ] Identify performance bottlenecks.
- [ ] Build memory and performance diagnostic tools.

---

# 🧩 MODULE 03 — DISTRIBUTED REDIS ENGINEERING

## Mission

Understand how Redis works when one server is not enough.

A single Redis server is useful.

But production systems may require:

- Higher availability
- Read scaling
- Automatic failover
- Data distribution
- Multiple nodes
- Fault tolerance

That introduces distributed-systems engineering.

And distributed systems are where things get interesting. 😭🔥

---

## M03.01 — Introduction to Distributed Systems

### What is a distributed system?

Imagine your college has three buildings.

Each building has its own staff, classrooms and resources.

But all buildings work together as one college.

A distributed system follows a similar idea.

Multiple independent computers communicate and cooperate to provide a service.

### Redis distributed architecture

```text
                 APPLICATION
                      │
                      ▼
               REDIS TOPOLOGY
                      │
          ┌───────────┴───────────┐
          │                       │
       PRIMARY                  REPLICA
          │                       │
          │──── Replication ─────▶│
          │                       │
          ▼                       ▼
        WRITES                   READS
```

This is a simplified primary-replica architecture.

### Study

- Distributed systems
- Network communication
- Node
- Primary
- Replica
- Availability
- Fault tolerance
- Replication
- Consistency
- Failover
- Network partition
- Split brain
- Recovery

### Important distinction

A distributed system is not automatically reliable simply because it has multiple servers.

More servers also introduce more failure possibilities.

---

## M03.02 — Redis Replication Fundamentals

### What is replication?

Replication means maintaining copies of data across multiple Redis servers.

Imagine writing notes in one notebook and copying them into another notebook.

The original notebook is the primary.

The copied notebook is the replica.

### Redis replication architecture

```text
               APPLICATION
                    │
                    ▼
               PRIMARY NODE
                    │
             ┌──────┴──────┐
             │             │
          WRITE 1        WRITE 2
             │             │
             ▼             ▼
          DATA A         DATA B
                    │
                    ▼
             REPLICATION STREAM
                    │
                    ▼
              REPLICA NODE
                    │
                    ▼
            REPLICATED DATA
```

### Study

- Primary-replica architecture
- Replica configuration
- Replication connection
- Initial synchronization
- Full synchronization
- Partial synchronization
- Replication IDs
- Replication offsets
- Replication backlog
- Replication acknowledgement
- Replica read behaviour
- Replication lag

### Initial synchronisation

A new replica must obtain the existing dataset and then continue receiving updates.

Study how Redis coordinates this process.

### Partial synchronisation

If a replica disconnects briefly, Redis may be able to send only the missing portion of the replication stream.

This depends on whether the necessary replication history remains available and whether the replica can resume using the relevant replication state.

### Important commands

```redis
INFO REPLICATION
ROLE
REPLICAOF
```

Configuration and command availability can depend on the Redis version and deployment.

### Practical experiment

1. Start one primary.
2. Start one replica.
3. Connect the replica.
4. Write data to the primary.
5. Inspect the replica.
6. Disconnect the replica.
7. Make additional writes.
8. Reconnect the replica.
9. Observe synchronisation.

Record replication offsets and lag.

---

## M03.03 — Replication Lag

### What is replication lag?

Imagine a teacher writes information on a board.

A student copies it into a notebook.

If the student copies slowly, the notebook becomes temporarily outdated.

This is replication lag.

### Why does it happen?

- Network latency
- Heavy write workload
- Slow replica
- Large data transfer
- CPU pressure
- Resource contention
- Connection interruptions

### Why is it dangerous?

Suppose:

```text
Primary:
Account balance = 500

Replica:
Account balance = 700
```

The replica may temporarily show an older value.

Applications must understand that reading from a replica may not always return the latest primary state.

### Study

- Replication offset
- Replica lag
- Replication monitoring
- Read-after-write behaviour
- Stale reads
- Replication bandwidth
- Replica synchronisation

### Engineering lab

Build a monitoring tool that records:

```text
Primary offset:
Replica offset:
Estimated offset difference:
Replication link status:
Last observation time:
```

Avoid presenting an offset difference as a perfect wall-clock lag measurement. They are related but not identical.

---

## M03.04 — Redis Sentinel

### The problem

Suppose your primary Redis server crashes.

Your replica is healthy.

But how will the system know that the primary is unavailable?

Who decides whether the replica should become primary?

This is where Redis Sentinel comes in.

### What is Sentinel?

Redis Sentinel provides monitoring, notifications, configuration discovery and automatic failover for Redis primary-replica deployments.

Think of Sentinel as a security and management team.

It watches the Redis servers and coordinates failover when appropriate.

### Sentinel architecture

```text
                 SENTINEL SYSTEM
                       │
              ┌────────┼────────┐
              │        │        │
          Sentinel  Sentinel  Sentinel
              │        │        │
              └────┬───┴───┬────┘
                   │       │
                   ▼       ▼
                PRIMARY  REPLICA
```

A typical deployment uses multiple Sentinel instances to achieve quorum-based decisions.

### Study

- Sentinel architecture
- Monitoring
- Subjective Down (SDOWN)
- Objective Down (ODOWN)
- Quorum
- Leader election
- Failover
- Replica promotion
- Configuration updates
- Client discovery
- Notifications
- Sentinel authentication

### SDOWN

A Sentinel considers a server subjectively down when its own configured failure-detection conditions are met.

### ODOWN

A server is objectively down when the required agreement among Sentinels is reached.

### Quorum

A quorum is the required number of Sentinel instances that must agree for an objective-down decision.

Understand the difference between quorum and the ability to authorise a failover leader.

### Failover flow

```text
       PRIMARY FAILURE
              │
              ▼
        SENTINEL DETECTS
              │
              ▼
       SDOWN EVALUATION
              │
              ▼
       ODOWN AGREEMENT
              │
              ▼
       FAILOVER ELECTION
              │
              ▼
       SELECT REPLICA
              │
              ▼
       PROMOTE REPLICA
              │
              ▼
      UPDATE CONFIGURATION
              │
              ▼
       CLIENT REDISCOVERY
```

### Practical experiment

Build a lab with:

- One primary
- Two replicas
- Three Sentinel instances

Then:

1. Start all nodes.
2. Verify monitoring.
3. Write sample data.
4. Stop the primary.
5. Observe failure detection.
6. Observe replica promotion.
7. Verify the new primary.
8. Reconnect the old primary.
9. Inspect its role.

### Important limitation

Sentinel does not turn Redis into a strongly consistent, zero-data-loss database.

Asynchronous replication means acknowledged writes can still be lost during some failure scenarios.

---

## M03.05 — Automatic Failover Engineering

### What is failover?

Failover means switching service responsibility from a failed component to another available component.

Example:

```text
BEFORE FAILURE

Primary A ───────── Working
Replica B ───────── Working


AFTER PRIMARY FAILURE

Primary A ───────── Failed
Replica B ───────── Promoted
```

### Study

- Failure detection
- Failure confirmation
- Replica selection
- Promotion
- Reconfiguration
- Client reconnection
- Retry handling
- Connection recovery
- Failover timing
- Data-loss windows

### Failure scenarios

Test:

1. Primary process crash.
2. Primary network interruption.
3. Replica process crash.
4. Sentinel interruption.
5. Multiple Sentinel interruptions.
6. Network partition.
7. Primary recovery.
8. Replica resynchronisation.

### Engineering challenge

Build a failover observation dashboard.

Display:

- Current primary
- Replica list
- Sentinel status
- Failover events
- Connection state
- Replication health
- Recovery duration

---

## M03.06 — Redis Cluster Architecture

Sentinel provides high availability for primary-replica deployments.

But what if the dataset becomes too large for one primary?

You may need to distribute data across multiple primary nodes.

This introduces Redis Cluster.

### What is Redis Cluster?

Redis Cluster is a distributed Redis deployment that partitions the keyspace across multiple primary nodes and supports replica nodes for availability.

### Visualise the architecture

```text
                 APPLICATION
                      │
                      ▼
                REDIS CLUSTER
                      │
          ┌───────────┼───────────┐
          │           │           │
          ▼           ▼           ▼
       PRIMARY A   PRIMARY B   PRIMARY C
          │           │           │
          ▼           ▼           ▼
       REPLICA A   REPLICA B   REPLICA C
```

Each primary owns a portion of the cluster's hash slots.

---

## M03.07 — Redis Hash Slots

This is a fundamental Redis Cluster concept.

Redis Cluster uses 16,384 hash slots.

Each key is mapped to a hash slot.

The slot determines which primary node owns that key.

Conceptually:

```text
              REDIS KEY
                  │
                  ▼
             CRC16 HASH
                  │
                  ▼
          MODULO 16384
                  │
                  ▼
              HASH SLOT
                  │
                  ▼
          PRIMARY NODE OWNER
```

The conceptual formula is:

```text
HASH_SLOT = CRC16(key) mod 16384
```

Redis Cluster also supports hash tags.

A hash tag allows selected keys to share the same hash slot.

Example:

```redis
SET {user:101}:profile Aman
SET {user:101}:balance 500
```

The substring inside `{}` is used for hash-slot calculation.

This can help place related keys together for multi-key operations.

### Why does this matter?

Redis Cluster has restrictions on multi-key operations.

Keys involved in many multi-key commands must belong to the same hash slot.

Hash tags help application developers design compatible key names.

### Practical lab

Write a hash-slot calculator.

It should:

1. Accept a Redis key.
2. Identify a valid hash tag where applicable.
3. Calculate the CRC16 hash.
4. Calculate the slot.
5. Display the slot number.

Verify the result against Redis:

```redis
CLUSTER KEYSLOT {user:101}:profile
```

---

## M03.08 — Redis Cluster Data Distribution

Study:

- Hash slots
- Slot ownership
- Node discovery
- Cluster topology
- Key distribution
- Slot migration
- Slot importing
- Slot migration states
- MOVED redirection
- ASK redirection
- Cluster-aware clients

### MOVED redirection

When a client contacts a node that does not own the requested slot, Redis Cluster can redirect the client to the node that owns it.

### ASK redirection

During slot migration, temporary redirection may be required while a slot is being moved.

Understand the distinction.

### Practical experiment

Create a multi-primary cluster.

Then:

1. Insert keys.
2. Calculate their slots.
3. Inspect slot ownership.
4. Move selected slots.
5. Observe redirections.
6. Test cluster-aware client behaviour.

---

## M03.09 — Cluster Resharding and Rebalancing

### What is resharding?

Imagine a college has three classrooms.

One classroom has 100 students.

Another has 20.

The third has 30.

You may need to redistribute students.

Redis Cluster may need similar redistribution when data or workload becomes unbalanced.

### Study

- Resharding
- Slot migration
- Rebalancing
- Node addition
- Node removal
- Cluster topology changes
- Data movement
- Client behaviour during migration
- Migration failure handling

### Engineering challenge

Build a cluster topology visualiser.

Display:

```text
Node:
Role:
Owned slots:
Replica relationship:
Node health:
Migration state:
```

Use actual cluster metadata rather than inventing ownership.

---

## M03.10 — Distributed Consistency

Now we reach one of the most important distributed-systems concepts.

### What is consistency?

Suppose two servers contain the same account balance.

Server A says:

```text
Balance = 1000
```

Server B says:

```text
Balance = 800
```

Which value should the application trust?

This is a consistency question.

### Redis replication and consistency

Redis replication is generally asynchronous.

This means a primary can process a write before the replica has received and applied it.

Therefore, a replica may temporarily contain stale data.

### Study

- Strong consistency
- Eventual consistency
- Asynchronous replication
- Stale reads
- Read-after-write
- Write acknowledgement
- Replication delay
- Data-loss windows
- Consistency trade-offs

### Important distinction

Redis replication does not automatically provide strong consistency.

Commands such as `WAIT` can help applications wait for replica acknowledgements, but they do not turn asynchronous replication into a general strong-consistency guarantee.

Study the actual guarantees and limitations.

---

## M03.11 — Network Partitions

### What is a network partition?

Imagine two college buildings lose their network connection.

Both buildings continue operating independently.

But they cannot communicate.

This resembles a network partition.

### Redis scenario

```text
       NETWORK PARTITION

        PRIMARY A
            │
            X
            │
         REPLICA B
```

The connection between nodes becomes unavailable.

Study:

- Network partition
- Failure detection
- Split brain
- Quorum
- Primary availability
- Replica promotion
- Divergent state
- Recovery
- Reconciliation

### CAP theorem connection

CAP discusses trade-offs among:

- Consistency
- Availability
- Partition tolerance

In the presence of a network partition, a distributed system cannot generally guarantee both perfect consistency and full availability in the simplistic CAP sense.

Do not use CAP as a shortcut for saying every database is simply CP or AP in all circumstances.

Analyse the actual system behaviour and failure model.

### Engineering lab

Use network fault injection in an isolated local environment.

Simulate:

1. High latency.
2. Packet loss.
3. Temporary disconnection.
4. Node isolation.
5. Network restoration.

Observe Redis behaviour.

---

## M03.12 — Distributed Locks and Coordination

Distributed systems sometimes require coordination.

Example:

Two workers attempt to process the same payment.

Both must not execute the same operation independently.

A distributed lock can help coordinate access.

### Redis lock basics

A simplified lock acquisition can use:

```redis
SET lock:payment:101 unique-token NX PX 10000
```

Where:

- `NX` means set only if the key does not exist.
- `PX` defines an expiration in milliseconds.
- `unique-token` identifies the lock owner.

### Why a unique token matters

A worker should not delete a lock that belongs to another worker.

Safe release requires checking ownership.

A Lua script is commonly used to perform the ownership check and deletion atomically.

### Study

- Lock acquisition
- Lock expiration
- Unique ownership token
- Safe release
- Lock renewal
- Lease duration
- Clock and timeout assumptions
- Process pauses
- Network delays
- Fencing tokens
- Split-brain risks
- Redlock algorithm and its assumptions

### Critical engineering lesson

A Redis lock is not automatically a perfect distributed lock.

If the protected resource requires strict protection against stale lock holders, investigate fencing tokens and resource-side enforcement.

Do not build financial or safety-critical correctness around an oversimplified locking example.

---

## M03.13 — Redis Cluster vs Sentinel

| Feature | Sentinel | Redis Cluster |
|---|---|---|
| Main purpose | High availability | Sharding and high availability |
| Data distribution | One primary dataset | Partitioned across primaries |
| Replication | Primary-replica | Per-shard primary-replica |
| Automatic failover | Yes | Yes |
| Horizontal data partitioning | No | Yes |
| Hash slots | No | Yes |
| Multi-key restrictions | Different behaviour | Same-slot requirements for many operations |
| Main use | HA deployment | Distributed dataset and HA |

### Which should you choose?

Use Sentinel when:

- One primary dataset is sufficient.
- You need primary-replica availability.
- You do not need Redis Cluster sharding.

Consider Redis Cluster when:

- Dataset distribution across multiple primaries is required.
- You need horizontal partitioning.
- Your application can work with cluster routing and same-slot restrictions.

The decision depends on workload, application architecture and operational requirements.

---

## M03.14 — Distributed Failure Recovery

A distributed system must recover from failures.

Study:

- Node restart
- Replica resynchronisation
- Primary recovery
- Sentinel recovery
- Cluster node recovery
- Replication backlog
- Slot migration recovery
- Data integrity verification
- Topology changes
- Client reconnection
- Retry storms
- Backpressure
- Recovery testing

### Retry storm

Imagine 10,000 students trying to enter the same classroom immediately after a door opens.

That can create congestion.

In distributed systems, a large number of clients retrying simultaneously can overload a recovering service.

Study:

- Exponential backoff
- Jitter
- Retry budgets
- Connection limits
- Circuit breakers
- Request throttling

### Recovery experiment

Create a failure scenario.

Record:

```text
Failure detected at:
Recovery started at:
Service available at:
Replica synchronised at:
Data verification completed at:
```

Calculate:

```text
Recovery Duration =
Service Available Time - Failure Time
```

Compare recovery duration across experiments.

---

## M03.15 — Redis Distributed Observability

Distributed Redis systems require monitoring multiple nodes.

### Important areas

- Node availability
- Replication status
- Replication lag
- Memory usage
- CPU usage
- Network throughput
- Cluster state
- Slot ownership
- Failover events
- Connection count
- Command latency
- Persistence status
- Error rate

### Useful commands

```redis
INFO
INFO REPLICATION
INFO MEMORY
CLUSTER INFO
CLUSTER NODES
ROLE
SLOWLOG GET 20
LATENCY LATEST
```

### Monitoring project

Build a dashboard that can:

1. Connect to multiple Redis nodes.
2. Discover node roles.
3. Display replication relationships.
4. Inspect cluster health.
5. Track memory metrics.
6. Record latency.
7. Detect disconnected nodes.
8. Show failover events.
9. Generate diagnostic reports.

---

# 🏗️ 4. LEVEL 03 CAPSTONE PROJECT

# Redis Distributed Infrastructure Lab

This is the final major project for Level 03.

You will build a local Redis infrastructure laboratory that allows you to investigate Redis internals, memory, persistence, replication and distributed failures.

### Project objective

Build a platform where an engineer can create test deployments, execute controlled experiments and inspect Redis behaviour.

### Architecture

```text
                 REDIS ENGINEERING LAB
                           │
             ┌─────────────┼─────────────┐
             │             │             │
             ▼             ▼             ▼
        SOURCE LAB     MEMORY LAB    CLUSTER LAB
             │             │             │
             ▼             ▼             ▼
        RESP TRACE      MEMORY       REPLICATION
        COMMAND TRACE   PROFILER      SENTINEL
        EVENT LOOP      EVICTION      CLUSTER
             │             │             │
             └─────────────┼─────────────┘
                           │
                           ▼
                    EXPERIMENT ENGINE
                           │
                           ▼
                    METRICS COLLECTOR
                           │
                           ▼
                    REPORT GENERATOR
```

## Capstone components

### Component 01 — Environment Manager

Responsibilities:

- Start and stop local Redis instances.
- Manage configuration files.
- Manage test environments.
- Track Redis versions.
- Validate node availability.

### Component 02 — Source Investigation Engine

Responsibilities:

- Store source investigation notes.
- Track command execution paths.
- Document internal components.
- Link source files to experiments.

### Component 03 — RESP Toolkit

Responsibilities:

- Parse RESP messages.
- Inspect protocol frames.
- Validate malformed input.
- Display request and response structures.

### Component 04 — Memory Profiler

Responsibilities:

- Inspect key memory usage.
- Record memory metrics.
- Compare encodings.
- Detect abnormal memory growth.

### Component 05 — Persistence Lab

Responsibilities:

- Configure RDB.
- Configure AOF.
- Trigger snapshots.
- Observe rewrite operations.
- Test restoration.
- Generate recovery reports.

### Component 06 — Benchmark Engine

Responsibilities:

- Execute controlled benchmarks.
- Measure throughput.
- Measure latency percentiles.
- Record errors.
- Compare workloads.

### Component 07 — Replication Monitor

Responsibilities:

- Discover primary and replica roles.
- Track replication offsets.
- Detect disconnected replicas.
- Report replication health.

### Component 08 — Sentinel Monitor

Responsibilities:

- Discover Sentinel instances.
- Monitor primary availability.
- Track failover events.
- Display current topology.

### Component 09 — Cluster Explorer

Responsibilities:

- Display cluster nodes.
- Calculate hash slots.
- Inspect slot ownership.
- Observe migrations.
- Track cluster health.

### Component 10 — Failure Simulator

Responsibilities:

- Simulate controlled process failures.
- Simulate network interruptions.
- Record recovery timelines.
- Verify post-recovery data.

### Component 11 — Experiment Report Generator

Responsibilities:

- Store experiment metadata.
- Generate comparison reports.
- Export results.
- Record conclusions.
- Preserve reproducibility.

---

# 🧪 5. REQUIRED PRACTICAL LABS

Every topic must have at least one meaningful practical experiment.

| Lab | Experiment | Expected Learning |
|---|---|---|
| L01 | Trace Redis command execution | Understand internal lifecycle |
| L02 | Inspect Redis source | Learn code navigation |
| L03 | Implement RESP parser | Understand protocol |
| L04 | Compare blocking and non-blocking I/O | Understand event loops |
| L05 | Inspect internal encodings | Understand data representation |
| L06 | Measure memory consumption | Understand memory overhead |
| L07 | Investigate fragmentation | Understand allocator behaviour |
| L08 | Compare expiration behaviour | Understand TTL internals |
| L09 | Benchmark eviction policies | Understand memory limits |
| L10 | Generate RDB snapshots | Understand snapshot persistence |
| L11 | Experiment with AOF | Understand write logging |
| L12 | Test crash recovery | Understand durability |
| L13 | Measure command latency | Understand performance |
| L14 | Benchmark pipelining | Understand network efficiency |
| L15 | Configure replication | Understand primary-replica architecture |
| L16 | Measure replication lag | Understand asynchronous replication |
| L17 | Configure Sentinel | Understand high availability |
| L18 | Trigger failover | Understand automatic recovery |
| L19 | Build Redis Cluster | Understand sharding |
| L20 | Calculate hash slots | Understand key distribution |
| L21 | Investigate MOVED and ASK | Understand cluster routing |
| L22 | Simulate network partition | Understand distributed failure |
| L23 | Investigate distributed locks | Understand coordination |
| L24 | Test replica recovery | Understand resynchronisation |

---

# 📁 6. RECOMMENDED REPOSITORY STRUCTURE

Keep the Level 03 implementation organised.

```text
redis-level-03-engineer/
│
├── README.md
│
├── module-01-internal-architecture/
│   │
│   ├── README.md
│   ├── theory/
│   ├── source-investigation/
│   ├── resp-parser/
│   ├── event-loop-lab/
│   ├── command-tracer/
│   ├── data-structure-lab/
│   ├── atomicity-lab/
│   ├── projects/
│   └── tests/
│
├── module-02-memory-persistence-performance/
│   │
│   ├── README.md
│   ├── theory/
│   ├── memory-profiler/
│   ├── encoding-explorer/
│   ├── expiration-lab/
│   ├── eviction-benchmark/
│   ├── rdb-lab/
│   ├── aof-lab/
│   ├── recovery-lab/
│   ├── benchmark-engine/
│   ├── diagnostics/
│   └── tests/
│
├── module-03-distributed-redis/
│   │
│   ├── README.md
│   ├── theory/
│   ├── replication-lab/
│   ├── sentinel-lab/
│   ├── cluster-lab/
│   ├── hash-slot-calculator/
│   ├── failover-simulator/
│   ├── network-failure-lab/
│   ├── distributed-lock-lab/
│   ├── monitoring/
│   ├── capstone/
│   └── tests/
│
├── infrastructure/
│   ├── docker/
│   ├── configurations/
│   ├── scripts/
│   └── environments/
│
├── benchmarks/
│   ├── results/
│   ├── datasets/
│   └── reports/
│
├── docs/
│   ├── architecture/
│   ├── experiments/
│   ├── troubleshooting/
│   └── decisions/
│
└── .github/
    └── workflows/
```

---

# 📊 7. IMPLEMENTATION LOC REQUIREMENTS

Every module must contain at least 3,000 meaningful implementation LOC.

The following allocation is a suggested engineering target.

## M01 — Internal Architecture

| Component | Target LOC |
|---|---:|
| RESP parser | 450 |
| Protocol client | 400 |
| Command tracer | 450 |
| Event-loop experiments | 350 |
| Data structure investigation tools | 350 |
| Atomicity experiments | 300 |
| Debugging utilities | 300 |
| Tests and integration utilities | 400 |
| **Total** | **3,000+** |

## M02 — Memory, Persistence & Performance

| Component | Target LOC |
|---|---:|
| Memory profiler | 450 |
| Encoding explorer | 300 |
| Expiration simulator | 300 |
| Eviction benchmark | 350 |
| RDB investigation tools | 350 |
| AOF investigation tools | 350 |
| Recovery testing | 350 |
| Performance benchmark engine | 400 |
| Tests and utilities | 300 |
| **Total** | **3,000+** |

## M03 — Distributed Redis

| Component | Target LOC |
|---|---:|
| Replication monitor | 400 |
| Sentinel monitor | 400 |
| Cluster explorer | 450 |
| Hash-slot calculator | 250 |
| Failover observation engine | 350 |
| Network failure simulator | 350 |
| Distributed lock experiments | 300 |
| Monitoring and reporting | 300 |
| Tests and integration utilities | 300 |
| **Total** | **3,100+** |

### LOC counting rules

Count:

- Working application code
- Protocol implementation
- Data-processing logic
- Benchmark implementations
- Diagnostic tools
- Integration tests
- Unit tests
- Meaningful automation scripts

Do not count:

- Blank lines
- Artificial padding
- Repeated boilerplate
- Duplicate implementations
- Comments pretending to be implementation
- Generated dependency files

Maintain a LOC report for every module.

---

# 🧠 8. ENGINEERING KNOWLEDGE CHECKPOINTS

Do not move to the next module just because you have read the previous one.

You must be able to explain and demonstrate the concepts.

## After M01

You should be able to answer:

1. How does Redis process a client command?
2. What is an event loop?
3. Why is non-blocking I/O useful?
4. What is RESP?
5. How does Redis identify commands?
6. How are keys organised?
7. What are Redis object encodings?
8. What does command atomicity mean?
9. How can you trace a command in Redis source?
10. What is the difference between a process and a thread?

## After M02

You should be able to answer:

1. Why is actual memory usage greater than raw payload size?
2. What is memory fragmentation?
3. How does Redis expiration work?
4. How do LRU and LFU differ?
5. What is RDB?
6. What is AOF?
7. What is AOF rewrite?
8. What is copy-on-write?
9. What is RPO?
10. What is RTO?
11. How do you measure p95 latency?
12. How can a hot key affect performance?

## After M03

You should be able to answer:

1. What is replication?
2. What is replication lag?
3. What is partial synchronisation?
4. What is replication backlog?
5. What is Sentinel?
6. What is quorum?
7. What is automatic failover?
8. What is Redis Cluster?
9. What are hash slots?
10. What is the difference between MOVED and ASK?
11. What is a network partition?
12. Why can replicas return stale data?
13. What is split brain?
14. What are the limitations of distributed locks?
15. When should you choose Sentinel over Cluster?

---

# 📝 9. ASSESSMENT SYSTEM

Each module has four assessment stages.

### Stage 1 — Conceptual Understanding

Explain concepts without memorising definitions.

Example:

Why can Redis process commands quickly even when many clients are connected?

### Stage 2 — Practical Implementation

Build the tools and experiments specified in the module.

### Stage 3 — Failure Investigation

Introduce controlled failures and explain the observed behaviour.

### Stage 4 — Engineering Documentation

Document:

- Architecture
- Implementation
- Test results
- Performance results
- Failure scenarios
- Trade-offs
- Limitations
- Improvements

### Suggested module scoring

| Category | Weight |
|---|---:|
| Conceptual understanding | 20% |
| Implementation | 30% |
| Practical experiments | 20% |
| Testing and debugging | 15% |
| Documentation | 15% |
| **Total** | **100%** |

Suggested completion threshold: 80%.

This is a learning checkpoint, not an official Redis certification score.

---

# 💼 10. INDUSTRY ENGINEERING SCENARIOS

Understanding a concept is one thing.

Understanding where it matters in industry is another.

## Scenario 01 — E-commerce caching infrastructure

Problem:

An e-commerce platform receives thousands of product requests.

Questions:

- How should Redis memory be managed?
- Which eviction policy might suit the cache?
- How will you measure hit ratio?
- What happens if Redis reaches its memory limit?
- How will you monitor hot keys?

Relevant modules: M01 and M02.

## Scenario 02 — Payment service availability

Problem:

A payment service depends on Redis.

The primary Redis node becomes unavailable.

Questions:

- How will failover work?
- What happens to pending operations?
- Can acknowledged writes be lost?
- How should the application reconnect?
- How will duplicate operations be prevented?

Relevant module: M03.

## Scenario 03 — Large-scale session storage

Problem:

Millions of user sessions are stored in Redis.

Questions:

- How should keys be designed?
- How will expiration work?
- What memory limit is appropriate?
- Which eviction policy is suitable?
- How will replication be monitored?

Relevant modules: M02 and M03.

## Scenario 04 — Real-time leaderboard

Problem:

A gaming platform maintains a large leaderboard.

Questions:

- How should sorted sets be used?
- What happens when the dataset grows?
- How should data be distributed?
- How will a hot key be identified?
- How will the cluster be monitored?

Relevant modules: M01, M02 and M03.

## Scenario 05 — Distributed background workers

Problem:

Multiple workers process jobs through Redis.

Questions:

- How will workers coordinate?
- What happens if one worker crashes?
- How do you prevent duplicate processing?
- How should retries work?
- How will distributed coordination be monitored?

Relevant modules: M01 and M03.

---

# 🎓 11. CSE CONNECTIONS

Redis engineering connects directly with core Computer Science.

| Redis Topic | CSE Subject |
|---|---|
| Hash tables | Data Structures |
| Skip lists | Data Structures |
| Event loop | Operating Systems |
| Processes and threads | Operating Systems |
| Non-blocking I/O | Computer Networks |
| RESP | Network Protocols |
| TCP sockets | Computer Networks |
| Memory allocation | Operating Systems |
| Copy-on-write | Operating Systems |
| RDB and AOF | File Systems |
| Replication | Distributed Systems |
| Sentinel | Fault Tolerance |
| Redis Cluster | Distributed Computing |
| Hash slots | Hashing |
| Distributed locks | Concurrency |
| Latency benchmarking | Performance Engineering |
| Recovery testing | Reliability Engineering |

This is where your CSE knowledge begins connecting into one complete engineering picture.

---

# 📖 12. OFFICIAL LEARNING RESOURCES

Use official documentation as the primary technical reference.

### Redis documentation

- Redis documentation: https://redis.io/docs/latest/
- Redis commands: https://redis.io/docs/latest/commands/
- Redis configuration: https://redis.io/docs/latest/operate/oss_and_stack/management/config/
- Redis persistence: https://redis.io/docs/latest/operate/oss_and_stack/management/persistence/
- Redis replication: https://redis.io/docs/latest/operate/oss_and_stack/management/replication/
- Redis Sentinel: https://redis.io/docs/latest/operate/oss_and_stack/management/sentinel/
- Redis Cluster: https://redis.io/docs/latest/operate/oss_and_stack/management/scaling/
- Redis source code: https://github.com/redis/redis

### Supporting concepts

- Linux manual pages: https://man7.org/linux/man-pages/
- Python documentation: https://docs.python.org/3/
- Docker documentation: https://docs.docker.com/
- Git documentation: https://git-scm.com/doc

### Reading strategy

Do not read every documentation page from top to bottom.

Follow this sequence:

```text
CONCEPT
   │
   ▼
OFFICIAL DOCUMENTATION
   │
   ▼
SOURCE INVESTIGATION
   │
   ▼
PRACTICAL EXPERIMENT
   │
   ▼
MEASUREMENT
   │
   ▼
ENGINEERING CONCLUSION
```

---

# 🏁 13. FINAL LEVEL 03 COMPLETION CHECKLIST

## Module 01 — Internal Architecture

- [ ] Redis server architecture understood.
- [ ] Event-loop architecture understood.
- [ ] Non-blocking I/O experiments completed.
- [ ] Command execution lifecycle traced.
- [ ] RESP2 and RESP3 studied.
- [ ] RESP parser implemented.
- [ ] Redis source code investigated.
- [ ] Internal data structures studied.
- [ ] Atomicity experiments completed.
- [ ] Debugging toolkit implemented.
- [ ] 3,000+ meaningful LOC target verified.
- [ ] Tests passed.

## Module 02 — Memory, Persistence & Performance

- [ ] Memory architecture understood.
- [ ] Memory profiling implemented.
- [ ] Internal encoding experiments completed.
- [ ] Fragmentation investigated.
- [ ] Expiration mechanisms understood.
- [ ] Eviction policies benchmarked.
- [ ] RDB experiments completed.
- [ ] AOF experiments completed.
- [ ] Copy-on-write investigated.
- [ ] Recovery testing completed.
- [ ] Benchmark engine implemented.
- [ ] Latency percentiles measured.
- [ ] 3,000+ meaningful LOC target verified.
- [ ] Tests passed.

## Module 03 — Distributed Redis

- [ ] Distributed-systems fundamentals understood.
- [ ] Replication configured.
- [ ] Replication lag measured.
- [ ] Sentinel configured.
- [ ] Automatic failover tested.
- [ ] Redis Cluster configured.
- [ ] Hash-slot calculator implemented.
- [ ] MOVED and ASK behaviour investigated.
- [ ] Resharding investigated.
- [ ] Consistency trade-offs understood.
- [ ] Network partition experiments completed.
- [ ] Distributed lock limitations understood.
- [ ] Recovery experiments completed.
- [ ] Monitoring toolkit implemented.
- [ ] 3,000+ meaningful LOC target verified.
- [ ] Tests passed.

---

# 🚀 14. WHAT COMES AFTER LEVEL 03?

Once you complete Level 03, you will have a much deeper understanding of Redis internals and distributed behaviour.

But engineering does not stop there.

```text
             REDIS MASTERY PATH
                     │
                     ▼
             L01 — UNDERSTAND
                     │
                     ▼
             L02 — IMPLEMENT
                     │
                     ▼
             L03 — ENGINEER
                     │
                     ▼
             L04 — EVALUATE
                     │
                     ▼
              L05 — OPERATE
                     │
                     ▼
             L06 — INNOVATE
```

### L04 — EVALUATE

Database comparison, workload analysis, architectural trade-offs, Redis versus other database technologies, and selecting the right technology for the right problem.

### L05 — OPERATE

Production deployment, observability, security, backup operations, incident response, capacity planning, disaster recovery and reliability engineering.

### L06 — INNOVATE

Advanced Redis internals, custom systems, performance research, advanced architecture and engineering experiments.

---

# ❤️ FINAL MESSAGE

Bhai, Level 03 ka objective Redis ke commands yaad karna nahi hai.

Imagine someone asks you:

**"Redis ka primary server crash ho gaya. Replica stale hai, memory pressure bhi hai, aur application requests fail kar rahi hain. Ab kya karoge?"**

A beginner might restart Redis and hope for the best. 😭

An engineer will investigate:

- Server health
- Replication state
- Failover status
- Memory pressure
- Persistence status
- Network connectivity
- Client behaviour
- Data integrity

And then make a decision based on evidence.

That is the difference between knowing a technology and engineering with it.

**Your target is not to become someone who can execute Redis commands.**

Your target is to become someone who can understand why Redis behaves the way it does, diagnose its failures and design systems around its real guarantees and limitations.

🔥 **LEVEL 03 — ENGINEER.**

Let's build the knowledge, the experiments and the engineering ability one module at a time. 🚀
