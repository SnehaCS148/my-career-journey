# 🔴 REDIS LEVEL 03 — MODULE 02
# Memory, Persistence & Performance Engineering

### 🧠 From Understanding Redis Internals to Engineering Reliable Redis Systems

> **Module Mission:** Understand how Redis manages memory, stores data persistently, recovers after failures, performs background operations and maintains predictable performance under real-world workloads.

---

# 🌟 00. WELCOME TO MODULE 02

Bhai, imagine karo tumne ek application banayi hai. 😎

Us application mein:

- 10,000 students ka data hai.
- 50,000 user sessions hain.
- 1 lakh products hain.
- Thousands of requests per second aa rahi hain.

Aur tumhara application Redis use kar raha hai.

Everything is working perfectly.

Suddenly...

💥 Server crash!

Server restart hua.

Aur ab question:

**Kya tumhara data abhi bhi available hai?**

Agar data memory mein tha, toh restart ke baad uska kya hua?

Redis data ko disk par kaise save karta hai?

Agar disk par backup available hai, toh Redis usse recover kaise karta hai?

Aur agar dataset itna bada ho gaya ki memory almost full hai, toh Redis kya karega?

Yahi Module 02 ke central questions hain.

## 00.1 — The Big Picture

Redis ko ek digital library imagine karo.

```text
                 🏢 REDIS SERVER
                       │
             ┌─────────┴─────────┐
             │                   │
             ▼                   ▼
        🧠 MEMORY             💾 STORAGE
             │                   │
       Active Data          Persistent Data
             │                   │
       Fast Access          Recovery Source
             │                   │
             └─────────┬─────────┘
                       │
                       ▼
                 🔄 RECOVERY
                       │
                       ▼
                 🟢 AVAILABLE
```

Memory is where Redis primarily operates on its dataset.

Persistence mechanisms help preserve data across restarts.

Performance engineering ensures the system remains responsive and efficient.

---

# 🎯 01. MODULE LEARNING OBJECTIVES

By the end of this module, you should be able to:

### Memory Engineering

- Understand virtual memory and physical memory.
- Understand Redis memory consumption.
- Differentiate dataset memory and process memory.
- Understand Redis object memory overhead.
- Understand memory allocation.
- Understand fragmentation.
- Understand memory eviction.
- Configure maximum memory limits.
- Understand memory policies.
- Analyse memory usage using Redis commands.
- Understand copy-on-write memory behaviour.
- Investigate memory-related latency.

### Persistence Engineering

- Understand why persistence is required.
- Understand RDB snapshots.
- Understand AOF persistence.
- Compare RDB and AOF.
- Understand RDB background saving.
- Understand AOF rewrite.
- Understand fsync policies.
- Understand crash recovery.
- Configure backups.
- Test recovery procedures.
- Understand persistence failure scenarios.

### Performance Engineering

- Understand Redis latency.
- Measure throughput.
- Understand command complexity.
- Investigate slow commands.
- Understand memory pressure.
- Understand pipelining.
- Understand batching.
- Benchmark Redis workloads.
- Profile CPU and memory.
- Identify bottlenecks.
- Build performance reports.

### Reliability Engineering

- Understand failure scenarios.
- Understand backup and restore.
- Understand durability trade-offs.
- Understand replication foundations.
- Understand persistence monitoring.
- Design recovery procedures.
- Build reliability testing tools.

## Mandatory implementation target

| Requirement | Target |
|---|---:|
| Core topics | 8 |
| Major projects | 8 |
| Practical labs | 18+ |
| Performance experiments | 10+ |
| Failure scenarios | 10+ |
| Meaningful implementation LOC | 3,500+ |
| Automated tests | Comprehensive |
| Documentation | Complete |

⚠️ The 3,500+ LOC target means actual implementation code, tests and useful utilities. It is not a claim that the code has already been written.

---

# 🗺️ 02. MODULE LEARNING MAP

```text
       REDIS LEVEL 03 — MODULE 02
                    │
                    ▼
          MEMORY ENGINEERING
                    │
       ┌────────────┼────────────┐
       │            │            │
       ▼            ▼            ▼
    MEMORY       ALLOCATION   FRAGMENTATION
    MODEL        & OBJECTS
       │            │            │
       └────────────┼────────────┘
                    │
                    ▼
             MEMORY EVICTION
                    │
                    ▼
             PERSISTENCE
                    │
         ┌──────────┴──────────┐
         │                     │
         ▼                     ▼
        RDB                   AOF
         │                     │
         └──────────┬──────────┘
                    │
                    ▼
              RECOVERY
                    │
                    ▼
            RELIABILITY
                    │
                    ▼
           PERFORMANCE
                    │
         ┌──────────┼──────────┐
         │          │          │
         ▼          ▼          ▼
      LATENCY   THROUGHPUT   PROFILING
         │          │          │
         └──────────┼──────────┘
                    │
                    ▼
             BENCHMARKING
                    │
                    ▼
           ENGINEERING PROJECTS
```

## Topic breakdown

| Topic | Name | Difficulty |
|---|---|---|
| M02.01 | Redis Memory Architecture & Memory Accounting | Beginner → Advanced |
| M02.02 | Memory Allocation, Fragmentation & Object Overhead | Intermediate → Advanced |
| M02.03 | Memory Limits, Eviction & Capacity Planning | Intermediate → Advanced |
| M02.04 | RDB Persistence & Snapshot Engineering | Intermediate → Advanced |
| M02.05 | AOF Persistence & Durability Engineering | Intermediate → Advanced |
| M02.06 | Recovery, Backup & Persistence Reliability | Advanced |
| M02.07 | Performance, Latency & Throughput Engineering | Intermediate → Advanced |
| M02.08 | Profiling, Benchmarking & Performance Optimisation | Advanced |

---

# 🧠 03. TOPIC 01 — REDIS MEMORY ARCHITECTURE & MEMORY ACCOUNTING

## 3.1 — First, what is memory?

Imagine tumhare paas ek notebook hai.

You write:

```text
Name: Aman
Age: 20
Course: CSE
```

Notebook mein information stored hai.

Computer bhi information store karta hai.

Computer memory is a storage area used by running programs to hold data and execution-related information.

For example:

- Browser stores active page information.
- Games store current game state.
- Python stores variables.
- Redis stores keys and values.

### Simple example

```python
name = "Aman"
age = 20
```

When Python executes this code, the runtime manages objects and associated memory.

Similarly, Redis maintains objects and data structures in memory.

## 3.2 — RAM vs Disk

Imagine:

- RAM = Study table.
- SSD = Bookshelf.

You keep the books you are currently using on your study table because accessing them is convenient.

Other books remain on the bookshelf.

```text
             COMPUTER
                 │
       ┌─────────┴─────────┐
       │                   │
       ▼                   ▼
      RAM                 SSD
       │                   │
    Memory              Storage
       │                   │
   Fast Access         Persistent
       │                   │
       ▼                   ▼
 Running Data        Saved Data
```

### RAM

RAM is volatile memory.

This means its contents do not normally survive a complete power loss.

### SSD / Disk

Persistent storage can preserve data across restarts and power loss, subject to hardware and storage-system behaviour.

### Why Redis uses RAM

Redis is designed primarily for fast in-memory data operations.

Instead of retrieving every value from disk, Redis can access its active dataset through memory.

This is one reason Redis can provide very low-latency operations.

But remember:

**In-memory does not automatically mean unlimited memory or zero latency.**

CPU, networking, memory pressure, operating-system scheduling and workload complexity all matter.

---

## 3.3 — What happens when Redis stores a key?

Execute:

```redis
SET student:name Aman
```

Conceptually, Redis must maintain:

```text
KEY:
student:name

VALUE:
Aman
```

But internally, this requires more than storing two plain text strings.

Redis may need:

- Key object representation.
- Value object representation.
- Dictionary entry.
- Hash-table metadata.
- Allocation metadata.
- Database bookkeeping.
- Expiration information when applicable.

### Visualisation

```text
               REDIS KEY
                  │
                  ▼
           DICTIONARY ENTRY
                  │
          ┌───────┴───────┐
          │               │
          ▼               ▼
         KEY             VALUE
          │               │
          ▼               ▼
       OBJECT          OBJECT
          │               │
          └───────┬───────┘
                  │
                  ▼
             MEMORY USED
```

This is a conceptual model, not an exact byte-level memory layout.

## 3.4 — What is memory overhead?

Suppose you store:

```text
Aman
```

The visible value contains only four characters.

But the total memory consumed may be larger.

Why?

Because the system needs metadata and data-structure bookkeeping.

Think of a school register.

The student's name is only one field.

But the register also needs:

- Page structure.
- Row information.
- Record organisation.
- Indexing information.

Similarly, Redis objects require internal metadata.

### Important distinction

```text
VISIBLE DATA ≠ TOTAL MEMORY CONSUMPTION
```

For example:

```redis
SET username Aman
```

The visible payload is small.

The actual memory footprint includes associated internal structures and allocator effects.

---

## 3.5 — Understand Redis memory metrics

Redis provides:

```redis
INFO MEMORY
```

Important fields include:

| Metric | Meaning |
|---|---|
| `used_memory` | Memory allocated by Redis's allocator for Redis-related use |
| `used_memory_human` | Human-readable used memory |
| `used_memory_rss` | Resident Set Size reported for the process |
| `used_memory_peak` | Peak allocator-reported memory usage |
| `used_memory_dataset` | Dataset-related memory estimate |
| `used_memory_overhead` | Memory overhead estimate |
| `mem_fragmentation_ratio` | RSS-to-allocator-memory ratio |
| `maxmemory` | Configured memory limit |
| `allocator_allocated` | Allocator-reported allocated memory, when available |
| `allocator_active` | Allocator active memory, when available |
| `allocator_resident` | Allocator resident memory, when available |

Exact fields and availability depend on the Redis version and allocator.

### Practical experiment

Execute:

```redis
INFO MEMORY
```

Record:

```text
used_memory:
used_memory_rss:
used_memory_peak:
used_memory_dataset:
used_memory_overhead:
mem_fragmentation_ratio:
maxmemory:
```

Then create a dataset:

```redis
SET user:1 Aman
SET user:2 Rahul
SET user:3 Sneha
```

Inspect memory again.

Observe the changes.

### Important lesson

Do not expect memory usage to increase by exactly the number of visible payload bytes.

Redis allocates objects, metadata and internal structures.

---

## 3.6 — What is Virtual Memory?

Before Redis memory accounting becomes advanced, understand virtual memory.

A process operates within a virtual address space.

The operating system maps virtual addresses to physical memory and other backing mechanisms.

```text
            REDIS PROCESS
                  │
                  ▼
          VIRTUAL ADDRESS SPACE
                  │
                  ▼
            OS MEMORY MANAGEMENT
                  │
          ┌───────┴────────┐
          │                │
          ▼                ▼
      PHYSICAL RAM     OTHER MAPPINGS
```

### Important terms

**Virtual address:** Address used by a process.

**Physical address:** Address associated with actual physical memory.

**Page:** A fixed-size unit used by virtual-memory systems.

**Page fault:** Event triggered when memory access requires operating-system handling because the required page is not currently mapped as expected.

**Memory mapping:** Association between virtual address ranges and backing resources.

Redis relies on the operating system's memory-management facilities.

---

## 3.7 — What is RSS?

RSS means Resident Set Size.

It estimates how much physical memory is currently resident for a process.

Suppose:

```text
Redis allocator memory = 500 MB
Redis RSS             = 650 MB
```

The difference can arise from allocator behaviour, shared mappings, memory fragmentation and other process-memory effects.

RSS and Redis's `used_memory` are not the same metric.

### Why is this important?

Imagine Redis reports:

```text
used_memory = 500 MB
```

But your server monitoring dashboard reports:

```text
RSS = 650 MB
```

You should not immediately assume Redis has leaked 150 MB.

Investigate the allocator and process memory accounting first.

---

## 3.8 — Redis memory investigation dashboard

Build a small Python utility.

```python
import redis


client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)


def get_memory_report():
    info = client.info("memory")

    fields = [
        "used_memory",
        "used_memory_rss",
        "used_memory_peak",
        "used_memory_dataset",
        "used_memory_overhead",
        "mem_fragmentation_ratio",
        "maxmemory",
    ]

    return {
        field: info.get(field)
        for field in fields
    }


if __name__ == "__main__":
    report = get_memory_report()

    for name, value in report.items():
        print(f"{name}: {value}")
```

### Extend the tool

Add:

- JSON export.
- CSV export.
- Historical memory snapshots.
- Memory trend calculation.
- Configured maxmemory inspection.
- Warning thresholds.
- Report generation.

### Topic 01 completion checklist

- [ ] Understand RAM.
- [ ] Understand persistent storage.
- [ ] Understand virtual memory.
- [ ] Understand RSS.
- [ ] Understand Redis memory accounting.
- [ ] Understand memory overhead.
- [ ] Inspect INFO MEMORY.
- [ ] Compare used_memory and RSS.
- [ ] Build memory reporting utility.

---

# 🧬 04. TOPIC 02 — MEMORY ALLOCATION, FRAGMENTATION & OBJECT OVERHEAD

Now we enter the memory-engineering laboratory. 🔬

## 4.1 — What is memory allocation?

Imagine you have a cupboard.

You need space for:

- 2 books.
- 1 laptop.
- 5 notebooks.

You arrange space for each item.

A program also needs memory for objects.

Memory allocation means reserving memory for data.

Example in C:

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

Here:

- `malloc()` requests memory.
- `number` stores the pointer.
- `free()` releases the allocation.

Redis is written primarily in C and manages memory through its internal allocation and object systems.

---

## 4.2 — What is a memory allocator?

A memory allocator manages memory allocation and deallocation requests.

Think of it as a warehouse manager.

You ask for storage space.

The allocator finds a suitable region and returns it.

When you no longer need the memory, it manages the released space.

Redis can use different memory allocators depending on build and platform configuration.

Common examples include:

- jemalloc
- libc allocator

Do not assume every Redis deployment uses the same allocator.

Inspect your actual build and runtime environment.

---

## 4.3 — Allocation lifecycle

```text
          APPLICATION REQUEST
                   │
                   ▼
            MEMORY ALLOCATION
                   │
                   ▼
             MEMORY RESERVED
                   │
                   ▼
              DATA STORED
                   │
                   ▼
              DATA UPDATED
                   │
                   ▼
            MEMORY RELEASED
```

### Practical C experiment

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {

    char *buffer = malloc(100);

    if (buffer == NULL) {
        perror("malloc");
        return 1;
    }

    strcpy(buffer, "Redis Memory Lab");

    printf("%s\n", buffer);

    free(buffer);

    return 0;
}
```

Study:

- Allocation.
- Pointer ownership.
- Allocation failure.
- Deallocation.
- Memory leaks.

---

## 4.4 — What is memory fragmentation?

Imagine a parking area.

There are 10 parking spaces.

Some cars enter and leave.

After multiple operations, empty spaces may become scattered.

A large vehicle may not fit into a suitable contiguous region even though total free space exists.

This is an analogy for fragmentation.

Memory fragmentation happens when memory availability becomes inefficient because free or allocated regions are arranged in ways that reduce effective utilisation.

### Visual example

```text
INITIAL MEMORY

[████████████████████████████]


AFTER MULTIPLE ALLOCATIONS

[████][██][█████][███][████]


AFTER SOME RELEASES

[████][  ][█████][  ][████]


FRAGMENTED LAYOUT

[████][  ][█████][  ][████]
```

This is conceptual. Real allocators use more sophisticated structures.

### Why fragmentation matters

It can contribute to:

- RSS growth.
- Inefficient memory utilisation.
- Higher memory pressure.
- Allocation overhead.
- Operational surprises.

---

## 4.5 — Redis memory fragmentation ratio

Inspect:

```redis
INFO MEMORY
```

Look for:

```text
mem_fragmentation_ratio
```

A ratio above 1 can indicate that process RSS is greater than Redis's allocator-reported memory.

However, it is not a complete fragmentation diagnosis.

The ratio can also be affected by:

- Allocator behaviour.
- Shared memory.
- Copy-on-write.
- Operating-system memory accounting.
- Other process mappings.

### Important warning

Do not treat:

```text
mem_fragmentation_ratio > 1
```

as automatic proof of a memory leak.

Interpret the metric together with RSS, allocator metrics and workload history.

---

## 4.6 — Memory fragmentation types

### Internal fragmentation

Allocated blocks may contain unused space.

Example:

```text
Requested: 30 bytes
Allocated: 40 bytes

Unused: 10 bytes
```

### External fragmentation

Free memory may be divided into scattered regions.

Example:

```text
[USED][FREE][USED][FREE][USED]
```

A large allocation may be difficult to satisfy from the available free regions.

### Redis investigation

Study allocator metrics and memory behaviour under:

1. Many small allocations.
2. Many large allocations.
3. Repeated key creation.
4. Repeated key deletion.
5. Mixed-size workloads.
6. Dataset churn.

---

## 4.7 — What is copy-on-write?

This is one of the most important concepts in Redis persistence engineering.

Imagine you have a photocopy of a document.

Two people initially share the same content.

If one person modifies a section, the system needs a separate copy for the changed data.

This is the basic idea of copy-on-write.

Operating systems can use copy-on-write memory semantics after a process fork.

Redis uses background child processes for operations such as RDB snapshotting and AOF rewriting in relevant implementations.

After a fork, parent and child initially share memory pages.

When a page is modified, the operating system may create a private copy.

### Visualisation

```text
             BEFORE FORK

             REDIS MEMORY
                  │
                  ▼
             SHARED PAGES


             AFTER FORK

          ┌──────────────┐
          │              │
          ▼              ▼
      PARENT          CHILD
          │              │
          └──────┬───────┘
                 │
          SHARED MEMORY PAGES
                 │
                 ▼
           PAGE MODIFIED
                 │
                 ▼
          COPY-ON-WRITE
                 │
          ┌──────┴──────┐
          │             │
          ▼             ▼
     PARENT PAGE    CHILD PAGE
```

### Why does this matter?

Suppose Redis has a large dataset.

A background persistence operation starts.

The parent continues handling writes.

As pages are modified, copy-on-write can increase memory consumption.

Therefore, persistence operations can create additional memory pressure.

### Important engineering lesson

A Redis instance that comfortably fits in RAM during normal operation may need significantly more headroom during background persistence.

---

## 4.8 — Copy-on-write experiment

Use an isolated Redis instance.

1. Populate a large dataset.
2. Record RSS.
3. Trigger an RDB background save.
4. Continue modifying keys.
5. Monitor RSS during the save.
6. Observe copy-on-write-related metrics where available.
7. Compare the results.

Inspect:

```redis
INFO MEMORY
```

And:

```redis
INFO PERSISTENCE
```

Depending on Redis version, inspect fields such as:

- `current_cow_size`
- `current_cow_peak`
- `rdb_last_cow_size`
- AOF-related copy-on-write metrics

Field availability depends on version and operation.

### Topic 02 completion checklist

- [ ] Understand memory allocation.
- [ ] Understand allocators.
- [ ] Understand memory deallocation.
- [ ] Understand fragmentation.
- [ ] Distinguish internal and external fragmentation.
- [ ] Understand allocator metrics.
- [ ] Understand copy-on-write.
- [ ] Understand fork-based memory implications.
- [ ] Run memory churn experiments.
- [ ] Measure memory during persistence.

---

# 🚦 05. TOPIC 03 — MEMORY LIMITS, EVICTION & CAPACITY PLANNING

Imagine your laptop has 16 GB RAM.

You open:

- Browser.
- Android Studio.
- VS Code.
- Redis.
- Docker.
- Multiple terminals.

Eventually, memory becomes limited.

Redis servers face the same problem.

Memory is a finite resource.

---

## 5.1 — What is maxmemory?

Redis supports a memory limit through:

```redis
CONFIG SET maxmemory 500mb
```

This sets a runtime maximum-memory configuration for the instance.

Check:

```redis
CONFIG GET maxmemory
```

Also inspect:

```redis
INFO MEMORY
```

### Important distinction

The `maxmemory` setting is not an absolute cap on every byte of process RSS.

It is a Redis memory-management limit used by its eviction and write-admission behaviour.

Some memory overhead, replication buffers, persistence-related memory and operating-system allocations can affect actual process memory beyond the configured dataset limit.

---

## 5.2 — What happens when memory is full?

Imagine a school locker system.

All lockers are occupied.

A new student arrives and needs a locker.

The school must decide:

1. Reject the request.
2. Remove an old locker assignment.
3. Remove a locker according to a priority policy.

Redis uses memory policies to decide what happens when its maxmemory threshold is reached.

This is called eviction.

---

## 5.3 — What is eviction?

Eviction means removing keys to make memory available.

Redis supports multiple eviction policies.

### Important policies

| Policy | Behaviour |
|---|---|
| `noeviction` | Reject commands that need additional memory |
| `allkeys-lru` | Evict keys using approximate LRU across all keys |
| `volatile-lru` | Evict eligible keys with expiration using approximate LRU |
| `allkeys-lfu` | Evict keys using approximate LFU across all keys |
| `volatile-lfu` | Evict eligible expiring keys using approximate LFU |
| `allkeys-random` | Evict random keys from all keys |
| `volatile-random` | Evict random eligible expiring keys |
| `volatile-ttl` | Prefer eligible keys with shorter remaining TTL |

If no eligible key exists under a volatile policy, Redis may be unable to evict anything and may reject writes that require additional memory.

---

## 5.4 — Understand LRU

LRU means Least Recently Used.

Imagine you have a desk with limited space.

You frequently use three notebooks.

Another notebook has not been used for months.

If you need space, you may remove the least recently used notebook.

```text
KEY A → Used recently
KEY B → Used 2 minutes ago
KEY C → Not used for 30 days

LRU preference:

Remove KEY C first.
```

Redis uses approximate LRU algorithms rather than maintaining a perfect global ordering of every key.

This helps control the overhead of eviction tracking.

---

## 5.5 — Understand LFU

LFU means Least Frequently Used.

Imagine a library.

Some books are borrowed every day.

Some books are almost never borrowed.

If the library needs to free space, it may remove the least frequently requested books.

LFU focuses on access frequency rather than only recency.

Redis implements approximate LFU behaviour.

### LRU vs LFU

| Feature | LRU | LFU |
|---|---|---|
| Full form | Least Recently Used | Least Frequently Used |
| Main idea | Recency | Frequency |
| Best suited to | Recent-access locality | Repeated-access popularity |
| Potential weakness | Frequently used but temporarily idle items may be evicted | Previously popular keys may remain favoured |

Neither policy is universally best.

Choose based on workload.

---

## 5.6 — What are volatile keys?

A volatile key is a key with an expiration set.

Example:

```redis
SET session:101 active EX 300
```

This key has a TTL.

A key without an expiration:

```redis
SET profile:101 Aman
```

is not volatile.

This distinction matters because `volatile-*` policies only consider eligible expiring keys.

### Practical experiment

```redis
SET key:permanent value
SET key:temporary value EX 60
```

Inspect:

```redis
TTL key:permanent
TTL key:temporary
```

Observe:

```text
key:permanent → -1
key:temporary → positive TTL
```

---

## 5.7 — Configure an eviction policy

For an isolated test environment:

```redis
CONFIG SET maxmemory 100mb
CONFIG SET maxmemory-policy allkeys-lru
```

Check:

```redis
CONFIG GET maxmemory-policy
```

Generate a workload that gradually fills memory.

Observe:

```redis
INFO MEMORY
INFO STATS
```

Look for:

```text
evicted_keys
```

### Safety warning

Do not change production memory limits or eviction policies without understanding their effect on application data.

Eviction can delete keys your application considers important.

---

## 5.8 — What is cache eviction vs database data loss?

This is an important architecture question.

If Redis is being used as a cache, eviction may be acceptable because the source of truth exists elsewhere.

If Redis is being used as the primary data store, eviction can be dangerous.

Example:

```text
CACHE ARCHITECTURE

Application
    │
    ▼
Redis Cache
    │
    ▼
Primary Database
```

If a cache key is evicted, the application can reload it from the primary database.

But:

```text
PRIMARY DATA STORE

Application
    │
    ▼
Redis
```

If important data is evicted, it may be lost from the active dataset unless it can be recovered from another durable source.

**Eviction policy must match the application's data semantics.**

---

## 5.9 — Capacity planning

Imagine your application currently stores:

```text
10,000 users
```

Next month, it may store:

```text
100,000 users
```

You need to estimate memory requirements.

A simplified planning model:

```text
Estimated memory =
Dataset memory
+ Object overhead
+ Keyspace overhead
+ Operational headroom
```

For persistence-heavy workloads, also consider copy-on-write headroom.

### Example

Suppose:

```text
Dataset estimate:          2 GB
Metadata estimate:       300 MB
Operational headroom:      1 GB
Persistence headroom:      1 GB
```

Planning estimate:

```text
4.3 GB
```

This is illustrative, not a universal sizing formula.

Actual sizing must be measured under representative workloads.

### Capacity planning report

Record:

- Average value size.
- Number of keys.
- Data structure distribution.
- Expiration distribution.
- Memory per key.
- Peak concurrent clients.
- Persistence activity.
- Replication buffers.
- Expected growth.
- Safety margin.

### Topic 03 completion checklist

- [ ] Understand maxmemory.
- [ ] Understand eviction.
- [ ] Understand noeviction.
- [ ] Understand LRU.
- [ ] Understand LFU.
- [ ] Understand volatile keys.
- [ ] Compare eviction policies.
- [ ] Configure test eviction.
- [ ] Measure evicted keys.
- [ ] Design capacity plan.
- [ ] Distinguish cache and primary-store requirements.

---

# 💾 06. TOPIC 04 — RDB PERSISTENCE & SNAPSHOT ENGINEERING

Now the most important question:

**How does Redis save data so it can survive a restart?**

Welcome to persistence engineering. 🧠

---

## 6.1 — What is persistence?

Persistence means preserving data beyond the lifetime of a running process.

Imagine tum notebook mein assignment likh rahe ho.

If you close the notebook without saving your digital document, your work may disappear.

But if you save it, you can open it later.

Redis persistence provides mechanisms for saving data to durable storage.

Two major mechanisms:

1. RDB
2. AOF

---

## 6.2 — What is RDB?

RDB stands for Redis Database Backup.

It is Redis's snapshot-based persistence mechanism.

A snapshot captures a representation of the dataset at a particular point in time.

Imagine taking a photograph of a classroom.

The photograph captures the classroom's state at that moment.

Similarly, an RDB snapshot captures Redis dataset state.

```text
              REDIS DATASET
                    │
                    ▼
              SNAPSHOT EVENT
                    │
                    ▼
                RDB FILE
                    │
                    ▼
             PERSISTENT STORAGE
```

### Why use RDB?

- Compact point-in-time snapshots.
- Convenient backup files.
- Useful for recovery.
- Efficient transfer of snapshots.
- Useful for certain replication and deployment workflows.

---

## 6.3 — How does RDB snapshotting work?

Redis can create an RDB snapshot using background saving.

A simplified workflow:

```text
                REDIS SERVER
                     │
                     ▼
                SAVE REQUEST
                     │
                     ▼
                   FORK
                     │
          ┌──────────┴──────────┐
          │                     │
          ▼                     ▼
        PARENT                CHILD
          │                     │
      Handles Writes        Creates RDB
          │                     │
          │                     ▼
          │                 RDB FILE
          │                     │
          └──────────┬──────────┘
                     │
                     ▼
             BACKGROUND SAVE DONE
```

This is a conceptual representation of background snapshotting.

The exact implementation includes operating-system and Redis-specific details.

### Why fork?

Forking allows the child process to work with a snapshot of the parent's address space using copy-on-write semantics.

The parent can continue processing commands while the child creates the snapshot.

However, copy-on-write may increase memory usage.

---

## 6.4 — SAVE vs BGSAVE

Redis supports:

```redis
SAVE
```

and:

```redis
BGSAVE
```

### SAVE

Performs an RDB save synchronously.

It can block normal command processing while the snapshot is written.

### BGSAVE

Starts background RDB saving.

The child process performs the snapshot work.

### Comparison

| Feature | SAVE | BGSAVE |
|---|---|---|
| Execution | Synchronous | Background |
| Main command processing | Can block | Can continue |
| Child process | Not used for ordinary synchronous save | Uses background child process |
| Production suitability | Usually avoid during normal serving | Common snapshot approach |

### Practical experiment

Run:

```redis
BGSAVE
```

Inspect:

```redis
INFO PERSISTENCE
```

Observe:

- `rdb_bgsave_in_progress`
- `rdb_last_bgsave_status`
- `rdb_last_save_time`

Field availability may vary by release.

---

## 6.5 — Automatic RDB snapshots

Redis supports configurable snapshot rules.

Example configuration:

```conf
save 900 1
save 300 10
save 60 10000
```

Conceptually:

- Save if at least 1 write occurs within 900 seconds.
- Save if at least 10 writes occur within 300 seconds.
- Save if at least 10,000 writes occur within 60 seconds.

These are independent trigger conditions.

### Important

The example is a configuration illustration.

Actual production settings must be based on recovery-point objectives, workload and operational requirements.

---

## 6.6 — What is RPO?

RPO means Recovery Point Objective.

It describes how much data loss, measured in time, an organisation can tolerate after a failure.

Imagine:

Your latest successful snapshot is 10 minutes old.

The server crashes.

Some writes performed after that snapshot may not be present in the recovered dataset.

If your organisation can tolerate losing at most 10 minutes of data, that may satisfy its RPO under the assumed failure scenario.

### Example

```text
Last snapshot: 10:00

Server crash: 10:08

Potential recovery point:
10:00 snapshot
```

Potentially lost writes:

10:00–10:08.

Actual outcome depends on persistence configuration and any other durable mechanisms.

---

## 6.7 — RDB file configuration

Inspect:

```redis
CONFIG GET dir
CONFIG GET dbfilename
```

Typical configuration:

```conf
dir /var/lib/redis
dbfilename dump.rdb
```

The exact directory depends on deployment.

### Verify snapshot file

Linux:

```bash
ls -lh /var/lib/redis/
```

Windows environments may use a different data directory.

### Important operational rule

A successful `BGSAVE` command submission does not alone prove the snapshot has completed successfully.

Verify the completion status.

---

## 6.8 — RDB recovery

When Redis starts, it can load a valid configured RDB file.

Simplified recovery:

```text
              REDIS STARTUP
                    │
                    ▼
            CHECK PERSISTENCE
                    │
                    ▼
             FIND RDB FILE
                    │
                    ▼
              VALIDATE FILE
                    │
                    ▼
             LOAD DATASET
                    │
                    ▼
              READY TO SERVE
```

A corrupted or incompatible file can cause loading problems.

Therefore:

- Verify backup integrity.
- Preserve known-good backups.
- Test restoration.
- Keep backup copies outside the Redis host.
- Record Redis version and deployment configuration.

---

## 6.9 — RDB snapshot engineering lab

### Objective

Build a complete RDB backup experiment.

Steps:

1. Start an isolated Redis instance.
2. Insert sample keys.
3. Record the dataset.
4. Execute `BGSAVE`.
5. Monitor persistence status.
6. Locate the generated RDB file.
7. Copy it to a backup location.
8. Start a separate test instance using a copy.
9. Verify recovered keys.
10. Document the results.

### Suggested data

```redis
SET student:1 Aman
SET student:2 Rahul

HSET course:101 name Redis duration 30

LPUSH tasks task1 task2 task3
```

### Verification

```redis
GET student:1
HGETALL course:101
LRANGE tasks 0 -1
```

### Topic 04 completion checklist

- [ ] Understand persistence.
- [ ] Understand RDB.
- [ ] Understand snapshotting.
- [ ] Understand SAVE.
- [ ] Understand BGSAVE.
- [ ] Understand fork.
- [ ] Understand copy-on-write implications.
- [ ] Understand automatic save rules.
- [ ] Understand RPO.
- [ ] Configure RDB.
- [ ] Verify RDB creation.
- [ ] Restore a test RDB backup.

---

# 📝 07. TOPIC 05 — AOF PERSISTENCE & DURABILITY ENGINEERING

RDB snapshots save dataset state.

But what if you want a persistence mechanism that records write operations?

Meet AOF. 😎

---

## 7.1 — What is AOF?

AOF stands for Append Only File.

It records Redis write operations in a log-like persistence file.

Imagine you are maintaining a diary.

Every time you do something important, you write an entry.

```text
10:00 — Created account
10:05 — Deposited money
10:10 — Updated profile
10:15 — Purchased product
```

AOF follows a similar concept.

Redis records commands that can reconstruct the dataset.

```text
APPLICATION WRITES
        │
        ▼
    REDIS COMMAND
        │
        ▼
     AOF BUFFER
        │
        ▼
   AOF PERSISTENCE
        │
        ▼
    DISK FILE
```

---

## 7.2 — Why AOF?

Suppose your last RDB snapshot happened at 10:00.

Your server crashes at 10:08.

If you only have that snapshot, writes after 10:00 may be lost.

AOF can provide a more recent persistence history depending on its fsync policy.

It can reduce the amount of data lost after certain failures.

However, durability depends on:

- AOF configuration.
- Fsync policy.
- Operating-system behaviour.
- Storage hardware.
- Filesystem guarantees.
- Failure type.

No configuration should be described as an unconditional guarantee against every possible hardware or storage failure.

---

## 7.3 — Enable AOF

AOF can be configured through:

```conf
appendonly yes
```

Inspect runtime configuration:

```redis
CONFIG GET appendonly
```

Inspect AOF status:

```redis
INFO PERSISTENCE
```

Important fields may include:

- `aof_enabled`
- `aof_rewrite_in_progress`
- `aof_last_write_status`
- `aof_last_bgrewrite_status`
- `aof_current_size`
- `aof_base_size`

Exact metrics depend on Redis version.

---

## 7.4 — AOF fsync policies

One of the most important settings:

```conf
appendfsync
```

Redis supports three common policies.

### Policy 1 — always

```conf
appendfsync always
```

Synchronises AOF data after every write operation according to the configured persistence mechanism.

This generally offers stronger durability at the cost of higher write latency and storage I/O.

### Policy 2 — everysec

```conf
appendfsync everysec
```

Performs fsync approximately once per second.

This is a commonly used balance between performance and durability.

A failure can still result in recent writes being lost.

### Policy 3 — no

```conf
appendfsync no
```

Leaves the timing of syncing to the operating system.

This can improve write performance but offers less predictable durability.

### Comparison

| Policy | Durability intent | Performance impact |
|---|---|---|
| always | Stronger write persistence | Higher potential latency |
| everysec | Balanced durability and performance | Moderate overhead |
| no | OS-controlled syncing | Lower explicit sync overhead |

These descriptions are trade-off summaries, not absolute guarantees.

---

## 7.5 — Understand fsync

Fsync is an operating-system operation used to request synchronisation of file data to persistent storage.

Imagine writing something in a notebook but not saving the document.

The information may be present in an application buffer but not yet safely persisted.

Fsync is part of the process that asks the operating system to flush file data to storage.

Important distinction:

- Writing to a file is not automatically the same as durable storage.
- Data in an operating-system page cache may not yet be on persistent media.
- Actual guarantees depend on the storage stack.

---

## 7.6 — What is AOF rewrite?

Imagine you maintain a diary.

At the beginning:

```text
SET balance 100
INCR balance
INCR balance
DECR balance
```

After many operations, the log becomes long.

But the final state is simply:

```text
balance = 101
```

You could create a more compact history that reconstructs the current dataset without retaining every historical command.

This is the idea behind AOF rewrite.

AOF rewrite creates a more compact representation of the current dataset.

### Simplified workflow

```text
             EXISTING AOF
                  │
                  ▼
             AOF REWRITE
                  │
                  ▼
        CHILD CREATES NEW BASE
                  │
                  ▼
         PARENT TRACKS NEW WRITES
                  │
                  ▼
           INCREMENTAL CHANGES
                  │
                  ▼
          FINALISE NEW AOF
                  │
                  ▼
           REPLACE OLD HISTORY
```

Redis uses a carefully coordinated process to preserve writes during rewrite.

The exact implementation depends on Redis version.

---

## 7.7 — Trigger AOF rewrite

Command:

```redis
BGREWRITEAOF
```

This requests background AOF rewriting.

Inspect:

```redis
INFO PERSISTENCE
```

Observe:

```text
aof_rewrite_in_progress
aof_last_bgrewrite_status
aof_current_size
aof_base_size
```

### Experiment

1. Enable AOF.
2. Create several keys.
3. Update the same key repeatedly.
4. Inspect AOF file size.
5. Trigger rewrite.
6. Inspect file size again.
7. Verify the resulting dataset.
8. Record rewrite status.

---

## 7.8 — Multi-part AOF

Modern Redis versions support multi-part AOF organisation.

AOF may include:

- Base file.
- Incremental files.
- Manifest metadata.

The exact on-disk structure and filenames are version-dependent.

Investigate your selected Redis release.

### Why multi-part AOF?

It supports a more manageable persistence and rewrite workflow.

Study:

- AOF manifest.
- Base AOF.
- Incremental AOF.
- Rewrite lifecycle.
- File rotation.
- Recovery behaviour.

Do not assume every Redis installation has the same AOF directory layout.

---

## 7.9 — AOF recovery

When Redis starts with AOF enabled, it can replay the persisted write history to reconstruct the dataset.

Simplified:

```text
             REDIS STARTUP
                   │
                   ▼
              AOF ENABLED?
                   │
                   ▼
             READ AOF FILES
                   │
                   ▼
            REPLAY OPERATIONS
                   │
                   ▼
             RECONSTRUCT DATA
                   │
                   ▼
               READY
```

Malformed or truncated AOF content can cause recovery problems.

Redis provides tools and startup behaviour to handle certain truncated-file cases.

Do not manually modify production AOF files without a verified recovery procedure.

---

## 7.10 — RDB vs AOF

This is a major interview topic.

| Feature | RDB | AOF |
|---|---|---|
| Persistence model | Snapshot | Write-operation log |
| Main purpose | Point-in-time dataset snapshot | Record write operations |
| File characteristics | Snapshot representation | Command-based persistence history |
| Recovery | Load snapshot | Replay persisted operations |
| File size | Often compact | Can grow without rewrite |
| Write overhead | Snapshot-related overhead | Depends on append and fsync policy |
| Recovery time | Often faster for suitable datasets | Can take longer due to replay |
| Durability | Depends on snapshot frequency | Depends on fsync configuration |

### Can Redis use both?

Yes.

Redis can use RDB and AOF together.

This provides multiple persistence mechanisms.

However, the precise recovery behaviour and precedence depend on configuration and Redis version.

### Engineering decision

For a real application, choose based on:

- Acceptable data loss.
- Recovery time.
- Write throughput.
- Dataset size.
- Storage reliability.
- Backup requirements.

---

## 7.11 — AOF engineering lab

Build an AOF experiment.

Requirements:

1. Start Redis with AOF enabled.
2. Execute different write commands.
3. Inspect AOF files.
4. Compare `always`, `everysec` and `no`.
5. Measure write latency.
6. Trigger AOF rewrite.
7. Restart Redis.
8. Verify recovery.
9. Test a controlled failure scenario.
10. Document results.

### Topic 05 completion checklist

- [ ] Understand AOF.
- [ ] Understand append-only persistence.
- [ ] Understand fsync.
- [ ] Understand `always`.
- [ ] Understand `everysec`.
- [ ] Understand `no`.
- [ ] Understand AOF rewrite.
- [ ] Understand multi-part AOF.
- [ ] Understand AOF recovery.
- [ ] Compare AOF and RDB.
- [ ] Measure write latency.
- [ ] Verify AOF recovery.

---

# 🛡️ 08. TOPIC 06 — RECOVERY, BACKUP & PERSISTENCE RELIABILITY

A backup is not useful merely because a file exists.

**A backup is useful when you can successfully restore it.**

This topic focuses on recovery engineering.

---

## 8.1 — What is a backup?

A backup is a separate copy of data maintained so it can be restored after data loss or corruption.

Example:

```text
             REDIS SERVER
                  │
                  ▼
               RDB FILE
                  │
                  ▼
             BACKUP COPY
                  │
          ┌───────┴────────┐
          │                │
          ▼                ▼
       STORAGE A        STORAGE B
```

A backup stored only on the same failed disk may not protect against disk failure.

---

## 8.2 — What is RTO?

RTO means Recovery Time Objective.

It is the maximum acceptable time required to restore a service after disruption.

Example:

```text
Service failure: 10:00

Service restored: 10:12

Recovery time: 12 minutes
```

If your RTO is 15 minutes, the example meets that target.

### RPO vs RTO

| Concept | Meaning |
|---|---|
| RPO | How much data loss in time is acceptable |
| RTO | How long service recovery may take |

Remember:

- RPO = acceptable data-loss window.
- RTO = acceptable downtime window.

---

## 8.3 — Persistence failure scenarios

Study these scenarios:

### Scenario A — Redis process crash

The Redis process terminates unexpectedly.

Questions:

- What was the latest successful RDB snapshot?
- Was AOF enabled?
- What was the fsync policy?
- Can Redis recover?

### Scenario B — Operating system crash

The host operating system fails.

Questions:

- Which data was persisted?
- What was in the page cache?
- Was storage synchronisation completed?

### Scenario C — Disk failure

The persistence disk becomes unavailable.

Questions:

- Is there an external backup?
- Can the backup be restored on another machine?
- Is the backup recent enough?

### Scenario D — Corrupted persistence file

The RDB or AOF file is corrupted.

Questions:

- Is there a previous known-good backup?
- Can the file be validated?
- What recovery procedure exists?

### Scenario E — Accidental data deletion

An application accidentally deletes important keys.

Questions:

- Can the deletion be reversed?
- Is a backup available?
- Can the dataset be restored selectively?

### Scenario F — Incorrect configuration

A configuration change disables the expected persistence mechanism.

Questions:

- How is configuration monitored?
- How quickly is the mistake detected?
- Is the recovery process documented?

---

## 8.4 — Build a backup strategy

A practical backup strategy should define:

1. Backup frequency.
2. Backup retention.
3. Backup location.
4. Backup encryption.
5. Backup integrity checks.
6. Restore testing.
7. Access control.
8. Recovery ownership.
9. Recovery documentation.
10. Monitoring and alerts.

### Example backup schedule

| Backup | Frequency | Retention |
|---|---|---|
| Snapshot | Every 6 hours | 7 days |
| Daily backup | Daily | 30 days |
| Weekly backup | Weekly | 12 weeks |
| Monthly archive | Monthly | 12 months |

This is an illustrative policy.

Real schedules should follow business requirements and data sensitivity.

---

## 8.5 — Backup verification

Suppose your backup script says:

```text
Backup completed successfully.
```

Is that enough?

No.

You must verify:

- File exists.
- File size is reasonable.
- File is readable.
- Integrity checks pass where supported.
- Backup corresponds to the expected Redis dataset.
- Restoration works.

### Example backup verification utility

```python
from pathlib import Path
import hashlib


def sha256_file(path: Path) -> str:

    digest = hashlib.sha256()

    with path.open("rb") as file:

        for chunk in iter(
            lambda: file.read(1024 * 1024),
            b""
        ):
            digest.update(chunk)

    return digest.hexdigest()


def verify_backup(path: str):

    file_path = Path(path)

    if not file_path.exists():
        raise FileNotFoundError(file_path)

    if not file_path.is_file():
        raise ValueError("Backup path is not a file")

    if file_path.stat().st_size == 0:
        raise ValueError("Backup file is empty")

    return {
        "path": str(file_path),
        "size": file_path.stat().st_size,
        "sha256": sha256_file(file_path),
    }
```

This verifies file existence, size and checksum.

It does not prove the RDB file is semantically valid or restorable.

For that, perform an actual restore test.

---

## 8.6 — Disaster recovery drill

Create a controlled exercise.

```text
          NORMAL OPERATION
                 │
                 ▼
           CREATE DATASET
                 │
                 ▼
          CREATE BACKUP
                 │
                 ▼
           STOP TEST SERVER
                 │
                 ▼
         SIMULATE DATA LOSS
                 │
                 ▼
          RESTORE BACKUP
                 │
                 ▼
           VERIFY DATASET
                 │
                 ▼
          MEASURE RECOVERY
```

Record:

```text
Backup time:
Backup size:
Restore start:
Restore finish:
Recovery duration:
Keys verified:
Missing keys:
Corruption detected:
RTO achieved:
RPO achieved:
```

---

## 8.7 — Persistence monitoring

Inspect:

```redis
INFO PERSISTENCE
```

Monitor:

- Last successful RDB save.
- RDB save status.
- RDB save in progress.
- AOF enabled status.
- AOF write status.
- AOF rewrite status.
- Persistence errors.
- Persistence duration.

Build alerts for:

- Failed snapshot.
- Failed AOF write.
- Unexpected AOF disablement.
- Excessive persistence duration.
- Unexpected backup absence.
- Insufficient disk space.

---

## 8.8 — Persistence and replication foundations

Persistence and replication solve different problems.

### Persistence

Preserves data through storage mechanisms.

```text
REDIS INSTANCE
      │
      ▼
  RDB / AOF
      │
      ▼
    DISK
```

### Replication

Maintains data on another Redis instance.

```text
        PRIMARY
           │
           ▼
       REPLICATION
           │
           ▼
        REPLICA
```

A replica is not automatically a backup.

Why?

If an application accidentally deletes data on the primary, the deletion can also propagate to the replica.

Replication improves availability and supports certain recovery architectures, but it does not replace independent backups.

### Topic 06 completion checklist

- [ ] Understand backups.
- [ ] Understand RPO.
- [ ] Understand RTO.
- [ ] Design a backup schedule.
- [ ] Verify backup integrity.
- [ ] Perform restore testing.
- [ ] Investigate failure scenarios.
- [ ] Understand persistence monitoring.
- [ ] Distinguish persistence and replication.
- [ ] Complete disaster recovery drill.

---

# ⚡ 09. TOPIC 07 — PERFORMANCE, LATENCY & THROUGHPUT ENGINEERING

Now we move from "Redis works" to:

**How fast does Redis work, and why?**

---

## 9.1 — What is performance?

Imagine two students solve the same question.

Student A takes 10 minutes.

Student B takes 2 minutes.

Both produce the correct answer.

But their performance differs.

Computer systems are also evaluated using performance metrics.

Important metrics:

- Latency.
- Throughput.
- CPU utilisation.
- Memory utilisation.
- Network bandwidth.
- Error rate.
- Tail latency.

---

## 9.2 — What is latency?

Latency is the time required to complete an operation or request.

Example:

```text
Client sends request: 10:00:00.000

Server responds:      10:00:00.005
```

Latency:

```text
5 milliseconds
```

### Redis latency

A Redis operation may be affected by:

- Command execution time.
- Network delay.
- Queueing.
- CPU scheduling.
- Memory allocation.
- Persistence activity.
- Client-side processing.

### Important

Redis command execution latency and end-to-end application latency are not necessarily the same.

---

## 9.3 — What is throughput?

Throughput measures how many operations a system completes per unit of time.

Example:

```text
Redis completes 100,000 commands in 1 second.
```

Throughput:

```text
100,000 operations/second
```

Throughput depends on workload and benchmark conditions.

---

## 9.4 — Latency vs throughput

Imagine a road.

Latency = How long one vehicle takes to travel from A to B.

Throughput = How many vehicles pass a point per second.

```text
                 HIGHWAY
      ──────────────────────────▶

      🚗     🚙     🚕     🚓

Latency:
Time taken by one vehicle.

Throughput:
Number of vehicles passing per second.
```

A system can have high throughput but still have poor tail latency.

Therefore, measure both.

---

## 9.5 — Understand percentiles

Suppose you measure 1,000 requests.

You sort their latency values.

Then calculate percentiles.

| Metric | Meaning |
|---|---|
| p50 | 50% of requests completed within this latency |
| p90 | 90% completed within this latency |
| p95 | 95% completed within this latency |
| p99 | 99% completed within this latency |
| p99.9 | 99.9% completed within this latency |

Example:

```text
p50  = 1 ms
p95  = 4 ms
p99  = 20 ms
```

This indicates that most requests are fast, but the slowest tail experiences higher latency.

### Why is p99 important?

Average latency can hide occasional slow requests.

For applications with strict responsiveness requirements, tail latency matters.

---

## 9.6 — Redis command complexity

Redis commands have different algorithmic complexities.

Example:

```redis
GET user:101
```

Typically O(1).

But:

```redis
KEYS *
```

Has O(N) complexity over the keyspace.

Where N is the number of keys.

### Complexity table

| Command | Typical complexity |
|---|---|
| GET | O(1) |
| SET | O(1) |
| INCR | O(1) |
| HGET | O(1) average |
| HGETALL | O(N) |
| LRANGE | O(S + N), based on traversal and returned elements |
| SMEMBERS | O(N) |
| KEYS | O(N) |
| SCAN | O(1) per call on average, O(N) for a full iteration |

Complexity is not a complete latency prediction.

Dataset size, encoding, allocation, network response size and system conditions matter.

---

## 9.7 — Why large responses are expensive

Imagine asking someone:

> "Give me one student name."

Versus:

> "Give me the complete records of 10 lakh students."

The second operation naturally involves more work.

Example:

```redis
GET user:101
```

versus:

```redis
HGETALL enormous:hash
```

Large responses can increase:

- CPU work.
- Memory allocation.
- Network transmission.
- Client processing.
- Output-buffer usage.

### Engineering rule

Do not fetch more data than your application needs.

Use targeted commands and bounded pagination where appropriate.

---

## 9.8 — What is pipelining?

Imagine sending 100 letters one by one.

Each time:

1. Send letter.
2. Wait for reply.
3. Send next letter.
4. Wait again.

This introduces repeated communication overhead.

Pipelining sends multiple commands without waiting for each individual response.

```text
WITHOUT PIPELINING

Command 1 → Response 1
Command 2 → Response 2
Command 3 → Response 3


WITH PIPELINING

Command 1 ─┐
Command 2 ─┼──▶ Redis
Command 3 ─┘

Responses returned in order.
```

### Python example

```python
import redis


client = redis.Redis(
    host="localhost",
    port=6379
)

pipeline = client.pipeline(transaction=False)

for number in range(100):

    pipeline.set(
        f"item:{number}",
        number
    )

results = pipeline.execute()

print(len(results))
```

### Why use `transaction=False`?

It requests a non-transactional pipeline in redis-py.

Without this setting, redis-py pipelines normally use transactional behaviour by default.

### Benefits

- Fewer network round trips.
- Improved throughput for suitable workloads.
- Lower per-command communication overhead.

### Trade-offs

- Larger batches increase memory usage.
- Very large pipelines can create latency spikes.
- A failed connection may complicate response handling.
- Pipelining does not automatically make commands atomic as a group when transactions are disabled.

---

## 9.9 — What is batching?

Batching means grouping multiple operations into a larger unit of work.

Example:

```text
Batch 1 → 100 commands
Batch 2 → 100 commands
Batch 3 → 100 commands
```

Batching can reduce overhead.

But very large batches can cause:

- Higher memory use.
- Longer processing time.
- Larger response buffers.
- Higher tail latency.

Choose batch sizes through measurement.

---

## 9.10 — Connection pooling

Creating a new TCP connection for every Redis operation can introduce unnecessary overhead.

A connection pool manages reusable connections.

Example:

```python
import redis


pool = redis.ConnectionPool(
    host="localhost",
    port=6379,
    max_connections=20,
    decode_responses=True
)


client = redis.Redis(
    connection_pool=pool
)
```

### Why use a pool?

- Reuse connections.
- Reduce repeated connection setup.
- Control concurrent connections.
- Manage resource usage.

### Important

A connection pool is not a magical performance multiplier.

An oversized pool can increase server resource pressure.

An undersized pool can create client-side waiting.

Tune it based on concurrency and workload.

---

## 9.11 — Performance bottlenecks

A bottleneck is the component limiting overall system performance.

Example:

```text
Application
    │
    ▼
Network
    │
    ▼
Redis
    │
    ▼
Storage
```

Potential bottlenecks:

- CPU.
- Memory.
- Network.
- Command complexity.
- Client connection limits.
- Slow consumers.
- Persistence.
- Background operations.

### Investigation framework

```text
          SLOW APPLICATION
                  │
                  ▼
             DEFINE SYMPTOM
                  │
                  ▼
          MEASURE BASELINE
                  │
                  ▼
          COLLECT METRICS
                  │
                  ▼
           IDENTIFY BOTTLENECK
                  │
                  ▼
          FORM HYPOTHESIS
                  │
                  ▼
           CHANGE ONE THING
                  │
                  ▼
          BENCHMARK AGAIN
                  │
                  ▼
          VERIFY IMPROVEMENT
```

Never optimise based only on intuition.

---

## 9.12 — Redis latency diagnostics

Useful commands:

```redis
LATENCY LATEST
```

```redis
LATENCY DOCTOR
```

```redis
SLOWLOG GET 20
```

```redis
INFO STATS
```

```redis
INFO CPU
```

```redis
INFO MEMORY
```

```redis
INFO CLIENTS
```

Latency monitoring must be configured appropriately for meaningful event reporting.

### Topic 07 completion checklist

- [ ] Understand latency.
- [ ] Understand throughput.
- [ ] Understand percentiles.
- [ ] Understand tail latency.
- [ ] Understand command complexity.
- [ ] Understand large-response overhead.
- [ ] Implement pipelining.
- [ ] Understand batching.
- [ ] Configure connection pooling.
- [ ] Identify performance bottlenecks.
- [ ] Use Redis diagnostics.

---

# 🔬 10. TOPIC 08 — PROFILING, BENCHMARKING & PERFORMANCE OPTIMISATION

This is the final topic of Module 02.

We will learn how to prove whether an optimisation actually improves performance.

---

## 10.1 — What is benchmarking?

Benchmarking is the process of measuring system performance under controlled conditions.

Imagine two bikes.

You want to compare their speed.

You cannot simply say:

> "This bike feels faster."

You need a controlled test.

Similarly, Redis benchmarking should use defined workloads and repeatable measurements.

---

## 10.2 — Redis benchmark tool

Redis provides:

```bash
redis-benchmark
```

Basic test:

```bash
redis-benchmark
```

Test a specific command:

```bash
redis-benchmark -t set,get
```

Specify request count:

```bash
redis-benchmark -n 100000
```

Specify client concurrency:

```bash
redis-benchmark -c 50
```

Specify data size:

```bash
redis-benchmark -d 256
```

Combine options:

```bash
redis-benchmark -t set,get -n 100000 -c 50 -d 256
```

The exact options available depend on the installed Redis version.

### What should you record?

- Redis version.
- Machine CPU.
- RAM.
- Operating system.
- Network environment.
- Client count.
- Payload size.
- Request count.
- Throughput.
- Latency percentiles.
- Error count.

---

## 10.3 — Benchmarking methodology

A poor benchmark can produce misleading conclusions.

Use a controlled workflow.

```text
             DEFINE WORKLOAD
                   │
                   ▼
            RECORD ENVIRONMENT
                   │
                   ▼
            WARM UP SYSTEM
                   │
                   ▼
              RUN BASELINE
                   │
                   ▼
            COLLECT METRICS
                   │
                   ▼
             CHANGE CONFIG
                   │
                   ▼
            RUN AGAIN
                   │
                   ▼
            COMPARE RESULTS
                   │
                   ▼
             DOCUMENT FINDINGS
```

### Avoid these mistakes

- Comparing different hardware.
- Changing multiple variables simultaneously.
- Ignoring network conditions.
- Running only one test.
- Ignoring tail latency.
- Using unrealistic payload sizes.
- Ignoring client-side overhead.
- Benchmarking against a busy production instance.

---

## 10.4 — What is profiling?

Benchmarking tells you how fast something is.

Profiling helps identify where time and resources are being spent.

Imagine a student takes 5 hours to complete homework.

Profiling identifies whether the delay comes from:

- Reading.
- Writing.
- Research.
- Distractions.
- Problem-solving.

Similarly, profiling a system helps locate expensive operations.

### Useful tools

| Tool | Purpose |
|---|---|
| `perf` | Linux performance profiling |
| `strace` | System-call tracing |
| GDB | Program debugging |
| Valgrind | Memory and execution analysis |
| Redis SLOWLOG | Slow command investigation |
| Redis LATENCY | Latency-event investigation |
| `redis-benchmark` | Redis workload benchmarking |
| `INFO` | Runtime metrics |

---

## 10.5 — CPU profiling

CPU profiling helps identify where CPU time is spent.

On Linux:

```bash
perf top
```

Or record a profiling session:

```bash
perf record -g -- redis-server
```

Then inspect:

```bash
perf report
```

The exact procedure depends on permissions, symbols and system configuration.

### What to investigate?

- Expensive command execution.
- Serialization.
- Memory allocation.
- Background tasks.
- CPU scheduling.
- Unexpected hot functions.

---

## 10.6 — Memory profiling

Memory profiling investigates memory consumption and allocation behaviour.

Study:

- Allocation frequency.
- Allocation size.
- Memory retention.
- Fragmentation.
- RSS changes.
- Copy-on-write.
- Memory leaks.

Use:

```redis
INFO MEMORY
```

And operating-system tools such as:

```bash
ps aux | grep redis
```

On Linux:

```bash
pmap -x <PID>
```

Replace `<PID>` with the actual Redis process ID.

---

## 10.7 — Network profiling

Redis performance also depends on networking.

Investigate:

- Round-trip time.
- Packet loss.
- Throughput.
- TCP retransmissions.
- Connection establishment.
- Socket buffer pressure.
- Slow clients.

Useful Linux commands:

```bash
ss -tan
```

```bash
ss -s
```

```bash
ip -s link
```

Wireshark can be used to inspect traffic in controlled environments.

Be careful: packet captures may contain sensitive data.

Use TLS and appropriate access controls in real deployments.

---

## 10.8 — Performance optimisation strategies

### Strategy A — Choose the correct data structure

Bad design:

Fetching thousands of unrelated keys to find one value.

Better design:

Use a suitable data structure and direct lookup.

### Strategy B — Avoid unnecessary large responses

Bad:

```redis
HGETALL enormous:hash
```

when only one field is required.

Better:

```redis
HGET enormous:hash username
```

### Strategy C — Use pipelining

Batch commands when appropriate.

### Strategy D — Use appropriate TTL

Avoid keeping temporary data indefinitely.

### Strategy E — Avoid expensive commands

Understand complexity before deploying commands against large datasets.

### Strategy F — Monitor memory

Unexpected memory growth can affect reliability and latency.

### Strategy G — Tune connection management

Avoid uncontrolled connection creation.

### Strategy H — Test persistence impact

Persistence operations may affect CPU, memory and latency.

### Strategy I — Control payload size

Large payloads increase network and processing costs.

### Strategy J — Measure every change

Optimisation must be supported by before-and-after measurements.

---

## 10.9 — Build a Redis performance dashboard

Create a tool that collects:

```text
Redis Version
Uptime
Connected Clients
Used Memory
RSS Memory
Memory Peak
Evicted Keys
Total Commands Processed
Instantaneous Operations Per Second
Rejected Connections
CPU Usage
Persistence Status
```

Useful Redis information sections:

```redis
INFO SERVER
INFO CLIENTS
INFO MEMORY
INFO STATS
INFO CPU
INFO PERSISTENCE
```

### Dashboard architecture

```text
             REDIS INSTANCE
                    │
                    ▼
              METRIC COLLECTOR
                    │
                    ▼
              DATA NORMALISER
                    │
                    ▼
               METRIC STORAGE
                    │
                    ▼
             PERFORMANCE ENGINE
                    │
                    ▼
                DASHBOARD
                    │
                    ▼
                 ALERTS
```

### Required features

- Live metric collection.
- Historical snapshots.
- Memory trend.
- Throughput trend.
- Persistence status.
- Latency report.
- Configurable thresholds.
- JSON/CSV export.
- Error handling.

### Topic 08 completion checklist

- [ ] Understand benchmarking.
- [ ] Use redis-benchmark.
- [ ] Record benchmark environment.
- [ ] Understand profiling.
- [ ] Profile CPU.
- [ ] Profile memory.
- [ ] Investigate network behaviour.
- [ ] Understand optimisation strategies.
- [ ] Build performance dashboard.
- [ ] Compare before-and-after results.

---

# 🏗️ 11. COMPLETE ENGINEERING PROJECTS

Theory is now complete.

Let's build tools that demonstrate the concepts.

Eight major projects are required.

---

## PROJECT 01 — REDIS MEMORY INTELLIGENCE

### Objective

Build a utility to inspect Redis memory consumption.

### Features

- Memory information.
- RSS comparison.
- Memory peak tracking.
- Dataset memory.
- Overhead estimation.
- Fragmentation indicators.
- Historical snapshots.
- JSON export.
- CSV export.
- Warning thresholds.

### Example output

```text
==================================
      REDIS MEMORY REPORT
==================================

Used Memory:       512 MB
RSS Memory:        620 MB
Peak Memory:      700 MB

Dataset Memory:   410 MB
Overhead:         102 MB

Fragmentation:    1.21

Status:
Memory metrics collected successfully.
==================================
```

Values are illustrative.

### Advanced extensions

- Multiple Redis instances.
- Historical graphs.
- Alert notifications.
- Memory growth prediction.

---

## PROJECT 02 — REDIS MEMORY ALLOCATION LAB

### Objective

Create educational implementations that demonstrate allocation behaviour.

### Features

- Dynamic memory allocation.
- Buffer management.
- Allocation tracking.
- Deallocation tracking.
- Allocation failure handling.
- Memory usage measurement.
- Churn experiments.

### Languages

- C for low-level allocation.
- Python for experiment orchestration.

### Advanced extensions

- Compare allocators.
- Measure allocation overhead.
- Analyse fragmentation.
- Run memory-safety tools.

---

## PROJECT 03 — REDIS MEMORY EVICTION SIMULATOR

### Objective

Build an educational simulator for memory eviction strategies.

### Features

- Simulated key storage.
- Memory limits.
- LRU policy.
- LFU policy.
- Random eviction.
- TTL-aware eviction.
- Eviction statistics.
- Hit/miss tracking.

### Architecture

```text
             KEY STORE
                 │
                 ▼
           MEMORY TRACKER
                 │
                 ▼
           LIMIT EXCEEDED?
                 │
                 ▼
           EVICTION ENGINE
                 │
        ┌────────┼────────┐
        │        │        │
        ▼        ▼        ▼
       LRU      LFU     RANDOM
        │        │        │
        └────────┼────────┘
                 │
                 ▼
          MEMORY AVAILABLE
```

### Important

This project is an educational approximation.

It must not claim to reproduce every detail of Redis's actual eviction algorithm.

---

## PROJECT 04 — RDB BACKUP MANAGER

### Objective

Create a backup management utility.

### Features

- Backup scheduling.
- RDB file detection.
- File-size validation.
- Checksum generation.
- Backup metadata.
- Backup retention.
- Backup history.
- Restore preparation.
- Verification reports.

### Advanced extensions

- Remote backup storage.
- Encryption.
- Automated restore tests.
- Backup alerts.

---

## PROJECT 05 — AOF PERSISTENCE INVESTIGATOR

### Objective

Study AOF behaviour and durability.

### Features

- AOF configuration inspection.
- AOF file-size monitoring.
- Rewrite status.
- Persistence status.
- Fsync policy comparison.
- Write latency measurement.
- Recovery experiment reports.

### Advanced extensions

- AOF directory inspection.
- Multi-part AOF investigation.
- Rewrite duration tracking.
- Persistence error alerts.

Do not build a tool that edits active AOF files directly.

---

## PROJECT 06 — REDIS DISASTER RECOVERY LAB

### Objective

Build a controlled backup-and-restore testing environment.

### Features

- Dataset generation.
- Snapshot creation.
- Backup verification.
- Isolated restoration.
- Key verification.
- Recovery duration measurement.
- RPO calculation.
- RTO calculation.
- Failure simulation.

### Required report

```text
BACKUP ID:
REDIS VERSION:
BACKUP TIMESTAMP:
BACKUP SIZE:
RESTORE START:
RESTORE FINISH:
RECOVERY DURATION:
VERIFIED KEYS:
FAILED CHECKS:
RPO RESULT:
RTO RESULT:
```

---

## PROJECT 07 — REDIS PERFORMANCE ANALYSER

### Objective

Build a benchmarking and diagnostics system.

### Features

- Benchmark execution.
- Throughput calculation.
- Latency collection.
- Percentile analysis.
- CPU metrics.
- Memory metrics.
- Error reporting.
- Before/after comparison.
- Benchmark history.

### Advanced extensions

- Workload templates.
- Multiple concurrency levels.
- Multiple payload sizes.
- Automated benchmark reports.

---

## PROJECT 08 — REDIS PERFORMANCE DASHBOARD

### Objective

Build a dashboard for monitoring Redis health.

### Suggested architecture

```text
Frontend
   │
   ▼
Backend API
   │
   ▼
Redis Metrics Collector
   │
   ▼
Metrics Processor
   │
   ▼
Historical Storage
   │
   ▼
Charts + Reports + Alerts
```

### Suggested technology

Backend:

- Python.
- FastAPI.
- redis-py.

Frontend:

- React.
- TypeScript.
- Charting library.

Storage:

- Redis or a separate metrics database, depending on the design.

### Dashboard pages

1. Overview.
2. Memory.
3. Persistence.
4. Performance.
5. Connections.
6. Benchmarks.
7. Backup history.
8. Alerts.

---

# 🧪 12. PRACTICAL LABS — MANDATORY EXPERIMENTS

These experiments must be executed and documented.

| Lab | Experiment | Learning |
|---|---|---|
| LAB-01 | Inspect INFO MEMORY | Memory accounting |
| LAB-02 | Compare used_memory and RSS | Process memory |
| LAB-03 | Create a memory-heavy dataset | Memory growth |
| LAB-04 | Run memory churn workload | Fragmentation |
| LAB-05 | Trigger BGSAVE | RDB snapshot |
| LAB-06 | Compare SAVE and BGSAVE | Blocking behaviour |
| LAB-07 | Inspect copy-on-write metrics | Fork memory behaviour |
| LAB-08 | Enable AOF | Persistence configuration |
| LAB-09 | Compare fsync policies | Durability trade-offs |
| LAB-10 | Trigger BGREWRITEAOF | AOF rewrite |
| LAB-11 | Restore RDB backup | Recovery |
| LAB-12 | Test AOF recovery | Persistence recovery |
| LAB-13 | Simulate persistence failure | Reliability |
| LAB-14 | Configure maxmemory | Memory limits |
| LAB-15 | Compare LRU and LFU | Eviction |
| LAB-16 | Run redis-benchmark | Benchmarking |
| LAB-17 | Implement pipelining | Throughput |
| LAB-18 | Profile CPU and memory | Performance investigation |

---

# 🧠 13. INDUSTRY SCENARIOS

Now let's connect the concepts with real engineering situations.

## Scenario 01 — Redis memory suddenly increases

Your Redis instance normally uses 2 GB.

Suddenly:

```text
Used memory = 3.8 GB
```

Possible causes:

- Dataset growth.
- Large values.
- Increased key count.
- Unexpected retention.
- Memory fragmentation.
- Persistence-related copy-on-write.
- Client buffers.

Investigation:

```redis
INFO MEMORY
INFO CLIENTS
INFO PERSISTENCE
INFO STATS
```

Then compare with historical metrics.

Do not immediately restart Redis.

First identify the source of growth.

---

## Scenario 02 — Redis writes are slow

Possible causes:

- Expensive commands.
- Network latency.
- Persistence I/O.
- CPU pressure.
- Memory pressure.
- Large payloads.
- Client-side waiting.

Investigation:

```redis
SLOWLOG GET 20
LATENCY DOCTOR
INFO CPU
INFO STATS
INFO PERSISTENCE
```

Then benchmark the suspected workload.

---

## Scenario 03 — Redis restarts and some data is missing

Investigate:

- Was RDB enabled?
- When was the last successful snapshot?
- Was AOF enabled?
- What was the fsync policy?
- Did the persistence file load successfully?
- Was data evicted?
- Was the backup current?

This is a persistence and recovery investigation, not automatically a Redis corruption problem.

---

## Scenario 04 — AOF file becomes very large

Investigate:

- Write volume.
- AOF rewrite status.
- Rewrite frequency.
- Dataset size.
- File retention.
- Disk capacity.

Possible response:

- Verify rewrite configuration.
- Trigger a controlled rewrite when appropriate.
- Monitor file growth.
- Ensure sufficient disk space.

---

## Scenario 05 — Redis reaches maxmemory

Investigate:

```redis
CONFIG GET maxmemory
CONFIG GET maxmemory-policy
INFO MEMORY
INFO STATS
```

Questions:

- Is this a cache?
- Is eviction acceptable?
- Are keys expiring?
- Is dataset growth expected?
- Is memory capacity sufficient?

Never change eviction policy without understanding the application's data-loss implications.

---

# 📊 14. IMPLEMENTATION REQUIREMENTS — 3,500+ LOC

This is a mandatory engineering target.

## Suggested LOC allocation

| Component | Target LOC |
|---|---:|
| Memory intelligence toolkit | 450 |
| Memory allocation laboratory | 350 |
| Eviction simulator | 450 |
| RDB backup manager | 400 |
| AOF persistence investigator | 350 |
| Disaster recovery toolkit | 450 |
| Performance analyser | 450 |
| Performance dashboard backend and frontend | 500 |
| Tests and integration utilities | 350 |
| **Total** | **3,750+** |

The allocation is a target, not an already achieved result.

### Meaningful LOC includes

- Actual memory analysis implementation.
- Allocation experiments.
- Eviction simulator.
- Backup management.
- Persistence investigation.
- Restore testing.
- Benchmarking.
- Metrics collection.
- Dashboard functionality.
- Unit tests.
- Integration tests.
- Failure tests.

### Do not count

- Blank lines.
- Duplicate code.
- Generated dependencies.
- Artificial padding.
- Repeated boilerplate.
- Comments used to inflate totals.

### Verify

```bash
cloc .
```

Maintain separate counts for:

```text
Application source:
Test source:
Scripts:
Documentation:
Generated files:
```

---

# 📁 15. REPOSITORY STRUCTURE

Recommended repository layout:

```text
redis-level-03-module-02/
│
├── README.md
│
├── docs/
│   ├── memory-architecture/
│   ├── allocation/
│   ├── fragmentation/
│   ├── eviction/
│   ├── rdb/
│   ├── aof/
│   ├── recovery/
│   ├── performance/
│   └── failure-analysis/
│
├── projects/
│   │
│   ├── memory-intelligence/
│   │
│   ├── memory-allocation-lab/
│   │
│   ├── eviction-simulator/
│   │
│   ├── rdb-backup-manager/
│   │
│   ├── aof-investigator/
│   │
│   ├── disaster-recovery-lab/
│   │
│   ├── performance-analyser/
│   │
│   └── performance-dashboard/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── persistence/
│   ├── recovery/
│   ├── performance/
│   └── failure/
│
├── benchmarks/
│
├── reports/
│
├── scripts/
│   ├── setup/
│   ├── backup/
│   ├── restore/
│   ├── benchmark/
│   └── diagnostics/
│
└── .github/
    └── workflows/
```

---

# 🧪 16. TESTING STRATEGY

A persistence system must be tested beyond the happy path.

## 16.1 Unit testing

Test individual utilities:

- Memory calculations.
- Backup metadata.
- Checksum generation.
- RPO calculations.
- RTO calculations.
- Latency percentile calculations.

## 16.2 Integration testing

Test against an actual Redis instance.

Verify:

- Memory collection.
- Persistence status.
- Backup creation.
- Recovery.
- Benchmark execution.

## 16.3 Failure testing

Simulate:

- Redis process termination.
- Missing backup.
- Invalid backup path.
- Insufficient disk space.
- Persistence failure.
- Client timeout.
- Recovery failure.

## 16.4 Concurrency testing

Test:

- Concurrent writes.
- Concurrent benchmark clients.
- Memory growth under load.
- Persistence during active writes.

## 16.5 Performance testing

Measure:

- Throughput.
- p50 latency.
- p95 latency.
- p99 latency.
- CPU usage.
- Memory consumption.
- Persistence duration.

## 16.6 Regression testing

After every modification, execute the complete test suite.

## 16.7 Restore testing

A backup tool is incomplete until it can demonstrate successful restoration.

## 16.8 Configuration testing

Test:

- Different memory limits.
- Different eviction policies.
- Different AOF policies.
- RDB save configurations.

---

# 📝 17. INTERVIEW & CONCEPTUAL QUESTIONS

## Beginner

1. What is memory?
2. What is RAM?
3. What is persistent storage?
4. Why does Redis use memory?
5. What is memory overhead?
6. What is RSS?
7. What is persistence?
8. What is RDB?
9. What is AOF?
10. What is latency?

## Intermediate

11. What is memory fragmentation?
12. What is copy-on-write?
13. Why can persistence increase memory usage?
14. What is maxmemory?
15. What is eviction?
16. Explain LRU.
17. Explain LFU.
18. What is the difference between SAVE and BGSAVE?
19. What is fsync?
20. What is AOF rewrite?

## Advanced

21. Compare RDB and AOF.
22. Explain the impact of fsync policies.
23. Why is `maxmemory` not an absolute RSS cap?
24. How does copy-on-write affect memory capacity planning?
25. Why can a replica not replace backups?
26. Explain RPO and RTO.
27. How would you investigate unexpected RSS growth?
28. How would you measure p99 latency?
29. How does pipelining improve throughput?
30. How can persistence affect latency?

## Engineering scenarios

31. Redis memory is increasing continuously. How would you investigate?
32. Redis restarted and some recent writes are missing. What would you check?
33. AOF file size is growing rapidly. How would you investigate?
34. Redis reaches maxmemory and writes start failing. What would you do?
35. A backup exists but cannot be restored. What does that indicate?
36. Your benchmark shows high throughput but poor p99 latency. How would you interpret it?
37. Redis is slow during background persistence. What metrics would you inspect?
38. How would you design a disaster recovery plan for Redis?

---

# 📊 18. MODULE ASSESSMENT

| Category | Weight |
|---|---:|
| Memory engineering | 20% |
| Persistence and recovery | 30% |
| Performance engineering | 25% |
| Projects, testing and documentation | 25% |
| **Total** | **100%** |

### Passing requirements

- Minimum recommended score: 80%.
- All eight topics completed.
- All mandatory labs executed.
- All eight projects implemented.
- Backup restoration verified.
- Performance benchmarks documented.
- Failure scenarios tested.
- 3,500+ meaningful LOC achieved and verified.

---

# 📚 19. OFFICIAL LEARNING RESOURCES

Use official documentation and source code as your primary references.

## Redis documentation

- Redis documentation: https://redis.io/docs/latest/
- Redis persistence: https://redis.io/docs/latest/operate/oss_and_stack/management/persistence/
- Redis memory optimisation: https://redis.io/docs/latest/operate/oss_and_stack/management/optimization/memory-optimization/
- Redis eviction: https://redis.io/docs/latest/develop/reference/eviction/
- Redis latency monitoring: https://redis.io/docs/latest/operate/oss_and_stack/management/optimization/latency/
- Redis benchmarking: https://redis.io/docs/latest/operate/oss_and_stack/management/optimization/benchmarks/
- Redis source code: https://github.com/redis/redis

## Operating systems

- Linux memory management: https://docs.kernel.org/admin-guide/mm/
- Linux perf: https://perf.wiki.kernel.org/
- Valgrind: https://valgrind.org/docs/manual/

## Python

- Python documentation: https://docs.python.org/3/
- redis-py: https://redis.readthedocs.io/
- pytest: https://docs.pytest.org/

## Benchmarking and infrastructure

- Docker documentation: https://docs.docker.com/
- Linux performance tools: https://www.brendangregg.com/linuxperf.html

---

# 🏁 20. FINAL MODULE COMPLETION CHECKLIST

## Topic 01 — Memory Architecture

- [ ] RAM and disk understood.
- [ ] Virtual memory understood.
- [ ] RSS understood.
- [ ] Redis memory accounting understood.
- [ ] Memory overhead understood.
- [ ] INFO MEMORY investigated.
- [ ] Memory report utility implemented.

## Topic 02 — Allocation and Fragmentation

- [ ] Allocation understood.
- [ ] Allocators understood.
- [ ] Memory fragmentation understood.
- [ ] Internal fragmentation understood.
- [ ] External fragmentation understood.
- [ ] Copy-on-write understood.
- [ ] Persistence memory impact measured.
- [ ] Memory allocation lab completed.

## Topic 03 — Eviction

- [ ] maxmemory understood.
- [ ] Eviction understood.
- [ ] LRU understood.
- [ ] LFU understood.
- [ ] Allkeys policies understood.
- [ ] Volatile policies understood.
- [ ] Eviction simulator implemented.
- [ ] Capacity plan documented.

## Topic 04 — RDB

- [ ] RDB understood.
- [ ] SAVE investigated.
- [ ] BGSAVE investigated.
- [ ] Automatic save rules understood.
- [ ] Fork behaviour understood.
- [ ] Copy-on-write implications understood.
- [ ] RDB file inspected.
- [ ] RDB restoration verified.

## Topic 05 — AOF

- [ ] AOF understood.
- [ ] Fsync understood.
- [ ] Always policy tested.
- [ ] Everysec policy tested.
- [ ] No policy investigated.
- [ ] AOF rewrite understood.
- [ ] Multi-part AOF investigated.
- [ ] Recovery tested.
- [ ] AOF/RDB comparison documented.

## Topic 06 — Reliability

- [ ] Backup strategy designed.
- [ ] RPO understood.
- [ ] RTO understood.
- [ ] Backup verification implemented.
- [ ] Restore test completed.
- [ ] Failure scenarios tested.
- [ ] Persistence monitoring implemented.
- [ ] Replication and backup distinguished.

## Topic 07 — Performance

- [ ] Latency understood.
- [ ] Throughput understood.
- [ ] Percentiles understood.
- [ ] Command complexity understood.
- [ ] Pipelining implemented.
- [ ] Batching investigated.
- [ ] Connection pooling investigated.
- [ ] Performance bottlenecks analysed.

## Topic 08 — Profiling

- [ ] redis-benchmark used.
- [ ] Baseline recorded.
- [ ] CPU profiling explored.
- [ ] Memory profiling explored.
- [ ] Network profiling explored.
- [ ] Optimisation experiments completed.
- [ ] Performance dashboard implemented.

## Final engineering requirements

- [ ] Eight projects completed.
- [ ] Eighteen practical labs completed.
- [ ] Automated tests passed.
- [ ] Recovery verified.
- [ ] Performance reports generated.
- [ ] Documentation completed.
- [ ] 3,500+ meaningful LOC verified.
- [ ] Final assessment passed.

---

# ❤️ 21. THE FINAL MISSION

Bhai, Module 01 mein humne Redis ka engine samjha.

Module 02 mein humne engine ko reliable rakhna seekha.

Ab tum samajh sakte ho:

```text
                  REDIS
                    │
          ┌─────────┴─────────┐
          │                   │
          ▼                   ▼
       MEMORY             PERSISTENCE
          │                   │
          ▼                   ▼
      ALLOCATION             RDB
          │                   │
          ▼                   ▼
     FRAGMENTATION            AOF
          │                   │
          ▼                   ▼
       EVICTION             RECOVERY
          │                   │
          └─────────┬─────────┘
                    │
                    ▼
                PERFORMANCE
                    │
          ┌─────────┼─────────┐
          │         │         │
          ▼         ▼         ▼
        LATENCY  THROUGHPUT  PROFILING
          │         │         │
          └─────────┼─────────┘
                    │
                    ▼
             RELIABLE SYSTEM
```

## Three engineering principles ❤️

### Rule 01 — Memory is a budget, not an infinite resource. 🧠

Always measure memory consumption, overhead and operational headroom.

### Rule 02 — A backup is not complete until restoration succeeds. 💾

Never trust an untested backup.

### Rule 03 — Performance must be measured, not guessed. ⚡

Benchmark, profile, optimise and benchmark again.

---

# 🚀 NEXT DESTINATION — REDIS LEVEL 03 MODULE 03

```text
           REDIS LEVEL 03
                  │
                  ▼
             MODULE 01
         INTERNAL ARCHITECTURE
                  │
                  ▼
             MODULE 02
       MEMORY + PERSISTENCE
        + PERFORMANCE ENGINEERING
                  │
                  ▼
             MODULE 03
       DISTRIBUTED SYSTEMS &
       ADVANCED REDIS ENGINEERING
```

### Final objective

Become capable of understanding not only how Redis stores data, but also how it manages memory, protects data through persistence, recovers from failures and maintains performance under demanding workloads.

**We are not just learning Redis commands anymore. We are learning to engineer a database system.** 😎🔥
