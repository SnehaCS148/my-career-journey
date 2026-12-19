<div align="center">

# 🐍 CHAPTER 06
# CONDITIONAL STATEMENTS 🔀

### Teach Python How to Make Decisions! 🧠⚡

![Python](https://img.shields.io/badge/Python-Programming-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Module](https://img.shields.io/badge/MODULE-04-9b7ede?style=for-the-badge)
![Chapter](https://img.shields.io/badge/CHAPTER-06-83b9a5?style=for-the-badge)
![Level](https://img.shields.io/badge/LEVEL-Beginner-2563eb?style=for-the-badge)

**Welcome back, Future Engineer!** 💜

*We have taught Python how to store data and perform calculations. Now it's time to teach it how to make decisions!* 🚀

</div>

---

# 👋 01. WELCOME TO THE WORLD OF DECISION-MAKING!

OYYYY! 😂🐍

Aaj ek interesting scenario se shuru karte hain.

Imagine karo tum ek software company mein developer ho. 🏢

Tumhari team ek online shopping application bana rahi hai.

Customer ne order place kiya.

Ab system ko decide karna hai:

- Payment successful hai? ✅
- Product stock mein available hai? 📦
- Customer ka account active hai? 🔐
- Order process karna chahiye ya nahi? 🤔

Kya application har situation mein same action perform karegi?

Bilkul nahi!

Different situations mein different actions perform karne honge.

Example:

```python
payment_successful = True

if payment_successful:
    print("Order confirmed")
```

Output:

```text
Order confirmed
```

Yahan Python ne condition check ki aur condition true hone par statement execute ki.

**Congratulations! Tumne apna first decision-making program likh diya!** 😂🔥

---

# 🎯 02. WHAT WILL YOU LEARN?

Chapter complete hone ke baad tum:

- 🔀 Conditional statements understand kar paoge.
- 🎯 `if` statement use kar paoge.
- 🔄 `if-else` implement kar paoge.
- 🪜 `if-elif-else` construct kar paoge.
- 🧩 Nested conditional statements likh paoge.
- 🔐 Multiple conditions combine kar paoge.
- ⚡ Short-circuit evaluation apply kar paoge.
- 🎨 Conditional expressions use kar paoge.
- 🧠 Truthy and falsy conditions understand kar paoge.
- 🏗️ Real-world decision systems develop kar paoge.
- 🧪 Conditions ko systematically test kar paoge.

### 🏆 Our Engineering Mission

Hum Python programs ko situation ke according different execution paths follow karna sikhayenge.

**A program should not blindly execute instructions. It should respond correctly to the conditions it encounters.** 💜

---

# 🧠 PART 01 — UNDERSTANDING CONTROL FLOW

## 🔍 1.1 What Is Control Flow?

Control flow refers to the order in which statements in a program are executed.

Normally, Python executes statements sequentially, from top to bottom.

Example:

```python
print("Step 1")
print("Step 2")
print("Step 3")
```

Output:

```text
Step 1
Step 2
Step 3
```

But real programs need more than sequential execution.

Imagine:

```python
age = 20

if age >= 18:
    print("Eligible")
```

Here, the execution of the `print()` statement depends on a condition.

This changes the normal flow of execution.

### 💡 Three Major Control Flow Structures

```mermaid
flowchart TD
    A["🐍 Program Control Flow"]
    A --> B["➡️ Sequential"]
    A --> C["🔀 Selection"]
    A --> D["🔁 Iteration"]

    B --> E["Execute statements in order"]
    C --> F["Choose execution path"]
    D --> G["Repeat statements"]
```

| Structure | Purpose |
|---|---|
| Sequential | Executes statements in order |
| Selection | Chooses between execution paths |
| Iteration | Repeats statements |

### 🎯 This Chapter Focuses On

**Selection / Decision-Making Statements**

Iteration will be explored in Chapter 07.

---

# 🔀 PART 02 — THE if STATEMENT

## 🧠 2.1 What Is an if Statement?

An `if` statement executes a block of code only when its condition evaluates to a truthy value.

Simple language:

**Agar condition true hui, toh Python andar ka code execute karega.**

Syntax:

```python
if condition:
    statement
```

Let's break it down:

| Component | Meaning |
|---|---|
| `if` | Conditional keyword |
| `condition` | Expression to evaluate |
| `:` | Marks the beginning of the suite |
| Indented statements | Conditional code block |

### 🎨 Visualisation

```mermaid
flowchart TD
    A(["Start"])
    B["Evaluate Condition"]
    C{"Condition True?"}
    D["Execute if Block"]
    E(["Continue Program"])

    A --> B
    B --> C
    C -->|Yes| D
    C -->|No| E
    D --> E
```

---

## 🧪 2.2 First if Statement

```python
age = 20

if age >= 18:
    print("You are eligible to vote.")
```

Output:

```text
You are eligible to vote.
```

### Step-by-Step Execution

**Step 1:** Python reads:

```python
age = 20
```

**Step 2:** Python evaluates:

```python
age >= 18
```

**Step 3:** Result:

```python
True
```

**Step 4:** The condition is true, so the indented statement executes.

```text
You are eligible to vote.
```

### What If the Condition Is False?

```python
age = 15

if age >= 18:
    print("You are eligible to vote.")

print("Program finished")
```

Output:

```text
Program finished
```

Because the condition was false, the conditional block was skipped.

### 💡 Important Observation

An `if` statement does not require an `else` block.

It is perfectly valid to execute a statement only when a condition is true.

---

## 🏢 2.3 Industry Example — Account Verification

Imagine a banking application.

A user attempts to access their account.

```python
account_verified = True

if account_verified:
    print("Account access granted")
```

Output:

```text
Account access granted
```

A similar pattern is used in:

- Authentication systems.
- Access-control checks.
- Form validation.
- Payment processing.
- Device-state monitoring.

**Important:** This is a simplified educational example. Real authentication requires secure credential verification and authorization checks.

---

# 🔄 PART 03 — THE if-else STATEMENT

Ab ek situation imagine karo.

Agar student pass hua toh "Pass" print karo.

Otherwise, "Fail" print karo.

Kya sirf `if` enough hai?

Nahi!

Humein alternative execution path bhi chahiye.

Meet the `else` statement! 😂

## 🧠 3.1 What Is if-else?

An `if-else` statement provides two alternative execution paths.

- If condition is true → `if` block executes.
- Otherwise → `else` block executes.

### Syntax

```python
if condition:
    statement_if_true
else:
    statement_if_false
```

### 🎨 Flowchart

```mermaid
flowchart TD
    A(["Start"])
    B["Evaluate Condition"]
    C{"Condition True?"}
    D["Execute if Block"]
    E["Execute else Block"]
    F(["Continue Program"])

    A --> B
    B --> C
    C -->|Yes| D
    C -->|No| E
    D --> F
    E --> F
```

---

## 🧪 3.2 Practical Example

```python
marks = 65

if marks >= 40:
    print("Student Passed")
else:
    print("Student Failed")
```

Output:

```text
Student Passed
```

Now change marks:

```python
marks = 30

if marks >= 40:
    print("Student Passed")
else:
    print("Student Failed")
```

Output:

```text
Student Failed
```

### 🧠 Step-by-Step Execution

Suppose:

```python
marks = 30
```

Condition:

```python
marks >= 40
```

Result:

```python
False
```

Therefore, Python executes the `else` block.

### 🎯 Important Rule

In a normal `if-else` structure, exactly one of the two branches executes.

---

## 🏢 3.3 Industry Example — Payment Status

```python
payment_successful = False

if payment_successful:
    print("Order confirmed")
else:
    print("Payment failed. Please retry.")
```

Output:

```text
Payment failed. Please retry.
```

### Real-World Applications

- Payment verification.
- Login success/failure.
- Form validation.
- Eligibility checks.
- Inventory availability.
- Feature availability.

---

# 🪜 PART 04 — THE if-elif-else STATEMENT

Ab maan lo student ke marks ke according grade assign karna hai.

Rules:

| Marks | Grade |
|---|---|
| 90–100 | A |
| 80–89 | B |
| 70–79 | C |
| 60–69 | D |
| Below 60 | F |

Kya hum har condition ke liye separate `if-else` likhenge?

Likhenge toh code messy ho jayega. 😭

Is problem ka solution hai:

# 🪜 if-elif-else!

## 🧠 4.1 What Is elif?

`elif` means "else if".

It allows multiple conditions to be checked in sequence.

### Syntax

```python
if condition_1:
    statement_1

elif condition_2:
    statement_2

elif condition_3:
    statement_3

else:
    default_statement
```

Python conditions ko top to bottom evaluate karta hai.

The first condition that evaluates to true has its corresponding block executed.

Remaining branches are skipped.

### 🎨 Flowchart

```mermaid
flowchart TD
    A(["Start"])
    B{"Condition 1?"}
    C["Execute Block 1"]
    D{"Condition 2?"}
    E["Execute Block 2"]
    F{"Condition 3?"}
    G["Execute Block 3"]
    H["Execute else Block"]
    I(["Continue"])

    A --> B
    B -->|Yes| C
    B -->|No| D
    D -->|Yes| E
    D -->|No| F
    F -->|Yes| G
    F -->|No| H

    C --> I
    E --> I
    G --> I
    H --> I
```

---

## 🧪 4.2 Student Grading System

```python
marks = 85

if marks >= 90:
    print("Grade A")

elif marks >= 80:
    print("Grade B")

elif marks >= 70:
    print("Grade C")

elif marks >= 60:
    print("Grade D")

else:
    print("Grade F")
```

Output:

```text
Grade B
```

### 🧠 How Python Executes It

Given:

```python
marks = 85
```

First condition:

```python
marks >= 90
```

Result: `False`

Second condition:

```python
marks >= 80
```

Result: `True`

Python executes:

```python
print("Grade B")
```

Remaining branches are skipped.

### ⚠️ Important: Order Matters!

Consider this incorrect arrangement:

```python
marks = 95

if marks >= 60:
    print("Grade D")

elif marks >= 80:
    print("Grade B")

elif marks >= 90:
    print("Grade A")
```

Output:

```text
Grade D
```

Why?

Because `95 >= 60` is already true.

Python never reaches the later conditions.

**Engineering lesson: Put more specific or higher-priority conditions before broader conditions when their ranges overlap.**

---

## 🔐 4.3 Validate Input Ranges

A production-style grading example should also validate marks.

```python
marks = 85

if marks < 0 or marks > 100:
    print("Invalid marks")

elif marks >= 90:
    print("Grade A")

elif marks >= 80:
    print("Grade B")

elif marks >= 70:
    print("Grade C")

elif marks >= 60:
    print("Grade D")

else:
    print("Grade F")
```

### 💡 Why Is This Better?

Without validation, a value such as `150` would incorrectly receive Grade A.

Correct programs must handle invalid input, not just expected input.

---

# 🧩 PART 05 — NESTED CONDITIONAL STATEMENTS

Ab thoda advanced scenario.

Imagine ek application mein login verification hoti hai.

First check:

- Username correct hai?

If yes, then check:

- Password correct hai?

If both conditions pass, grant access.

This structure is called nested conditional statements.

## 🧠 5.1 What Is a Nested if Statement?

A nested `if` statement is an `if` statement placed inside another conditional block.

### Syntax

```python
if condition_1:

    if condition_2:
        statement

    else:
        alternative_statement

else:
    outer_alternative
```

### 🎨 Visualisation

```mermaid
flowchart TD
    A(["Start"])
    B{"Username Correct?"}
    C{"Password Correct?"}
    D["Access Granted"]
    E["Incorrect Password"]
    F["Invalid Username"]

    A --> B
    B -->|Yes| C
    B -->|No| F
    C -->|Yes| D
    C -->|No| E
```

---

## 🧪 5.2 Login Verification Example

```python
username = "admin"
password = "1234"

if username == "admin":

    if password == "1234":
        print("Login successful")

    else:
        print("Incorrect password")

else:
    print("Invalid username")
```

Output:

```text
Login successful
```

### Another Example

```python
username = "guest"
password = "1234"

if username == "admin":

    if password == "1234":
        print("Login successful")

    else:
        print("Incorrect password")

else:
    print("Invalid username")
```

Output:

```text
Invalid username
```

### 💡 Understanding the Structure

Outer condition:

```python
if username == "admin":
```

Inner condition:

```python
if password == "1234":
```

The inner condition is evaluated only when the outer condition succeeds.

### 🏢 Industry Applications

Nested decisions appear in:

- Multi-step form validation.
- Product eligibility.
- Order processing.
- Permission checks.
- Configuration handling.

**Security note:** This is only a control-flow demonstration. Real authentication must never rely on hardcoded plaintext passwords.

---

# 🔀 PART 06 — COMBINING CONDITIONS

Ab Chapter 05 ke logical operators ko yaad karo!

We learned:

- `and`
- `or`
- `not`

These operators become extremely useful when multiple conditions must be checked.

## 🔗 6.1 Using AND

Suppose a student needs:

- At least 75% attendance.
- At least 40 marks.

```python
attendance = 85
marks = 65

if attendance >= 75 and marks >= 40:
    print("Student is eligible")

else:
    print("Student is not eligible")
```

Output:

```text
Student is eligible
```

Both conditions must be true.

---

## 🔀 6.2 Using OR

Suppose a user can verify an account using either:

- Email verification.
- Phone verification.

```python
email_verified = False
phone_verified = True

if email_verified or phone_verified:
    print("Verification accepted")

else:
    print("Verification required")
```

Output:

```text
Verification accepted
```

At least one condition must be true.

---

## 🚫 6.3 Using NOT

Suppose an account should remain accessible if it is not blocked.

```python
account_blocked = False

if not account_blocked:
    print("Account is active")

else:
    print("Account is blocked")
```

Output:

```text
Account is active
```

---

## ⚡ 6.4 Combining Multiple Logical Conditions

```python
age = 22
has_identity_card = True
account_active = True

if age >= 18 and has_identity_card and account_active:
    print("Access approved")

else:
    print("Access denied")
```

Output:

```text
Access approved
```

### 🧠 Important

Complex conditions ko readable banane ke liye parentheses use karo.

```python
if (age >= 18) and (has_identity_card is True):
    print("Eligible")
```

Even when parentheses are not strictly required, they make the intended grouping clearer.

---

# 🎨 PART 07 — TRUTHY AND FALSY VALUES

Ab ek interesting Python feature!

Kya `if` ke andar sirf `True` aur `False` hi use kar sakte hain?

Nahi! 😂

Python objects ko truth value ke according evaluate karta hai.

## 🧠 7.1 What Are Truthy and Falsy Values?

A truthy value evaluates to `True` in a Boolean context.

A falsy value evaluates to `False`.

### Common Falsy Values

| Value | Boolean Result |
|---|---|
| `False` | False |
| `None` | False |
| `0` | False |
| `0.0` | False |
| `0j` | False |
| `""` | False |
| `[]` | False |
| `()` | False |
| `{}` | False |
| `set()` | False |

Most other objects are truthy.

---

## 🧪 7.2 Practical Example

```python
username = ""

if username:
    print("Username provided")

else:
    print("Username is empty")
```

Output:

```text
Username is empty
```

Why?

Because an empty string is falsy.

### Another Example

```python
students = ["Aman", "Rahul"]

if students:
    print("Student records found")

else:
    print("No student records")
```

Output:

```text
Student records found
```

An empty list is falsy, but a non-empty list is truthy.

### ⚠️ Important Distinction

```python
if age:
    print("Age exists")
```

This checks whether `age` is truthy.

It does not specifically check whether `age` is a valid positive age.

For example:

```python
age = -5

if age:
    print("Age exists")
```

Output:

```text
Age exists
```

Negative five is truthy!

If you need to validate age, write:

```python
if age > 0:
    print("Valid positive age")
```

**Never confuse truthiness with business validation.** 💜

---

# ⚡ PART 08 — SHORT-CIRCUIT EVALUATION IN CONDITIONS

Remember Chapter 05?

We discussed short-circuit evaluation.

Now let's see why it matters in conditional statements.

## 🧠 8.1 AND Short-Circuiting

```python
user = None

if user is not None and user.is_active:
    print("Active user")
else:
    print("No active user")
```

Output:

```text
No active user
```

Python evaluates the first condition.

```python
user is not None
```

Result:

```python
False
```

Since the first operand of `and` is false, Python does not evaluate the second operand.

This prevents accessing `.is_active` on `None`.

### 🎯 Why Is This Important?

Without short-circuiting, accessing:

```python
user.is_active
```

when `user` is `None` would raise an `AttributeError`.

---

## 🔀 8.2 OR Short-Circuiting

```python
is_admin = True

if is_admin or check_permission():
    print("Access granted")
```

If `is_admin` is truthy, Python does not need to evaluate `check_permission()`.

### ⚠️ Engineering Warning

Avoid putting important side effects inside conditions if short-circuiting could skip them.

For example, don't depend on a function being called when it appears on the right side of an expression that may short-circuit.

---

# 🎯 PART 09 — CONDITIONAL EXPRESSIONS

Python also supports a compact way to choose between two values.

This is called a conditional expression or ternary expression.

## 🧠 9.1 What Is a Conditional Expression?

A conditional expression evaluates a condition and returns one of two expressions.

### Syntax

```python
value_if_true if condition else value_if_false
```

Example:

```python
age = 20

status = "Adult" if age >= 18 else "Minor"

print(status)
```

Output:

```text
Adult
```

### 🎨 Visualisation

```mermaid
flowchart TD
    A["Evaluate Condition"]
    B{"Condition True?"}
    C["Select First Expression"]
    D["Select Second Expression"]
    E["Assign Result"]

    A --> B
    B -->|Yes| C
    B -->|No| D
    C --> E
    D --> E
```

---

## 🧪 9.2 Practical Examples

### Example 1 — Even or Odd

```python
number = 10

result = "Even" if number % 2 == 0 else "Odd"

print(result)
```

Output:

```text
Even
```

### Example 2 — Pass or Fail

```python
marks = 65

result = "Pass" if marks >= 40 else "Fail"

print(result)
```

Output:

```text
Pass
```

### Example 3 — Maximum Number

```python
a = 10
b = 20

maximum = a if a > b else b

print(maximum)
```

Output:

```text
20
```

### ⚠️ When Should You Avoid It?

Don't use deeply nested conditional expressions.

Bad readability:

```python
result = "A" if x > 90 else "B" if x > 80 else "C" if x > 70 else "F"
```

For complex decision logic, normal `if-elif-else` is easier to understand and maintain.

**Readable code beats unnecessarily compact code.** 💜

---

# 🧩 PART 10 — THE pass STATEMENT

Sometimes tum conditional block create karna chahte ho, but implementation baad mein karoge.

Python empty suite allow nahi karta.

For this purpose, `pass` statement use hota hai.

## 🧠 10.1 What Is pass?

`pass` is a null operation. It performs no action when executed.

Example:

```python
age = 20

if age >= 18:
    pass

print("Program completed")
```

Output:

```text
Program completed
```

### Why Use pass?

Suppose tum ek large application design kar rahe ho.

Abhi decision logic ka structure prepare karna hai, implementation later karoge.

```python
payment_status = "pending"

if payment_status == "success":
    pass

elif payment_status == "pending":
    pass

else:
    pass
```

This code is syntactically valid.

### ⚠️ Important

`pass` condition ko skip nahi karta.

It simply does nothing inside the executed block.

---

# 🧠 PART 11 — MULTIPLE CONDITIONS AND DECISION DESIGN

Ab real software engineering mindset develop karte hain.

Imagine tum ek admission eligibility system develop kar rahe ho.

Requirements:

- Student must have at least 60 marks.
- Attendance must be at least 75%.
- Application must be submitted.

A simple implementation:

```python
marks = 75
attendance = 80
application_submitted = True

if (
    marks >= 60
    and attendance >= 75
    and application_submitted
):
    print("Admission eligibility confirmed")

else:
    print("Admission eligibility not satisfied")
```

### 🏗️ Decision Table

Before writing code, requirements ko table mein convert karna useful hota hai.

| Marks Valid | Attendance Valid | Application Submitted | Result |
|---|---|---|---|
| True | True | True | Eligible |
| True | True | False | Not eligible |
| True | False | True | Not eligible |
| False | True | True | Not eligible |
| False | False | False | Not eligible |

### 💡 Engineering Insight

A decision table makes business rules explicit.

Before implementing complex conditions, identify:

1. Inputs.
2. Possible values.
3. Conditions.
4. Expected outputs.
5. Invalid cases.

This reduces logical mistakes.

---

# 🏢 PART 12 — INDUSTRY REALITY CHECK

## 🔥 ENGINEERING SIMULATION: THE BROKEN ORDER APPROVAL SYSTEM

Imagine tum ek e-commerce company mein backend developer ho.

Requirement:

> Approve an order only when payment is successful, the product is available and the customer's account is active.

### 📋 Business Rules

```text
Payment Successful = True
Product Available = True
Account Active = True
```

All three conditions must be satisfied.

### ❌ STEP 1 — Incorrect Implementation

A developer writes:

```python
payment_successful = False
product_available = True
account_active = True

if payment_successful or product_available or account_active:
    print("Order approved")

else:
    print("Order rejected")
```

Output:

```text
Order approved
```

But wait!

Payment failed!

Why did the system approve the order? 😭

### 🔍 STEP 2 — Root-Cause Analysis

The requirement says:

All three conditions must be true.

But the developer used:

```python
or
```

`or` requires only one truthy operand.

That is the logical defect.

### 🏗️ STEP 3 — Correct the Implementation

```python
payment_successful = False
product_available = True
account_active = True

if payment_successful and product_available and account_active:
    print("Order approved")

else:
    print("Order rejected")
```

Output:

```text
Order rejected
```

### 🧪 STEP 4 — Test Different Scenarios

| Payment | Product | Account | Expected Result |
|---|---|---|---|
| True | True | True | Approved |
| False | True | True | Rejected |
| True | False | True | Rejected |
| True | True | False | Rejected |
| False | False | False | Rejected |

### 🔐 STEP 5 — Improve the Design

For maintainability, separate the business rule into a function.

```python
def can_approve_order(payment_successful, product_available, account_active):

    return (
        payment_successful
        and product_available
        and account_active
    )


result = can_approve_order(
    payment_successful=True,
    product_available=True,
    account_active=True
)

if result:
    print("Order approved")
else:
    print("Order rejected")
```

Output:

```text
Order approved
```

### ⚖️ STEP 6 — Engineering Trade-Offs

| Design | Benefit | Limitation |
|---|---|---|
| Direct `if` statement | Simple | Can become difficult to maintain |
| Combined logical condition | Compact | Complex expressions can be hard to read |
| Separate function | Reusable and testable | Adds abstraction |
| Decision table | Clarifies business requirements | Requires maintenance when rules change |

### 🏆 ENGINEERING LESSON

The program was syntactically correct.

There was no Python error.

But the business logic was incorrect.

**A successful execution does not guarantee a correct decision.**

Real engineers test not only whether the code runs, but also whether it makes the correct decision for every relevant scenario.

> ⚠️ This is a hypothetical engineering simulation, not a documented incident from a specific company.

---

# 🧪 PART 13 — PRACTICAL LABORATORY

Enough explanation, mere bhai! 😂🔥

Ab actual decision-making systems banate hain.

## 🧪 LAB 01 — EVEN OR ODD CHECKER

Requirements:

- Accept an integer.
- Use modulus.
- Print whether the number is even or odd.

Example:

```text
Enter number: 17
Result: Odd
```

## 🧪 LAB 02 — STUDENT GRADING SYSTEM

Requirements:

- Accept marks.
- Validate range from 0 to 100.
- Assign grade using `if-elif-else`.

Suggested grading:

| Marks | Grade |
|---|---|
| 90–100 | A |
| 80–89 | B |
| 70–79 | C |
| 60–69 | D |
| 40–59 | E |
| Below 40 | F |

## 🧪 LAB 03 — LOGIN VALIDATION

Create a basic educational login simulation.

Requirements:

- Check username.
- Check password.
- Display appropriate messages.

Use nested conditional statements.

Do not use hardcoded credentials in real authentication systems.

## 🧪 LAB 04 — ATM WITHDRAWAL ELIGIBILITY

Requirements:

- Check whether the account is active.
- Check whether balance is sufficient.
- Check whether withdrawal amount is positive.

Display the correct result.

## 🧪 LAB 05 — TRIANGLE VALIDATION

Accept three side lengths.

A valid triangle must satisfy:

\[
a+b>c
\]

\[
a+c>b
\]

\[
b+c>a
\]

Also reject zero or negative side lengths.

## 🧪 LAB 06 — DISCOUNT ELIGIBILITY

Requirements:

- Purchase amount at least ₹5,000 → 10% discount.
- Purchase amount at least ₹10,000 → 15% discount.
- Otherwise → No discount.

Make sure the conditions are ordered correctly.

## 🧪 LAB 07 — TEMPERATURE CLASSIFIER

Classify temperature:

- Below 0°C → Freezing.
- 0°C to 15°C → Cold.
- 16°C to 30°C → Moderate.
- Above 30°C → Hot.

## 🧪 LAB 08 — MINI ACCESS CONTROL SYSTEM

Requirements:

- Account must be active.
- User must be an administrator or authorised moderator.
- Account must not be blocked.

Use logical operators.

## 🧪 LAB 09 — SIMPLE ORDER APPROVAL ENGINE

Implement the business rules from the Industry Reality Check.

Write a function that accepts:

- Payment status.
- Product availability.
- Account status.

Return whether the order can be approved.

---

# 🎓 PART 14 — AKTU EXAMINATION PREPARATION

Ab university exam mode ON! 📚🔥

## 📝 Important Short-Answer Questions

### Q1. What is a conditional statement?

A conditional statement controls program execution based on the evaluation of a condition.

### Q2. What is an if statement?

An `if` statement executes a block of code when its condition evaluates to a truthy value.

### Q3. What is the purpose of else?

The `else` block executes when the associated `if` condition is falsy.

### Q4. What is elif?

`elif` means else-if. It is used to check additional conditions when preceding conditions are false.

### Q5. What is a nested if statement?

A nested `if` statement is an `if` statement placed inside another conditional block.

### Q6. What are truthy and falsy values?

Truthy values evaluate to true in a Boolean context, whereas falsy values evaluate to false.

### Q7. What is a conditional expression?

A conditional expression selects one of two expressions based on a condition.

### Q8. What is the purpose of pass?

`pass` is a null statement that performs no operation.

---

## 📖 Important Long-Answer Questions

1. Explain the `if` statement with syntax and flowchart.
2. Explain the `if-else` statement with a suitable example.
3. Explain `if-elif-else` with a grading program.
4. What are nested conditional statements? Explain with an example.
5. Explain the role of logical operators in decision-making.
6. Explain truthy and falsy values in Python.
7. Explain conditional expressions with suitable examples.
8. Differentiate between `if`, `if-else` and `if-elif-else`.
9. Write a Python program to check whether a number is positive, negative or zero.
10. Write a program to determine student grades using conditional statements.

### 🎯 AKTU Answer-Writing Strategy

For a conditional statement question:

1. Write the definition.
2. Explain the syntax.
3. Draw the flowchart.
4. Explain the execution.
5. Write a suitable Python program.
6. Show the output.

For nested conditions, indentation and flowchart clarity are particularly important.

---

# 🧠 PART 15 — GATE & TECHNICAL INTERVIEW PREPARATION

Let's test your conceptual clarity! 😎

### Q1. Can an if statement exist without else?

Yes. An `if` statement can independently execute a block when its condition is true.

### Q2. Can an if statement contain multiple elif blocks?

Yes. Multiple `elif` branches can be used to evaluate different conditions.

### Q3. Does Python evaluate every elif condition?

No. Python evaluates branches in order and stops after finding the first true condition.

### Q4. What is the difference between nested if and elif?

Nested `if` places a conditional statement inside another block. `elif` provides another condition in the same conditional chain.

### Q5. Is an empty list true or false in a conditional expression?

An empty list is falsy.

### Q6. Is a negative integer falsy?

No. Non-zero negative integers are truthy.

### Q7. What happens when no condition in an if-elif chain is true and no else exists?

No branch executes, and program execution continues after the conditional statement.

### Q8. What is the difference between a conditional statement and conditional expression?

A conditional statement controls execution of blocks, whereas a conditional expression evaluates to one of two selected values.

### Q9. Why is condition ordering important?

Because Python executes only the first matching branch in an `if-elif-else` chain.

### Q10. What is short-circuit evaluation?

It is the process of stopping logical expression evaluation when the final result is already determined.

---

# 🧠 PART 16 — CHAPTER ASSESSMENT

Time to prove that Python decision-making is under control! 😂🔥

## 📝 SECTION A — MULTIPLE CHOICE QUESTIONS

**1. Which keyword starts a conditional statement?**

A. `when`

B. `if`

C. `check`

D. `condition`

**2. Which keyword is used to check another condition?**

A. `otherwise`

B. `elif`

C. `repeat`

D. `then`

**3. Which block executes when all conditions are false?**

A. `if`

B. `elif`

C. `else`

D. `pass`

**4. Which of the following is falsy?**

A. `-5`

B. `"Python"`

C. `[]`

D. `[0]`

**5. Which statement performs no operation?**

A. `skip`

B. `pass`

C. `stop`

D. `null`

**6. What is the output?**

```python
age = 20

if age >= 18:
    print("Adult")
else:
    print("Minor")
```

A. Adult

B. Minor

C. Error

D. None

**7. What happens when the first elif condition is true?**

A. All elif blocks execute.

B. Only the else block executes.

C. The matching block executes and remaining branches are skipped.

D. Python raises an error.

**8. What is the output?**

```python
print(bool([]))
```

A. True

B. False

C. None

D. Error

**9. Which expression is a valid conditional expression?**

A. `if x then y`

B. `x if condition else y`

C. `x else y if condition`

D. `condition ? x : y`

**10. What is the purpose of nested if?**

A. Repeat code.

B. Store values.

C. Place a conditional statement inside another block.

D. Perform arithmetic.

---

## 🧠 SECTION B — CONCEPTUAL QUESTIONS

1. Explain the control flow of a Python program.
2. Differentiate between `if` and `if-else`.
3. Explain `if-elif-else` with a flowchart.
4. Explain nested conditional statements.
5. What are truthy and falsy values?
6. Explain short-circuit evaluation.
7. Explain conditional expressions.
8. Why does condition ordering matter?

## 💻 SECTION C — CODING CHALLENGES

### Challenge 01 — Number Classifier

Determine whether a number is:

- Positive.
- Negative.
- Zero.

### Challenge 02 — Largest of Three Numbers

Accept three numbers and determine the largest.

### Challenge 03 — Leap Year Checker

Determine whether a given year is a leap year.

Use the correct Gregorian leap-year rules.

### Challenge 04 — Student Grade Calculator

Validate marks and assign grades.

### Challenge 05 — Triangle Classifier

Validate triangle sides and classify the triangle as:

- Equilateral.
- Isosceles.
- Scalene.

### Challenge 06 — Login Decision System

Check account status and login conditions.

### Challenge 07 — Discount Calculator

Determine discount based on purchase amount.

### Challenge 08 — Electricity Bill Classification

Calculate a simplified bill using different consumption slabs.

Clearly define your slab rules before implementing the program.

---

# 🏆 PART 17 — CHAPTER MASTERY CHECKLIST

| Skill | Completion |
|---|---|
| 🧠 Understand control flow | ☐ |
| 🎯 Use if statement | ☐ |
| 🔄 Use if-else | ☐ |
| 🪜 Use if-elif-else | ☐ |
| 🧩 Implement nested conditions | ☐ |
| 🔐 Combine logical operators | ☐ |
| 🎨 Understand truthy/falsy values | ☐ |
| ⚡ Understand short-circuit evaluation | ☐ |
| 🎯 Use conditional expressions | ☐ |
| 🧱 Understand pass statement | ☐ |
| 🏢 Design decision tables | ☐ |
| 🧪 Build grading system | ☐ |
| 🔐 Build access control simulation | ☐ |
| 🛒 Build order approval engine | ☐ |

### 🏆 Completion Standard

Chapter complete tab mark karna jab tum:

- Conditional statements independently write kar sako.
- Multiple conditions combine kar sako.
- Nested conditions understand kar sako.
- Truthy/falsy behaviour explain kar sako.
- Decision flowcharts draw kar sako.
- Business requirements ko code mein translate kar sako.
- Edge cases test kar sako.

---

# 🔗 PART 18 — OFFICIAL LEARNING RESOURCES

| Resource | Link |
|---|---|
| 🐍 Python if Statements | https://docs.python.org/3/tutorial/controlflow.html#if-statements |
| 🔀 Compound Statements | https://docs.python.org/3/reference/compound_stmts.html |
| 🧠 Boolean Operations | https://docs.python.org/3/reference/expressions.html#boolean-operations |
| ⚡ Truth Value Testing | https://docs.python.org/3/library/stdtypes.html#truth-value-testing |
| 🎯 Conditional Expressions | https://docs.python.org/3/reference/expressions.html#conditional-expressions |

---

# 💜 FINAL THOUGHTS — YOU HAVE TAUGHT PYTHON TO MAKE DECISIONS!

OYYYY MERE BHAI! 😂🔥

Chapter ke beginning mein humne ek simple problem dekhi thi:

Payment successful hai ya nahi?

Ab tum Python ko multiple conditions evaluate karna aur situations ke according different actions perform karna sikha chuke ho.

Aaj humne cover kiya:

- 🔀 Control flow.
- 🎯 `if` statement.
- 🔄 `if-else`.
- 🪜 `if-elif-else`.
- 🧩 Nested conditions.
- 🔐 Logical conditions.
- 🎨 Truthy and falsy values.
- ⚡ Short-circuit evaluation.
- 🎯 Conditional expressions.
- 🧱 `pass` statement.
- 🏢 Industry decision-making simulations.

Lekin ek important baat yaad rakhna:

**Writing a condition is easy. Designing a correct decision system is engineering.**

Real applications mein wrong condition:

- Incorrect payment approval cause kar sakti hai.
- Invalid users ko access de sakti hai.
- Wrong grades generate kar sakti hai.
- Business rules violate kar sakti hai.
- Unexpected application behaviour create kar sakti hai.

Isliye conditions likhne se pehle requirements samjho, decision table banao, edge cases identify karo aur tests execute karo.

That's how engineers think. 💜

---

# 🚀 YOUR NEXT MISSION

Chapter 07 se pehle ye tasks complete karo:

1. 🧪 Student Grading System build karo.
2. 🔐 Login Decision System implement karo.
3. 🔺 Triangle Classifier banao.
4. 🛒 Order Approval Engine implement karo.
5. ⚡ Truthy/Falsy experiments execute karo.
6. 🧠 At least 10 complex conditions evaluate karo.
7. 🎨 Apne decision systems ke flowcharts banao.

Aur haan...

Agar Python tumhari condition ke according wrong branch execute kar raha hai, toh pehle condition aur uske logical operators inspect karna. 😂

**Understand the requirement. Design the logic. Implement the condition. Test every branch.** 🔥

---

<div align="center">

# 🐍 NEXT CHAPTER — CHAPTER 07

# ITERATION AND LOOPS 🔁

### Teach Python How to Repeat Tasks Without Rewriting Code! 🚀

Next chapter mein hum explore karenge:

- `while` Loop
- `for` Loop
- `range()` Function
- Loop Execution
- `break`
- `continue`
- Nested Loops
- Loop Control
- Real-World Automation

**Ab Python decisions le sakta hai. Next, usse repetitive tasks automate karna sikhaayenge!** 😂🔥

💜 KEEP LEARNING. KEEP BUILDING. KEEP DEBUGGING. 💜

**WE ARE BUILDING ENGINEERS, NOT JUST CODE WRITERS!** 🚀

</div>
