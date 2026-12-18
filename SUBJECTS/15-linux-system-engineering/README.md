# Linux & Systems Engineering

> **If you can explain what the machine is doing, the terminal becomes
> less mysterious. 🐧**

## 🌷 What is this subject, and why should I care?

Linux systems engineering involves understanding processes, files,
permissions, networking, services and the kernel-facing interfaces used
by software.

## 🧭 Prerequisites

C or Python, command-line basics, OS and networking fundamentals.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Filesystem and permissions

Learn directory hierarchy, mounts, ownership, mode bits, symbolic links,
file descriptors and standard streams.

### 2. Processes and signals

Inspect process trees, PIDs, environment, signals, job control,
priorities and resource usage. Understand process lifecycle and
termination.

### 3. Shell and automation

Use pipes, redirection, quoting, environment variables, loops,
functions, exit codes and safe scripting practices.

### 4. System interfaces

Study system calls, libc wrappers, file I/O, process creation, IPC,
sockets and permissions.

### 5. Services and logging

Understand systemd units, service lifecycle, journald, log rotation,
startup dependencies and troubleshooting.

### 6. Networking and diagnostics

Use sockets, DNS tools, packet inspection, firewall concepts and network
namespaces at an introductory level.

### 7. Kernel and performance

Explore kernel/user boundary, modules, scheduling and memory concepts,
tracing, profiling and safe debugging.

### 8. Build and packaging

Learn compilers, Make/CMake, package managers, shared libraries, linking
and reproducible build basics.

## 👀 Concept visualisation

``` text
User command
    |
Shell parses command
    |
Process / program
    |
Library calls --> system calls
                     |
                     v
                   Kernel
                     |
                   Hardware
```

## 🏙️ Practical applications

-   Operate servers and developer workstations.
-   Debug resource exhaustion and service failures.
-   Build command-line developer tools.
-   Understand the environment used by containers and Android
    development.

## 🧪 Practical labs

-   [ ] Write a shell script with strict error handling.
-   [ ] Inspect open files and process trees.
-   [ ] Build a small C program using Make or CMake.
-   [ ] Use strace to observe system calls for a simple program.

## 🧩 Problems and exercises

-   [ ] Find which process owns a listening port.
-   [ ] Diagnose permission denied errors.
-   [ ] Explain why a process is a zombie.
-   [ ] Investigate a service that repeatedly restarts.

## 🧠 Engineering case study

A Linux service works interactively but fails under systemd. Compare
environment variables, working directory, user permissions, file paths,
resource limits and logs.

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

-   https://linuxcommand.org/
-   https://docs.kernel.org/
-   https://man7.org/linux/man-pages/
-   https://www.kernel.org/doc/html/latest/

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
