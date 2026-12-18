# 🏗️ Chapter 11 — Integrated Problem-Solving Workshop

> **The Engineering Journey — Subject 01: Programming Fundamentals & Multi-Language Foundations**  
> **Module 01:** Programming Logic & Computational Thinking  
> **Level:** Beginner → Engineering Foundations  
> **Estimated Learning Time:** 3–4 hours  
> **Prerequisites:** Chapters 01–10

---

# 👋 1. BROOO! Welcome to the Engineering Workshop! 😂

Okay, engineer! Laptop kholo. VS Code ready karo. Coffee ya chai le aao. ☕💻

Aaj kuch interesting karenge.

Pichhle 10 chapters mein humne kaafi kuch seekha:

| Chapter | What We Learned |
|---|---|
| 01 | Computational Thinking 🧠 |
| 02 | Problem Understanding & Analysis 🔍 |
| 03 | Problem Decomposition 🧩 |
| 04 | Pattern Recognition 🔁 |
| 05 | Abstraction & Generalization 🎯 |
| 06 | Algorithmic Thinking ⚙️ |
| 07 | Logical Reasoning & Execution 🔀 |
| 08 | Input–Process–Output 📥 |
| 09 | Constraints & Edge Cases 🛡️ |
| 10 | Computational Modelling 🏗️ |

Ab ek interesting sawaal.

**Kya tum in sab concepts ko combine karke ek unfamiliar problem solve kar sakte ho?**

Suppose tumhe ek college management system banane ko kaha jaata hai.

System ko:

- Students ka data store karna hai.
- Examination marks accept karne hain.
- Marks validate karne hain.
- Percentage calculate karni hai.
- Pass/fail decide karna hai.
- Reports generate karni hain.

Ab batao...

Kahan se shuru karoge?

`#include <stdio.h>` likhkar? 😭

BROOO, RUKO! 💀

Code editor kholne se pehle problem samajhni padti hai.

Imagine tum kisi company mein software engineer ho aur manager tumhe requirement deta hai.

Tumhara kaam sirf code likhna nahi hai.

Tumhe samajhna hoga:

1. Problem actually hai kya?
2. Required information kya hai?
3. System ke rules kya hain?
4. Invalid inputs ka kya karna hai?
5. Solution ka logic kya hoga?
6. Implementation correct hai ya nahi?

Yahi difference hai **code likhne aur engineering karne mein.**

## 🎯 Today's Mission

Aaj hum four different real-world problems solve karenge, debugging karenge, testing seekhenge aur ek professional assignment complete karenge.

By the end, you should be able to transform an unfamiliar problem into a tested computational solution.

Let's build something! 🚀

---

# 🎯 2. Learning Outcomes — What Will You Actually Learn?

By the end of this workshop, you should be able to:

1. Apply computational thinking to unfamiliar problems.
2. Analyse problem statements and identify requirements.
3. Decompose complex problems into smaller modules.
4. Recognise patterns and reusable operations.
5. Apply abstraction to simplify solutions.
6. Design algorithms using sequence, selection and iteration.
7. Construct IPO models.
8. Identify constraints, boundary conditions and edge cases.
9. Convert real-world problems into computational models.
10. Implement solutions using C.
11. Perform dry runs and execution tracing.
12. Design meaningful test cases.
13. Evaluate the correctness and quality of a solution.

### 🧑‍🏫 Senior Engineer's Challenge

Reading these outcomes is easy.

But can you actually demonstrate them?

That's what we're about to find out. 😏

---

# 🧰 3. The Engineering Problem-Solving Framework

Before building anything, we need a systematic workflow.

Imagine you're building a house.

Would you randomly start putting bricks together?

Probably not. Unless you want a very expensive Minecraft project. 😂

You need a design, measurements, materials and a construction plan.

Software engineering works similarly.

We'll use this 10-stage problem-solving workflow:

```text
       ┌─────────────────────────┐
       │  1. UNDERSTAND PROBLEM  │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │  2. IDENTIFY INPUTS     │
       │     AND OUTPUTS         │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │  3. IDENTIFY CONSTRAINTS│
       │     AND EDGE CASES      │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │  4. DECOMPOSE PROBLEM   │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │  5. APPLY ABSTRACTION   │
       │     AND MODELLING       │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │  6. DESIGN ALGORITHM    │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │  7. IMPLEMENT SOLUTION  │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │  8. TEST AND DEBUG      │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │  9. EVALUATE SOLUTION   │
       └────────────┬────────────┘
                    │
                    ▼
       ┌─────────────────────────┐
       │ 10. REFINE AND IMPROVE  │
       └─────────────────────────┘
```

Let's understand each stage.

| Stage | What are we doing? |
|---|---|
| 1. Understanding | Identifying the actual problem |
| 2. Input/Output | Identifying required information |
| 3. Constraints | Identifying limitations and edge cases |
| 4. Decomposition | Dividing the problem into smaller tasks |
| 5. Abstraction | Removing irrelevant details |
| 6. Algorithm | Designing step-by-step logic |
| 7. Implementation | Converting logic into code |
| 8. Testing | Checking whether the program works |
| 9. Evaluation | Assessing solution quality |
| 10. Refinement | Improving the solution |

### ⚠️ Important Engineering Observation

This workflow is not necessarily linear.

Suppose you implement a program and discover that your original requirements were incomplete.

What do you do?

Go back, improve the requirements, update the design and test again.

That's normal.

Real engineering involves repeated refinement.

**Remember:** A good engineer doesn't blindly follow a plan when evidence shows that the plan needs improvement.

---

# 🧮 4. Workshop Problem 01 — Student Result Processing System

## 🎬 Scenario: Your College Needs a Result Calculator!

Imagine your college administration asks you to develop a small program that calculates examination results.

Your program must:

1. Accept marks in five subjects.
2. Validate every subject's marks.
3. Calculate total marks.
4. Calculate percentage.
5. Determine pass/fail status.
6. Display a result report.

### Given Rules

- Five subjects.
- Every subject is marked out of 100.
- Marks must be integers between 0 and 100.
- A student must score at least 33 in every subject to pass.

### 🧑‍🏫 First Question!

Suppose a student scores:

```text
Physics       = 90
Mathematics   = 95
Programming   = 98
Chemistry     = 92
English       = 20
```

Total percentage is high.

Will the student pass?

Think for a moment.

Don't worry, I won't judge you.

Okay, maybe a little. 😂

<details>
<summary>💡 Reveal Answer</summary>

**FAIL.**

The student scored only 20 in English.

Our defined rule requires at least 33 marks in every subject.

A high overall percentage cannot compensate for a failed subject under this model.

</details>

Now let's design the complete solution.

## 🔍 Stage 1 — Understand the Problem

We need a program that transforms five subject marks into a result report.

The main operations are:

- Input collection.
- Validation.
- Addition.
- Percentage calculation.
- Pass/fail evaluation.
- Report generation.

Notice how we already identified multiple smaller tasks?

That's problem decomposition beginning naturally.

## 📥 Stage 2 — Identify Inputs and Outputs

**Inputs:**

```text
Physics
Mathematics
Programming
Chemistry
English
```

**Outputs:**

```text
Total Marks
Percentage
Pass / Fail
```

## 🛡️ Stage 3 — Identify Constraints

For every subject:

\[
0 \leq Marks_i \leq 100
\]

Passing condition:

\[
Marks_i \geq 33
\]

for every subject \(i\).

Percentage:

\[
Percentage = \frac{Total}{500}\times100
\]

**Senior's warning:** Never assume that the user will always enter valid information.

Users can enter negative marks, values above 100, letters, or completely unexpected data.

Your program should be prepared. 😭

## 🧩 Stage 4 — Decompose the Problem

```text
STUDENT RESULT SYSTEM
         │
         ├── Input Module
         │
         ├── Validation Module
         │
         ├── Total Calculation Module
         │
         ├── Percentage Module
         │
         ├── Result Evaluation Module
         │
         └── Report Generation Module
```

Each module has a separate responsibility.

Why is this useful?

Because when something breaks, we can identify which part needs attention.

Imagine debugging a 2,000-line program written as one giant function.

Yeah. Good luck, soldier. 💀

## 🎯 Stage 5 — Apply Abstraction

Do we need the student's entire academic history?

No.

Do we need their hostel information?

No.

Do we need their favourite anime?

Unfortunately, no. 😭

For this particular problem, we only need:

- Five subject marks.
- Maximum marks.
- Passing threshold.
- Calculated results.

This is abstraction: keeping relevant information and ignoring unnecessary details.

## ⚙️ Stage 6 — Design the Algorithm

```text
START

INPUT five subject marks

IF any input conversion fails:
    DISPLAY input error
    STOP

IF any mark is outside 0–100:
    DISPLAY invalid marks
    STOP

TOTAL = sum of five marks

PERCENTAGE = (TOTAL / 500) × 100

IF any subject mark < 33:
    RESULT = FAIL
ELSE:
    RESULT = PASS

DISPLAY total
DISPLAY percentage
DISPLAY result

STOP
```

## 📊 Stage 7 — Construct IPO Model

| Input | Processing | Output |
|---|---|---|
| Five subject marks | Validate marks | Error if invalid |
| Five valid marks | Calculate total | Total |
| Total | Calculate percentage | Percentage |
| Individual marks | Check passing condition | Pass/fail status |

## 💻 Stage 8 — C Implementation

Okayyyyy, now we code! 🔥

Remember, our algorithm is already designed.

We're just translating that logic into C.

```c
#include <stdio.h>

int main(void)
{
    int marks[5];
    int total = 0;
    int failed = 0;
    double percentage;

    const char *subjects[] = {
        "Physics",
        "Mathematics",
        "Programming",
        "Chemistry",
        "English"
    };

    // INPUT AND VALIDATION
    for (int i = 0; i < 5; i++)
    {
        printf("Enter %s marks: ", subjects[i]);

        if (scanf("%d", &marks[i]) != 1)
        {
            printf("Invalid input format.\n");
            return 1;
        }

        if (marks[i] < 0 || marks[i] > 100)
        {
            printf("Marks must be between 0 and 100.\n");
            return 1;
        }
    }

    // PROCESSING
    for (int i = 0; i < 5; i++)
    {
        total += marks[i];

        if (marks[i] < 33)
        {
            failed = 1;
        }
    }

    percentage = (total / 500.0) * 100.0;

    // OUTPUT
    printf("\n----- RESULT REPORT -----\n");

    printf("Total Marks: %d/500\n", total);
    printf("Percentage: %.2f%%\n", percentage);

    if (failed)
    {
        printf("Result: FAIL\n");
    }
    else
    {
        printf("Result: PASS\n");
    }

    return 0;
}
```

### 🧠 Let's Understand the Code Properly

BRO, don't just copy-paste this code and celebrate. 😂

We need to understand what's happening.

### 1. Why `marks[5]`?

```c
int marks[5];
```

We have five subjects.

Instead of creating five separate variables, we use an array.

An array stores multiple elements of the same data type.

### 2. Why `total = 0`?

```c
int total = 0;
```

We're calculating a sum.

The initial value must be zero because zero is the additive identity:

\[
0+x=x
\]

If you forget to initialise it, the program may use an indeterminate value.

### 3. Why `failed = 0`?

```c
int failed = 0;
```

Initially, we assume no subject has failed.

When a subject has marks below 33:

```c
if (marks[i] < 33)
{
    failed = 1;
}
```

We update the flag.

### 4. Why `500.0` instead of `500`?

```c
percentage = (total / 500.0) * 100.0;
```

Because floating-point division preserves fractional results.

For example:

\[
7/2=3
\]

when using integer division.

But:

\[
7.0/2.0=3.5
\]

when using floating-point division.

Tiny detail. Big consequences. 👀

### 🧪 Sample Execution

```text
Enter Physics marks: 80
Enter Mathematics marks: 75
Enter Programming marks: 90
Enter Chemistry marks: 85
Enter English marks: 70

----- RESULT REPORT -----

Total Marks: 400/500
Percentage: 80.00%
Result: PASS
```

## 🔬 Stage 9 — Dry Run

Let's manually trace the program.

| Subject | Marks | Running Total | Failed? |
|---|---:|---:|---|
| Physics | 80 | 80 | No |
| Mathematics | 75 | 155 | No |
| Programming | 90 | 245 | No |
| Chemistry | 85 | 330 | No |
| English | 70 | 400 | No |

Final state:

```text
TOTAL = 400
PERCENTAGE = 80
FAILED = 0
RESULT = PASS
```

### 😈 YOUR TURN — PREDICT THE RESULT!

What happens with these marks?

```text
90, 85, 32, 95, 88
```

Don't scroll immediately.

Calculate the total.

Check the conditions.

Predict the result.

<details>
<summary>💡 Reveal Answer</summary>

Total:

\[
90+85+32+95+88=390
\]

Percentage:

\[
\frac{390}{500}\times100=78\%
\]

However, one subject has 32 marks.

Since:

\[
32<33
\]

**Final Result: FAIL**

See? Percentage alone doesn't determine the result.

</details>

## 🧪 Stage 10 — Test Cases

| Test | Marks | Expected Result |
|---|---|---|
| Normal | 80,75,90,85,70 | PASS |
| Minimum | 0,0,0,0,0 | FAIL |
| Maximum | 100,100,100,100,100 | PASS |
| Passing boundary | 33,33,33,33,33 | PASS |
| One failed subject | 80,80,32,80,80 | FAIL |
| Negative marks | -1,80,70,60,90 | Reject |
| Above maximum | 101,80,70,60,90 | Reject |
| Invalid text | 80,abc,70,60,90 | Reject |

🎉 Congratulations! We've designed and implemented our first complete problem-solving solution.

And we didn't even need to panic. Yet. 😂

---

# 🔢 5. Workshop Problem 02 — Number Analysis System

Okay, let's change the problem.

This one looks simple.

But don't underestimate it. Sometimes a tiny program hides a nasty edge case. 🫠

## 🎬 Problem Statement

Develop a program that accepts an integer and determines:

1. Whether it is positive, negative, or zero.
2. Whether it is even or odd.
3. Its absolute value.

### Step 1 — Understand the Problem

We need to analyse a single integer using arithmetic and conditional statements.

### Step 2 — Identify Input and Output

**Input:**

```text
One integer N
```

**Output:**

```text
Number classification
Even / Odd
Absolute value
```

### Step 3 — Constraints and Edge Cases

Consider:

- Positive numbers.
- Negative numbers.
- Zero.
- Very large values.
- Minimum representable integer.

Now here's something interesting.

For a signed integer type, the minimum negative value may have no corresponding positive value in the same type.

For a typical 64-bit `long long`:

\[
-2^{63} \text{ to } 2^{63}-1
\]

Notice something?

The negative range extends one value further.

Therefore, the absolute value of `LLONG_MIN` cannot fit in the same signed `long long` type.

If you directly calculate `-n`, signed integer overflow can occur.

**BRO, this is why edge cases exist!** 😭

### Step 4 — Algorithm

```text
START

INPUT N

IF N > 0:
    PRINT POSITIVE
ELSE IF N < 0:
    PRINT NEGATIVE
ELSE:
    PRINT ZERO

IF N % 2 == 0:
    PRINT EVEN
ELSE:
    PRINT ODD

IF N is minimum representable long long:
    REPORT ABSOLUTE VALUE OVERFLOW
ELSE:
    PRINT absolute value

STOP
```

### Step 5 — C Implementation

```c
#include <stdio.h>
#include <limits.h>

int main(void)
{
    long long n;

    printf("Enter an integer: ");

    if (scanf("%lld", &n) != 1)
    {
        printf("Invalid input.\n");
        return 1;
    }

    // Classification
    if (n > 0)
    {
        printf("Positive number\n");
    }
    else if (n < 0)
    {
        printf("Negative number\n");
    }
    else
    {
        printf("Zero\n");
    }

    // Even or odd
    if (n % 2 == 0)
    {
        printf("Even number\n");
    }
    else
    {
        printf("Odd number\n");
    }

    // Absolute value with overflow protection
    if (n == LLONG_MIN)
    {
        printf("Absolute value cannot fit in long long.\n");
    }
    else if (n < 0)
    {
        printf("Absolute value = %lld\n", -n);
    }
    else
    {
        printf("Absolute value = %lld\n", n);
    }

    return 0;
}
```

### Sample Execution

```text
Enter an integer: -25

Negative number
Odd number
Absolute value = 25
```

### 🔬 Dry Run

For:

```text
N = -25
```

| Condition | Result |
|---|---|
| N > 0 | False |
| N < 0 | True |
| N % 2 == 0 | False |
| N == LLONG_MIN | False |

Final output:

```text
Negative
Odd
Absolute value = 25
```

### 🧑‍🏫 Senior Engineer's Lesson

A program can be logically correct for ordinary inputs but still fail at numeric boundaries.

That's why we consider:

- Data type limits.
- Overflow.
- Invalid input.
- Boundary conditions.

Never assume a program is safe just because it's short.

---

# 🛒 6. Workshop Problem 03 — Shopping Bill Calculator

Now let's build something that resembles an actual application.

Imagine a customer walks into a store, buys some products, and expects a final bill.

Our mission?

Calculate the bill and apply a discount.

Let's go shopping. 🛍️😂

## 🎬 Problem Statement

The program must:

- Accept three products.
- Accept price and quantity for each product.
- Calculate subtotal.
- Apply a 10% discount when subtotal is at least ₹5,000.
- Display final amount.

### Assumptions

- Prices must be non-negative.
- Quantities must be positive integers.
- Taxes, delivery charges, and currency rounding rules are ignored in this exercise.

## Step 1 — Identify Entities

```text
PRODUCT
BILL
DISCOUNT
```

## Step 2 — Identify Inputs

For every product:

- Price.
- Quantity.

## Step 3 — Identify Processing

Item total:

\[
ItemTotal=Price\times Quantity
\]

Subtotal:

\[
Subtotal=\sum ItemTotal
\]

Discount:

\[
Discount=
\begin{cases}
0.10\times Subtotal & Subtotal\geq5000\\
0 & Subtotal<5000
\end{cases}
\]

Final amount:

\[
FinalAmount=Subtotal-Discount
\]

## Step 4 — Algorithm

```text
START

SUBTOTAL = 0

REPEAT FOR THREE PRODUCTS:

    INPUT PRICE
    INPUT QUANTITY

    VALIDATE PRICE AND QUANTITY

    ITEM_TOTAL = PRICE × QUANTITY

    SUBTOTAL = SUBTOTAL + ITEM_TOTAL

IF SUBTOTAL >= 5000:
    DISCOUNT = SUBTOTAL × 0.10
ELSE:
    DISCOUNT = 0

FINAL_AMOUNT = SUBTOTAL - DISCOUNT

DISPLAY SUBTOTAL
DISPLAY DISCOUNT
DISPLAY FINAL_AMOUNT

STOP
```

## Step 5 — IPO Model

| Input | Processing | Output |
|---|---|---|
| Product price | Multiply by quantity | Item total |
| Quantity | Sum item totals | Subtotal |
| Subtotal | Evaluate discount rule | Discount |
| Subtotal and discount | Calculate final amount | Final bill |

## Step 6 — Test Cases

| Subtotal | Expected Discount |
|---:|---:|
| ₹0 | ₹0 |
| ₹2,000 | ₹0 |
| ₹4,999 | ₹0 |
| ₹5,000 | ₹500 |
| ₹10,000 | ₹1,000 |

### 🚨 STOP! BUG DETECTED!

Suppose a developer writes:

```c
if (subtotal > 5000)
```

But the requirement says:

> Apply the discount when subtotal is at least ₹5,000.

What happens at exactly ₹5,000?

The discount isn't applied!

Correct:

```c
if (subtotal >= 5000)
```

### 🧠 Your Turn!

What's the difference between:

```c
>
```

and

```c
>=
```

<details>
<summary>💡 Reveal Answer</summary>

`>` means strictly greater than.

`>=` means greater than or equal to.

For example:

| Value | `x > 5` | `x >= 5` |
|---:|---|---|
| 4 | False | False |
| 5 | False | True |
| 6 | True | True |

</details>

**Senior's warning:** Requirements such as *at least*, *greater than*, *less than*, and *up to* must be translated carefully into comparison operators.

One symbol can change an entire system's behaviour. 💀

---

# 🏥 7. Workshop Problem 04 — Hospital Appointment Scheduler

BRO, ab thoda serious system modelling karte hain. 🏥

So far we've mostly dealt with numbers.

But real applications also manage entities, relationships, states, and business rules.

## 🎬 Problem Statement

A hospital wants a simple appointment scheduling system.

It should:

- Store patient information.
- Store doctor information.
- Display available appointment slots.
- Allow patients to book appointments.
- Prevent double booking.

We're not implementing the entire application in C here.

Our objective is to create a computational model.

## Step 1 — Identify Entities

```text
PATIENT
DOCTOR
APPOINTMENT
TIME SLOT
```

## Step 2 — Identify Attributes

**Patient**

```text
Patient ID
Name
Contact Information
```

**Doctor**

```text
Doctor ID
Name
Specialisation
```

**Appointment**

```text
Appointment ID
Patient ID
Doctor ID
Date
Time Slot
Status
```

## Step 3 — Identify Relationships

```text
PATIENT ───── BOOKS ───── APPOINTMENT

DOCTOR ───── PROVIDES ───── APPOINTMENT
```

A patient may have multiple appointments over time.

A doctor may provide multiple appointments over time.

An appointment connects a patient, doctor, and scheduled time.

## Step 4 — Identify Constraints

- Patient must exist.
- Doctor must exist.
- Appointment date must satisfy scheduling rules.
- A doctor cannot have two conflicting appointments in the same slot.
- Appointment must have a valid status.

## Step 5 — Identify States

```text
AVAILABLE
    │
    ▼
BOOKED
    │
    ├────► COMPLETED
    │
    └────► CANCELLED
```

This is a simplified state model.

A production application might require additional states such as pending confirmation, rescheduled, or no-show.

## Step 6 — Identify Operations

- Register patient.
- Add doctor.
- View availability.
- Book appointment.
- Cancel appointment.
- Update appointment status.

### 🤔 Think Like an Engineer!

Suppose two patients try to book the same doctor's appointment slot at almost the same time.

Both requests see that the slot is available.

What happens if the system accepts both?

Congratulations. You've created a scheduling conflict. 💀

A production system needs a reliable mechanism to ensure that only one booking succeeds.

This introduces concepts such as transactions and concurrency control.

We'll study those in later subjects.

### Engineering Lesson

This problem requires:

- Data modelling.
- Relationships.
- State management.
- Validation.
- Scheduling rules.

The same problem-solving framework works across simple numerical programs and larger information systems.

---

# 🧠 8. Comparing Our Four Workshop Problems

Let's see what we actually solved.

| Problem | Main Computational Challenge |
|---|---|
| Student Result System | Data validation and calculations |
| Number Analysis | Conditional logic and numeric limits |
| Shopping Calculator | Iteration and arithmetic |
| Appointment Scheduler | Entities, relationships, constraints, and states |

Notice something?

All four problems are different.

Yet we used the same overall problem-solving framework.

That's the power of computational thinking.

**You don't need to memorise a separate problem-solving strategy for every application. You need to understand the underlying computational structures.**

---

# 🧪 9. Engineering Debugging Workshop

OH YESSS. 😈

Now comes the activity that separates developers from people who merely copy code.

DEBUGGING!

Imagine your program doesn't work.

You stare at the screen.

You change random lines.

It breaks further.

You restart your laptop.

Still broken.

You question your career choices. 😭

BRO, STOP.

Debugging should be systematic.

For each bug:

1. Understand the intended behaviour.
2. Inspect the code.
3. Identify the incorrect logic.
4. Determine why it fails.
5. Correct the defect.
6. Test the corrected version.

Let's practise.

## 🐛 Bug 1 — Incorrect Average

```c
int a = 10;
int b = 20;
int c = 30;

int average = (a + b + c) / 2;
```

**Question:** What's wrong?

<details>
<summary>💡 Reveal Solution</summary>

There are three numbers, but the program divides by two.

Correct:

```c
int average = (a + b + c) / 3;
```

For a general solution, use the actual number of elements.

</details>

## 🐛 Bug 2 — Incorrect Range Validation

```c
if (marks >= 0 || marks <= 100)
{
    printf("Valid");
}
```

BROOO. Look carefully. 👀

<details>
<summary>💡 Reveal Solution</summary>

The logical OR operator is incorrect.

For almost every integer, at least one condition is true.

Example:

```text
marks = 150
```

- `marks >= 0` → TRUE
- `marks <= 100` → FALSE

TRUE OR FALSE gives TRUE.

But 150 is invalid!

Correct:

```c
if (marks >= 0 && marks <= 100)
{
    printf("Valid");
}
```

Both conditions must be true.

</details>

## 🐛 Bug 3 — Uninitialised Variable

```c
int sum;

for (int i = 1; i <= 5; i++)
{
    sum += i;
}
```

What's wrong?

<details>
<summary>💡 Reveal Solution</summary>

`sum` is not initialised.

Correct:

```c
int sum = 0;

for (int i = 1; i <= 5; i++)
{
    sum += i;
}
```

For an accumulator performing addition, zero is the appropriate starting value.

</details>

## 🐛 Bug 4 — Incorrect Loop Boundary

```c
for (int i = 1; i < 5; i++)
{
    printf("%d ", i);
}
```

Requirement: print numbers from 1 to 5.

What's wrong?

<details>
<summary>💡 Reveal Solution</summary>

The condition `i < 5` stops before printing 5.

Correct:

```c
for (int i = 1; i <= 5; i++)
{
    printf("%d ", i);
}
```

Output:

```text
1 2 3 4 5
```

</details>

## 🐛 Bug 5 — Missing Division Check

```c
double result = a / b;
```

What should we check?

<details>
<summary>💡 Reveal Solution</summary>

Check whether the divisor is zero.

```c
if (b == 0.0)
{
    printf("Division by zero is not allowed.\n");
}
else
{
    result = a / b;
}
```

</details>

### 🏆 Debugging Checkpoint

You should now recognise:

- Incorrect arithmetic.
- Incorrect logical operators.
- Uninitialised variables.
- Incorrect loop boundaries.
- Missing validation.

### 😂 Senior Engineer's Observation

If you can find bugs in someone else's code, that's good.

If you can identify why your own code is wrong without randomly changing everything, that's even better.

Welcome to engineering. 🤝

---

# 🧩 10. Independent Problem-Solving Challenges

Now I'm removing the training wheels.

No complete solution will be given immediately.

You need to attempt the problems independently.

And don't worry, I'm not going anywhere. 😂

## 🔥 Challenge 1 — Electricity Bill Calculator

A company wants to calculate electricity bills.

Use this simplified tariff:

| Units Consumed | Rate per Unit |
|---|---:|
| First 100 units | ₹2 |
| Next 100 units | ₹3 |
| Above 200 units | ₹5 |

The billing rule is progressive.

Each rate applies only to the units in its respective range.

### Your Tasks

1. Identify inputs.
2. Identify outputs.
3. Define constraints.
4. Decompose the problem.
5. Write the algorithm.
6. Implement it in C.
7. Test values 0, 100, 101, 200, and 201.

<details>
<summary>💡 Reveal Algorithm Hint</summary>

```text
INPUT units

IF units < 0:
    REJECT INPUT

IF units <= 100:
    BILL = units × 2

ELSE IF units <= 200:
    BILL = 100 × 2
           + (units - 100) × 3

ELSE:
    BILL = 100 × 2
           + 100 × 3
           + (units - 200) × 5

DISPLAY BILL
```

### Example

Suppose:

```text
Units = 250
```

First 100 units:

\[
100\times2=200
\]

Next 100 units:

\[
100\times3=300
\]

Remaining 50 units:

\[
50\times5=250
\]

Total:

\[
200+300+250=\boxed{750}
\]

</details>

## 🔥 Challenge 2 — ATM Withdrawal Eligibility

A simplified ATM program accepts:

- Account balance.
- Withdrawal amount.

Rules:

- Withdrawal amount must be positive.
- Withdrawal amount must not exceed available balance.
- The account must have sufficient funds.

### Your Tasks

1. Identify entities and attributes.
2. Identify constraints.
3. Write the IPO model.
4. Design the algorithm.
5. Identify at least five edge cases.

<details>
<summary>💡 Reveal Solution Outline</summary>

**Inputs:**

- Account balance.
- Withdrawal amount.

**Processing:**

- Validate the amount.
- Compare amount with available balance.
- Calculate remaining balance if permitted.

**Outputs:**

- Approval or rejection.
- Remaining balance after successful withdrawal.

Important edge cases:

- Zero withdrawal.
- Negative withdrawal.
- Withdrawal equal to balance.
- Withdrawal greater than balance.
- Invalid input format.
- Extremely large values.

A real banking system would also require authentication, transaction consistency, account restrictions, and secure transaction handling.

</details>

## 🔥 Challenge 3 — Find the Largest Number

Accept `N` integers and find the largest.

### Your Tasks

1. Identify constraints.
2. Write the algorithm.
3. Implement using a loop.
4. Test negative values.
5. Test repeated values.
6. Test `N = 1`.
7. Consider what happens when `N = 0`.

<details>
<summary>💡 Reveal Algorithm</summary>

```text
INPUT N

IF N <= 0:
    REPORT INVALID SIZE

INPUT first number

LARGEST = first number

REPEAT FOR REMAINING N - 1 NUMBERS:

    INPUT number

    IF number > LARGEST:
        LARGEST = number

DISPLAY LARGEST
```

Why initialise `LARGEST` with the first input?

Because all numbers could be negative.

Example:

```text
-20, -5, -40, -10
```

The largest is `-5`, not zero.

</details>

---

# 📊 11. Testing Strategy — How Engineers Verify Solutions

BRO, let's talk about testing.

A program that works for one example is not necessarily correct.

Imagine your calculator works perfectly for:

```text
10 + 20
```

But crashes when the user divides by zero.

Would you call it reliable?

I wouldn't. 😂

Let's understand five testing categories.

## 11.1 Normal-Case Testing

Test ordinary expected inputs.

Example:

```text
Marks = 80
```

Expected result:

```text
Valid
```

## 11.2 Boundary Testing

Test values at and near the limits.

Example:

```text
Marks = 0
Marks = 100
```

Also test just outside the limits:

```text
Marks = -1
Marks = 101
```

## 11.3 Invalid-Input Testing

Test values that violate requirements.

Example:

```text
Marks = abc
```

The program should reject invalid input.

## 11.4 Edge-Case Testing

Test unusual situations:

- Empty collection.
- One-element collection.
- Repeated numbers.
- Very large values.
- Minimum and maximum representable values.

## 11.5 Regression Testing

Suppose you fix a bug.

Should you test only that bug?

NOPE! 😭

You should also rerun previous tests to ensure your modification hasn't broken existing functionality.

That's regression testing.

### 🚨 Important Distinction

**Test coverage is not the same as correctness.**

A program can execute many tests and still contain defects.

Good testing requires carefully selected cases that exercise important behaviour and verify expected results.

---

# ⚙️ 12. Evaluating Solution Quality

A program should not be judged only by whether it produces the correct output for one example.

Engineers evaluate several properties.

| Property | Meaning |
|---|---|
| Correctness | Does it produce the required result? |
| Reliability | Does it behave consistently? |
| Readability | Can another developer understand it? |
| Maintainability | Can it be modified safely? |
| Efficiency | Does it use resources appropriately? |
| Robustness | Does it handle unexpected conditions? |
| Testability | Can its behaviour be verified? |

### Example: Two Average Calculators

Imagine two programs calculate the average of 100 numbers.

**Program A**

- Produces correct answers for normal inputs.
- Has no input validation.
- Uses unclear variable names.
- Fails for an empty collection.

**Program B**

- Validates input.
- Handles empty collections.
- Uses meaningful names.
- Produces correct results.
- Includes useful tests.

Which is the stronger engineering solution?

Obviously Program B.

### 🧑‍🏫 Senior's Rule

Don't ask only:

"Does my code work?"

Also ask:

"Under what conditions does it fail?"

That's a much better engineering question. 🧠

---

# 🎓 13. AKTU Examination Preparation

Time to switch our perspective.

We've been thinking like engineers.

Now let's prepare for the university examination.

The following are practice questions based on this module. They are not claimed to be official AKTU previous-year questions.

## Important Theory Questions

### Q1. Explain the systematic steps involved in solving a computational problem.

Expected answer structure:

1. Problem understanding.
2. Input/output identification.
3. Constraint identification.
4. Problem decomposition.
5. Abstraction.
6. Algorithm design.
7. Implementation.
8. Testing and debugging.
9. Evaluation and refinement.

### Q2. Explain problem decomposition with a suitable example.

Include:

- Definition.
- Purpose.
- Decomposition process.
- Example.
- Advantages.

### Q3. Explain the role of IPO in problem-solving.

Include:

- Input.
- Processing.
- Output.
- IPO diagram.
- Example.

### Q4. What are constraints and edge cases? Explain with examples.

Include:

- Constraint definition.
- Input constraints.
- Boundary conditions.
- Edge cases.
- Examples.

### Q5. Explain how a real-world problem can be converted into a computational model.

Include:

- Identification of entities.
- Attributes.
- Relationships.
- Rules.
- Constraints.
- State and behaviour.

### Q6. Differentiate between algorithm design and program implementation.

| Algorithm Design | Program Implementation |
|---|---|
| Defines solution steps | Converts steps into executable code |
| Language-independent | Uses a programming language |
| Focuses on logic | Focuses on implementation |
| Can use pseudocode | Uses programming syntax |

## 📝 Original AKTU-Style Integrated Question

**Question:** Design an algorithm to calculate an electricity bill using the progressive tariff given in this chapter.

Expected answer structure:

1. Problem statement.
2. Input and output.
3. Constraints.
4. Algorithm.
5. Flowchart or pseudocode.
6. Sample calculation.
7. Test cases.

### 🎯 Exam Tip

For a long-answer algorithm question, don't jump directly to the algorithm.

First explain the problem, identify inputs and outputs, then present the logic.

A properly structured answer is easier to understand and evaluate.

---

# 🧠 14. GATE CSE Preparation

Now let's test your reasoning.

Not just definitions.

These are original practice questions, not official GATE previous-year questions.

## Question 1 — MCQ

Which stage of problem-solving primarily identifies the data required and the results expected?

A. Implementation  
B. Input/output analysis  
C. Debugging  
D. Compilation

<details>
<summary>💡 Reveal Answer</summary>

**Correct Answer: B — Input/output analysis**

It identifies information entering the system and the expected results.

</details>

## Question 2 — MSQ

Which of the following improve the reliability of a computational solution?

A. Input validation.  
B. Boundary testing.  
C. Ignoring unexpected inputs.  
D. Regression testing.

<details>
<summary>💡 Reveal Answer</summary>

**Correct Answers: A, B, D**

Ignoring unexpected inputs does not improve reliability.

</details>

## Question 3 — Numerical Practice

A student receives:

```text
70, 80, 90, 60, 100
```

Calculate the average.

<details>
<summary>💡 Reveal Answer</summary>

\[
Average=\frac{70+80+90+60+100}{5}
\]

\[
Average=\frac{400}{5}=80
\]

**Answer: 80**

</details>

## Question 4 — Conceptual

A program finds the maximum element in an array.

Why should the maximum variable generally be initialised using the first array element rather than zero?

<details>
<summary>💡 Reveal Answer</summary>

Because all array elements may be negative.

If the initial maximum is zero, the program may incorrectly return zero even when zero isn't present in the array.

Example:

```text
-10, -20, -5, -30
```

Correct maximum:

```text
-5
```

</details>

---

# 🏗️ 15. Major Professional Assignment

## 🚀 Project: Mini University Result Management System

ALRIGHT ENGINEER!

This is your first integrated module-level engineering assignment.

No more solving only isolated examples.

You're going to design and implement a small system.

### 🎯 Project Objective

Design and implement a command-line system that processes student examination information.

### Functional Requirements

The system should:

1. Accept student information.
2. Accept marks in multiple subjects.
3. Validate input data.
4. Calculate total marks.
5. Calculate percentage.
6. Determine result status.
7. Display a formatted report.
8. Handle invalid inputs.

### Technical Requirements

- Use C.
- Use arrays where appropriate.
- Use loops for repeated operations.
- Use conditional statements for decision-making.
- Use meaningful variable names.
- Validate all marks.
- Handle failed input conversions.
- Separate major operations logically.

### 📋 Required Engineering Documentation

Before implementation, prepare:

**1. Problem Analysis**

Explain the objective and requirements.

**2. IPO Table**

Identify all inputs, processing operations, and outputs.

**3. Computational Model**

Identify student information, subjects, marks, and result information.

**4. Algorithm**

Write the step-by-step solution.

**5. Flowchart**

Represent the main execution flow.

**6. Test Plan**

Include normal, boundary, and invalid test cases.

**7. Source Code**

Implement the complete program.

**8. Test Results**

Record actual output and compare it with expected output.

### 🏆 Evaluation Rubric

| Category | Marks |
|---|---:|
| Problem analysis | 10 |
| Computational modelling | 10 |
| IPO and algorithm design | 10 |
| Correct C implementation | 20 |
| Input validation | 15 |
| Edge-case handling | 15 |
| Testing and debugging | 10 |
| Documentation and readability | 10 |
| **Total** | **100** |

### 💼 Professional Engineering Standard

Do not submit only a source-code file.

A proper engineering submission should demonstrate:

- What problem you solved.
- How you understood it.
- Why you selected your approach.
- How you implemented it.
- How you verified correctness.

**Your code is the implementation. Your engineering reasoning is the design behind it.**

And please don't name every variable `a`, `b`, `c`, `x`, `y`, `z`.

Your future teammates deserve better. 😭😂

---

# 📝 16. Module 01 — Final Knowledge Review

BROOO! We've completed the eleven instructional chapters! 🎉

Let's look at the journey.

| Chapter | Topic | Core Competency |
|---|---|---|
| 01 | Computational Thinking | Think computationally |
| 02 | Problem Understanding & Analysis | Understand requirements |
| 03 | Problem Decomposition | Divide complex problems |
| 04 | Pattern Recognition | Recognise repeated structures |
| 05 | Abstraction & Generalization | Simplify representations |
| 06 | Algorithmic Thinking | Design step-by-step solutions |
| 07 | Logical Reasoning & Execution | Reason about program behaviour |
| 08 | IPO Model | Organise data flow |
| 09 | Constraints & Edge Cases | Handle limitations and unusual inputs |
| 10 | Computational Modelling | Represent real-world systems |
| 11 | Integrated Workshop | Combine all previous skills |

## 🧠 Final Mastery Checklist

Be honest.

Don't tick a box just because you've read it.

I'M WATCHING. 👀😂

- [ ] I can understand an unfamiliar problem.
- [ ] I can identify its requirements.
- [ ] I can identify inputs and outputs.
- [ ] I can identify constraints.
- [ ] I can decompose a complex problem.
- [ ] I can recognise useful patterns.
- [ ] I can apply abstraction.
- [ ] I can design algorithms.
- [ ] I can trace program execution.
- [ ] I can construct IPO diagrams.
- [ ] I can identify entities and relationships.
- [ ] I can identify edge cases.
- [ ] I can implement basic algorithms in C.
- [ ] I can test and debug my programs.
- [ ] I can explain why my solution is correct.

### 🏅 How Do You Know You've Mastered Module 01?

Reading is not enough.

Try solving an unfamiliar problem without looking at previous solutions.

You should be able to:

1. Analyse the problem independently.
2. Identify its inputs and outputs.
3. Define constraints.
4. Design an algorithm.
5. Implement the solution.
6. Test normal and unusual cases.
7. Explain your design decisions.

If you struggle, that's okay.

Identify the weak concept, revisit it, and try again.

We're building foundations, not racing through chapters. 🤝

---

# 🚀 17. What's Next?

CONGRATULATIONS, ENGINEER! 🎉🔥

You've completed the main instructional chapters of Module 01.

But we're not moving forward just because we've reached the final page.

We still need to verify your understanding.

# 🔥 NEXT CHAPTER

## Chapter 12 — Module Assessment & Engineering Challenge

This will include:

- 🧠 Computational thinking assessment.
- 🔍 Problem-analysis exercises.
- ⚙️ Algorithm design challenges.
- 📝 Pseudocode and flowchart questions.
- 🔀 Logical reasoning problems.
- 📊 IPO modelling exercises.
- 🛡️ Constraint and edge-case analysis.
- 🏗️ Computational modelling tasks.
- 💻 C programming challenges.
- 🎓 AKTU-style descriptive and practical questions.
- 🧠 GATE-style analytical questions.
- 🚀 Final integrated engineering challenge.

### One Important Distinction

Module 01 taught you how to think computationally and approach problems.

Module 02 will take the next step.

We'll study algorithm representation in greater depth using pseudocode and flowcharts, and develop a more precise understanding of algorithm execution and correctness.

We're building your engineering foundation layer by layer.

---

# 🧑‍🏫 A Message From Your Senior Engineer

Okay, listen carefully. 🫡

Learning ten concepts separately is useful.

Combining those ten concepts to solve one unfamiliar problem is a completely different skill.

Don't measure your progress by:

- How many pages you've read.
- How many tutorials you've watched.
- How many lines of code you've copied.
- How many GitHub repositories you've starred. 💀

Measure it by what you can build independently.

When you encounter a problem:

Don't immediately Google the solution.

Sit with it.

Understand it.

Break it down.

Make mistakes.

Debug your logic.

Try again.

And if you get stuck, ask questions.

That's how you develop engineering judgement.

**Understanding is the beginning. Application is the proof. Engineering is the discipline of making it work reliably.** 💻🚀

Now go solve something.

And BRO...

Please don't copy-paste the entire solution and tell me you've mastered C.

I KNOW YOUR TRICKS. 😭😂🫠
