# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 26 — Async/Await & Asynchronous Error Handling

> 🎯 **Internship Day 26:** Writing Clean and Reliable Asynchronous JavaScript  
> 🧑‍💻 **Focus:** `async`, `await`, Promise Integration, `try...catch...finally`, Error Propagation, Sequential vs Concurrent Execution  
> 🏢 **Engineering Goal:** Build maintainable asynchronous workflows using modern JavaScript.

---

# 🗺️ 1. Why Do We Need Async/Await?

In Chapter 25, we learned about Promises.

Consider this Promise-based student-data workflow:

```javascript
getStudent()

    .then((student) => {

        return getCourses(student.id);

    })

    .then((courses) => {

        return getAttendance(courses[0].id);

    })

    .then((attendance) => {

        console.log(attendance);

    })

    .catch((error) => {

        console.error(error);

    });
```

This is already better than deeply nested callbacks.

However, large Promise chains can still become difficult to understand.

JavaScript provides another syntax:

**Async/Await**

It allows us to write asynchronous code in a style that resembles ordinary sequential code.

### Same Workflow Using Async/Await

```javascript
async function loadStudentDashboard() {

    try {

        const student = await getStudent();

        const courses = await getCourses(student.id);

        const attendance = await getAttendance(courses[0].id);

        console.log(attendance);

    } catch (error) {

        console.error(error);

    }

}

loadStudentDashboard();
```

Much easier to read.

### Important Concept

Async/Await does not replace Promises.

It is built on top of Promises.

Understanding Promises is therefore essential to understanding Async/Await.

---

# 🧩 2. What Is an Async Function?

An async function is a function declared using the `async` keyword.

### Syntax

```javascript
async function functionName() {

    // Function body

}
```

### Example

```javascript
async function greet() {

    return "Hello Aman";

}

greet().then((result) => {

    console.log(result);

});
```

Output:

```text
Hello Aman
```

### Important Rule

An async function always returns a Promise.

Even if you return an ordinary value, JavaScript wraps that value in a fulfilled Promise.

### Example 2

```javascript
async function getNumber() {

    return 100;

}

const result = getNumber();

console.log(result);
```

The output is a Promise, not the number `100` directly.

To access the value:

```javascript
getNumber().then((value) => {

    console.log(value);

});
```

Output:

```text
100
```

### Example 3 — Returning an Error

```javascript
async function getData() {

    throw new Error("Something went wrong");

}

getData().catch((error) => {

    console.log(error.message);

});
```

Output:

```text
Something went wrong
```

Throwing an error inside an async function causes its returned Promise to reject.

---

# ⚡ 3. Understanding the `async` Keyword

The `async` keyword can be used with different function forms.

### 1. Async Function Declaration

```javascript
async function loadData() {

    return "Data loaded";

}
```

### 2. Async Function Expression

```javascript
const loadData = async function () {

    return "Data loaded";

};
```

### 3. Async Arrow Function

```javascript
const loadData = async () => {

    return "Data loaded";

};
```

### 4. Async Method

```javascript
const student = {

    async getDetails() {

        return "Student details";

    }

};
```

### 5. Async Class Method

```javascript
class Student {

    async getDetails() {

        return "Student details";

    }

}
```

All these functions return Promises.

---

# ⏳ 4. What Is Await?

The `await` keyword pauses execution of the surrounding async function until the awaited Promise settles.

If the Promise fulfils, `await` evaluates to its fulfillment value.

If the Promise rejects, `await` throws the rejection reason.

### Syntax

```javascript
const result = await promise;
```

### Example

```javascript
function getData() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve("Student data received");

        }, 2000);

    });

}

async function displayData() {

    const result = await getData();

    console.log(result);

}

displayData();
```

Output after approximately two seconds:

```text
Student data received
```

### How Does It Work?

1. `displayData()` begins execution.
2. `getData()` returns a Promise.
3. `await` suspends the execution of `displayData()`.
4. JavaScript can continue executing other work.
5. The Promise fulfils.
6. `displayData()` resumes.
7. The result is stored in `result`.

### Critical Understanding

`await` does not block the entire JavaScript thread.

It suspends the current async function until the awaited operation settles.

Other JavaScript tasks can continue running.

---

# 🧠 5. Understanding Await with Promise.resolve()

You can use `await` with an already fulfilled Promise.

```javascript
async function calculate() {

    const result = await Promise.resolve(50);

    console.log(result);

}

calculate();
```

Output:

```text
50
```

You can also await an ordinary value.

```javascript
async function test() {

    const result = await 100;

    console.log(result);

}

test();
```

Output:

```text
100
```

JavaScript effectively handles the ordinary value as an immediately fulfilled value for the purpose of `await`.

However, execution still resumes asynchronously through Promise scheduling.

### Important

`await` is generally used with Promises because it makes asynchronous operations easier to manage.

---

# 🔄 6. Async/Await Execution Flow

Consider:

```javascript
console.log("Start");

async function display() {

    console.log("Inside function");

    await Promise.resolve();

    console.log("After await");

}

display();

console.log("End");
```

Output:

```text
Start
Inside function
End
After await
```

### Dry Run

| Step | Operation | Result |
|---|---|---|
| 1 | `console.log("Start")` | Start |
| 2 | Call `display()` | Function starts |
| 3 | Log inside function | Inside function |
| 4 | `await Promise.resolve()` | Function suspends |
| 5 | Log End | End |
| 6 | Function resumes | After await |

### Why Does This Happen?

The code before the first `await` executes normally.

When the function reaches `await`, the remaining part of that function is scheduled to resume later.

The surrounding synchronous code can continue.

---

# 🔗 7. Sequential Execution Using Await

Sometimes an operation depends on the result of another operation.

For example:

1. Retrieve student information.
2. Retrieve that student's courses.
3. Retrieve attendance for one of those courses.

These operations should happen sequentially.

### Example

```javascript
function getStudent() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve({
                id: 101,
                name: "Aman"
            });

        }, 1000);

    });

}

function getCourses(studentId) {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve([
                "DSA",
                "OS",
                "JavaScript"
            ]);

        }, 1000);

    });

}

function getAttendance() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve(85);

        }, 1000);

    });

}
```

### Sequential Implementation

```javascript
async function loadDashboard() {

    const student = await getStudent();

    console.log(student);

    const courses = await getCourses(student.id);

    console.log(courses);

    const attendance = await getAttendance();

    console.log(attendance);

}

loadDashboard();
```

### Execution Timeline

```text
getStudent()
     |
     | Wait approximately 1 second
     v
Student Received
     |
     v
getCourses()
     |
     | Wait approximately 1 second
     v
Courses Received
     |
     v
getAttendance()
     |
     | Wait approximately 1 second
     v
Attendance Received
```

Total simulated waiting time: approximately three seconds.

### When Should You Use Sequential Await?

Use sequential execution when:

- The next operation requires the previous result.
- Operations depend on one another.
- Execution order is important.
- One step must finish before another begins.

---

# 🚀 8. Concurrent Execution Using Promise.all()

Now consider a different situation.

Suppose the dashboard needs:

- Student profile.
- University announcements.
- Academic calendar.

These requests are independent.

There is no reason to wait for one request before starting another.

### Inefficient Sequential Approach

```javascript
async function loadDashboard() {

    const student = await getStudent();

    const announcements = await getAnnouncements();

    const calendar = await getCalendar();

    console.log(student);

    console.log(announcements);

    console.log(calendar);

}
```

If every operation takes approximately two seconds, total simulated waiting time is approximately six seconds.

### Better Approach

```javascript
async function loadDashboard() {

    const [student, announcements, calendar] =
        await Promise.all([

            getStudent(),

            getAnnouncements(),

            getCalendar()

        ]);

    console.log(student);

    console.log(announcements);

    console.log(calendar);

}
```

If all three operations take approximately two seconds, the combined waiting time is approximately two seconds, excluding overhead.

### Execution Timeline

```text
getStudent()        ──────────┐
                             |
getAnnouncements()  ─────────┼── All Results
                             |
getCalendar()       ─────────┘
```

### Important Distinction

| Sequential Await | Concurrent Execution |
|---|---|
| Operations are awaited one by one | Independent operations are initiated together |
| Useful for dependent operations | Useful for independent operations |
| May take longer | Can reduce total waiting time |
| Clear dependency order | Requires coordinating results |

### Engineering Rule

**Do not await independent operations one by one when they can safely run concurrently.**

---

# 🧩 9. Async/Await with Promise Combinators

All the Promise combinators from Chapter 25 can be used with Async/Await.

## 9.1 Promise.all()

```javascript
async function loadData() {

    const results = await Promise.all([

        getStudent(),

        getCourses(),

        getAttendance()

    ]);

    console.log(results);

}
```

If any input rejects, `Promise.all()` rejects.

## 9.2 Promise.allSettled()

```javascript
async function loadData() {

    const results = await Promise.allSettled([

        getStudent(),

        getCourses(),

        getAttendance()

    ]);

    console.log(results);

}
```

This allows the application to inspect every operation's result.

## 9.3 Promise.race()

```javascript
async function loadData() {

    const result = await Promise.race([

        getServerOne(),

        getServerTwo()

    ]);

    console.log(result);

}
```

The first settled Promise determines the outcome.

## 9.4 Promise.any()

```javascript
async function loadData() {

    const result = await Promise.any([

        getServerOne(),

        getServerTwo(),

        getServerThree()

    ]);

    console.log(result);

}
```

The first fulfilled Promise determines the result.

If every input rejects, `Promise.any()` rejects with an `AggregateError`.

---

# 🛡️ 10. Error Handling Using try...catch

In Chapter 25, we used `.catch()` to handle Promise rejections.

With Async/Await, we can use ordinary `try...catch` syntax.

### Syntax

```javascript
async function functionName() {

    try {

        // Code that may fail

    } catch (error) {

        // Handle error

    }

}
```

### Example

```javascript
async function getStudent() {

    throw new Error("Student not found");

}

async function displayStudent() {

    try {

        const student = await getStudent();

        console.log(student);

    } catch (error) {

        console.error(error.message);

    }

}

displayStudent();
```

Output:

```text
Student not found
```

### How Does It Work?

1. `displayStudent()` starts.
2. `getStudent()` returns a rejected Promise.
3. `await` throws the rejection reason.
4. The `catch` block receives the error.
5. The error is handled.

### Important

An error thrown inside the `try` block is caught by the corresponding `catch` block.

This includes errors produced when an awaited Promise rejects.

---

# 🔍 11. Multiple Operations Inside try...catch

You can handle multiple asynchronous operations inside one `try` block.

```javascript
async function loadStudentData() {

    try {

        const student = await getStudent();

        const courses = await getCourses(student.id);

        const attendance = await getAttendance();

        console.log(student);

        console.log(courses);

        console.log(attendance);

    } catch (error) {

        console.error("Dashboard error:", error.message);

    }

}

loadStudentData();
```

If any awaited operation rejects, execution moves to the `catch` block.

The remaining statements inside the `try` block are skipped.

### Example Failure

Suppose `getCourses()` rejects.

Execution:

```text
getStudent()
     |
     v
Student Received
     |
     v
getCourses()
     |
     v
Promise Rejected
     |
     v
catch(error)
     |
     v
Error Displayed
```

`getAttendance()` does not execute.

### Engineering Observation

One `try...catch` can handle multiple dependent operations.

However, sometimes individual operations need separate error handling.

The error-handling structure should match the application's recovery requirements.

---

# 🧯 12. Handling Errors at Different Levels

Consider an application that loads student information and optional announcements.

The student information is essential.

Announcements are optional.

A failure in announcements should not necessarily prevent the student dashboard from loading.

### Example

```javascript
async function loadDashboard() {

    let student;

    try {

        student = await getStudent();

    } catch (error) {

        console.error("Unable to load student:", error);

        return;

    }

    let announcements = [];

    try {

        announcements = await getAnnouncements();

    } catch (error) {

        console.error("Announcements unavailable:", error);

    }

    console.log("Student:", student);

    console.log("Announcements:", announcements);

}
```

### Why Is This Better?

The application distinguishes between:

- Critical failures.
- Optional-data failures.

This creates more resilient application behaviour.

### Engineering Principle

Not every failure should be handled identically.

An authentication failure, a missing optional image, and a temporary announcement-service failure may require different recovery strategies.

---

# 🔄 13. Understanding finally

The `finally` block executes after the `try` block and its corresponding `catch` block, regardless of whether an error occurred.

### Syntax

```javascript
try {

    // Main operation

} catch (error) {

    // Error handling

} finally {

    // Cleanup

}
```

### Example

```javascript
async function loadData() {

    try {

        console.log("Loading data");

        const result = await Promise.resolve("Data received");

        console.log(result);

    } catch (error) {

        console.error(error);

    } finally {

        console.log("Operation finished");

    }

}

loadData();
```

Output:

```text
Loading data
Data received
Operation finished
```

### Rejected Promise Example

```javascript
async function loadData() {

    try {

        await Promise.reject(new Error("Network failure"));

    } catch (error) {

        console.log(error.message);

    } finally {

        console.log("Cleanup completed");

    }

}

loadData();
```

Output:

```text
Network failure
Cleanup completed
```

### Common Uses

- Hiding loading indicators.
- Releasing resources.
- Closing connections where appropriate.
- Resetting temporary UI state.
- Stopping progress indicators.

---

# 🧪 14. Practical Lab — Student Dashboard with Loading State

### Objective

Build a Promise-based student dashboard using Async/Await.

### HTML

```html
<div class="dashboard">

    <h1>Student Dashboard</h1>

    <button id="loadButton">
        Load Student
    </button>

    <p id="status">Ready</p>

    <div id="studentData"></div>

</div>
```

### JavaScript

```javascript
const loadButton = document.querySelector("#loadButton");

const status = document.querySelector("#status");

const studentData = document.querySelector("#studentData");

function fetchStudent() {

    return new Promise((resolve, reject) => {

        setTimeout(() => {

            resolve({

                name: "Aman",

                branch: "CSE",

                semester: 3,

                attendance: 88

            });

        }, 2000);

    });

}

async function loadStudent() {

    loadButton.disabled = true;

    status.textContent = "Loading student data...";

    try {

        const student = await fetchStudent();

        studentData.innerHTML = `

            <h2>${student.name}</h2>

            <p>Branch: ${student.branch}</p>

            <p>Semester: ${student.semester}</p>

            <p>Attendance: ${student.attendance}%</p>

        `;

        status.textContent = "Student loaded successfully";

    } catch (error) {

        status.textContent = "Unable to load student";

        console.error(error);

    } finally {

        loadButton.disabled = false;

    }

}

loadButton.addEventListener("click", loadStudent);
```

### Expected Behaviour

1. Click Load Student.
2. The button becomes disabled.
3. Loading status appears.
4. After approximately two seconds, student information appears.
5. The button becomes enabled again.

### Security Observation

This example uses `innerHTML` with values from a simulated local object.

For untrusted data received from external sources, do not directly interpolate values into HTML.

Prefer creating DOM elements and assigning untrusted text through `textContent`.

This avoids interpreting user-controlled content as HTML.

---

# 🧪 15. Practical Lab — Concurrent Student Data Loading

### Objective

Load three independent datasets concurrently.

```javascript
function fetchStudent() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve({
                name: "Aman",
                branch: "CSE"
            });

        }, 2000);

    });

}

function fetchCourses() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve([
                "DSA",
                "Operating Systems",
                "JavaScript"
            ]);

        }, 1500);

    });

}

function fetchAttendance() {

    return new Promise((resolve) => {

        setTimeout(() => {

            resolve(88);

        }, 1000);

    });

}

async function loadDashboard() {

    console.time("Dashboard Loading");

    try {

        const [student, courses, attendance] =
            await Promise.all([

                fetchStudent(),

                fetchCourses(),

                fetchAttendance()

            ]);

        console.log("Student:", student);

        console.log("Courses:", courses);

        console.log("Attendance:", attendance);

    } catch (error) {

        console.error(error);

    } finally {

        console.timeEnd("Dashboard Loading");

    }

}

loadDashboard();
```

### Expected Timing

The three operations take approximately:

| Operation | Delay |
|---|---:|
| Student | 2000 ms |
| Courses | 1500 ms |
| Attendance | 1000 ms |

Because they are initiated concurrently, total waiting time is approximately two seconds, plus overhead.

### Engineering Lesson

Concurrency is particularly useful when independent operations involve waiting for external resources.

---

# 🌐 16. Async/Await with Fetch API — Introduction

The Fetch API is commonly used to retrieve data from web servers.

It returns a Promise.

This makes it a natural fit for Async/Await.

### Basic Example

```javascript
async function loadUsers() {

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users"
        );

        const users = await response.json();

        console.log(users);

    } catch (error) {

        console.error(error);

    }

}

loadUsers();
```

### Understanding the Code

**Step 1**

```javascript
const response = await fetch(url);
```

The Fetch API sends the request and returns a Promise that fulfils with a Response object when a response becomes available.

**Step 2**

```javascript
const users = await response.json();
```

The body is read and parsed as JSON.

`response.json()` also returns a Promise.

**Step 3**

```javascript
console.log(users);
```

The parsed data becomes available.

### Important: HTTP Errors

Fetch does not automatically reject its Promise for HTTP error statuses such as:

- 404 Not Found.
- 401 Unauthorized.
- 500 Internal Server Error.

The Promise generally fulfils with a Response object.

Therefore, check `response.ok`.

### Correct Implementation

```javascript
async function loadUsers() {

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users"
        );

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        const users = await response.json();

        console.log(users);

    } catch (error) {

        console.error("Request failed:", error.message);

    }

}

loadUsers();
```

📌 We will study Fetch, HTTP, REST APIs, request methods, headers, and response handling in detail in Chapter 28.

---

# 🧠 17. Sequential vs Concurrent Execution — Detailed Comparison

This is one of the most important concepts in this chapter.

Consider three independent requests.

Each takes approximately two seconds.

### Sequential

```javascript
async function loadData() {

    const a = await fetchA();

    const b = await fetchB();

    const c = await fetchC();

    return [a, b, c];

}
```

Approximate total waiting time:

```text
2 + 2 + 2 = 6 seconds
```

### Concurrent

```javascript
async function loadData() {

    const [a, b, c] = await Promise.all([

        fetchA(),

        fetchB(),

        fetchC()

    ]);

    return [a, b, c];

}
```

Approximate total waiting time:

```text
Maximum of (2, 2, 2) = 2 seconds
```

### Comparison

| Factor | Sequential | Concurrent |
|---|---|---|
| Operation start | One after another | Independently initiated together |
| Dependency | Suitable for dependent tasks | Suitable for independent tasks |
| Total waiting | Often higher | Often lower |
| Error coordination | Straightforward | Requires coordination |
| Common technique | Multiple `await` statements | `Promise.all()` |

### Important Warning

Concurrent execution is not always the correct choice.

If operation B requires the result of operation A, you cannot safely start B without that result.

Correct dependency:

```javascript
const student = await getStudent();

const courses = await getCourses(student.id);
```

Independent operations:

```javascript
const [calendar, announcements] = await Promise.all([

    getCalendar(),

    getAnnouncements()

]);
```

---

# ⚠️ 18. Common Async/Await Mistakes

## Mistake 1 — Forgetting the async Keyword

Incorrect:

```javascript
function getData() {

    const result = await fetchData();

}
```

This is invalid because `await` is being used inside a normal function.

Correct:

```javascript
async function getData() {

    const result = await fetchData();

}
```

## Mistake 2 — Forgetting to Await a Promise

```javascript
async function getData() {

    const result = fetchData();

    console.log(result);

}
```

Here, `result` contains a Promise rather than its fulfilled value.

Correct:

```javascript
async function getData() {

    const result = await fetchData();

    console.log(result);

}
```

## Mistake 3 — Awaiting Independent Operations Sequentially

Less efficient:

```javascript
const a = await fetchA();

const b = await fetchB();

const c = await fetchC();
```

Better when independent:

```javascript
const [a, b, c] = await Promise.all([

    fetchA(),

    fetchB(),

    fetchC()

]);
```

## Mistake 4 — Forgetting Error Handling

Risky:

```javascript
async function loadData() {

    const result = await fetchData();

    console.log(result);

}
```

Better:

```javascript
async function loadData() {

    try {

        const result = await fetchData();

        console.log(result);

    } catch (error) {

        console.error(error);

    }

}
```

## Mistake 5 — Thinking Await Blocks the Entire Application

Incorrect understanding:

"`await` freezes JavaScript until the Promise finishes."

Correct understanding:

"`await` suspends the current async function while the JavaScript runtime can continue processing other work."

## Mistake 6 — Using forEach with Await Incorrectly

Consider:

```javascript
async function processStudents(students) {

    students.forEach(async (student) => {

        await saveStudent(student);

    });

    console.log("All students saved");

}
```

This does not wait for all the asynchronous callbacks to finish.

`forEach()` does not collect or await the Promises returned by its callback.

### Sequential Alternative

```javascript
async function processStudents(students) {

    for (const student of students) {

        await saveStudent(student);

    }

    console.log("All students saved");

}
```

### Concurrent Alternative

```javascript
async function processStudents(students) {

    await Promise.all(

        students.map((student) => {

            return saveStudent(student);

        })

    );

    console.log("All students saved");

}
```

Use sequential processing when order or dependencies matter.

Use concurrent processing when operations are independent and the system can safely handle them.

## Mistake 7 — Assuming Catch Handles Every Possible Failure

A `try...catch` block catches errors thrown within its execution scope, including rejected Promises that are awaited inside it.

It does not automatically catch errors from unrelated asynchronous callbacks that execute outside that scope.

Example:

```javascript
async function test() {

    try {

        setTimeout(() => {

            throw new Error("Timer error");

        }, 1000);

    } catch (error) {

        console.log("Caught:", error.message);

    }

}

test();
```

The `catch` block does not catch the timer callback's error.

The callback executes later, outside the original `try` block's synchronous execution.

---

# 🏢 19. Hypothetical Industry Reality Check

## Scenario: A Student Dashboard Takes Too Long to Load

**Context:** Imagine a university application that retrieves profile, attendance, course, and examination data.

### 🔴 Production Problem

The dashboard takes approximately eight seconds to load.

Users complain that it feels slow.

### 🔍 Root Cause

The developer wrote:

```javascript
async function loadDashboard() {

    const profile = await fetchProfile();

    const attendance = await fetchAttendance();

    const courses = await fetchCourses();

    const results = await fetchResults();

    return {
        profile,
        attendance,
        courses,
        results
    };

}
```

All four operations are independent.

But the implementation waits for each one before starting the next.

Suppose each request takes approximately two seconds.

Total waiting time:

```text
2 + 2 + 2 + 2 = 8 seconds
```

### 🟢 Engineering Solution

Start independent operations concurrently.

```javascript
async function loadDashboard() {

    const [

        profile,

        attendance,

        courses,

        results

    ] = await Promise.all([

        fetchProfile(),

        fetchAttendance(),

        fetchCourses(),

        fetchResults()

    ]);

    return {

        profile,

        attendance,

        courses,

        results

    };

}
```

Approximate total waiting time:

```text
Maximum of the four request durations
```

If each takes two seconds, the dashboard can receive all results in approximately two seconds, plus overhead.

### 🧪 Testing Strategy

1. Measure the original implementation.
2. Record individual request durations.
3. Identify dependencies.
4. Separate independent from dependent operations.
5. Implement concurrent execution where safe.
6. Measure the improved implementation.
7. Test failure scenarios.
8. Confirm that the returned data is correct.

### ⚖️ Trade-Offs

| Decision | Advantage | Risk |
|---|---|---|
| Sequential execution | Clear dependency order | Unnecessary waiting |
| Concurrent execution | Reduced total waiting | More simultaneous requests |
| Promise.all() | Simple coordination | One rejection rejects the combined Promise |
| Promise.allSettled() | Supports partial results | Requires handling individual outcomes |

### 💼 Career Connection

This skill is useful in:

- Frontend performance optimization.
- API integration.
- Backend orchestration.
- Full-stack development.
- Mobile application development.
- Distributed application design.

**Engineering lesson:** Performance optimization begins by understanding dependencies. Parallelizing everything without understanding those dependencies can introduce bugs.

---

# 🎓 20. AKTU Examination Preparation

## Important Definitions

### Q1. What is an async function?

An async function is a function declared using the `async` keyword. It always returns a Promise.

### Q2. What is the await keyword?

`await` suspends the execution of the surrounding async function until the awaited Promise settles.

### Q3. What is the purpose of try...catch?

It handles exceptions and rejected awaited Promises, allowing the program to recover from failures.

### Q4. What is finally?

The `finally` block executes after the `try` and optional `catch` blocks, regardless of whether an error occurred.

### Q5. What is concurrent execution?

Concurrent execution allows multiple independent operations to make progress during overlapping periods.

### Q6. Does Async/Await replace Promises?

No. Async/Await is syntax built on top of Promises.

## Important Long-Answer Questions

1. Explain Async/Await in JavaScript with examples.
2. Explain the working of the `async` keyword.
3. Explain the `await` keyword with a suitable program.
4. Differentiate between Promise chaining and Async/Await.
5. Explain error handling using `try...catch...finally`.
6. Differentiate between sequential and concurrent execution.
7. Explain the use of Promise.all() with Async/Await.
8. Explain how Async/Await improves code readability.
9. Explain common errors in asynchronous programming.
10. Explain the use of Async/Await with Fetch API.

---

# 💼 21. Technical Interview Questions

### Q1. What does an async function return?

A Promise.

### Q2. Can we use await outside an async function?

In traditional scripts, `await` must be inside an async function. JavaScript modules also support top-level await.

### Q3. Does await block the main thread?

No. It suspends the surrounding async function while allowing other work to proceed.

### Q4. What happens when an awaited Promise rejects?

The rejection reason is thrown at the `await` expression and can be handled using `try...catch`.

### Q5. What is the difference between Promise chaining and Async/Await?

Promise chaining uses `.then()` and `.catch()`. Async/Await provides syntax that makes Promise-based workflows look more sequential.

### Q6. What is the difference between sequential and concurrent execution?

Sequential execution waits for each operation before starting the next. Concurrent execution initiates independent operations so they can progress during overlapping periods.

### Q7. Why is Promise.all() useful?

It coordinates multiple independent Promises and provides their results when all fulfil.

### Q8. Why does forEach not wait for async callbacks?

Because `forEach()` does not collect or await the Promises returned by its callback.

### Q9. What is the purpose of finally?

It provides a place for cleanup that should happen whether an operation succeeds or fails.

### Q10. What is top-level await?

It allows `await` directly at the top level of an ECMAScript module without wrapping the code in an async function.

---

# 🧪 22. Knowledge Check — Predict Before Executing

Do not execute these programs immediately. First predict the output.

## Challenge 1 — Async Function

```javascript
async function test() {

    return 50;

}

console.log(test());
```

❓ What does `console.log()` display?

## Challenge 2 — Await

```javascript
async function calculate() {

    const a = await Promise.resolve(10);

    const b = await Promise.resolve(20);

    return a + b;

}

calculate().then(console.log);
```

❓ What is the output?

## Challenge 3 — Execution Order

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

❓ Predict the exact output order.

## Challenge 4 — Error Handling

```javascript
async function test() {

    try {

        await Promise.reject(
            new Error("Failed")
        );

        console.log("Success");

    } catch (error) {

        console.log(error.message);

    } finally {

        console.log("Finished");

    }

}

test();
```

❓ Which statements execute?

## Challenge 5 — Concurrent Execution

```javascript
async function test() {

    const [a, b, c] = await Promise.all([

        Promise.resolve(10),

        Promise.resolve(20),

        Promise.resolve(30)

    ]);

    console.log(a + b + c);

}

test();
```

❓ What is the output?

## Challenge 6 — forEach Problem

```javascript
async function test() {

    [1, 2, 3].forEach(async (number) => {

        await Promise.resolve();

        console.log(number);

    });

    console.log("Finished");

}

test();
```

❓ Will `"Finished"` appear before or after all three numbers?

## Challenge 7 — Sequential vs Concurrent

Suppose:

- `fetchA()` takes 2 seconds.
- `fetchB()` takes 3 seconds.
- `fetchC()` takes 1 second.

❓ Approximately how long will each approach take?

**A. Sequential:**

```javascript
const a = await fetchA();

const b = await fetchB();

const c = await fetchC();
```

**B. Concurrent:**

```javascript
const [a, b, c] = await Promise.all([

    fetchA(),

    fetchB(),

    fetchC()

]);
```

Explain your answer.

---

# 🏗️ 23. Internship Engineering Assignment

## Project: Async Student Management Dashboard

Build a student dashboard using Async/Await.

### Required Features

| Feature | Concept |
|---|---|
| Retrieve student profile | Async/Await |
| Retrieve courses | Promise |
| Retrieve attendance | Promise |
| Retrieve examination results | Promise |
| Handle failures | try...catch |
| Cleanup loading state | finally |
| Load independent data | Promise.all |
| Support partial results | Promise.allSettled |
| Retrieve real API data | Fetch API |

### Suggested Folder Structure

```text
async-student-dashboard/
│
├── index.html
├── style.css
│
└── js/
    ├── main.js
    ├── api.js
    ├── student.js
    └── dashboard.js
```

### Engineering Requirements

1. Create async functions for data retrieval.
2. Return Promises from asynchronous operations.
3. Use `await` correctly.
4. Separate independent operations from dependent operations.
5. Use `Promise.all()` for required independent data.
6. Handle errors using `try...catch`.
7. Use `finally` to restore UI state.
8. Display loading and error messages.
9. Test successful and failed requests.
10. Avoid unsafe HTML insertion of untrusted data.

### Testing Checklist

- [ ] Dashboard loads correctly.
- [ ] Independent requests execute concurrently.
- [ ] Dependent requests execute in the correct order.
- [ ] Rejected Promises are handled.
- [ ] Loading indicators are removed.
- [ ] The interface remains responsive.
- [ ] Partial failures are handled appropriately.
- [ ] No unhandled Promise rejections occur.

---

# 📋 24. Chapter 26 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Explain async functions.
- [ ] Explain why async functions return Promises.
- [ ] Use `async` with declarations and arrow functions.
- [ ] Explain `await`.
- [ ] Understand what happens when an awaited Promise fulfils.
- [ ] Understand what happens when an awaited Promise rejects.
- [ ] Use `try...catch`.
- [ ] Use `finally`.
- [ ] Write sequential asynchronous workflows.
- [ ] Write concurrent workflows using `Promise.all()`.
- [ ] Use Promise combinators with Async/Await.
- [ ] Explain the forEach and async callback problem.
- [ ] Integrate Async/Await with Fetch API.
- [ ] Distinguish between asynchronous execution and blocking execution.
- [ ] Explain top-level await.

---

# 🎯 25. Final Learning Outcome

After completing Chapter 26, you should be able to write readable, maintainable asynchronous JavaScript.

You should understand:

- Async functions.
- Await expressions.
- Promise integration.
- Sequential execution.
- Concurrent execution.
- Error handling.
- Resource cleanup.
- Async/Await with Fetch API.
- Common asynchronous programming mistakes.

### Connection to the Next Chapter

# 📘 Chapter 27 — Event Loop, Call Stack & Task Queues

Now that you understand callbacks, Promises, and Async/Await, we are ready to study the mechanism behind their execution.

Topics:

- JavaScript execution model.
- Call Stack.
- Heap.
- Browser and Node.js runtime.
- Event Loop.
- Synchronous execution.
- Task Queue (Macrotask Queue).
- Microtask Queue.
- Promise scheduling.
- Timer scheduling.
- Execution-order prediction.
- Browser responsiveness.

🚀 **Today's engineering lesson:**

> Writing asynchronous code is not just about using `await`. Good engineering means understanding dependencies, coordinating independent operations, handling failures, and keeping applications responsive.
