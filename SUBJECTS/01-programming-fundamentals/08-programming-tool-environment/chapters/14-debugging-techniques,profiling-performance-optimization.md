# 🐛 Chapter 14 — Debugging Techniques, Profiling & Performance Optimization

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 14  
**Level:** Beginner → Intermediate → Advanced Engineering Practice  
**Career Connection:** C/C++, Python, Linux, Android, AOSP, Systems Engineering & GSoC

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- 🧠 Understand debugging and its importance.
- 🔍 Differentiate errors, defects and runtime failures.
- 🐛 Understand common categories of software bugs.
- ⚙️ Apply systematic debugging techniques.
- 💻 Use breakpoints, stepping and watch expressions.
- 🔬 Debug C/C++ applications using GDB.
- 🪟 Understand debugging on Windows.
- 🐍 Debug Python applications.
- 📜 Understand JavaScript debugging.
- 📱 Understand Android debugging using ADB and Logcat.
- 🧵 Understand stack traces and call stacks.
- 🧠 Understand memory-related defects.
- 🚨 Detect segmentation faults and invalid memory access.
- 📊 Understand profiling and performance measurement.
- ⚡ Identify CPU and memory bottlenecks.
- 🔧 Understand algorithmic and system-level optimization.
- 🧪 Use sanitizers and memory-analysis tools.
- 🔄 Understand regression debugging.
- 🏗️ Develop a professional debugging workflow.

---

# 🧠 2. What Is Debugging?

Imagine you write a program that calculates the average of three numbers.

```cpp
#include <iostream>

int main() {
    int a = 10;
    int b = 20;
    int c = 30;

    int average = a + b + c / 3;

    std::cout << average;

    return 0;
}
```

Expected output:

```text
20
```

Actual output:

```text
40
```

The program compiles successfully and executes without crashing, but the result is incorrect.

This is a logical bug.

You must investigate why the program produces the wrong result.

That investigation is called debugging.

## 2.1 Definition

**Debugging** is the systematic process of identifying, analyzing, locating and correcting defects in software.

It involves understanding:

1. What should happen?
2. What actually happened?
3. Under what conditions does the problem occur?
4. Where does the incorrect behavior originate?
5. Why does the defect occur?
6. How can it be corrected?
7. How can we verify the correction?

## 2.2 Correct the Example

Original:

```cpp
int average = a + b + c / 3;
```

Correct:

```cpp
int average = (a + b + c) / 3;
```

Why?

Operator precedence means division is performed before addition.

Original expression:

\[
10+20+\frac{30}{3}
\]

\[
=10+20+10=40
\]

Correct expression:

\[
\frac{10+20+30}{3}
\]

\[
=\frac{60}{3}=20
\]

### 💡 Engineering Principle

**Do not fix a bug until you understand its root cause.**

Changing code randomly may hide the symptom without solving the actual problem.

---

# 🔬 3. Error, Bug, Defect and Root Cause

These terms are related to debugging.

| Term | Meaning |
|---|---|
| Error | Human mistake |
| Defect | Flaw in source code or software design |
| Bug | Informal name for a software defect |
| Failure | Observable incorrect behavior |
| Root Cause | Underlying reason responsible for the defect |

### Example

Suppose a developer writes:

```cpp
int calculateArea(int length, int width) {
    return length + width;
}
```

The intended formula is:

\[
Area=Length\times Width
\]

But the developer uses addition.

- Human mistake: Incorrect formula selected.
- Defect: Addition used instead of multiplication.
- Failure: Application reports the wrong area.
- Root cause: Incorrect implementation of the area formula.

## 3.1 Symptom vs Root Cause

Suppose an Android application crashes when opening a profile.

The visible symptom is:

```text
Application has stopped
```

But the root cause could be:

- Null pointer dereference.
- Database exception.
- Invalid API response.
- Incorrect lifecycle handling.
- Memory corruption.
- Threading problem.

A good engineer investigates the underlying cause instead of assuming the crash message explains everything.

---

# 🐛 4. Types of Software Bugs

Understanding bug categories helps narrow down the debugging process.

## 4.1 Syntax Errors

These occur when source code violates language syntax.

Example:

```cpp
int main() {
    std::cout << "Hello"
    return 0;
}
```

The missing semicolon produces a compilation error.

## 4.2 Logical Errors

The program executes but produces incorrect results.

Example:

```cpp
int square(int n) {
    return n + n;
}
```

Expected:

\[
Square(n)=n\times n
\]

Actual implementation:

\[
n+n
\]

## 4.3 Runtime Errors

These occur during program execution.

Examples:

- Division by zero.
- Invalid memory access.
- File-not-found exceptions.
- Failed resource access.

## 4.4 Memory Errors

Memory-related bugs include:

- Buffer overflow.
- Use-after-free.
- Double free.
- Memory leaks.
- Invalid pointer access.
- Uninitialized memory usage.

## 4.5 Concurrency Bugs

These occur when multiple threads or processes interact incorrectly.

Examples:

- Race conditions.
- Deadlocks.
- Data races.
- Synchronization failures.

## 4.6 Integration Bugs

These occur when components do not work correctly together.

Example:

A frontend expects:

```json
{
  "user_id": 10
}
```

But the backend returns:

```json
{
  "id": 10
}
```

The frontend may fail because the expected field is missing.

## 4.7 Performance Bugs

These occur when software consumes excessive resources or responds too slowly.

Examples:

- Inefficient algorithms.
- Excessive database queries.
- Memory growth.
- Unnecessary network requests.
- Blocking operations.

### Comparison

| Bug Type | Example |
|---|---|
| Syntax | Missing semicolon |
| Logical | Incorrect calculation |
| Runtime | Invalid operation |
| Memory | Use-after-free |
| Concurrency | Race condition |
| Integration | API mismatch |
| Performance | Slow algorithm |

---

# 🔍 5. The Professional Debugging Workflow

A professional engineer does not randomly edit code.

Debugging follows a systematic process.

## 5.1 Step 1 — Reproduce the Problem

Before fixing anything, reproduce the failure.

Example:

```text
Application crashes when opening profile.
```

Try to identify:

- Which action triggers it?
- Does it happen every time?
- Does it happen only with certain accounts?
- Does it happen only on one device?
- Does it happen after a network failure?

A bug that cannot be reproduced is harder to diagnose.

## 5.2 Step 2 — Collect Evidence

Collect relevant information:

- Error messages.
- Logs.
- Stack traces.
- Input values.
- Environment details.
- Recent code changes.
- Operating system information.

Do not immediately assume the first error message represents the root cause.

## 5.3 Step 3 — Narrow Down the Problem

Reduce the area of investigation.

For example:

```text
Frontend
   |
   v
API Client
   |
   v
Backend
   |
   v
Database
```

If the API returns correct data but the frontend crashes, investigate the frontend processing path.

## 5.4 Step 4 — Form a Hypothesis

Example:

> The application crashes because the profile response contains a null username.

This is a hypothesis, not yet a confirmed cause.

## 5.5 Step 5 — Test the Hypothesis

Inspect the response.

Add a controlled test.

Use a breakpoint.

Check the value.

## 5.6 Step 6 — Fix the Root Cause

Implement a correction that addresses the actual defect.

## 5.7 Step 7 — Verify the Fix

Reproduce the original scenario.

Confirm that the failure no longer occurs.

## 5.8 Step 8 — Run Regression Tests

Ensure that the correction did not break other functionality.

### Complete Workflow

```text
          Bug Report
              |
              v
      Reproduce Failure
              |
              v
       Collect Evidence
              |
              v
       Narrow the Scope
              |
              v
       Form Hypothesis
              |
              v
        Test Hypothesis
              |
              v
        Fix Root Cause
              |
              v
       Run Regression Tests
              |
              v
       Verify the Result
              |
              v
        Document Findings
```

---

# 💻 6. Debugging Techniques

Different problems require different debugging methods.

## 6.1 Print Debugging

Print debugging means inserting output statements to inspect program values.

Example:

```cpp
#include <iostream>

int main() {
    int a = 10;
    int b = 20;

    int result = a + b;

    std::cout << "a = " << a << '\n';
    std::cout << "b = " << b << '\n';
    std::cout << "result = " << result << '\n';

    return 0;
}
```

Advantages:

- Simple.
- Easy to understand.
- Useful for quick investigation.

Disadvantages:

- Can clutter code.
- May change timing in concurrent programs.
- Can expose sensitive information if logs are not controlled.
- Does not provide the full context of program execution.

## 6.2 Breakpoint Debugging

A breakpoint tells a debugger to pause execution at a particular location.

Example:

```cpp
int add(int a, int b) {
    int result = a + b; // Breakpoint here
    return result;
}
```

When execution reaches that line, the debugger pauses.

You can inspect:

- Variable values.
- Function arguments.
- Call stack.
- Current execution location.

## 6.3 Step Into

Step Into enters the function being called.

Example:

```cpp
int result = add(10, 20);
```

If you step into `add()`, the debugger moves into the function implementation.

## 6.4 Step Over

Step Over executes the current function call without entering its implementation.

## 6.5 Step Out

Step Out continues execution until the current function returns.

## 6.6 Watch Expressions

A watch expression allows you to monitor the value of an expression or variable.

Example:

```cpp
int total = price * quantity;
```

You could watch:

```text
price
quantity
total
```

## 6.7 Conditional Breakpoints

A conditional breakpoint pauses execution only when a specified condition becomes true.

Example:

```cpp
if (count == 1000) {
    // Investigate
}
```

You can configure a breakpoint with:

```text
count == 1000
```

This is useful when a loop executes thousands of times.

---

# 🔬 7. GDB — GNU Debugger

GDB is a powerful debugger commonly used for C and C++ applications on Linux.

It allows you to:

- Start programs.
- Pause execution.
- Set breakpoints.
- Step through code.
- Inspect variables.
- Examine memory.
- Inspect the call stack.
- Investigate crashes.

## 7.1 Install GDB

Arch Linux:

```bash
sudo pacman -S gdb
```

Check version:

```bash
gdb --version
```

## 7.2 Create a Debugging Program

Create `main.cpp`:

```cpp
#include <iostream>

int calculate(int a, int b) {
    int result = a + b;
    return result;
}

int main() {
    int x = 10;
    int y = 20;

    int answer = calculate(x, y);

    std::cout << "Result: " << answer << '\n';

    return 0;
}
```

## 7.3 Compile with Debugging Information

```bash
g++ -g -O0 -Wall -Wextra main.cpp -o app
```

Important options:

| Option | Purpose |
|---|---|
| `-g` | Generates debugging information |
| `-O0` | Disables optimization |
| `-Wall` | Enables common warnings |
| `-Wextra` | Enables additional warnings |

Why use `-O0`?

Compiler optimizations may rearrange or eliminate operations, making source-level debugging more difficult.

For initial debugging, unoptimized builds are often easier to inspect.

## 7.4 Start GDB

```bash
gdb ./app
```

You enter the GDB interface.

## 7.5 Set a Breakpoint

```gdb
break main
```

Or:

```gdb
break main.cpp:10
```

## 7.6 Start Execution

```gdb
run
```

The debugger stops at the configured breakpoint.

## 7.7 Execute One Line

```gdb
next
```

## 7.8 Enter a Function

```gdb
step
```

## 7.9 Continue Execution

```gdb
continue
```

## 7.10 Inspect Variables

```gdb
print x
```

```gdb
print y
```

```gdb
print answer
```

## 7.11 Inspect the Call Stack

```gdb
backtrace
```

Or:

```gdb
bt
```

## 7.12 List Source Code

```gdb
list
```

## 7.13 Inspect Local Variables

```gdb
info locals
```

## 7.14 Inspect Breakpoints

```gdb
info breakpoints
```

## 7.15 Delete a Breakpoint

```gdb
delete 1
```

## 7.16 Exit GDB

```gdb
quit
```

### GDB Command Reference

| Command | Meaning |
|---|---|
| `run` | Start execution |
| `break` | Set breakpoint |
| `next` | Execute next source line |
| `step` | Step into function |
| `finish` | Complete current function |
| `continue` | Resume execution |
| `print` | Display expression value |
| `backtrace` | Show call stack |
| `list` | Display source code |
| `info locals` | Display local variables |
| `info registers` | Display CPU registers |
| `quit` | Exit debugger |

---

# 🧠 8. Understanding the Call Stack

The call stack is a memory structure used to manage active function calls.

Consider:

```cpp
#include <iostream>

void functionC() {
    std::cout << "Inside C\n";
}

void functionB() {
    functionC();
}

void functionA() {
    functionB();
}

int main() {
    functionA();
    return 0;
}
```

Execution flow:

```text
main()
  |
  v
functionA()
  |
  v
functionB()
  |
  v
functionC()
```

When `functionC()` executes, the active call stack conceptually looks like:

```text
       +----------------+
       | functionC()    |
       +----------------+
       | functionB()    |
       +----------------+
       | functionA()    |
       +----------------+
       | main()         |
       +----------------+
```

Each active function call generally has an associated stack frame.

A stack frame can contain information such as:

- Local variables.
- Function arguments or their locations.
- Return information.
- Saved register state.

The exact representation depends on the architecture, compiler and calling convention.

## 8.1 Why Is the Call Stack Important?

Suppose an application crashes inside `functionC()`.

A stack trace may reveal:

```text
functionC()
functionB()
functionA()
main()
```

This tells you the chain of calls that led to the failure.

It helps answer:

- Which function failed?
- Who called it?
- Which execution path was followed?
- Where should investigation begin?

---

# 🚨 9. Segmentation Faults

A segmentation fault is a runtime failure that commonly occurs when a program attempts an invalid memory access.

Example:

```c
#include <stdio.h>

int main(void) {
    int *ptr = NULL;

    *ptr = 10;

    return 0;
}
```

The program dereferences a null pointer.

On typical systems, this results in a segmentation fault.

## 9.1 Compile

```bash
gcc -g -O0 main.c -o app
```

## 9.2 Execute

```bash
./app
```

Possible result:

```text
Segmentation fault
```

## 9.3 Debug Using GDB

```bash
gdb ./app
```

Inside GDB:

```gdb
run
```

After the crash:

```gdb
backtrace
```

Inspect the source location:

```gdb
list
```

Inspect the pointer:

```gdb
print ptr
```

Expected value:

```text
0x0
```

The investigation reveals that the program attempts to write through a null pointer.

## 9.4 Correct the Code

```c
#include <stdio.h>

int main(void) {
    int value = 10;
    int *ptr = &value;

    *ptr = 20;

    printf("%d\n", value);

    return 0;
}
```

The pointer now refers to a valid object whose lifetime is active.

### Important

Not every segmentation fault is caused by a null pointer.

Other causes include:

- Invalid pointer arithmetic.
- Out-of-bounds access.
- Use-after-free.
- Stack corruption.
- Incorrect memory ownership.

---

# 🧠 10. Memory Debugging

Memory-related defects are especially important in C and C++.

## 10.1 Memory Leak

A memory leak occurs when dynamically allocated memory is no longer properly reachable or released while the program continues running.

Example:

```cpp
int* ptr = new int(100);
```

If the allocation is never released and ownership is lost, memory can leak.

In modern C++, prefer appropriate RAII types such as:

```cpp
#include <memory>

auto ptr = std::make_unique<int>(100);
```

The allocated object is released automatically when the owning `unique_ptr` is destroyed.

## 10.2 Use-After-Free

This occurs when code accesses memory after its lifetime has ended.

Example:

```cpp
int* ptr = new int(10);

delete ptr;

*ptr = 20; // Invalid access
```

The pointer is dangling after the object is deleted.

## 10.3 Double Free

This occurs when dynamically allocated memory is released more than once.

Example:

```cpp
int* ptr = new int(10);

delete ptr;
delete ptr; // Undefined behavior
```

## 10.4 Buffer Overflow

A buffer overflow occurs when data is written beyond the valid bounds of a buffer.

Example:

```c
int values[3];

values[3] = 100;
```

Valid indices are:

```text
0, 1, 2
```

Index `3` is outside the array.

## 10.5 Uninitialized Memory

Example:

```cpp
int value;

std::cout << value;
```

Reading an uninitialized automatic variable can produce undefined behavior in C++.

### Memory Bug Comparison

| Defect | Meaning |
|---|---|
| Memory Leak | Allocated memory is not properly released |
| Use-After-Free | Accessing an object after its lifetime ends |
| Double Free | Releasing the same allocation more than once |
| Buffer Overflow | Access beyond buffer bounds |
| Uninitialized Read | Reading a value before valid initialization |

---

# 🛠️ 11. Memory Debugging Tools

## 11.1 AddressSanitizer

AddressSanitizer detects many memory-safety errors during execution.

Compile:

```bash
g++ -g -O1 -fsanitize=address -fno-omit-frame-pointer main.cpp -o app
```

Execute:

```bash
./app
```

It can detect:

- Heap buffer overflows.
- Stack buffer overflows.
- Use-after-free.
- Some invalid memory accesses.

## 11.2 UndefinedBehaviorSanitizer

Compile:

```bash
g++ -g -O1 -fsanitize=undefined main.cpp -o app
```

It can detect certain forms of undefined behavior.

## 11.3 Valgrind

Install on Arch Linux:

```bash
sudo pacman -S valgrind
```

Run:

```bash
valgrind --leak-check=full ./app
```

Valgrind's Memcheck tool can detect:

- Invalid reads.
- Invalid writes.
- Memory leaks.
- Uninitialized-value usage.

## 11.4 Comparison

| Tool | Main Purpose |
|---|---|
| GDB | Interactive debugging |
| AddressSanitizer | Detect memory errors |
| UndefinedBehaviorSanitizer | Detect certain undefined behaviors |
| Valgrind | Dynamic memory analysis |
| Compiler warnings | Identify suspicious code during compilation |

These tools complement one another.

---

# 🐍 12. Python Debugging

Python provides multiple debugging methods.

## 12.1 Print Debugging

```python
def calculate_total(price, quantity):
    result = price * quantity

    print("Price:", price)
    print("Quantity:", quantity)
    print("Result:", result)

    return result
```

## 12.2 Python Built-in Debugger

Python provides `pdb`.

Example:

```python
import pdb

def calculate_total(price, quantity):
    pdb.set_trace()

    return price * quantity

print(calculate_total(100, 5))
```

Execute:

```bash
python main.py
```

Execution pauses at the debugger.

Useful commands:

| Command | Purpose |
|---|---|
| `n` | Next line |
| `s` | Step into |
| `c` | Continue |
| `p variable` | Print expression |
| `l` | List source |
| `q` | Quit |

Example:

```text
(Pdb) p price
100

(Pdb) p quantity
5
```

## 12.3 Python Exception Tracebacks

Consider:

```python
def divide(a, b):
    return a / b

print(divide(10, 0))
```

Python reports an exception with a traceback.

A traceback helps identify:

- The exception type.
- The source location.
- The chain of function calls.
- The line where the exception occurred.

## 12.4 VS Code Python Debugging

A graphical debugger can provide:

- Breakpoints.
- Variable inspection.
- Watch expressions.
- Call-stack navigation.
- Step Into.
- Step Over.
- Step Out.

These features make debugging more interactive.

---

# 📜 13. JavaScript Debugging

JavaScript debugging depends on where the code executes.

It may run inside:

- A browser.
- Node.js.
- A development server.
- A testing environment.

## 13.1 Console Debugging

```javascript
function calculateTotal(price, quantity) {
    const total = price * quantity;

    console.log("Price:", price);
    console.log("Quantity:", quantity);
    console.log("Total:", total);

    return total;
}
```

## 13.2 Debugger Statement

```javascript
function calculateTotal(price, quantity) {
    debugger;

    return price * quantity;
}
```

When developer tools are open and execution reaches this statement, the debugger can pause.

## 13.3 Node.js Debugging

Node.js supports debugging through its inspector.

Example:

```bash
node --inspect-brk main.js
```

This starts Node.js with debugging support and pauses at the beginning until a debugger attaches.

## 13.4 Browser Developer Tools

Browser developer tools commonly provide:

- Console.
- Sources.
- Network.
- Performance.
- Memory.
- Application inspection.

### Example: Network Debugging

Suppose a React application fails to load data.

Open browser developer tools and inspect the Network panel.

Check:

- Request URL.
- HTTP method.
- Status code.
- Request headers.
- Response body.
- Request timing.

A `404` error suggests a missing resource, while a `500` response indicates a server-side failure.

The status code alone does not prove the root cause; inspect the actual response and server logs.

---

# 📱 14. Android Debugging with ADB and Logcat

Android developers frequently use ADB and Logcat.

## 14.1 What Is ADB?

ADB stands for Android Debug Bridge.

It allows a computer to communicate with an Android device or emulator.

Common uses:

- Installing applications.
- Running shell commands.
- Accessing logs.
- Inspecting device state.
- Debugging application behavior.

## 14.2 Check Connected Device

```bash
adb devices
```

## 14.3 Open Android Shell

```bash
adb shell
```

## 14.4 View Logs

```bash
adb logcat
```

## 14.5 Clear Logs

```bash
adb logcat -c
```

## 14.6 Filter Logs

Example:

```bash
adb logcat -s MyApplication
```

This filters output using a specified tag.

## 14.7 Find Crash Information

```bash
adb logcat -b crash
```

You can also inspect the complete logs around the crash.

Look for:

- Exception type.
- Process name.
- Stack trace.
- Source location, when available.
- Relevant preceding messages.

## 14.8 Inspect Package Information

```bash
adb shell pm list packages
```

## 14.9 Inspect Running Processes

```bash
adb shell ps -A
```

## 14.10 Android Debugging Workflow

```text
          Android Application
                  |
                  v
             Reproduce Bug
                  |
                  v
              ADB Logs
                  |
                  v
              Logcat
                  |
                  v
             Stack Trace
                  |
                  v
             Source Code
                  |
                  v
              Debugger
                  |
                  v
              Fix Defect
                  |
                  v
             Retest App
```

### ⚠️ Security Note

Avoid sharing unrestricted device logs publicly. They can contain personal information, authentication tokens, network details or other sensitive data.

---

# 🧵 15. Debugging Concurrency Problems

Concurrency bugs are difficult because they may depend on timing and execution order.

## 15.1 Race Condition

A race condition occurs when the result depends on the timing or interleaving of operations that access shared state.

Example in C++:

```cpp
#include <iostream>
#include <thread>

int counter = 0;

void increment() {
    for (int i = 0; i < 100000; i++) {
        counter++;
    }
}

int main() {
    std::thread t1(increment);
    std::thread t2(increment);

    t1.join();
    t2.join();

    std::cout << counter << '\n';
}
```

The program contains a data race because multiple threads access and modify `counter` without synchronization.

The result is not guaranteed. In C++, this is undefined behavior.

## 15.2 Correct Using a Mutex

```cpp
#include <iostream>
#include <mutex>
#include <thread>

int counter = 0;
std::mutex counterMutex;

void increment() {
    for (int i = 0; i < 100000; i++) {
        std::lock_guard<std::mutex> lock(counterMutex);
        counter++;
    }
}

int main() {
    std::thread t1(increment);
    std::thread t2(increment);

    t1.join();
    t2.join();

    std::cout << counter << '\n';
}
```

The mutex protects access to the shared counter.

## 15.3 Deadlock

A deadlock occurs when multiple execution contexts wait indefinitely for resources held by one another.

Conceptual example:

```text
Thread A:
Holds Resource 1
Waits for Resource 2

Thread B:
Holds Resource 2
Waits for Resource 1
```

Neither thread can proceed.

## 15.4 Strategies to Prevent Concurrency Bugs

- Use appropriate synchronization.
- Avoid unnecessary shared mutable state.
- Maintain consistent lock ordering.
- Keep critical sections small.
- Use thread-safe abstractions.
- Test under realistic concurrent workloads.

---

# 📊 16. What Is Profiling?

Debugging focuses on finding and correcting defects.

Profiling focuses on measuring program behavior and resource consumption.

**Profiling** is the process of measuring software execution to identify performance bottlenecks.

It helps answer:

- Which function consumes the most CPU time?
- Which operation allocates the most memory?
- Why is the application slow?
- Where are unnecessary operations occurring?
- Which part of the system needs optimization?

## 16.1 Debugging vs Profiling

| Debugging | Profiling |
|---|---|
| Finds functional defects | Finds performance bottlenecks |
| Examines incorrect behavior | Measures resource usage |
| Uses breakpoints and stack traces | Uses performance measurements |
| Focuses on correctness | Focuses on efficiency |

Both are essential engineering activities.

---

# ⚡ 17. Understanding Performance Metrics

Before optimizing code, understand what you are measuring.

## 17.1 Execution Time

Execution time measures how long an operation takes.

Example:

```python
import time

start = time.perf_counter()

sum(range(10_000_000))

end = time.perf_counter()

print("Time:", end - start)
```

`perf_counter()` provides a high-resolution performance counter suitable for timing intervals.

## 17.2 CPU Usage

CPU usage indicates how much processor capacity a process consumes.

High CPU usage may indicate:

- Heavy computation.
- Infinite loops.
- Inefficient algorithms.
- Excessive background work.

High CPU usage is not automatically a defect; it depends on the workload.

## 17.3 Memory Usage

Memory usage indicates how much memory a process consumes.

Unexpected memory growth may indicate:

- Memory leaks.
- Unbounded caches.
- Excessive allocations.
- Large retained objects.

## 17.4 Latency

Latency measures the time required to complete an operation or respond to a request.

Example:

An API request takes 2 seconds.

That response time is its observed latency for that request.

## 17.5 Throughput

Throughput measures how much work a system completes in a given time.

Example:

An API server handles 500 requests per second.

That is its request throughput under the measured conditions.

### Comparison

| Metric | What It Measures |
|---|---|
| Execution Time | Duration of an operation |
| CPU Usage | Processor consumption |
| Memory Usage | Memory consumption |
| Latency | Time taken for an operation or response |
| Throughput | Work completed per unit time |

---

# 🔬 18. Profiling Tools

Different tools are useful for different environments.

## 18.1 Linux `time`

Measure program execution:

```bash
time ./app
```

Example output:

```text
real    0m1.250s
user    0m1.100s
sys     0m0.150s
```

Meaning:

- `real`: Wall-clock time.
- `user`: CPU time spent in user mode.
- `sys`: CPU time spent in kernel mode on behalf of the process.

## 18.2 GNU `time`

For additional resource information, GNU time provides verbose output:

```bash
/usr/bin/time -v ./app
```

It can report:

- Elapsed time.
- CPU usage.
- Maximum resident memory.
- Page faults.
- Context switches.

## 18.3 Linux `perf`

`perf` is a performance-analysis tool for Linux.

Example:

```bash
perf stat ./app
```

It can report hardware and software performance counters when supported and permitted by the system.

## 18.4 Gprof

Gprof is a traditional profiling tool for compatible compiled programs.

Compile:

```bash
gcc -pg main.c -o app
```

Execute:

```bash
./app
```

Analyze:

```bash
gprof ./app gmon.out
```

Gprof is useful for understanding function-level profiling concepts, though modern profiling workflows often use other tools.

## 18.5 Python Profiling

Python includes `cProfile`.

Example:

```bash
python -m cProfile main.py
```

This provides function-level execution statistics.

## 18.6 JavaScript Profiling

Browser developer tools provide performance profiling.

Node.js also provides profiling capabilities through its runtime and inspector tools.

## 18.7 Android Profiling

Android Studio provides profiling tools for:

- CPU.
- Memory.
- Network.
- Energy usage.

These help identify performance problems in Android applications.

---

# 🧠 19. Big-O and Performance Optimization

Performance optimization often starts with algorithmic complexity.

Consider searching for an element in an array.

## 19.1 Linear Search

```cpp
int linearSearch(int arr[], int n, int target) {
    for (int i = 0; i < n; i++) {
        if (arr[i] == target) {
            return i;
        }
    }

    return -1;
}
```

Time complexity:

\[
O(n)
\]

In the worst case, every element may be checked.

## 19.2 Binary Search

Binary search works on sorted data.

```cpp
int binarySearch(int arr[], int n, int target) {
    int low = 0;
    int high = n - 1;

    while (low <= high) {
        int mid = low + (high - low) / 2;

        if (arr[mid] == target) {
            return mid;
        }

        if (arr[mid] < target) {
            low = mid + 1;
        } else {
            high = mid - 1;
        }
    }

    return -1;
}
```

Time complexity:

\[
O(\log n)
\]

## 19.3 Comparison

| Algorithm | Time Complexity | Requirement |
|---|---|---|
| Linear Search | O(n) | No sorting requirement |
| Binary Search | O(log n) | Sorted data |

### Important

An algorithm with better asymptotic complexity is not automatically faster for every small input.

Real performance also depends on:

- Constant factors.
- Data size.
- Memory layout.
- Cache behavior.
- CPU architecture.
- Compiler optimizations.

Measure before deciding which implementation is faster.

---

# ⚙️ 20. Memory Optimization

Memory optimization reduces unnecessary memory consumption and improves memory access behavior.

## 20.1 Avoid Unnecessary Copies

Consider:

```cpp
#include <string>

void process(std::string text) {
    // Processes a copy
}
```

For read-only access, consider:

```cpp
void process(const std::string& text) {
    // Reads the existing string
}
```

Passing by const reference can avoid copying a large string.

However, for small types, passing by value may be simpler and equally efficient.

## 20.2 Prefer Suitable Data Structures

Different data structures have different performance characteristics.

Example:

| Structure | Common Strength |
|---|---|
| Array | Fast indexed access |
| Linked List | Efficient insertion when position is known |
| Hash Table | Average fast key lookup |
| Tree | Ordered or hierarchical operations |
| Vector | Contiguous storage and efficient indexed access |

Choose based on actual access patterns.

## 20.3 Avoid Unnecessary Allocations

Repeated dynamic allocations may introduce overhead.

Consider:

- Reusing buffers.
- Reserving capacity where appropriate.
- Using stack storage for suitable small objects.
- Using RAII.
- Avoiding unnecessary temporary objects.

Do not optimize by sacrificing correctness or memory safety.

---

# 🚀 21. CPU Optimization

CPU optimization focuses on reducing unnecessary processor work.

Common approaches:

1. Improve algorithm complexity.
2. Reduce repeated calculations.
3. Avoid unnecessary loops.
4. Use suitable data structures.
5. Reduce expensive function calls where measurements justify it.
6. Improve cache locality.
7. Use compiler optimizations appropriately.

## 21.1 Compiler Optimization

Example:

```bash
g++ -O0 main.cpp -o app_debug
```

Unoptimized build.

```bash
g++ -O2 main.cpp -o app_release
```

Optimized build.

Common optimization levels:

| Flag | Meaning |
|---|---|
| `-O0` | Minimal optimization |
| `-O1` | Basic optimization |
| `-O2` | More extensive optimization |
| `-O3` | More aggressive optimization |
| `-Os` | Optimize for size |
| `-Og` | Optimization suitable for debugging |

Exact optimization behavior depends on compiler and version.

## 21.2 Why Not Always Use `-O3`?

Higher optimization levels do not guarantee better real-world performance.

They may:

- Increase executable size.
- Increase compile time.
- Produce different performance characteristics.
- Make debugging more difficult.

Benchmark the actual application.

---

# 🧪 22. Benchmarking

Benchmarking measures performance under defined conditions.

A useful benchmark should be:

- Repeatable.
- Representative.
- Measurable.
- Fair.
- Properly controlled.

## 22.1 Example Python Benchmark

```python
import time

def workload():
    total = 0

    for i in range(1_000_000):
        total += i

    return total

start = time.perf_counter()

result = workload()

end = time.perf_counter()

print("Result:", result)
print("Execution time:", end - start)
```

## 22.2 Why Repeat Benchmarks?

A single measurement can be affected by:

- Background processes.
- CPU frequency changes.
- Cache state.
- Operating-system scheduling.
- Thermal throttling.
- Other system activity.

Repeat the experiment and compare multiple measurements.

## 22.3 Benchmarking Best Practices

- Use identical input data.
- Run multiple trials.
- Compare equivalent builds.
- Record toolchain versions.
- Avoid unrelated background workloads.
- Separate startup time from steady-state performance where appropriate.
- Report the measurement method.

---

# 🏗️ 23. Performance Optimization Workflow

A disciplined optimization process:

```text
        Identify Slow Operation
                  |
                  v
          Measure Baseline
                  |
                  v
          Profile Application
                  |
                  v
        Locate Bottleneck
                  |
                  v
         Form Hypothesis
                  |
                  v
         Optimize Code
                  |
                  v
        Run Correctness Tests
                  |
                  v
       Benchmark New Version
                  |
           +------+------+
           |             |
           v             v
       Improved       Regressed
           |             |
           v             v
      Keep Change    Reinvestigate
```

## 23.1 Important Principle

Do not optimize code based only on assumptions.

Measure first.

Optimize the bottleneck.

Measure again.

Verify that correctness is preserved.

---

# 🧰 24. Practical Lab — Debug a C++ Application with GDB

Let's combine debugging, memory safety and testing.

## Step 1 — Create Project

```text
debugging-lab/
└── main.cpp
```

## Step 2 — Write Code

```cpp
#include <iostream>
#include <vector>

int calculateSum(const std::vector<int>& values) {
    int total = 0;

    for (int i = 0; i <= static_cast<int>(values.size()); i++) {
        total += values[i];
    }

    return total;
}

int main() {
    std::vector<int> numbers = {10, 20, 30};

    std::cout << "Sum: " << calculateSum(numbers) << '\n';

    return 0;
}
```

## Step 3 — Identify the Bug

The loop condition is:

```cpp
i <= values.size()
```

But valid indices are:

```text
0, 1, 2
```

The loop also accesses index `3`.

This is an out-of-bounds access.

## Step 4 — Compile with Debug Information

```bash
g++ -g -O0 main.cpp -o app
```

## Step 5 — Run with AddressSanitizer

```bash
g++ -g -O1 -fsanitize=address -fno-omit-frame-pointer main.cpp -o app
```

Execute:

```bash
./app
```

AddressSanitizer should report the invalid memory access.

The exact diagnostic depends on compiler, runtime and platform.

## Step 6 — Fix the Defect

Correct the loop:

```cpp
for (int i = 0; i < static_cast<int>(values.size()); i++) {
    total += values[i];
}
```

A more idiomatic C++ implementation is:

```cpp
int calculateSum(const std::vector<int>& values) {
    int total = 0;

    for (int value : values) {
        total += value;
    }

    return total;
}
```

## Step 7 — Test Again

Compile:

```bash
g++ -g -O1 -fsanitize=address main.cpp -o app
```

Run:

```bash
./app
```

Expected:

```text
Sum: 60
```

## Step 8 — Record the Findings

Document:

- Original defect.
- Root cause.
- Tool used.
- Diagnostic message.
- Code correction.
- Final result.

You have now performed a memory-safety debugging exercise.

---

# 🏢 25. Hypothetical Industry Reality Check

## Scenario: An Android Application Consumes Excessive Memory

**Context:** A team maintains an Android application that displays a large collection of images.

After a new release, users report that the application becomes slow and sometimes crashes when scrolling.

A developer initially assumes that the network is slow.

However, the actual issue is excessive memory consumption. 😟

## 🔍 Step 1 — Reproduce the Problem

The team opens a screen containing many high-resolution images.

Memory usage increases as the user scrolls.

Eventually, the application becomes unstable.

## 📊 Step 2 — Collect Evidence

The team uses Android Studio's Memory Profiler.

They observe:

- Memory usage increases during scrolling.
- Previously displayed image objects remain referenced.
- Garbage collection does not reduce memory as expected.

## 🧠 Step 3 — Form a Hypothesis

The image-loading implementation retains references to objects that are no longer needed.

This prevents memory from being reclaimed.

## 🔬 Step 4 — Inspect the Implementation

The developer finds that a cache stores image objects without an appropriate size limit.

The cache grows continuously.

## ⚙️ Step 5 — Implement a Solution

The team introduces:

- A bounded cache.
- Appropriate image resizing.
- Efficient image loading.
- Lifecycle-aware resource management.

## 🧪 Step 6 — Test the Correction

The team:

1. Opens the image screen.
2. Scrolls through many images.
3. Repeats the workflow.
4. Observes memory consumption.
5. Checks for crashes.
6. Verifies image loading behavior.

## 📈 Step 7 — Compare Performance

The team compares:

- Peak memory usage.
- Average memory usage.
- Scrolling responsiveness.
- Crash frequency.

## ⚖️ Step 8 — Engineering Trade-offs

| Approach | Benefit | Limitation |
|---|---|---|
| Smaller images | Reduces memory consumption | May reduce visual quality |
| Bounded cache | Prevents unlimited cache growth | May cause additional loading |
| Lazy loading | Loads only required resources | Requires careful lifecycle handling |
| Profiling | Identifies actual bottlenecks | Requires investigation time |

## 🚀 Career Connection

This problem-solving approach is useful in:

- Android application development.
- Linux desktop applications.
- Native C++ applications.
- Embedded systems.
- Device-level software.
- Open-source performance investigations.

**Engineering lesson:** Never assume the first visible symptom identifies the root cause. Measure the system and investigate the evidence.

---

# 📚 26. Debugging Documentation and Bug Reports

A good bug report helps other developers reproduce and resolve defects.

## 26.1 Essential Information

A useful report should contain:

- Short title.
- Environment.
- Software version.
- Steps to reproduce.
- Expected behavior.
- Actual behavior.
- Logs or stack traces.
- Screenshots where useful.
- Frequency of occurrence.
- Possible workarounds.

## 26.2 Example Bug Report

**Title:** Application crashes when opening an empty profile.

**Environment:**

- OS: Linux.
- Application: Profile Manager.
- Build: Debug.

**Steps:**

1. Start the application.
2. Open the user list.
3. Select an account without profile information.

**Expected Result:**

The application should display an appropriate empty-profile state.

**Actual Result:**

The application crashes.

**Evidence:**

```text
Null pointer access detected
```

**Possible Root Cause:**

The profile renderer assumes that profile information is always available.

This is a hypothesis until verified.

## 26.3 Why Documentation Matters

Good debugging documentation:

- Saves investigation time.
- Makes defects reproducible.
- Helps reviewers understand fixes.
- Supports regression testing.
- Improves team communication.

---

# 📝 27. AKTU Examination Preparation

## Important Short Questions

**Q1. Define debugging.**

Debugging is the systematic process of locating, analyzing and correcting defects in software.

**Q2. What is a breakpoint?**

A breakpoint is a marker that pauses program execution at a specified location during debugging.

**Q3. What is GDB?**

GDB is the GNU Debugger, used to inspect and control program execution.

**Q4. What is a segmentation fault?**

A segmentation fault is a runtime failure commonly caused by invalid memory access.

**Q5. Define memory leak.**

A memory leak occurs when allocated memory is not properly released and becomes unavailable for normal reuse.

**Q6. What is profiling?**

Profiling is the measurement of software execution and resource usage to identify performance bottlenecks.

**Q7. What is a race condition?**

A race condition occurs when the outcome depends on the timing or interleaving of operations involving shared state.

**Q8. What is deadlock?**

A deadlock is a situation in which execution contexts wait indefinitely for resources held by one another.

**Q9. What is benchmarking?**

Benchmarking is the process of measuring and comparing system or application performance under defined conditions.

**Q10. What is a call stack?**

A call stack is a data structure that tracks active function calls and their associated stack frames.

## Important Long-Answer Questions

1. Explain the debugging process with a suitable diagram.
2. Describe different categories of software bugs.
3. Explain breakpoints, watch expressions and stepping.
4. Describe GDB and its commonly used commands.
5. Explain segmentation faults and their causes.
6. Discuss memory-related errors in C/C++.
7. Explain static and dynamic memory analysis tools.
8. Describe debugging in Python.
9. Explain Android debugging using ADB and Logcat.
10. Explain race conditions and deadlocks.
11. Define profiling and explain performance metrics.
12. Discuss CPU and memory optimization.
13. Explain the importance of benchmarking.
14. Describe a systematic performance optimization workflow.

## Interview Questions

1. What is the difference between debugging and profiling?
2. How do you debug a segmentation fault?
3. Why is the `-g` compiler flag useful?
4. What is the difference between Step Into and Step Over?
5. What is a stack trace?
6. How do you investigate a memory leak?
7. What is the purpose of AddressSanitizer?
8. How do you identify a performance bottleneck?
9. What is the difference between latency and throughput?
10. Why should performance be measured before optimization?
11. What causes a race condition?
12. How would you investigate an Android application crash?
13. Why can a bug appear only in Release builds?
14. How would you debug a program that works locally but fails on another machine?

---

# 🧩 28. Engineering Challenges

## Challenge 1 — GDB Debugging

Create a C++ application with an intentional logical error.

Requirements:

- Compile with debugging information.
- Set breakpoints.
- Inspect variable values.
- Step through execution.
- Identify the incorrect calculation.
- Fix the defect.

## Challenge 2 — Memory Safety

Create a C++ program with an intentional out-of-bounds access.

Requirements:

- Compile using AddressSanitizer.
- Execute the program.
- Read the diagnostic.
- Identify the invalid access.
- Correct the code.
- Execute it again.

## Challenge 3 — Python Debugging

Create a Python program that calculates student grades.

Intentionally introduce:

- An incorrect formula.
- An invalid input case.
- A division-related issue.

Use `pdb` to inspect execution.

## Challenge 4 — Performance Profiling

Create two implementations:

- Linear search.
- Binary search.

Generate a sufficiently large sorted dataset.

Measure execution time using repeated trials.

Compare results and document the limitations of your benchmark.

## Challenge 5 — Android Logcat

Create or use an Android application.

Requirements:

- Generate a controlled application error.
- Observe Logcat.
- Identify the exception.
- Locate the relevant stack trace.
- Correct the problem.
- Verify the application again.

## Challenge 6 — Performance Investigation

Choose a slow operation in an existing project.

Requirements:

1. Reproduce the performance issue.
2. Measure the baseline.
3. Profile the application.
4. Identify the bottleneck.
5. Optimize the implementation.
6. Run correctness tests.
7. Benchmark again.
8. Document the results.

---

# 🎯 29. Interactive Knowledge Check

Try to answer without checking the chapter. 😄

### Challenge 1 🧠

What is debugging?

A. Writing new code only.  
B. Finding and correcting software defects.  
C. Installing dependencies.  
D. Formatting source code.

### Challenge 2 🔍

Which GDB command displays the call stack?

A. `run`  
B. `print`  
C. `backtrace`  
D. `delete`

### Challenge 3 ⚙️

Which compiler option generates debugging information?

A. `-O3`  
B. `-g`  
C. `-Wall`  
D. `-o`

### Challenge 4 🚨

What is a segmentation fault commonly associated with?

A. Invalid memory access.  
B. Code formatting.  
C. Dependency installation.  
D. Git conflicts.

### Challenge 5 📊

What is profiling primarily used for?

A. Finding performance bottlenecks.  
B. Renaming variables.  
C. Installing packages.  
D. Creating Git branches.

### Challenge 6 🐍

Which Python module provides a built-in interactive debugger?

A. `math`  
B. `pdb`  
C. `json`  
D. `random`

### Challenge 7 📱

Which command displays Android logs?

A. `adb logcat`  
B. `git log`  
C. `cmake --build`  
D. `pip list`

### Challenge 8 🧵

What is a race condition?

A. A code-formatting issue.  
B. A result affected by timing or operation interleaving involving shared state.  
C. A compiler installation problem.  
D. A missing header file.

### Challenge 9 ⚡

What should generally happen before performance optimization?

A. Delete the source code.  
B. Measure and profile the application.  
C. Change all variables.  
D. Disable every test.

### Challenge 10 🛡️

Which tool can detect many memory-safety errors during execution?

A. AddressSanitizer.  
B. Prettier.  
C. GitHub Pages.  
D. npm.

---

# 📚 30. Important Terminology

| Term | Meaning |
|---|---|
| Debugging | Finding and correcting defects |
| Root Cause | Underlying reason for a defect |
| Breakpoint | Execution pause location |
| Watch Expression | Expression monitored during debugging |
| Step Into | Enter a function |
| Step Over | Execute without entering the function |
| Step Out | Finish the current function |
| Call Stack | Record of active function calls |
| Stack Trace | Representation of the call sequence |
| Segmentation Fault | Failure commonly caused by invalid memory access |
| Memory Leak | Improperly retained allocated memory |
| Use-After-Free | Access after an object's lifetime ends |
| Double Free | Releasing the same allocation more than once |
| Buffer Overflow | Access beyond valid buffer boundaries |
| Race Condition | Timing-dependent behavior involving shared state |
| Deadlock | Indefinite waiting between execution contexts |
| Profiling | Measuring software performance |
| Benchmarking | Controlled performance measurement |
| Latency | Time required for an operation |
| Throughput | Work completed per unit time |
| Bottleneck | Component limiting system performance |
| Optimization | Improving resource efficiency or performance |
| Sanitizer | Tool for detecting specific runtime defects |

---

# 🛤️ 31. Career Connection — Android & Systems Engineering

### 🐧 Linux Systems Engineering

GDB, Valgrind, perf and sanitizers are valuable tools when investigating native Linux software.

### ⚙️ C/C++ Development

Memory management, pointers, stack traces and concurrency debugging are essential for systems programming.

### 📱 Android Engineering

ADB, Logcat and Android Studio profiling tools help investigate application crashes, memory problems and performance issues.

### 🏗️ AOSP Development

Android platform development requires understanding system logs, native processes, memory behavior and interactions between system components.

### 🌍 Open-Source Contributions

When fixing an issue in an unfamiliar repository, you should be able to:

- Reproduce the defect.
- Understand the failing execution path.
- Inspect logs.
- Identify the root cause.
- Implement a minimal correction.
- Add regression tests.
- Verify the fix.

### 🎓 GSoC Preparation

Debugging unfamiliar codebases is a major practical skill for open-source contributors.

The ability to investigate a defect independently is often more valuable than simply knowing the syntax of another programming language.

---

# 🏁 32. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Define debugging.
- [ ] Differentiate errors, defects and failures.
- [ ] Identify common bug categories.
- [ ] Reproduce a software defect.
- [ ] Collect debugging evidence.
- [ ] Use print debugging.
- [ ] Set breakpoints.
- [ ] Use Step Into, Step Over and Step Out.
- [ ] Inspect variables.
- [ ] Understand the call stack.
- [ ] Use GDB.
- [ ] Investigate a segmentation fault.
- [ ] Identify common memory errors.
- [ ] Use AddressSanitizer.
- [ ] Understand Valgrind.
- [ ] Debug Python using pdb.
- [ ] Debug JavaScript using developer tools.
- [ ] Inspect Android logs using ADB.
- [ ] Understand race conditions.
- [ ] Understand deadlocks.
- [ ] Define profiling.
- [ ] Measure execution time.
- [ ] Understand latency and throughput.
- [ ] Identify performance bottlenecks.
- [ ] Understand algorithmic optimization.
- [ ] Perform basic benchmarking.
- [ ] Document a debugging investigation.

---

# 🎓 Final Engineering Takeaway

A beginner sees an error and tries changing the code.

A developing engineer investigates the error, reproduces the failure and identifies the faulty implementation.

An advanced engineer uses debugging, profiling, testing and performance measurements to understand the complete system and improve it without compromising correctness.

Remember:

```text
          Software Failure
                 |
                 v
           Reproduce Bug
                 |
                 v
          Collect Evidence
                 |
                 v
          Debug Execution
                 |
                 v
          Identify Root Cause
                 |
                 v
           Fix the Defect
                 |
                 v
           Run Test Suite
                 |
                 v
          Profile if Needed
                 |
                 v
          Measure Improvement
                 |
                 v
           Verify Stability
```

**The objective is not merely to make the error disappear. The objective is to understand why it happened, correct the underlying problem and prevent it from returning.** 🐛🔍🚀
