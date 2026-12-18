# 🧠 Chapter 06 — Algorithmic Thinking: Think Before You Code!

> **Course:** Programming Logic & Computational Thinking  
> **Training mode:** Interactive senior-engineer tutoring  
> **Learning tracks:** 🎓 AKTU · 🏆 GATE CSE · 🏭 Industry Engineering  
> **Module:** 01 — Programming Logic & Computational Thinking  
> **Level:** Beginner → Engineering Foundation  
> **Estimated learning time:** 4–5 hours, including practical exercises  
> **Prerequisites:** Chapters 01–05

---

# 👋 0. Welcome, Future Engineer!

Arreee! Back again? 😂☕

Good! Because today we're going to develop one of the most important skills in computer science.

**Algorithmic Thinking.** 🧠

Imagine your friend asks you:

"Bro, find the largest number from 100 numbers."

You open your laptop.

You stare at the screen.

You open VS Code.

You create `main.c`.

And then...

You stare at the screen again. 😭

```c
int main() {
    // bhai ab kya likhu?
}
```

HAHA! 😂

This is exactly why we learn algorithmic thinking BEFORE jumping into programming.

A programming language tells you how to write instructions.

Algorithmic thinking teaches you how to decide what those instructions should be.

### 🧑‍🏫 A message from your senior

Listen carefully, rookie.

You don't need to memorise 500 programs to become a good programmer.

You need to develop the ability to take an unfamiliar problem, reason about it, design a solution, verify that solution and then implement it.

That's the real skill.

> ⚡ **Senior's golden rule:** Don't ask, "Which code should I write?" Ask, "What exact steps would solve this problem, even if I had to perform them manually?"

### 🎯 Learning outcomes

By the end of this chapter, you should be able to:

- Explain algorithmic thinking.
- Understand what an algorithm is.
- Identify the essential properties of a valid algorithm.
- Convert problem statements into ordered steps.
- Design algorithms using variables, conditions and repetition.
- Write basic algorithms using pseudocode.
- Perform dry runs and trace algorithm execution.
- Identify incorrect or incomplete algorithms.
- Understand algorithm correctness and termination.
- Compare different approaches to the same problem.
- Connect algorithm design with real-world software engineering.

### 🗺️ Today's learning journey

```mermaid
flowchart TD
    A["🧠 Understand the problem"] --> B["📥 Identify inputs"]
    B --> C["🎯 Define expected outputs"]
    C --> D["📝 Design solution steps"]
    D --> E["🔀 Add decisions and repetition"]
    E --> F["🔬 Trace execution"]
    F --> G["🧪 Test correctness"]
    G --> H["💻 Implement the algorithm"]
```

---

# 🧩 1. What Exactly Is an Algorithm?

Let's start with a simple example.

You want to make Maggi. 🍜

Your process might be:

1. Take a pan.
2. Add water.
3. Heat the water.
4. Add noodles.
5. Add tastemaker.
6. Cook for the required duration.
7. Serve.

Congratulations! You've created a sequence of instructions. 😂

But what happens if you:

- Add noodles before taking a pan?
- Forget the water?
- Never stop heating?
- Serve the noodles before cooking?

The order and clarity of instructions matter.

Computers are even less forgiving than hungry humans. 😭

### Formal definition

An **algorithm** is a finite sequence of well-defined instructions that transforms given input into the required output to solve a particular problem.

In simple words:

An algorithm is a step-by-step solution plan.

### Example: Add two numbers

Problem:

Calculate the sum of two numbers.

Algorithm:

```text
START

INPUT A
INPUT B

SUM = A + B

DISPLAY SUM

STOP
```

Suppose:

```text
A = 10
B = 20
```

Then:

\[
SUM=10+20=30
\]

Output:

```text
30
```

Simple? Yes.

But don't underestimate this concept.

Almost every software application is built from algorithms working together.

---

# ⚙️ 2. Algorithm vs Program vs Programming Language

These three terms are related but different.

| Concept | Meaning | Example |
|---|---|---|
| Problem | What needs to be solved | Find the largest number |
| Algorithm | Step-by-step solution | Compare each number with the current maximum |
| Program | Implementation of the algorithm | C source code |
| Programming language | Formal language used to write the program | C, C++, Java, Python |

### Visual relationship

```mermaid
flowchart TD
    A["Problem"] --> B["Algorithm"]
    B --> C["Program"]
    C --> D["Compiler / Runtime"]
    D --> E["Execution"]
    E --> F["Output"]
```

### 🧑‍🏫 Quick check!

Can the same algorithm be implemented using C, C++, Java and Python?

<details>
<summary>🔐 Reveal answer</summary>

Absolutely!

An algorithm describes the solution logic independently of a particular programming language.

The same solution can be implemented in multiple languages, although language-specific details may differ.

</details>

This is why algorithmic thinking is a transferable skill.

Learn the logic properly, and learning another programming language becomes much easier.

---

# 🏆 3. Characteristics of a Good Algorithm

Not every collection of instructions qualifies as a good algorithm.

A reliable algorithm should satisfy important properties.

## 3.1 Input 📥

An algorithm may accept zero or more inputs.

Example:

```text
INPUT A
INPUT B
```

The algorithm receives two values.

Some algorithms need no external input.

Example: Displaying a fixed message.

## 3.2 Output 📤

An algorithm should produce at least one meaningful result.

Example:

```text
SUM = A + B
DISPLAY SUM
```

The result is the sum.

## 3.3 Definiteness 🎯

Every instruction must be precise and unambiguous.

Bad instruction:

```text
Find a reasonably large number.
```

What does reasonably large mean? 😭

Better:

```text
Compare all numbers and return the maximum value.
```

The instruction now describes a definite operation.

## 3.4 Finiteness ⏳

An algorithm must terminate after a finite number of steps.

Consider:

```text
START

DISPLAY "Hello"

GOTO START
```

This never terminates.

It repeats forever.

Unless infinite operation is explicitly required, this is not a suitable finite algorithm.

## 3.5 Effectiveness ⚙️

Every operation should be sufficiently basic and executable in practice.

For example:

```text
MAGICALLY FIND THE ANSWER
```

That is not an effective algorithmic instruction. 😂

A valid algorithm must explain how the result is obtained through executable steps.

## 3.6 Correctness ✅

The algorithm should produce the expected output for every input within its specified domain.

An algorithm that works for one example but fails for valid edge cases is not correct.

## 3.7 Generality 🔄

A useful algorithm should solve the entire intended class of problems, not merely one hard-coded example.

For example:

Bad:

```text
SUM = 10 + 20
```

Better:

```text
INPUT A
INPUT B
SUM = A + B
```

The second algorithm works with different valid inputs.

### Summary table

| Property | Meaning |
|---|---|
| Input | Accepts required data |
| Output | Produces results |
| Definiteness | Instructions are unambiguous |
| Finiteness | Terminates |
| Effectiveness | Steps are executable |
| Correctness | Produces the expected result |
| Generality | Handles the intended problem class |

**Exam tip 🎓:** Input, output, definiteness, finiteness and effectiveness are commonly taught as the fundamental characteristics of algorithms. Correctness and generality are also important algorithm-design quality requirements.

---

# 🔬 4. Designing Your First Algorithm

Enough theory. Let's build something.

### Problem: Find the larger of two numbers.

Suppose:

```text
A = 25
B = 40
```

We need to determine which number is greater.

### Step 1 — Understand the problem

We receive two numbers and must identify the larger one.

### Step 2 — Identify inputs and output

| Type | Value |
|---|---|
| Input | A, B |
| Output | Larger number |

### Step 3 — Identify the decision

We must compare:

\[
A>B
\]

If true, A is larger.

Otherwise, B is larger or both are equal.

### Step 4 — Write the algorithm

```text
START

INPUT A
INPUT B

IF A > B
    DISPLAY A
ELSE IF B > A
    DISPLAY B
ELSE
    DISPLAY "Both are equal"

STOP
```

### Step 5 — Test it

| A | B | Expected output |
|---:|---:|---|
| 25 | 40 | 40 |
| 90 | 20 | 90 |
| 15 | 15 | Both equal |
| -5 | -2 | -2 |
| -10 | -20 | -10 |

Notice something?

We didn't test only positive numbers.

We included negative values and equality.

That's how engineers think. 😎

### 🎯 Your turn

What happens if we use only:

```text
IF A > B
    DISPLAY A
ELSE
    DISPLAY B
```

<details>
<summary>🔐 Reveal answer</summary>

The algorithm still produces the correct maximum value when both numbers are equal, because either value is the maximum.

However, it cannot explicitly distinguish the equality case.

Whether that matters depends on the problem requirements.

</details>

---

# 🧠 5. Algorithmic Thinking: The Actual Problem-Solving Process

Now let's understand the thinking process behind algorithm design.

A good engineer generally works through these stages.

### Stage 1 — Understand the problem

What is required?

Do not start coding before understanding the objective.

### Stage 2 — Identify inputs and outputs

What information do we receive?

What result must be produced?

### Stage 3 — Identify constraints

Are there restrictions?

Examples:

- Numbers may be negative.
- Input may be empty.
- Maximum input size may be limited.
- Values may contain duplicates.

### Stage 4 — Choose a strategy

Possible strategies include:

- Direct calculation.
- Comparison.
- Repetition.
- Searching.
- Sorting.
- Divide and conquer.
- Recursion.

We'll explore many of these in later subjects.

### Stage 5 — Write the algorithm

Convert the strategy into precise ordered instructions.

### Stage 6 — Trace the algorithm

Execute the instructions manually using sample values.

### Stage 7 — Verify correctness

Check normal, boundary and exceptional cases.

### Stage 8 — Implement

Only now do we translate the algorithm into a programming language.

```mermaid
flowchart TD
    A["📋 Problem statement"] --> B["🧠 Understand requirements"]
    B --> C["📥 Identify inputs and outputs"]
    C --> D["⚠️ Identify constraints"]
    D --> E["💡 Choose a strategy"]
    E --> F["📝 Write algorithm"]
    F --> G["🔍 Dry run"]
    G --> H["🧪 Test edge cases"]
    H --> I{"Correct?"}
    I -->|No| E
    I -->|Yes| J["💻 Implement"]
```

---

# 📝 6. Pseudocode: Writing Logic Without Programming Syntax

Imagine explaining a solution to someone who understands programming concepts but doesn't know C or Python.

You need a representation that is:

- Easy to read.
- Language-independent.
- Structured.
- Precise enough to implement.

That's where pseudocode helps.

**Pseudocode is an informal, structured representation of an algorithm using human-readable statements that resemble programming logic.**

It is not an executable programming language.

### Example: Check even or odd

```text
START

INPUT number

IF number MOD 2 = 0
    DISPLAY "Even"
ELSE
    DISPLAY "Odd"

STOP
```

### Example: Calculate factorial

Factorial of a positive integer \(n\):

\[
n!=n\times(n-1)\times(n-2)\times...\times1
\]

For example:

\[
5!=5\times4\times3\times2\times1=120
\]

Pseudocode:

```text
START

INPUT n

factorial = 1

FOR i = 1 TO n
    factorial = factorial * i

DISPLAY factorial

STOP
```

For a complete implementation, we must also define the valid input domain. Here, the algorithm assumes a non-negative integer and handles \(0!=1\).

### 🧑‍🏫 Senior's hack

Pseudocode doesn't need to follow one universal syntax.

Different textbooks and organisations may use slightly different conventions.

What matters is that the instructions are clear, consistent and unambiguous.

---

# 🔀 7. Three Fundamental Control Structures

Almost every introductory algorithm can be expressed using three fundamental control structures.

## 7.1 Sequence

Instructions execute one after another.

```text
START

INPUT A
INPUT B

SUM = A + B

DISPLAY SUM

STOP
```

Flow:

```mermaid
flowchart TD
    A["Start"] --> B["Input A"]
    B --> C["Input B"]
    C --> D["Calculate Sum"]
    D --> E["Display Result"]
    E --> F["Stop"]
```

## 7.2 Selection

A decision determines which path executes.

Example:

```text
IF temperature > 40
    DISPLAY "High temperature"
ELSE
    DISPLAY "Normal range"
```

The threshold is illustrative, not a medical or device-safety recommendation.

## 7.3 Iteration

A group of instructions executes repeatedly.

Example:

```text
FOR i = 1 TO 5
    DISPLAY i
```

Output:

```text
1
2
3
4
5
```

### Combined structures

Real programs combine these structures.

Consider a marks-processing algorithm:

```text
START

INPUT marks

IF marks < 0 OR marks > 100
    DISPLAY "Invalid marks"
ELSE
    IF marks >= 40
        DISPLAY "Pass"
    ELSE
        DISPLAY "Fail"

STOP
```

Here we use:

- Sequence to perform operations in order.
- Selection to validate and classify marks.
- Nested selection to determine the result.

### ⚡ Remember

Sequence + Selection + Iteration form the foundation of structured programming.

We'll study their implementation in C in upcoming modules.

---

# 🧪 8. Dry Run: Become the Computer

A dry run means manually tracing an algorithm with selected input values to understand its execution.

Imagine you are the computer.

You must follow every instruction exactly.

No guessing. No shortcuts. 😂

### Problem: Find the sum of the first five natural numbers.

Algorithm:

```text
START

sum = 0

FOR i = 1 TO 5
    sum = sum + i

DISPLAY sum

STOP
```

### Execution table

| Iteration | i | Previous sum | New sum |
|---|---:|---:|---:|
| 1 | 1 | 0 | 1 |
| 2 | 2 | 1 | 3 |
| 3 | 3 | 3 | 6 |
| 4 | 4 | 6 | 10 |
| 5 | 5 | 10 | 15 |

Final output:

```text
15
```

### Why is dry running useful?

It helps identify:

- Incorrect calculations.
- Wrong conditions.
- Missing initialisation.
- Incorrect loop boundaries.
- Infinite loops.
- Unexpected outputs.

### 🚨 Common beginner mistake

Suppose you initialise:

```text
sum = 1
```

instead of:

```text
sum = 0
```

Your final result becomes 16.

One incorrect initial value changes the entire computation.

Small mistakes, big consequences. 😭

---

# 🏭 9. Industry Case Study 01 — ATM Cash Withdrawal

Let's design an actual software workflow.

### Business requirement

A customer wants to withdraw money from an ATM.

The system should:

- Accept the requested amount.
- Validate the amount.
- Check account balance.
- Check withdrawal restrictions.
- Process the transaction if permitted.
- Display an appropriate result.

### Step 1 — Identify inputs

- Requested amount.
- Available balance.
- Transaction limits.
- Account status.

### Step 2 — Identify outputs

Possible outcomes:

- Invalid amount.
- Insufficient balance.
- Transaction not permitted.
- Withdrawal approved.

### Step 3 — Design the algorithm

```text
START

INPUT withdrawal_amount
INPUT available_balance

IF withdrawal_amount <= 0
    DISPLAY "Invalid amount"

ELSE IF withdrawal_amount > available_balance
    DISPLAY "Insufficient balance"

ELSE
    PROCESS WITHDRAWAL
    DISPLAY "Transaction approved"

STOP
```

This is a simplified educational algorithm.

A real banking system needs additional controls, including authentication, transaction limits, secure communication, ATM cash availability, atomic transaction handling, audit records and failure recovery.

### Step 4 — Test scenarios

| Requested amount | Balance | Expected result |
|---:|---:|---|
| 500 | 5000 | Approved, subject to other checks |
| 6000 | 5000 | Insufficient balance |
| 0 | 5000 | Invalid amount |
| -200 | 5000 | Invalid amount |
| 1000 | 1000 | Approved, subject to other checks |

### Engineering challenge 🔥

What happens if the banking server confirms the withdrawal but the ATM cannot dispense cash?

Should the transaction simply be considered successful?

<details>
<summary>🔐 Reveal engineering insight</summary>

No.

The system must distinguish between account-side transaction processing and successful cash dispensing.

A production ATM requires coordinated transaction states, error handling, reconciliation and appropriate reversal or recovery procedures.

This is a distributed transaction and reliability problem, far beyond the simplified introductory algorithm.

</details>

---

# 📱 10. Industry Case Study 02 — Smartphone Battery Monitoring

Let's connect algorithmic thinking with mobile systems.

### Requirement

Design a simplified algorithm that classifies a battery reading.

Input:

- Battery percentage.

Output:

- Critical.
- Low.
- Normal.

For this exercise, use these illustrative thresholds:

- Below 15%: Critical.
- 15% to 30%: Low.
- Above 30%: Normal.

### Algorithm

```text
START

INPUT battery_percentage

IF battery_percentage < 0 OR battery_percentage > 100
    DISPLAY "Invalid reading"

ELSE IF battery_percentage < 15
    DISPLAY "Critical"

ELSE IF battery_percentage <= 30
    DISPLAY "Low"

ELSE
    DISPLAY "Normal"

STOP
```

### Test cases

| Battery | Expected result |
|---:|---|
| -5 | Invalid reading |
| 0 | Critical |
| 10 | Critical |
| 15 | Low |
| 30 | Low |
| 31 | Normal |
| 100 | Normal |
| 105 | Invalid reading |

### 🧠 Think deeper

What if the battery sensor temporarily reports an unavailable value?

Should the system classify it as 0%?

No.

Unavailable data and a genuine 0% reading are different states.

A reliable implementation should represent missing or invalid sensor information separately.

This is an example of how precise requirements improve algorithms.

---

# 🏥 11. Industry Case Study 03 — Hospital Patient Queue

Imagine a hospital needs a system to manage incoming patients.

Patients arrive at different times.

The system must organise the queue.

A simple first-come, first-served queue might process patients in arrival order.

However, hospitals also require clinical triage: patients with urgent medical needs may require priority over earlier arrivals.

### Your engineering task

Identify:

1. Required patient information.
2. Queue-management rules.
3. Priority conditions.
4. Expected outputs.
5. Failure scenarios.

### Important observation

A simple queue algorithm is not automatically appropriate for every hospital workflow.

The algorithm must reflect the actual safety and operational requirements.

<details>
<summary>🔐 Reveal sample design</summary>

A simplified system might:

1. Register the patient.
2. Record arrival time.
3. Collect triage information.
4. Assign an urgency category according to approved clinical rules.
5. Place the patient in the appropriate priority group.
6. Select the next patient according to the defined policy.
7. Update the queue after service.

Clinical triage rules must be established by qualified medical professionals, not invented by a software developer.

</details>

---

# 🕵️ 12. Algorithm Detective — Find the Bugs!

Now let's see whether you're paying attention. 😂

## Challenge 01 — Incorrect maximum algorithm

```text
START

INPUT A
INPUT B

IF A < B
    DISPLAY A
ELSE
    DISPLAY B

STOP
```

Question: What is wrong?

<details>
<summary>🔐 Reveal solution</summary>

The algorithm displays the smaller value, not the larger one.

Correct condition:

```text
IF A > B
    DISPLAY A
ELSE
    DISPLAY B
```

</details>

## Challenge 02 — Infinite loop

```text
START

i = 1

WHILE i <= 5
    DISPLAY i

STOP
```

Question: Why does this algorithm fail to terminate?

<details>
<summary>🔐 Reveal solution</summary>

The value of `i` never changes.

Therefore, `i <= 5` remains true forever.

Correct version:

```text
i = 1

WHILE i <= 5
    DISPLAY i
    i = i + 1
```

</details>

## Challenge 03 — Incorrect factorial

```text
START

INPUT n

factorial = 0

FOR i = 1 TO n
    factorial = factorial * i

DISPLAY factorial

STOP
```

Question: Why does the algorithm produce the wrong result?

<details>
<summary>🔐 Reveal solution</summary>

The initial value should be 1, not 0.

Multiplying zero by any number always produces zero.

Correct initialisation:

```text
factorial = 1
```

</details>

---

# 🎮 13. Interactive Exercise Arena

Try solving these before revealing the answers.

## Exercise 01 — Even or Odd

Design an algorithm to determine whether an integer is even or odd.

<details>
<summary>🔐 Reveal solution</summary>

```text
START

INPUT n

IF n MOD 2 = 0
    DISPLAY "Even"
ELSE
    DISPLAY "Odd"

STOP
```

</details>

## Exercise 02 — Largest of Three Numbers

Design an algorithm to find the largest among A, B and C.

<details>
<summary>🔐 Reveal solution</summary>

```text
START

INPUT A, B, C

IF A >= B AND A >= C
    DISPLAY A

ELSE IF B >= A AND B >= C
    DISPLAY B

ELSE
    DISPLAY C

STOP
```

This handles ties by returning one of the maximum values.

</details>

## Exercise 03 — Sum of First N Natural Numbers

Design an algorithm to calculate:

\[
1+2+3+\dots+n
\]

<details>
<summary>🔐 Reveal solution</summary>

```text
START

INPUT n

sum = 0

FOR i = 1 TO n
    sum = sum + i

DISPLAY sum

STOP
```

Assumption: `n` is a non-negative integer.

</details>

## Exercise 04 — Reverse a Number

Example:

```text
Input: 1234
Output: 4321
```

<details>
<summary>🔐 Reveal solution</summary>

```text
START

INPUT n

reverse = 0

WHILE n > 0
    digit = n MOD 10
    reverse = reverse * 10 + digit
    n = n DIV 10

DISPLAY reverse

STOP
```

This version assumes a non-negative integer and does not preserve leading zeroes in the reversed representation.

</details>

## Exercise 05 — Check Palindrome

Example:

```text
121 → Palindrome
123 → Not Palindrome
```

<details>
<summary>🔐 Reveal solution</summary>

```text
START

INPUT n

original = n
reverse = 0

WHILE n > 0
    digit = n MOD 10
    reverse = reverse * 10 + digit
    n = n DIV 10

IF original = reverse
    DISPLAY "Palindrome"
ELSE
    DISPLAY "Not Palindrome"

STOP
```

For a complete implementation, define how negative numbers and integer overflow are handled.

</details>

---

# 🎓 14. AKTU Examination Corner

### Important short-answer questions

1. Define an algorithm.
2. State the characteristics of a good algorithm.
3. What is algorithmic thinking?
4. Differentiate an algorithm and a program.
5. What is pseudocode?
6. Define finiteness and definiteness.
7. What is a dry run?
8. Explain sequence, selection and iteration.

### Descriptive questions

**Q1. Define an algorithm and explain its characteristics with suitable examples.**

Suggested answer structure:

- Definition.
- Input.
- Output.
- Definiteness.
- Finiteness.
- Effectiveness.
- Correctness.
- Example.

**Q2. Explain the different fundamental control structures used in algorithm design.**

Discuss:

- Sequence.
- Selection.
- Iteration.

Include suitable flowcharts.

**Q3. Write an algorithm to find the largest of three numbers.**

Include:

- Problem statement.
- Inputs.
- Algorithm.
- Dry run.
- Test cases.

**Q4. Differentiate algorithm, pseudocode and flowchart.**

| Basis | Algorithm | Pseudocode | Flowchart |
|---|---|---|---|
| Representation | Ordered logical steps | Structured textual notation | Graphical diagram |
| Main purpose | Describe solution | Express solution clearly | Visualise control flow |
| Execution | Not directly executable | Not directly executable | Not directly executable |
| Format | Flexible | Text-based | Symbol-based |

These are original AKTU-oriented practice questions, not verified PYQs.

---

# 🏆 15. GATE CSE Practice Arena

### Question 01

Which property ensures that an algorithm eventually terminates?

A. Definiteness  
B. Finiteness  
C. Input  
D. Generality

<details>
<summary>🔐 Answer</summary>

**B. Finiteness**

</details>

### Question 02

Consider:

```text
sum = 0

FOR i = 1 TO 4
    sum = sum + i
```

What is the final value of `sum`?

A. 6  
B. 8  
C. 10  
D. 12

<details>
<summary>🔐 Answer</summary>

**C. 10**

\[
1+2+3+4=10
\]

</details>

### Question 03

Which control structure is primarily used for repeated execution?

A. Sequence  
B. Selection  
C. Iteration  
D. Declaration

<details>
<summary>🔐 Answer</summary>

**C. Iteration**

</details>

### Question 04

An algorithm has a loop that executes exactly `n` times. If each iteration performs a constant number of operations, what is the loop's time complexity?

A. \(O(1)\)  
B. \(O(\log n)\)  
C. \(O(n)\)  
D. \(O(n^2)\)

<details>
<summary>🔐 Answer</summary>

**C. \(O(n)\)**

The number of operations grows linearly with `n`.

This is an introductory complexity observation. Formal asymptotic analysis will be covered in Data Structures and Algorithms.

</details>

---

# 🏭 16. Professional Engineering Assignment

## Project: Smart Student Result Processing Engine

Build the algorithmic design for a system that processes multiple students.

### Functional requirements

For every student:

1. Accept student identification.
2. Accept marks in five subjects.
3. Validate each mark.
4. Calculate total marks.
5. Calculate percentage.
6. Determine the result according to specified rules.
7. Generate a report.

For this exercise, assume:

- Each subject has a maximum of 100 marks.
- A student must score at least 40 in every subject to pass.
- All five subjects are compulsory.
- Invalid marks must be rejected.

### Deliverables

| Deliverable | Description |
|---|---|
| Problem specification | Define inputs, outputs and constraints |
| Algorithm | Write ordered solution steps |
| Pseudocode | Express the complete logic |
| Flowchart | Visualise decisions and repetition |
| Dry run | Trace at least two students |
| Test cases | Include invalid and boundary inputs |
| Explanation | Justify your design decisions |

### Evaluation rubric

| Criterion | Marks |
|---|---:|
| Problem understanding | 15 |
| Algorithm correctness | 25 |
| Pseudocode clarity | 15 |
| Flowchart accuracy | 15 |
| Edge-case coverage | 15 |
| Testing and explanation | 15 |
| **Total** | **100** |

### Senior's extra challenge 😈

What if a student has marks:

```text
Mathematics = 80
Physics     = 85
Chemistry   = 90
English     = 35
Computer    = 95
```

The overall percentage is high.

Should the student pass?

Remember the specified rule: at least 40 marks in every subject.

Don't let the average fool you! 😂

---

# 🧠 17. Chapter Knowledge Assessment

Answer these without referring to earlier sections.

1. What is an algorithm?
2. Why must algorithmic instructions be definite?
3. What is the difference between finiteness and effectiveness?
4. Why is algorithm correctness important?
5. What is pseudocode?
6. Explain the three fundamental control structures.
7. What is a dry run?
8. Why should an algorithm be tested with edge cases?
9. Can the same algorithm be implemented in multiple languages?
10. Why should problem analysis happen before algorithm design?

### Mastery target

- At least 8 correct answers.
- Successfully design three basic algorithms.
- Complete one dry-run exercise.
- Identify and correct one faulty algorithm.

---

# 🧾 18. Chapter Mastery Checklist

- [ ] I can define an algorithm.
- [ ] I understand its essential characteristics.
- [ ] I can identify inputs and outputs.
- [ ] I can write basic pseudocode.
- [ ] I understand sequence, selection and iteration.
- [ ] I can design conditional algorithms.
- [ ] I can design iterative algorithms.
- [ ] I can perform dry runs.
- [ ] I can detect common algorithmic errors.
- [ ] I can validate algorithms using test cases.
- [ ] I understand why algorithms are language-independent.
- [ ] I can apply algorithmic thinking to practical problems.

---

# 📚 19. Further Learning

- [CS50x — Harvard](https://cs50.harvard.edu/x/) — Programming and computational problem-solving.
- [MIT OpenCourseWare](https://ocw.mit.edu/) — Computer science fundamentals.
- [VisuAlgo](https://visualgo.net/) — Visual algorithm explanations.
- [Programiz](https://www.programiz.com/) — Programming fundamentals and algorithm examples.
- [GeeksforGeeks](https://www.geeksforgeeks.org/) — Algorithm concepts and practice problems.

---

# 🎉 20. Congratulations, Engineer!

Look at the journey so far.

You started by learning how to understand problems.

Now you can begin converting those problems into systematic instructions.

That's a significant step toward becoming a capable programmer.

Remember:

> 💬 Programming is not about typing instructions quickly. It's about knowing which instructions should exist, why they exist and whether they actually solve the problem.

And one final piece of senior advice:

**Never trust an algorithm just because it works for your first test case.** 😭

Test it. Trace it. Challenge it. Break it. Fix it.

That's how engineers learn.

### 🔜 Next Chapter — Chapter 07: Logical Reasoning & Step-by-Step Execution

Next time, we'll sharpen the reasoning that makes algorithms work.

We'll explore logical statements, conditions, truth values, reasoning sequences, execution tracing and common logical traps.

Bring your brain. Leave your assumptions at the door. 😂🧠

**Chapter 06 status:** ⬜ Not Started
