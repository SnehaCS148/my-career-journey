# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 25 — Promises & Promise Chaining

> 🎯 **Internship Day 25:** Managing Asynchronous Operations with Promises  
> 🧑‍💻 **Focus:** Promise States, Creation, Resolution, Rejection, `.then()`, `.catch()`, `.finally()`, Chaining, Promise Combinators  
> 🏢 **Engineering Goal:** Build reliable asynchronous workflows without deeply nested callbacks.

---

# 🗺️ 1. Why Do We Need Promises?

In Chapter 24, we learned about asynchronous JavaScript and callbacks.

Consider a student management application.

Suppose we need to:

1. Fetch student information.
2. Fetch the student's courses.
3. Fetch attendance records.
4. Generate a report.

Using nested callbacks:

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

This structure becomes difficult to maintain as the application grows.

### Problems with Callback-Based Code

- 🔴 Deep nesting.
- 🔴 Complicated error handling.
- 🔴 Difficult debugging.
- 🔴 Poor readability.
- 🔴 Difficult management of dependent asynchronous operations.

### The Solution: Promises

A **Promise** is a JavaScript object that represents the eventual completion or failure of an asynchronous operation.

It allows us to organize asynchronous operations using a structured interface.

### Simple Analogy

Imagine ordering something online.

📦 You place an order and receive an order confirmation.

At that moment:

- The order has not necessarily been delivered.
- It may eventually be delivered.
- It may fail or be canceled.

The order represents a future result.

A Promise works similarly: it represents a result that may become available later.

---

# 🧩 2. What Is a Promise?

A Promise is an object representing the eventual result of an asynchronous operation.

### Basic Syntax

```javascript
const promise = new Promise((resolve, reject) => {

    // Asynchronous operation

});
```

The Promise constructor accepts an executor function.

The executor receives two functions:

| Function | Purpose |
|---|---|
| `resolve()` | Fulfil the Promise with a value |
| `reject()` | Reject the Promise with a reason |

### Example

```javascript
const myPromise = new Promise((resolve, reject) => {

    resolve("Operation successful");

});
```

Here:

1. A new Promise is created.
2. Its executor runs immediately.
3. `resolve()` is called.
4. The Promise becomes fulfilled.

We have created a Promise, but we have not yet consumed its result.

To consume it, we use `.then()`.

```javascript
myPromise.then((result) => {

    console.log(result);

});
```

Output:

```text
Operation successful
```

### Important Concept

The Promise constructor's executor function runs synchronously.

Promises do not automatically make synchronous code asynchronous.

The asynchronous operation must come from an appropriate API or scheduling mechanism.

---

# 🚦 3. Three States of a Promise

A Promise has three possible states.

| State | Meaning |
|---|---|
| Pending | Operation has not settled |
| Fulfilled | Operation completed successfully |
| Rejected | Operation failed |

### Promise Lifecycle

```text
                 Promise Created
                       |
                       v
                    PENDING
                       |
              ┌────────┴────────┐
              |                 |
              v                 v
          FULFILLED          REJECTED
              |                 |
              v                 v
          Success Value     Failure Reason
```

### 1. Pending

The operation is still in progress.

```javascript
const promise = new Promise((resolve, reject) => {

    // Neither resolve nor reject has been called.

});
```

The Promise remains pending.

### 2. Fulfilled

The operation completes successfully.

```javascript
const promise = new Promise((resolve, reject) => {

    resolve("Student loaded successfully");

});
```

### 3. Rejected

The operation fails.

```javascript
const promise = new Promise((resolve, reject) => {

    reject("Unable to load student");

});
```

### Important Rules

- A Promise starts in the pending state.
- It may become fulfilled or rejected.
- Once settled, its state cannot change again.
- Calling `resolve()` or `reject()` after settlement does not change its outcome.

💡 Fulfilled and rejected Promises are collectively called **settled Promises**.

---

# 🧪 4. Creating Your First Promise

Let's create a simulated student-data operation.

```javascript
const studentPromise = new Promise((resolve, reject) => {

    const success = true;

    if (success) {

        resolve({
            name: "Aman",
            branch: "CSE"
        });

    } else {

        reject("Student data unavailable");

    }

});
```

### Understanding the Code

1. `new Promise()` creates a Promise.
2. The executor function runs immediately.
3. `success` determines the simulated result.
4. If successful, `resolve()` receives the student object.
5. Otherwise, `reject()` receives an error reason.

### Consuming the Promise

```javascript
studentPromise.then((student) => {

    console.log(student);

});
```

Output:

```text
{
    name: "Aman",
    branch: "CSE"
}
```

But what happens if the Promise is rejected?

We need proper error handling.

---

# 📥 5. Understanding `.then()`

The `.then()` method registers handlers for a Promise's fulfillment and optionally its rejection.

### Syntax

```javascript
promise.then(onFulfilled, onRejected);
```

The second argument is optional.

### Example 1 — Successful Promise

```javascript
const promise = Promise.resolve("Success");

promise.then((result) => {

    console.log(result);

});
```

Output:

```text
Success
```

### Example 2 — Handling Rejection with `.then()`

```javascript
const promise = Promise.reject("Something went wrong");

promise.then(
    (result) => {

        console.log("Success:", result);

    },
    (error) => {

        console.log("Failure:", error);

    }
);
```

Output:

```text
Failure: Something went wrong
```

### Important Behaviour

`.then()` always returns a new Promise.

This is the foundation of Promise chaining.

Consider:

```javascript
const promise = Promise.resolve(10);

const newPromise = promise.then((value) => {

    return value * 2;

});
```

The original Promise fulfils with `10`.

The new Promise fulfils with `20`.

```javascript
newPromise.then((result) => {

    console.log(result);

});
```

Output:

```text
20
```

---

# ❌ 6. Understanding `.catch()`

The `.catch()` method registers a rejection handler.

### Syntax

```javascript
promise.catch(onRejected);
```

### Example

```javascript
const promise = new Promise((resolve, reject) => {

    reject("Server connection failed");

});

promise.catch((error) => {

    console.log("Error:", error);

});
```

Output:

```text
Error: Server connection failed
```

### Why Is `.catch()` Important?

Real applications encounter failures.

Examples:

- 🌐 Network unavailable.
- 🔐 Authentication failure.
- 📁 File not found.
- 🗄️ Database connection failure.
- 📄 Invalid server response.

Without proper rejection handling, errors can become difficult to diagnose.

### Handling Success and Failure

```javascript
const studentPromise = new Promise((resolve, reject) => {

    const success = false;

    if (success) {

        resolve("Student loaded");

    } else {

        reject(new Error("Student not found"));

    }

});

studentPromise
    .then((result) => {

        console.log(result);

    })
    .catch((error) => {

        console.error(error.message);

    });
```

Output:

```text
Student not found
```

### Best Practice

Prefer rejecting with an `Error` object rather than arbitrary strings.

```javascript
reject(new Error("Database unavailable"));
```

An Error object provides useful debugging information, including a stack trace.

---

# 🔗 7. Promise Chaining

Promise chaining allows multiple asynchronous operations to be connected in sequence.

It is one of the most important Promise concepts.

### Basic Syntax

```javascript
promise
    .then()
    .then()
    .then()
    .catch();
```

Each `.then()` returns a new Promise.

The next `.then()` receives the previous handler's fulfilled result.

### Example

```javascript
Promise.resolve(10)

    .then((value) => {

        console.log(value);

        return value * 2;

    })

    .then((value) => {

        console.log(value);

        return value + 5;

    })

    .then((value) => {

        console.log(value);

    });
```

Output:

```text
10
20
25
```

### Dry Run

| Stage | Input | Operation | Output |
|---|---:|---|---:|
| Initial Promise | — | Resolve | 10 |
| First `.then()` | 10 | Multiply by 2 | 20 |
| Second `.then()` | 20 | Add 5 | 25 |
| Third `.then()` | 25 | Print | 25 |

### Visual Flow

```text
Promise.resolve(10)
        |
        v
    then(value)
        |
        v
      10 * 2
        |
        v
        20
        |
        v
    then(value)
        |
        v
      20 + 5
        |
        v
        25
        |
        v
    then(value)
        |
        v
      Output
```

### Critical Rule

Always return a value when the next `.then()` needs that value.

Correct:

```javascript
Promise.resolve(10)

    .then((value) => {

        return value * 2;

    })

    .then((result) => {

        console.log(result);

    });
```

Output:

```text
20
```

Incorrect:

```javascript
Promise.resolve(10)

    .then((value) => {

        value * 2;

    })

    .then((result) => {

        console.log(result);

    });
```

Output:

```text
undefined
```

Why?

Because the first handler does not return anything.

A function without an explicit return statement returns `undefined`.

---

# 🧠 8. Returning a Promise from `.then()`

A Promise handler can return another Promise.

The next `.then()` waits for that returned Promise to settle.

### Example

```javascript
const firstPromise = Promise.resolve(10);

firstPromise

    .then((value) => {

        console.log("First:", value);

        return new Promise((resolve) => {

            setTimeout(() => {

                resolve(value * 2);

            }, 1000);

        });

    })

    .then((result) => {

        console.log("Second:", result);

    });
```

Output:

```text
First: 10
Second: 20
```

The second handler runs after the Promise returned by the first handler fulfils.

### Why Is This Useful?

It allows multiple asynchronous operations to be connected.

For example:

```text
Fetch Student
      |
      v
Fetch Courses
      |
      v
Fetch Attendance
      |
      v
Generate Report
```

Each stage can return a Promise.

---

# 🏫 9. Practical Example — Student Data Workflow

Let's build a small Promise-based workflow.

### Requirement

Simulate:

1. Fetching student details.
2. Fetching course details.
3. Fetching attendance.

### Implementation

```javascript
function getStudent() {

    return new Promise((resolve, reject) => {

        setTimeout(() => {

            resolve({
                id: 101,
                name: "Aman"
            });

        }, 1000);

    });

}

function getCourses(studentId) {

    return new Promise((resolve, reject) => {

        setTimeout(() => {

            resolve([
                "Data Structures",
                "Operating Systems",
                "JavaScript"
            ]);

        }, 1000);

    });

}

function getAttendance() {

    return new Promise((resolve, reject) => {

        setTimeout(() => {

            resolve(85);

        }, 1000);

    });

}
```

### Connecting the Operations

```javascript
getStudent()

    .then((student) => {

        console.log("Student:", student);

        return getCourses(student.id);

    })

    .then((courses) => {

        console.log("Courses:", courses);

        return getAttendance();

    })

    .then((attendance) => {

        console.log("Attendance:", attendance);

    })

    .catch((error) => {

        console.error("Error:", error.message);

    });
```

### Expected Output

```text
Student: { id: 101, name: 'Aman' }

Courses: [
  'Data Structures',
  'Operating Systems',
  'JavaScript'
]

Attendance: 85
```

The operations execute sequentially because each stage depends on the previous result.

### Engineering Observation

The `.then()` handlers do not block the JavaScript thread while waiting for the simulated asynchronous operations.

They execute when the corresponding Promises settle.

---

# 🛡️ 10. Understanding `.finally()`

The `.finally()` method registers a handler that executes when the Promise settles, whether fulfilled or rejected.

### Syntax

```javascript
promise.finally(() => {

    // Cleanup operation

});
```

### Example

```javascript
const promise = Promise.resolve("Data loaded");

promise

    .then((result) => {

        console.log(result);

    })

    .catch((error) => {

        console.log(error);

    })

    .finally(() => {

        console.log("Operation completed");

    });
```

Output:

```text
Data loaded
Operation completed
```

### Rejected Promise Example

```javascript
Promise.reject(new Error("Network error"))

    .catch((error) => {

        console.log(error.message);

    })

    .finally(() => {

        console.log("Request finished");

    });
```

Output:

```text
Network error
Request finished
```

### Common Uses

- 🔄 Hiding loading indicators.
- 🔓 Releasing resources.
- 🧹 Cleanup operations.
- 📊 Ending progress indicators.

### Practical Loading Indicator

```javascript
function loadStudent() {

    console.log("Loading...");

    return new Promise((resolve, reject) => {

        setTimeout(() => {

            resolve("Student loaded");

        }, 2000);

    });

}

loadStudent()

    .then((result) => {

        console.log(result);

    })

    .catch((error) => {

        console.error(error);

    })

    .finally(() => {

        console.log("Loading indicator hidden");

    });
```

### Important Behaviour

Normally, `.finally()` preserves the original Promise's fulfillment value or rejection reason.

However, if its callback throws an error or returns a rejected Promise, the Promise returned by `.finally()` becomes rejected.

---

# 🚨 11. Promise Error Propagation

Error propagation means that a failure can travel through a Promise chain until a rejection handler handles it.

### Example

```javascript
Promise.resolve(10)

    .then((value) => {

        console.log("Step 1");

        throw new Error("Something failed");

    })

    .then((value) => {

        console.log("Step 2");

    })

    .catch((error) => {

        console.log("Caught:", error.message);

    });
```

Output:

```text
Step 1
Caught: Something failed
```

Notice that `Step 2` does not execute.

Why?

Because the first `.then()` handler throws an error.

Its returned Promise becomes rejected.

The next fulfillment handler is skipped.

The `.catch()` handler handles the rejection.

### Visual Flow

```text
Promise
   |
   v
then()
   |
   v
Error Thrown
   |
   v
Rejected Promise
   |
   v
Next then() Skipped
   |
   v
catch()
   |
   v
Error Handled
```

### Important Rule

A thrown exception inside a `.then()` handler rejects the Promise returned by that `.then()`.

Similarly, returning a rejected Promise propagates rejection through the chain.

---

# 🧪 12. Promise.resolve() and Promise.reject()

JavaScript provides two useful static methods.

## Promise.resolve()

Creates a fulfilled Promise with the given value.

```javascript
const promise = Promise.resolve("Success");

promise.then((result) => {

    console.log(result);

});
```

Output:

```text
Success
```

## Promise.reject()

Creates a rejected Promise with the given reason.

```javascript
const promise = Promise.reject(
    new Error("Operation failed")
);

promise.catch((error) => {

    console.log(error.message);

});
```

Output:

```text
Operation failed
```

### Comparison

| Method | Result |
|---|---|
| `Promise.resolve(value)` | Fulfilled Promise |
| `Promise.reject(reason)` | Rejected Promise |

### Important Detail

`Promise.resolve()` adopts the state of a supplied Promise or thenable rather than simply fulfilling with that object.

For example:

```javascript
const original = Promise.resolve(100);

const another = Promise.resolve(original);

another.then(console.log);
```

Output:

```text
100
```

---

# ⚙️ 13. Promise Combinators

Real applications often need to coordinate multiple asynchronous operations.

For example, a dashboard may need:

- Student information.
- Course information.
- Attendance information.
- Examination information.

JavaScript provides Promise combinator methods for these situations.

The most important ones are:

1. `Promise.all()`
2. `Promise.allSettled()`
3. `Promise.race()`
4. `Promise.any()`

---

## 13.1 Promise.all()

`Promise.all()` accepts an iterable of Promises.

It fulfils when all input Promises fulfil.

If any input Promise rejects, the returned Promise rejects with that rejection reason.

### Example

```javascript
const promise1 = Promise.resolve("Student");

const promise2 = Promise.resolve("Courses");

const promise3 = Promise.resolve("Attendance");

Promise.all([
    promise1,
    promise2,
    promise3
])

.then((results) => {

    console.log(results);

})

.catch((error) => {

    console.log(error);

});
```

Output:

```text
[
  "Student",
  "Courses",
  "Attendance"
]
```

### Important Behaviour

The result array preserves the order of the input Promises.

It does not depend on the order in which the Promises finish.

### Practical Example

```javascript
const student = new Promise((resolve) => {

    setTimeout(() => resolve("Student Data"), 2000);

});

const courses = new Promise((resolve) => {

    setTimeout(() => resolve("Course Data"), 1000);

});

const attendance = new Promise((resolve) => {

    setTimeout(() => resolve("Attendance Data"), 1500);

});

Promise.all([student, courses, attendance])

    .then((results) => {

        console.log(results);

    });
```

Output:

```text
[
  "Student Data",
  "Course Data",
  "Attendance Data"
]
```

The result becomes available after all three operations fulfil.

The operations are initiated independently rather than being chained sequentially.

### When to Use?

Use `Promise.all()` when every result is necessary.

Example: A dashboard cannot be displayed until all required datasets are available.

---

## 13.2 Promise.allSettled()

`Promise.allSettled()` waits for all input Promises to settle.

It returns the outcome of every input, whether fulfilled or rejected.

### Example

```javascript
const promise1 = Promise.resolve("Success");

const promise2 = Promise.reject(
    new Error("Failed")
);

const promise3 = Promise.resolve("Completed");

Promise.allSettled([
    promise1,
    promise2,
    promise3
])

.then((results) => {

    console.log(results);

});
```

Output:

```javascript
[
    {
        status: "fulfilled",
        value: "Success"
    },
    {
        status: "rejected",
        reason: Error("Failed")
    },
    {
        status: "fulfilled",
        value: "Completed"
    }
]
```

### Why Is This Useful?

Imagine downloading three reports.

One download fails, but you still want to display the other two successful reports.

`Promise.allSettled()` is suitable for this situation.

---

## 13.3 Promise.race()

`Promise.race()` settles according to the first input Promise that settles.

The first result may be either fulfillment or rejection.

### Example

```javascript
const promise1 = new Promise((resolve) => {

    setTimeout(() => resolve("First"), 2000);

});

const promise2 = new Promise((resolve) => {

    setTimeout(() => resolve("Second"), 1000);

});

Promise.race([promise1, promise2])

    .then((result) => {

        console.log(result);

    });
```

Output:

```text
Second
```

The second Promise settles first.

### Important

`Promise.race()` does not automatically cancel the remaining operations.

They may continue running.

---

## 13.4 Promise.any()

`Promise.any()` fulfils when the first input Promise fulfils.

Rejected Promises are ignored while waiting for a fulfillment.

If every input Promise rejects, the returned Promise rejects with an `AggregateError`.

### Example

```javascript
const promise1 = Promise.reject("Server 1 failed");

const promise2 = Promise.resolve("Server 2 success");

const promise3 = Promise.resolve("Server 3 success");

Promise.any([
    promise1,
    promise2,
    promise3
])

.then((result) => {

    console.log(result);

})

.catch((error) => {

    console.log(error);

});
```

Output:

```text
Server 2 success
```

### What If All Fail?

```javascript
Promise.any([

    Promise.reject("Error 1"),

    Promise.reject("Error 2"),

])

.catch((error) => {

    console.log(error instanceof AggregateError);

});
```

Output:

```text
true
```

### Promise Combinator Comparison

| Method | Fulfilment Condition | Rejection Condition |
|---|---|---|
| `Promise.all()` | Every input fulfils | Any input rejects |
| `Promise.allSettled()` | All inputs settle | Normally does not reject because an input rejects |
| `Promise.race()` | First input fulfils | First input rejects |
| `Promise.any()` | First input fulfils | Every input rejects |

### Quick Memory Trick

- `all` → All must succeed.
- `allSettled` → Wait for everyone's result.
- `race` → First settlement wins.
- `any` → First successful result wins.

---

# 🏗️ 14. Practical Lab — Student Dashboard Using Promise.all()

### Objective

Create a simulated dashboard that retrieves multiple datasets.

### Step 1 — Create Functions

```javascript
function fetchStudent() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve({
                name: "Aman",
                branch: "CSE"
            });

        }, 1000);

    });

}

function fetchAttendance() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve(88);

        }, 1500);

    });

}

function fetchCourses() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve([
                "DSA",
                "OS",
                "JavaScript"
            ]);

        }, 2000);

    });

}
```

### Step 2 — Combine the Operations

```javascript
Promise.all([

    fetchStudent(),

    fetchAttendance(),

    fetchCourses()

])

.then(([student, attendance, courses]) => {

    console.log("Student:", student);

    console.log("Attendance:", attendance);

    console.log("Courses:", courses);

})

.catch((error) => {

    console.error("Dashboard loading failed:", error);

})

.finally(() => {

    console.log("Dashboard request completed");

});
```

### Expected Output

```text
Student: { name: 'Aman', branch: 'CSE' }

Attendance: 88

Courses: [ 'DSA', 'OS', 'JavaScript' ]

Dashboard request completed
```

### Engineering Observation

The three requests are initiated together.

They are independent operations, so chaining them one after another would introduce unnecessary waiting.

---

# 🔐 15. Promise Immutability and Settlement

A Promise's settled state cannot be changed.

### Example

```javascript
const promise = new Promise((resolve, reject) => {

    resolve("First Result");

    reject("Second Result");

});

promise.then((result) => {

    console.log(result);

});
```

Output:

```text
First Result
```

Why?

The Promise becomes fulfilled when `resolve()` is called.

The later `reject()` call cannot change its settled state.

### Important Clarification

Promises are not deeply immutable data structures.

The Promise's state and settlement result cannot be replaced after settlement, but an object used as its fulfillment value may still be mutable.

Example:

```javascript
const student = {
    name: "Aman"
};

const promise = Promise.resolve(student);

student.name = "Rahul";

promise.then((result) => {

    console.log(result.name);

});
```

Output:

```text
Rahul
```

The Promise fulfilled with a reference to the student object.

The object itself was later modified.

---

# 🧠 16. Promise Execution and the Microtask Queue — Preview

Promise handlers execute asynchronously through the Promise job scheduling mechanism.

In browsers, Promise reaction handlers are processed through the microtask queue.

Consider:

```javascript
console.log("Start");

Promise.resolve().then(() => {

    console.log("Promise");

});

console.log("End");
```

Output:

```text
Start
End
Promise
```

Why?

1. `"Start"` executes synchronously.
2. The Promise fulfillment handler is scheduled.
3. `"End"` executes synchronously.
4. The current synchronous execution completes.
5. The Promise handler executes.

### Important

Promise handlers are not executed immediately, even when the Promise is already fulfilled.

We will study the full relationship between:

- Call Stack.
- Synchronous execution.
- Microtask Queue.
- Task Queue.
- Event Loop.

in Chapter 27.

---

# ⚠️ 17. Common Promise Mistakes

## Mistake 1 — Forgetting to Return a Value

Incorrect:

```javascript
Promise.resolve(10)

    .then((value) => {

        value * 2;

    })

    .then((result) => {

        console.log(result);

    });
```

Output:

```text
undefined
```

Correct:

```javascript
Promise.resolve(10)

    .then((value) => {

        return value * 2;

    })

    .then((result) => {

        console.log(result);

    });
```

Output:

```text
20
```

## Mistake 2 — Forgetting to Return a Promise

Incorrect:

```javascript
function getStudent() {

    new Promise((resolve) => {

        resolve("Aman");

    });

}
```

The function returns `undefined`.

Correct:

```javascript
function getStudent() {

    return new Promise((resolve) => {

        resolve("Aman");

    });

}
```

## Mistake 3 — Using Nested `.then()` Unnecessarily

Less maintainable:

```javascript
getStudent().then((student) => {

    getCourses(student.id).then((courses) => {

        console.log(courses);

    });

});
```

Better:

```javascript
getStudent()

    .then((student) => {

        return getCourses(student.id);

    })

    .then((courses) => {

        console.log(courses);

    });
```

## Mistake 4 — Missing Error Handling

Risky:

```javascript
fetchStudent().then((student) => {

    console.log(student);

});
```

Better:

```javascript
fetchStudent()

    .then((student) => {

        console.log(student);

    })

    .catch((error) => {

        console.error(error);

    });
```

## Mistake 5 — Assuming Promise.all() Cancels Other Operations

`Promise.all()` rejects when an input rejects, but it does not automatically cancel the remaining operations.

Cancellation must be implemented separately when the underlying API supports it.

## Mistake 6 — Using Promise.race() When You Need the First Success

`Promise.race()` selects the first settlement, even if it is a rejection.

Use `Promise.any()` when the requirement is to obtain the first successful result.

---

# 🏢 18. Hypothetical Industry Reality Check

## Scenario: A University Dashboard Loads Incomplete Data

**Context:** Imagine a university dashboard that retrieves student profiles, course information, and attendance data from separate backend services.

### 🔴 Production Problem

The dashboard needs all three datasets to render correctly.

However:

- The profile service responds successfully.
- The course service responds successfully.
- The attendance service fails.

The application displays an incomplete dashboard.

### 🔍 Root Cause

The application uses separate asynchronous operations without coordinating their outcomes properly.

Example of a poorly organized approach:

```javascript
fetchStudent().then((student) => {

    console.log("Student:", student);

});

fetchCourses().then((courses) => {

    console.log("Courses:", courses);

});

fetchAttendance().then((attendance) => {

    console.log("Attendance:", attendance);

});
```

These requests are independent, but there is no single place coordinating whether the dashboard has received all required data.

### 🟢 Engineering Solution

If all datasets are required, use `Promise.all()`.

```javascript
Promise.all([

    fetchStudent(),

    fetchCourses(),

    fetchAttendance()

])

.then(([student, courses, attendance]) => {

    renderDashboard(
        student,
        courses,
        attendance
    );

})

.catch((error) => {

    showDashboardError(error);

});
```

If partial results are acceptable, `Promise.allSettled()` may be more appropriate.

```javascript
Promise.allSettled([

    fetchStudent(),

    fetchCourses(),

    fetchAttendance()

])

.then((results) => {

    results.forEach((result) => {

        if (result.status === "fulfilled") {

            console.log("Available:", result.value);

        } else {

            console.error("Unavailable:", result.reason);

        }

    });

});
```

### 🧪 Testing Strategy

Test the following conditions:

1. All services succeed.
2. One service rejects.
3. Multiple services reject.
4. One service responds much slower than the others.
5. A service returns invalid data.
6. The application displays appropriate error information.

### ⚖️ Engineering Trade-Off

| Strategy | Appropriate When |
|---|---|
| `Promise.all()` | Every result is essential |
| `Promise.allSettled()` | Partial results are useful |
| `Promise.race()` | First settlement determines the outcome |
| `Promise.any()` | First successful result is sufficient |

### 💼 Career Connection

Promise-based coordination is important in:

- Frontend application architecture.
- Backend service integration.
- API orchestration.
- Distributed systems.
- Data aggregation.
- Reliability engineering.

**Engineering lesson:** Choosing the correct Promise combinator is a design decision. It should reflect what the application actually requires when one or more operations fail.

---

# 🎓 19. AKTU Examination Preparation

## Important Definitions

### Q1. Define Promise in JavaScript.

A Promise is a JavaScript object representing the eventual completion or failure of an asynchronous operation.

### Q2. Explain the three states of a Promise.

1. Pending.
2. Fulfilled.
3. Rejected.

### Q3. What is `resolve()`?

`resolve()` fulfils a Promise with a given value or adopts the state of a supplied Promise-like object.

### Q4. What is `reject()`?

`reject()` rejects a Promise with a supplied reason.

### Q5. What is Promise chaining?

Promise chaining is the process of connecting multiple Promise operations using methods such as `.then()`, allowing the result of one operation to be passed to the next.

### Q6. What is `.catch()`?

`.catch()` registers a rejection handler for a Promise.

### Q7. What is `.finally()`?

`.finally()` registers a handler that executes when a Promise settles, regardless of whether it fulfils or rejects.

### Q8. What is Promise.all()?

`Promise.all()` accepts an iterable of Promises and fulfils when all inputs fulfil. It rejects if any input rejects.

## Important Long-Answer Questions

1. Define Promise and explain its lifecycle with a diagram.
2. Explain Promise states with examples.
3. Explain `.then()`, `.catch()`, and `.finally()`.
4. Explain Promise chaining with a suitable program.
5. Explain error propagation in Promise chains.
6. Differentiate between callbacks and Promises.
7. Explain `Promise.all()` and `Promise.allSettled()`.
8. Explain `Promise.race()` and `Promise.any()`.
9. Explain the advantages of Promises in asynchronous JavaScript.
10. Explain Promise resolution and rejection.

---

# 💼 20. Technical Interview Questions

### Q1. What is a Promise?

An object representing the eventual result of an asynchronous operation.

### Q2. Can a Promise change from fulfilled to rejected?

No. A settled Promise cannot change its state.

### Q3. Does the Promise executor run synchronously?

Yes. The executor passed to `new Promise()` runs immediately.

### Q4. Do `.then()` handlers execute synchronously?

No. Promise reaction handlers are scheduled asynchronously as microtasks in standard JavaScript environments.

### Q5. What does `.then()` return?

A new Promise.

### Q6. What happens if a `.then()` handler throws an error?

The Promise returned by that `.then()` becomes rejected.

### Q7. What happens if a `.then()` handler does not return a value?

The next fulfillment handler receives `undefined`.

### Q8. What is the difference between Promise.all() and Promise.allSettled()?

`Promise.all()` rejects when any input rejects. `Promise.allSettled()` waits for all inputs and reports every outcome.

### Q9. What is the difference between Promise.race() and Promise.any()?

`Promise.race()` uses the first settled result. `Promise.any()` uses the first fulfilled result.

### Q10. Does Promise.all() execute operations sequentially?

No. It coordinates the supplied Promises. Independent operations can be initiated before passing them to `Promise.all()`.

---

# 🧪 21. Knowledge Check — Predict Before Executing

Try solving these without running the code first.

## Challenge 1 — Promise Resolution

```javascript
const promise = new Promise((resolve, reject) => {

    resolve("Success");

    reject("Failure");

});

promise.then((result) => {

    console.log(result);

});
```

❓ What will be printed?

## Challenge 2 — Promise Chaining

```javascript
Promise.resolve(5)

    .then((value) => {

        return value * 2;

    })

    .then((value) => {

        return value + 10;

    })

    .then((result) => {

        console.log(result);

    });
```

❓ Predict the final output.

## Challenge 3 — Missing Return

```javascript
Promise.resolve(10)

    .then((value) => {

        value + 5;

    })

    .then((result) => {

        console.log(result);

    });
```

❓ Why is the output not `15`?

## Challenge 4 — Error Propagation

```javascript
Promise.resolve("Start")

    .then((value) => {

        console.log(value);

        throw new Error("Failed");

    })

    .then(() => {

        console.log("Next");

    })

    .catch((error) => {

        console.log(error.message);

    });
```

❓ Which statements execute?

## Challenge 5 — Promise.all()

```javascript
Promise.all([

    Promise.resolve(10),

    Promise.resolve(20),

    Promise.resolve(30)

])

.then((results) => {

    console.log(results);

});
```

❓ What is the output?

## Challenge 6 — Promise.race()

```javascript
const p1 = new Promise((resolve) => {

    setTimeout(() => resolve("A"), 2000);

});

const p2 = new Promise((resolve) => {

    setTimeout(() => resolve("B"), 1000);

});

Promise.race([p1, p2]).then(console.log);
```

❓ Which result wins?

## Challenge 7 — Promise.any()

```javascript
Promise.any([

    Promise.reject("Error A"),

    Promise.resolve("Success B"),

    Promise.resolve("Success C")

]).then(console.log);
```

❓ What will be printed?

## Challenge 8 — Promise States

❓ Explain the difference between:

- Pending.
- Fulfilled.
- Rejected.
- Settled.

---

# 🏗️ 22. Internship Engineering Assignment

## Project: Promise-Based Student Data Management System

Build a small application that simulates multiple backend services.

### Required Functions

```javascript
fetchStudent()

fetchCourses()

fetchAttendance()

fetchExaminationResults()
```

Each function should return a Promise.

### Required Features

| Feature | Required Concept |
|---|---|
| Retrieve student data | Promise |
| Retrieve courses | Promise chaining |
| Handle failures | `.catch()` |
| Hide loading indicator | `.finally()` |
| Load independent datasets | `Promise.all()` |
| Display partial results | `Promise.allSettled()` |
| Select first successful service | `Promise.any()` |

### Suggested Folder Structure

```text
promise-student-system/
│
├── index.html
├── style.css
│
└── js/
    ├── main.js
    ├── student.js
    ├── courses.js
    ├── attendance.js
    └── results.js
```

### Engineering Requirements

1. Create at least four Promise-returning functions.
2. Simulate different response delays.
3. Simulate at least one failure.
4. Handle errors using `.catch()`.
5. Use `.finally()` for cleanup.
6. Use `Promise.all()` for required datasets.
7. Use `Promise.allSettled()` for optional datasets.
8. Display meaningful status messages.
9. Test both successful and failed operations.

### Testing Checklist

- [ ] Promises are created correctly.
- [ ] Every asynchronous function returns its Promise.
- [ ] Fulfilled values reach the next `.then()`.
- [ ] Rejections are handled.
- [ ] Chaining works correctly.
- [ ] Loading state is cleaned up.
- [ ] Promise combinators behave as expected.

---

# 📋 23. Chapter 25 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Define a Promise.
- [ ] Explain all three Promise states.
- [ ] Create a Promise using `new Promise()`.
- [ ] Use `resolve()` and `reject()`.
- [ ] Consume a Promise using `.then()`.
- [ ] Handle errors using `.catch()`.
- [ ] Perform cleanup using `.finally()`.
- [ ] Explain Promise chaining.
- [ ] Return values from Promise handlers.
- [ ] Return another Promise from `.then()`.
- [ ] Explain error propagation.
- [ ] Use `Promise.resolve()`.
- [ ] Use `Promise.reject()`.
- [ ] Explain `Promise.all()`.
- [ ] Explain `Promise.allSettled()`.
- [ ] Explain `Promise.race()`.
- [ ] Explain `Promise.any()`.
- [ ] Understand basic Promise microtask scheduling.

---

# 🎯 24. Final Learning Outcome

After completing Chapter 25, you should understand how to structure asynchronous operations using Promises.

You should be able to:

- Replace deeply nested callback workflows with Promise chains.
- Represent asynchronous success and failure.
- Pass results between asynchronous operations.
- Handle errors systematically.
- Coordinate multiple asynchronous operations.
- Select appropriate Promise combinators.

### Connection to the Next Chapter

# 📘 Chapter 26 — Async/Await & Asynchronous Error Handling

In the next chapter, we will learn how to write Promise-based code using a syntax that looks similar to ordinary synchronous code.

Topics:

- `async` functions.
- `await` expressions.
- Returning values from async functions.
- Awaiting Promises.
- `try...catch...finally`.
- Sequential versus concurrent execution.
- `Promise.all()` with Async/Await.
- Error handling patterns.
- Real-world API integration.

🚀 **Today's engineering lesson:**

> A Promise does not make an operation instantly successful. It gives your program a structured way to handle the result when that operation eventually succeeds or fails.
