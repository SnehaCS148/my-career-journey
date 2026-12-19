# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🛠️ CHAPTER 18 — ERROR HANDLING & DEBUGGING

> 🎯 **Internship Day 18:** Learning to identify, understand, handle and debug JavaScript errors like a professional software developer.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand what errors are.
- Differentiate between syntax, runtime and logical errors.
- Understand JavaScript error objects.
- Use `try`, `catch` and `finally`.
- Use `throw` to generate custom errors.
- Create custom error classes.
- Understand error propagation.
- Understand stack traces.
- Debug JavaScript using console tools.
- Use breakpoints in VS Code and browser DevTools.
- Debug Node.js applications.
- Identify common JavaScript bugs.
- Write safer and more reliable programs.
- Test error-handling behaviour.

💡 **Engineering objective:** Build the ability to diagnose failures instead of randomly changing code until it works.

---

# 🧠 PART 1 — UNDERSTANDING ERRORS

# 2. What Is an Error?

Imagine you are developing a student management application.

A student enters their marks:

```javascript
const marks = 95;

console.log(marks);
```

Everything works correctly.

But now imagine the application contains:

```javascript
const marks = 95;

console.log(mark);
```

What happens?

JavaScript reports an error because `mark` was never declared.

This is an error.

### 📖 Definition

An error is a problem that prevents a program or a particular operation from behaving as intended.

Errors can occur because of:

- Incorrect syntax.
- Invalid operations.
- Missing variables.
- Unexpected input.
- Failed network requests.
- Incorrect assumptions.
- Programming mistakes.

### Real-World Analogy

Imagine a student filling out a university admission form.

| Situation | Software Equivalent |
|---|---|
| Student enters an invalid roll number | Invalid input |
| Required document is missing | Missing data |
| Admission server is unavailable | Network error |
| Application calculates fees incorrectly | Logical error |
| Application crashes unexpectedly | Runtime failure |

The developer's responsibility is to identify what went wrong and handle it appropriately.

---

# 3. What Is Debugging?

### 📖 Definition

Debugging is the systematic process of identifying, reproducing, analyzing and fixing defects in software.

In simple words:

🐛 Bug = Problem in the program.

🔍 Debugging = Finding why the problem happened.

🛠️ Fix = Correcting the root cause.

### Professional Debugging Workflow

```text
       Problem Reported
              |
              v
       Reproduce the Bug
              |
              v
       Collect Evidence
              |
              v
       Identify Root Cause
              |
              v
       Implement Fix
              |
              v
       Test the Fix
              |
              v
       Verify No Regression
              |
              v
        Close the Bug
```

### Important

A developer should not immediately modify code after seeing an error.

First understand:

1. What happened?
2. What was expected?
3. What actually happened?
4. Under which conditions does it happen?
5. What is the root cause?
6. How can we verify the fix?

---

# 4. Three Major Categories of Programming Errors

JavaScript developers commonly encounter three broad categories.

## A. Syntax Errors

A syntax error occurs when code violates JavaScript's grammar rules.

Example:

```javascript
console.log("Hello World"
```

The closing parenthesis is missing.

JavaScript cannot correctly parse this statement.

Another example:

```javascript
const = 10;
```

This declaration is invalid.

### Characteristics

- Usually detected during parsing or compilation.
- Program code cannot execute normally when a syntax error prevents parsing.
- Correct syntax is required.

Example:

```javascript
console.log("Hello");

console.log("Welcome");
```

Correct version:

```text
Hello
Welcome
```

## B. Runtime Errors

A runtime error occurs while the program is executing.

Example:

```javascript
const student = undefined;

console.log(student.name);
```

Output:

```text
TypeError
```

Why?

Because JavaScript cannot access the `name` property of `undefined`.

Another example:

```javascript
console.log(x);
```

If `x` has not been declared, JavaScript throws a `ReferenceError`.

### Characteristics

- Code can parse successfully.
- The error occurs during execution.
- It may interrupt the current operation.

## C. Logical Errors

A logical error occurs when the program executes but produces an incorrect result.

Example:

```javascript
const length = 10;

const width = 5;

const area = length + width;

console.log(area);
```

Output:

```text
15
```

But the correct rectangle area is:

```text
10 × 5 = 50
```

The program executes without throwing an error.

The formula is simply incorrect.

### Comparison Table

| Error Type | Meaning | Example |
|---|---|---|
| Syntax Error | Invalid JavaScript grammar | Missing `)` |
| Runtime Error | Failure during execution | Accessing property of `undefined` |
| Logical Error | Incorrect program logic | Using `+` instead of `*` |

### 🧠 Remember

A program can execute without errors and still be incorrect.

That is why testing and logical verification are essential.

---

# ⚙️ PART 2 — JAVASCRIPT ERROR OBJECTS

# 5. What Is an Error Object?

JavaScript provides the built-in `Error` object to represent errors.

### Syntax

```javascript
const error = new Error("Something went wrong");
```

Example:

```javascript
const error = new Error("Invalid student data");

console.log(error.name);

console.log(error.message);
```

Output:

```text
Error
Invalid student data
```

### Important Properties

| Property | Purpose |
|---|---|
| `name` | Error type/name |
| `message` | Description of the error |
| `stack` | Stack trace, where supported |

Example:

```javascript
const error = new Error("Invalid marks");

console.log(error.name);

console.log(error.message);

console.log(error.stack);
```

The exact stack-trace format depends on the JavaScript runtime.

---

# 6. Common Built-in JavaScript Errors

JavaScript provides several built-in error types.

## A. SyntaxError

Occurs when JavaScript encounters invalid syntax.

```javascript
JSON.parse("{name: Aman}");
```

This JSON is invalid because property names and string values must use double quotes.

The operation throws a `SyntaxError`.

Correct version:

```javascript
JSON.parse('{"name":"Aman"}');
```

## B. ReferenceError

Occurs when code accesses a variable that cannot be resolved.

```javascript
console.log(studentName);
```

If `studentName` is not declared, JavaScript throws a `ReferenceError`.

## C. TypeError

Occurs when an operation is invalid for the given value.

```javascript
const student = null;

console.log(student.name);
```

This throws a `TypeError`.

Another example:

```javascript
const name = "Aman";

name();
```

A string is not callable.

## D. RangeError

Occurs when a value is outside the permitted range for an operation.

Example:

```javascript
const numbers = new Array(-5);
```

A negative array length is invalid.

This throws a `RangeError`.

## E. URIError

Occurs when a URI-related encoding or decoding operation receives invalid input.

Example:

```javascript
decodeURIComponent("%");
```

This throws a `URIError` because the encoded sequence is incomplete.

### Quick Revision

| Error | Example |
|---|---|
| SyntaxError | Invalid JSON parsing |
| ReferenceError | Undeclared variable |
| TypeError | Calling a non-function |
| RangeError | Invalid array length |
| URIError | Invalid URI decoding |

---

# 🧪 PART 3 — TRY AND CATCH

# 7. Why Do We Need Error Handling?

Imagine your application reads data from an external API.

Sometimes the API may return invalid data.

Sometimes the network may fail.

Sometimes a response may not contain the expected property.

Without suitable error handling, an unexpected exception can interrupt the operation.

JavaScript provides:

```javascript
try
catch
```

These statements allow us to handle exceptions.

---

# 8. Understanding try

The `try` block contains code that may throw an exception.

Syntax:

```javascript
try {

    // Code that may throw an error

}
```

Example:

```javascript
try {

    console.log("Starting application");

    const result = 10 / 2;

    console.log(result);

}
```

This example does not contain a `catch` block and is incomplete as an ordinary `try` statement.

A `try` statement must be followed by at least one of:

- `catch`
- `finally`

---

# 9. Understanding catch

The `catch` block handles an exception thrown from the associated `try` block.

Syntax:

```javascript
try {

    // Risky operation

} catch (error) {

    // Handle error

}
```

Example:

```javascript
try {

    const student = null;

    console.log(student.name);

} catch (error) {

    console.log("An error occurred.");

}
```

Output:

```text
An error occurred.
```

### Understanding Execution

1. JavaScript enters `try`.
2. Creates `student`.
3. Attempts to access `student.name`.
4. A `TypeError` occurs.
5. Remaining statements in that `try` block are skipped.
6. Execution moves to `catch`.
7. The error is handled.

### Important

`catch` prevents the exception from escaping this `try` statement when the handler itself completes normally.

It does not automatically repair the underlying problem.

---

# 10. Understanding the Error Parameter

The `catch` block receives the thrown value.

Conventionally, developers call it `error` or `err`.

Example:

```javascript
try {

    const student = null;

    console.log(student.name);

} catch (error) {

    console.log(error.name);

    console.log(error.message);

}
```

Output will contain information similar to:

```text
TypeError

Cannot read properties of null (reading 'name')
```

The exact message may vary by JavaScript runtime.

### Better Error Handling

Instead of hiding the error:

```javascript
catch (error) {

    console.log("Something went wrong");

}
```

Capture useful diagnostic information:

```javascript
catch (error) {

    console.error("Student processing failed:", error);

}
```

In production, error information should be logged through an appropriate logging system, without exposing sensitive details to users.

---

# 11. Understanding finally

The `finally` block executes when control leaves the associated `try`/`catch` statement, including when an exception is thrown.

Syntax:

```javascript
try {

    // Risky operation

} catch (error) {

    // Handle error

} finally {

    // Cleanup operation

}
```

Example:

```javascript
try {

    console.log("Processing student data");

    throw new Error("Database unavailable");

} catch (error) {

    console.log(error.message);

} finally {

    console.log("Operation finished");

}
```

Output:

```text
Processing student data

Database unavailable

Operation finished
```

### Why Is finally Useful?

It is commonly used for cleanup operations.

Examples:

- Closing resources.
- Releasing locks.
- Resetting loading indicators.
- Restoring application state.
- Cleaning up temporary resources.

### Example — Loading State

```javascript
let loading = true;

try {

    console.log("Fetching student records");

    throw new Error("Network unavailable");

} catch (error) {

    console.error(error.message);

} finally {

    loading = false;

    console.log("Loading:", loading);

}
```

Output:

```text
Fetching student records

Network unavailable

Loading: false
```

### Important Behaviour

A `finally` block executes even when:

- No exception occurs.
- An exception occurs and is caught.
- An exception is not caught by the associated `catch`.
- A `return` statement is executed inside `try` or `catch`.

However, control-flow statements such as `return` or `throw` inside `finally` can override an earlier return or exception.

Avoid using `return` or `throw` in `finally` unless you deliberately intend that behaviour.

---

# 12. Complete try-catch-finally Example

```javascript
function calculateAverage(total, subjects) {

    try {

        if (subjects === 0) {

            throw new Error("Subject count cannot be zero");

        }

        return total / subjects;

    } catch (error) {

        console.error("Calculation failed:", error.message);

        return null;

    } finally {

        console.log("Calculation process completed");

    }

}

console.log(calculateAverage(450, 5));

console.log(calculateAverage(450, 0));
```

Output:

```text
Calculation process completed
90

Calculation failed: Subject count cannot be zero
Calculation process completed
null
```

### Important Observation

The `finally` block runs even when the function returns from the `try` or `catch` block.

---

# ⚡ PART 4 — THROW STATEMENT

# 13. What Is throw?

Sometimes JavaScript does not automatically detect that a value is invalid for your application.

For example:

```javascript
const marks = -10;
```

JavaScript accepts this number.

But negative examination marks may be invalid according to your application's business rules.

We can explicitly throw an error.

### Syntax

```javascript
throw new Error("Error message");
```

Example:

```javascript
const marks = -10;

if (marks < 0) {

    throw new Error("Marks cannot be negative");

}
```

This generates an exception.

### Understanding

`throw` immediately transfers control to the nearest applicable exception handler.

If no matching handler exists, the exception propagates outward and may terminate the current operation.

---

# 14. throw with try-catch

```javascript
try {

    const marks = -10;

    if (marks < 0) {

        throw new Error("Invalid marks");

    }

    console.log("Marks accepted");

} catch (error) {

    console.log(error.message);

}
```

Output:

```text
Invalid marks
```

### Execution Flow

```text
        try block
            |
            v
      Check marks
            |
            v
       marks < 0?
            |
           Yes
            |
            v
       throw Error
            |
            v
       catch block
            |
            v
     Print error message
```

---

# 15. Throwing Different Error Types

You can throw built-in error objects.

Example:

```javascript
function calculateAge(age) {

    if (typeof age !== "number") {

        throw new TypeError("Age must be a number");

    }

    if (age < 0) {

        throw new RangeError("Age cannot be negative");

    }

    return age;

}
```

Testing:

```javascript
try {

    console.log(calculateAge(-5));

} catch (error) {

    console.log(error.name);

    console.log(error.message);

}
```

Output:

```text
RangeError

Age cannot be negative
```

### Engineering Practice

Use meaningful error types and messages.

A good error should communicate:

- What operation failed.
- Why it failed.
- Which input or condition caused it, when appropriate.

Do not expose passwords, authentication tokens, personal information or other secrets in error messages.

---

# 🧱 PART 5 — CUSTOM ERROR CLASSES

# 16. Why Create Custom Errors?

Consider a student management system.

It can encounter several different business errors:

- Invalid marks.
- Invalid roll number.
- Student not found.
- Duplicate registration.
- Invalid department.

Using only generic `Error` objects may make error classification harder.

We can create custom error classes.

---

# 17. Creating a Custom Error

```javascript
class ValidationError extends Error {

    constructor(message) {

        super(message);

        this.name = "ValidationError";

    }

}
```

### Understanding the Code

```javascript
class ValidationError extends Error
```

Creates a new error type that inherits from the built-in `Error` class.

```javascript
super(message);
```

Calls the parent `Error` constructor.

```javascript
this.name = "ValidationError";
```

Assigns a meaningful error name.

### Using the Custom Error

```javascript
function validateMarks(marks) {

    if (marks < 0 || marks > 100) {

        throw new ValidationError(
            "Marks must be between 0 and 100"
        );

    }

    return true;

}

try {

    validateMarks(150);

} catch (error) {

    console.log(error.name);

    console.log(error.message);

}
```

Output:

```text
ValidationError

Marks must be between 0 and 100
```

---

# 18. Multiple Custom Error Types

Let's create a more realistic validation system.

```javascript
class ValidationError extends Error {

    constructor(message) {

        super(message);

        this.name = "ValidationError";

    }

}

class StudentNotFoundError extends Error {

    constructor(message) {

        super(message);

        this.name = "StudentNotFoundError";

    }

}
```

Now:

```javascript
function findStudent(id) {

    if (typeof id !== "number") {

        throw new ValidationError(
            "Student ID must be numeric"
        );

    }

    const student = null;

    if (!student) {

        throw new StudentNotFoundError(
            "Student record not found"
        );

    }

    return student;

}
```

Handling:

```javascript
try {

    findStudent(101);

} catch (error) {

    if (error instanceof ValidationError) {

        console.log("Input validation failed");

    } else if (error instanceof StudentNotFoundError) {

        console.log("Student does not exist");

    } else {

        console.error("Unexpected error:", error);

    }

}
```

### Why Is This Better?

Different error categories can receive different handling strategies.

For example:

| Error | Possible Handling |
|---|---|
| ValidationError | Ask user to correct input |
| StudentNotFoundError | Show not-found message |
| Network error | Offer retry |
| Unexpected error | Log diagnostic information |

---

# 🔗 PART 6 — ERROR PROPAGATION

# 19. What Is Error Propagation?

Imagine one function calls another function.

The second function encounters an error.

If it does not handle the error, the exception can propagate to the calling function.

### Example

```javascript
function calculate() {

    throw new Error("Calculation failed");

}

function processStudent() {

    calculate();

}

function main() {

    try {

        processStudent();

    } catch (error) {

        console.log(error.message);

    }

}

main();
```

Output:

```text
Calculation failed
```

### Understanding

```text
main()
   |
   v
processStudent()
   |
   v
calculate()
   |
   v
throw Error
   |
   v
No local catch
   |
   v
Propagates to main()
   |
   v
Error handled
```

This process is called error propagation.

---

# 20. Understanding the Nearest Catch Handler

Consider:

```javascript
function first() {

    throw new Error("Something failed");

}

function second() {

    try {

        first();

    } catch (error) {

        console.log("Handled inside second");

    }

}

second();
```

Output:

```text
Handled inside second
```

The exception is handled inside `second()`.

It does not propagate further because the exception was successfully caught.

### Important

An exception travels through the call stack until:

- A suitable handler catches it.
- Or it remains uncaught.

---

# 21. Re-Throwing Errors

Sometimes a function should log an error but allow a higher-level function to decide how to handle it.

Example:

```javascript
function readStudent() {

    try {

        throw new Error("Student database failed");

    } catch (error) {

        console.error("Database operation failed");

        throw error;

    }

}

try {

    readStudent();

} catch (error) {

    console.log("Main handler:", error.message);

}
```

Output:

```text
Database operation failed

Main handler: Student database failed
```

The error is caught locally and then thrown again.

### Why Is This Useful?

Lower-level functions can add context, while higher-level application components decide the final response.

Avoid logging the same error repeatedly at every layer. That creates noisy logs.

---

# 🔍 PART 7 — STACK TRACE

# 22. What Is a Stack Trace?

A stack trace is diagnostic information describing the sequence of function calls associated with an error.

Example:

```javascript
function third() {

    throw new Error("Unexpected failure");

}

function second() {

    third();

}

function first() {

    second();

}

first();
```

The runtime reports an error and a stack trace.

The trace generally shows where the exception occurred and the calling functions that led to it.

### Conceptual Call Stack

```text
first()
   |
   v
second()
   |
   v
third()
   |
   v
Error thrown
```

### Why Is Stack Trace Important?

It helps developers identify:

- Where the error originated.
- Which functions were involved.
- How execution reached the failing operation.
- Which source locations need inspection.

### Inspecting Stack Trace

```javascript
try {

    throw new Error("Testing stack trace");

} catch (error) {

    console.log(error.stack);

}
```

The exact stack format varies by runtime and environment.

### Engineering Tip

When reporting bugs, include useful stack traces and reproduction steps, but remove sensitive data before sharing logs publicly.

---

# 🧰 PART 8 — DEBUGGING TECHNIQUES

# 23. What Is Console Debugging?

Console debugging means using console methods to inspect application execution.

JavaScript provides several useful methods.

### console.log()

```javascript
const marks = 90;

console.log(marks);
```

Prints general information.

### console.error()

```javascript
console.error("Database connection failed");
```

Displays error-level information.

### console.warn()

```javascript
console.warn("Marks are close to the passing threshold");
```

Displays warning information.

### console.table()

```javascript
const students = [

    { name: "Aman", marks: 90 },

    { name: "Rahul", marks: 85 },

    { name: "Sneha", marks: 95 }

];

console.table(students);
```

Displays tabular data in supported consoles.

### console.dir()

```javascript
const student = {

    name: "Aman",

    marks: 90

};

console.dir(student);
```

Displays an object's properties in an inspectable format in supported consoles.

### console.assert()

```javascript
const marks = 90;

console.assert(marks <= 100, "Marks cannot exceed 100");
```

Reports an assertion failure if the condition is false.

---

# 24. Debugging with console.log()

Suppose the following program produces an incorrect result.

```javascript
function calculateTotal(marks) {

    let total = 0;

    for (let i = 0; i < marks.length; i++) {

        total = marks[i];

    }

    return total;

}

console.log(
    calculateTotal([80, 90, 70])
);
```

Expected:

```text
240
```

Actual:

```text
70
```

### How Do We Debug It?

First inspect the loop.

```javascript
for (let i = 0; i < marks.length; i++) {

    console.log("Current index:", i);

    console.log("Current marks:", marks[i]);

    total = marks[i];

    console.log("Current total:", total);

}
```

We discover that `total` is overwritten during every iteration.

### Root Cause

Incorrect assignment:

```javascript
total = marks[i];
```

### Fix

```javascript
total += marks[i];
```

Complete corrected program:

```javascript
function calculateTotal(marks) {

    let total = 0;

    for (let i = 0; i < marks.length; i++) {

        total += marks[i];

    }

    return total;

}

console.log(
    calculateTotal([80, 90, 70])
);
```

Output:

```text
240
```

### Lesson

Do not randomly change code.

Use debugging evidence to identify the incorrect operation.

---

# 25. The debugger Statement

JavaScript provides a special statement:

```javascript
debugger;
```

When developer tools are open and debugging is enabled, execution pauses at this statement.

Example:

```javascript
function calculateTotal(marks) {

    let total = 0;

    debugger;

    for (let i = 0; i < marks.length; i++) {

        total += marks[i];

    }

    return total;

}

calculateTotal([80, 90, 70]);
```

When execution reaches `debugger`, you can inspect:

- Variables.
- Current execution position.
- Call stack.
- Scope.
- Expressions.

### Important

If debugging tools are not attached or active, the statement may have no visible effect.

Remove unnecessary `debugger` statements before production deployment.

---

# 🖥️ PART 9 — DEBUGGING WITH VS CODE

# 26. VS Code Debugging

Since you use VS Code for development, learning its debugger is important.

You can debug JavaScript without inserting dozens of `console.log()` statements.

### Step 1 — Create a File

Create:

```text
debug-demo.js
```

Add:

```javascript
function calculateTotal(marks) {

    let total = 0;

    for (let i = 0; i < marks.length; i++) {

        total += marks[i];

    }

    return total;

}

const result = calculateTotal([80, 90, 70]);

console.log(result);
```

### Step 2 — Open the Debugger

Open the Run and Debug panel in VS Code.

Shortcut:

```text
Ctrl + Shift + D
```

### Step 3 — Set a Breakpoint

Click the left margin beside:

```javascript
total += marks[i];
```

A breakpoint appears.

### Step 4 — Start Debugging

Start the JavaScript debugging session using the available Run and Debug configuration.

For supported Node.js environments, VS Code can debug the current JavaScript file.

### Step 5 — Inspect Variables

When execution pauses, inspect:

```javascript
total
i
marks
```

### Step 6 — Step Controls

| Action | Purpose |
|---|---|
| Continue | Resume execution |
| Step Over | Execute current line without entering called functions |
| Step Into | Enter a function call |
| Step Out | Finish current function and return to caller |
| Restart | Restart debugging |
| Stop | Stop debugging |

### Step 7 — Watch Expressions

Add expressions such as:

```javascript
total

marks[i]

i < marks.length
```

The debugger evaluates them while execution is paused.

### Professional Tip

Breakpoints are especially useful when:

- A variable unexpectedly changes.
- A loop behaves incorrectly.
- A function returns the wrong value.
- A condition is not behaving as expected.
- Multiple functions are involved.

---

# 🌐 PART 10 — BROWSER DEVTOOLS DEBUGGING

# 27. What Are Browser Developer Tools?

Modern browsers provide developer tools for inspecting and debugging web applications.

In Chromium-based browsers:

```text
F12
```

or:

```text
Ctrl + Shift + I
```

### Important Panels

| Panel | Purpose |
|---|---|
| Console | Inspect logs and errors |
| Sources | Inspect and debug JavaScript |
| Network | Inspect HTTP requests |
| Elements | Inspect DOM |
| Application | Inspect browser storage and related resources |
| Performance | Analyze execution performance |

### Debugging JavaScript in Browser

1. Open the browser.
2. Open Developer Tools.
3. Navigate to Sources.
4. Locate the JavaScript file.
5. Set a breakpoint.
6. Trigger the relevant operation.
7. Inspect variables and execution flow.

### Network Debugging

Suppose your application calls an API.

The request fails.

Open Network and inspect:

- Request URL.
- HTTP method.
- Status code.
- Request payload.
- Response body.
- Timing.
- Network error information.

This helps distinguish application errors from server or connectivity failures.

---

# 🧪 PART 11 — ERROR HANDLING IN REAL APPLICATIONS

# 28. Input Validation

Never assume that user input is valid.

Example:

```javascript
function registerStudent(name, marks) {

    if (typeof name !== "string" || name.trim() === "") {

        throw new Error("Invalid student name");

    }

    if (typeof marks !== "number" || !Number.isFinite(marks)) {

        throw new Error("Marks must be a finite number");

    }

    if (marks < 0 || marks > 100) {

        throw new Error("Marks must be between 0 and 100");

    }

    return {

        name: name.trim(),

        marks

    };

}
```

Testing:

```javascript
try {

    const student = registerStudent("Aman", 90);

    console.log(student);

} catch (error) {

    console.error(error.message);

}
```

Output:

```javascript
{
    name: "Aman",
    marks: 90
}
```

Invalid input:

```javascript
try {

    registerStudent("Aman", 150);

} catch (error) {

    console.error(error.message);

}
```

Output:

```text
Marks must be between 0 and 100
```

### Important

Input validation and exception handling are related but different.

- Validation determines whether input satisfies application rules.
- Exception handling determines how exceptional conditions are handled.

Expected invalid user input does not always need to be represented as an exception. The right approach depends on the application design.

---

# 29. JSON Parsing Errors

JSON is commonly used for communication between frontend and backend applications.

Example:

```javascript
const data = '{"name":"Aman","marks":90}';

const student = JSON.parse(data);

console.log(student.name);
```

Output:

```text
Aman
```

But invalid JSON causes an exception.

```javascript
const data = "{name:Aman}";

const student = JSON.parse(data);
```

This throws a `SyntaxError`.

### Safe Parsing

```javascript
function parseStudentData(jsonData) {

    try {

        return JSON.parse(jsonData);

    } catch (error) {

        console.error("Invalid JSON:", error.message);

        return null;

    }

}

const student = parseStudentData(
    '{"name":"Aman","marks":90}'
);

console.log(student);
```

### Important Engineering Consideration

Returning `null` is only one possible design.

For larger applications, it may be better to:

- Return a structured result.
- Throw a meaningful custom error.
- Pass the error to a higher-level handler.

Choose a consistent error-handling contract.

---

# 30. Asynchronous Error Handling Preview

JavaScript applications frequently perform asynchronous operations.

Examples:

- API requests.
- File operations.
- Database communication.
- Timers.
- Background tasks.

A normal synchronous `try-catch` does not automatically catch an exception that occurs later in an unrelated asynchronous callback.

Example:

```javascript
try {

    setTimeout(() => {

        throw new Error("Async failure");

    }, 1000);

} catch (error) {

    console.log("Caught:", error.message);

}
```

The `catch` block does not catch this later timer callback exception.

Why?

The callback executes later, after the original synchronous `try` block has completed.

### Handling Errors Inside the Callback

```javascript
setTimeout(() => {

    try {

        throw new Error("Async failure");

    } catch (error) {

        console.error(error.message);

    }

}, 1000);
```

This catches the error inside the callback.

### Promise Preview

Promises provide another mechanism for asynchronous error handling.

```javascript
Promise.reject(
    new Error("Request failed")
)
.catch(error => {

    console.error(error.message);

});
```

Output:

```text
Request failed
```

### Async/Await Preview

```javascript
async function loadData() {

    try {

        throw new Error("Data loading failed");

    } catch (error) {

        console.error(error.message);

    }

}

loadData();
```

This is a key pattern for handling exceptions from asynchronous operations inside `async` functions.

We will explore Promises and async/await in detail in Chapters 25 and 26.

---

# 🏢 PART 12 — HYPOTHETICAL INDUSTRY REALITY CHECK

# 31. Scenario: University Result Management System

Imagine a company develops an online university examination platform.

Students use it to view their examination results.

The application receives data from a backend API.

### 🚨 Production Problem

Some students report that their result page crashes.

Other students can access their results normally.

### Expected Behaviour

- Valid results should display.
- Missing results should show a helpful message.
- Network failures should not crash the entire interface.
- Unexpected errors should be recorded for debugging.

### Possible Root Cause

The frontend assumes that every API response contains a valid student object.

Example of unsafe code:

```javascript
function displayResult(response) {

    console.log(response.student.name);

    console.log(response.student.marks);

}
```

If `response.student` is `undefined`, the code throws a `TypeError`.

### Step 1 — Identify the Problem

Inspect the actual API response.

Possible response:

```javascript
{
    "status": "success",
    "student": null
}
```

The frontend expected a student object but received `null`.

### Step 2 — Validate the Data

```javascript
function displayResult(response) {

    if (!response || !response.student) {

        console.log("Student result is unavailable");

        return;

    }

    console.log(response.student.name);

    console.log(response.student.marks);

}
```

### Step 3 — Handle Unexpected Exceptions

```javascript
function renderResult(response) {

    try {

        if (!response || !response.student) {

            throw new Error("Student result not found");

        }

        console.log(`Name: ${response.student.name}`);

        console.log(`Marks: ${response.student.marks}`);

    } catch (error) {

        console.error("Result rendering failed:", error);

    }

}
```

### Step 4 — Test Different Scenarios

| Scenario | Expected Behaviour |
|---|---|
| Valid student object | Display result |
| Student is null | Show unavailable message |
| Response is undefined | Handle safely |
| Missing marks | Validate required data |
| Network request fails | Show network error |
| Unexpected programming error | Record diagnostic information |

### Root Cause vs Symptom

| Symptom | Possible Root Cause |
|---|---|
| Page crashes | Unhandled TypeError |
| Student name missing | Incomplete API response |
| Result not displayed | Invalid response structure |
| Random failures | Unhandled asynchronous rejection or inconsistent data |

### Trade-Offs

Excessive `try-catch` blocks can hide programming mistakes.

A better architecture:

- Validate external data at system boundaries.
- Handle expected failures explicitly.
- Allow unexpected errors to reach appropriate centralized handlers.
- Log useful diagnostic information.
- Avoid exposing internal implementation details to users.

### Career Connection

These skills are important in:

- Frontend engineering.
- Backend development.
- API integration.
- Android application development.
- Production debugging.
- Open-source contribution reviews.

**This is a hypothetical engineering scenario, not a claim about an actual company incident.**

---

# 📈 PART 13 — DEBUGGING BEST PRACTICES

# 32. Professional Debugging Principles

### 1. Reproduce Before Fixing

Understand exactly how the bug occurs.

### 2. Read the Full Error Message

Do not inspect only the final line.

Look at:

- Error type.
- Error message.
- File name.
- Line number.
- Stack trace.

### 3. Identify the Root Cause

Fix the actual cause, not just the visible symptom.

### 4. Use Breakpoints

Inspect variables at the exact moment behaviour becomes incorrect.

### 5. Test Edge Cases

Examples:

- Empty string.
- `null`.
- `undefined`.
- Zero.
- Negative numbers.
- Large values.
- Missing object properties.
- Invalid JSON.

### 6. Avoid Empty Catch Blocks

Bad:

```javascript
try {

    riskyOperation();

} catch (error) {

}
```

This silently hides failures.

Better:

```javascript
try {

    riskyOperation();

} catch (error) {

    console.error("Operation failed:", error);

}
```

Or handle the error according to the application's requirements.

### 7. Do Not Expose Sensitive Information

Avoid showing:

- Passwords.
- Authentication tokens.
- API secrets.
- Private user information.

### 8. Test After Fixing

A fix should not break previously working behaviour.

### 9. Avoid Overusing try-catch

Use exception handling where an operation can reasonably fail and where the application can take a meaningful action.

### 10. Write Meaningful Error Messages

Bad:

```javascript
throw new Error("Error");
```

Better:

```javascript
throw new Error("Student marks must be between 0 and 100");
```

---

# 🎓 PART 14 — AKTU EXAMINATION PREPARATION

# 33. Important 2-Mark Questions

1. Define debugging.
2. What is an error in JavaScript?
3. Differentiate between syntax and runtime errors.
4. What is a logical error?
5. What is an Error object?
6. What is the purpose of `try`?
7. What is the purpose of `catch`?
8. What is the purpose of `finally`?
9. Define the `throw` statement.
10. What is a stack trace?
11. Name any four built-in JavaScript error types.
12. What is a custom error?
13. What is error propagation?
14. What is the purpose of `debugger`?

# 34. Important 5-Mark Questions

1. Explain the different types of JavaScript errors with examples.
2. Explain try-catch-finally with a suitable program.
3. Explain the throw statement with an example.
4. Explain JavaScript Error objects.
5. Explain custom error classes.
6. Explain error propagation.
7. Explain debugging using console methods.
8. Explain stack traces.
9. Differentiate between runtime and logical errors.
10. Explain debugging using browser developer tools.

# 35. Important 10-Mark Questions

1. Explain error handling in JavaScript using try, catch, finally and throw with suitable examples.
2. Explain different JavaScript error types with examples.
3. Explain debugging techniques in JavaScript with suitable examples.
4. Explain custom error classes and error propagation.
5. Develop a JavaScript program to validate student data using exception handling.
6. Explain how stack traces and breakpoints help developers debug applications.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark answer on exception handling:

1. Define exception handling.
2. Explain why error handling is required.
3. Explain `try`.
4. Explain `catch`.
5. Explain `finally`.
6. Explain `throw`.
7. Draw an execution-flow diagram.
8. Write a complete JavaScript program.
9. Explain the output.

---

# 💼 PART 15 — INTERVIEW PREPARATION

# 36. Important Interview Questions

### Q1. What is debugging?

Debugging is the process of reproducing, identifying, analyzing and fixing software defects.

### Q2. What is the difference between a syntax error and runtime error?

A syntax error prevents valid parsing, while a runtime error occurs during execution.

### Q3. What is a logical error?

A logical error occurs when a program executes but produces an incorrect result.

### Q4. What is the purpose of try-catch?

It allows a program to handle exceptions thrown during execution.

### Q5. Does finally always execute?

It normally executes when control leaves its associated try/catch statement, including when an exception or return occurs. Process termination and certain abrupt execution conditions are exceptions to this expectation.

### Q6. What is the purpose of throw?

It explicitly generates an exception and transfers control to an applicable exception handler.

### Q7. What is error propagation?

It is the process through which an exception moves outward through function calls until handled or left uncaught.

### Q8. What is a custom error?

A developer-defined error type, commonly implemented by extending the built-in `Error` class.

### Q9. What is a stack trace?

Diagnostic information showing the function-call path associated with an error.

### Q10. What is the difference between throw and return?

`return` exits a function and provides a result. `throw` raises an exception and transfers control to an exception handler.

### Q11. Can try-catch catch asynchronous errors?

It depends on how the asynchronous operation is written. A synchronous try-catch does not catch exceptions thrown later in an unrelated callback. Promises and async/await provide appropriate asynchronous error-handling mechanisms.

### Q12. What is the debugger statement?

It is a JavaScript statement that can pause execution when a debugger is available.

### Q13. Why should empty catch blocks be avoided?

They silently suppress errors and make failures difficult to diagnose.

### Q14. Why are custom errors useful?

They provide meaningful error categories and support different handling strategies.

---

# 🧠 PART 16 — KNOWLEDGE CHECK

# 37. Predict the Output

Do not execute the code immediately.

Dry-run each example first.

## Challenge 1 — Basic try-catch

```javascript
try {

    console.log("Start");

    throw new Error("Something failed");

    console.log("End");

} catch (error) {

    console.log(error.message);

}

console.log("Application continues");
```

Questions:

1. Which statements execute?
2. Why does `"End"` not print?
3. Does the final statement execute?

## Challenge 2 — finally

```javascript
function calculate() {

    try {

        console.log("Inside try");

        return 100;

    } catch (error) {

        console.log("Inside catch");

    } finally {

        console.log("Inside finally");

    }

}

console.log(calculate());
```

Predict the complete output.

## Challenge 3 — Error Propagation

```javascript
function first() {

    throw new Error("Failure");

}

function second() {

    first();

}

try {

    second();

} catch (error) {

    console.log(error.message);

}
```

Questions:

1. Which function throws the error?
2. Which function handles it?
3. Why is the exception able to reach the outer catch?

## Challenge 4 — Custom Error

```javascript
class ValidationError extends Error {

    constructor(message) {

        super(message);

        this.name = "ValidationError";

    }

}

try {

    throw new ValidationError("Invalid input");

} catch (error) {

    console.log(error.name);

    console.log(error.message);

    console.log(error instanceof Error);

}
```

Predict all three outputs.

## Challenge 5 — Logical Error

```javascript
function calculateAverage(total, count) {

    return total * count;

}

console.log(calculateAverage(100, 5));
```

Questions:

1. Does this code throw an exception?
2. What is the actual output?
3. What should the formula be?
4. Which error category does this represent?

## Challenge 6 — Asynchronous Error

```javascript
try {

    setTimeout(() => {

        throw new Error("Timer failed");

    }, 0);

} catch (error) {

    console.log("Caught:", error.message);

}

console.log("Finished");
```

Questions:

1. What prints first?
2. Does the surrounding catch handle the timer exception?
3. Why?

---

# 🔴 PART 17 — ENGINEERING CHALLENGE

# 38. Build a Student Result Validation System

Now build a small application using the concepts from this chapter.

### Project Requirements

Create a function:

```javascript
function registerStudent(name, marks) {

    // Your implementation

}
```

### Requirement 1 — Input Validation

Validate:

- Name must be a non-empty string.
- Marks must be a number.
- Marks must be finite.
- Marks must be between 0 and 100.

### Requirement 2 — Custom Errors

Create:

```javascript
class ValidationError extends Error {

    // Your implementation

}
```

### Requirement 3 — Registration

Return a student object:

```javascript
{

    name: "Aman",

    marks: 90,

    result: "Pass"

}
```

Use a passing threshold of 40 for this exercise.

### Requirement 4 — Error Handling

Use try-catch to handle invalid registrations.

### Requirement 5 — Debugging

Add temporary console statements to inspect:

- Input values.
- Validation results.
- Calculated result.
- Error type.

Remove unnecessary debugging statements after testing.

### Requirement 6 — Test Cases

| Input | Expected Behaviour |
|---|---|
| `"Aman", 90` | Valid registration |
| `"Rahul", 35` | Valid registration, Fail |
| `"", 90` | Validation error |
| `"Aman", -10` | Validation error |
| `"Aman", 150` | Validation error |
| `"Aman", "90"` | Validation error |
| `"Aman", NaN` | Validation error |
| `"Aman", Infinity` | Validation error |

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Identify error types | Error classification |
| 🟡 Intermediate | Implement try-catch | Exception handling |
| 🟠 Advanced | Create custom errors | Error architecture |
| 🔴 Engineering | Build complete validation system | Validation, debugging and testing |

---

# 🧪 PART 18 — TESTING STRATEGY

# 39. How to Test Error Handling

A professional developer tests both successful and unsuccessful execution paths.

### Positive Tests

- Valid student registration.
- Valid marks.
- Correct result calculation.

### Negative Tests

- Empty student name.
- Invalid marks.
- Unexpected data type.
- Missing values.
- Non-finite numbers.

### Error Tests

- Correct error type.
- Correct error message.
- Correct handling behaviour.
- No accidental exposure of sensitive information.

### Regression Tests

After fixing a bug, verify that previously working features still work.

### Important Principle

A program is not properly tested just because its successful path works.

Its failure paths must also behave correctly.

---

# 📚 PART 19 — CHAPTER COMPLETION CHECKLIST

# 40. Completion Checklist

- [ ] I understand programming errors.
- [ ] I understand debugging.
- [ ] I can differentiate syntax errors.
- [ ] I can identify runtime errors.
- [ ] I can identify logical errors.
- [ ] I understand Error objects.
- [ ] I understand SyntaxError.
- [ ] I understand ReferenceError.
- [ ] I understand TypeError.
- [ ] I understand RangeError.
- [ ] I understand URIError.
- [ ] I can use try-catch.
- [ ] I understand finally.
- [ ] I can use throw.
- [ ] I can create custom error classes.
- [ ] I understand error propagation.
- [ ] I understand stack traces.
- [ ] I can use console debugging.
- [ ] I understand debugger.
- [ ] I can use VS Code breakpoints.
- [ ] I can use browser DevTools.
- [ ] I understand synchronous vs asynchronous error handling.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.
- [ ] I attempted the engineering challenge.

---

# 🚀 PART 20 — WHAT'S NEXT?

# CHAPTER 19 — BROWSER ARCHITECTURE & JAVASCRIPT ENVIRONMENT

So far, we have studied JavaScript as a programming language.

Now we will explore where browser-based JavaScript actually runs.

### Upcoming Topics

1. What is a web browser?
2. Browser architecture.
3. Browser rendering engine.
4. JavaScript engine.
5. Browser APIs.
6. Window object.
7. Document object.
8. DOM and CSSOM introduction.
9. Rendering pipeline.
10. Browser event handling.
11. JavaScript execution environment.
12. Browser security fundamentals.
13. Same-origin policy introduction.

### Internship Day 19

We will investigate how a browser loads a webpage, executes JavaScript and interacts with the document.

This will prepare us for DOM manipulation and frontend engineering.

---

# 💡 FINAL ENGINEERING ADVICE

Remember these principles:

- Errors are not unusual; they are part of software development.
- Syntax errors concern language grammar.
- Runtime errors occur during execution.
- Logical errors produce incorrect results.
- `try-catch` handles exceptions.
- `finally` supports cleanup.
- `throw` explicitly raises exceptions.
- Custom errors provide meaningful error classification.
- Error propagation allows higher-level functions to handle failures.
- Stack traces help identify the execution path.
- Breakpoints help inspect program state.
- Testing must include failure scenarios.

**A beginner tries to make code work.**

**An engineer also understands why it fails, how to recover and how to prevent the same failure from happening again.** 🚀
