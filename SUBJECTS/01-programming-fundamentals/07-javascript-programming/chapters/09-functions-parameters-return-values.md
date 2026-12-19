# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# ⚙️ CHAPTER 09 — Functions, Parameters & Return Values

> 🎯 **Internship Day 09:** Learning how to design reusable, modular and maintainable JavaScript code.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand functions and their importance.
- Explain code reusability.
- Create function declarations.
- Understand function invocation and execution.
- Use parameters and arguments.
- Understand return values.
- Differentiate between `return` and `console.log()`.
- Create function expressions.
- Understand anonymous functions.
- Write arrow functions.
- Use default parameters.
- Understand the relationship between functions and scope.
- Write reusable programs.
- Debug common function-related errors.
- Build a practical Student Management System.

💡 **Engineering objective:** Stop writing repetitive code. Start designing reusable program components.

---

# 🧠 2. What Is a Function?

Imagine you're developing a student management application.

You need to calculate student averages.

For every student, you perform the same calculation:

```javascript
let total1 = 80 + 90 + 85;
let average1 = total1 / 3;

let total2 = 70 + 75 + 80;
let average2 = total2 / 3;

let total3 = 90 + 95 + 85;
let average3 = total3 / 3;
```

This works, but imagine processing 1,000 students.

Writing the same calculation repeatedly is inefficient.

We need a reusable solution.

That is where functions come in.

### 📖 Definition

A function is a reusable block of code designed to perform a particular task when invoked.

In simple words:

🧠 Function = A reusable piece of code that performs a task.

### Real-Life Analogy

Think about a coffee machine. ☕

You provide:

- Water.
- Coffee powder.
- Milk.
- Sugar.

The machine processes the ingredients and produces coffee.

Similarly, a programming function can receive input, perform operations and return a result.

```text
       INPUT
         |
         v
    +----------+
    | FUNCTION |
    |          |
    | Processing
    +----------+
         |
         v
       OUTPUT
```

### Example

```javascript
function greet() {
    console.log("Hello, Aman!");
}

greet();
```

Output:

```text
Hello, Aman!
```

Let's understand every component.

| Component | Meaning |
|---|---|
| `function` | Keyword used to declare a function |
| `greet` | Function name |
| `()` | Parameter list |
| `{}` | Function body |
| `console.log()` | Operation performed |
| `greet()` | Function invocation |

---

# 🎯 3. Why Do We Need Functions?

Functions solve several important programming problems.

## 3.1 Code Reusability

Without functions:

```javascript
console.log("Welcome to JavaScript");
console.log("Welcome to JavaScript");
console.log("Welcome to JavaScript");
```

With functions:

```javascript
function welcome() {
    console.log("Welcome to JavaScript");
}

welcome();
welcome();
welcome();
```

One function can be invoked multiple times.

## 3.2 Code Organization

Instead of placing everything inside one large program, we can divide the application into smaller functions.

Example:

```javascript
function calculateTotal() {
    console.log("Calculating total...");
}

function calculateAverage() {
    console.log("Calculating average...");
}

function displayResult() {
    console.log("Displaying result...");
}
```

Each function has a separate responsibility.

## 3.3 Maintainability

Imagine a calculation needs to change.

Without functions, you may need to modify the same logic in multiple places.

With functions, you can update the shared implementation once.

## 3.4 Modularity

A large application can be divided into smaller logical components.

For example:

```text
Student Management Application
│
├── addStudent()
├── calculateMarks()
├── calculateAverage()
├── generateGrade()
└── displayResult()
```

Each function handles a specific responsibility.

### Advantages of Functions

- Reusability.
- Better organization.
- Easier debugging.
- Easier testing.
- Improved maintainability.
- Reduced code duplication.

---

# 🔹 4. Function Declaration

A function declaration defines a named function.

### Syntax

```javascript
function functionName() {
    // Statements
}
```

### Example

```javascript
function greet() {
    console.log("Hello World");
}
```

Notice something:

Nothing is printed yet.

Why?

Because declaring a function does not normally execute its body.

To execute it, we must invoke it.

---

# ▶️ 5. Function Invocation / Function Calling

Calling a function means requesting its execution.

Example:

```javascript
function greet() {
    console.log("Hello World");
}

greet();
```

Output:

```text
Hello World
```

The expression:

```javascript
greet();
```

invokes the function.

### Multiple Function Calls

```javascript
function greet() {
    console.log("Welcome!");
}

greet();

greet();

greet();
```

Output:

```text
Welcome!
Welcome!
Welcome!
```

The same function executes three times.

### Important Difference

```javascript
function greet() {
    console.log("Hello");
}
```

This declares the function.

```javascript
greet();
```

This invokes the function.

💡 Remember: Function declaration and function execution are two different things.

---

# 📥 6. Function Parameters and Arguments

Now let's make our functions more useful.

Suppose we want to greet different students.

Instead of creating separate functions for every student, we can pass information into one function.

### Example

```javascript
function greet(name) {
    console.log("Hello", name);
}

greet("Aman");

greet("Rahul");

greet("Sneha");
```

Output:

```text
Hello Aman
Hello Rahul
Hello Sneha
```

Here:

```javascript
function greet(name)
```

`name` is called a **Parameter**.

And:

```javascript
greet("Aman");
```

`"Aman"` is called an **Argument**.

### 📖 Definitions

**Parameter:** A named variable listed in a function's definition that receives an argument value.

**Argument:** The value supplied when invoking a function.

### Comparison

| Parameter | Argument |
|---|---|
| Appears in function definition | Appears in function call |
| Receives the supplied value | Supplies the value |
| Example: `name` | Example: `"Aman"` |

### Multiple Parameters

```javascript
function introduce(name, age, branch) {

    console.log("Name:", name);

    console.log("Age:", age);

    console.log("Branch:", branch);

}

introduce("Aman", 20, "CSE");
```

Output:

```text
Name: Aman
Age: 20
Branch: CSE
```

### Parameter Mapping

```javascript
introduce("Aman", 20, "CSE");
```

| Parameter | Argument |
|---|---|
| `name` | `"Aman"` |
| `age` | `20` |
| `branch` | `"CSE"` |

JavaScript assigns the arguments to parameters according to their positions.

---

# 🧮 7. Functions with Calculations

Let's use functions to perform mathematical operations.

## Example 1: Addition

```javascript
function add(a, b) {

    let result = a + b;

    console.log(result);

}

add(10, 20);
```

Output:

```text
30
```

## Example 2: Multiplication

```javascript
function multiply(a, b) {

    let result = a * b;

    console.log(result);

}

multiply(5, 4);
```

Output:

```text
20
```

## Example 3: Calculate Student Average

```javascript
function calculateAverage(a, b, c) {

    let total = a + b + c;

    let average = total / 3;

    console.log("Average:", average);

}

calculateAverage(80, 90, 100);
```

Output:

```text
Average: 90
```

### Why Is This Better?

We can reuse the same function for multiple students.

```javascript
calculateAverage(80, 90, 100);

calculateAverage(70, 75, 85);

calculateAverage(95, 90, 92);
```

No need to rewrite the calculation.

---

# 📤 8. Return Statement

Now we reach one of the most important function concepts.

Consider:

```javascript
function add(a, b) {

    let result = a + b;

    console.log(result);

}

let answer = add(10, 20);

console.log(answer);
```

Output:

```text
30
undefined
```

Why is the second output `undefined`?

Because the function displays the result but does not return it.

This brings us to the `return` statement.

### 📖 Definition

The `return` statement terminates function execution and optionally sends a value back to the function's caller.

### Syntax

```javascript
function functionName() {
    return value;
}
```

### Correct Example

```javascript
function add(a, b) {

    let result = a + b;

    return result;

}

let answer = add(10, 20);

console.log(answer);
```

Output:

```text
30
```

Now the returned value is stored in `answer`.

### Visual Understanding

```text
       add(10, 20)
            |
            v
       +----------+
       | FUNCTION |
       |          |
       | 10 + 20  |
       +----------+
            |
            v
       return 30
            |
            v
       answer = 30
```

---

# ⚖️ 9. return vs console.log()

This is a common beginner confusion.

Let's understand the difference.

## console.log()

Displays information in the console.

```javascript
function add(a, b) {

    console.log(a + b);

}

add(10, 20);
```

Output:

```text
30
```

But the function does not return the calculated value.

## return

Sends a value back to the caller.

```javascript
function add(a, b) {

    return a + b;

}

let result = add(10, 20);

console.log(result);
```

Output:

```text
30
```

### Comparison

| console.log() | return |
|---|---|
| Displays information | Sends a value back |
| Does not return the displayed value | Returns a specified value |
| Useful for debugging and output | Useful for calculations and reusable logic |
| Does not automatically stop the function | Terminates function execution |

### Example: Combining Functions

```javascript
function add(a, b) {
    return a + b;
}

function multiply(value, factor) {
    return value * factor;
}

let result = add(10, 20);

let finalResult = multiply(result, 2);

console.log(finalResult);
```

Output:

```text
60
```

This is possible because the first function returns a value that can be passed into another function.

💡 Engineering lesson: Functions that return values are easier to reuse, combine and test.

---

# 🛑 10. Code After return

Once JavaScript executes a `return` statement, the function finishes.

Example:

```javascript
function test() {

    console.log("First");

    return 100;

    console.log("Second");

}

console.log(test());
```

Output:

```text
First
100
```

The second `console.log()` inside the function never executes.

Why?

Because `return` terminates the function.

### Multiple Return Paths

```javascript
function checkAge(age) {

    if (age >= 18) {
        return "Adult";
    }

    return "Minor";

}

console.log(checkAge(20));

console.log(checkAge(15));
```

Output:

```text
Adult
Minor
```

The function returns different values depending on the condition.

---

# 📦 11. Functions Without Parameters

A function does not always need parameters.

Example:

```javascript
function showWelcomeMessage() {

    console.log("Welcome to our application!");

}

showWelcomeMessage();
```

Output:

```text
Welcome to our application!
```

### When Are They Useful?

- Displaying fixed messages.
- Starting a process.
- Initializing an application.
- Executing predefined tasks.

---

# 🧩 12. Function Expressions

JavaScript allows functions to be stored in variables.

This is called a **Function Expression**.

Example:

```javascript
const greet = function () {

    console.log("Hello Aman!");

};

greet();
```

Output:

```text
Hello Aman!
```

### Understanding the Code

```javascript
const greet = function () {
    console.log("Hello Aman!");
};
```

Here:

- `greet` is a variable.
- The assigned value is a function.
- The function has no explicit name.
- The function can be invoked using `greet()`.

This is an anonymous function expression.

### Function Declaration vs Function Expression

| Function Declaration | Function Expression |
|---|---|
| Uses a named function declaration | Function assigned to a variable |
| `function greet() {}` | `const greet = function() {};` |
| Declaration is hoisted with its function value | Variable follows its declaration's hoisting rules |
| Can generally be called before its declaration in the same scope | Cannot access a `const` binding before initialization |

### Example: Function Expression

```javascript
const add = function (a, b) {

    return a + b;

};

console.log(add(10, 20));
```

Output:

```text
30
```

---

# ⚡ 13. Arrow Functions

Arrow functions provide a shorter syntax for writing functions.

They were introduced in ECMAScript 2015 (ES6).

### Traditional Function

```javascript
function add(a, b) {
    return a + b;
}
```

### Arrow Function

```javascript
const add = (a, b) => {
    return a + b;
};
```

Both can perform the same calculation.

### Syntax

```javascript
const functionName = (parameters) => {
    // Function body
};
```

### Example 1: Greeting

```javascript
const greet = () => {
    console.log("Hello World");
};

greet();
```

Output:

```text
Hello World
```

### Example 2: Addition

```javascript
const add = (a, b) => {
    return a + b;
};

console.log(add(10, 20));
```

Output:

```text
30
```

### Example 3: Single-Parameter Arrow Function

Parentheses can be omitted around a single parameter.

```javascript
const square = number => {
    return number * number;
};

console.log(square(5));
```

Output:

```text
25
```

### Example 4: Implicit Return

If an arrow function contains only one expression, braces can be omitted.

The expression is returned automatically.

```javascript
const add = (a, b) => a + b;

console.log(add(10, 20));
```

Output:

```text
30
```

This is called an **Implicit Return**.

### Important Difference

With braces:

```javascript
const square = number => {
    return number * number;
};
```

Without braces:

```javascript
const square = number => number * number;
```

The second version implicitly returns the expression.

But this version does not return the value:

```javascript
const square = number => {
    number * number;
};
```

Why?

Because curly braces create a function body, and there is no explicit `return`.

### Returning an Object from an Arrow Function

Be careful with object literals.

Incorrect:

```javascript
const createStudent = () => {
    name: "Aman"
};
```

This does not return the intended object.

Correct:

```javascript
const createStudent = () => ({
    name: "Aman",
    branch: "CSE"
});

console.log(createStudent());
```

Output:

```text
{ name: 'Aman', branch: 'CSE' }
```

Parentheses make the object literal an expression.

---

# 📊 14. Function Types — Comparison

| Feature | Function Declaration | Function Expression | Arrow Function |
|---|---|---|---|
| Syntax | `function greet(){}` | `const greet = function(){}` | `const greet = () => {}` |
| Name | Normally named | Can be anonymous or named | Usually assigned to a variable |
| Hoisting | Function value available before declaration in its scope | Depends on variable declaration | Depends on variable declaration |
| Own `this` | Yes | Yes | No; inherits surrounding `this` |
| Own `arguments` | Yes | Yes | No |
| Common use | General-purpose functions | Callbacks and assigned functions | Callbacks and concise functions |

⚠️ Arrow functions are not simply shorter replacements for every function.

They have different `this` behaviour and cannot be used as constructors with `new`.

We'll explore these distinctions further in the OOP and scope chapters.

---

# 🎛️ 15. Default Parameters

What happens if a function expects two arguments but receives only one?

Example:

```javascript
function greet(name, message) {

    console.log(message, name);

}

greet("Aman");
```

Output:

```text
undefined Aman
```

The second parameter has no supplied value, so it becomes `undefined`.

We can solve this using default parameters.

### Syntax

```javascript
function functionName(parameter = defaultValue) {
    // Code
}
```

### Example

```javascript
function greet(name = "Guest") {

    console.log("Hello", name);

}

greet("Aman");

greet();
```

Output:

```text
Hello Aman
Hello Guest
```

### Multiple Default Parameters

```javascript
function introduce(name = "Guest", age = 18) {

    console.log("Name:", name);

    console.log("Age:", age);

}

introduce();

introduce("Aman");

introduce("Rahul", 21);
```

Output:

```text
Name: Guest
Age: 18
Name: Aman
Age: 18
Name: Rahul
Age: 21
```

### Important Detail

A default parameter is used when the argument is omitted or explicitly `undefined`.

It is not used for `null`.

```javascript
function greet(name = "Guest") {
    console.log(name);
}

greet(undefined);

greet(null);
```

Output:

```text
Guest
null
```

---

# 🔢 16. Rest Parameters — Introduction

Sometimes a function needs to accept an unknown number of arguments.

JavaScript provides rest parameters.

They use three dots:

```javascript
...
```

Example:

```javascript
function calculateTotal(...numbers) {

    let total = 0;

    for (const number of numbers) {
        total += number;
    }

    return total;

}

console.log(calculateTotal(10, 20));

console.log(calculateTotal(10, 20, 30, 40));
```

Output:

```text
30
100
```

The rest parameter collects remaining arguments into an array.

### Important Rules

- Only one rest parameter is allowed.
- It must be the final parameter.
- It receives the remaining arguments as an array.

Example:

```javascript
function introduce(name, ...skills) {

    console.log("Name:", name);

    console.log("Skills:", skills);

}

introduce("Aman", "C", "Python", "JavaScript");
```

Output:

```text
Name: Aman
Skills: [ 'C', 'Python', 'JavaScript' ]
```

We will explore rest and spread operators in detail in Chapter 14.

---

# 🧠 17. Understanding Function Scope — Introduction

A function can access variables from its surrounding scope.

But variables declared inside a function are not normally accessible outside it.

Example:

```javascript
function greet() {

    let message = "Hello";

    console.log(message);

}

greet();

console.log(message);
```

The first `console.log()` works.

The second produces a `ReferenceError`.

Why?

Because `message` was declared inside the function.

It belongs to the function's local scope.

### Local Variable

```javascript
function calculate() {

    let result = 100;

    console.log(result);

}
```

`result` is local to the function.

### Global Variable

```javascript
const college = "ABC University";

function displayCollege() {

    console.log(college);

}

displayCollege();
```

Output:

```text
ABC University
```

The function can access the variable from its surrounding scope.

⚠️ Scope is a major topic and will be studied deeply in Chapter 10.

---

# 🔄 18. Functions Calling Other Functions

Functions can invoke other functions.

This is called function composition or function chaining in suitable contexts.

Example:

```javascript
function add(a, b) {
    return a + b;
}

function double(value) {
    return value * 2;
}

function displayResult(value) {
    console.log("Final Result:", value);
}

const sum = add(10, 20);

const doubled = double(sum);

displayResult(doubled);
```

Output:

```text
Final Result: 60
```

### Execution Flow

```text
add(10, 20)
      |
      v
     30
      |
      v
 double(30)
      |
      v
     60
      |
      v
displayResult(60)
      |
      v
   Display 60
```

This is how larger programs are built from smaller operations.

---

# 🧪 19. Practical Lab 01 — Basic Calculator Functions

Let's create reusable calculator operations.

```javascript
"use strict";

function add(a, b) {
    return a + b;
}

function subtract(a, b) {
    return a - b;
}

function multiply(a, b) {
    return a * b;
}

function divide(a, b) {

    if (b === 0) {
        return "Cannot divide by zero";
    }

    return a / b;

}

console.log("Addition:", add(10, 5));

console.log("Subtraction:", subtract(10, 5));

console.log("Multiplication:", multiply(10, 5));

console.log("Division:", divide(10, 5));

console.log("Invalid Division:", divide(10, 0));
```

Output:

```text
Addition: 15
Subtraction: 5
Multiplication: 50
Division: 2
Invalid Division: Cannot divide by zero
```

### What Did We Practise?

- Function declarations.
- Parameters.
- Arguments.
- Return values.
- Conditional statements.
- Reusability.

---

# 🧪 20. Practical Lab 02 — Student Result Functions

Let's divide a student result application into reusable functions.

### Requirements

- Calculate total marks.
- Calculate average marks.
- Generate grade.
- Display student result.

### Implementation

```javascript
"use strict";

function calculateTotal(marks) {

    let total = 0;

    for (const mark of marks) {
        total += mark;
    }

    return total;

}

function calculateAverage(total, subjectCount) {

    if (subjectCount === 0) {
        return 0;
    }

    return total / subjectCount;

}

function generateGrade(average) {

    if (average >= 90) {
        return "A+";
    }

    if (average >= 80) {
        return "A";
    }

    if (average >= 70) {
        return "B";
    }

    if (average >= 60) {
        return "C";
    }

    if (average >= 40) {
        return "D";
    }

    return "F";

}

function displayResult(name, total, average, grade) {

    console.log("===== STUDENT RESULT =====");

    console.log("Name:", name);

    console.log("Total:", total);

    console.log("Average:", average);

    console.log("Grade:", grade);

    console.log("==========================");

}

const studentName = "Aman";

const marks = [85, 90, 95];

const total = calculateTotal(marks);

const average = calculateAverage(total, marks.length);

const grade = generateGrade(average);

displayResult(studentName, total, average, grade);
```

Output:

```text
===== STUDENT RESULT =====
Name: Aman
Total: 270
Average: 90
Grade: A+
==========================
```

### Why Is This Design Better?

Each function has a separate responsibility.

| Function | Responsibility |
|---|---|
| `calculateTotal()` | Calculates total marks |
| `calculateAverage()` | Calculates average |
| `generateGrade()` | Determines grade |
| `displayResult()` | Displays the result |

This is a simple example of **Separation of Concerns**.

A function should ideally have one clear responsibility.

---

# 🧪 21. Practical Lab 03 — Function-Based Pattern Generator

Let's combine loops and functions.

### Requirement

Create a function that prints a right-angled triangle.

```javascript
function printTriangle(rows) {

    for (let i = 1; i <= rows; i++) {

        let pattern = "";

        for (let j = 1; j <= i; j++) {
            pattern += "* ";
        }

        console.log(pattern);

    }

}

printTriangle(4);

printTriangle(6);
```

First output:

```text
*
* *
* * *
* * * *
```

Second output:

```text
*
* *
* * *
* * * *
* * * * *
* * * * * *
```

One function can generate patterns of different sizes.

---

# 🧪 22. Practical Lab 04 — Validate Student Data

Let's write a function that validates marks.

```javascript
function validateMarks(marks) {

    if (!Number.isFinite(marks)) {
        return "Marks must be numeric.";
    }

    if (marks < 0 || marks > 100) {
        return "Marks must be between 0 and 100.";
    }

    return "Valid marks.";

}

console.log(validateMarks(85));

console.log(validateMarks(120));

console.log(validateMarks(-10));

console.log(validateMarks("Aman"));
```

Output:

```text
Valid marks.
Marks must be between 0 and 100.
Marks must be between 0 and 100.
Marks must be numeric.
```

This is a small example of reusable validation logic.

---

# 🐛 23. Common Function Errors and Debugging

## Mistake 1: Forgetting to Call the Function

Incorrect:

```javascript
function greet() {
    console.log("Hello");
}
```

Nothing is displayed because the function was not invoked.

Correct:

```javascript
function greet() {
    console.log("Hello");
}

greet();
```

## Mistake 2: Forgetting return

Incorrect:

```javascript
function add(a, b) {
    console.log(a + b);
}

let result = add(10, 20);

console.log(result);
```

Output:

```text
30
undefined
```

Correct:

```javascript
function add(a, b) {
    return a + b;
}
```

## Mistake 3: Incorrect Argument Order

```javascript
function introduce(name, age) {
    console.log(name, age);
}

introduce(20, "Aman");
```

Output:

```text
20 Aman
```

JavaScript maps arguments by position.

Correct:

```javascript
introduce("Aman", 20);
```

## Mistake 4: Code After return

Incorrect:

```javascript
function calculate() {
    return 100;

    console.log("Done");
}
```

The second statement is unreachable.

## Mistake 5: Missing Arrow Function Return

Incorrect:

```javascript
const add = (a, b) => {
    a + b;
};
```

Correct:

```javascript
const add = (a, b) => {
    return a + b;
};
```

Or:

```javascript
const add = (a, b) => a + b;
```

## Mistake 6: Confusing Function Declaration and Expression Hoisting

This works:

```javascript
greet();

function greet() {
    console.log("Hello");
}
```

This does not:

```javascript
greet();

const greet = function () {
    console.log("Hello");
};
```

The second example accesses the `const` binding before initialization and throws a `ReferenceError`.

---

# 🏢 24. Hypothetical Industry Reality Check

## Scenario: Duplicate Calculation Logic in an E-Commerce Application

Imagine a development team is building an online shopping application.

Different parts of the application calculate product totals.

The developer writes:

```javascript
const cart1 = 100 + 200;
const cart2 = 300 + 400;
const cart3 = 500 + 600;
```

Later, the business introduces a discount rule.

Now the developer must update multiple places.

This creates duplicated logic and increases the risk of inconsistent calculations.

### 🚨 Problem

The application has no centralized reusable calculation logic.

### 🔍 Root Cause

The developer did not use functions to encapsulate repeated behaviour.

### 🛠️ Better Implementation

```javascript
function calculateCartTotal(price, quantity) {

    if (
        !Number.isFinite(price) ||
        !Number.isInteger(quantity) ||
        price < 0 ||
        quantity < 0
    ) {
        return null;
    }

    return price * quantity;

}

console.log(calculateCartTotal(100, 2));

console.log(calculateCartTotal(300, 3));

console.log(calculateCartTotal(500, 4));
```

Output:

```text
200
900
2000
```

### Testing

Test:

| Price | Quantity | Expected |
|---:|---:|---|
| 100 | 2 | 200 |
| 300 | 3 | 900 |
| 0 | 5 | 0 |
| -100 | 2 | Invalid |
| 100 | -2 | Invalid |

### Engineering Improvements

A production implementation should:

1. Centralize business logic.
2. Validate all inputs.
3. Use consistent return values or error handling.
4. Write automated unit tests.
5. Avoid duplicated calculations.
6. Document function behaviour.

### Career Connection

Function design is essential in:

- Backend APIs.
- Frontend applications.
- Android development tools.
- Open-source libraries.
- Testing frameworks.
- Large software systems.

💡 Functions are one of the foundations of modular software architecture.

**This is a hypothetical engineering scenario.**

---

# 🧪 25. Unit Testing — Introduction

A function should be tested independently.

Consider:

```javascript
function add(a, b) {
    return a + b;
}
```

We can test it manually:

```javascript
console.assert(add(2, 3) === 5, "Addition failed");

console.assert(add(0, 0) === 0, "Zero test failed");

console.assert(add(-2, 2) === 0, "Negative test failed");
```

If an assertion fails, the console reports the failure.

### Why Test Functions?

- Verify expected behaviour.
- Detect regressions.
- Check boundary conditions.
- Make refactoring safer.
- Improve software reliability.

💡 A reusable function is easier to test than a large block of tightly coupled code.

We'll study dedicated testing practices in the engineering portion of this module.

---

# 🎓 26. AKTU Examination Preparation

## 2-Mark Questions

1. Define a function in JavaScript.
2. What is function invocation?
3. Define parameters and arguments.
4. What is a return statement?
5. What is a function expression?
6. What is an arrow function?
7. Define default parameters.
8. What is an anonymous function?

## 5-Mark Questions

1. Explain function declaration and invocation with examples.
2. Differentiate between parameters and arguments.
3. Explain the return statement with a suitable example.
4. Differentiate between `return` and `console.log()`.
5. Explain function expressions.
6. Explain arrow functions with examples.
7. Explain default parameters.
8. Differentiate between function declarations and function expressions.

## 10-Mark Questions

1. Explain functions in JavaScript with syntax, declaration, invocation, parameters and return values.
2. Explain different ways of defining functions in JavaScript with suitable examples.
3. Explain arrow functions and compare them with traditional functions.
4. Develop a JavaScript program using functions to calculate student results.
5. Explain function parameters, arguments and default parameters with examples.

### 📝 Exam Writing Strategy

For a 10-mark function question:

1. Write the definition.
2. Explain function syntax.
3. Explain declaration and invocation.
4. Differentiate parameters and arguments.
5. Explain return values.
6. Provide a complete program.
7. Show output.

---

# 💼 27. Interview Preparation

### Q1. What is a function?

A function is a reusable block of code designed to perform a particular operation when invoked.

### Q2. What is the difference between parameters and arguments?

Parameters are variables defined in a function declaration. Arguments are the values passed during function invocation.

### Q3. What happens if a function has no return statement?

It returns `undefined` when it finishes without explicitly returning a value.

### Q4. What is the difference between return and console.log?

`return` sends a value to the caller and terminates the function. `console.log()` displays information in the console.

### Q5. What is an arrow function?

An arrow function is a function expression that uses the `=>` syntax.

### Q6. What is an anonymous function?

An anonymous function is a function without an explicit function name.

### Q7. What are default parameters?

Default parameters provide fallback values when arguments are omitted or explicitly passed as `undefined`.

### Q8. What is a rest parameter?

A rest parameter collects remaining arguments into an array.

### Q9. Are arrow functions hoisted?

Arrow functions assigned to variables follow the hoisting rules of their variable declarations. A `const`-assigned arrow function cannot be invoked before initialization.

### Q10. Can a function call another function?

Yes. Functions can invoke other functions, allowing programs to be divided into reusable operations.

---

# 🧠 28. Knowledge Check — Your Turn!

Now it's your turn to think like an engineer. 😎

Don't execute the code immediately. Predict the output and explain your reasoning.

## Challenge 1 — Basic Function

```javascript
function greet() {
    console.log("Hello");
}

greet();

greet();
```

How many times does the function execute?

## Challenge 2 — Parameters

```javascript
function calculate(a, b) {
    console.log(a + b);
}

calculate(10, 20);

calculate(5, 15);
```

Predict the output.

## Challenge 3 — Return

```javascript
function multiply(a, b) {
    return a * b;
}

let result = multiply(5, 4);

console.log(result);
```

Explain how the result reaches the variable.

## Challenge 4 — Missing Return

```javascript
function add(a, b) {
    console.log(a + b);
}

let result = add(10, 20);

console.log(result);
```

Why are there two different outputs?

## Challenge 5 — Arrow Function

```javascript
const square = number => number * number;

console.log(square(5));
```

Rewrite this using a normal function declaration.

## Challenge 6 — Default Parameters

```javascript
function greet(name = "Guest") {
    return "Hello " + name;
}

console.log(greet("Aman"));

console.log(greet());
```

Predict the output.

## Challenge 7 — Function Composition

```javascript
function add(a, b) {
    return a + b;
}

function double(number) {
    return number * 2;
}

console.log(double(add(5, 10)));
```

Dry-run the nested function calls.

## Challenge 8 — Engineering Challenge

Build a **Student Result Management Module** using separate functions.

Requirements:

1. `calculateTotal(marks)` — calculate total marks.
2. `calculateAverage(total, count)` — calculate average.
3. `generateGrade(average)` — return the grade.
4. `isPassed(average)` — return a Boolean.
5. `displayResult(student)` — display the final result.

Use:

- Function declarations.
- Parameters.
- Return values.
- Conditional statements.
- Loops.

Do not place the entire program inside one function.

---

# 🏆 29. Difficulty Levels

| Level | Challenge | Skills Tested |
|---|---|---|
| 🟢 Beginner | Write an addition function | Basic functions |
| 🟡 Intermediate | Build a reusable calculator | Parameters and return values |
| 🔴 Engineering Challenge | Build a student result module | Modular programming and testing |

---

# ✅ 30. Chapter Completion Checklist

- [ ] I understand functions.
- [ ] I understand why functions are needed.
- [ ] I can declare functions.
- [ ] I can invoke functions.
- [ ] I understand parameters and arguments.
- [ ] I can return values.
- [ ] I understand return vs console.log().
- [ ] I understand function expressions.
- [ ] I can write arrow functions.
- [ ] I understand implicit returns.
- [ ] I can use default parameters.
- [ ] I understand rest parameters.
- [ ] I understand function scope at an introductory level.
- [ ] I can call one function from another.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.

---

# 🚀 31. What's Next?

## CHAPTER 10 — Scope, Hoisting & Closures

Now that we know how functions work, we need to understand how JavaScript manages variables around them.

Upcoming topics:

- Global scope.
- Function scope.
- Block scope.
- Lexical scope.
- Scope chain.
- Variable shadowing.
- Hoisting.
- Temporal Dead Zone.
- Closures.
- Practical closure examples.
- Memory and function behaviour.

🔥 **Internship Day 10:** Understanding how JavaScript manages variable visibility, execution contexts and retained references.

---

> 💡 **Final Engineering Advice**
>
> A beginner writes code to make a task work.
>
> An engineer designs reusable components that make the task easier to maintain, test and extend.
>
> Functions are your first major step toward that engineering mindset. 🚀
