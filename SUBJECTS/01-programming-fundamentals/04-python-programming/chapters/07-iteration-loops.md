<div align="center">

# 🐍 CHAPTER 07
# ITERATION AND LOOPS 🔁

### Teach Python to Repeat Tasks Automatically! ⚡

![Python](https://img.shields.io/badge/Python-Programming-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Module](https://img.shields.io/badge/MODULE-04-9b7ede?style=for-the-badge)
![Chapter](https://img.shields.io/badge/CHAPTER-07-83b9a5?style=for-the-badge)
![Level](https://img.shields.io/badge/LEVEL-Beginner-2563eb?style=for-the-badge)

**Welcome back, Future Engineer!** 💜

*We taught Python how to make decisions. Now let's teach it how to repeat operations efficiently.*

</div>

---

# 👋 01. WELCOME TO THE WORLD OF LOOPS!

OYYYY! 😂🔥

Pichhle chapter mein humne conditions padhi thi:

```python
if condition:
    execute_this()
```

Python condition check karta tha aur uske according decision leta tha.

Lekin ek problem hai.

Suppose tumhe 5 students ke names print karne hain.

Without loops:

```python
print("Aman")
print("Rahul")
print("Sneha")
print("Priya")
print("Karan")
```

Theek hai, sirf 5 students hain.

Lekin agar 50,000 students hon toh?

50,000 print statements likhoge? 😭

Bhai developer ho ya typing machine?

Yahin entry hoti hai:

# 🔁 LOOPS!

Loops allow us to execute a block of code repeatedly.

Instead of writing the same instruction multiple times, we write it once and let Python repeat it.

### 🎯 Our First Loop

```python
for i in range(5):
    print("Hello Python!")
```

Output:

```text
Hello Python!
Hello Python!
Hello Python!
Hello Python!
Hello Python!
```

Ek hi instruction, five executions!

**That's automation, my friend!** 🚀

---

# 🎯 02. WHAT WILL YOU LEARN?

Chapter complete hone ke baad tum:

- 🔁 Understand iteration and repetition.
- 🔄 Implement `while` loops.
- 🔁 Implement `for` loops.
- 🔢 Use the `range()` function.
- 🛑 Control loops using `break`.
- ⏭️ Skip iterations using `continue`.
- 🧩 Implement nested loops.
- 🔐 Understand loop conditions.
- ⚡ Avoid infinite loops.
- 🧠 Analyse loop execution.
- 🏗️ Build practical automation programs.
- 🧪 Debug common loop-related errors.

### 🏆 Engineering Mission

Hum aise programs develop karenge jo repetitive tasks ko efficiently perform kar sakein.

---

# 🧠 PART 01 — UNDERSTANDING ITERATION

## 🔍 1.1 What Is Iteration?

Iteration is the process of repeating a set of instructions.

In programming, iteration allows a statement or block of statements to execute multiple times.

Example:

```python
count = 1

while count <= 5:
    print(count)
    count += 1
```

Output:

```text
1
2
3
4
5
```

Yahan code repeatedly execute hua jab tak condition true thi.

Each execution of the loop body is called an iteration.

### 🧠 Important Terminology

| Term | Meaning |
|---|---|
| Iteration | One execution of a loop body |
| Loop | Structure used for repetition |
| Loop condition | Expression controlling repetition |
| Loop body | Statements executed repeatedly |
| Counter | Variable commonly used to track repetitions |
| Infinite loop | Loop that does not terminate normally |

---

## 🔀 1.2 Types of Loops in Python

Python provides two primary loop statements:

1. `while` loop
2. `for` loop

```mermaid
flowchart TD
    A["🐍 Python Iteration"]
    A --> B["while Loop"]
    A --> C["for Loop"]

    B --> D["Repeats while condition is true"]
    C --> E["Iterates over an iterable"]

    D --> F["Condition-controlled repetition"]
    E --> G["Iterable-driven repetition"]
```

### Comparison

| Feature | while Loop | for Loop |
|---|---|---|
| Control | Condition-based | Iterable-based |
| Execution | While condition is true | For each item |
| Common use | Unknown repetitions | Iterating over sequences |
| Manual counter | Often required | Often unnecessary |
| Risk of infinite loop | Possible | Usually lower for finite iterables |

**Important:** Python's `for` loop is not limited to a fixed number of repetitions. It can iterate over any iterable object.

---

# 🔄 PART 02 — THE while LOOP

Ab shuru karte hain pehle loop se!

## 🧠 2.1 What Is a while Loop?

A `while` loop repeatedly executes a block of code as long as its condition evaluates to a truthy value.

Simple language:

**Jab tak condition true hai, tab tak code chalta rahega.**

### Syntax

```python
while condition:
    statement_1
    statement_2
```

### 🎨 Flowchart

```mermaid
flowchart TD
    A(["Start"])
    B["Check Condition"]
    C{"Condition True?"}
    D["Execute Loop Body"]
    E["Update State"]
    F(["Exit Loop"])

    A --> B
    B --> C
    C -->|Yes| D
    D --> E
    E --> B
    C -->|No| F
```

Notice something important!

After executing the loop body, Python checks the condition again.

This process continues until the condition becomes falsy.

---

## 🧪 2.2 First while Loop

```python
count = 1

while count <= 5:
    print(count)
    count += 1
```

Output:

```text
1
2
3
4
5
```

### 🧠 Step-by-Step Execution

Initially:

```python
count = 1
```

Condition:

```python
count <= 5
```

Let's trace:

| Iteration | count | Condition | Output | Updated count |
|---|---:|---|---:|---:|
| 1 | 1 | True | 1 | 2 |
| 2 | 2 | True | 2 | 3 |
| 3 | 3 | True | 3 | 4 |
| 4 | 4 | True | 4 | 5 |
| 5 | 5 | True | 5 | 6 |
| 6 | 6 | False | — | — |

When `count` becomes 6, the condition becomes false.

The loop terminates.

### 💡 Observe the Three Essential Components

A typical counter-controlled while loop has:

**1. Initialization**

```python
count = 1
```

**2. Condition**

```python
while count <= 5:
```

**3. Update**

```python
count += 1
```

If you forget the update, the loop may never terminate.

---

## 🔥 2.3 Reverse Counting

```python
number = 5

while number >= 1:
    print(number)
    number -= 1

print("Finished!")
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

Here, we decrease the counter in every iteration.

This is called decrementing.

### Increment vs Decrement

| Operation | Example |
|---|---|
| Increment | `count += 1` |
| Decrement | `count -= 1` |

Python does not support the C-style `count++` or `count--` operators.

Remember this! 😂

---

# ⚠️ PART 03 — INFINITE LOOPS

Yahan thoda dangerous territory hai! 😂

## 🧠 3.1 What Is an Infinite Loop?

An infinite loop is a loop that continues indefinitely because its termination condition is never reached.

Example:

```python
count = 1

while count <= 5:
    print(count)
```

Output:

```text
1
1
1
1
1
...
```

Problem kya hai?

We forgot:

```python
count += 1
```

Therefore, `count` always remains 1.

Condition:

```python
1 <= 5
```

Always true!

### 🚨 Why Are Infinite Loops Dangerous?

They may:

- Consume CPU resources.
- Prevent an application from progressing.
- Produce excessive logs.
- Block a task.
- Cause unexpected resource consumption.

### 🧪 Corrected Version

```python
count = 1

while count <= 5:
    print(count)
    count += 1
```

### 🏢 Industry Reality

Imagine a background worker that processes tasks.

If its loop never terminates and has no proper waiting mechanism, it may continuously consume CPU.

A production system must carefully manage:

- Loop termination.
- Waiting and scheduling.
- Resource usage.
- Cancellation.
- Error handling.

---

# 🔁 PART 04 — THE for LOOP

Ab aate hain Python ke most commonly used loops mein se ek par.

## 🧠 4.1 What Is a for Loop?

A `for` loop iterates over the items of an iterable object.

Iterable examples:

- Strings.
- Lists.
- Tuples.
- Dictionaries.
- Sets.
- Ranges.
- Files.

### Syntax

```python
for variable in iterable:
    statement_1
    statement_2
```

Python iterable se ek item leta hai, variable mein assign karta hai aur loop body execute karta hai.

Then it moves to the next item.

### 🎨 Flowchart

```mermaid
flowchart TD
    A(["Start"])
    B["Get Iterable"]
    C{"Next Item Available?"}
    D["Assign Item to Variable"]
    E["Execute Loop Body"]
    F(["Exit Loop"])

    A --> B
    B --> C
    C -->|Yes| D
    D --> E
    E --> C
    C -->|No| F
```

---

## 🧪 4.2 First for Loop

```python
for number in [1, 2, 3, 4, 5]:
    print(number)
```

Output:

```text
1
2
3
4
5
```

### Step-by-Step Execution

Python takes:

First item:

```python
number = 1
```

Then:

```python
number = 2
```

Then:

```python
number = 3
```

Then:

```python
number = 4
```

Finally:

```python
number = 5
```

After all items are consumed, the loop terminates.

### 💡 Important

The variable used in a `for` loop receives each item from the iterable.

It is not necessarily a numeric counter.

Example:

```python
for name in ["Aman", "Rahul", "Sneha"]:
    print("Hello", name)
```

Output:

```text
Hello Aman
Hello Rahul
Hello Sneha
```

---

# 🔢 PART 05 — THE range() FUNCTION

Ab ek bahut important concept!

Tumne dekha:

```python
for number in [1, 2, 3, 4, 5]:
    print(number)
```

Lekin agar 1 se 1000 tak numbers print karne hon?

Kya 1000 numbers ki list likhoge?

Bilkul nahi!

Meet:

# 🔢 range()

## 🧠 5.1 What Is range()?

`range()` is a built-in Python type used to represent an immutable sequence of integers.

It is commonly used for controlling the number of iterations in a `for` loop.

### Three Forms of range()

#### Form 1 — range(stop)

```python
range(5)
```

Generates:

```text
0, 1, 2, 3, 4
```

Starting value is 0.

Stop value is excluded.

#### Form 2 — range(start, stop)

```python
range(2, 7)
```

Generates:

```text
2, 3, 4, 5, 6
```

#### Form 3 — range(start, stop, step)

```python
range(2, 10, 2)
```

Generates:

```text
2, 4, 6, 8
```

### Syntax Summary

```python
range(stop)

range(start, stop)

range(start, stop, step)
```

---

## 🧪 5.2 Practical Examples

### Example 1 — Print 0 to 4

```python
for i in range(5):
    print(i)
```

Output:

```text
0
1
2
3
4
```

### Example 2 — Print 1 to 10

```python
for i in range(1, 11):
    print(i)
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
10
```

### Example 3 — Even Numbers

```python
for i in range(2, 21, 2):
    print(i)
```

Output:

```text
2
4
6
8
10
12
14
16
18
20
```

### Example 4 — Reverse Sequence

```python
for i in range(10, 0, -1):
    print(i)
```

Output:

```text
10
9
8
7
6
5
4
3
2
1
```

### Example 5 — Negative Step

```python
for i in range(10, -1, -2):
    print(i)
```

Output:

```text
10
8
6
4
2
0
```

### ⚠️ Important Rules

1. The stop value is excluded.
2. The default start value is 0.
3. The default step value is 1.
4. Step cannot be zero.
5. A negative step can generate descending sequences.

### 🧠 Why Is Stop Excluded?

Consider:

```python
range(1, 6)
```

It produces five integers.

The number of elements is:

\[
\text{Number of Elements} =
\frac{\text{stop} - \text{start}}{\text{step}}
\]

For this example:

\[
6-1=5
\]

The stop value is excluded.

This design makes range useful for indexing and iteration.

---

# 🔤 PART 06 — ITERATING OVER STRINGS

A string is an iterable sequence of characters.

This means we can use a `for` loop to access characters individually.

## 🧪 6.1 Character Iteration

```python
name = "PYTHON"

for character in name:
    print(character)
```

Output:

```text
P
Y
T
H
O
N
```

### Practical Example — Count Characters

```python
text = "programming"
count = 0

for character in text:
    count += 1

print("Total characters:", count)
```

Output:

```text
Total characters: 11
```

### Practical Example — Count Vowels

```python
text = "programming"
vowels = "aeiou"
count = 0

for character in text:

    if character in vowels:
        count += 1

print("Vowel count:", count)
```

Output:

```text
Vowel count: 3
```

### 💡 Engineering Connection

String iteration is useful in:

- Text processing.
- Data validation.
- Search algorithms.
- Tokenization.
- Input analysis.
- Parsing.

---

# 📦 PART 07 — ITERATING OVER COLLECTIONS

Python collections are frequently processed using loops.

Let's understand the basics.

## 🧪 7.1 Iterating Over Lists

```python
languages = ["Python", "C", "C++", "Java"]

for language in languages:
    print(language)
```

Output:

```text
Python
C
C++
Java
```

## 🧪 7.2 Iterating Over Tuples

```python
coordinates = (10, 20, 30)

for value in coordinates:
    print(value)
```

Output:

```text
10
20
30
```

## 🧪 7.3 Iterating Over Sets

```python
numbers = {10, 20, 30}

for number in numbers:
    print(number)
```

The set's iteration order is not guaranteed.

Do not rely on a particular order when iterating over sets.

## 🧪 7.4 Iterating Over Dictionaries

```python
student = {
    "name": "Aman",
    "age": 20,
    "course": "CSE"
}

for key in student:
    print(key)
```

Output:

```text
name
age
course
```

By default, iterating over a dictionary produces its keys.

### Access Keys and Values

```python
student = {
    "name": "Aman",
    "age": 20,
    "course": "CSE"
}

for key, value in student.items():
    print(key, ":", value)
```

Output:

```text
name : Aman
age : 20
course : CSE
```

### 🏢 Industry Application

Collection iteration is essential in:

- Processing customer records.
- Analysing transaction data.
- Reading configuration files.
- Processing API responses.
- Generating reports.
- Managing inventory.

---

# 🔢 PART 08 — THE enumerate() FUNCTION

Ek common problem dekho.

Tumhe list ke elements ke saath unka index bhi chahiye.

A simple approach:

```python
languages = ["Python", "C", "Java"]

for i in range(len(languages)):
    print(i, languages[i])
```

Output:

```text
0 Python
1 C
2 Java
```

This works.

But Python provides a cleaner alternative:

## 🧠 8.1 What Is enumerate()?

`enumerate()` returns an iterator that produces pairs containing an index and an item from an iterable.

Example:

```python
languages = ["Python", "C", "Java"]

for index, language in enumerate(languages):
    print(index, language)
```

Output:

```text
0 Python
1 C
2 Java
```

### Starting Index

```python
languages = ["Python", "C", "Java"]

for index, language in enumerate(languages, start=1):
    print(index, language)
```

Output:

```text
1 Python
2 C
3 Java
```

### 💡 Engineering Tip

When you need both an item's position and its value, `enumerate()` is generally cleaner than manually managing a counter.

---

# 🔗 PART 09 — THE zip() FUNCTION

Suppose you have two lists:

```python
names = ["Aman", "Rahul", "Sneha"]
marks = [85, 90, 95]
```

You want to process corresponding values together.

Meet `zip()`!

## 🧠 9.1 What Is zip()?

`zip()` combines corresponding elements from multiple iterables into tuples.

Example:

```python
names = ["Aman", "Rahul", "Sneha"]
marks = [85, 90, 95]

for name, mark in zip(names, marks):
    print(name, mark)
```

Output:

```text
Aman 85
Rahul 90
Sneha 95
```

### ⚠️ Important

By default, `zip()` stops when the shortest iterable is exhausted.

Example:

```python
names = ["Aman", "Rahul", "Sneha"]
marks = [85, 90]

for name, mark in zip(names, marks):
    print(name, mark)
```

Output:

```text
Aman 85
Rahul 90
```

Sneha is not included because no corresponding mark exists.

For stricter length checking, modern Python provides:

```python
zip(names, marks, strict=True)
```

This raises a `ValueError` if the iterables have different lengths.

---

# 🛑 PART 10 — THE break STATEMENT

Ab maan lo tum ek loop execute kar rahe ho.

But suddenly a particular condition is satisfied and you want to terminate the entire loop.

What should you do?

Use `break`!

## 🧠 10.1 What Is break?

The `break` statement immediately terminates the nearest enclosing loop.

Execution continues with the first statement after that loop.

### Syntax

```python
for item in iterable:

    if condition:
        break
```

### 🧪 Example — Stop at 5

```python
for number in range(1, 11):

    if number == 5:
        break

    print(number)
```

Output:

```text
1
2
3
4
```

When `number` becomes 5, the loop terminates.

### 🎨 Flowchart

```mermaid
flowchart TD
    A["Start Loop"]
    B["Check Loop Condition"]
    C{"Condition True?"}
    D["Execute Loop Body"]
    E{"break Condition?"}
    F["Execute break"]
    G["Continue Next Iteration"]
    H["Exit Loop"]

    A --> B
    B -->|No| H
    B -->|Yes| D
    D --> E
    E -->|Yes| F
    E -->|No| G
    F --> H
    G --> B
```

### 🏢 Practical Example — Search Operation

```python
numbers = [10, 20, 30, 40, 50]
target = 30

for number in numbers:

    if number == target:
        print("Target found")
        break
```

Output:

```text
Target found
```

Once the target is found, further searching is unnecessary.

### 💡 Applications

- Search termination.
- Menu exit.
- Stop processing after a critical error.
- Early termination of a calculation.
- Finding a matching record.

---

# ⏭️ PART 11 — THE continue STATEMENT

Now imagine you want to skip a particular iteration but continue processing the remaining items.

Use `continue`!

## 🧠 11.1 What Is continue?

The `continue` statement skips the remaining statements in the current iteration and proceeds to the next iteration.

### Syntax

```python
for item in iterable:

    if condition:
        continue

    statement
```

### 🧪 Example — Skip Number 5

```python
for number in range(1, 11):

    if number == 5:
        continue

    print(number)
```

Output:

```text
1
2
3
4
6
7
8
9
10
```

Number 5 is skipped.

But the loop continues.

### 🎨 Visualisation

```mermaid
flowchart TD
    A["Start Iteration"]
    B["Check Condition"]
    C{"Skip Condition?"}
    D["Execute continue"]
    E["Execute Remaining Body"]
    F["Next Iteration"]

    A --> B
    B --> C
    C -->|Yes| D
    C -->|No| E
    D --> F
    E --> F
```

### 🏢 Practical Example — Ignore Invalid Records

```python
marks = [85, -1, 90, -5, 75]

for mark in marks:

    if mark < 0:
        continue

    print("Valid marks:", mark)
```

Output:

```text
Valid marks: 85
Valid marks: 90
Valid marks: 75
```

This is a simplified data-filtering example.

---

# ⚖️ PART 12 — break vs continue

This distinction is extremely important for exams and interviews.

| break | continue |
|---|---|
| Terminates the nearest enclosing loop | Skips the current iteration |
| Does not process later iterations | Processes later iterations |
| Exits the loop | Returns control to the next iteration |
| Useful for early termination | Useful for skipping selected items |

### Example

```python
for i in range(1, 6):

    if i == 3:
        break

    print(i)
```

Output:

```text
1
2
```

Now:

```python
for i in range(1, 6):

    if i == 3:
        continue

    print(i)
```

Output:

```text
1
2
4
5
```

### 🧠 Remember

**break = Leave the loop.**

**continue = Skip this iteration.**

Bhai bas ye distinction clear honi chahiye! 😂

---

# 🧩 PART 13 — THE else CLAUSE WITH LOOPS

Surprise! Python allows an `else` clause with both `for` and `while` loops.

Lekin iska behaviour normal `if-else` se thoda different hai.

## 🧠 13.1 How Loop else Works

A loop's `else` block executes when the loop completes normally.

It does not execute if the loop terminates through `break`.

### Example 1 — Normal Completion

```python
for number in range(3):
    print(number)

else:
    print("Loop completed normally")
```

Output:

```text
0
1
2
Loop completed normally
```

### Example 2 — break Used

```python
for number in range(5):

    if number == 2:
        break

    print(number)

else:
    print("Loop completed normally")
```

Output:

```text
0
1
```

The `else` block does not execute.

### 💡 Important

The loop `else` clause is associated with normal loop completion, not with a false `if` condition.

It also executes when a loop has zero iterations because it completes normally without encountering a `break`.

### 🏢 Practical Example — Search Without Finding

```python
numbers = [10, 20, 30, 40]
target = 50

for number in numbers:

    if number == target:
        print("Target found")
        break

else:
    print("Target not found")
```

Output:

```text
Target not found
```

This is a common and useful search pattern.

---

# 🧩 PART 14 — NESTED LOOPS

Ab aate hain ek extremely important topic par!

## 🧠 14.1 What Is a Nested Loop?

A nested loop is a loop placed inside another loop.

Example:

```python
for i in range(3):

    for j in range(2):
        print(i, j)
```

Output:

```text
0 0
0 1
1 0
1 1
2 0
2 1
```

### 🧠 How Does It Work?

Outer loop:

```python
for i in range(3):
```

Inner loop:

```python
for j in range(2):
```

For every iteration of the outer loop, the inner loop completes all its iterations.

### 🎨 Visualisation

```mermaid
flowchart TD
    A["Outer Loop Starts"]
    B["Outer Iteration"]
    C["Inner Loop Starts"]
    D["Inner Loop Iteration"]
    E{"More Inner Items?"}
    F["Inner Loop Ends"]
    G{"More Outer Items?"}
    H["Program Continues"]

    A --> B
    B --> C
    C --> D
    D --> E
    E -->|Yes| D
    E -->|No| F
    F --> G
    G -->|Yes| B
    G -->|No| H
```

---

## 🧪 14.2 Nested Loop Execution Table

```python
for i in range(2):

    for j in range(3):
        print(i, j)
```

Execution:

| Outer `i` | Inner `j` | Output |
|---:|---:|---|
| 0 | 0 | 0 0 |
| 0 | 1 | 0 1 |
| 0 | 2 | 0 2 |
| 1 | 0 | 1 0 |
| 1 | 1 | 1 1 |
| 1 | 2 | 1 2 |

Total executions:

\[
2 \times 3 = 6
\]

### General Formula

If an outer loop executes \(m\) times and an inner loop executes \(n\) times for every outer iteration:

\[
\text{Total Inner Executions} = m \times n
\]

---

# 🔺 PART 15 — PATTERN PRINTING USING NESTED LOOPS

OYYYY! 😂

C programming mein pattern printing se pareshaan hue the na?

Ab Python mein bhi logic samjhenge.

Nested loops ka practical use dekhne ka perfect opportunity hai.

## 🧪 15.1 Square Pattern

```python
for i in range(4):

    for j in range(4):
        print("*", end=" ")

    print()
```

Output:

```text
* * * *
* * * *
* * * *
* * * *
```

### Understanding

Outer loop controls rows.

Inner loop controls columns.

`end=" "` keeps printing on the same line.

`print()` moves to the next line after the inner loop completes.

---

## 🧪 15.2 Right-Angled Triangle

```python
for i in range(1, 6):

    for j in range(i):
        print("*", end=" ")

    print()
```

Output:

```text
*
* *
* * *
* * * *
* * * * *
```

### Logic

| Row | Number of Stars |
|---|---:|
| 1 | 1 |
| 2 | 2 |
| 3 | 3 |
| 4 | 4 |
| 5 | 5 |

The outer loop determines the current row.

The inner loop prints stars equal to the row number.

---

## 🧪 15.3 Inverted Triangle

```python
for i in range(5, 0, -1):

    for j in range(i):
        print("*", end=" ")

    print()
```

Output:

```text
* * * * *
* * * *
* * *
* *
*
```

---

## 🧪 15.4 Number Triangle

```python
for i in range(1, 6):

    for j in range(1, i + 1):
        print(j, end=" ")

    print()
```

Output:

```text
1
1 2
1 2 3
1 2 3 4
1 2 3 4 5
```

### 🎯 Pattern Printing Strategy

Whenever you encounter a pattern:

1. Count the rows.
2. Identify what changes in each row.
3. Determine the inner loop's repetition count.
4. Identify the printed value.
5. Decide when to move to the next line.

Don't randomly write loops!

Understand the mathematical pattern first.

---

# ⚡ PART 16 — LOOP CONTROL WITH CONDITIONS

Chapter 06 ke conditional statements ab loops ke andar use honge.

Example:

```python
for number in range(1, 11):

    if number % 2 == 0:
        print(number)
```

Output:

```text
2
4
6
8
10
```

### What Happened?

1. `for` generates numbers.
2. `if` checks whether each number is even.
3. Only matching numbers are printed.

This combination is extremely common.

### Another Example — Sum of Even Numbers

```python
total = 0

for number in range(1, 11):

    if number % 2 == 0:
        total += number

print("Sum:", total)
```

Output:

```text
Sum: 30
```

### Mathematical Verification

\[
2+4+6+8+10=30
\]

---

# 🧠 PART 17 — LOOP CONTROL AND PROGRAMMING LOGIC

Loops are not just about repetition.

They are also fundamental to algorithm design.

Consider finding the largest number in a list.

```python
numbers = [12, 45, 7, 89, 23]

largest = numbers[0]

for number in numbers:

    if number > largest:
        largest = number

print("Largest:", largest)
```

Output:

```text
Largest: 89
```

### Step-by-Step Logic

Initially:

```python
largest = 12
```

Then:

| Current Number | Previous Largest | Updated Largest |
|---:|---:|---:|
| 12 | 12 | 12 |
| 45 | 12 | 45 |
| 7 | 45 | 45 |
| 89 | 45 | 89 |
| 23 | 89 | 89 |

This demonstrates a common algorithmic pattern:

**Maintain a running result and update it while iterating through data.**

You will encounter this technique in:

- Searching.
- Sorting.
- Data analysis.
- Statistics.
- Competitive programming.
- Backend processing.

---

# 📊 PART 18 — BASIC LOOP PERFORMANCE

Now let's connect loops with algorithmic thinking.

## 🧠 18.1 How Many Times Does a Loop Execute?

Example:

```python
for i in range(10):
    print(i)
```

The body executes 10 times.

If the loop body performs a constant amount of work, its time complexity is:

\[
O(n)
\]

where \(n\) is the number of iterations.

### Nested Loop Example

```python
for i in range(n):

    for j in range(n):
        print(i, j)
```

The inner operation executes:

\[
n \times n = n^2
\]

Time complexity:

\[
O(n^2)
\]

### Comparison

| Loop Structure | Approximate Complexity |
|---|---|
| Single loop | \(O(n)\) |
| Two nested loops | \(O(n^2)\) |
| Three nested loops | \(O(n^3)\) |

These are common patterns, not universal rules. Actual complexity depends on how many iterations occur and how much work each iteration performs.

### 🏢 Industry Connection

Suppose an application processes one million records.

A linear scan may perform roughly one million iterations.

A nested scan over all pairs may perform approximately one trillion iterations.

That's a massive difference!

**Understanding loop complexity is essential for writing scalable software.**

---

# 🏢 PART 19 — INDUSTRY REALITY CHECK

## 🔥 ENGINEERING SIMULATION: THE SLOW CUSTOMER REPORT

Imagine an e-commerce application stores customer transactions.

A developer must calculate the total sales value.

### 📋 Requirement

Given a collection of transaction amounts, calculate the total.

Example:

```python
transactions = [100, 250, 300, 150]
```

Expected result:

```text
800
```

### ❌ STEP 1 — Poor Implementation

```python
transactions = [100, 250, 300, 150]

print(
    transactions[0]
    + transactions[1]
    + transactions[2]
    + transactions[3]
)
```

It works.

But what happens when the list contains thousands of transactions?

Manually accessing every index is not maintainable.

### 🔍 STEP 2 — Root-Cause Analysis

The implementation assumes a fixed number of records.

It does not adapt to changing input size.

### 🏗️ STEP 3 — Implement Using a Loop

```python
transactions = [100, 250, 300, 150]

total = 0

for amount in transactions:
    total += amount

print("Total sales:", total)
```

Output:

```text
Total sales: 800
```

Now the implementation works for collections of different sizes.

### 🧪 STEP 4 — Validate the Result

```python
transactions = [100, 250, 300, 150]

total = 0

for amount in transactions:
    total += amount

expected_total = 800

assert total == expected_total

print("Test passed")
```

Output:

```text
Test passed
```

### ⚡ STEP 5 — Consider Larger Data

For a simple list, Python provides:

```python
total = sum(transactions)
```

This is often the clearest solution for summing numeric values.

But understanding the loop is essential because many algorithms require custom processing.

### ⚖️ STEP 6 — Engineering Trade-Offs

| Approach | Benefit | Limitation |
|---|---|---|
| Manual indexing | Simple for tiny fixed data | Not scalable or maintainable |
| `for` loop | Flexible and readable | Requires explicit accumulation |
| Built-in `sum()` | Concise and optimized | Only solves the specific aggregation task |
| Database aggregation | Processes data close to storage | Requires database query design |

### 🏆 ENGINEERING LESSON

The goal is not to use loops everywhere.

The goal is to understand iteration so that you can choose the right abstraction for the problem.

> ⚠️ This is a hypothetical engineering simulation, not a documented incident from a specific company.

---

# 🧪 PART 20 — PRACTICAL LABORATORY

Ab coding karte hain, mere bhai! 😂🔥

## 🧪 LAB 01 — COUNTING PROGRAM

Print numbers from 1 to 100 using a `while` loop.

## 🧪 LAB 02 — REVERSE COUNTDOWN

Print numbers from 100 to 1 using a `for` loop.

## 🧪 LAB 03 — MULTIPLICATION TABLE

Accept a number and print its multiplication table.

Example:

```text
Enter number: 5

5 x 1 = 5
5 x 2 = 10
5 x 3 = 15
...
5 x 10 = 50
```

## 🧪 LAB 04 — SUM OF NATURAL NUMBERS

Calculate the sum of the first `n` natural numbers.

Mathematical formula:

\[
S = \frac{n(n+1)}{2}
\]

Implement the loop-based solution first.

## 🧪 LAB 05 — FACTORIAL CALCULATOR

Calculate factorial using a loop.

\[
n! = n \times (n-1) \times \cdots \times 1
\]

Remember:

\[
0! = 1
\]

Validate negative inputs.

## 🧪 LAB 06 — EVEN AND ODD CLASSIFIER

Print all even and odd numbers from 1 to 100.

## 🧪 LAB 07 — DIGIT COUNTER

Accept an integer and count its digits.

Handle zero and negative numbers correctly.

## 🧪 LAB 08 — REVERSE A NUMBER

Reverse the digits of an integer using arithmetic and a `while` loop.

## 🧪 LAB 09 — PALINDROME NUMBER

Check whether a number reads the same forward and backward.

Example:

```text
121 → Palindrome
123 → Not Palindrome
```

## 🧪 LAB 10 — PRIME NUMBER CHECKER

Determine whether a number is prime.

A prime number is an integer greater than 1 with exactly two positive divisors: 1 and itself.

## 🧪 LAB 11 — FIBONACCI SERIES

Generate the first `n` Fibonacci numbers.

## 🧪 LAB 12 — PATTERN PRINTING

Create:

- Square pattern.
- Right triangle.
- Inverted triangle.
- Number triangle.
- Pyramid pattern.

Use nested loops.

## 🧪 LAB 13 — LIST ANALYSER

Given a list of integers, calculate:

- Sum.
- Minimum.
- Maximum.
- Number of even elements.
- Number of odd elements.

## 🧪 LAB 14 — STUDENT REPORT GENERATOR

Given student names and marks, generate a report using iteration.

Use `zip()` to process corresponding records.

## 🧪 LAB 15 — TRANSACTION PROCESSOR

Process transaction amounts and calculate:

- Total transactions.
- Total transaction value.
- Highest transaction.
- Lowest transaction.
- Number of transactions above a threshold.

---

# 🎓 PART 21 — AKTU EXAMINATION PREPARATION

Ab university exam mode ON! 📚🔥

## 📝 Important Short-Answer Questions

### Q1. What is iteration?

Iteration is the repeated execution of a block of statements.

### Q2. What is a loop?

A loop is a control structure that repeatedly executes statements.

### Q3. Name the two primary loop statements in Python.

`for` and `while`.

### Q4. What is a while loop?

A while loop executes a block repeatedly as long as its condition is truthy.

### Q5. What is a for loop?

A for loop iterates over the elements of an iterable.

### Q6. What is range()?

`range()` is a built-in type used to represent an immutable sequence of integers.

### Q7. What is an infinite loop?

A loop that does not terminate normally because its termination condition is never reached.

### Q8. What is the use of break?

It immediately terminates the nearest enclosing loop.

### Q9. What is the use of continue?

It skips the remaining statements in the current iteration.

### Q10. What is a nested loop?

A loop placed inside another loop.

### Q11. What is enumerate()?

It produces pairs containing an index and an item from an iterable.

### Q12. What is zip()?

It combines corresponding elements from multiple iterables.

---

## 📖 Important Long-Answer Questions

1. Explain the `while` loop with syntax and flowchart.
2. Explain the `for` loop with suitable examples.
3. Explain the `range()` function and its different forms.
4. Differentiate between `for` and `while` loops.
5. Explain `break` and `continue` with examples.
6. Explain nested loops with a suitable program.
7. Explain the loop `else` clause.
8. Explain iteration over strings and collections.
9. Write a Python program to calculate factorial.
10. Write a Python program to generate the Fibonacci series.
11. Write a Python program to check whether a number is prime.
12. Write a program to print different patterns using nested loops.

### 🎯 AKTU Answer-Writing Strategy

For loop-based questions:

1. Write the definition.
2. Give the syntax.
3. Draw the flowchart.
4. Explain execution.
5. Write the Python program.
6. Show the output.

For numerical programs, include a dry run or iteration table where appropriate.

---

# 🧠 PART 22 — TECHNICAL INTERVIEW PREPARATION

Let's test your understanding! 😎

### Q1. What is the difference between for and while?

`for` iterates over an iterable, whereas `while` repeats while a condition remains truthy.

### Q2. What happens when range(5) is executed?

It represents the integer sequence:

```text
0, 1, 2, 3, 4
```

### Q3. Does range() create a complete list?

No. It creates a range object representing an immutable integer sequence.

### Q4. Can a for loop iterate over a string?

Yes. Strings are iterable.

### Q5. Can a while loop execute zero times?

Yes. If its initial condition is falsy, its body does not execute.

### Q6. Can a for loop execute zero times?

Yes. An empty iterable produces zero iterations.

### Q7. What is the difference between break and continue?

`break` terminates the loop; `continue` skips the current iteration.

### Q8. What is a nested loop's complexity?

It depends on the iteration counts of both loops. Two loops each executing \(n\) times commonly produce \(O(n^2)\) work.

### Q9. What happens if a loop's condition never becomes false?

The loop may continue indefinitely unless it is interrupted.

### Q10. Does the else block of a loop execute after break?

No. A loop's `else` block is skipped when the loop terminates through `break`.

---

# 🧠 PART 23 — CHAPTER ASSESSMENT

Time to test your Python loop mastery! 😂🔥

## 📝 SECTION A — MULTIPLE CHOICE QUESTIONS

**1. Which keyword is used to create a while loop?**

A. `repeat`

B. `while`

C. `loop`

D. `iterate`

**2. What is the output of `range(5)` when iterated?**

A. 1, 2, 3, 4, 5

B. 0, 1, 2, 3, 4

C. 0, 1, 2, 3, 4, 5

D. 1, 2, 3, 4

**3. Which statement terminates the nearest enclosing loop?**

A. `continue`

B. `pass`

C. `break`

D. `return`

**4. Which statement skips the current iteration?**

A. `break`

B. `continue`

C. `exit`

D. `stop`

**5. What is a nested loop?**

A. A loop inside another loop.

B. A loop without a condition.

C. A loop that never terminates.

D. A loop inside a function only.

**6. Which function provides both index and item?**

A. `zip()`

B. `range()`

C. `enumerate()`

D. `sum()`

**7. What happens when range(1, 6) is iterated?**

A. 1 to 6

B. 0 to 5

C. 1 to 5

D. 0 to 6

**8. What does a loop's else clause indicate?**

A. The loop encountered an error.

B. The loop completed normally without break.

C. The loop executed zero times only.

D. The loop always repeats.

**9. What is the output?**

```python
for i in range(3):
    print(i)
```

A. 1, 2, 3

B. 0, 1, 2

C. 0, 1, 2, 3

D. Error

**10. Which loop is generally suitable for iterating over a list?**

A. `for`

B. `if`

C. `else`

D. `break`

---

## 🧠 SECTION B — CONCEPTUAL QUESTIONS

1. Explain iteration with an example.
2. Differentiate between `for` and `while`.
3. Explain the three forms of `range()`.
4. Explain infinite loops.
5. Differentiate between `break` and `continue`.
6. Explain nested loops.
7. Explain loop `else`.
8. Explain `enumerate()` and `zip()`.
9. Explain loop time complexity.
10. Why is loop termination important?

## 💻 SECTION C — CODING CHALLENGES

1. Print numbers from 1 to 100.
2. Print the multiplication table of a given number.
3. Calculate factorial.
4. Generate Fibonacci numbers.
5. Check whether a number is prime.
6. Reverse a number.
7. Check for palindrome.
8. Count vowels in a string.
9. Find the largest element in a list.
10. Calculate the sum of list elements.
11. Print a right-angled triangle.
12. Print an inverted triangle.
13. Create a number pyramid.
14. Build a student report generator.
15. Build a transaction analysis program.

---

# 🏆 PART 24 — CHAPTER MASTERY CHECKLIST

| Skill | Completion |
|---|---|
| 🧠 Understand iteration | ☐ |
| 🔄 Use while loops | ☐ |
| 🔁 Use for loops | ☐ |
| 🔢 Understand range() | ☐ |
| 🔤 Iterate over strings | ☐ |
| 📦 Iterate over collections | ☐ |
| 🔗 Use enumerate() | ☐ |
| 🔗 Use zip() | ☐ |
| 🛑 Understand break | ☐ |
| ⏭️ Understand continue | ☐ |
| 🧩 Understand nested loops | ☐ |
| 🎯 Understand loop else | ☐ |
| ⚡ Avoid infinite loops | ☐ |
| 📊 Analyse basic complexity | ☐ |
| 🧪 Complete practical labs | ☐ |

### 🏆 Completion Standard

Chapter complete tab mark karna jab tum:

- Independently `for` and `while` loops likh sako.
- Loop execution trace kar sako.
- `range()` confidently use kar sako.
- `break` and `continue` distinguish kar sako.
- Nested loops ke patterns generate kar sako.
- Infinite loops identify aur debug kar sako.
- Simple algorithms implement kar sako.
- Loop complexity ka basic analysis kar sako.

---

# 🔗 PART 25 — OFFICIAL LEARNING RESOURCES

| Resource | Link |
|---|---|
| 🐍 Python for Statements | https://docs.python.org/3/tutorial/controlflow.html#for-statements |
| 🔄 Python while Statements | https://docs.python.org/3/reference/compound_stmts.html#the-while-statement |
| 🔢 range() | https://docs.python.org/3/library/stdtypes.html#range |
| 🛑 break and continue | https://docs.python.org/3/tutorial/controlflow.html#break-and-continue-statements |
| 🔗 enumerate() | https://docs.python.org/3/library/functions.html#enumerate |
| 🔗 zip() | https://docs.python.org/3/library/functions.html#zip |

---

# 💜 FINAL THOUGHTS — AUTOMATION STARTS HERE!

OYYYY MERE BHAI! 😂🔥

Chapter ke beginning mein humne ek problem dekhi thi:

Agar 50,000 records process karne hon toh kya 50,000 statements likhenge?

Ab tumhare paas iska answer hai.

**NO! We use iteration.** 🚀

Aaj humne Python ko sikhaya:

- 🔁 Repetitive tasks perform karna.
- 🔄 Conditions ke according repeat karna.
- 🔢 Numeric sequences generate karna.
- 📦 Collections process karna.
- 🛑 Required point par terminate hona.
- ⏭️ Unwanted iterations skip karna.
- 🧩 Nested operations execute karna.
- 📊 Basic algorithmic complexity understand karna.

Lekin ek engineering principle yaad rakhna:

**A loop that works for 10 records may not be suitable for 10 million records.**

That's why engineers think about:

- Correctness.
- Termination.
- Performance.
- Memory usage.
- Scalability.
- Test coverage.

Coding ka goal sirf output generate karna nahi hai.

**The goal is to build reliable systems that continue working as the problem grows.** 💜

---

# 🚀 YOUR NEXT MISSION

Chapter 08 se pehle:

1. 🧪 Factorial Calculator implement karo.
2. 🔢 Prime Number Checker banao.
3. 🔁 Fibonacci Series generate karo.
4. 🔺 At least five patterns print karo.
5. 📦 List Analyser implement karo.
6. 🏢 Student Report Generator banao.
7. 🧠 Single and nested loops ka dry run karo.
8. ⚡ `break` and `continue` ke separate experiments karo.

**Don't just read the loops. Execute them, trace them, break them, debug them!** 😂

---

<div align="center">

# 🐍 NEXT CHAPTER — CHAPTER 08

# NESTED LOOPS, LOOP CONTROL & PRACTICAL LOGIC 🧩

### From Basic Repetition to Real Programming Logic! 🚀

Next chapter mein hum explore karenge:

- Advanced Nested Loop Execution.
- Complex Pattern Printing.
- Loop-Based Mathematical Problems.
- Number Manipulation.
- Searching Logic.
- Loop Optimisation.
- Dry Run Techniques.
- Practical Algorithm Design.

**Ab Python repeat karna jaanta hai. Next, hum usse complex problems solve karna sikhaayenge!** 🔥

💜 KEEP LEARNING. KEEP BUILDING. KEEP DEBUGGING. 💜

**WE ARE BUILDING ENGINEERS, NOT JUST CODE WRITERS!** 🚀

</div>
