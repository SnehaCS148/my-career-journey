# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🚀 CHAPTER 05 — Variables, Constants & Data Types

> 🎯 **Internship Day 05:** Understanding how JavaScript represents, stores, accesses and manages data.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand variables and their purpose.
- Differentiate between `var`, `let` and `const`.
- Understand declaration, initialization and reassignment.
- Understand JavaScript's primitive data types.
- Understand reference types.
- Explain dynamic typing.
- Use the `typeof` operator.
- Differentiate between `undefined` and `null`.
- Understand mutability and immutability.
- Understand variable scope at an introductory level.
- Debug common variable and data-type errors.
- Apply these concepts in a practical application.

💡 **Our engineering goal:** Learn how to manage data correctly rather than simply memorizing variable syntax.

---

# 🧠 2. What Is a Variable?

Imagine you are developing a student management application.

You need to store:

- Student name.
- Age.
- College.
- Semester.
- Marks.
- Attendance.

Where will you keep this information while your program runs?

You need a way to represent and access data.

That is where variables come in.

### 📖 Definition

A variable is a named binding that allows a program to access a value.

In simple language:

🧠 A variable is a name associated with a value.

### Example

```javascript
let studentName = "Aman";

console.log(studentName);
```

Output:

```text
Aman
```

Let's understand the code:

| Component | Meaning |
|---|---|
| `let` | Declares a variable |
| `studentName` | Variable identifier |
| `=` | Assignment operator |
| `"Aman"` | String value |
| `;` | Statement terminator |

### 🧪 Another Example

```javascript
let age = 20;

let marks = 85;

let isStudent = true;

console.log(age);
console.log(marks);
console.log(isStudent);
```

Output:

```text
20
85
true
```

Three different variables hold three different values.

---

# 📦 3. Understanding Variables Through a Real-Life Analogy

Imagine a storage room.

You have three labelled boxes:

📦 Box A → Student Name  
📦 Box B → Age  
📦 Box C → Marks

Inside these boxes, you keep information.

In programming:

```javascript
let name = "Aman";
let age = 20;
let marks = 85;
```

Think of:

- `name` as a label associated with a value.
- `age` as another label.
- `marks` as another label.

⚠️ Important technical clarification:

A JavaScript variable is not literally a physical box in memory. It is a binding between an identifier and a value. The actual storage and memory representation are implementation details handled by the JavaScript engine.

This distinction becomes important when we study objects and references.

---

# 🏷️ 4. Variable Declaration, Initialization and Reassignment

These three terms are frequently used in programming.

Let's understand their differences.

## 4.1 Declaration

Declaration means introducing a variable name.

```javascript
let age;
```

Here, we have declared `age`, but we have not assigned a value.

For a `let` variable, its initial value is `undefined`.

```javascript
console.log(age);
```

Output:

```text
undefined
```

## 4.2 Initialization

Initialization means assigning the initial value to a variable.

```javascript
let age = 20;
```

Here:

- `age` is declared.
- `20` is assigned as its initial value.

## 4.3 Reassignment

Reassignment means assigning another value to an existing variable.

```javascript
let age = 20;

age = 21;

console.log(age);
```

Output:

```text
21
```

The variable now refers to the newly assigned value.

### Comparison

| Operation | Example | Meaning |
|---|---|---|
| Declaration | `let age;` | Introduces a variable |
| Initialization | `let age = 20;` | Assigns its initial value |
| Reassignment | `age = 21;` | Assigns another value |

### 🧠 Dry Run

```javascript
let score = 10;

score = 20;

score = 30;

console.log(score);
```

Execution:

| Step | Operation | Current value |
|---|---|---|
| 1 | Declare and initialize | 10 |
| 2 | Reassign | 20 |
| 3 | Reassign | 30 |
| 4 | Print | 30 |

Output:

```text
30
```

---

# 🔥 5. var, let and const

JavaScript provides three commonly used variable declaration keywords:

1. `var`
2. `let`
3. `const`

Understanding their differences is essential.

---

## 5.1 var

`var` is an older way to declare variables in JavaScript.

Example:

```javascript
var name = "Aman";

console.log(name);
```

Output:

```text
Aman
```

A `var` variable can be reassigned.

```javascript
var age = 20;

age = 21;

console.log(age);
```

Output:

```text
21
```

### Important Properties of var

- Function-scoped or globally scoped, depending on where declared.
- Can be redeclared in the same scope.
- Can be reassigned.
- Hoisted and initialized to `undefined`.
- Does not have ordinary block scope.

### Example: Redeclaration

```javascript
var age = 20;

var age = 25;

console.log(age);
```

Output:

```text
25
```

JavaScript permits this redeclaration.

However, accidental redeclarations can introduce bugs.

### Example: var and Blocks

```javascript
if (true) {
    var message = "Hello";
}

console.log(message);
```

Output:

```text
Hello
```

Why?

Because `var` is not block-scoped.

The variable belongs to the surrounding function scope or global scope.

---

## 5.2 let

`let` is commonly used when a variable needs to be reassigned.

Example:

```javascript
let age = 20;

console.log(age);
```

Reassignment:

```javascript
let age = 20;

age = 21;

console.log(age);
```

Output:

```text
21
```

### Important Properties of let

- Block-scoped.
- Can be reassigned.
- Cannot be redeclared in the same scope.
- Hoisted but remains in the Temporal Dead Zone until declaration is evaluated.

### Example: Block Scope

```javascript
if (true) {
    let message = "Hello";
}

console.log(message);
```

This produces a `ReferenceError`.

Why?

Because `message` exists only inside the block.

The outer code cannot access it.

### Example: Redeclaration

```javascript
let age = 20;

let age = 25;
```

This produces a `SyntaxError` because the same identifier cannot be declared twice in the same scope.

However, reassignment is allowed:

```javascript
let age = 20;

age = 25;

console.log(age);
```

Output:

```text
25
```

---

## 5.3 const

`const` declares a variable binding that cannot be reassigned.

Example:

```javascript
const college = "ABC University";

console.log(college);
```

This is valid.

But:

```javascript
const college = "ABC University";

college = "XYZ University";
```

This produces a `TypeError`.

Why?

Because a `const` binding cannot be reassigned.

### Important Properties of const

- Block-scoped.
- Cannot be reassigned.
- Cannot be redeclared in the same scope.
- Must be initialized during declaration.
- Hoisted but remains in the Temporal Dead Zone until declaration is evaluated.

### Incorrect Declaration

```javascript
const age;
```

This produces a `SyntaxError`.

Correct:

```javascript
const age = 20;
```

---

# 📊 6. var vs let vs const — Complete Comparison

| Feature | var | let | const |
|---|---|---|---|
| Scope | Function/global | Block | Block |
| Reassignment | Allowed | Allowed | Not allowed |
| Redeclaration in same scope | Allowed | Not allowed | Not allowed |
| Must initialize immediately | No | No | Yes |
| Hoisted | Yes | Yes | Yes |
| Initial value before declaration | `undefined` when accessible | TDZ | TDZ |
| Recommended for modern code | Generally avoid | Yes | Yes |

### 💡 Professional Recommendation

Use:

- `const` by default.
- `let` when reassignment is necessary.
- `var` mainly when maintaining or understanding older JavaScript code.

Example:

```javascript
const studentName = "Aman";

let semester = 3;

semester = 4;

console.log(studentName);
console.log(semester);
```

Here:

- Student name is not reassigned.
- Semester changes, so `let` is appropriate.

---

# ⏳ 7. Understanding Hoisting and Temporal Dead Zone

We introduced hoisting in the previous chapter.

Now let's understand it from the variable perspective.

## 7.1 What Is Hoisting?

Hoisting describes JavaScript's processing of declarations before normal execution of the relevant code.

It does not mean that the engine physically moves source-code lines to the top.

### Example with var

```javascript
console.log(age);

var age = 20;
```

Output:

```text
undefined
```

Conceptually, this behaves similarly to:

```javascript
var age;

console.log(age);

age = 20;
```

The declaration is processed before the assignment.

## 7.2 let and const

Example:

```javascript
console.log(age);

let age = 20;
```

This produces a `ReferenceError`.

Why?

Because the variable exists in the scope but cannot be accessed before its declaration is evaluated.

This period is called the:

**Temporal Dead Zone (TDZ).**

The same concept applies to `const`.

```javascript
console.log(age);

const age = 20;
```

This also produces a `ReferenceError`.

### Visual Understanding

```text
Scope begins
     |
     |
     |  Temporal Dead Zone
     |
     |
let age = 20;
     |
     |
Variable can now be accessed
```

### Important Distinction

| Declaration | Before declaration |
|---|---|
| `var` | Accessible as `undefined` when in scope |
| `let` | ReferenceError due to TDZ |
| `const` | ReferenceError due to TDZ |

---

# 🧬 8. What Are Data Types?

A program processes different kinds of information.

Examples:

- Names are text.
- Age is numeric.
- Attendance status may be true or false.
- Missing information may be represented using `null`.
- Student records may be represented using objects.

These categories are called **Data Types**.

### 📖 Definition

A data type defines the kind of value represented by a piece of data and the operations that can be performed on it.

JavaScript is a dynamically typed language.

This means variables are not restricted to one declared data type.

---

# 💎 9. JavaScript Primitive Data Types

JavaScript has seven primitive data types.

1. String
2. Number
3. BigInt
4. Boolean
5. Undefined
6. Null
7. Symbol

Let's understand each one.

---

## 9.1 String

A string represents textual data.

Example:

```javascript
let name = "Aman";

let college = 'ABC University';

let message = `Welcome to JavaScript`;
```

All three are strings.

You can use:

- Double quotes `" "`
- Single quotes `' '`
- Backticks `` ` ` ``

### Example

```javascript
let firstName = "Aman";
let lastName = "Singh";

console.log(firstName + " " + lastName);
```

Output:

```text
Aman Singh
```

Strings are immutable.

That means individual characters cannot be changed directly in an existing string.

Example:

```javascript
let text = "Hello";

text[0] = "Y";

console.log(text);
```

Output:

```text
Hello
```

The original string remains unchanged.

We will explore strings in detail in Chapter 13.

---

## 9.2 Number

JavaScript uses the `Number` type for ordinary numeric values.

It represents:

- Integers.
- Decimal numbers.
- Positive numbers.
- Negative numbers.
- Special numeric values.

Example:

```javascript
let age = 20;

let price = 99.99;

let temperature = -5;

console.log(age);
console.log(price);
console.log(temperature);
```

JavaScript does not have separate ordinary integer and floating-point primitive types.

### Special Number Values

```javascript
console.log(Infinity);

console.log(-Infinity);

console.log(NaN);
```

`NaN` means **Not-a-Number**.

Example:

```javascript
let result = "Hello" * 5;

console.log(result);
```

Output:

```text
NaN
```

Although its name suggests otherwise, `NaN` belongs to the Number type.

```javascript
console.log(typeof NaN);
```

Output:

```text
number
```

---

## 9.3 BigInt

BigInt represents integers larger than the range safely represented by JavaScript's Number type.

Example:

```javascript
let bigNumber = 123456789012345678901234567890n;

console.log(bigNumber);
```

Notice the `n` at the end.

That identifies a BigInt literal.

### Why Do We Need BigInt?

JavaScript's maximum safe integer is:

```javascript
Number.MAX_SAFE_INTEGER
```

Its value is:

```text
9007199254740991
```

For larger integer calculations where exact integer precision is required, BigInt can be useful.

Example:

```javascript
let a = 9007199254740991n;

let b = 10n;

console.log(a + b);
```

Output:

```text
9007199254741001n
```

⚠️ BigInt and Number cannot be mixed directly in ordinary arithmetic.

Incorrect:

```javascript
let result = 10n + 5;
```

This produces a `TypeError`.

Correct:

```javascript
let result = 10n + 5n;

console.log(result);
```

---

## 9.4 Boolean

Boolean represents logical values.

It has only two possible values:

```javascript
true
false
```

Example:

```javascript
let isStudent = true;

let isGraduated = false;

console.log(isStudent);
console.log(isGraduated);
```

Output:

```text
true
false
```

Boolean values are frequently used in:

- Conditions.
- Authentication checks.
- Validation.
- Decision-making.
- Application state.

Example:

```javascript
let isLoggedIn = true;

if (isLoggedIn) {
    console.log("Welcome!");
}
```

Output:

```text
Welcome!
```

---

## 9.5 Undefined

`undefined` represents a variable that has been declared but has not been assigned a value.

Example:

```javascript
let age;

console.log(age);
```

Output:

```text
undefined
```

Another example:

```javascript
let studentName = undefined;

console.log(studentName);
```

This also displays `undefined`.

A function that does not explicitly return a value also returns `undefined`.

```javascript
function greet() {
    console.log("Hello");
}

let result = greet();

console.log(result);
```

Output:

```text
Hello
undefined
```

---

## 9.6 Null

`null` represents the intentional absence of a value.

Example:

```javascript
let selectedStudent = null;

console.log(selectedStudent);
```

Output:

```text
null
```

Imagine a student selection interface.

Initially, no student has been selected.

You can represent this state using:

```javascript
let selectedStudent = null;
```

This communicates that the absence of a selected student is intentional.

---

## 9.7 Symbol

Symbol creates unique primitive values.

Example:

```javascript
let id1 = Symbol("id");

let id2 = Symbol("id");

console.log(id1 === id2);
```

Output:

```text
false
```

Even though both symbols have the same description, they are different unique values.

Symbols can be useful for creating unique object property keys.

Example:

```javascript
const userId = Symbol("userId");

const user = {
    name: "Aman",
    [userId]: 101
};

console.log(user.name);

console.log(user[userId]);
```

Output:

```text
Aman
101
```

---

# 📊 10. Primitive Data Types — Summary

| Data Type | Example | Purpose |
|---|---|---|
| String | `"Aman"` | Text |
| Number | `20`, `99.5` | Numeric values |
| BigInt | `123456789n` | Large integers |
| Boolean | `true` | Logical values |
| Undefined | `undefined` | Missing assigned value |
| Null | `null` | Intentional absence |
| Symbol | `Symbol("id")` | Unique identifiers |

---

# 🧱 11. Reference Types

JavaScript also has objects.

Objects are used to represent structured data.

Common object types include:

- Object
- Array
- Function
- Date
- Map
- Set

These are not additional primitive data types.

They are objects.

## 11.1 Object

An object stores related data as properties.

Example:

```javascript
const student = {
    name: "Aman",
    age: 20,
    branch: "CSE"
};

console.log(student.name);
console.log(student.age);
```

Output:

```text
Aman
20
```

## 11.2 Array

An array stores an ordered collection of values.

Example:

```javascript
const marks = [80, 85, 90, 95];

console.log(marks[0]);
console.log(marks[2]);
```

Output:

```text
80
90
```

Array indexing begins at zero.

## 11.3 Function

Functions are callable objects in JavaScript.

Example:

```javascript
function greet() {
    console.log("Hello Aman");
}

greet();
```

## 11.4 Reference Behaviour

Consider:

```javascript
const student1 = {
    name: "Aman"
};

const student2 = student1;

student2.name = "Rahul";

console.log(student1.name);
```

Output:

```text
Rahul
```

Why?

Both variables refer to the same object.

Changing that object's property through one reference is visible through the other.

### Visual Explanation

```text
student1 ─────┐
              |
              v
        ┌───────────────┐
        | name: "Rahul" |
        └───────────────┘
              ^
              |
student2 ─────┘
```

⚠️ Important:

JavaScript passes object values by value. For objects, the copied value is a reference to the object.

This is why modifying the shared object through either reference can be observed through the other.

---

# 🔍 12. typeof Operator

The `typeof` operator identifies the type of a value.

Syntax:

```javascript
typeof value
```

Examples:

```javascript
console.log(typeof "Aman");

console.log(typeof 20);

console.log(typeof true);

console.log(typeof undefined);
```

Output:

```text
string
number
boolean
undefined
```

### More Examples

```javascript
console.log(typeof 100n);

console.log(typeof Symbol("id"));

console.log(typeof {});

console.log(typeof []);
```

Output:

```text
bigint
symbol
object
object
```

### Important JavaScript Quirk

```javascript
console.log(typeof null);
```

Output:

```text
object
```

This is a historical JavaScript behaviour.

`null` is a primitive value, even though `typeof null` returns `"object"`.

### Another Important Quirk

```javascript
function greet() {}

console.log(typeof greet);
```

Output:

```text
function
```

Functions are objects, but `typeof` identifies callable functions using the special result `"function"`.

### typeof Summary

| Value | typeof Result |
|---|---|
| `"Hello"` | `"string"` |
| `100` | `"number"` |
| `true` | `"boolean"` |
| `undefined` | `"undefined"` |
| `null` | `"object"` |
| `100n` | `"bigint"` |
| `Symbol()` | `"symbol"` |
| `{}` | `"object"` |
| `[]` | `"object"` |
| `function(){}` | `"function"` |

---

# ⚖️ 13. Difference Between undefined and null

This is a common interview question.

Both represent the absence of an ordinary value, but their meanings differ.

### undefined

Usually means a value has not been assigned.

```javascript
let username;

console.log(username);
```

Output:

```text
undefined
```

### null

Represents an intentional absence of a value.

```javascript
let selectedUser = null;

console.log(selectedUser);
```

Output:

```text
null
```

### Comparison

| undefined | null |
|---|---|
| Often means unassigned | Intentional absence |
| Default value of an uninitialized `let` variable | Must be assigned explicitly |
| `typeof` returns `"undefined"` | `typeof` returns `"object"` |
| Commonly produced automatically | Commonly assigned deliberately |

### Equality Example

```javascript
console.log(null == undefined);

console.log(null === undefined);
```

Output:

```text
true
false
```

Why?

- `==` performs loose equality comparison.
- `===` performs strict equality comparison.

We will study these operators in detail in Chapter 06.

---

# 🔄 14. Dynamic Typing in JavaScript

JavaScript is dynamically typed.

This means you do not need to declare a variable's data type explicitly.

Example:

```javascript
let value = 100;

console.log(typeof value);
```

Output:

```text
number
```

Now reassign:

```javascript
value = "Hello";

console.log(typeof value);
```

Output:

```text
string
```

Now reassign again:

```javascript
value = true;

console.log(typeof value);
```

Output:

```text
boolean
```

The same variable binding can hold values of different types over time.

### Comparison with C

In C:

```c
int age = 20;
```

The variable is declared with the `int` type.

In JavaScript:

```javascript
let age = 20;
```

The variable does not have a fixed declared type.

The current value has a type.

### Important Clarification

Dynamic typing does not mean JavaScript has no types.

JavaScript is strongly typed in many ordinary operations, but it performs implicit type coercion in certain contexts.

We will explore type conversion and coercion in Chapter 06.

---

# 🧊 15. Mutability and Immutability

These concepts are important when working with objects and arrays.

## 15.1 Immutable Values

A primitive value cannot be changed in place.

Example:

```javascript
let name = "Aman";

name = "Rahul";

console.log(name);
```

Output:

```text
Rahul
```

The original string was not modified character by character.

Instead, the variable was reassigned to a different string value.

## 15.2 Mutable Objects

Objects can have their properties changed.

Example:

```javascript
const student = {
    name: "Aman",
    age: 20
};

student.age = 21;

console.log(student.age);
```

Output:

```text
21
```

Notice that `student` is declared using `const`, but its property changes successfully.

Why?

Because `const` prevents reassignment of the variable binding. It does not automatically make the object immutable.

### Important Difference

```javascript
const student = {
    name: "Aman"
};

student.name = "Rahul"; // Allowed

student = {}; // TypeError
```

### Visual Understanding

```text
const student
      |
      v
  Object A

Object A can be modified.

But the variable student
cannot be reassigned to Object B.
```

## 15.3 Object.freeze()

JavaScript provides `Object.freeze()`.

Example:

```javascript
const student = {
    name: "Aman",
    age: 20
};

Object.freeze(student);

student.age = 25;

console.log(student.age);
```

In a non-strict script, the attempted modification generally fails silently.

In strict mode, it throws a `TypeError`.

Output in either case:

```text
20
```

⚠️ `Object.freeze()` is shallow.

Nested objects are not automatically frozen.

Example:

```javascript
const student = {
    name: "Aman",
    address: {
        city: "Kanpur"
    }
};

Object.freeze(student);

student.address.city = "Delhi";

console.log(student.address.city);
```

Output:

```text
Delhi
```

The nested object remains mutable.

---

# 🧪 16. Practical Lab — Student Data Management

Now let's build something useful.

Imagine we are developing a student management application.

We need to store student information.

## Lab 1: Declare Student Variables

Create:

```text
student.js
```

Code:

```javascript
"use strict";

const studentName = "Aman";

let age = 20;

const branch = "CSE";

let semester = 3;

let isEnrolled = true;

console.log("Student Name:", studentName);

console.log("Age:", age);

console.log("Branch:", branch);

console.log("Semester:", semester);

console.log("Enrolled:", isEnrolled);
```

Expected output:

```text
Student Name: Aman
Age: 20
Branch: CSE
Semester: 3
Enrolled: true
```

## Lab 2: Variable Reassignment

```javascript
let semester = 3;

console.log("Previous Semester:", semester);

semester = 4;

console.log("Current Semester:", semester);
```

Output:

```text
Previous Semester: 3
Current Semester: 4
```

## Lab 3: Use Different Data Types

```javascript
const student = {
    name: "Aman",
    age: 20,
    branch: "CSE",
    isEnrolled: true,
    marks: [80, 85, 90]
};

console.log(student.name);

console.log(student.age);

console.log(student.marks);
```

Output:

```text
Aman
20
[80, 85, 90]
```

## Lab 4: Type Identification

```javascript
let name = "Aman";

let age = 20;

let isStudent = true;

let selectedCourse = null;

let result;

console.log(typeof name);

console.log(typeof age);

console.log(typeof isStudent);

console.log(typeof selectedCourse);

console.log(typeof result);
```

Output:

```text
string
number
boolean
object
undefined
```

Remember the `typeof null` historical behaviour.

---

# 🏢 17. Hypothetical Industry Reality Check

## Scenario: Incorrect User Data in a Production Application

Imagine a development team is building a student registration platform.

The application receives student information from a form.

A developer writes:

```javascript
let age = "20";

let marks = "85";

let total = age + marks;

console.log(total);
```

Output:

```text
2085
```

### 🚨 Problem

The developer expected:

```text
105
```

But received:

```text
2085
```

### 🔍 Root Cause

Both values are strings.

The `+` operator performs string concatenation when used with these string values.

The application incorrectly processes numeric data.

### 🛠️ Engineering Solution

Convert the values into numbers before performing arithmetic.

```javascript
let age = Number("20");

let marks = Number("85");

let total = age + marks;

console.log(total);
```

Output:

```text
105
```

This is a basic illustration. Real applications should also validate input and handle invalid numeric values.

### 🧪 Testing

Test these inputs:

| Input | Expected Behaviour |
|---|---|
| `"20"` | Convert to 20 |
| `"85"` | Convert to 85 |
| `"abc"` | Reject or handle invalid input |
| `""` | Apply an explicit empty-input policy |

Example validation:

```javascript
function parseMarks(input) {
    if (input.trim() === "") {
        throw new Error("Marks cannot be empty");
    }

    const marks = Number(input);

    if (!Number.isFinite(marks)) {
        throw new Error("Marks must be a valid number");
    }

    if (marks < 0 || marks > 100) {
        throw new Error("Marks must be between 0 and 100");
    }

    return marks;
}

console.log(parseMarks("85"));
```

### 🧠 Production Engineering Lessons

1. Never blindly trust user input.
2. Understand the data type before processing data.
3. Validate values at application boundaries.
4. Handle invalid data explicitly.
5. Test normal, boundary and invalid inputs.

### 💼 Career Connection

These skills are relevant to:

- Frontend engineering.
- Backend development.
- API development.
- Android application tooling.
- Database integration.
- Open-source contributions.

A small misunderstanding about data types can produce serious application bugs.

---

# 🎓 18. AKTU Examination Preparation

## 2-Mark Questions

1. Define a variable in JavaScript.
2. What is dynamic typing?
3. What is the difference between `let` and `const`?
4. List the primitive data types in JavaScript.
5. What is the purpose of the `typeof` operator?
6. Define BigInt.
7. What is the difference between `null` and `undefined`?

## 5-Mark Questions

1. Differentiate between `var`, `let` and `const`.
2. Explain primitive data types in JavaScript with examples.
3. Explain reference types with suitable examples.
4. Explain dynamic typing in JavaScript.
5. Explain hoisting and the Temporal Dead Zone.
6. Differentiate between mutable and immutable values.

## 10-Mark Questions

1. Explain the different data types available in JavaScript with examples.
2. Explain variable declaration methods in JavaScript. Compare `var`, `let` and `const`.
3. Explain primitive and reference values with examples.
4. Explain dynamic typing, hoisting and the Temporal Dead Zone in JavaScript.

### 📝 Exam Writing Strategy

For a 10-mark question:

1. Start with a definition.
2. Classify the concept.
3. Explain each category.
4. Provide code examples.
5. Include output.
6. Add a comparison table wherever applicable.

---

# 💼 19. Interview Preparation

### Q1. What is the difference between var, let and const?

`var` is function-scoped or globally scoped, while `let` and `const` are block-scoped. `let` allows reassignment, whereas `const` does not.

### Q2. Is JavaScript statically typed or dynamically typed?

JavaScript is dynamically typed. The same variable binding can hold values of different types at different times.

### Q3. How many primitive data types does JavaScript have?

Seven:

- String
- Number
- BigInt
- Boolean
- Undefined
- Null
- Symbol

### Q4. Why does typeof null return object?

It is a historical behaviour in JavaScript. Despite this result, `null` is a primitive value.

### Q5. What is the Temporal Dead Zone?

It is the period between entering a scope and the point where a `let` or `const` declaration is evaluated. Accessing the binding during this period throws a `ReferenceError`.

### Q6. Can we modify a const object?

Yes. `const` prevents reassignment of the binding, not modification of the object's properties.

### Q7. What is the difference between primitive and reference values?

Primitive values represent individual primitive data, whereas objects are accessed through references. Assigning an object to another variable copies its reference value, so both variables can refer to the same object.

---

# 🧠 20. Knowledge Check — Your Turn!

Time to test your understanding. Don't just guess. Explain your reasoning. 😎

## Challenge 1 — Output Prediction

```javascript
let age = 20;

age = 25;

console.log(age);
```

What is the output?

Explain reassignment.

## Challenge 2 — var, let and const

Which declaration produces an error?

```javascript
var a = 10;
var a = 20;
```

```javascript
let b = 10;
let b = 20;
```

```javascript
const c = 10;
c = 20;
```

Identify the error type for each invalid example.

## Challenge 3 — typeof

Predict the output:

```javascript
console.log(typeof "Hello");

console.log(typeof 100);

console.log(typeof null);

console.log(typeof undefined);

console.log(typeof []);
```

## Challenge 4 — Reference Behaviour

Predict the output:

```javascript
const user1 = {
    name: "Aman"
};

const user2 = user1;

user2.name = "Rahul";

console.log(user1.name);
```

Explain why.

## Challenge 5 — Hoisting

What happens here?

```javascript
console.log(value);

var value = 50;
```

Now compare it with:

```javascript
console.log(value);

let value = 50;
```

Explain the difference.

## Challenge 6 — Engineering Challenge

Create a student object containing:

- Name
- Age
- Branch
- Semester
- Enrollment status
- Subject marks

Requirements:

1. Use `const` for the object.
2. Use an array for subject marks.
3. Display every property.
4. Change the semester.
5. Add another subject mark.
6. Explain why modifying the object is allowed even though it was declared using `const`.

---

# 🏆 21. Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Declare variables of different types | Basic syntax |
| 🟡 Intermediate | Explain hoisting and reference behaviour | Language internals |
| 🔴 Engineering Challenge | Build a student data model | Data modelling and debugging |

---

# ✅ 22. Chapter Completion Checklist

- [ ] I understand variables.
- [ ] I understand declaration, initialization and reassignment.
- [ ] I can differentiate `var`, `let` and `const`.
- [ ] I understand hoisting.
- [ ] I understand the Temporal Dead Zone.
- [ ] I know all seven primitive data types.
- [ ] I understand objects and arrays.
- [ ] I understand the `typeof` operator.
- [ ] I can differentiate `null` and `undefined`.
- [ ] I understand dynamic typing.
- [ ] I understand mutability and immutability.
- [ ] I can explain object reference behaviour.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.

---

# 🚀 23. What's Next?

## CHAPTER 06 — Type Conversion, Coercion & Operators

Next, we'll explore how JavaScript transforms values and performs operations.

Topics:

- Implicit type conversion.
- Explicit type conversion.
- `Number()`, `String()` and `Boolean()`.
- Arithmetic operators.
- Assignment operators.
- Comparison operators.
- Logical operators.
- Equality: `==` vs `===`.
- Truthy and falsy values.
- Operator precedence.
- Practical debugging challenges.

🔥 **Internship Day 06:** Learning how JavaScript evaluates values and expressions.

---

> 💡 **Final Engineering Advice**
>
> Variables and data types are not merely beginner topics. They are the foundation of application state, API data processing, memory management, database interactions and software reliability.
>
> Master these fundamentals. They will make advanced JavaScript significantly easier. 🚀
