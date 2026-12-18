# 🎨 Chapter 12 — Sequential & Decision Flowcharts

> **Subject:** Programming Fundamentals & Multi-Language Foundations  
> **Module:** 02 — Algorithms, Pseudocode & Flowcharts  
> **Part:** 03 — Flowchart Engineering  
> **Level:** Beginner → Intermediate  
> **Estimated Learning Time:** 4–5 Hours  
> **Prerequisites:** Introduction to Flowcharts, Flowchart Construction Rules, Sequential Algorithms, Decision-Based Pseudocode

---

# 🎬 1. WELCOME BACK, MERE FLOWCHART ENGINEER!!! 😭🔥

AREYYYY BHAIIII!!! 🤝😂

Welcome to Chapter 12!

Pichhle chapters mein humne seekha:

| Chapter | What We Learned |
|---|---|
| 10 | Introduction to Flowcharts |
| 11 | Flowchart Construction Rules |
| **12** | **Sequential & Decision Flowcharts** |

Ab tak tumhe pata hai:

- Rectangle ka use kab hota hai. 🟦
- Parallelogram ka use kab hota hai. 🔷
- Diamond ka use kab hota hai. 💎
- Arrows execution direction kaise show karte hain. ➡️
- Flowchart ko readable kaise banate hain. 📐

Lekin ek question hai...

**Kya tum kisi algorithm ko dekhkar uska complete flowchart independently bana sakte ho?** 👀

Aaj isi skill ko develop karenge!

## Ek Chhoti Si Situation! 😂

Suppose tumhe ek program design karna hai jo do numbers input kare aur unka sum display kare.

Simple hai na?

```text
START

INPUT a, b

sum = a + b

DISPLAY sum

STOP
```

Ab isko diagram mein convert karte hain:

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    B --> C["sum = a + b"]
    C --> D[/Display sum/]
    D --> E([STOP])
```

Dekha? 😎

Yahan koi decision nahi hai.

Program simply one operation ke baad next operation execute karta hai.

This is called a **Sequential Flowchart**.

Lekin agar question ho:

"Input two numbers and display the greater number."

Ab kya hoga?

Humein compare karna padega.

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    B --> C{"a > b?"}
    C -->|YES| D[/Display a/]
    C -->|NO| E[/Display b/]
    D --> F([STOP])
    E --> F
```

Ab execution condition ke according different paths follow karta hai.

This is called a **Decision-Based Flowchart**.

BASSSS!!! 😭🔥

Aaj hum in dono ko detail mein master karenge!

---

# 🎯 2. LEARNING OUTCOMES

Chapter complete hone ke baad tum:

- Sequential flowcharts design kar paoge.
- Input/output operations represent kar paoge.
- Arithmetic operations ko process symbols mein represent kar paoge.
- Assignment statements visualize kar paoge.
- Decision-based flowcharts construct kar paoge.
- IF and IF-ELSE logic represent kar paoge.
- Nested decisions design kar paoge.
- Multiple decision branches manage kar paoge.
- AND, OR and NOT conditions represent kar paoge.
- Flowcharts ka dry run perform kar paoge.
- Real-world problems ko sequential aur decision flowcharts mein convert kar paoge.

Aur sabse important:

**Tum textual algorithm ko structured visual logic mein convert karna seekh jaoge!** 🚀

---

# 🧠 3. UNDERSTANDING SEQUENTIAL FLOWCHARTS

Sabse pehle sequential flowcharts samajhte hain.

## 3.1 What Is a Sequential Flowchart?

A **sequential flowchart is a graphical representation of an algorithm in which operations are executed one after another in a predefined order, without conditional branching or looping.**

Simple language mein:

Ek operation complete hoga, phir next operation execute hoga.

No decision.

No alternative path.

No repetition.

Bas ek straight sequence! 😂

### Real-Life Analogy ☕

Imagine tum chai bana rahe ho:

1. Take a cup.
2. Add tea.
3. Add sugar.
4. Pour hot water.
5. Stir.
6. Serve.

Normally ye steps ek sequence mein perform hote hain.

```mermaid
flowchart TD
    A([START]) --> B[Take a Cup]
    B --> C[Add Tea]
    C --> D[Add Sugar]
    D --> E[Pour Hot Water]
    E --> F[Stir]
    F --> G[/Serve Tea/]
    G --> H([STOP])
```

BROOOO!!! 😂☕

Agar sugar daalne ke baad directly cup serve kar diya aur water hi nahi dala toh chai kaise banegi?

Exactly!

Sequential execution mein **order matters**.

---

# 📌 4. CHARACTERISTICS OF SEQUENTIAL FLOWCHARTS

Sequential flowcharts have the following characteristics:

### 1. Fixed Execution Order

Operations follow a defined sequence.

### 2. No Conditional Branching

The flow does not split into alternative paths based on a condition.

### 3. No Repetition

The basic sequential flowchart does not contain loops.

### 4. Clear Data Flow

Input, processing and output operations are represented in order.

### 5. Simple Structure

They are generally easier to design, read and validate.

### Visual Structure

```mermaid
flowchart TD
    A([START]) --> B[/INPUT/]
    B --> C[PROCESS]
    C --> D[/OUTPUT/]
    D --> E([STOP])
```

### Remember This! 🧠

**Sequential Flow = One operation after another.**

Agar flowchart mein condition ke according execution split ho raha hai, toh woh purely sequential flowchart nahi hai.

---

# 🔷 5. SEQUENTIAL FLOWCHART SYMBOLS

Bhai, quick revision karte hain! 😎

| Symbol | Shape | Usage |
|---|---|---|
| Terminal | Oval | Start and Stop |
| Input/Output | Parallelogram | Read and display data |
| Process | Rectangle | Calculations and assignments |
| Flow Line | Arrow | Execution direction |

### Example

Suppose we want to calculate the sum of two numbers.

Operations:

| Step | Operation | Symbol |
|---|---|---|
| 1 | Start | Terminal |
| 2 | Input a and b | Input/Output |
| 3 | Calculate sum | Process |
| 4 | Display sum | Input/Output |
| 5 | Stop | Terminal |

Diagram:

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    B --> C["sum = a + b"]
    C --> D[/Display sum/]
    D --> E([STOP])
```

Ab next examples mein ye symbols baar-baar use honge.

So don't worry, practice se automatically yaad ho jayenge! 🤝

---

# 🧮 6. SEQUENTIAL FLOWCHART EXAMPLE 01 — ADDITION OF TWO NUMBERS

Chalo pehla proper problem solve karte hain.

## Problem Statement

Draw a flowchart to input two numbers, calculate their sum and display the result.

### Step 1 — Identify Inputs

```text
a
b
```

### Step 2 — Identify Processing

```text
sum = a + b
```

### Step 3 — Identify Output

```text
Display sum
```

### Step 4 — Construct Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    B --> C["sum = a + b"]
    C --> D[/Display sum/]
    D --> E([STOP])
```

### Step 5 — Dry Run

Input:

```text
a = 15
b = 25
```

Processing:

```text
sum = 15 + 25

sum = 40
```

Output:

```text
40
```

### Trace Table

| Step | Operation | Value |
|---|---|---|
| 1 | Start | — |
| 2 | Input a | 15 |
| 3 | Input b | 25 |
| 4 | Calculate sum | 40 |
| 5 | Display sum | 40 |
| 6 | Stop | — |

### Senior's Question 👀

Bhai, agar input `a = 100` aur `b = 200` ho, toh flowchart change karna padega?

<details>
<summary>😂 Reveal Answer</summary>

NO!

Flowchart same rahega.

Only input values change hongi.

Yehi algorithmic generality ka benefit hai.

</details>

---

# 📐 7. SEQUENTIAL FLOWCHART EXAMPLE 02 — AREA OF A RECTANGLE

Ab ek mathematical example!

## Problem Statement

Draw a flowchart to calculate the area of a rectangle.

Formula:

\[
Area = Length \times Width
\]

### Step 1 — Inputs

- Length.
- Width.

### Step 2 — Processing

```text
area = length * width
```

### Step 3 — Output

Display area.

### Step 4 — Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input length, width/]
    B --> C["area = length * width"]
    C --> D[/Display area/]
    D --> E([STOP])
```

### Step 5 — Dry Run

Input:

```text
length = 10
width = 5
```

Calculation:

\[
Area = 10 \times 5 = 50
\]

Output:

```text
Area = 50
```

### Trace Table

| Variable | Value |
|---|---:|
| length | 10 |
| width | 5 |
| area | 50 |

### Engineering Observation 🧠

A real application may also validate that length and width are positive.

For this basic example, we assume valid input.

Later, when we study more advanced flowcharts, we'll add validation and multiple conditions.

---

# 💰 8. SEQUENTIAL FLOWCHART EXAMPLE 03 — SIMPLE INTEREST

BROOO!!! Ab thoda AKTU-style numerical example! 😭📚

## Problem Statement

Draw a flowchart to calculate simple interest.

Formula:

\[
SI = \frac{P \times R \times T}{100}
\]

Where:

- P = Principal amount.
- R = Rate of interest.
- T = Time.

### Step 1 — Inputs

```text
P
R
T
```

### Step 2 — Processing

```text
SI = (P * R * T) / 100
```

### Step 3 — Output

Display SI.

### Step 4 — Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input P, R, T/]
    B --> C["SI = P * R * T / 100"]
    C --> D[/Display SI/]
    D --> E([STOP])
```

### Step 5 — Dry Run

Input:

```text
P = 10000
R = 5
T = 2
```

Calculation:

\[
SI = \frac{10000 \times 5 \times 2}{100}
\]

\[
SI = 1000
\]

Output:

```text
Simple Interest = 1000
```

### Trace Table

| Step | Operation | Value |
|---|---|---:|
| 1 | Input P | 10000 |
| 2 | Input R | 5 |
| 3 | Input T | 2 |
| 4 | Calculate SI | 1000 |
| 5 | Display SI | 1000 |

---

# 🧾 9. SEQUENTIAL FLOWCHART EXAMPLE 04 — STUDENT TOTAL AND PERCENTAGE

Ab ek student result example!

## Problem Statement

Input marks of three subjects, calculate total and percentage, and display both.

Assumption:

Each subject carries 100 marks.

### Step 1 — Input

```text
marks1
marks2
marks3
```

### Step 2 — Processing

```text
total = marks1 + marks2 + marks3

percentage = total / 3
```

### Step 3 — Output

Display total and percentage.

### Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input marks1, marks2, marks3/]
    B --> C["total = marks1 + marks2 + marks3"]
    C --> D["percentage = total / 3"]
    D --> E[/Display total, percentage/]
    E --> F([STOP])
```

### Dry Run

Input:

```text
marks1 = 80
marks2 = 90
marks3 = 70
```

Calculation:

\[
Total = 80 + 90 + 70 = 240
\]

\[
Percentage = \frac{240}{3} = 80
\]

Output:

```text
Total = 240
Percentage = 80%
```

### Notice Something! 👀

We used two process symbols.

Why?

Because we perform two separate calculations:

1. Calculate total.
2. Calculate percentage.

Both operations have their own position in the execution sequence.

---

# 🧠 10. NOW COMES DECISION-BASED FLOWCHARTS!

BROOOOO!!! 😭🔥

Sequential flowcharts are easy because execution follows one path.

But real-world systems often need decisions.

Examples:

- Is the password correct?
- Is the user eligible?
- Is the account balance sufficient?
- Is the battery level low?
- Did the student pass?
- Is the number even?

A computer frequently needs to choose between different execution paths.

And this is where **Decision-Based Flowcharts** come into play!

---

# 💎 11. WHAT IS A DECISION-BASED FLOWCHART?

## Definition

A **decision-based flowchart is a graphical representation of an algorithm in which execution follows different paths depending on the result of one or more conditions.**

Simple language:

Computer condition check karta hai.

Condition TRUE hai toh ek path.

Condition FALSE hai toh doosra path.

### Example

```text
IF marks >= 40

    DISPLAY PASS

ELSE

    DISPLAY FAIL

END IF
```

Flowchart:

```mermaid
flowchart TD
    A([START]) --> B[/Input marks/]
    B --> C{"marks >= 40?"}
    C -->|TRUE| D[/Display PASS/]
    C -->|FALSE| E[/Display FAIL/]
    D --> F([STOP])
    E --> F
```

### Remember This! 🧠

Decision-based flowcharts use the **diamond symbol** for evaluating conditions.

The outgoing arrows represent possible outcomes.

---

# ⚖️ 12. SEQUENTIAL VS DECISION-BASED FLOWCHARTS

Let's compare them.

| Basis | Sequential Flowchart | Decision-Based Flowchart |
|---|---|---|
| Execution | Fixed sequence | Depends on conditions |
| Branching | No conditional branching | Contains conditional branching |
| Main Symbols | Terminal, Process, Input/Output | Includes Decision symbol |
| Execution Paths | Generally one main path | Multiple possible paths |
| Example | Addition of numbers | Pass or fail |
| Complexity | Usually simpler | Depends on conditions |

### Visual Difference

Sequential:

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    B --> C["sum = a + b"]
    C --> D[/Display sum/]
    D --> E([STOP])
```

Decision-based:

```mermaid
flowchart TD
    A([START]) --> B[/Input marks/]
    B --> C{"marks >= 40?"}
    C -->|YES| D[/PASS/]
    C -->|NO| E[/FAIL/]
    D --> F([STOP])
    E --> F
```

---

# 🔀 13. DECISION FLOWCHART EXAMPLE 01 — EVEN OR ODD

Bhai, ye toh classic programming question hai! 😂

## Problem Statement

Draw a flowchart to determine whether an entered integer is even or odd.

### Step 1 — Input

```text
number
```

### Step 2 — Condition

```text
number MOD 2 = 0
```

If the remainder is zero, the number is even.

Otherwise, it is odd.

### Step 3 — Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input number/]
    B --> C{"number MOD 2 = 0?"}
    C -->|YES| D[/Display EVEN/]
    C -->|NO| E[/Display ODD/]
    D --> F([STOP])
    E --> F
```

### Step 4 — Dry Run

Case 1:

```text
number = 8
```

\[
8 \ MOD \ 2 = 0
\]

Condition = TRUE.

Output:

```text
EVEN
```

Case 2:

```text
number = 7
```

\[
7 \ MOD \ 2 = 1
\]

Condition = FALSE.

Output:

```text
ODD
```

### Trace Table

| Input | Remainder | Condition | Output |
|---:|---:|---|---|
| 8 | 0 | TRUE | EVEN |
| 7 | 1 | FALSE | ODD |
| 0 | 0 | TRUE | EVEN |
| -4 | 0 | TRUE | EVEN |

### Important Observation ⚠️

Zero is an even integer.

Negative even integers are also even.

A good algorithm should handle these cases correctly.

---

# 📈 14. DECISION FLOWCHART EXAMPLE 02 — POSITIVE, NEGATIVE OR ZERO

Now a three-outcome problem.

## Problem Statement

Draw a flowchart to determine whether a number is positive, negative or zero.

### Step 1 — Input

```text
number
```

### Step 2 — Conditions

First:

```text
number > 0?
```

If TRUE → Positive.

If FALSE, check:

```text
number < 0?
```

If TRUE → Negative.

Otherwise → Zero.

### Step 3 — Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input number/]
    B --> C{"number > 0?"}
    C -->|YES| D[/Display POSITIVE/]
    C -->|NO| E{"number < 0?"}
    E -->|YES| F[/Display NEGATIVE/]
    E -->|NO| G[/Display ZERO/]
    D --> H([STOP])
    F --> H
    G --> H
```

### Step 4 — Dry Run

| Input | First Condition | Second Condition | Output |
|---:|---|---|---|
| 15 | TRUE | Not checked | Positive |
| -8 | FALSE | TRUE | Negative |
| 0 | FALSE | FALSE | Zero |

### Why Use Nested Decisions?

Because we need to check more than two possible outcomes.

The first decision handles positive numbers.

The second decision distinguishes negative numbers from zero.

---

# 🏆 15. DECISION FLOWCHART EXAMPLE 03 — LARGEST OF TWO NUMBERS

This is a common academic and programming exercise.

## Problem Statement

Input two numbers and display the greater number.

Assumption:

If both numbers are equal, display that they are equal.

### Step 1 — Input

```text
a
b
```

### Step 2 — Conditions

First:

```text
a > b?
```

If TRUE → a is greater.

Otherwise, check:

```text
a < b?
```

If TRUE → b is greater.

Otherwise → both are equal.

### Step 3 — Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    B --> C{"a > b?"}
    C -->|YES| D[/Display a is Greater/]
    C -->|NO| E{"a < b?"}
    E -->|YES| F[/Display b is Greater/]
    E -->|NO| G[/Display Both Are Equal/]
    D --> H([STOP])
    F --> H
    G --> H
```

### Step 4 — Dry Run

| a | b | Output |
|---:|---:|---|
| 20 | 10 | a is Greater |
| 5 | 15 | b is Greater |
| 8 | 8 | Both Are Equal |

### Senior's Question 👀

Why didn't we simply use:

```text
IF a > b

    DISPLAY a

ELSE

    DISPLAY b
```

Because when both values are equal, the ELSE branch would display `b` as if it were greater.

That would be misleading.

**Correct algorithm design must handle equality explicitly when the problem requires it.** 🤝

---

# 🎓 16. DECISION FLOWCHART EXAMPLE 04 — STUDENT PASS OR FAIL

Now let's make a proper academic example.

## Problem Statement

Input student marks and determine whether the student passes or fails.

Assumptions:

- Valid marks range: 0–100.
- Passing marks: 40.

### Step 1 — Input

```text
marks
```

### Step 2 — Validate Input

```text
marks >= 0 AND marks <= 100
```

### Step 3 — Determine Result

```text
marks >= 40
```

### Step 4 — Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input marks/]
    B --> C{"0 <= marks <= 100?"}
    C -->|NO| D[/Display Invalid Marks/]
    C -->|YES| E{"marks >= 40?"}
    E -->|YES| F[/Display PASS/]
    E -->|NO| G[/Display FAIL/]
    D --> H([STOP])
    F --> H
    G --> H
```

### Step 5 — Dry Run

| Marks | Valid? | Pass Condition? | Output |
|---:|---|---|---|
| 85 | YES | TRUE | PASS |
| 35 | YES | FALSE | FAIL |
| 40 | YES | TRUE | PASS |
| 0 | YES | FALSE | FAIL |
| -5 | NO | Not checked | Invalid |
| 105 | NO | Not checked | Invalid |

### Important Engineering Point

Input validation should happen before applying the pass/fail condition.

Otherwise, invalid marks may accidentally produce a meaningful-looking result.

For example, `marks = 150` would satisfy `marks >= 40`, even though the input is invalid.

Bhai, isi liye validation important hai! 😭

---

# 🧩 17. UNDERSTANDING NESTED DECISIONS

Now let's understand a slightly more advanced decision structure.

## What Is a Nested Decision?

A nested decision occurs when one decision is placed inside another decision's execution path.

Example:

```text
IF age >= 18 THEN

    IF has_license = TRUE THEN

        DISPLAY "Can Drive"

    ELSE

        DISPLAY "License Required"

    END IF

ELSE

    DISPLAY "Underage"

END IF
```

### Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input age, license status/]
    B --> C{"age >= 18?"}
    C -->|NO| D[/Display Underage/]
    C -->|YES| E{"Has License?"}
    E -->|YES| F[/Display Can Drive/]
    E -->|NO| G[/Display License Required/]
    D --> H([STOP])
    F --> H
    G --> H
```

### Understand the Execution

First decision:

Is age at least 18?

If NO:

Display Underage.

If YES:

Check license status.

Second decision:

Does the person have a license?

If YES:

Display Can Drive.

If NO:

Display License Required.

### Dry Run

| Age | License | Output |
|---:|---|---|
| 16 | TRUE | Underage |
| 20 | TRUE | Can Drive |
| 20 | FALSE | License Required |
| 18 | TRUE | Can Drive |

### Important Note ⚠️

This is an educational logical example, not a complete legal driving-eligibility rule. Actual requirements depend on jurisdiction and vehicle category.

---

# 🧠 18. MULTIPLE CONDITIONS — AND, OR, NOT

BROOOO!!! Ab logical operators ko flowcharts mein represent karte hain! 🔥

Chapter 07 mein humne AND, OR aur NOT seekha tha.

Let's revise them.

## 18.1 AND Operator

AND returns TRUE only when all specified conditions are TRUE.

Truth table:

| A | B | A AND B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | FALSE |
| FALSE | TRUE | FALSE |
| FALSE | FALSE | FALSE |

### Example — Scholarship Eligibility

Assume:

- Percentage must be at least 85.
- Attendance must be at least 75.

Condition:

```text
percentage >= 85 AND attendance >= 75
```

Flowchart:

```mermaid
flowchart TD
    A([START]) --> B[/Input percentage, attendance/]
    B --> C{"percentage >= 85 AND attendance >= 75?"}
    C -->|TRUE| D[/Display Eligible/]
    C -->|FALSE| E[/Display Not Eligible/]
    D --> F([STOP])
    E --> F
```

### Dry Run

| Percentage | Attendance | Result |
|---:|---:|---|
| 90 | 80 | Eligible |
| 90 | 60 | Not Eligible |
| 80 | 90 | Not Eligible |
| 85 | 75 | Eligible |

Both conditions must be TRUE.

---

## 18.2 OR Operator

OR returns TRUE if at least one specified condition is TRUE.

Truth table:

| A | B | A OR B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE |

### Example — Access Eligibility

Assume a system allows access if:

- User is an administrator OR
- User has a valid access token.

Condition:

```text
is_admin = TRUE OR valid_token = TRUE
```

Flowchart:

```mermaid
flowchart TD
    A([START]) --> B[/Input admin status, token status/]
    B --> C{"Admin OR Valid Token?"}
    C -->|TRUE| D[/Display Access Allowed/]
    C -->|FALSE| E[/Display Access Denied/]
    D --> F([STOP])
    E --> F
```

### Dry Run

| Admin | Valid Token | Output |
|---|---|---|
| TRUE | TRUE | Allowed |
| TRUE | FALSE | Allowed |
| FALSE | TRUE | Allowed |
| FALSE | FALSE | Denied |

---

## 18.3 NOT Operator

NOT reverses a Boolean value.

| A | NOT A |
|---|---|
| TRUE | FALSE |
| FALSE | TRUE |

### Example

Condition:

```text
NOT is_blocked
```

If the user is not blocked, access may proceed to the next validation stage.

Flowchart:

```mermaid
flowchart TD
    A([START]) --> B[/Read blocked status/]
    B --> C{"NOT is_blocked?"}
    C -->|TRUE| D[/Continue Validation/]
    C -->|FALSE| E[/Display Account Blocked/]
    D --> F([STOP])
    E --> F
```

### Senior's Advice 🤝

Flowcharts mein complex conditions ko readable rakho.

Agar condition bahut lengthy hai, toh use meaningful intermediate conditions mein divide karna helpful ho sakta hai.

---

# 🛒 19. REAL-WORLD EXAMPLE — SHOPPING DISCOUNT SYSTEM

Ab ek practical example!

Imagine tum ek shopping application bana rahe ho.

Discount rules:

- Purchase amount at least ₹5000 → 10% discount.
- Otherwise, no discount.

For this example, assume the entered purchase amount is valid and non-negative.

### Pseudocode

```text
START

    INPUT amount

    IF amount >= 5000 THEN

        discount = amount * 0.10

    ELSE

        discount = 0

    END IF

    final_amount = amount - discount

    DISPLAY discount
    DISPLAY final_amount

STOP
```

### Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input amount/]
    B --> C{"amount >= 5000?"}
    C -->|YES| D["discount = amount * 0.10"]
    C -->|NO| E["discount = 0"]
    D --> F["final_amount = amount - discount"]
    E --> F
    F --> G[/Display discount, final amount/]
    G --> H([STOP])
```

### Dry Run 01

Input:

```text
amount = 6000
```

Condition:

```text
6000 >= 5000
```

TRUE.

Calculation:

```text
discount = 6000 * 0.10

discount = 600

final_amount = 6000 - 600

final_amount = 5400
```

Output:

```text
Discount = 600
Final Amount = 5400
```

### Dry Run 02

Input:

```text
amount = 3000
```

Condition:

```text
3000 >= 5000
```

FALSE.

Calculation:

```text
discount = 0

final_amount = 3000
```

Output:

```text
Discount = 0
Final Amount = 3000
```

### Engineering Observation 👨‍💻

Notice that both branches eventually join at:

```text
final_amount = amount - discount
```

This is a useful design pattern.

When alternative paths produce information needed by a common next operation, they can rejoin before that operation.

---

# 📱 20. REAL-WORLD EXAMPLE — SMARTPHONE BATTERY STATUS

BROOOOO!!! 😭🔋

Now let's connect flowchart logic to smartphone systems.

Imagine a battery monitoring application.

Battery classification:

| Percentage | Status |
|---|---|
| 80–100 | High |
| 40–79 | Medium |
| 20–39 | Low |
| 0–19 | Critical |

Assume the battery reading has already been validated to be between 0 and 100.

### Pseudocode

```text
START

    INPUT battery

    IF battery >= 80 THEN

        DISPLAY "High"

    ELSE IF battery >= 40 THEN

        DISPLAY "Medium"

    ELSE IF battery >= 20 THEN

        DISPLAY "Low"

    ELSE

        DISPLAY "Critical"

    END IF

STOP
```

### Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input battery/]
    B --> C{"battery >= 80?"}
    C -->|YES| D[/Display High/]
    C -->|NO| E{"battery >= 40?"}
    E -->|YES| F[/Display Medium/]
    E -->|NO| G{"battery >= 20?"}
    G -->|YES| H[/Display Low/]
    G -->|NO| I[/Display Critical/]
    D --> J([STOP])
    F --> J
    H --> J
    I --> J
```

### Dry Run

| Battery | First Decision | Second Decision | Third Decision | Output |
|---:|---|---|---|---|
| 95 | TRUE | — | — | High |
| 65 | FALSE | TRUE | — | Medium |
| 30 | FALSE | FALSE | TRUE | Low |
| 10 | FALSE | FALSE | FALSE | Critical |

### Important Observation

Order of conditions matters!

If we checked:

```text
battery >= 20
```

before:

```text
battery >= 80
```

then a battery level of 95 would also satisfy the first condition.

The algorithm might classify it incorrectly as Low.

**Decision order must be designed carefully when conditions overlap.**

---

# 🧪 21. PRACTICAL LABS — YOUR TURN, PROGRAMMER!

BHAIIII!!! 😈🔥

Ab tumhari actual practice start hoti hai.

Notebook kholo. Pen uthao. Diagram banao.

Aur haan, solution pehle mat dekhna! 😂

## 🟢 LAB 01 — Addition of Two Numbers

Input two numbers.

Calculate their sum.

Display the result.

**Concept:** Sequential flowchart.

## 🟢 LAB 02 — Area of a Circle

Input radius.

Calculate:

\[
Area = \pi r^2
\]

Display the area.

**Concept:** Input, processing and output.

## 🟢 LAB 03 — Simple Interest

Input P, R and T.

Calculate simple interest.

**Concept:** Sequential processing.

## 🟡 LAB 04 — Even or Odd

Input an integer.

Check whether it is even or odd.

**Concept:** Decision flowchart.

## 🟡 LAB 05 — Positive, Negative or Zero

Input a number.

Determine its classification.

**Concept:** Multiple decisions.

## 🟡 LAB 06 — Largest of Three Numbers

Input three numbers.

Display the largest number.

Also handle the possibility of equal values.

**Concept:** Nested decisions.

## 🟡 LAB 07 — Student Pass/Fail with Validation

Input marks.

Validate marks between 0 and 100.

Passing marks = 40.

Display the appropriate result.

**Concept:** Validation + decision branching.

## 🔴 LAB 08 — Electricity Bill Calculator

For this exercise, use the following illustrative tariff:

| Units | Rate |
|---|---:|
| First 100 units | ₹5 per unit |
| Next 100 units | ₹7 per unit |
| Above 200 units | ₹10 per unit |

Calculate the bill using slab-wise rates.

**Concept:** Multiple conditions and arithmetic processing.

## 🔴 LAB 09 — ATM Withdrawal Eligibility

Input:

- PIN validity.
- Withdrawal amount.
- Available balance.

Conditions:

- PIN must be valid.
- Withdrawal amount must be positive.
- Balance must be sufficient.

Display whether the withdrawal request can proceed.

**Concept:** Multiple decisions and validation.

## 🔴 LAB 10 — Smart Battery Classification

Input battery percentage.

Validate the range.

Classify battery level.

Display the result.

**Concept:** Multiple decision branches.

---

# 🧠 22. INTERACTIVE KNOWLEDGE CHECK

ARE BHAI!!! 😂

Ab thoda dimaag ka workout karte hain!

## Question 1

What is a sequential flowchart?

<details>
<summary>👀 Reveal Answer</summary>

A flowchart in which operations execute one after another in a predefined order without conditional branching or looping.

</details>

## Question 2

Which symbol represents a decision?

<details>
<summary>💎 Reveal Answer</summary>

Diamond.

</details>

## Question 3

Can a sequential flowchart contain an IF-ELSE decision?

<details>
<summary>🔥 Reveal Answer</summary>

No, not if it is purely sequential.

An IF-ELSE decision creates alternative execution paths.

</details>

## Question 4 — Predict the Output

```text
START

    INPUT a
    INPUT b

    sum = a + b

    DISPLAY sum

STOP
```

Input:

```text
a = 12
b = 18
```

<details>
<summary>😂 Reveal Answer</summary>

Output:

```text
30
```

</details>

## Question 5 — Decision Dry Run

```text
IF number > 0

    DISPLAY "Positive"

ELSE

    DISPLAY "Not Positive"

END IF
```

Input:

```text
number = 0
```

What will be displayed?

<details>
<summary>👀 Reveal Answer</summary>

`Not Positive`

Because:

```text
0 > 0
```

is FALSE.

</details>

## Question 6

What is the purpose of a nested decision?

<details>
<summary>🧠 Reveal Answer</summary>

A nested decision allows another condition to be evaluated inside an existing decision's execution path.

</details>

## Question 7

When should conditions using AND be TRUE?

<details>
<summary>🔥 Reveal Answer</summary>

Only when all specified conditions are TRUE.

</details>

## Question 8

Why is condition ordering important in a grading or battery classification algorithm?

<details>
<summary>💡 Reveal Answer</summary>

Because overlapping conditions can cause incorrect classifications if broader conditions are checked before more specific or higher-priority conditions.

</details>

---

# 📝 23. AKTU SEMESTER EXAMINATION PREPARATION

BHAI, AB EXAM MODE ON!!! 📚🔥

These are AKTU-oriented practice questions based on this chapter, not claims of verified official previous-year questions.

## 2-Mark Questions

1. Define a sequential flowchart.
2. Define a decision-based flowchart.
3. Which symbol represents arithmetic processing?
4. Which symbol is used for conditional branching?
5. What is the purpose of a decision branch?
6. What is a nested decision?
7. Define sequential execution.
8. What is the role of AND in a decision condition?
9. What is the difference between YES and NO branches?
10. Give two examples of decision-based flowcharts.

## 5-Mark Questions

1. Differentiate between sequential and decision-based flowcharts.
2. Draw a flowchart to calculate the area of a rectangle.
3. Draw a flowchart to determine whether a number is even or odd.
4. Explain nested decisions with a suitable example.
5. Draw a flowchart to determine whether a number is positive, negative or zero.
6. Explain the use of AND, OR and NOT in decision flowcharts.

## 10-Mark Questions

1. Explain sequential and decision-based flowcharts with suitable examples.
2. Draw and explain a flowchart to find the largest of three numbers.
3. Draw a flowchart for student pass/fail determination with input validation.
4. Design a flowchart for a simple interest calculator.
5. Explain multiple conditional branching using a suitable flowchart.
6. Design a flowchart for a shopping discount system.

### AKTU Answer-Writing Strategy 🎯

For a 10-mark flowchart question:

1. Write the problem statement.
2. Identify inputs.
3. Identify processing operations.
4. Identify conditions, if required.
5. Select correct symbols.
6. Draw the complete flowchart.
7. Explain the execution sequence.
8. Perform a small dry run.

**Important:** Diagram neatness, correct branch labels and logical completeness matter.

---

# 🎓 24. GATE CSE PRACTICE QUESTIONS

These are original GATE-style practice questions, not official GATE PYQs.

## Question 1 — MCQ

Which of the following represents a purely sequential flow?

A. IF-ELSE branching.

B. Operations executed one after another.

C. Conditional repetition.

D. Multiple decision paths.

<details>
<summary>Answer</summary>

**Correct Option: B**

</details>

## Question 2 — MCQ

Consider the condition:

```text
A AND B
```

When does it evaluate to TRUE?

A. Only when A is TRUE.

B. Only when B is TRUE.

C. When both A and B are TRUE.

D. When either A or B is TRUE.

<details>
<summary>Answer</summary>

**Correct Option: C**

</details>

## Question 3 — MSQ

Which of the following are valid uses of decision-based flowcharts?

A. Checking whether a number is even.

B. Checking whether a user is eligible.

C. Choosing a discount based on purchase amount.

D. Representing only a fixed sequence of arithmetic operations.

<details>
<summary>Answer</summary>

Correct options: **A, B and C.**

</details>

## Question 4 — NAT

Consider:

```text
IF x >= 10

    result = x * 2

ELSE

    result = x + 5

END IF
```

Find the result when:

```text
x = 8
```

<details>
<summary>Answer</summary>

Since:

```text
8 >= 10
```

is FALSE:

```text
result = 8 + 5

result = 13
```

Answer: **13**

</details>

## Question 5 — Conceptual

Why should invalid input be checked before applying the main business condition?

<details>
<summary>Answer</summary>

Because invalid values may accidentally satisfy the main condition and produce misleading results.

Validation ensures that subsequent processing operates on acceptable inputs.

</details>

---

# 🏗️ 25. PROFESSIONAL ENGINEERING ASSIGNMENT

# 📱 Project — Smart Student & Battery Decision System

BROOOOO!!! 😭🔥

Ab ek integrated assignment karte hain.

Tumhe ek simplified monitoring application design karni hai that processes student eligibility and battery status.

Haan bhai, dono ek hi assignment mein! 😂

## Part A — Student Eligibility

Requirements:

- Input percentage.
- Input attendance.
- Validate percentage between 0 and 100.
- Validate attendance between 0 and 100.
- Student is eligible if:
  - Percentage >= 60.
  - Attendance >= 75.

Both conditions must be satisfied.

## Part B — Battery Classification

Requirements:

- Input battery percentage.
- Validate range between 0 and 100.
- Classify battery as:
  - High.
  - Medium.
  - Low.
  - Critical.

Use the classification table from Section 20.

## Required Deliverables

1. Problem specification.
2. Input/output table.
3. Student eligibility flowchart.
4. Battery classification flowchart.
5. Decision conditions.
6. Dry runs.
7. Boundary test cases.
8. Error-handling paths.
9. Pseudocode for both algorithms.
10. Explanation of design decisions.

## Evaluation Rubric

| Evaluation Area | Marks |
|---|---:|
| Problem understanding | 10 |
| Sequential flowchart design | 10 |
| Decision flowchart design | 20 |
| Logical conditions | 15 |
| Input validation | 15 |
| Dry runs and test cases | 15 |
| Diagram quality | 10 |
| Documentation | 5 |
| **Total** | **100** |

### Professional Extension 🚀

Implement both flowcharts in C.

Then verify:

- Whether the program follows the flowchart.
- Whether every branch works correctly.
- Whether boundary values are handled correctly.
- Whether invalid input is rejected.

This is the bridge between algorithm design and software implementation.

---

# 🏆 26. CHAPTER MASTERY CHECKLIST

Before moving ahead, check yourself.

| Skill | Status |
|---|---|
| Define sequential flowcharts | ☐ |
| Explain decision-based flowcharts | ☐ |
| Draw addition flowchart | ☐ |
| Draw area calculation flowchart | ☐ |
| Draw simple interest flowchart | ☐ |
| Draw even/odd flowchart | ☐ |
| Draw positive/negative/zero flowchart | ☐ |
| Draw largest-of-two flowchart | ☐ |
| Design nested decisions | ☐ |
| Represent AND/OR/NOT conditions | ☐ |
| Handle multiple decision branches | ☐ |
| Perform dry runs | ☐ |
| Validate input | ☐ |
| Test boundary cases | ☐ |

### Mastery Levels

- **Beginner:** You can draw basic sequential flowcharts.
- **Developing:** You can construct simple IF-ELSE diagrams.
- **Intermediate:** You can design nested decisions and multiple branches.
- **Strong:** You can handle complex conditions and input validation.
- **Engineering Ready:** You can convert real-world requirements into tested flowcharts and pseudocode.

---

# 🔮 27. WHAT'S NEXT?

BROOOOOOO!!! 🎉😭🔥

Chapter 12 COMPLETE!!!

Look at our journey:

| Chapter | Topic |
|---|---|
| 10 | Introduction to Flowcharts |
| 11 | Flowchart Construction Rules |
| 12 | Sequential & Decision Flowcharts |

Ab tumhe pata hai:

- Sequential execution kaise represent karna hai.
- Input/output operations kaise draw karne hain.
- Arithmetic processing kaise show karni hai.
- IF-ELSE decisions kaise represent karne hain.
- Nested conditions kaise design karni hain.
- AND, OR, NOT kaise use karne hain.

BUT WAITTT!!! 👀

Abhi humne ek cheez ko detail mein explore nahi kiya...

**LOOPS IN FLOWCHARTS!!!** 🔁

Imagine tumhe 1 se 100 tak numbers display karne hain.

Kya tum 100 rectangles banaoge?

BHAI LAPTOP KO BHI JEENE DE!!! 😭💀

No!

We will use loop-based flowcharts.

And that's exactly what comes next!

# 🔁 CHAPTER 13 — LOOP-BASED FLOWCHARTS

Next chapter mein hum seekhenge:

- Iterative flowchart design.
- Loop representation.
- Entry-controlled loops.
- Exit-controlled loops.
- WHILE-style flowcharts.
- REPEAT-UNTIL-style flowcharts.
- FOR-style flowcharts.
- Nested loops.
- Loop termination paths.
- Infinite-loop detection.
- Real-world loop-based systems.

**Ab hum flowcharts ko repeat karna bhi sikhayenge!** 😂🔥

---

# ❤️ A FINAL MESSAGE FROM YOUR SENIOR

Bhai, ek important baat.

Aaj tumne do fundamental execution structures ko visually represent karna seekha:

1. Sequential execution.
2. Conditional execution.

Ye dono programming ke core building blocks hain.

Real software mein bhi operations sequence mein execute hote hain aur conditions ke basis par different paths follow karte hain.

Chahe tum:

- C program likh rahe ho. 💻
- Android application develop kar rahe ho. 📱
- Linux utility build kar rahe ho. 🐧
- Banking workflow design kar rahe ho. 🏦
- Embedded system bana rahe ho. 🔌

Tumhe sequence aur decisions samajhne hi padenge.

Aur yaad rakh:

**Don't just draw the flowchart. Understand why every arrow goes where it goes.** 🧠

Ab jao, LAB 06 — Largest of Three Numbers solve karo.

Aur haan...

Agar teen numbers mein largest find karte waqt khud confuse ho gaye, toh numbers ko blame mat karna. 😂😭

**KEEP THINKING, KEEP BUILDING, KEEP DEBUGGING!** 🚀❤️🤝

See you in Chapter 13, mere future engineer!!! 🔥
