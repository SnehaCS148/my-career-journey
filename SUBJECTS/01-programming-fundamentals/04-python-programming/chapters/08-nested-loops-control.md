<div align="center">

# 🐍 CHAPTER 08
# NESTED LOOPS, LOOP CONTROL & PRACTICAL LOGIC 🧩

### From Basic Repetition to Real Programming Logic! ⚡

![Python](https://img.shields.io/badge/Python-Programming-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Module](https://img.shields.io/badge/MODULE-04-9b7ede?style=for-the-badge)
![Chapter](https://img.shields.io/badge/CHAPTER-08-83b9a5?style=for-the-badge)
![Level](https://img.shields.io/badge/LEVEL-Beginner_to_Intermediate-2563eb?style=for-the-badge)

**Welcome back, Future Engineer!** 💜

*Writing loops is one skill. Designing correct and efficient loop-based algorithms is another.*

</div>

---

# 👋 01. WELCOME TO ADVANCED LOOP LOGIC!

OYYYY! 😂

Pichhle chapter mein humne ye seekha:

```python
for i in range(5):
    print(i)
```

Aur ye bhi:

```python
while condition:
    # Repeat operations
    pass
```

But real programming problems itne simple nahi hote.

Suppose tumhe ye pattern print karna hai:

```text
*
* *
* * *
* * * *
* * * * *
```

Ya ye:

```text
1
2 3
4 5 6
7 8 9 10
```

Ya phir 1 se 100 tak saare prime numbers find karne hain.

Yahan tumhe sirf loop nahi likhna.

Tumhe understand karna hoga:

- Outer loop kya control karega?
- Inner loop kitni baar execute hoga?
- Har iteration mein variable ki value kya hogi?
- Loop kab terminate hoga?
- Kya unnecessary iterations avoid ki ja sakti hain?

**Yahi programming logic hai, mere bhai!** 🧠🔥

---

# 🎯 02. LEARNING OBJECTIVES

Chapter complete karne ke baad tum:

- 🧩 Nested loops ka execution deeply understand kar paoge.
- 🔁 Multiple loop structures combine kar paoge.
- 🔢 Complex number and star patterns generate kar paoge.
- 🧮 Mathematical problems solve kar paoge.
- 🔍 Factors and prime numbers calculate kar paoge.
- 🔄 Number reversal and palindrome logic implement kar paoge.
- 🛑 `break`, `continue` and loop `else` use kar paoge.
- ⚡ Unnecessary iterations optimise kar paoge.
- 📊 Basic time-complexity analysis kar paoge.
- 🧪 Dry run aur debugging confidently perform kar paoge.
- 🏗️ Real-world loop-based processing systems design kar paoge.

### 🏆 Engineering Mission

Hum simple repetition se aage badhkar **algorithmic thinking** develop karenge.

---

# 🧠 PART 01 — REVISION: LOOP EXECUTION

Before going advanced, ek quick revision.

## 1.1 What Is a Loop?

A loop repeatedly executes a block of statements.

Python provides two primary loop statements:

| Loop | Description |
|---|---|
| `for` | Iterates over an iterable |
| `while` | Repeats while a condition is truthy |

Example:

```python
for i in range(1, 6):
    print(i)
```

Output:

```text
1
2
3
4
5
```

And:

```python
i = 1

while i <= 5:
    print(i)
    i += 1
```

Output:

```text
1
2
3
4
5
```

Both programs generate the same output using different loop structures.

## 1.2 Important Loop-Control Statements

| Statement | Purpose |
|---|---|
| `break` | Terminates the nearest enclosing loop |
| `continue` | Skips the remaining statements in the current iteration |
| `pass` | Performs no operation |
| `else` | Executes after normal loop completion |

In this chapter, we'll use these concepts to design more complex programs.

---

# 🧩 PART 02 — NESTED LOOPS DEEP DIVE

## 2.1 What Is a Nested Loop?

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

### 🧠 Understand the Execution

Outer loop:

```python
for i in range(3):
```

Inner loop:

```python
for j in range(2):
```

For every iteration of the outer loop, the inner loop completes all its iterations.

Let's trace it.

| Outer `i` | Inner `j` | Output |
|---:|---:|---|
| 0 | 0 | 0 0 |
| 0 | 1 | 0 1 |
| 1 | 0 | 1 0 |
| 1 | 1 | 1 1 |
| 2 | 0 | 2 0 |
| 2 | 1 | 2 1 |

Total inner executions:

\[
3 \times 2 = 6
\]

### 🎨 Flowchart

```mermaid
flowchart TD
    A(["Start"])
    B["Initialize Outer Loop"]
    C{"More Outer Iterations?"}
    D["Initialize Inner Loop"]
    E{"More Inner Iterations?"}
    F["Execute Inner Body"]
    G["Update Inner Variable"]
    H["Update Outer Variable"]
    I(["End"])

    A --> B
    B --> C
    C -->|Yes| D
    C -->|No| I
    D --> E
    E -->|Yes| F
    F --> G
    G --> E
    E -->|No| H
    H --> C
```

### 💡 Golden Rule

**The inner loop starts again from its initial state for every new outer-loop iteration.**

Ye concept crystal clear hona chahiye!

---

## 2.2 Three-Level Nested Loops

Nested loops can contain more than two levels.

Example:

```python
for i in range(2):

    for j in range(2):

        for k in range(2):
            print(i, j, k)
```

Output:

```text
0 0 0
0 0 1
0 1 0
0 1 1
1 0 0
1 0 1
1 1 0
1 1 1
```

Total executions:

\[
2 \times 2 \times 2 = 8
\]

### 🏢 Real-World Interpretation

Imagine an online shopping platform:

- Outer loop: Customers.
- Middle loop: Orders of each customer.
- Inner loop: Products in each order.

Simplified structure:

```python
customers = [
    [
        ["Laptop", "Mouse"],
        ["Keyboard"]
    ],
    [
        ["Phone", "Charger"]
    ]
]

for customer_orders in customers:

    for order in customer_orders:

        for product in order:
            print(product)
```

Output:

```text
Laptop
Mouse
Keyboard
Phone
Charger
```

Nested loops are useful when working with hierarchical data.

---

# 🔢 PART 03 — PATTERN PRINTING MASTERCLASS

Bhai, ab woh topic jahan programming logic ki asli practice hoti hai! 😂🔥

Pattern printing is not about memorising code.

It is about identifying relationships between rows, columns and printed values.

## 3.1 Understand the Three Components

Most basic patterns involve:

1. Outer loop → Controls rows.
2. Inner loop → Controls columns or repeated elements.
3. Print statement → Controls what appears.

Example:

```python
for i in range(3):

    for j in range(4):
        print("*", end=" ")

    print()
```

Output:

```text
* * * *
* * * *
* * * *
```

Here:

- Outer loop executes 3 times.
- Inner loop executes 4 times per row.
- `end=" "` keeps output on the same line.
- `print()` moves to the next line.

---

## 3.2 Pattern 01 — Solid Square

Target:

```text
* * * *
* * * *
* * * *
* * * *
```

Code:

```python
for i in range(4):

    for j in range(4):
        print("*", end=" ")

    print()
```

### Logic

| Row | Stars |
|---|---:|
| 1 | 4 |
| 2 | 4 |
| 3 | 4 |
| 4 | 4 |

Both loops have fixed iteration counts.

---

## 3.3 Pattern 02 — Right-Angled Triangle

Target:

```text
*
* *
* * *
* * * *
* * * * *
```

Code:

```python
for i in range(1, 6):

    for j in range(i):
        print("*", end=" ")

    print()
```

### Understand the Relationship

| Row `i` | Inner Iterations | Stars |
|---:|---:|---|
| 1 | 1 | * |
| 2 | 2 | * * |
| 3 | 3 | * * * |
| 4 | 4 | * * * * |
| 5 | 5 | * * * * * |

Inner loop depends on the outer-loop variable.

**That's the secret!** 🧠

---

## 3.4 Pattern 03 — Inverted Triangle

Target:

```text
* * * * *
* * * *
* * *
* *
*
```

Code:

```python
for i in range(5, 0, -1):

    for j in range(i):
        print("*", end=" ")

    print()
```

Here, the number of stars decreases with every row.

---

## 3.5 Pattern 04 — Increasing Number Triangle

Target:

```text
1
1 2
1 2 3
1 2 3 4
1 2 3 4 5
```

Code:

```python
for i in range(1, 6):

    for j in range(1, i + 1):
        print(j, end=" ")

    print()
```

The inner variable `j` determines the number printed.

---

## 3.6 Pattern 05 — Repeated Row Numbers

Target:

```text
1
2 2
3 3 3
4 4 4 4
5 5 5 5 5
```

Code:

```python
for i in range(1, 6):

    for j in range(i):
        print(i, end=" ")

    print()
```

Observe:

- `i` controls the row number.
- `j` controls how many times the row number is printed.

---

## 3.7 Pattern 06 — Continuous Number Triangle

Target:

```text
1
2 3
4 5 6
7 8 9 10
```

Code:

```python
number = 1

for i in range(1, 5):

    for j in range(i):
        print(number, end=" ")
        number += 1

    print()
```

### 🧠 Important Logic

Notice that `number` is initialized outside both loops.

It continues increasing across rows.

If we initialized it inside the outer loop, the sequence would restart for every row.

This is an excellent example of variable scope within loop execution.

---

## 3.8 Pattern 07 — Pyramid

Target:

```text
    *
   * *
  * * *
 * * * *
* * * * *
```

Code:

```python
rows = 5

for i in range(1, rows + 1):

    for space in range(rows - i):
        print(" ", end="")

    for star in range(i):
        print("* ", end="")

    print()
```

### Logic

Each row contains:

- Leading spaces.
- Stars.

| Row | Spaces | Stars |
|---:|---:|---:|
| 1 | 4 | 1 |
| 2 | 3 | 2 |
| 3 | 2 | 3 |
| 4 | 1 | 4 |
| 5 | 0 | 5 |

Two inner loops perform different tasks.

---

## 3.9 Pattern 08 — Hollow Square

Target:

```text
* * * * *
*       *
*       *
*       *
* * * * *
```

Code:

```python
size = 5

for i in range(size):

    for j in range(size):

        if i == 0 or i == size - 1 or j == 0 or j == size - 1:
            print("*", end=" ")

        else:
            print(" ", end=" ")

    print()
```

### 🧠 Logic

Print a star when:

- It is the first row.
- It is the last row.
- It is the first column.
- It is the last column.

Otherwise, print a blank space.

This combines nested loops and conditional statements.

---

## 3.10 Pattern Design Strategy

Whenever you see a pattern, follow this procedure:

**Step 1:** Count the rows.

**Step 2:** Observe the number of elements in every row.

**Step 3:** Identify whether spaces are required.

**Step 4:** Find the mathematical relationship between row number and elements.

**Step 5:** Translate that relationship into loop boundaries.

**Step 6:** Dry run at least the first three rows.

### 💡 Engineering Principle

Do not memorise pattern programs.

Understand the relationship between the variables.

That is what makes you capable of solving new patterns independently.

---

# 🧮 PART 04 — MATHEMATICAL PROBLEM SOLVING USING LOOPS

Ab pattern printing se aage badhte hain.

Loops are extremely useful for mathematical algorithms.

## 4.1 Sum of Natural Numbers

Problem:

Calculate the sum of the first `n` natural numbers.

For example:

\[
1+2+3+4+5=15
\]

### Loop-Based Solution

```python
n = 5
total = 0

for i in range(1, n + 1):
    total += i

print("Sum:", total)
```

Output:

```text
Sum: 15
```

### Mathematical Formula

\[
S = \frac{n(n+1)}{2}
\]

Alternative implementation:

```python
n = 5

total = n * (n + 1) // 2

print(total)
```

Both produce the same result.

### Complexity Comparison

| Approach | Time Complexity |
|---|---|
| Loop | \(O(n)\) |
| Formula | \(O(1)\) |

**Engineering lesson:** Sometimes mathematical insight can eliminate unnecessary iteration.

---

## 4.2 Factorial of a Number

Factorial is the product of all positive integers from 1 to `n`.

\[
n! = n \times (n-1) \times \cdots \times 1
\]

Example:

\[
5! = 5 \times 4 \times 3 \times 2 \times 1 = 120
\]

Remember:

\[
0! = 1
\]

### Implementation

```python
n = 5
factorial = 1

if n < 0:
    print("Factorial is not defined for negative integers")

else:

    for i in range(1, n + 1):
        factorial *= i

    print("Factorial:", factorial)
```

Output:

```text
Factorial: 120
```

### Dry Run

| Iteration | `i` | Factorial |
|---|---:|---:|
| Initial | — | 1 |
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 3 | 6 |
| 4 | 4 | 24 |
| 5 | 5 | 120 |

Time complexity:

\[
O(n)
\]

---

## 4.3 Multiplication Table

```python
number = 7

for i in range(1, 11):
    print(f"{number} x {i} = {number * i}")
```

Output:

```text
7 x 1 = 7
7 x 2 = 14
7 x 3 = 21
7 x 4 = 28
7 x 5 = 35
7 x 6 = 42
7 x 7 = 49
7 x 8 = 56
7 x 9 = 63
7 x 10 = 70
```

---

## 4.4 Sum of Digits

Problem:

Given:

```text
number = 1234
```

Calculate:

\[
1+2+3+4=10
\]

### Mathematical Operations

To extract the last digit:

\[
digit = number \bmod 10
\]

To remove the last digit:

\[
number = number // 10
\]

### Implementation

```python
number = 1234
total = 0

while number > 0:

    digit = number % 10
    total += digit

    number //= 10

print("Sum of digits:", total)
```

Output:

```text
Sum of digits: 10
```

### Dry Run

| Number | Extracted Digit | Total |
|---:|---:|---:|
| 1234 | 4 | 4 |
| 123 | 3 | 7 |
| 12 | 2 | 9 |
| 1 | 1 | 10 |
| 0 | — | 10 |

For a robust version, handle negative input using its absolute value.

```python
number = -1234
number = abs(number)
total = 0

while number > 0:
    total += number % 10
    number //= 10

print(total)
```

---

## 4.5 Reverse a Number

Example:

```text
Original: 12345
Reversed: 54321
```

### Implementation

```python
number = 12345
reverse = 0

while number > 0:

    digit = number % 10
    reverse = reverse * 10 + digit

    number //= 10

print("Reversed:", reverse)
```

Output:

```text
Reversed: 54321
```

### Understand the Formula

Suppose current reverse is 54 and next digit is 3.

\[
54 \times 10 + 3 = 543
\]

This shifts existing digits left and appends the extracted digit.

**Important:** Integer reversal removes leading zeros. If leading zeros matter, use string processing instead.

---

## 4.6 Palindrome Number

A palindrome number reads the same forward and backward.

Examples:

- 121 → Palindrome.
- 1331 → Palindrome.
- 123 → Not a palindrome.

### Implementation

```python
number = 121

original = number
reverse = 0

while number > 0:

    digit = number % 10
    reverse = reverse * 10 + digit

    number //= 10

if original == reverse:
    print("Palindrome")

else:
    print("Not a palindrome")
```

Output:

```text
Palindrome
```

### Important Edge Cases

- Zero is a palindrome.
- Negative integers are generally not considered palindromes in the usual decimal representation.
- Leading zeros are not preserved by integer representation.

---

# 🔍 PART 05 — FACTORS AND PRIME NUMBERS

Ab DSA foundation ki taraf badhte hain! 🚀

## 5.1 What Are Factors?

A factor of an integer is a positive integer that divides it without leaving a remainder.

Example:

Factors of 12:

\[
1,2,3,4,6,12
\]

### Implementation

```python
number = 12

for i in range(1, number + 1):

    if number % i == 0:
        print(i)
```

Output:

```text
1
2
3
4
6
12
```

Time complexity:

\[
O(n)
\]

---

## 5.2 What Is a Prime Number?

A prime number is an integer greater than 1 with exactly two positive divisors:

1. One.
2. The number itself.

Examples:

```text
2, 3, 5, 7, 11, 13, 17
```

Non-prime examples:

```text
1, 4, 6, 8, 9, 10
```

Remember:

**1 is neither prime nor composite.**

### Basic Prime Checker

```python
number = 17
is_prime = True

if number <= 1:
    is_prime = False

else:

    for i in range(2, number):

        if number % i == 0:
            is_prime = False
            break

if is_prime:
    print("Prime")

else:
    print("Not Prime")
```

Output:

```text
Prime
```

### Step-by-Step

For 17:

- 17 % 2 → Not divisible.
- 17 % 3 → Not divisible.
- 17 % 4 → Not divisible.
- Continue checking until 16.
- No divisor found.
- Therefore, 17 is prime.

But wait...

Kya humein 17 ke saare possible divisors check karne ki zarurat hai?

Not necessarily!

---

## 5.3 Optimised Prime Checker

Important mathematical observation:

If a number `n` has a divisor greater than its square root, it must also have a corresponding divisor smaller than its square root.

Therefore, checking divisors only up to:

\[
\sqrt{n}
\]

is sufficient.

### Implementation

```python
number = 17
is_prime = True

if number <= 1:
    is_prime = False

else:

    for i in range(2, int(number ** 0.5) + 1):

        if number % i == 0:
            is_prime = False
            break

if is_prime:
    print("Prime")

else:
    print("Not Prime")
```

### Complexity

Basic approach:

\[
O(n)
\]

Optimised approach:

\[
O(\sqrt{n})
\]

### 🏆 Engineering Lesson

A correct algorithm is important.

An efficient correct algorithm is even better when input size grows.

---

## 5.4 Print Prime Numbers in a Range

```python
start = 1
end = 50

for number in range(start, end + 1):

    if number <= 1:
        continue

    is_prime = True

    for divisor in range(2, int(number ** 0.5) + 1):

        if number % divisor == 0:
            is_prime = False
            break

    if is_prime:
        print(number)
```

Output:

```text
2
3
5
7
11
13
17
19
23
29
31
37
41
43
47
```

This uses nested iteration:

- Outer loop checks each number.
- Inner loop checks possible divisors.

The optimisation reduces unnecessary divisor checks.

---

# 🔁 PART 06 — FIBONACCI SERIES

Another classic programming problem!

## 6.1 What Is the Fibonacci Series?

A Fibonacci sequence is a sequence in which each term is the sum of the two preceding terms.

Starting with:

\[
0,1
\]

The sequence becomes:

\[
0,1,1,2,3,5,8,13,21,\ldots
\]

Mathematical recurrence:

\[
F(n)=F(n-1)+F(n-2)
\]

### Iterative Implementation

```python
n = 10

a = 0
b = 1

for i in range(n):

    print(a, end=" ")

    a, b = b, a + b
```

Output:

```text
0 1 1 2 3 5 8 13 21 34
```

### Understand Multiple Assignment

```python
a, b = b, a + b
```

Python evaluates the right-hand side before assigning the values.

This updates both variables simultaneously from the old values.

### Complexity

For generating `n` terms:

\[
O(n)
\]

The algorithm uses constant extra space:

\[
O(1)
\]

excluding output storage.

---

# 🛑 PART 07 — ADVANCED LOOP CONTROL

Ab loop control ko thoda aur deeply samajhte hain.

## 7.1 break in Nested Loops

Remember:

`break` terminates only the nearest enclosing loop.

Example:

```python
for i in range(3):

    for j in range(3):

        if j == 1:
            break

        print(i, j)
```

Output:

```text
0 0
1 0
2 0
```

The inner loop terminates when `j == 1`.

But the outer loop continues.

### Important

Python does not provide a built-in labelled `break` for directly terminating multiple nested loops.

If you need to exit multiple levels, common approaches include:

- A flag variable.
- A function with `return`.
- A suitable restructuring of the algorithm.

Example using a flag:

```python
found = False

for i in range(3):

    for j in range(3):

        if i == 1 and j == 1:
            found = True
            break

    if found:
        break

print("Search completed")
```

---

## 7.2 continue in Nested Loops

`continue` also affects the nearest enclosing loop.

Example:

```python
for i in range(3):

    for j in range(3):

        if j == 1:
            continue

        print(i, j)
```

Output:

```text
0 0
0 2
1 0
1 2
2 0
2 2
```

For every outer iteration, the inner loop skips `j == 1`.

---

## 7.3 Loop else in Search Problems

Example:

```python
numbers = [10, 20, 30, 40]
target = 50

for number in numbers:

    if number == target:
        print("Found")
        break

else:
    print("Not found")
```

Output:

```text
Not found
```

The `else` block executes because the loop completes without `break`.

### Important Distinction

The loop's `else` clause is not the same as an `if-else` statement.

It is associated with normal loop completion.

---

# 🧠 PART 08 — LOOP INVARIANTS AND DRY RUN TECHNIQUES

Now we enter a more serious programming concept.

## 8.1 What Is a Dry Run?

A dry run is the manual tracing of a program's execution without actually running it.

It helps us understand:

- Variable updates.
- Condition evaluation.
- Iteration count.
- Output sequence.
- Termination.

Example:

```python
total = 0

for i in range(1, 4):
    total += i

print(total)
```

Dry run:

| Iteration | `i` | `total` Before | `total` After |
|---|---:|---:|---:|
| 1 | 1 | 0 | 1 |
| 2 | 2 | 1 | 3 |
| 3 | 3 | 3 | 6 |

Output:

```text
6
```

### Why Is Dry Running Important?

Imagine an algorithm produces an incorrect result.

Instead of randomly changing the code, trace the variables and find exactly where the logic becomes incorrect.

This is systematic debugging.

---

## 8.2 What Is a Loop Invariant?

A loop invariant is a property that remains true at a particular point in every iteration of a loop.

Consider:

```python
total = 0

for i in range(1, 6):
    total += i
```

A useful invariant is:

After processing the first `k` values, `total` equals the sum of integers from 1 through `k`.

\[
total = 1+2+\cdots+k
\]

### Why Does This Matter?

Loop invariants help engineers reason about algorithm correctness.

They are especially useful in:

- Searching algorithms.
- Sorting algorithms.
- Mathematical algorithms.
- Data structure operations.
- Formal program verification.

You do not need to formally prove every beginner program, but understanding the concept builds strong algorithmic thinking.

---

# ⚡ PART 09 — LOOP OPTIMISATION

Writing a loop that works is one thing.

Writing a loop that avoids unnecessary work is another.

## 9.1 Avoid Unnecessary Iterations

Consider this prime-checking logic:

```python
number = 100

for i in range(2, number):

    if number % i == 0:
        print("Not Prime")
        break
```

This checks divisors from 2 through 99, even though the number can be rejected much earlier.

An optimised approach:

```python
number = 100

for i in range(2, int(number ** 0.5) + 1):

    if number % i == 0:
        print("Not Prime")
        break
```

The second approach performs fewer checks.

---

## 9.2 Avoid Repeating Expensive Calculations

Consider:

```python
for i in range(len(items)):
    print(items[i])
```

This is fine.

But when an operation repeatedly calculates the same value unnecessarily, consider computing it once outside the loop.

General principle:

```python
# Calculate reusable information once

for item in items:
    # Use the calculated information
    pass
```

Whether this improves performance depends on the operation and context. Measure before optimising production code.

---

## 9.3 Use the Right Built-in Function

Suppose you need the sum of a list.

Manual implementation:

```python
numbers = [10, 20, 30, 40]

total = 0

for number in numbers:
    total += number

print(total)
```

Built-in alternative:

```python
numbers = [10, 20, 30, 40]

print(sum(numbers))
```

Both calculate the sum.

Built-ins are often more concise and can be implemented efficiently.

### Useful Built-ins

| Function | Purpose |
|---|---|
| `sum()` | Calculate sum |
| `min()` | Find minimum |
| `max()` | Find maximum |
| `any()` | Check whether at least one element is truthy |
| `all()` | Check whether every element is truthy |
| `enumerate()` | Produce index-item pairs |
| `zip()` | Combine corresponding iterable elements |
| `sorted()` | Return a sorted list |

**Don't confuse learning loops with avoiding built-ins.** Both are important. First understand the algorithm, then select the appropriate tool.

---

# 📊 PART 10 — BASIC TIME COMPLEXITY OF LOOP STRUCTURES

Ab ek important connection with Data Structures and Algorithms!

Time complexity describes how the amount of work performed by an algorithm grows as input size increases.

## 10.1 Single Loop

```python
for i in range(n):
    print(i)
```

Iterations:

\[
n
\]

Complexity:

\[
O(n)
\]

## 10.2 Two Nested Loops

```python
for i in range(n):

    for j in range(n):
        print(i, j)
```

Iterations:

\[
n^2
\]

Complexity:

\[
O(n^2)
\]

## 10.3 Three Nested Loops

```python
for i in range(n):

    for j in range(n):

        for k in range(n):
            print(i, j, k)
```

Iterations:

\[
n^3
\]

Complexity:

\[
O(n^3)
\]

## 10.4 Consecutive Loops

```python
for i in range(n):
    print(i)

for j in range(n):
    print(j)
```

Total operations:

\[
n+n=2n
\]

Ignoring constant factors:

\[
O(n)
\]

### Comparison Table

| Structure | Complexity |
|---|---|
| One loop | \(O(n)\) |
| Two independent loops | \(O(n)\) |
| Two nested loops | \(O(n^2)\) |
| Three nested loops | \(O(n^3)\) |
| Loop halving input each time | \(O(\log n)\) |

### Important Warning

Not every nested loop has \(O(n^2)\) complexity.

Consider:

```python
for i in range(n):

    for j in range(5):
        print(i, j)
```

The inner loop always executes five times.

Total work:

\[
5n
\]

Complexity:

\[
O(n)
\]

**Always analyse actual iteration counts, not merely the number of loops.**

---

# 🏢 PART 11 — INDUSTRY REALITY CHECK

## 🔥 ENGINEERING SIMULATION: THE SLOW INVENTORY CHECKER

Imagine tum ek e-commerce backend team mein developer ho.

A warehouse application contains a list of products and their stock quantities.

Requirement:

> Find every product whose stock is below the reorder threshold.

### STEP 1 — Input Data

```python
products = [
    {"name": "Laptop", "stock": 12},
    {"name": "Mouse", "stock": 3},
    {"name": "Keyboard", "stock": 7},
    {"name": "Monitor", "stock": 2}
]

threshold = 5
```

### STEP 2 — Implement the Logic

```python
for product in products:

    if product["stock"] < threshold:
        print(product["name"], "needs restocking")
```

Output:

```text
Mouse needs restocking
Monitor needs restocking
```

### STEP 3 — Root-Cause Analysis of a Hypothetical Bug

Suppose a developer writes:

```python
for product in products:

    if product["stock"] > threshold:
        print(product["name"], "needs restocking")
```

The condition is reversed!

Products with sufficient stock are incorrectly selected.

This is a logical defect, not a syntax error.

### STEP 4 — Add a Reusable Function

```python
def find_low_stock_products(products, threshold):

    low_stock = []

    for product in products:

        if product["stock"] < threshold:
            low_stock.append(product)

    return low_stock
```

Usage:

```python
result = find_low_stock_products(products, 5)

for product in result:
    print(product["name"])
```

### STEP 5 — Test Edge Cases

| Scenario | Expected Behaviour |
|---|---|
| Stock below threshold | Include product |
| Stock equal to threshold | Do not include |
| Stock above threshold | Do not include |
| Empty product list | Return empty result |
| Threshold zero | Follow the explicitly defined business rule |

### STEP 6 — Engineering Considerations

A real inventory system may also need:

- Input validation.
- Database queries.
- Pagination.
- Concurrent stock updates.
- Transaction safety.
- Logging.
- Unit tests.

A simple Python loop demonstrates the decision logic, but production inventory systems require additional architectural controls.

### 🏆 ENGINEERING LESSON

The algorithm must reflect the actual business requirement.

Even one incorrect comparison operator can produce incorrect operational decisions.

> ⚠️ This is a hypothetical engineering simulation, not a documented incident from a specific company.

---

# 🧪 PART 12 — PRACTICAL LABORATORY

Enough theory, mere bhai! 😂🔥

Ab practical engineering tasks.

## 🧪 LAB 01 — PATTERN GENERATOR

Create a program that prints:

- Solid square.
- Right triangle.
- Inverted triangle.
- Number triangle.
- Pyramid.
- Hollow square.

**Goal:** Understand row-column relationships.

## 🧪 LAB 02 — PRIME NUMBER RANGE

Accept two integers and print all prime numbers in that interval.

Handle:

- Negative starting values.
- Values below 2.
- Reversed input ranges.

## 🧪 LAB 03 — NUMBER PROPERTY ANALYSER

Accept an integer and calculate:

- Number of digits.
- Sum of digits.
- Reverse.
- Whether it is a palindrome.

## 🧪 LAB 04 — FACTOR FINDER

Accept an integer and display all its positive factors.

Then calculate the total number of factors.

## 🧪 LAB 05 — FIBONACCI GENERATOR

Generate the first `n` Fibonacci numbers.

Validate `n` before execution.

## 🧪 LAB 06 — PRIME NUMBER COUNTER

Count how many prime numbers exist between 1 and 1000.

## 🧪 LAB 07 — STUDENT PERFORMANCE ANALYSER

Given a list of marks:

- Calculate total.
- Calculate average.
- Find highest marks.
- Find lowest marks.
- Count passing students.
- Count failing students.

## 🧪 LAB 08 — TRANSACTION ANALYSER

Given a list of transactions:

- Calculate total value.
- Find maximum transaction.
- Find minimum transaction.
- Count transactions above a threshold.
- Ignore invalid records according to a defined validation rule.

## 🧪 LAB 09 — INVENTORY MONITOR

Given product names and stock:

- Find low-stock products.
- Count available products.
- Identify out-of-stock products.
- Generate a report.

## 🧪 LAB 10 — MINI PATTERN CHALLENGE

Generate this pattern:

```text
1
2 2
3 3 3
4 4 4 4
5 5 5 5 5
```

Then modify it to print:

```text
1
2 3
4 5 6
7 8 9 10
```

## 🧪 LAB 11 — MATRIX DISPLAY

Given:

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]
```

Print each element using nested loops.

## 🧪 LAB 12 — MATRIX ROW SUM

Calculate the sum of every row.

Expected:

```text
Row 1: 6
Row 2: 15
Row 3: 24
```

---

# 🎓 PART 13 — AKTU EXAMINATION PREPARATION

Ab university exam mode ON! 📚🔥

## Important Short-Answer Questions

### Q1. What is a nested loop?

A nested loop is a loop placed inside another loop.

### Q2. What is pattern printing?

Pattern printing is the generation of structured output using loops and conditional statements.

### Q3. What is a loop invariant?

A loop invariant is a property that remains true at a specified point during every iteration.

### Q4. What is a dry run?

A dry run is the manual tracing of program execution.

### Q5. What is the time complexity of two nested loops?

If both loops execute `n` times, the complexity is \(O(n^2)\).

### Q6. What is a prime number?

A prime number is an integer greater than 1 having exactly two positive divisors.

### Q7. What is factorial?

The factorial of a non-negative integer is the product of all positive integers up to that integer, with \(0!=1\).

### Q8. Why is loop optimisation required?

Loop optimisation reduces unnecessary work and can improve execution efficiency.

---

## Important Long-Answer Questions

1. Explain nested loops with syntax and flowchart.
2. Write a program to print a right-angled triangle using nested loops.
3. Explain different types of pattern printing.
4. Write a program to generate the Fibonacci series.
5. Write a program to calculate factorial.
6. Write a program to check whether a number is prime.
7. Explain the concept of loop invariants.
8. Explain dry run techniques with an example.
9. Explain the time complexity of nested loops.
10. Write a program to reverse a number.
11. Write a program to check whether a number is a palindrome.
12. Explain loop optimisation techniques.

### 🎯 AKTU Answer-Writing Strategy

For a programming question:

1. Write the problem definition.
2. Explain the algorithm.
3. Write pseudocode if appropriate.
4. Draw a flowchart when required.
5. Write the Python implementation.
6. Show sample input and output.
7. Explain the important logic.

For pattern questions, include the row-wise execution logic.

---

# 🧠 PART 14 — TECHNICAL INTERVIEW QUESTIONS

Let's test your conceptual clarity! 😎

### Q1. What is the difference between nested and sequential loops?

Nested loops execute one loop inside another. Sequential loops execute one after another.

### Q2. Does break terminate all nested loops?

No. It terminates only the nearest enclosing loop.

### Q3. Why is the inner loop restarted for each outer iteration?

Because execution enters the inner loop again whenever the outer loop begins a new iteration.

### Q4. What is the complexity of two independent loops?

If each executes `n` times, their combined complexity is \(O(n)\).

### Q5. Why can a prime number be checked up to its square root?

Any non-trivial factor pair must contain at least one factor less than or equal to the square root.

### Q6. What is a loop invariant?

A property maintained at a specified point during each iteration.

### Q7. Why should we avoid unnecessary iterations?

They increase computational work and may reduce performance as input grows.

### Q8. What is the difference between algorithm correctness and efficiency?

Correctness means the algorithm produces the required result. Efficiency describes the resources it uses, such as time and memory.

### Q9. Can a nested loop have linear complexity?

Yes. For example, an outer loop of `n` iterations and a fixed inner loop of 5 iterations gives \(O(5n)=O(n)\).

### Q10. What is the purpose of dry running?

To manually trace execution and detect logical errors.

---

# 🧠 PART 15 — CHAPTER ASSESSMENT

Time to test your understanding! 😂🔥

## SECTION A — MULTIPLE CHOICE QUESTIONS

**1. What is a nested loop?**

A. A loop without a condition.

B. A loop inside another loop.

C. A loop that executes once.

D. A loop that always terminates.

**2. What is the output?**

```python
for i in range(2):
    for j in range(2):
        print(i, j)
```

A. 2 outputs.

B. 3 outputs.

C. 4 outputs.

D. 5 outputs.

**3. Which number is neither prime nor composite?**

A. 2

B. 3

C. 1

D. 5

**4. What is the factorial of zero?**

A. 0

B. 1

C. Undefined

D. -1

**5. What is the time complexity of two independent loops, each executing n times?**

A. \(O(n^2)\)

B. \(O(n)\)

C. \(O(\log n)\)

D. \(O(1)\)

**6. Which operation extracts the last digit of a positive integer?**

A. `number / 10`

B. `number % 10`

C. `number * 10`

D. `number + 10`

**7. What is the purpose of a dry run?**

A. Compile the program.

B. Manually trace execution.

C. Delete variables.

D. Increase memory.

**8. What is the optimised divisor-checking limit for prime testing?**

A. n

B. n/2

C. √n

D. n²

**9. What does break do inside an inner loop?**

A. Terminates every loop.

B. Terminates the nearest enclosing loop.

C. Skips only one statement.

D. Restarts the loop.

**10. What is a loop invariant?**

A. A property maintained during iterations.

B. A Python package.

C. A type of function.

D. A syntax error.

---

## SECTION B — CODING CHALLENGES

### Challenge 01 — Advanced Pattern Generator

Generate a pyramid and hollow square using nested loops.

### Challenge 02 — Prime Range Finder

Find all prime numbers between two user-provided integers.

### Challenge 03 — Armstrong Number Checker

An Armstrong number is a number equal to the sum of its digits, each raised to the power of the number of digits.

Example:

\[
153=1^3+5^3+3^3
\]

Implement the checker.

### Challenge 04 — Strong Number Checker

A Strong number is equal to the sum of the factorials of its digits.

Example:

\[
145=1!+4!+5!=145
\]

Implement the checker.

### Challenge 05 — Number Property Report

For a given integer, generate:

- Digit count.
- Digit sum.
- Reverse.
- Palindrome status.
- Prime status, where applicable.

### Challenge 06 — Matrix Row and Column Sum

Given a matrix, calculate each row sum and column sum using nested loops.

### Challenge 07 — Inventory Monitoring System

Generate a stock report for products below a specified threshold.

---

# 🏆 PART 16 — CHAPTER MASTERY CHECKLIST

| Skill | Completion |
|---|---|
| 🧩 Nested loop execution | ☐ |
| 🔺 Pattern printing | ☐ |
| 🔢 Number triangle | ☐ |
| 🔺 Pyramid and hollow square | ☐ |
| 🧮 Factorial calculation | ☐ |
| 🔄 Number reversal | ☐ |
| 🔍 Factor calculation | ☐ |
| 🧠 Prime checking | ☐ |
| 🔁 Fibonacci generation | ☐ |
| ⚡ Loop optimisation | ☐ |
| 📊 Complexity analysis | ☐ |
| 🧪 Dry run techniques | ☐ |
| 🏢 Practical engineering simulation | ☐ |

### Completion Standard

Chapter complete tab mark karna jab tum:

- Nested loops independently design kar sako.
- New patterns ka logic derive kar sako.
- Mathematical problems solve kar sako.
- Prime checker optimise kar sako.
- Nested loop execution trace kar sako.
- Loop complexity analyse kar sako.
- Edge cases identify kar sako.
- Practical data-processing programs build kar sako.

---

# 🔗 PART 17 — OFFICIAL LEARNING RESOURCES

| Resource | Link |
|---|---|
| 🐍 Python Control Flow | https://docs.python.org/3/tutorial/controlflow.html |
| 🔢 Python Built-in Functions | https://docs.python.org/3/library/functions.html |
| 🧮 Python Numeric Types | https://docs.python.org/3/library/stdtypes.html#numeric-types-int-float-complex |
| 🧠 Python Expressions | https://docs.python.org/3/reference/expressions.html |

---

# 💜 FINAL THOUGHTS — FROM LOOPS TO ALGORITHMIC THINKING!

OYYYY MERE BHAI! 😂🔥

Aaj ka chapter sirf nested loops ka chapter nahi tha.

Humne programming logic ko ek level upar le jaane ki practice ki.

Beginning mein hum simple repetition kar rahe the:

```python
for i in range(5):
    print(i)
```

Ab hum:

- Complex patterns generate kar sakte hain.
- Mathematical problems solve kar sakte hain.
- Prime numbers efficiently check kar sakte hain.
- Number properties analyse kar sakte hain.
- Nested data process kar sakte hain.
- Algorithmic complexity understand kar sakte hain.
- Dry run se logical errors identify kar sakte hain.

Aur sabse important:

**We are learning to think before writing code.** 🧠

Ek baat yaad rakhna:

> A programmer asks, "How do I write this loop?"
>
> An engineer asks, "What is the most correct and efficient way to solve this problem?"

Yahi difference hai code likhne aur engineering karne mein. 💜

---

# 🚀 YOUR NEXT MISSION

Chapter 09 se pehle ye practical tasks complete karo:

1. 🔺 Five different patterns independently implement karo.
2. 🔢 Prime Number Generator banao.
3. 🧮 Factorial Calculator banao.
4. 🔄 Palindrome aur Armstrong Number Checker banao.
5. 🔢 Fibonacci Series generate karo.
6. 📊 Nested loops ki complexity calculate karo.
7. 🧠 Har program ka dry run banao.
8. 🏢 Inventory Monitoring System implement karo.

**Remember: Don't memorise the solution. Understand the logic behind it.** 🔥

---

<div align="center">

# 🐍 NEXT CHAPTER — CHAPTER 09

# STRINGS AND STRING PROCESSING 🔤

### From Character-Level Operations to Real Text Processing! 🚀

Next chapter mein hum explore karenge:

- String Creation.
- Indexing and Slicing.
- String Immutability.
- String Methods.
- String Formatting.
- Searching and Replacing.
- Text Processing.
- Practical String Algorithms.

**Ab Python repetitive tasks handle kar sakta hai. Next, hum usse text aur character data process karna sikhaayenge!** 💜

KEEP LEARNING. KEEP BUILDING. KEEP DEBUGGING. 🚀

**WE ARE BUILDING ENGINEERS, NOT JUST CODE WRITERS!**

</div>
