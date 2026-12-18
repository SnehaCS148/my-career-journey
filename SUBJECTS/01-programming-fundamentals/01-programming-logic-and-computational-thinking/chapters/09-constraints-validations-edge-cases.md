# ⚠️ Chapter 09 — Constraints, Validation & Edge Cases

> **The Engineering Journey — Subject 01: Programming Fundamentals & Multi-Language Foundations**  
> **Module 01:** Programming Logic & Computational Thinking  
> **Chapter:** 09 — Constraints, Validation & Edge Cases  
> **Level:** Beginner → Engineering Foundations  
> **Estimated Learning Time:** 2–3 hours  
> **Prerequisites:** Problem Understanding, Problem Decomposition, Algorithmic Thinking, Logical Reasoning, IPO Model.

---

# 👋 1. Welcome Back, Engineer!

Let's begin with a small experiment.

Imagine you're building a student result calculator.

Your program asks:

```text
Enter your marks:
```

A student enters:

```text
85
```

Everything works. 🎉

Another student enters:

```text
-20
```

Someone enters:

```text
150
```

And someone else enters:

```text
banana
```

Now your beautiful program is having an existential crisis. 🫠

Why?

Because you designed it for the expected input, but forgot that real users don't always behave as expected.

This is one of the most important lessons in software engineering:

**A program must handle not only expected inputs, but also invalid, unusual, and boundary inputs.**

Today, we'll learn how to think about these situations before they become bugs.

---

# 🎯 2. Learning Outcomes

By the end of this chapter, you should be able to:

1. Define constraints in computational problems.
2. Identify input and output constraints.
3. Differentiate valid, invalid, and boundary values.
4. Understand input validation.
5. Identify edge cases.
6. Apply boundary-value analysis.
7. Understand defensive programming.
8. Design algorithms that handle unusual inputs.
9. Implement basic validation in C.
10. Develop test cases for normal, invalid, and boundary conditions.

**Competency target:** Given a programming problem, you should be able to identify its constraints, determine its edge cases, and design a solution that handles them correctly.

---

# 🧠 3. What Are Constraints?

A **constraint** is a condition, restriction, or limitation that defines what is permitted or expected in a problem.

In programming, constraints help us understand:

- What inputs are allowed?
- What values are not allowed?
- How large can the input become?
- What conditions must the output satisfy?
- What resources or operations are limited?

### Example: Student Marks Calculator

Suppose a student can receive marks between 0 and 100.

The constraint is:

\[
0 \leq Marks \leq 100
\]

This means:

| Marks | Validity |
|---:|---|
| -10 | Invalid |
| 0 | Valid |
| 25 | Valid |
| 75 | Valid |
| 100 | Valid |
| 101 | Invalid |

Notice something interesting.

Both 0 and 100 are valid.

These are called **boundary values** because they lie at the limits of the permitted range.

We'll explore them shortly.

### Why Do Constraints Matter?

Consider this program:

```c
int marks;

scanf("%d", &marks);

printf("Marks = %d", marks);
```

The program accepts an integer, but it doesn't check whether that integer represents valid marks.

It accepts:

```text
Marks = 5000
```

The program may execute successfully, but the result doesn't satisfy the problem's requirements.

**Important distinction:**

A program executing without crashing does not automatically mean it is producing a correct result.

---

# 📦 4. Types of Constraints

Constraints can be classified into several categories.

## 4.1 Input Constraints

Input constraints define the permitted input values.

Example:

```text
Age must be between 1 and 120.
```

Mathematically:

\[
1 \leq Age \leq 120
\]

Other examples:

- Marks must be between 0 and 100.
- Quantity must be a positive integer.
- Password must satisfy specified security rules.
- Temperature must be within the supported measurement range.

## 4.2 Output Constraints

Output constraints define conditions that the generated result must satisfy.

Example:

A percentage calculated from marks out of 100 must be within:

\[
0 \leq Percentage \leq 100
\]

Another example:

A program calculating the number of students in a class must produce a non-negative integer.

## 4.3 Size Constraints

Size constraints define the maximum or minimum amount of data a program must handle.

Example:

```text
1 ≤ N ≤ 1000
```

This tells us that the input size `N` can range from 1 to 1000.

Why does this matter?

Because a program that works for 10 elements might not work correctly for 10 million elements.

Size constraints can influence:

- Data structures.
- Memory requirements.
- Algorithm selection.
- Execution time.
- Input handling.

We'll study these implications in greater depth in Data Structures and Algorithms.

## 4.4 Time Constraints

Time constraints specify how quickly an operation must complete.

For example:

```text
The system must respond within 2 seconds.
```

This is particularly important in real-time systems, interactive applications, and performance-sensitive software.

## 4.5 Resource Constraints

Resource constraints describe limitations on available resources.

Examples:

- Limited RAM.
- Limited storage.
- Limited battery power.
- Restricted network bandwidth.
- Limited CPU processing capacity.

Think about your smartphone.

A mobile application cannot assume that unlimited memory, processing power, or battery capacity is available.

Engineering means working within real limitations.

---

# 📊 5. Valid, Invalid & Boundary Values

This is one of the most important sections of the chapter.

Let's understand it using a simple example.

Suppose a system accepts an age between 18 and 60.

The valid range is:

\[
18 \leq Age \leq 60
\]

### 5.1 Valid Values

Values that satisfy all specified constraints.

Examples:

```text
18
25
40
60
```

### 5.2 Invalid Values

Values that violate one or more constraints.

Examples:

```text
-5
17
61
100
```

### 5.3 Boundary Values

Boundary values are values located at or immediately around the limits of an allowed range.

For the range:

\[
18 \leq Age \leq 60
\]

The important boundary test values are:

| Value | Classification |
|---:|---|
| 17 | Just below minimum |
| 18 | Minimum boundary |
| 19 | Just above minimum |
| 59 | Just below maximum |
| 60 | Maximum boundary |
| 61 | Just above maximum |

Why test these values?

Because programming errors frequently occur around conditions such as:

```c
if (age >= 18 && age <= 60)
```

A small mistake can change the behaviour:

```c
if (age > 18 && age < 60)
```

Now the program rejects 18 and 60, even though both are valid.

One tiny symbol changed the result.

Welcome to programming. 😂

---

# 🔍 6. Boundary-Value Analysis

**Boundary-Value Analysis (BVA)** is a software testing technique that focuses on values at the edges of an allowed input range.

The basic idea:

> Test the minimum, maximum, and nearby values because boundary conditions are common sources of defects.

### Example

A system accepts numbers from 1 to 100.

Instead of testing only random values, select:

```text
0
1
2
99
100
101
```

These values help test the limits of the system.

### Visual Representation

```text
INVALID          VALID RANGE           INVALID
   │                  │                   │
   ▼                  ▼                   ▼

--- 0 ---- 1 ---- 2 ........ 99 ---- 100 ---- 101 ---
           ▲                            ▲
           │                            │
       Minimum                      Maximum
       Boundary                     Boundary
```

### Boundary Testing Table

| Test case | Input | Expected result |
|---|---:|---|
| Below minimum | 0 | Reject |
| Minimum | 1 | Accept |
| Above minimum | 2 | Accept |
| Normal value | 50 | Accept |
| Below maximum | 99 | Accept |
| Maximum | 100 | Accept |
| Above maximum | 101 | Reject |

### Why Not Test Only Normal Values?

Suppose your program accepts 50 correctly.

That proves very little about whether it handles:

- 0.
- 1.
- 100.
- 101.
- Negative values.

A reliable test strategy examines the boundaries, not just the middle.

---

# 🧩 7. What Are Edge Cases?

An **edge case** is an unusual or extreme situation that may expose problems in a program.

Edge cases often occur when inputs are:

- At their minimum or maximum.
- Empty.
- Extremely large or small.
- Repeated.
- Missing.
- Unexpectedly formatted.
- Structurally unusual.

Let's understand with examples.

### Example 1 — Division

Consider:

```c
result = a / b;
```

What happens when:

```text
a = 10
b = 0
```

Integer division by zero is undefined behaviour in C.

Therefore, a reliable program must check the denominator before performing the operation.

### Example 2 — Empty Input

Suppose a program calculates the average of numbers entered by a user.

What happens if the user enters no numbers?

The program must define what should happen when the number of values is zero.

### Example 3 — Negative Values

A program calculates the square root of a number.

What happens when the input is negative?

For real-valued square roots, negative inputs are outside the permitted domain.

### Example 4 — Extremely Large Values

Consider:

```c
int result = 100000 * 100000;
```

The mathematical result is 10,000,000,000, which exceeds the range of a typical 32-bit signed `int`.

The result cannot be represented correctly in that type.

This illustrates an important point:

**A mathematically valid operation may still be invalid for a particular programming data type.**

### Example 5 — Repeated Values

Suppose a program finds the largest number in an array:

```text
5, 5, 5, 5
```

A correct program should still return 5.

Repeated values are worth testing because some incorrect algorithms behave unexpectedly when values are equal.

---

# 🧪 8. Edge Cases in Different Programming Problems

Let's create a small engineering reference table.

| Problem | Important edge cases |
|---|---|
| Addition | Very large positive and negative values |
| Division | Denominator equals zero |
| Average | No elements |
| Searching | Empty array, missing element, duplicate elements |
| Sorting | Empty array, one element, already sorted array |
| String processing | Empty string, spaces, long input |
| Age validation | Minimum and maximum allowed age |
| Password validation | Empty, short, or malformed input |
| File handling | Missing file, empty file, unreadable file |
| Database lookup | No matching record, duplicate records |

These examples will become especially useful when we study DSA, DBMS, operating systems, and software testing.

---

# 🛡️ 9. Input Validation

**Input validation** is the process of checking whether supplied data satisfies the requirements of a system before using it for the intended operation.

Consider this requirement:

```text
Marks must be between 0 and 100.
```

A simple validation condition is:

```c
if (marks >= 0 && marks <= 100)
{
    printf("Valid marks");
}
else
{
    printf("Invalid marks");
}
```

Let's understand the condition.

```c
marks >= 0
```

Checks whether the marks are at least zero.

```c
marks <= 100
```

Checks whether the marks do not exceed 100.

The logical AND operator:

```c
&&
```

requires both conditions to be true.

Therefore:

```c
marks >= 0 && marks <= 100
```

means the marks must satisfy both limits.

### Important: Validation Has Multiple Layers

Consider:

```c
int marks;
scanf("%d", &marks);
```

This code attempts to read an integer.

But what if the user enters:

```text
hello
```

The conversion fails.

A robust program should check whether the input operation succeeded.

```c
if (scanf("%d", &marks) != 1)
{
    printf("Invalid input format.\n");
    return 1;
}
```

After successfully reading the integer, we can validate its permitted range:

```c
if (marks < 0 || marks > 100)
{
    printf("Marks must be between 0 and 100.\n");
    return 1;
}
```

Notice the difference:

- **Input conversion check:** Was an integer successfully read?
- **Range validation:** Is the integer within the permitted range?

These are two separate checks.

---

# 💻 10. Practical C Programming Lab

Now let's implement these ideas.

## Example 1 — Validate Student Marks

### Problem

Accept marks from the user and check whether they are within 0 and 100.

### C Program

```c
#include <stdio.h>

int main(void)
{
    int marks;

    printf("Enter marks: ");

    if (scanf("%d", &marks) != 1)
    {
        printf("Invalid input format.\n");
        return 1;
    }

    if (marks >= 0 && marks <= 100)
    {
        printf("Valid marks.\n");
    }
    else
    {
        printf("Invalid marks.\n");
    }

    return 0;
}
```

### Sample Execution 1

```text
Enter marks: 85
Valid marks.
```

### Sample Execution 2

```text
Enter marks: 150
Invalid marks.
```

### Sample Execution 3

```text
Enter marks: hello
Invalid input format.
```

---

## Example 2 — Prevent Division by Zero

### Problem

Accept two integers and divide the first by the second.

The program must reject a zero denominator.

### C Program

```c
#include <stdio.h>

int main(void)
{
    double a, b, result;

    printf("Enter two numbers: ");

    if (scanf("%lf %lf", &a, &b) != 2)
    {
        printf("Invalid input.\n");
        return 1;
    }

    if (b == 0.0)
    {
        printf("Division by zero is not allowed.\n");
        return 1;
    }

    result = a / b;

    printf("Result = %.2f\n", result);

    return 0;
}
```

### Sample Execution

```text
Enter two numbers: 20 4
Result = 5.00
```

Another execution:

```text
Enter two numbers: 20 0
Division by zero is not allowed.
```

**Engineering observation:** We check the denominator before performing division. This prevents an invalid operation.

For floating-point calculations, production systems may also need to consider non-finite values and numerical precision.

---

## Example 3 — Check Whether a Number Is Within a Range

### Problem

Accept an integer and check whether it belongs to the range 1 to 100.

```c
#include <stdio.h>

int main(void)
{
    int n;

    printf("Enter a number: ");

    if (scanf("%d", &n) != 1)
    {
        printf("Invalid input.\n");
        return 1;
    }

    if (n >= 1 && n <= 100)
    {
        printf("Number is within the range.\n");
    }
    else
    {
        printf("Number is outside the range.\n");
    }

    return 0;
}
```

Test it with:

```text
0
1
2
50
99
100
101
```

Don't test only 50. Test the boundaries too.

---

# 🧠 11. Defensive Programming

Now let's introduce an important professional engineering practice.

**Defensive programming** is the practice of writing software that anticipates unexpected conditions and handles them safely.

Instead of assuming everything will go perfectly, we design our programs to deal with problems.

### Example

A careless approach:

```c
int marks;

scanf("%d", &marks);

printf("%d", marks);
```

A more defensive approach:

```c
int marks;

if (scanf("%d", &marks) != 1)
{
    printf("Input error.\n");
    return 1;
}

if (marks < 0 || marks > 100)
{
    printf("Marks out of range.\n");
    return 1;
}

printf("Marks = %d\n", marks);
```

The second program checks:

1. Whether the input conversion succeeded.
2. Whether the value satisfies the permitted range.
3. Whether it is safe to continue with the intended operation.

### Common Defensive Programming Practices

- Validate external input.
- Check return values of functions.
- Handle missing files.
- Check array boundaries.
- Avoid division by zero.
- Check memory allocation results.
- Handle unexpected states.
- Avoid assuming network requests always succeed.

### Industry Connection

Consider a mobile application.

A developer cannot assume:

- The internet connection always works.
- The server always responds.
- The user always enters valid information.
- The device always has enough storage.
- The application always receives complete data.

Defensive programming helps make software more robust.

---

# 🏭 12. Industry Case Studies

## Case Study 1 — Online Banking Transaction 🏦

Imagine a customer transfers ₹5,000.

### Constraints

- Transfer amount must be positive.
- Account must be valid.
- Customer must be authenticated.
- The transaction must satisfy account and transfer limits.
- Sufficient funds must be available.

### Edge Cases

- Transfer amount is zero.
- Transfer amount is negative.
- Insufficient balance.
- Account does not exist.
- Network connection fails.
- The same transaction request is submitted more than once.

### Engineering Lesson

Financial software must validate inputs and also protect transaction correctness.

For example, duplicate transaction requests require careful handling so that a repeated request does not accidentally cause an unintended second transfer.

This leads to more advanced concepts such as transaction processing and idempotency, which we'll study later.

---

## Case Study 2 — Smartphone Battery Monitoring 📱

Suppose a mobile device receives battery readings.

### Constraints

The system must interpret measurements according to the hardware's supported ranges and measurement rules.

### Edge Cases

- Sensor reading unavailable.
- Sensor reading outside the expected range.
- Temperature changes rapidly.
- Battery information is stale.
- Communication with a hardware component fails.

### Engineering Lesson

A system should not blindly trust every reading.

It must distinguish between:

- A valid measurement.
- A missing measurement.
- An invalid measurement.
- A measurement that may be outdated.

This is particularly important in systems where software interacts with hardware.

---

## Case Study 3 — E-Commerce Checkout 🛒

A customer purchases five products.

### Constraints

- Product quantity must be positive.
- Products must be available.
- Prices must be valid.
- Discounts must satisfy eligibility rules.
- Payment must be successfully processed.

### Edge Cases

- Cart is empty.
- Product becomes unavailable during checkout.
- Quantity exceeds available inventory.
- Discount code has expired.
- Payment request times out.
- Customer submits checkout repeatedly.

### Engineering Lesson

A checkout system must handle more than the normal purchase path.

It must define what happens when a condition changes during processing.

---

# 🧪 13. Interactive Engineering Exercises

Try solving these before revealing the answers.

## Exercise 1 — Identify Constraints

A program accepts an integer representing a person's age.

The permitted range is 18 to 60.

Identify:

1. Minimum valid value.
2. Maximum valid value.
3. One value below the permitted range.
4. One value above the permitted range.

<details>
<summary>💡 Reveal Solution</summary>

1. Minimum: 18
2. Maximum: 60
3. Below minimum: 17
4. Above maximum: 61

</details>

---

## Exercise 2 — Find the Bug

Consider:

```c
if (marks > 0 && marks < 100)
{
    printf("Valid");
}
```

The requirement says marks between 0 and 100, inclusive.

What is wrong?

<details>
<summary>💡 Reveal Solution</summary>

The condition excludes 0 and 100.

Correct version:

```c
if (marks >= 0 && marks <= 100)
{
    printf("Valid");
}
```

</details>

---

## Exercise 3 — Identify Edge Cases

A program calculates the average of `N` integers.

Identify at least four edge cases.

<details>
<summary>💡 Reveal Solution</summary>

Possible edge cases:

1. `N = 0`.
2. `N = 1`.
3. Very large `N`.
4. Negative input values.
5. Extremely large integers.
6. Invalid input format.
7. Sum exceeds the selected integer type's range.

</details>

---

## Exercise 4 — Division Program

A program accepts two numbers and divides the first by the second.

What is the most important edge case?

<details>
<summary>💡 Reveal Solution</summary>

The denominator is zero.

The program must check for zero before performing the division.

</details>

---

## Exercise 5 — Array Processing

A program searches for a number in an array.

Identify important edge cases.

<details>
<summary>💡 Reveal Solution</summary>

1. Empty array.
2. Array containing one element.
3. Search element is absent.
4. Search element appears multiple times.
5. Search element is the first element.
6. Search element is the last element.
7. Array contains repeated values.

</details>

---

# 🎓 14. AKTU Examination Preparation

Let's prepare the examination-oriented portion.

### Important Theory Questions

**Q1. Define constraints in programming. Explain different types of constraints with examples.**

Expected structure:

1. Definition.
2. Input constraints.
3. Output constraints.
4. Size constraints.
5. Time constraints.
6. Resource constraints.
7. Examples.

**Q2. What is input validation? Explain its importance with a suitable example.**

**Q3. Define boundary-value analysis. Explain with an example.**

**Q4. What are edge cases? Why should programmers consider them?**

**Q5. Explain defensive programming with suitable examples.**

### Original AKTU-Style Practice Question

**Question:** A program accepts an integer between 1 and 100. Identify valid, invalid, and boundary values.

**Answer:**

Valid range:

\[
1 \leq N \leq 100
\]

| Value | Classification |
|---:|---|
| 0 | Invalid |
| 1 | Valid boundary |
| 2 | Valid |
| 50 | Valid |
| 99 | Valid |
| 100 | Valid boundary |
| 101 | Invalid |

These are original practice questions, not claimed official AKTU PYQs.

### Examination Tip

When explaining boundary-value analysis, always include:

- Minimum boundary.
- Maximum boundary.
- Values immediately below and above each boundary.

A simple table makes the answer easier to understand and evaluate.

---

# 🧠 15. GATE CSE Preparation

These are original GATE-style practice questions.

### Question 1 — MCQ

A program accepts integers in the range 10 to 50, inclusive.

Which value is invalid?

A. 10  
B. 25  
C. 50  
D. 51

<details>
<summary>💡 Reveal Answer</summary>

**Correct answer: D — 51**

The permitted range ends at 50.

</details>

### Question 2 — MSQ

Which of the following are useful boundary test values for the range:

\[
5 \leq X \leq 20
\]

A. 4  
B. 5  
C. 6  
D. 20  
E. 21

<details>
<summary>💡 Reveal Answer</summary>

**Correct answers: A, B, C, D, E**

All five values are useful:

- 4: immediately below minimum.
- 5: minimum.
- 6: immediately above minimum.
- 20: maximum.
- 21: immediately above maximum.

</details>

### Question 3 — Conceptual MCQ

Which statement about defensive programming is correct?

A. It assumes that inputs are always correct.  
B. It removes the need for testing.  
C. It anticipates unexpected conditions and handles them safely.  
D. It guarantees that software cannot contain bugs.

<details>
<summary>💡 Reveal Answer</summary>

**Correct answer: C**

Defensive programming improves robustness but cannot guarantee bug-free software.

</details>

### Question 4 — Numerical Practice

A system accepts integers between 1 and 10, inclusive.

How many integer values are valid?

<details>
<summary>💡 Reveal Answer</summary>

\[
10-1+1=10
\]

**Answer: 10**

</details>

---

# 🏗️ 16. Professional Engineering Assignment

## Project: Robust Student Marks Validator

Develop a C program that accepts marks for five subjects and generates a result report.

### Requirements

1. Accept five integer marks.
2. Reject non-integer input.
3. Reject marks outside 0–100.
4. Calculate total marks.
5. Calculate percentage.
6. Determine pass/fail status.
7. Display an informative result.

For this assignment, use the rule that a student must score at least 33 in every subject to pass.

### Required Test Cases

| Test | Input | Expected behaviour |
|---|---|---|
| Normal case | 80, 75, 90, 85, 70 | Valid; PASS |
| Minimum marks | 0, 0, 0, 0, 0 | Valid; FAIL |
| Maximum marks | 100, 100, 100, 100, 100 | Valid; PASS |
| Boundary pass | 33, 33, 33, 33, 33 | Valid; PASS |
| One failed subject | 80, 80, 32, 80, 80 | Valid; FAIL |
| Negative mark | -1, 80, 70, 60, 90 | Reject |
| Above maximum | 101, 80, 70, 60, 90 | Reject |
| Invalid format | 80, abc, 70, 60, 90 | Reject |

### Evaluation Rubric

| Criteria | Marks |
|---|---:|
| Correct constraint identification | 10 |
| Input handling | 15 |
| Range validation | 15 |
| Processing logic | 15 |
| Edge-case handling | 20 |
| Output correctness | 10 |
| Code readability | 5 |
| Test coverage | 10 |
| **Total** | **100** |

**Engineering challenge:** Make sure every test case produces the expected behaviour. Don't just test the normal case and declare victory. 😂

---

# 📝 17. Chapter Assessment

Check your understanding.

| Competency | Expected ability |
|---|---|
| Constraints | Identify problem restrictions |
| Validity | Classify valid and invalid values |
| Boundaries | Identify minimum and maximum values |
| BVA | Design boundary test cases |
| Edge cases | Identify unusual situations |
| Validation | Write input validation logic |
| Defensive programming | Handle unexpected conditions |
| C implementation | Build a validated program |
| Testing | Verify normal and unusual inputs |

### Mastery Checklist

- [ ] I understand programming constraints.
- [ ] I can identify input and output constraints.
- [ ] I understand valid and invalid values.
- [ ] I can identify boundary values.
- [ ] I understand boundary-value analysis.
- [ ] I can identify edge cases.
- [ ] I can validate user input in C.
- [ ] I understand defensive programming.
- [ ] I can design test cases.
- [ ] I can explain why normal-case testing is insufficient.

---

# 📚 18. Recommended Learning Resources

Explore these topics as you progress:

1. **C Programming:** Input validation, conditional statements, integer ranges, and data types.
2. **Software Testing:** Boundary-value analysis and equivalence partitioning.
3. **Software Engineering:** Defensive programming and error handling.
4. **Algorithms:** Input-size constraints and correctness.
5. **Secure Software Development:** Trust boundaries and untrusted input.

---

# 🚀 19. What's Next?

Let's look at how far we've progressed.

| Chapter | What we learned |
|---|---|
| 01 | Computational Thinking |
| 02 | Problem Understanding & Analysis |
| 03 | Problem Decomposition |
| 04 | Pattern Recognition |
| 05 | Abstraction & Generalization |
| 06 | Algorithmic Thinking |
| 07 | Logical Reasoning & Execution |
| 08 | Input–Process–Output |
| 09 | Constraints, Validation & Edge Cases |

We now have the foundational tools to understand and analyse computational problems.

But there's one more important skill.

Suppose someone gives you this problem:

> Build a system that manages a college's examination records.

You understand the requirements. You can identify the inputs, processing, outputs, and constraints.

But how do you transform that real-world situation into a precise computational representation?

How do you identify the entities, relationships, rules, and information that actually matter?

That's where our next chapter begins.

# 🔥 NEXT CHAPTER

## Chapter 10 — Translating Real-World Problems into Computational Models

We'll explore:

- Real-world problems vs computational problems.
- Identifying entities and attributes.
- Representing real-world information.
- Rules and relationships.
- State and behaviour.
- Modelling real-world processes.
- Converting requirements into computational representations.
- Engineering case studies.
- Practical modelling exercises.

---

> 🧑‍🏫 **A message from your senior engineer**
>
> A program that works for one input is a demonstration.
>
> A program that works for expected inputs is a solution.
>
> A program that handles unexpected conditions thoughtfully is moving towards reliable engineering.
>
> Don't just ask:
>
> "Does my code work?"
>
> Start asking:
>
> **"Under what conditions does my code stop working, and what should happen then?"**
>
> That's how engineers think. 💻🫠
