# Chapter 06 — Sequential Algorithms 🔢💻

> **Subject:** Programming Fundamentals & Multi-Language Foundations  
> **Module:** 02 — Algorithms, Pseudocode & Flowcharts  
> **Part:** 02 — Pseudocode Engineering  
> **Level:** Beginner → Engineering Foundation  
> **Estimated Time:** 3–4 Hours  
> **Prerequisites:** Introduction to Algorithms, Algorithm Design Foundations, Introduction to Pseudocode  
> **Next Chapter:** Decision-Based Pseudocode

---

# 1. Welcome Back, Algorithm Engineer!!! 😭🤝

BROOOOO!!! Ek baar apna previous chapter yaad karo!

Humne pseudocode mein aise instructions likhe the:

```text
BEGIN

    INPUT firstNumber
    INPUT secondNumber

    sum ← firstNumber + secondNumber

    OUTPUT sum

END
```

Ab ek question:

**Computer in instructions ko kis order mein execute karega?** 👀

Kya pehle `OUTPUT sum` execute hoga?

Ya `sum` calculate hoga?

Ya computer randomly koi bhi instruction choose kar lega? 💀

Obviously nahi!

Computer instructions ko defined execution order ke according process karta hai.

Is example mein:

1. First number input hoga.
2. Second number input hoga.
3. Dono numbers add honge.
4. Result display hoga.

Yahi concept hai **Sequential Execution** ka.

Aur jab kisi algorithm mein instructions ek ke baad ek execute hoti hain, bina kisi branching ya repetition ke, toh hum use sequential algorithm kehte hain.

# 2. Learning Outcomes 🎯

Chapter complete karne ke baad tum:

- Sequential algorithms define kar paoge.
- Sequential execution ka working mechanism samjhoge.
- Statement ordering ka importance explain kar paoge.
- Input, output aur assignment statements use kar paoge.
- Arithmetic expressions evaluate kar paoge.
- Operator precedence aur associativity apply kar paoge.
- Intermediate variables ka use samjhoge.
- Variable values ko execution ke during track kar paoge.
- Sequential algorithms ke dry runs perform kar paoge.
- Real-world problems ko sequential pseudocode mein convert kar paoge.
- Basic logical errors identify kar paoge.

Aur sabse important:

**Tum kisi sequential algorithm ko manually execute karke uska exact output predict kar paoge.** 🧠🔥

---

# 3. What Is Sequential Execution? 🔢

## Definition

**Sequential execution is the process of executing instructions one after another in a specified order, where each instruction is completed before the next instruction is executed.**

Simple Hinglish:

Computer ko instructions ki ek list di gayi hai.

Computer first instruction execute karega.

Uske baad second.

Phir third.

Aur aise hi sequence continue hoga.

### Real-Life Analogy: Morning Routine ☀️

Imagine tum subah college jaane ke liye ready ho rahe ho.

Your routine:

1. Wake up.
2. Brush your teeth.
3. Take a bath.
4. Get dressed.
5. Have breakfast.
6. Leave for college.

Kya tum normally breakfast karne ke baad uthoge? 😂

Nahi na!

Kuch activities ka order important hota hai.

Programming mein bhi exactly aisa hi hai.

```mermaid
flowchart TD
    A([Start]) --> B[Wake Up]
    B --> C[Brush Teeth]
    C --> D[Take Bath]
    D --> E[Get Dressed]
    E --> F[Have Breakfast]
    F --> G[Leave for College]
    G --> H([End])
```

Each step executes in sequence.

### One Important Observation 👀

Sequential execution does not mean that every instruction must be mathematically dependent on the previous instruction.

Some instructions may be independent.

However, the algorithm still defines an execution order.

---

# 4. Understanding the Three Fundamental Operations 🧱

Sequential algorithms commonly use three basic types of operations:

1. Input.
2. Processing.
3. Output.

Let's understand each one.

## 4.1 Input Operation 📥

Input means receiving data from an external source, such as a user, file, sensor or another system.

In pseudocode, we use:

```text
INPUT variableName
```

Example:

```text
INPUT age
INPUT marks
INPUT salary
```

Suppose the user enters:

```text
age = 20
marks = 85
salary = 25000
```

These values become available to the algorithm.

### Real-World Example

A banking application may accept:

- Account number.
- Deposit amount.
- Transaction reference.

A smartphone application may receive:

- Battery percentage.
- Temperature.
- Charging status.

A student management system may receive:

- Student name.
- Roll number.
- Marks.

Input provides the information required for processing.

## 4.2 Processing Operation ⚙️

Processing means performing operations on available data.

Examples:

```text
sum ← a + b
```

```text
area ← length * breadth
```

```text
average ← totalMarks / 5
```

Processing may include:

- Arithmetic calculations.
- Data transformation.
- Assignment.
- Formula evaluation.
- Intermediate calculations.

## 4.3 Output Operation 📤

Output means presenting the result.

In our pseudocode convention:

```text
OUTPUT variableName
```

Example:

```text
OUTPUT sum
OUTPUT average
OUTPUT "Calculation completed"
```

### Complete IPO Model

```mermaid
flowchart LR
    A[INPUT] --> B[PROCESSING]
    B --> C[OUTPUT]

    A1[Accept Data] -.-> A
    B1[Perform Operations] -.-> B
    C1[Display Result] -.-> C
```

BROOO!!! 😭

This is the same Input–Process–Output model we studied in Module 01.

Ab woh concept practical pseudocode mein use ho raha hai.

**Remember: Input provides data, processing transforms data, and output communicates the result.**

---

# 5. Anatomy of a Sequential Algorithm 🧠

Let's construct a simple sequential algorithm.

### Problem

Accept two numbers and calculate their sum.

### Pseudocode

```text
BEGIN

    INPUT firstNumber
    INPUT secondNumber

    sum ← firstNumber + secondNumber

    OUTPUT sum

END
```

Now let's divide it into parts.

| Statement | Category | Purpose |
|---|---|---|
| `BEGIN` | Boundary | Starts the algorithm |
| `INPUT firstNumber` | Input | Accepts first number |
| `INPUT secondNumber` | Input | Accepts second number |
| `sum ← firstNumber + secondNumber` | Processing | Calculates sum |
| `OUTPUT sum` | Output | Displays result |
| `END` | Boundary | Ends the algorithm |

### Visual Execution

```mermaid
flowchart TD
    A([BEGIN]) --> B[/INPUT firstNumber/]
    B --> C[/INPUT secondNumber/]
    C --> D[sum = firstNumber + secondNumber]
    D --> E[/OUTPUT sum/]
    E --> F([END])
```

Notice how every operation has a clear position.

Nothing is skipped.

Nothing is repeated.

Nothing is selected conditionally.

This is a basic sequential algorithm.

---

# 6. Statement Ordering — Order Matters! 🚨

Bhai, ab ek important concept.

**The order of statements can change the result of an algorithm.**

Let's understand with an example.

### Example A

```text
BEGIN

    a ← 10
    b ← 20

    sum ← a + b

    OUTPUT sum

END
```

Output:

```text
30
```

### Example B

```text
BEGIN

    sum ← a + b

    a ← 10
    b ← 20

    OUTPUT sum

END
```

Problem kya hai? 👀

The algorithm attempts to calculate `sum` before assigning values to `a` and `b`.

In our algorithm design convention, variables should have valid values before they are used.

So Example B is incorrectly ordered.

### Golden Rule 🏆

**A variable must receive an appropriate value before that value is used in a calculation.**

### Another Example

Consider:

```text
BEGIN

    x ← 5

    y ← x + 10

    z ← y * 2

    OUTPUT z

END
```

Execution:

1. `x` becomes 5.
2. `y` becomes 15.
3. `z` becomes 30.
4. Display 30.

Final output:

```text
30
```

### Your Turn! 😈

Predict the output:

```text
BEGIN

    a ← 4
    b ← a + 3
    c ← b * 2
    d ← c - 5

    OUTPUT d

END
```

PAUSE!!! Don't scroll immediately. 😂

Try solving it manually.

<details>
<summary>🔥 Reveal the answer</summary>

Let's execute step by step:

| Step | Statement | a | b | c | d |
|---|---|---:|---:|---:|---:|
| 1 | `a ← 4` | 4 | - | - | - |
| 2 | `b ← a + 3` | 4 | 7 | - | - |
| 3 | `c ← b * 2` | 4 | 7 | 14 | - |
| 4 | `d ← c - 5` | 4 | 7 | 14 | 9 |

Final output:

**9**

Bhai, agar correct tha toh virtual high-five!!! 🤝🔥

</details>

---

# 7. Assignment Operations — Variables Ki Value Kaise Change Hoti Hai? 🔄

This is one of the most important concepts in programming.

Assignment means storing a value in a variable.

We use:

```text
←
```

Example:

```text
marks ← 85
```

This means:

Store 85 in the variable `marks`.

## 7.1 Assignment with Expressions

```text
a ← 10
b ← 20

total ← a + b
```

The expression on the right-hand side is evaluated first.

Then its result is stored in the variable on the left-hand side.

\[
total = 10 + 20 = 30
\]

## 7.2 Updating an Existing Variable

Consider:

```text
count ← 5

count ← count + 1
```

Bhai, yahan ek interesting cheez hai! 😂

First:

```text
count = 5
```

Second:

```text
count ← count + 1
```

The old value of `count` is 5.

Therefore:

\[
count = 5 + 1 = 6
\]

Final value:

```text
count = 6
```

### Multiple Updates

```text
x ← 10

x ← x + 5

x ← x * 2

x ← x - 4
```

Let's trace:

| Step | Operation | Value of x |
|---|---|---:|
| 1 | `x ← 10` | 10 |
| 2 | `x ← x + 5` | 15 |
| 3 | `x ← x * 2` | 30 |
| 4 | `x ← x - 4` | 26 |

Final value:

**26**

### Important Concept: Old Value vs New Value

When an assignment is executed:

1. The expression is evaluated using the current values.
2. The result is calculated.
3. The destination variable is updated.

The old value of the destination variable is replaced.

### Senior's Warning ⚠️

Don't confuse mathematical equality with assignment.

```text
x ← x + 1
```

is a valid variable update.

It does not mean that x is mathematically equal to x + 1 at the same time.

---

# 8. Arithmetic Expressions and Operators 🧮

Now let's understand how calculations are represented and evaluated.

Arithmetic expressions combine variables, constants and operators.

## 8.1 Arithmetic Operators

| Operator | Meaning | Example | Result |
|---|---|---|---|
| `+` | Addition | `8 + 2` | 10 |
| `-` | Subtraction | `8 - 2` | 6 |
| `*` | Multiplication | `8 * 2` | 16 |
| `/` | Division | `8 / 2` | 4 |
| `MOD` | Remainder | `8 MOD 3` | 2 |

### Example

```text
BEGIN

    a ← 15
    b ← 4

    addition ← a + b
    subtraction ← a - b
    multiplication ← a * b
    division ← a / b
    remainder ← a MOD b

    OUTPUT addition
    OUTPUT subtraction
    OUTPUT multiplication
    OUTPUT division
    OUTPUT remainder

END
```

### Important Note About Division

In pseudocode, we should specify the intended numeric behaviour when precision matters.

For example:

\[
15/4 = 3.75
\]

But integer division in some programming languages may produce 3.

In actual C implementation, the result depends on operand types and conversion rules.

Pseudocode should communicate whether the intended result is:

- Real-number division.
- Integer division.
- Rounded division.

Never leave precision requirements ambiguous in a professional system.

---

# 9. Operator Precedence — Which Operation Happens First? 👀

BROOOOO!!! This topic is EXTREMELY IMPORTANT. 😭🔥

Suppose we have:

```text
result ← 5 + 3 * 2
```

What is the answer?

Option A: 16

Option B: 11

Think carefully!

Multiplication has higher precedence than addition.

Therefore:

\[
result = 5 + (3 \times 2)
\]

\[
result = 5 + 6
\]

\[
result = 11
\]

Correct answer: **11**

## 9.1 Common Arithmetic Precedence

For the operators covered in this chapter, a useful conventional ordering is:

| Priority | Operators | Operation |
|---|---|---|
| Highest | Parentheses `( )` | Grouping |
| Next | Unary operators | Sign operations |
| Next | `*`, `/`, `MOD` | Multiplication, division, remainder |
| Lowest | `+`, `-` | Addition, subtraction |

Operators at the same precedence level are generally evaluated according to associativity rules.

## 9.2 Parentheses Change Evaluation Order

Consider:

```text
a ← 5 + 3 * 2
```

Result:

\[
5 + 6 = 11
\]

Now:

```text
b ← (5 + 3) * 2
```

Result:

\[
8 \times 2 = 16
\]

Same numbers.

Different grouping.

Different output.

### Visual Comparison

```mermaid
flowchart TD
    A[5 + 3 × 2] --> B[3 × 2]
    B --> C[6]
    C --> D[5 + 6]
    D --> E[11]
```

For the second expression:

```mermaid
flowchart TD
    A[(5 + 3) × 2] --> B[5 + 3]
    B --> C[8]
    C --> D[8 × 2]
    D --> E[16]
```

### Practice! 😈

Find the values:

```text
a ← 10 + 2 * 5
b ← (10 + 2) * 5
c ← 20 / 2 + 3
d ← 20 / (2 + 3)
```

<details>
<summary>💡 Reveal answers</summary>

1. `a = 10 + 10 = 20`
2. `b = 12 * 5 = 60`
3. `c = 10 + 3 = 13`
4. `d = 20 / 5 = 4`

</details>

---

# 10. Associativity — Same Priority, Which Side First? 🔍

Let's go one level deeper.

Suppose:

```text
result ← 20 / 5 * 2
```

Multiplication and division have the same precedence.

For these common arithmetic operators, evaluation is generally left to right.

Therefore:

\[
20/5 \times 2
\]

\[
4 \times 2 = 8
\]

Now compare:

```text
result ← 20 / (5 * 2)
```

\[
20/10 = 2
\]

The answer changes!

### Associativity

**Associativity determines the grouping or evaluation direction of operators having the same precedence.**

For the common arithmetic operators in our examples:

- Multiplication and division: left-to-right.
- Addition and subtraction: left-to-right.

### Senior Tip ❤️

When an expression is complex, use parentheses to make the intended calculation explicit.

Readable expressions are easier to verify and maintain.

---

# 11. Intermediate Variables — Don't Make Expressions Unnecessarily Complicated! 🧠

Suppose we need to calculate the average of five subjects.

One approach:

```text
average ← (a + b + c + d + e) / 5
```

This is perfectly acceptable for a small expression.

But suppose the calculation becomes more complicated.

Using intermediate variables can improve readability.

### Example: Student Result Calculation

```text
BEGIN

    INPUT physicsMarks
    INPUT chemistryMarks
    INPUT mathematicsMarks
    INPUT programmingMarks
    INPUT englishMarks

    totalMarks ← physicsMarks + chemistryMarks + mathematicsMarks + programmingMarks + englishMarks

    maximumMarks ← 500

    percentage ← (totalMarks / maximumMarks) * 100

    OUTPUT totalMarks
    OUTPUT percentage

END
```

Notice:

- `totalMarks` stores an intermediate result.
- `maximumMarks` stores the maximum possible score.
- `percentage` stores the final calculation.

### Why Use Intermediate Variables?

1. Better readability.
2. Easier debugging.
3. Easier testing.
4. Reusable calculated values.
5. Simpler expressions.
6. Easier modification.

### Real Engineering Example

Imagine a smartphone battery management component.

Instead of calculating everything in one huge expression, we may separate:

```text
remainingCapacity ← fullCapacity - consumedCapacity

batteryPercentage ← (remainingCapacity / fullCapacity) * 100
```

This makes the calculation easier to understand.

However, a real battery management system requires additional sensor validation, capacity estimation and hardware-specific considerations.

---

# 12. Sequential Tracing — Become the Computer! 🤖

Now comes the MOST IMPORTANT practical skill of this chapter.

**Dry Run and Sequential Tracing.**

A dry run means manually executing an algorithm using selected input values to understand its behaviour.

Why is this important?

Because sometimes code looks correct but produces an unexpected result.

Tracing helps us identify where the mistake happens.

## 12.1 Simple Dry Run

Consider:

```text
BEGIN

    a ← 5
    b ← 10

    c ← a + b

    OUTPUT c

END
```

Trace table:

| Step | Statement | a | b | c |
|---|---|---:|---:|---:|
| 1 | `a ← 5` | 5 | - | - |
| 2 | `b ← 10` | 5 | 10 | - |
| 3 | `c ← a + b` | 5 | 10 | 15 |
| 4 | `OUTPUT c` | 5 | 10 | 15 |

Output:

```text
15
```

## 12.2 Sequential Tracing with Updates

Consider:

```text
BEGIN

    x ← 2
    y ← 3

    x ← x + y
    y ← x * 2
    x ← y - 1

    OUTPUT x
    OUTPUT y

END
```

Let's trace it.

| Step | Statement | x | y |
|---|---|---:|---:|
| 1 | `x ← 2` | 2 | - |
| 2 | `y ← 3` | 2 | 3 |
| 3 | `x ← x + y` | 5 | 3 |
| 4 | `y ← x * 2` | 5 | 10 |
| 5 | `x ← y - 1` | 9 | 10 |

Final output:

```text
9
10
```

### STOP!!! 😭

Notice something important.

When we executed:

```text
x ← x + y
```

the value of x changed from 2 to 5.

Then the next statement used the NEW value of x.

This is why tracing must be performed in execution order.

Never calculate every expression using the initial values unless the algorithm actually preserves them.

---

# 13. Memory State and Variable Tracking 🧠💾

Let's connect sequential execution with the concept of program memory.

A variable represents a named value used by the algorithm.

As the algorithm executes, its values may change.

For introductory tracing, imagine a table representing the current variable state.

Example:

```text
BEGIN

    balance ← 1000

    balance ← balance - 200

    balance ← balance + 500

    OUTPUT balance

END
```

### State Evolution

```mermaid
flowchart TD
    A[Initial State] --> B[balance = 1000]
    B --> C[Subtract 200]
    C --> D[balance = 800]
    D --> E[Add 500]
    E --> F[balance = 1300]
    F --> G[Display 1300]
```

### Trace Table

| Operation | Balance |
|---|---:|
| Initial assignment | 1000 |
| Withdrawal of 200 | 800 |
| Deposit of 500 | 1300 |

Final balance:

```text
1300
```

### Engineering Connection

In actual programming languages, variables may be stored in registers, stack memory, heap memory or other locations depending on the language, compiler and runtime.

Our conceptual state table is a simplified model for understanding how values change.

It is not a physical memory map.

We'll study actual memory behaviour in the C programming and memory-management topics later.

---

# 14. Sequential Algorithm Design — Complete Examples 🛠️

Now let's design some complete algorithms.

## Example 1 — Area and Perimeter of Rectangle 📐

### Problem Statement

Accept length and breadth and calculate the area and perimeter of a rectangle.

### Formulas

\[
Area = Length \times Breadth
\]

\[
Perimeter = 2 \times (Length + Breadth)
\]

### Pseudocode

```text
BEGIN

    INPUT length
    INPUT breadth

    area ← length * breadth

    perimeter ← 2 * (length + breadth)

    OUTPUT area
    OUTPUT perimeter

END
```

### Dry Run

Input:

```text
length = 10
breadth = 5
```

Calculation:

\[
Area = 10 \times 5 = 50
\]

\[
Perimeter = 2(10+5) = 30
\]

Output:

```text
Area = 50
Perimeter = 30
```

### Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[/Input length and breadth/]
    B --> C[area = length × breadth]
    C --> D[perimeter = 2 × (length + breadth)]
    D --> E[/Display area and perimeter/]
    E --> F([Stop])
```

---

## Example 2 — Employee Salary Calculator 💼

### Problem Statement

Accept basic salary, calculate house rent allowance and transport allowance, and display gross salary.

Assumptions:

- HRA = 20% of basic salary.
- Transport allowance = 10% of basic salary.
- Ignore deductions and taxes.

### Pseudocode

```text
BEGIN

    INPUT basicSalary

    hra ← basicSalary * 0.20

    transportAllowance ← basicSalary * 0.10

    grossSalary ← basicSalary + hra + transportAllowance

    OUTPUT basicSalary
    OUTPUT hra
    OUTPUT transportAllowance
    OUTPUT grossSalary

END
```

### Dry Run

Input:

```text
basicSalary = 30000
```

Calculations:

\[
HRA = 30000 \times 0.20 = 6000
\]

\[
Transport = 30000 \times 0.10 = 3000
\]

\[
Gross = 30000 + 6000 + 3000
\]

\[
Gross = 39000
\]

Output:

```text
Basic Salary = 30000
HRA = 6000
Transport Allowance = 3000
Gross Salary = 39000
```

---

## Example 3 — Shopping Bill Calculator 🛒

### Problem Statement

Accept item price and quantity. Calculate subtotal.

### Pseudocode

```text
BEGIN

    INPUT itemPrice
    INPUT quantity

    subtotal ← itemPrice * quantity

    OUTPUT subtotal

END
```

### Dry Run

```text
itemPrice = 250
quantity = 4
```

\[
Subtotal = 250 \times 4 = 1000
\]

Output:

```text
1000
```

### Engineering Observation 👀

A production shopping application may need:

- Tax calculations.
- Discounts.
- Currency precision.
- Inventory validation.
- Refund handling.
- Transaction records.

Our current algorithm solves only the simplified subtotal calculation.

That's intentional.

We build complexity step by step.

---

## Example 4 — Smartphone Battery Consumption 🔋

BROOO!!! Ab apni favourite technology par aate hain. 😭📱

### Problem Statement

Accept initial and current battery percentages. Calculate battery consumed.

### Assumptions

- Initial battery percentage is between 0 and 100.
- Current battery percentage is between 0 and 100.
- Current battery does not exceed the initial battery.

### Pseudocode

```text
BEGIN

    INPUT initialBattery
    INPUT currentBattery

    batteryConsumed ← initialBattery - currentBattery

    OUTPUT batteryConsumed

END
```

### Dry Run

Input:

```text
initialBattery = 100
currentBattery = 65
```

Calculation:

\[
BatteryConsumed = 100 - 65
\]

\[
BatteryConsumed = 35
\]

Output:

```text
Battery Consumed = 35%
```

### What If?

Suppose:

```text
initialBattery = 50
currentBattery = 80
```

The result becomes:

\[
50 - 80 = -30
\]

This violates our assumption.

A real application would need to validate the inputs or model charging and discharging as separate events.

We will learn decision-based pseudocode in Chapter 07.

---

# 15. Common Mistakes in Sequential Algorithms 💀

Bhai, ab important warnings!

These are the mistakes that can make an otherwise simple algorithm incorrect.

## Mistake 1 — Using Variables Before Assigning Values

Incorrect:

```text
BEGIN

    sum ← a + b

    INPUT a
    INPUT b

    OUTPUT sum

END
```

Problem:

The values of `a` and `b` are not available when the sum is calculated.

Correct:

```text
BEGIN

    INPUT a
    INPUT b

    sum ← a + b

    OUTPUT sum

END
```

## Mistake 2 — Overwriting Important Values

Incorrect:

```text
a ← 10
b ← 20

a ← b

sum ← a + b
```

The original value of `a` is lost.

Now:

```text
a = 20
b = 20
sum = 40
```

If the intention was to add the original values, this is incorrect.

Correct:

```text
a ← 10
b ← 20

sum ← a + b
```

## Mistake 3 — Incorrect Operator Precedence

Incorrect expectation:

```text
result ← 5 + 3 * 2
```

Some beginners calculate:

\[
(5+3)\times2 = 16
\]

But the actual result under conventional precedence is:

\[
5+(3\times2)=11
\]

Use parentheses when necessary.

## Mistake 4 — Missing Output

```text
BEGIN

    INPUT a
    INPUT b

    sum ← a + b

END
```

The result is calculated but not displayed.

Add:

```text
OUTPUT sum
```

## Mistake 5 — Incorrect Variable Usage

```text
total ← price * quantity

OUTPUT amount
```

The algorithm calculates `total` but outputs `amount`.

Use consistent variable names.

## Mistake 6 — Wrong Formula

Suppose the objective is to calculate the average of four values.

Incorrect:

```text
average ← total * 4
```

Correct:

```text
average ← total / 4
```

Always verify formulas before implementation.

## Mistake 7 — Ignoring Numeric Precision

For example:

```text
average ← total / 5
```

If the implementation uses integer division, fractional parts may be lost.

Choose appropriate numeric types and precision rules during implementation.

---

# 16. Debugging Through Sequential Tracing 🐛

Let's act like actual engineers now.

Suppose this pseudocode is producing an unexpected result:

```text
BEGIN

    INPUT price
    INPUT quantity

    total ← price + quantity

    OUTPUT total

END
```

The requirement is to calculate the total shopping cost.

What is wrong?

Bhai, think!

Price should be multiplied by quantity, not added.

Corrected version:

```text
BEGIN

    INPUT price
    INPUT quantity

    total ← price * quantity

    OUTPUT total

END
```

### Debugging Workflow

```mermaid
flowchart TD
    A[Unexpected Output] --> B[Inspect Pseudocode]
    B --> C[Check Inputs]
    C --> D[Check Variable Values]
    D --> E[Verify Expressions]
    E --> F[Perform Dry Run]
    F --> G{Expected Result?}
    G -->|No| H[Identify Logical Defect]
    H --> B
    G -->|Yes| I[Algorithm Verified for Test Case]
```

### Important Distinction

A successful dry run does not prove that an algorithm is correct for every possible input.

It only demonstrates the behaviour for the selected test case.

We need multiple test cases and stronger correctness reasoning for broader confidence.

That is why later chapters will cover algorithm correctness and evaluation.

---

# 17. Sequential Algorithms in Different Languages 🌍

Now let's connect pseudocode with actual programming.

Suppose we want to calculate the sum of two numbers.

### Pseudocode

```text
BEGIN

    INPUT a
    INPUT b

    sum ← a + b

    OUTPUT sum

END
```

### C Implementation

```c
#include <stdio.h>

int main() {

    int a, b, sum;

    scanf("%d %d", &a, &b);

    sum = a + b;

    printf("%d\n", sum);

    return 0;
}
```

### C++ Implementation

```cpp
#include <iostream>
using namespace std;

int main() {

    int a, b;

    cin >> a >> b;

    int sum = a + b;

    cout << sum << endl;

    return 0;
}
```

### Python Implementation

```python
a = int(input())
b = int(input())

total = a + b

print(total)
```

### Java Implementation

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int a = sc.nextInt();
        int b = sc.nextInt();

        int sum = a + b;

        System.out.println(sum);

        sc.close();
    }
}
```

### What Did We Learn?

Same algorithmic idea.

Different programming language syntax.

This is why pseudocode is useful before implementation.

**But remember:** language-specific details such as types, overflow, division, input parsing and error handling must be considered during implementation.

---

# 18. Practical Lab Exercises 🛠️🔥

AB NOTEBOOK NIKALO!!! 😭

I want you to solve these independently.

Don't immediately jump to the solutions.

Try the problem first.

## Lab 01 — Circle Calculator

**Problem:** Accept radius and calculate area and circumference.

Formulas:

\[
Area = \pi r^2
\]

\[
Circumference = 2\pi r
\]

Use:

\[
\pi = 3.14159
\]

Your tasks:

1. Identify input.
2. Identify processing.
3. Write pseudocode.
4. Perform dry run for radius = 7.

<details>
<summary>💡 Hint</summary>

You need:

- radius
- area
- circumference
- pi

Use multiplication and parentheses carefully.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT radius

    pi ← 3.14159

    area ← pi * radius * radius

    circumference ← 2 * pi * radius

    OUTPUT area
    OUTPUT circumference

END
```

For radius 7:

\[
Area = 3.14159 \times 7 \times 7
\]

\[
Area = 153.93791
\]

\[
Circumference = 2 \times 3.14159 \times 7
\]

\[
Circumference = 43.98226
\]

</details>

## Lab 02 — Total and Average of Five Subjects 📚

Accept five subject marks and calculate total and average.

<details>
<summary>💡 Hint</summary>

You need five input variables, one total variable and one average variable.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT m1
    INPUT m2
    INPUT m3
    INPUT m4
    INPUT m5

    total ← m1 + m2 + m3 + m4 + m5

    average ← total / 5

    OUTPUT total
    OUTPUT average

END
```

</details>

## Lab 03 — Unit Conversion

Convert kilometres into metres.

Formula:

\[
Metres = Kilometres \times 1000
\]

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT kilometres

    metres ← kilometres * 1000

    OUTPUT metres

END
```

</details>

## Lab 04 — Swap Two Numbers

Accept two values and exchange their contents using a temporary variable.

<details>
<summary>💡 Hint</summary>

Don't overwrite the original value before storing it somewhere safe.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT a
    INPUT b

    temp ← a

    a ← b

    b ← temp

    OUTPUT a
    OUTPUT b

END
```

</details>

## Lab 05 — Digital Wallet Balance 💳

Accept current balance, add a deposit and subtract a withdrawal.

Assume the deposit and withdrawal are valid.

<details>
<summary>💡 Hint</summary>

Perform the deposit first and withdrawal second.

Track the balance after each operation.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT currentBalance
    INPUT depositAmount
    INPUT withdrawalAmount

    balanceAfterDeposit ← currentBalance + depositAmount

    finalBalance ← balanceAfterDeposit - withdrawalAmount

    OUTPUT finalBalance

END
```

</details>

---

# 19. Interactive Knowledge Check 😈🧠

Bhai, ab thoda test ho jaaye!

Let's see whether you can think like a computer.

## Question 1

What is sequential execution?

A. Executing instructions randomly.

B. Executing instructions one after another in a defined order.

C. Repeating instructions indefinitely.

D. Selecting between multiple conditions.

<details>
<summary>Answer</summary>

**B — Executing instructions one after another in a defined order.**

</details>

## Question 2

Find the output:

```text
a ← 5
b ← 10
a ← a + b
b ← a - b

OUTPUT a
OUTPUT b
```

<details>
<summary>Answer</summary>

Initial:

```text
a = 5
b = 10
```

After:

```text
a ← a + b
```

Now:

```text
a = 15
b = 10
```

After:

```text
b ← a - b
```

Now:

```text
a = 15
b = 5
```

Output:

```text
15
5
```

</details>

## Question 3

Evaluate:

```text
result ← 8 + 4 * 3
```

<details>
<summary>Answer</summary>

Multiplication first:

\[
8 + 12 = 20
\]

Answer: **20**

</details>

## Question 4

Evaluate:

```text
result ← (8 + 4) * 3
```

<details>
<summary>Answer</summary>

Parentheses first:

\[
12 \times 3 = 36
\]

Answer: **36**

</details>

## Question 5

Why are intermediate variables useful?

<details>
<summary>Answer</summary>

They improve readability, make calculations easier to understand, help debugging and allow calculated values to be reused.

</details>

## Question 6 — Find the Bug 🐛

```text
BEGIN

    INPUT length
    INPUT breadth

    area ← length + breadth

    OUTPUT area

END
```

The objective is to calculate rectangle area.

<details>
<summary>Answer</summary>

The formula is incorrect.

Correct formula:

\[
Area = Length \times Breadth
\]

Correct pseudocode:

```text
BEGIN

    INPUT length
    INPUT breadth

    area ← length * breadth

    OUTPUT area

END
```

</details>

---

# 20. AKTU Examination Preparation 🎓

Time for university examination preparation!

The following are chapter-based practice questions, not verified official AKTU previous-year questions.

## 20.1 Short Answer Questions

1. Define sequential execution.
2. What is an assignment statement?
3. Explain the role of input and output statements.
4. What is an arithmetic expression?
5. Define operator precedence.
6. What is associativity?
7. What is a dry run?
8. Explain intermediate variables.
9. Why is statement ordering important?
10. What is sequential tracing?

## 20.2 Long Answer Questions

### Q1. Explain sequential algorithms with a suitable example.

Suggested answer structure:

1. Definition.
2. Characteristics.
3. Execution order.
4. Input, processing and output.
5. Pseudocode example.
6. Flowchart.
7. Dry run.

### Q2. Explain arithmetic operators and operator precedence.

Include:

- Arithmetic operators.
- Parentheses.
- Precedence.
- Associativity.
- Numerical examples.

### Q3. Write a sequential algorithm to calculate the area and perimeter of a rectangle.

Include:

- Problem statement.
- Formula.
- Pseudocode.
- Flowchart.
- Dry run.

### Q4. Explain dry run and sequential tracing with an example.

Include:

- Definition.
- Variable tracking.
- Trace table.
- Execution order.
- Debugging application.

### Q5. Explain the role of intermediate variables in sequential algorithms.

Discuss readability, debugging, reuse and expression simplification.

## 20.3 AKTU-Style Programming Logic Questions

Practice writing pseudocode for:

1. Addition and multiplication of two numbers.
2. Simple interest calculation.
3. Area of a circle.
4. Average of five subjects.
5. Employee gross salary calculation.
6. Temperature conversion.
7. Rectangle area and perimeter.
8. Total shopping bill.
9. Unit conversion.
10. Swapping two numbers.

---

# 21. GATE CSE Practice 🧠

These are original GATE-style practice questions, not official GATE PYQs.

## Question 1 — MCQ

Consider:

```text
x ← 5
y ← 2
z ← x + y * 3
```

What is the value of z?

A. 21  
B. 11  
C. 15  
D. 16

<details>
<summary>Answer</summary>

\[
z = 5 + 2 \times 3
\]

\[
z = 5 + 6 = 11
\]

Correct answer: **B**

</details>

## Question 2 — MCQ

Consider:

```text
a ← 10
b ← 20

a ← b
b ← a
```

What are the final values?

A. a = 10, b = 20

B. a = 20, b = 10

C. a = 20, b = 20

D. a = 10, b = 10

<details>
<summary>Answer</summary>

After `a ← b`:

```text
a = 20
b = 20
```

After `b ← a`:

```text
a = 20
b = 20
```

Correct answer: **C**

This is why a temporary variable is needed for swapping.

</details>

## Question 3 — NAT

Evaluate:

```text
a ← 7
b ← 3

c ← a * b - 4

d ← c + a

OUTPUT d
```

<details>
<summary>Answer</summary>

\[
c = 7 \times 3 - 4 = 17
\]

\[
d = 17 + 7 = 24
\]

Answer: **24**

</details>

## Question 4 — NAT

Consider:

```text
x ← 100
x ← x / 2
x ← x + 15
x ← x * 2
```

Assume real-number arithmetic.

Find the final value of x.

<details>
<summary>Answer</summary>

\[
x = 100
\]

\[
x = 50
\]

\[
x = 65
\]

\[
x = 130
\]

Answer: **130**

</details>

## Question 5 — Analytical

Why can changing the order of assignment statements change the final output?

<details>
<summary>Answer</summary>

Because an assignment may update a variable's current value. Later statements use the updated value, so changing execution order can change the values used in subsequent expressions.

</details>

---

# 22. Professional Engineering Assignment 🏢🔥

Now let's design something slightly more realistic.

## Project: Personal Expense Calculator 💰

Imagine you are building a basic expense tracking application.

The application should accept:

- Initial wallet balance.
- Amount received.
- Amount spent.
- Savings amount.

It should calculate:

- Balance after receiving money.
- Balance after spending money.
- Remaining balance after savings allocation.

### Assumptions

- All amounts are non-negative.
- Spending does not exceed the available balance.
- Savings allocation does not exceed the remaining balance.
- Ignore currency conversion and transaction fees.

### Required Processing

\[
BalanceAfterIncome = InitialBalance + Income
\]

\[
BalanceAfterExpense = BalanceAfterIncome - Expense
\]

\[
FinalBalance = BalanceAfterExpense - Savings
\]

### Your Deliverables

1. Problem specification.
2. Input list.
3. Output list.
4. Variable definitions.
5. Pseudocode.
6. Flowchart.
7. Dry run with sample inputs.
8. Two additional test cases.
9. Explanation of execution order.
10. List of assumptions and possible edge cases.

### Evaluation Rubric

| Evaluation Criteria | Marks |
|---|---:|
| Problem understanding | 10 |
| Input/output identification | 10 |
| Variable selection | 10 |
| Correct sequential logic | 20 |
| Pseudocode readability | 10 |
| Flowchart accuracy | 10 |
| Dry-run correctness | 15 |
| Assumptions and edge cases | 10 |
| Documentation | 5 |
| **Total** | **100** |

### Bonus Challenge 😈

Can you design the same application so that invalid spending or savings amounts are rejected?

Don't implement it yet.

Just think about which conditions would be necessary.

We will learn the required decision-based pseudocode in Chapter 07.

---

# 23. Chapter Summary 📚

Let's revise the entire chapter.

| Topic | Key Concept |
|---|---|
| Sequential Execution | Instructions execute one after another |
| Input | Receives data |
| Processing | Performs calculations or transformations |
| Output | Displays results |
| Statement Ordering | Determines the execution sequence |
| Assignment | Stores or updates values |
| Arithmetic Operators | Perform mathematical operations |
| Precedence | Determines operator priority |
| Associativity | Determines grouping of equal-precedence operators |
| Intermediate Variables | Store intermediate results |
| Dry Run | Manually executes an algorithm |
| Trace Table | Tracks variable values during execution |
| Debugging | Helps identify logical defects |

### Most Important Rules

1. Execute statements in their defined order.
2. Assign valid values before using variables.
3. Understand assignment as an update operation.
4. Follow operator precedence.
5. Use parentheses to clarify expressions.
6. Use intermediate variables for readability.
7. Track variable values carefully.
8. Verify algorithms using multiple test cases.
9. Don't confuse a successful dry run with universal correctness.

---

# 24. Mastery Checklist ✅

Before proceeding, make sure you can independently:

- [ ] Define sequential execution.
- [ ] Explain the IPO model.
- [ ] Write input and output statements.
- [ ] Write assignment statements.
- [ ] Update variable values correctly.
- [ ] Evaluate arithmetic expressions.
- [ ] Apply operator precedence.
- [ ] Understand basic associativity.
- [ ] Use intermediate variables.
- [ ] Create trace tables.
- [ ] Perform sequential dry runs.
- [ ] Identify incorrect statement ordering.
- [ ] Debug simple sequential algorithms.
- [ ] Design a sequential algorithm from a problem statement.
- [ ] Complete the Personal Expense Calculator assignment.

**Don't move forward just because you finished reading. Move forward when you can solve problems independently.** 🧠🔥

---

# 25. What's Next? — Chapter 07: Decision-Based Pseudocode 🚦

BROOOOO!!! 😭🔥

Abhi tak humne algorithms ko sequentially execute karna seekha.

But real-world applications are not always that simple.

Imagine:

- A student passes or fails.
- A banking application accepts or rejects a transaction.
- A smartphone unlocks or rejects authentication.
- A shopping application applies or skips a discount.
- An operating system chooses between different execution paths.

In these situations, the algorithm must make decisions.

And that's where **Decision-Based Pseudocode** enters the picture! 😈

In Chapter 07, we will study:

1. Conditional execution.
2. IF statements.
3. IF-ELSE statements.
4. ELSE-IF ladders.
5. Nested IF.
6. Multiple conditions.
7. AND, OR and NOT.
8. Decision priority.
9. Logical expression evaluation.
10. Decision algorithm design.

Ab asli maza aane wala hai, mere bhai!!! 😂🤝

---

# 26. Final Challenge — Think Like an Engineer! ❤️💻

Before leaving, I want you to solve one final problem.

## Challenge: Smartphone Usage Cost Calculator 📱

Imagine you are designing a simple mobile data usage calculator.

The application should:

1. Accept the total data consumed in GB.
2. Accept the price per GB.
3. Calculate the total cost.
4. Display the result.

Example:

```text
dataConsumed = 5
pricePerGB = 20
```

Expected output:

```text
Total Cost = 100
```

### Your Mission

Write the complete pseudocode.

Then perform a dry run using:

- Test Case 1: 2 GB at ₹15 per GB.
- Test Case 2: 10 GB at ₹25 per GB.
- Test Case 3: 0 GB at ₹20 per GB.

And finally, answer this:

**What should happen if the user enters a negative data consumption value?**

Don't implement the validation yet. Just identify the problem.

---

## A Final Word From Your Senior 🥹🤝

Bhai, ek baat seriously samajh.

Programming ka matlab sirf syntax yaad karna nahi hota.

Programming means:

- Understanding a problem.
- Identifying the required data.
- Designing logical operations.
- Ordering instructions correctly.
- Predicting execution.
- Finding mistakes.
- Improving the solution.

Aaj tumne sequential algorithms seekhe.

Kal tum decisions loge.

Uske baad loops, modularity, flowcharts, correctness aur algorithm evaluation.

Step by step, tumhara engineering mindset develop hoga. ❤️

Aur jab kabhi code mein bug aaye, toh panic mat karna.

Laptop band karne se pehle variable values trace kar lena. 😂💀

**Keep building. Keep questioning. Keep debugging.**

MILTE HAIN CHAPTER 07 MEIN, MERE BHAI!!! 😭🔥🚀
