# Module 42 — Advanced Systems Algorithms, Operating-System Data Structures & Low-Level Performance Engineering 🐧

> **Understanding how algorithms power operating systems, manage hardware resources, organise memory and build efficient low-level software.** ⚙️

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Module | 42 |
| Difficulty | Advanced |
| Primary Language | C++20 |
| Secondary Language | C |
| Practical Environment | Linux |
| Additional Engineering Context | Android / AOSP |
| Prerequisites | DSA Modules 01–41, C/C++ fundamentals, Computer Organisation, Operating Systems fundamentals |
| Main Focus | OS Algorithms, Process Scheduling, Memory Management, Virtual Memory, Filesystems, Kernel Data Structures, Concurrency, I/O and Systems Performance |

---

# 0. Welcome to the Operating System Engineering Laboratory 🧪

Imagine switching on your laptop. 💻

Within seconds, hundreds of things begin happening. 🤯

- The operating system starts managing hardware. ⚙️
- Processes begin executing. 🏃
- Memory is allocated. 💾
- Filesystems become accessible. 📁
- Background services start running. 🔄
- Applications receive CPU time. ⏱️
- Devices communicate with the system. 🔌

But who coordinates everything? 🤔

The answer is the **Operating System (OS)**. 🐧

An operating system is system software that manages computer resources and provides services to applications. 🧠

However, an operating system is not simply a collection of buttons and windows. 😭

Underneath the graphical interface, it contains sophisticated algorithms and data structures. ⚙️

For example:

| OS Responsibility | Algorithm / Data Structure |
|---|---|
| CPU Scheduling | Scheduling Algorithms |
| Memory Allocation | Free Lists, Buddy Allocator |
| Virtual Memory | Page Tables, Replacement Policies |
| Process Management | Process Tables, Scheduling Structures |
| Filesystem | Trees, Hash Tables, B-Trees |
| Networking | Queues, Hash Tables, State Machines |
| Synchronisation | Mutexes, Semaphores, Atomic Operations |
| Device I/O | Buffers, Queues, Scheduling Policies |

## 0.1 The Big Picture 🌌

```text
                  COMPUTER SYSTEM
                         |
             +-----------+-----------+
             |                       |
             v                       v
          HARDWARE              SOFTWARE
             |                       |
      +------+------+          +-----+------+
      |      |      |          |            |
      v      v      v          v            v
     CPU    RAM   STORAGE   OPERATING     APPLICATIONS
                            SYSTEM
                               |
                 +-------------+-------------+
                 |             |             |
                 v             v             v
             SCHEDULING     MEMORY        FILESYSTEM
                            MANAGEMENT
                 |             |             |
                 +-------------+-------------+
                               |
                               v
                      SYSTEM ALGORITHMS
```

## 0.2 What Will You Learn? 🎯

By completing this module, you should understand:

1. How operating systems manage processes. 🖥️
2. How CPU scheduling algorithms work. ⏱️
3. How memory allocators manage free memory. 💾
4. How virtual memory and page tables work. 📚
5. How page replacement algorithms operate. 🔄
6. How filesystems organise data. 📁
7. How kernel data structures support system operations. 🧠
8. How synchronisation protects shared resources. 🔐
9. How I/O and device communication work. 🔌
10. How to build practical Linux systems projects. 🐧

---

# 1. Understanding the Operating System — The Manager of Your Computer 🧑‍💼

Imagine a college. 🏫

It contains:

- Students. 👨‍🎓
- Teachers. 👩‍🏫
- Classrooms. 🏢
- Laboratories. 🧪
- Libraries. 📚

Somebody must coordinate the available resources. 🤔

The operating system performs a similar role for a computer. 🖥️

## 1.1 What Does an Operating System Manage?

An OS manages several important resources. ⚙️

### CPU

The CPU executes instructions. 🧠

The OS decides which runnable task should receive CPU execution time. ⏱️

### Memory

Programs need memory to store instructions and data. 💾

The OS manages memory allocation, protection and virtual address spaces. 🛡️

### Storage

Files and directories must be organised and accessed. 📁

The OS provides filesystem services. 📚

### Devices

Keyboards, displays, network interfaces and storage devices need controlled communication. 🔌

### Processes

Running programs need execution contexts and resources. 🏃

## 1.2 Kernel vs Operating System

The kernel is the central component of an operating system. 🧠

It manages core system resources and provides fundamental interfaces to other software. ⚙️

A complete operating-system environment may also contain:

- System libraries. 📚
- Shells. 🐚
- System utilities. 🛠️
- Background services. 🔄
- Graphical environments. 🖥️

## 1.3 Kernel Mode and User Mode 🔐

Modern operating systems commonly separate execution into privilege levels. 🛡️

Think of a secure laboratory. 🧪

Students can use authorised equipment, but only laboratory administrators can modify certain critical systems. 🔒

Similarly, user applications generally execute with restricted privileges, while the kernel executes with elevated privileges. ⚙️

```text
              COMPUTER EXECUTION
                       |
             +---------+---------+
             |                   |
             v                   v
         USER MODE           KERNEL MODE
             |                   |
       Applications          OS Kernel
             |                   |
       Restricted Access    Privileged Operations
             |                   |
             +---------+---------+
                       |
                       v
                    HARDWARE
```

### User Mode

Applications usually execute here. 💻

They cannot directly perform arbitrary privileged hardware operations. 🚫

### Kernel Mode

The kernel executes here and can perform privileged operations under the processor's architecture and operating-system rules. 🔐

## 1.4 System Calls

How does an application request an operating-system service? 🤔

Through a system call or another OS-provided interface that eventually invokes kernel services. 📞

Example:

```cpp
#include <unistd.h>

int main() {
    const char message[] = "Hello from Linux\n";

    write(
        STDOUT_FILENO,
        message,
        sizeof(message) - 1
    );
}
```

The `write()` interface requests that the operating system write bytes to a file descriptor. 📤

## 1.5 Important System Calls

| System Call | Purpose |
|---|---|
| `read()` | Read data |
| `write()` | Write data |
| `open()` | Open a file |
| `close()` | Close a file descriptor |
| `fork()` | Create a process |
| `execve()` | Execute a program |
| `waitpid()` | Wait for a child process |
| `mmap()` | Map memory |
| `munmap()` | Remove a memory mapping |

System-call availability and exact behaviour depend on the operating system and its interfaces. 📌

---

# 2. Process Management — Understanding Running Programs 🏃

Let's begin with an important distinction. 🧠

A program and a process are not the same thing. ⚠️

## 2.1 What Is a Program?

A program is a set of instructions stored in a file. 📁

For example:

```cpp
#include <iostream>

int main() {
    std::cout << "Hello World\n";
}
```

This source code can be compiled into an executable program. ⚙️

## 2.2 What Is a Process?

A process is an instance of a program in execution. 🏃

When you launch an executable, the operating system creates a process with its own execution context and associated resources. 🧠

Visualisation:

```text
             PROGRAM FILE
             hello.exe
                 |
                 | Execute
                 v
              PROCESS
                 |
        +--------+--------+
        |        |        |
        v        v        v
      Memory   State     Resources
        |        |        |
        +--------+--------+
                 |
                 v
              RUNNING
```

## 2.3 Process Control Block (PCB)

The OS needs to remember information about each process. 📚

A common conceptual representation is the Process Control Block. 🧠

It contains information such as:

- Process identifier. 🆔
- Process state. 🔄
- CPU register context. ⚙️
- Scheduling information. ⏱️
- Memory-management information. 💾
- Accounting information. 📊
- Resource and I/O information. 🔌

```text
            PROCESS CONTROL BLOCK
                    |
       +------------+------------+
       |            |            |
       v            v            v
      PID          STATE       REGISTERS
       |            |            |
       +------------+------------+
                    |
             +------+------+
             |             |
             v             v
        SCHEDULING       MEMORY
        INFORMATION     INFORMATION
```

The exact PCB representation is OS-specific. 📌

## 2.4 Process States

A process does not remain in one state forever. 🔄

A simplified process-state model includes:

1. New. 🆕
2. Ready. 🟢
3. Running. 🏃
4. Waiting / Blocked. ⏳
5. Terminated. 🏁

```text
              NEW
               |
               v
             READY
               |
               v
            RUNNING
             /   \
            /     \
           v       v
        WAITING  TERMINATED
           |
           | Event completed
           v
          READY
```

A running process may also return to the ready state when preempted by the scheduler. 🔄

## 2.5 What Is Context Switching?

Imagine a teacher helping one student and then switching to another. 🏫

The teacher must remember where the first student stopped. 📚

The CPU faces a similar situation when switching between processes or threads. ⚙️

A context switch involves saving the execution context of one task and restoring another task's context. 🔄

Typical information includes:

- CPU registers. ⚙️
- Program counter. 📍
- Stack pointer. 📚
- Relevant scheduling state. ⏱️

Context switching allows multiple tasks to share CPU execution. 🧠

However, it introduces overhead. ⚠️

---

# 3. CPU Scheduling — Who Gets the Processor? ⏱️

Imagine ten students want to use one computer. 💻

Only one can use that particular CPU execution resource at a time. 🤔

Who should go first? 🧠

This is the central problem of CPU scheduling. ⚙️

## 3.1 What Is CPU Scheduling?

CPU scheduling selects a runnable task to execute on a CPU. 🎯

The scheduler aims to balance objectives such as:

- CPU utilisation. ⚡
- Throughput. 📊
- Waiting time. ⏳
- Turnaround time. 🕒
- Response time. 🚀
- Fairness. ⚖️

## 3.2 Important Scheduling Terminology

### Arrival Time

The time when a process enters the scheduling system. 📥

### Burst Time

The amount of CPU execution time required in a simplified scheduling problem. ⏱️

### Completion Time

The time when a process finishes. 🏁

### Turnaround Time

Total time between arrival and completion. 🔄

\[
TAT=CT-AT
\]

Where:

- CT = Completion Time. 🏁
- AT = Arrival Time. 📥

### Waiting Time

Time spent waiting in the ready queue in the simplified CPU scheduling model. ⏳

\[
WT=TAT-BT
\]

Where BT is CPU burst time. 📌

### Response Time

Time from arrival until the process first receives CPU execution. 🚀

\[
RT=FirstStartTime-AT
\]

## 3.3 First Come, First Served (FCFS)

The process that arrives first is served first. 🥇

Imagine a queue at a ticket counter. 🎟️

```text
P1 → P2 → P3 → P4
```

The first process gets the CPU, then the next. 🔄

### Example

| Process | Arrival | Burst |
|---|---:|---:|
| P1 | 0 | 5 |
| P2 | 1 | 3 |
| P3 | 2 | 2 |

Gantt chart:

```text
0        5       8      10
|   P1   |  P2   |  P3  |
```

Completion times:

- P1 = 5. 🏁
- P2 = 8. 🏁
- P3 = 10. 🏁

Turnaround times:

\[
TAT_{P1}=5-0=5
\]

\[
TAT_{P2}=8-1=7
\]

\[
TAT_{P3}=10-2=8
\]

Waiting times:

\[
WT_{P1}=5-5=0
\]

\[
WT_{P2}=7-3=4
\]

\[
WT_{P3}=8-2=6
\]

Average waiting time:

\[
AWT=\frac{0+4+6}{3}
\]

\[
\boxed{AWT=3.33}
\]

## 3.4 Shortest Job First (SJF)

SJF selects the available process with the smallest CPU burst. ⚡

Example:

```text
P1 = 8
P2 = 3
P3 = 5
```

If all arrive together:

```text
P2 → P3 → P1
```

This can minimise average waiting time when burst times are known and the scheduling assumptions hold. 🎯

However, long processes can suffer starvation. ⚠️

## 3.5 Shortest Remaining Time First (SRTF)

SRTF is the preemptive version of SJF. 🔄

If a new process arrives with a shorter remaining CPU burst, the running process may be interrupted. ⚡

## 3.6 Priority Scheduling

Each process receives a priority. 🏷️

The scheduler selects an eligible process based on priority. 🎯

Example:

```text
P1 → Priority 3
P2 → Priority 1
P3 → Priority 2
```

If smaller numbers mean higher priority:

```text
P2 → P3 → P1
```

A low-priority process may starve if higher-priority work keeps arriving. ⚠️

Aging can gradually increase the priority of waiting processes. 🔄

## 3.7 Round Robin Scheduling

Round Robin gives each runnable process a time quantum. ⏱️

Example:

```text
Quantum = 2
```

Processes:

```text
P1 = 5
P2 = 3
P3 = 2
```

Execution:

```text
0    2    4    6    8    9    10
| P1 | P2 | P3 | P1 | P2 | P1 |
```

Each process gets an opportunity to execute. ⚖️

A very small quantum increases context-switch overhead. ⚠️

A very large quantum makes Round Robin behave more like FCFS. 📌

## 3.8 Scheduling Comparison

| Algorithm | Main Idea | Important Limitation |
|---|---|---|
| FCFS | Arrival order | Convoy effect |
| SJF | Shortest CPU burst | Burst prediction and starvation |
| SRTF | Shortest remaining burst | Preemption overhead |
| Priority | Highest priority first | Starvation |
| Round Robin | Fixed time quantum | Quantum selection |
| Multilevel Queue | Separate scheduling classes | Queue policy complexity |
| Multilevel Feedback Queue | Tasks can move between queues | More complex policy |

## 3.9 C++20 CPU Scheduling Simulator

```cpp
#include <algorithm>
#include <iostream>
#include <queue>
#include <vector>

using namespace std;

struct Process {
    int id;
    int arrival;
    int burst;
    int remaining;
    int completion = 0;
};

void roundRobin(vector<Process> processes, int quantum) {
    if (quantum <= 0) {
        cout << "Quantum must be positive\n";
        return;
    }

    sort(
        processes.begin(),
        processes.end(),
        [](const Process& a, const Process& b) {
            return a.arrival < b.arrival;
        }
    );

    queue<int> ready;

    int n = static_cast<int>(processes.size());
    int next = 0;
    int time = 0;
    int completed = 0;

    while (completed < n) {
        while (next < n &&
               processes[next].arrival <= time) {
            ready.push(next);
            ++next;
        }

        if (ready.empty()) {
            time = processes[next].arrival;
            continue;
        }

        int index = ready.front();
        ready.pop();

        int run = min(
            quantum,
            processes[index].remaining
        );

        time += run;
        processes[index].remaining -= run;

        while (next < n &&
               processes[next].arrival <= time) {
            ready.push(next);
            ++next;
        }

        if (processes[index].remaining > 0) {
            ready.push(index);
        } else {
            processes[index].completion = time;
            ++completed;
        }
    }

    cout << "PID  TAT  WT\n";

    for (const auto& p : processes) {
        int tat = p.completion - p.arrival;
        int wt = tat - p.burst;

        cout << p.id << "    "
             << tat << "    "
             << wt << '\n';
    }
}

int main() {
    vector<Process> processes = {
        {1, 0, 5, 5},
        {2, 1, 3, 3},
        {3, 2, 2, 2}
    };

    roundRobin(processes, 2);
}
```

This is a simplified Round Robin simulator with a single CPU and no I/O blocking. 🧪

---

# 4. Threads — Smaller Units of Execution 🧵

A process can contain multiple threads. 🧠

Imagine a restaurant. 🍽️

The restaurant is the process. 🏢

The workers handling different tasks are threads. 👩‍🍳

Threads within a process generally share its address space and many resources. 🔗

However, each thread has its own execution context, including its stack and registers. 📚

## 4.1 Process vs Thread

| Property | Process | Thread |
|---|---|---|
| Address Space | Separate process address space | Shares process address space |
| Resources | Own process resources | Shares many process resources |
| Execution Context | Independent | Independent |
| Communication | Often requires IPC | Can use shared memory |
| Isolation | Generally stronger | Weaker within same process |

## 4.2 Why Use Threads?

- Parallel processing. ⚡
- Responsive applications. 📱
- Background work. 🔄
- Concurrent I/O. 🔌
- Better utilisation of multiple cores. 🧠

## 4.3 C++ Thread Example

```cpp
#include <iostream>
#include <thread>

using namespace std;

void task(int id) {
    cout << "Thread " << id << " running\n";
}

int main() {
    thread t1(task, 1);
    thread t2(task, 2);

    t1.join();
    t2.join();
}
```

The order of printed messages is not guaranteed. 🔄

The threads may execute concurrently, and actual simultaneous execution depends on the hardware and scheduler. ⚙️

---

# 5. Memory Management — Giving Programs Space to Work 💾

Every running program needs memory. 🧠

But memory is limited. ⚠️

The operating system must organise and manage it carefully. ⚙️

## 5.1 What Is Memory Management?

Memory management involves allocating, tracking, protecting and reclaiming memory resources. 💾

Think of RAM as a large hotel. 🏨

Each guest needs a room. 🚪

The memory manager must:

- Find available space. 🔍
- Assign space. 📦
- Track occupied regions. 📋
- Prevent illegal access. 🛡️
- Reclaim released space. ♻️

## 5.2 Logical and Physical Addresses

A program generally works with virtual addresses rather than directly using physical RAM addresses. 📍

### Virtual Address

An address in a process's virtual address space. 🧠

### Physical Address

An address in physical memory. 💾

The Memory Management Unit (MMU) participates in translating virtual addresses into physical addresses. ⚙️

```text
          CPU
           |
           v
     Virtual Address
           |
           v
          MMU
           |
           v
    Address Translation
           |
           v
     Physical Memory
```

## 5.3 Why Virtual Memory?

Virtual memory provides each process with an address space that is managed independently of physical RAM layout. 🧠

Benefits include:

- Process isolation. 🛡️
- Address-space abstraction. 📦
- Memory protection. 🔐
- Efficient memory mapping. 📚
- Support for demand paging. 🔄

---

# 6. Memory Allocation Algorithms 📦

The operating system and memory allocators must find suitable free memory regions. 🔍

Several classical allocation strategies are important for understanding memory management. 🧠

## 6.1 First Fit

Choose the first free block that is large enough. 🎯

Example:

```text
Free Blocks:

[100] [500] [200] [300]

Request = 180
```

First Fit chooses:

```text
[100] [500] [200] [300]
       ^
       |
    Selected
```

The 500-unit block is the first block large enough. 📌

## 6.2 Best Fit

Choose the smallest free block that can satisfy the request. 🎯

For request 180:

```text
[100] [500] [200] [300]
              ^
              |
           Selected
```

The 200-unit block is the smallest suitable block. 📊

## 6.3 Worst Fit

Choose the largest available free block. 📦

For request 180:

```text
[100] [500] [200] [300]
       ^
       |
    Selected
```

## 6.4 Comparison

| Algorithm | Selection Rule |
|---|---|
| First Fit | First suitable block |
| Best Fit | Smallest suitable block |
| Worst Fit | Largest available block |

These are classical contiguous-memory allocation strategies, not universal descriptions of modern kernel allocators. 📌

## 6.5 Internal Fragmentation

Internal fragmentation occurs when an allocated block contains unused space that cannot be independently allocated. 🧩

Example:

```text
Requested:  70 KB
Allocated:  100 KB
Unused:      30 KB
```

The unused 30 KB is internal fragmentation. ⚠️

## 6.6 External Fragmentation

External fragmentation occurs when free memory is divided into separate blocks, making it difficult to satisfy a large contiguous allocation. 🧩

Example:

```text
Free: 100 KB
Used:  50 KB
Free: 100 KB
Used:  50 KB
Free: 100 KB
```

Total free memory:

\[
100+100+100=300\text{ KB}
\]

But a 250 KB contiguous allocation cannot fit in any individual free block. ⚠️

---

# 7. Buddy Memory Allocation — Splitting Memory into Powers of Two 🧩

The Buddy Allocator is an important memory-management technique. 🧠

Imagine you have a 1024 KB block of memory. 📦

A request arrives for 200 KB. 🤔

Instead of searching through arbitrary fragments, a buddy allocator can split blocks into halves. ✂️

## 7.1 Splitting Process

```text
             1024 KB
             /     \
          512       512
          / \ 
        256  256
        / \
      128 128
```

A request for 200 KB needs a block of at least 200 KB. 📏

Therefore, a 256 KB block can be allocated. 🎯

## 7.2 Why Is It Called Buddy?

Blocks created by splitting a parent block are called buddies. 👯

They can be merged when both are free and satisfy the allocator's coalescing rules. 🔗

## 7.3 Advantages

- Efficient splitting. ✂️
- Efficient buddy identification. 🔍
- Convenient merging. 🔗
- Suitable for managing certain page-sized allocations. 📦

## 7.4 Disadvantages

A request may receive a larger block than required. ⚠️

This can produce internal fragmentation. 🧩

---

# 8. Slab Allocation — Reusing Objects Efficiently 🧱

Operating systems repeatedly create and destroy objects of particular types. 🔄

Examples include:

- Process-related structures. 🖥️
- Filesystem objects. 📁
- Network-related structures. 🌐

Allocating and freeing every object independently can introduce overhead. ⚠️

Slab-style allocators manage caches of reusable objects. 🧱

## 8.1 Basic Idea

Imagine a factory producing identical boxes. 📦

Instead of manufacturing a new box every time one is needed, the factory keeps reusable boxes ready. 🏭

A slab allocator follows a related idea for objects of a particular type. 🧠

```text
             OBJECT CACHE
                  |
         +--------+--------+
         |        |        |
         v        v        v
       Object   Object   Object
         1        2        3
```

## 8.2 Why Is It Useful?

- Faster repeated allocations. ⚡
- Reuse of object storage. 🔄
- Reduced allocation overhead. 📦
- Better organisation for fixed-size objects. 🧠

Linux has used slab-family allocation approaches, including SLAB, SLUB and SLOB historically, with SLUB being the primary allocator in many current Linux configurations. 📌

---

# 9. Virtual Memory — Giving Every Process Its Own Address Space 🧠

Imagine two students both have a notebook with page number 10. 📓

They are not necessarily referring to the same physical notebook. 🤔

Similarly, two processes can use the same virtual address without referring to the same physical memory location. 🧠

## 9.1 What Is Virtual Memory?

Virtual memory is an abstraction that provides processes with virtual address spaces and maps those addresses to physical memory or other backing resources. 💾

## 9.2 Pages and Frames

Virtual memory is commonly divided into pages. 📄

Physical memory is divided into frames of corresponding page size. 🧱

Example:

```text
VIRTUAL ADDRESS SPACE

Page 0
Page 1
Page 2
Page 3


PHYSICAL MEMORY

Frame 0
Frame 1
Frame 2
Frame 3
Frame 4
```

Pages can map to physical frames according to the operating system's memory-management policy. 🔗

## 9.3 Page Table

A page table stores information used to translate virtual page numbers into physical frame numbers or represent other mapping states. 📚

Conceptually:

| Virtual Page | Physical Frame |
|---|---|
| 0 | 3 |
| 1 | 1 |
| 2 | 4 |
| 3 | Not currently mapped |

Actual page-table entries contain additional information, such as permission and status bits. 🔐

## 9.4 Address Translation

A virtual address is commonly divided into:

```text
+------------------+------------------+
| Virtual Page No. | Page Offset      |
+------------------+------------------+
```

The page number is translated through page-table structures. 🔍

The offset identifies a position within the page. 📍

## 9.5 Translation Lookaside Buffer (TLB)

Page-table walks can be expensive. ⚠️

Processors use a Translation Lookaside Buffer to cache recent address translations. ⚡

```text
           Virtual Address
                  |
                  v
                TLB
                  |
            +-----+-----+
            |           |
            v           v
          HIT          MISS
            |           |
            v           v
       Translation   Page Table Walk
            |           |
            +-----+-----+
                  |
                  v
          Physical Address
```

A TLB hit means a suitable translation is available in the TLB. 🎯

A TLB miss means translation lookup must proceed through other mechanisms, commonly involving a page-table walk. 🔄

---

# 10. Page Faults and Demand Paging 🚧

Imagine a program accesses a virtual page that is not currently mapped to a resident physical frame. 🤔

The processor may raise a page-fault exception. ⚠️

The operating system examines the situation and determines what action is needed. 🧠

## 10.1 What Is a Page Fault?

A page fault is an exception triggered by a memory access that requires operating-system handling. 🚨

Not every page fault means disk access. 📌

Some faults can be resolved without reading data from storage. ⚡

## 10.2 Demand Paging

Demand paging loads or establishes a page mapping when the page is needed rather than necessarily loading every page immediately. 📥

## 10.3 Page Fault Handling

```text
       Memory Access
             |
             v
        Page Lookup
             |
       +-----+-----+
       |           |
       v           v
    Present      Not Present
       |           |
       v           v
    Continue    Page Fault
                   |
                   v
             OS Handles Fault
                   |
             +-----+------+
             |            |
             v            v
         Valid Access  Invalid Access
             |            |
             v            v
        Map / Load     Error or
        Page           Process Signal
             |
             v
          Resume
```

The exact handling depends on the reason for the fault and the operating system. 📌

---

# 11. Page Replacement Algorithms 🔄

What happens when physical memory is full and another page needs to become resident? 🤔

The OS may need to choose an existing page for eviction. 📦

This introduces page replacement algorithms. 🧠

## 11.1 FIFO Page Replacement

FIFO means First In, First Out. 🥇

The page that entered memory earliest is selected for replacement. ⏳

Example:

```text
Frames = 3

References:
1, 2, 3, 4
```

Initially:

```text
[1, 2, 3]
```

When page 4 arrives:

```text
[2, 3, 4]
```

Page 1 was removed because it entered first. 🔄

## 11.2 LRU Page Replacement

LRU means Least Recently Used. 🕰️

It replaces the page that has not been used for the longest time. 📦

The intuition is that recently used pages may be needed again soon. 🧠

## 11.3 Optimal Page Replacement

The theoretical Optimal algorithm replaces the page whose next use is farthest in the future, or that will never be used again. 🔮

This minimises page faults for a known reference sequence. 🏆

However, a real operating system cannot generally know future memory references in advance. ⚠️

It is primarily useful as a theoretical comparison. 📌

## 11.4 Comparison

| Algorithm | Replacement Rule |
|---|---|
| FIFO | Oldest loaded page |
| LRU | Least recently used page |
| Optimal | Farthest future use |

## 11.5 Belady's Anomaly

FIFO can exhibit Belady's Anomaly. 🤯

This means increasing the number of page frames can sometimes increase the number of page faults. ⚠️

This is a counterintuitive property of FIFO page replacement. 🧠

LRU and Optimal are stack algorithms and do not exhibit this anomaly. 📌

## 11.6 C++ LRU Cache Simulator

```cpp
#include <iostream>
#include <list>
#include <unordered_map>
#include <optional>

using namespace std;

class LRUCache {
private:
    size_t capacity;

    list<int> recent;

    unordered_map<
        int,
        list<int>::iterator
    > positions;

public:
    explicit LRUCache(size_t cap)
        : capacity(cap) {}

    optional<int> get(int key) {
        auto it = positions.find(key);

        if (it == positions.end()) {
            return nullopt;
        }

        recent.splice(
            recent.begin(),
            recent,
            it->second
        );

        return key;
    }

    void put(int key) {
        if (capacity == 0) {
            return;
        }

        auto it = positions.find(key);

        if (it != positions.end()) {
            recent.splice(
                recent.begin(),
                recent,
                it->second
            );

            return;
        }

        if (recent.size() == capacity) {
            int old = recent.back();

            recent.pop_back();

            positions.erase(old);
        }

        recent.push_front(key);

        positions[key] = recent.begin();
    }

    void display() const {
        for (int key : recent) {
            cout << key << " ";
        }

        cout << '\n';
    }
};

int main() {
    LRUCache cache(3);

    cache.put(10);
    cache.put(20);
    cache.put(30);

    cache.get(10);

    cache.put(40);

    cache.display();
}
```

Output:

```text
40 10 30
```

The cache uses:

- A doubly linked list for recency ordering. 🔗
- A hash table for expected O(1) lookup. 🔍

This is a cache-policy simulator, not a physical page-replacement implementation. 📌

---

# 12. Filesystem Fundamentals — How Your Computer Organises Files 📁

Imagine a library. 📚

Books are organised into sections, shelves and categories. 🏫

A filesystem organises files and directories in a similar way. 🧠

## 12.1 What Is a Filesystem?

A filesystem defines how data and metadata are organised and accessed on storage devices. 💾

It commonly manages:

- Files. 📄
- Directories. 📁
- Metadata. 📋
- Storage allocation. 📦
- Permissions. 🔐
- Names and paths. 🧭

## 12.2 Directory Tree

```text
                 /
                 |
       +---------+---------+
       |         |         |
      home      etc       usr
       |         |         |
      user     config     bin
       |
   +---+---+
   |       |
 Documents Downloads
   |
  notes.txt
```

This is a hierarchical organisation. 🌳

## 12.3 Files and Directories

A file stores data and associated metadata. 📄

A directory organises named entries and references to filesystem objects. 📁

The exact internal representation depends on the filesystem. 📌

## 12.4 Inodes in Unix-Like Filesystems

In Unix-like filesystem designs, an inode stores metadata about a filesystem object. 🧠

Typical information includes:

- File type. 📄
- Permissions. 🔐
- Ownership. 👤
- File size. 📏
- Timestamps. 🕰️
- References to file data. 📦

A filename is generally stored in a directory entry rather than as the file's identity inside the inode. 📌

## 12.5 Hard Links and Symbolic Links

A hard link is another directory entry referring to the same underlying inode in a filesystem that supports traditional Unix hard-link semantics. 🔗

A symbolic link is a separate filesystem object containing a path reference. 🧭

Comparison:

| Feature | Hard Link | Symbolic Link |
|---|---|---|
| Refers to | Same inode | Path |
| Can Cross Filesystems | Generally no | Yes |
| Can Refer to Directory | Restricted on many systems | Yes, where supported |
| Broken Target | Not applicable while inode exists | Possible |

---

# 13. Filesystem Data Structures 🌳

A filesystem needs efficient ways to locate files and manage storage. 🧠

Common structures include:

- Trees. 🌳
- Hash tables. 🔍
- B-Trees. 📚
- Extents. 📦
- Linked allocation metadata. 🔗
- Bitmaps. 🧩

## 13.1 Bitmap Allocation

A bitmap represents resource availability using bits. 🔢

Example:

```text
0 1 1 0 1 0 0 1
```

Depending on the convention:

- 0 may mean free. 🟢
- 1 may mean allocated. 🔴

A bitmap can track free and occupied blocks efficiently. 📊

## 13.2 Extents

An extent represents a contiguous range of storage blocks. 📦

Instead of recording every block separately, a filesystem can record a starting block and a length. 📏

Example:

```text
Start Block = 100
Length = 20

Allocated Blocks:
100 ... 119
```

Extents can reduce metadata overhead for contiguous file data. ⚡

## 13.3 B-Trees and B+ Trees

B-Tree-family structures are useful when large indexes must be stored efficiently. 🌳

They reduce the number of storage accesses needed to navigate large datasets. 📦

They are widely relevant to databases and storage systems. 🗄️

---

# 14. I/O Scheduling — Managing Storage Requests 🔌

Applications generate storage requests. 📦

A storage device must process them. 💾

When many requests are waiting, their order can affect performance. ⏱️

## 14.1 What Is I/O Scheduling?

I/O scheduling determines how pending input/output requests are ordered or dispatched. ⚙️

For traditional rotating disks, request order can affect mechanical seek time. 💽

For SSDs, the performance characteristics are different because there are no moving mechanical heads. ⚡

## 14.2 Classical Disk Scheduling Algorithms

### FCFS

Process requests in arrival order. 🥇

### SSTF

Shortest Seek Time First selects the request closest to the current disk-head position. 📍

### SCAN

The disk head moves in one direction, servicing requests, then reverses direction. 🔄

### C-SCAN

The head services requests in one direction and then returns to the beginning of the request range. 🔁

## 14.3 Visualisation

```text
Disk Cylinders:

0 ---- 20 ---- 40 ---- 60 ---- 80 ---- 100

Current Head = 40

Requests = 20, 60, 80

SCAN:

40 → 60 → 80 → 100
                  |
                  v
                 40
```

The exact path depends on the chosen scheduling direction and request set. 📌

## 14.4 Modern Linux Context

Modern Linux block I/O scheduling includes policies designed for different storage and workload characteristics. 🐧

Examples include BFQ, Kyber and mq-deadline in supported configurations. 📌

Traditional disk-scheduling algorithms are important educational models, but should not be assumed to describe every modern storage stack. ⚠️

---

# 15. Inter-Process Communication — How Processes Talk to Each Other 📡

Imagine two applications need to exchange information. 💬

They may execute in separate processes with separate virtual address spaces. 🧠

How do they communicate? 🤔

Through Inter-Process Communication (IPC). 🔗

## 15.1 What Is IPC?

IPC refers to mechanisms that allow processes to exchange data or coordinate activities. 📡

## 15.2 Common IPC Mechanisms

| Mechanism | Main Idea |
|---|---|
| Pipes | Byte-stream communication |
| Named Pipes | Pipe communication through a filesystem name |
| Message Queues | Exchange structured messages |
| Shared Memory | Multiple processes access shared memory |
| Sockets | Communication through local or network endpoints |
| Signals | Asynchronous event notification |

## 15.3 Pipe Example in Linux

A pipe connects a write end to a read end. 🔗

```text
Process A
   |
   | write()
   v
 PIPE BUFFER
   |
   | read()
   v
Process B
```

## 15.4 C Example — Creating a Pipe

```c
#include <stdio.h>
#include <unistd.h>
#include <string.h>

int main(void) {
    int fd[2];

    if (pipe(fd) == -1) {
        perror("pipe");
        return 1;
    }

    const char message[] = "Hello IPC";

    if (write(fd[1], message, sizeof(message)) == -1) {
        perror("write");
        return 1;
    }

    char buffer[100];

    ssize_t bytes = read(fd[0], buffer, sizeof(buffer));

    if (bytes == -1) {
        perror("read");
        return 1;
    }

    write(STDOUT_FILENO, buffer, (size_t)bytes);

    close(fd[0]);
    close(fd[1]);

    return 0;
}
```

Compile:

```bash
gcc pipe_demo.c -o pipe_demo
```

Run:

```bash
./pipe_demo
```

Output:

```text
Hello IPC
```

This example uses a pipe within one process to demonstrate the interface; a real parent-child IPC example can create a process with `fork()`. 📌

---

# 16. Synchronisation — Protecting Shared Resources 🔐

Imagine two students trying to edit the same document simultaneously. 📄

If both overwrite the same information without coordination, data may be lost. ⚠️

Computers face the same issue when multiple threads access shared resources. 🧠

## 16.1 Critical Section

A critical section is a part of a program that accesses shared resources and requires appropriate coordination. 🔒

## 16.2 Mutex

A mutex provides mutual exclusion. 🔐

Only one thread can hold the mutex at a time. 📌

## 16.3 Semaphore

A semaphore maintains a count used to coordinate access to resources or signal events. 🔢

### Binary Semaphore

A semaphore commonly restricted to values 0 and 1 can be used for certain coordination patterns. 📌

### Counting Semaphore

A counting semaphore can represent multiple available resource units. 📦

## 16.4 Producer-Consumer Problem

Imagine a bakery. 🥐

- Producer creates bread. 👩‍🍳
- Consumer takes bread. 🧑‍🍽️
- Storage has limited capacity. 📦

The producer must not add items to a full buffer. 🚧

The consumer must not remove items from an empty buffer. 🚧

This is the classic Producer-Consumer problem. 🧠

## 16.5 Bounded Buffer

```text
             PRODUCER
                 |
                 v
           +-----------+
           |  BUFFER   |
           |  [ ][ ][ ]|
           +-----------+
                 |
                 v
             CONSUMER
```

The solution commonly uses:

- Mutex. 🔐
- Empty-slot semaphore. 🟢
- Full-slot semaphore. 🔴

---

# 17. Deadlocks — When Processes Wait Forever 🔒

Imagine:

- Person A holds a key and waits for another key. 🔑
- Person B holds the other key and waits for the first. 🔑

Neither can proceed. 😭

This is a deadlock. 🚧

## 17.1 Four Necessary Deadlock Conditions

The classical Coffman conditions are:

1. Mutual Exclusion. 🔒
2. Hold and Wait. ✋
3. No Preemption. 🚫
4. Circular Wait. 🔄

All four conditions must hold for the classical deadlock situation. 📌

## 17.2 Resource Allocation Graph

```text
       PROCESS A
           |
           v
        RESOURCE 1
           |
           v
       PROCESS B
           |
           v
        RESOURCE 2
           |
           v
       PROCESS A
```

A cycle in a resource-allocation graph indicates deadlock when each resource type has exactly one instance. 📌

With multiple instances, a cycle alone does not necessarily prove deadlock. ⚠️

## 17.3 Deadlock Handling

Common approaches include:

- Prevention. 🛡️
- Avoidance. 🧠
- Detection. 🔍
- Recovery. 🔄

## 17.4 Banker's Algorithm

Banker's Algorithm is a deadlock-avoidance algorithm. 🏦

It checks whether granting a resource request can leave the system in a safe state. 🛡️

Important data structures:

- Available. 📦
- Max. 📊
- Allocation. 🔗
- Need. 🧮

\[
Need=Max-Allocation
\]

A safe sequence is an ordering in which every process can obtain its remaining required resources and finish, releasing resources for later processes. 🎯

---

# 18. Kernel Data Structures — The Building Blocks of an OS 🧠

Operating systems need efficient structures for managing thousands or millions of objects. 📦

Common examples include:

## 18.1 Linked Lists

Useful for representing collections with insertion and removal operations. 🔗

## 18.2 Hash Tables

Useful for efficient key-based lookup. 🔍

## 18.3 Trees

Useful for hierarchical and ordered data. 🌳

## 18.4 Red-Black Trees

Balanced search trees used in some kernel subsystems and other system software. 🌳

## 18.5 Radix Trees and XArrays

Indexed structures used in Linux kernel code for efficient lookup and management of objects associated with integer indices. 🔢

Linux XArray is a modern kernel abstraction for indexed object storage. 📌

## 18.6 Bitmaps

Useful for tracking allocated and available resources. 🔢

## 18.7 Ring Buffers

Useful for storing sequential data in a fixed-size circular structure. 🔄

## 18.8 Why Not Use One Structure Everywhere?

Different operations have different requirements. 🧠

| Requirement | Suitable Structure |
|---|---|
| Fast key lookup | Hash Table |
| Ordered search | Balanced Tree |
| Sequential buffering | Ring Buffer |
| Resource tracking | Bitmap |
| Integer-index lookup | Radix Tree / XArray |
| Queue processing | Queue / Deque |

---

# 19. Ring Buffers — Efficient Circular Data Storage 🔄

Imagine a circular conveyor belt. 🏭

Items move around the belt, and when the end is reached, the next position returns to the beginning. 🔄

A Ring Buffer uses a similar concept. 🧠

## 19.1 Basic Structure

```text
       +----+----+----+----+----+
       | 10 | 20 | 30 |    |    |
       +----+----+----+----+----+
          ^              ^
         Head           Tail
```

The exact head and tail conventions depend on the implementation. 📌

## 19.2 Why Use It?

- Fixed memory allocation. 💾
- Efficient queue operations. ⚡
- Predictable storage requirements. 📏
- Useful for streaming data. 📡

## 19.3 C++20 Ring Buffer

```cpp
#include <iostream>
#include <vector>
#include <optional>

using namespace std;

class RingBuffer {
private:
    vector<int> buffer;

    size_t head = 0;
    size_t tail = 0;
    size_t count = 0;

public:
    explicit RingBuffer(size_t capacity)
        : buffer(capacity) {}

    bool push(int value) {
        if (buffer.empty() ||
            count == buffer.size()) {
            return false;
        }

        buffer[tail] = value;

        tail = (tail + 1) % buffer.size();

        ++count;

        return true;
    }

    optional<int> pop() {
        if (count == 0) {
            return nullopt;
        }

        int value = buffer[head];

        head = (head + 1) % buffer.size();

        --count;

        return value;
    }

    size_t size() const {
        return count;
    }
};

int main() {
    RingBuffer queue(3);

    queue.push(10);
    queue.push(20);
    queue.push(30);

    auto value = queue.pop();

    if (value) {
        cout << *value << '\n';
    }
}
```

Output:

```text
10
```

Both insertion and removal take O(1) time. ⚡

This implementation is not thread-safe. 🔐

---

# 20. Device Drivers and I/O Architecture 🔌

Hardware devices need software interfaces to interact with the operating system. 🖥️

A device driver is software that manages or provides access to a particular device or device class. ⚙️

Examples:

- Keyboard drivers. ⌨️
- Display drivers. 🖥️
- Storage drivers. 💾
- Network drivers. 🌐
- Audio drivers. 🎧

## 20.1 Basic I/O Flow

```text
          APPLICATION
               |
               v
         SYSTEM CALL
               |
               v
         KERNEL SUBSYSTEM
               |
               v
         DEVICE DRIVER
               |
               v
            HARDWARE
```

## 20.2 Interrupts

Imagine a device needs the CPU's attention. 🔔

It can signal the processor using an interrupt mechanism. ⚡

An interrupt causes execution to transfer to an appropriate handler according to the processor and operating-system architecture. 🧠

## 20.3 Interrupt vs Polling

| Interrupt | Polling |
|---|---|
| Device signals an event | CPU repeatedly checks status |
| Can avoid constant checking | Can be simple for certain workloads |
| Has interrupt-handling overhead | Can waste CPU cycles if checks are frequent |
| Event-driven behaviour | Repeated inspection |

## 20.4 Direct Memory Access (DMA)

DMA allows supported devices to transfer data to or from memory with less direct CPU involvement in moving every individual byte or word. 🔄

The CPU still configures and coordinates the transfer. ⚙️

DMA is especially useful for high-volume I/O. 📦

---

# 21. Networking Data Structures and Algorithms 🌐

Computers communicate using networks. 📡

Network software needs efficient structures to process packets and connections. 🧠

## 21.1 Packet Queue

Packets may be placed into queues before transmission or processing. 📦

## 21.2 Routing Tables

Routing systems use structures to look up destinations and determine forwarding decisions. 🧭

## 21.3 Connection Tracking

Network software may track active connections using hash tables and related structures. 🔍

## 21.4 Network Buffering

Buffers store incoming and outgoing data temporarily. 📦

## 21.5 Important Algorithms

- Routing algorithms. 🧭
- Congestion control. 🚦
- Packet scheduling. 📡
- Hash-based lookup. 🔍
- Queue management. 📦
- Graph algorithms. 🌐

---

# 22. Linux Practical Laboratory 🐧

Now we move from theory to actual Linux inspection. 🚀

These commands are useful for understanding the running system. 🔍

## 22.1 Inspect Processes

```bash
ps aux
```

Displays process information. 📊

```bash
top
```

Shows a live process and resource-usage view. ⚡

If installed:

```bash
htop
```

Provides an interactive process monitor. 🖥️

## 22.2 Inspect Memory

```bash
free -h
```

Displays memory and swap statistics. 💾

```bash
cat /proc/meminfo
```

Displays detailed memory information exposed by the Linux kernel. 📚

## 22.3 Inspect CPU Information

```bash
lscpu
```

Displays CPU architecture and topology information. ⚙️

## 22.4 Inspect Filesystems

```bash
df -h
```

Displays filesystem capacity and usage. 📁

```bash
lsblk
```

Displays block-device information. 💽

## 22.5 Inspect System Calls

If `strace` is installed:

```bash
strace ./your_program
```

It traces system calls and signals. 🔍

## 22.6 Inspect Memory Mappings

For a running process:

```bash
cat /proc/<PID>/maps
```

Displays its memory mappings. 🧠

Replace `<PID>` with the actual process identifier. 📌

---

# 23. Systems Performance and Profiling ⚡

A system can be slow for many reasons. 🤔

Maybe:

- CPU usage is high. 🔥
- Memory pressure is high. 💾
- Storage is slow. 💽
- Threads are waiting. ⏳
- Locks cause contention. 🔐
- Cache misses are frequent. 🧩

Guessing is not engineering. 😭

Measurement is engineering. 🧪

## 23.1 CPU Profiling

Linux `perf` can collect performance information where supported and permitted. 🔍

Example:

```bash
perf stat ./program
```

This can report counters such as elapsed time and processor-related events. 📊

## 23.2 Memory Profiling

Useful tools include:

- Valgrind Memcheck. 🔍
- AddressSanitizer. 🛡️
- Heap profiling tools. 💾

## 23.3 Performance Investigation Workflow

```text
           OBSERVE PROBLEM
                  |
                  v
            MEASURE BASELINE
                  |
                  v
           IDENTIFY BOTTLENECK
                  |
                  v
            FORM HYPOTHESIS
                  |
                  v
             CHANGE CODE
                  |
                  v
              RUN TESTS
                  |
                  v
           MEASURE PERFORMANCE
                  |
                  v
            COMPARE RESULTS
```

## 23.4 Important Rule

Never sacrifice correctness for an unverified performance improvement. 🛡️

---

# 24. Systems Programming with C++20 and C 💻

Systems programming requires understanding how software interacts with memory, operating systems and hardware. 🧠

## 24.1 C

C is widely used in operating-system and low-level software development. ⚙️

Important concepts:

- Pointers. 📍
- Structures. 🧱
- Manual memory management. 💾
- Bitwise operations. 🔢
- System interfaces. 📞
- Memory layout. 🧠

## 24.2 C++20

C++20 provides powerful abstractions for building systems software. 🚀

Important features:

- RAII. 🛡️
- Smart pointers. 🔐
- Standard containers. 📦
- Move semantics. 🔄
- Templates. 🧩
- Atomics. ⚛️
- Threads. 🧵
- Concepts. 🎯
- `std::span`. 📏
- `std::bit`. 🔢

## 24.3 Low-Level Programming Principles

1. Understand object lifetime. ⏳
2. Avoid undefined behaviour. 🚫
3. Understand ownership. 🔐
4. Choose suitable data representations. 📦
5. Consider alignment. 📐
6. Understand concurrency. 🔄
7. Measure performance. 🧪
8. Test error conditions. 🛡️

---

# 25. Linux Kernel Engineering Concepts 🐧

This section introduces concepts relevant to studying kernel source code. 🔍

## 25.1 Kernel Source Organisation

Linux kernel source is organised into subsystems and directories. 📚

Examples include:

| Directory | General Area |
|---|---|
| `kernel/` | Core kernel facilities |
| `mm/` | Memory management |
| `fs/` | Filesystems |
| `net/` | Networking |
| `drivers/` | Device drivers |
| `block/` | Block I/O |
| `include/` | Header files |

## 25.2 What Should You Study?

Start by understanding:

- Process scheduling. ⏱️
- Virtual memory. 💾
- Kernel memory allocation. 📦
- VFS concepts. 📁
- Kernel synchronisation. 🔐
- Device drivers. 🔌
- Networking structures. 🌐

## 25.3 Reading Kernel Code

When studying a kernel subsystem:

1. Identify its purpose. 🎯
2. Find its main data structures. 🌳
3. Locate important operations. 🔍
4. Understand the invariants. 🧠
5. Read relevant tests. 🧪
6. Trace interactions with other subsystems. 🔗

Do not begin by attempting to understand the entire kernel. 😭

Start with one subsystem and follow one execution path. 🧭

---

# 26. Android Systems Engineering Connection 📱

Android is built on a Linux kernel with additional platform components and Android-specific interfaces. 🧠

Understanding operating-system algorithms helps when exploring Android internals. 🚀

## 26.1 Important Android Components

- Linux Kernel. 🐧
- Hardware Abstraction Layer (HAL). 🔌
- Android Runtime (ART). ⚙️
- Native Libraries. 📚
- System Services. 🧠
- Application Framework. 📱
- Applications. 💻

## 26.2 Android Engineering Questions

When investigating an Android feature, ask:

1. Which process performs the operation? 🖥️
2. Which system service handles it? ⚙️
3. Does it involve Binder IPC? 🔗
4. Which kernel interface is involved? 🐧
5. How is memory managed? 💾
6. Are threads involved? 🧵
7. What permissions are required? 🔐
8. What happens when the operation fails? 🚧

## 26.3 Practical Learning Targets

- Process lifecycle. 🏃
- Binder IPC concepts. 🔗
- Android memory management. 💾
- Linux scheduling. ⏱️
- Filesystem behaviour. 📁
- Device-driver architecture. 🔌
- Native C/C++ components. 💻

---

# 27. AKTU Examination Preparation 🎓

Important theory questions:

1. Define an operating system. 📚
2. Explain kernel mode and user mode. 🔐
3. Differentiate program and process. 🖥️
4. Explain Process Control Block. 📋
5. Draw and explain process states. 🔄
6. Explain context switching. ⚙️
7. Explain FCFS scheduling. ⏱️
8. Explain SJF and SRTF. 📊
9. Explain Priority Scheduling. 🏷️
10. Explain Round Robin. 🔄
11. Calculate waiting and turnaround times. 🧮
12. Explain virtual memory. 💾
13. Explain paging and page tables. 📄
14. Explain TLB. ⚡
15. Explain page faults. 🚧
16. Explain FIFO and LRU page replacement. 🔄
17. Explain Belady's Anomaly. 🤯
18. Explain First Fit, Best Fit and Worst Fit. 📦
19. Explain Buddy Allocation. 🧩
20. Explain Slab Allocation. 🧱
21. Explain filesystem organisation. 📁
22. Explain inode structure. 📚
23. Explain IPC mechanisms. 📡
24. Explain mutex and semaphore. 🔐
25. Explain deadlock conditions. 🚧
26. Explain Banker's Algorithm. 🏦
27. Explain interrupts and DMA. 🔌
28. Explain disk scheduling. 💽

## Numerical Practice

- FCFS scheduling calculations. 🧮
- SJF scheduling calculations. 📊
- Round Robin Gantt charts. ⏱️
- Waiting-time calculations. 🕒
- Page replacement fault counts. 📄
- Buddy allocation splitting. 🧩
- Disk head movement. 💽
- Banker's Algorithm safe sequence. 🏦

---

# 28. GATE Preparation 🧠

Focus on operating-system theory and algorithmic reasoning. 📐

Important topics:

- Process scheduling. ⏱️
- Process states. 🔄
- Threads. 🧵
- Synchronisation. 🔐
- Deadlocks. 🚧
- Paging. 📄
- Virtual memory. 💾
- Page replacement. 🔄
- Filesystems. 📁
- Disk scheduling. 💽
- Memory allocation. 📦
- System calls. 📞

## Important Conceptual Questions

**Q1.** What is the difference between a process and a program? 🤔

**Answer:** A program is stored instructions, while a process is an executing instance of a program. 🖥️

**Q2.** Why is Round Robin useful? 🤔

**Answer:** It gives runnable processes opportunities to execute through time-sharing. ⚖️

**Q3.** What does a TLB do? 🤔

**Answer:** It caches address translations to reduce the cost of virtual-to-physical address translation. ⚡

**Q4.** What is Belady's Anomaly? 🤔

**Answer:** In FIFO page replacement, increasing the number of frames can sometimes increase page faults. 🤯

**Q5.** What is the purpose of a mutex? 🤔

**Answer:** It provides mutual exclusion around a protected resource or critical section. 🔐

---

# 29. Systems Engineering and Open-Source Preparation 🌿

This module is particularly useful for learning how real systems are implemented. 🧠

Potential engineering directions include:

- Linux kernel development. 🐧
- Android platform engineering. 📱
- Filesystem development. 📁
- Memory-management engineering. 💾
- Device-driver development. 🔌
- Runtime engineering. ⚙️
- Networking systems. 🌐

## Suggested Contribution Workflow

```text
       SELECT SUBSYSTEM
              |
              v
        READ DOCUMENTATION
              |
              v
         STUDY SOURCE CODE
              |
              v
        IDENTIFY DATA STRUCTURES
              |
              v
         UNDERSTAND ALGORITHM
              |
              v
         REPRODUCE BEHAVIOUR
              |
              v
          WRITE TESTS
              |
              v
       MAKE SMALL IMPROVEMENT
              |
              v
        MEASURE AND VERIFY
              |
              v
         DOCUMENT FINDINGS
```

---

# 30. Engineering Project — KernelLab ⚙️

## Project Name

**KernelLab — Operating-System Algorithm and Data Structure Simulator** 🐧

## Objective

Build a collection of educational simulators demonstrating how operating systems manage CPU scheduling, memory, virtual addresses, storage and synchronisation. 🚀

## Component 1 — Process Scheduler

Implement:

- FCFS. 🥇
- SJF. 📊
- SRTF. 🔄
- Priority Scheduling. 🏷️
- Round Robin. ⏱️

Output:

- Gantt chart. 📊
- Waiting time. ⏳
- Turnaround time. 🔄
- Response time. 🚀

## Component 2 — Memory Allocation Simulator

Implement:

- First Fit. 🎯
- Best Fit. 📦
- Worst Fit. 🧠
- Buddy Allocation. 🧩

Track:

- Allocated blocks. 📦
- Free blocks. 🟢
- Internal fragmentation. ⚠️
- External fragmentation. 🧩

## Component 3 — Virtual Memory Simulator

Implement:

- Page tables. 📄
- Address translation. 📍
- TLB simulation. ⚡
- Page fault handling. 🚧

## Component 4 — Page Replacement

Implement:

- FIFO. 🥇
- LRU. 🕰️
- Optimal. 🔮

Measure page faults. 📊

## Component 5 — Filesystem Explorer

Implement:

- Directory tree. 🌳
- File metadata. 📋
- Path traversal. 🧭
- Simulated block allocation. 📦

## Component 6 — IPC Laboratory

Implement:

- Pipe demonstration. 🔗
- Shared-memory concepts. 💾
- Producer-Consumer simulation. 🥐

## Component 7 — Ring Buffer

Implement:

- Fixed-capacity queue. 📦
- Wraparound. 🔄
- Full and empty states. 🚧

## Suggested Project Structure

```text
KernelLab/
│
├── CMakeLists.txt
├── README.md
│
├── include/
│   ├── scheduler/
│   ├── memory/
│   ├── virtual_memory/
│   ├── filesystem/
│   ├── ipc/
│   └── utilities/
│
├── src/
│   ├── scheduler/
│   ├── memory/
│   ├── virtual_memory/
│   ├── filesystem/
│   ├── ipc/
│   └── main.cpp
│
├── tests/
│
├── benchmarks/
│
└── docs/
```

## Evaluation

| Component | Weight |
|---|---:|
| Correctness | 25% |
| Algorithm Implementation | 20% |
| Complexity Analysis | 15% |
| Testing | 15% |
| Systems Understanding | 15% |
| Documentation | 10% |

---

# 31. Testing and Debugging Laboratory 🧪

Operating-system algorithms often have complicated edge cases. 🚧

Your implementation must be tested systematically. 🛡️

## Process Scheduling Tests

- Empty process list. 🕳️
- One process. 1️⃣
- Multiple simultaneous arrivals. 🔄
- Different burst times. ⏱️
- Different priorities. 🏷️
- Idle CPU periods. 💤
- Very small Round Robin quantum. 📏

## Memory Management Tests

- Zero-size request. 0️⃣
- Exact-fit allocation. 🎯
- Insufficient free memory. 🚧
- Repeated allocation. 🔁
- Fragmented memory. 🧩
- Free and reuse. ♻️

## Page Replacement Tests

- Repeated page references. 🔁
- All pages distinct. 📄
- Different frame counts. 📊
- FIFO Belady anomaly example. 🤯
- Empty reference sequence. 🕳️

## Synchronisation Tests

- Multiple producers. 🥐
- Multiple consumers. 🧑‍🍽️
- Empty buffer. 🕳️
- Full buffer. 📦
- Concurrent access. 🔐
- Shutdown behaviour. 🛑

## Differential Testing

Compare your simulator against a simple reference implementation or independently calculated expected results. ⚖️

For scheduling, compare completion times and waiting times against hand-calculated examples. 🧮

---

# 32. Thinking Skills Laboratory 🧠

### Challenge 1 — Process vs Program

You open the same application twice. 🤔

Are there necessarily two processes? 🖥️

**Answer:** Not necessarily; application launch behaviour depends on the application and operating system, and multiple windows may belong to one process or different processes. 📌

### Challenge 2 — Context Switching

Why can excessive context switching reduce performance? 🤔

**Answer:** Switching execution contexts introduces overhead and can disrupt cache locality. ⚡

### Challenge 3 — Scheduling

A process arrives first but requires 20 ms of CPU time. 🧠

Another process arrives later and requires only 2 ms. ⏱️

Which one does SJF prefer when both are available? 🤔

**Answer:** The process with the 2 ms burst. 🎯

### Challenge 4 — Memory Fragmentation

A computer has 300 KB of free memory distributed across three separate 100 KB blocks. 💾

Can it satisfy a 250 KB contiguous allocation? 🤔

**Answer:** No, because no individual free block is large enough. 🚧

### Challenge 5 — Virtual Memory

Can two processes use the same virtual address and still access different physical memory? 🤔

**Answer:** Yes, because their address spaces can map the virtual address to different physical frames. 🧠

### Challenge 6 — TLB

Why is a TLB useful? 🤔

**Answer:** It caches recent address translations and can reduce the cost of repeated translation lookups. ⚡

### Challenge 7 — Page Replacement

Which algorithm replaces the page whose next use is farthest in the future? 🤔

**Answer:** Optimal Page Replacement. 🔮

### Challenge 8 — IPC

Why might two processes use shared memory? 🤔

**Answer:** To exchange data through a memory region accessible to both processes, with suitable synchronisation. 🔗

### Challenge 9 — Deadlock

Can a resource-allocation graph cycle always prove deadlock? 🤔

**Answer:** No, not when resource types have multiple instances. ⚠️

### Challenge 10 — Systems Engineering

Should you immediately rewrite a slow kernel subsystem? 🤔

**Answer:** No, first understand the subsystem, reproduce the issue, profile it and identify the actual bottleneck. 🔍

---

# 33. Mini Assessment 📝

### Q1

What is the main responsibility of an operating system? 🖥️

A. Only display graphics  
B. Manage system resources and provide services  
C. Only compile programs  
D. Only store files  

### Q2

What is a process? 🏃

A. A source-code comment  
B. A program in execution  
C. A filesystem directory  
D. A CPU register  

### Q3

Which scheduling algorithm uses a fixed time quantum? ⏱️

A. FCFS  
B. SJF  
C. Round Robin  
D. Optimal  

### Q4

What is the purpose of a PCB? 📋

A. Store process-management information  
B. Store every file  
C. Replace the CPU  
D. Manage only network packets  

### Q5

What is a TLB? ⚡

A. A disk partition  
B. A cache of address translations  
C. A process queue  
D. A filesystem  

### Q6

Which page replacement algorithm can exhibit Belady's Anomaly? 🤯

A. FIFO  
B. LRU  
C. Optimal  
D. None  

### Q7

What is external fragmentation? 🧩

A. Unused space inside an allocated block  
B. Free memory split into separate regions  
C. A CPU scheduling problem  
D. A file permission  

### Q8

What is the purpose of IPC? 📡

A. Process communication  
B. CPU cooling  
C. Memory compression only  
D. Sorting files  

### Q9

Which is a necessary deadlock condition? 🔒

A. Mutual exclusion  
B. Infinite RAM  
C. Guaranteed execution  
D. Zero latency  

### Q10

What is DMA used for? 🔌

A. Supporting data transfers with less direct CPU involvement in moving each unit  
B. Sorting arrays  
C. Scheduling processes  
D. Creating virtual machines  

## Answer Key

| Question | Answer |
|---|---|
| Q1 | B |
| Q2 | B |
| Q3 | C |
| Q4 | A |
| Q5 | B |
| Q6 | A |
| Q7 | B |
| Q8 | A |
| Q9 | A |
| Q10 | A |

---

# 34. Module 42 Completion Checklist ✅

## Operating-System Foundations

- [ ] Understand kernel and operating-system roles. 🐧
- [ ] Understand user mode and kernel mode. 🔐
- [ ] Understand system calls. 📞
- [ ] Understand processes and threads. 🧵
- [ ] Understand process states. 🔄
- [ ] Understand context switching. ⚙️

## CPU Scheduling

- [ ] Implement FCFS. 🥇
- [ ] Implement SJF. 📊
- [ ] Understand SRTF. 🔄
- [ ] Implement Priority Scheduling. 🏷️
- [ ] Implement Round Robin. ⏱️
- [ ] Calculate waiting time. ⏳
- [ ] Calculate turnaround time. 🕒

## Memory Management

- [ ] Understand memory allocation. 💾
- [ ] Understand First Fit, Best Fit and Worst Fit. 📦
- [ ] Understand internal fragmentation. 🧩
- [ ] Understand external fragmentation. 🧩
- [ ] Understand Buddy Allocation. 🧱
- [ ] Understand Slab Allocation. 🏊
- [ ] Understand virtual memory. 🧠
- [ ] Understand paging and page tables. 📄
- [ ] Understand TLB. ⚡
- [ ] Understand page faults. 🚧
- [ ] Implement FIFO and LRU simulations. 🔄

## Filesystem and I/O

- [ ] Understand directory structures. 📁
- [ ] Understand inodes. 📚
- [ ] Understand hard links and symbolic links. 🔗
- [ ] Understand bitmaps and extents. 📦
- [ ] Understand B-Tree-based indexing. 🌳
- [ ] Understand disk scheduling. 💽
- [ ] Understand interrupts. 🔔
- [ ] Understand DMA. 🔌

## Concurrency and IPC

- [ ] Understand mutexes. 🔐
- [ ] Understand semaphores. 🔢
- [ ] Understand producer-consumer. 🥐
- [ ] Understand deadlocks. 🚧
- [ ] Understand Banker's Algorithm. 🏦
- [ ] Understand pipes. 🔗
- [ ] Understand shared memory. 💾
- [ ] Understand ring buffers. 🔄

## Systems Engineering

- [ ] Explore Linux process information. 🐧
- [ ] Explore memory information. 💾
- [ ] Explore filesystem information. 📁
- [ ] Understand kernel data structures. 🧠
- [ ] Understand device-driver architecture. 🔌
- [ ] Explore Android system architecture. 📱
- [ ] Build KernelLab. 🧪
- [ ] Test and document implementations. 📚

---

# 35. Final Mental Model — How an Operating System Works 🌌

```text
                 APPLICATIONS
                      |
                      v
                SYSTEM CALLS
                      |
                      v
                 OS KERNEL
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
    PROCESS         MEMORY         FILESYSTEM
   MANAGEMENT     MANAGEMENT       MANAGEMENT
       |              |              |
       v              v              v
   SCHEDULER       PAGING          STORAGE
       |              |              |
       +--------------+--------------+
                      |
                      v
                DEVICE DRIVERS
                      |
                      v
                   HARDWARE
```

## The Most Important Mental Models ❤️

| Concept | Remember It As |
|---|---|
| Operating System | The manager of computer resources. 🐧 |
| Kernel | The central privileged component of the OS. 🧠 |
| Process | A program in execution. 🏃 |
| Thread | An execution unit within a process. 🧵 |
| PCB | Information maintained about a process. 📋 |
| Context Switch | Saving and restoring execution context. 🔄 |
| CPU Scheduler | Choosing which runnable task executes. ⏱️ |
| Virtual Memory | A managed virtual address space. 💾 |
| Page Table | Mapping information for virtual memory. 📚 |
| TLB | A cache for address translations. ⚡ |
| Page Fault | An exception requiring memory-management handling. 🚧 |
| Buddy Allocator | Splitting and merging power-of-two blocks. 🧩 |
| Slab Allocator | Reusing objects through object caches. 🧱 |
| Filesystem | Organising files, directories and storage metadata. 📁 |
| Inode | Metadata and identity information for a filesystem object. 📚 |
| IPC | Communication between processes. 📡 |
| Mutex | Mutual exclusion for shared resources. 🔐 |
| Semaphore | A counter-based coordination mechanism. 🔢 |
| Deadlock | Tasks waiting indefinitely through resource dependencies. 🚧 |
| DMA | Hardware-supported data transfer with reduced CPU involvement. 🔌 |
| Ring Buffer | A fixed-capacity circular queue. 🔄 |

---

# Module 42 — Advanced Systems Algorithms, Operating-System Data Structures & Low-Level Performance Engineering 🐧

**Stage:** VII — Advanced Concepts 🧠  
**Previous Module:** Module 41 — Advanced Algorithm Engineering, Computational Complexity & Systems Optimisation ⚙️  
**Next Module:** Module 43 — Advanced Memory Architecture, Virtualisation, Kernel Synchronisation & Hardware-Aware Systems Design 💾

> **Final Engineering Challenge:** Build KernelLab, a C++20 systems laboratory that simulates CPU scheduling, memory allocation, virtual memory, page replacement, filesystem organisation and IPC mechanisms. 🚀

Remember these principles. ❤️

1. Operating systems are built using algorithms and data structures. 🧠
2. Processes and threads represent different execution abstractions. 🏃
3. Scheduling determines how computational resources are shared. ⏱️
4. Virtual memory provides managed and protected address spaces. 💾
5. Filesystems organise information using carefully designed metadata structures. 📁
6. Synchronisation protects shared resources. 🔐
7. Low-level engineering requires understanding both software and hardware. ⚙️
8. Real systems must balance correctness, performance, reliability and maintainability. 🛡️

**The ultimate goal is to understand not only how applications work, but also how the operating system underneath them makes their execution possible.** 🐧💻
