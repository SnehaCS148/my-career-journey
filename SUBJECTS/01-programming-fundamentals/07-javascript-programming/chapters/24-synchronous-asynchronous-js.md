# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 24 — Synchronous vs Asynchronous JavaScript

> 🎯 **Internship Day 24:** Understanding How JavaScript Handles Time and Tasks  
> 🧑‍💻 **Focus:** Synchronous Execution, Asynchronous Execution, Blocking, Non-Blocking Operations, Callbacks, Browser APIs, Timers  
> 🏢 **Engineering Goal:** Understand how JavaScript manages operations that take time without freezing the entire application.

---

# 🗺️ 1. Why Do We Need Asynchronous JavaScript?

Imagine developing a student management dashboard.

When a student opens the application, the browser needs to:

- 📄 Load student information.
- 🌐 Fetch data from a backend server.
- 🖼️ Load images.
- 🔐 Verify authentication.
- 📊 Generate attendance reports.
- 🔎 Search student records.

Some operations complete almost immediately.

Others may take milliseconds, seconds, or even longer.

Consider this example:

```javascript
console.log("Loading student data...");

// Imagine this operation takes 5 seconds.

console.log("Student data loaded");

console.log("Dashboard ready");
```

JavaScript executes these statements sequentially.

But what if retrieving student data takes five seconds?

Should the entire application stop responding during that time?

Obviously not.

Users should still be able to interact with the interface while data is loading.

This is where asynchronous programming becomes important.

### Two Execution Models

**Synchronous programming:**

Operations execute sequentially. A later operation waits for the current operation to finish.

**Asynchronous programming:**

Certain operations can be initiated without requiring the current execution flow to wait for their eventual completion.

### Real-Life Analogy

Imagine ordering food at a restaurant.

🍽️ **Synchronous approach:**

1. Place an order.
2. Stand at the counter.
3. Wait until the food is prepared.
4. Only then allow the next customer to order.

⏳ **Asynchronous approach:**

1. Place an order.
2. Receive an order number.
3. Sit down.
4. The restaurant prepares the food.
5. You are notified when it is ready.

The second approach allows other work to continue while the food is being prepared.

This is a useful mental model for asynchronous programming.

---

# 🧩 2. Understanding Synchronous JavaScript

Synchronous JavaScript executes statements in a sequential order.

Each statement generally completes before the next statement begins.

### Example 1 — Basic Execution

```javascript
console.log("First");

console.log("Second");

console.log("Third");
```

Output:

```text
First
Second
Third
```

### Execution Flow

```text
Start
  |
  v
Execute First
  |
  v
Execute Second
  |
  v
Execute Third
  |
  v
End
```

### Example 2 — Function Execution

```javascript
function greet() {
    console.log("Hello");
}

function welcome() {
    console.log("Welcome");
}

greet();

welcome();

console.log("Program Finished");
```

Output:

```text
Hello
Welcome
Program Finished
```

The function calls execute in sequence.

### Example 3 — Sequential Calculations

```javascript
let a = 10;

let b = 20;

let sum = a + b;

let result = sum * 2;

console.log(result);
```

Output:

```text
60
```

Each operation uses the result of the previous operation.

### Key Characteristics

- Sequential execution.
- Predictable statement order.
- A function call normally completes before its caller continues.
- A long-running synchronous operation blocks the current JavaScript execution thread.

💡 Synchronous execution is not inherently bad. Most ordinary calculations, assignments, and function calls are synchronous.

---

# 🚧 3. What Is Blocking Code?

Blocking code prevents the current execution thread from progressing until an operation finishes.

In a browser, long-running JavaScript on the main thread can make the interface unresponsive.

Consider:

```javascript
console.log("Application started");

let total = 0;

for (let i = 0; i < 10000000000; i++) {
    total += i;
}

console.log("Calculation completed");

console.log("Application ready");
```

The loop performs a large number of calculations.

While it runs, the main JavaScript thread cannot process other JavaScript tasks.

The browser may become unresponsive.

### What Can Be Affected?

- 🖱️ Button interactions.
- ⌨️ Keyboard input.
- 🎨 Rendering updates.
- 📜 Scrolling.
- 🔄 Other JavaScript callbacks.

### Important Concept

JavaScript in a browser normally executes application code on the main thread.

A long-running synchronous task can prevent that thread from processing other work.

However, JavaScript also supports Web Workers, which allow certain computations to run on separate threads.

We will connect this concept to the JavaScript runtime and concurrency model later.

---

# ⚡ 4. What Is Asynchronous JavaScript?

Asynchronous programming allows operations that take time to complete without requiring the current JavaScript execution flow to wait for their result.

Examples include:

- ⏱️ Timers.
- 🌐 Network requests.
- 📁 Certain file operations in server environments.
- 🖱️ User interaction events.
- 🔄 Background operations handled by runtime APIs.

### Example

```javascript
console.log("Start");

setTimeout(() => {
    console.log("Timer completed");
}, 2000);

console.log("End");
```

Output:

```text
Start
End
Timer completed
```

Notice something important.

Although the timer is registered between the two `console.log()` statements, its callback executes later.

JavaScript does not wait synchronously for two seconds.

### Execution Flow

```text
JavaScript Execution
        |
        v
console.log("Start")
        |
        v
Register setTimeout()
        |
        v
console.log("End")
        |
        v
Current stack becomes empty
        |
        v
Timer callback becomes eligible
        |
        v
Callback executes
```

📌 The exact scheduling behaviour is determined by the JavaScript runtime and event loop.

---

# 🧠 5. Understanding the JavaScript Runtime

To understand asynchronous JavaScript, we need to understand the environment in which JavaScript executes.

A browser-based JavaScript environment includes several important components.

### Main Components

1. JavaScript Engine.
2. Call Stack.
3. Web APIs.
4. Task Queues.
5. Event Loop.

### Simplified Architecture

```text
          JavaScript Runtime
                  |
       ┌──────────┴──────────┐
       |                     |
       v                     v
 JavaScript Engine        Browser APIs
       |                     |
  ┌────┴─────┐          ┌────┴─────┐
  |          |          |          |
  v          v          v          v
Call       Heap       Timers     Network
Stack                 Events     Requests
  |                     |
  |                     v
  |                Task Queues
  |                     |
  └──────────┬──────────┘
             |
             v
          Event Loop
             |
             v
      Callback Execution
```

This is a simplified conceptual diagram, not a complete browser architecture.

Let's understand each component.

---

# 📚 6. Call Stack

The Call Stack is a data structure used by the JavaScript engine to track function execution.

It follows the **LIFO** principle.

LIFO means:

**Last In, First Out.**

The most recently added function is the first one to finish.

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

### Step-by-Step Call Stack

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

When `first()` finishes:

```text
Call Stack
-----------
second()
```

When `second()` finishes:

```text
Call Stack
-----------
Empty
```

### Stack Operations

| Operation | Meaning |
|---|---|
| Push | Add a function execution context |
| Pop | Remove a completed function execution context |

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

Why?

Because the innermost function finishes first.

💡 Understanding the Call Stack is essential for understanding asynchronous JavaScript and debugging stack traces.

---

# 🌐 7. Browser APIs and JavaScript

JavaScript itself does not directly provide every browser capability.

The browser exposes APIs that JavaScript can use.

Examples:

| Browser API | Purpose |
|---|---|
| Timer APIs | Schedule callbacks |
| Fetch API | Perform network requests |
| DOM API | Access and modify HTML |
| Event APIs | Handle user interactions |
| Storage APIs | Store browser-side data |
| Geolocation API | Access supported location functionality |

Consider:

```javascript
setTimeout(() => {
    console.log("Hello");
}, 2000);
```

`setTimeout()` is provided by the host environment, such as a browser.

It is not a JavaScript language keyword.

The JavaScript engine executes the callback when the runtime schedules it for execution.

### Browser vs Node.js

The available APIs differ depending on the environment.

| Feature | Browser | Node.js |
|---|---|---|
| DOM API | Yes | Not built in by default |
| `window` | Yes | No |
| `document` | Yes | No |
| Timers | Yes | Yes |
| Fetch | Modern browsers | Supported in modern Node.js |
| File system API | Restricted browser capabilities | Node.js filesystem APIs |

💡 The JavaScript language is shared, but the host environment provides additional functionality.

---

# ⏱️ 8. Understanding setTimeout()

`setTimeout()` schedules a callback to run after a specified minimum delay.

### Syntax

```javascript
setTimeout(callback, delay);
```

Parameters:

| Parameter | Meaning |
|---|---|
| `callback` | Function to execute later |
| `delay` | Delay in milliseconds |

### Example

```javascript
setTimeout(() => {
    console.log("Hello after 2 seconds");
}, 2000);
```

### Important: Milliseconds

| Delay | Time |
|---|---|
| 1000 ms | 1 second |
| 2000 ms | 2 seconds |
| 5000 ms | 5 seconds |
| 10000 ms | 10 seconds |

### Example with Function Reference

```javascript
function greet() {
    console.log("Hello");
}

setTimeout(greet, 2000);
```

Notice:

```javascript
setTimeout(greet, 2000);
```

We pass the function reference.

We do not call it immediately.

### Incorrect Usage

```javascript
setTimeout(greet(), 2000);
```

This executes `greet()` immediately and passes its return value to `setTimeout()`.

---

# 🔄 9. Understanding setInterval()

`setInterval()` schedules a callback to execute repeatedly at approximately the specified interval.

### Syntax

```javascript
setInterval(callback, delay);
```

Example:

```javascript
setInterval(() => {
    console.log("Hello");
}, 1000);
```

The callback is repeatedly scheduled with an approximately one-second interval.

### Practical Example — Digital Counter

```javascript
let count = 0;

const timer = setInterval(() => {

    count++;

    console.log(count);

}, 1000);
```

Possible output:

```text
1
2
3
4
5
...
```

### Stopping an Interval

Use `clearInterval()`.

```javascript
let count = 0;

const timer = setInterval(() => {

    count++;

    console.log(count);

    if (count === 5) {

        clearInterval(timer);

        console.log("Timer stopped");

    }

}, 1000);
```

Output:

```text
1
2
3
4
5
Timer stopped
```

### Clearing a Timeout

Use `clearTimeout()`.

```javascript
const timer = setTimeout(() => {

    console.log("This will not execute");

}, 3000);

clearTimeout(timer);
```

The scheduled timeout is canceled before its callback executes.

### Comparison

| `setTimeout()` | `setInterval()` |
|---|---|
| Schedules one callback | Repeatedly schedules callbacks |
| Runs once unless scheduled again | Continues until canceled |
| Cancelled using `clearTimeout()` | Cancelled using `clearInterval()` |

⚠️ Neither API guarantees exact execution timing. A callback may execute later than the requested delay if the runtime is busy or scheduling rules impose additional delays.

---

# 🧪 10. Practical Lab — Timer-Based Digital Clock

### Objective

Build a simple digital clock.

HTML:

```html
<h1 id="clock">00:00:00</h1>
```

JavaScript:

```javascript
const clock = document.querySelector("#clock");

function updateClock() {

    const now = new Date();

    const hours = String(now.getHours()).padStart(2, "0");

    const minutes = String(now.getMinutes()).padStart(2, "0");

    const seconds = String(now.getSeconds()).padStart(2, "0");

    clock.textContent = `${hours}:${minutes}:${seconds}`;

}

updateClock();

setInterval(updateClock, 1000);
```

### How Does It Work?

1. `Date()` retrieves the current date and time.
2. `getHours()` retrieves the hour.
3. `getMinutes()` retrieves the minute.
4. `getSeconds()` retrieves the second.
5. `padStart()` ensures two-digit formatting.
6. `setInterval()` repeatedly updates the display.

### Engineering Observation

We call `updateClock()` once immediately.

Otherwise, the clock would initially display the placeholder until the first interval callback executes.

---

# 🚦 11. Blocking vs Non-Blocking Operations

These concepts are fundamental to JavaScript engineering.

## Blocking Operation

A blocking operation prevents the current thread from continuing until it completes.

Example:

```javascript
console.log("Start");

for (let i = 0; i < 1000000000; i++) {
    // Expensive synchronous calculation
}

console.log("End");
```

The second log waits for the loop to finish.

## Non-Blocking Operation

A non-blocking operation allows the current execution flow to continue while the operation is being handled asynchronously.

Example:

```javascript
console.log("Start");

setTimeout(() => {
    console.log("Operation completed");
}, 2000);

console.log("End");
```

Output:

```text
Start
End
Operation completed
```

### Comparison

| Blocking | Non-Blocking |
|---|---|
| Holds up the current thread | Allows current execution to continue |
| Can make interfaces unresponsive | Helps maintain responsiveness |
| Common with long synchronous operations | Common with asynchronous APIs |
| Later tasks must wait | Other work can proceed |

### Important Clarification

Non-blocking does not mean the operation takes no time.

It means JavaScript does not need to wait synchronously for that operation to finish.

---

# 📞 12. Understanding Callbacks

A callback is a function passed to another function so that it can be invoked later or at a particular point in the operation.

Callbacks can be synchronous or asynchronous.

### Synchronous Callback Example

```javascript
function processUser(callback) {

    console.log("Processing user");

    callback();

}

function completed() {

    console.log("Processing completed");

}

processUser(completed);
```

Output:

```text
Processing user
Processing completed
```

The callback executes synchronously.

### Asynchronous Callback Example

```javascript
console.log("Start");

setTimeout(() => {

    console.log("Callback executed");

}, 2000);

console.log("End");
```

Output:

```text
Start
End
Callback executed
```

The callback executes later.

### Important Distinction

A callback is not automatically asynchronous.

Its execution timing depends on how and when the receiving function invokes it.

---

# 🔗 13. Callback-Based Asynchronous Programming

Before Promises and Async/Await, developers commonly used callbacks to manage asynchronous operations.

Consider a simulated student-data request.

```javascript
function getStudent(callback) {

    setTimeout(() => {

        const student = {
            name: "Aman",
            branch: "CSE"
        };

        callback(student);

    }, 2000);

}

getStudent((student) => {

    console.log(student);

});
```

### Execution Flow

1. `getStudent()` is called.
2. A timer is registered.
3. The function returns without waiting for the timer.
4. JavaScript continues executing other code.
5. The timer callback becomes eligible after the delay.
6. The student object is created.
7. The supplied callback receives the student object.

### Why Are Callbacks Useful?

They allow code to respond when an operation completes.

Examples:

- Timer completion.
- User interactions.
- Network operation completion in callback-based APIs.
- File operation completion in Node.js callback APIs.

---

# 🪜 14. Callback Hell

Callbacks become difficult to manage when asynchronous operations depend on one another.

Imagine an application that needs to:

1. Fetch a student.
2. Fetch that student's courses.
3. Fetch course attendance.
4. Generate a report.

A callback-based implementation might look like this:

```javascript
getStudent(1, (student) => {

    getCourses(student.id, (courses) => {

        getAttendance(courses[0].id, (attendance) => {

            generateReport(attendance, (report) => {

                console.log(report);

            });

        });

    });

});
```

This deeply nested structure is commonly called **Callback Hell**.

### Problems

- Difficult to read.
- Difficult to debug.
- Difficult to maintain.
- Error handling becomes complicated.
- Nested operations become harder to extend.

### Visual Representation

```text
getStudent()
    |
    └── getCourses()
            |
            └── getAttendance()
                    |
                    └── generateReport()
                            |
                            └── displayReport()
```

### Engineering Lesson

Callbacks are useful, but deeply nested callback structures can create maintenance problems.

JavaScript provides Promises and Async/Await to make asynchronous workflows easier to organize.

We will study these in detail in Chapters 25 and 26.

---

# 🔄 15. The Event Loop — Introduction

The Event Loop is a mechanism through which the JavaScript runtime coordinates execution between the Call Stack and queued tasks.

It helps determine when queued callbacks can execute.

### Main Components

- Call Stack.
- Task Queues.
- Microtask Queue.
- Event Loop.

For now, we will focus on the basic task-scheduling model.

### Simplified Working

1. JavaScript executes synchronous code.
2. Asynchronous operations are initiated through runtime APIs.
3. Their callbacks are scheduled when appropriate.
4. When the Call Stack is available, the Event Loop coordinates execution of queued work.

### Example

```javascript
console.log("One");

setTimeout(() => {
    console.log("Two");
}, 0);

console.log("Three");
```

Output:

```text
One
Three
Two
```

Why?

Even though the timeout is zero milliseconds, its callback does not execute immediately.

It is scheduled for later execution.

The synchronous code completes first.

### Important

A zero-millisecond timeout means the callback can become eligible after the minimum delay and scheduling rules permit it.

It does not mean immediate execution.

We will study the complete Event Loop, Call Stack, Task Queue, and Microtask Queue in Chapter 27.

---

# 🧵 16. JavaScript Is Single-Threaded — What Does That Mean?

JavaScript execution in a typical browser main-thread context is single-threaded.

This means one JavaScript task executes at a time on that thread.

However, the browser itself is a complex, multi-process and multi-threaded environment.

It can perform other work outside the main JavaScript execution thread.

Examples:

- Network operations.
- Image decoding.
- Browser rendering tasks.
- Timer management.
- Certain background operations.

JavaScript can also use Web Workers for computations that should run separately from the main thread.

### Important Distinction

| Concept | Meaning |
|---|---|
| Single-threaded JavaScript execution | One task executes at a time on that JavaScript thread |
| Asynchronous programming | Operations can complete later without blocking the current flow |
| Concurrency | Multiple operations can make progress during overlapping periods |
| Parallelism | Multiple operations execute simultaneously on different processing resources |

💡 Asynchronous programming and parallel execution are not the same thing.

---

# 🧠 17. Synchronous vs Asynchronous: Complete Comparison

| Feature | Synchronous JavaScript | Asynchronous JavaScript |
|---|---|---|
| Execution | Sequential | Operations can complete later |
| Waiting | Current flow waits for synchronous work | Current flow can continue |
| Blocking risk | High for long operations | Lower when correctly implemented |
| Execution timing | Generally straightforward | Depends on scheduling |
| Common examples | Calculations, assignments | Timers, network requests |
| Programming techniques | Normal function calls | Callbacks, Promises, Async/Await |

### When Should You Use Each?

**Synchronous operations:**

- Simple calculations.
- Variable assignments.
- Data transformations.
- Short validation functions.
- Ordinary function calls.

**Asynchronous operations:**

- Network requests.
- Timer-based operations.
- Database interactions in suitable environments.
- File I/O in Node.js.
- Operations that wait for external resources.

---

# 🧪 18. Practical Lab — Simulating a Network Request

### Objective

Simulate a server request that takes two seconds.

HTML:

```html
<button id="loadButton">Load Student</button>

<p id="result">No data loaded</p>
```

JavaScript:

```javascript
const loadButton = document.querySelector("#loadButton");

const result = document.querySelector("#result");

function fetchStudent(callback) {

    console.log("Request started");

    setTimeout(() => {

        const student = {
            name: "Aman",
            branch: "CSE",
            semester: 3
        };

        callback(student);

    }, 2000);

}

loadButton.addEventListener("click", () => {

    result.textContent = "Loading...";

    fetchStudent((student) => {

        result.textContent =
            `${student.name} - ${student.branch}`;

        console.log("Student data received");

    });

});
```

### Expected Behaviour

1. Click Load Student.
2. The interface displays `Loading...`.
3. The application remains interactive.
4. After approximately two seconds, student information appears.

### What Did We Simulate?

We simulated an asynchronous operation using `setTimeout()`.

This is only a demonstration.

A real network request would use an API such as `fetch()`.

---

# 🧪 19. Practical Lab — Compare Blocking and Non-Blocking Behaviour

### Objective

Observe how synchronous code affects browser responsiveness.

HTML:

```html
<button id="blockButton">Run Blocking Task</button>

<button id="normalButton">Normal Interaction</button>

<p id="status">Ready</p>
```

JavaScript:

```javascript
const blockButton = document.querySelector("#blockButton");

const normalButton = document.querySelector("#normalButton");

const status = document.querySelector("#status");

blockButton.addEventListener("click", () => {

    status.textContent = "Working...";

    const start = performance.now();

    while (performance.now() - start < 5000) {
        // Intentionally blocks the main thread.
    }

    status.textContent = "Task completed";

});

normalButton.addEventListener("click", () => {

    console.log("Normal interaction executed");

});
```

### Testing Procedure

1. Open the page.
2. Click Run Blocking Task.
3. Immediately try clicking Normal Interaction.
4. Observe the browser.
5. Wait for the blocking loop to finish.
6. Try clicking again.

### Observation

During the five-second loop, the main thread cannot process the normal button's event listener.

The browser may also be unable to update the visible status immediately.

### Engineering Lesson

Long-running synchronous JavaScript can block the browser's main thread.

This is why expensive computations sometimes need to be optimized, divided into smaller tasks, or moved to a Web Worker.

⚠️ Run this experiment carefully. The page will temporarily become unresponsive.

---

# 🏢 20. Hypothetical Industry Reality Check

## Scenario: A Student Dashboard Freezes While Loading Reports

**Context:** Imagine a university application that displays attendance reports for thousands of students.

When a user clicks Generate Report, the application performs a large amount of synchronous processing on the browser's main thread.

### 🔴 Production Problem

Users report:

- Buttons stop responding.
- The page freezes.
- Scrolling becomes difficult.
- The browser displays an unresponsive-page warning.

### 🔍 Root Cause

The application performs expensive calculations synchronously.

Example:

```javascript
function generateReport(records) {

    let total = 0;

    for (const record of records) {

        total += record.attendance;

    }

    return total / records.length;

}
```

The calculation itself is straightforward, but a sufficiently large dataset or more complex processing can block the main thread.

### 🟢 Engineering Solutions

The correct solution depends on the workload.

**Solution 1 — Reduce unnecessary computation**

Avoid repeatedly calculating the same values.

**Solution 2 — Divide work into smaller tasks**

For suitable workloads, process data in chunks and yield control between chunks.

**Solution 3 — Use Web Workers**

Move CPU-intensive computations away from the browser's main thread.

**Solution 4 — Optimize data processing**

Use better algorithms and avoid unnecessary DOM updates.

### Example: Basic Chunked Processing

```javascript
function processInChunks(items, chunkSize, callback) {

    let index = 0;

    function processChunk() {

        const end = Math.min(
            index + chunkSize,
            items.length
        );

        while (index < end) {

            callback(items[index]);

            index++;

        }

        if (index < items.length) {

            setTimeout(processChunk, 0);

        }

    }

    processChunk();

}
```

Usage:

```javascript
const records = Array.from(
    { length: 10000 },
    (_, index) => index
);

processInChunks(records, 100, (record) => {

    // Process one record.

});
```

This example divides processing into smaller chunks so the browser can schedule other work between them.

It is a basic technique, not a universal performance solution.

### 🧪 Testing Strategy

1. Test with a small dataset.
2. Test with a large dataset.
3. Observe responsiveness.
4. Measure execution time.
5. Inspect browser performance tools.
6. Verify output correctness.
7. Compare different processing strategies.

### ⚖️ Engineering Trade-Offs

| Approach | Advantage | Limitation |
|---|---|---|
| Synchronous processing | Simple implementation | Can block the main thread |
| Chunked processing | Allows other tasks between chunks | Adds scheduling complexity |
| Web Workers | Separate execution thread | Requires message passing |
| Algorithm optimization | Reduces total work | May require redesign |

### 💼 Career Connection

This knowledge is valuable in:

- Frontend performance engineering.
- Browser application development.
- Node.js backend development.
- Real-time interfaces.
- Data-intensive dashboards.
- Systems programming.

**Industry lesson:** A fast application is not only one that completes calculations quickly. It must also remain responsive while work is happening.

---

# ⚠️ 21. Common Mistakes and Debugging

## Mistake 1 — Assuming `setTimeout()` Executes Immediately

```javascript
setTimeout(() => {
    console.log("Later");
}, 0);

console.log("Now");
```

Output:

```text
Now
Later
```

A zero delay does not mean immediate execution.

## Mistake 2 — Calling a Function Instead of Passing a Callback

❌ Incorrect:

```javascript
setTimeout(greet(), 1000);
```

✅ Correct:

```javascript
setTimeout(greet, 1000);
```

## Mistake 3 — Assuming Asynchronous Means Parallel

Asynchronous operations can overlap in time without executing JavaScript callbacks simultaneously on one thread.

## Mistake 4 — Forgetting to Clear Intervals

```javascript
setInterval(() => {
    console.log("Running");
}, 1000);
```

If the interval is no longer needed, clear it.

```javascript
const timer = setInterval(() => {
    console.log("Running");
}, 1000);

clearInterval(timer);
```

## Mistake 5 — Assuming Every Callback Is Asynchronous

```javascript
function process(callback) {
    callback();
}

process(() => {
    console.log("Executed");
});
```

The callback executes synchronously.

## Mistake 6 — Updating the UI and Immediately Blocking It

```javascript
status.textContent = "Loading...";

while (performance.now() < someTime) {
    // Blocking operation
}
```

The browser may not paint the updated status before the blocking operation begins.

Updating the DOM does not guarantee that the browser has already rendered the change.

## Mistake 7 — Treating Timer Delays as Exact

```javascript
setTimeout(() => {
    console.log("Executed");
}, 1000);
```

The callback is not guaranteed to execute exactly one second later.

Scheduling delays, event-loop activity, and browser throttling can affect execution time.

---

# 🎓 22. AKTU Examination Preparation

## Important Definitions

### Q1. What is synchronous programming?

Synchronous programming is an execution model in which statements execute sequentially, and each operation generally completes before the next operation proceeds.

### Q2. What is asynchronous programming?

Asynchronous programming allows operations to complete later without requiring the current execution flow to wait synchronously for their completion.

### Q3. What is blocking code?

Blocking code prevents the current execution thread from progressing until the operation finishes.

### Q4. What is non-blocking code?

Non-blocking code allows the current execution flow to continue while an operation is being handled asynchronously.

### Q5. What is the Call Stack?

The Call Stack is a LIFO data structure used by the JavaScript engine to manage function execution contexts.

### Q6. What is a callback?

A callback is a function passed to another function so that it can be invoked at an appropriate point in the operation.

### Q7. What is the Event Loop?

The Event Loop coordinates the execution of queued callbacks and other scheduled work when the JavaScript execution environment is ready.

## Important Long-Answer Questions

1. Explain synchronous and asynchronous JavaScript with examples.
2. Differentiate between blocking and non-blocking operations.
3. Explain the Call Stack with a suitable example.
4. Explain the role of browser APIs in asynchronous JavaScript.
5. Explain `setTimeout()` and `setInterval()`.
6. Explain callback functions.
7. What is callback hell? Explain its disadvantages.
8. Explain the basic working of the JavaScript Event Loop.
9. Differentiate between concurrency and parallelism.
10. Explain why long-running JavaScript can block the browser interface.

### Suggested Diagram for Examination

```text
       JavaScript Engine
               |
               v
           Call Stack
               |
               |
       Browser / Runtime APIs
               |
               v
         Callback Queues
               |
               v
           Event Loop
               |
               v
          Call Stack
```

Explain that asynchronous callbacks are scheduled by the runtime and become eligible for execution according to the event-loop scheduling rules.

---

# 💼 23. Technical Interview Questions

### Q1. Is JavaScript synchronous or asynchronous?

JavaScript execution is generally synchronous on a given thread, but the runtime provides asynchronous APIs and scheduling mechanisms.

### Q2. What is the difference between synchronous and asynchronous code?

Synchronous code executes sequentially and waits for each operation to finish. Asynchronous code can initiate operations that complete later while other work continues.

### Q3. What is the Call Stack?

A LIFO structure that tracks function execution.

### Q4. What is the Event Loop?

A runtime mechanism that coordinates queued work with the JavaScript execution stack.

### Q5. Is `setTimeout()` part of JavaScript itself?

No. It is a host-environment API provided by environments such as browsers and Node.js.

### Q6. Does `setTimeout(callback, 0)` execute immediately?

No. It schedules the callback for later execution, subject to runtime scheduling rules.

### Q7. Is every callback asynchronous?

No. Callbacks can execute synchronously or asynchronously depending on how they are invoked.

### Q8. What is callback hell?

Callback hell is deeply nested callback-based asynchronous code that becomes difficult to read and maintain.

### Q9. What is the difference between concurrency and parallelism?

Concurrency means multiple operations make progress over overlapping periods. Parallelism means multiple operations execute simultaneously using separate processing resources.

### Q10. How can you prevent the browser from freezing during expensive computation?

Optimize the algorithm, divide work into smaller chunks, or move suitable computation to a Web Worker.

---

# 🧪 24. Knowledge Check — Predict Before Executing

Do not run the examples immediately. Predict the output first.

## Challenge 1 — Synchronous Execution

```javascript
console.log("A");

console.log("B");

console.log("C");
```

❓ What is the output order?

## Challenge 2 — Timer Execution

```javascript
console.log("Start");

setTimeout(() => {
    console.log("Middle");
}, 1000);

console.log("End");
```

❓ What is the output order?

## Challenge 3 — Zero Delay

```javascript
console.log("One");

setTimeout(() => {
    console.log("Two");
}, 0);

console.log("Three");
```

❓ Why does `Two` not necessarily execute immediately?

## Challenge 4 — Function Execution

```javascript
function first() {

    console.log("First");

}

function second() {

    first();

    console.log("Second");

}

second();

console.log("Third");
```

❓ Predict the complete output.

## Challenge 5 — Interval

```javascript
let count = 0;

const timer = setInterval(() => {

    count++;

    console.log(count);

    if (count === 3) {
        clearInterval(timer);
    }

}, 1000);
```

❓ How many times does the callback execute?

## Challenge 6 — Callback Timing

```javascript
function test(callback) {

    console.log("A");

    callback();

    console.log("B");

}

test(() => {
    console.log("C");
});
```

❓ Is this callback synchronous or asynchronous?

---

# 🏗️ 25. Internship Engineering Assignment

## Project: Asynchronous Student Dashboard Simulator

Build a small application that simulates loading student information.

### Required Features

| Feature | Concept |
|---|---|
| Load student data | Asynchronous callback |
| Display loading state | DOM manipulation |
| Show completion message | Callback execution |
| Digital clock | `setInterval()` |
| Cancel timer | `clearTimeout()` or `clearInterval()` |
| Simulate slow processing | Blocking operation experiment |
| Responsive interface | Non-blocking design |

### Suggested Folder Structure

```text
async-student-dashboard/
│
├── index.html
├── style.css
└── script.js
```

### Engineering Requirements

1. Use `setTimeout()` to simulate delayed data retrieval.
2. Use a callback to receive the result.
3. Show a loading message.
4. Keep the interface interactive during the delay.
5. Use `setInterval()` for a clock.
6. Provide a way to stop the interval.
7. Handle empty or missing data.
8. Test the application with different delays.

### Testing Checklist

- [ ] Application loads correctly.
- [ ] Loading message appears.
- [ ] Student information appears after the delay.
- [ ] Other buttons remain interactive.
- [ ] Clock updates repeatedly.
- [ ] Interval stops when requested.
- [ ] No unnecessary timers remain active.

---

# 📋 26. Chapter 24 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Explain synchronous execution.
- [ ] Explain asynchronous execution.
- [ ] Differentiate blocking and non-blocking code.
- [ ] Explain the JavaScript Call Stack.
- [ ] Understand LIFO execution.
- [ ] Explain the role of browser APIs.
- [ ] Use `setTimeout()`.
- [ ] Use `setInterval()`.
- [ ] Cancel timers.
- [ ] Explain callbacks.
- [ ] Differentiate synchronous and asynchronous callbacks.
- [ ] Explain callback hell.
- [ ] Understand the basic Event Loop model.
- [ ] Differentiate concurrency and parallelism.
- [ ] Explain why long-running code freezes interfaces.

---

# 🎯 27. Final Learning Outcome

After completing Chapter 24, you should understand how JavaScript handles operations that take time.

You should be able to explain:

- Synchronous execution.
- Asynchronous execution.
- Blocking and non-blocking behaviour.
- Call Stack.
- Browser APIs.
- Timers.
- Callback functions.
- Callback hell.
- Basic Event Loop concepts.

### Connection to the Next Chapter

**Chapter 25 — Promises & Promise Chaining**

In the next chapter, we will study how JavaScript provides a structured way to represent the eventual success or failure of asynchronous operations.

Topics include:

- What is a Promise?
- Promise states.
- Creating Promises.
- `resolve()` and `reject()`.
- `.then()`.
- `.catch()`.
- `.finally()`.
- Promise chaining.
- Error propagation.
- `Promise.all()`, `Promise.race()`, and related methods.

🚀 **Today's engineering lesson:**

> Good asynchronous programming is not about making operations magically faster. It is about allowing an application to continue doing useful work while other operations are still in progress.
