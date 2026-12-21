# 🚀 APACHE CASSANDRA
# LEVEL 06 — INNOVATE
## MODULE 02 OF 03 — ADVANCED DEBUGGING, PERFORMANCE RESEARCH AND OPEN-SOURCE ENGINEERING

> 🔬 Mission: Learn to investigate complex Cassandra failures, identify performance bottlenecks, analyse runtime behaviour, design reliable experiments, develop technically correct fixes and contribute meaningful improvements to an open-source distributed database.

---

# 🎬 00 — WELCOME TO ADVANCED ENGINEERING

Imagine karo...

Tum ek database engineer ho.

Tumhari company ka application Cassandra use karta hai.

Everything is working.

Users are happy.

Application is responding.

Suddenly...

🚨 Production alert!

```text
╔══════════════════════════════════════════╗
║           🚨 PRODUCTION ALERT            ║
╠══════════════════════════════════════════╣
║                                          ║
║  READ LATENCY       : INCREASING 📈      ║
║  WRITE LATENCY      : INCREASING 📈      ║
║  CPU UTILISATION    : 94% 🔥             ║
║  DISK UTILISATION   : HIGH ⚠️            ║
║  PENDING TASKS      : GROWING 🚨         ║
║  APPLICATION ERRORS : INCREASING ❌      ║
║                                          ║
╚══════════════════════════════════════════╝
```

Manager asks:

**"What is wrong with Cassandra?"**

Tum bolte ho:

"Sir, probably JVM issue."

Manager:

"Evidence?"

Tum:

"Umm... CPU high hai." 😭

Manager:

"CPU high hai toh JVM problem kaise prove ho gayi?"

And suddenly...

Tumhe samajh aata hai ki production engineering mein guesswork nahi chalta.

You need evidence.

You need a hypothesis.

You need an experiment.

You need a root cause.

And most importantly, you need a validated solution.

## 00.1 The Transformation

```text
       MODULE 01
     UNDERSTAND SOURCE
            |
            ▼
       MODULE 02
     INVESTIGATE PROBLEMS
            |
            ▼
       COLLECT EVIDENCE
            |
            ▼
      IDENTIFY ROOT CAUSE
            |
            ▼
       DESIGN A FIX
            |
            ▼
      VALIDATE THE FIX
            |
            ▼
      CONTRIBUTE TO OPEN SOURCE
```

Module 01 taught us how to understand the machine.

Module 02 teaches us how to investigate the machine when something goes wrong.

---

# 🗺️ 01 — MODULE 02 LEARNING MAP

## Module Name

**Advanced Debugging, Performance Research and Open-Source Engineering**

## Learning Objectives

By completing this module, you should be able to:

1. Understand systematic debugging.
2. Investigate Cassandra production failures.
3. Use IDE debugging tools.
4. Read and analyse thread dumps.
5. Investigate deadlocks and thread contention.
6. Understand heap dumps and memory leaks.
7. Analyse garbage collection behaviour.
8. Use CPU profiling.
9. Investigate network bottlenecks.
10. Investigate disk and I/O bottlenecks.
11. Understand Cassandra runtime metrics.
12. Design reliable performance benchmarks.
13. Investigate performance regressions.
14. Analyse real-world Cassandra issues.
15. Develop source-code patches.
16. Write meaningful regression tests.
17. Understand open-source contribution workflows.
18. Investigate CI failures.
19. Evaluate performance optimisations.
20. Communicate technical findings professionally.

## Complete Chapter Map

| Chapter | Topic |
|---|---|
| 01 | Engineering Debugging Fundamentals |
| 02 | Production Incident Investigation |
| 03 | Logs, Events and Diagnostic Evidence |
| 04 | IDE Debugging and Breakpoint Engineering |
| 05 | Advanced Java Debugging |
| 06 | Thread Dumps and Thread-State Analysis |
| 07 | Deadlock and Thread Contention Investigation |
| 08 | Heap Dumps and Memory Leak Analysis |
| 09 | Garbage Collection Research |
| 10 | CPU Profiling and Flame Graphs |
| 11 | Java Flight Recorder and Runtime Profiling |
| 12 | Network Debugging and Communication Analysis |
| 13 | Disk I/O and Storage Performance Investigation |
| 14 | Cassandra Runtime Metrics and Diagnostics |
| 15 | Advanced nodetool Diagnostics |
| 16 | Cassandra Performance Bottleneck Analysis |
| 17 | Benchmarking Fundamentals |
| 18 | Cassandra Benchmarking and Workload Engineering |
| 19 | Performance Regression Investigation |
| 20 | Real Cassandra Issue Investigation |
| 21 | Debugging Distributed Systems |
| 22 | Source-Level Bug Investigation |
| 23 | Patch Development and Code Quality |
| 24 | Regression Testing and Test Engineering |
| 25 | Open-Source Contribution Engineering |
| 26 | Continuous Integration and Build Failure Investigation |
| 27 | Performance Optimisation Engineering |
| 28 | Code Review and Technical Communication |
| 29 | Advanced Engineering Research Challenge |
| 30 | Capstone — Cassandra Debugging and Performance Research Lab |

---

# 🧩 CHAPTER 01 — ENGINEERING DEBUGGING FUNDAMENTALS

## 1.1 What Is Debugging?

Suppose you write:

```java
int a = 10;
int b = 0;

int result = a / b;
```

Your program fails.

Why?

Because integer division by zero causes an arithmetic exception.

Finding the reason behind an unexpected program behaviour is debugging.

Simple definition:

**Debugging is the systematic process of identifying, understanding and resolving defects in software.**

## 1.2 What Is a Bug?

A bug is a defect that causes software to behave incorrectly or unexpectedly.

Examples:

- Application crashes.
- Incorrect query result.
- Unexpected timeout.
- Memory leak.
- Deadlock.
- Excessive CPU consumption.
- Incorrect replica response handling.

## 1.3 Bug vs Error vs Failure

These terms are related but different.

| Term | Meaning |
|---|---|
| Defect/Bug | Problem in implementation or design |
| Error | Incorrect internal state or computation |
| Failure | Observable incorrect system behaviour |

Example:

A programming defect causes an invalid calculation.

The internal state becomes incorrect.

The application returns the wrong result.

That final incorrect behaviour is a failure.

## 1.4 Debugging vs Troubleshooting

Debugging investigates a software defect or unexpected behaviour.

Troubleshooting is broader. It may include configuration, infrastructure, network, hardware and operational issues.

Production Cassandra investigations often require both.

## 1.5 The Scientific Debugging Method

Never start by changing random configuration values.

Use this process:

```text
       OBSERVE PROBLEM
              |
              ▼
       DEFINE SYMPTOM
              |
              ▼
       COLLECT EVIDENCE
              |
              ▼
       FORM HYPOTHESIS
              |
              ▼
       DESIGN EXPERIMENT
              |
              ▼
       TEST HYPOTHESIS
              |
        ┌─────┴─────┐
        |           |
        ▼           ▼
     REJECT       SUPPORT
   HYPOTHESIS   HYPOTHESIS
        |           |
        ▼           ▼
   INVESTIGATE   VERIFY ROOT
   OTHER CAUSES    CAUSE
                    |
                    ▼
                 FIX
                    |
                    ▼
               VALIDATE
```

## 1.6 What Is a Hypothesis?

A hypothesis is a possible explanation that can be tested.

Example:

Observed problem:

Read latency has increased.

Possible hypothesis:

"Disk read latency is contributing to the increase."

This is not yet a conclusion.

You need evidence such as:

- Disk latency.
- I/O utilisation.
- Read workload.
- Storage metrics.
- Profiling evidence.

## 1.7 What Is Root Cause?

Root cause is the underlying reason responsible for a failure or problem.

Suppose:

```text
         HIGH READ LATENCY
                 |
                 ▼
       PENDING READ TASKS
                 |
                 ▼
       WORKERS NOT KEEPING UP
                 |
                 ▼
       EXPENSIVE STORAGE READS
                 |
                 ▼
       EXCESSIVE SSTABLE ACCESS
```

This is an illustrative investigation path.

The actual root cause must be established using evidence, not inferred from the diagram.

## 1.8 Common Debugging Mistakes

❌ Changing multiple variables simultaneously.

❌ Assuming every latency issue is a JVM problem.

❌ Restarting before collecting useful evidence.

❌ Ignoring the application's workload.

❌ Treating correlation as causation.

❌ Applying an optimisation without measuring its impact.

### 🧪 LAB 01 — Debugging Your First Java Program

Create a Java program with three intentional defects:

1. Incorrect calculation.
2. Null reference.
3. Incorrect loop condition.

Your task:

- Reproduce each failure.
- Identify the responsible code.
- Explain why it happens.
- Fix the implementation.
- Add a test.

**Deliverable:** `labs/01-debugging-fundamentals/`

---

# 🧩 CHAPTER 02 — PRODUCTION INCIDENT INVESTIGATION

## 2.1 What Is a Production Incident?

A production incident is an event that disrupts or threatens a live service.

Example:

Your application depends on Cassandra.

Users suddenly cannot access their data.

This is a production incident.

## 2.2 Why Production Debugging Is Different

In a local Java program, you can freely restart, modify code and repeat an operation.

Production systems are different.

They may have:

- Real users.
- Large datasets.
- Multiple nodes.
- Continuous traffic.
- Availability requirements.
- Replication.
- Operational constraints.

A careless debugging action can make the situation worse.

## 2.3 Incident Response Lifecycle

```text
           🚨 INCIDENT
                |
                ▼
           DETECTION
                |
                ▼
          ACKNOWLEDGEMENT
                |
                ▼
          IMPACT ASSESSMENT
                |
                ▼
         CONTAINMENT / MITIGATION
                |
                ▼
          ROOT-CAUSE ANALYSIS
                |
                ▼
             RESOLUTION
                |
                ▼
          POST-INCIDENT REVIEW
```

## 2.4 Detection

How do we know something is wrong?

Possible signals:

- Alerts.
- Metrics.
- Logs.
- User complaints.
- Application errors.
- Failed health checks.

## 2.5 Impact Assessment

Determine:

- Which service is affected?
- Which operations are affected?
- Is the problem limited to one node?
- Is one datacenter affected?
- Is data integrity affected?
- Is the issue growing?

## 2.6 Mitigation vs Permanent Fix

These are not the same.

**Mitigation:** Reduces immediate impact.

**Permanent fix:** Addresses the underlying defect or design problem.

Example:

Restarting a stuck service may temporarily restore operation.

But if the root cause is a recurring resource leak, restarting is not a permanent solution.

## 2.7 Incident Timeline

Maintain an accurate timeline.

```text
10:00 — First latency alert.
10:04 — Application errors increase.
10:08 — Investigation begins.
10:15 — Disk latency observed.
10:25 — Suspected storage bottleneck.
10:40 — Mitigation applied.
11:00 — Service stabilises.
```

These timestamps are illustrative.

Real incident timelines must use actual collected event times.

## 2.8 Safety During Production Debugging

Before collecting expensive diagnostics, consider:

- Disk space.
- CPU overhead.
- Heap dump size.
- Thread dump frequency.
- JVM diagnostic impact.
- Sensitive information in logs.
- Access permissions.

Never expose credentials or customer data in diagnostic reports.

### 🧪 LAB 02 — Simulated Production Incident

Build a small distributed application or use a Cassandra test environment.

Simulate:

- Increased request load.
- Slow storage.
- Client timeouts.
- Node unavailability.

Create an incident report containing:

- Timeline.
- Impact.
- Evidence.
- Hypotheses.
- Mitigation.
- Root cause.
- Prevention plan.

**Deliverable:** `labs/02-production-incident/`

---

# 🧩 CHAPTER 03 — LOGS, EVENTS AND DIAGNOSTIC EVIDENCE

## 3.1 What Is a Log?

A log is a record of an event that occurred inside a program or system.

Example:

```text
2026-12-21 10:15:30 INFO Node started
```

A log helps us understand what happened.

## 3.2 Why Logs Matter

Imagine a node suddenly stops accepting requests.

A log may reveal:

- Startup failure.
- Authentication failure.
- Disk error.
- Configuration issue.
- Network problem.
- Unexpected exception.

## 3.3 Log Levels

Common logging levels include:

| Level | Meaning |
|---|---|
| TRACE | Very detailed diagnostic information |
| DEBUG | Detailed debugging information |
| INFO | Normal operational events |
| WARN | Potential problem |
| ERROR | Failure or significant problem |

Actual logging configuration and supported levels depend on the logging framework and release.

## 3.4 Structured Logging

Traditional log:

```text
Request failed for node A
```

Structured log:

```json
{
  "event": "request_failed",
  "node": "node-a",
  "operation": "read",
  "reason": "timeout"
}
```

Structured fields make searching and aggregation easier.

## 3.5 What Is an Event?

An event is something that happened at a particular point in time.

Examples:

- Node joined.
- Request failed.
- Compaction completed.
- Connection closed.

## 3.6 What Is a Diagnostic Signal?

A diagnostic signal is information that helps identify system behaviour.

Examples:

- Metrics.
- Logs.
- Traces.
- Thread dumps.
- Heap dumps.
- Profiling samples.

## 3.7 The Three Pillars of Observability

```text
               OBSERVABILITY
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
        METRICS     LOGS       TRACES
          |          |          |
          ▼          ▼          ▼
       NUMBERS     EVENTS     REQUEST
                              JOURNEY
```

### Metrics

Tell you how much or how often.

Example: Requests per second.

### Logs

Tell you what events occurred.

Example: A request failed because a connection timed out.

### Traces

Show the journey of an operation through instrumented components.

Example: Application → Coordinator → Replica.

Not every Cassandra operation automatically has a complete distributed trace. Instrumentation and tracing support must be considered.

## 3.8 Correlation IDs

A correlation ID helps connect events belonging to the same operation or workflow.

Example:

```text
request_id = abc-123

Application log:
abc-123 request received

Service log:
abc-123 database operation started

Service log:
abc-123 database operation completed
```

## 3.9 Log Investigation Commands

Linux examples:

```bash
tail -f system.log
```

Search errors:

```bash
grep -i "error" system.log
```

Search warnings:

```bash
grep -i "warn" system.log
```

Find a specific event:

```bash
grep -n "timeout" system.log
```

Remember to use the actual log path and configuration of your Cassandra installation.

### 🧪 LAB 03 — Diagnostic Log Analyser

Build a Python program that:

- Reads log files.
- Counts log levels.
- Extracts timestamps.
- Finds repeated errors.
- Groups events by category.
- Generates a summary report.

**Deliverable:** `labs/03-log-analyser/`

---

# 🧩 CHAPTER 04 — IDE DEBUGGING AND BREAKPOINT ENGINEERING

## 4.1 What Is a Debugger?

A debugger is a tool that lets you inspect a running program.

It can help you:

- Pause execution.
- Inspect variables.
- Follow method calls.
- Evaluate expressions.
- Step through code.

## 4.2 What Is a Breakpoint?

A breakpoint tells the debugger to pause execution when a selected location is reached.

Example:

```java
int result = calculate(a, b);
```

You can place a breakpoint on this line.

When execution reaches it, the debugger pauses.

## 4.3 Step Over

Executes the current line without entering the called method.

## 4.4 Step Into

Enters the method being called.

## 4.5 Step Out

Continues execution until the current method returns.

## 4.6 Conditional Breakpoints

A conditional breakpoint pauses only when a specified condition is true.

Example:

```java
if (requestCount > 1000) {
    processRequest();
}
```

You might investigate only when `requestCount` exceeds a selected value.

## 4.7 Watch Expressions

A watch expression allows you to inspect a variable or expression while debugging.

## 4.8 Exception Breakpoints

Some debuggers can pause execution when selected exceptions are thrown.

This is useful when an exception is caught somewhere far from where it originated.

## 4.9 Debugging Large Applications

For Cassandra source investigation:

1. Identify a relevant execution path.
2. Find a suitable method.
3. Locate a useful breakpoint.
4. Reproduce the behaviour in a safe environment.
5. Inspect arguments.
6. Inspect state.
7. Follow calls.
8. Record findings.

## 4.10 Important Warning

Debugging changes execution timing.

Pausing a distributed system can influence timeouts, concurrency and observed behaviour.

Never assume a bug reproduced under a debugger behaves identically to an uninstrumented production environment.

### 🧪 LAB 04 — IDE Debugging

Use IntelliJ IDEA or another Java IDE.

Create a Java program with multiple method calls.

Practise:

- Breakpoints.
- Conditional breakpoints.
- Step Into.
- Step Over.
- Step Out.
- Variable inspection.
- Exception breakpoints.

**Deliverable:** `labs/04-ide-debugging/`

---

# 🧩 CHAPTER 05 — ADVANCED JAVA DEBUGGING

## 5.1 Why Is Advanced Debugging Needed?

Large Java systems may fail because of:

- Unexpected object state.
- Incorrect method arguments.
- Concurrency.
- Exception propagation.
- Class-loading problems.
- Runtime configuration.
- Resource exhaustion.

## 5.2 Inspecting the Call Stack

A call stack shows the sequence of method calls leading to the current execution point.

Example:

```text
main()
  |
  ▼
startApplication()
  |
  ▼
processRequest()
  |
  ▼
executeQuery()
  |
  ▼
readStorage()
```

This is a simplified example.

## 5.3 Exception Stack Traces

Consider:

```text
java.lang.NullPointerException
    at Example.process(Example.java:25)
    at Example.main(Example.java:10)
```

This identifies the reported exception location and call path.

But the exact root cause may be earlier.

For example, a method may have received an invalid object from another component.

## 5.4 Exception Propagation

An exception may travel through multiple methods before being handled.

Investigate:

- Throw site.
- Catch site.
- Wrapping.
- Rethrowing.
- Logging.
- Final caller behaviour.

## 5.5 Watchpoints

Some IDEs support field watchpoints.

They can pause execution when a selected field is read or modified.

## 5.6 Remote Debugging

Remote debugging allows an IDE to connect to a JVM running elsewhere.

This capability must be configured securely.

Do not expose a remote debugging port to an untrusted network or the public internet.

## 5.7 Debugging Asynchronous Code

Asynchronous execution may involve:

- Futures.
- Callbacks.
- Executors.
- Completion stages.
- Event loops.

The original call stack may not show the entire logical execution path.

## 5.8 Debugging Strategy

```text
        REPRODUCE
            |
            ▼
       IDENTIFY ENTRY
            |
            ▼
       TRACE EXECUTION
            |
            ▼
       INSPECT STATE
            |
            ▼
       LOCATE FAILURE
            |
            ▼
       VERIFY CAUSE
```

### 🧪 LAB 05 — Advanced Java Debugging

Create a program using:

- Multiple classes.
- Nested method calls.
- Exceptions.
- Executor services.
- CompletableFuture.

Introduce one defect and investigate it using your IDE.

**Deliverable:** `labs/05-advanced-java-debugging/`

---

# 🧩 CHAPTER 06 — THREAD DUMPS AND THREAD-STATE ANALYSIS

## 6.1 What Is a Thread Dump?

A thread dump is a snapshot of thread information from a running JVM.

It may show:

- Thread names.
- Thread states.
- Stack traces.
- Lock information.
- Waiting conditions.

Think of it as a photograph of what all the workers in a factory are doing at one moment.

## 6.2 Why Do We Need Thread Dumps?

Suppose Cassandra is not responding properly.

Possible reasons:

- Threads are blocked.
- Threads are waiting.
- Too much contention.
- Deadlock.
- Excessive work.
- Slow operations.

A thread dump can help investigate these conditions.

## 6.3 Common Thread States

Java thread states include:

| State | Meaning |
|---|---|
| NEW | Created but not started |
| RUNNABLE | Executing or eligible to execute |
| BLOCKED | Waiting to acquire a monitor lock |
| WAITING | Waiting indefinitely for another action |
| TIMED_WAITING | Waiting for a specified period |
| TERMINATED | Execution completed |

Important: RUNNABLE does not necessarily mean the thread is currently executing on a CPU.

## 6.4 Capturing a Thread Dump

A commonly available JDK command is:

```bash
jcmd <pid> Thread.print
```

Another option:

```bash
jstack <pid>
```

Tool availability and permissions depend on the JDK and operating system.

## 6.5 Reading a Thread Dump

Example:

```text
"worker-thread-1"
   java.lang.Thread.State: WAITING
   at java.util.concurrent...
```

Questions:

- What is the thread doing?
- Which method is it executing?
- Is it waiting?
- What is it waiting for?
- Is the same stack appearing repeatedly?
- Are many threads blocked on the same resource?

## 6.6 Repeated Thread Dumps

One thread dump gives one snapshot.

Multiple snapshots taken at controlled intervals can reveal whether threads are:

- Making progress.
- Remaining stuck.
- Repeatedly blocked.
- Changing execution states.

## 6.7 Cassandra Thread Investigation

Explore:

- Request-processing workers.
- Messaging workers.
- Storage-related workers.
- Compaction workers.
- Background maintenance threads.

Exact thread names and executor architecture depend on the Cassandra release.

### 🧪 LAB 06 — Thread Dump Explorer

Create a Java program with:

- Runnable threads.
- Waiting threads.
- Blocked threads.
- A controlled deadlock scenario.

Capture and compare thread dumps.

**Deliverable:** `labs/06-thread-dump-analysis/`

---

# 🧩 CHAPTER 07 — DEADLOCK AND THREAD CONTENTION INVESTIGATION

## 7.1 What Is a Lock?

A lock controls access to a shared resource.

Example:

Two workers want to modify the same shared object.

A lock can prevent unsafe simultaneous modification.

## 7.2 What Is Contention?

Contention occurs when multiple threads compete for a shared resource.

Imagine:

```text
THREAD A ──┐
THREAD B ──┼──► ONE LOCK
THREAD C ──┤
THREAD D ──┘
```

Only a limited number of threads can proceed at once.

Others may have to wait.

## 7.3 What Is Deadlock?

A deadlock occurs when threads wait for resources held by other threads in a way that prevents progress.

Example:

```text
           THREAD A
               |
               ▼
          HOLDS LOCK 1
               |
               ▼
         NEEDS LOCK 2
               |
               |
           THREAD B
               |
               ▼
          HOLDS LOCK 2
               |
               ▼
         NEEDS LOCK 1
```

Neither thread can continue.

## 7.4 Four Classical Deadlock Conditions

A deadlock can occur when these conditions exist together:

1. Mutual exclusion.
2. Hold and wait.
3. No preemption.
4. Circular wait.

## 7.5 Lock Ordering

One way to reduce deadlock risk is to enforce a consistent lock acquisition order.

Example:

Always acquire Lock A before Lock B.

## 7.6 Thread Contention vs Deadlock

| Contention | Deadlock |
|---|---|
| Threads compete for a resource | Threads are stuck in a circular waiting condition |
| May still make progress | Involved threads cannot make progress |
| May cause latency | Can cause permanent blocking until external intervention |

## 7.7 Investigating Cassandra

Look for:

- Monitor locks.
- Synchronised methods.
- Lock acquisition order.
- Long-held locks.
- Executor saturation.
- Blocked thread patterns.

Do not assume every large number of waiting threads indicates deadlock.

### 🧪 LAB 07 — Deadlock Investigator

Write a Java program that intentionally creates a deadlock.

Then:

1. Capture a thread dump.
2. Identify participating threads.
3. Identify held locks.
4. Identify requested locks.
5. Explain the circular dependency.
6. Fix the program using a safer lock strategy.

**Deliverable:** `labs/07-deadlock-investigation/`

---

# 🧩 CHAPTER 08 — HEAP DUMPS AND MEMORY LEAK ANALYSIS

## 8.1 What Is a Heap Dump?

A heap dump is a snapshot of objects and related memory information from a JVM heap.

It can help investigate:

- Unexpected object retention.
- Large object populations.
- Memory leaks.
- Excessive memory consumption.

## 8.2 What Is a Memory Leak?

A memory leak occurs when objects remain reachable and occupy memory even though the application no longer needs them.

Example:

A program stores objects in a collection forever.

Even after the objects are no longer useful, references prevent garbage collection.

## 8.3 Memory Leak Diagram

```text
        APPLICATION
             |
             ▼
        OBJECT CREATED
             |
             ▼
        OBJECT STORED
             |
             ▼
      NO LONGER NEEDED
             |
             ▼
      REFERENCE REMAINS
             |
             ▼
      OBJECT STILL REACHABLE
             |
             ▼
        MEMORY RETAINED
```

## 8.4 Memory Leak vs High Memory Usage

High memory usage does not automatically mean memory leak.

Possible reasons:

- Legitimately large workload.
- Large cache.
- Temporary allocation.
- Large data structures.
- Heap sizing.
- Object retention.

A memory leak requires evidence of unwanted retention or growth.

## 8.5 Capturing Heap Dumps

A common JDK command:

```bash
jcmd <pid> GC.heap_dump /path/to/heapdump.hprof
```

Heap dumps can be large and may pause or significantly affect the application.

Collect them only when operationally safe.

## 8.6 Analysing Heap Dumps

Tools include:

- Eclipse Memory Analyzer.
- VisualVM.
- Java Mission Control ecosystem tools.

Investigate:

- Dominator trees.
- Retained heap.
- Object counts.
- Reference chains.
- Large arrays.
- Collections.
- Unexpected object retention.

## 8.7 Shallow Size vs Retained Size

Shallow size measures the memory associated with an object itself.

Retained size estimates memory that would become collectible if that object and objects reachable only through it were no longer reachable.

This distinction is important when analysing memory ownership.

## 8.8 Cassandra Memory Research

Investigate:

- Memtable allocation.
- Cache usage.
- Buffer allocation.
- Long-lived metadata.
- Heap and off-heap memory.
- Object retention.

### 🧪 LAB 08 — Memory Leak Investigation

Build a Java program that intentionally retains objects in a growing collection.

Capture a heap dump.

Identify:

- Dominating objects.
- Retained memory.
- Reference paths.
- Likely retention cause.

Fix the program and compare the result.

**Deliverable:** `labs/08-memory-leak-analysis/`

---

# 🧩 CHAPTER 09 — GARBAGE COLLECTION RESEARCH

## 9.1 What Is Garbage Collection?

Garbage collection automatically reclaims heap memory occupied by unreachable objects.

## 9.2 Why Does Garbage Collection Matter?

Java programs create objects.

If objects are no longer reachable, the JVM may reclaim their memory.

But garbage collection requires CPU and runtime work.

Its behaviour can affect latency.

## 9.3 Allocation and Collection

```text
         OBJECT ALLOCATION
                |
                ▼
           HEAP USAGE
                |
                ▼
        MEMORY PRESSURE
                |
                ▼
       GARBAGE COLLECTION
                |
                ▼
        MEMORY RECLAMATION
```

This is simplified; real collectors use more sophisticated generations, regions and concurrent phases.

## 9.4 Stop-the-World Pauses

Some garbage collection phases pause application threads.

Pause duration matters for latency-sensitive systems.

## 9.5 GC Metrics

Investigate:

- Collection count.
- Collection duration.
- Pause duration.
- Allocation rate.
- Heap occupancy.
- Old-generation occupancy.
- Promotion.
- Concurrent collection activity.

## 9.6 Why GC Frequency Alone Is Not Enough

Suppose one system performs frequent small collections.

Another performs fewer but much longer pauses.

Which is worse?

You cannot decide from frequency alone.

You must examine:

- Pause duration.
- Allocation rate.
- Throughput.
- Heap behaviour.
- Latency impact.

## 9.7 GC Logs

JVM options and log configuration depend on the selected JDK and garbage collector.

For modern HotSpot JDKs, unified logging commonly uses:

```bash
-Xlog:gc*
```

Verify the exact logging options for the JDK version being used.

## 9.8 GC Research Questions

- Which collector is configured?
- What is the allocation rate?
- How long are pauses?
- Is the heap growing?
- Is memory being reclaimed?
- Is GC correlated with latency?
- Does the workload create excessive temporary objects?

### 🧪 LAB 09 — GC Analysis

Create a Java workload that produces significant object allocation.

Capture GC logs.

Analyse:

- Collection activity.
- Pause durations.
- Heap occupancy.
- Allocation patterns.

**Deliverable:** `labs/09-gc-research/`

---

# 🧩 CHAPTER 10 — CPU PROFILING AND FLAME GRAPHS

## 10.1 What Is CPU Profiling?

CPU profiling helps identify where a program spends CPU execution time.

Suppose your application is slow.

You suspect a method is consuming too much CPU.

A profiler can help investigate this.

## 10.2 Sampling Profiling

A sampling profiler periodically records what a thread is executing.

The collected samples provide an approximation of execution activity.

## 10.3 What Is a Flame Graph?

A flame graph is a visualisation of aggregated profiling samples.

It helps identify frequently sampled execution paths.

Example:

```text
             APPLICATION
                  |
          ┌───────┴───────┐
          |               |
          ▼               ▼
      REQUEST A       REQUEST B
          |               |
          ▼               ▼
       METHOD X        METHOD Y
          |
          ▼
       METHOD Z
```

A real flame graph represents stacks and their aggregated sample widths.

Important:

**A flame graph is not a chronological timeline.**

Wider frames generally represent more aggregated samples, not necessarily one continuous period of execution.

## 10.4 CPU Profiling Tools

Explore:

- Java Flight Recorder.
- async-profiler.
- VisualVM.
- Java Mission Control.
- Linux `perf`.

## 10.5 CPU Bottleneck Example

Suppose profiling shows a method frequently performing expensive hashing.

You might investigate:

- Input size.
- Call frequency.
- Algorithm complexity.
- Allocation overhead.
- Repeated computation.

But first verify that the method is actually relevant to the observed workload.

## 10.6 CPU Time vs Wall-Clock Time

CPU time measures processor execution time.

Wall-clock time measures elapsed real-world time.

A thread waiting on disk may consume little CPU while taking a long time.

## 10.7 Profiling Workflow

```text
       DEFINE WORKLOAD
              |
              ▼
       RUN APPLICATION
              |
              ▼
       COLLECT PROFILE
              |
              ▼
       GENERATE FLAME GRAPH
              |
              ▼
       IDENTIFY HOT PATH
              |
              ▼
       INVESTIGATE SOURCE
              |
              ▼
       DESIGN OPTIMISATION
              |
              ▼
       REPEAT MEASUREMENT
```

### 🧪 LAB 10 — CPU Profiling

Create a Java application with:

- An efficient algorithm.
- An intentionally expensive algorithm.
- Repeated object allocation.
- Multiple methods.

Profile the program.

Identify its hot paths.

**Deliverable:** `labs/10-cpu-profiling/`

---

# 🧩 CHAPTER 11 — JAVA FLIGHT RECORDER AND RUNTIME PROFILING

## 11.1 What Is Java Flight Recorder?

Java Flight Recorder (JFR) is a JVM diagnostic and profiling facility.

It records runtime events that can help investigate application behaviour.

## 11.2 What Can It Help Investigate?

Depending on configuration and event availability:

- CPU activity.
- Allocation.
- Garbage collection.
- Thread activity.
- Lock contention.
- I/O.
- Runtime events.

## 11.3 What Is Runtime Profiling?

Runtime profiling observes a running application to understand its behaviour.

## 11.4 JFR Recording

A common command:

```bash
jcmd <pid> JFR.start name=research settings=profile
```

Stop and dump:

```bash
jcmd <pid> JFR.stop name=research filename=research.jfr
```

Command availability and options depend on JDK version and runtime configuration.

## 11.5 Analysing a Recording

Use Java Mission Control or compatible tooling.

Investigate:

- Hot methods.
- Allocation hotspots.
- Lock contention.
- GC activity.
- I/O events.
- Thread states.

## 11.6 Sampling vs Instrumentation

Sampling periodically observes execution.

Instrumentation records events when particular operations occur.

Both approaches have trade-offs in detail and overhead.

## 11.7 Profiling Overhead

Profiling can influence the system.

Therefore:

- Understand the recording settings.
- Use an appropriate duration.
- Avoid unnecessarily expensive event collection.
- Compare instrumented and uninstrumented behaviour when relevant.

### 🧪 LAB 11 — JFR Investigation

Run a Java workload.

Capture a JFR recording.

Prepare a report covering:

1. CPU activity.
2. Allocation.
3. GC.
4. Thread behaviour.
5. Lock contention.

**Deliverable:** `labs/11-jfr-analysis/`

---

# 🧩 CHAPTER 12 — NETWORK DEBUGGING AND COMMUNICATION ANALYSIS

## 12.1 Why Does Networking Matter?

Cassandra is distributed.

Nodes communicate through networks.

Applications communicate with Cassandra through networks.

Network problems can affect:

- Latency.
- Throughput.
- Availability.
- Replica communication.
- Client connections.

## 12.2 Network Latency

Latency is the time taken for an operation or communication to complete.

For network communication, it may include propagation, queuing, processing and other delays.

## 12.3 Throughput

Throughput measures how much data or how many operations are processed per unit time.

## 12.4 Packet Loss

Packet loss occurs when network packets fail to reach their destination.

It can trigger retransmissions or disrupt communication.

## 12.5 Network Saturation

A network link may become overloaded when traffic approaches or exceeds its practical capacity.

## 12.6 TCP Fundamentals

Study:

- Connection establishment.
- Ports.
- TCP segments.
- Retransmission.
- Congestion control.
- Connection closure.
- Socket buffers.

## 12.7 Useful Linux Tools

Inspect connections:

```bash
ss -tan
```

Inspect network interfaces:

```bash
ip addr
```

Inspect routes:

```bash
ip route
```

Test connectivity:

```bash
ping <host>
```

Inspect DNS:

```bash
getent hosts <hostname>
```

Inspect traffic where authorised:

```bash
tcpdump
```

## 12.8 What Is a Network Timeout?

A timeout occurs when an operation does not complete within its configured waiting period.

It does not necessarily mean the remote node never processed the operation.

The request may have executed even if the response was not received in time.

## 12.9 Investigating Cassandra Network Problems

Examine:

- Client connection health.
- Internode communication.
- Packet loss.
- Network latency.
- Retransmissions.
- Connection limits.
- Firewall rules.
- DNS resolution.
- Network interface utilisation.

### 🧪 LAB 12 — Network Investigation

Set up a local test environment.

Investigate:

- Connectivity.
- DNS.
- TCP connections.
- Latency.
- Packet loss.

Create a report explaining which observations indicate network problems and which do not.

**Deliverable:** `labs/12-network-debugging/`

---

# 🧩 CHAPTER 13 — DISK I/O AND STORAGE PERFORMANCE INVESTIGATION

## 13.1 What Is I/O?

I/O means Input/Output.

For database systems, storage I/O includes reading from and writing to storage devices.

## 13.2 Why Storage Performance Matters

Cassandra stores data on disk.

Slow storage operations can affect:

- Reads.
- Writes.
- Flushes.
- Compaction.
- Streaming.
- Recovery.

## 13.3 IOPS

IOPS means Input/Output Operations Per Second.

It measures the number of storage operations completed per second.

## 13.4 Throughput

Storage throughput measures how much data is transferred per unit time.

## 13.5 Latency

Storage latency measures how long an I/O operation takes.

## 13.6 Queue Depth

Queue depth describes the number of outstanding storage requests.

A large queue can indicate heavy activity, but it is not automatically proof of a bottleneck.

## 13.7 Linux Diagnostic Tools

```bash
iostat -xz 1
```

```bash
iotop
```

```bash
df -h
```

```bash
lsblk
```

Tools may require installation and permissions.

## 13.8 Storage Bottleneck Example

```text
       HIGH READ LATENCY
                |
                ▼
       INVESTIGATE STORAGE
                |
        ┌───────┼────────┐
        |       |        |
        ▼       ▼        ▼
      IOPS   LATENCY  QUEUE
        |       |        |
        └───────┼────────┘
                |
                ▼
        CORRELATE WITH
        DATABASE METRICS
```

## 13.9 Important Distinction

High disk utilisation alone does not prove storage is the root cause.

You must correlate storage observations with application workload and database behaviour.

### 🧪 LAB 13 — Disk I/O Research

Generate a controlled storage workload.

Observe:

- IOPS.
- Throughput.
- Latency.
- Queue depth.
- CPU consumption.

Document the results.

**Deliverable:** `labs/13-storage-performance/`

---

# 🧩 CHAPTER 14 — CASSANDRA RUNTIME METRICS AND DIAGNOSTICS

## 14.1 What Is a Metric?

A metric is a numerical measurement of system behaviour.

Examples:

- CPU utilisation.
- Read latency.
- Write latency.
- Request throughput.
- Pending tasks.
- Memory consumption.

## 14.2 Why Metrics Matter

Logs tell us about events.

Metrics help us understand trends and system behaviour over time.

Example:

```text
       TIME        READ LATENCY

       10:00          5 ms
       10:05          6 ms
       10:10          8 ms
       10:15         25 ms
       10:20         70 ms
```

The increasing trend deserves investigation.

## 14.3 Important Cassandra Metric Categories

### Request Metrics

- Read latency.
- Write latency.
- Throughput.
- Timeouts.
- Unavailable operations.

### Thread Pool Metrics

- Active tasks.
- Pending tasks.
- Completed tasks.
- Rejected or dropped work where exposed.

### Storage Metrics

- SSTable count.
- Compaction activity.
- Flush activity.
- Disk usage.
- Tombstone-related observations.

### Memory Metrics

- Heap usage.
- Off-heap usage.
- Allocation.
- GC activity.

### Network Metrics

- Internode traffic.
- Client connections.
- Messaging activity.
- Dropped messages.

### Maintenance Metrics

- Repair activity.
- Hints.
- Streaming.
- Background task activity.

Actual metric names, availability and definitions differ across Cassandra versions and distributions.

## 14.4 What Is a Counter?

A counter records a cumulative value.

Example:

Total number of failed operations.

## 14.5 What Is a Gauge?

A gauge represents a value that can increase or decrease.

Example:

Current pending tasks.

## 14.6 What Is a Histogram?

A histogram records observations distributed into buckets or another aggregatable representation.

Histograms are useful for analysing latency distributions.

## 14.7 Why Averages Can Mislead

Imagine 100 requests:

- 95 requests take 5 ms.
- 5 requests take 500 ms.

The average hides the fact that some requests are extremely slow.

## 14.8 Percentiles

Common latency measurements:

- P50.
- P90.
- P95.
- P99.
- P99.9.

P99 means 99% of the measured observations are at or below that percentile value.

Do not average P99 values from separate instances as if they were ordinary arithmetic averages. Use compatible histograms or mergeable distributions.

## 14.9 JMX

JMX stands for Java Management Extensions.

It provides management and monitoring capabilities for Java applications.

Cassandra exposes management information through JMX.

Investigate:

- MBeans.
- Attributes.
- Operations.
- Metrics.
- Management interfaces.

**Security warning:** JMX management endpoints must be protected. Never expose unauthenticated management access publicly.

## 14.10 Monitoring Pipeline

```text
          CASSANDRA
              |
              ▼
             JMX
              |
              ▼
       METRICS EXPORTER
              |
              ▼
         PROMETHEUS
              |
              ▼
           GRAFANA
              |
              ▼
          DASHBOARDS
```

This is one common monitoring architecture. The exporter is an integration component, not an assumption that every Cassandra installation bundles Prometheus functionality.

### 🧪 LAB 14 — Cassandra Metrics Explorer

Set up a safe Cassandra test environment.

Identify available runtime metrics.

Create a report containing:

- Metric name.
- Meaning.
- Type.
- Source.
- Measurement interval.
- Interpretation.
- Limitations.

**Deliverable:** `labs/14-cassandra-metrics/`

---

# 🧩 CHAPTER 15 — ADVANCED NODETOOL DIAGNOSTICS

## 15.1 What Is nodetool?

`nodetool` is Cassandra's command-line administration and diagnostic utility.

It provides commands for inspecting and managing Cassandra nodes.

## 15.2 Why Learn nodetool?

It helps operators inspect:

- Cluster state.
- Node status.
- Storage.
- Compaction.
- Thread pools.
- Repair.
- Ring information.

## 15.3 Important Commands

Check node status:

```bash
nodetool status
```

Inspect ring:

```bash
nodetool ring
```

Inspect information:

```bash
nodetool info
```

Inspect thread pools:

```bash
nodetool tpstats
```

Inspect compaction:

```bash
nodetool compactionstats
```

Inspect table statistics:

```bash
nodetool tablestats
```

Inspect netstats:

```bash
nodetool netstats
```

Inspect gossip:

```bash
nodetool gossipinfo
```

The exact commands, output and supported options depend on the release.

## 15.4 What Does tpstats Help With?

It provides information about thread-pool activity.

You may investigate:

- Active tasks.
- Pending tasks.
- Completed tasks.
- Blocked or dropped work where reported.

## 15.5 What Does compactionstats Help With?

It helps inspect ongoing compaction activity and related progress information.

## 15.6 What Does netstats Help With?

It helps inspect streaming and network-related activity.

## 15.7 A Diagnostic Example

Suppose read latency increases.

You might investigate:

1. `nodetool status`
2. `nodetool tpstats`
3. `nodetool compactionstats`
4. `nodetool tablestats`
5. `nodetool netstats`

Then correlate observations with application and operating-system metrics.

Do not run administrative or disruptive commands simply because they appear in a diagnostic checklist.

### 🧪 LAB 15 — nodetool Diagnostic Report

Use a test cluster.

Collect diagnostic outputs.

Explain what each command reveals and what conclusions cannot safely be drawn from it.

**Deliverable:** `labs/15-nodetool-diagnostics/`

---

# 🧩 CHAPTER 16 — CASSANDRA PERFORMANCE BOTTLENECK ANALYSIS

## 16.1 What Is a Bottleneck?

A bottleneck is a component or resource that limits overall system performance.

Imagine a road.

Ten lanes become one lane.

Traffic accumulates.

That one lane limits the entire road's capacity.

Software systems have similar bottlenecks.

## 16.2 Common Bottleneck Categories

| Category | Possible symptoms |
|---|---|
| CPU | High CPU usage, expensive computation |
| Memory | GC pressure, allocation problems |
| Disk | High I/O latency |
| Network | Retransmissions, communication delays |
| Threads | Pending tasks, contention |
| Data model | Hot partitions, inefficient access |
| Compaction | Background storage pressure |
| Client | Connection saturation, inefficient requests |

## 16.3 The Bottleneck Investigation Matrix

```text
          PERFORMANCE PROBLEM
                   |
       ┌───────────┼───────────┐
       |           |           |
       ▼           ▼           ▼
      CPU        MEMORY      STORAGE
       |           |           |
       ▼           ▼           ▼
    PROFILE       HEAP         I/O
       |           |           |
       └───────────┼───────────┘
                   |
                   ▼
                NETWORK
                   |
                   ▼
                 THREADS
                   |
                   ▼
             SOURCE ANALYSIS
```

## 16.4 The RED Method

For request-driven services, RED is a useful monitoring model:

- Rate: Requests per second.
- Errors: Failed requests.
- Duration: Request latency.

## 16.5 The USE Method

For infrastructure resources, USE is useful:

- Utilisation.
- Saturation.
- Errors.

Example:

For a disk:

- Utilisation: How busy is it?
- Saturation: Are requests queuing?
- Errors: Are I/O operations failing?

## 16.6 Hot Partitions

A hot partition receives disproportionately high traffic.

Even if a cluster has many nodes, uneven access patterns may create hotspots.

## 16.7 Queue Saturation

If tasks arrive faster than workers can process them, queues can grow.

This can increase latency and eventually cause dropped or rejected work.

## 16.8 Root-Cause Analysis Example

```text
SYMPTOM:
P99 READ LATENCY INCREASES

POSSIBLE CAUSES:
- Slow disk
- Hot partitions
- Excessive SSTable reads
- Thread contention
- Network delay
- GC pauses

INVESTIGATION:
- Compare client latency and server metrics
- Inspect storage behaviour
- Inspect thread pools
- Examine profiles
- Compare workload distribution

CONCLUSION:
Only after evidence supports one explanation.
```

### 🧪 LAB 16 — Bottleneck Investigation

Create a controlled test with at least two different bottleneck conditions.

Compare the observed metrics.

Explain how you distinguished the causes.

**Deliverable:** `labs/16-bottleneck-analysis/`

---

# 🧩 CHAPTER 17 — BENCHMARKING FUNDAMENTALS

## 17.1 What Is Benchmarking?

Benchmarking measures the performance of a system under a defined workload and environment.

It helps answer:

- How fast is the system?
- How many requests can it handle?
- What happens under increasing load?
- Did an optimisation improve performance?

## 17.2 Why Benchmarking Is Difficult

Suppose you run a test.

Your system processes 10,000 requests per second.

You change the code.

Now it processes 12,000 requests per second.

Did your code become faster?

Maybe.

But what if:

- The second test used more CPU cores?
- The dataset was smaller?
- The cache was already warm?
- The client was different?
- The JVM was configured differently?

Your comparison may be invalid.

## 17.3 Controlled Experiments

A reliable benchmark must control important variables.

```text
         BASELINE TEST
               |
               ▼
       RECORD ENVIRONMENT
               |
               ▼
        APPLY ONE CHANGE
               |
               ▼
        RUN SAME WORKLOAD
               |
               ▼
       COLLECT MEASUREMENTS
               |
               ▼
        COMPARE RESULTS
```

## 17.4 Benchmark Variables

Record:

- Cassandra version.
- Java version.
- Hardware.
- Operating system.
- Dataset size.
- Replication factor.
- Consistency level.
- Partition distribution.
- Query mix.
- Concurrency.
- Client configuration.
- JVM options.
- Warmup duration.
- Measurement duration.

## 17.5 Throughput

Throughput measures completed operations per unit time.

Example:

```text
100,000 operations / 10 seconds
= 10,000 operations per second
```

## 17.6 Latency

Latency measures time taken for an operation.

Measure its distribution, not just the average.

## 17.7 Warmup

Warmup allows the runtime and workload to reach a more representative operating state before measurement.

For JVM applications, warmup can influence JIT compilation and caches.

## 17.8 Repeated Trials

One benchmark result may be noisy.

Run repeated trials and analyse variability.

## 17.9 Statistical Thinking

Learn:

- Mean.
- Median.
- Standard deviation.
- Percentiles.
- Confidence intervals.
- Outliers.
- Sample size.

Do not report a performance improvement without understanding measurement uncertainty.

### 🧪 LAB 17 — Benchmark Foundations

Build a benchmark for two Java implementations.

Measure:

- Execution time.
- Throughput.
- Memory usage.
- Variability.

Repeat experiments.

**Deliverable:** `labs/17-benchmark-fundamentals/`

---

# 🧩 CHAPTER 18 — CASSANDRA BENCHMARKING AND WORKLOAD ENGINEERING

## 18.1 Why Cassandra Needs Workload-Specific Benchmarking

Two Cassandra deployments may behave very differently.

Example:

Deployment A:

- Mostly reads.
- Small partitions.
- Predictable access.

Deployment B:

- Heavy writes.
- Large partitions.
- Expiring data.
- High concurrency.

A benchmark for Deployment A may not predict Deployment B's performance.

## 18.2 Workload Characteristics

Define:

- Read/write ratio.
- Request rate.
- Partition size.
- Data distribution.
- Access patterns.
- Consistency levels.
- Replication factor.
- TTL usage.
- Concurrency.
- Dataset size.

## 18.3 What Is CQL Stress?

Cassandra provides `cassandra-stress` for generating workloads.

It can help evaluate database behaviour under defined stress profiles.

Example command structure:

```bash
cassandra-stress help
```

Inspect the command documentation for the installed release before running workloads.

## 18.4 Benchmarking Workflow

```text
          DEFINE WORKLOAD
                 |
                 ▼
         CONFIGURE CLUSTER
                 |
                 ▼
         LOAD REPRESENTATIVE DATA
                 |
                 ▼
            WARMUP
                 |
                 ▼
         RUN BENCHMARK
                 |
                 ▼
        COLLECT METRICS
                 |
                 ▼
        REPEAT EXPERIMENT
                 |
                 ▼
         ANALYSE RESULTS
```

## 18.5 Important Benchmark Questions

- Is the dataset realistic?
- Is the partition distribution realistic?
- Are requests uniformly distributed?
- Is the client a bottleneck?
- Is the cluster warmed up?
- Are background compactions affecting results?
- Are nodes balanced?
- Is the test measuring the intended operation?

## 18.6 Client-Side vs Server-Side Latency

Client-side latency includes more of the end-to-end operation.

Server-side metrics measure particular internal operations.

They are not automatically equivalent.

## 18.7 Benchmark Tools

Explore:

- `cassandra-stress`.
- NoSQLBench.
- Custom Java drivers.
- Workload generators.
- Prometheus and Grafana.

Official resources:

https://github.com/apache/cassandra

https://github.com/nosqlbench/nosqlbench

### 🧪 LAB 18 — Cassandra Workload Benchmark

Run a safe benchmark against a test cluster.

Create at least two workloads:

1. Read-heavy.
2. Write-heavy.

Record:

- Throughput.
- Latency percentiles.
- CPU.
- Memory.
- Disk.
- Pending tasks.

Compare the results.

**Deliverable:** `labs/18-cassandra-benchmarking/`

---

# 🧩 CHAPTER 19 — PERFORMANCE REGRESSION INVESTIGATION

## 19.1 What Is a Regression?

A regression occurs when a change makes previously working behaviour worse.

Example:

Before code change:

```text
P99 latency = 20 ms
```

After code change:

```text
P99 latency = 55 ms
```

This may indicate a performance regression.

But first ensure the measurements are comparable.

## 19.2 Functional vs Performance Regression

Functional regression:

A previously correct operation now returns an incorrect result.

Performance regression:

A previously acceptable operation becomes slower or more resource-intensive.

## 19.3 Why Regressions Happen

Possible reasons:

- Algorithm changes.
- Extra allocations.
- Increased synchronisation.
- More I/O.
- Unnecessary computation.
- Different execution paths.
- Changed configuration.
- Dependency changes.

## 19.4 Regression Investigation

```text
        BASELINE VERSION
               |
               ▼
        RECORD PERFORMANCE
               |
               ▼
        SUSPECTED CHANGE
               |
               ▼
        REPRODUCE REGRESSION
               |
               ▼
        INSPECT SOURCE DIFF
               |
               ▼
        PROFILE BOTH VERSIONS
               |
               ▼
        IDENTIFY CONTRIBUTION
               |
               ▼
        VERIFY FIX
```

## 19.5 Git Bisect for Regression Research

If you know:

- A version where the issue did not exist.
- A version where the issue exists.

Git bisect can help narrow down the responsible commit.

## 19.6 Before-and-After Comparison

Compare:

- Same hardware.
- Same dataset.
- Same workload.
- Same Java version.
- Same JVM settings.
- Same cluster configuration.
- Same measurement process.

## 19.7 Avoid False Conclusions

A performance change may be caused by:

- Background compaction.
- Cache state.
- CPU frequency changes.
- Network variation.
- Dataset differences.
- Measurement noise.

A credible regression report must address these possibilities.

### 🧪 LAB 19 — Performance Regression Report

Create two versions of a Java program.

Introduce an inefficient implementation in one version.

Benchmark both.

Use source differences and profiling to explain the regression.

**Deliverable:** `labs/19-performance-regression/`

---

# 🧩 CHAPTER 20 — REAL CASSANDRA ISSUE INVESTIGATION

## 20.1 Why Study Real Issues?

Academic examples are useful.

But production databases face complicated combinations of:

- Workloads.
- Hardware.
- Network conditions.
- Configuration.
- Concurrency.
- Data distribution.

Real issues help you understand engineering complexity.

## 20.2 Where to Find Issues

Explore:

- Apache Cassandra Jira.
- GitHub discussions and pull requests.
- Mailing-list discussions.
- Release notes.
- Commit history.

Resources:

https://issues.apache.org/jira/projects/CASSANDRA

https://github.com/apache/cassandra

## 20.3 How to Select an Issue

Choose an issue with:

- Clear problem description.
- Relevant source code.
- Reproducible conditions where possible.
- Related commits or tests.
- Enough technical information to investigate.

## 20.4 Issue Investigation Workflow

```text
           SELECT ISSUE
                |
                ▼
        UNDERSTAND SYMPTOM
                |
                ▼
        IDENTIFY COMPONENT
                |
                ▼
         FIND SOURCE CODE
                |
                ▼
        REPRODUCE PROBLEM
                |
                ▼
         INSPECT HISTORY
                |
                ▼
        UNDERSTAND ROOT CAUSE
                |
                ▼
         STUDY THE FIX
                |
                ▼
        VERIFY REGRESSION TEST
```

## 20.5 Questions to Answer

1. What problem was reported?
2. Which release was affected?
3. What was the expected behaviour?
4. What was the observed behaviour?
5. What conditions triggered it?
6. Which source component was involved?
7. What was the root cause?
8. What fix was proposed?
9. Which tests were added?
10. What limitations remained?

## 20.6 Important Research Rule

Do not claim to have reproduced an issue if you only read its description.

Clearly distinguish:

- Reproduced.
- Analysed from source.
- Analysed from discussion.
- Independently validated.

### 🧪 LAB 20 — Cassandra Issue Archaeology

Select one resolved Cassandra issue.

Trace its implementation history.

Prepare a report with source evidence.

**Deliverable:** `labs/20-real-issue-investigation/`

---

# 🧩 CHAPTER 21 — DEBUGGING DISTRIBUTED SYSTEMS

## 21.1 Why Distributed Debugging Is Difficult

In a single-process program, you can often inspect one execution environment.

In a distributed system:

- Multiple nodes execute independently.
- Messages travel over networks.
- Clocks may differ.
- Nodes may fail independently.
- Operations may time out.
- Events may be observed in different orders.

This makes debugging harder.

## 21.2 Partial Failure

A partial failure occurs when some components fail while others continue operating.

Example:

```text
          CLUSTER
             |
      ┌──────┼──────┐
      |      |      |
      ▼      ▼      ▼
    NODE A NODE B NODE C
      |      |      |
      ▼      ▼      ▼
    ALIVE  SLOW   ALIVE
```

The cluster is not completely down.

But some operations may be affected.

## 21.3 Clock Differences

Different machines may have slightly different clock readings.

Therefore, timestamps from multiple nodes cannot always establish exact event ordering.

## 21.4 Logical Ordering

Distributed systems may use logical mechanisms to reason about event ordering.

Study:

- Logical clocks.
- Versioning.
- Timestamps.
- Causal relationships.

## 21.5 Timeout Ambiguity

Suppose a client sends a write.

The coordinator processes it.

The response gets delayed.

The client times out.

Did the write happen?

Possibly.

A timeout is not proof that the operation never executed.

## 21.6 Distributed Trace Reconstruction

Use available evidence from:

- Application logs.
- Cassandra logs.
- Metrics.
- Request identifiers.
- Network observations.
- Source execution paths.

## 21.7 Failure Investigation Matrix

| Failure | Investigation |
|---|---|
| Node unavailable | Membership, network, process |
| Read timeout | Replica latency, storage, workload |
| Write timeout | Replica processing, network, workload |
| Unavailable error | Replica availability and consistency requirements |
| Connection failure | Client, network and listener |
| Data inconsistency | Replication and repair behaviour |

These are starting points, not automatic root-cause mappings.

### 🧪 LAB 21 — Distributed Failure Simulation

Create a multi-node test environment.

Simulate:

- Node interruption.
- Network delay.
- Connection failure.
- Client timeout.

Document how each condition appears in logs and metrics.

**Deliverable:** `labs/21-distributed-debugging/`

---

# 🧩 CHAPTER 22 — SOURCE-LEVEL BUG INVESTIGATION

## 22.1 What Is Source-Level Investigation?

It means tracing a problem into the actual implementation.

Instead of asking only:

"What does the log say?"

You also ask:

"Which method produced this behaviour?"

## 22.2 Start with the Symptom

Example:

A request returns an unexpected error.

Find:

- The error message.
- The exception class.
- The method that throws it.
- The callers.
- The conditions.
- The relevant tests.

## 22.3 Follow the Execution Path

```text
       OBSERVED FAILURE
              |
              ▼
        ERROR LOCATION
              |
              ▼
        CALLER METHOD
              |
              ▼
       RELATED COMPONENT
              |
              ▼
        STATE TRANSITION
              |
              ▼
        ROOT-CAUSE THEORY
              |
              ▼
        SOURCE VALIDATION
```

## 22.4 What Is a Minimal Reproduction?

A minimal reproduction is a small example that demonstrates the problem while removing unrelated complexity.

It helps:

- Isolate the cause.
- Make tests easier.
- Reduce investigation time.
- Communicate the problem clearly.

## 22.5 Why Minimal Reproductions Matter

Suppose an issue occurs in a 100-node cluster.

You may be able to reproduce the relevant defect using:

- A small cluster.
- A controlled query.
- A particular configuration.
- A specific sequence of operations.

A minimal reproduction makes debugging more manageable.

## 22.6 Source Investigation Questions

- Where does the behaviour begin?
- What conditions control the path?
- What state is modified?
- Is the state shared?
- Are exceptions handled?
- Is there a race condition?
- Is the behaviour covered by tests?

### 🧪 LAB 22 — Source Bug Investigation

Choose a small Java defect.

Create a minimal reproduction.

Trace it through source code.

Document the execution path and root cause.

**Deliverable:** `labs/22-source-bug-investigation/`

---

# 🧩 CHAPTER 23 — PATCH DEVELOPMENT AND CODE QUALITY

## 23.1 What Is a Patch?

A patch is a set of changes proposed to modify software.

It may:

- Fix a bug.
- Improve performance.
- Add functionality.
- Improve documentation.
- Refactor code.

## 23.2 Why Patch Quality Matters

A patch can solve one problem while introducing another.

For example:

A change improves speed but breaks thread safety.

Or:

A fix handles one input but breaks an existing edge case.

Therefore, patch development requires more than changing code until a test passes.

## 23.3 Patch Development Lifecycle

```text
         UNDERSTAND ISSUE
                |
                ▼
         REPRODUCE FAILURE
                |
                ▼
         IDENTIFY ROOT CAUSE
                |
                ▼
          DESIGN FIX
                |
                ▼
          IMPLEMENT PATCH
                |
                ▼
          ADD TESTS
                |
                ▼
          RUN TEST SUITE
                |
                ▼
         REVIEW SOURCE DIFF
                |
                ▼
        SUBMIT FOR REVIEW
```

## 23.4 Minimal Changes

Prefer focused changes.

Avoid unrelated modifications.

Why?

Because smaller patches are usually easier to:

- Understand.
- Test.
- Review.
- Maintain.
- Revert if necessary.

## 23.5 Code Quality Dimensions

Evaluate:

- Correctness.
- Readability.
- Maintainability.
- Performance.
- Thread safety.
- Compatibility.
- Testability.

## 23.6 Error Handling

A patch should handle errors consistently with the surrounding architecture.

Avoid:

- Swallowing exceptions.
- Hiding failures.
- Logging sensitive data.
- Returning misleading success responses.

## 23.7 Backward Compatibility

Consider whether the patch changes:

- Public APIs.
- Configuration behaviour.
- Data formats.
- Protocol behaviour.
- Operational expectations.

## 23.8 Reviewing Your Own Patch

Before submission, ask:

1. Is the change necessary?
2. Is the root cause understood?
3. Are edge cases handled?
4. Are tests included?
5. Is the change version-compatible?
6. Is the diff focused?
7. Is documentation required?
8. Can another developer understand it?

### 🧪 LAB 23 — Patch Engineering

Take a small Java project.

Fix a defect.

Create:

- Minimal patch.
- Regression test.
- Explanation.
- Before-and-after diff.

**Deliverable:** `labs/23-patch-engineering/`

---

# 🧩 CHAPTER 24 — REGRESSION TESTING AND TEST ENGINEERING

## 24.1 What Is Regression Testing?

Regression testing checks that existing behaviour remains correct after changes.

## 24.2 Why Is It Necessary?

Suppose you fix a write-path bug.

But your change accidentally breaks reads.

Without regression tests, you may never notice.

## 24.3 Test Pyramid

```text
             /\
            /  \
           / E2E\
          /------\
         / INTEG. \
        /----------\
       /   UNIT     \
      /--------------\
```

This is a conceptual test-pyramid model.

Different test levels provide different coverage and costs.

## 24.4 Unit Tests

Test small units of logic.

## 24.5 Integration Tests

Test interactions between components.

## 24.6 End-to-End Tests

Test larger workflows through system boundaries.

## 24.7 Regression Test Design

A good regression test should:

1. Reproduce the original defect.
2. Fail before the fix where practical.
3. Pass after the fix.
4. Assert the correct behaviour.
5. Avoid unrelated dependencies.

## 24.8 Deterministic Tests

A deterministic test produces consistent results under the same conditions.

Flaky tests may pass or fail unpredictably.

Investigate:

- Timing assumptions.
- Shared state.
- Randomness.
- Resource availability.
- Concurrency.
- External dependencies.

## 24.9 Test Coverage

Coverage measures which code was exercised during tests.

High coverage does not automatically prove correctness.

A test may execute code without verifying meaningful outcomes.

## 24.10 Cassandra Test Research

Investigate:

- Unit test structure.
- Integration tests.
- Distributed test environments.
- Regression tests.
- Test utilities.
- Test fixtures.

### 🧪 LAB 24 — Regression Test Engineering

Create a Java bug and a corresponding regression test.

Demonstrate:

- Test failing before the fix.
- Test passing after the fix.
- Existing tests still passing.

**Deliverable:** `labs/24-regression-testing/`

---

# 🧩 CHAPTER 25 — OPEN-SOURCE CONTRIBUTION ENGINEERING

## 25.1 What Is Open-Source Contribution?

Open-source contribution means helping improve a publicly developed project under its contribution and licensing rules.

Contributions may include:

- Bug fixes.
- Features.
- Tests.
- Documentation.
- Build improvements.
- Performance improvements.
- Issue investigation.

## 25.2 Why Contribute to Cassandra?

It provides exposure to:

- Distributed systems.
- Java engineering.
- Large codebases.
- Production debugging.
- Review processes.
- Collaborative development.

## 25.3 Contribution Lifecycle

```text
       FIND PROJECT
            |
            ▼
       UNDERSTAND RULES
            |
            ▼
       FIND ISSUE
            |
            ▼
       DISCUSS APPROACH
            |
            ▼
       DEVELOP CHANGE
            |
            ▼
       WRITE TESTS
            |
            ▼
       OPEN PULL REQUEST
            |
            ▼
       REVIEW DISCUSSION
            |
            ▼
       REVISION
            |
            ▼
       MAINTAINER DECISION
```

## 25.4 Before Contributing

Read:

- Contribution guide.
- Coding conventions.
- Build instructions.
- Test instructions.
- Developer documentation.
- Relevant issue discussion.

## 25.5 Good First Contributions

Potential starting areas:

- Documentation corrections.
- Reproducible small bugs.
- Missing regression tests.
- Small code-quality improvements.

Always verify that the issue is still relevant and available.

## 25.6 Understanding Maintainer Feedback

A maintainer may request:

- Different implementation.
- Additional tests.
- Better documentation.
- Performance evidence.
- More explanation.
- A smaller patch.

This is part of engineering collaboration.

## 25.7 Contribution Ethics

- Never claim work you did not perform.
- Never submit copied work as your own.
- Respect project licences.
- Respect review decisions.
- Provide reproducible evidence.
- Communicate professionally.

### 🧪 LAB 25 — Open-Source Contribution Preparation

Select a Cassandra issue.

Prepare:

- Issue summary.
- Source investigation.
- Proposed solution.
- Test plan.
- Risk analysis.
- Implementation plan.

Do not submit a speculative patch without understanding the problem.

**Deliverable:** `labs/25-open-source-contribution/`

---

# 🧩 CHAPTER 26 — CONTINUOUS INTEGRATION AND BUILD FAILURE INVESTIGATION

## 26.1 What Is Continuous Integration?

Continuous Integration (CI) automates checks when developers change code.

A CI pipeline may:

- Compile code.
- Run tests.
- Check formatting.
- Validate dependencies.
- Build artifacts.

## 26.2 Why CI Matters

Imagine a developer submits a patch.

It works on their laptop.

But it fails on another supported environment.

CI helps detect these problems.

## 26.3 CI Pipeline

```text
         CODE CHANGE
              |
              ▼
         CHECKOUT SOURCE
              |
              ▼
           BUILD
              |
              ▼
          UNIT TESTS
              |
              ▼
       INTEGRATION TESTS
              |
              ▼
        QUALITY CHECKS
              |
              ▼
        BUILD RESULT
```

Actual Cassandra CI jobs and stages depend on the branch and project configuration.

## 26.4 Common Build Failures

- Compilation error.
- Missing dependency.
- Incorrect JDK.
- Test failure.
- Environment issue.
- Formatting failure.
- Resource exhaustion.
- Test timeout.

## 26.5 Build Failure Investigation

```text
          CI FAILURE
               |
               ▼
         READ FIRST ERROR
               |
               ▼
        IDENTIFY FAILED JOB
               |
               ▼
        CHECK ENVIRONMENT
               |
               ▼
        REPRODUCE LOCALLY
               |
               ▼
        INSPECT SOURCE
               |
               ▼
          APPLY FIX
               |
               ▼
        RERUN VALIDATION
```

## 26.6 Flaky CI Tests

A flaky test does not behave consistently under similar conditions.

Do not simply rerun it until it passes.

Investigate why it is unstable.

## 26.7 Build Reproducibility

A reproducible build should produce consistent outputs under documented conditions.

Investigate:

- JDK.
- Dependencies.
- Build scripts.
- Environment variables.
- Build configuration.
- Platform assumptions.

### 🧪 LAB 26 — CI Failure Investigation

Create a small Java project with an automated build.

Introduce:

- Compilation failure.
- Test failure.
- Dependency failure.

Investigate and resolve each.

**Deliverable:** `labs/26-ci-investigation/`

---

# 🧩 CHAPTER 27 — PERFORMANCE OPTIMISATION ENGINEERING

## 27.1 What Is Optimisation?

Optimisation means improving a system's behaviour according to a measurable objective.

Possible objectives:

- Lower latency.
- Higher throughput.
- Lower CPU usage.
- Lower memory consumption.
- Lower disk I/O.
- Better scalability.

## 27.2 Optimisation Is Not Guessing

A common mistake:

"Let's add caching. Caching always improves performance."

Nope. 😭

Caching can:

- Increase memory usage.
- Add invalidation complexity.
- Increase maintenance cost.
- Introduce stale-data risks.

Optimisation must be justified by workload and evidence.

## 27.3 Big-O Complexity

Big-O notation describes how an algorithm's resource requirements grow with input size.

Examples:

| Complexity | Example |
|---|---|
| O(1) | Average constant-time hash lookup under suitable assumptions |
| O(log n) | Binary search |
| O(n) | Linear scan |
| O(n log n) | Efficient comparison sorting |
| O(n²) | Nested pairwise loops |

## 27.4 Allocation Optimisation

Creating unnecessary objects can increase allocation pressure.

Investigate whether repeated allocations are actually expensive before changing code.

## 27.5 Lock Optimisation

Reducing lock contention may improve concurrency.

But removing synchronisation without understanding shared-state safety can introduce correctness bugs.

## 27.6 I/O Optimisation

Potential improvements may include:

- Reducing unnecessary reads.
- Improving access patterns.
- Avoiding redundant writes.
- Better batching where semantically appropriate.

## 27.7 Algorithmic Optimisation

A better algorithm can outperform small low-level changes.

Example:

Replacing an O(n²) operation with an O(n log n) approach may be significant for large input sizes.

## 27.8 Optimisation Evaluation

```text
         IDENTIFY BOTTLENECK
                 |
                 ▼
          MEASURE BASELINE
                 |
                 ▼
          DESIGN CHANGE
                 |
                 ▼
          IMPLEMENT CHANGE
                 |
                 ▼
          RUN SAME TEST
                 |
                 ▼
          COMPARE RESULTS
                 |
           ┌─────┴─────┐
           |           |
           ▼           ▼
        IMPROVED     REGRESSED
           |           |
           ▼           ▼
       VALIDATE     INVESTIGATE
```

## 27.9 Trade-Off Analysis

Every optimisation should consider:

- Performance.
- Correctness.
- Complexity.
- Memory.
- Maintainability.
- Compatibility.
- Operational impact.

### 🧪 LAB 27 — Optimisation Research

Select one inefficient Java implementation.

Measure its baseline.

Apply an optimisation.

Measure again.

Explain the trade-offs.

**Deliverable:** `labs/27-performance-optimisation/`

---

# 🧩 CHAPTER 28 — CODE REVIEW AND TECHNICAL COMMUNICATION

## 28.1 What Is Code Review?

Code review is the process of examining proposed code changes before integration.

It helps identify:

- Bugs.
- Missing tests.
- Poor design.
- Performance concerns.
- Compatibility issues.
- Readability problems.

## 28.2 What Makes a Good Review?

A good review is:

- Specific.
- Evidence-based.
- Respectful.
- Actionable.
- Focused on correctness and maintainability.

## 28.3 Review Categories

### Correctness

Does the code do what it is supposed to do?

### Performance

Does it introduce unnecessary resource consumption?

### Concurrency

Is shared state handled safely?

### Maintainability

Can future developers understand it?

### Testing

Are important cases covered?

## 28.4 Example Review Comment

Weak:

"Bad implementation."

Better:

"This method performs the same lookup repeatedly inside the loop. Could we evaluate whether computing the result once before the loop preserves the required semantics and reduces repeated work?"

## 28.5 Technical Writing

An engineering report should contain:

1. Problem.
2. Context.
3. Evidence.
4. Investigation.
5. Root cause.
6. Proposed solution.
7. Validation.
8. Limitations.

## 28.6 Incident Report vs Research Report

| Incident Report | Research Report |
|---|---|
| Explains an operational event | Explores a technical question |
| Focuses on impact and response | Focuses on evidence and findings |
| Includes timeline | Includes methodology |
| Includes mitigation | Includes experiments |
| Includes prevention | Includes limitations |

## 28.7 Presenting Technical Findings

When explaining a problem:

- Start with the observed behaviour.
- Explain the evidence.
- Describe the relevant implementation.
- Show the root cause.
- Present the proposed fix.
- Explain validation.

### 🧪 LAB 28 — Engineering Communication

Write a technical review of a small Java patch.

Include:

- Correctness review.
- Performance review.
- Test review.
- Maintainability review.
- Final recommendation.

**Deliverable:** `labs/28-code-review/`

---

# 🧩 CHAPTER 29 — ADVANCED ENGINEERING RESEARCH CHALLENGE

This chapter combines debugging, profiling, benchmarking and source investigation.

## 29.1 Challenge Scenario

Imagine:

A Cassandra cluster experiences rising P99 read latency during heavy traffic.

You have the following observations:

```text
       READ THROUGHPUT      : HIGH
       P99 LATENCY          : RISING
       CPU UTILISATION      : HIGH
       PENDING TASKS        : INCREASING
       COMPACTION ACTIVITY  : ACTIVE
       NETWORK ERRORS       : NOT YET CONFIRMED
```

What is the root cause?

You don't know yet.

And that is the point of this exercise.

## 29.2 Possible Hypotheses

H1: CPU is saturated.

H2: Storage reads are slow.

H3: Compaction is contributing to resource pressure.

H4: Thread contention is increasing latency.

H5: The workload contains hot partitions.

H6: Network communication is delayed.

These are competing hypotheses.

## 29.3 Evidence Collection Plan

| Hypothesis | Evidence to collect |
|---|---|
| CPU saturation | CPU metrics, CPU profile |
| Storage pressure | I/O latency, throughput, queue depth |
| Compaction pressure | Compaction metrics, disk activity |
| Thread contention | Thread dumps, JFR |
| Hot partitions | Workload distribution, partition-level observations |
| Network delay | TCP metrics, retransmissions, network latency |

## 29.4 Experiment Design

For every experiment:

1. Define the hypothesis.
2. Identify required measurements.
3. Control relevant variables.
4. Record the baseline.
5. Run the experiment.
6. Compare results.
7. Document uncertainty.

## 29.5 Final Research Questions

- Which component limits performance?
- What evidence supports your conclusion?
- Which alternative explanations were rejected?
- Can the problem be reproduced?
- Does a code-level change help?
- Does the change introduce other costs?
- How will you verify the fix?

### 🧪 LAB 29 — Advanced Cassandra Performance Investigation

Investigate a real or simulated performance problem.

Produce a detailed report containing:

- Problem statement.
- Hypotheses.
- Evidence.
- Profiling results.
- Benchmark methodology.
- Source investigation.
- Root cause.
- Proposed optimisation.
- Validation.
- Limitations.

**Deliverable:** `labs/29-advanced-performance-research/`

---

# 🏆 CHAPTER 30 — MODULE 02 CAPSTONE

# PROJECT: CASSANDRA ADVANCED DEBUGGING AND PERFORMANCE RESEARCH LAB

Now comes the main mission. 😎

You are going to create a structured engineering laboratory for investigating Cassandra performance and runtime problems.

## 30.1 Project Mission

Build a repeatable investigation environment and technical documentation system that can:

- Collect diagnostic evidence.
- Analyse runtime behaviour.
- Investigate thread problems.
- Investigate memory behaviour.
- Profile CPU activity.
- Measure workload performance.
- Compare benchmark results.
- Investigate source-level issues.
- Document proposed fixes.

This is not a requirement to build a replacement for Cassandra's monitoring infrastructure.

The objective is to demonstrate systematic engineering investigation.

## 30.2 Project Architecture

```text
             CASSANDRA TEST CLUSTER
                       |
          ┌────────────┼────────────┐
          |            |            |
          ▼            ▼            ▼
       METRICS        LOGS       RUNTIME
          |            |            |
          ▼            ▼            ▼
       MONITORING    ANALYSIS    PROFILING
          |            |            |
          └────────────┼────────────┘
                       |
                       ▼
               DIAGNOSTIC REPORT
                       |
                       ▼
               ROOT-CAUSE ANALYSIS
                       |
                       ▼
                 FIX PROPOSAL
                       |
                       ▼
                VALIDATION LAB
```

## 30.3 Suggested Repository Structure

```text
cassandra-advanced-debugging-lab/
│
├── README.md
│
├── environment/
│   ├── cassandra-version.md
│   ├── java-version.md
│   ├── hardware.md
│   └── configuration.md
│
├── diagnostics/
│   ├── logs/
│   ├── metrics/
│   ├── thread-dumps/
│   ├── heap-dumps/
│   └── jfr/
│
├── profiling/
│   ├── cpu/
│   ├── memory/
│   ├── allocation/
│   └── flame-graphs/
│
├── benchmarking/
│   ├── workloads/
│   ├── baseline/
│   ├── experiments/
│   └── results/
│
├── investigations/
│   ├── incident-01/
│   ├── incident-02/
│   └── incident-03/
│
├── source-analysis/
│   ├── components.md
│   ├── execution-paths.md
│   └── source-references.md
│
├── fixes/
│   ├── proposed-patches/
│   ├── regression-tests/
│   └── validation.md
│
├── reports/
│   ├── incident-report.md
│   ├── performance-report.md
│   └── final-engineering-report.md
│
└── diagrams/
    ├── diagnostic-flow.svg
    ├── performance-analysis.svg
    └── architecture.svg
```

## 30.4 Required Experiments

### Experiment A — CPU Investigation

- Generate a controlled workload.
- Capture a CPU profile.
- Identify hot paths.
- Explain the result.

### Experiment B — Memory Investigation

- Generate object allocations.
- Capture memory diagnostics.
- Investigate object retention.
- Explain heap behaviour.

### Experiment C — Thread Investigation

- Generate concurrent tasks.
- Capture thread dumps.
- Identify blocking and waiting.
- Explain the observed behaviour.

### Experiment D — Network Investigation

- Measure communication latency.
- Investigate connection behaviour.
- Identify possible network issues.

### Experiment E — Storage Investigation

- Generate storage activity.
- Collect I/O measurements.
- Correlate them with application behaviour.

### Experiment F — Benchmark Investigation

- Define workloads.
- Establish a baseline.
- Run repeated experiments.
- Compare throughput and latency.

### Experiment G — Regression Investigation

- Compare two versions.
- Identify behavioural differences.
- Explain the measured impact.

## 30.5 Final Deliverables

- [ ] Environment documentation.
- [ ] Cassandra version identification.
- [ ] JVM configuration report.
- [ ] Diagnostic collection guide.
- [ ] Thread dump analysis.
- [ ] Memory analysis.
- [ ] CPU profile.
- [ ] Network analysis.
- [ ] Storage analysis.
- [ ] Runtime metric report.
- [ ] Benchmark results.
- [ ] Regression investigation.
- [ ] Source-code investigation.
- [ ] Proposed fix.
- [ ] Regression test.
- [ ] Final technical report.

## 30.6 Evaluation Rubric

| Area | Weight |
|---|---:|
| Debugging methodology | 15% |
| Diagnostic evidence | 15% |
| Runtime investigation | 15% |
| Profiling quality | 15% |
| Benchmark methodology | 15% |
| Source-code investigation | 10% |
| Fix and test quality | 10% |
| Documentation | 5% |
| **Total** | **100%** |

---

# 🧠 31 — ADVANCED INTERVIEW QUESTIONS

## Section A — Debugging

**Q1. What is debugging?**

The systematic process of identifying and resolving software defects.

**Q2. What is root-cause analysis?**

Investigating the underlying reason for a failure rather than only treating its symptoms.

**Q3. What is a minimal reproduction?**

A small example that demonstrates a problem while removing unrelated complexity.

**Q4. Why is changing multiple variables during debugging dangerous?**

Because it becomes difficult to determine which change caused the observed result.

**Q5. What is the difference between mitigation and permanent resolution?**

Mitigation reduces immediate impact; permanent resolution addresses the underlying cause.

## Section B — JVM and Threads

**Q6. What is a thread dump?**

A snapshot of JVM thread information and execution states.

**Q7. What is a heap dump?**

A snapshot of heap objects and related memory information.

**Q8. What is a memory leak?**

Unwanted retention of objects that the application no longer needs.

**Q9. What is deadlock?**

A circular waiting condition that prevents involved threads from progressing.

**Q10. What is thread contention?**

Competition between threads for shared resources.

**Q11. Does RUNNABLE guarantee that a thread is currently executing on a CPU?**

No. It can also be eligible to run but waiting for processor time.

**Q12. What is garbage collection?**

Automatic reclamation of memory occupied by unreachable objects.

**Q13. What is a GC pause?**

A period in which application threads are paused during certain garbage collection phases.

## Section C — Profiling and Performance

**Q14. What is CPU profiling?**

Measuring execution activity to identify CPU-intensive paths.

**Q15. What is a flame graph?**

A visual representation of aggregated profiling stack samples.

**Q16. Is a flame graph a timeline?**

No. Its width represents aggregated sample frequency, not chronological duration.

**Q17. What is JFR?**

Java Flight Recorder is a JVM runtime recording and diagnostic facility.

**Q18. What is a performance bottleneck?**

A component or resource that limits overall performance.

**Q19. What is throughput?**

The number of operations or amount of data processed per unit time.

**Q20. What is latency?**

The time taken by an operation to complete.

**Q21. Why is P99 important?**

It describes the upper tail of a latency distribution and helps expose slow experiences affecting a smaller portion of requests.

**Q22. Why should percentile values not be averaged casually?**

Percentiles are distribution statistics and generally cannot be combined through ordinary arithmetic averaging.

## Section D — Cassandra Diagnostics

**Q23. What is JMX?**

Java Management Extensions provides management and monitoring capabilities for Java applications.

**Q24. What is nodetool?**

A Cassandra command-line utility for administration and diagnostics.

**Q25. What can `nodetool tpstats` help investigate?**

Thread-pool activity and related task statistics.

**Q26. What can `nodetool compactionstats` help investigate?**

Ongoing compaction activity and related progress information.

**Q27. Does high CPU automatically prove a CPU bottleneck?**

No. CPU measurements must be correlated with workload and execution evidence.

**Q28. Does a timeout prove that a write never executed?**

No. The operation may have executed even if its response did not reach the client in time.

## Section E — Benchmarking and Open Source

**Q29. What is benchmarking?**

Measuring performance under a defined workload and environment.

**Q30. Why is warmup important?**

It helps reduce the influence of initial runtime conditions such as JIT compilation and cold caches.

**Q31. What is a performance regression?**

A change that makes performance worse relative to a comparable baseline.

**Q32. What is a regression test?**

A test that helps ensure a previously corrected defect does not return.

**Q33. What is CI?**

Continuous Integration automates build and validation workflows.

**Q34. Why should patches be small and focused?**

They are easier to understand, test, review and maintain.

**Q35. What is code review?**

The evaluation of proposed code changes for correctness, quality and maintainability.

**Q36. Why is a reproducible benchmark important?**

It makes performance comparisons more reliable and independently verifiable.

**Q37. What is an open-source contribution?**

A change or improvement proposed to an open-source project under its contribution rules.

**Q38. Why is technical evidence important in a pull request?**

It helps maintainers evaluate the correctness and impact of a change.

---

# 💻 32 — PROGRAMMING AND ENGINEERING CHALLENGES

## Challenge 01 — Log Analysis Engine

Create a Python program that analyses large log files.

Requirements:

- Extract timestamps.
- Count log levels.
- Group exceptions.
- Identify repeated failures.
- Export a report.

## Challenge 02 — Thread Dump Parser

Build a parser that extracts:

- Thread names.
- Thread states.
- Stack traces.
- Lock information where available.

## Challenge 03 — Deadlock Detector

Build a simplified tool that identifies circular lock dependencies in a controlled representation.

## Challenge 04 — Heap Analysis Report Generator

Create a utility that reads exported memory-analysis data and generates a summary.

## Challenge 05 — GC Log Analyser

Parse GC logs and report:

- Collection count.
- Pause durations.
- Trends.
- Heap observations.

## Challenge 06 — CPU Profile Visualiser

Build a tool that converts simplified profiling data into a visual report.

## Challenge 07 — Network Latency Monitor

Create a utility that measures repeated network response times and calculates percentiles.

## Challenge 08 — Storage Performance Monitor

Collect storage performance data and summarise I/O behaviour.

## Challenge 09 — Cassandra Metrics Dashboard

Build a dashboard for selected Cassandra metrics.

## Challenge 10 — nodetool Output Analyser

Parse selected nodetool outputs and generate human-readable diagnostic summaries.

## Challenge 11 — Benchmark Runner

Create a controlled benchmark runner with:

- Configurable workload.
- Warmup.
- Repeated trials.
- Result storage.
- Summary statistics.

## Challenge 12 — Regression Comparator

Compare two benchmark result files.

Identify:

- Throughput differences.
- Latency changes.
- Memory differences.
- Variability.

## Challenge 13 — Source Diff Investigator

Create a utility that summarises modified Java files and changed methods using appropriate source-analysis tooling.

## Challenge 14 — CI Failure Classifier

Build a tool that groups build failures into categories.

## Challenge 15 — Performance Research Platform

Combine diagnostic reports, benchmarks and source references into a searchable engineering workspace.

---

# 📝 33 — MODULE 02 KNOWLEDGE ASSESSMENT

## MCQ 01

What is debugging?

A. Randomly changing configuration.

B. Systematically investigating software defects.

C. Increasing server memory.

D. Restarting every node.

**Answer: B**

## MCQ 02

What is a root cause?

A. The visible symptom.

B. The underlying reason for a failure.

C. A log filename.

D. A benchmark result.

**Answer: B**

## MCQ 03

What does a thread dump contain?

A. JVM thread information.

B. Only database records.

C. Git history.

D. Network routing tables.

**Answer: A**

## MCQ 04

Which Java state represents waiting to acquire a monitor lock?

A. NEW.

B. BLOCKED.

C. TERMINATED.

D. RUNNABLE.

**Answer: B**

## MCQ 05

What is a heap dump?

A. A source-code archive.

B. A snapshot of heap objects and related memory information.

C. A network capture.

D. A thread pool.

**Answer: B**

## MCQ 06

What is a memory leak?

A. A failed network connection.

B. Unwanted retention of objects.

C. A slow query.

D. A Git conflict.

**Answer: B**

## MCQ 07

What does CPU profiling investigate?

A. CPU execution activity.

B. Database schema.

C. User authentication.

D. Disk capacity only.

**Answer: A**

## MCQ 08

What does a flame graph represent?

A. Chronological event ordering.

B. Aggregated profiling stack samples.

C. Network topology.

D. Memory allocation addresses only.

**Answer: B**

## MCQ 09

What is JFR?

A. Java Flight Recorder.

B. Java File Reader.

C. JVM Failure Resolver.

D. Java Function Router.

**Answer: A**

## MCQ 10

What is packet loss?

A. Packets failing to reach their destination.

B. Lost source files.

C. Deleted database tables.

D. Failed Java compilation.

**Answer: A**

## MCQ 11

What does IOPS measure?

A. Input/output operations per second.

B. Java objects per second.

C. Threads per process.

D. Requests per database table.

**Answer: A**

## MCQ 12

What does JMX stand for?

A. Java Management Extensions.

B. Java Memory Execution.

C. Joint Messaging Exchange.

D. JVM Metrics XML.

**Answer: A**

## MCQ 13

Which command can inspect Cassandra thread-pool statistics?

A. `nodetool tpstats`

B. `git status`

C. `javac`

D. `ping`

**Answer: A**

## MCQ 14

What is P99?

A. The maximum latency.

B. A latency percentile.

C. The average of all requests.

D. A CPU measurement.

**Answer: B**

## MCQ 15

What is a benchmark?

A. A source-code comment.

B. A controlled performance measurement.

C. A database backup.

D. A network port.

**Answer: B**

## MCQ 16

Why is warmup important?

A. It removes the need for testing.

B. It helps establish representative runtime conditions.

C. It always increases throughput.

D. It deletes old data.

**Answer: B**

## MCQ 17

What is a performance regression?

A. An improvement in every metric.

B. A deterioration in performance after a change.

C. A successful compilation.

D. A documentation update.

**Answer: B**

## MCQ 18

What is a regression test?

A. A test protecting against previously fixed defects returning.

B. A test that always fails.

C. A benchmark only.

D. A network command.

**Answer: A**

## MCQ 19

What is CI?

A. Continuous Integration.

B. Cassandra Index.

C. CPU Inspection.

D. Cluster Installation.

**Answer: A**

## MCQ 20

What is the main purpose of code review?

A. To increase the number of commits.

B. To evaluate proposed changes.

C. To remove documentation.

D. To avoid testing.

**Answer: B**

---

# 📚 34 — OFFICIAL DOCUMENTATION AND ENGINEERING RESOURCES

Always verify commands and implementation details against your selected Cassandra and JDK versions.

## Apache Cassandra

- Source repository: https://github.com/apache/cassandra
- Official documentation: https://cassandra.apache.org/doc/latest/
- Development information: https://cassandra.apache.org/_/development.html
- Issue tracker: https://issues.apache.org/jira/projects/CASSANDRA

## Java and JVM

- Java documentation: https://docs.oracle.com/en/java/
- OpenJDK: https://openjdk.org/
- Java Flight Recorder documentation: https://docs.oracle.com/en/java/javase/21/jfapi/
- JVM specifications: https://docs.oracle.com/javase/specs/

## Profiling and Diagnostics

- async-profiler: https://github.com/async-profiler/async-profiler
- Eclipse Memory Analyzer: https://eclipse.dev/mat/
- VisualVM: https://visualvm.github.io/
- Java Mission Control: https://www.oracle.com/java/technologies/jdk-mission-control.html

## Benchmarking

- Cassandra Stress: https://cassandra.apache.org/doc/latest/
- NoSQLBench: https://github.com/nosqlbench/nosqlbench

## Monitoring

- Prometheus: https://prometheus.io/
- Grafana: https://grafana.com/
- OpenTelemetry: https://opentelemetry.io/

## Git and Collaboration

- Git documentation: https://git-scm.com/doc
- GitHub documentation: https://docs.github.com/
- Apache contributor information: https://www.apache.org/foundation/how-it-works.html

---

# 🗂️ 35 — COMPLETE MODULE 02 LAB TRACKER

| Lab | Topic | Deliverable |
|---|---|---|
| 01 | Debugging fundamentals | Debugging report |
| 02 | Production incident | Incident report |
| 03 | Log analysis | Log analyser |
| 04 | IDE debugging | Debugging laboratory |
| 05 | Advanced Java debugging | Execution investigation |
| 06 | Thread dumps | Thread dump report |
| 07 | Deadlock | Deadlock investigation |
| 08 | Heap analysis | Memory leak report |
| 09 | Garbage collection | GC report |
| 10 | CPU profiling | CPU profile |
| 11 | JFR | Runtime profile |
| 12 | Network debugging | Network report |
| 13 | Storage investigation | I/O report |
| 14 | Cassandra metrics | Metrics report |
| 15 | nodetool | Diagnostic report |
| 16 | Bottleneck analysis | Bottleneck report |
| 17 | Benchmarking | Benchmark report |
| 18 | Cassandra workload testing | Workload report |
| 19 | Regression investigation | Regression report |
| 20 | Real Cassandra issue | Issue investigation |
| 21 | Distributed debugging | Failure report |
| 22 | Source bug investigation | Source report |
| 23 | Patch engineering | Patch and test |
| 24 | Regression testing | Regression suite |
| 25 | Open-source contribution | Contribution plan |
| 26 | CI investigation | CI report |
| 27 | Performance optimisation | Optimisation report |
| 28 | Code review | Review report |
| 29 | Advanced research | Research report |
| 30 | Capstone | Debugging Research Lab |

---

# 🎯 36 — MODULE 02 COMPLETION CHECKLIST

## Debugging Fundamentals

- [ ] Understand debugging.
- [ ] Understand root-cause analysis.
- [ ] Understand hypotheses.
- [ ] Understand incident response.
- [ ] Analyse diagnostic logs.
- [ ] Use IDE breakpoints.
- [ ] Debug Java exceptions.
- [ ] Investigate asynchronous execution.

## JVM and Runtime

- [ ] Capture thread dumps.
- [ ] Analyse thread states.
- [ ] Investigate deadlocks.
- [ ] Understand contention.
- [ ] Capture heap dumps.
- [ ] Investigate memory leaks.
- [ ] Analyse garbage collection.
- [ ] Perform CPU profiling.
- [ ] Use Java Flight Recorder.

## Infrastructure Diagnostics

- [ ] Investigate networking.
- [ ] Investigate disk I/O.
- [ ] Understand Cassandra runtime metrics.
- [ ] Understand JMX.
- [ ] Use nodetool diagnostics.
- [ ] Correlate operating-system and Cassandra metrics.

## Performance Engineering

- [ ] Understand bottlenecks.
- [ ] Understand throughput and latency.
- [ ] Understand percentiles.
- [ ] Design controlled benchmarks.
- [ ] Run Cassandra workloads.
- [ ] Investigate performance regressions.
- [ ] Evaluate optimisation trade-offs.

## Open Source

- [ ] Investigate a real Cassandra issue.
- [ ] Trace a source-level defect.
- [ ] Develop a patch.
- [ ] Write regression tests.
- [ ] Understand CI.
- [ ] Understand contribution workflows.
- [ ] Review code.
- [ ] Write a technical report.

## Capstone

- [ ] Create diagnostic environment.
- [ ] Collect runtime evidence.
- [ ] Complete profiling experiments.
- [ ] Complete benchmark experiments.
- [ ] Investigate a real or simulated problem.
- [ ] Identify a root cause.
- [ ] Propose a fix.
- [ ] Validate the fix.
- [ ] Complete documentation.

---

# 🧠 37 — HOW TO APPROACH ADVANCED DEBUGGING

The biggest mistake in debugging is trying to solve everything simultaneously.

Use the following engineering cycle:

```text
         OBSERVE
            |
            ▼
         MEASURE
            |
            ▼
        INVESTIGATE
            |
            ▼
          EXPLAIN
            |
            ▼
          CHANGE
            |
            ▼
         VALIDATE
            |
            ▼
         DOCUMENT
```

## The Evidence Rule

Every major conclusion should be supported by evidence.

Example:

Weak conclusion:

"Cassandra is slow because of garbage collection."

Strong investigation:

"During the measured interval, the observed request latency increase coincided with longer GC pauses. JFR and GC logs show the affected JVM behaviour. Additional tests are required to determine whether GC is the primary cause or one contributing factor."

See the difference?

The second explanation separates observation from causation.

## The Benchmark Rule

Never compare two performance numbers without understanding how they were generated.

A benchmark without methodology is just a number wearing a lab coat. 😭

## The Source Rule

Never change a complex Cassandra implementation because a method name looks suspicious.

Trace the execution.

Read its tests.

Understand its callers.

Then make the smallest justified change.

---

# ❤️ 38 — A MESSAGE FROM YOUR FUNNY SENIOR

Engineer sahab... 😭

Ab tum Level 06 ke Module 02 mein ho.

Yahan ek important character development hone wala hai.

Pehle tum code dekhkar sochte the:

"Yeh method kya karta hai?"

Ab tum production alert dekhkar sochoge:

"Which component is responsible, what evidence can establish it, and how can I reproduce the behaviour?"

This is a very different mindset.

Remember these five rules:

### 🥇 Rule 01 — Never Guess Without Evidence

A high CPU reading is an observation, not a complete diagnosis.

### 🥈 Rule 02 — Reproduce Before Fixing

If you cannot reproduce a problem, understand what evidence supports the reported behaviour and document the uncertainty.

### 🥉 Rule 03 — Measure Before Optimising

Without a baseline, you cannot reliably establish improvement.

### 🏅 Rule 04 — Tests Are Part of the Fix

A patch without appropriate tests may leave the original problem vulnerable to returning.

### 🎖️ Rule 05 — Learn to Explain Your Findings

If you cannot explain why your change works, your investigation is not finished.

And one more thing...

Production mein `System.out.println()` daal kar distributed database debug karne mat baith jaana. 😂

Use the appropriate diagnostic tools, understand their overhead and protect the system while investigating.

---

# 🏆 MODULE 02 — COMPLETE

## Apache Cassandra — Level 06: Innovate

**Module:** 02 of 03

**Name:** Advanced Debugging, Performance Research and Open-Source Engineering

**Chapters:** 30

**Practical Labs:** 30

**Capstone:** Cassandra Advanced Debugging and Performance Research Lab

## Primary Engineering Outcome

The ability to systematically investigate complex Cassandra failures, analyse JVM and distributed-system behaviour, identify performance bottlenecks, design reproducible benchmarks, develop validated fixes and participate in open-source engineering workflows.

---

# 🚀 WHAT COMES NEXT?

Only one module remains.

```text
             LEVEL 06 — INNOVATE
                       |
          ┌────────────┼────────────┐
          |            |            |
          ▼            ▼            ▼
       MODULE 01    MODULE 02    MODULE 03
          |            |            |
          ▼            ▼            ▼
       UNDERSTAND   INVESTIGATE    INNOVATE
          |            |            |
          ▼            ▼            ▼
       SOURCE       DEBUGGING     RESEARCH
       ARCHITECTURE PERFORMANCE   THESIS
                       |
                       ▼
               OPEN-SOURCE WORK
                       |
                       ▼
              INDEPENDENT RESEARCH
```

**Module 01:** Cassandra Source Architecture and Independent Technical Research.

**Module 02:** Advanced Debugging, Performance Research and Open Source Engineering.

**Module 03:** Independent Research and Innovation Capstone.

Module 03 will consolidate the remaining advanced research, distributed-systems innovation and final independent engineering thesis into one comprehensive module.

**The objective is no longer just to understand Cassandra or fix a bug. It is to develop the ability to investigate an unsolved engineering problem and produce a defensible technical contribution.** 🔬🚀
