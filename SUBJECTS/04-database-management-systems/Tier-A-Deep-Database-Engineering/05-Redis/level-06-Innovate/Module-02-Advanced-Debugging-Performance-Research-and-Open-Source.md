# 🚀 Redis Level 06 — INNOVATE
## Module 02: Advanced Debugging, Performance Research and Open Source 🔬

> **Mission:** Stop guessing. Start investigating. Reproduce the problem, understand the cause, prove the fix and contribute to real software.

---

# 🌌 0. Welcome to the Engineering Investigation Lab!

Welcome back, engineer! 😎

Module 01 mein humne Redis ke andar ka world explore kiya tha:

- Redis ka source-code structure.
- Server initialization.
- Event loop.
- Command execution.
- Internal data structures.
- Memory management.
- Expiration and eviction.
- Persistence.
- Replication and Cluster.

Humne Redis ko ek open book ki tarah padhna seekha.

Lekin ab ek important question:

**Agar Redis production mein suddenly slow ho jaye, toh kya karoge?**

Imagine karo:

🏢 Ek company ka application Redis use karta hai.

Morning mein sab kuch normal tha.

Users login kar rahe the, APIs fast response de rahi thi aur caching properly work kar rahi thi.

Suddenly...

```text
🚨 ALERT: API LATENCY INCREASED

Before:
Average latency = 4 ms

Now:
Average latency = 850 ms

Error rate = Increased
CPU usage = 95%
Memory usage = Increasing
```

Developer ke paas multiple possibilities hain:

- Redis command slow hai?
- Client connection pool exhausted hai?
- CPU saturated hai?
- Memory pressure hai?
- Network latency hai?
- Background persistence operation chal raha hai?
- Application repeatedly expensive commands execute kar rahi hai?
- Recent code change ne performance break kar di?

Guess karna easy hai.

**Correct reason discover karna engineering hai.** 🧠

Isi skill ko develop karne ke liye Module 02 banaya gaya hai.

---

# 🧭 1. Module Identity

| Property | Details |
|---|---|
| Level | 06 — INNOVATE |
| Module | 02 |
| Module Name | Advanced Debugging, Performance Research and Open Source |
| Difficulty | Advanced → Research Engineering |
| Primary System | Redis |
| Main Language | C |
| Supporting Languages | Python, Bash |
| Development | Linux, Git, Docker |
| Debugging | GDB, LLDB, Valgrind, Sanitizers |
| Performance | perf, redis-benchmark, memtier_benchmark |
| Testing | Redis Test Suite, pytest, integration testing |
| Collaboration | GitHub, Issues, Pull Requests |
| Minimum Implementation Target | 4,000+ meaningful LOC |
| Final Project | Advanced Debugging and Performance Research Toolkit |

## 🎯 What will you become capable of?

Module complete karne ke baad tum:

1. Complex software bugs systematically reproduce kar paoge.
2. Redis ke source code mein execution trace kar paoge.
3. GDB aur LLDB se runtime debugging kar paoge.
4. Memory errors investigate kar paoge.
5. Race conditions aur concurrency issues understand kar paoge.
6. Performance bottlenecks identify kar paoge.
7. Benchmark experiments design kar paoge.
8. Performance regressions detect kar paoge.
9. Existing test suites understand aur extend kar paoge.
10. GitHub issues investigate kar paoge.
11. Meaningful bug reports aur pull requests create kar paoge.
12. Maintainers ke saath technical communication kar paoge.

---

# 🧠 2. First Understand the Big Picture

## 2.1 Debugging kya hoti hai?

Suppose tumhare ghar ka fan suddenly slow chalne lagta hai.

Tum immediately fan replace nahi karte.

Pehle investigate karte ho:

- Electricity supply proper hai?
- Regulator damaged hai?
- Motor mein problem hai?
- Wiring loose hai?
- Fan ke bearings jam hain?

Software debugging bhi exactly isi principle par work karti hai.

```text
              SOFTWARE PROBLEM
                     |
                     v
              Observe Behaviour
                     |
                     v
              Reproduce the Bug
                     |
                     v
             Collect Evidence
                     |
                     v
              Find Root Cause
                     |
                     v
               Apply Fix
                     |
                     v
              Run Regression Tests
                     |
                     v
             Verify the Solution
                     |
                     v
               DOCUMENT IT
```

### Important terminology

| Term | Meaning |
|---|---|
| Bug | Software mein defect |
| Failure | Software expected behaviour deliver nahi karta |
| Error | Incorrect internal state ya operation |
| Root Cause | Problem ka actual underlying reason |
| Reproduction | Problem ko dobara trigger karna |
| Regression | Previously working functionality ka break hona |
| Patch | Code change intended to fix a problem |
| Verification | Evidence se confirm karna ki fix work karta hai |

### 🔥 Golden Rule

**Symptom aur root cause same cheez nahi hote.**

Example:

```text
Symptom:
Redis command is slow.

Possible root causes:
- Expensive command complexity.
- CPU contention.
- Memory pressure.
- Network delay.
- Client-side connection bottleneck.
- Slow disk operation.
```

A good engineer symptom ko dekhkar conclusion nahi banata.

Woh evidence collect karta hai.

---

# 🏗️ 3. Complete Module Architecture

This module follows a practical engineering investigation pipeline.

```text
                   REDIS SOURCE CODE
                          |
                          v
                01. DEBUGGING FOUNDATION
                          |
                          v
                02. BUG REPRODUCTION
                          |
                          v
                03. SOURCE-LEVEL DEBUGGING
                          |
                          v
                04. MEMORY INVESTIGATION
                          |
                          v
                05. CONCURRENCY DEBUGGING
                          |
                          v
                06. TESTING & REGRESSION
                          |
                          v
                07. PERFORMANCE PROFILING
                          |
                          v
                08. BENCHMARK RESEARCH
                          |
                          v
                09. PERFORMANCE REGRESSION
                          |
                          v
                10. OPEN-SOURCE CONTRIBUTION
                          |
                          v
                11. RESEARCH & REPORTING
                          |
                          v
                12. FINAL CAPSTONE
```

Har chapter mein tum theory, implementation, experiments, debugging challenges aur research documentation complete karoge.

---

# 📚 CHAPTER 01 — Advanced Debugging Foundations

## 🎯 Learning Objective

Understand how professional engineers investigate defects in complex software systems.

## 1.1 Why debugging becomes difficult in large software

Ek beginner program:

```c
#include <stdio.h>

int main(void) {
    int a = 10;
    int b = 20;

    printf("%d\n", a + b);

    return 0;
}
```

Is program mein problem locate karna relatively easy hai.

Lekin Redis jaisa system:

- Thousands of source files.
- Multiple interacting subsystems.
- Event-driven execution.
- Memory allocation and deallocation.
- Networking.
- Persistence.
- Replication.
- Background operations.
- Multiple runtime states.

Yahan bug ka visible location aur actual cause different ho sakte hain.

## 1.2 Debugging approaches

### A. Print debugging

```c
printf("Current value: %d\n", value);
```

Useful for simple inspection.

Limitations:

- Output bahut noisy ho sakta hai.
- Timing-sensitive problems affect ho sakte hain.
- Complex execution flow understand karna difficult hai.

### B. Interactive debugging

Debugger ke through program ko pause karke internal state inspect karna.

```text
Program
   |
   v
Debugger attached
   |
   v
Breakpoint
   |
   v
Inspect variables
   |
   v
Continue / Step / Backtrace
```

### C. Source-code investigation

Problem se related execution path ko source code mein trace karna.

### D. Experimental debugging

Controlled input aur environment use karke hypotheses test karna.

## 1.3 Hypothesis-driven debugging

Suppose Redis memory continuously increase kar raha hai.

Random changes karne ke bajay hypotheses banao:

```text
Observation:
Memory usage is increasing.

Hypothesis A:
Keys are not expiring.

Hypothesis B:
Application continuously creates new keys.

Hypothesis C:
Memory is fragmented.

Hypothesis D:
A background operation temporarily increases memory.

Hypothesis E:
There is a genuine memory leak.
```

Ab har hypothesis ke liye evidence collect karo.

| Hypothesis | Possible investigation |
|---|---|
| Keys not expiring | TTL and keyspace inspection |
| New keys created | Keyspace statistics |
| Fragmentation | Memory statistics |
| Temporary memory increase | Persistence/COW investigation |
| Memory leak | Allocation lifecycle and sanitizer analysis |

Notice:

**Memory usage increase automatically memory leak prove nahi karta.**

## 🧪 Practical Labs

1. Ek simple C program mein intentional incorrect output create karo.
2. Print debugging use karo.
3. Same program GDB se investigate karo.
4. Bug report likho.
5. Symptom, hypothesis aur root cause separate document karo.
6. Redis source repository mein ek known defect-related change inspect karo.

## 💻 Implementation Challenge

Create:

```text
debugging-foundation/
├── examples/
│   ├── incorrect_output.c
│   ├── null_pointer.c
│   └── invalid_state.c
├── investigations/
│   ├── hypothesis.md
│   └── root-cause-report.md
└── tests/
```

---

# 🔬 CHAPTER 02 — Bug Reproduction and Minimal Reproducible Examples

## 🎯 Learning Objective

Learn how to convert an unclear bug report into a repeatable technical experiment.

## 2.1 Reproduction kya hai?

Suppose user reports:

> Redis sometimes returns an unexpected result after a particular sequence of commands.

Problem: "Sometimes" is not enough information.

Engineer ko exact conditions identify karni hoti hain.

A reproducible bug should specify:

- Redis version.
- Operating system.
- Build configuration.
- Initial server state.
- Input commands.
- Client behaviour.
- Expected output.
- Actual output.
- Reproduction frequency.

## 2.2 Minimal Reproducible Example — MRE

Imagine a large application mein bug milta hai.

Application has:

```text
Frontend
   |
Backend
   |
Authentication
   |
Database
   |
Redis
   |
Background Workers
```

Ab tumhe nahi pata problem kis layer mein hai.

Minimal reproduction ka goal:

**Unnecessary components remove karke smallest experiment banana jo problem demonstrate kare.**

```text
FULL APPLICATION
       |
       v
Remove frontend
       |
       v
Remove unrelated APIs
       |
       v
Remove unrelated workers
       |
       v
Keep required Redis interaction
       |
       v
MINIMAL REPRODUCER
```

## 2.3 Example

Create a small reproduction script:

```python
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)

client.set("debug:key", "initial")
print(client.get("debug:key"))
```

This script alone does not reproduce a defect.

It is a starting point.

A proper reproducer must include the exact sequence and conditions that trigger the observed failure.

## 2.4 Reproduction quality

A good reproducer should be:

- Small.
- Deterministic where possible.
- Easy to execute.
- Independent of unrelated services.
- Explicit about prerequisites.
- Clear about expected and actual results.

## 2.5 Reproduction automation

Design a reproduction manager:

```text
reproduction_manager/
├── cases/
├── environment/
├── commands/
├── execution/
├── output/
├── artifacts/
└── reports/
```

Each reproduction case should contain:

```json
{
  "case_id": "REDIS-BUG-001",
  "redis_version": "record-exact-version",
  "description": "Example investigation",
  "steps": [
    "Start Redis",
    "Apply initial state",
    "Execute test commands",
    "Capture output"
  ],
  "expected": "Expected behaviour",
  "actual": "Observed behaviour"
}
```

This is an illustrative schema. Your implementation should validate the environment and execution results rather than treating the example as a real Redis defect.

## 🧪 Practical Labs

1. Create five intentionally incorrect C programs.
2. Reproduce each failure.
3. Reduce one complex example into a minimal reproducer.
4. Build a Python reproduction runner.
5. Save stdout, stderr and exit code.
6. Record environment metadata.
7. Generate a Markdown reproduction report.

## 🧠 Brain Training

Question:

A bug occurs once in 100 executions.

Is it useless to investigate?

Absolutely not.

It may indicate:

- Timing sensitivity.
- Uninitialised memory.
- Concurrency.
- Race conditions.
- Undefined behaviour.
- External environmental dependency.

Intermittent bugs require repeated controlled experiments.

---

# 🐛 CHAPTER 03 — Source-Level Debugging with GDB and LLDB

## 🎯 Learning Objective

Learn to investigate a running C program at the source and machine-execution level.

## 3.1 What is a debugger?

Imagine a movie.

Normal execution means movie continuously play hoti rehti hai.

Debugger allows you to:

- Pause the movie.
- Move one frame forward.
- Inspect an actor.
- Check what happened earlier.
- Continue execution.

Program debugging mein:

| Movie | Debugger |
|---|---|
| Pause | Breakpoint |
| One frame forward | Step |
| Inspect actor | Inspect variable |
| Previous scene | Stack frame |
| Continue movie | Continue execution |

## 3.2 GDB installation

On Debian/Ubuntu:

```bash
sudo apt update
sudo apt install gdb build-essential
```

On Arch Linux:

```bash
sudo pacman -S gdb base-devel
```

Check:

```bash
gdb --version
```

## 3.3 Compile a debugging-friendly program

```c
#include <stdio.h>

int calculate_total(int price, int quantity) {
    int total = price * quantity;
    return total;
}

int main(void) {
    int price = 100;
    int quantity = 5;

    int result = calculate_total(price, quantity);

    printf("Total: %d\n", result);

    return 0;
}
```

Compile:

```bash
gcc -g -O0 main.c -o debug-demo
```

Why `-g`?

It includes debugging information.

Why `-O0`?

It disables compiler optimisation, making beginner-level source debugging easier to follow.

Optimised builds may reorder, inline or eliminate operations.

## 3.4 Start GDB

```bash
gdb ./debug-demo
```

Useful commands:

```gdb
break main
run
next
step
print price
print quantity
backtrace
continue
quit
```

### Understand the commands

| Command | Meaning |
|---|---|
| `break` | Set breakpoint |
| `run` | Start execution |
| `next` | Execute next source line without stepping into function calls |
| `step` | Step into function calls |
| `print` | Inspect expression |
| `backtrace` | Display call stack |
| `continue` | Resume execution |
| `finish` | Continue until current function returns |

## 3.5 Understanding the call stack

Imagine:

```text
main()
  |
  v
process_request()
  |
  v
execute_command()
  |
  v
lookup_key()
  |
  v
allocate_memory()
```

If a failure occurs inside `allocate_memory()`, the call stack helps identify how execution reached that function.

A backtrace is like a reverse travel history of function calls.

## 3.6 Source-level Redis investigation

Now apply the debugger to Redis.

First:

1. Select an exact Redis release.
2. Record its commit.
3. Read its build instructions.
4. Build a debugging configuration.
5. Start Redis under GDB.
6. Set breakpoints in verified source functions.
7. Execute a controlled command.
8. Inspect the call stack and variables.

Do not assume function names or source locations remain identical across Redis releases.

Verify them in the selected checkout.

## 3.7 LLDB

LLDB provides another interactive debugging environment.

Learn:

- Launching programs.
- Breakpoints.
- Stepping.
- Variable inspection.
- Backtraces.
- Thread inspection.
- Core-dump analysis.

## 🧪 Practical Labs

1. Debug a function call.
2. Inspect local variables.
3. Follow nested function calls.
4. Investigate a segmentation fault.
5. Use conditional breakpoints.
6. Inspect a core dump.
7. Debug a selected Redis command.
8. Write a source-level execution report.

---

# 🧠 CHAPTER 04 — Memory Debugging and Undefined Behaviour

## 🎯 Learning Objective

Understand how memory-related defects occur and how professional tools detect them.

## 4.1 Memory is not magic

Computer memory can be imagined as a collection of numbered storage boxes.

```text
Memory
+---------+---------+---------+---------+
| Box 001 | Box 002 | Box 003 | Box 004 |
+---------+---------+---------+---------+
```

A program requests memory, stores information and eventually releases memory.

In C:

```c
#include <stdlib.h>

int main(void) {
    int *number = malloc(sizeof(int));

    if (number == NULL) {
        return 1;
    }

    *number = 42;

    free(number);

    return 0;
}
```

## 4.2 Common memory bugs

### A. Memory leak

Memory allocated but not properly released.

```c
int *value = malloc(sizeof(int));

if (value == NULL) {
    return 1;
}

/* Missing free(value) */
```

### B. Use-after-free

Using memory after it has been released.

```c
int *value = malloc(sizeof(int));

if (value == NULL) {
    return 1;
}

*value = 10;

free(value);

/* Invalid access */
printf("%d\n", *value);
```

### C. Double free

Releasing the same allocation twice.

```c
int *value = malloc(sizeof(int));

if (value == NULL) {
    return 1;
}

free(value);
free(value);
```

### D. Buffer overflow

Writing outside the allocated memory boundary.

### E. Invalid read

Reading memory that the program does not own or cannot legally access.

### F. Uninitialised memory

Reading a variable before assigning a valid value.

## 4.3 Memory debugging tools

### Valgrind

Useful for detecting several memory-management problems.

Example:

```bash
valgrind --leak-check=full ./debug-demo
```

Valgrind options and supported features depend on the platform and version.

### AddressSanitizer — ASan

Detects many memory access errors.

Compile:

```bash
gcc -g -O1 -fsanitize=address \
    -fno-omit-frame-pointer \
    main.c -o asan-demo
```

Run:

```bash
./asan-demo
```

### UndefinedBehaviorSanitizer — UBSan

Helps detect selected forms of undefined behaviour.

```bash
gcc -g -O1 -fsanitize=undefined \
    main.c -o ubsan-demo
```

### LeakSanitizer

Detects memory leaks on supported configurations.

### Important distinction

Tools detect different categories of defects.

No single tool proves that a program is free of every memory problem.

## 4.4 Redis memory investigation

Redis memory investigation mein understand karo:

- Allocation lifecycle.
- Object lifetime.
- Memory accounting.
- Allocator behaviour.
- Fragmentation.
- Copy-on-write.
- Persistence-related memory behaviour.
- Client buffers.
- Replication buffers.
- Memory limits.

Useful Redis inspection commands include:

```redis
INFO memory
MEMORY STATS
MEMORY USAGE some:key
```

Remember:

```text
Redis used_memory != Operating system RSS
```

These metrics describe different aspects of memory consumption.

A difference between them does not automatically mean a memory leak.

## 🧪 Practical Labs

1. Create a memory leak.
2. Detect it with Valgrind.
3. Create use-after-free.
4. Investigate it using ASan.
5. Trigger undefined behaviour in a controlled program.
6. Compare sanitizer output.
7. Inspect Redis memory statistics.
8. Write a memory investigation report.

---

# ⚙️ CHAPTER 05 — Concurrency Debugging and Race Conditions

## 🎯 Learning Objective

Understand why software can behave differently when multiple operations happen concurrently.

## 5.1 What is concurrency?

Imagine two people editing the same document simultaneously.

Person A changes a paragraph.

Person B changes the same paragraph using an older version.

If coordination is missing, one person's update may overwrite the other.

Software mein bhi similar problems occur.

## 5.2 Race condition

A race condition occurs when the result depends on the timing or ordering of concurrent operations.

Example:

Two workers increment a shared counter.

```c
counter = counter + 1;
```

This looks like one operation.

But internally it may involve:

```text
1. Read counter
2. Add 1
3. Write counter
```

Possible execution:

```text
Initial counter = 10

Worker A reads 10
Worker B reads 10

Worker A calculates 11
Worker B calculates 11

Worker A writes 11
Worker B writes 11

Final counter = 11
```

Expected result was 12.

This is a lost update.

## 5.3 Thread sanitizers

ThreadSanitizer can detect many data races in supported programs.

Example:

```bash
gcc -g -O1 -fsanitize=thread \
    -pthread race.c -o race-demo
```

Run:

```bash
./race-demo
```

ThreadSanitizer has platform and runtime limitations. It should be used with compatible builds and workloads.

## 5.4 Locks and synchronization

Learn:

- Mutex.
- Read-write lock.
- Atomic operations.
- Condition variables.
- Thread lifecycle.
- Critical sections.
- Deadlock.
- Starvation.
- Lock contention.

### Deadlock visualisation

```text
Thread A holds Lock 1
       |
       v
Needs Lock 2
       |
       v
Thread B holds Lock 2
       |
       v
Needs Lock 1
       |
       v
     DEADLOCK
```

Neither thread can proceed.

## 5.5 Redis-specific investigation

Do not blindly assume Redis uses a conventional multi-threaded command-execution architecture.

Investigate the exact Redis version and its actual execution model.

Study:

- Main event loop.
- Background threads.
- Asynchronous I/O features.
- Background persistence.
- Thread-safe shared-state boundaries.
- Atomicity guarantees.
- Lua execution.
- Modules and their threading constraints.

The objective is to understand where concurrency exists and how state is protected.

## 🧪 Practical Labs

1. Create a race condition in C.
2. Reproduce a lost-update problem.
3. Investigate it using ThreadSanitizer.
4. Fix the problem using synchronization.
5. Create a deadlock example.
6. Identify lock ordering problems.
7. Study Redis background-thread responsibilities.
8. Document one concurrency-related source-code investigation.

---

# 🧪 CHAPTER 06 — Testing, Regression and Failure Verification

## 🎯 Learning Objective

Learn how to prove that a fix works without breaking existing functionality.

## 6.1 Why fixing a bug is not enough

Imagine:

A developer fixes a Redis command.

The command now works.

But another command that depends on the same internal component starts failing.

This is a regression.

```text
Before Fix
    |
    v
Bug Exists
    |
    v
Developer Applies Patch
    |
    v
Original Bug Disappears
    |
    v
Another Feature Breaks
    |
    v
REGRESSION
```

A fix must be tested beyond the original failure.

## 6.2 Testing levels

### Unit Testing

Tests one small component.

### Integration Testing

Tests interaction between multiple components.

### System Testing

Tests the complete system.

### Regression Testing

Checks that previous functionality remains correct.

### Stress Testing

Investigates behaviour under heavy workload.

### Reproducibility Testing

Checks whether results can be repeated under controlled conditions.

## 6.3 Redis test suite

Investigate the testing infrastructure in the exact Redis source version.

Learn:

- Test organisation.
- Test execution commands.
- Test dependencies.
- Test fixtures.
- Server lifecycle during tests.
- Expected output.
- Failure reports.
- Test isolation.

Do not assume every Redis release has identical test commands or directory structure.

## 6.4 Regression test design

Suppose an issue concerns incorrect command behaviour.

A regression test should:

1. Establish initial state.
2. Execute the previously problematic sequence.
3. Verify expected result.
4. Clean up test resources.
5. Fail clearly if behaviour is incorrect.

Illustrative Python test:

```python
def test_basic_key_value_round_trip(redis_client):
    redis_client.set("test:key", "hello")

    result = redis_client.get("test:key")

    assert result == "hello"
```

This tests ordinary key-value behaviour, not a real Redis regression.

For an actual defect, create a test that fails before the patch and passes after the patch.

## 6.5 Automated test runner

Build a test runner capable of:

- Discovering test cases.
- Executing selected tests.
- Capturing output.
- Recording execution time.
- Recording exit codes.
- Detecting failures.
- Generating summaries.

## 🧪 Practical Labs

1. Write unit tests for a C component.
2. Create an integration test.
3. Build a regression test for an intentionally introduced defect.
4. Run the same test before and after a fix.
5. Record test results.
6. Study Redis test organisation.
7. Automate test execution.
8. Create a regression report.

---

# ⚡ CHAPTER 07 — Performance Profiling and Bottleneck Investigation

## 🎯 Learning Objective

Learn how to find where software spends its time and resources.

## 7.1 What is profiling?

Imagine a restaurant.

Customers complain that food delivery is slow.

Possible causes:

- Chef is slow.
- Kitchen is overcrowded.
- Ingredients are unavailable.
- Billing is delayed.
- Delivery workers are insufficient.

Profiling tells us where the time is actually being spent.

In software, profiling measures execution behaviour.

## 7.2 Performance metrics

| Metric | Meaning |
|---|---|
| Latency | Time taken for an operation |
| Throughput | Operations completed per unit time |
| CPU utilisation | CPU usage |
| Memory consumption | Memory occupied |
| I/O activity | Input/output operations |
| Context switches | CPU scheduling transitions |
| Cache misses | Memory hierarchy misses |
| Network throughput | Data transferred per unit time |

## 7.3 CPU profiling

Use Linux `perf` where supported.

```bash
perf stat ./debug-demo
```

For recording execution samples:

```bash
perf record ./debug-demo
```

Inspect:

```bash
perf report
```

The exact permissions and supported events depend on the operating system, kernel and hardware.

## 7.4 Flame graphs

A flame graph is a visual representation of sampled stack traces.

Think of it as a map of where execution time is concentrated.

```text
                  Application
               /       |       \
              /        |        \
          Parsing    Network    Storage
           /  \                   |
          /    \                  |
       Token  Validation       Disk I/O
```

Wide regions in a conventional CPU flame graph indicate functions with more sampled activity.

They do not automatically prove that a function is the root cause.

## 7.5 Redis profiling

Investigate:

```redis
INFO
SLOWLOG GET
LATENCY LATEST
LATENCY DOCTOR
```

Understand what each command measures.

Important:

**SLOWLOG execution time is not the complete client round-trip latency.**

It focuses on server-side command execution and excludes several other sources of delay.

Client latency can also involve:

- Network delay.
- Connection establishment.
- Client-side queuing.
- Serialization.
- Application processing.

## 7.6 Performance investigation workflow

```text
Performance Alert
       |
       v
Define the Metric
       |
       v
Collect Baseline
       |
       v
Profile the System
       |
       v
Identify Hotspots
       |
       v
Form Hypothesis
       |
       v
Run Controlled Experiment
       |
       v
Validate Improvement
```

## 🧪 Practical Labs

1. Profile a simple C application.
2. Inspect CPU statistics.
3. Generate a flame graph.
4. Identify an expensive function.
5. Compare optimised and unoptimised builds.
6. Inspect Redis SLOWLOG.
7. Compare server execution time and client-observed latency.
8. Write a profiling report.

---

# 📊 CHAPTER 08 — Benchmark Research and Experimental Design

## 🎯 Learning Objective

Learn to create reliable performance experiments rather than collecting random benchmark numbers.

## 8.1 What is benchmarking?

Benchmarking means measuring system performance under a defined workload.

Example:

```text
Experiment A:
100 concurrent clients

Experiment B:
500 concurrent clients

Experiment C:
1000 concurrent clients
```

Now compare:

- Throughput.
- p50 latency.
- p95 latency.
- p99 latency.
- CPU.
- Memory.
- Error rate.

## 8.2 Important latency percentiles

Suppose 1,000 requests complete.

Sort their latency values.

### p50

50% requests complete at or below this latency.

### p95

95% requests complete at or below this latency.

### p99

99% requests complete at or below this latency.

Example:

```text
p50 = 2 ms
p95 = 8 ms
p99 = 25 ms
```

The average alone may hide slow requests.

## 8.3 Benchmark variables

A valid benchmark must control:

- Hardware.
- Operating system.
- Redis version.
- Build flags.
- Dataset size.
- Key distribution.
- Value size.
- Read/write ratio.
- Client count.
- Pipeline depth.
- Persistence configuration.
- Network conditions.
- Warm-up duration.
- Measurement duration.

## 8.4 Benchmark tools

### redis-benchmark

Redis-provided benchmarking utility.

```bash
redis-benchmark --help
```

### memtier_benchmark

Useful for configurable Redis and Memcached workload testing.

### Custom benchmark

Python or C-based tools can be developed for application-specific workloads.

## 8.5 Example experiment

```text
Experiment ID: BENCH-001

Redis Version: Record exact version
Clients: 100
Dataset: 100,000 keys
Value Size: 1 KB
Operation Mix:
  GET = 80%
  SET = 20%

Duration: 60 seconds
Warm-up: 15 seconds
Repetitions: 5
```

These are proposed experiment settings, not measured results.

## 8.6 Open-loop vs closed-loop workloads

### Closed-loop

A client waits for a response before sending the next operation.

```text
Send Request
     |
     v
Wait for Response
     |
     v
Send Next Request
```

### Open-loop

Requests are generated according to an independent arrival schedule.

```text
Request Schedule
    |   |   |   |
    v   v   v   v
  Server receives scheduled arrivals
```

The difference matters when a server becomes overloaded.

Study coordinated omission: a measurement problem that can hide latency experienced by requests that should have arrived during a period of system slowdown.

## 8.7 Statistical thinking

Learn:

- Mean.
- Median.
- Variance.
- Standard deviation.
- Percentiles.
- Outliers.
- Confidence intervals.
- Repeated trials.
- Measurement uncertainty.

One benchmark run is not sufficient evidence for a general performance claim.

## 🧪 Practical Labs

1. Run redis-benchmark.
2. Run repeated experiments.
3. Change concurrency.
4. Change payload size.
5. Change pipeline depth.
6. Compare persistence configurations.
7. Record percentile latency.
8. Generate a benchmark report.
9. Explain why two results may not be directly comparable.

---

# 🚨 CHAPTER 09 — Performance Regression Detection and Optimisation Research

## 🎯 Learning Objective

Detect when a code change makes a system slower and investigate why.

## 9.1 What is a performance regression?

Suppose:

```text
Before Code Change:
p99 latency = 10 ms

After Code Change:
p99 latency = 35 ms
```

The system became slower under the measured workload.

That is a possible performance regression.

But be careful.

Before declaring a regression, check:

- Same hardware?
- Same Redis configuration?
- Same workload?
- Same dataset?
- Same build flags?
- Same client?
- Same network?
- Enough repetitions?
- Measurement noise?

## 9.2 Baseline vs candidate

```text
             BASELINE BUILD
                   |
                   v
             Run Benchmark
                   |
                   v
              Save Results
                   |
                   |
             CANDIDATE BUILD
                   |
                   v
             Run Benchmark
                   |
                   v
              Save Results
                   |
                   v
             Compare Results
                   |
          +--------+--------+
          |                 |
          v                 v
      No Material       Possible
      Regression        Regression
                            |
                            v
                     Investigate Cause
```

## 9.3 Optimisation research

Potential optimisation areas:

- Algorithmic complexity.
- Memory allocation frequency.
- Cache locality.
- Data structure selection.
- Network round trips.
- Serialization overhead.
- Lock contention.
- CPU hotspots.
- Memory fragmentation.
- I/O behaviour.

## 9.4 Before-and-after proof

Every optimisation should document:

```text
Problem
    |
    v
Baseline Measurement
    |
    v
Hypothesis
    |
    v
Code Change
    |
    v
New Measurement
    |
    v
Statistical Comparison
    |
    v
Correctness Verification
```

Never optimise by intuition alone.

A change that makes one workload faster may make another workload slower.

## 9.5 Regression tracker

Your toolkit should store:

- Commit hash.
- Build configuration.
- Benchmark configuration.
- Environment metadata.
- Raw measurements.
- Comparison results.
- Investigation notes.

## 🧪 Practical Labs

1. Create an intentionally slower C implementation.
2. Benchmark both implementations.
3. Detect a measurable difference.
4. Profile the slower version.
5. Form a root-cause hypothesis.
6. Apply a justified optimisation.
7. Repeat the benchmark.
8. Verify correctness.
9. Generate a regression report.

---

# 🌍 CHAPTER 10 — Git, GitHub Issues and Open-Source Contribution Engineering

## 🎯 Learning Objective

Move from studying open-source software to participating in its development.

## 10.1 Open-source development cycle

```text
        Find Project
             |
             v
        Study Guidelines
             |
             v
        Find an Issue
             |
             v
       Understand Context
             |
             v
       Reproduce the Bug
             |
             v
       Investigate Source
             |
             v
        Prepare Patch
             |
             v
        Add Regression Test
             |
             v
         Run Tests
             |
             v
       Open Pull Request
             |
             v
       Maintainer Review
             |
             v
       Revise if Needed
             |
             v
       Merge / Close
```

## 10.2 Git fundamentals

Understand:

```bash
git status
git log
git diff
git show
git branch
git switch
git add
git commit
git fetch
git pull
git push
```

Learn:

- Branching.
- Commits.
- Rebasing.
- Merge conflicts.
- Patch inspection.
- Commit history.
- Tags.
- Release branches.
- Bisecting.

## 10.3 Git bisect

Suppose an issue was not present last week but exists today.

You have 100 commits.

Checking every commit manually is inefficient.

Git bisect helps locate the first bad commit through a binary-search-style process.

Concept:

```text
100 Commits
     |
     v
Check Middle Commit
     |
   /   \
Good   Bad
 |      |
 v      v
Narrow Search Range
     |
     v
Repeat
     |
     v
Identify First Bad Commit
```

Study:

```bash
git bisect start
git bisect bad
git bisect good <known-good-commit>
```

Mark intermediate revisions as good or bad after testing.

Finish:

```bash
git bisect reset
```

## 10.4 Understanding GitHub issues

A useful issue investigation includes:

- Problem description.
- Expected behaviour.
- Actual behaviour.
- Environment.
- Reproduction steps.
- Logs.
- Related issues.
- Relevant commits.
- Suspected source components.

## 10.5 Pull request quality

A good PR should explain:

1. What problem is being solved?
2. Why does the problem occur?
3. What changed?
4. Why is this solution appropriate?
5. Which tests were added?
6. Which tests were executed?
7. Are there compatibility concerns?
8. Is performance affected?

## 10.6 Maintainer communication

Open-source maintainers are collaborators, not personal support agents.

Learn to:

- Read contribution guidelines.
- Avoid duplicate issues.
- Provide reproducible evidence.
- Keep discussions technical.
- Respond constructively to review comments.
- Explain trade-offs.
- Respect project conventions.
- Avoid claiming unverified fixes.

## 🧪 Practical Labs

1. Fork a suitable open-source repository.
2. Clone it locally.
3. Inspect its contribution guidelines.
4. Study commit history.
5. Find an issue.
6. Reproduce the issue if possible.
7. Identify relevant source files.
8. Prepare a technical investigation.
9. Create a focused branch.
10. Implement a small change.
11. Add tests.
12. Prepare a PR description.

**Important:** Do not select an issue just because it is labelled `good first issue`. First verify that you understand the problem and can reproduce or validate it.

---

# 📝 CHAPTER 11 — Technical Research, Documentation and Engineering Communication

## 🎯 Learning Objective

Learn to convert technical investigation into evidence-backed engineering documentation.

## 11.1 Why documentation matters

Imagine you spend six hours investigating a memory issue.

You discover:

- Exact reproduction conditions.
- Relevant source files.
- Incorrect assumptions.
- Root cause.
- Working fix.
- Test results.

But you write nothing.

Two weeks later, you need to investigate the same area again.

Most of your work is lost.

Documentation preserves engineering knowledge.

## 11.2 Research report structure

Every serious investigation should include:

```text
1. Title
2. Executive Summary
3. Problem Statement
4. Environment
5. Redis Version and Commit
6. Reproduction Steps
7. Expected Behaviour
8. Actual Behaviour
9. Source-Code Investigation
10. Root-Cause Analysis
11. Proposed Fix
12. Test Results
13. Performance Results
14. Limitations
15. Conclusion
16. References
```

## 11.3 Evidence hierarchy

Not all statements have equal strength.

```text
                 ENGINEERING CLAIM
                         |
                         v
                  Supporting Evidence
                         |
            +------------+------------+
            |            |            |
            v            v            v
         Source       Experiment     Test
         Evidence     Evidence       Evidence
```

Example:

Weak statement:

> This function is slow.

Better statement:

> Under the recorded workload and build configuration, profiling samples concentrated in this function. The result was repeated across the documented benchmark runs.

The second statement is evidence-backed and reproducible.

## 11.4 Source references

Record:

- Repository URL.
- Release.
- Commit hash.
- File path.
- Function or symbol.
- Relevant line range.
- Related issue or PR.
- Experiment identifier.

Avoid citing source locations without recording the exact version.

## 11.5 Technical communication

Practice writing:

- Bug reports.
- Investigation notes.
- Root-cause analyses.
- Benchmark reports.
- PR descriptions.
- Code review responses.
- Release notes.
- Reproduction instructions.

## 🧪 Practical Labs

1. Write a complete bug report.
2. Write a root-cause analysis.
3. Create a benchmark report.
4. Document a source-code execution path.
5. Prepare a PR description.
6. Review a sample patch.
7. Create a reproducible research notebook.

---

# 🏆 CHAPTER 12 — FINAL CAPSTONE
# Advanced Debugging and Performance Research Toolkit 🔬

## 🎯 Final Mission

Build an engineering toolkit that helps developers investigate Redis-related problems systematically.

This is not a basic command-line wrapper.

It should combine:

- Environment collection.
- Build inspection.
- Bug reproduction.
- Test execution.
- Regression tracking.
- Benchmarking.
- Performance comparison.
- Profiling analysis.
- Research reporting.
- Open-source contribution preparation.

## 12.1 Real-world problem

Imagine a development team receives this report:

> Redis became slower after the latest code update.

The team needs answers:

- Which version was tested?
- Which commit introduced the change?
- Can the problem be reproduced?
- Which benchmark was used?
- What changed in latency?
- Is CPU usage different?
- Which functions are expensive?
- Do regression tests pass?
- Is the result statistically convincing?
- What evidence should accompany the proposed fix?

Your toolkit should organise this investigation.

---

## 12.2 Proposed system architecture

```text
                 DEBUGGING RESEARCH TOOLKIT
                            |
          +-----------------+-----------------+
          |                 |                 |
          v                 v                 v
     ENVIRONMENT         REPRODUCTION       BUILD
      COLLECTOR            MANAGER        INSPECTOR
          |                 |                 |
          +-----------------+-----------------+
                            |
                            v
                     TEST RUNNER
                            |
                            v
                   REGRESSION TRACKER
                            |
                            v
                    BENCHMARK ENGINE
                            |
                            v
                  COMPARISON ENGINE
                            |
                            v
                   PROFILE ANALYSER
                            |
                            v
                    REPORT GENERATOR
                            |
                            v
                 CONTRIBUTION TOOLKIT
```

## 12.3 Component A — Environment Collector

Collect:

- Operating system.
- Kernel information.
- CPU model.
- CPU core count.
- Memory information.
- Compiler version.
- Git version.
- Redis version.
- Redis commit hash.
- Build configuration.
- Available debugging tools.

Example output:

```json
{
  "system": {
    "platform": "Linux",
    "architecture": "x86_64"
  },
  "tools": {
    "compiler": "recorded-version",
    "gdb": "recorded-version",
    "git": "recorded-version"
  },
  "redis": {
    "version": "recorded-version",
    "commit": "recorded-commit"
  }
}
```

Do not invent missing information. Mark unavailable fields clearly.

## 12.4 Component B — Build Inspector

Responsibilities:

- Identify source repository.
- Read Git metadata.
- Inspect build configuration.
- Record compiler flags.
- Identify debug and sanitiser builds.
- Store build results.
- Compare two build configurations.

## 12.5 Component C — Reproduction Manager

Responsibilities:

- Register reproduction cases.
- Validate prerequisites.
- Execute controlled commands.
- Capture stdout.
- Capture stderr.
- Record exit status.
- Save execution metadata.
- Repeat experiments.
- Generate reproduction reports.

## 12.6 Component D — Test Runner

Responsibilities:

- Discover tests.
- Run selected tests.
- Capture failures.
- Measure duration.
- Record exit codes.
- Store test history.
- Compare test outcomes.

## 12.7 Component E — Regression Tracker

Responsibilities:

- Store baseline results.
- Store candidate results.
- Link results to commit hashes.
- Compare correctness results.
- Compare performance metrics.
- Identify possible regressions.
- Preserve historical evidence.

## 12.8 Component F — Benchmark Engine

Responsibilities:

- Define benchmark workloads.
- Validate parameters.
- Run selected benchmark commands.
- Capture raw results.
- Store repetitions.
- Record environment metadata.
- Calculate percentiles when raw observations are available.

Never generate fake benchmark results to fill missing fields.

## 12.9 Component G — Comparison Engine

Compare:

- Baseline and candidate throughput.
- p50 latency.
- p95 latency.
- p99 latency.
- CPU usage.
- Memory usage.
- Error counts.
- Test results.

Example:

```text
PERFORMANCE COMPARISON

Metric          Baseline    Candidate

Throughput      10000       9800
p50 latency     2 ms        2.1 ms
p95 latency     8 ms        9 ms
p99 latency     20 ms       29 ms
```

These values are illustrative only.

Your actual report must use measurements collected from real experiments.

## 12.10 Component H — Profiling Analyser

Responsibilities:

- Import profiling outputs.
- Parse supported report formats.
- Extract function-level information.
- Identify expensive call paths.
- Compare profile snapshots.
- Generate visual summaries.

Do not claim that sampled CPU activity represents total application latency.

## 12.11 Component I — Report Generator

Generate:

- Markdown reports.
- JSON reports.
- HTML reports.
- Reproduction reports.
- Test summaries.
- Performance comparison reports.
- Root-cause investigation reports.

## 12.12 Component J — Contribution Toolkit

Generate structured templates for:

- Bug reports.
- Issue investigations.
- PR descriptions.
- Test evidence.
- Benchmark evidence.
- Code review notes.

This component prepares evidence and documentation. It should not automatically submit issues or PRs without an explicit human review.

---

# 🗂️ 13. Recommended Project Structure

```text
advanced-debugging-research-toolkit/
│
├── README.md
├── pyproject.toml
├── Makefile
├── .gitignore
│
├── configs/
│   ├── default.yaml
│   ├── benchmark.yaml
│   ├── reproduction.yaml
│   └── testing.yaml
│
├── src/
│   └── redis_research/
│       │
│       ├── __init__.py
│       ├── cli.py
│       ├── config.py
│       │
│       ├── environment/
│       │   ├── collector.py
│       │   ├── cpu.py
│       │   ├── memory.py
│       │   ├── compiler.py
│       │   └── system.py
│       │
│       ├── build/
│       │   ├── inspector.py
│       │   ├── metadata.py
│       │   └── validation.py
│       │
│       ├── reproduction/
│       │   ├── manager.py
│       │   ├── executor.py
│       │   ├── validator.py
│       │   └── artifacts.py
│       │
│       ├── testing/
│       │   ├── runner.py
│       │   ├── discovery.py
│       │   ├── results.py
│       │   └── history.py
│       │
│       ├── regression/
│       │   ├── tracker.py
│       │   ├── comparison.py
│       │   └── detection.py
│       │
│       ├── benchmark/
│       │   ├── engine.py
│       │   ├── workload.py
│       │   ├── metrics.py
│       │   ├── statistics.py
│       │   └── validation.py
│       │
│       ├── profiling/
│       │   ├── parser.py
│       │   ├── analyser.py
│       │   └── hotspots.py
│       │
│       ├── reporting/
│       │   ├── markdown.py
│       │   ├── json_report.py
│       │   ├── html.py
│       │   └── templates/
│       │
│       └── contribution/
│           ├── bug_report.py
│           ├── issue_template.py
│           └── pr_template.py
│
├── examples/
│   ├── memory_bug/
│   ├── race_condition/
│   ├── performance_regression/
│   └── reproduction_cases/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── benchmark/
│   ├── regression/
│   └── fixtures/
│
├── experiments/
│   ├── environment/
│   ├── reproduction/
│   ├── benchmarks/
│   └── profiling/
│
├── reports/
│   ├── debugging/
│   ├── performance/
│   └── regression/
│
├── docs/
│   ├── architecture.md
│   ├── debugging-guide.md
│   ├── benchmark-methodology.md
│   ├── research-methodology.md
│   └── contribution-guide.md
│
└── .github/
    └── workflows/
        └── tests.yml
```

This is a proposed architecture. You may reorganise it as the implementation evolves, provided the responsibilities remain clear and independently testable.

---

# 📏 14. Mandatory Implementation Requirements — 4,000+ Meaningful LOC

This module requires a minimum of **4,000 meaningful lines of implemented code**.

The goal is to build real functionality, not artificially increase line counts.

## Proposed LOC Allocation

| Component | Target LOC |
|---|---:|
| Environment Collector | 350 |
| Build Inspector | 300 |
| Reproduction Manager | 450 |
| Test Runner | 400 |
| Regression Tracker | 350 |
| Benchmark Engine | 550 |
| Comparison and Statistics Engine | 400 |
| Profiling Analyser | 350 |
| Report Generator | 350 |
| Contribution Toolkit | 250 |
| Tests, Fixtures and Integration Utilities | 500 |
| **Total** | **4,250+** |

### What counts?

✅ Actual implementation.

✅ Working command-line interfaces.

✅ Input validation.

✅ Error handling.

✅ Reusable modules.

✅ Unit tests.

✅ Integration tests.

✅ Functional utilities.

✅ Meaningful automation.

### What does not count?

❌ Empty files.

❌ Artificially repeated code.

❌ Blank lines.

❌ Comments pretending to be implementation.

❌ Duplicated boilerplate.

❌ Unimplemented placeholder functions.

**4,250+ LOC is a proposed implementation allocation, not a claim that the project has already been implemented or verified.**

The code must be functional, tested and reviewable.

---

# 🧰 15. Required Engineering Toolchain

| Tool | Purpose |
|---|---|
| GCC / Clang | C compilation |
| GDB | Interactive debugging |
| LLDB | Alternative debugger |
| Valgrind | Memory analysis |
| AddressSanitizer | Memory error detection |
| UndefinedBehaviorSanitizer | Undefined behaviour detection |
| ThreadSanitizer | Data race detection |
| Linux perf | Performance profiling |
| redis-benchmark | Redis benchmarking |
| memtier_benchmark | Configurable workload generation |
| Python | Toolkit development |
| pytest | Automated tests |
| Docker | Controlled environments |
| Git | Version control |
| GitHub | Open-source collaboration |
| GitHub Actions | CI automation |

Tool compatibility depends on the operating system, compiler, Redis version and build configuration.

Learn each tool's actual supported options rather than blindly copying commands from unrelated tutorials.

---

# 🧪 16. Complete Practical Mission List

Complete these investigations before considering the module finished.

## Debugging Foundation

- [ ] Create an intentional C logic defect.
- [ ] Create a null-pointer defect.
- [ ] Create an invalid memory access.
- [ ] Document a hypothesis-driven investigation.
- [ ] Write a root-cause report.

## Bug Reproduction

- [ ] Create a minimal reproducer.
- [ ] Record environment information.
- [ ] Capture standard output and errors.
- [ ] Record execution exit codes.
- [ ] Automate repeated reproduction.
- [ ] Create a reproduction report.

## Source Debugging

- [ ] Debug a C function using GDB.
- [ ] Inspect a call stack.
- [ ] Use conditional breakpoints.
- [ ] Inspect a core dump.
- [ ] Compare GDB and LLDB workflows.
- [ ] Debug an execution path in Redis.

## Memory Investigation

- [ ] Detect a memory leak.
- [ ] Detect use-after-free.
- [ ] Detect an invalid memory access.
- [ ] Run AddressSanitizer.
- [ ] Run Valgrind.
- [ ] Inspect Redis memory statistics.
- [ ] Explain allocator fragmentation.

## Concurrency Investigation

- [ ] Create a race condition.
- [ ] Reproduce a lost update.
- [ ] Run ThreadSanitizer.
- [ ] Implement synchronization.
- [ ] Create a deadlock example.
- [ ] Study Redis background-thread behaviour.

## Testing

- [ ] Write unit tests.
- [ ] Write integration tests.
- [ ] Write a regression test.
- [ ] Automate test execution.
- [ ] Capture test failures.
- [ ] Validate a patch against previous behaviour.

## Performance Research

- [ ] Run CPU profiling.
- [ ] Generate a flame graph.
- [ ] Inspect Redis SLOWLOG.
- [ ] Run redis-benchmark.
- [ ] Run repeated benchmarks.
- [ ] Compare p50, p95 and p99.
- [ ] Investigate a performance regression.
- [ ] Document an optimisation experiment.

## Open Source

- [ ] Study a project's contribution guidelines.
- [ ] Investigate a GitHub issue.
- [ ] Read related source code.
- [ ] Use Git history.
- [ ] Practise Git bisect.
- [ ] Prepare a patch.
- [ ] Add regression tests.
- [ ] Prepare a PR description.
- [ ] Review maintainer feedback.

---

# 🧠 17. Engineering Challenges

These challenges test whether you understand the subject or simply memorised commands.

## Challenge 01 — The Disappearing Memory

Your C application consumes more memory after every request.

Questions:

1. How will you reproduce the problem?
2. How will you distinguish a memory leak from fragmentation?
3. Which tools will you use?
4. What evidence will prove your hypothesis?

## Challenge 02 — The Random Crash

A program crashes only occasionally.

Questions:

1. Why might the defect be intermittent?
2. How will you capture a core dump?
3. How will you inspect the call stack?
4. What role can uninitialised memory play?

## Challenge 03 — The Missing Counter Update

Two threads update a shared counter.

Sometimes the final result is incorrect.

Questions:

1. What is a race condition?
2. Why can incrementing a variable involve multiple operations?
3. How can you reproduce the problem?
4. How will you verify the fix?

## Challenge 04 — The Slow Redis

A Redis deployment suddenly shows increased latency.

Questions:

1. How will you separate server-side and client-side latency?
2. What does SLOWLOG tell you?
3. How will you inspect CPU activity?
4. How will you design a controlled benchmark?

## Challenge 05 — The Broken Release

A new commit introduces unexpected behaviour.

Questions:

1. How can Git bisect help?
2. How will you identify the first bad commit?
3. How will you create a regression test?
4. What evidence should accompany the fix?

## Challenge 06 — The Unconvincing Benchmark

A developer claims an optimisation improved performance by 40%.

But they performed only one benchmark run.

Questions:

1. Why is the result insufficient?
2. What variables should be controlled?
3. Why should percentiles be reported?
4. How will you design a reproducible experiment?

---

# 🎤 18. Interview and Conceptual Questions

## Debugging

1. What is the difference between a symptom and a root cause?
2. What is a minimal reproducible example?
3. Why is hypothesis-driven debugging useful?
4. What is a core dump?
5. What is a call stack?
6. How does a breakpoint work?
7. What is the difference between `step` and `next`?

## Memory

8. What is a memory leak?
9. What is use-after-free?
10. What is double free?
11. What is buffer overflow?
12. What is undefined behaviour?
13. What does AddressSanitizer detect?
14. How does Valgrind help?
15. Why are RSS and application-reported memory different?

## Concurrency

16. What is a race condition?
17. What is a deadlock?
18. What is lock contention?
19. Why are atomic operations important?
20. What does ThreadSanitizer detect?
21. Why should Redis concurrency be studied according to its actual execution architecture?

## Performance

22. What is profiling?
23. What is a flame graph?
24. What is throughput?
25. What is p99 latency?
26. Why is average latency insufficient?
27. What is coordinated omission?
28. What is a performance regression?
29. Why is a benchmark environment important?
30. What does Redis SLOWLOG measure?

## Open Source

31. What is Git bisect?
32. What makes a good bug report?
33. Why should a bug fix include a regression test?
34. What is a pull request?
35. Why are maintainers interested in reproducible evidence?
36. How do you respond to a review requesting changes?

---

# 📋 19. Assessment and Completion Criteria

You cannot mark this module complete merely because you read all 12 chapters.

Actual engineering evidence is required.

| Assessment | Requirement |
|---|---|
| Conceptual Understanding | Explain every chapter in your own words |
| C Debugging | Demonstrate GDB or LLDB investigation |
| Memory Investigation | Demonstrate memory-error detection |
| Concurrency | Demonstrate a race investigation |
| Reproduction | Build automated reproduction cases |
| Testing | Create regression tests |
| Profiling | Produce a profiling report |
| Benchmarking | Run repeatable controlled experiments |
| Regression | Compare baseline and candidate |
| Open Source | Prepare a real contribution investigation |
| Documentation | Maintain evidence-backed reports |
| Capstone | Implement and test the toolkit |
| Code Requirement | 4,000+ meaningful LOC |

## Final completion checklist

- [ ] All 12 chapters completed.
- [ ] All practical labs completed.
- [ ] Six engineering challenges investigated.
- [ ] Debugging toolkit functional.
- [ ] Reproduction manager functional.
- [ ] Test runner functional.
- [ ] Benchmark engine functional.
- [ ] Regression comparison functional.
- [ ] Reports generated from real evidence.
- [ ] Unit and integration tests passing.
- [ ] 4,000+ meaningful LOC verified.
- [ ] GitHub contribution workflow documented.
- [ ] Final technical report written.

---

# 🗺️ 20. Suggested Learning Sequence

Follow this order.

| Stage | Chapters | Focus |
|---|---|---|
| Foundation | 01–02 | Debugging mindset and reproduction |
| Runtime Investigation | 03–05 | Source, memory and concurrency |
| Verification | 06 | Testing and regression |
| Performance | 07–09 | Profiling, benchmarking and optimisation |
| Collaboration | 10–11 | Open source and research |
| Integration | 12 | Final capstone |

Do not jump directly into advanced profiling without understanding how to reproduce and validate a problem.

A beautiful flame graph is useless if the benchmark itself is invalid. 😭

---

# 🔗 21. Recommended Official Learning Resources

Use documentation matching the tool and software versions installed in your environment.

- Redis source code: https://github.com/redis/redis
- Redis documentation: https://redis.io/docs/
- GDB documentation: https://sourceware.org/gdb/documentation/
- LLDB documentation: https://lldb.llvm.org/
- Valgrind documentation: https://valgrind.org/docs/
- AddressSanitizer: https://clang.llvm.org/docs/AddressSanitizer.html
- UndefinedBehaviorSanitizer: https://clang.llvm.org/docs/UndefinedBehaviorSanitizer.html
- ThreadSanitizer: https://clang.llvm.org/docs/ThreadSanitizer.html
- Linux perf: https://perf.wiki.kernel.org/
- Git documentation: https://git-scm.com/doc
- GitHub contributing guide: https://docs.github.com/en/get-started/exploring-projects-on-github/contributing-to-open-source

---

# 🏁 22. Your First Engineering Mission

Do not start by building the entire toolkit.

Start with one small, controlled investigation.

## Mission: Investigate a C Program

### Step 1 — Create the program

Write a C program that allocates memory and performs a controlled operation.

### Step 2 — Introduce a defect

Create a deliberate memory-management mistake in a separate test case.

### Step 3 — Reproduce it

Run the program and record the failure.

### Step 4 — Investigate

Use GDB or a compatible memory-analysis tool.

### Step 5 — Identify the root cause

Explain exactly what happened and why.

### Step 6 — Fix the problem

Apply a minimal correction.

### Step 7 — Verify

Run the corrected program and relevant tests.

### Step 8 — Document

Write:

```text
investigation-001/
├── problem.md
├── reproduction.c
├── investigation.md
├── fix.md
├── test-results.md
└── conclusion.md
```

Your report should include the exact compiler, flags, tool versions and observed output.

---

# ❤️ FINAL MESSAGE

Listen, engineer! 😎

Module 01 mein tumne software ke andar dekhna seekha.

Module 02 mein tum seekhoge ki software ke andar kuch galat ho toh usse scientifically investigate kaise karte hain.

Remember this:

```text
Beginner:
"It is not working."

Developer:
"I found a bug."

Engineer:
"I reproduced the bug."

Research Engineer:
"I identified the root cause."

Open-Source Engineer:
"I created a minimal fix, added a regression test,
verified the result and documented the evidence."
```

Yahi difference hai code likhne aur software engineering karne mein. 🧠

### Your new engineering rule:

**Never submit a guess when you can submit evidence.**

**Never claim a fix without verification.**

**Never claim an optimisation without measurement.**

**Never claim a bug is solved without a reproducible test.**

---

## 🚀 Module 02 Status

**Advanced Debugging, Performance Research and Open Source**

- Chapters: 12
- Practical investigation areas: 10+
- Engineering challenges: 6
- Minimum meaningful LOC: 4,000+
- Capstone: Advanced Debugging and Performance Research Toolkit
- Primary outcome: Evidence-driven software debugging and open-source engineering

### Next Destination

**Level 06 — Module 03: Independent Research and Innovation Capstone**

Module 03 mein tum independently ek technical problem choose karoge, research karoge, experiment design karoge, implementation develop karoge aur apne findings ko professional engineering project ke form mein present karoge.

But pehle...

**Module 02 ke debugging tools ko properly master karo.** 🔬💻
