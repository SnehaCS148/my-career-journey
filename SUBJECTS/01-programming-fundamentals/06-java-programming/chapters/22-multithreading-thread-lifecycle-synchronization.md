
# Chapter 22 — Multithreading, Thread Lifecycle & Synchronization

### ☕ Java Programming Internship — Day 22

**Role:** Junior Java Developer Intern  
**Department:** Systems Programming & Concurrent Application Engineering  
**Level:** Beginner → Intermediate → Engineering Challenge  
**Mission:** Understand threads, concurrent execution, synchronization, race conditions, deadlocks and modern Java concurrency tools.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

### Part A — Multithreading Fundamentals 🧵

1. What is a process?
2. What is a thread?
3. Process vs thread.
4. What is multitasking?
5. What is multithreading?
6. Concurrency vs parallelism.
7. Benefits of multithreading.
8. Thread creation using Thread class.
9. Thread creation using Runnable.
10. Thread creation using Callable.
11. `start()` vs `run()`.

### Part B — Thread Lifecycle & Control ⚙️

12. Thread lifecycle.
13. Thread states in Java.
14. Thread scheduling.
15. Thread priorities.
16. `sleep()`.
17. `join()`.
18. `yield()`.
19. `interrupt()`.
20. Daemon threads.
21. Thread naming.

### Part C — Synchronization & Thread Safety 🔐

22. Race conditions.
23. Critical sections.
24. Synchronization.
25. Synchronized methods.
26. Synchronized blocks.
27. Static synchronization.
28. Intrinsic locks and monitors.
29. Deadlocks.
30. Volatile keyword.
31. Atomic variables.
32. Inter-thread communication.
33. wait(), notify() and notifyAll().

### Part D — Modern Java Concurrency 🚀

34. ExecutorService.
35. Thread pools.
36. Future and Callable.
37. Concurrent collections.
38. CompletableFuture introduction.
39. Virtual threads.
40. Best practices and debugging.

### Internship Mission

Build a concurrent Banking Transaction System and understand how to prevent race conditions, inconsistent balances and deadlocks.

---

# 🧵 PART A — MULTITHREADING FUNDAMENTALS

# 🧸 2. What Is a Process?

Imagine tumhare laptop mein three applications open hain:

- Chrome 🌐
- VS Code 💻
- Music Player 🎵

Operating system in applications ko processes ke roop mein manage karta hai.

### Definition

A process is an instance of a running program that has its own execution environment and operating-system-managed resources.

Simple language:

**Process matlab koi program jab execute hona start karta hai, toh operating system us execution ko manage karne ke liye process create karta hai.**

### Example

```text
Laptop
  |
  ├── Chrome Process
  |
  ├── VS Code Process
  |
  └── Music Player Process
```

Each process has its own process-level resources and memory-management context.

Processes are generally isolated from one another.

### Important

A process can contain one or multiple threads.

A Java application normally begins execution with at least one thread: the main thread.

---

# 🧸 3. What Is a Thread?

Imagine tumhare restaurant mein three employees hain:

- Employee 1 — Pizza bana raha hai. 🍕
- Employee 2 — Customer orders le raha hai. 📝
- Employee 3 — Payments handle kar raha hai. 💳

All employees work within the same restaurant.

Similarly, a process can contain multiple threads.

### Definition

A thread is the smallest unit of execution scheduled independently within a process by the operating system or runtime environment.

Simple language:

**Thread ek independent execution path hai jo process ke andar tasks perform karta hai.**

### Visual Explanation

```text
             PROCESS
                |
      ┌─────────┼─────────┐
      |         |         |
   Thread 1  Thread 2  Thread 3
      |         |         |
    Music    Download   UI Update
```

### Important

Threads belonging to the same process generally share:

- Heap memory.
- Objects.
- Static variables.
- Process resources.

But each thread has its own:

- Execution stack.
- Program execution state.
- Thread-local execution context.

This shared-memory design makes communication easier, but it also introduces synchronization problems.

---

# ⚖️ 4. Process vs Thread

Very important examination and interview topic.

| Process | Thread |
|---|---|
| Independent running program instance | Execution path inside a process |
| Has its own process-level memory context | Shares process memory with other threads |
| Generally more isolated | Less isolated |
| Communication often requires IPC mechanisms | Can communicate through shared objects |
| Creation and management generally have higher overhead | Threads are generally lighter than processes |
| Failure is often isolated at process boundary | An uncaught exception can terminate the affected thread |

### Memory Trick 🧠

```text
PROCESS = Restaurant 🏢

THREAD = Employee 👨‍🍳

One restaurant can have many employees.
```

---

# ⚡ 5. What Is Multitasking?

Imagine tum ek student ho.

Tum:

- Music sun rahe ho.
- Notes likh rahe ho.
- Browser mein research kar rahe ho.
- Download bhi kar rahe ho.

Multiple tasks are making progress.

This is multitasking.

### Definition

Multitasking is the ability of an operating system to manage multiple tasks so that they make progress during overlapping periods.

Operating systems use scheduling techniques to allocate CPU time.

### Types of Multitasking

**1. Process-based multitasking**

Multiple processes execute.

Example:

```text
Chrome + VS Code + Music Player
```

**2. Thread-based multitasking**

Multiple threads execute within a process.

Example:

```text
Java Application
  |
  ├── UI Thread
  ├── Download Thread
  └── Background Processing Thread
```

---

# 🧠 6. What Is Multithreading?

### Definition

Multithreading is the concurrent execution of multiple threads within a process.

Simple example:

Imagine a Java application:

```text
Java Application
      |
      ├── Thread 1 → Download File
      |
      ├── Thread 2 → Process Data
      |
      └── Thread 3 → Update Status
```

Instead of forcing all work through one execution path, the application can use multiple threads.

### Benefits

1. Improved responsiveness.
2. Better utilization of multicore CPUs.
3. Background processing.
4. Concurrent task execution.
5. Better throughput for suitable workloads.
6. Separation of independent tasks.

### Important

Multithreading does not guarantee that every program becomes faster.

Creating too many threads can increase:

- Scheduling overhead.
- Context switching.
- Memory consumption.
- Synchronization overhead.
- Contention for shared resources.

Good concurrency design matters more than simply creating many threads.

---

# 🧠 7. Concurrency vs Parallelism

This is one of the most important concepts.

Imagine two chefs making food.

### Concurrency

Two tasks make progress during overlapping periods.

They may take turns using a single CPU core.

```text
Time →
CPU:  A A B B A B A B
```

### Parallelism

Two or more tasks execute at the same instant on different CPU cores.

```text
Time →

Core 1: A A A A A
Core 2: B B B B B
```

### Definition

**Concurrency:** Multiple tasks make progress during overlapping time periods.

**Parallelism:** Multiple tasks execute simultaneously.

### Difference

| Concurrency | Parallelism |
|---|---|
| Deals with multiple tasks making progress | Deals with simultaneous execution |
| Can happen on a single CPU core | Requires multiple execution resources |
| Tasks may take turns | Tasks execute at the same time |
| Focuses on task coordination | Focuses on simultaneous computation |

### Real-World Example

A single chef alternates between chopping vegetables and preparing sauce.

That is concurrency.

Two chefs independently prepare vegetables and sauce at the same time.

That is parallelism.

### Important

Java supports both concurrency and parallel execution, depending on the runtime environment and available hardware.

---

# 🧸 8. Creating a Thread in Java

Now comes the actual coding.

Java provides multiple ways to create and execute concurrent tasks.

The traditional beginner approaches are:

1. Extending the Thread class.
2. Implementing Runnable.
3. Implementing Callable and submitting it to an ExecutorService.

Let's begin with Thread.

---

# 🧵 9. Method 1 — Extending Thread Class

Java provides a built-in class:

```java
Thread
```

It belongs to:

```java
java.lang.Thread
```

### Definition

A Thread object represents a thread of execution and provides methods for controlling and observing it.

### Basic Syntax

```java
class MyThread extends Thread {

    @Override
    public void run() {

        // Task to execute

    }

}
```

### Example

```java
class MyThread extends Thread {

    @Override
    public void run() {

        System.out.println(
            "Thread is running!"
        );

    }

}

public class Main {

    public static void main(String[] args) {

        MyThread t1 = new MyThread();

        t1.start();

    }

}
```

Output:

```text
Thread is running!
```

### Explanation

First:

```java
MyThread t1 = new MyThread();
```

Creates a Thread object.

Next:

```java
t1.start();
```

Requests the JVM to start a new thread of execution.

The new thread eventually invokes:

```java
run()
```

### Important

Do not directly call `run()` when you want to start a new thread.

We will understand why shortly.

---

# 🧵 10. Method 2 — Implementing Runnable

Now imagine your class already extends another class.

Java does not support extending multiple classes.

So extending Thread may not be suitable.

Java provides:

```java
Runnable
```

### Definition

Runnable is a functional interface that represents a task that does not return a result.

Its method is:

```java
void run();
```

### Example

```java
class MyTask implements Runnable {

    @Override
    public void run() {

        System.out.println(
            "Runnable task is running!"
        );

    }

}

public class Main {

    public static void main(String[] args) {

        MyTask task = new MyTask();

        Thread t1 = new Thread(task);

        t1.start();

    }

}
```

Output:

```text
Runnable task is running!
```

### What Happened?

First:

```java
MyTask task = new MyTask();
```

Creates the task.

Next:

```java
Thread t1 = new Thread(task);
```

Creates a thread associated with that task.

Finally:

```java
t1.start();
```

Starts a new thread.

### Why Is Runnable Often Preferred?

Because it separates:

- Task logic.
- Thread management.

The class represents what needs to be done.

The Thread object represents an execution mechanism.

### Lambda Version

Runnable is a functional interface, so we can use a lambda.

```java
public class Main {

    public static void main(String[] args) {

        Runnable task = () -> {

            System.out.println(
                "Task running using lambda!"
            );

        };

        Thread t1 = new Thread(task);

        t1.start();

    }

}
```

Much shorter!

---

# ⚖️ 11. Thread Class vs Runnable Interface

| Thread | Runnable |
|---|---|
| Class | Functional interface |
| Extend Thread | Implement Runnable |
| Cannot extend another class simultaneously | Can extend another class |
| Combines task and thread object | Separates task from execution mechanism |
| Less flexible for task reuse | Easier to reuse as a task |
| Has thread-control methods | Defines only `run()` |

### Senior Engineer Recommendation

For ordinary task definition, prefer Runnable or Callable.

Use direct Thread creation for simple demonstrations or when you specifically need to manage a standalone thread.

For larger applications, consider ExecutorService.

---

# 🧵 12. Method 3 — Callable Interface

Runnable has one limitation.

Its `run()` method returns void.

But imagine a task needs to calculate a result.

Example:

```text
Download Task → Return downloaded file size
```

Runnable is not designed to return a result.

Java provides:

```java
Callable<V>
```

### Definition

Callable is a functional interface that represents a task that returns a result and may throw checked exceptions.

Its method:

```java
V call() throws Exception;
```

### Example

```java
import java.util.concurrent.Callable;

class CalculationTask implements Callable<Integer> {

    @Override
    public Integer call() {

        return 10 + 20;

    }

}
```

We normally execute Callable using ExecutorService.

```java
import java.util.concurrent.*;

public class Main {

    public static void main(String[] args)
            throws Exception {

        ExecutorService executor =
            Executors.newSingleThreadExecutor();

        try {

            Callable<Integer> task = () -> 10 + 20;

            Future<Integer> future =
                executor.submit(task);

            System.out.println(future.get());

        }

        finally {

            executor.shutdown();

        }

    }

}
```

Output:

```text
30
```

### What Is Future?

Future represents the result of an asynchronous computation.

It allows us to:

- Check completion.
- Retrieve the result.
- Cancel the task.
- Check cancellation.

### Runnable vs Callable

| Runnable | Callable |
|---|---|
| `run()` method | `call()` method |
| Returns void | Returns a value |
| Cannot declare checked exceptions in its method signature | Can declare checked exceptions |
| Can execute using Thread or ExecutorService | Usually submitted to ExecutorService |

---

# ⚡ 13. Difference Between start() and run()

Extremely important!

Imagine:

```java
Thread t1 = new Thread(task);
```

Now you have two choices.

### Option 1

```java
t1.start();
```

This starts a new thread of execution.

The new thread eventually executes the run() method.

### Option 2

```java
t1.run();
```

This is an ordinary method call.

It executes on the current thread.

It does not start a new thread.

### Example

```java
class MyThread extends Thread {

    @Override
    public void run() {

        System.out.println(
            Thread.currentThread().getName()
        );

    }

}

public class Main {

    public static void main(String[] args) {

        MyThread t1 = new MyThread();

        t1.run();

        t1.start();

    }

}
```

Possible output:

```text
main
Thread-0
```

The exact generated thread name can vary.

### Explanation

First:

```java
t1.run();
```

Runs on the main thread.

Then:

```java
t1.start();
```

Starts a new thread.

### Important Rule

A Thread instance can be started only once.

Incorrect:

```java
t1.start();

t1.start();
```

The second call throws:

```text
IllegalThreadStateException
```

If you need another execution, create a new Thread object or submit a task again through an appropriate executor.

---

# 🧠 PART B — THREAD LIFECYCLE & CONTROL

# 🔄 14. Thread Lifecycle

Imagine a student entering school.

First:

- Student is admitted.
- Student waits for class.
- Teacher calls the student.
- Student starts studying.
- Student completes the work.

Threads also have lifecycle states.

### Java Thread States

Java defines six states through:

```java
Thread.State
```

They are:

1. NEW
2. RUNNABLE
3. BLOCKED
4. WAITING
5. TIMED_WAITING
6. TERMINATED

Let's understand them.

---

# 🟢 15. NEW State

A thread object is created, but `start()` has not been called.

Example:

```java
Thread t1 = new Thread(() -> {

    System.out.println("Hello");

});
```

At this stage:

```java
System.out.println(t1.getState());
```

Output:

```text
NEW
```

The thread exists as an object, but execution has not started.

---

# 🟡 16. RUNNABLE State

When you call:

```java
t1.start();
```

the thread transitions from NEW to RUNNABLE.

### Definition

RUNNABLE represents a thread that is eligible to execute or is executing on a CPU.

Java's RUNNABLE state includes both:

- Ready to run.
- Actually running.

This is different from some operating-system diagrams that separately show READY and RUNNING.

### Visual

```text
NEW
 |
 | start()
 ▼
RUNNABLE
```

The scheduler decides when the thread receives CPU time.

---

# 🔵 17. BLOCKED State

Imagine a classroom has only one microphone.

A student is using it.

Another student wants to use it but must wait.

That waiting student is BLOCKED.

### Definition

A thread enters BLOCKED state when it is waiting to acquire an intrinsic monitor lock.

Example:

```java
class Shared {

    synchronized void display() {

        System.out.println("Using shared resource");

    }

}
```

If one thread owns the object's monitor and another thread tries to enter the synchronized method, the second thread may become BLOCKED.

### Important

BLOCKED specifically refers to waiting to acquire a monitor lock.

It is not the general name for every kind of waiting.

---

# 🟣 18. WAITING State

Imagine a student says:

"I will wait until the teacher calls me."

No fixed waiting time is specified.

This is similar to WAITING.

### Definition

A thread enters WAITING state when it waits indefinitely for another thread to perform a particular action.

Common causes:

```java
wait();
```

```java
join();
```

```java
LockSupport.park();
```

The exact behavior depends on the operation.

### Example

```java
class MyThread extends Thread {

    @Override
    public void run() {

        try {

            Thread.sleep(1000);

        }

        catch (InterruptedException e) {

            Thread.currentThread().interrupt();

        }

    }

}
```

This example demonstrates timed waiting, not indefinite WAITING.

We will see WAITING with join() and wait() later.

---

# 🟠 19. TIMED_WAITING State

Imagine you tell your friend:

"I will wait for five minutes."

You have specified a time.

This is TIMED_WAITING.

Common causes:

```java
Thread.sleep(1000);
```

```java
object.wait(1000);
```

```java
thread.join(1000);
```

### Example

```java
class MyThread extends Thread {

    @Override
    public void run() {

        try {

            Thread.sleep(2000);

        }

        catch (InterruptedException e) {

            Thread.currentThread().interrupt();

        }

    }

}
```

During the sleep period, the thread is typically in TIMED_WAITING.

---

# 🔴 20. TERMINATED State

The thread has completed its execution.

Example:

```java
Thread t1 = new Thread(() -> {

    System.out.println("Task completed");

});

t1.start();
```

After the task finishes:

```text
TERMINATED
```

A terminated thread cannot be restarted.

### Lifecycle Diagram

```text
                  NEW
                   |
                   | start()
                   ▼
                RUNNABLE
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
       BLOCKED  WAITING  TIMED_WAITING
          |        |        |
          └────────┼────────┘
                   |
             Can become
              RUNNABLE
                   |
                   ▼
              TERMINATED
```

This is a simplified conceptual diagram.

Actual state transitions depend on the operation and synchronization conditions.

### AKTU Tip 🎓

Remember the six official Java thread states.

Do not confuse the official Java state model with operating-system scheduling states.

---

# ⏰ 21. Thread Scheduling

Imagine five students want to use one computer.

Who gets to use it first?

The operating system's scheduler and JVM execution environment determine scheduling behavior.

### Definition

Thread scheduling is the process of determining which eligible thread gets CPU execution time.

### Important Points

- Thread scheduling is generally nondeterministic.
- Execution order is not guaranteed.
- A thread may execute first in one run and second in another.
- Thread priority is only a scheduling hint, not a guarantee.
- Never rely on thread scheduling for correctness.

### Example

```java
class MyThread extends Thread {

    @Override
    public void run() {

        for (int i = 1; i <= 5; i++) {

            System.out.println(
                getName() + " : " + i
            );

        }

    }

}

public class Main {

    public static void main(String[] args) {

        MyThread t1 = new MyThread();

        MyThread t2 = new MyThread();

        t1.start();

        t2.start();

    }

}
```

Possible output:

```text
Thread-0 : 1
Thread-1 : 1
Thread-0 : 2
Thread-1 : 2
Thread-1 : 3
Thread-0 : 3
```

Another execution may produce a different order.

### Important

Do not assume that output will always follow the same sequence unless you explicitly coordinate the threads.

---

# 🎚️ 22. Thread Priority

Java allows threads to have priorities.

Constants:

```java
Thread.MIN_PRIORITY
```

```java
Thread.NORM_PRIORITY
```

```java
Thread.MAX_PRIORITY
```

Values:

| Constant | Value |
|---|---:|
| MIN_PRIORITY | 1 |
| NORM_PRIORITY | 5 |
| MAX_PRIORITY | 10 |

### Example

```java
Thread t1 = new Thread(() -> {

    System.out.println("Low priority");

});

Thread t2 = new Thread(() -> {

    System.out.println("High priority");

});

t1.setPriority(Thread.MIN_PRIORITY);

t2.setPriority(Thread.MAX_PRIORITY);

t1.start();

t2.start();
```

### Important

Higher priority does not guarantee earlier execution.

Priority handling depends on the JVM and operating-system scheduler.

Never use priority as a replacement for proper synchronization.

---

# 💤 23. sleep() Method

Imagine tumhara thread kaam kar raha hai.

Ab usse 2 seconds ka break chahiye.

Use:

```java
Thread.sleep()
```

### Definition

The sleep() method pauses the current thread for at least approximately the specified duration, subject to scheduling and system timing.

### Example

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 5; i++) {

            System.out.println(i);

            try {

                Thread.sleep(1000);

            }

            catch (InterruptedException e) {

                Thread.currentThread().interrupt();

                return;

            }

        }

    }

}
```

Output:

```text
1

2

3

4

5
```

Numbers are printed with approximately one-second intervals.

### Important Properties

1. `sleep()` is a static method of Thread.
2. It pauses the current thread.
3. It throws InterruptedException.
4. It does not release locks already held by the thread.
5. It moves the thread into TIMED_WAITING.

### Very Important

`sleep()` does not release an intrinsic monitor lock.

If a thread is sleeping inside a synchronized block, it continues holding that lock.

---

# 🤝 24. join() Method

Imagine your main thread needs to wait until a worker thread finishes.

Use:

```java
join()
```

### Definition

The join() method causes the calling thread to wait until the target thread terminates, subject to interruption.

### Example

```java
class Worker extends Thread {

    @Override
    public void run() {

        for (int i = 1; i <= 3; i++) {

            System.out.println(
                "Worker: " + i
            );

        }

    }

}

public class Main {

    public static void main(String[] args)
            throws InterruptedException {

        Worker worker = new Worker();

        worker.start();

        worker.join();

        System.out.println(
            "Main thread continues"
        );

    }

}
```

Possible output:

```text
Worker: 1
Worker: 2
Worker: 3
Main thread continues
```

### What Happened?

1. Worker thread starts.
2. Main calls worker.join().
3. Main waits for worker termination.
4. Worker completes.
5. Main continues.

### join() with Timeout

```java
worker.join(1000);
```

The caller waits for up to approximately one second.

If the worker has not finished, the caller can continue.

---

# 🧹 25. yield() Method

Imagine a thread says:

"Maybe another thread should get CPU time now."

Java provides:

```java
Thread.yield();
```

### Definition

The yield() method is a scheduling hint suggesting that the current thread is willing to let other runnable threads execute.

Example:

```java
class MyThread extends Thread {

    @Override
    public void run() {

        for (int i = 1; i <= 5; i++) {

            System.out.println(
                getName() + " " + i
            );

            Thread.yield();

        }

    }

}
```

### Important

`yield()`:

- Is a hint.
- Does not guarantee another thread will execute.
- Does not guarantee a context switch.
- Does not provide synchronization.

Never depend on yield() for correctness.

---

# 🚨 26. interrupt() Method

Imagine a thread is downloading a very large file.

Suddenly the user presses:

```text
CANCEL
```

We need a way to signal the thread.

Java provides:

```java
interrupt()
```

### Definition

The interrupt mechanism is used to request that a thread stop what it is doing or respond to cancellation.

It does not forcibly terminate the thread.

### Example

```java
class Worker extends Thread {

    @Override
    public void run() {

        while (!Thread.currentThread().isInterrupted()) {

            System.out.println("Working...");

        }

        System.out.println("Worker stopped");

    }

}

public class Main {

    public static void main(String[] args)
            throws InterruptedException {

        Worker worker = new Worker();

        worker.start();

        Thread.sleep(100);

        worker.interrupt();

    }

}
```

The worker periodically checks its interrupt status.

After receiving the request, it exits its loop.

### Important

Calling:

```java
worker.interrupt();
```

does not automatically kill the thread.

It sets or delivers an interruption signal according to the thread's state and blocking operation.

### What If the Thread Is Sleeping?

A thread blocked in sleep(), wait() or join() normally receives InterruptedException.

Example:

```java
class Worker extends Thread {

    @Override
    public void run() {

        try {

            while (true) {

                System.out.println("Working...");

                Thread.sleep(1000);

            }

        }

        catch (InterruptedException e) {

            System.out.println(
                "Worker interrupted"
            );

            Thread.currentThread().interrupt();

        }

    }

}
```

### Why Restore the Interrupt Status?

When InterruptedException is thrown by many blocking methods, the interrupt status is cleared.

Restoring it communicates the interruption to higher-level code.

---

# 🏃 27. Daemon Threads

Imagine an application has:

- Main application thread.
- Background monitoring thread.

The monitoring thread supports the application.

It is not necessarily supposed to keep the application alive by itself.

Java provides daemon threads.

### Definition

A daemon thread is a background thread that does not prevent the JVM from exiting when all remaining live threads are daemon threads.

### Example

```java
public class Main {

    public static void main(String[] args) {

        Thread daemon = new Thread(() -> {

            while (true) {

                System.out.println(
                    "Background monitoring..."
                );

            }

        });

        daemon.setDaemon(true);

        daemon.start();

        System.out.println("Main completed");

    }

}
```

The JVM may terminate after the main thread finishes if no non-daemon threads remain.

### Important

Call:

```java
setDaemon(true);
```

before starting the thread.

Calling it after the thread has started throws IllegalThreadStateException.

### Use Cases

- Background monitoring.
- Non-critical housekeeping.
- Supporting background services.

### Caution

Do not use daemon threads for critical work that must complete or release important resources before shutdown.

The JVM may exit without waiting for them.

---

# 🏷️ 28. Naming Threads

Thread names help debugging.

Example:

```java
Thread worker = new Thread(
    () -> System.out.println("Working"),
    "File-Downloader"
);

worker.start();
```

Inside the task:

```java
Thread.currentThread().getName();
```

This returns:

```text
File-Downloader
```

### Why Is This Useful?

Production logs become easier to understand.

Instead of:

```text
Thread-1
Thread-2
Thread-3
```

You may see:

```text
File-Downloader
Database-Worker
Notification-Worker
```

Meaningful thread names improve observability.

---

# 🔐 PART C — SYNCHRONIZATION & THREAD SAFETY

# 🚨 29. What Is a Race Condition?

Now comes one of the most important topics in multithreading.

Imagine a bank account.

Balance:

```text
₹1000
```

Two threads try to withdraw ₹700 simultaneously.

Thread A:

```text
Read balance = 1000
Calculate new balance = 300
```

Thread B:

```text
Read balance = 1000
Calculate new balance = 300
```

Both may write:

```text
300
```

But two withdrawals of ₹700 were attempted!

The account should not allow both.

### Definition

A race condition occurs when the correctness of a program depends on the timing or interleaving of concurrent operations on shared state.

### Example

```java
class Counter {

    int count = 0;

    void increment() {

        count++;

    }

}
```

Now two threads:

```java
public class Main {

    public static void main(String[] args)
            throws InterruptedException {

        Counter counter = new Counter();

        Runnable task = () -> {

            for (int i = 0; i < 100000; i++) {

                counter.increment();

            }

        };

        Thread t1 = new Thread(task);

        Thread t2 = new Thread(task);

        t1.start();

        t2.start();

        t1.join();

        t2.join();

        System.out.println(counter.count);

    }

}
```

Expected mathematical result:

```text
200000
```

But the actual result may be lower.

Why?

Because:

```java
count++;
```

is not an atomic operation.

Conceptually, it involves:

1. Read count.
2. Add one.
3. Write count.

Two threads can interfere with these steps.

### Important

The exact output is nondeterministic.

It may occasionally equal 200000, but that does not prove the code is thread-safe.

---

# 🔒 30. What Is a Critical Section?

Imagine only one person can use a bank's cash machine at a time.

The area where that person performs the transaction must be protected.

In programming, this protected region is called a critical section.

### Definition

A critical section is a part of a program that accesses shared mutable state and must be executed under appropriate synchronization to prevent unsafe interference.

Example:

```java
void withdraw(int amount) {

    // Critical section:
    // balance validation and update

}
```

We need a mechanism to protect it.

Java provides synchronization.

---

# 🔐 31. What Is Synchronization?

### Definition

Synchronization is a mechanism used to coordinate concurrent threads and control access to shared resources.

Java provides intrinsic locks and the `synchronized` keyword.

### Simple Analogy

Imagine a washroom with one key.

Only the person holding the key can enter.

After leaving, the person gives the key to the next person.

This is similar to mutual exclusion.

### Basic Syntax

```java
synchronized void methodName() {

    // Protected code

}
```

Only one thread at a time can own the corresponding object's intrinsic monitor lock.

---

# 🧸 32. Synchronized Method

Let's fix our counter.

```java
class Counter {

    int count = 0;

    synchronized void increment() {

        count++;

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args)
            throws InterruptedException {

        Counter counter = new Counter();

        Runnable task = () -> {

            for (int i = 0; i < 100000; i++) {

                counter.increment();

            }

        };

        Thread t1 = new Thread(task);

        Thread t2 = new Thread(task);

        t1.start();

        t2.start();

        t1.join();

        t2.join();

        System.out.println(counter.count);

    }

}
```

Output:

```text
200000
```

Why?

Because:

```java
synchronized void increment()
```

protects the method using the object's intrinsic lock.

Only one thread at a time can execute this synchronized instance method on the same object.

### Important

If two threads use two different Counter objects, they have different intrinsic locks.

Synchronization on one object does not automatically protect another object.

---

# 🧩 33. Synchronized Block

Sometimes we do not want to synchronize the entire method.

We only want to protect a small section.

Java provides synchronized blocks.

### Syntax

```java
synchronized (lockObject) {

    // Critical section

}
```

### Example

```java
class Counter {

    int count = 0;

    private final Object lock = new Object();

    void increment() {

        synchronized (lock) {

            count++;

        }

    }

}
```

### Why Use Synchronized Blocks?

- Smaller critical sections.
- Better control over lock scope.
- Avoid unnecessary synchronization.
- Protect only shared-state operations.

### Important

Use a private lock object when you need a dedicated synchronization mechanism.

Avoid synchronizing on publicly accessible objects such as String literals or public fields because unrelated code could acquire the same monitor.

---

# 🏢 34. Static Synchronization

Now imagine a class-level shared counter.

```java
class Counter {

    static int count = 0;

}
```

All instances share the same static variable.

To protect it, we can use a static synchronized method.

### Example

```java
class Counter {

    static int count = 0;

    static synchronized void increment() {

        count++;

    }

}
```

### Which Lock Is Used?

A synchronized instance method locks:

```java
this
```

A static synchronized method locks the Class object associated with the declaring class.

For example:

```java
Counter.class
```

### Difference

| Synchronized Instance Method | Static Synchronized Method |
|---|---|
| Locks current object | Locks class-level Class object |
| Protects instance-level shared state when all access follows same lock | Protects class-level shared state when all access follows same lock |
| Different objects have different locks | Same class uses the same Class object monitor |

---

# 🧠 35. What Is an Intrinsic Lock?

Every Java object can be associated with an intrinsic monitor.

The `synchronized` keyword uses this monitor.

### Important Properties

1. A thread must own the monitor before entering a synchronized region protected by it.
2. Only one thread can own that monitor at a time.
3. The monitor is reentrant.
4. Exiting a synchronized region releases the monitor.
5. Synchronization also establishes memory-visibility guarantees.

### What Is Reentrant Synchronization?

Imagine a thread enters a synchronized method.

That method calls another synchronized method on the same object.

The thread can acquire the same monitor again.

It does not block itself.

This is called reentrant locking.

### Example

```java
class Demo {

    synchronized void first() {

        System.out.println("First");

        second();

    }

    synchronized void second() {

        System.out.println("Second");

    }

}
```

This works because intrinsic monitors are reentrant.

---

# 🚦 36. What Is Deadlock?

Imagine two people.

Person A has the key to Room 1 and wants the key to Room 2.

Person B has the key to Room 2 and wants the key to Room 1.

Both wait forever.

This is deadlock.

### Definition

A deadlock is a situation in which two or more threads are permanently blocked because each is waiting for a resource held by another.

### Example

```java
class Main {

    static final Object lock1 = new Object();

    static final Object lock2 = new Object();

    public static void main(String[] args) {

        Thread t1 = new Thread(() -> {

            synchronized (lock1) {

                System.out.println(
                    "Thread 1 locked lock1"
                );

                synchronized (lock2) {

                    System.out.println(
                        "Thread 1 locked lock2"
                    );

                }

            }

        });

        Thread t2 = new Thread(() -> {

            synchronized (lock2) {

                System.out.println(
                    "Thread 2 locked lock2"
                );

                synchronized (lock1) {

                    System.out.println(
                        "Thread 2 locked lock1"
                    );

                }

            }

        });

        t1.start();

        t2.start();

    }

}
```

This program has a potential deadlock.

### How?

Thread 1:

```text
Locks lock1
Waits for lock2
```

Thread 2:

```text
Locks lock2
Waits for lock1
```

Both can end up waiting forever.

### Four Necessary Deadlock Conditions

Known as Coffman conditions:

1. Mutual Exclusion.
2. Hold and Wait.
3. No Preemption.
4. Circular Wait.

When all four conditions hold, deadlock is possible.

### How to Prevent Deadlock?

**1. Consistent Lock Ordering**

Always acquire locks in the same global order.

**2. Avoid Unnecessary Nested Locks**

Keep synchronization simple.

**3. Use Timeouts Where Appropriate**

Explicit locks such as ReentrantLock support timed acquisition.

**4. Minimize Lock Scope**

Do not hold locks longer than necessary.

**5. Avoid Calling Unknown External Code While Holding Locks**

External calls may introduce unexpected lock dependencies.

### Engineering Tip

A deadlock is not fixed by adding more threads.

It requires fixing the locking design.

---

# 👁️ 37. What Is the volatile Keyword?

Imagine one thread changes a flag:

```java
boolean running = false;
```

Another thread checks it repeatedly.

Without appropriate synchronization, the second thread is not guaranteed to observe the update according to Java's memory model.

Java provides:

```java
volatile
```

### Definition

The volatile keyword establishes visibility and ordering guarantees for reads and writes of a variable across threads.

### Example

```java
class Worker {

    private volatile boolean running = true;

    void work() {

        while (running) {

            // Perform work

        }

        System.out.println("Stopped");

    }

    void stop() {

        running = false;

    }

}
```

The volatile write to running happens-before subsequent reads of that variable that observe it according to the Java Memory Model.

### What Does Volatile Guarantee?

- Visibility of writes to other threads.
- Certain ordering guarantees.
- Does not provide mutual exclusion.
- Does not make compound operations atomic.

### Important

This is not safe:

```java
volatile int count = 0;

count++;
```

Why?

Because increment is a compound read-modify-write operation.

Volatile does not make it atomic.

---

# ⚛️ 38. Atomic Variables

Now imagine we want a thread-safe counter.

We can use:

```java
AtomicInteger
```

### Definition

Atomic variables provide atomic operations for individual variables without requiring ordinary synchronized blocks for every operation.

They are available in:

```java
java.util.concurrent.atomic
```

### Example

```java
import java.util.concurrent.atomic.AtomicInteger;

class Counter {

    AtomicInteger count = new AtomicInteger(0);

    void increment() {

        count.incrementAndGet();

    }

}
```

Main:

```java
import java.util.concurrent.atomic.AtomicInteger;

public class Main {

    public static void main(String[] args)
            throws InterruptedException {

        AtomicInteger count = new AtomicInteger(0);

        Runnable task = () -> {

            for (int i = 0; i < 100000; i++) {

                count.incrementAndGet();

            }

        };

        Thread t1 = new Thread(task);

        Thread t2 = new Thread(task);

        t1.start();

        t2.start();

        t1.join();

        t2.join();

        System.out.println(count.get());

    }

}
```

Output:

```text
200000
```

### Common Atomic Classes

| Class | Purpose |
|---|---|
| AtomicInteger | Atomic integer operations |
| AtomicLong | Atomic long operations |
| AtomicBoolean | Atomic boolean operations |
| AtomicReference | Atomic reference updates |
| LongAdder | High-contention statistical counters |

### Important

Atomic classes are useful for independent atomic state updates.

They do not automatically make a complicated multi-variable business operation atomic.

For compound operations, use appropriate synchronization or transactional mechanisms.

---

# 🗣️ 39. Inter-Thread Communication

Imagine a producer creates food.

A consumer eats food.

But the consumer should not eat before food is ready.

How do they communicate?

Java provides monitor-based methods:

```java
wait()
notify()
notifyAll()
```

These methods belong to Object.

We introduced them in Chapter 19.

Now let's understand their actual purpose.

### wait()

Causes the current thread to wait until notified, interrupted or timed out when using the timed form.

It releases the monitor of the object on which wait() is called.

### notify()

Wakes one thread waiting on that object's monitor.

### notifyAll()

Wakes all threads waiting on that object's monitor.

### Important Rules

1. Call these methods while owning the object's monitor.
2. Otherwise, IllegalMonitorStateException occurs.
3. wait() releases that object's monitor.
4. notify() does not immediately release the monitor.
5. The awakened thread must reacquire the monitor before continuing.
6. Always check the condition in a loop.

---

# 🍔 40. Producer-Consumer Problem

This is a classic operating-systems and concurrency problem.

Imagine:

- Producer creates food.
- Consumer eats food.
- Only one item can be stored at a time.

### Example

```java
class SharedBuffer {

    private Integer item;

    synchronized void produce(int value)
            throws InterruptedException {

        while (item != null) {

            wait();

        }

        item = value;

        System.out.println(
            "Produced: " + value
        );

        notifyAll();

    }

    synchronized int consume()
            throws InterruptedException {

        while (item == null) {

            wait();

        }

        int value = item;

        item = null;

        System.out.println(
            "Consumed: " + value
        );

        notifyAll();

        return value;

    }

}
```

### Explanation

Producer:

1. Checks whether buffer is occupied.
2. If occupied, waits.
3. Stores item.
4. Notifies waiting threads.

Consumer:

1. Checks whether item exists.
2. If empty, waits.
3. Takes item.
4. Clears buffer.
5. Notifies waiting threads.

### Why Use while Instead of if?

Because a waiting thread may wake up without the condition being true.

This can happen due to spurious wakeups or because another thread changes the condition before the awakened thread reacquires the monitor.

Therefore:

```java
while (condition) {

    wait();

}
```

is the correct pattern.

### Modern Alternative

For production producer-consumer systems, Java provides:

```java
BlockingQueue
```

Example:

```java
BlockingQueue<Integer> queue =
    new ArrayBlockingQueue<>(10);
```

It handles much of the coordination automatically.

We will study collections and concurrent collections in Chapter 23.

---

# 🚀 PART D — MODERN JAVA CONCURRENCY

# 🧰 41. What Is ExecutorService?

Imagine a software company receives 10,000 tasks.

Should it create 10,000 separate threads?

Not necessarily!

Creating too many threads can waste resources.

Instead, companies use worker pools.

Java provides:

```java
ExecutorService
```

### Definition

ExecutorService is an interface that manages asynchronous task execution and provides lifecycle and task-submission methods.

### Example

```java
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public class Main {

    public static void main(String[] args) {

        ExecutorService executor =
            Executors.newFixedThreadPool(2);

        try {

            for (int i = 1; i <= 5; i++) {

                int taskId = i;

                executor.submit(() -> {

                    System.out.println(
                        "Task " + taskId +
                        " executed by " +
                        Thread.currentThread().getName()
                    );

                });

            }

        }

        finally {

            executor.shutdown();

        }

    }

}
```

Possible output:

```text
Task 1 executed by pool-1-thread-1
Task 2 executed by pool-1-thread-2
Task 3 executed by pool-1-thread-1
Task 4 executed by pool-1-thread-2
Task 5 executed by pool-1-thread-1
```

Actual execution order can vary.

### What Happened?

We created:

```java
Executors.newFixedThreadPool(2);
```

This creates an executor with two worker threads.

We submitted five tasks.

The executor reused its worker threads to execute those tasks.

### Benefits

- Thread reuse.
- Centralized task management.
- Controlled concurrency.
- Better resource management.
- Cleaner application architecture.

---

# 🧵 42. What Is a Thread Pool?

### Definition

A thread pool is a collection of worker threads maintained for executing submitted tasks.

### Example

```text
             TASK QUEUE
          ┌────┬────┬────┐
          │ T1 │ T2 │ T3 │
          └────┴────┴────┘
                 |
        ┌────────┴────────┐
        |                 |
    Worker 1          Worker 2
        |                 |
      Task 1            Task 2
```

After finishing their current tasks, workers can process more tasks.

### Common Executor Factories

| Factory | Purpose |
|---|---|
| newFixedThreadPool | Fixed number of worker threads |
| newSingleThreadExecutor | Single worker thread |
| newCachedThreadPool | Dynamically creates/reuses workers |
| newScheduledThreadPool | Executes delayed and periodic tasks |

### Important Engineering Note

The convenience Executors factories may use unbounded queues or dynamically growing pools depending on the factory.

In production, consider explicit ThreadPoolExecutor configuration, bounded queues and deliberate rejection policies.

Do not blindly create an unlimited number of tasks.

---

# 📦 43. Future

Imagine you submit a task.

You do not need the result immediately.

You want to retrieve it later.

Java provides:

```java
Future<T>
```

### Definition

Future represents the result of an asynchronous computation that may complete in the future.

### Example

```java
import java.util.concurrent.*;

public class Main {

    public static void main(String[] args)
            throws Exception {

        ExecutorService executor =
            Executors.newSingleThreadExecutor();

        try {

            Future<Integer> future =
                executor.submit(() -> {

                    Thread.sleep(1000);

                    return 100 + 200;

                });

            System.out.println("Task submitted");

            Integer result = future.get();

            System.out.println(result);

        }

        finally {

            executor.shutdown();

        }

    }

}
```

Output:

```text
Task submitted

300
```

### Important

`future.get()` blocks the calling thread until the result is available, unless it is already complete.

This means Future supports asynchronous execution, but retrieving the result can still block.

---

# 🔗 44. CompletableFuture — Introduction

Future is useful, but complex asynchronous workflows can become difficult to manage.

Java provides:

```java
CompletableFuture
```

### Definition

CompletableFuture represents a future result that can be explicitly completed and supports asynchronous task composition and callbacks.

### Example

```java
import java.util.concurrent.CompletableFuture;

public class Main {

    public static void main(String[] args) {

        CompletableFuture<String> future =
            CompletableFuture.supplyAsync(() -> {

                return "Hello";

            });

        future.thenApply(value -> value + " Java")
              .thenAccept(System.out::println)
              .join();

    }

}
```

Output:

```text
Hello Java
```

### Explanation

```java
supplyAsync()
```

Starts an asynchronous computation that returns a value.

```java
thenApply()
```

Transforms the result.

```java
thenAccept()
```

Consumes the result.

```java
join()
```

Waits for completion and returns the result, wrapping failures in CompletionException where applicable.

### Industry Use Cases

- Calling multiple APIs.
- Background processing.
- Chaining service operations.
- Asynchronous workflows.
- Combining independent results.

---

# 📚 45. Concurrent Collections

Imagine multiple threads access a normal HashMap.

If they modify it concurrently without coordination, problems may occur.

Java provides concurrent data structures.

Examples:

| Collection | Purpose |
|---|---|
| ConcurrentHashMap | Concurrent key-value access |
| CopyOnWriteArrayList | Read-heavy concurrent list use cases |
| BlockingQueue | Thread-safe producer-consumer coordination |
| ConcurrentLinkedQueue | Non-blocking concurrent queue |
| ConcurrentSkipListMap | Concurrent sorted map |

### Example — ConcurrentHashMap

```java
import java.util.concurrent.ConcurrentHashMap;

public class Main {

    public static void main(String[] args) {

        ConcurrentHashMap<Integer, String> map =
            new ConcurrentHashMap<>();

        map.put(1, "Aman");

        map.put(2, "Rahul");

        System.out.println(map.get(1));

    }

}
```

Output:

```text
Aman
```

### Important

Concurrent collections provide thread-safe operations according to their documented contracts.

They do not automatically make an entire multi-step business operation atomic.

For compound operations, use methods such as:

```java
compute()
```

```java
putIfAbsent()
```

or other suitable atomic operations.

---

# ⚡ 46. Virtual Threads

Now let's explore a modern Java feature.

Traditional platform threads are generally associated with operating-system threads.

For applications that handle very large numbers of mostly waiting tasks, creating huge numbers of platform threads can become expensive.

Java introduced virtual threads.

### Definition

A virtual thread is a lightweight Java thread managed by the Java runtime rather than being permanently tied one-to-one to an operating-system thread.

Virtual threads were introduced as a preview feature in Java 19 and became final in Java 21.

### Example — Java 21+

```java
public class Main {

    public static void main(String[] args)
            throws InterruptedException {

        Thread thread = Thread.startVirtualThread(() -> {

            System.out.println(
                "Hello from virtual thread!"
            );

        });

        thread.join();

    }

}
```

Output:

```text
Hello from virtual thread!
```

### Another Example

```java
public class Main {

    public static void main(String[] args) {

        Thread.startVirtualThread(() -> {

            System.out.println(
                Thread.currentThread()
            );

        });

    }

}
```

### Platform Threads vs Virtual Threads

| Platform Threads | Virtual Threads |
|---|---|
| Typically mapped to OS threads | Scheduled by JVM over carrier platform threads |
| More expensive to create in very large numbers | Much cheaper for large numbers of mostly waiting tasks |
| Suitable for CPU-intensive and general workloads | Particularly useful for blocking I/O-heavy workloads |
| Limited by operating-system thread resources | Can support very large numbers of concurrent tasks |

### Important

Virtual threads do not make CPU-bound computations faster automatically.

They are most useful when many tasks spend significant time waiting for I/O.

### Career Connection

Virtual threads are especially relevant in modern Java backend development.

---

# 🏢 47. Hypothetical Industry Reality Check — Duplicate Payment Bug

Imagine a fintech company has a payment application.

Two users or two concurrent requests attempt to update the same account.

The account balance is:

```text
₹10,000
```

Two withdrawals happen:

```text
Request A → ₹6,000
Request B → ₹5,000
```

Without appropriate concurrency control, both operations may read the same old balance.

Both may incorrectly conclude that sufficient balance exists.

### Problem

Concurrent updates produce an inconsistent financial state.

### Root Cause

The balance check and update are not performed as one atomic operation.

### Solution

For an educational in-memory example, protect the critical section using synchronization.

```java
class BankAccount {

    private double balance;

    BankAccount(double balance) {

        this.balance = balance;

    }

    public synchronized boolean withdraw(double amount) {

        if (amount <= 0) {

            throw new IllegalArgumentException(
                "Invalid withdrawal amount"
            );

        }

        if (amount > balance) {

            return false;

        }

        balance -= amount;

        return true;

    }

    public synchronized double getBalance() {

        return balance;

    }

}
```

### Test Using Multiple Threads

```java
public class Main {

    public static void main(String[] args)
            throws InterruptedException {

        BankAccount account =
            new BankAccount(10000);

        Thread t1 = new Thread(() -> {

            System.out.println(
                "A: " + account.withdraw(6000)
            );

        });

        Thread t2 = new Thread(() -> {

            System.out.println(
                "B: " + account.withdraw(5000)
            );

        });

        t1.start();

        t2.start();

        t1.join();

        t2.join();

        System.out.println(
            "Final Balance: " +
            account.getBalance()
        );

    }

}
```

Possible outcome:

```text
A: true
B: false
Final Balance: 4000.0
```

Or:

```text
B: true
A: false
Final Balance: 5000.0
```

Both are valid.

Only one withdrawal succeeds.

### Testing Strategy

1. Test successful withdrawal.
2. Test insufficient balance.
3. Test two simultaneous withdrawals.
4. Test concurrent balance reads.
5. Verify that the final balance never becomes negative.
6. Repeat the test many times.

### Important Production Limitation

Java synchronization protects threads sharing the same object inside one JVM.

It does not protect a bank account accessed by multiple application servers or multiple independent processes.

Real financial systems require database transactions, locking or concurrency-control strategies, idempotency and auditability.

Also, real monetary values should use BigDecimal rather than double.

### Career Connection

This problem-solving knowledge is useful in:

- Banking systems.
- Backend APIs.
- Database applications.
- Android background operations.
- Distributed systems.
- High-throughput services.

---

# 🧪 48. Practical Internship Lab — Concurrent Task Manager

Now your senior engineer gives you a task.

Build an application that processes multiple jobs using a thread pool.

### Requirements

1. Accept multiple tasks.
2. Execute them concurrently.
3. Limit the number of worker threads.
4. Collect results.
5. Handle exceptions.
6. Shut down the executor properly.

### Implementation

```java
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.*;

public class Main {

    public static void main(String[] args)
            throws InterruptedException {

        ExecutorService executor =
            Executors.newFixedThreadPool(3);

        List<Future<Integer>> results =
            new ArrayList<>();

        try {

            for (int i = 1; i <= 5; i++) {

                int number = i;

                Future<Integer> future =
                    executor.submit(() -> {

                        System.out.println(
                            "Processing " + number +
                            " using " +
                            Thread.currentThread().getName()
                        );

                        return number * number;

                    });

                results.add(future);

            }

            for (Future<Integer> future : results) {

                try {

                    System.out.println(
                        "Result: " + future.get()
                    );

                }

                catch (ExecutionException e) {

                    System.out.println(
                        "Task failed: " +
                        e.getCause()
                    );

                }

            }

        }

        finally {

            executor.shutdown();

            if (!executor.awaitTermination(
                    5,
                    TimeUnit.SECONDS
            )) {

                executor.shutdownNow();

            }

        }

    }

}
```

### Possible Output

```text
Processing 1 using pool-1-thread-1
Processing 2 using pool-1-thread-2
Processing 3 using pool-1-thread-3
Processing 4 using pool-1-thread-1
Processing 5 using pool-1-thread-2

Result: 1
Result: 4
Result: 9
Result: 16
Result: 25
```

The exact execution order may vary.

### What Did We Learn?

| Concept | Implementation |
|---|---|
| ExecutorService | Task management |
| Fixed Thread Pool | Limits worker count |
| Callable | Returns results |
| Future | Represents task results |
| submit() | Submits tasks |
| get() | Retrieves results |
| shutdown() | Stops accepting new tasks |
| awaitTermination() | Waits for termination |
| shutdownNow() | Requests interruption of running tasks |

### Important

`shutdownNow()` requests interruption; it does not guarantee that every task will immediately stop.

Tasks should cooperate with interruption.

---

# ⚠️ 49. Common Multithreading Mistakes

### Mistake 01 — Calling run() Instead of start()

```java
thread.run();
```

This does not create a new thread.

Use:

```java
thread.start();
```

### Mistake 02 — Starting the Same Thread Twice

A Thread object can be started only once.

Create a new Thread for another execution.

### Mistake 03 — Assuming Execution Order

Concurrent thread scheduling is not deterministic.

### Mistake 04 — Assuming sleep() Releases Locks

It does not.

### Mistake 05 — Using volatile for Compound Operations

Volatile does not make:

```java
count++;
```

atomic.

### Mistake 06 — Forgetting Synchronization

Shared mutable state can produce race conditions.

### Mistake 07 — Synchronizing Everything

Excessive synchronization can reduce concurrency and performance.

### Mistake 08 — Ignoring InterruptedException

Do not silently swallow interruption.

Propagate it or restore the interrupt status when appropriate.

### Mistake 09 — Creating Too Many Threads

Use appropriate executors and concurrency limits.

### Mistake 10 — Creating Deadlocks

Use consistent lock ordering and minimize nested locks.

### Mistake 11 — Forgetting Executor Shutdown

Always manage executor lifecycle.

### Mistake 12 — Assuming Concurrent Collections Make All Operations Atomic

Thread-safe individual methods do not automatically make arbitrary multi-step workflows atomic.

---

# 🧰 50. Professional Coding Practices

1. Prefer Runnable or Callable for defining tasks.
2. Prefer ExecutorService for managing groups of tasks.
3. Use thread pools with deliberate resource limits.
4. Use meaningful thread names.
5. Avoid shared mutable state when possible.
6. Use synchronization where required.
7. Prefer immutable objects for shared data.
8. Use atomic classes for suitable atomic state updates.
9. Understand volatile's limitations.
10. Avoid deadlocks through consistent lock ordering.
11. Handle interruption correctly.
12. Do not depend on thread scheduling order.
13. Avoid long-running work while holding locks.
14. Use concurrent collections where suitable.
15. Test concurrency repeatedly.
16. Use thread dumps to investigate stuck applications.
17. Use appropriate monitoring and profiling tools.
18. Consider virtual threads for suitable blocking workloads.

### Senior Engineer's Rule

**The goal of multithreading is not to create the maximum number of threads. The goal is to coordinate concurrent work correctly while using system resources efficiently.**

---

# 🎓 51. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define process.
2. Define thread.
3. What is multithreading?
4. Differentiate process and thread.
5. What is concurrency?
6. What is parallelism?
7. What is the Thread class?
8. What is Runnable?
9. Differentiate start() and run().
10. List Java thread states.
11. What is thread scheduling?
12. What is sleep()?
13. What is join()?
14. What is yield()?
15. What is synchronization?
16. Define race condition.
17. What is deadlock?
18. What is volatile?
19. What is a daemon thread?
20. What is ExecutorService?

## Important 5-Mark Questions

1. Explain the concept of multithreading.
2. Differentiate process and thread.
3. Explain concurrency and parallelism.
4. Explain thread creation by extending Thread.
5. Explain thread creation using Runnable.
6. Differentiate Thread and Runnable.
7. Explain the Java thread lifecycle.
8. Explain thread scheduling and priority.
9. Explain sleep(), join() and yield().
10. Explain the interrupt mechanism.
11. Explain synchronized methods.
12. Explain synchronized blocks.
13. Explain static synchronization.
14. Explain race conditions.
15. Explain deadlocks.
16. Explain volatile and atomic variables.
17. Explain producer-consumer communication.
18. Explain ExecutorService and thread pools.

## Important 10-Mark Questions

1. Explain multithreading and its advantages with a suitable diagram.
2. Explain the lifecycle of a thread with a state-transition diagram.
3. Explain different methods of creating threads in Java.
4. Differentiate Thread class and Runnable interface with programs.
5. Explain thread synchronization with a suitable Java program.
6. Explain race conditions and critical sections.
7. Explain deadlock, its necessary conditions and prevention techniques.
8. Explain inter-thread communication using wait(), notify() and notifyAll().
9. Explain the volatile keyword and atomic variables.
10. Explain ExecutorService and thread pool management.
11. Explain Callable, Future and CompletableFuture.
12. Explain virtual threads and their advantages.

### AKTU Answer-Writing Strategy

For multithreading:

1. Definition.
2. Advantages.
3. Process vs thread.
4. Thread creation methods.
5. Example program.

For thread lifecycle:

1. Definition.
2. Six Java thread states.
3. State-transition diagram.
4. Explanation of each state.
5. Example.

For synchronization:

1. Definition.
2. Race condition.
3. Critical section.
4. Synchronized method.
5. Synchronized block.
6. Program and output.

For deadlock:

1. Definition.
2. Example.
3. Four necessary conditions.
4. Prevention techniques.

---

# 🧪 52. Internship Assignments

Your senior engineer has assigned three tasks.

## 🟢 Assignment 01 — Beginner

### Task: Multithreaded Number Printer

Create two threads.

Requirements:

1. Thread 1 prints numbers from 1 to 10.
2. Thread 2 prints numbers from 11 to 20.
3. Give meaningful thread names.
4. Use start().
5. Use join().
6. Explain why output order may differ.

Skills tested:

- Thread class.
- Runnable.
- start().
- join().
- Thread naming.

## 🟡 Assignment 02 — Intermediate

### Task: Thread-Safe Counter

Create a counter shared by five threads.

Requirements:

1. Each thread increments the counter 10,000 times.
2. First implement without synchronization.
3. Observe inconsistent results.
4. Fix using synchronized.
5. Fix using AtomicInteger.
6. Compare both implementations.

Skills tested:

- Race conditions.
- Critical sections.
- Synchronization.
- AtomicInteger.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Concurrent Banking System

Create:

```text
Banking System
      |
      ├── BankAccount
      |
      ├── TransactionService
      |
      ├── TransactionWorker
      |
      └── TransactionManager
```

Requirements:

1. Support concurrent withdrawals.
2. Prevent negative balances.
3. Implement synchronization.
4. Test simultaneous requests.
5. Introduce a deliberate race condition.
6. Fix the race condition.
7. Demonstrate a potential deadlock.
8. Fix the deadlock using consistent lock ordering.
9. Use ExecutorService.
10. Handle task exceptions.
11. Shut down executors correctly.
12. Document the concurrency design.

Skills tested:

- Multithreading.
- Synchronization.
- Deadlock prevention.
- ExecutorService.
- Race-condition debugging.
- Testing.

---

# 🧠 53. Final Knowledge Check

Try answering without looking at the notes.

1. What is a process?
2. What is a thread?
3. Differentiate process and thread.
4. What is multitasking?
5. What is multithreading?
6. Differentiate concurrency and parallelism.
7. What is the Thread class?
8. What is Runnable?
9. What is Callable?
10. Differentiate start() and run().
11. What are the six Java thread states?
12. Explain NEW and RUNNABLE.
13. What is BLOCKED?
14. Differentiate WAITING and TIMED_WAITING.
15. What is TERMINATED?
16. What is thread scheduling?
17. Does thread priority guarantee execution order?
18. What is sleep()?
19. Does sleep() release locks?
20. What is join()?
21. What is yield()?
22. What is interruption?
23. What is a daemon thread?
24. What is a race condition?
25. What is a critical section?
26. What is synchronization?
27. What is an intrinsic lock?
28. What is a synchronized block?
29. What is static synchronization?
30. What is reentrant synchronization?
31. What is deadlock?
32. Explain the four Coffman conditions.
33. What is volatile?
34. Why is volatile insufficient for count++?
35. What are atomic variables?
36. Explain wait(), notify() and notifyAll().
37. What is the producer-consumer problem?
38. What is ExecutorService?
39. What is a thread pool?
40. What is Future?
41. What is CompletableFuture?
42. What are concurrent collections?
43. What are virtual threads?
44. How can deadlocks be prevented?

---

# 🏁 54. Internship Day 22 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Process | Understand program execution |
| Thread | Understand execution paths |
| Multithreading | Create concurrent tasks |
| Concurrency | Understand overlapping progress |
| Parallelism | Understand simultaneous execution |
| Thread Class | Create a thread |
| Runnable | Define reusable tasks |
| Callable | Return task results |
| start() | Start new thread execution |
| run() | Understand ordinary method invocation |
| Lifecycle | Identify all six states |
| Scheduling | Understand execution order |
| sleep() | Pause current thread |
| join() | Wait for thread completion |
| yield() | Understand scheduling hint |
| interrupt() | Request cooperative cancellation |
| Daemon Thread | Understand background execution |
| Race Condition | Identify shared-state problems |
| Synchronization | Protect critical sections |
| Intrinsic Lock | Understand monitor ownership |
| Deadlock | Identify circular waiting |
| volatile | Understand visibility guarantees |
| Atomic Variables | Perform atomic updates |
| wait/notify | Coordinate threads |
| ExecutorService | Manage tasks |
| Thread Pool | Reuse worker threads |
| Future | Retrieve asynchronous results |
| CompletableFuture | Compose asynchronous tasks |
| Concurrent Collections | Use thread-safe data structures |
| Virtual Threads | Understand lightweight concurrency |

---

# 🎉 Congratulations, Junior Java Developer!

You have completed one of the most important chapters in Java programming.

Let's revise the most important syntax.

### Creating Thread

```java
class Worker extends Thread {

    public void run() {

        System.out.println("Working");

    }

}
```

### Using Runnable

```java
Runnable task = () -> {

    System.out.println("Working");

};

new Thread(task).start();
```

### Using Callable

```java
Callable<Integer> task = () -> 100;
```

### Starting Thread

```java
thread.start();
```

### Waiting for Thread

```java
thread.join();
```

### Sleeping

```java
Thread.sleep(1000);
```

### Synchronization

```java
synchronized void increment() {

    count++;

}
```

### Volatile

```java
volatile boolean running = true;
```

### AtomicInteger

```java
AtomicInteger count = new AtomicInteger(0);

count.incrementAndGet();
```

### ExecutorService

```java
ExecutorService executor =
    Executors.newFixedThreadPool(3);
```

### Virtual Thread — Java 21+

```java
Thread.startVirtualThread(() -> {

    System.out.println("Hello");

});
```

---

# 🧠 The Engineering Mindset

A beginner thinks:

"How do I start five threads?"

A programmer thinks:

"How do I execute these five tasks concurrently?"

An engineer thinks:

"Which tasks can safely run concurrently, what shared state exists, where are the synchronization boundaries, can a race condition occur, how do I prevent deadlocks, and how will the application behave under load?"

That is the difference between simply using multithreading and engineering reliable concurrent software.

**Remember: More threads do not automatically mean more performance. Correct coordination, resource management and predictable behavior are what make concurrent systems reliable.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 23 — Java Collections Framework & Iterable

Imagine tumhare paas 1,000 students ki list hai. 👨‍🎓👩‍🎓

Ab tumhe:

- Students store karne hain.
- Search karna hai.
- Delete karna hai.
- Sort karna hai.
- Duplicate entries remove karni hain.

Kya tum har baar manually arrays manage karoge?

Nahi bhai! 😂

Java provides the **Collections Framework**.

In Chapter 23, we will learn:

- What is the Collections Framework?
- Why collections are needed.
- Collection vs Collections.
- Iterable interface.
- Iterator.
- List interface.
- Set interface.
- Queue interface.
- Deque interface.
- Map interface.
- ArrayList.
- LinkedList.
- HashSet.
- TreeSet.
- HashMap.
- TreeMap.
- Sorting and comparators.
- Time complexity.
- Choosing the correct collection.

**Next day, we will learn how Java stores, searches, sorts and manages thousands of objects efficiently!** 📚⚡
