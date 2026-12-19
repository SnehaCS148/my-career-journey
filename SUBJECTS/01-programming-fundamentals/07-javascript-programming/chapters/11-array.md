# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 📦 CHAPTER 11 — Arrays & Array Processing

> 🎯 **Internship Day 11:** Learning how to store, access, modify and process collections of data using JavaScript arrays.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand what arrays are and why they are needed.
- Create arrays using different approaches.
- Understand array indexing.
- Access and modify array elements.
- Understand array length.
- Add and remove elements.
- Iterate through arrays.
- Use different array iteration techniques.
- Search for elements.
- Understand multidimensional arrays.
- Pass arrays into functions.
- Process real-world datasets.
- Understand common array mistakes.
- Write reusable array-processing programs.

💡 **Engineering objective:** Learn to handle collections of data efficiently instead of creating separate variables for every value.

---

# 🧠 2. What Is an Array?

Imagine you are developing a student management application.

You need to store the marks of five students.

One approach is:

```javascript
let student1 = 85;

let student2 = 90;

let student3 = 75;

let student4 = 88;

let student5 = 95;
```

This works.

But what happens when you have 500 students?

Creating hundreds of separate variables becomes difficult to manage.

We need a better solution.

### 📖 Definition

An array is an ordered collection of elements stored under a single variable reference.

In simple words:

🧠 An array allows us to store multiple values in one variable.

### Example

```javascript
const marks = [85, 90, 75, 88, 95];

console.log(marks);
```

Output:

```text
[85, 90, 75, 88, 95]
```

Instead of five separate variables, we have one array.

### Visual Understanding

```text
          marks
            |
            v
     +----+----+----+----+----+
     | 85 | 90 | 75 | 88 | 95 |
     +----+----+----+----+----+
       0    1    2    3    4
```

Each value occupies a position called an **Index**.

---

# 🎯 3. Why Do We Need Arrays?

Arrays solve several practical programming problems.

### 3.1 Store Multiple Values

```javascript
const numbers = [10, 20, 30, 40, 50];
```

One variable stores multiple values.

### 3.2 Easy Data Processing

```javascript
const marks = [80, 90, 70];

let total = 0;

for (const mark of marks) {
    total += mark;
}

console.log(total);
```

Output:

```text
240
```

We can process all elements using a loop.

### 3.3 Better Data Organization

Consider:

```javascript
const students = ["Aman", "Rahul", "Sneha", "Priya"];
```

All student names are organized inside one collection.

### 3.4 Dynamic Collections

JavaScript arrays can grow or shrink.

```javascript
const numbers = [10, 20];

numbers.push(30);

console.log(numbers);
```

Output:

```text
[10, 20, 30]
```

### Real-World Applications

Arrays are used in:

- Student management systems.
- Shopping cart applications.
- Social media feeds.
- API response processing.
- Search results.
- Product inventories.
- Android application data handling.
- Data structures and algorithms.

---

# 🏗️ 4. Creating Arrays

JavaScript provides different ways to create arrays.

## Method 1: Array Literal

This is the most common and recommended approach.

```javascript
const fruits = ["Apple", "Mango", "Banana"];
```

Syntax:

```javascript
const arrayName = [element1, element2, element3];
```

## Method 2: Empty Array

```javascript
const numbers = [];
```

Elements can be added later.

```javascript
numbers.push(10);

numbers.push(20);

numbers.push(30);

console.log(numbers);
```

Output:

```text
[10, 20, 30]
```

## Method 3: Array Constructor

```javascript
const numbers = new Array(10, 20, 30);

console.log(numbers);
```

Output:

```text
[10, 20, 30]
```

⚠️ Be careful:

```javascript
const numbers = new Array(5);
```

This creates an array with length 5 containing empty slots, not an array containing the single value `5`.

For beginners, prefer array literals.

## Method 4: Array.of()

```javascript
const numbers = Array.of(5);

console.log(numbers);
```

Output:

```text
[5]
```

Unlike `new Array(5)`, this creates an array containing one element.

---

# 🔢 5. Array Indexing

Every array element has an index.

An index represents the position of an element.

### Important Rule

JavaScript arrays use zero-based indexing.

That means:

- First element → Index `0`.
- Second element → Index `1`.
- Third element → Index `2`.

Example:

```javascript
const fruits = ["Apple", "Mango", "Banana", "Orange"];
```

Visual representation:

```text
Index:      0        1         2         3

        +--------+--------+--------+--------+
Value:  | Apple  | Mango  | Banana | Orange |
        +--------+--------+--------+--------+
```

### Accessing Elements

Syntax:

```javascript
arrayName[index]
```

Example:

```javascript
const fruits = ["Apple", "Mango", "Banana"];

console.log(fruits[0]);

console.log(fruits[1]);

console.log(fruits[2]);
```

Output:

```text
Apple
Mango
Banana
```

### Accessing Invalid Index

```javascript
console.log(fruits[10]);
```

Output:

```text
undefined
```

Why?

There is no element at index 10.

💡 Remember: Array indexing starts from zero, not one.

---

# 📏 6. Array Length Property

JavaScript provides the `length` property to determine the array's length.

Example:

```javascript
const numbers = [10, 20, 30, 40, 50];

console.log(numbers.length);
```

Output:

```text
5
```

### Syntax

```javascript
arrayName.length
```

### Last Element

A common programming requirement is accessing the last element.

Instead of manually calculating the index:

```javascript
const fruits = ["Apple", "Mango", "Banana"];

console.log(fruits[2]);
```

Use:

```javascript
console.log(fruits[fruits.length - 1]);
```

Output:

```text
Banana
```

### Why `length - 1`?

Suppose:

```javascript
const numbers = [10, 20, 30, 40];
```

Length = 4.

Indexes:

```text
0, 1, 2, 3
```

Therefore:

```text
Last index = length - 1
           = 4 - 1
           = 3
```

### Empty Array

```javascript
const data = [];

console.log(data.length);
```

Output:

```text
0
```

---

# ✏️ 7. Modifying Array Elements

Arrays are mutable.

Mutable means their contents can be changed after creation.

Example:

```javascript
const marks = [80, 90, 70];

marks[1] = 95;

console.log(marks);
```

Output:

```text
[80, 95, 70]
```

The second element changed from 90 to 95.

### Important: const Does Not Make an Array Immutable

Consider:

```javascript
const numbers = [10, 20, 30];

numbers[0] = 100;

numbers.push(40);

console.log(numbers);
```

Output:

```text
[100, 20, 30, 40]
```

This works because `const` prevents reassignment of the variable binding, not modification of the referenced array.

But this is invalid:

```javascript
numbers = [1, 2, 3];
```

It produces a `TypeError`.

💡 Remember:

- `const` protects the binding.
- It does not automatically freeze the object.

---

# ➕ 8. Adding Elements to Arrays

JavaScript provides methods for adding elements.

## 8.1 push()

`push()` adds one or more elements to the end of an array.

Example:

```javascript
const fruits = ["Apple", "Mango"];

fruits.push("Banana");

console.log(fruits);
```

Output:

```text
["Apple", "Mango", "Banana"]
```

### Multiple Elements

```javascript
fruits.push("Orange", "Grapes");

console.log(fruits);
```

Output:

```text
["Apple", "Mango", "Banana", "Orange", "Grapes"]
```

`push()` returns the new array length.

```javascript
const numbers = [10, 20];

const newLength = numbers.push(30);

console.log(newLength);
```

Output:

```text
3
```

## 8.2 unshift()

`unshift()` adds elements to the beginning of an array.

Example:

```javascript
const numbers = [20, 30, 40];

numbers.unshift(10);

console.log(numbers);
```

Output:

```text
[10, 20, 30, 40]
```

It returns the new array length.

### Comparison

| Method | Operation |
|---|---|
| `push()` | Adds elements at the end |
| `unshift()` | Adds elements at the beginning |

---

# ➖ 9. Removing Elements from Arrays

## 9.1 pop()

`pop()` removes the last element.

Example:

```javascript
const fruits = ["Apple", "Mango", "Banana"];

const removed = fruits.pop();

console.log(removed);

console.log(fruits);
```

Output:

```text
Banana
["Apple", "Mango"]
```

`pop()` returns the removed element.

## 9.2 shift()

`shift()` removes the first element.

Example:

```javascript
const fruits = ["Apple", "Mango", "Banana"];

const removed = fruits.shift();

console.log(removed);

console.log(fruits);
```

Output:

```text
Apple
["Mango", "Banana"]
```

### Comparison

| Method | Operation | Return Value |
|---|---|---|
| `push()` | Adds at end | New length |
| `pop()` | Removes from end | Removed element |
| `unshift()` | Adds at beginning | New length |
| `shift()` | Removes from beginning | Removed element |

### Engineering Note

`push()` and `pop()` are generally efficient operations at the end of an array.

`shift()` and `unshift()` may require moving existing indexed elements, so they can become more expensive for large arrays.

---

# ✂️ 10. splice() — Adding and Removing at Specific Positions

The `splice()` method modifies an array by removing, replacing or inserting elements.

### Syntax

```javascript
array.splice(start, deleteCount, item1, item2);
```

Parameters:

| Parameter | Meaning |
|---|---|
| `start` | Starting index |
| `deleteCount` | Number of elements to remove |
| `item1`, `item2` | Optional elements to insert |

### Example 1: Removing Elements

```javascript
const fruits = ["Apple", "Mango", "Banana", "Orange"];

fruits.splice(1, 2);

console.log(fruits);
```

Output:

```text
["Apple", "Orange"]
```

Explanation:

- Start at index 1.
- Remove two elements.
- Mango and Banana are removed.

### Example 2: Inserting Elements

```javascript
const fruits = ["Apple", "Orange"];

fruits.splice(1, 0, "Mango", "Banana");

console.log(fruits);
```

Output:

```text
["Apple", "Mango", "Banana", "Orange"]
```

No elements were removed.

### Example 3: Replacing Elements

```javascript
const fruits = ["Apple", "Mango", "Banana"];

fruits.splice(1, 1, "Orange");

console.log(fruits);
```

Output:

```text
["Apple", "Orange", "Banana"]
```

### Important

`splice()` modifies the original array.

We will compare it with `slice()` later.

---

# 🔍 11. slice() — Extracting Array Elements

The `slice()` method returns a shallow copy of a selected portion of an array.

It does not modify the original array.

### Syntax

```javascript
array.slice(start, end);
```

Important:

- `start` is included.
- `end` is excluded.

### Example

```javascript
const numbers = [10, 20, 30, 40, 50];

const result = numbers.slice(1, 4);

console.log(result);

console.log(numbers);
```

Output:

```text
[20, 30, 40]
[10, 20, 30, 40, 50]
```

### Visual Understanding

```text
Original:

Index:    0    1    2    3    4
         +----+----+----+----+----+
         | 10 | 20 | 30 | 40 | 50 |
         +----+----+----+----+----+

slice(1, 4)

         +----+----+----+
         | 20 | 30 | 40 |
         +----+----+----+
```

### splice() vs slice()

| Feature | splice() | slice() |
|---|---|---|
| Modifies original array | Yes | No |
| Returns | Removed elements | Extracted array |
| Can insert elements | Yes | No |
| Can remove elements | Yes | No |
| Common use | Editing arrays | Extracting portions |

💡 Interview favourite: `splice()` mutates the original array, while `slice()` does not.

---

# 🔁 12. Iterating Through Arrays

Iteration means visiting array elements one by one.

Suppose:

```javascript
const marks = [80, 90, 70, 85];
```

We want to print every mark.

There are several approaches.

## 12.1 Traditional for Loop

```javascript
const marks = [80, 90, 70, 85];

for (let i = 0; i < marks.length; i++) {

    console.log(marks[i]);

}
```

Output:

```text
80
90
70
85
```

### Dry Run

| Iteration | `i` | Condition | Output |
|---|---:|---|---:|
| 1 | 0 | `0 < 4` | 80 |
| 2 | 1 | `1 < 4` | 90 |
| 3 | 2 | `2 < 4` | 70 |
| 4 | 3 | `3 < 4` | 85 |
| 5 | 4 | `4 < 4` false | Stop |

This loop is useful when you need the index.

## 12.2 for...of Loop

The `for...of` loop directly accesses array values.

```javascript
const marks = [80, 90, 70, 85];

for (const mark of marks) {

    console.log(mark);

}
```

Output:

```text
80
90
70
85
```

### Difference

Traditional loop:

```javascript
for (let i = 0; i < marks.length; i++) {
    console.log(marks[i]);
}
```

`for...of`:

```javascript
for (const mark of marks) {
    console.log(mark);
}
```

Use `for...of` when you need values rather than indexes.

## 12.3 forEach()

`forEach()` executes a callback function for each array element.

Example:

```javascript
const marks = [80, 90, 70];

marks.forEach(function (mark) {

    console.log(mark);

});
```

Using an arrow function:

```javascript
marks.forEach(mark => {
    console.log(mark);
});
```

Output:

```text
80
90
70
```

### Accessing Index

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

### Important Difference

`forEach()` does not return a new array.

This is a common mistake:

```javascript
const numbers = [1, 2, 3];

const result = numbers.forEach(number => number * 2);

console.log(result);
```

Output:

```text
undefined
```

If you want a transformed array, use `map()`.

We'll study `map()` deeply in Chapter 15.

---

# 🔎 13. Searching in Arrays

Applications frequently need to find elements.

Examples:

- Find a student.
- Search for a product.
- Check whether a user exists.
- Find a particular mark.

JavaScript provides several useful methods.

## 13.1 includes()

Checks whether an array contains a particular value.

```javascript
const fruits = ["Apple", "Mango", "Banana"];

console.log(fruits.includes("Mango"));

console.log(fruits.includes("Orange"));
```

Output:

```text
true
false
```

It returns a Boolean.

## 13.2 indexOf()

Returns the first index of a specified element.

```javascript
const numbers = [10, 20, 30, 20];

console.log(numbers.indexOf(20));

console.log(numbers.indexOf(50));
```

Output:

```text
1
-1
```

If the element is not found, it returns `-1`.

## 13.3 lastIndexOf()

Returns the last matching index.

```javascript
const numbers = [10, 20, 30, 20];

console.log(numbers.lastIndexOf(20));
```

Output:

```text
3
```

### Comparison

| Method | Purpose |
|---|---|
| `includes()` | Checks whether a value exists |
| `indexOf()` | Finds first matching index |
| `lastIndexOf()` | Finds last matching index |

---

# 🧮 14. Basic Array Processing

Now let's solve actual programming problems.

## Problem 1: Calculate Sum

```javascript
const numbers = [10, 20, 30, 40, 50];

let sum = 0;

for (const number of numbers) {

    sum += number;

}

console.log("Sum:", sum);
```

Output:

```text
Sum: 150
```

### Dry Run

| Number | Sum Before | Sum After |
|---:|---:|---:|
| 10 | 0 | 10 |
| 20 | 10 | 30 |
| 30 | 30 | 60 |
| 40 | 60 | 100 |
| 50 | 100 | 150 |

## Problem 2: Calculate Average

```javascript
const marks = [80, 90, 70, 100];

let total = 0;

for (const mark of marks) {
    total += mark;
}

const average = total / marks.length;

console.log("Average:", average);
```

Output:

```text
Average: 85
```

Always consider the empty-array case before dividing by length.

## Problem 3: Find Maximum

```javascript
const numbers = [10, 50, 20, 90, 30];

let maximum = numbers[0];

for (let i = 1; i < numbers.length; i++) {

    if (numbers[i] > maximum) {
        maximum = numbers[i];
    }

}

console.log("Maximum:", maximum);
```

Output:

```text
Maximum: 90
```

## Problem 4: Find Minimum

```javascript
const numbers = [10, 50, 20, 90, 30];

let minimum = numbers[0];

for (let i = 1; i < numbers.length; i++) {

    if (numbers[i] < minimum) {
        minimum = numbers[i];
    }

}

console.log("Minimum:", minimum);
```

Output:

```text
Minimum: 10
```

## Problem 5: Count Even Numbers

```javascript
const numbers = [10, 15, 20, 25, 30, 35];

let count = 0;

for (const number of numbers) {

    if (number % 2 === 0) {
        count++;
    }

}

console.log("Even numbers:", count);
```

Output:

```text
Even numbers: 3
```

---

# 🧩 15. Arrays with Functions

Arrays can be passed into functions.

This is extremely useful when building reusable applications.

### Example 1: Calculate Total

```javascript
function calculateTotal(numbers) {

    let total = 0;

    for (const number of numbers) {
        total += number;
    }

    return total;

}

const marks = [80, 90, 70];

console.log(calculateTotal(marks));
```

Output:

```text
240
```

### Example 2: Find Maximum

```javascript
function findMaximum(numbers) {

    if (numbers.length === 0) {
        return undefined;
    }

    let maximum = numbers[0];

    for (const number of numbers) {

        if (number > maximum) {
            maximum = number;
        }

    }

    return maximum;

}

console.log(findMaximum([10, 50, 20, 90]));
```

Output:

```text
90
```

### Example 3: Search Student

```javascript
function findStudent(students, target) {

    for (const student of students) {

        if (student === target) {
            return true;
        }

    }

    return false;

}

const students = ["Aman", "Rahul", "Sneha"];

console.log(findStudent(students, "Aman"));

console.log(findStudent(students, "Priya"));
```

Output:

```text
true
false
```

💡 Engineering lesson: Separate data from processing logic. Pass the data into reusable functions instead of hardcoding values inside every function.

---

# 📚 16. Multidimensional Arrays

Sometimes data has more than one dimension.

For example:

- Rows and columns.
- Student marks across subjects.
- Matrices.
- Tables.

JavaScript supports arrays containing other arrays.

These are commonly called multidimensional arrays.

## 16.1 Two-Dimensional Array

Example:

```javascript
const matrix = [

    [1, 2, 3],

    [4, 5, 6],

    [7, 8, 9]

];

console.log(matrix);
```

Visual representation:

```text
       Column
        0  1  2

Row 0   1  2  3

Row 1   4  5  6

Row 2   7  8  9
```

### Accessing Elements

Syntax:

```javascript
array[row][column]
```

Example:

```javascript
console.log(matrix[0][0]);

console.log(matrix[1][2]);

console.log(matrix[2][1]);
```

Output:

```text
1
6
8
```

### Modifying Elements

```javascript
matrix[1][1] = 50;

console.log(matrix[1][1]);
```

Output:

```text
50
```

## 16.2 Iterating Through a 2D Array

Use nested loops.

```javascript
const matrix = [

    [1, 2, 3],

    [4, 5, 6],

    [7, 8, 9]

];

for (let i = 0; i < matrix.length; i++) {

    for (let j = 0; j < matrix[i].length; j++) {

        console.log(matrix[i][j]);

    }

}
```

Output:

```text
1
2
3
4
5
6
7
8
9
```

### Why Nested Loops?

The outer loop processes rows.

The inner loop processes columns within each row.

## 16.3 Practical Example — Student Marks Table

```javascript
const students = [

    [80, 85, 90],

    [70, 75, 80],

    [90, 95, 100]

];

for (let i = 0; i < students.length; i++) {

    let total = 0;

    for (let j = 0; j < students[i].length; j++) {

        total += students[i][j];

    }

    const average = total / students[i].length;

    console.log("Student", i + 1, "Average:", average);

}
```

Output:

```text
Student 1 Average: 85
Student 2 Average: 75
Student 3 Average: 95
```

### Important Detail

JavaScript arrays can contain nested arrays of different lengths.

They are not required to form a rectangular matrix.

Example:

```javascript
const data = [

    [10, 20],

    [30, 40, 50],

    [60]

];
```

Always use:

```javascript
data[i].length
```

when processing potentially uneven rows.

---

# 🔄 17. Array Copying and References

This is an important concept for debugging.

Consider:

```javascript
const first = [10, 20, 30];

const second = first;

second.push(40);

console.log(first);

console.log(second);
```

Output:

```text
[10, 20, 30, 40]

[10, 20, 30, 40]
```

Why did both arrays change?

Because `second = first` does not create a new array.

Both variables refer to the same array object.

### Visual Understanding

```text
 first --------+
               |
               v
          +----------+
          | 10 20 30 |
          +----------+
               ^
               |
 second --------+
```

### Creating a Shallow Copy with slice()

```javascript
const first = [10, 20, 30];

const second = first.slice();

second.push(40);

console.log(first);

console.log(second);
```

Output:

```text
[10, 20, 30]

[10, 20, 30, 40]
```

### Creating a Shallow Copy with Spread

```javascript
const first = [10, 20, 30];

const second = [...first];

console.log(second);
```

This also creates a new outer array.

### Important: Shallow Copy

A shallow copy duplicates the outer array but does not recursively clone nested objects or arrays.

Example:

```javascript
const first = [[10, 20], [30, 40]];

const second = [...first];

second[0][0] = 999;

console.log(first);
```

Output:

```text
[[999, 20], [30, 40]]
```

Why?

The inner arrays are still shared.

We'll study spread and destructuring in Chapter 14.

---

# ⚖️ 18. Mutating vs Non-Mutating Array Methods

Some array methods modify the original array.

Others return a new result without modifying the original array.

### Mutating Methods

| Method | Behaviour |
|---|---|
| `push()` | Adds elements at end |
| `pop()` | Removes last element |
| `shift()` | Removes first element |
| `unshift()` | Adds elements at beginning |
| `splice()` | Inserts/removes/replaces elements |
| `reverse()` | Reverses original array |
| `sort()` | Sorts original array |

### Non-Mutating Methods

| Method | Behaviour |
|---|---|
| `slice()` | Extracts a shallow copy |
| `concat()` | Combines arrays into a new array |
| `includes()` | Checks for a value |
| `indexOf()` | Finds an index |
| `map()` | Returns a transformed array |
| `filter()` | Returns a filtered array |

Some methods return primitive values rather than arrays, so non-mutating does not necessarily mean they return a new array.

💡 Always understand whether a method modifies the original data.

---

# 🧪 19. Practical Lab — Student Marks Processor

Let's build a reusable student marks processor.

### Requirements

- Store marks in an array.
- Calculate total.
- Calculate average.
- Find maximum.
- Find minimum.
- Count passed subjects.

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

function calculateAverage(marks) {

    if (marks.length === 0) {
        return 0;
    }

    return calculateTotal(marks) / marks.length;

}

function findMaximum(marks) {

    if (marks.length === 0) {
        return undefined;
    }

    let maximum = marks[0];

    for (const mark of marks) {

        if (mark > maximum) {
            maximum = mark;
        }

    }

    return maximum;

}

function findMinimum(marks) {

    if (marks.length === 0) {
        return undefined;
    }

    let minimum = marks[0];

    for (const mark of marks) {

        if (mark < minimum) {
            minimum = mark;
        }

    }

    return minimum;

}

function countPassedSubjects(marks) {

    let count = 0;

    for (const mark of marks) {

        if (mark >= 40) {
            count++;
        }

    }

    return count;

}

function displayResult(marks) {

    if (marks.length === 0) {
        console.log("No marks available.");
        return;
    }

    console.log("Total:", calculateTotal(marks));

    console.log("Average:", calculateAverage(marks));

    console.log("Maximum:", findMaximum(marks));

    console.log("Minimum:", findMinimum(marks));

    console.log("Passed Subjects:", countPassedSubjects(marks));

}

const marks = [85, 90, 35, 75, 95];

displayResult(marks);
```

Output:

```text
Total: 380
Average: 76
Maximum: 95
Minimum: 35
Passed Subjects: 4
```

### Engineering Analysis

Each function performs one responsibility.

This improves:

- Reusability.
- Readability.
- Testing.
- Debugging.
- Maintainability.

---

# 🐛 20. Common Array Mistakes and Debugging

## Mistake 1: Incorrect Index

```javascript
const numbers = [10, 20, 30];

console.log(numbers[3]);
```

Output:

```text
undefined
```

Correct indexes are `0`, `1` and `2`.

## Mistake 2: Off-by-One Error

Incorrect:

```javascript
for (let i = 0; i <= numbers.length; i++) {
    console.log(numbers[i]);
}
```

This accesses one index beyond the last valid element.

Correct:

```javascript
for (let i = 0; i < numbers.length; i++) {
    console.log(numbers[i]);
}
```

## Mistake 3: Forgetting Array Initialization

Incorrect:

```javascript
let numbers;

numbers.push(10);
```

This produces a `TypeError` because `numbers` is `undefined`.

Correct:

```javascript
let numbers = [];

numbers.push(10);
```

## Mistake 4: Confusing Array Reference and Copy

```javascript
const a = [1, 2, 3];

const b = a;

b.push(4);

console.log(a);
```

Output:

```text
[1, 2, 3, 4]
```

Both variables refer to the same array.

## Mistake 5: Confusing splice and slice

```javascript
const numbers = [10, 20, 30, 40];

numbers.slice(1, 2);

console.log(numbers);
```

Output:

```text
[10, 20, 30, 40]
```

`slice()` does not modify the original array.

## Mistake 6: Empty Array Average

Incorrect:

```javascript
const marks = [];

let average = 0 / marks.length;

console.log(average);
```

Output:

```text
NaN
```

Always handle empty arrays before division.

## Mistake 7: Incorrect Numeric Sorting

Consider:

```javascript
const numbers = [100, 20, 3, 40];

numbers.sort();

console.log(numbers);
```

The default sort converts elements to strings and compares them lexicographically.

It does not perform numeric sorting.

Correct numeric sorting:

```javascript
const numbers = [100, 20, 3, 40];

numbers.sort((a, b) => a - b);

console.log(numbers);
```

Output:

```text
[3, 20, 40, 100]
```

We will study sorting and callback functions in more depth later.

---

# 🏢 21. Hypothetical Industry Reality Check

## Scenario: Processing Product Inventory

Imagine you are working on an e-commerce application.

The backend provides product data:

```javascript
const products = [
    { name: "Laptop", price: 50000 },
    { name: "Mouse", price: 500 },
    { name: "Keyboard", price: 1500 },
    { name: "Monitor", price: 12000 }
];
```

The frontend needs to:

- Display all products.
- Calculate total inventory value.
- Find expensive products.
- Search for a product.

### 🚨 Problem

The developer writes separate hardcoded variables and repetitive calculations.

This becomes difficult to maintain as the product inventory grows.

### 🔍 Root Cause

The application does not treat product records as a collection.

### 🛠️ Better Implementation

```javascript
function calculateInventoryValue(products) {

    let total = 0;

    for (const product of products) {

        total += product.price;

    }

    return total;

}

function findProduct(products, targetName) {

    for (const product of products) {

        if (product.name === targetName) {
            return product;
        }

    }

    return null;

}

function findExpensiveProducts(products, minimumPrice) {

    const result = [];

    for (const product of products) {

        if (product.price >= minimumPrice) {
            result.push(product);
        }

    }

    return result;

}

const products = [
    { name: "Laptop", price: 50000 },
    { name: "Mouse", price: 500 },
    { name: "Keyboard", price: 1500 },
    { name: "Monitor", price: 12000 }
];

console.log(calculateInventoryValue(products));

console.log(findProduct(products, "Laptop"));

console.log(findExpensiveProducts(products, 10000));
```

### Testing

| Test | Expected Result |
|---|---|
| Calculate inventory value | 64000 |
| Search for Laptop | Laptop object |
| Search for Phone | `null` |
| Find products above 10000 | Laptop and Monitor |

### Engineering Improvements

A production implementation should:

1. Validate incoming data.
2. Handle missing product fields.
3. Use consistent data structures.
4. Avoid mutating shared data unnecessarily.
5. Test empty collections.
6. Consider performance for large datasets.

### Career Connection

Array processing is fundamental in:

- Frontend development.
- Backend APIs.
- Android application data handling.
- Database result processing.
- Data structures and algorithms.
- Open-source software.

**This is a hypothetical engineering scenario.**

---

# 📈 22. Array Performance and Time Complexity

Understanding performance helps us write efficient code.

| Operation | Typical Time Complexity |
|---|---|
| Access by index | O(1) |
| Modify by index | O(1) |
| Search by value | O(n) |
| Iterate through array | O(n) |
| Add at end using push | Amortized O(1) |
| Remove from end using pop | O(1) |
| Add at beginning using unshift | O(n) |
| Remove from beginning using shift | O(n) |
| Insert/remove in middle using splice | O(n) |

These are typical complexity descriptions for standard JavaScript arrays, not guarantees about every engine's internal implementation.

### What Does O(n) Mean?

Suppose an array contains:

```javascript
const numbers = [10, 20, 30, 40, 50];
```

A linear search may inspect every element.

If there are 1,000 elements, it may inspect up to 1,000 elements.

If there are 1,000,000 elements, it may inspect up to 1,000,000 elements.

The amount of work grows with input size.

### What Does O(1) Mean?

Accessing:

```javascript
numbers[2];
```

does not require searching through every preceding element.

Array index access is typically constant-time.

---

# 🎓 23. AKTU Examination Preparation

## 2-Mark Questions

1. Define an array in JavaScript.
2. What is zero-based indexing?
3. What is the purpose of the `length` property?
4. Define array mutation.
5. What does `push()` do?
6. What does `pop()` do?
7. Differentiate between `slice()` and `splice()`.
8. What is a multidimensional array?
9. What is array iteration?
10. What is the difference between `for...of` and `forEach()`?

## 5-Mark Questions

1. Explain array creation and indexing with examples.
2. Explain `push()`, `pop()`, `shift()` and `unshift()`.
3. Explain `slice()` and `splice()` with suitable examples.
4. Explain different methods of iterating through arrays.
5. Explain searching operations in arrays.
6. Explain multidimensional arrays with examples.
7. Explain array copying and references.
8. Explain array processing using loops.

## 10-Mark Questions

1. Explain JavaScript arrays, their creation, indexing, modification and common methods.
2. Explain different array methods with suitable examples.
3. Develop a JavaScript program to calculate the sum, average, maximum and minimum of array elements.
4. Explain two-dimensional arrays and demonstrate matrix traversal.
5. Explain array iteration and searching techniques with examples.
6. Explain the difference between mutating and non-mutating array methods.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark array question:

1. Write the definition.
2. Explain array creation.
3. Draw an indexed array representation.
4. Explain accessing and modifying elements.
5. Explain important array methods.
6. Write a complete program.
7. Show expected output.

---

# 💼 24. Interview Preparation

### Q1. What is an array?

An array is an ordered collection of elements accessible through numeric indexes.

### Q2. Is JavaScript array indexing zero-based?

Yes. The first element has index `0`.

### Q3. Are JavaScript arrays mutable?

Yes. Their elements can be added, removed or modified.

### Q4. Can an array contain different data types?

Yes.

```javascript
const data = [10, "Aman", true, null];
```

### Q5. What is the difference between push and unshift?

`push()` adds elements at the end, while `unshift()` adds elements at the beginning.

### Q6. What is the difference between pop and shift?

`pop()` removes the last element, while `shift()` removes the first element.

### Q7. What is the difference between slice and splice?

`slice()` returns a shallow copy of a selected portion without modifying the original array. `splice()` modifies the original array.

### Q8. What does forEach return?

`forEach()` returns `undefined`.

### Q9. How can you find the last array element?

```javascript
array[array.length - 1];
```

### Q10. How do you copy an array?

```javascript
const copy = [...original];
```

This creates a shallow copy.

### Q11. What is a multidimensional array?

An array containing other arrays, commonly used to represent rows and columns.

### Q12. What is the time complexity of accessing an array element by index?

Typically O(1).

---

# 🧠 25. Knowledge Check — Your Turn!

Don't execute the code immediately. Predict the outputs first.

## Challenge 1 — Indexing

```javascript
const numbers = [10, 20, 30, 40];

console.log(numbers[0]);

console.log(numbers[2]);

console.log(numbers[numbers.length - 1]);
```

Predict all outputs.

## Challenge 2 — push and pop

```javascript
const fruits = ["Apple", "Mango"];

fruits.push("Banana");

fruits.pop();

fruits.push("Orange");

console.log(fruits);
```

What is the final array?

## Challenge 3 — slice vs splice

```javascript
const numbers = [10, 20, 30, 40, 50];

const result = numbers.slice(1, 3);

console.log(result);

console.log(numbers);
```

Why does the original array remain unchanged?

## Challenge 4 — Array References

```javascript
const a = [1, 2, 3];

const b = a;

b.push(4);

console.log(a);
```

Why does `a` also contain `4`?

## Challenge 5 — Loop Dry Run

```javascript
const numbers = [2, 4, 6, 8];

let sum = 0;

for (const number of numbers) {

    sum += number;

}

console.log(sum);
```

Show the value of `sum` after every iteration.

## Challenge 6 — Maximum Element

Write a program that finds the largest number in:

```javascript
const numbers = [45, 12, 89, 34, 67];
```

Do not use `Math.max()`.

Solve it using a loop.

## Challenge 7 — Two-Dimensional Array

```javascript
const matrix = [
    [1, 2],
    [3, 4],
    [5, 6]
];

console.log(matrix[1][0]);

console.log(matrix[2][1]);
```

Explain how JavaScript accesses these elements.

---

# 🔴 26. Engineering Challenge — Student Data Processor

Build a program that processes student records.

### Dataset

```javascript
const students = [
    { name: "Aman", marks: 85 },
    { name: "Rahul", marks: 72 },
    { name: "Sneha", marks: 95 },
    { name: "Priya", marks: 38 },
    { name: "Arjun", marks: 66 }
];
```

### Requirements

Create these functions:

**1. `displayStudents(students)`**

Display all student names and marks.

**2. `calculateAverage(students)`**

Calculate the average marks.

**3. `findTopper(students)`**

Return the student with the highest marks.

**4. `countPassed(students)`**

Count students who scored at least 40.

**5. `findStudent(students, name)`**

Search for a student by name.

**6. `getFailedStudents(students)`**

Return an array containing students who scored below 40.

### Additional Requirements

- Handle empty arrays.
- Use loops.
- Use functions.
- Return appropriate values.
- Do not unnecessarily modify the original dataset.

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Display all students | Array traversal |
| 🟡 Intermediate | Calculate average and topper | Processing logic |
| 🔴 Advanced | Search and filter records | Reusable functions |
| 🏢 Engineering | Complete student processor | Modular programming and edge cases |

---

# ✅ 27. Chapter Completion Checklist

- [ ] I understand arrays.
- [ ] I can create arrays.
- [ ] I understand zero-based indexing.
- [ ] I can access array elements.
- [ ] I can modify array elements.
- [ ] I understand array length.
- [ ] I can add elements using push and unshift.
- [ ] I can remove elements using pop and shift.
- [ ] I understand splice().
- [ ] I understand slice().
- [ ] I can iterate through arrays.
- [ ] I understand forEach().
- [ ] I can search arrays.
- [ ] I can calculate sum and average.
- [ ] I can find maximum and minimum.
- [ ] I understand multidimensional arrays.
- [ ] I understand array references.
- [ ] I can create shallow copies.
- [ ] I understand mutating and non-mutating methods.
- [ ] I understand basic array time complexity.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.

---

# 🚀 28. What's Next?

## CHAPTER 12 — Objects, Properties & Object Manipulation

Arrays are useful for storing collections of values.

But what happens when we need to represent a real-world entity with multiple properties?

For example:

A student has:

- Name.
- Age.
- Branch.
- Roll number.
- Marks.
- Email.

Instead of maintaining unrelated variables, we can group related information into an object.

### Upcoming Topics

- Introduction to objects.
- Object creation.
- Properties and values.
- Accessing object properties.
- Dot notation.
- Bracket notation.
- Adding and modifying properties.
- Deleting properties.
- Nested objects.
- Object methods.
- `this` keyword introduction.
- Object iteration.
- Arrays of objects.
- Practical object manipulation.

🔥 **Internship Day 12:** Learning how to represent real-world entities using JavaScript objects.

---

> 💡 **Final Engineering Advice**
>
> Arrays help you manage collections of data.
>
> A good developer doesn't just store values. They understand how to access, transform, validate and process those values efficiently.
>
> Master array traversal and indexing. These concepts will become extremely important when you start Data Structures and Algorithms. 🚀
