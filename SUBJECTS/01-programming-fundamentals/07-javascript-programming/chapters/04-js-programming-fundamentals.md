# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🚀 CHAPTER 04 — JavaScript Syntax, Statements & Program Execution

> 🎯 **Internship Day 04:** Learning to write code that a JavaScript engine can correctly understand and execute.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand what programming language syntax means.
- Differentiate between statements and expressions.
- Identify identifiers, keywords and literals.
- Understand JavaScript blocks and code structure.
- Use semicolons correctly.
- Understand Automatic Semicolon Insertion (ASI).
- Write single-line and multi-line comments.
- Understand whitespace and formatting.
- Identify syntax, runtime and logical errors.
- Understand how JavaScript executes a program.
- Understand JavaScript strict mode.
- Understand how JavaScript is loaded into an HTML document.

💡 **Our goal:** Not just writing code that works, but understanding why it works.

---

# 🧠 2. What Is Syntax?

Imagine you're communicating with another person.

You cannot randomly arrange words and expect a meaningful sentence.

For example:

❌ Incorrect:

```text
Eating I am food.
```

✅ Correct:

```text
I am eating food.
```

Programming languages also have rules.

These rules are called **Syntax**.

### 📖 Definition

Syntax is the set of grammatical rules that defines how instructions, expressions and other language elements must be written in a programming language.

In simple words:

🧠 Syntax = Rules for writing valid code.

### JavaScript Example

```javascript
console.log("Hello World");
```

Let's understand its components:

| Component | Meaning |
|---|---|
| `console` | Object |
| `.` | Property access operator |
| `log` | Method |
| `()` | Function/method call syntax |
| `"Hello World"` | String literal |
| `;` | Statement terminator |

The JavaScript engine understands this structure according to JavaScript's language grammar.

### ❌ Invalid Syntax

```javascript
console.log("Hello World"
```

The closing parenthesis is missing.

The engine cannot correctly parse the statement.

This produces a syntax error.

---

# 🧩 3. Statements vs Expressions

This is one of the most important concepts in JavaScript.

Let's understand it carefully.

## 3.1 What Is an Expression?

An expression is a piece of code that evaluates to a value.

📌 Remember:

**Expression → Produces a value.**

Example:

```javascript
10 + 20
```

Result:

```text
30
```

Other examples:

```javascript
5 * 4
```

```javascript
"Hello" + " World"
```

```javascript
10 > 5
```

Their results are:

```text
20
"Hello World"
true
```

Expressions can be simple or complex.

### More Examples

```javascript
10
```

A numeric literal is an expression.

```javascript
"JavaScript"
```

A string literal is an expression.

```javascript
age + 5
```

An arithmetic expression.

```javascript
user.name
```

A property access expression.

```javascript
calculateTotal(100, 200)
```

A function call expression.

## 3.2 What Is a Statement?

A statement is an instruction that performs an action or controls program execution.

📌 Remember:

**Statement → An instruction executed by the program.**

Example:

```javascript
let age = 20;
```

This is a variable declaration statement.

Another example:

```javascript
console.log("Hello");
```

This is an expression statement.

More examples:

```javascript
if (age >= 18) {
    console.log("Adult");
}
```

```javascript
for (let i = 0; i < 5; i++) {
    console.log(i);
}
```

### 🔥 Difference Between Statement and Expression

| Expression | Statement |
|---|---|
| Produces a value | Performs an instruction |
| Can be part of another expression | Organizes program execution |
| Example: `10 + 20` | Example: `let x = 10;` |
| Example: `age > 18` | Example: `if (age > 18) {}` |
| Can appear inside expressions | Not every statement can be used as an expression |

### Important Concept

An expression can become an expression statement when used as a standalone statement.

Example:

```javascript
10 + 20;
```

The expression evaluates to `30`, but the resulting value is discarded.

Another example:

```javascript
console.log(10 + 20);
```

Here:

- `10 + 20` is an expression.
- `console.log(10 + 20)` is a function call expression.
- The entire line is an expression statement.

🧠 **Internship Tip:** Understanding expressions and statements will help you read complex JavaScript code, debug applications and understand control flow.

---

# 🏷️ 4. Identifiers in JavaScript

Before using variables, functions and objects, we need names.

These names are called **Identifiers**.

### 📖 Definition

An identifier is a name used to identify a variable, function, class or another named program entity.

Example:

```javascript
let studentName = "Aman";

function calculateMarks() {
    console.log("Calculating...");
}
```

Here:

- `studentName` is an identifier.
- `calculateMarks` is an identifier.

## 4.1 Identifier Naming Rules

JavaScript follows specific naming rules.

### Rule 1: Letters, digits, underscore and dollar sign are allowed.

```javascript
let student;
let student1;
let _student;
let $student;
```

### Rule 2: An identifier cannot begin with a digit.

❌ Incorrect:

```javascript
let 1student = "Aman";
```

✅ Correct:

```javascript
let student1 = "Aman";
```

### Rule 3: Spaces are not allowed.

❌ Incorrect:

```javascript
let student name = "Aman";
```

✅ Correct:

```javascript
let studentName = "Aman";
```

### Rule 4: JavaScript is case-sensitive.

```javascript
let age = 20;
let Age = 25;

console.log(age);
console.log(Age);
```

Output:

```text
20
25
```

`age` and `Age` are different identifiers.

### Rule 5: Reserved keywords cannot be used as identifiers.

❌ Incorrect:

```javascript
let if = 20;
let class = "CSE";
```

Because `if` and `class` are reserved keywords.

## 4.2 Common Naming Conventions

JavaScript developers commonly use camelCase.

```javascript
let studentName;
let totalMarks;
let userAccountBalance;
```

Other conventions:

| Convention | Example | Common Usage |
|---|---|---|
| camelCase | `studentName` | Variables and functions |
| PascalCase | `StudentProfile` | Classes and constructors |
| UPPER_SNAKE_CASE | `MAX_LIMIT` | Constants by convention |
| snake_case | `student_name` | Less common in JavaScript |

💡 Note: These are conventions, not all mandatory language rules.

---

# 🔑 5. JavaScript Keywords

Keywords are reserved words that have special meaning in JavaScript.

Examples:

```javascript
let
const
var
if
else
for
while
function
return
class
new
this
try
catch
```

Example:

```javascript
let age = 20;

if (age >= 18) {
    console.log("Eligible");
}
```

Here:

- `let` declares a variable.
- `if` starts a conditional statement.
- `console.log()` displays output.

⚠️ You cannot freely use reserved keywords as variable or function names.

---

# 💎 6. Literals in JavaScript

A literal is a value written directly in source code.

Examples:

### Number Literals

```javascript
100
25.5
-10
```

### String Literals

```javascript
"Aman"
'JavaScript'
`Hello World`
```

### Boolean Literals

```javascript
true
false
```

### Array Literal

```javascript
[10, 20, 30]
```

### Object Literal

```javascript
{
    name: "Aman",
    age: 20
}
```

### Null Literal

```javascript
null
```

Example program:

```javascript
let name = "Aman";
let age = 20;
let isStudent = true;

console.log(name);
console.log(age);
console.log(isStudent);
```

Output:

```text
Aman
20
true
```

📌 Detailed data types and variable behaviour will be covered in Chapter 05.

---

# 🧱 7. Blocks in JavaScript

A block is a group of statements enclosed inside curly braces `{}`.

Example:

```javascript
{
    let name = "Aman";
    console.log(name);
}
```

The curly braces define a block.

## 7.1 Blocks with Conditional Statements

```javascript
let age = 20;

if (age >= 18) {
    console.log("You are an adult.");
    console.log("You can vote.");
}
```

Both statements belong to the `if` block.

## 7.2 Nested Blocks

A block can contain another block.

```javascript
if (true) {

    console.log("Outer block");

    {
        console.log("Inner block");
    }

}
```

Output:

```text
Outer block
Inner block
```

## 7.3 Why Are Blocks Important?

Blocks help developers:

- Group related statements.
- Organize code.
- Structure conditional statements.
- Structure loops.
- Define block scopes.

⚠️ Important:

Blocks and scopes are related, but they are not identical concepts in every situation.

For example, `var` does not have ordinary block scope, whereas `let` and `const` do.

We will explore scope in Chapter 10.

---

# ➡️ 8. Semicolons in JavaScript

A semicolon `;` is used to terminate many JavaScript statements.

Example:

```javascript
let age = 20;

console.log(age);

let name = "Aman";
```

Semicolons make statement boundaries explicit.

## 8.1 Are Semicolons Mandatory?

JavaScript has a feature called:

**Automatic Semicolon Insertion (ASI).**

The JavaScript parser can automatically insert semicolons in certain situations.

Example:

```javascript
let a = 10
let b = 20

console.log(a + b)
```

Output:

```text
30
```

This works because JavaScript can insert semicolons where the grammar permits.

## 8.2 ASI Does Not Mean Semicolons Are Unnecessary Everywhere

Consider:

```javascript
function getNumber() {
    return
    100;
}

console.log(getNumber());
```

Output:

```text
undefined
```

Why?

Because JavaScript inserts a semicolon after `return`.

The effective structure becomes:

```javascript
function getNumber() {
    return;
    100;
}
```

The function returns before reaching `100`.

### Correct Version

```javascript
function getNumber() {
    return 100;
}

console.log(getNumber());
```

Output:

```text
100
```

🔥 This is a famous JavaScript interview concept.

## 8.3 Another ASI Example

```javascript
let result = 10

(function () {
    console.log("Hello");
})();
```

This can produce an error because JavaScript may interpret the following parenthesized expression as continuing the previous expression.

A safer version:

```javascript
let result = 10;

(function () {
    console.log("Hello");
})();
```

### Best Practice

For beginner and professional code:

✅ Use semicolons consistently.

```javascript
let name = "Aman";
let age = 20;

console.log(name);
console.log(age);
```

---

# 📏 9. Whitespace and Formatting

Whitespace includes:

- Spaces
- Tabs
- Newlines

JavaScript generally ignores whitespace where it does not affect tokenization or syntax.

Example:

```javascript
let age=20;
console.log(age);
```

And:

```javascript
let age = 20;

console.log(age);
```

Both produce the same result.

However, formatting improves readability.

## 9.1 Good Formatting

```javascript
let studentName = "Aman";
let totalMarks = 450;

if (totalMarks >= 400) {
    console.log("Excellent performance");
}
```

## 9.2 Bad Formatting

```javascript
let studentName="Aman";let totalMarks=450;if(totalMarks>=400){console.log("Excellent performance");}
```

Both may execute, but the first is easier to understand and maintain.

### Professional Formatting Tools

Developers use tools such as:

- Prettier — automatic code formatting.
- ESLint — code quality and potential error detection.
- EditorConfig — consistent editor settings.

💡 Formatting is not merely decoration. Readable code reduces maintenance and debugging costs.

---

# 💬 10. Comments in JavaScript

Comments are explanations written inside source code.

The JavaScript engine ignores comments during normal program execution.

There are two common comment styles.

## 10.1 Single-Line Comments

Use `//`.

```javascript
// This is a single-line comment

let age = 20;
console.log(age);
```

## 10.2 Multi-Line Comments

Use `/* */`.

```javascript
/*
This is a multi-line comment.
It can contain multiple lines.
*/

let name = "Aman";
console.log(name);
```

## 10.3 Inline Comments

```javascript
let price = 500; // Product price
let quantity = 2; // Number of products
```

## 10.4 Good vs Bad Comments

❌ Bad:

```javascript
// Add 10 to age
age = age + 10;
```

The code already explains what it does.

✅ Better:

```javascript
// Apply the age adjustment required by the business rule.
age = age + 10;
```

A useful comment explains **why**, not merely what the code does.

⚠️ Avoid outdated comments. Incorrect comments can be more harmful than having no comments.

---

# ⚙️ 11. How JavaScript Executes a Program

Now let's connect our previous chapter with practical code execution.

Remember:

🧠 JavaScript engine → Executes JavaScript code.

For a simple synchronous script, execution generally follows the written order.

Example:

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

The statements execute in order.

## 11.1 Step-by-Step Dry Run

Program:

```javascript
let a = 10;

let b = 20;

let sum = a + b;

console.log(sum);
```

Dry run:

| Step | Instruction | Result |
|---|---|---|
| 1 | `let a = 10` | `a` gets 10 |
| 2 | `let b = 20` | `b` gets 20 |
| 3 | `let sum = a + b` | `sum` gets 30 |
| 4 | `console.log(sum)` | Displays 30 |

Output:

```text
30
```

## 11.2 Function Calls

Consider:

```javascript
console.log("Start");

function greet() {
    console.log("Hello");
}

greet();

console.log("End");
```

Output:

```text
Start
Hello
End
```

The function declaration defines the function.

The function call:

```javascript
greet();
```

executes its body.

📌 Deeper function concepts will be covered in Chapter 09.

## 11.3 Execution and the Call Stack

When JavaScript executes a function, the engine manages function execution using execution contexts and a call stack.

Example:

```javascript
function first() {
    second();
}

function second() {
    console.log("Inside second");
}

first();
```

Simplified execution:

1. Global code begins execution.
2. `first()` is called.
3. `first()` calls `second()`.
4. `second()` executes.
5. `second()` finishes.
6. `first()` finishes.

Output:

```text
Inside second
```

This is a simplified view of call-stack behaviour.

---

# 🚨 12. Types of Programming Errors

A programmer must understand different types of errors.

There are three important categories.

## 12.1 Syntax Error

A syntax error occurs when code violates JavaScript grammar.

Example:

```javascript
console.log("Hello"
```

The closing parenthesis is missing.

The parser cannot correctly understand the statement.

## 12.2 Runtime Error

A runtime error occurs while the program is executing.

Example:

```javascript
let user = null;

console.log(user.name);
```

The program attempts to access a property on `null`.

This produces a `TypeError`.

## 12.3 Logical Error

A logical error occurs when the program executes but produces an incorrect result.

Example:

```javascript
let length = 10;
let width = 5;

let area = length + width;

console.log(area);
```

Output:

```text
15
```

But the correct rectangle area is:

```text
50
```

Why?

Because the programmer used addition instead of multiplication.

Correct:

```javascript
let area = length * width;

console.log(area);
```

### Comparison Table

| Error | Meaning | Example |
|---|---|---|
| Syntax Error | Invalid grammar | Missing `)` |
| Runtime Error | Failure during execution | Accessing property of `null` |
| Logical Error | Incorrect program logic | Using `+` instead of `*` |

💡 Engineering lesson:

A program can have no syntax errors and still be completely wrong.

Testing is necessary to identify logical errors.

---

# 🔒 13. Strict Mode in JavaScript

JavaScript supports a feature called **Strict Mode**.

Strict mode applies stricter rules to JavaScript code and helps identify certain programming mistakes.

It is enabled using:

```javascript
"use strict";
```

Example:

```javascript
"use strict";

let age = 20;

console.log(age);
```

## 13.1 Example Without Strict Mode

In a classic non-module script:

```javascript
name = "Aman";

console.log(name);
```

This can create an accidental global variable in non-strict mode.

## 13.2 Example With Strict Mode

```javascript
"use strict";

name = "Aman";

console.log(name);
```

This throws a `ReferenceError` because `name` was not declared.

Correct:

```javascript
"use strict";

let name = "Aman";

console.log(name);
```

## 13.3 Important Rules

- Strict mode prevents certain unsafe or error-prone behaviours.
- It catches some mistakes earlier.
- It changes the behaviour of certain JavaScript operations.
- It can be enabled for an entire script or a function.

Example:

```javascript
function calculate() {
    "use strict";

    let result = 10;

    console.log(result);
}
```

### Important Modern JavaScript Detail

JavaScript modules automatically operate in strict mode.

Example:

```javascript
import { calculate } from "./math.js";
```

A module does not need `"use strict"` to enable strict mode.

---

# 🌐 14. Loading JavaScript in HTML

JavaScript is commonly used with HTML to create interactive websites.

There are several ways to include JavaScript.

## 14.1 Inline JavaScript

```html
<!DOCTYPE html>
<html>
<head>
    <title>JavaScript Demo</title>
</head>
<body>

    <h1>Hello World</h1>

    <script>
        console.log("JavaScript is running!");
    </script>

</body>
</html>
```

JavaScript is written directly inside the HTML file.

## 14.2 External JavaScript

Create two files.

**index.html**

```html
<!DOCTYPE html>
<html>
<head>
    <title>JavaScript Demo</title>
</head>
<body>

    <h1>Welcome</h1>

    <script src="script.js"></script>

</body>
</html>
```

**script.js**

```javascript
console.log("External JavaScript is running!");
```

This approach separates HTML and JavaScript.

It is generally better for organizing larger applications.

## 14.3 The `defer` Attribute

```html
<script src="script.js" defer></script>
```

With a classic external script using `defer`:

- The browser downloads the script while parsing HTML.
- Script execution waits until HTML parsing is complete.
- Deferred scripts execute in document order.
- The script executes before the `DOMContentLoaded` event.

This is useful when JavaScript needs the HTML document to be parsed first.

## 14.4 The `async` Attribute

```html
<script src="script.js" async></script>
```

With `async`:

- The browser downloads the script asynchronously.
- The script executes as soon as it is ready.
- It can execute before HTML parsing is complete.
- Execution order among multiple async scripts is not guaranteed.

Use it when script execution does not depend on a particular script order or document parsing completion.

## 14.5 JavaScript Modules

```html
<script type="module" src="script.js"></script>
```

Modules provide a way to organize JavaScript into separate files.

They support:

- `import`
- `export`
- Module scope
- Strict mode by default

Module scripts are deferred automatically.

### Comparison

| Feature | Normal Script | `defer` | `async` | Module |
|---|---|---|---|---|
| Downloads while parsing | Usually no | Yes | Yes | Yes |
| Execution timing | Immediately when encountered | After parsing | As soon as ready | After parsing |
| Preserves order | Yes, for normal scripts | Yes, among deferred classic scripts | No | Yes, for module dependency evaluation |
| Strict mode | Not by default | Not by default | Not by default | Yes |

⚠️ This table describes the common external-script behaviour. Inline scripts and module dependency handling have additional rules.

---

# 🖥️ 15. Browser vs Node.js Execution

JavaScript can run in different environments.

Two common environments are:

1. Browser
2. Node.js

### Browser Example

```javascript
console.log("Running in Browser");

console.log(window);
```

The browser provides the `window` object.

### Node.js Example

```javascript
console.log("Running in Node.js");

console.log(process.version);
```

Node.js provides the `process` object.

### Important Difference

```javascript
console.log(window);
```

This works in a normal browser environment.

It generally produces a `ReferenceError` in Node.js because Node.js does not provide the browser's `window` object.

Similarly, browser APIs such as the DOM are not automatically available in ordinary Node.js programs.

---

# 🧪 16. Practical Lab — Build Your First Structured Program

Now we move from theory to engineering practice. 🚀

## Lab 1: Student Introduction Program

Create a file:

```text
student.js
```

Write:

```javascript
// Student Information Program

"use strict";

// Student details
let studentName = "Aman";
let course = "Computer Science";
let semester = 3;

// Display information
console.log("===== STUDENT PROFILE =====");

console.log("Name:", studentName);
console.log("Course:", course);
console.log("Semester:", semester);

console.log("===========================");
```

Expected output:

```text
===== STUDENT PROFILE =====
Name: Aman
Course: Computer Science
Semester: 3
===========================
```

### What Did We Practise?

- Comments
- Identifiers
- Literals
- Variable declarations
- Statements
- Expressions
- Semicolons
- Program execution order
- Strict mode

## Lab 2: Identify Statements and Expressions

Study this code:

```javascript
let a = 10;

let b = 20;

let result = a + b;

console.log(result);
```

Identify:

1. Variable declaration statements.
2. Arithmetic expression.
3. Function call expression.
4. Expression statement.

Try answering before checking the solution.

**Solution:**

| Code | Classification |
|---|---|
| `let a = 10;` | Variable declaration statement |
| `let b = 20;` | Variable declaration statement |
| `a + b` | Arithmetic expression |
| `let result = a + b;` | Variable declaration statement |
| `console.log(result)` | Function call expression |
| `console.log(result);` | Expression statement |

## Lab 3: Debug the Syntax

Find and correct the mistakes.

```javascript
let student name = "Aman"

console.log("Student Details"

let age = 20;

console.log(age;
```

Expected corrected version:

```javascript
let studentName = "Aman";

console.log("Student Details");

let age = 20;

console.log(age);
```

---

# 🏢 17. Hypothetical Industry Reality Check

## Scenario: Student Management Application

Imagine a software team is developing a student management application.

The application displays:

- Student name
- Semester
- Attendance
- Examination marks

A developer writes:

```javascript
let studentName = "Aman"

console.log("Student:", studentName

let attendance = 85;

console.log("Attendance:", attendance);
```

### Problem

The application fails to execute because the code contains a syntax error.

### Root Cause

The developer forgot to close a function call.

```javascript
console.log("Student:", studentName
```

### Engineering Solution

Correct the statement:

```javascript
console.log("Student:", studentName);
```

### Testing

Run:

```bash
node --check student.js
```

This checks the JavaScript file for syntax errors without executing the program.

Then run:

```bash
node student.js
```

### Production-Level Lesson

A software engineer should:

1. Follow consistent coding conventions.
2. Use automated formatting.
3. Run static analysis.
4. Perform syntax checks.
5. Test application behaviour.
6. Review code before merging changes.

### Career Connection

These practices are useful when contributing to:

- Open-source JavaScript projects.
- Web applications.
- Android development tooling.
- Node.js backend systems.
- Developer automation tools.

💡 A developer's responsibility is not just writing code. It is producing code that other developers can understand, test and maintain.

---

# 🎓 18. AKTU Examination Preparation

## 2-Mark Questions

1. Define JavaScript syntax.
2. What is an expression?
3. What is a statement?
4. Define an identifier.
5. What are JavaScript comments?
6. What is strict mode?
7. What is Automatic Semicolon Insertion?

## 5-Mark Questions

1. Differentiate between statements and expressions with examples.
2. Explain identifier naming rules in JavaScript.
3. Explain different types of comments in JavaScript.
4. Explain Automatic Semicolon Insertion with examples.
5. Differentiate between syntax, runtime and logical errors.

## 10-Mark Questions

1. Explain JavaScript syntax, statements, expressions, identifiers and literals with suitable examples.
2. Explain how JavaScript code is executed and discuss different types of programming errors.
3. Explain different methods of including JavaScript in HTML. Discuss `defer`, `async` and module scripts.

### Exam Tip 📝

For comparison-based questions:

- Start with a definition.
- Use a comparison table.
- Provide at least one code example.
- Mention the output where applicable.

This makes your answers easier to evaluate.

---

# 💼 19. Interview Preparation

### Q1. What is the difference between a statement and an expression?

An expression evaluates to a value, whereas a statement represents an instruction or a control-flow construct.

### Q2. Is JavaScript case-sensitive?

Yes. `name`, `Name` and `NAME` are different identifiers.

### Q3. What is Automatic Semicolon Insertion?

ASI is a JavaScript parsing mechanism that automatically inserts semicolons at certain permitted locations when they are omitted.

### Q4. What happens when a syntax error occurs?

The JavaScript parser cannot successfully parse the affected script or module, so execution of that script or module does not proceed normally.

### Q5. What is strict mode?

Strict mode enables stricter language rules and catches certain programming mistakes that may otherwise be allowed.

### Q6. What is the difference between `async` and `defer`?

Both allow external scripts to download without blocking HTML parsing during the download.

- `defer`: Executes after HTML parsing and preserves order among deferred classic scripts.
- `async`: Executes as soon as downloading finishes; order is not guaranteed.

### Q7. Does Node.js support JavaScript?

Yes. Node.js uses the V8 JavaScript engine and provides a server-side JavaScript runtime environment.

---

# 🧠 20. Knowledge Check — Your Turn!

Don't immediately search for answers. Think like a developer. 😎

## Challenge 1 — Output Prediction

What will this program print?

```javascript
console.log("A");

let x = 10 + 20;

console.log(x);

console.log("B");
```

Explain the execution order.

## Challenge 2 — ASI

What is the output?

```javascript
function getValue() {
    return
    50;
}

console.log(getValue());
```

Why?

## Challenge 3 — Error Identification

Identify the error type:

```javascript
let number = 10;

console.log(number.toUpperCase());
```

Is it a syntax error, runtime error or logical error?

## Challenge 4 — Statements vs Expressions

Classify the following:

```javascript
10 + 20;

let age = 20;

age > 18;

console.log(age);
```

## Challenge 5 — Engineering Challenge

Write a JavaScript program that displays:

```text
===== MY PROFILE =====
Name: Aman
Branch: CSE
Year: Second Year
Goal: Open Source Engineer
======================
```

Requirements:

- Use meaningful identifiers.
- Use comments.
- Use consistent semicolons.
- Use proper indentation.
- Use `console.log()` for output.

---

# 🏆 21. Difficulty Levels

| Level | Task | Skill Tested |
|---|---|---|
| 🟢 Beginner | Identify statements and expressions | Syntax understanding |
| 🟡 Intermediate | Debug a program with multiple syntax errors | Debugging |
| 🔴 Engineering Challenge | Build a formatted student profile program | Code organization |

---

# ✅ 22. Chapter Completion Checklist

Before moving to Chapter 05, verify your understanding.

- [ ] I understand JavaScript syntax.
- [ ] I can differentiate statements and expressions.
- [ ] I understand identifiers and naming conventions.
- [ ] I can identify JavaScript keywords.
- [ ] I understand literals.
- [ ] I can create blocks.
- [ ] I understand semicolons and ASI.
- [ ] I understand whitespace and formatting.
- [ ] I can write comments.
- [ ] I understand program execution order.
- [ ] I can differentiate syntax, runtime and logical errors.
- [ ] I understand strict mode.
- [ ] I understand how JavaScript is loaded into HTML.
- [ ] I completed the practical exercises.
- [ ] I can explain the knowledge-check answers.

---

# 🚀 23. What's Next?

## CHAPTER 05 — Variables, Constants & Data Types

In the next chapter, we'll explore:

- `var`, `let` and `const`
- Primitive data types
- Reference types
- Dynamic typing
- `typeof` operator
- Undefined vs null
- Memory and variable references
- Mutability and immutability
- Practical debugging exercises

🔥 **Internship Day 05:** Understanding how JavaScript stores, represents and manages data.

---

**Remember:** Don't memorize code blindly. Understand what the engine reads, what the program executes and why the output appears. That's how you become an engineer rather than just a code typist. 💻🚀
