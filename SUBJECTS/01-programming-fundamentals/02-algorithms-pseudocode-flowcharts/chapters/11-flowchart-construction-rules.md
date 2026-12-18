# 📐 Chapter 11 — Flowchart Construction Rules

> **Subject:** Programming Fundamentals & Multi-Language Foundations  
> **Module:** 02 — Algorithms, Pseudocode & Flowcharts  
> **Part:** 03 — Flowchart Engineering  
> **Level:** Beginner → Intermediate  
> **Estimated Learning Time:** 3–4 Hours  
> **Prerequisites:** Introduction to Flowcharts, Flowchart Symbols, Sequential Algorithms, Decision-Based Pseudocode, Iterative Pseudocode

---

# 🎬 1. Welcome Back, Flowchart Engineer!

AREYYYY O MERE BHAI!!! 😭🔥

Welcome to Chapter 11!

Last chapter mein humne flowchart symbols identify karna seekha tha.

Quick revision:

| Symbol | Purpose |
|---|---|
| Oval | Start / Stop |
| Rectangle | Processing |
| Parallelogram | Input / Output |
| Diamond | Decision |
| Arrow | Direction of flow |
| Circle | Connector |
| Double-sided Rectangle | Predefined Process |

Ab problem ye hai ki symbols toh yaad ho gaye...

Lekin unhe arrange kaise karna hai? 🤔

Imagine karo tumhare paas ye symbols hain:

- 1 START symbol.
- 2 Input symbols.
- 2 Process symbols.
- 1 Decision symbol.
- 1 STOP symbol.

Kya inhe randomly connect kar sakte ho?

Nahi bhai! 😂

Flowchart construction follows certain conventions and design rules.

In rules ka purpose hai:

- Diagram ko readable banana.
- Execution sequence clear rakhna.
- Logical errors avoid karna.
- Symbols ka correct usage ensure karna.
- Decision branches ko understandable banana.
- Complex diagrams ko manageable banana.

### Aaj ka Mission 🎯

```text
Understand the problem
        |
        v
Identify operations
        |
        v
Select correct symbols
        |
        v
Arrange symbols logically
        |
        v
Connect using arrows
        |
        v
Validate the flowchart
```

Aaj hum sirf flowchart draw nahi karenge.

**Hum flowchart engineer ki tarah sochna seekhenge!** 🧠💻

---

# 🎯 2. Learning Outcomes

Chapter complete karne ke baad tum:

- Flowchart construction rules explain kar paoge.
- Proper flow direction maintain kar paoge.
- Start and stop conventions apply kar paoge.
- Symbols ka correct placement kar paoge.
- Flow lines and arrows correctly connect kar paoge.
- Decision branches properly label kar paoge.
- Connectors ka appropriate use kar paoge.
- Crossing lines aur confusing layouts avoid kar paoge.
- Flowcharts ko logically validate kar paoge.
- Common flowchart construction errors identify kar paoge.

Aur sabse important:

**Tum readable, structured aur logically correct flowcharts independently design kar paoge.** 🚀

---

# 🧠 3. Why Do We Need Flowchart Construction Rules?

Sabse pehle ek situation dekhte hain.

Suppose two students are asked to draw a flowchart for addition of two numbers.

### Student A's Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    B --> C["sum = a + b"]
    C --> D[/Display sum/]
    D --> E([STOP])
```

### Student B's Flowchart

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    C[/Display sum/]
    B --> D["sum = a + b"]
    E([STOP])
    D --> C
```

BROOOO!!! 😭💀

Student B ke diagram mein STOP tak pahunchne ka connection hi missing hai!

Diagram mein symbols hain, operations hain, lekin flow incomplete hai.

Student A ka diagram:

- Clear starting point.
- Proper input.
- Correct calculation.
- Correct output.
- Clear termination.

Student B ka diagram:

- Incomplete connection.
- Missing execution path.
- Unclear termination.

### Engineering Lesson

A flowchart is correct only when its symbols, connections and execution paths accurately represent the intended algorithm.

**Correct symbols alone do not guarantee a correct flowchart.**

---

# 📏 4. Rule 1 — Maintain a Clear Flow Direction

One of the most important flowchart construction rules is maintaining a clear direction of flow.

Generally, flowcharts are designed using:

- Top-to-bottom flow.
- Left-to-right flow.

The direction should remain consistent wherever practical.

## 4.1 Top-to-Bottom Flow

This is one of the most common arrangements.

Example:

```mermaid
flowchart TD
    A([START]) --> B[/Input number/]
    B --> C["square = number * number"]
    C --> D[/Display square/]
    D --> E([STOP])
```

Execution moves from top to bottom.

## 4.2 Left-to-Right Flow

Some diagrams may use a left-to-right layout.

```mermaid
flowchart LR
    A([START]) --> B[/Input number/]
    B --> C["square = number * number"]
    C --> D[/Display square/]
    D --> E([STOP])
```

Execution moves from left to right.

## 4.3 Why Consistency Matters

Imagine a flowchart where:

- First operation moves downward.
- Second operation moves upward.
- Third operation moves sideways.
- Fourth operation suddenly moves diagonally.

Bhai, diagram padhte waqt compass leke baithna padega! 😭🧭

A consistent layout makes execution easier to follow.

### Good Practice

1. Choose a primary direction.
2. Keep the main execution path aligned.
3. Use branches for alternative paths.
4. Avoid unnecessary direction changes.
5. Keep arrows clearly visible.

### Quick Check 👀

Which layout is generally easier to read?

A. Random directions with many crossing lines.

B. Consistent top-to-bottom flow with clearly labelled branches.

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: B**

Consistent flow direction improves readability and reduces ambiguity.

</details>

---

# 🚦 5. Rule 2 — Use Proper Start and Stop Conventions

Every flowchart must clearly indicate where its represented process begins and where it terminates.

The terminal symbol is used for these boundaries.

## 5.1 Start Symbol

The starting point identifies the beginning of the represented algorithm or process.

Example:

```text
       _____________
      /             \
     (     START     )
      \_____________/
```

## 5.2 Stop Symbol

The terminal symbol indicates the end of a particular execution path or the represented process.

Example:

```text
       _____________
      /             \
     (      STOP     )
      \_____________/
```

## 5.3 Correct Example

```mermaid
flowchart TD
    A([START]) --> B[/Input a, b/]
    B --> C["sum = a + b"]
    C --> D[/Display sum/]
    D --> E([STOP])
```

### Important Conventions

- Clearly identify the beginning.
- Clearly identify termination.
- Connect the starting symbol to the next operation.
- Connect the final operation to a terminal symbol.
- Avoid disconnected terminal symbols.
- Ensure every possible execution path has an appropriate continuation or termination.

### Can a Flowchart Have Multiple Stop Symbols?

Yes.

For example, an invalid-input path may terminate separately from a successful path.

```mermaid
flowchart TD
    A([START]) --> B[/Input age/]
    B --> C{"age >= 18?"}
    C -->|Yes| D[/Display Eligible/]
    C -->|No| E[/Display Not Eligible/]
    D --> F([STOP])
    E --> G([STOP])
```

Both execution paths terminate.

However, another valid design could connect both paths to one common STOP symbol.

The choice depends on readability and the structure of the algorithm.

---

# 🔷 6. Rule 3 — Use the Correct Symbol for Each Operation

BRO, YE EXAM KA IMPORTANT AREA HAI!!! 😭📚

Different operations require different flowchart symbols.

Incorrect symbol selection can make a flowchart ambiguous.

Let's revise each major operation.

| Operation | Correct Symbol |
|---|---|
| Start | Terminal |
| Stop | Terminal |
| Input | Input/Output |
| Display | Input/Output |
| Arithmetic calculation | Process |
| Assignment | Process |
| Condition checking | Decision |
| Connecting separated sections | Connector |
| Calling a predefined module | Predefined Process |

## 6.1 Correct Symbol Usage

Suppose we want to calculate the area of a rectangle.

Correct flowchart:

```mermaid
flowchart TD
    A([START]) --> B[/Input length, width/]
    B --> C["area = length * width"]
    C --> D[/Display area/]
    D --> E([STOP])
```

Notice:

- Input uses parallelogram.
- Calculation uses rectangle.
- Output uses parallelogram.

## 6.2 Incorrect Symbol Usage

Imagine using a diamond for:

```text
area = length * width
```

This is incorrect because the operation is not a decision.

A decision symbol should represent a condition such as:

```text
area > 100?
```

### Senior's Golden Rule 🏆

**Choose a symbol according to the operation's purpose, not according to how much space is available on the page.**

Rectangle chhota pad raha hai toh diamond bana dena koi design innovation nahi hai. 😂💀

---

# ➡️ 7. Rule 4 — Connect Symbols Using Proper Flow Lines

Flow lines connect flowchart symbols and show the direction of execution.

They are generally represented by directed arrows.

Example:

```mermaid
flowchart TD
    A([START]) --> B[/Input number/]
    B --> C["square = number * number"]
    C --> D[/Display square/]
    D --> E([STOP])
```

Each arrow indicates the next operation.

## 7.1 Every Required Connection Must Be Present

Consider:

```mermaid
flowchart TD
    A([START]) --> B[/Input a/]
    B --> C["square = a * a"]
    D[/Display square/]
    E([STOP])
```

What is wrong?

- The process is not connected to the output.
- The output is not connected to STOP.
- The execution path is incomplete.

Correct version:

```mermaid
flowchart TD
    A([START]) --> B[/Input a/]
    B --> C["square = a * a"]
    C --> D[/Display square/]
    D --> E([STOP])
```

## 7.2 Avoid Ambiguous Connections

A flow line should connect the intended symbols clearly.

Avoid:

- Arrows without clear destinations.
- Missing arrowheads.
- Unconnected operations.
- Lines that appear to intersect without a defined connection.

### Important Distinction

Two lines crossing visually do not necessarily mean that they are connected.

If a connection is intended, it must be represented clearly using the appropriate diagram convention.

---

# 💎 8. Rule 5 — Label Decision Branches Clearly

Now comes one of the most important rules.

Decision symbols represent conditions.

A decision usually creates two or more possible execution paths.

For a simple Boolean condition, the branches are commonly labelled:

- TRUE / FALSE.
- YES / NO.

Example:

```mermaid
flowchart TD
    A([START]) --> B[/Input number/]
    B --> C{"number > 0?"}
    C -->|YES| D[/Display Positive/]
    C -->|NO| E[/Display Not Positive/]
    D --> F([STOP])
    E --> F
```

## 8.1 Why Are Labels Important?

Suppose a diamond contains:

```text
number > 0?
```

But outgoing arrows are not labelled.

How will the reader know which branch represents a true condition?

The condition itself is not enough.

The branches must communicate their outcomes.

## 8.2 Correct Decision Branching

```mermaid
flowchart TD
    A{"PIN valid?"}
    A -->|YES| B["Continue"]
    A -->|NO| C["Reject"]
```

## 8.3 Incorrect Decision Branching

```mermaid
flowchart TD
    A{"PIN valid?"}
    A --> B["Continue"]
    A --> C["Reject"]
```

The branches are not labelled.

Although a reader may guess their meaning from the destination, the diagram is less explicit.

### Decision Branch Checklist

- Put a meaningful condition inside the diamond.
- Label each outgoing branch.
- Ensure every branch has a valid next step.
- Check that all possible outcomes are represented.
- Avoid contradictory branch labels.

### Mini Challenge 😈

For the condition:

```text
marks >= 40?
```

What should the two branch labels be?

<details>
<summary>👀 Reveal Answer</summary>

- YES / TRUE.
- NO / FALSE.

YES means marks are at least 40.

NO means marks are below 40.

</details>

---

# 🔀 9. Rule 6 — Handle Multiple Decision Branches Carefully

Sometimes a problem requires more than two outcomes.

Example:

Determine whether a number is:

- Positive.
- Negative.
- Zero.

We can use nested decisions.

```mermaid
flowchart TD
    A([START]) --> B[/Input number/]
    B --> C{"number > 0?"}
    C -->|YES| D[/Display Positive/]
    C -->|NO| E{"number < 0?"}
    E -->|YES| F[/Display Negative/]
    E -->|NO| G[/Display Zero/]
    D --> H([STOP])
    F --> H
    G --> H
```

### Understand the Logic

First decision:

```text
number > 0?
```

If TRUE, the number is positive.

If FALSE, check the next condition:

```text
number < 0?
```

If TRUE, the number is negative.

Otherwise, it must be zero.

### Dry Run

| Input | First Condition | Second Condition | Output |
|---:|---|---|---|
| 10 | TRUE | Not evaluated | Positive |
| -5 | FALSE | TRUE | Negative |
| 0 | FALSE | FALSE | Zero |

### Senior's Advice 🤝

For multiple decisions:

1. Maintain clear branch structure.
2. Use meaningful labels.
3. Avoid unnecessary overlapping arrows.
4. Check every possible outcome.
5. Test boundary values.

---

# 🧩 10. Rule 7 — Use Connectors When Necessary

Connectors help join separated parts of a flowchart.

They are particularly useful when a long flow line would make the diagram confusing.

## 10.1 On-Page Connector

An on-page connector connects two locations within the same page.

It is commonly represented using a small circle containing a label.

Example:

```text
       +----------------+
       | PROCESS A      |
       +----------------+
               |
               v
              (A)
               |
               |
              (A)
               |
               v
       +----------------+
       | PROCESS B      |
       +----------------+
```

The matching labels indicate that the flow continues from one location to the other.

## 10.2 Off-Page Connector

An off-page connector indicates that the flow continues on another page or another diagram section.

A commonly used symbol is a pentagon-like shape.

Its label identifies the destination page or continuation point.

## 10.3 When Should Connectors Be Used?

Use connectors when:

- Flow lines would otherwise become excessively long.
- A large diagram needs to be divided across pages.
- The diagram contains many branches.
- A connection can be made clearer without drawing a line across the entire diagram.

### Important Warning 🚨

Connectors should not be used unnecessarily.

A small flowchart does not need ten connectors.

Bhai, connector ka bhi overuse karoge toh diagram railway junction ban jayega. 😂🚉

---

# 📐 11. Rule 8 — Maintain Proper Layout and Spacing

A technically correct flowchart can still be difficult to read if the layout is poor.

Let's understand the difference.

## 11.1 Poor Layout

Common problems:

- Symbols placed randomly.
- Uneven spacing.
- Text overflowing shapes.
- Arrows crossing unnecessarily.
- Decision branches too close together.
- Unclear execution direction.

## 11.2 Better Layout

A good layout should have:

- Consistent alignment.
- Readable symbol labels.
- Adequate spacing.
- Clearly visible arrows.
- Logical branch placement.
- A recognizable main execution path.

### Example: Good Layout

```mermaid
flowchart TD
    A([START]) --> B[/Input marks/]
    B --> C{"marks >= 40?"}
    C -->|YES| D[/Display Pass/]
    C -->|NO| E[/Display Fail/]
    D --> F([STOP])
    E --> F
```

The diagram is simple and readable.

### Layout Best Practices

| Practice | Benefit |
|---|---|
| Keep symbols aligned | Improves visual consistency |
| Maintain spacing | Prevents clutter |
| Keep labels short | Improves readability |
| Use clear arrows | Shows execution direction |
| Group related operations | Improves organization |
| Avoid unnecessary crossings | Reduces ambiguity |

---

# 🔤 12. Rule 9 — Write Clear and Meaningful Labels

Every flowchart symbol should contain meaningful information.

Avoid unclear labels such as:

```text
PROCESS 1
STEP A
DO IT
CHECK
```

Unless their meaning is clearly established elsewhere.

Prefer:

```text
total = marks1 + marks2
```

```text
Input student marks
```

```text
marks >= 40?
```

```text
Display "PASS"
```

## 12.1 Good Naming Practices

For variables and operations:

- Use meaningful names.
- Keep labels concise.
- Avoid unnecessary abbreviations.
- Maintain consistent terminology.
- Clearly identify conditions.

### Example

Poor:

```text
x = a + b
```

This is not necessarily incorrect, but it may be unclear in a larger diagram.

Better:

```text
total = marks1 + marks2
```

The second version communicates the purpose more clearly.

### Remember

Flowcharts are communication tools.

A label should help another person understand the operation without needing to guess.

---

# 🔁 13. Rule 10 — Ensure Proper Loop Connections

BHAIIII!!! 😭🔥

Now we are entering a very important topic.

LOOPS!

Chapter 08 mein humne FOR, WHILE aur REPEAT-UNTIL loops seekhe the.

Flowcharts must represent these loops correctly.

A loop needs:

1. Initialization, where required.
2. Condition checking.
3. Loop body.
4. Update operation, where required.
5. A valid termination path.
6. A backward connection for repetition.

## 13.1 Example: Print Numbers from 1 to 5

### Flowchart

```mermaid
flowchart TD
    A([START]) --> B["i = 1"]
    B --> C{"i <= 5?"}
    C -->|YES| D[/Display i/]
    D --> E["i = i + 1"]
    E --> C
    C -->|NO| F([STOP])
```

### Understand the Structure

Initialization:

```text
i = 1
```

Condition:

```text
i <= 5?
```

Loop body:

```text
DISPLAY i
```

Update:

```text
i = i + 1
```

Termination:

```text
i > 5
```

When the condition becomes FALSE, execution moves to STOP.

### Dry Run

| Iteration | i | Condition | Output |
|---:|---:|---|---:|
| 1 | 1 | TRUE | 1 |
| 2 | 2 | TRUE | 2 |
| 3 | 3 | TRUE | 3 |
| 4 | 4 | TRUE | 4 |
| 5 | 5 | TRUE | 5 |
| 6 | 6 | FALSE | Stop |

Output:

```text
1
2
3
4
5
```

### Common Loop Mistake 💀

Suppose the update operation is missing:

```text
i = 1
```

And the loop condition is:

```text
i <= 5?
```

If `i` never changes, the condition remains TRUE forever.

Congratulations! Tumne infinite loop bana diya. 😭💀

A flowchart should clearly show how the loop progresses and terminates.

---

# 🛑 14. Rule 11 — Ensure Every Execution Path Is Valid

A flowchart should not contain unexplained dead ends or disconnected paths.

Consider:

```mermaid
flowchart TD
    A([START]) --> B[/Input marks/]
    B --> C{"marks >= 40?"}
    C -->|YES| D[/Display Pass/]
    C -->|NO| E[/Display Fail/]
    D --> F([STOP])
```

What is wrong?

The FALSE branch reaches DISPLAY FAIL but has no connection to STOP.

The execution path is incomplete.

Correct version:

```mermaid
flowchart TD
    A([START]) --> B[/Input marks/]
    B --> C{"marks >= 40?"}
    C -->|YES| D[/Display Pass/]
    C -->|NO| E[/Display Fail/]
    D --> F([STOP])
    E --> F
```

### Execution Path Validation

For every possible branch, ask:

- Does the branch reach a valid operation?
- Does the process continue correctly?
- Can the branch terminate?
- Is the destination clearly identified?
- Is any path accidentally disconnected?

### Engineering Principle

A flowchart should represent all intended execution paths.

Missing paths can hide logical defects.

---

# 🧪 15. Rule 12 — Validate the Flowchart Before Finalizing

A flowchart is not complete merely because it has been drawn.

It must be checked against the intended algorithm.

This process is called flowchart validation.

### Validation Checklist

| Validation Point | Question |
|---|---|
| Start | Is the beginning clearly identified? |
| Stop | Are termination paths defined? |
| Symbols | Are correct symbols used? |
| Flow | Are arrows connected correctly? |
| Decisions | Are branches labelled? |
| Conditions | Are all possible outcomes handled? |
| Loops | Can loops progress and terminate? |
| Inputs | Are required inputs represented? |
| Outputs | Are expected outputs represented? |
| Layout | Is the diagram readable? |
| Logic | Does it solve the intended problem? |

## 15.1 Validate Using Test Inputs

Suppose a flowchart determines whether a number is positive, negative or zero.

Do not test only with `10`.

Test:

```text
10
-5
0
```

Why?

Because testing only positive numbers may fail to reveal a mistake in the negative or zero branch.

### Boundary Testing

Also consider boundaries in other problems.

For marks between 0 and 100:

```text
-1
0
39
40
100
101
```

These values help verify validation and decision paths.

Bhai, engineers happy-path ke saath edge cases bhi test karte hain. 😎

---

# 🏗️ 16. Complete Construction Workshop — Student Pass/Fail Flowchart

Ab saare rules ko ek proper example mein apply karte hain.

## Problem Statement

Design a flowchart that accepts a student's marks and determines whether the student has passed or failed.

Assumption:

- Valid marks range: 0–100.
- Passing marks: 40.
- Invalid marks should produce an error message.

## Step 1: Identify Inputs

```text
marks
```

## Step 2: Identify Processing

No complex arithmetic is required.

We need to validate the marks and evaluate the passing condition.

## Step 3: Identify Decisions

First decision:

```text
marks >= 0 AND marks <= 100?
```

Second decision:

```text
marks >= 40?
```

## Step 4: Identify Outputs

Possible outputs:

- Invalid Marks.
- PASS.
- FAIL.

## Step 5: Select Symbols

| Operation | Symbol |
|---|---|
| Start | Terminal |
| Read marks | Input/Output |
| Validate range | Decision |
| Check passing condition | Decision |
| Display message | Input/Output |
| Stop | Terminal |

## Step 6: Construct the Flowchart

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

## Step 7: Dry Run

| Test Case | Marks | Valid? | Passing Condition | Output |
|---|---:|---|---|---|
| TC01 | 85 | YES | TRUE | PASS |
| TC02 | 35 | YES | FALSE | FAIL |
| TC03 | -5 | NO | Not checked | Invalid Marks |
| TC04 | 100 | YES | TRUE | PASS |
| TC05 | 0 | YES | FALSE | FAIL |
| TC06 | 101 | NO | Not checked | Invalid Marks |

## Step 8: Evaluate Construction Rules

| Rule | Verified? |
|---|---|
| Clear START | YES |
| Proper input symbol | YES |
| Correct decision symbols | YES |
| Decision branches labelled | YES |
| Valid output symbols | YES |
| All paths connected | YES |
| Clear STOP | YES |
| Boundary cases considered | YES |

BROOOOO!!! 🔥

This is how you build a proper flowchart.

Not by randomly placing shapes.

By translating the problem into operations, selecting symbols and validating every execution path.

---

# 🚨 17. Common Flowchart Construction Mistakes

Ab dekhte hain woh mistakes jo beginners frequently karte hain.

Aur haan, inmein se kuch mistakes exam mein bhi diagram ko confusing bana sakti hain. 😂

## Mistake 1 — Missing START or STOP

Incorrect:

```mermaid
flowchart TD
    A[/Input number/] --> B["square = number * number"]
    B --> C[/Display square/]
```

Problem:

The beginning and termination are not explicitly represented.

Correction:

Add terminal symbols where required.

## Mistake 2 — Wrong Symbol Selection

Incorrect:

Using a diamond for:

```text
sum = a + b
```

Correct:

Use a process rectangle.

## Mistake 3 — Missing Arrowheads

Without clear direction indicators, execution order may become ambiguous.

Use properly directed flow lines.

## Mistake 4 — Unlabelled Decision Branches

Incorrect:

```mermaid
flowchart TD
    A{"marks >= 40?"} --> B[/PASS/]
    A --> C[/FAIL/]
```

Better:

```mermaid
flowchart TD
    A{"marks >= 40?"}
    A -->|YES| B[/PASS/]
    A -->|NO| C[/FAIL/]
```

## Mistake 5 — Missing Loop Update

If a counter never changes, the loop may never terminate.

## Mistake 6 — Disconnected Symbols

Every required operation must belong to a valid execution path.

## Mistake 7 — Unnecessary Crossing Lines

Crossing lines make diagrams difficult to follow.

Use better layout or connectors.

## Mistake 8 — Overcrowding

Putting too many operations into one large flowchart makes it difficult to understand.

Divide complex logic into meaningful sections.

## Mistake 9 — Unclear Labels

Use descriptive names instead of meaningless labels.

## Mistake 10 — Ignoring Edge Cases

A flowchart that works only for normal inputs may still be logically incomplete.

Test boundaries and invalid inputs.

---

# 🧠 18. Interactive Knowledge Check

BHAI, AB TUMHARI BAARI!!! 😈🔥

Let's see whether you actually understood the construction rules.

No cheating! Pehle answer sochna, phir reveal karna. 😂

## Question 1

What is the most common flow direction used in basic flowcharts?

<details>
<summary>👀 Reveal Answer</summary>

Top-to-bottom or left-to-right.

The main objective is to maintain a clear and consistent execution direction.

</details>

## Question 2

Which symbol represents arithmetic processing?

<details>
<summary>🔥 Reveal Answer</summary>

Rectangle — Process Symbol.

</details>

## Question 3

Why should decision branches be labelled?

<details>
<summary>💡 Reveal Answer</summary>

To identify which execution path corresponds to each possible outcome, such as YES/NO or TRUE/FALSE.

</details>

## Question 4

What is the purpose of connectors?

<details>
<summary>👀 Reveal Answer</summary>

They connect separated sections of a flowchart and help avoid unnecessarily long or confusing flow lines.

</details>

## Question 5

Can a flowchart have multiple STOP symbols?

<details>
<summary>🔥 Reveal Answer</summary>

Yes.

Different execution paths may terminate at separate terminal symbols, or they may connect to one common terminal symbol.

</details>

## Question 6

What happens if a loop's update operation is missing?

<details>
<summary>💀 Reveal Answer</summary>

The loop variable may never change, causing the loop condition to remain TRUE indefinitely.

This can create an infinite loop.

</details>

## Question 7 — Find the Error

```mermaid
flowchart TD
    A([START]) --> B[/Input marks/]
    B --> C{"marks >= 40?"}
    C --> D[/Display PASS/]
    C --> E[/Display FAIL/]
    D --> F([STOP])
    E --> F
```

What is wrong?

<details>
<summary>😈 Reveal Answer</summary>

The decision branches are not labelled.

The diagram should identify which branch represents TRUE and which represents FALSE.

Corrected:

```mermaid
flowchart TD
    A([START]) --> B[/Input marks/]
    B --> C{"marks >= 40?"}
    C -->|YES| D[/Display PASS/]
    C -->|NO| E[/Display FAIL/]
    D --> F([STOP])
    E --> F
```

</details>

## Question 8 — Think Like an Engineer

Why should a flowchart be tested with boundary values?

<details>
<summary>🧠 Reveal Answer</summary>

Boundary testing helps identify errors in conditions and branches near the limits of valid input.

For example, if passing marks are 40, test 39 and 40 to verify the decision condition.

</details>

---

# 📝 19. AKTU Semester Examination Preparation

Ab academic mode ON! 📚🔥

These are **AKTU-oriented practice questions based on this chapter**, not claims of verified official previous-year questions.

## 2-Mark Questions

1. State any two rules for constructing flowcharts.
2. What is the purpose of flow lines?
3. Why are decision branches labelled?
4. What is an on-page connector?
5. What is an off-page connector?
6. Why should a flowchart have a clear starting point?
7. What is flowchart validation?
8. State any two common flowchart construction errors.
9. Why should flowcharts maintain a consistent direction?
10. What is the importance of proper symbol selection?

## 5-Mark Questions

1. Explain the important rules for constructing flowcharts.
2. Explain the importance of flow direction and flow lines.
3. Discuss the use of connectors in flowchart construction.
4. Explain the importance of decision branch labelling.
5. Discuss common flowchart construction errors.
6. Explain the process of validating a flowchart.

## 10-Mark Questions

1. Explain the rules for constructing a good flowchart with suitable diagrams.
2. Draw and explain a flowchart to determine whether a student passes or fails, including input validation.
3. Explain the role of flow lines, connectors and decision branches in flowchart construction.
4. Discuss common errors in flowchart design and explain how to avoid them.
5. Design and validate a flowchart for checking whether an entered number is positive, negative or zero.

### AKTU Answer-Writing Strategy 🎯

For a 10-mark question on flowchart construction rules:

1. Write a short definition of a flowchart.
2. Explain flow direction.
3. Explain START and STOP conventions.
4. Explain proper symbol selection.
5. Explain arrows and flow lines.
6. Explain decision branch labelling.
7. Explain connector usage.
8. Explain layout and readability.
9. Explain validation.
10. Draw a suitable example.

**Exam Tip:** A neat diagram with correct arrows and labels can make your explanation much easier to understand. ✍️

---

# 🎓 20. GATE CSE Practice Questions

These are original GATE-style practice questions, not official GATE PYQs.

## Question 1 — MCQ

Which of the following is the best practice when constructing a flowchart?

A. Use random flow directions.

B. Leave decision branches unlabelled.

C. Maintain clear execution direction.

D. Use the same symbol for all operations.

<details>
<summary>Answer</summary>

**Correct Option: C — Maintain clear execution direction.**

</details>

## Question 2 — MCQ

Which problem is most likely to occur when a loop flowchart does not include a required update operation?

A. Incorrect symbol shape.

B. Infinite loop.

C. Missing terminal symbol.

D. Incorrect input format.

<details>
<summary>Answer</summary>

**Correct Option: B — Infinite loop.**

If the loop condition never becomes FALSE, execution may continue indefinitely.

</details>

## Question 3 — MSQ

Which of the following improve flowchart readability?

A. Clear labels.

B. Consistent direction.

C. Properly connected flow lines.

D. Unnecessary crossing arrows.

<details>
<summary>Answer</summary>

Correct options: **A, B and C.**

Unnecessary crossing arrows reduce readability.

</details>

## Question 4 — Conceptual

Why is it important to verify all execution paths?

<details>
<summary>Answer</summary>

Because every possible outcome of a condition should lead to a valid next operation or termination point.

Missing paths can make the flowchart incomplete.

</details>

---

# 🏗️ 21. Professional Engineering Assignment

## Project: Smart Battery Monitoring Flowchart

BROOOOO!!! 🔋😭

Now let's use today's knowledge in an actual engineering-style problem.

Imagine you are designing the workflow for a smartphone battery monitoring feature.

Your task is to create a flowchart that monitors battery status and provides appropriate information.

## Problem Requirements

The system should:

1. Start monitoring.
2. Read battery percentage.
3. Validate the reading.
4. Read charging status.
5. Classify the battery level.
6. Display the battery status.
7. Continue monitoring until the user stops the process.

## Assumptions

- Battery percentage is an integer between 0 and 100.
- Charging status is TRUE or FALSE.
- Monitoring repeats until a stop condition is reached.

Battery classification:

| Battery Level | Status |
|---|---|
| 80–100 | High |
| 40–79 | Medium |
| 20–39 | Low |
| 0–19 | Critical |

## Required Deliverables

1. Problem statement.
2. Input and output identification.
3. Flowchart symbol list.
4. Complete flowchart.
5. Correctly labelled decision branches.
6. Clearly connected loop.
7. Invalid-input handling.
8. At least six test cases.
9. Dry-run table.
10. Explanation of design decisions.

## Test Cases

| Test Case | Battery | Charging | Expected Status |
|---|---:|---|---|
| TC01 | 95 | TRUE | High |
| TC02 | 75 | FALSE | Medium |
| TC03 | 35 | FALSE | Low |
| TC04 | 10 | TRUE | Critical |
| TC05 | 0 | FALSE | Critical |
| TC06 | 100 | TRUE | High |
| TC07 | -5 | FALSE | Invalid |
| TC08 | 105 | TRUE | Invalid |

## Evaluation Rubric

| Evaluation Area | Marks |
|---|---:|
| Problem understanding | 10 |
| Correct symbol selection | 15 |
| Flow direction and layout | 10 |
| Decision branch labelling | 15 |
| Loop construction | 15 |
| Validation and edge cases | 15 |
| Dry run and test cases | 10 |
| Documentation | 10 |
| **Total** | **100** |

### Professional Extension 🚀

Convert the flowchart into:

- Modular pseudocode.
- A C implementation.
- A set of test cases.

Then verify whether the actual program follows the intended flowchart.

This is how requirements, algorithm design, visual representation and implementation work together.

---

# 🏆 22. Chapter Mastery Checklist

Before moving to Chapter 12, check your understanding.

| Skill | Status |
|---|---|
| Explain flowchart construction rules | ☐ |
| Maintain consistent flow direction | ☐ |
| Use proper START and STOP symbols | ☐ |
| Select correct symbols | ☐ |
| Connect flow lines correctly | ☐ |
| Label decision branches | ☐ |
| Design multiple decision paths | ☐ |
| Use connectors appropriately | ☐ |
| Maintain proper spacing and alignment | ☐ |
| Write meaningful labels | ☐ |
| Represent loops correctly | ☐ |
| Ensure valid execution paths | ☐ |
| Validate flowcharts using test cases | ☐ |
| Identify common construction errors | ☐ |

### Mastery Levels

- **Beginner:** You know the basic construction rules.
- **Developing:** You can create readable sequential flowcharts.
- **Intermediate:** You can represent decisions and loops correctly.
- **Strong:** You can validate complex execution paths.
- **Engineering Ready:** You can design, test and document flowcharts independently.

---

# 🔮 23. What's Next?

BROOOOO!!! 🎉🔥

Chapter 11 COMPLETE!!!

Let's recap:

| Chapter | Topic |
|---|---|
| 09 | Modular Pseudocode |
| 10 | Introduction to Flowcharts |
| 11 | Flowchart Construction Rules |

Ab tumhe pata hai:

- Kaunse symbols use karne hain.
- Symbols ko kaise connect karna hai.
- Arrows ka direction kaise maintain karna hai.
- Decision branches ko kaise label karna hai.
- Connectors kab use karne hain.
- Flowchart ko validate kaise karna hai.

But ab ek interesting challenge hai! 👀

Suppose tumhe ek algorithm diya jaata hai:

```text
INPUT two numbers

IF first number is greater than second number

    DISPLAY first number

ELSE

    DISPLAY second number

END IF
```

Can you convert this complete logic into a proper flowchart?

Of course, you can!

And that's exactly what comes next.

# 🎨 CHAPTER 12 — SEQUENTIAL & DECISION FLOWCHARTS

In the next chapter, we will learn:

- Sequential flowchart construction.
- Input and output representation.
- Arithmetic processing.
- Conditional branching.
- IF-ELSE flowcharts.
- Nested decision flowcharts.
- Multiple decision branches.
- Complex logical conditions.
- Real-world decision-based flowchart design.

Bhai, next chapter mein hum proper diagrams banayenge — one problem at a time! 😈🔥

---

# ❤️ A Final Message From Your Senior

Bhai, ek baat yaad rakhna.

Flowchart banana sirf shapes draw karne ka kaam nahi hai.

It requires logical thinking.

Tumhe samajhna padta hai:

- Process kahan start hota hai.
- Kaunsa operation perform hota hai.
- Decision kab liya jaata hai.
- Execution kis direction mein jaata hai.
- Har possible path ka result kya hota hai.
- Process kab terminate hota hai.

Aur jab tum ye sab correctly represent kar paate ho, tab tum sirf diagram nahi bana rahe hote...

**Tum apni computational thinking ko visually communicate kar rahe hote ho.** 🧠💻

So next time jab flowchart banao:

- Symbols randomly mat place karna. 😂
- Arrows ko missing mat chhodna. 😭
- Decision branches ko label karna. 👀
- Loops ka termination check karna. 🔁
- Boundary cases test karna. 🧪

Aur haan...

Agar flowchart dekhkar tum khud confuse ho jao, toh examiner se clarity expect mat karna. 💀😂

**KEEP THINKING, KEEP DRAWING, KEEP DEBUGGING!** 🚀❤️

See you in Chapter 12, future software engineer! 🤝🔥
