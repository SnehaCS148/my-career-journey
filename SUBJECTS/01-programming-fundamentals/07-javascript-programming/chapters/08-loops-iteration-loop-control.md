# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🔁 CHAPTER 08 — Loops, Iteration & Loop Control

> 🎯 **Internship Day 08:** Learning how to automate repetitive operations using loops.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand iteration and repetitive execution.
- Explain why loops are needed.
- Use the `for` loop.
- Use the `while` loop.
- Use the `do-while` loop.
- Understand entry-controlled and exit-controlled loops.
- Create nested loops.
- Use `break` and `continue`.
- Understand infinite loops.
- Perform loop dry runs.
- Solve pattern-printing problems.
- Process arrays using loops.
- Debug common loop-related errors.
- Build practical data-processing programs.

💡 **Engineering objective:** Learn how to write one instruction that can process hundreds, thousands or millions of data items.

---

# 🧠 2. What Is Iteration?

Imagine you want to print the numbers from 1 to 5.

One way is:

```javascript
console.log(1);
console.log(2);
console.log(3);
console.log(4);
console.log(5);
```

This works.

But imagine printing numbers from 1 to 10,000.

Will you write 10,000 statements?

Absolutely not! 😂

We need a mechanism that repeats instructions automatically.

That mechanism is called a **Loop**.

### 📖 Definition

A loop is a programming control structure that repeatedly executes a block of code while a specified condition allows it to continue.

The process of repeating instructions is called **Iteration**.

### Simple Example

```javascript
for (let i = 1; i <= 5; i++) {
    console.log(i);
}
```

Output:

```text
1
2
3
4
5
```

One loop replaces five separate `console.log()` statements.

### Real-Life Examples

| Real-world task | Programming application |
|---|---|
| Checking every student record | Data processing |
| Displaying all products | E-commerce |
| Reading file contents | File processing |
| Calculating total marks | Result management |
| Searching for a username | Search algorithms |
| Processing API results | Backend development |

---

# 🔄 3. How Does a Loop Work?

Every ordinary counting loop has three important components:

1. Initialization
2. Condition
3. Update

Example:

```javascript
for (let i = 1; i <= 5; i++) {
    console.log(i);
}
```

Let's understand each part.

### 3.1 Initialization

```javascript
let i = 1;
```

This creates and initializes the loop counter.

The counter starts at 1.

### 3.2 Condition

```javascript
i <= 5
```

This condition determines whether the loop should continue.

- If true → Execute the loop body.
- If false → Exit the loop.

### 3.3 Update

```javascript
i++
```

This increases the counter by one after each iteration.

### Visual Flow

```text
          START
            |
            v
      Initialization
            |
            v
       Check Condition
            |
       +----+----+
       |         |
      TRUE      FALSE
       |         |
       v         v
   Loop Body    EXIT
       |
       v
     Update
       |
       +----------+
            |
            v
      Check Condition
```

💡 Remember this structure. It is the foundation of understanding loops.

---

# 🔹 4. The for Loop

The `for` loop is commonly used when the number of iterations is known or can be controlled using a counter.

### Syntax

```javascript
for (initialization; condition; update) {
    // Code to repeat
}
```

### Example 1: Print Numbers

```javascript
for (let i = 1; i <= 5; i++) {
    console.log(i);
}
```

Output:

```text
1
2
3
4
5
```

### Step-by-Step Dry Run

| Iteration | i | Condition `i <= 5` | Output | Update |
|---|---:|---|---:|---|
| 1 | 1 | true | 1 | 2 |
| 2 | 2 | true | 2 | 3 |
| 3 | 3 | true | 3 | 4 |
| 4 | 4 | true | 4 | 5 |
| 5 | 5 | true | 5 | 6 |
| 6 | 6 | false | No output | Stop |

Notice:

The loop executes five times, not six.

The sixth condition check fails.

### Example 2: Print Even Numbers

```javascript
for (let i = 2; i <= 10; i += 2) {
    console.log(i);
}
```

Output:

```text
2
4
6
8
10
```

Here:

```javascript
i += 2;
```

is equivalent to:

```javascript
i = i + 2;
```

### Example 3: Reverse Counting

```javascript
for (let i = 5; i >= 1; i--) {
    console.log(i);
}
```

Output:

```text
5
4
3
2
1
```

### Example 4: Calculate Sum

Suppose we want to calculate the sum of numbers from 1 to 5.

Mathematically:

```text
1 + 2 + 3 + 4 + 5 = 15
```

Program:

```javascript
let sum = 0;

for (let i = 1; i <= 5; i++) {
    sum = sum + i;
}

console.log("Sum:", sum);
```

Output:

```text
Sum: 15
```

### Dry Run

| Iteration | i | Previous sum | New sum |
|---|---:|---:|---:|
| 1 | 1 | 0 | 1 |
| 2 | 2 | 1 | 3 |
| 3 | 3 | 3 | 6 |
| 4 | 4 | 6 | 10 |
| 5 | 5 | 10 | 15 |

### Understanding the Logic

```javascript
sum = sum + i;
```

Every iteration adds the current value of `i` to the existing sum.

This is called an **Accumulator Pattern**.

It is widely used in programming.

---

# 🔹 5. The while Loop

The `while` loop repeatedly executes a block while its condition is truthy.

It is useful when the number of iterations is not known in advance.

### Syntax

```javascript
while (condition) {
    // Code to repeat
}
```

### Example 1: Print Numbers

```javascript
let i = 1;

while (i <= 5) {
    console.log(i);

    i++;
}
```

Output:

```text
1
2
3
4
5
```

### How Does It Work?

1. Initialize `i`.
2. Check `i <= 5`.
3. Execute the body if true.
4. Increment `i`.
5. Check the condition again.
6. Stop when the condition becomes false.

### Example 2: Sum of Numbers

```javascript
let i = 1;

let sum = 0;

while (i <= 5) {
    sum += i;

    i++;
}

console.log(sum);
```

Output:

```text
15
```

### Example 3: Countdown

```javascript
let count = 5;

while (count > 0) {
    console.log(count);

    count--;
}

console.log("Finished!");
```

Output:

```text
5
4
3
2
1
Finished!
```

### ⚠️ Important

Always make sure that the loop condition can eventually become false.

Otherwise, you may create an infinite loop.

---

# 🔹 6. The do-while Loop

The `do-while` loop is similar to the `while` loop.

But there is one important difference:

**The do-while loop executes its body at least once.**

Why?

Because the condition is checked after the loop body.

### Syntax

```javascript
do {
    // Code to execute
} while (condition);
```

Notice the semicolon after the condition.

### Example 1

```javascript
let i = 1;

do {
    console.log(i);

    i++;
} while (i <= 5);
```

Output:

```text
1
2
3
4
5
```

### Example 2: Condition Is Initially False

```javascript
let i = 10;

do {
    console.log(i);
} while (i < 5);
```

Output:

```text
10
```

Why?

Because JavaScript executes the body before checking the condition.

### Comparison with while

```javascript
let a = 10;

while (a < 5) {
    console.log(a);
}
```

Output:

```text
```

Nothing is printed.

But:

```javascript
let b = 10;

do {
    console.log(b);
} while (b < 5);
```

Output:

```text
10
```

### Real-Life Application

Imagine a menu system that must display the menu at least once.

A `do-while` loop can be useful:

```javascript
let choice;

do {
    console.log("1. View Profile");
    console.log("2. Settings");
    console.log("3. Exit");

    choice = 3;

} while (choice !== 3);
```

This is a simplified example. A real interactive menu would obtain the user's choice from an input mechanism.

---

# 📊 7. for vs while vs do-while

| Feature | for | while | do-while |
|---|---|---|---|
| Condition checking | Before body | Before body | After body |
| Minimum executions | Zero | Zero | One |
| Initialization | Usually in loop header | Usually outside | Usually outside |
| Update | Usually in loop header | Usually inside body | Usually inside body |
| Best suited for | Counter-controlled iteration | Condition-controlled iteration | At-least-once execution |

### Entry-Controlled Loops

A loop that checks its condition before executing the body is called an entry-controlled loop.

Examples:

- `for`
- `while`

### Exit-Controlled Loop

A loop that checks its condition after executing the body is called an exit-controlled loop.

Example:

- `do-while`

💡 AKTU examination point: This comparison is frequently useful for theory questions.

---

# 🧩 8. Nested Loops

A nested loop is a loop placed inside another loop.

Example:

```javascript
for (let i = 1; i <= 3; i++) {

    for (let j = 1; j <= 2; j++) {

        console.log("i:", i, "j:", j);

    }

}
```

Output:

```text
i: 1 j: 1
i: 1 j: 2
i: 2 j: 1
i: 2 j: 2
i: 3 j: 1
i: 3 j: 2
```

### How Does It Work?

The outer loop controls `i`.

The inner loop controls `j`.

For every single outer iteration, the inner loop completes all its iterations.

### Dry Run

| Outer `i` | Inner `j` | Output |
|---:|---:|---|
| 1 | 1 | i: 1 j: 1 |
| 1 | 2 | i: 1 j: 2 |
| 2 | 1 | i: 2 j: 1 |
| 2 | 2 | i: 2 j: 2 |
| 3 | 1 | i: 3 j: 1 |
| 3 | 2 | i: 3 j: 2 |

Total executions of the inner body:

```text
3 × 2 = 6
```

### Important Concept: Multiplication of Iterations

If:

- Outer loop executes `n` times.
- Inner loop executes `m` times per outer iteration.

Then the inner body executes:

```text
n × m
```

times.

This becomes important when studying algorithm complexity in DSA.

---

# 🔺 9. Pattern Printing Using Loops

Now let's practise something that develops programming logic.

Pattern printing is especially useful for understanding nested loops.

Remember: Don't memorize the code. Understand how rows and columns are generated.

## Pattern 1: Square Star Pattern

Expected output:

```text
* * * *
* * * *
* * * *
* * * *
```

### Code

```javascript
for (let i = 1; i <= 4; i++) {

    let row = "";

    for (let j = 1; j <= 4; j++) {
        row += "* ";
    }

    console.log(row);
}
```

### Logic

Outer loop:

```javascript
for (let i = 1; i <= 4; i++)
```

Controls four rows.

Inner loop:

```javascript
for (let j = 1; j <= 4; j++)
```

Adds four stars to each row.

The `row` string stores the stars before printing.

## Pattern 2: Right-Angled Triangle

Expected output:

```text
*
* *
* * *
* * * *
```

### Code

```javascript
for (let i = 1; i <= 4; i++) {

    let row = "";

    for (let j = 1; j <= i; j++) {
        row += "* ";
    }

    console.log(row);
}
```

### Understand the Logic

Here:

```javascript
j <= i
```

The number of stars depends on the current row.

| Row (`i`) | Inner Loop Range | Stars |
|---:|---|---:|
| 1 | 1 to 1 | 1 |
| 2 | 1 to 2 | 2 |
| 3 | 1 to 3 | 3 |
| 4 | 1 to 4 | 4 |

## Pattern 3: Inverted Triangle

Expected output:

```text
* * * *
* * *
* *
*
```

### Code

```javascript
for (let i = 4; i >= 1; i--) {

    let row = "";

    for (let j = 1; j <= i; j++) {
        row += "* ";
    }

    console.log(row);
}
```

The outer loop decreases from 4 to 1.

Therefore, each row contains fewer stars.

## Pattern 4: Number Triangle

Expected output:

```text
1
1 2
1 2 3
1 2 3 4
```

### Code

```javascript
for (let i = 1; i <= 4; i++) {

    let row = "";

    for (let j = 1; j <= i; j++) {
        row += j + " ";
    }

    console.log(row);
}
```

### Pattern Printing Rule

For every pattern, ask:

1. How many rows are required?
2. What controls the outer loop?
3. How many elements are required per row?
4. What controls the inner loop?
5. What should be printed in each iteration?

💡 This approach is more useful than memorizing pattern programs.

---

# 🛑 10. break Statement

The `break` statement immediately terminates the nearest enclosing loop or switch statement.

Example:

```javascript
for (let i = 1; i <= 10; i++) {

    if (i === 5) {
        break;
    }

    console.log(i);
}
```

Output:

```text
1
2
3
4
```

When `i` becomes 5:

- The condition becomes true.
- `break` executes.
- The loop terminates immediately.

Numbers 5 through 10 are not printed.

### Practical Example: Search for a Student

```javascript
const students = ["Aman", "Rahul", "Sneha", "Priya"];

for (let i = 0; i < students.length; i++) {

    if (students[i] === "Sneha") {
        console.log("Student found at index:", i);

        break;
    }
}
```

Output:

```text
Student found at index: 2
```

Once the student is found, there is no need to continue searching.

---

# ⏭️ 11. continue Statement

The `continue` statement skips the remaining statements in the current iteration and moves to the next iteration.

Example:

```javascript
for (let i = 1; i <= 5; i++) {

    if (i === 3) {
        continue;
    }

    console.log(i);
}
```

Output:

```text
1
2
4
5
```

When `i` becomes 3:

- `continue` executes.
- The remaining body is skipped.
- The loop proceeds to its next iteration.

### Practical Example: Skip Invalid Marks

```javascript
const marks = [80, -5, 90, 75, -10];

for (let i = 0; i < marks.length; i++) {

    if (marks[i] < 0) {
        continue;
    }

    console.log("Valid marks:", marks[i]);
}
```

Output:

```text
Valid marks: 80
Valid marks: 90
Valid marks: 75
```

### break vs continue

| break | continue |
|---|---|
| Terminates the nearest loop | Skips current iteration |
| No further iterations occur | Next iteration can execute |
| Used to stop processing | Used to skip selected items |

⚠️ Important: When using `continue` inside a `while` loop, ensure your update logic still executes. Otherwise, you may accidentally create an infinite loop.

---

# ♾️ 12. Infinite Loops

An infinite loop is a loop that never terminates naturally because its condition remains truthy indefinitely.

Example:

```javascript
while (true) {
    console.log("Running...");
}
```

This continues indefinitely.

Another example:

```javascript
for (;;) {
    console.log("Infinite loop");
}
```

All three parts of the `for` header are omitted, so the condition is treated as always true.

### Common Cause: Missing Update

Incorrect:

```javascript
let i = 1;

while (i <= 5) {
    console.log(i);
}
```

Why is this infinite?

Because `i` never changes.

It remains 1 forever.

Correct:

```javascript
let i = 1;

while (i <= 5) {
    console.log(i);

    i++;
}
```

### How to Debug Infinite Loops

Ask:

1. Is the loop condition correct?
2. Does the loop variable change?
3. Can the condition eventually become false?
4. Is the update placed correctly?
5. Is a `continue` statement skipping the update?

💡 Industry lesson: Infinite loops can consume CPU resources, freeze applications or cause services to become unresponsive.

---

# 📦 13. Iterating Through Arrays

Arrays are among the most common data structures processed using loops.

Example:

```javascript
const marks = [80, 85, 90, 95];

for (let i = 0; i < marks.length; i++) {
    console.log(marks[i]);
}
```

Output:

```text
80
85
90
95
```

### Understanding Array Indexing

```text
Index:  0   1   2   3
Value: 80  85  90  95
```

JavaScript arrays use zero-based indexing.

The first element is at index 0.

### Calculate Total Marks

```javascript
const marks = [80, 85, 90, 95];

let total = 0;

for (let i = 0; i < marks.length; i++) {
    total += marks[i];
}

console.log("Total:", total);
```

Output:

```text
Total: 350
```

### Calculate Average

```javascript
const marks = [80, 85, 90, 95];

let total = 0;

for (let i = 0; i < marks.length; i++) {
    total += marks[i];
}

const average = total / marks.length;

console.log("Average:", average);
```

Output:

```text
Average: 87.5
```

### Find the Highest Marks

```javascript
const marks = [80, 95, 75, 90, 85];

let highest = marks[0];

for (let i = 1; i < marks.length; i++) {

    if (marks[i] > highest) {
        highest = marks[i];
    }

}

console.log("Highest Marks:", highest);
```

Output:

```text
Highest Marks: 95
```

This is an introductory example of a linear scan.

We'll study searching and algorithmic complexity more deeply in DSA.

---

# 🔍 14. for...of and for...in Loops

JavaScript also provides specialized iteration statements.

## 14.1 for...of

`for...of` iterates over values from an iterable.

Example:

```javascript
const subjects = ["C", "Python", "JavaScript"];

for (const subject of subjects) {
    console.log(subject);
}
```

Output:

```text
C
Python
JavaScript
```

It is useful when you need the values directly.

Another example:

```javascript
const name = "AMAN";

for (const character of name) {
    console.log(character);
}
```

Output:

```text
A
M
A
N
```

## 14.2 for...in

`for...in` iterates over enumerable property keys of an object.

Example:

```javascript
const student = {
    name: "Aman",
    age: 20,
    branch: "CSE"
};

for (const key in student) {
    console.log(key, student[key]);
}
```

Output:

```text
name Aman
age 20
branch CSE
```

### Difference

| for...of | for...in |
|---|---|
| Iterates over iterable values | Iterates over enumerable property keys |
| Commonly used with arrays and strings | Commonly used with objects |
| Provides values | Provides keys |

⚠️ Avoid using `for...in` as your default array iteration method. For array values, prefer `for...of`, a traditional indexed loop or array methods.

---

# ⚙️ 15. Loop Performance and Time Complexity — Introduction

Loops are closely connected to algorithm efficiency.

Consider:

```javascript
for (let i = 0; i < 10; i++) {
    console.log(i);
}
```

The body executes 10 times.

Now:

```javascript
for (let i = 0; i < 1000; i++) {
    console.log(i);
}
```

The body executes 1,000 times.

The number of operations grows with the input size.

This introduces the idea of **Time Complexity**.

### Single Loop

```javascript
for (let i = 0; i < n; i++) {
    console.log(i);
}
```

The body executes approximately `n` times.

Its time complexity is:

```text
O(n)
```

### Nested Loop

```javascript
for (let i = 0; i < n; i++) {

    for (let j = 0; j < n; j++) {

        console.log(i, j);

    }

}
```

The inner body executes:

```text
n × n = n²
```

Its time complexity is:

```text
O(n²)
```

### Comparison

| Structure | Approximate Complexity |
|---|---|
| Single loop | O(n) |
| Two nested loops | O(n²) |
| Three nested loops | O(n³) |

These are introductory examples assuming the loop bodies perform constant-time work.

💡 This is a preview of DSA. Understanding loops now will make algorithm analysis much easier later.

---

# 🧪 16. Practical Lab 01 — Multiplication Table

### Requirement

Print the multiplication table of 5.

Expected output:

```text
5 x 1 = 5
5 x 2 = 10
5 x 3 = 15
5 x 4 = 20
5 x 5 = 25
5 x 6 = 30
5 x 7 = 35
5 x 8 = 40
5 x 9 = 45
5 x 10 = 50
```

### Implementation

```javascript
const number = 5;

for (let i = 1; i <= 10; i++) {

    console.log(`${number} x ${i} = ${number * i}`);

}
```

### Concepts Practised

- `for` loop.
- Counter variable.
- Arithmetic operations.
- Template literals.
- Repeated execution.

---

# 🧪 17. Practical Lab 02 — Factorial Calculator

Factorial of a positive integer is the product of all positive integers up to that number.

Example:

```text
5! = 5 × 4 × 3 × 2 × 1

5! = 120
```

### Code

```javascript
const number = 5;

let factorial = 1;

for (let i = 1; i <= number; i++) {

    factorial *= i;

}

console.log("Factorial:", factorial);
```

Output:

```text
Factorial: 120
```

### Dry Run

| Iteration | i | Factorial |
|---|---:|---:|
| Initial | — | 1 |
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 3 | 6 |
| 4 | 4 | 24 |
| 5 | 5 | 120 |

### Engineering Improvement

The mathematical definition includes:

```text
0! = 1
```

Our program correctly returns 1 for zero because the loop executes zero times and the initial factorial remains 1.

However, negative values should be rejected.

```javascript
const number = 5;

if (!Number.isInteger(number) || number < 0) {

    console.log("Enter a non-negative integer.");

} else {

    let factorial = 1;

    for (let i = 1; i <= number; i++) {
        factorial *= i;
    }

    console.log("Factorial:", factorial);
}
```

For very large values, ordinary JavaScript Numbers eventually lose integer precision. Production implementations may require BigInt and appropriate input limits.

---

# 🧪 18. Practical Lab 03 — Prime Number Checker

A prime number is a positive integer greater than 1 that has exactly two positive divisors:

1. 1
2. Itself

Examples:

```text
2, 3, 5, 7, 11, 13
```

### Implementation

```javascript
const number = 17;

let isPrime = true;

if (!Number.isInteger(number) || number <= 1) {

    isPrime = false;

} else {

    for (let i = 2; i * i <= number; i++) {

        if (number % i === 0) {

            isPrime = false;

            break;

        }

    }

}

if (isPrime) {
    console.log(number, "is a prime number.");
} else {
    console.log(number, "is not a prime number.");
}
```

Output:

```text
17 is a prime number.
```

### Why Do We Use i * i <= number?

We only need to check possible divisors up to the square root of the number.

If a number has a divisor larger than its square root, it must also have a corresponding divisor smaller than its square root.

This optimization reduces unnecessary iterations.

### Complexity

The loop executes approximately up to the square root of `n`.

Time complexity:

```text
O(√n)
```

This is a useful early example of algorithm optimization.

---

# 🧪 19. Practical Lab 04 — Student Result Processor

Now let's combine multiple concepts.

### Requirements

- Store student marks in an array.
- Calculate total marks.
- Calculate average marks.
- Find highest marks.
- Find lowest marks.
- Count passed subjects.

### Implementation

```javascript
"use strict";

const marks = [85, 90, 45, 78, 92];

let total = 0;

let highest = marks[0];

let lowest = marks[0];

let passedSubjects = 0;

for (let i = 0; i < marks.length; i++) {

    const currentMarks = marks[i];

    total += currentMarks;

    if (currentMarks > highest) {
        highest = currentMarks;
    }

    if (currentMarks < lowest) {
        lowest = currentMarks;
    }

    if (currentMarks >= 40) {
        passedSubjects++;
    }

}

const average = total / marks.length;

console.log("Total:", total);

console.log("Average:", average);

console.log("Highest:", highest);

console.log("Lowest:", lowest);

console.log("Passed Subjects:", passedSubjects);
```

Output:

```text
Total: 390
Average: 78
Highest: 92
Lowest: 45
Passed Subjects: 5
```

### Concepts Used

- Arrays.
- `for` loop.
- Conditional statements.
- Accumulator.
- Comparison operators.
- Increment operator.
- Arithmetic operations.

This is the foundation of a basic data-processing module.

---

# 🐛 20. Common Loop Errors and Debugging

## Mistake 1: Off-by-One Error

Incorrect:

```javascript
for (let i = 1; i < 5; i++) {
    console.log(i);
}
```

Output:

```text
1
2
3
4
```

The programmer expected 1 to 5.

Correct:

```javascript
for (let i = 1; i <= 5; i++) {
    console.log(i);
}
```

Output:

```text
1
2
3
4
5
```

This is called an **Off-by-One Error**.

## Mistake 2: Infinite Loop

Incorrect:

```javascript
let i = 1;

while (i <= 5) {
    console.log(i);
}
```

The counter never changes.

Correct:

```javascript
let i = 1;

while (i <= 5) {
    console.log(i);
    i++;
}
```

## Mistake 3: Incorrect Update Direction

Incorrect:

```javascript
for (let i = 5; i >= 1; i++) {
    console.log(i);
}
```

The counter increases while the condition expects it to decrease.

The condition remains true and the loop does not terminate naturally.

Correct:

```javascript
for (let i = 5; i >= 1; i--) {
    console.log(i);
}
```

## Mistake 4: Incorrect Array Boundary

Incorrect:

```javascript
const marks = [80, 90, 95];

for (let i = 0; i <= marks.length; i++) {
    console.log(marks[i]);
}
```

The final iteration accesses an index outside the array.

Correct:

```javascript
for (let i = 0; i < marks.length; i++) {
    console.log(marks[i]);
}
```

## Mistake 5: Accumulator Initialized Incorrectly

Incorrect:

```javascript
let sum;

for (let i = 1; i <= 5; i++) {
    sum += i;
}

console.log(sum);
```

`sum` starts as `undefined`, so the calculation produces `NaN`.

Correct:

```javascript
let sum = 0;

for (let i = 1; i <= 5; i++) {
    sum += i;
}

console.log(sum);
```

Output:

```text
15
```

## Mistake 6: continue Causes Infinite Loop

Incorrect:

```javascript
let i = 1;

while (i <= 5) {

    if (i === 3) {
        continue;
    }

    console.log(i);

    i++;
}
```

When `i` reaches 3, `continue` skips `i++`.

The loop remains at 3 forever.

Correct:

```javascript
let i = 1;

while (i <= 5) {

    if (i === 3) {
        i++;
        continue;
    }

    console.log(i);

    i++;
}
```

Output:

```text
1
2
4
5
```

💡 Debugging principle: Always inspect the loop variable, condition and update together.

---

# 🏢 21. Hypothetical Industry Reality Check

## Scenario: Slow Student Management Dashboard

Imagine a software team is developing a college dashboard.

The dashboard needs to process 50,000 student records.

A developer writes:

```javascript
for (let i = 0; i < students.length; i++) {

    for (let j = 0; j < students.length; j++) {

        console.log(students[i].name, students[j].name);

    }

}
```

### 🚨 Problem

The application performs unnecessary work.

For 50,000 students, the inner body executes:

```text
50,000 × 50,000

= 2,500,000,000
```

That's 2.5 billion iterations!

The dashboard becomes extremely slow.

### 🔍 Root Cause

The developer used nested loops without needing to compare every student with every other student.

The implementation has quadratic time complexity:

```text
O(n²)
```

### 🛠️ Better Implementation

If the requirement is simply to display each student:

```javascript
for (let i = 0; i < students.length; i++) {

    console.log(students[i].name);

}
```

This performs 50,000 iterations.

Its time complexity is:

```text
O(n)
```

### 🧪 Testing Strategy

Test with:

- 10 students.
- 100 students.
- 1,000 students.
- 10,000 students.

Measure execution time and verify that the output is correct.

### Engineering Lessons

1. Understand the actual requirement before selecting a loop structure.
2. Avoid unnecessary nested loops.
3. Analyze algorithmic complexity.
4. Benchmark with realistic datasets.
5. Choose appropriate data structures and algorithms.

### Career Connection

This knowledge is valuable for:

- Backend development.
- Data processing.
- Search algorithms.
- Database-related applications.
- Performance optimization.
- Open-source software engineering.

⚠️ This is a hypothetical engineering scenario.

---

# 🎓 22. AKTU Examination Preparation

## 2-Mark Questions

1. Define iteration.
2. What is a loop?
3. Define for loop.
4. What is a while loop?
5. What is a do-while loop?
6. What is a nested loop?
7. Define infinite loop.
8. What is the purpose of break?
9. What is the purpose of continue?
10. Differentiate between entry-controlled and exit-controlled loops.

## 5-Mark Questions

1. Explain the for loop with syntax and example.
2. Explain the while loop with an example.
3. Explain the do-while loop with an example.
4. Differentiate between for, while and do-while.
5. Explain nested loops with a suitable example.
6. Differentiate between break and continue.
7. Explain pattern printing using nested loops.
8. Explain for...of and for...in loops.

## 10-Mark Questions

1. Explain different looping statements in JavaScript with suitable examples.
2. Explain for, while and do-while loops with syntax, flowcharts and examples.
3. Explain nested loops and demonstrate star-pattern printing.
4. Explain break and continue statements with examples.
5. Develop a JavaScript program to calculate factorial using a loop.
6. Develop a JavaScript program to check whether a number is prime.

### 📝 Exam Answer Strategy

For a 10-mark loop question:

1. Define the loop.
2. Write its syntax.
3. Draw a flowchart.
4. Explain initialization, condition and update.
5. Write a program.
6. Show output.
7. Explain the dry run.

---

# 💼 23. Interview Preparation

### Q1. What is a loop?

A loop is a control structure that repeatedly executes a block of code while a specified condition allows it.

### Q2. What is the difference between for and while?

A `for` loop is commonly used for counter-controlled iteration. A `while` loop is commonly used when repetition depends on a condition.

### Q3. What is the difference between while and do-while?

A `while` loop checks its condition before executing the body. A `do-while` loop checks its condition after executing the body, so it runs at least once.

### Q4. What is an infinite loop?

A loop that does not terminate naturally because its condition remains truthy indefinitely.

### Q5. What is the difference between break and continue?

`break` terminates the nearest loop, while `continue` skips the remaining body of the current iteration.

### Q6. What is a nested loop?

A loop inside another loop.

### Q7. What is an off-by-one error?

An error caused by incorrect loop boundaries, resulting in one extra or one fewer iteration.

### Q8. What is the time complexity of a single loop?

For a loop that performs constant work over `n` iterations, time complexity is O(n).

### Q9. What is the time complexity of two nested loops?

If both execute `n` times, the time complexity is O(n²).

### Q10. When should for...of be used?

Use `for...of` when you need to iterate over values from an iterable, such as an array or string.

---

# 🧠 24. Knowledge Check — Your Turn!

Now let's test your actual understanding.

Don't execute the code immediately. First predict the output.

## Challenge 1 — Output Prediction

```javascript
for (let i = 1; i <= 5; i++) {
    console.log(i * 2);
}
```

What is the output?

Explain the calculation for every iteration.

## Challenge 2 — Dry Run

```javascript
let sum = 0;

for (let i = 1; i <= 4; i++) {
    sum += i;
}

console.log(sum);
```

Create a dry-run table showing:

- Iteration.
- Current value of `i`.
- Previous sum.
- Updated sum.

## Challenge 3 — while Loop

```javascript
let i = 10;

while (i >= 1) {

    console.log(i);

    i -= 3;

}
```

Predict the complete output.

## Challenge 4 — break

```javascript
for (let i = 1; i <= 10; i++) {

    if (i === 6) {
        break;
    }

    console.log(i);

}
```

Why does the loop stop?

## Challenge 5 — continue

```javascript
for (let i = 1; i <= 5; i++) {

    if (i % 2 === 0) {
        continue;
    }

    console.log(i);

}
```

Which values are printed?

Explain why.

## Challenge 6 — Nested Loop

```javascript
for (let i = 1; i <= 3; i++) {

    for (let j = 1; j <= 3; j++) {

        console.log(i, j);

    }

}
```

How many times does `console.log()` execute?

Explain the multiplication of iterations.

## Challenge 7 — Pattern Printing

Write a program that generates:

```text
1
2 2
3 3 3
4 4 4 4
5 5 5 5 5
```

Hint:

- Outer loop controls rows.
- Inner loop controls repetitions.
- Use the outer loop variable inside the inner loop.

## Challenge 8 — Engineering Challenge

Build a **Student Performance Analyzer**.

Requirements:

- Store at least five students' marks in an array.
- Calculate total marks.
- Calculate average marks.
- Find the highest marks.
- Find the lowest marks.
- Count passing students.
- Count failing students.
- Skip invalid marks using `continue`.

Use loops and conditional statements.

Do not hardcode the results.

---

# 🏆 25. Difficulty Levels

| Level | Challenge | Skills Tested |
|---|---|---|
| 🟢 Beginner | Print multiplication tables | Basic iteration |
| 🟡 Intermediate | Factorial and prime checker | Loop logic |
| 🔴 Engineering Challenge | Student performance analyzer | Data processing and algorithmic thinking |

---

# ✅ 26. Chapter Completion Checklist

- [ ] I understand iteration.
- [ ] I understand why loops are required.
- [ ] I can write for loops.
- [ ] I can write while loops.
- [ ] I can write do-while loops.
- [ ] I understand entry-controlled and exit-controlled loops.
- [ ] I can create nested loops.
- [ ] I can print basic patterns.
- [ ] I understand break.
- [ ] I understand continue.
- [ ] I can identify infinite loops.
- [ ] I can iterate through arrays.
- [ ] I understand for...of and for...in.
- [ ] I understand introductory loop complexity.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.

---

# 🚀 27. What's Next?

## CHAPTER 09 — Functions, Parameters & Return Values

So far, we've written code directly inside our programs.

But imagine having 500 lines of code and needing to perform the same operation at multiple places.

Copying the same code repeatedly is not good engineering.

We need reusable blocks of code.

That's where functions come in.

### Upcoming Topics

- What are functions?
- Why functions are needed.
- Function declarations.
- Function expressions.
- Arrow functions.
- Parameters and arguments.
- Return values.
- Default parameters.
- Function scope introduction.
- Function reuse.
- Practical modular programming.

🔥 **Internship Day 09:** Learning how to design reusable and maintainable code.

---

> 💡 **Final Engineering Advice**
>
> Loops are not just about printing numbers.
>
> They are fundamental tools for processing collections, searching data, calculating results and implementing algorithms.
>
> Learn to dry-run every loop. If you can track the counter, condition and accumulator manually, you are developing genuine programming logic. 🚀
