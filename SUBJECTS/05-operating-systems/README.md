# Operating Systems

> **The OS is the very patient manager between your app and the
> hardware. Mostly patient. ⚙️**

## 🌷 What is this subject, and why should I care?

An operating system manages CPU time, memory, devices, files and
isolation. It provides abstractions so applications can use hardware
safely and efficiently.

## 🧭 Prerequisites

C programming, basic data structures, binary arithmetic and computer
architecture fundamentals.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. OS structure and system calls

Understand kernel versus user mode, system calls, interrupts, traps,
monolithic and microkernel ideas. Learn how a library call can cross
into the kernel.

### 2. Processes and threads

Study process address spaces, process states, PCB, creation/termination,
context switches, threads and inter-process communication. Distinguish a
program from a running process.

### 3. CPU scheduling

Learn FCFS, SJF/SRTF, priority and Round Robin scheduling. Calculate
waiting, turnaround and response time; discuss fairness, throughput and
latency.

### 4. Concurrency and synchronisation

Understand race conditions, critical sections, atomicity, mutexes,
semaphores, condition variables and monitors. Practise producer-consumer
and readers-writers problems.

### 5. Deadlocks

Study mutual exclusion, hold-and-wait, no preemption and circular wait.
Compare prevention, avoidance, detection and recovery; understand the
assumptions behind Banker's algorithm.

### 6. Memory management

Learn address translation, paging, segmentation, page tables, TLBs,
virtual memory, page faults, replacement policies and thrashing.

### 7. File systems and storage

Study files, directories, metadata, allocation, free-space management,
permissions, journaling, caching and disk scheduling.

### 8. I/O and device management

Understand device drivers, interrupts, DMA, buffering, spooling and the
path between an application and a device.

### 9. Virtualisation and containers

Distinguish virtual machines from containers. Learn namespaces, cgroups
and how isolation and resource limits are implemented.

## 👀 Concept visualisation

``` text
Application (user mode)
        |
   system call
        v
Kernel (privileged mode)
  |       |        |
 CPU   Memory   Devices/files
  |       |        |
        Hardware
```

## 🏙️ Practical applications

-   A web server uses processes/threads and scheduling to serve
    requests.
-   Virtual memory isolates processes and supports large address spaces.
-   File systems provide durable naming and storage.
-   Containers isolate workloads while sharing a host kernel.

## 🧪 Practical labs

-   [ ] Write a small process-creation program on Linux and inspect
    process IDs.
-   [ ] Simulate FCFS, SJF and Round Robin scheduling.
-   [ ] Implement producer-consumer synchronisation using threads.
-   [ ] Simulate FIFO, LRU and Optimal page replacement.
-   [ ] Inspect `/proc` and process resource usage.

## 🧩 Problems and exercises

-   [ ] Calculate scheduling metrics for a given arrival/burst-time
    table.
-   [ ] Identify a race condition in shared-counter code.
-   [ ] Determine whether a resource-allocation state is safe.
-   [ ] Trace page faults for a reference string under FIFO and LRU.

## 🧠 Engineering case study

A multithreaded service occasionally returns an incorrect account
balance. Reproduce the race, explain the critical section, add correct
synchronisation and discuss whether locking harms throughput.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://pages.cs.wisc.edu/\~remzi/OSTEP/
-   https://docs.kernel.org/
-   https://man7.org/linux/man-pages/

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
