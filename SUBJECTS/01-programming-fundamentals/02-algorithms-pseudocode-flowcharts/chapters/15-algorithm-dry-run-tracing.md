# 🧪 Chapter 15 — Algorithm Dry Runs & Tracing
## 🔍 Manual Execution, Variable Tracking, Trace Tables, Loop Tracing & Debugging

> 📚 **Subject:** Programming Fundamentals & Multi-Language Foundations  
> 📦 **Module:** 02 — Algorithms, Pseudocode & Flowcharts  
> 🎯 **Level:** Beginner → Intermediate  
> ⏳ **Estimated Time:** 3–4 Hours  
> 🧠 **Prerequisites:** Algorithms, Pseudocode, Sequential Algorithms, Decision-Based Pseudocode, Iterative Pseudocode, Modular Pseudocode, Flowcharts  
> 💻 **Practical Focus:** Manual algorithm execution, debugging and logical verification  
> 🎓 **Academic Focus:** AKTU Semester Examinations + GATE CSE Foundations

---

# 🎬 1. BROOOOO!!! Aaj Hum Algorithm Ka POST-MORTEM Karenge!!! 😭🔍

Bhaiiiii!!! ❤️

Imagine karo tumne ek algorithm banaya hai jo do numbers ka sum calculate karta hai.

Algorithm:

```text
START

INPUT A, B

SUM = A + B

PRINT SUM

STOP
```

Tumne algorithm likha. ✔️

Pseudocode bhi correct hai. ✔️

Flowchart bhi bana diya. ✔️

Ab input dete hain:

```text
A = 10
B = 20
```

Expected output:

```text
30
```

Easy hai na? 😎

Lekin ab imagine karo algorithm thoda complicated hai:

```text
START

i = 1
sum = 0

WHILE i <= 5

    sum = sum + i
    i = i + 1

END WHILE

PRINT sum

STOP
```

Ab bata...

- `i` ki value har iteration mein kya hogi? 🤔
- `sum` kaise change hoga? 🧮
- Loop kitni baar execute hoga? 🔁
- Final output kya hoga? 👀

Agar tumhe ye sab manually calculate karna pad raha hai, toh congratulations bhai!

**Tum DRY RUN kar rahe ho!!!** 😭🔥

Aur aaj ka chapter isi skill ko master karne ke baare mein hai.

## 🧠 Real-Life Analogy — Recipe Follow Karna

Socho tum Maggi bana rahe ho. 🍜😂

Instructions:

1. Water heat karo.
2. Masala add karo.
3. Noodles add karo.
4. Cook karo.
5. Serve karo.

Ab agar tum step 3 skip kar doge toh kya hoga?

Noodles mein masala nahi hoga! 😭

Agar tum water add karne se pehle noodles cook karne lagoge toh problem hogi.

Matlab execution order matters!

Exactly isi tarah computer algorithm ke instructions ko sequence mein execute karta hai.

**Dry run ka purpose hai algorithm ko manually execute karke dekhna ki har step par kya ho raha hai.**

---

# 🎯 2. Learning Outcomes — Aaj Kya Seekhoge?

Chapter complete karne ke baad tum:

- 🧪 Dry run ka meaning aur purpose explain kar paoge.
- 🔍 Algorithm ko manually execute kar paoge.
- 📦 Variables ki values track kar paoge.
- 📊 Trace tables create kar paoge.
- ➡️ Sequential execution trace kar paoge.
- 🔀 Conditional statements ka execution trace kar paoge.
- 🔁 Loops ki iterations track kar paoge.
- 🔂 Nested loops ka execution trace kar paoge.
- 🧩 Function aur modular algorithm calls trace kar paoge.
- 🎯 Boundary conditions test kar paoge.
- 🐛 Logical errors identify kar paoge.
- 🛠️ Dry runs ki help se debugging kar paoge.

Aur sabse important...

**Tum algorithm ko sirf read nahi karoge — tum uske execution ke andar ghuskar samjhoge!** 🧠🔥

---

# 🔍 3. What Is a Dry Run?

Chalo sabse pehle definition samajhte hain.

### 📘 Definition

A dry run is the manual execution of an algorithm using specific input values to observe and verify its behaviour step by step.

Simple Hinglish mein:

**Computer ko algorithm execute karne dene se pehle hum khud uske instructions follow karte hain aur har step ka result note karte hain.**

Is process ko dry run kehte hain.

### 🧠 Example

Algorithm:

```text
START

A = 5
B = 10

C = A + B

PRINT C

STOP
```

Ab manually execute karte hain.

| Step | Instruction | A | B | C |
|---|---|---:|---:|---:|
| 1 | A = 5 | 5 | — | — |
| 2 | B = 10 | 5 | 10 | — |
| 3 | C = A + B | 5 | 10 | 15 |
| 4 | PRINT C | 5 | 10 | 15 |

Final Output:

```text
15
```

Bhai, notice kiya? 👀

Humne har instruction execute ki aur variable ki updated value note ki.

Yahi manual tracing hai.

### 🎯 Why Do We Perform Dry Runs?

| Purpose | Explanation |
|---|---|
| Verify Logic | Algorithm expected result de raha hai ya nahi |
| Track Variables | Variables ki changing values observe karna |
| Detect Errors | Logical mistakes identify karna |
| Understand Loops | Iterations aur termination samajhna |
| Verify Conditions | TRUE/FALSE decisions check karna |
| Test Edge Cases | Boundary inputs ka behaviour verify karna |
| Debugging | Error ka possible source locate karna |

### 😈 Senior Challenge

Algorithm:

```text
x = 4
y = 6
z = x * y
PRINT z
```

Output kya hoga?

<details>
<summary>👀 Answer reveal karo</summary>

```text
24
```

Because:

`z = 4 × 6 = 24`

Bhai, easy warm-up tha! 😂🔥

</details>

---

# 🧩 4. Understanding Variables During Execution

BROOO!!! 😭

Ab ek bahut important concept.

Computer mein variable ko tum ek storage location ke naam ki tarah imagine kar sakte ho.

Example:

```text
age = 20
```

Matlab variable `age` ke andar value `20` assign ki gayi hai.

### 📦 Variable Tracking

Suppose:

```text
x = 10
x = 20
x = 30
```

Ab final value kya hogi?

Obviously:

```text
x = 30
```

Kyun?

Kyunki har assignment statement previous value ko replace kar raha hai.

### 🎨 Visual Representation

```text
Instruction 1:
x = 10

┌─────────────┐
│ x = 10      │
└─────────────┘

Instruction 2:
x = 20

┌─────────────┐
│ x = 20      │
└─────────────┘

Instruction 3:
x = 30

┌─────────────┐
│ x = 30      │
└─────────────┘
```

### ⚠️ Important: Assignment vs Mathematical Equality

Bhai, programming mein:

```text
x = x + 1
```

Mathematical equation ki tarah interpret mat karna! 😭

Programming mein iska meaning hai:

1. Current value of `x` read karo.
2. Usmein 1 add karo.
3. New result ko `x` mein store karo.

Example:

```text
x = 5
x = x + 1
```

Calculation:

```text
x = 5 + 1
x = 6
```

### 🧠 Senior Question

```text
a = 10
a = a * 2
a = a - 5
```

Final value?

<details>
<summary>🔥 Answer</summary>

Initial:

`a = 10`

Second instruction:

`a = 10 × 2 = 20`

Third instruction:

`a = 20 - 5 = 15`

Final value:

**15**

</details>

---

# 📊 5. What Is a Trace Table?

Ab aate hain chapter ke sabse important practical tool par.

## 📘 Definition

A trace table is a tabular representation used to record the values of variables and the execution state of an algorithm at different steps or iterations.

Simple language:

Ek table jisme hum algorithm execute karte waqt variables ki values note karte hain.

### 🎯 Why Trace Tables?

Suppose algorithm mein 5 variables hain aur 10 iterations hain.

Agar tum har value yaad rakhne ki koshish karoge toh dimaag hang ho jayega. 😭💀

Trace table sab kuch organized rakhta hai.

### Example

```text
a = 2
b = 3

c = a + b
a = c * 2
b = a - 1

PRINT a, b, c
```

### Trace Table

| Step | Instruction | a | b | c |
|---|---|---:|---:|---:|
| 1 | a = 2 | 2 | — | — |
| 2 | b = 3 | 2 | 3 | — |
| 3 | c = a + b | 2 | 3 | 5 |
| 4 | a = c * 2 | 10 | 3 | 5 |
| 5 | b = a - 1 | 10 | 9 | 5 |

Output:

```text
10 9 5
```

### 🧠 Trace Table Banane Ke Rules

1. Variables identify karo.
2. Har variable ke liye separate column banao.
3. Execution order follow karo.
4. Assignment ke baad updated value note karo.
5. Conditions ka result separately record karo.
6. Loops mein har iteration ka record rakho.
7. Final output verify karo.

### 💡 Senior Tip

Agar algorithm mein `i`, `sum`, `count` aur `flag` hain, toh table mein in sabke columns hone chahiye.

Kisi variable ko ignore mat karna.

Warna dry run ke beech mein tum khud hi apne algorithm se haar jaoge. 😂

---

# ➡️ 6. Sequential Algorithm Tracing

Sequential algorithm mein instructions ek ke baad ek execute hoti hain.

No decisions.

No loops.

No jumping.

Bas straight execution! 😎

### 📘 Example: Calculate Simple Interest

Formula:

```text
SI = (P * R * T) / 100
```

Algorithm:

```text
START

INPUT P, R, T

SI = (P * R * T) / 100

PRINT SI

STOP
```

Input:

```text
P = 5000
R = 5
T = 2
```

### Step-by-Step Execution

Step 1:

```text
P = 5000
R = 5
T = 2
```

Step 2:

```text
SI = (5000 * 5 * 2) / 100
```

Step 3:

```text
SI = 50000 / 100
```

Step 4:

```text
SI = 500
```

### Trace Table

| Step | Operation | P | R | T | SI |
|---|---|---:|---:|---:|---:|
| 1 | Input | 5000 | 5 | 2 | — |
| 2 | Calculate SI | 5000 | 5 | 2 | 500 |
| 3 | Print SI | 5000 | 5 | 2 | 500 |

Final Output:

```text
500
```

### 🎨 Flowchart Connection

```mermaid
flowchart TD
    A([START]) --> B[/INPUT P, R, T/]
    B --> C[SI = P * R * T / 100]
    C --> D[/PRINT SI/]
    D --> E([STOP])
```

### 😈 Your Turn

Input:

```text
P = 2000
R = 10
T = 3
```

Simple Interest calculate karo.

<details>
<summary>🔥 Reveal Answer</summary>

```text
SI = (2000 * 10 * 3) / 100
SI = 60000 / 100
SI = 600
```

Answer = **600**

</details>

---

# 🔀 7. Decision-Based Algorithm Tracing

Bhai, ab sequential se thoda interesting level par aate hain.

Decision-based algorithms mein condition evaluate hoti hai.

Condition ka result:

- TRUE
- FALSE

Aur uske according different execution paths select hote hain.

### 📘 Example: Even or Odd

Algorithm:

```text
START

INPUT N

IF N MOD 2 = 0 THEN
    PRINT "Even"
ELSE
    PRINT "Odd"
END IF

STOP
```

### 🧠 What Is MOD?

`MOD` operator remainder return karta hai.

Examples:

```text
10 MOD 2 = 0
11 MOD 2 = 1
15 MOD 2 = 1
20 MOD 2 = 0
```

Even number ko 2 se divide karne par remainder 0 hota hai.

### Dry Run 1

Input:

```text
N = 8
```

Condition:

```text
8 MOD 2 = 0
```

Result:

```text
TRUE
```

Execution:

```text
PRINT "Even"
```

Output:

```text
Even
```

### Dry Run 2

Input:

```text
N = 7
```

Condition:

```text
7 MOD 2 = 0
```

Result:

```text
FALSE
```

Execution:

```text
PRINT "Odd"
```

Output:

```text
Odd
```

### 📊 Trace Table

| Input N | N MOD 2 | Condition | Executed Branch | Output |
|---:|---:|---|---|---|
| 8 | 0 | TRUE | IF | Even |
| 7 | 1 | FALSE | ELSE | Odd |
| 0 | 0 | TRUE | IF | Even |
| -4 | 0 | TRUE | IF | Even |

### 🎨 Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/INPUT N/]
    B --> C{N MOD 2 = 0?}
    C -- Yes --> D[/PRINT Even/]
    C -- No --> E[/PRINT Odd/]
    D --> F([STOP])
    E --> F
```

### 🧠 Senior Challenge

Input:

```text
N = -7
```

Even ya Odd?

<details>
<summary>👀 Answer</summary>

Odd!

`-7 MOD 2` ka remainder convention language ke according represent ho sakta hai, lekin divisibility by 2 ke perspective se -7 is odd.

</details>

---

# 🔀 8. Tracing Nested IF Statements

Bhai, nested decisions mein students often galti karte hain.

Kyun?

Kyunki ek condition ke andar doosri condition hoti hai.

Chalo properly trace karte hain.

### Example: Find the Largest of Three Numbers

Algorithm:

```text
INPUT A, B, C

IF A >= B THEN

    IF A >= C THEN
        PRINT A
    ELSE
        PRINT C
    END IF

ELSE

    IF B >= C THEN
        PRINT B
    ELSE
        PRINT C
    END IF

END IF
```

Input:

```text
A = 10
B = 25
C = 15
```

### Step-by-Step Tracing

First condition:

```text
A >= B
10 >= 25
```

FALSE.

Therefore, ELSE branch execute hogi.

Next condition:

```text
B >= C
25 >= 15
```

TRUE.

Therefore:

```text
PRINT B
```

Output:

```text
25
```

### Trace Table

| Step | Condition | Result | Action |
|---|---|---|---|
| 1 | A >= B | FALSE | Enter ELSE |
| 2 | B >= C | TRUE | Print B |
| 3 | — | — | Stop |

### 🧠 Another Test

Input:

```text
A = 50
B = 30
C = 40
```

<details>
<summary>🔥 Step-by-step answer</summary>

First:

`50 >= 30` → TRUE

Second:

`50 >= 40` → TRUE

Therefore:

Print A.

Output:

```text
50
```

</details>

### ⚠️ Important Edge Case

Input:

```text
A = 10
B = 10
C = 10
```

Output:

```text
10
```

The algorithm still works because it uses `>=`.

Agar tum `>` use karte, toh equality cases ko carefully handle karna padta.

---

# 🔁 9. Loop Tracing — Ab Asli Game Shuru!!! 😭🔥

BROOOOO!!!

Ye section bahut important hai.

Loops mein ek variable multiple times update hota hai.

Isliye trace table mein har iteration separately record karna zaroori hai.

### 📘 Example: Print Numbers from 1 to 5

Algorithm:

```text
i = 1

WHILE i <= 5

    PRINT i
    i = i + 1

END WHILE
```

### Step 1 — Initialization

```text
i = 1
```

### Step 2 — Condition

```text
i <= 5
```

TRUE.

### Step 3 — Body

```text
PRINT i
```

Output:

```text
1
```

### Step 4 — Update

```text
i = i + 1
```

Now:

```text
i = 2
```

Phir condition check hogi.

Ye process repeat hoga.

### 📊 Complete Trace Table

| Iteration | i Before | Condition `i <= 5` | Output | i After |
|---|---:|---|---:|---:|
| 1 | 1 | TRUE | 1 | 2 |
| 2 | 2 | TRUE | 2 | 3 |
| 3 | 3 | TRUE | 3 | 4 |
| 4 | 4 | TRUE | 4 | 5 |
| 5 | 5 | TRUE | 5 | 6 |
| 6 | 6 | FALSE | — | 6 |

Final Output:

```text
1 2 3 4 5
```

### 🎨 Execution Flow

```mermaid
flowchart TD
    A([START]) --> B[i = 1]
    B --> C{i <= 5?}
    C -- TRUE --> D[/PRINT i/]
    D --> E[i = i + 1]
    E --> C
    C -- FALSE --> F([STOP])
```

### 😈 Senior Question

Condition `i <= 5` kitni baar evaluate hui?

<details>
<summary>🔥 Answer</summary>

6 times!

- 5 times TRUE.
- 1 time FALSE.

Students often count only successful iterations and forget the final FALSE condition check.

</details>

---

# 🧮 10. Tracing Accumulators and Counters

Bhai, ye dono concepts tumne Chapter 13 mein padhe the.

Ab unka dry run karna seekhte hain.

## 10.1 Accumulator Tracing

Algorithm:

```text
sum = 0
i = 1

WHILE i <= 4

    sum = sum + i
    i = i + 1

END WHILE

PRINT sum
```

### Dry Run

Initial values:

```text
sum = 0
i = 1
```

Iteration 1:

```text
sum = 0 + 1 = 1
i = 2
```

Iteration 2:

```text
sum = 1 + 2 = 3
i = 3
```

Iteration 3:

```text
sum = 3 + 3 = 6
i = 4
```

Iteration 4:

```text
sum = 6 + 4 = 10
i = 5
```

Condition:

```text
5 <= 4
```

FALSE.

Final result:

```text
10
```

### 📊 Trace Table

| Iteration | i | sum Before | sum After | i After |
|---|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 | 2 |
| 2 | 2 | 1 | 3 | 3 |
| 3 | 3 | 3 | 6 | 4 |
| 4 | 4 | 6 | 10 | 5 |

## 10.2 Counter Tracing

Algorithm:

```text
count = 0
i = 1

WHILE i <= 10

    IF i MOD 2 = 0 THEN
        count = count + 1
    END IF

    i = i + 1

END WHILE

PRINT count
```

Objective:

Count even numbers from 1 to 10.

### 📊 Trace Table

| i | Is Even? | count Before | count After |
|---:|---|---:|---:|
| 1 | No | 0 | 0 |
| 2 | Yes | 0 | 1 |
| 3 | No | 1 | 1 |
| 4 | Yes | 1 | 2 |
| 5 | No | 2 | 2 |
| 6 | Yes | 2 | 3 |
| 7 | No | 3 | 3 |
| 8 | Yes | 3 | 4 |
| 9 | No | 4 | 4 |
| 10 | Yes | 4 | 5 |

Final Output:

```text
5
```

### 🧠 Senior Challenge

Agar range 1 to 20 kar dein, toh even numbers ka count kitna hoga?

<details>
<summary>🔥 Answer</summary>

10.

Even numbers:

2, 4, 6, 8, 10, 12, 14, 16, 18, 20.

</details>

---

# 🔂 11. Nested Loop Tracing

BROOOOO!!! 😭💀

Ab nested loops ko trace karte hain.

Ye topic students ko initially confusing lag sakta hai, but tension nahi.

Senior hai na! 🤝😂

### Example: Nested Loop

```text
FOR i = 1 TO 2

    FOR j = 1 TO 3

        PRINT i, j

    END FOR

END FOR
```

### Step-by-Step Execution

Outer loop starts:

```text
i = 1
```

Inner loop:

```text
j = 1
j = 2
j = 3
```

Then outer loop updates:

```text
i = 2
```

Inner loop executes again:

```text
j = 1
j = 2
j = 3
```

### 📊 Trace Table

| Execution | i | j | Output |
|---|---:|---:|---|
| 1 | 1 | 1 | 1, 1 |
| 2 | 1 | 2 | 1, 2 |
| 3 | 1 | 3 | 1, 3 |
| 4 | 2 | 1 | 2, 1 |
| 5 | 2 | 2 | 2, 2 |
| 6 | 2 | 3 | 2, 3 |

Final Output:

```text
1, 1
1, 2
1, 3
2, 1
2, 2
2, 3
```

Total inner-body executions:

```text
2 × 3 = 6
```

### 🎨 Execution Structure

```mermaid
flowchart TD
    A([START]) --> B[i = 1]
    B --> C{i <= 2?}
    C -- No --> Z([STOP])
    C -- Yes --> D[j = 1]
    D --> E{j <= 3?}
    E -- Yes --> F[/PRINT i, j/]
    F --> G[j = j + 1]
    G --> E
    E -- No --> H[i = i + 1]
    H --> C
```

### 😈 Challenge — Predict Output

```text
FOR i = 1 TO 3

    FOR j = 1 TO 2

        PRINT "*"

    END FOR

END FOR
```

How many stars will be printed?

<details>
<summary>🔥 Answer</summary>

Outer loop: 3 iterations.

Inner loop: 2 iterations.

Total:

```text
3 × 2 = 6
```

Six stars will be printed.

</details>

### ⚠️ Important Tracing Rule

For every new outer-loop iteration, check whether the inner-loop variable is initialized again.

This is critical when tracing nested loops.

---

# 🎯 12. Boundary-Condition Tracing

Bhai, ab ek professional debugging concept.

Imagine karo algorithm 1 se 10 tak numbers process karta hai.

Tumne sirf input 5 test kiya.

Kya iska matlab algorithm definitely correct hai?

Bilkul nahi! 😭

Ho sakta hai input 1 par fail ho.

Ho sakta hai input 10 par wrong result de.

Ho sakta hai input 0 par unexpected behaviour aaye.

Isi liye boundary conditions test karna important hai.

## 📘 Definition

Boundary-condition testing is the process of testing an algorithm using values at, near, and around the boundaries of its valid input range.

### Example: Age Validation

Requirement:

```text
Valid age = 18 to 60
```

Condition:

```text
age >= 18 AND age <= 60
```

### Test Inputs

| Test Input | Expected Result |
|---:|---|
| 17 | Invalid |
| 18 | Valid |
| 19 | Valid |
| 59 | Valid |
| 60 | Valid |
| 61 | Invalid |

### 🧠 Why Test These Values?

Because mistakes commonly occur around boundaries.

For example, developer accidentally writes:

```text
age > 18 AND age < 60
```

Now:

- 18 becomes invalid.
- 60 becomes invalid.

But requirement says both are valid!

This is a boundary-condition defect.

### 🎯 Three Useful Categories

| Category | Example for valid range 18–60 |
|---|---|
| Below boundary | 17 |
| At boundary | 18 and 60 |
| Above boundary | 61 |

Also test representative values inside the valid range.

### 😈 Senior Challenge

Requirement:

```text
Marks must be between 0 and 100 inclusive.
```

Which condition is correct?

A.

```text
marks > 0 AND marks < 100
```

B.

```text
marks >= 0 AND marks <= 100
```

<details>
<summary>🔥 Answer</summary>

**Option B**

Because the requirement says inclusive.

Both 0 and 100 are valid.

</details>

---

# 🐛 13. Debugging Through Dry Runs

BROOOOO!!! 😭🔥

Ab hum dry run ko debugging mein use karenge.

### 📘 What Is Debugging?

Debugging is the process of identifying, analyzing and correcting defects in a program or algorithm.

Simple Hinglish:

Program mein galti kahan hai, kyun hai aur kaise fix karni hai — ye process debugging hai.

### Example: Find the Logical Error

Requirement:

Calculate the sum of numbers from 1 to 5.

Given algorithm:

```text
sum = 0
i = 1

WHILE i <= 5

    sum = sum + i
    i = i + 2

END WHILE

PRINT sum
```

Expected:

```text
1 + 2 + 3 + 4 + 5 = 15
```

But algorithm kya calculate karega?

Let's trace.

### Trace Table

| Iteration | i | sum Before | sum After | i After |
|---|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 | 3 |
| 2 | 3 | 1 | 4 | 5 |
| 3 | 5 | 4 | 9 | 7 |

Condition:

```text
7 <= 5
```

FALSE.

Actual Output:

```text
9
```

Expected Output:

```text
15
```

### 🕵️ Identify the Error

Update statement:

```text
i = i + 2
```

Problem:

Algorithm only processes odd numbers.

Correct statement:

```text
i = i + 1
```

### 🧠 Debugging Process

```mermaid
flowchart TD
    A([START]) --> B[Execute Dry Run]
    B --> C[Record Variable Values]
    C --> D{Actual Output = Expected Output?}
    D -- Yes --> E[Logic Passes This Test]
    D -- No --> F[Identify Incorrect Step]
    F --> G[Analyze Root Cause]
    G --> H[Correct Algorithm]
    H --> B
    E --> I([STOP])
```

### ⚠️ Important Engineering Note

A successful dry run for one input does not prove that an algorithm is correct for all possible inputs.

You need multiple test cases, including:

- Normal inputs.
- Boundary inputs.
- Invalid inputs.
- Special cases.

---

# 🚦 14. Sentinel-Controlled Loop Tracing

Bhai, ab ek practical concept.

Imagine tumhe user se numbers input karne hain, but tumhe nahi pata user kitne numbers enter karega.

Kya tum fixed 10 iterations laga doge?

Maybe not.

Instead, we can use a sentinel value.

## 📘 Definition

A sentinel-controlled loop is a loop that continues processing input until a predefined special value, called a sentinel, is entered.

Example:

```text
-1
```

Suppose user keeps entering numbers.

When user enters `-1`, input processing stops.

### Algorithm

```text
sum = 0

INPUT number

WHILE number != -1

    sum = sum + number

    INPUT number

END WHILE

PRINT sum
```

### Input Sequence

```text
10
20
30
-1
```

### Trace Table

| Attempt | Input | Condition `number != -1` | sum Before | sum After |
|---|---:|---|---:|---:|
| 1 | 10 | TRUE | 0 | 10 |
| 2 | 20 | TRUE | 10 | 30 |
| 3 | 30 | TRUE | 30 | 60 |
| 4 | -1 | FALSE | 60 | 60 |

Final Output:

```text
60
```

### 🎨 Flowchart

```mermaid
flowchart TD
    A([START]) --> B[sum = 0]
    B --> C[/INPUT number/]
    C --> D{number != -1?}
    D -- Yes --> E[sum = sum + number]
    E --> C
    D -- No --> F[/PRINT sum/]
    F --> G([STOP])
```

### 🧠 Important Observation

Sentinel value `-1` is not included in the sum.

Why?

Because condition FALSE hote hi loop body execute nahi hoti.

### 😈 Challenge

Input:

```text
5
7
3
-1
```

Output?

<details>
<summary>🔥 Answer</summary>

```text
5 + 7 + 3 = 15
```

Sentinel `-1` is excluded.

</details>

### ⚠️ Engineering Warning

Sentinel value should be chosen carefully.

Agar valid input bhi `-1` ho sakta hai, toh `-1` ko sentinel banana inappropriate ho sakta hai.

---

# 🧩 15. Modular Algorithm Tracing

Ab Chapter 09 ka connection yaad karo! 😎

Humne procedures, functions, parameters aur return values padhe the.

Ab dekhenge ki function call ke through execution kaise trace hota hai.

### Example

```text
FUNCTION Square(x)

    result = x * x

    RETURN result

END FUNCTION


START

    a = 5

    b = Square(a)

    PRINT b

STOP
```

### Step-by-Step Execution

Step 1:

```text
a = 5
```

Step 2:

```text
b = Square(a)
```

Function call hota hai.

Argument:

```text
x = 5
```

Step 3:

Function calculate karta hai:

```text
result = 5 * 5
result = 25
```

Step 4:

```text
RETURN 25
```

Step 5:

Returned value `b` mein store hoti hai.

```text
b = 25
```

Step 6:

```text
PRINT b
```

Output:

```text
25
```

### 📊 Trace Table

| Step | Execution | a | x | result | b |
|---|---|---:|---:|---:|---:|
| 1 | a = 5 | 5 | — | — | — |
| 2 | Call Square(a) | 5 | 5 | — | — |
| 3 | result = x * x | 5 | 5 | 25 | — |
| 4 | Return result | 5 | — | — | 25 |
| 5 | Print b | 5 | — | — | 25 |

### 🧠 Important Concept

Function ke andar local variable `x` aur `result` ka scope function tak limited hai in this example.

Function return karne ke baad control calling module mein wapas aata hai.

### 😈 Your Turn

What will be returned?

```text
FUNCTION Multiply(a, b)

    RETURN a * b

END FUNCTION

x = Multiply(4, 5)
```

<details>
<summary>🔥 Answer</summary>

```text
20
```

</details>

---

# 🧠 16. Common Errors Found Through Tracing

Bhai, ab ek consolidated error list dekhte hain.

| Error | Example | Problem |
|---|---|---|
| Incorrect Initialization | `sum = 1` instead of `sum = 0` | Wrong starting result |
| Wrong Update | `i = i + 2` | Skips values |
| Incorrect Condition | `i < 5` instead of `i <= 5` | Missing boundary value |
| Missing Update | No counter increment | Possible infinite loop |
| Wrong Branch | Incorrect TRUE/FALSE path | Wrong execution |
| Accumulator Reset | `sum = 0` inside loop | Previous result lost |
| Counter Reset | Incorrect counter initialization | Incorrect counting |
| Wrong Sentinel | Sentinel overlaps valid input | Premature termination |
| Missing Input | No new input in sentinel loop | Same value may repeat |
| Incorrect Nested Loop Reset | Inner variable not reinitialized | Missing iterations |

### 🚨 Senior's Debugging Checklist

Whenever an algorithm gives the wrong output, ask:

1. Are all variables initialized correctly?
2. Is the execution order correct?
3. Are arithmetic expressions evaluated correctly?
4. Are conditions evaluated correctly?
5. Is the correct branch selected?
6. Are loop counters updated correctly?
7. Are accumulators maintained correctly?
8. Are nested loops traced independently?
9. Are boundary values handled correctly?
10. Does the algorithm terminate?

---

# 💻 17. Dry Run vs Actual Program Execution

Bhai, ek important distinction samajh.

Dry run aur actual execution related hain, but same thing nahi hain.

| Dry Run | Actual Execution |
|---|---|
| Performed manually | Performed by computer |
| Usually uses paper or trace tables | Uses executable program |
| Helps understand logic | Produces runtime behaviour |
| Can identify logical mistakes | Can reveal logical and runtime errors |
| No compiler required | Language-specific execution environment required |
| Human tracks values | Computer manages memory and variables |

### 🧠 Example

Algorithm:

```text
x = 5
y = 10
z = x + y
PRINT z
```

Dry run:

You manually calculate:

```text
z = 15
```

Actual C execution:

```c
#include <stdio.h>

int main(void) {
    int x = 5;
    int y = 10;
    int z = x + y;

    printf("%d\n", z);

    return 0;
}
```

Computer executes the compiled program and prints:

```text
15
```

### ⚠️ Important

Dry run algorithmic reasoning verify karne ka useful method hai.

But it does not replace:

- Compilation.
- Runtime testing.
- Automated testing.
- Debugger-based inspection.
- Memory and performance analysis.

Professional software development mein ye techniques complementary hoti hain.

---

# 🛠️ 18. Practical Lab — Become a Human Debugger!

BROOOOO!!! 😭🔥

Ab theory band.

Ab tumhari practice hogi.

Har problem ke liye:

1. Algorithm read karo.
2. Variables identify karo.
3. Trace table banao.
4. Step-by-step execute karo.
5. Final output predict karo.
6. Expected output se compare karo.

## 🧪 Lab 01 — Variable Tracking

```text
a = 5
b = 3

a = a + b
b = a - b
a = a - b

PRINT a, b
```

Task:

Find final values of `a` and `b`.

## 🧪 Lab 02 — Arithmetic Tracing

```text
x = 10
y = 4

z = x * 2 + y

PRINT z
```

Task:

Calculate `z`.

## 🧪 Lab 03 — Decision Tracing

```text
INPUT marks

IF marks >= 40
    PRINT "PASS"
ELSE
    PRINT "FAIL"
END IF
```

Test inputs:

- 39
- 40
- 41
- 0
- 100

## 🧪 Lab 04 — Largest of Three Numbers

Trace the algorithm using:

```text
A = 15
B = 25
C = 20
```

Then test:

```text
A = 10
B = 10
C = 10
```

## 🧪 Lab 05 — Loop Tracing

```text
i = 2

WHILE i <= 10
    PRINT i
    i = i + 2
END WHILE
```

Task:

Prepare a complete trace table.

## 🧪 Lab 06 — Sum Calculation

Calculate the sum of numbers from 1 to 10.

Track:

- `i`
- `sum`
- Condition result.

## 🧪 Lab 07 — Even Number Counter

Count even numbers from 1 to 20.

Track the counter after every iteration.

## 🧪 Lab 08 — Nested Loop Tracing

```text
FOR i = 1 TO 3

    FOR j = 1 TO 2

        PRINT i + j

    END FOR

END FOR
```

Task:

Prepare the execution table.

## 🧪 Lab 09 — Sentinel Loop

Input:

```text
8
12
5
-1
```

Calculate the sum.

## 🧪 Lab 10 — Find the Bug

```text
sum = 0
i = 1

WHILE i <= 5

    sum = sum + i

END WHILE

PRINT sum
```

Task:

Identify why the algorithm does not terminate.

## 🧪 Lab 11 — Function Tracing

```text
FUNCTION Double(x)
    RETURN x * 2
END FUNCTION

a = 4
b = Double(a)
c = Double(b)

PRINT c
```

Task:

Trace function calls and returned values.

## 🧪 Lab 12 — Battery Monitoring Trace

Suppose battery readings are:

```text
80, 45, 18, 8, 60
```

Classify each reading using:

| Battery | Classification |
|---|---|
| > 50 | Normal |
| > 20 and <= 50 | Moderate |
| > 10 and <= 20 | Low |
| <= 10 | Critical |

Prepare a trace table.

---

# 🎓 19. AKTU Examination Preparation

Bhai, ab university exam mode ON! 📚🔥

Examiner ko structured answers chahiye.

Definitions, explanation, trace tables aur correct outputs — sab clearly present karna.

**Note:** The following questions are AKTU-oriented practice questions. They are not claimed to be verified official previous-year questions.

## Section A — Short Answer Questions

### Q1. Define dry run.

**Answer:**

A dry run is the manual execution of an algorithm using specific input values to observe its behaviour and verify its logic step by step.

### Q2. What is a trace table?

**Answer:**

A trace table is a tabular representation used to record variable values and execution states during the execution of an algorithm.

### Q3. What is variable tracking?

**Answer:**

Variable tracking is the process of observing and recording changes in variable values as an algorithm executes.

### Q4. Define debugging.

**Answer:**

Debugging is the process of identifying, analyzing and correcting errors or defects in an algorithm or program.

### Q5. What is boundary-condition testing?

**Answer:**

Boundary-condition testing checks the behaviour of an algorithm using input values at, near and around the boundaries of the valid input range.

### Q6. What is sentinel-controlled iteration?

**Answer:**

It is a looping technique in which execution continues until a predefined special input value, called a sentinel, is encountered.

## Section B — Descriptive Questions

1. Explain dry run and its importance in algorithm verification.
2. Explain trace tables with a suitable example.
3. Describe the process of variable tracking.
4. Explain loop tracing with a suitable example.
5. Explain nested-loop tracing with a trace table.
6. Discuss boundary-condition testing.
7. Explain debugging through dry runs.
8. Differentiate between dry run and actual program execution.
9. Explain sentinel-controlled loops with an example.
10. Discuss common logical errors detected through tracing.

## Section C — Numerical / Output-Based Practice

### Q1. Predict the output.

```text
x = 5
y = 2

x = x + y
y = x * 2

PRINT x, y
```

<details>
<summary>🔥 Answer</summary>

First:

`x = 5 + 2 = 7`

Then:

`y = 7 × 2 = 14`

Output:

```text
7 14
```

</details>

### Q2. Trace the loop.

```text
i = 1
sum = 0

WHILE i <= 3
    sum = sum + i
    i = i + 1
END WHILE

PRINT sum
```

<details>
<summary>🔥 Answer</summary>

| i | sum Before | sum After |
|---:|---:|---:|
| 1 | 0 | 1 |
| 2 | 1 | 3 |
| 3 | 3 | 6 |

Output:

```text
6
```

</details>

### Q3. Identify the error.

```text
i = 1

WHILE i <= 10
    PRINT i
    i = i - 1
END WHILE
```

<details>
<summary>🔥 Answer</summary>

The update direction is incorrect.

`i` decreases while the condition requires it to remain at most 10.

Starting from 1, it will continue decreasing and the condition will remain TRUE.

A suitable correction for printing 1 to 10 is:

```text
i = i + 1
```

</details>

---

# 🧠 20. GATE CSE Practice — Dry Run & Tracing

Bhai, ab thoda analytical thinking! 😈🔥

These are original GATE-style practice questions, not official GATE PYQs.

## Question 1 — MCQ

Consider:

```text
x = 1

WHILE x < 10
    x = x * 2
END WHILE

PRINT x
```

What is the output?

A. 8  
B. 10  
C. 16  
D. 32

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: C. 16**

Trace:

| Iteration | x Before | x After |
|---|---:|---:|
| 1 | 1 | 2 |
| 2 | 2 | 4 |
| 3 | 4 | 8 |
| 4 | 8 | 16 |

Now:

`16 < 10` → FALSE.

Output = 16.

</details>

## Question 2 — MCQ

How many times is the condition evaluated?

```text
i = 1

WHILE i <= 4
    i = i + 1
END WHILE
```

A. 3  
B. 4  
C. 5  
D. 6

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: C. 5**

Four TRUE evaluations and one final FALSE evaluation.

</details>

## Question 3 — NAT

```text
sum = 0

FOR i = 1 TO 5
    sum = sum + 2 * i
END FOR
```

Find the final value of `sum`.

<details>
<summary>🔥 Reveal Answer</summary>

```text
2 + 4 + 6 + 8 + 10 = 30
```

Answer = **30**

</details>

## Question 4 — MCQ

A loop executes 4 times. Inside it, another loop executes 3 times for every outer iteration.

How many times does the inner body execute?

A. 7  
B. 12  
C. 16  
D. 24

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: B. 12**

`4 × 3 = 12`

</details>

## Question 5 — Conceptual

Does passing one dry-run test case prove that an algorithm is correct for every possible input?

<details>
<summary>🔥 Reveal Answer</summary>

No.

A single dry run verifies behaviour only for the selected input.

Multiple representative and boundary test cases are needed. Formal correctness reasoning provides stronger guarantees.

</details>

---

# 🏗️ 21. Professional Engineering Assignment

## Project: Algorithm Debugging & Verification Toolkit 🛠️💻

BROOOOO!!! 😭🔥

Ab tumhe ek proper engineering assignment mil raha hai.

Tumhe ek small **Algorithm Verification Toolkit** design karna hai.

Objective:

Different algorithms ko manually trace karna aur unke errors identify karna.

### 🎯 Project Requirements

Toolkit mein ye modules hone chahiye:

#### Module 1 — Variable Tracker

- Variables identify kare.
- Assignment operations record kare.
- Updated values display kare.

#### Module 2 — Decision Tracer

- Conditions evaluate kare.
- TRUE/FALSE results record kare.
- Executed branches identify kare.

#### Module 3 — Loop Tracer

- Iterations track kare.
- Counter values record kare.
- Accumulator values record kare.
- Termination identify kare.

#### Module 4 — Nested Loop Tracer

- Outer-loop values record kare.
- Inner-loop values record kare.
- Total executions calculate kare.

#### Module 5 — Boundary Tester

- Minimum valid input test kare.
- Maximum valid input test kare.
- Invalid values test kare.
- Boundary errors identify kare.

#### Module 6 — Debugging Report

- Expected output record kare.
- Actual output record kare.
- Mismatch identify kare.
- Possible logical defect explain kare.

### 📦 Required Deliverables

- [ ] Problem specification.
- [ ] Module decomposition.
- [ ] Algorithms.
- [ ] Pseudocode.
- [ ] Flowcharts.
- [ ] Trace tables.
- [ ] Test cases.
- [ ] Error analysis.
- [ ] C implementation of selected algorithms.
- [ ] Final debugging report.

### 🏆 Evaluation Rubric

| Criteria | Marks |
|---|---:|
| Problem Understanding | 10 |
| Variable Tracking | 10 |
| Decision Tracing | 10 |
| Loop Tracing | 15 |
| Nested Loop Tracing | 10 |
| Boundary Testing | 15 |
| Debugging Accuracy | 15 |
| Flowcharts and Documentation | 10 |
| C Implementation | 5 |
| **Total** | **100** |

### 🚀 Bonus Challenge

Create a collection of 10 intentionally incorrect algorithms.

For each algorithm:

1. Identify the defect.
2. Perform a dry run.
3. Show where actual behaviour differs from expected behaviour.
4. Correct the logic.
5. Test the corrected algorithm.

Bhai, ye exercise tumhari logical debugging skills ko genuinely improve karegi. 🔥

---

# 🏁 22. Chapter Mastery Checklist

AREYYYY!!! ❤️

Ab khud se honestly check karna.

Kya tum bina help ke ye sab kar sakte ho?

- [ ] Define dry run.
- [ ] Explain the importance of tracing.
- [ ] Track variable values.
- [ ] Create a trace table.
- [ ] Trace sequential algorithms.
- [ ] Evaluate decision conditions.
- [ ] Trace nested IF statements.
- [ ] Trace WHILE loops.
- [ ] Trace FOR loops.
- [ ] Trace nested loops.
- [ ] Track counters and accumulators.
- [ ] Trace sentinel-controlled loops.
- [ ] Trace function calls.
- [ ] Test boundary conditions.
- [ ] Identify off-by-one errors.
- [ ] Detect infinite loops.
- [ ] Debug incorrect algorithms.
- [ ] Compare dry runs with actual execution.

### 🎯 Self-Assessment

| Score | Your Level |
|---|---|
| 0–5 | 😭 Fundamentals revise karo |
| 6–10 | 🧠 Basic tracing understanding |
| 11–14 | 💪 Good logical execution skills |
| 15–17 | 🔥 Strong debugging foundation |
| 18 | 🚀 Ready for correctness analysis |

---

# ❤️ 23. Senior Ki Last Baat — Ek Important Lesson!

BROOOOOOO!!! 😭❤️

Aaj tumne ek bahut important skill seekhi.

Tumne algorithm ko manually execute karna seekha.

Tumne variables ki values track ki.

Tumne decisions evaluate kiye.

Tumne loops ki iterations count ki.

Tumne nested loops trace kiye.

Tumne boundary errors aur logical defects identify kiye.

Lekin bhai, ek baat hamesha yaad rakhna...

**An algorithm that looks correct on paper is not automatically correct for every input.**

Usko execute karke verify karna padta hai.

Aur verification ke liye dry runs, trace tables, test cases aur logical reasoning important tools hain.

### 🧠 Five Golden Rules

1. **Never skip execution order.** ➡️
2. **Track every important variable.** 📊
3. **Evaluate every condition carefully.** 🔀
4. **Check every loop iteration and exit condition.** 🔁
5. **Test normal, boundary and invalid inputs.** 🎯

Aur haan...

Jab bhi tumhara C program unexpected output de, toh turant laptop ko gaali mat dena. 😭💀

Pehle variable values trace karna.

Ho sakta hai bug tumhare logic mein ho, compiler mein nahi! 😂

**A good programmer writes algorithms. A better programmer traces them. An excellent engineer verifies their correctness systematically.** 🚀

---

# 🔮 24. NEXT CHAPTER — Algorithm Correctness & Termination

BHAIIIIII!!! 😭🔥

Ab hum Module 02 ke ek aur important chapter mein enter karenge!

## Chapter 16 — Algorithm Correctness & Termination 🧠⚖️

Abhi tak humne algorithms ko manually execute karke unka behaviour observe kiya.

Lekin next question aur powerful hai:

**Kaise reason karein ki algorithm correct hai aur required conditions mein terminate bhi karega?** 👀

Next chapter mein hum explore karenge:

- ✅ Algorithm correctness.
- 📌 Preconditions.
- 🎯 Postconditions.
- 🧩 Assertions.
- 🔁 Loop invariants.
- 🛑 Termination conditions.
- ⚖️ Partial correctness.
- 🏁 Total correctness.
- 🐛 Logical defects.
- 🧠 Correctness reasoning.

Aur ek baat...

Next chapter mein sirf output predict nahi karenge.

Hum logically justify karenge ki algorithm correct kyun hai! 😈🔥

Tab tak:

☕ Chai peena mat bhoolna.  
💻 Practical labs complete karna.  
📊 Trace tables khud banana.  
🧠 Output predict karna.  
🐛 Bugs se dosti karna.

**Aur sabse important — copy mat karna, execute karke samajhna!!!** 😂❤️

SEE YOU IN CHAPTER 16, MERE BHAI!!! 🤝🔥🚀
