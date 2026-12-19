# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# ⚡ CHAPTER 15 — ARRAY METHODS & FUNCTIONAL PROGRAMMING

> 🎯 **Internship Day 15:** Learning to process, transform, filter and analyse data using modern JavaScript array methods and functional programming principles.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand higher-order functions.
- Understand callback functions.
- Use `forEach()`.
- Use `map()` to transform arrays.
- Use `filter()` to select elements.
- Use `reduce()` to calculate aggregate values.
- Use `find()` and `findIndex()`.
- Use `some()` and `every()`.
- Sort arrays using `sort()`.
- Flatten nested arrays using `flat()` and `flatMap()`.
- Chain multiple array methods.
- Understand functional programming.
- Understand pure and impure functions.
- Understand immutability.
- Avoid accidental array mutation.
- Build practical data-processing applications.

💡 **Engineering objective:** Learn how professional JavaScript developers process collections of data using expressive, reusable and maintainable code.

---

# 🧠 PART 1 — UNDERSTANDING ARRAY PROCESSING

# 2. Why Do We Need Array Methods?

Imagine you're developing a student management application.

You have thousands of student records.

```javascript
const students = [
    { name: "Aman", marks: 85 },
    { name: "Rahul", marks: 65 },
    { name: "Sneha", marks: 92 },
    { name: "Priya", marks: 78 }
];
```

Your application needs to:

- Display all students.
- Calculate marks.
- Find students who passed.
- Find the highest scorer.
- Calculate the class average.
- Sort students by marks.

You could perform every operation using traditional loops.

Example:

```javascript
let total = 0;

for (let i = 0; i < students.length; i++) {

    total += students[i].marks;

}

console.log(total);
```

This works.

But JavaScript provides built-in array methods that make these operations easier to express.

Example:

```javascript
const total = students.reduce(
    (sum, student) => sum + student.marks,
    0
);

console.log(total);
```

Output:

```text
320
```

The second approach expresses the intention directly: calculate the total.

---

# 3. What Are Array Methods?

### 📖 Definition

Array methods are built-in JavaScript functions available on array objects that perform operations such as iteration, transformation, filtering, searching, sorting and aggregation.

Examples:

```javascript
array.forEach();

array.map();

array.filter();

array.reduce();

array.find();
```

Each method has a different purpose.

### Important Categories

| Category | Methods |
|---|---|
| Iteration | `forEach()` |
| Transformation | `map()`, `flatMap()` |
| Filtering | `filter()` |
| Aggregation | `reduce()` |
| Searching | `find()`, `findIndex()` |
| Condition checking | `some()`, `every()` |
| Sorting | `sort()` |
| Flattening | `flat()` |

---

# 🧩 PART 2 — CALLBACK FUNCTIONS

# 4. What Is a Callback Function?

Before understanding array methods, we need to understand callbacks.

Consider:

```javascript
function greet(name) {

    console.log("Hello " + name);

}

function processUser(callback) {

    callback("Aman");

}

processUser(greet);
```

Output:

```text
Hello Aman
```

### What Happened?

1. We created a function called `greet`.
2. We created another function called `processUser`.
3. We passed `greet` as an argument.
4. `processUser` called the received function.

The function passed into another function is called a callback.

### 📖 Definition

A callback function is a function passed as an argument to another function so that it can be invoked by that function.

### Callback with Anonymous Function

```javascript
function processUser(callback) {

    callback();

}

processUser(function () {

    console.log("User processed successfully.");

});
```

Output:

```text
User processed successfully.
```

### Callback with Arrow Function

```javascript
function processUser(callback) {

    callback();

}

processUser(() => {

    console.log("User processed successfully.");

});
```

Output:

```text
User processed successfully.
```

💡 Array methods frequently accept callback functions.

---

# 5. Higher-Order Functions

### 📖 Definition

A higher-order function is a function that accepts another function as an argument, returns a function, or both.

Example:

```javascript
function calculate(operation, a, b) {

    return operation(a, b);

}

function add(a, b) {

    return a + b;

}

console.log(calculate(add, 10, 20));
```

Output:

```text
30
```

Here:

- `calculate()` is a higher-order function.
- `add()` is passed as a callback.

### Array Methods Are Higher-Order Functions

Example:

```javascript
const numbers = [10, 20, 30];

numbers.forEach(function (number) {

    console.log(number);

});
```

`forEach()` accepts a callback function.

Therefore, it is a higher-order function.

---

# 🔁 PART 3 — forEach()

# 6. Understanding forEach()

The `forEach()` method executes a callback function once for each assigned array element.

### Syntax

```javascript
array.forEach(callback);
```

The callback can receive:

1. Current element.
2. Current index.
3. Original array.

### Basic Example

```javascript
const numbers = [10, 20, 30, 40];

numbers.forEach(function (number) {

    console.log(number);

});
```

Output:

```text
10
20
30
40
```

### Using Arrow Functions

```javascript
const numbers = [10, 20, 30, 40];

numbers.forEach(number => {

    console.log(number);

});
```

### Understanding the Callback Arguments

```javascript
const fruits = ["Apple", "Mango", "Banana"];

fruits.forEach((fruit, index) => {

    console.log(index, fruit);

});
```

Output:

```text
0 Apple
1 Mango
2 Banana
```

### Accessing the Original Array

```javascript
const numbers = [10, 20, 30];

numbers.forEach((number, index, array) => {

    console.log(array);

});
```

The third callback argument refers to the original array.

### Practical Example — Display Student Names

```javascript
const students = ["Aman", "Rahul", "Sneha"];

students.forEach(student => {

    console.log("Student:", student);

});
```

Output:

```text
Student: Aman
Student: Rahul
Student: Sneha
```

### Important: forEach() Returns undefined

```javascript
const numbers = [10, 20, 30];

const result = numbers.forEach(number => {

    return number * 2;

});

console.log(result);
```

Output:

```text
undefined
```

Why?

`forEach()` is designed for executing an operation for each element, not for producing a new array.

The callback's return value is ignored.

💡 Use `forEach()` when you want to perform an action for every element.

Examples:

- Displaying records.
- Logging information.
- Updating an external system.
- Performing side effects.

---

# 🗺️ PART 4 — map()

# 7. Understanding map()

Suppose you have:

```javascript
const numbers = [10, 20, 30];
```

You want to multiply every number by two.

Using a traditional loop:

```javascript
const result = [];

for (let i = 0; i < numbers.length; i++) {

    result.push(numbers[i] * 2);

}

console.log(result);
```

Output:

```text
[20, 40, 60]
```

Now let's use `map()`.

### 📖 Definition

The `map()` method creates a new array by applying a callback function to every assigned element of the original array.

### Syntax

```javascript
const newArray = array.map(callback);
```

### Example

```javascript
const numbers = [10, 20, 30];

const result = numbers.map(number => {

    return number * 2;

});

console.log(result);
```

Output:

```text
[20, 40, 60]
```

### How Does map() Work?

Let's dry-run the program.

Original array:

```text
[10, 20, 30]
```

Iteration 1:

```text
10 × 2 = 20
```

Iteration 2:

```text
20 × 2 = 40
```

Iteration 3:

```text
30 × 2 = 60
```

New array:

```text
[20, 40, 60]
```

### Important Properties

- `map()` creates a new array.
- It processes each assigned element.
- The new array has the same length as the original array.
- It does not automatically modify the original array.
- The callback's return value becomes an element of the new array.

---

# 8. map() with Index

The callback receives the current index as its second argument.

```javascript
const fruits = ["Apple", "Mango", "Banana"];

const result = fruits.map((fruit, index) => {

    return `${index + 1}. ${fruit}`;

});

console.log(result);
```

Output:

```javascript
[
    "1. Apple",
    "2. Mango",
    "3. Banana"
]
```

### Practical Example — Add Prefix to Student Names

```javascript
const students = ["Aman", "Rahul", "Sneha"];

const result = students.map(name => {

    return `Student: ${name}`;

});

console.log(result);
```

Output:

```javascript
[
    "Student: Aman",
    "Student: Rahul",
    "Student: Sneha"
]
```

---

# 9. map() with Objects

This is extremely important in real-world development.

Consider:

```javascript
const students = [

    { name: "Aman", marks: 85 },

    { name: "Rahul", marks: 70 },

    { name: "Sneha", marks: 95 }

];
```

Suppose you only need the student names.

```javascript
const names = students.map(student => {

    return student.name;

});

console.log(names);
```

Output:

```javascript
["Aman", "Rahul", "Sneha"]
```

### Transforming Objects

Suppose you want to add a result status to every student.

```javascript
const students = [

    { name: "Aman", marks: 85 },

    { name: "Rahul", marks: 35 },

    { name: "Sneha", marks: 95 }

];

const updatedStudents = students.map(student => {

    return {

        ...student,

        status: student.marks >= 40 ? "Pass" : "Fail"

    };

});

console.log(updatedStudents);
```

Output:

```javascript
[
    { name: "Aman", marks: 85, status: "Pass" },
    { name: "Rahul", marks: 35, status: "Fail" },
    { name: "Sneha", marks: 95, status: "Pass" }
]
```

Notice that we used object spread.

Each returned object is a new top-level object.

The original student objects are not modified by this particular transformation.

---

# 🔍 PART 5 — filter()

# 10. Understanding filter()

Suppose you have:

```javascript
const numbers = [10, 15, 20, 25, 30];
```

You only want even numbers.

Using a loop:

```javascript
const result = [];

for (const number of numbers) {

    if (number % 2 === 0) {

        result.push(number);

    }

}

console.log(result);
```

Output:

```text
[10, 20, 30]
```

Now let's use `filter()`.

### 📖 Definition

The `filter()` method creates a new array containing only the elements for which the callback returns a truthy value.

### Syntax

```javascript
const result = array.filter(callback);
```

### Example

```javascript
const numbers = [10, 15, 20, 25, 30];

const result = numbers.filter(number => {

    return number % 2 === 0;

});

console.log(result);
```

Output:

```text
[10, 20, 30]
```

### Understanding the Logic

The callback returns:

- `true` → Keep the element.
- `false` → Exclude the element.

| Number | Condition | Result |
|---:|---|---|
| 10 | Even | Keep |
| 15 | Odd | Remove |
| 20 | Even | Keep |
| 25 | Odd | Remove |
| 30 | Even | Keep |

Final result:

```text
[10, 20, 30]
```

---

# 11. filter() with Objects

Consider:

```javascript
const students = [

    { name: "Aman", marks: 85 },

    { name: "Rahul", marks: 35 },

    { name: "Sneha", marks: 95 },

    { name: "Priya", marks: 55 }

];
```

Find students who passed.

```javascript
const passedStudents = students.filter(student => {

    return student.marks >= 40;

});

console.log(passedStudents);
```

Output:

```javascript
[
    { name: "Aman", marks: 85 },
    { name: "Sneha", marks: 95 },
    { name: "Priya", marks: 55 }
]
```

### Practical Example — Product Filtering

```javascript
const products = [

    { name: "Laptop", price: 60000 },

    { name: "Mouse", price: 500 },

    { name: "Keyboard", price: 1500 },

    { name: "Monitor", price: 12000 }

];

const expensiveProducts = products.filter(product => {

    return product.price > 5000;

});

console.log(expensiveProducts);
```

Output:

```javascript
[
    { name: "Laptop", price: 60000 },
    { name: "Monitor", price: 12000 }
]
```

💡 `filter()` is frequently used in search interfaces, dashboards and product catalogues.

---

# ➕ PART 6 — reduce()

# 12. Understanding reduce()

Imagine you have:

```javascript
const numbers = [10, 20, 30, 40];
```

You want to calculate their sum.

Using a loop:

```javascript
let total = 0;

for (const number of numbers) {

    total += number;

}

console.log(total);
```

Output:

```text
100
```

Now let's understand `reduce()`.

### 📖 Definition

The `reduce()` method executes a reducer callback for each assigned array element and accumulates the result into a single value.

### Syntax

```javascript
array.reduce(callback, initialValue);
```

The callback receives:

1. Accumulator.
2. Current value.
3. Current index.
4. Original array.

### Example

```javascript
const numbers = [10, 20, 30, 40];

const total = numbers.reduce((sum, number) => {

    return sum + number;

}, 0);

console.log(total);
```

Output:

```text
100
```

---

# 13. Understanding the Accumulator

The accumulator stores the result produced by previous iterations.

Consider:

```javascript
const numbers = [10, 20, 30];

const total = numbers.reduce((sum, number) => {

    return sum + number;

}, 0);
```

Initial accumulator:

```text
sum = 0
```

### Dry Run

| Iteration | Accumulator | Current Value | New Accumulator |
|---|---:|---:|---:|
| 1 | 0 | 10 | 10 |
| 2 | 10 | 20 | 30 |
| 3 | 30 | 30 | 60 |

Final result:

```text
60
```

### Visual Understanding

```text
Initial:
sum = 0

First:
0 + 10 = 10

Second:
10 + 20 = 30

Third:
30 + 30 = 60

Final:
60
```

### Why Is Initial Value Important?

Without an initial value:

```javascript
const numbers = [10, 20, 30];

const result = numbers.reduce((sum, number) => {

    return sum + number;

});

console.log(result);
```

Output:

```text
60
```

Without an initial value, the first array element becomes the initial accumulator, and iteration starts from the second element.

But:

```javascript
[].reduce((sum, number) => sum + number);
```

throws a `TypeError`.

Using an initial value:

```javascript
const result = [].reduce((sum, number) => sum + number, 0);

console.log(result);
```

Output:

```text
0
```

💡 Providing an appropriate initial value usually makes `reduce()` safer and more predictable.

---

# 14. reduce() for Different Operations

## Calculate Product

```javascript
const numbers = [2, 3, 4];

const product = numbers.reduce((result, number) => {

    return result * number;

}, 1);

console.log(product);
```

Output:

```text
24
```

## Calculate Average

```javascript
const marks = [80, 90, 100];

const total = marks.reduce((sum, mark) => {

    return sum + mark;

}, 0);

const average = total / marks.length;

console.log(average);
```

Output:

```text
90
```

## Count Elements

```javascript
const numbers = [10, 20, 30, 40];

const count = numbers.reduce((total, number) => {

    return total + 1;

}, 0);

console.log(count);
```

Output:

```text
4
```

## Calculate Total Product Price

```javascript
const cart = [

    { name: "Laptop", price: 50000 },

    { name: "Mouse", price: 1000 },

    { name: "Keyboard", price: 2000 }

];

const total = cart.reduce((sum, product) => {

    return sum + product.price;

}, 0);

console.log(total);
```

Output:

```text
53000
```

---

# 🔎 PART 7 — SEARCHING METHODS

# 15. find()

### 📖 Definition

The `find()` method returns the first element that satisfies the provided testing function.

If no element satisfies the condition, it returns `undefined`.

### Example

```javascript
const numbers = [10, 20, 30, 40];

const result = numbers.find(number => {

    return number > 20;

});

console.log(result);
```

Output:

```text
30
```

Why?

- 10 is not greater than 20.
- 20 is not greater than 20.
- 30 satisfies the condition.
- The search stops.

### find() with Objects

```javascript
const students = [

    { id: 1, name: "Aman" },

    { id: 2, name: "Rahul" },

    { id: 3, name: "Sneha" }

];

const student = students.find(student => {

    return student.id === 2;

});

console.log(student);
```

Output:

```javascript
{ id: 2, name: "Rahul" }
```

---

# 16. findIndex()

Returns the index of the first matching element.

```javascript
const numbers = [10, 20, 30, 40];

const index = numbers.findIndex(number => {

    return number > 20;

});

console.log(index);
```

Output:

```text
2
```

If no element matches:

```javascript
const index = numbers.findIndex(number => number > 100);

console.log(index);
```

Output:

```text
-1
```

### Difference

| Method | Returns |
|---|---|
| `find()` | Matching element |
| `findIndex()` | Index of matching element |

---

# 17. some()

Checks whether at least one array element satisfies a condition.

```javascript
const marks = [30, 45, 55, 70];

const result = marks.some(mark => {

    return mark >= 60;

});

console.log(result);
```

Output:

```text
true
```

Why?

At least one mark is greater than or equal to 60.

### Another Example

```javascript
const marks = [30, 40, 50];

console.log(marks.some(mark => mark >= 60));
```

Output:

```text
false
```

---

# 18. every()

Checks whether every assigned array element satisfies a condition.

```javascript
const marks = [80, 90, 95];

const result = marks.every(mark => {

    return mark >= 40;

});

console.log(result);
```

Output:

```text
true
```

All students' marks satisfy the condition.

### Example

```javascript
const marks = [80, 35, 95];

console.log(marks.every(mark => mark >= 40));
```

Output:

```text
false
```

One element fails the condition.

### Difference Between some() and every()

| Method | Meaning |
|---|---|
| `some()` | At least one element satisfies the condition |
| `every()` | Every element satisfies the condition |

### Important

Both methods return `true` for an empty array.

This follows their logical definitions:

- No element exists to disprove `some()`'s condition.
- No element exists to violate `every()`'s condition.

This behaviour is called vacuous truth.

---

# 🔃 PART 8 — SORTING ARRAYS

# 19. sort()

The `sort()` method sorts array elements.

### Basic Example

```javascript
const fruits = ["Mango", "Apple", "Banana"];

fruits.sort();

console.log(fruits);
```

Output:

```javascript
["Apple", "Banana", "Mango"]
```

### Important: Default Numeric Sorting Problem

Consider:

```javascript
const numbers = [10, 5, 100, 25];

numbers.sort();

console.log(numbers);
```

Output:

```javascript
[10, 100, 25, 5]
```

Why?

By default, `sort()` compares string representations of elements according to their UTF-16 code units.

It does not perform ordinary numerical sorting.

### Correct Numeric Sorting — Ascending

```javascript
const numbers = [10, 5, 100, 25];

numbers.sort((a, b) => {

    return a - b;

});

console.log(numbers);
```

Output:

```javascript
[5, 10, 25, 100]
```

### Descending Order

```javascript
const numbers = [10, 5, 100, 25];

numbers.sort((a, b) => {

    return b - a;

});

console.log(numbers);
```

Output:

```javascript
[100, 25, 10, 5]
```

### Understanding the Comparator

The comparator receives two values:

```javascript
(a, b)
```

Its return value determines their ordering.

| Return Value | Meaning |
|---|---|
| Negative | Place `a` before `b` |
| Positive | Place `a` after `b` |
| Zero | Treat them as equal for ordering |

For ascending numeric order:

```javascript
(a, b) => a - b
```

For descending numeric order:

```javascript
(a, b) => b - a
```

---

# 20. Sorting Objects

Suppose:

```javascript
const students = [

    { name: "Aman", marks: 85 },

    { name: "Rahul", marks: 65 },

    { name: "Sneha", marks: 95 }

];
```

Sort by marks in ascending order.

```javascript
students.sort((a, b) => {

    return a.marks - b.marks;

});

console.log(students);
```

Output:

```javascript
[
    { name: "Rahul", marks: 65 },
    { name: "Aman", marks: 85 },
    { name: "Sneha", marks: 95 }
]
```

### Sort by Marks — Descending

```javascript
students.sort((a, b) => {

    return b.marks - a.marks;

});
```

### Important: sort() Mutates the Original Array

```javascript
const numbers = [30, 10, 20];

const result = numbers.sort((a, b) => a - b);

console.log(numbers);

console.log(result);
```

Output:

```javascript
[10, 20, 30]

[10, 20, 30]
```

Both variables refer to the same sorted array.

### Non-Mutating Alternative

Use `toSorted()` in modern JavaScript environments that support it.

```javascript
const numbers = [30, 10, 20];

const result = numbers.toSorted((a, b) => a - b);

console.log(numbers);

console.log(result);
```

Output:

```javascript
[30, 10, 20]

[10, 20, 30]
```

If `toSorted()` is unavailable in your target environment, create a copy first:

```javascript
const result = [...numbers].sort((a, b) => a - b);
```

---

# 🧱 PART 9 — FLATTENING ARRAYS

# 21. flat()

Sometimes arrays contain nested arrays.

Example:

```javascript
const numbers = [10, [20, 30], [40, 50]];

console.log(numbers.flat());
```

Output:

```javascript
[10, 20, 30, 40, 50]
```

### What Does flat() Do?

It creates a new array with nested array elements flattened up to the specified depth.

### Flattening Multiple Levels

```javascript
const numbers = [10, [20, [30, 40]]];

console.log(numbers.flat());

console.log(numbers.flat(2));
```

Output:

```javascript
[10, 20, [30, 40]]

[10, 20, 30, 40]
```

### Flatten Completely

```javascript
const numbers = [10, [20, [30, [40]]]];

console.log(numbers.flat(Infinity));
```

Output:

```javascript
[10, 20, 30, 40]
```

---

# 22. flatMap()

`flatMap()` performs mapping followed by flattening one level.

Example:

```javascript
const numbers = [1, 2, 3];

const result = numbers.flatMap(number => {

    return [number, number * 2];

});

console.log(result);
```

Output:

```javascript
[1, 2, 2, 4, 3, 6]
```

### Understanding

First, mapping produces:

```javascript
[
    [1, 2],
    [2, 4],
    [3, 6]
]
```

Then one level of flattening produces:

```javascript
[1, 2, 2, 4, 3, 6]
```

### Another Example

```javascript
const sentences = [

    "JavaScript is powerful",

    "Programming is interesting"

];

const words = sentences.flatMap(sentence => {

    return sentence.split(" ");

});

console.log(words);
```

Output:

```javascript
[
    "JavaScript",
    "is",
    "powerful",
    "Programming",
    "is",
    "interesting"
]
```

---

# 🔗 PART 10 — METHOD CHAINING

# 23. What Is Method Chaining?

Method chaining means calling multiple methods sequentially on the result of previous operations.

Imagine this dataset:

```javascript
const students = [

    { name: "Aman", marks: 85 },

    { name: "Rahul", marks: 35 },

    { name: "Sneha", marks: 95 },

    { name: "Priya", marks: 70 }

];
```

Requirements:

1. Select students who passed.
2. Extract their names.
3. Convert their names to uppercase.

### Without Method Chaining

```javascript
const passedStudents = students.filter(student => {

    return student.marks >= 40;

});

const names = passedStudents.map(student => {

    return student.name;

});

const result = names.map(name => {

    return name.toUpperCase();

});

console.log(result);
```

Output:

```javascript
["AMAN", "SNEHA", "PRIYA"]
```

### With Method Chaining

```javascript
const result = students

    .filter(student => student.marks >= 40)

    .map(student => student.name)

    .map(name => name.toUpperCase());

console.log(result);
```

Output:

```javascript
["AMAN", "SNEHA", "PRIYA"]
```

### Understanding the Pipeline

```text
Original Students
       |
       v
    filter()
       |
       v
Passed Students
       |
       v
     map()
       |
       v
Student Names
       |
       v
     map()
       |
       v
Uppercase Names
```

Each method receives the array returned by the previous method.

💡 Method chaining can make data-processing pipelines easier to read.

---

# 🧠 PART 11 — FUNCTIONAL PROGRAMMING

# 24. What Is Functional Programming?

### 📖 Definition

Functional programming is a programming paradigm that emphasizes functions, expressions, predictable computation and controlled side effects.

In simple words:

🧠 Instead of directly modifying everything, we organize programs around functions that transform input into output.

JavaScript supports multiple programming paradigms, including:

- Procedural programming.
- Object-oriented programming.
- Functional programming.

It is a multi-paradigm language.

---

# 25. Pure Functions

### 📖 Definition

A pure function:

1. Produces the same output for the same input.
2. Does not create observable side effects.

Example:

```javascript
function add(a, b) {

    return a + b;

}

console.log(add(10, 20));

console.log(add(10, 20));
```

Output:

```text
30
30
```

The same inputs produce the same result.

### Another Pure Function

```javascript
function calculateSquare(number) {

    return number * number;

}

console.log(calculateSquare(5));
```

Output:

```text
25
```

### Impure Function

```javascript
let total = 0;

function addToTotal(number) {

    total += number;

    return total;

}

console.log(addToTotal(10));

console.log(addToTotal(10));
```

Output:

```text
10
20
```

Why is it impure?

Its output depends on and changes external state.

### Comparison

| Pure Function | Impure Function |
|---|---|
| Same input → same output | Output may depend on external state |
| No observable side effects | Can create side effects |
| Easier to test | Requires more state awareness |
| Predictable | Can be harder to reason about |

---

# 26. Immutability in Functional Programming

Immutability means avoiding changes to existing data.

Consider:

```javascript
const numbers = [10, 20, 30];

numbers.push(40);

console.log(numbers);
```

Output:

```javascript
[10, 20, 30, 40]
```

The original array was modified.

### Alternative: Create a New Array

```javascript
const numbers = [10, 20, 30];

const updatedNumbers = [...numbers, 40];

console.log(numbers);

console.log(updatedNumbers);
```

Output:

```javascript
[10, 20, 30]

[10, 20, 30, 40]
```

This approach preserves the original array.

### Another Example — Updating Objects

```javascript
const student = {

    name: "Aman",

    semester: 3

};

const updatedStudent = {

    ...student,

    semester: 4

};

console.log(student.semester);

console.log(updatedStudent.semester);
```

Output:

```text
3
4
```

### Important

`const` does not make arrays and objects immutable.

It prevents reassignment of the variable binding.

The array or object can still be modified.

Immutability is a programming practice, not an automatic property of `const`.

---

# 27. Side Effects

A side effect occurs when a function does something observable beyond returning its result.

Examples:

- Modifying external variables.
- Changing an object passed into a function.
- Writing to a file.
- Sending a network request.
- Updating a database.
- Logging output.

Example:

```javascript
function updateStudent(student) {

    student.semester = 4;

    return student;

}
```

This function modifies the original object.

A less mutation-prone alternative:

```javascript
function updateStudent(student) {

    return {

        ...student,

        semester: 4

    };

}
```

The second function creates a new top-level object.

However, if nested objects are present, you must also consider nested references.

---

# 🧪 PART 12 — PRACTICAL ENGINEERING LABS

# 28. Practical Lab 1 — Student Result Processor

### Scenario

A college application stores student records.

You need to calculate:

- Passed students.
- Student names.
- Class average.
- Highest marks.

### Dataset

```javascript
const students = [

    { name: "Aman", marks: 85 },

    { name: "Rahul", marks: 35 },

    { name: "Sneha", marks: 95 },

    { name: "Priya", marks: 70 },

    { name: "Rohan", marks: 55 }

];
```

### Step 1 — Filter Passed Students

```javascript
const passedStudents = students.filter(student => {

    return student.marks >= 40;

});
```

### Step 2 — Extract Names

```javascript
const names = passedStudents.map(student => {

    return student.name;

});
```

### Step 3 — Calculate Total

```javascript
const total = students.reduce((sum, student) => {

    return sum + student.marks;

}, 0);
```

### Step 4 — Calculate Average

```javascript
const average = total / students.length;
```

### Step 5 — Find Highest Scorer

```javascript
const highestScorer = students.reduce((highest, student) => {

    return student.marks > highest.marks ? student : highest;

});
```

### Complete Implementation

```javascript
const students = [

    { name: "Aman", marks: 85 },

    { name: "Rahul", marks: 35 },

    { name: "Sneha", marks: 95 },

    { name: "Priya", marks: 70 },

    { name: "Rohan", marks: 55 }

];

const passedStudents = students.filter(student => {

    return student.marks >= 40;

});

const names = passedStudents.map(student => {

    return student.name;

});

const total = students.reduce((sum, student) => {

    return sum + student.marks;

}, 0);

const average = total / students.length;

const highestScorer = students.reduce((highest, student) => {

    return student.marks > highest.marks ? student : highest;

});

console.log("Passed:", passedStudents);

console.log("Names:", names);

console.log("Total:", total);

console.log("Average:", average);

console.log("Highest Scorer:", highestScorer);
```

Expected key results:

```text
Passed:
Aman, Sneha, Priya, Rohan

Names:
["Aman", "Sneha", "Priya", "Rohan"]

Total:
340

Average:
68

Highest Scorer:
Sneha — 95
```

### Engineering Concepts

- Filtering.
- Mapping.
- Aggregation.
- Searching through reduction.
- Data transformation.

---

# 29. Practical Lab 2 — E-Commerce Shopping Cart

### Scenario

An online shopping application needs to calculate the total cart value.

Dataset:

```javascript
const cart = [

    { name: "Laptop", price: 50000, quantity: 1 },

    { name: "Mouse", price: 1000, quantity: 2 },

    { name: "Keyboard", price: 2000, quantity: 1 }

];
```

### Calculate Total

```javascript
const total = cart.reduce((sum, product) => {

    return sum + product.price * product.quantity;

}, 0);

console.log(total);
```

Output:

```text
54000
```

### Add Individual Subtotals

```javascript
const updatedCart = cart.map(product => {

    return {

        ...product,

        subtotal: product.price * product.quantity

    };

});

console.log(updatedCart);
```

Output:

```javascript
[
    {
        name: "Laptop",
        price: 50000,
        quantity: 1,
        subtotal: 50000
    },
    {
        name: "Mouse",
        price: 1000,
        quantity: 2,
        subtotal: 2000
    },
    {
        name: "Keyboard",
        price: 2000,
        quantity: 1,
        subtotal: 2000
    }
]
```

### Filter Expensive Products

```javascript
const expensiveProducts = cart.filter(product => {

    return product.price >= 5000;

});
```

Output:

```javascript
[
    { name: "Laptop", price: 50000, quantity: 1 }
]
```

---

# 30. Practical Lab 3 — Product Search System

### Scenario

A product catalogue needs searching and filtering.

```javascript
const products = [

    { id: 1, name: "Laptop", category: "Electronics", price: 60000 },

    { id: 2, name: "Mouse", category: "Accessories", price: 500 },

    { id: 3, name: "Monitor", category: "Electronics", price: 12000 },

    { id: 4, name: "Keyboard", category: "Accessories", price: 1500 }

];
```

### Search by Category

```javascript
const electronics = products.filter(product => {

    return product.category === "Electronics";

});
```

### Search by Name

```javascript
const searchTerm = "lap";

const result = products.filter(product => {

    return product.name
        .toLowerCase()
        .includes(searchTerm.toLowerCase());

});

console.log(result);
```

### Sort by Price

```javascript
const sortedProducts = products.toSorted((a, b) => {

    return a.price - b.price;

});
```

If the runtime does not support `toSorted()`:

```javascript
const sortedProducts = [...products].sort((a, b) => {

    return a.price - b.price;

});
```

### Check Whether Expensive Products Exist

```javascript
const hasExpensiveProduct = products.some(product => {

    return product.price > 50000;

});

console.log(hasExpensiveProduct);
```

Output:

```text
true
```

---

# 31. Practical Lab 4 — Grouping Data with reduce()

### Scenario

You have employees from different departments.

```javascript
const employees = [

    { name: "Aman", department: "Engineering" },

    { name: "Rahul", department: "HR" },

    { name: "Sneha", department: "Engineering" },

    { name: "Priya", department: "Marketing" },

    { name: "Rohan", department: "HR" }

];
```

You want to group employees by department.

### Implementation

```javascript
const groupedEmployees = employees.reduce((groups, employee) => {

    const department = employee.department;

    if (!groups[department]) {

        groups[department] = [];

    }

    groups[department].push(employee.name);

    return groups;

}, {});

console.log(groupedEmployees);
```

Output:

```javascript
{
    Engineering: ["Aman", "Sneha"],
    HR: ["Rahul", "Rohan"],
    Marketing: ["Priya"]
}
```

### Understanding the Logic

Initially:

```javascript
groups = {};
```

First employee:

```javascript
groups.Engineering = ["Aman"];
```

Second employee:

```javascript
groups.HR = ["Rahul"];
```

Third employee:

```javascript
groups.Engineering.push("Sneha");
```

The process continues until every employee is grouped.

This pattern is frequently used in data transformation.

---

# 🐛 PART 13 — DEBUGGING AND COMMON MISTAKES

# 32. Common Mistakes

## Mistake 1 — Expecting forEach() to Return an Array

Incorrect:

```javascript
const numbers = [1, 2, 3];

const result = numbers.forEach(number => number * 2);

console.log(result);
```

Output:

```text
undefined
```

Correct:

```javascript
const result = numbers.map(number => number * 2);
```

## Mistake 2 — Forgetting return in map()

Incorrect:

```javascript
const numbers = [1, 2, 3];

const result = numbers.map(number => {

    number * 2;

});

console.log(result);
```

Output:

```javascript
[undefined, undefined, undefined]
```

Why?

The callback does not return anything.

Correct:

```javascript
const result = numbers.map(number => {

    return number * 2;

});
```

Or:

```javascript
const result = numbers.map(number => number * 2);
```

## Mistake 3 — Using map() Instead of filter()

Suppose you want only even numbers.

Incorrect:

```javascript
const numbers = [1, 2, 3, 4];

const result = numbers.map(number => number % 2 === 0);

console.log(result);
```

Output:

```javascript
[false, true, false, true]
```

Why?

`map()` transforms every element into the callback's return value.

Correct:

```javascript
const result = numbers.filter(number => number % 2 === 0);
```

## Mistake 4 — Forgetting the Initial Value in reduce()

```javascript
const numbers = [];

const result = numbers.reduce((sum, number) => sum + number);
```

This throws a TypeError.

Safer:

```javascript
const result = numbers.reduce((sum, number) => sum + number, 0);
```

## Mistake 5 — Incorrect Numeric Sorting

Incorrect:

```javascript
const numbers = [100, 5, 20];

numbers.sort();
```

Correct:

```javascript
numbers.sort((a, b) => a - b);
```

## Mistake 6 — Accidentally Mutating the Original Array

```javascript
const numbers = [30, 10, 20];

numbers.sort((a, b) => a - b);
```

`sort()` modifies the original array.

Safer:

```javascript
const sorted = [...numbers].sort((a, b) => a - b);
```

## Mistake 7 — Confusing some() and every()

```javascript
const marks = [80, 90, 35];
```

```javascript
marks.some(mark => mark >= 40);
```

Returns `true` because at least one mark passes.

```javascript
marks.every(mark => mark >= 40);
```

Returns `false` because not every mark passes.

## Mistake 8 — Mutating Objects Inside map()

Consider:

```javascript
const students = [

    { name: "Aman", marks: 85 },

    { name: "Rahul", marks: 70 }

];

const result = students.map(student => {

    student.marks += 5;

    return student;

});
```

This modifies the original student objects.

A better approach:

```javascript
const result = students.map(student => {

    return {

        ...student,

        marks: student.marks + 5

    };

});
```

Now new top-level objects are created.

---

# 🏢 PART 14 — HYPOTHETICAL INDUSTRY REALITY CHECK

# 33. Scenario: E-Commerce Product Catalogue

Imagine a company develops an online shopping application.

The catalogue contains thousands of products.

The frontend must:

- Search products.
- Filter by category.
- Sort by price.
- Calculate cart totals.
- Display product details.

### 🚨 Production Problem

The original implementation uses several nested loops and repeatedly modifies the same product objects.

As the application grows:

- Code becomes difficult to maintain.
- Different screens accidentally share modified data.
- Filtering logic gets duplicated.
- Sorting changes the original catalogue unexpectedly.

### 🔍 Root Cause

The application lacks a clear data-processing strategy.

### 🛠️ Better Implementation

```javascript
const products = [

    { id: 1, name: "Laptop", category: "Electronics", price: 60000 },

    { id: 2, name: "Mouse", category: "Accessories", price: 500 },

    { id: 3, name: "Monitor", category: "Electronics", price: 12000 },

    { id: 4, name: "Keyboard", category: "Accessories", price: 1500 }

];

function getProductsByCategory(products, category) {

    return products.filter(product => {

        return product.category === category;

    });

}

function sortProductsByPrice(products) {

    return products.toSorted((a, b) => {

        return a.price - b.price;

    });

}

function calculateCatalogueValue(products) {

    return products.reduce((total, product) => {

        return total + product.price;

    }, 0);

}

const electronics = getProductsByCategory(products, "Electronics");

const sortedProducts = sortProductsByPrice(products);

const totalValue = calculateCatalogueValue(products);

console.log(electronics);

console.log(sortedProducts);

console.log(totalValue);
```

### 🧪 Testing Strategy

| Test | Expected Behaviour |
|---|---|
| Filter Electronics | Only Electronics products |
| Sort by price | Lowest price first |
| Calculate catalogue value | Sum of all prices |
| Original catalogue | Remains unchanged |
| Empty product array | Returns an empty result or zero where appropriate |

### Engineering Trade-Offs

Array methods improve readability, but they are not automatically faster than loops.

For example:

```javascript
products
    .filter(...)
    .map(...)
    .reduce(...);
```

may create intermediate arrays.

For large datasets or performance-critical code, evaluate:

- Number of iterations.
- Intermediate allocations.
- Memory consumption.
- Whether operations can be combined safely.
- Whether filtering should happen on the server.

### Career Connection

These techniques are useful in:

- Frontend engineering.
- React development.
- Node.js backend development.
- API data transformation.
- E-commerce systems.
- Analytics dashboards.
- Data processing pipelines.

**This is a hypothetical engineering scenario.**

---

# 📈 PART 15 — PERFORMANCE AND COMPLEXITY

# 34. Understanding Time Complexity

Let's examine common array methods.

Assume the array contains `n` elements.

| Method | Typical Time Complexity |
|---|---|
| `forEach()` | O(n) |
| `map()` | O(n) |
| `filter()` | O(n) |
| `reduce()` | O(n) |
| `find()` | O(n) worst case |
| `findIndex()` | O(n) worst case |
| `some()` | O(n) worst case |
| `every()` | O(n) worst case |
| `sort()` | Commonly O(n log n), depending on implementation |
| `flat()` | Depends on total elements traversed |

### Important Performance Concepts

**1. Short-circuiting**

Methods such as `find()`, `some()` and `every()` can stop once their result is determined.

**2. Intermediate arrays**

Chaining `filter()` and `map()` generally creates separate intermediate arrays.

**3. Mutation**

`sort()` modifies the original array, whereas `toSorted()` returns a new array.

**4. Large datasets**

For very large datasets, consider server-side processing, streaming or more specialized data structures.

---

# 🎓 PART 16 — AKTU EXAMINATION PREPARATION

# 35. Important 2-Mark Questions

1. Define callback function.
2. What is a higher-order function?
3. What is the purpose of forEach()?
4. Define map().
5. Define filter().
6. What is reduce()?
7. What is the difference between find() and findIndex()?
8. What is the purpose of some()?
9. What is the purpose of every()?
10. What is array method chaining?
11. Define functional programming.
12. What is a pure function?
13. What is immutability?
14. What is the purpose of flat()?
15. What is the difference between sort() and toSorted()?

# 36. Important 5-Mark Questions

1. Explain forEach() with a suitable example.
2. Explain map() and filter() with examples.
3. Explain reduce() with its accumulator.
4. Differentiate between map() and forEach().
5. Explain find(), findIndex(), some() and every().
6. Explain array sorting with a comparator.
7. Explain flat() and flatMap().
8. Explain method chaining.
9. Explain pure and impure functions.
10. Explain immutability in JavaScript.

# 37. Important 10-Mark Questions

1. Explain important JavaScript array methods with suitable examples.
2. Explain map(), filter() and reduce() with programs.
3. Explain searching and sorting methods in JavaScript.
4. Explain higher-order functions and callback functions.
5. Explain functional programming principles in JavaScript.
6. Explain method chaining with a suitable application.
7. Explain array processing using map(), filter() and reduce().

### 📝 AKTU Answer-Writing Strategy

For a 10-mark question:

1. Write the definition.
2. Explain the syntax.
3. Describe the working.
4. Write a suitable program.
5. Show expected output.
6. Explain the practical application.
7. Mention important differences and limitations.

---

# 💼 PART 17 — INTERVIEW PREPARATION

# 38. Important Interview Questions

### Q1. What is the difference between map() and forEach()?

`map()` creates a new array containing callback return values.

`forEach()` executes a callback for each assigned element and returns `undefined`.

### Q2. What is the difference between map() and filter()?

`map()` transforms elements.

`filter()` selects elements that satisfy a condition.

### Q3. What is reduce()?

`reduce()` processes array elements using an accumulator and produces a single accumulated result.

### Q4. What is a callback function?

A function passed to another function to be invoked by it.

### Q5. What is a higher-order function?

A function that accepts another function as an argument, returns a function, or both.

### Q6. What is the difference between find() and filter()?

`find()` returns the first matching element.

`filter()` returns an array containing all matching elements.

### Q7. What is the difference between some() and every()?

`some()` checks whether at least one element satisfies a condition.

`every()` checks whether all assigned elements satisfy a condition.

### Q8. Does sort() modify the original array?

Yes. `sort()` mutates the original array.

### Q9. How do you sort numbers in ascending order?

```javascript
numbers.sort((a, b) => a - b);
```

### Q10. What is method chaining?

Calling multiple methods sequentially on the result returned by previous methods.

### Q11. What is a pure function?

A function that produces the same result for the same inputs and has no observable side effects.

### Q12. Is map() always faster than a for loop?

No. Performance depends on the workload, JavaScript engine and implementation.

### Q13. Does filter() modify the original array?

No. It creates a new array containing the selected elements. However, object references inside the new array can still point to the original objects.

### Q14. What is flatMap()?

It maps array elements and then flattens the result by one level.

---

# 🧠 PART 18 — KNOWLEDGE CHECK

# 39. Predict the Output

Do not execute the code immediately.

First, dry-run it manually.

## Challenge 1 — forEach()

```javascript
const numbers = [10, 20, 30];

const result = numbers.forEach(number => {

    return number * 2;

});

console.log(result);
```

What is the output?

Why?

## Challenge 2 — map()

```javascript
const numbers = [2, 4, 6];

const result = numbers.map(number => number + 5);

console.log(result);
```

Predict the resulting array.

## Challenge 3 — filter()

```javascript
const numbers = [5, 10, 15, 20, 25];

const result = numbers.filter(number => number > 12);

console.log(result);
```

Which values remain?

## Challenge 4 — reduce()

```javascript
const numbers = [5, 10, 15];

const result = numbers.reduce((sum, number) => {

    return sum + number;

}, 10);

console.log(result);
```

Why does the initial accumulator start at 10?

## Challenge 5 — find()

```javascript
const numbers = [5, 10, 15, 20];

const result = numbers.find(number => number > 10);

console.log(result);
```

Why does the search stop at 15?

## Challenge 6 — some() and every()

```javascript
const marks = [80, 90, 35];

console.log(marks.some(mark => mark >= 40));

console.log(marks.every(mark => mark >= 40));
```

Predict both outputs and explain the difference.

## Challenge 7 — Sorting

```javascript
const numbers = [100, 5, 20, 1];

console.log(numbers.toSorted((a, b) => a - b));
```

What is the output?

## Challenge 8 — Method Chaining

```javascript
const numbers = [1, 2, 3, 4, 5, 6];

const result = numbers

    .filter(number => number % 2 === 0)

    .map(number => number * 10)

    .reduce((sum, number) => sum + number, 0);

console.log(result);
```

Explain each stage and calculate the final output.

---

# 🔴 PART 19 — ENGINEERING CHALLENGE

# 40. Build a Student Analytics Dashboard

Now it's your turn to combine everything.

### Initial Dataset

```javascript
const students = [

    { id: 1, name: "Aman", branch: "CSE", marks: 85 },

    { id: 2, name: "Rahul", branch: "ECE", marks: 35 },

    { id: 3, name: "Sneha", branch: "CSE", marks: 95 },

    { id: 4, name: "Priya", branch: "IT", marks: 70 },

    { id: 5, name: "Rohan", branch: "ECE", marks: 55 },

    { id: 6, name: "Neha", branch: "CSE", marks: 45 }

];
```

## Required Features

### 1. Display All Students

Use `forEach()`.

Display:

- Student name.
- Branch.
- Marks.

### 2. Extract Student Names

Use `map()`.

Expected structure:

```javascript
["Aman", "Rahul", "Sneha", "Priya", "Rohan", "Neha"]
```

### 3. Find Passed Students

Use `filter()`.

Passing criteria:

```text
Marks >= 40
```

### 4. Calculate Class Average

Use `reduce()`.

### 5. Find Highest Scorer

Use `reduce()` or another suitable approach.

### 6. Find a Student by ID

Use `find()`.

### 7. Check Whether Anyone Scored Above 90

Use `some()`.

### 8. Check Whether Every Student Passed

Use `every()`.

### 9. Sort Students by Marks

Use `toSorted()` or a copied array with `sort()`.

### 10. Generate a Summary

Use method chaining.

Expected report structure:

```text
STUDENT ANALYTICS REPORT

Total Students: 6
Passed Students: 5
Class Average: 64.17
Highest Scorer: Sneha
Students Above 90: Yes
All Students Passed: No
```

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Display student records | forEach() |
| 🟡 Intermediate | Extract names and filter | map(), filter() |
| 🟠 Advanced | Calculate analytics | reduce(), find() |
| 🔴 Engineering | Complete dashboard | Method chaining and functional programming |

---

# 🧪 PART 20 — TESTING YOUR APPLICATION

# 41. Testing Strategy

A professional developer tests normal cases and edge cases.

Consider these tests:

| Test Case | Expected Behaviour |
|---|---|
| Empty student array | Average should follow a defined policy |
| One student | Average equals that student's marks |
| All students pass | `every()` returns true |
| One student fails | `every()` returns false |
| No student matches search | `find()` returns undefined |
| No student matches filter | `filter()` returns an empty array |
| Duplicate marks | Sorting handles equal values |
| Original dataset | Remains unchanged when using non-mutating operations |

### Important

For an empty student array, avoid blindly calculating:

```javascript
total / students.length
```

Because division by zero produces `NaN` for `0 / 0`.

Handle the empty case explicitly.

---

# 📚 PART 21 — CHAPTER COMPLETION CHECKLIST

# 42. Completion Checklist

- [ ] I understand callback functions.
- [ ] I understand higher-order functions.
- [ ] I can use forEach().
- [ ] I understand why forEach() returns undefined.
- [ ] I can use map().
- [ ] I can transform arrays of objects.
- [ ] I can use filter().
- [ ] I understand reduce().
- [ ] I understand accumulators.
- [ ] I can use reduce() for aggregation.
- [ ] I can use find().
- [ ] I can use findIndex().
- [ ] I can use some().
- [ ] I can use every().
- [ ] I can sort numeric arrays.
- [ ] I understand sort() mutation.
- [ ] I can use toSorted().
- [ ] I understand flat().
- [ ] I understand flatMap().
- [ ] I can chain array methods.
- [ ] I understand functional programming.
- [ ] I understand pure and impure functions.
- [ ] I understand immutability.
- [ ] I understand side effects.
- [ ] I completed practical labs.
- [ ] I attempted the knowledge check.
- [ ] I attempted the engineering challenge.

---

# 🚀 PART 22 — WHAT'S NEXT?

# CHAPTER 16 — JAVASCRIPT OOP & OBJECT-ORIENTED DESIGN

We've learned:

- Objects and properties.
- Functions.
- Arrays.
- Modern array processing.
- Functional programming fundamentals.

Now we'll explore another major programming paradigm: **Object-Oriented Programming (OOP)**.

### Upcoming Topics

1. What is OOP?
2. Procedural vs Object-Oriented Programming.
3. Classes and Objects.
4. Constructors.
5. Instance Properties.
6. Instance Methods.
7. Static Methods.
8. Encapsulation.
9. Inheritance.
10. Polymorphism.
11. Abstraction.
12. Getters and Setters.
13. Composition.
14. Practical OOP application.

🔥 **Internship Day 16:** Designing reusable software components using JavaScript classes and object-oriented principles.

---

> 💡 **Final Engineering Advice**
>
> `forEach()` performs an action for each element.
>
> `map()` transforms elements.
>
> `filter()` selects elements.
>
> `reduce()` accumulates values.
>
> `find()` searches for the first matching element.
>
> `some()` checks whether at least one element matches.
>
> `every()` checks whether all assigned elements match.
>
> `sort()` arranges elements.
>
> Functional programming helps make data transformations easier to understand and test.
>
> Don't memorize methods blindly. Understand what each method returns, whether it mutates the original array, and when to use it.
>
> That's how you become a developer who can solve problems—not just write syntax. 🚀
