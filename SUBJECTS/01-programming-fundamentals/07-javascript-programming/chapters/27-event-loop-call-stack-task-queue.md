# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 27 — Event Loop, Call Stack & Task Queues

> 🎯 **Internship Day 27:** Understanding the Internal Execution Model of JavaScript  
> 🧑‍💻 **Focus:** JavaScript Runtime, Call Stack, Heap, Event Loop, Task Queue, Microtask Queue, Macrotasks, Promise Scheduling  
> 🏢 **Engineering Goal:** Understand how JavaScript coordinates synchronous and asynchronous operations and predict execution order accurately.

---

# 🗺️ 1. Why Do We Need the Event Loop?

In previous chapters, we learned:

- Chapter 24: Synchronous vs Asynchronous JavaScript.
- Chapter 25: Promises and Promise Chaining.
- Chapter 26: Async/Await and Asynchronous Error Handling.

Now consider:

```javascript
console.log("Start");

setTimeout(() => {
    console.log("Timer");
}, 0);

Promise.resolve().then(() => {
    console.log("Promise");
});

console.log("End");
```

What will be the output?

```text
Start
End
Promise
Timer
```

Why?

- Why doesn't the timer execute immediately?
- Why does the Promise callback execute before the timer?
- How does JavaScript decide which callback runs first?
- How can JavaScript handle asynchronous operations while executing code on one thread?

To answer these questions, we need to understand the **JavaScript Event Loop**.

---

# 🧠 2. Understanding the JavaScript Runtime

A JavaScript engine alone does not provide every capability required by a complete application.

The runtime environment provides additional components and APIs.

For example, a browser provides:

- DOM APIs.
- Timer APIs.
- Fetch API.
- Browser event handling.
- Task scheduling mechanisms.

Node.js provides its own runtime APIs and event-loop implementation.

### Simplified JavaScript Runtime Architecture

```text
             JAVASCRIPT RUNTIME
                     |
        ┌────────────┴────────────┐
        |                         |
        v                         v
  JAVASCRIPT ENGINE          HOST ENVIRONMENT
        |                         |
   ┌────┴─────┐             ┌─────┴─────┐
   |          |             |           |
   v          v             v           v
Call Stack   Heap         Timers     Network APIs
                              |
                              v
                         Task Queues
                              |
                              v
                         Event Loop
                              |
                              v
                         Call Stack
```

This is a simplified conceptual model.

The actual implementation differs between browsers and Node.js.

### Main Components

| Component | Responsibility |
|---|---|
| JavaScript Engine | Executes JavaScript |
| Call Stack | Tracks function execution |
| Heap | Stores dynamically allocated objects |
| Host Environment | Provides external APIs |
| Task Queue | Holds scheduled tasks |
| Microtask Queue | Holds microtasks |
| Event Loop | Coordinates task execution |

---

# 📚 3. JavaScript Call Stack

The Call Stack is a data structure used by the JavaScript engine to manage function execution.

It follows the **LIFO** principle.

LIFO means:

**Last In, First Out.**

The most recently added function is removed first.

### Example

```javascript
function first() {
    console.log("First");
}

function second() {
    first();

    console.log("Second");
}

second();
```

Output:

```text
First
Second
```

### Step-by-Step Execution

Initially:

```text
Call Stack
-----------
Empty
```

When `second()` executes:

```text
Call Stack
-----------
second()
```

When `first()` is called:

```text
Call Stack
-----------
first()
second()
```

When `first()` completes:

```text
Call Stack
-----------
second()
```

When `second()` completes:

```text
Call Stack
-----------
Empty
```

### Another Example

```javascript
function one() {
    two();

    console.log("One");
}

function two() {
    three();

    console.log("Two");
}

function three() {
    console.log("Three");
}

one();
```

Output:

```text
Three
Two
One
```

### Why?

The innermost function completes first.

The Call Stack controls the execution order of nested function calls.

---

# 🧮 4. Understanding the Heap

The Heap is a memory region used by the JavaScript engine for dynamically allocated objects and other data.

Consider:

```javascript
const student = {
    name: "Aman",
    branch: "CSE",
    semester: 3
};
```

The student object is allocated in memory managed by the JavaScript engine.

The variable `student` holds a reference to that object.

### Simplified Representation

```text
             MEMORY
                |
       ┌────────┴────────┐
       |                 |
       v                 v
    STACK              HEAP
       |                 |
       |                 |
  student reference ────> Object
                          |
                   ┌──────┴──────┐
                   |             |
                   v             v
                 name          branch
                 Aman           CSE
```

This is an educational simplification. JavaScript implementations have more complex memory-management strategies.

### Call Stack vs Heap

| Call Stack | Heap |
|---|---|
| Tracks function execution | Stores dynamically allocated data |
| LIFO structure | Not a LIFO execution stack |
| Manages execution contexts | Manages objects and related memory |
| Supports function calls | Supports dynamic memory allocation |

---

# ⚙️ 5. Understanding Execution Context

An Execution Context is the environment in which JavaScript code executes.

Whenever JavaScript runs a function, a function execution context is created.

### Types of Execution Context

1. Global Execution Context.
2. Function Execution Context.
3. Eval Execution Context.

### Global Execution Context

Created when a JavaScript program starts executing.

Example:

```javascript
const name = "Aman";

console.log(name);
```

The global code executes inside the Global Execution Context.

### Function Execution Context

Created when a function is invoked.

```javascript
function greet() {

    const message = "Hello";

    console.log(message);

}

greet();
```

When `greet()` executes, a function execution context is created.

### Execution Context Lifecycle

A simplified explanation:

1. Creation phase.
2. Execution phase.

During execution-context creation, the engine establishes the relevant environment, bindings, and scope information.

During execution, statements are evaluated.

### Important Distinction

| Execution Context | Call Stack |
|---|---|
| Environment in which code executes | Structure that tracks active execution contexts |
| Contains execution-related state | Controls function execution order |
| Created for program/function execution | Contexts are pushed and popped |

---

# 🌐 6. Understanding Host APIs

JavaScript engines rely on the host environment for capabilities outside the core language.

In browsers, examples include:

- `setTimeout()`
- `setInterval()`
- `fetch()`
- DOM event handling.
- Browser storage APIs.

Consider:

```javascript
console.log("Start");

setTimeout(() => {
    console.log("Timer completed");
}, 2000);

console.log("End");
```

### What Happens?

1. JavaScript executes `console.log("Start")`.
2. JavaScript registers the timer using the browser's timer API.
3. The current JavaScript execution continues.
4. JavaScript executes `console.log("End")`.
5. When the timer becomes eligible, its callback is scheduled.
6. The callback executes when the runtime allows it to run.

### Important

The browser manages timer scheduling.

The JavaScript engine executes the callback when it is scheduled for execution and the execution environment is ready.

The timer itself does not occupy the Call Stack while waiting.

---

# 🔁 7. What Is the Event Loop?

The Event Loop is a mechanism that coordinates the execution of JavaScript tasks and queued work.

It helps determine when scheduled callbacks can execute.

### Basic Responsibilities

- Coordinate execution with the Call Stack.
- Process queued tasks.
- Process microtasks at appropriate checkpoints.
- Allow asynchronous operations to integrate with JavaScript execution.

### Simplified Event Loop Diagram

```text
             ┌──────────────────┐
             │    Call Stack    │
             └────────┬─────────┘
                      |
                      v
              Is Stack Empty?
                      |
              ┌───────┴───────┐
              |               |
             No              Yes
              |               |
              v               v
          Continue       Check Microtasks
                              |
                              v
                     Execute Microtasks
                              |
                              v
                       Select Next Task
                              |
                              v
                         Call Stack
                              |
                              └───────>
```

This diagram simplifies the browser event-loop model. Actual event-loop processing includes rendering opportunities, multiple task sources, and other scheduling rules.

### Core Principle

JavaScript cannot execute another callback on the same thread while the current JavaScript task is still occupying that thread.

---

# 📦 8. Understanding the Task Queue

The Task Queue is a conceptual queue containing tasks scheduled for future execution.

Tasks may originate from different host-environment activities.

Examples include:

- Timer callbacks.
- User interaction events.
- Certain network-related callbacks.
- Message events.

A timer callback becomes eligible after the timer delay and scheduling rules allow it.

### Example

```javascript
console.log("A");

setTimeout(() => {
    console.log("B");
}, 0);

console.log("C");
```

Output:

```text
A
C
B
```

### Why?

The synchronous code runs first.

The timer callback is scheduled for later execution.

It cannot interrupt the currently executing JavaScript task.

### Important Terminology

You may see the term **Macrotask Queue** used in educational material.

It is commonly used to describe the task queue in contrast to the microtask queue.

However, the browser specification uses the concept of tasks and multiple task sources rather than defining one universal queue called the macrotask queue.

---

# ⚡ 9. Understanding the Microtask Queue

The Microtask Queue contains microtasks that are processed at microtask checkpoints.

Important sources include:

- Promise reaction handlers.
- `queueMicrotask()` callbacks.
- Mutation Observer callbacks.

### Example

```javascript
console.log("Start");

Promise.resolve().then(() => {
    console.log("Promise callback");
});

console.log("End");
```

Output:

```text
Start
End
Promise callback
```

Why?

The Promise handler is scheduled as a microtask.

The synchronous JavaScript execution finishes first.

Then the microtask runs.

### Creating a Microtask Directly

JavaScript provides `queueMicrotask()`.

```javascript
console.log("Start");

queueMicrotask(() => {
    console.log("Microtask");
});

console.log("End");
```

Output:

```text
Start
End
Microtask
```

### Microtask Characteristics

- Microtasks execute at microtask checkpoints.
- Promise handlers are microtasks.
- Microtasks are processed before the next task is selected in the standard browser event-loop model.
- Newly queued microtasks are generally processed in the same checkpoint before the browser proceeds to the next task.

### Important Warning

Continuously scheduling microtasks can delay other tasks and rendering opportunities.

This can make an application unresponsive.

---

# ⚖️ 10. Task Queue vs Microtask Queue

This is one of the most important comparisons in JavaScript.

| Feature | Task Queue | Microtask Queue |
|---|---|---|
| Common examples | Timer callbacks, event callbacks | Promise handlers, `queueMicrotask()` |
| Scheduling | Host task scheduling | Microtask scheduling |
| Execution | When selected by the event loop | At microtask checkpoints |
| Priority relationship | Runs after the current microtask checkpoint | Processed before the next task selection |
| Common use | Timers and events | Promise reactions |

### Simplified Priority Model

```text
Synchronous JavaScript
         |
         v
   Call Stack Empty
         |
         v
  Process Microtasks
         |
         v
   Select Next Task
         |
         v
  Process Microtasks
         |
         v
   Select Next Task
```

### Important

Do not imagine that JavaScript has exactly one universal FIFO queue for every asynchronous operation.

Browsers have multiple task sources and scheduling rules.

For learning ordinary Promise-versus-timer examples, the simplified model is sufficient.

---

# 🔬 11. Execution Order — The Most Important Dry Run

Consider:

```javascript
console.log("One");

setTimeout(() => {
    console.log("Two");
}, 0);

Promise.resolve().then(() => {
    console.log("Three");
});

console.log("Four");
```

### Step 1

```javascript
console.log("One");
```

Output:

```text
One
```

### Step 2

```javascript
setTimeout(() => {
    console.log("Two");
}, 0);
```

The timer callback is scheduled as a task.

### Step 3

```javascript
Promise.resolve().then(() => {
    console.log("Three");
});
```

The Promise reaction is scheduled as a microtask.

### Step 4

```javascript
console.log("Four");
```

Output:

```text
Four
```

### Step 5

Synchronous execution completes.

The microtask checkpoint runs.

```text
Three
```

### Step 6

The timer task becomes eligible and is selected.

```text
Two
```

### Final Output

```text
One
Four
Three
Two
```

### Execution Table

| Order | Operation | Category |
|---|---|---|
| 1 | `console.log("One")` | Synchronous |
| 2 | Register timer | Scheduling |
| 3 | Register Promise handler | Microtask scheduling |
| 4 | `console.log("Four")` | Synchronous |
| 5 | Promise callback | Microtask |
| 6 | Timer callback | Task |

---

# 🧪 12. Understanding Nested Microtasks

Consider:

```javascript
console.log("Start");

Promise.resolve().then(() => {

    console.log("Promise 1");

    Promise.resolve().then(() => {

        console.log("Promise 2");

    });

});

Promise.resolve().then(() => {

    console.log("Promise 3");

});

console.log("End");
```

Output:

```text
Start
End
Promise 1
Promise 3
Promise 2
```

### Why?

Initially, the microtask queue contains:

```text
Promise 1
Promise 3
```

The first microtask executes.

It schedules another microtask:

```text
Promise 3
Promise 2
```

The second previously queued microtask executes.

Then the newly scheduled microtask executes.

### Important Lesson

New microtasks are added to the microtask queue.

They do not jump ahead of microtasks that are already waiting.

---

# 🧪 13. Async/Await and the Microtask Queue

Remember:

Async/Await is built on Promises.

Therefore, execution after an `await` follows Promise scheduling rules.

### Example

```javascript
console.log("Start");

async function test() {

    console.log("Inside");

    await Promise.resolve();

    console.log("After Await");

}

test();

console.log("End");
```

Output:

```text
Start
Inside
End
After Await
```

### Explanation

1. `"Start"` executes.
2. `test()` starts.
3. `"Inside"` executes synchronously.
4. The function reaches `await`.
5. The remaining function execution is suspended.
6. `"End"` executes.
7. The async function resumes through Promise scheduling.
8. `"After Await"` executes.

### Important

Even if the awaited Promise is already fulfilled, execution after `await` resumes asynchronously.

---

# 🧪 14. Multiple Await Operations

Consider:

```javascript
async function test() {

    console.log("A");

    await Promise.resolve();

    console.log("B");

    await Promise.resolve();

    console.log("C");

}

console.log("Start");

test();

console.log("End");
```

Output:

```text
Start
A
End
B
C
```

### Explanation

- `"Start"` executes.
- `test()` begins.
- `"A"` executes.
- First `await` suspends the function.
- `"End"` executes.
- The function resumes and prints `"B"`.
- Second `await` suspends the function again.
- The function resumes and prints `"C"`.

Each `await` creates an asynchronous continuation.

---

# 🔄 15. Understanding queueMicrotask()

`queueMicrotask()` schedules a callback to run during a microtask checkpoint.

### Syntax

```javascript
queueMicrotask(callback);
```

### Example

```javascript
console.log("Start");

queueMicrotask(() => {
    console.log("Microtask 1");
});

queueMicrotask(() => {
    console.log("Microtask 2");
});

console.log("End");
```

Output:

```text
Start
End
Microtask 1
Microtask 2
```

### Promise vs queueMicrotask

Both can schedule microtasks.

Example:

```javascript
console.log("Start");

Promise.resolve().then(() => {
    console.log("Promise");
});

queueMicrotask(() => {
    console.log("Queued Microtask");
});

console.log("End");
```

Output:

```text
Start
End
Promise
Queued Microtask
```

The order follows the order in which these microtasks were scheduled.

### When Is queueMicrotask Useful?

- Scheduling small follow-up tasks.
- Deferring work until the current synchronous execution finishes.
- Coordinating internal library operations.

Do not use microtasks for long-running computations.

---

# 🖥️ 16. Browser Rendering and the Event Loop

The browser does more than execute JavaScript.

It also needs to:

- Calculate styles.
- Perform layout.
- Paint content.
- Composite visual layers.
- Respond to user interactions.

### Simplified Rendering Process

```text
HTML
 |
 v
DOM
 |
 v
CSS
 |
 v
CSSOM
 |
 v
Render Tree
 |
 v
Layout
 |
 v
Paint
 |
 v
Compositing
 |
 v
Display
```

### How Does JavaScript Affect Rendering?

Consider:

```javascript
document.querySelector("h1").textContent = "Updated";

while (performance.now() < 5000) {
    // Long-running synchronous task
}
```

The JavaScript updates the DOM.

However, the long-running synchronous loop prevents the main thread from progressing to other work.

The browser may not display the update until the JavaScript task finishes.

### Important Concept

Changing the DOM does not guarantee immediate visual rendering.

The browser needs an opportunity to perform the relevant rendering work.

### Engineering Lesson

Long-running JavaScript can delay:

- Rendering.
- User input processing.
- Event handling.
- Visual updates.

---

# 🚧 17. Long Tasks and Microtask Starvation

A long-running task can make a browser unresponsive.

Microtask starvation is another possible problem.

### Example

```javascript
function repeatMicrotask() {

    queueMicrotask(() => {

        console.log("Microtask");

        repeatMicrotask();

    });

}

repeatMicrotask();
```

This continually schedules more microtasks.

Because the microtask checkpoint keeps receiving new work, the browser may be unable to proceed to other tasks and rendering opportunities.

### Why Is This Dangerous?

- User interactions may be delayed.
- Rendering may be delayed.
- Other queued tasks may not execute.
- The page may become unresponsive.

### Engineering Principle

Microtasks should generally be short.

For work that should be divided across multiple browser tasks, use an appropriate scheduling technique rather than continuously scheduling microtasks.

---

# 🧵 18. Event Loop in Browser vs Node.js

JavaScript runs in different runtime environments.

Two important environments are:

1. Browser.
2. Node.js.

They share JavaScript language semantics, but their host environments and scheduling details differ.

### Browser Event Loop

The browser event loop coordinates:

- JavaScript execution.
- Task scheduling.
- Microtask checkpoints.
- Rendering opportunities.
- User interaction.

### Node.js Event Loop

Node.js uses an event loop implemented around the libuv library.

It includes phases such as:

- Timers.
- Pending callbacks.
- Idle/prepare.
- Poll.
- Check.
- Close callbacks.

Node.js also has special scheduling behaviour for mechanisms such as `process.nextTick()`.

### Node.js Example

```javascript
console.log("Start");

setTimeout(() => {
    console.log("Timer");
}, 0);

Promise.resolve().then(() => {
    console.log("Promise");
});

console.log("End");
```

A common output in Node.js is:

```text
Start
End
Promise
Timer
```

### Important Difference

Do not assume every browser scheduling rule maps directly to Node.js.

Node.js has additional event-loop phases and scheduling mechanisms.

We will explore Node.js runtime concepts further in Chapter 29.

---

# ⚠️ 19. Common Event Loop Mistakes

## Mistake 1 — Assuming setTimeout Executes Immediately

```javascript
setTimeout(() => {
    console.log("Timer");
}, 0);

console.log("Normal");
```

Output:

```text
Normal
Timer
```

Zero delay does not mean immediate execution.

## Mistake 2 — Assuming Promises Execute Synchronously

```javascript
console.log("A");

Promise.resolve().then(() => {
    console.log("B");
});

console.log("C");
```

Output:

```text
A
C
B
```

Promise reaction handlers execute asynchronously.

## Mistake 3 — Assuming Await Blocks the Entire Thread

```javascript
async function test() {

    await new Promise((resolve) => {

        setTimeout(resolve, 2000);

    });

    console.log("Finished");

}

test();

console.log("Other work");
```

Output:

```text
Other work
Finished
```

The surrounding JavaScript can continue while the async function is suspended.

## Mistake 4 — Confusing Call Stack and Queue

The Call Stack manages active function execution.

Queues store scheduled work that has not yet executed.

They serve different purposes.

## Mistake 5 — Assuming Every Asynchronous API Uses the Same Queue

Different APIs and runtime environments have different scheduling rules.

Use the correct model for the environment being studied.

## Mistake 6 — Ignoring Microtask Starvation

Scheduling too many microtasks can delay other tasks and rendering.

---

# 🏢 20. Hypothetical Industry Reality Check

## Scenario: A Web Application Stops Responding After a Data Update

**Context:** Imagine a student dashboard that receives updated attendance information from a server.

After the update, the application performs several expensive calculations and DOM operations.

### 🔴 Production Problem

Users report:

- The dashboard freezes.
- Attendance information takes time to appear.
- Buttons stop responding temporarily.
- Scrolling becomes difficult.

### 🔍 Root Cause

The application performs a long synchronous operation on the browser's main thread.

Example:

```javascript
function updateDashboard(records) {

    for (const record of records) {

        calculateAttendance(record);

        updateStudentElement(record);

    }

}
```

If the dataset is large and each update performs expensive work, the main thread can become blocked.

### 🟢 Engineering Solution

Possible approaches:

**1. Optimize the calculation**

Avoid repeating unnecessary work.

**2. Reduce DOM operations**

Batch appropriate updates rather than repeatedly changing the interface.

**3. Divide processing into chunks**

Allow the browser to process other tasks between chunks.

**4. Use Web Workers**

Move suitable CPU-intensive calculations away from the main thread.

### Example — Chunked Processing

```javascript
function processRecords(records, callback) {

    let index = 0;

    function processChunk() {

        const chunkSize = 100;

        const end = Math.min(
            index + chunkSize,
            records.length
        );

        while (index < end) {

            callback(records[index]);

            index++;

        }

        if (index < records.length) {

            setTimeout(processChunk, 0);

        }

    }

    processChunk();

}
```

This divides the work into smaller tasks.

It allows the browser to schedule other work between chunks.

### 🧪 Testing Strategy

1. Test with 100 records.
2. Test with 1,000 records.
3. Test with 10,000 records.
4. Observe interface responsiveness.
5. Inspect browser performance traces.
6. Measure long tasks.
7. Compare synchronous and chunked processing.
8. Verify that all records are processed correctly.

### ⚖️ Engineering Trade-Offs

| Technique | Advantage | Limitation |
|---|---|---|
| Synchronous processing | Simple code | May block the main thread |
| Microtasks | Useful for small deferred operations | Can starve other work |
| Chunked processing | Improves responsiveness | Adds scheduling complexity |
| Web Workers | Separate JavaScript execution thread | Requires communication and data transfer |

### 💼 Career Connection

Understanding the Event Loop is useful in:

- Frontend performance engineering.
- Browser internals.
- Node.js development.
- Runtime debugging.
- Mobile JavaScript applications.
- Systems engineering.

**Engineering lesson:** A responsive application must coordinate computation, asynchronous operations, and rendering—not merely produce the correct output.

---

# 🎓 21. AKTU Examination Preparation

## Important Definitions

### Q1. What is the Call Stack?

The Call Stack is a LIFO data structure used by the JavaScript engine to manage function execution contexts.

### Q2. What is the Heap?

The Heap is a memory area used for dynamically allocated objects and other data.

### Q3. What is the Event Loop?

The Event Loop is a runtime mechanism that coordinates queued tasks and microtasks with JavaScript execution.

### Q4. What is the Task Queue?

The Task Queue holds tasks scheduled by the host environment for future execution.

### Q5. What is the Microtask Queue?

The Microtask Queue holds microtasks such as Promise reaction handlers and `queueMicrotask()` callbacks.

### Q6. What is a Microtask?

A microtask is a scheduled unit of work executed at a microtask checkpoint.

### Q7. What is Execution Context?

An Execution Context is the environment in which JavaScript code executes.

### Q8. What is the difference between Call Stack and Task Queue?

The Call Stack tracks currently executing functions, whereas the Task Queue stores scheduled tasks waiting for execution.

## Important Long-Answer Questions

1. Explain the JavaScript Event Loop with a suitable diagram.
2. Explain the Call Stack and Heap.
3. Explain the JavaScript execution model.
4. Differentiate between Task Queue and Microtask Queue.
5. Explain the working of asynchronous JavaScript.
6. Explain Promise scheduling in JavaScript.
7. Explain how Async/Await works internally at a conceptual level.
8. Explain how `setTimeout()` is handled by the JavaScript runtime.
9. Explain the relationship between Event Loop and browser rendering.
10. Explain the difference between browser and Node.js event-loop environments.

---

# 💼 22. Technical Interview Questions

### Q1. Is JavaScript single-threaded?

JavaScript execution on a typical browser main thread is single-threaded, but the host environment can perform work using other threads and processes.

### Q2. What is the Event Loop?

It coordinates queued work with the JavaScript execution stack.

### Q3. What is the difference between Call Stack and Heap?

The Call Stack tracks function execution. The Heap stores dynamically allocated objects and related data.

### Q4. Which executes first: a Promise callback or a setTimeout callback?

In ordinary browser examples where both are scheduled during the same task, Promise reaction microtasks execute before the next timer task.

### Q5. Does setTimeout(..., 0) execute immediately?

No. It schedules a callback that becomes eligible later, subject to scheduling rules.

### Q6. What is the Microtask Queue?

It contains microtasks such as Promise reaction handlers.

### Q7. What is microtask starvation?

It occurs when continuous microtask scheduling prevents the runtime from progressing to other tasks and rendering opportunities.

### Q8. Does await block the Call Stack?

No. It suspends the surrounding async function, allowing the current execution stack to unwind and other work to proceed.

### Q9. What is the difference between a task and a microtask?

They are different categories of scheduled work processed according to different event-loop rules.

### Q10. Why can a browser freeze even when asynchronous APIs are used?

Because long synchronous tasks or continuously scheduled microtasks can still prevent the main thread from processing other work.

---

# 🧪 23. Knowledge Check — Predict Before Executing

These exercises are important.

Try to predict every output in exact order.

## Challenge 1 — Basic Event Loop

```javascript
console.log("A");

setTimeout(() => {
    console.log("B");
}, 0);

console.log("C");
```

❓ Predict the output.

## Challenge 2 — Promise vs Timer

```javascript
console.log("Start");

setTimeout(() => {
    console.log("Timer");
}, 0);

Promise.resolve().then(() => {
    console.log("Promise");
});

console.log("End");
```

❓ Why does the Promise callback execute before the timer callback?

## Challenge 3 — Multiple Microtasks

```javascript
Promise.resolve().then(() => {
    console.log("One");
});

Promise.resolve().then(() => {
    console.log("Two");
});

queueMicrotask(() => {
    console.log("Three");
});

console.log("Four");
```

❓ Predict the output order.

## Challenge 4 — Nested Promise

```javascript
console.log("Start");

Promise.resolve().then(() => {

    console.log("A");

    Promise.resolve().then(() => {

        console.log("B");

    });

});

Promise.resolve().then(() => {

    console.log("C");

});

console.log("End");
```

❓ Predict the output and explain the microtask queue.

## Challenge 5 — Async/Await

```javascript
async function test() {

    console.log("A");

    await Promise.resolve();

    console.log("B");

}

console.log("Start");

test();

console.log("End");
```

❓ Predict the exact output.

## Challenge 6 — Timer Inside Promise

```javascript
console.log("Start");

Promise.resolve().then(() => {

    console.log("Promise");

    setTimeout(() => {

        console.log("Timer");

    }, 0);

});

setTimeout(() => {

    console.log("Second Timer");

}, 0);

console.log("End");
```

❓ Which timer callback executes first?

## Challenge 7 — Multiple Await Operations

```javascript
async function run() {

    console.log("One");

    await Promise.resolve();

    console.log("Two");

    await Promise.resolve();

    console.log("Three");

}

run();

console.log("Four");
```

❓ Predict the output.

## Challenge 8 — Conceptual Questions

Explain in your own words:

1. Why does JavaScript need an Event Loop?
2. What is the difference between Call Stack and Task Queue?
3. Why do Promise callbacks normally execute before timer callbacks in common browser examples?
4. Can microtasks delay browser rendering?
5. Does asynchronous programming automatically mean parallel execution?

---

# 🏗️ 24. Internship Engineering Assignment

## Project: JavaScript Event Loop Visualizer

Build a small web application that demonstrates JavaScript execution order.

### Required Features

1. Display synchronous execution.
2. Demonstrate `setTimeout()`.
3. Demonstrate Promise microtasks.
4. Demonstrate `queueMicrotask()`.
5. Demonstrate Async/Await.
6. Show output in an ordered log.
7. Provide a clear button.
8. Allow users to execute different scheduling examples.

### Suggested Folder Structure

```text
event-loop-visualizer/
│
├── index.html
├── style.css
│
└── js/
    ├── main.js
    ├── examples.js
    └── logger.js
```

### Example Demonstration

```javascript
function runExample(log) {

    log("Start");

    setTimeout(() => {

        log("Timer");

    }, 0);

    Promise.resolve().then(() => {

        log("Promise");

    });

    log("End");

}
```

Expected output:

```text
Start
End
Promise
Timer
```

### Engineering Requirements

- Keep the interface simple.
- Display outputs in exact execution order.
- Include a short explanation for each example.
- Allow repeated execution.
- Clear previous results before starting another run.
- Avoid blocking the browser main thread.
- Test all examples in a modern browser.

### Testing Checklist

- [ ] Synchronous output appears first.
- [ ] Promise callbacks execute at microtask checkpoints.
- [ ] Timer callbacks execute as tasks.
- [ ] Nested microtasks behave correctly.
- [ ] Async/Await output is correct.
- [ ] Output order is repeatable for the tested scenarios.

---

# 📋 25. Chapter 27 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Explain the JavaScript runtime.
- [ ] Explain the Call Stack.
- [ ] Explain the Heap.
- [ ] Explain Execution Context.
- [ ] Explain browser host APIs.
- [ ] Define the Event Loop.
- [ ] Explain the Task Queue.
- [ ] Explain the Microtask Queue.
- [ ] Differentiate tasks and microtasks.
- [ ] Explain Promise scheduling.
- [ ] Explain Async/Await scheduling.
- [ ] Use `queueMicrotask()`.
- [ ] Predict nested Promise execution.
- [ ] Explain why zero-delay timers do not execute immediately.
- [ ] Understand how JavaScript affects browser rendering.
- [ ] Explain microtask starvation.
- [ ] Understand browser vs Node.js scheduling differences.

---

# 🎯 26. Final Learning Outcome

After completing Chapter 27, you should have a conceptual understanding of how JavaScript executes synchronous and asynchronous work.

You should be able to:

- Trace function execution through the Call Stack.
- Understand the role of the Heap.
- Explain the Event Loop.
- Differentiate tasks and microtasks.
- Predict execution order.
- Understand Promise scheduling.
- Understand Async/Await scheduling.
- Identify event-loop-related performance problems.

### Connection to the Next Chapter

# 📘 Chapter 28 — Fetch API, HTTP & REST API Integration

Now we move from simulated asynchronous operations to real network communication.

Topics:

- What is an API?
- What is HTTP?
- What is REST?
- Understanding HTTP methods.
- Fetch API.
- Request and Response objects.
- JSON communication.
- HTTP status codes.
- Request headers.
- POST, PUT, PATCH, DELETE.
- API error handling.
- Integrating a real backend.

🚀 **Today's engineering lesson:**

> The Event Loop is not simply a mechanism for running callbacks. It is a fundamental part of how JavaScript coordinates execution, asynchronous operations, and application responsiveness.
