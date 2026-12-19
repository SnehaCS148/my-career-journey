# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 23 — JSON, Modules & Code Organization

> 🎯 **Internship Day 23:** Organizing JavaScript Applications Like a Professional Developer  
> 🧑‍💻 **Focus:** JSON, Serialization, Deserialization, ES Modules, Import, Export, Module Scope, Dynamic Imports  
> 🏢 **Engineering Goal:** Build modular applications with reusable code and structured data exchange.

---

# 🗺️ 1. Why Do We Need JSON and JavaScript Modules?

Imagine developing a student management application.

Your application contains:

- 👨‍🎓 Student registration.
- 📚 Subject management.
- 📊 Attendance tracking.
- 🔐 Authentication.
- 💾 Data storage.
- 🌐 Backend API communication.

Initially, you might write everything in one JavaScript file.

```text
student-app/
│
├── index.html
└── script.js
```

As the application grows, `script.js` becomes difficult to understand and maintain.

You might have hundreds or thousands of lines of code.

There are two important problems:

### Problem 1 — Data Exchange

How should the frontend send student information to the backend?

Example:

```javascript
const student = {
    name: "Aman",
    branch: "CSE",
    semester: 3
};
```

The backend may be written in Python, Java, Go, or another language.

We need a common data-interchange format.

**Solution: JSON.**

### Problem 2 — Code Organization

How should we divide application logic into reusable files?

**Solution: JavaScript Modules.**

### Today's Learning Map

```text
           JavaScript Application
                    |
          ┌─────────┴─────────┐
          |                   |
          v                   v
         JSON              Modules
          |                   |
          v                   v
    Data Exchange       Code Organization
          |                   |
          v                   v
    API Communication   Reusable Components
          |                   |
          └─────────┬─────────┘
                    |
                    v
           Maintainable Software
```

---

# 📦 2. What Is JSON?

JSON stands for **JavaScript Object Notation**.

It is a lightweight, text-based data-interchange format used to represent structured data.

JSON is language-independent, although its syntax was inspired by JavaScript object notation.

It is widely used in:

- REST APIs.
- Web applications.
- Configuration files.
- Database exports.
- Data transmission.
- Application settings.

### Example JSON

```json
{
    "name": "Aman",
    "branch": "CSE",
    "semester": 3,
    "isStudent": true
}
```

This represents a student record.

### Important Characteristics

1. JSON is text-based.
2. It represents structured data.
3. It supports objects and arrays.
4. It is language-independent.
5. It is commonly used for client-server communication.
6. Its syntax is strict.

💡 **Important distinction:** JSON is not the same thing as a JavaScript object. JSON is a textual data format; a JavaScript object is a runtime value.

---

# 🧩 3. JSON Data Types

JSON supports six categories of values.

## 3.1 String

A string represents textual information.

```json
{
    "name": "Aman"
}
```

Strings must use double quotation marks.

❌ Invalid JSON:

```javascript
{
    name: 'Aman'
}
```

Problems:

- Property name is unquoted.
- Single quotes are not permitted for JSON strings.

## 3.2 Number

```json
{
    "age": 20,
    "percentage": 85.5
}
```

JSON numbers do not support `NaN` or `Infinity`.

## 3.3 Boolean

```json
{
    "isActive": true,
    "isGraduated": false
}
```

JSON Boolean values are lowercase:

```text
true
false
```

## 3.4 Null

```json
{
    "middleName": null
}
```

`null` represents an explicitly empty or absent value.

## 3.5 Object

```json
{
    "student": {
        "name": "Aman",
        "branch": "CSE"
    }
}
```

An object contains key-value pairs.

## 3.6 Array

```json
{
    "subjects": [
        "DSA",
        "COA",
        "JavaScript"
    ]
}
```

An array contains an ordered collection of values.

### Complete Example

```json
{
    "student": {
        "id": 101,
        "name": "Aman",
        "branch": "CSE",
        "semester": 3,
        "subjects": [
            "DSA",
            "COA",
            "JavaScript"
        ],
        "active": true,
        "graduationYear": null
    }
}
```

### JSON Data Type Summary

| JSON Type | Example |
|---|---|
| String | `"Aman"` |
| Number | `20` |
| Boolean | `true` |
| Null | `null` |
| Object | `{"name":"Aman"}` |
| Array | `[10,20,30]` |

---

# ⚠️ 4. JSON Syntax Rules

JSON has stricter syntax than JavaScript objects.

### Rule 1 — Double Quotes

Valid:

```json
{
    "name": "Aman"
}
```

Invalid:

```javascript
{
    'name': 'Aman'
}
```

### Rule 2 — Property Names Must Be Double-Quoted Strings

Valid:

```json
{
    "age": 20
}
```

Invalid:

```javascript
{
    age: 20
}
```

### Rule 3 — No Trailing Commas

Valid:

```json
{
    "name": "Aman",
    "age": 20
}
```

Invalid:

```javascript
{
    "name": "Aman",
    "age": 20,
}
```

### Rule 4 — No Comments

JSON does not support JavaScript-style comments.

❌ Invalid:

```javascript
{
    // Student information
    "name": "Aman"
}
```

### Rule 5 — No Functions

JSON cannot represent functions.

❌ Invalid:

```javascript
{
    "greet": function() {
        console.log("Hello");
    }
}
```

### Rule 6 — No `undefined`

JSON does not have an `undefined` value.

### Rule 7 — No `NaN` or `Infinity`

These are JavaScript numeric values, not valid JSON numbers.

📌 JSON syntax is intentionally limited to make data exchange predictable across programming languages.

---

# 🔄 5. JSON Serialization and Deserialization

This is one of the most important concepts in this chapter.

## 5.1 Serialization

Serialization is the process of converting a JavaScript value into a JSON string.

JavaScript provides:

```javascript
JSON.stringify()
```

Example:

```javascript
const student = {
    name: "Aman",
    branch: "CSE",
    semester: 3
};

const jsonData = JSON.stringify(student);

console.log(jsonData);
```

Output:

```json
{"name":"Aman","branch":"CSE","semester":3}
```

Notice:

- Original value: JavaScript object.
- Result: JSON-formatted string.

Check its type:

```javascript
console.log(typeof student);
console.log(typeof jsonData);
```

Output:

```text
object
string
```

## 5.2 Deserialization

Deserialization is the process of converting JSON text into a JavaScript value.

JavaScript provides:

```javascript
JSON.parse()
```

Example:

```javascript
const jsonData = '{"name":"Aman","branch":"CSE"}';

const student = JSON.parse(jsonData);

console.log(student.name);
console.log(student.branch);
```

Output:

```text
Aman
CSE
```

### Complete Data Conversion Flow

```text
       JavaScript Object
               |
               |
               v
       JSON.stringify()
               |
               v
          JSON String
               |
               |
        Data Transmission
               |
               v
          JSON String
               |
               |
               v
          JSON.parse()
               |
               v
       JavaScript Object
```

### Comparison

| Serialization | Deserialization |
|---|---|
| Object/value → JSON string | JSON string → JavaScript value |
| `JSON.stringify()` | `JSON.parse()` |
| Used before storing or transmitting data | Used after receiving or retrieving data |

---

# 🧠 6. Advanced JSON.stringify()

`JSON.stringify()` supports additional parameters.

Syntax:

```javascript
JSON.stringify(value, replacer, space);
```

| Parameter | Description |
|---|---|
| `value` | Value to serialize |
| `replacer` | Function or array controlling serialized properties |
| `space` | Formatting indentation |

## 6.1 Pretty Printing

```javascript
const student = {
    name: "Aman",
    branch: "CSE",
    semester: 3
};

const result = JSON.stringify(student, null, 2);

console.log(result);
```

Output:

```json
{
  "name": "Aman",
  "branch": "CSE",
  "semester": 3
}
```

The third argument controls indentation.

## 6.2 Replacer Function

A replacer function can modify values during serialization.

```javascript
const student = {
    name: "Aman",
    password: "secret123",
    branch: "CSE"
};

const result = JSON.stringify(
    student,
    (key, value) => {
        if (key === "password") {
            return undefined;
        }

        return value;
    },
    2
);

console.log(result);
```

Output:

```json
{
  "name": "Aman",
  "branch": "CSE"
}
```

This demonstrates how properties can be excluded from serialization.

⚠️ This is not a substitute for proper credential handling. Sensitive information should not be placed in client-side data unnecessarily.

## 6.3 Replacer Array

```javascript
const student = {
    name: "Aman",
    branch: "CSE",
    semester: 3,
    age: 20
};

const result = JSON.stringify(
    student,
    ["name", "branch"]
);

console.log(result);
```

Output:

```json
{"name":"Aman","branch":"CSE"}
```

Only the selected properties are included for this object.

## 6.4 Important Serialization Behaviour

```javascript
const user = {
    name: "Aman",
    age: undefined,
    greet: function() {
        console.log("Hello");
    }
};

console.log(JSON.stringify(user));
```

Output:

```json
{"name":"Aman"}
```

Why?

- Object properties with `undefined` values are omitted.
- Function-valued object properties are omitted.

For arrays, `undefined` and function entries are serialized as `null`.

Example:

```javascript
console.log(
    JSON.stringify([10, undefined, function() {}])
);
```

Output:

```json
[10,null,null]
```

### Circular Reference Problem

```javascript
const student = {
    name: "Aman"
};

student.self = student;

JSON.stringify(student);
```

This throws a `TypeError` because the object contains a circular reference.

💡 JSON is a data format, not a complete snapshot mechanism for arbitrary JavaScript objects.

---

# 🧩 7. What Are JavaScript Modules?

A JavaScript module is a file containing code that can expose selected functionality and use functionality exported by other modules.

Modules help divide large programs into smaller, independent units.

### Without Modules

```text
student-app/
│
├── index.html
└── script.js
```

All logic is placed inside one file.

### With Modules

```text
student-app/
│
├── index.html
│
├── main.js
│
├── students.js
│
├── validation.js
│
└── storage.js
```

Each file has a specific responsibility.

### Why Modules Matter

- ♻️ Code reusability.
- 🧹 Better organization.
- 🔒 Module-level scope.
- 🧪 Easier testing.
- 🛠️ Easier maintenance.
- 👥 Better teamwork.
- 📈 Improved scalability.

### Real-World Analogy

Imagine a software development team:

| Module | Responsibility |
|---|---|
| `students.js` | Student operations |
| `validation.js` | Input validation |
| `storage.js` | Browser persistence |
| `main.js` | Application initialization |

Instead of one developer managing everything in one enormous file, different responsibilities are separated.

---

# 📤 8. Exporting from JavaScript Modules

A module can expose selected variables, functions, and classes using `export`.

There are two major export styles:

1. Named exports.
2. Default exports.

## 8.1 Named Export

File: `math.js`

```javascript
export const PI = 3.14159;

export function add(a, b) {
    return a + b;
}

export function subtract(a, b) {
    return a - b;
}
```

The `export` keyword makes these declarations available to other modules.

## 8.2 Export at the End

You can also export declarations separately.

```javascript
const name = "Aman";

function greet() {
    console.log("Hello", name);
}

export {
    name,
    greet
};
```

Both styles are valid.

## 8.3 Default Export

A module can have one default export.

File: `calculator.js`

```javascript
export default function add(a, b) {
    return a + b;
}
```

A default export is commonly used when a module has one primary functionality.

### Default Export with a Class

```javascript
export default class Student {
    constructor(name, branch) {
        this.name = name;
        this.branch = branch;
    }
}
```

---

# 📥 9. Importing from JavaScript Modules

The `import` keyword allows one module to use functionality exported by another module.

## 9.1 Importing Named Exports

File: `main.js`

```javascript
import { add, subtract } from "./math.js";

console.log(add(10, 5));

console.log(subtract(10, 5));
```

Output:

```text
15
5
```

Important:

Named imports must match the exported names unless aliases are used.

## 9.2 Importing with Aliases

```javascript
import { add as addition } from "./math.js";

console.log(addition(10, 20));
```

The imported function is available locally as `addition`.

## 9.3 Importing All Named Exports

```javascript
import * as MathOperations from "./math.js";

console.log(MathOperations.add(10, 5));

console.log(MathOperations.subtract(10, 5));
```

The imported module namespace is accessible through `MathOperations`.

## 9.4 Importing Default Exports

File: `calculator.js`

```javascript
export default function add(a, b) {
    return a + b;
}
```

File: `main.js`

```javascript
import add from "./calculator.js";

console.log(add(10, 20));
```

Notice that a default import can use a local name of your choice.

## 9.5 Importing Default and Named Exports Together

File: `student.js`

```javascript
export const branch = "CSE";

export default class Student {
    constructor(name) {
        this.name = name;
    }
}
```

Import:

```javascript
import Student, { branch } from "./student.js";

const student = new Student("Aman");

console.log(student.name);

console.log(branch);
```

### Import and Export Summary

| Type | Syntax |
|---|---|
| Named export | `export const name = "Aman"` |
| Named import | `import { name } from "./file.js"` |
| Default export | `export default function()` |
| Default import | `import myFunction from "./file.js"` |
| Alias import | `import { add as sum } from "./math.js"` |
| Namespace import | `import * as Math from "./math.js"` |

---

# ⚖️ 10. Named Export vs Default Export

| Named Export | Default Export |
|---|---|
| A module can have multiple named exports | A module can have one default export |
| Imported using matching exported names | Imported using any local name |
| Uses curly braces in normal imports | Does not use curly braces |
| Useful for exposing multiple related utilities | Useful for one primary module value |

### Named Export Example

```javascript
export const name = "Aman";

export function greet() {
    console.log("Hello");
}
```

Import:

```javascript
import { name, greet } from "./user.js";
```

### Default Export Example

```javascript
export default function greet() {
    console.log("Hello");
}
```

Import:

```javascript
import greetUser from "./user.js";
```

📌 You can have both named exports and one default export in the same module.

---

# 🌐 11. Running JavaScript Modules in the Browser

JavaScript modules are not loaded in the same way as ordinary classic scripts.

To load an ES module in HTML, use:

```html
<script type="module" src="./main.js"></script>
```

### Complete Example

Project:

```text
module-demo/
│
├── index.html
│
├── main.js
│
└── math.js
```

`index.html`

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>JavaScript Modules</title>
</head>
<body>

    <h1>Module Demo</h1>

    <script type="module" src="./main.js"></script>

</body>
</html>
```

`math.js`

```javascript
export function add(a, b) {
    return a + b;
}
```

`main.js`

```javascript
import { add } from "./math.js";

console.log(add(10, 20));
```

Output in the browser console:

```text
30
```

### Important Characteristics of ES Modules

1. Modules have their own scope.
2. Top-level declarations do not automatically become properties of `window`.
3. Modules are automatically deferred.
4. Modules use strict mode.
5. Imports and exports are statically analyzed.
6. Modules are loaded using module-specific loading rules.
7. Module scripts are subject to CORS requirements.

### Important Development Note

Opening an HTML file directly using a `file://` URL may cause module-loading problems.

Use a local development server.

For example, with Node.js and npm:

```bash
npm create vite@latest module-demo -- --template vanilla
```

Then:

```bash
cd module-demo
npm install
npm run dev
```

This starts a local development server.

You can also use another suitable static development server.

---

# 🔒 12. Module Scope

In classic scripts, top-level declarations using `var` can become properties of the global object in certain browser contexts.

ES Modules have their own module scope.

Example:

`user.js`

```javascript
const username = "Aman";

function greet() {
    console.log("Hello");
}

export {
    username,
    greet
};
```

`main.js`

```javascript
import { username, greet } from "./user.js";

console.log(username);

greet();
```

The declarations inside `user.js` are not automatically exposed as global variables.

They are available through module exports.

### Why Is Module Scope Useful?

Suppose two files define:

```javascript
const name = "Aman";
```

and:

```javascript
const name = "Rahul";
```

In separate modules, these declarations do not automatically conflict through the global scope.

💡 Module scope reduces accidental global-variable collisions.

---

# 🧠 13. Static Imports and Dynamic Imports

There are two major ways to load module functionality.

## 13.1 Static Import

Static imports use the `import` declaration at the top level of a module.

```javascript
import { add } from "./math.js";

console.log(add(10, 20));
```

Characteristics:

- Statically analyzable.
- Commonly used for application dependencies.
- Must appear at module top level.
- Dependencies are resolved as part of module loading.

## 13.2 Dynamic Import

Dynamic imports load modules when needed.

Syntax:

```javascript
import("./module.js");
```

Dynamic `import()` returns a Promise that fulfills with a module namespace object.

Example:

```javascript
import("./math.js")
    .then((module) => {

        console.log(module.add(10, 20));

    })
    .catch((error) => {

        console.error("Module loading failed:", error);

    });
```

### Async/Await Example

```javascript
async function loadMathModule() {

    try {

        const module = await import("./math.js");

        console.log(module.add(10, 20));

    } catch (error) {

        console.error("Unable to load module:", error);

    }

}

loadMathModule();
```

### When Is Dynamic Import Useful?

- Loading optional features.
- Loading large components only when required.
- Reducing initial JavaScript loading.
- Separating rarely used functionality.
- Implementing code splitting.

### Example: Load a Report Module on Demand

```javascript
const reportButton = document.querySelector("#reportButton");

reportButton.addEventListener("click", async () => {

    const reportModule = await import("./report.js");

    reportModule.generateReport();

});
```

`report.js`

```javascript
export function generateReport() {
    console.log("Generating student report...");
}
```

The report module is requested when the user clicks the button.

---

# 🔗 14. Re-Exports and Module Organization

A module can re-export functionality from another module.

This is useful when building larger codebases.

### Example Structure

```text
student-app/
│
├── main.js
│
└── modules/
    │
    ├── students.js
    ├── validation.js
    ├── storage.js
    │
    └── index.js
```

`modules/index.js`

```javascript
export { addStudent, getStudents } from "./students.js";

export { validateEmail } from "./validation.js";

export { saveData, loadData } from "./storage.js";
```

Now another module can import from a single location.

`main.js`

```javascript
import {
    addStudent,
    getStudents,
    validateEmail,
    saveData,
    loadData
} from "./modules/index.js";
```

This pattern is sometimes called a **barrel file**.

### Why Use a Barrel File?

- Provides a centralized public interface.
- Simplifies import paths.
- Hides internal file organization.
- Makes module consumption easier.

⚠️ Barrel files can introduce unnecessary dependency loading or circular dependencies if used carelessly.

---

# 🧱 15. Organizing a Professional JavaScript Project

A good application should separate responsibilities.

Consider a student management system.

### Recommended Structure

```text
student-management/
│
├── index.html
│
├── src/
│   │
│   ├── main.js
│   │
│   ├── modules/
│   │   │
│   │   ├── student.js
│   │   ├── validation.js
│   │   ├── storage.js
│   │   └── ui.js
│   │
│   ├── services/
│   │   └── studentService.js
│   │
│   └── utils/
│       └── helpers.js
│
└── package.json
```

### Responsibilities

| File | Responsibility |
|---|---|
| `main.js` | Application initialization |
| `student.js` | Student data operations |
| `validation.js` | Input validation |
| `storage.js` | Browser storage |
| `ui.js` | DOM rendering |
| `studentService.js` | Student-related service operations |
| `helpers.js` | Reusable helper functions |

### Separation of Concerns

Separation of concerns means dividing a software system into parts where each part has a clear responsibility.

For example:

- Validation should not be responsible for DOM rendering.
- Storage should not decide how buttons look.
- UI rendering should not contain unrelated authentication logic.

This makes code easier to test and maintain.

---

# 🧪 16. Practical Lab 1 — Create Your First Modular Application

### Objective

Create a calculator using separate JavaScript modules.

Project:

```text
calculator/
│
├── index.html
│
├── main.js
│
└── math.js
```

### Step 1 — Create `math.js`

```javascript
export function add(a, b) {
    return a + b;
}

export function subtract(a, b) {
    return a - b;
}

export function multiply(a, b) {
    return a * b;
}

export function divide(a, b) {

    if (b === 0) {
        throw new Error("Cannot divide by zero");
    }

    return a / b;

}
```

### Step 2 — Create `main.js`

```javascript
import {
    add,
    subtract,
    multiply,
    divide
} from "./math.js";

console.log("Addition:", add(10, 5));

console.log("Subtraction:", subtract(10, 5));

console.log("Multiplication:", multiply(10, 5));

console.log("Division:", divide(10, 5));
```

### Step 3 — Create `index.html`

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Modular Calculator</title>
</head>
<body>

    <h1>JavaScript Module Calculator</h1>

    <script type="module" src="./main.js"></script>

</body>
</html>
```

### Expected Output

```text
Addition: 15
Subtraction: 5
Multiplication: 50
Division: 2
```

### What Did You Learn?

- Creating separate modules.
- Exporting functions.
- Importing functions.
- Reusing code.
- Handling errors.
- Running ES Modules in the browser.

---

# 🧪 17. Practical Lab 2 — JSON Student Database

### Objective

Create a simple student-data module using JSON serialization.

Project:

```text
student-database/
│
├── index.html
│
├── main.js
│
└── studentData.js
```

`studentData.js`

```javascript
export const students = [
    {
        id: 1,
        name: "Aman",
        branch: "CSE"
    },
    {
        id: 2,
        name: "Rahul",
        branch: "IT"
    },
    {
        id: 3,
        name: "Sneha",
        branch: "ECE"
    }
];

export function exportStudents() {

    return JSON.stringify(students, null, 2);

}
```

`main.js`

```javascript
import {
    students,
    exportStudents
} from "./studentData.js";

console.log("Student Records:");

students.forEach((student) => {

    console.log(
        `${student.name} - ${student.branch}`
    );

});

const jsonData = exportStudents();

console.log("JSON Data:");

console.log(jsonData);
```

### Expected Output

```text
Student Records:
Aman - CSE
Rahul - IT
Sneha - ECE
```

The JSON data is printed as formatted text.

### Engineering Concepts

- Structured data.
- JSON serialization.
- Named exports.
- Module imports.
- Reusable data functions.

---

# 🧪 18. Practical Lab 3 — Dynamic Module Loading

### Objective

Load an optional report-generation module only when the user requests it.

Project:

```text
dynamic-app/
│
├── index.html
│
├── main.js
│
└── report.js
```

`index.html`

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dynamic Module Demo</title>
</head>
<body>

    <h1>Student Reports</h1>

    <button id="generateReport">
        Generate Report
    </button>

    <script type="module" src="./main.js"></script>

</body>
</html>
```

`report.js`

```javascript
export function generateReport() {

    console.log("Generating student report...");

    return {
        totalStudents: 120,
        averageAttendance: 85
    };

}
```

`main.js`

```javascript
const button = document.querySelector("#generateReport");

button.addEventListener("click", async () => {

    try {

        const reportModule = await import("./report.js");

        const report = reportModule.generateReport();

        console.log(report);

    } catch (error) {

        console.error("Unable to generate report:", error);

    }

});
```

### What Happens?

1. Browser loads `main.js`.
2. User clicks Generate Report.
3. JavaScript requests `report.js`.
4. Dynamic import resolves.
5. The exported function executes.
6. The report is displayed in the console.

This demonstrates on-demand module loading.

---

# 🧪 19. Practical Lab 4 — Complete Modular Student Application

Now combine JSON, modules, validation, and Local Storage.

### Project Structure

```text
student-app/
│
├── index.html
│
└── src/
    │
    ├── main.js
    │
    └── modules/
        │
        ├── validation.js
        ├── storage.js
        ├── student.js
        └── ui.js
```

### `validation.js`

```javascript
export function validateStudent(name, email) {

    const errors = [];

    if (name.trim().length < 3) {
        errors.push("Name must contain at least 3 characters.");
    }

    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!emailPattern.test(email)) {
        errors.push("Invalid email address.");
    }

    return errors;

}
```

### `storage.js`

```javascript
const STORAGE_KEY = "students";

export function loadStudents() {

    try {

        const rawData = localStorage.getItem(STORAGE_KEY);

        const students = rawData ? JSON.parse(rawData) : [];

        if (!Array.isArray(students)) {
            throw new Error("Invalid student data");
        }

        return students;

    } catch (error) {

        console.error("Storage error:", error);

        return [];

    }

}

export function saveStudents(students) {

    localStorage.setItem(
        STORAGE_KEY,
        JSON.stringify(students)
    );

}
```

### `student.js`

```javascript
export function createStudent(name, email) {

    return {
        id: crypto.randomUUID(),
        name: name.trim(),
        email: email.trim()
    };

}
```

### `ui.js`

```javascript
export function renderStudents(students, container) {

    container.replaceChildren();

    students.forEach((student) => {

        const li = document.createElement("li");

        li.textContent =
            `${student.name} - ${student.email}`;

        container.appendChild(li);

    });

}
```

### `main.js`

```javascript
import { validateStudent } from "./modules/validation.js";

import { loadStudents, saveStudents } from "./modules/storage.js";

import { createStudent } from "./modules/student.js";

import { renderStudents } from "./modules/ui.js";

const form = document.querySelector("#studentForm");

const studentList = document.querySelector("#studentList");

const nameInput = document.querySelector("#name");

const emailInput = document.querySelector("#email");

let students = loadStudents();

renderStudents(students, studentList);

form.addEventListener("submit", (event) => {

    event.preventDefault();

    const name = nameInput.value.trim();

    const email = emailInput.value.trim();

    const errors = validateStudent(name, email);

    if (errors.length > 0) {

        alert(errors.join("\n"));

        return;

    }

    const student = createStudent(name, email);

    students.push(student);

    saveStudents(students);

    renderStudents(students, studentList);

    form.reset();

});
```

### `index.html`

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Modular Student Application</title>
</head>
<body>

    <h1>Student Management</h1>

    <form id="studentForm">

        <input
            type="text"
            id="name"
            placeholder="Student Name"
            required
        >

        <input
            type="email"
            id="email"
            placeholder="Email"
            required
        >

        <button type="submit">
            Add Student
        </button>

    </form>

    <h2>Student Records</h2>

    <ul id="studentList"></ul>

    <script type="module" src="./src/main.js"></script>

</body>
</html>
```

### What Makes This Application Modular?

| Module | Responsibility |
|---|---|
| `validation.js` | Validates input |
| `storage.js` | Reads and writes browser storage |
| `student.js` | Creates student records |
| `ui.js` | Renders records |
| `main.js` | Connects application functionality |

This is a basic example of modular architecture.

It is not yet a complete production system: it has no backend, authentication, database synchronization, or comprehensive automated tests.

---

# 🏢 20. Hypothetical Industry Reality Check

## Scenario: A Growing Application Becomes Difficult to Maintain

**Context:** Imagine a startup developing an online education platform.

Initially, the frontend has only a few features:

- Student registration.
- Course listing.
- Search.
- Attendance.
- Reports.

All application logic is written in one file.

### 🔴 Production Problem

After several months:

- The JavaScript file becomes extremely large.
- Developers struggle to locate functions.
- Multiple features duplicate validation logic.
- Changes to storage code accidentally affect unrelated functionality.
- Different developers frequently conflict while editing the same file.

### 🔍 Root Cause

The application has poor separation of concerns.

Different responsibilities are tightly coupled inside one large script.

### 🟢 Engineering Solution

Introduce ES Modules and separate functionality.

```text
education-platform/
│
├── src/
│
├── modules/
│   ├── authentication.js
│   ├── students.js
│   ├── courses.js
│   ├── attendance.js
│   └── reports.js
│
├── services/
│   ├── api.js
│   └── storage.js
│
├── utils/
│   └── validation.js
│
└── main.js
```

Each module has a defined responsibility.

### Data Exchange

The application also communicates with a backend.

Example JSON request body:

```json
{
    "name": "Aman",
    "email": "aman@example.com",
    "branch": "CSE"
}
```

The frontend can serialize this information before sending it through an HTTP request.

### Example

```javascript
const student = {
    name: "Aman",
    email: "aman@example.com",
    branch: "CSE"
};

const response = await fetch("/api/students", {
    method: "POST",
    headers: {
        "Content-Type": "application/json"
    },
    body: JSON.stringify(student)
});
```

The backend receives structured JSON data.

### 🧪 Testing Strategy

1. Test each module independently.
2. Confirm imports resolve correctly.
3. Verify exported functions behave as expected.
4. Test malformed JSON responses.
5. Test missing module files.
6. Verify data serialization.
7. Test the complete application flow.

### ⚖️ Engineering Trade-Offs

| Approach | Advantages | Limitations |
|---|---|---|
| Single large script | Easy to start | Difficult to maintain at scale |
| ES Modules | Clear boundaries and reuse | Requires dependency management |
| Dynamic imports | On-demand loading | Adds asynchronous loading complexity |
| Barrel files | Simplifies import paths | Can hide dependency relationships |

### 💼 Career Connection

Modular programming is fundamental to:

- Frontend engineering.
- Full-stack development.
- Node.js applications.
- React and other component-based ecosystems.
- Large JavaScript codebases.
- Open-source contribution workflows.

**Industry lesson:** Writing code that works is the first step. Organizing code so other developers can understand, test, and extend it is a different engineering skill.

---

# ⚠️ 21. Common Mistakes and Debugging

## Mistake 1 — Using Single Quotes in JSON

❌ Invalid JSON:

```javascript
const data = "{'name':'Aman'}";
```

Correct:

```javascript
const data = '{"name":"Aman"}';
```

## Mistake 2 — Forgetting `JSON.stringify()`

❌ Incorrect:

```javascript
localStorage.setItem("student", {
    name: "Aman"
});
```

Correct:

```javascript
localStorage.setItem(
    "student",
    JSON.stringify({
        name: "Aman"
    })
);
```

## Mistake 3 — Forgetting Curly Braces for Named Imports

❌ Incorrect:

```javascript
import add from "./math.js";
```

If `add` is a named export, use:

```javascript
import { add } from "./math.js";
```

## Mistake 4 — Using Curly Braces for a Default Import

❌ Incorrect:

```javascript
import { Student } from "./student.js";
```

If `Student` is the default export:

```javascript
import Student from "./student.js";
```

## Mistake 5 — Incorrect Module Path

```javascript
import { add } from "./math.js";
```

Check:

- File exists.
- Path is correct.
- File extension is included when required by the environment.
- Filename capitalization matches.

## Mistake 6 — Forgetting `type="module"`

❌ Incorrect:

```html
<script src="./main.js"></script>
```

For browser ES Modules:

```html
<script type="module" src="./main.js"></script>
```

## Mistake 7 — Opening Modules Through `file://`

Module loading can fail because of browser origin and security restrictions.

Use a local development server.

## Mistake 8 — Trying to Use `import` Inside an Ordinary Function

Static imports must be at module top level.

For conditional loading, use dynamic import:

```javascript
async function loadFeature() {

    const module = await import("./feature.js");

    module.start();

}
```

## Mistake 9 — Forgetting That JSON Is Text

```javascript
const data = JSON.stringify({
    age: 20
});

console.log(data.age);
```

This does not retrieve the object's `age` property because `data` is a string.

Parse it first:

```javascript
const object = JSON.parse(data);

console.log(object.age);
```

## Mistake 10 — Creating Circular Module Dependencies

Example:

```text
A.js imports B.js
B.js imports A.js
```

Circular dependencies are allowed in ES Modules, but initialization order and access to bindings can create subtle bugs.

Prefer a clear dependency structure and extract shared functionality into a separate module when necessary.

---

# 🎓 22. AKTU Examination Preparation

## Important Definitions

### Q1. What is JSON?

JSON (JavaScript Object Notation) is a lightweight, text-based, language-independent format used for exchanging structured data.

### Q2. What is serialization?

Serialization is the process of converting a JavaScript value into a JSON string using `JSON.stringify()`.

### Q3. What is deserialization?

Deserialization is the process of converting JSON text into a JavaScript value using `JSON.parse()`.

### Q4. What is a JavaScript module?

A JavaScript module is a file that encapsulates code and exposes selected functionality through imports and exports.

### Q5. What is a named export?

A named export exposes a declaration using its specified name so other modules can import it by that name.

### Q6. What is a default export?

A default export exposes one primary value from a module as its default exported value.

### Q7. What is dynamic import?

Dynamic import is a mechanism for loading a module on demand using the `import()` function-like syntax, which returns a Promise.

## Important Long-Answer Questions

1. Explain JSON and its data types with examples.
2. Explain JSON serialization and deserialization.
3. Differentiate between JavaScript objects and JSON.
4. Explain named and default exports.
5. Explain import and export statements with examples.
6. Explain JavaScript module scope.
7. Explain static and dynamic imports.
8. Discuss the advantages of modular programming.
9. Explain how JavaScript modules are loaded in browsers.
10. Describe a modular JavaScript project structure.

### Important Comparison

| JavaScript Object | JSON |
|---|---|
| Runtime JavaScript value | Text-based data format |
| Supports functions | Does not support functions |
| Property names can be unquoted in object literals | Property names must be double-quoted strings |
| Supports `undefined` | Does not support `undefined` |
| Can contain circular references | Standard JSON cannot represent circular references |

---

# 💼 23. Technical Interview Questions

### Q1. Why is JSON used in web development?

It provides a lightweight, structured, language-independent format for exchanging data between applications.

### Q2. What is the difference between `JSON.stringify()` and `JSON.parse()`?

`JSON.stringify()` converts a JavaScript value into JSON text. `JSON.parse()` converts JSON text into a JavaScript value.

### Q3. Can JSON store functions?

No. JSON supports data values, not executable JavaScript functions.

### Q4. What is the difference between named and default exports?

Named exports expose multiple declarations under specific names. A module can expose one default export, which can be imported using a chosen local name.

### Q5. Why are modules useful?

They improve code organization, reuse, maintainability, scope management, and testability.

### Q6. What is the difference between static and dynamic imports?

Static imports declare dependencies at module scope. Dynamic imports load modules on demand and return Promises.

### Q7. Why do ES Modules use strict mode?

ES Modules automatically execute in strict mode, which helps enforce more predictable JavaScript behaviour.

### Q8. Do top-level module variables become properties of `window`?

No. Top-level declarations in ES Modules remain within their module scope.

### Q9. What is a barrel file?

A barrel file re-exports functionality from multiple modules through one centralized entry point.

### Q10. What is a circular dependency?

A circular dependency occurs when modules depend on each other directly or indirectly.

---

# 🧪 24. Knowledge Check — Predict Before Executing

Do not immediately execute these examples. Predict the output first.

## Challenge 1 — JSON Serialization

```javascript
const student = {
    name: "Aman",
    age: 20
};

const data = JSON.stringify(student);

console.log(typeof data);
```

❓ What is the output?

## Challenge 2 — JSON Parsing

```javascript
const data = '{"name":"Aman","branch":"CSE"}';

const student = JSON.parse(data);

console.log(student.branch);
```

❓ What is the output?

## Challenge 3 — Named Export

`math.js`

```javascript
export function add(a, b) {
    return a + b;
}
```

`main.js`

```javascript
import { add } from "./math.js";

console.log(add(5, 10));
```

❓ What is the output?

## Challenge 4 — Default Export

`greet.js`

```javascript
export default function greet() {
    return "Hello";
}
```

`main.js`

```javascript
import sayHello from "./greet.js";

console.log(sayHello());
```

❓ Why does the import work even though the local name differs?

## Challenge 5 — Module Scope

`user.js`

```javascript
const username = "Aman";

export { username };
```

`main.js`

```javascript
import { username } from "./user.js";

console.log(username);

console.log(window.username);
```

❓ What are the two outputs in a browser?

## Challenge 6 — Dynamic Import

```javascript
async function loadModule() {

    const module = await import("./math.js");

    console.log(module.add(5, 5));

}
```

❓ Why is `await` used here?

---

# 🏗️ 25. Internship Engineering Assignment

## Project: Modular Student Management System

Build a small application using separate JavaScript modules.

### Required Features

| Feature | Module |
|---|---|
| Add student | `student.js` |
| Validate input | `validation.js` |
| Save data | `storage.js` |
| Load data | `storage.js` |
| Render students | `ui.js` |
| Initialize application | `main.js` |
| Export student records | JSON functionality |

### Required Folder Structure

```text
student-management/
│
├── index.html
│
└── src/
    │
    ├── main.js
    │
    ├── modules/
    │   ├── student.js
    │   ├── validation.js
    │   ├── storage.js
    │   └── ui.js
    │
    └── data/
        └── sample.json
```

### Engineering Requirements

1. Use ES Modules.
2. Use named exports for reusable utility functions.
3. Use a default export where a module has one primary responsibility or value.
4. Store student records as JSON.
5. Validate all form input.
6. Handle malformed stored JSON.
7. Keep DOM rendering separate from storage operations.
8. Use clear and meaningful module names.
9. Avoid unnecessary global variables.
10. Test modules independently.

### Suggested Tests

- [ ] Import every module successfully.
- [ ] Add a student.
- [ ] Validate invalid input.
- [ ] Serialize student records.
- [ ] Parse stored JSON.
- [ ] Reload the application.
- [ ] Handle missing storage data.
- [ ] Handle malformed storage data.
- [ ] Verify module boundaries.
- [ ] Export student data in JSON format.

---

# 📋 26. Chapter 23 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Explain JSON.
- [ ] Identify JSON data types.
- [ ] Understand JSON syntax rules.
- [ ] Differentiate JSON from JavaScript objects.
- [ ] Use `JSON.stringify()`.
- [ ] Use `JSON.parse()`.
- [ ] Understand serialization and deserialization.
- [ ] Use JSON replacer and indentation parameters.
- [ ] Explain circular references.
- [ ] Explain JavaScript modules.
- [ ] Use named exports.
- [ ] Use default exports.
- [ ] Import named and default exports.
- [ ] Use import aliases.
- [ ] Use namespace imports.
- [ ] Understand module scope.
- [ ] Load modules using `type="module"`.
- [ ] Understand static and dynamic imports.
- [ ] Organize an application into separate modules.
- [ ] Build a modular student management application.

---

# 🎯 27. Final Learning Outcome

After completing Chapter 23, you should understand two essential foundations of modern JavaScript engineering.

### JSON

You should be able to:

- Represent structured data.
- Serialize JavaScript values.
- Parse JSON strings.
- Exchange data between applications.
- Handle malformed JSON safely.

### JavaScript Modules

You should be able to:

- Divide an application into separate files.
- Export and import functionality.
- Understand module scope.
- Load optional modules dynamically.
- Organize application responsibilities.

### Connection to the Next Chapter

**Chapter 24 — Synchronous vs Asynchronous JavaScript**

Next, we will understand one of the most important concepts in JavaScript.

Why does JavaScript sometimes execute code immediately, while other operations finish later?

We will explore:

- Synchronous execution.
- Asynchronous execution.
- Blocking and non-blocking operations.
- Callbacks.
- Timers.
- Browser APIs.
- Asynchronous programming patterns.

🚀 **Today's engineering lesson:**

> A scalable application needs two things: a predictable way to exchange data and a clean way to organize the code that processes it.
