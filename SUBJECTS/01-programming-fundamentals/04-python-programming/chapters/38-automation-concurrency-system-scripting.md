# Chapter 38 — Automation, Concurrency & System Scripting 🤖⚙️

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** 10 — Practical Engineering  
> **Level:** Beginner → Intermediate → Advanced Foundations  
> **Primary Language:** Python 3  
> **Core Technologies:** OS Module, pathlib, subprocess, Threading, Multiprocessing, Asyncio, Task Automation

---

# 🎯 Chapter Mission — Python Ko Automation Engineer Banate Hain! 🤖🔥

Imagine karo tumhare laptop mein 500 files hain. 📁

Kuch PDFs hain, kuch images, kuch documents aur kuch random downloads.

Ab tum manually har file ko open karke folder mein move karoge?

Bhai, itni mehnat toh file manager bhi dekhkar resign kar dega! 😂

Python se hum ye kaam automate kar sakte hain.

Lekin automation sirf files organise karna nahi hai.

Real-world applications mein Python ka use hota hai:

- Automated backups. 💾
- Log processing. 📄
- System monitoring. 🖥️
- Scheduled tasks. ⏰
- Data pipelines. 📊
- Background processing. ⚙️
- Parallel computation. 🚀
- Network automation. 🌐
- Developer tooling. 🛠️

Aur jab ek task ke saath multiple tasks handle karne hote hain, tab concurrency aur parallelism important ho jaate hain.

### Is chapter ke learning objectives

1. Automation fundamentals.
2. Operating system interaction.
3. File and directory automation.
4. `os` and `pathlib`.
5. Subprocess management.
6. Environment variables.
7. Logging for automation.
8. Scheduling tasks.
9. Concurrency and parallelism.
10. Threads and processes.
11. Python's Global Interpreter Lock.
12. `concurrent.futures`.
13. Multiprocessing.
14. Asynchronous programming with `asyncio`.
15. Race conditions and synchronisation.
16. Practical automation projects.

**End goal:** Tum Python se real system tasks automate karoge aur multiple workloads ko intelligently manage karna seekhoge. 🔥

---

# 1. What Is Automation? 🤖

## 1.1 Definition

Automation is the use of software or systems to perform tasks with minimal manual intervention.

Simple language mein:

**Automation ka matlab hai repetitive tasks ko program ke through automatically execute karna.**

Examples:

- Files ko automatically organise karna.
- Daily database backup lena.
- Website availability check karna.
- Reports generate karna.
- Log files analyse karna.
- Old temporary files clean karna.
- Data processing workflows execute karna.

## 1.2 Why Do We Need Automation?

Suppose ek developer daily 100 log files manually inspect karta hai.

Har file mein errors search karne padte hain.

Ye repetitive work hai.

Python script ye kaam automatically kar sakti hai.

| Manual Work | Automated Solution |
|---|---|
| Rename 500 files | Batch renaming script |
| Copy backups daily | Scheduled backup |
| Check server status | Health monitoring script |
| Search error logs | Log analyser |
| Generate reports | Automated reporting |
| Clean temporary files | Cleanup script |

### Benefits

- Reduced repetitive effort.
- Consistent execution.
- Lower human error in repetitive workflows.
- Faster processing.
- Better reproducibility.
- Improved operational efficiency.

### Important engineering distinction

Automation does not automatically guarantee correctness.

A bad automation script can repeat a mistake thousands of times. 😂

Therefore, automation requires validation, testing, logging and safe failure handling.

---

# 2. Python and Operating System Interaction 🖥️

Python provides standard-library modules for interacting with the operating system.

Important modules:

| Module | Purpose |
|---|---|
| `os` | Operating system interfaces |
| `pathlib` | Object-oriented filesystem paths |
| `shutil` | High-level file operations |
| `subprocess` | Execute external programs |
| `sys` | Python runtime and interpreter information |
| `platform` | Platform information |
| `time` | Time-related operations |
| `logging` | Application logging |
| `tempfile` | Temporary files and directories |

Let's explore them.

---

# 3. The `os` Module ⚙️

The `os` module provides functionality for interacting with operating-system features.

Import:

```python
import os
```

## 3.1 Get Current Working Directory

```python
import os

current_directory = os.getcwd()

print(current_directory)
```

`os.getcwd()` returns the current working directory.

## 3.2 Change Working Directory

```python
import os

os.chdir("/home/user/projects")

print(os.getcwd())
```

This changes the process's current working directory.

**Warning:** Changing the working directory can affect relative paths used elsewhere in the application.

## 3.3 List Directory Contents

```python
import os

files = os.listdir(".")

for file in files:
    print(file)
```

`os.listdir()` returns the names of entries in a directory.

## 3.4 Create Directory

```python
import os

os.mkdir("reports")
```

Creates a directory.

If it already exists, an exception may be raised.

For nested directories:

```python
os.makedirs("project/data/reports", exist_ok=True)
```

`exist_ok=True` prevents an error if the target directory already exists.

## 3.5 Remove Directory

```python
import os

os.rmdir("empty_folder")
```

Removes an empty directory.

For removing directory trees, use `shutil.rmtree()` carefully.

It can delete all contents recursively.

## 3.6 Environment Variables

Environment variables store configuration values outside application source code.

Example:

```python
import os

username = os.getenv("USERNAME")

print(username)
```

On Windows, `USERNAME` commonly identifies the current user.

On Linux and macOS, `USER` is commonly available instead.

### Reading API credentials

```python
import os

api_token = os.getenv("API_TOKEN")

if not api_token:
    raise RuntimeError("API_TOKEN is missing")
```

This is safer than hardcoding production credentials.

### Setting environment variables

PowerShell:

```powershell
$env:APP_MODE="development"
```

Linux/macOS:

```bash
export APP_MODE="development"
```

Python:

```python
import os

mode = os.getenv("APP_MODE", "production")

print("Application mode:", mode)
```

**Industry lesson:** Configuration and source code should generally remain separate. 🔐

---

# 4. pathlib — Modern Filesystem Programming 📁

Python's `pathlib` module provides an object-oriented interface for filesystem paths.

Import:

```python
from pathlib import Path
```

## 4.1 Create a Path Object

```python
from pathlib import Path

path = Path("documents/report.txt")

print(path)
```

A `Path` object represents a filesystem path.

It does not necessarily mean that the file already exists.

## 4.2 Current Directory

```python
from pathlib import Path

current = Path.cwd()

print(current)
```

## 4.3 Check File Existence

```python
from pathlib import Path

file_path = Path("report.txt")

if file_path.exists():
    print("File exists!")
else:
    print("File not found.")
```

## 4.4 Create Directories

```python
from pathlib import Path

directory = Path("project/data/reports")

directory.mkdir(
    parents=True,
    exist_ok=True
)
```

- `parents=True` creates missing parent directories.
- `exist_ok=True` avoids failure if the directory exists.

## 4.5 File Extension

```python
from pathlib import Path

file_path = Path("notes.pdf")

print(file_path.name)
print(file_path.stem)
print(file_path.suffix)
```

Output:

```text
notes.pdf
notes
.pdf
```

## 4.6 Reading a File

```python
from pathlib import Path

file_path = Path("notes.txt")

content = file_path.read_text(
    encoding="utf-8"
)

print(content)
```

## 4.7 Writing a File

```python
from pathlib import Path

file_path = Path("report.txt")

file_path.write_text(
    "Python automation is powerful!",
    encoding="utf-8"
)
```

### Important

`write_text()` replaces existing file content.

Use it carefully when modifying important files.

## 4.8 Iterating Through Files

```python
from pathlib import Path

directory = Path(".")

for file_path in directory.iterdir():

    if file_path.is_file():

        print(file_path.name)
```

## 4.9 Recursive File Searching

```python
from pathlib import Path

directory = Path(".")

for file_path in directory.rglob("*.py"):

    print(file_path)
```

`rglob()` recursively searches for matching paths.

### `os` vs `pathlib`

| `os` | `pathlib` |
|---|---|
| Function-oriented API | Object-oriented API |
| `os.path.join()` | `Path / "file.txt"` |
| `os.listdir()` | `Path.iterdir()` |
| `os.getcwd()` | `Path.cwd()` |
| `os.mkdir()` | `Path.mkdir()` |

Both are useful.

For new filesystem-heavy Python projects, `pathlib` is often a clean and readable choice.

---

# 5. File Automation with shutil 📦

The `shutil` module provides high-level file operations.

Import:

```python
import shutil
```

## 5.1 Copy a File

```python
import shutil

shutil.copy(
    "source.txt",
    "backup.txt"
)
```

Copies file content and permission mode where supported.

## 5.2 Copy File Metadata

```python
import shutil

shutil.copy2(
    "source.txt",
    "backup.txt"
)
```

`copy2()` attempts to preserve additional metadata.

## 5.3 Move a File

```python
import shutil

shutil.move(
    "report.txt",
    "documents/report.txt"
)
```

## 5.4 Copy a Directory Tree

```python
import shutil

shutil.copytree(
    "project",
    "project_backup"
)
```

## 5.5 Delete a Directory Tree

```python
import shutil

shutil.rmtree("temporary_folder")
```

⚠️ **Danger zone!**

`rmtree()` can permanently remove an entire directory tree.

Never run deletion operations against unvalidated paths.

For important systems, implement explicit allowlists, dry-run modes, confirmation steps and backups.

---

# 6. Subprocess — Running External Programs 🚀

Python applications sometimes need to execute external commands.

Examples:

- Run Git commands.
- Execute system utilities.
- Start another Python script.
- Invoke a compiler.
- Run a backup utility.
- Execute testing tools.

The `subprocess` module provides this functionality.

## 6.1 Run a Simple Command

```python
import subprocess

result = subprocess.run(
    ["python", "--version"],
    capture_output=True,
    text=True
)

print(result.stdout)
print(result.stderr)
print("Return code:", result.returncode)
```

### Explanation

`subprocess.run()` executes a command and waits for it to finish.

`capture_output=True` captures standard output and standard error.

`text=True` decodes captured output into strings.

`returncode` contains the process exit status.

A zero return code conventionally indicates success.

## 6.2 Run a Command with check=True

```python
import subprocess

result = subprocess.run(
    ["python", "--version"],
    capture_output=True,
    text=True,
    check=True
)
```

If the command returns a non-zero exit code, `CalledProcessError` is raised.

## 6.3 Handling Exceptions

```python
import subprocess

try:

    result = subprocess.run(
        ["python", "--version"],
        capture_output=True,
        text=True,
        check=True,
        timeout=10
    )

    print(result.stdout)

except subprocess.TimeoutExpired:

    print("Command timed out.")

except subprocess.CalledProcessError as error:

    print("Command failed:", error.returncode)

except FileNotFoundError:

    print("Executable not found.")
```

## 6.4 Why Use Argument Lists?

Prefer:

```python
subprocess.run(
    ["git", "status"],
    check=True
)
```

Avoid constructing commands from untrusted strings.

For example, blindly passing user input through `shell=True` can create command-injection vulnerabilities.

**Golden rule:** Use argument lists and avoid `shell=True` unless shell functionality is genuinely required and inputs are handled safely. 🔐

## 6.5 Running Another Python Script

```python
import subprocess
import sys

subprocess.run(
    [sys.executable, "worker.py"],
    check=True
)
```

`sys.executable` points to the Python interpreter currently running the program.

This helps ensure the subprocess uses the intended interpreter.

---

# 7. Scheduling and Automated Tasks ⏰

Automation becomes more useful when tasks execute automatically at defined times.

Examples:

- Daily backups.
- Hourly health checks.
- Weekly reports.
- Periodic log cleanup.
- Data synchronisation.

## 7.1 Simple Repeated Task

```python
import time

while True:

    print("Checking application health...")

    time.sleep(60)
```

This runs repeatedly with a delay.

However, a forever-running loop is not always the best scheduling mechanism.

It consumes a running process and needs proper lifecycle management.

## 7.2 Operating System Schedulers

Common scheduling systems:

| Platform | Scheduler |
|---|---|
| Windows | Task Scheduler |
| Linux | cron and systemd timers |
| macOS | launchd |

For simple periodic jobs, operating-system scheduling is often more reliable than maintaining an unmanaged infinite Python loop.

## 7.3 Example Linux Cron Entry

```cron
0 2 * * * /usr/bin/python3 /home/user/backup.py
```

This schedules the script to run daily at 2:00 AM.

The exact Python path and script path must match the target machine.

## 7.4 Python Scheduling Libraries

Third-party libraries such as `schedule` can provide lightweight in-process scheduling.

Install:

```bash
python -m pip install schedule
```

Example:

```python
import schedule
import time


def backup():

    print("Running backup...")


schedule.every().day.at("02:00").do(backup)

while True:

    schedule.run_pending()

    time.sleep(1)
```

This process must remain running for scheduled tasks to execute.

It is not a replacement for a durable job scheduler in mission-critical systems.

---

# 8. What Is Concurrency? 🧠

Ab automation ke saath aate hain chapter ke most interesting concepts!

Suppose tumhari application ko:

1. Download a file.
2. Process a dataset.
3. Generate a report.
4. Check a remote API.

Ye tasks independently perform ho sakte hain.

Sequential execution mein ek task ke complete hone ke baad doosra start hota hai.

Concurrency allows multiple tasks to make progress during overlapping periods.

**Concurrency is about managing multiple tasks during overlapping time periods.**

### Sequential Execution

```text
Task A: [----------]
Task B:             [----------]
Task C:                         [----------]
```

### Concurrent Execution

```text
Task A: [----------]
Task B:     [----------]
Task C:         [----------]
```

The tasks overlap in time.

Concurrency does not necessarily mean that tasks execute simultaneously on different CPU cores.

## 8.1 Why Concurrency?

Concurrency is useful when:

- Tasks wait for network responses.
- Multiple files need processing.
- Background work must continue.
- Applications handle multiple clients.
- Workloads contain independent operations.

### Example

Suppose three HTTP requests each take approximately two seconds.

Sequential execution may take roughly six seconds.

Concurrent execution may complete in roughly two seconds, excluding overhead and assuming requests overlap effectively.

This is an illustrative scenario, not a guaranteed performance result.

---

# 9. Concurrency vs Parallelism ⚡

These concepts are related but different.

## 9.1 Concurrency

Multiple tasks make progress during overlapping periods.

They may take turns executing on one CPU core.

## 9.2 Parallelism

Multiple tasks execute simultaneously, typically on different CPU cores or processors.

### Comparison

| Concurrency | Parallelism |
|---|---|
| Overlapping task progress | Simultaneous execution |
| Can work on one CPU core | Requires multiple execution resources for true simultaneous CPU execution |
| Useful for I/O workloads | Useful for CPU-heavy workloads |
| Focuses on task coordination | Focuses on simultaneous computation |

### Visual Difference

Concurrency:

```text
ONE CPU CORE

Task A: [A][A]     [A]
Task B:     [B][B]
Task C:         [C][C]
```

Parallelism:

```text
CPU CORE 1: [AAAAAA]

CPU CORE 2: [BBBBBB]

CPU CORE 3: [CCCCCC]
```

### Remember!

Concurrency and parallelism are not synonyms.

An application can be concurrent without executing tasks in parallel.

---

# 10. Threads in Python 🧵

A thread is a unit of execution within a process.

Multiple threads can exist within one process.

Threads share the process's memory space and resources.

Python provides the `threading` module.

## 10.1 Create a Thread

```python
import threading


def worker():

    print("Worker thread is running!")


thread = threading.Thread(
    target=worker
)

thread.start()

thread.join()

print("Main program finished.")
```

### Explanation

`threading.Thread()` creates a thread object.

`start()` begins execution of the thread.

`join()` waits for the thread to finish.

## 10.2 Multiple Threads

```python
import threading
import time


def task(name):

    print(f"{name} started")

    time.sleep(2)

    print(f"{name} completed")


threads = []

for number in range(3):

    thread = threading.Thread(
        target=task,
        args=(f"Task {number + 1}",)
    )

    threads.append(thread)

    thread.start()


for thread in threads:

    thread.join()


print("All tasks completed!")
```

Possible output:

```text
Task 1 started
Task 2 started
Task 3 started
Task 1 completed
Task 2 completed
Task 3 completed
All tasks completed!
```

The exact output ordering may vary.

### Why does this help?

The tasks spend time waiting.

While one thread waits, another can make progress.

Threads are particularly useful for many I/O-bound workloads.

---

# 11. Thread Synchronisation and Race Conditions ⚠️

Threads share memory.

This creates opportunities for coordination problems.

## 11.1 What Is a Race Condition?

A race condition occurs when the outcome depends on the timing or interleaving of operations.

Suppose two threads update the same shared counter.

```python
counter = 0
```

Both threads attempt to increment it.

An increment conceptually involves:

1. Read current value.
2. Add one.
3. Write updated value.

If operations interleave incorrectly, updates can be lost.

## 11.2 Using a Lock

Python provides `threading.Lock`.

Example:

```python
import threading

counter = 0

lock = threading.Lock()


def increment():

    global counter

    for _ in range(100000):

        with lock:

            counter += 1


threads = []

for _ in range(5):

    thread = threading.Thread(
        target=increment
    )

    threads.append(thread)

    thread.start()


for thread in threads:

    thread.join()


print("Final counter:", counter)
```

Expected result:

```text
Final counter: 500000
```

The lock ensures that only one thread at a time executes the protected critical section.

### Critical Section

A critical section is a part of code that accesses shared resources and requires coordinated access.

### Important

Locks can prevent race conditions, but incorrect lock usage can create deadlocks.

Avoid holding locks longer than necessary.

---

# 12. Threading, I/O-Bound and CPU-Bound Workloads 🧠

A common interview topic!

## 12.1 I/O-Bound Tasks

I/O-bound tasks spend significant time waiting for external operations.

Examples:

- HTTP requests.
- File operations.
- Database communication.
- Network downloads.

Threads can improve responsiveness and throughput for suitable I/O-bound workloads.

## 12.2 CPU-Bound Tasks

CPU-bound tasks spend significant time performing computations.

Examples:

- Large mathematical calculations.
- Image processing.
- Compression.
- Computational simulations.

For CPU-heavy pure Python code, threads may not provide the expected parallel speedup in ordinary GIL-enabled CPython builds.

Why?

Because of the Global Interpreter Lock.

---

# 13. Understanding the GIL 🔒

GIL stands for **Global Interpreter Lock**.

In traditional GIL-enabled CPython builds, the GIL ensures that only one thread at a time executes Python bytecode within a given interpreter.

This affects CPU-bound multithreaded Python code.

### Does this mean Python cannot use multiple CPU cores?

No!

Python can use multiple processes.

Also, native extensions may release the GIL while performing operations.

Modern CPython also has optional free-threaded builds beginning with Python 3.13, although compatibility and performance characteristics vary.

Therefore, avoid treating the GIL as an absolute property of every Python implementation or build.

### Practical guidance

| Workload | Common Choice |
|---|---|
| Many HTTP requests | Threading or asyncio |
| Waiting for file I/O | Threading |
| CPU-heavy Python calculations | Multiprocessing |
| Large computational workloads | Multiprocessing or specialised native libraries |
| Many asynchronous network connections | asyncio |

**Always benchmark your actual workload before choosing an execution model.** 🚀

---

# 14. Multiprocessing — Using Multiple Processes ⚡

A process is an independent running program with its own memory space and operating-system resources.

Python provides the `multiprocessing` module.

Unlike threads, separate processes can execute Python code in parallel on multiple CPU cores.

## 14.1 Basic Multiprocessing

```python
import multiprocessing
import os


def worker():

    print(
        "Worker process ID:",
        os.getpid()
    )


if __name__ == "__main__":

    process = multiprocessing.Process(
        target=worker
    )

    process.start()

    process.join()

    print("Main process completed.")
```

### Why the `__main__` Guard?

Some operating systems and process-start methods create new processes by importing the main module.

Without the guard, process creation may recursively happen.

Therefore, use:

```python
if __name__ == "__main__":
```

for multiprocessing entry points.

This is particularly important on Windows.

## 14.2 Multiple Processes

```python
import multiprocessing
import os


def worker(number):

    print(
        f"Task {number} running in PID {os.getpid()}"
    )


if __name__ == "__main__":

    processes = []

    for number in range(4):

        process = multiprocessing.Process(
            target=worker,
            args=(number,)
        )

        processes.append(process)

        process.start()


    for process in processes:

        process.join()


    print("All processes completed.")
```

Each worker executes in a separate process.

The operating system manages process scheduling.

## 14.3 Process vs Thread

| Feature | Thread | Process |
|---|---|---|
| Memory | Shared process memory | Separate process memory |
| Creation overhead | Generally lower | Generally higher |
| Communication | Shared memory and synchronisation | IPC mechanisms |
| CPU parallelism | Limited for Python bytecode in GIL-enabled CPython | Can execute in parallel |
| Failure isolation | Less isolated | More isolated |
| Resource usage | Usually lower | Usually higher |

### Important

Multiprocessing introduces communication and data-transfer overhead.

It is not automatically faster for every task.

---

# 15. Process Pools and Thread Pools with concurrent.futures 🏊

Creating every thread or process manually can become difficult.

Python provides `concurrent.futures` for a higher-level execution interface.

Two important classes:

- `ThreadPoolExecutor`.
- `ProcessPoolExecutor`.

## 15.1 ThreadPoolExecutor

```python
from concurrent.futures import ThreadPoolExecutor
import time


def download_task(number):

    print(f"Starting task {number}")

    time.sleep(2)

    return f"Task {number} completed"


with ThreadPoolExecutor(max_workers=3) as executor:

    results = executor.map(
        download_task,
        range(1, 6)
    )

    for result in results:

        print(result)
```

This executes tasks using a pool of worker threads.

The executor manages worker creation and task scheduling.

## 15.2 ProcessPoolExecutor

```python
from concurrent.futures import ProcessPoolExecutor


def calculate_square(number):

    return number * number


if __name__ == "__main__":

    numbers = range(1, 11)

    with ProcessPoolExecutor(max_workers=4) as executor:

        results = executor.map(
            calculate_square,
            numbers
        )

        print(list(results))
```

Output:

```text
[1, 4, 9, 16, 25, 36, 49, 64, 81, 100]
```

### Important

Functions and arguments passed to process pools generally need to be picklable.

The main module should be safely importable by worker processes.

---

# 16. Asynchronous Programming with asyncio ⚡

Now let's explore another important programming model.

Asynchronous programming allows a program to manage operations that may spend time waiting without blocking the entire event loop.

Python provides `asyncio`.

It is especially useful for I/O-bound workloads involving many concurrent operations.

## 16.1 What Is async?

Python uses two important keywords:

```python
async
await
```

An `async def` function defines a coroutine function.

Calling it creates a coroutine object.

`await` suspends the current coroutine until the awaited operation can provide a result.

## 16.2 Basic Async Example

```python
import asyncio


async def task():

    print("Task started")

    await asyncio.sleep(2)

    print("Task completed")


async def main():

    await task()


asyncio.run(main())
```

### Explanation

`async def` defines a coroutine.

`asyncio.sleep()` suspends the coroutine without blocking the event loop like `time.sleep()` would.

`asyncio.run()` runs the top-level coroutine.

## 16.3 Multiple Async Tasks

```python
import asyncio


async def worker(name):

    print(f"{name} started")

    await asyncio.sleep(2)

    print(f"{name} completed")


async def main():

    await asyncio.gather(
        worker("Task 1"),
        worker("Task 2"),
        worker("Task 3")
    )


asyncio.run(main())
```

The tasks can overlap while waiting.

This is concurrency, not necessarily CPU parallelism.

## 16.4 Blocking vs Non-Blocking Operations

Blocking:

```python
import time

time.sleep(2)
```

This blocks the current thread.

Asynchronous:

```python
import asyncio

await asyncio.sleep(2)
```

This suspends the current coroutine and allows the event loop to run other tasks.

### Important

Calling a blocking function directly inside an async function can block the event loop.

For blocking I/O operations, use an appropriate asynchronous library or offload the blocking operation to a thread.

---

# 17. Choosing Between Threading, Multiprocessing and asyncio 🧭

Let's simplify the decision.

| Requirement | Suitable Starting Point |
|---|---|
| Multiple network requests | Threading or asyncio |
| File I/O operations | Threading or asyncio-compatible APIs |
| CPU-heavy pure Python computation | Multiprocessing |
| Many concurrent network connections | asyncio |
| Simple independent background tasks | ThreadPoolExecutor |
| CPU-bound worker pool | ProcessPoolExecutor |

### Example decision

Suppose your application needs to download 100 web pages.

An I/O-oriented concurrency approach may help.

Suppose it needs to calculate complex numerical results across millions of records.

Multiprocessing or specialised numerical libraries may be more appropriate.

**Do not choose a concurrency model just because it sounds advanced. Choose it because the workload needs it.** 🧠

---

# 18. Background Tasks and Task Management 🛠️

Sometimes a user-facing application should not wait for a long operation to complete.

Example:

A user uploads a document.

The application needs to:

1. Validate the document.
2. Extract text.
3. Generate a summary.
4. Store the result.
5. Send a notification.

Instead of performing everything synchronously during the request, some work can be handled asynchronously or by background workers.

A simplified architecture:

```text
        CLIENT
           |
           v
        API SERVER
           |
           v
       TASK QUEUE
           |
           v
      BACKGROUND WORKER
           |
           v
       PROCESS DOCUMENT
           |
           v
        SAVE RESULT
           |
           v
       NOTIFY CLIENT
```

Production systems may use dedicated job queues and worker systems.

Examples include Celery and RQ.

These are third-party technologies, not Python standard-library modules.

---

# 19. Race Conditions, Deadlocks and Synchronisation ⚠️

Concurrency introduces coordination problems.

Let's understand two important failures.

## 19.1 Race Condition

A race condition occurs when the result depends on the timing or interleaving of operations.

Example:

Two threads update the same bank balance.

Without proper coordination, one update may overwrite another.

Solutions include:

- Locks.
- Atomic operations.
- Database transactions.
- Message queues.
- Carefully designed ownership of shared state.

## 19.2 Deadlock

A deadlock occurs when tasks wait indefinitely for resources held by one another.

Example:

```text
Thread A holds Lock 1
Thread B holds Lock 2

Thread A waits for Lock 2
Thread B waits for Lock 1
```

Neither thread can continue.

### Deadlock Prevention

- Acquire locks in a consistent order.
- Avoid unnecessary nested locks.
- Keep critical sections short.
- Use timeouts where appropriate.
- Avoid holding locks while waiting for unrelated operations.

## 19.3 Thread-Safe Queues

Python provides `queue.Queue` for synchronised communication between threads.

Example:

```python
import threading
import queue


tasks = queue.Queue()


def producer():

    for number in range(5):

        tasks.put(number)

    tasks.put(None)


def consumer():

    while True:

        item = tasks.get()

        try:

            if item is None:
                break

            print("Processing:", item)

        finally:

            tasks.task_done()


producer_thread = threading.Thread(
    target=producer
)

consumer_thread = threading.Thread(
    target=consumer
)

producer_thread.start()
consumer_thread.start()

producer_thread.join()
consumer_thread.join()
```

A queue provides a safer communication mechanism than manually coordinating many shared variables.

This example uses a sentinel value to tell the consumer to stop.

---

# 20. Logging and Monitoring Automation 📊

Automation scripts should produce useful operational information.

A script that silently fails is difficult to maintain.

Python's `logging` module helps record events.

Example:

```python
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)

logging.info("Automation started")

logging.warning("Disk usage is increasing")

logging.error("Backup operation failed")
```

### Common Logging Levels

| Level | Purpose |
|---|---|
| DEBUG | Detailed diagnostic information |
| INFO | Normal operational events |
| WARNING | Unexpected but recoverable conditions |
| ERROR | An operation failed |
| CRITICAL | Serious failure |

### Production logging should consider

- Log rotation.
- Structured logging.
- Sensitive-data redaction.
- Log retention.
- Monitoring integration.
- Failure alerts.

Never log passwords, tokens or private credentials.

---

# 21. Industry Reality Check 🏢🔥

## Scenario: The Daily Backup System Failed

**This is a hypothetical engineering simulation, not a claim about a real organisation.**

Imagine a company has an automated backup script.

It should copy important application data every night.

One morning, the team discovers that the latest backup is missing.

The director calls an emergency meeting.

😂 "Backup script toh chal raha tha, phir backup gaya kahan?"

A good engineer does not simply rerun the script.

Let's investigate.

## Step 1 — Verify Scheduler Execution

Did the operating-system scheduler execute the script?

Check:

- Task Scheduler history on Windows.
- Cron logs or systemd timer status on Linux.
- Execution timestamp.
- Exit code.

## Step 2 — Verify Python Environment

Was the correct Python interpreter used?

A scheduled task may run with a different environment from the interactive terminal.

Check:

```python
import sys

print(sys.executable)
print(sys.version)
```

## Step 3 — Verify Paths

Relative paths depend on the current working directory.

A scheduled process may start from a different directory.

Use absolute paths or paths derived from a known application location.

```python
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent

backup_dir = BASE_DIR / "backups"
```

## Step 4 — Check Permissions

Does the scheduled process have permission to:

- Read source files?
- Create backup directories?
- Write backup files?
- Access network storage?

## Step 5 — Check Disk Space

Could the destination storage be full?

Inspect disk usage.

## Step 6 — Inspect Logs

Check:

- Start time.
- Files processed.
- Files skipped.
- Exceptions.
- Completion status.

## Step 7 — Verify Backup Integrity

A backup operation is not successful merely because a file exists.

Verify:

- File size.
- Expected content.
- Checksums where appropriate.
- Restore procedure.
- Backup retention policy.

## Root-Cause Matrix

| Layer | Possible Problem | Investigation |
|---|---|---|
| Scheduler | Job never executed | Scheduler logs |
| Python environment | Wrong interpreter | `sys.executable` |
| Paths | Incorrect working directory | Absolute paths |
| Permissions | Write denied | Filesystem permissions |
| Storage | Disk full | Disk usage |
| Script | Unhandled exception | Application logs |
| Backup | Corrupt or incomplete copy | Restore test |

### Engineering Lesson

Automation is not complete when a script runs.

It is complete when the intended outcome is verified, failures are observable and recovery is possible. 🔥

---

# 22. Practical Project 1 — Automatic File Organiser 📁

Let's build an actual automation utility.

### Objective

Organise files into folders based on their extensions.

Example:

```text
Downloads/
│
├── image.png
├── notes.pdf
├── report.docx
├── music.mp3
└── script.py
```

After execution:

```text
Downloads/
│
├── Images/
│   └── image.png
│
├── Documents/
│   ├── notes.pdf
│   └── report.docx
│
├── Audio/
│   └── music.mp3
│
└── Python/
    └── script.py
```

### Implementation

```python
from pathlib import Path
import shutil


CATEGORY_MAP = {

    "Images": {
        ".png",
        ".jpg",
        ".jpeg",
        ".gif",
        ".webp"
    },

    "Documents": {
        ".pdf",
        ".docx",
        ".txt",
        ".md"
    },

    "Audio": {
        ".mp3",
        ".wav",
        ".flac"
    },

    "Python": {
        ".py"
    },

    "Archives": {
        ".zip",
        ".7z",
        ".tar",
        ".gz"
    }

}


def get_category(extension):

    for category, extensions in CATEGORY_MAP.items():

        if extension.lower() in extensions:

            return category

    return "Others"


def organise_files(directory):

    root = Path(directory).resolve()

    if not root.is_dir():

        raise NotADirectoryError(root)

    for file_path in root.iterdir():

        if not file_path.is_file():

            continue

        category = get_category(
            file_path.suffix
        )

        destination_dir = root / category

        destination_dir.mkdir(
            exist_ok=True
        )

        destination = destination_dir / file_path.name

        if destination.exists():

            print("Skipping existing file:", file_path.name)

            continue

        shutil.move(
            str(file_path),
            str(destination)
        )

        print(
            f"Moved {file_path.name} -> {category}"
        )


if __name__ == "__main__":

    target = input(
        "Enter directory path: "
    ).strip()

    organise_files(target)
```

### Important Safety Notes

- Test on a temporary directory first.
- Do not run against important directories without reviewing the result.
- The script skips files when the destination name already exists.
- Production implementations should include dry-run mode and collision handling.

---

# 23. Practical Project 2 — System Information Reporter 🖥️

Let's create a simple system information tool.

```python
import platform
import os
import sys
from pathlib import Path


def system_report():

    print("\nSYSTEM INFORMATION")
    print("-" * 40)

    print("Operating System:", platform.system())

    print("Platform:", platform.platform())

    print("Machine:", platform.machine())

    print("Processor:", platform.processor())

    print("Python Version:", sys.version)

    print("Python Executable:", sys.executable)

    print("CPU Count:", os.cpu_count())

    print("Current Directory:", Path.cwd())


if __name__ == "__main__":

    system_report()
```

This tool is useful for:

- Debugging environment differences.
- Collecting basic system information.
- Automation diagnostics.
- Support reports.

It does not provide detailed CPU utilisation, memory usage or hardware inventory.

Those require additional platform-specific interfaces or libraries.

---

# 24. Practical Project 3 — Concurrent Website Health Checker 🌐

Now let's combine networking and concurrency.

Suppose you need to check multiple websites.

Sequential requests may spend a lot of time waiting.

A thread pool can overlap the waiting periods.

Install:

```bash
python -m pip install requests
```

Implementation:

```python
from concurrent.futures import ThreadPoolExecutor
import requests
import time


URLS = [

    "https://example.com",

    "https://python.org",

    "https://github.com"

]


def check_website(url):

    start = time.perf_counter()

    try:

        response = requests.get(
            url,
            timeout=10
        )

        duration = (
            time.perf_counter() - start
        ) * 1000

        return {

            "url": url,

            "status": response.status_code,

            "duration_ms": round(duration, 2)

        }

    except requests.exceptions.RequestException as error:

        return {

            "url": url,

            "error": str(error)

        }


def main():

    with ThreadPoolExecutor(
        max_workers=3
    ) as executor:

        results = executor.map(
            check_website,
            URLS
        )

        for result in results:

            print(result)


if __name__ == "__main__":

    main()
```

### What happened?

- Three URLs were supplied.
- A thread pool handled the requests.
- Network waiting overlapped.
- Results were collected.
- Failures were represented as result dictionaries.

This is an example of I/O-bound concurrency.

The exact performance depends on network conditions and destination behaviour.

---

# 25. Practical Project 4 — Automated Backup Utility 💾

Let's create a simple backup utility.

```python
from pathlib import Path
from datetime import datetime
import shutil


def create_backup(source, destination):

    source_path = Path(source).resolve()

    destination_path = Path(destination).resolve()

    if not source_path.is_dir():

        raise NotADirectoryError(source_path)

    destination_path.mkdir(
        parents=True,
        exist_ok=True
    )

    timestamp = datetime.now().strftime(
        "%Y%m%d_%H%M%S"
    )

    backup_name = (
        f"{source_path.name}_backup_{timestamp}"
    )

    backup_path = destination_path / backup_name

    shutil.copytree(
        source_path,
        backup_path
    )

    print("Backup created:", backup_path)


if __name__ == "__main__":

    source = input(
        "Source directory: "
    ).strip()

    destination = input(
        "Backup directory: "
    ).strip()

    create_backup(
        source,
        destination
    )
```

### Engineering improvements

A production backup utility should include:

- Backup verification.
- Checksums.
- Retention rules.
- Exclusion patterns.
- Atomic destination handling.
- Failure recovery.
- Monitoring.
- Restore testing.
- Encryption where appropriate.

**Remember:** A backup is useful only when it can actually be restored. 🔥

---

# 26. Performance and Engineering Trade-offs ⚖️

| Technique | Advantage | Trade-off |
|---|---|---|
| Threading | Useful for I/O concurrency | Shared-state coordination |
| Multiprocessing | CPU parallelism | Process and communication overhead |
| asyncio | Efficient asynchronous I/O | Requires async-compatible operations |
| Subprocess | Runs external programs | Process lifecycle management |
| Automation scheduler | Repeated execution | Failure monitoring and scheduling complexity |
| File batching | Efficient bulk processing | Memory and recovery considerations |
| Logging | Better observability | Storage and operational overhead |
| Locking | Protects shared state | Contention and deadlock risk |

### Professional engineering rule

Choose a solution based on:

- Workload type.
- Latency requirements.
- CPU utilisation.
- Memory usage.
- Reliability requirements.
- Failure recovery.
- Complexity.

Do not introduce multiprocessing just to make a project look advanced. 😂

---

# 27. AKTU Examination Preparation 🎓

## 27.1 Important Definitions

**Automation:** Use of software to perform tasks with minimal manual intervention.

**Concurrency:** Management of multiple tasks whose execution overlaps in time.

**Parallelism:** Simultaneous execution of multiple operations.

**Thread:** A unit of execution within a process.

**Process:** An independent running program with its own memory space and operating-system resources.

**Race Condition:** A situation in which the outcome depends on the timing or interleaving of concurrent operations.

**Deadlock:** A situation in which tasks wait indefinitely for resources held by one another.

**GIL:** Global Interpreter Lock, which in traditional GIL-enabled CPython builds limits simultaneous execution of Python bytecode to one thread per interpreter.

**Asynchronous Programming:** A programming model in which operations can suspend and resume without blocking the entire execution environment.

**Subprocess:** A child process started by another process to execute an external command or program.

## 27.2 Important AKTU Questions

### Short Answer Questions

1. Define automation.
2. What is the purpose of the `os` module?
3. What is pathlib?
4. Define subprocess.
5. What is concurrency?
6. Differentiate between concurrency and parallelism.
7. Define thread.
8. Define process.
9. What is GIL?
10. What is a race condition?
11. Define deadlock.
12. What is asynchronous programming?

### Long Answer Questions

1. Explain Python operating system interaction.
2. Explain file automation using pathlib and shutil.
3. Explain subprocess management.
4. Explain concurrency and parallelism with diagrams.
5. Differentiate between threads and processes.
6. Explain the GIL and its effect on multithreading.
7. Explain multiprocessing in Python.
8. Explain asynchronous programming using asyncio.
9. Explain race conditions and synchronisation.
10. Explain automation with practical examples.

### Programming Questions

1. Write a Python program to organise files by extension.
2. Write a Python program to execute an external command.
3. Implement multithreading.
4. Implement multiprocessing.
5. Write an asyncio program.
6. Build a system information reporter.
7. Develop a website health checker.

---

# 28. Interview Preparation 💼

### Q1. What is automation?

Automation is the use of software to execute repetitive or predefined tasks with minimal manual intervention.

### Q2. What is concurrency?

Concurrency is the ability to manage multiple tasks whose execution overlaps in time.

### Q3. What is parallelism?

Parallelism is the simultaneous execution of multiple operations using separate execution resources.

### Q4. What is the difference between a thread and a process?

Threads share process memory and resources.

Processes have separate memory spaces and communicate through inter-process communication mechanisms.

### Q5. What is the GIL?

The GIL is a lock used by traditional GIL-enabled CPython builds to control simultaneous execution of Python bytecode within an interpreter.

### Q6. Why is threading useful for I/O-bound workloads?

Because a thread waiting for I/O can allow other threads to make progress.

### Q7. Why is multiprocessing useful for CPU-bound workloads?

Separate processes can execute Python code in parallel across multiple CPU cores.

### Q8. What is asyncio?

`asyncio` is Python's standard-library framework for asynchronous programming, especially useful for I/O-bound concurrent applications.

### Q9. What is a race condition?

A race condition occurs when the result depends on the timing or interleaving of concurrent operations.

### Q10. What is a deadlock?

A deadlock occurs when tasks wait indefinitely for resources held by one another.

### Q11. What is the purpose of `join()`?

It waits for a thread or process to finish.

### Q12. Why should `shell=True` be avoided with untrusted input?

Because constructing shell commands from untrusted input can introduce command-injection vulnerabilities.

### Q13. What is the purpose of `pathlib`?

It provides an object-oriented interface for filesystem paths.

### Q14. What is the difference between `time.sleep()` and `asyncio.sleep()`?

`time.sleep()` blocks the current thread.

`asyncio.sleep()` suspends the current coroutine while allowing the event loop to execute other tasks.

### Q15. Does concurrency always improve performance?

No. Scheduling overhead, contention, workload type and coordination costs can reduce performance.

---

# 29. Multiple Choice Questions 📝

**Q1. Which Python module provides operating system interfaces?**

A. os  
B. json  
C. random  
D. math  

**Answer:** A

**Q2. Which module provides object-oriented filesystem paths?**

A. shutil  
B. pathlib  
C. socket  
D. logging  

**Answer:** B

**Q3. Which module executes external commands?**

A. subprocess  
B. pathlib  
C. datetime  
D. collections  

**Answer:** A

**Q4. What does concurrency mean?**

A. Only one task exists  
B. Multiple tasks make progress during overlapping periods  
C. Every task must use a separate CPU  
D. No task can wait  

**Answer:** B

**Q5. Which module provides Python threading?**

A. process  
B. threading  
C. async  
D. os  

**Answer:** B

**Q6. Which module supports multiprocessing?**

A. multiprocessing  
B. pathlib  
C. json  
D. sqlite3  

**Answer:** A

**Q7. Which keyword is used to define a coroutine function?**

A. thread  
B. async  
C. await  
D. process  

**Answer:** B

**Q8. What does `join()` do?**

A. Creates a database  
B. Waits for execution to finish  
C. Deletes a thread  
D. Starts a process  

**Answer:** B

**Q9. Which object protects a critical section?**

A. Lock  
B. List  
C. Dictionary  
D. String  

**Answer:** A

**Q10. Which module provides ThreadPoolExecutor?**

A. threading  
B. concurrent.futures  
C. multiprocessing  
D. asyncio  

**Answer:** B

---

# 30. Engineering Challenges 🧩

## Beginner

1. Print the current working directory.
2. List files in a directory.
3. Create nested directories.
4. Rename a file.
5. Copy a directory.
6. Read environment variables.
7. Execute a Python subprocess.

## Intermediate

1. Build an automatic file organiser.
2. Create a backup utility.
3. Implement a multithreaded website checker.
4. Build a system information reporter.
5. Implement a producer-consumer queue.
6. Write an asyncio program.

## Advanced

1. Build a concurrent log processor.
2. Develop a multi-process image processing pipeline.
3. Create a scheduled backup system with verification.
4. Build a background task execution service.
5. Implement a thread-safe task queue.
6. Compare threading, multiprocessing and asyncio through benchmarking.

---

# 31. Career Connection — Automation and Systems Engineering 🚀

Automation and concurrency are widely used across software engineering.

| Domain | Practical Usage |
|---|---|
| DevOps | Build and deployment automation |
| Linux Systems | Shell and system automation |
| Backend Engineering | Background task execution |
| Data Engineering | Parallel data processing |
| Cybersecurity | Log analysis and monitoring |
| Android Engineering | Build automation and tooling |
| Cloud Computing | Job execution and service orchestration |
| AI Engineering | Data pipelines and workload management |

### Connection to Linux and Android Engineering

For systems engineering, automation is especially useful.

You may eventually automate:

- Android build workflows.
- AOSP environment checks.
- Device log collection.
- Test execution.
- APK analysis pipelines.
- Kernel build tasks.
- ROM packaging.
- Repository validation.

Concurrency is useful when tools need to process multiple files, devices or independent tasks.

### Career Progression

```text
Python Scripting
       |
       v
OS Interaction
       |
       v
Automation
       |
       v
Concurrency
       |
       v
Linux System Programming
       |
       v
Build & Test Infrastructure
       |
       v
Android / AOSP Engineering
```

**The ability to automate your own engineering workflow is a major productivity advantage.** 💻🔥

---

# 32. Chapter Completion Checklist ✅

## Conceptual Understanding

- [ ] Define automation.
- [ ] Explain OS interaction.
- [ ] Understand `os`.
- [ ] Understand `pathlib`.
- [ ] Understand `shutil`.
- [ ] Explain subprocess management.
- [ ] Understand scheduling.
- [ ] Differentiate concurrency and parallelism.
- [ ] Explain threads and processes.
- [ ] Understand the GIL.
- [ ] Explain race conditions.
- [ ] Explain deadlocks.
- [ ] Understand synchronisation.
- [ ] Understand asyncio.
- [ ] Choose an appropriate concurrency model.

## Python Implementation

- [ ] Organise files automatically.
- [ ] Create directory structures.
- [ ] Execute external commands.
- [ ] Read environment variables.
- [ ] Implement threads.
- [ ] Implement multiprocessing.
- [ ] Use ThreadPoolExecutor.
- [ ] Use ProcessPoolExecutor.
- [ ] Write asynchronous functions.
- [ ] Use locks and queues.
- [ ] Implement automated backups.
- [ ] Build a concurrent health checker.

---

# 33. Final Revision — The Complete Engineering Picture 🧠

Let's connect the entire chapter.

Imagine a Python-based system monitoring application.

It needs to:

1. Read system information.
2. Check network availability.
3. Collect log files.
4. Process multiple files.
5. Execute background tasks.
6. Generate reports.
7. Save results.

A simplified architecture:

```text
        PYTHON APPLICATION
                 |
                 v
          SYSTEM INTERACTION
                 |
                 v
           FILE AUTOMATION
                 |
                 v
           TASK SCHEDULER
                 |
                 v
         CONCURRENCY MANAGER
                 |
          +------+------+
          |             |
          v             v
       THREADS       PROCESSES
          |             |
          +------+------+
                 |
                 v
           RESULT PROCESSING
                 |
                 v
             LOGGING
                 |
                 v
             REPORTING
```

Each component has a distinct responsibility.

- `os` and `pathlib` interact with the filesystem.
- `shutil` performs high-level file operations.
- `subprocess` executes external programs.
- Threads handle suitable I/O concurrency.
- Processes enable CPU parallelism.
- `asyncio` supports asynchronous I/O.
- Synchronisation protects shared state.
- Logging makes operations observable.

**This is how Python becomes an engineering automation tool rather than just a scripting language.** 🤖🔥

---

# 34. References & Further Learning 📚

1. Python `os` Documentation:  
   https://docs.python.org/3/library/os.html

2. Python `pathlib` Documentation:  
   https://docs.python.org/3/library/pathlib.html

3. Python `shutil` Documentation:  
   https://docs.python.org/3/library/shutil.html

4. Python `subprocess` Documentation:  
   https://docs.python.org/3/library/subprocess.html

5. Python `threading` Documentation:  
   https://docs.python.org/3/library/threading.html

6. Python `multiprocessing` Documentation:  
   https://docs.python.org/3/library/multiprocessing.html

7. Python `concurrent.futures` Documentation:  
   https://docs.python.org/3/library/concurrent.futures.html

8. Python `asyncio` Documentation:  
   https://docs.python.org/3/library/asyncio.html

9. Python `queue` Documentation:  
   https://docs.python.org/3/library/queue.html

10. Python `logging` Documentation:  
    https://docs.python.org/3/library/logging.html

11. Python Free-Threading Documentation:  
    https://docs.python.org/3/howto/free-threading-python.html

---

# 🎉 CHAPTER 38 COMPLETED!

ARE BHAI! 😂🔥 Aaj Python ne proper promotion le liya!

Pehle Python variables aur functions handle kar raha tha.

Ab Python:

- Files organise kar sakta hai. 📁
- System commands execute kar sakta hai. 🖥️
- Automated backups bana sakta hai. 💾
- Background tasks manage kar sakta hai. ⚙️
- Threads execute kar sakta hai. 🧵
- Multiple processes manage kar sakta hai. 🚀
- Asynchronous tasks coordinate kar sakta hai. ⚡
- Shared resources synchronise kar sakta hai. 🔐

Aur ek baat yaad rakhna:

**Concurrency ka matlab zyada code likhna nahi; correct workload ke liye correct execution model choose karna hai.** 🧠

## NEXT CHAPTER — CHAPTER 39: Beginner-to-Intermediate Project Laboratory 🧪

Ab theory ko projects mein convert karne ka time aa gaya hai! 😎

Is chapter mein hum multiple concepts combine karke practical Python projects develop karenge.

- Project architecture.
- Requirements analysis.
- Modular code organisation.
- Input validation.
- File and database integration.
- API integration.
- Testing.
- Debugging.
- Documentation.
- Git and project presentation.

**Meeting adjourned! Automation successful, background tasks completed, aur Python ko overtime bhi nahi dena pada!** 😂🤖🔥
