# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🧠 CHAPTER 10 — Scope, Hoisting & Closures

> 🎯 **Internship Day 10:** Understanding how JavaScript manages variable accessibility, declarations, execution contexts and retained lexical environments.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand scope and variable accessibility.
- Differentiate global, function and block scope.
- Understand lexical scope.
- Explain the scope chain.
- Understand variable shadowing.
- Understand JavaScript hoisting.
- Differentiate `var`, `let` and `const` hoisting behaviour.
- Understand the Temporal Dead Zone (TDZ).
- Understand function declaration hoisting.
- Explain execution contexts at an introductory level.
- Understand closures.
- Identify practical applications of closures.
- Recognize common memory-leak risks involving closures.
- Debug scope-related errors.

💡 **Engineering objective:** Understand why a variable is accessible in one location but inaccessible in another, and how JavaScript maintains access to variables.

---

# 🧠 2. What Is Scope?

Imagine you're working in a college.

There are different areas:

- College campus.
- Computer science department.
- Computer laboratory.
- Private faculty office.

A person may have access to some areas but not others.

Programming languages also have access boundaries.

These boundaries are called **Scope**.

### 📖 Definition

Scope is the region of a program where a variable, function or other identifier can be accessed.

In simple words:

🧠 Scope decides where you can use a variable.

### Example

```javascript
let college = "ABC University";

function displayCollege() {
    console.log(college);
}

displayCollege();
```

Output:

```text
ABC University
```

The function can access `college` because it was declared in the surrounding scope.

Now consider:

```javascript
function displayCollege() {
    let college = "ABC University";

    console.log(college);
}

displayCollege();

console.log(college);
```

The first `console.log()` works.

The second produces:

```text
ReferenceError: college is not defined
```

Why?

Because `college` was declared inside the function.

It is not accessible outside that function.

---

# 🌍 3. Types of Scope in JavaScript

JavaScript commonly involves these scope categories:

1. Global Scope.
2. Function Scope.
3. Block Scope.
4. Module Scope.

Let's understand each one.

---

# 🌐 4. Global Scope

A variable declared at the top level of a script has global scope in a classic script.

Example:

```javascript
let username = "Aman";

function greet() {
    console.log("Hello", username);
}

function display() {
    console.log(username);
}

greet();

display();
```

Output:

```text
Hello Aman
Aman
```

Both functions can access the global variable.

### Visual Understanding

```text
        GLOBAL SCOPE
    +--------------------+
    | username = "Aman"  |
    |                    |
    |  function greet()  |
    |  function display()|
    |                    |
    +--------------------+
```

### Important Point

Global variables are convenient, but excessive use creates problems:

- Accidental modification.
- Naming conflicts.
- Difficult debugging.
- Hidden dependencies between components.

### Engineering Practice

Avoid using global variables unnecessarily.

Prefer passing data through function parameters and returning results.

---

# 🔒 5. Function Scope

Variables declared inside a function using `var`, `let` or `const` are generally accessible within that function and its nested scopes.

Example:

```javascript
function calculate() {

    let total = 100;

    console.log(total);

}

calculate();

console.log(total);
```

Output:

```text
100

ReferenceError
```

`total` is local to `calculate()`.

### Another Example

```javascript
function studentDetails() {

    let name = "Aman";

    let branch = "CSE";

    console.log(name);

    console.log(branch);

}

studentDetails();
```

Output:

```text
Aman
CSE
```

Both variables belong to the function's local scope.

### Important Difference: `var` vs `let` and `const`

```javascript
function example() {

    if (true) {

        var a = 10;

        let b = 20;

        const c = 30;

    }

    console.log(a);

    console.log(b);

    console.log(c);

}

example();
```

Output:

```text
10
ReferenceError
ReferenceError
```

Why?

- `var` is function-scoped.
- `let` is block-scoped.
- `const` is block-scoped.

We'll understand block scope next.

---

# 🧱 6. Block Scope

A block is a group of statements enclosed within curly braces `{}`.

Examples include:

```javascript
if (true) {
    // Block
}
```

```javascript
for (let i = 0; i < 5; i++) {
    // Block
}
```

### 📖 Definition

Block scope means a variable is accessible only within the block in which it is declared and its nested scopes.

In JavaScript, `let` and `const` are block-scoped.

### Example

```javascript
if (true) {

    let message = "Hello";

    console.log(message);

}
```

Output:

```text
Hello
```

But:

```javascript
if (true) {

    let message = "Hello";

}

console.log(message);
```

Produces:

```text
ReferenceError: message is not defined
```

### Block Scope with `const`

```javascript
if (true) {

    const age = 20;

    console.log(age);

}
```

`age` is accessible only inside that block and its nested scopes.

### What About `var`?

```javascript
if (true) {

    var age = 20;

}

console.log(age);
```

Output:

```text
20
```

`var` does not create block scope.

It belongs to the surrounding function scope, or the global scope when declared at the top level of a classic script.

### Comparison

| Feature | `var` | `let` | `const` |
|---|---|---|---|
| Function-scoped | Yes | No | No |
| Block-scoped | No | Yes | Yes |
| Can reassign | Yes | Yes | No |
| Can redeclare in same scope | Yes | No | No |
| Temporal Dead Zone | No | Yes | Yes |

💡 **Engineering rule:** Prefer `const` by default, use `let` when reassignment is required, and avoid `var` in modern JavaScript unless working with legacy code.

---

# 📦 7. Module Scope

JavaScript modules have their own top-level scope.

Consider two files.

### File: `math.js`

```javascript
const secret = 100;

export function add(a, b) {
    return a + b;
}
```

### File: `app.js`

```javascript
import { add } from "./math.js";

console.log(add(10, 20));
```

Output:

```text
30
```

The `secret` variable is not automatically available in `app.js`.

Only exported values can be imported.

### Why Is Module Scope Useful?

- Prevents accidental global pollution.
- Organizes code.
- Supports encapsulation.
- Reduces naming conflicts.
- Makes large applications easier to maintain.

⚠️ Module scope is different from global scope. Top-level declarations inside an ECMAScript module do not automatically become properties of the global object.

---

# 🧬 8. Lexical Scope

Now we move to an important concept.

Consider:

```javascript
const college = "ABC University";

function student() {

    const name = "Aman";

    function display() {

        console.log(name);

        console.log(college);

    }

    display();

}

student();
```

Output:

```text
Aman
ABC University
```

Why can `display()` access both variables?

Because it is defined inside the scope of `student()`.

JavaScript uses the structure of the source code to determine variable accessibility.

This is called **Lexical Scope**.

### 📖 Definition

Lexical scope means the accessibility of variables is determined by where functions and blocks are written in the source code.

In simple words:

🧠 A function can access variables from the place where it was defined, not simply the place where it was called.

### Visual Understanding

```text
        GLOBAL SCOPE
    +----------------------+
    | college              |
    |                      |
    |  student()           |
    |  +----------------+  |
    |  | name           |  |
    |  |                |  |
    |  | display()      |  |
    |  +----------------+  |
    |                      |
    +----------------------+
```

The inner function can access variables from its enclosing scopes.

But the outer function cannot automatically access variables declared only inside the inner function.

### Example

```javascript
function outer() {

    function inner() {

        let secret = "Hidden";

    }

    inner();

    console.log(secret);

}

outer();
```

This produces a `ReferenceError`.

`secret` belongs to the scope of `inner()`.

---

# 🔗 9. Scope Chain

What happens when JavaScript cannot find a variable in the current scope?

It searches outward through enclosing scopes.

This is called the **Scope Chain**.

### Example

```javascript
let a = 10;

function outer() {

    let b = 20;

    function inner() {

        let c = 30;

        console.log(a);

        console.log(b);

        console.log(c);

    }

    inner();

}

outer();
```

Output:

```text
10
20
30
```

The `inner()` function can access:

- `c` from its own scope.
- `b` from the outer function.
- `a` from the global scope.

### How Does Lookup Work?

When JavaScript encounters:

```javascript
console.log(b);
```

It searches:

```text
1. Current scope
       |
       v
2. Enclosing function scope
       |
       v
3. Global scope
       |
       v
4. If not found: ReferenceError
```

This outward search is called scope-chain resolution.

### Important Rule

Scope lookup moves outward.

It does not move inward into child scopes.

Example:

```javascript
function outer() {

    function inner() {

        let secret = 100;

    }

    console.log(secret);

}

outer();
```

The outer function cannot access `secret`.

---

# 👥 10. Variable Shadowing

Imagine two people have the same name in different classrooms.

You must know which classroom you're referring to.

JavaScript can also have variables with the same name in nested scopes.

This is called **Variable Shadowing**.

### 📖 Definition

Variable shadowing occurs when a variable declared in an inner scope has the same name as a variable in an outer scope.

### Example

```javascript
let name = "Rahul";

function student() {

    let name = "Aman";

    console.log(name);

}

student();

console.log(name);
```

Output:

```text
Aman
Rahul
```

Inside the function, the local `name` shadows the global `name`.

Outside the function, the global variable remains accessible.

### Visual Understanding

```text
GLOBAL SCOPE
name = "Rahul"
       |
       |
       v
FUNCTION SCOPE
name = "Aman"
       |
       v
Uses local name
```

### Shadowing with Blocks

```javascript
let score = 100;

if (true) {

    let score = 50;

    console.log(score);

}

console.log(score);
```

Output:

```text
50
100
```

Both variables exist in different scopes.

### Illegal Shadowing

Consider:

```javascript
let value = 10;

{
    var value = 20;
}
```

This produces a `SyntaxError`.

Why?

The `var` declaration is not block-scoped. It attempts to declare a conflicting binding in the same surrounding scope.

However:

```javascript
var value = 10;

{
    let value = 20;
}
```

This is valid because the `let` declaration belongs to the inner block.

---

# 🚀 11. What Is Hoisting?

Now comes one of JavaScript's most frequently discussed interview topics.

Consider:

```javascript
console.log(a);

var a = 10;
```

Output:

```text
undefined
```

You might expect an error because `a` appears after the `console.log()`.

But JavaScript behaves differently.

This behaviour is commonly called **Hoisting**.

### 📖 Definition

Hoisting describes how JavaScript processes declarations before executing statements within a scope.

It is a useful way of understanding why certain identifiers can be accessed before their declaration appears in the source code.

⚠️ Important: JavaScript does not literally move your source-code declarations to the top. Hoisting is a conceptual explanation of declaration instantiation and initialization behaviour.

---

# 🔍 12. Hoisting with var

Consider:

```javascript
console.log(age);

var age = 20;
```

Output:

```text
undefined
```

Why?

The `var` binding is created and initialized with `undefined` before normal statement execution.

Conceptually, think of it like:

```javascript
var age;

console.log(age);

age = 20;
```

Output remains:

```text
undefined
```

### Another Example

```javascript
var number = 10;

function display() {

    console.log(number);

    var number = 20;

}

display();
```

Output:

```text
undefined
```

Why not `10`?

Because the function contains a local `var number` declaration.

That local variable shadows the global variable throughout the function scope.

Conceptually:

```javascript
var number = 10;

function display() {

    var number;

    console.log(number);

    number = 20;

}

display();
```

The local `number` is initialized as `undefined` before execution.

---

# ⚠️ 13. Hoisting with let and const

Now compare `let` and `const`.

```javascript
console.log(age);

let age = 20;
```

Output:

```text
ReferenceError
```

Similarly:

```javascript
console.log(score);

const score = 100;
```

Output:

```text
ReferenceError
```

Why?

Their bindings are created when the scope is instantiated, but they are not initialized until execution reaches their declarations.

Accessing them before initialization causes a `ReferenceError`.

This is related to the **Temporal Dead Zone**.

---

# ⏳ 14. Temporal Dead Zone (TDZ)

### 📖 Definition

The Temporal Dead Zone is the period between entering a scope and the point where a `let` or `const` declaration is initialized.

During this period, accessing the variable causes a `ReferenceError`.

### Example

```javascript
{
    console.log(name);

    let name = "Aman";
}
```

The variable exists as a lexical binding, but it is not initialized yet.

Therefore, accessing it produces a `ReferenceError`.

### Visual Understanding

```text
ENTER BLOCK
     |
     v
+--------------------+
| Temporal Dead Zone |
|                    |
| name exists but    |
| is uninitialized   |
+--------------------+
     |
     v
let name = "Aman";
     |
     v
INITIALIZED
     |
     v
Can access name
```

### Important Difference

| `var` | `let` | `const` |
|---|---|---|
| Hoisted | Hoisted | Hoisted |
| Initialized with `undefined` | Uninitialized initially | Uninitialized initially |
| No TDZ | TDZ | TDZ |
| Can access before declaration without TDZ error | Cannot access before initialization | Cannot access before initialization |

### Why Does TDZ Exist?

It helps prevent accidental access to variables before they are initialized.

This makes many programming mistakes easier to detect.

💡 Practical rule: Declare variables before using them.

---

# ⚙️ 15. Function Hoisting

Function declarations behave differently from function expressions.

### Function Declaration

```javascript
greet();

function greet() {

    console.log("Hello Aman");

}
```

Output:

```text
Hello Aman
```

The function declaration is available before its position in the source code.

### Function Expression

```javascript
greet();

const greet = function () {

    console.log("Hello Aman");

};
```

Output:

```text
ReferenceError
```

The `greet` binding exists but cannot be accessed before the `const` initialization.

### Arrow Function

```javascript
greet();

const greet = () => {

    console.log("Hello Aman");

};
```

This also produces a `ReferenceError`.

### Comparison

| Declaration Type | Callable Before Its Definition? |
|---|---|
| Function declaration | Yes, within the same scope |
| Function expression assigned to `var` | No; variable initially contains `undefined` |
| Function expression assigned to `let` | No; TDZ |
| Function expression assigned to `const` | No; TDZ |
| Arrow function assigned to `const` | No; TDZ |

### Example: Function Expression with var

```javascript
greet();

var greet = function () {
    console.log("Hello");
};
```

This produces:

```text
TypeError: greet is not a function
```

Why?

`greet` exists, but its value is initially `undefined`.

JavaScript tries to call `undefined` as a function.

---

# 🏗️ 16. Execution Context — Introduction

Whenever JavaScript executes code, it uses an execution context.

### 📖 Definition

An execution context is the environment in which JavaScript code is evaluated and executed.

Think of it as a workspace where JavaScript keeps track of the code currently being executed.

### Main Types

1. Global Execution Context.
2. Function Execution Context.
3. Eval Execution Context.

The `eval` execution context is associated with code executed through `eval()` and is generally avoided in application development.

### Global Execution Context

Created for the program's global code.

### Function Execution Context

Created when a function is invoked.

Example:

```javascript
let x = 10;

function add(a, b) {

    let result = a + b;

    return result;

}

let answer = add(5, 10);
```

When `add()` executes, JavaScript creates a function execution context.

It handles:

- Function parameters.
- Local declarations.
- Current execution state.
- Access to the surrounding lexical environment.

### Call Stack

Function execution contexts are managed using the call stack.

Example:

```javascript
function first() {
    second();
}

function second() {
    third();
}

function third() {
    console.log("Hello");
}

first();
```

Simplified execution flow:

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
console.log()
```

The stack grows as functions call other functions and unwinds as they return.

We studied the basic call stack in Chapter 02. This chapter connects it to function scope and lexical environments.

---

# 🔐 17. What Is a Closure?

Now we reach the most important topic of this chapter.

Consider:

```javascript
function outer() {

    let message = "Hello Aman";

    function inner() {

        console.log(message);

    }

    return inner;

}

const result = outer();

result();
```

Output:

```text
Hello Aman
```

Wait!

Something interesting happened.

The `outer()` function finished executing.

But `inner()` can still access `message`.

How?

This is called a **Closure**.

### 📖 Definition

A closure is the combination of a function and the lexical environment in which that function was created.

In simple words:

🧠 A closure allows a function to retain access to variables from its surrounding lexical scope, even when the outer function has finished executing.

### Understanding Step by Step

First:

```javascript
function outer() {

    let message = "Hello Aman";

}
```

`message` belongs to `outer()`.

Next:

```javascript
function outer() {

    let message = "Hello Aman";

    function inner() {

        console.log(message);

    }

}
```

The inner function can access `message` because of lexical scope.

Now:

```javascript
function outer() {

    let message = "Hello Aman";

    function inner() {

        console.log(message);

    }

    return inner;

}
```

We return the inner function.

Finally:

```javascript
const result = outer();

result();
```

Even after `outer()` finishes, the returned function retains access to the necessary lexical environment.

That is a closure.

### Visual Understanding

```text
        outer()
           |
           v
   +------------------+
   | message          |
   | "Hello Aman"     |
   |                  |
   |  inner()         |
   +------------------+
           |
           | returns inner
           v
      result = inner
           |
           v
       result()
           |
           v
  Accesses message
```

💡 A closure is not simply an inner function. It is the function together with its retained lexical environment.

---

# 🔢 18. Closure Example — Counter

Let's create a counter.

Requirements:

- Start at zero.
- Increase by one whenever called.
- Keep the previous value.

### Implementation

```javascript
function createCounter() {

    let count = 0;

    function increment() {

        count++;

        console.log(count);

    }

    return increment;

}

const counter = createCounter();

counter();

counter();

counter();
```

Output:

```text
1
2
3
```

### Why Does It Work?

Normally, local variables belong to the function execution.

But here:

- `createCounter()` creates `count`.
- It returns `increment`.
- `counter` references the returned function.
- The returned function retains access to `count`.
- Each invocation modifies the same retained variable.

This is a closure.

### Important Observation

The variable `count` is not recreated every time `counter()` executes.

It belongs to the lexical environment retained by that particular closure.

---

# 🔐 19. Closure Example — Private Variables

Closures can help implement private state.

Consider:

```javascript
function createBankAccount(initialBalance) {

    let balance = initialBalance;

    function deposit(amount) {

        if (amount > 0) {
            balance += amount;
        }

        return balance;

    }

    function getBalance() {

        return balance;

    }

    return {
        deposit,
        getBalance
    };

}

const account = createBankAccount(1000);

console.log(account.getBalance());

console.log(account.deposit(500));

console.log(account.getBalance());
```

Output:

```text
1000
1500
1500
```

Now try:

```javascript
console.log(account.balance);
```

Output:

```text
undefined
```

Why?

Because `balance` is not a property of the returned object.

It remains a local variable inside `createBankAccount()`.

The returned functions can access it through their closures.

### Why Is This Useful?

- Encapsulation.
- Private state.
- Controlled access.
- Better data protection within a module's API.
- Reduced accidental modification.

⚠️ Closure-based privacy is not the same as cryptographic security. It controls ordinary JavaScript access through the exposed interface; it does not make data secret from every possible debugging or runtime inspection technique.

---

# 🧩 20. Multiple Closures — Independent Counters

Consider:

```javascript
function createCounter() {

    let count = 0;

    return function () {

        count++;

        return count;

    };

}

const counterA = createCounter();

const counterB = createCounter();

console.log(counterA());

console.log(counterA());

console.log(counterB());

console.log(counterB());
```

Output:

```text
1
2
1
2
```

Why?

Each invocation of `createCounter()` creates a separate lexical environment.

Therefore:

- `counterA` retains its own `count`.
- `counterB` retains its own `count`.

They do not share the same local variable.

This is an important property of closures.

---

# ⚠️ 21. Common Closure Mistake — Loop and var

Consider:

```javascript
for (var i = 1; i <= 3; i++) {

    setTimeout(function () {

        console.log(i);

    }, 1000);

}
```

After approximately one second, the callbacks print:

```text
4
4
4
```

Why?

- `var` creates one function-scoped binding for the loop.
- The loop finishes with `i` equal to `4`.
- The callbacks execute later.
- Each callback reads the same variable.

### Solution 1: Use let

```javascript
for (let i = 1; i <= 3; i++) {

    setTimeout(function () {

        console.log(i);

    }, 1000);

}
```

Output:

```text
1
2
3
```

With `let`, each loop iteration gets its own binding for the loop variable.

### Solution 2: Use a Function

```javascript
for (var i = 1; i <= 3; i++) {

    (function (number) {

        setTimeout(function () {

            console.log(number);

        }, 1000);

    })(i);

}
```

Output:

```text
1
2
3
```

The immediately invoked function expression (IIFE) creates a separate parameter binding for each iteration.

💡 This is a classic example of why understanding scope and closures matters when writing asynchronous JavaScript.

---

# 🏢 22. Hypothetical Industry Reality Check

## Scenario: User Session Management in a Web Application

Imagine a team is developing a web application.

The application needs to maintain the current user's session state.

A careless implementation uses a global variable:

```javascript
let userToken = "user-session-token";

function getToken() {
    return userToken;
}
```

### 🚨 Problem

Any code with access to the global binding can potentially modify it.

```javascript
userToken = "invalid-token";
```

This creates unnecessary coupling and makes state management harder.

### 🔍 Root Cause

The application exposes internal state unnecessarily.

### 🛠️ Improved Encapsulation Using Closure

```javascript
function createSessionManager(initialToken) {

    let token = initialToken;

    function getToken() {
        return token;
    }

    function updateToken(newToken) {

        if (typeof newToken !== "string" || newToken.length === 0) {
            throw new Error("Invalid token");
        }

        token = newToken;

    }

    function clearSession() {
        token = null;
    }

    return {
        getToken,
        updateToken,
        clearSession
    };

}

const session = createSessionManager("initial-token");

console.log(session.getToken());

session.updateToken("new-token");

console.log(session.getToken());

session.clearSession();

console.log(session.getToken());
```

Output:

```text
initial-token
new-token
null
```

### 🧪 Testing

Test these cases:

| Operation | Expected Behaviour |
|---|---|
| Create session | Initial token available |
| Read token | Returns current token |
| Update token | Replaces current token |
| Update with empty string | Throws an error |
| Clear session | Returns `null` |

### ⚖️ Engineering Trade-Off

Closures are useful for encapsulation, but they are not automatically the best solution for every application.

In production:

- Session credentials require secure storage and transport.
- Client-side closures do not protect secrets against malicious code executing in the same page.
- Authentication and authorization must be enforced by the backend.
- State-management complexity should be considered.

### 💼 Career Connection

Closures and scope are important in:

- Frontend state management.
- Event handlers.
- Callback functions.
- JavaScript libraries.
- API clients.
- Authentication-related application logic.
- Asynchronous programming.

**This is a hypothetical engineering scenario.**

---

# 🧠 23. Memory Management and Closures

Closures can keep variables reachable even after the outer function finishes.

This is useful, but it can also create memory problems.

### Example

```javascript
function createHandler() {

    const largeData = new Array(1000000).fill("data");

    return function () {

        console.log(largeData.length);

    };

}

const handler = createHandler();

handler();
```

The returned function references `largeData`.

Therefore, the data remains reachable while the closure needs it.

### When Can This Become a Problem?

Imagine a long-running application creates thousands of closures.

If those closures remain referenced unnecessarily, their retained data may consume memory.

### Common Causes

- Unremoved event listeners.
- Long-lived timers.
- Unnecessary references to large objects.
- Retained callbacks.
- Incorrect lifecycle management.

### Better Practice

Release references when they are no longer needed.

For example:

```javascript
let handler = createHandler();

handler();

handler = null;
```

This removes the application's reference to that function.

If no other references remain, the function and its exclusively retained environment may become eligible for garbage collection.

⚠️ Garbage collection is automatic. Setting a variable to `null` does not guarantee immediate memory release.

---

# 🐛 24. Common Errors and Debugging

## Mistake 1: Accessing a Local Variable Outside Its Scope

```javascript
function test() {

    let value = 100;

}

console.log(value);
```

Result: `ReferenceError`.

Solution: Return the value or use it inside the function.

```javascript
function test() {
    return 100;
}

console.log(test());
```

## Mistake 2: Accessing let Before Initialization

```javascript
console.log(age);

let age = 20;
```

Result: `ReferenceError`.

Solution:

```javascript
let age = 20;

console.log(age);
```

## Mistake 3: Expecting var to Have Block Scope

```javascript
if (true) {
    var number = 10;
}

console.log(number);
```

Output:

```text
10
```

`var` is not block-scoped.

## Mistake 4: Confusing Shadowed Variables

```javascript
let score = 100;

function test() {

    let score = 50;

    console.log(score);

}

test();

console.log(score);
```

Output:

```text
50
100
```

The two declarations belong to different scopes.

## Mistake 5: Expecting an Outer Function to Access an Inner Variable

```javascript
function outer() {

    function inner() {

        let secret = 100;

    }

    inner();

    console.log(secret);

}

outer();
```

Result: `ReferenceError`.

The outer function cannot access the inner function's local variable.

## Mistake 6: Assuming Closures Always Share One Variable

```javascript
function createCounter() {

    let count = 0;

    return function () {
        return ++count;
    };

}

const a = createCounter();

const b = createCounter();

console.log(a());

console.log(b());
```

Output:

```text
1
1
```

Each call to `createCounter()` creates a separate lexical environment.

---

# 🧪 25. Practical Lab — Scope Investigation

Create a file named:

`scope-lab.js`

### Task 1: Global Scope

```javascript
const college = "ABC University";

function displayCollege() {
    console.log(college);
}

displayCollege();
```

Observe how the function accesses the global variable.

### Task 2: Function Scope

```javascript
function test() {

    let message = "Hello";

    console.log(message);

}

test();
```

Try accessing `message` outside the function.

Observe the error.

### Task 3: Block Scope

```javascript
if (true) {

    let a = 10;

    const b = 20;

    var c = 30;

}

console.log(c);
```

Predict what happens if you also try to print `a` and `b`.

### Task 4: Hoisting

```javascript
console.log(a);

var a = 10;
```

Then replace `var` with `let`.

Compare the results.

### Task 5: Closure

```javascript
function createMessage() {

    let message = "JavaScript is interesting";

    return function () {

        console.log(message);

    };

}

const display = createMessage();

display();
```

Explain why the returned function can still access `message`.

---

# 🧪 26. Practical Lab — Build a Private Counter

### Requirements

Create a function named `createCounter()`.

It should:

1. Start counting from zero.
2. Provide an increment operation.
3. Provide a decrement operation.
4. Provide a method to read the current count.
5. Keep the count inaccessible directly from outside.

### Implementation

```javascript
function createCounter() {

    let count = 0;

    return {

        increment: function () {
            count++;
            return count;
        },

        decrement: function () {
            count--;
            return count;
        },

        getCount: function () {
            return count;
        }

    };

}

const counter = createCounter();

console.log(counter.increment());

console.log(counter.increment());

console.log(counter.decrement());

console.log(counter.getCount());
```

Expected output:

```text
1
2
1
1
```

### Engineering Concepts Used

- Function scope.
- Object literals.
- Closures.
- Encapsulation.
- Return values.

---

# 🎓 27. AKTU Examination Preparation

## 2-Mark Questions

1. Define scope in JavaScript.
2. What is global scope?
3. Define block scope.
4. What is lexical scope?
5. Define variable shadowing.
6. What is hoisting?
7. What is the Temporal Dead Zone?
8. Define closure.
9. What is function scope?
10. What is a scope chain?

## 5-Mark Questions

1. Explain different types of scope in JavaScript with examples.
2. Differentiate between `var`, `let` and `const`.
3. Explain lexical scope and scope chain.
4. Explain variable shadowing with an example.
5. Explain hoisting in JavaScript.
6. Explain the Temporal Dead Zone.
7. Explain function declaration hoisting.
8. Explain closures with an example.

## 10-Mark Questions

1. Explain scope in JavaScript and discuss global, function and block scope with suitable examples.
2. Explain hoisting in JavaScript. Differentiate between `var`, `let` and `const` hoisting behaviour.
3. Explain lexical scope, scope chain and variable shadowing.
4. Define closures. Explain their working and practical applications with suitable programs.
5. Explain the Temporal Dead Zone and function hoisting with examples.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark closure question:

1. Write the definition.
2. Explain lexical scope.
3. Explain the relationship between inner and outer functions.
4. Explain how a function retains access to its lexical environment.
5. Draw a closure diagram.
6. Write a counter example.
7. Explain practical applications.

---

# 💼 28. Interview Preparation

### Q1. What is scope?

Scope defines where identifiers can be accessed in a program.

### Q2. What is lexical scope?

Lexical scope determines variable accessibility based on where code is written.

### Q3. What is the scope chain?

The scope chain is the mechanism through which JavaScript resolves identifiers by searching the current lexical environment and its enclosing environments.

### Q4. What is variable shadowing?

When an inner-scope variable has the same name as an outer-scope variable, the inner declaration shadows the outer declaration within its scope.

### Q5. What is hoisting?

Hoisting is a conceptual description of how declarations are processed before normal statement execution within a scope.

### Q6. What is TDZ?

The Temporal Dead Zone is the period before a `let` or `const` binding is initialized.

### Q7. Are let and const hoisted?

Yes. Their bindings are created during scope initialization, but they remain uninitialized until execution reaches their declarations.

### Q8. What is a closure?

A closure is a function together with its retained lexical environment.

### Q9. Can a closure access variables after the outer function finishes?

Yes. A closure can retain access to variables from its enclosing lexical environment.

### Q10. What are practical uses of closures?

- Data encapsulation.
- Private state.
- Function factories.
- Event handlers.
- Callbacks.
- Maintaining state between function calls.

### Q11. Does every inner function automatically create a closure?

An inner function has access to its lexical environment. In practical terms, closures become especially visible when the function is used outside its original scope or otherwise retains access to enclosing bindings.

### Q12. Can closures cause memory leaks?

They can contribute to memory retention when long-lived references keep unnecessary objects reachable.

---

# 🧠 29. Knowledge Check — Your Turn!

Do not immediately run the code.

Predict the output first and explain why.

## Challenge 1 — Global and Local Scope

```javascript
let x = 10;

function test() {

    let x = 20;

    console.log(x);

}

test();

console.log(x);
```

What is the output?

Why are the values different?

## Challenge 2 — Block Scope

```javascript
if (true) {

    var a = 10;

    let b = 20;

    const c = 30;

}

console.log(a);
console.log(b);
console.log(c);
```

Which statements execute successfully?

Explain why.

## Challenge 3 — Hoisting

```javascript
console.log(a);

var a = 10;
```

Predict the output.

Now replace `var` with `let`.

What changes?

## Challenge 4 — Function Hoisting

```javascript
greet();

function greet() {
    console.log("Hello");
}
```

Why does this work?

## Challenge 5 — Shadowing

```javascript
let value = 100;

function outer() {

    let value = 200;

    function inner() {

        let value = 300;

        console.log(value);

    }

    inner();

    console.log(value);

}

outer();

console.log(value);
```

Predict all three outputs.

## Challenge 6 — Closure

```javascript
function outer() {

    let count = 0;

    return function () {

        count++;

        console.log(count);

    };

}

const counter = outer();

counter();

counter();

counter();
```

Why does the count continue increasing?

## Challenge 7 — Independent Closures

```javascript
function createCounter() {

    let count = 0;

    return function () {

        return ++count;

    };

}

const a = createCounter();

const b = createCounter();

console.log(a());

console.log(a());

console.log(b());

console.log(a());
```

Predict the output and explain why `b` starts independently.

---

# 🔴 30. Engineering Challenge — Build a Secure-Style Wallet Module

Build a simple wallet using closures.

### Requirements

Create:

```javascript
createWallet(initialBalance)
```

It should return an object containing:

- `deposit(amount)`
- `withdraw(amount)`
- `getBalance()`

Rules:

1. Initial balance must be a valid non-negative number.
2. Deposits must be positive numbers.
3. Withdrawals must be positive numbers.
4. Withdrawal must not exceed the available balance.
5. Balance must not be directly accessible from outside.
6. Every operation must return a meaningful result.

### Expected Behaviour

```javascript
const wallet = createWallet(1000);

console.log(wallet.getBalance());

console.log(wallet.deposit(500));

console.log(wallet.withdraw(200));

console.log(wallet.getBalance());
```

Expected results:

```text
1000
1500
1300
1300
```

Do not copy the previous counter implementation blindly.

Think about:

- Which variable should remain private?
- Which functions need access to it?
- What should happen when input is invalid?
- How will you test insufficient balance?

This challenge tests scope, closures, validation and modular programming.

---

# 🏆 31. Difficulty Levels

| Level | Challenge | Skills Tested |
|---|---|---|
| 🟢 Beginner | Identify global, local and block scope | Scope fundamentals |
| 🟡 Intermediate | Predict hoisting and shadowing outputs | Execution behaviour |
| 🔴 Advanced | Create a closure-based counter | Lexical environments |
| 🏢 Engineering | Build a wallet module | Encapsulation, validation and testing |

---

# ✅ 32. Chapter Completion Checklist

- [ ] I understand scope.
- [ ] I understand global scope.
- [ ] I understand function scope.
- [ ] I understand block scope.
- [ ] I understand module scope.
- [ ] I understand lexical scope.
- [ ] I understand the scope chain.
- [ ] I understand variable shadowing.
- [ ] I understand hoisting.
- [ ] I understand `var` hoisting.
- [ ] I understand `let` and `const` hoisting.
- [ ] I understand the Temporal Dead Zone.
- [ ] I understand function declaration hoisting.
- [ ] I understand execution contexts.
- [ ] I understand closures.
- [ ] I can create a closure-based counter.
- [ ] I understand private state using closures.
- [ ] I understand closure-related memory retention.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.

---

# 🚀 33. What's Next?

## CHAPTER 11 — Arrays & Array Processing

Now that we understand how functions and variables work, we'll learn how to store and process collections of data.

Upcoming topics:

- Introduction to arrays.
- Array creation.
- Indexing.
- Accessing and modifying elements.
- Array length.
- Adding and removing elements.
- Iterating over arrays.
- Multidimensional arrays.
- Arrays with functions.
- Practical data-processing problems.

🔥 **Internship Day 11:** Working with collections of data like a real application developer.

---

> 💡 **Final Engineering Advice**
>
> Scope tells you where data can be accessed.
>
> Hoisting explains declaration behaviour before normal execution.
>
> Closures allow functions to retain access to their lexical environments.
>
> These three concepts form a major part of understanding JavaScript's execution model.
>
> Don't memorize outputs. Understand why JavaScript produces them. 🧠
