# Chapter 07 — Decision-Based Pseudocode 🚦🧠

> **Subject:** Programming Fundamentals & Multi-Language Foundations  
> **Module:** 02 — Algorithms, Pseudocode & Flowcharts  
> **Part:** 02 — Pseudocode Engineering  
> **Level:** Beginner → Engineering Foundation  
> **Estimated Time:** 4–5 Hours  
> **Prerequisites:** Introduction to Pseudocode, Sequential Algorithms  
> **Next Chapter:** Iterative Pseudocode

---

# 1. WELCOME BACK, MERE ALGORITHM ENGINEER!!! 😭🔥

BROOOOO!!! 🤝

Pichhle chapter mein humne **Sequential Algorithms** seekhe the.

Yaad hai?

```text
BEGIN

    INPUT a
    INPUT b

    sum ← a + b

    OUTPUT sum

END
```

Computer ne kya kiya?

1. Input liya.
2. Calculation ki.
3. Result display kiya.
4. Ghar chala gaya. 😂

Koi confusion nahi. Koi decision nahi. Koi alternative route nahi.

Lekin ab ek real-world situation dekhte hain.

## Imagine This Situation 🎓

Tum ek university result management system develop kar rahe ho.

System ko student ke marks check karne hain.

- Marks 40 ya usse zyada hain → PASS.
- Marks 40 se kam hain → FAIL.

Ab computer ko kaise pata chalega ki PASS display karna hai ya FAIL?

Kya computer ke paas koi magical sixth sense hai? 😭💀

NAHI BHAI!!!

Usko ek **condition** evaluate karni padegi.

```text
IF marks >= 40 THEN
    OUTPUT "PASS"
ELSE
    OUTPUT "FAIL"
END IF
```

YAHIN SE SHURU HOTA HAI DECISION-BASED PSEUDOCODE!!! 🚀

---

# 2. Learning Outcomes 🎯

Chapter complete karne ke baad tum:

- Decision-making in algorithms explain kar paoge.
- Conditional execution understand kar paoge.
- IF statements write kar paoge.
- IF-ELSE structures implement kar paoge.
- ELSE-IF ladders design kar paoge.
- Nested IF statements understand kar paoge.
- Relational operators use kar paoge.
- Logical operators AND, OR and NOT apply kar paoge.
- Multiple conditions evaluate kar paoge.
- Decision priority establish kar paoge.
- Complex decision-based problems ko pseudocode mein convert kar paoge.
- Dry runs aur decision tracing perform kar paoge.
- Common logical errors identify kar paoge.

Aur sabse important:

**Tum kisi real-world problem ke liye appropriate decision-making logic design kar paoge.** 🧠🔥

---

# 3. What Is Decision-Based Execution? 🚦

## Definition

**Decision-based execution is a control structure in which the execution path of an algorithm depends on the evaluation of one or more conditions.**

Simple Hinglish mein:

Computer kisi condition ko check karta hai.

Agar condition TRUE hai, toh ek particular set of instructions execute hota hai.

Agar condition FALSE hai, toh another set of instructions execute ho sakta hai.

Matlab computer ke paas different possible execution paths hote hain.

### Real-Life Analogy 😂

Imagine tum college ke gate par ho.

Security guard tumse ID card maangta hai.

```text
IF valid ID card THEN
    Allow entry
ELSE
    Deny entry
END IF
```

Ab guard ne kya kiya?

1. Condition check ki.
2. Result evaluate kiya.
3. Appropriate action perform kiya.

Exactly yahi decision-making programming mein hoti hai.

### Visual Representation

```mermaid
flowchart TD
    A([Start]) --> B{Condition?}
    B -->|TRUE| C[Execute Action A]
    B -->|FALSE| D[Execute Action B]
    C --> E([End])
    D --> E
```

Notice something?

Ek decision point se do possible paths nikal rahe hain.

**This is called branching.**

---

# 4. Understanding Conditions — Computer Ko Decide Kaise Karwate Hain? 🧠

Ab main question:

Condition hoti kya hai?

## Definition

A **condition** is an expression that evaluates to either TRUE or FALSE.

Examples:

```text
age >= 18
marks < 40
passwordCorrect = TRUE
balance >= withdrawalAmount
```

In expressions ka result TRUE ya FALSE hoga.

### Example 1

```text
age ← 20

age >= 18
```

Evaluation:

\[
20 \geq 18
\]

Result:

```text
TRUE
```

### Example 2

```text
marks ← 30

marks >= 40
```

Evaluation:

\[
30 \geq 40
\]

Result:

```text
FALSE
```

### Example 3

```text
balance ← 500

balance >= 1000
```

Result:

```text
FALSE
```

### Remember! ❤️

Conditions are the foundation of decision-making.

Without conditions, an algorithm cannot choose an execution path based on logical evaluation.

---

# 5. Relational Operators — Comparing Values ⚖️

Bhai, ab operators samajhte hain.

Relational operators compare two values and produce a Boolean result: TRUE or FALSE.

| Operator | Meaning | Example |
|---|---|---|
| `>` | Greater than | `a > b` |
| `<` | Less than | `a < b` |
| `>=` | Greater than or equal to | `a >= b` |
| `<=` | Less than or equal to | `a <= b` |
| `=` | Equal to | `a = b` |
| `!=` | Not equal to | `a != b` |

For this module, we use `=` for equality comparison inside conditions and `←` for assignment.

## 5.1 Greater Than (>)

```text
10 > 5
```

Result:

```text
TRUE
```

## 5.2 Less Than (<)

```text
3 < 8
```

Result:

```text
TRUE
```

## 5.3 Greater Than or Equal To (>=)

```text
40 >= 40
```

Result:

```text
TRUE
```

Important! 👀

Equality is included.

## 5.4 Less Than or Equal To (<=)

```text
20 <= 25
```

Result:

```text
TRUE
```

## 5.5 Equal To (=)

```text
10 = 10
```

Result:

```text
TRUE
```

## 5.6 Not Equal To (!=)

```text
10 != 5
```

Result:

```text
TRUE
```

### Quick Brain Test! 😈

Find the result of these expressions:

| Expression | Your Answer |
|---|---|
| `15 > 20` | ? |
| `50 >= 50` | ? |
| `8 != 8` | ? |
| `12 <= 15` | ? |
| `100 = 99` | ? |

<details>
<summary>🔥 Reveal the answers</summary>

| Expression | Result |
|---|---|
| `15 > 20` | FALSE |
| `50 >= 50` | TRUE |
| `8 != 8` | FALSE |
| `12 <= 15` | TRUE |
| `100 = 99` | FALSE |

</details>

---

# 6. The IF Statement — First Decision Structure 🚦

Ab aate hain actual pseudocode par!

## Definition

An **IF statement** executes a particular block of instructions only when the specified condition evaluates to TRUE.

### General Syntax

```text
IF condition THEN

    statements

END IF
```

Let's understand every component.

| Component | Meaning |
|---|---|
| `IF` | Begins the conditional statement |
| `condition` | Expression evaluated as TRUE or FALSE |
| `THEN` | Introduces the statements to execute |
| `statements` | Instructions executed when condition is TRUE |
| `END IF` | Marks the end of the IF block |

### Example: Check Voting Eligibility 🗳️

Assume the minimum voting age is 18.

```text
BEGIN

    INPUT age

    IF age >= 18 THEN
        OUTPUT "Eligible to vote"
    END IF

END
```

### Case 1

Input:

```text
age = 20
```

Condition:

\[
20 \geq 18
\]

TRUE!

Output:

```text
Eligible to vote
```

### Case 2

Input:

```text
age = 15
```

Condition:

\[
15 \geq 18
\]

FALSE!

The IF block is skipped.

No message is displayed.

### Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[/Input age/]
    B --> C{age >= 18?}
    C -->|TRUE| D[/Display Eligible/]
    C -->|FALSE| E[Skip IF block]
    D --> F([End])
    E --> F
```

### Important Observation 👀

An IF statement does not necessarily require an ELSE block.

If the condition is FALSE, the algorithm simply skips the instructions inside the IF block and continues after `END IF`.

---

# 7. The IF-ELSE Statement — Two Possible Paths 🔀

Ab imagine voting eligibility system ko improve karte hain.

Earlier:

- Eligible → message display.
- Not eligible → silence.

Lekin real application mein dono cases handle karne chahiye.

Yahin IF-ELSE ka use hota hai.

## Definition

An **IF-ELSE statement** provides two alternative execution paths depending on whether a condition is TRUE or FALSE.

### General Syntax

```text
IF condition THEN

    statements_for_true

ELSE

    statements_for_false

END IF
```

### Example: Pass or Fail 🎓

Assume passing marks are 40.

```text
BEGIN

    INPUT marks

    IF marks >= 40 THEN

        OUTPUT "PASS"

    ELSE

        OUTPUT "FAIL"

    END IF

END
```

### Case 1

Input:

```text
marks = 75
```

Condition:

```text
75 >= 40
```

TRUE.

Output:

```text
PASS
```

### Case 2

Input:

```text
marks = 25
```

Condition:

```text
25 >= 40
```

FALSE.

Output:

```text
FAIL
```

### Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[/Input marks/]
    B --> C{marks >= 40?}
    C -->|TRUE| D[/Display PASS/]
    C -->|FALSE| E[/Display FAIL/]
    D --> F([End])
    E --> F
```

### Senior's Rule 🏆

In a basic IF-ELSE structure, exactly one of the two branches is selected.

- TRUE → IF block.
- FALSE → ELSE block.

Dono execute nahi honge.

Bhai, computer hai, confused student nahi. Ek condition ke liye dono opposite branches execute nahi karega. 😂💀

---

# 8. Difference Between IF and IF-ELSE ⚔️

| Feature | IF | IF-ELSE |
|---|---|---|
| Number of main branches | One conditional branch | Two alternative branches |
| TRUE condition | Executes IF block | Executes IF block |
| FALSE condition | Skips IF block | Executes ELSE block |
| ELSE required | No | Yes |
| Use | Optional action | Alternative actions |

### Example: IF

```text
IF batteryLevel < 20 THEN
    OUTPUT "Low Battery"
END IF
```

If battery is above 20, nothing happens.

### Example: IF-ELSE

```text
IF batteryLevel < 20 THEN
    OUTPUT "Low Battery"
ELSE
    OUTPUT "Battery Normal"
END IF
```

Now both possible outcomes are handled.

---

# 9. ELSE-IF Ladder — Multiple Decisions! 😭🔥

BROOOOO!!! Ab actual maza shuru!

Suppose we are designing a university grading system.

Marks ke according grades:

| Marks | Grade |
|---|---|
| 90–100 | A |
| 80–89 | B |
| 70–79 | C |
| 60–69 | D |
| Below 60 | F |

Ab kya hum har possible grade ke liye separate IF-ELSE structure likhenge?

Likhenge toh code ka haal kuch aisa ho jayega:

```text
IF marks >= 90 THEN
    ...
ELSE
    IF marks >= 80 THEN
        ...
    ELSE
        IF marks >= 70 THEN
            ...
        END IF
    END IF
END IF
```

Technically nested decisions can represent this, but readability becomes difficult as alternatives grow.

A cleaner structure is the **ELSE-IF ladder**.

## Definition

An ELSE-IF ladder is a decision structure used to evaluate multiple conditions in sequence until one condition becomes TRUE or the final ELSE block is reached.

### General Syntax

```text
IF condition1 THEN

    statements1

ELSE IF condition2 THEN

    statements2

ELSE IF condition3 THEN

    statements3

ELSE

    default_statements

END IF
```

### Example: University Grading System 🎓

```text
BEGIN

    INPUT marks

    IF marks >= 90 THEN

        OUTPUT "Grade A"

    ELSE IF marks >= 80 THEN

        OUTPUT "Grade B"

    ELSE IF marks >= 70 THEN

        OUTPUT "Grade C"

    ELSE IF marks >= 60 THEN

        OUTPUT "Grade D"

    ELSE

        OUTPUT "Grade F"

    END IF

END
```

### Let's Test It!

**Case 1: marks = 95**

First condition:

```text
95 >= 90
```

TRUE.

Output:

```text
Grade A
```

Remaining conditions are not evaluated.

**Case 2: marks = 84**

First condition:

```text
84 >= 90
```

FALSE.

Second condition:

```text
84 >= 80
```

TRUE.

Output:

```text
Grade B
```

**Case 3: marks = 73**

- `73 >= 90` → FALSE.
- `73 >= 80` → FALSE.
- `73 >= 70` → TRUE.

Output:

```text
Grade C
```

**Case 4: marks = 45**

All conditions are FALSE.

Final ELSE executes.

Output:

```text
Grade F
```

### Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[/Input marks/]
    B --> C{marks >= 90?}
    C -->|Yes| D[Grade A]
    C -->|No| E{marks >= 80?}
    E -->|Yes| F[Grade B]
    E -->|No| G{marks >= 70?}
    G -->|Yes| H[Grade C]
    G -->|No| I{marks >= 60?}
    I -->|Yes| J[Grade D]
    I -->|No| K[Grade F]
    D --> L([End])
    F --> L
    H --> L
    J --> L
    K --> L
```

### Very Important! ⚠️

ELSE-IF conditions are evaluated in order.

Once a condition becomes TRUE, its corresponding block executes and the remaining alternatives are skipped.

Therefore, condition ordering matters.

### Example of Incorrect Ordering

```text
IF marks >= 40 THEN
    OUTPUT "Pass"
ELSE IF marks >= 90 THEN
    OUTPUT "Excellent"
END IF
```

Problem?

If marks = 95:

- `marks >= 40` is TRUE.
- "Pass" is displayed.
- The second condition is never checked.

The intended "Excellent" case becomes unreachable.

Correct ordering:

```text
IF marks >= 90 THEN
    OUTPUT "Excellent"
ELSE IF marks >= 40 THEN
    OUTPUT "Pass"
ELSE
    OUTPUT "Fail"
END IF
```

BHAI!!! 😭

**Always consider condition priority when designing an ELSE-IF ladder.**

---

# 10. Nested IF — Decision Inside a Decision 🪆

Now imagine a more complex problem.

A university scholarship system.

Eligibility requires:

1. Student must have at least 80% marks.
2. Family income must be below ₹3,00,000.

We need to evaluate one condition and then another.

This is where nested IF comes in.

## Definition

A **nested IF** is an IF statement placed inside another IF or ELSE block.

### General Syntax

```text
IF condition1 THEN

    IF condition2 THEN

        statements

    ELSE

        alternative_statements

    END IF

ELSE

    other_statements

END IF
```

### Example: Scholarship Eligibility 🎓

```text
BEGIN

    INPUT marks
    INPUT familyIncome

    IF marks >= 80 THEN

        IF familyIncome < 300000 THEN

            OUTPUT "Scholarship Eligible"

        ELSE

            OUTPUT "Income Criteria Not Satisfied"

        END IF

    ELSE

        OUTPUT "Academic Criteria Not Satisfied"

    END IF

END
```

### Let's Understand the Logic

First condition:

```text
marks >= 80
```

If FALSE:

The inner IF is never executed.

If TRUE:

The algorithm checks:

```text
familyIncome < 300000
```

If TRUE:

Scholarship eligibility is satisfied under our simplified rules.

If FALSE:

Income criterion is not satisfied.

### Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[/Input marks and income/]
    B --> C{marks >= 80?}
    C -->|No| D[/Academic Criteria Not Satisfied/]
    C -->|Yes| E{income < 300000?}
    E -->|Yes| F[/Scholarship Eligible/]
    E -->|No| G[/Income Criteria Not Satisfied/]
    D --> H([End])
    F --> H
    G --> H
```

### Dry Run

| Marks | Family Income | Output |
|---:|---:|---|
| 90 | 200000 | Scholarship Eligible |
| 85 | 400000 | Income Criteria Not Satisfied |
| 70 | 200000 | Academic Criteria Not Satisfied |
| 95 | 300000 | Income Criteria Not Satisfied |

Notice:

The income condition is checked only when the marks condition is TRUE.

### Senior's Warning 💀

Nested IF statements can become difficult to understand when too many levels are introduced.

Use them when they make logical dependency clearer.

For complex decision structures, consider whether a simpler logical expression or modular design would improve readability.

---

# 11. Multiple Conditions — AND, OR, NOT 🤝

Ab tak hum mostly ek condition evaluate kar rahe the.

But real-world applications often require multiple conditions.

Example:

A student gets admission only when:

- Entrance exam score is sufficient.
- Required documents are submitted.

Dono conditions satisfy honi chahiye.

We need logical operators.

There are three fundamental logical operators:

1. AND
2. OR
3. NOT

---

## 11.1 AND Operator — Both Conditions Must Be TRUE 🤝

### Definition

The AND operator returns TRUE only when all its operands are TRUE.

Notation:

```text
AND
```

### Truth Table

| A | B | A AND B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | FALSE |
| FALSE | TRUE | FALSE |
| FALSE | FALSE | FALSE |

### Example: Admission Eligibility

```text
BEGIN

    INPUT entranceScore
    INPUT documentsSubmitted

    IF entranceScore >= 70 AND documentsSubmitted = TRUE THEN

        OUTPUT "Admission Eligible"

    ELSE

        OUTPUT "Admission Not Eligible"

    END IF

END
```

Both conditions must be TRUE.

### Test Cases

| Entrance Score | Documents Submitted | Result |
|---:|---|---|
| 85 | TRUE | Eligible |
| 85 | FALSE | Not Eligible |
| 60 | TRUE | Not Eligible |
| 60 | FALSE | Not Eligible |

### Remember!

AND means:

**"Dono conditions satisfy honi chahiye!"** 😭

---

## 11.2 OR Operator — At Least One Condition Must Be TRUE 🔀

### Definition

The OR operator returns TRUE when at least one operand is TRUE.

### Truth Table

| A | B | A OR B |
|---|---|---|
| TRUE | TRUE | TRUE |
| TRUE | FALSE | TRUE |
| FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE |

### Example: Discount Eligibility 🛒

Suppose a shopping application provides a discount when:

- Total purchase is at least ₹5,000, OR
- Customer has premium membership.

```text
BEGIN

    INPUT totalPurchase
    INPUT premiumMember

    IF totalPurchase >= 5000 OR premiumMember = TRUE THEN

        OUTPUT "Discount Available"

    ELSE

        OUTPUT "No Discount"

    END IF

END
```

### Test Cases

| Purchase | Premium Member | Result |
|---:|---|---|
| 6000 | TRUE | Discount |
| 6000 | FALSE | Discount |
| 3000 | TRUE | Discount |
| 3000 | FALSE | No Discount |

### Remember!

OR means:

**"Kam se kam ek condition TRUE honi chahiye!"** 😎

---

## 11.3 NOT Operator — Reverse the Logical Result 🔄

### Definition

The NOT operator reverses a Boolean value.

- NOT TRUE = FALSE.
- NOT FALSE = TRUE.

### Truth Table

| A | NOT A |
|---|---|
| TRUE | FALSE |
| FALSE | TRUE |

### Example

```text
isBlocked ← FALSE

IF NOT isBlocked THEN

    OUTPUT "Access Allowed"

ELSE

    OUTPUT "Access Denied"

END IF
```

Since:

```text
NOT FALSE = TRUE
```

Output:

```text
Access Allowed
```

### Another Example

```text
IF NOT (marks >= 40) THEN
    OUTPUT "Fail"
END IF
```

This means:

Execute the statement when marks are NOT greater than or equal to 40.

Equivalent condition:

```text
marks < 40
```

For ordinary numeric values, these conditions describe the same result.

---

# 12. Combining AND, OR and NOT 🧠🔥

Ab thoda advanced logical reasoning karte hain.

Consider:

```text
age >= 18 AND hasID = TRUE
```

Both conditions must be TRUE.

Now:

```text
age >= 18 OR hasID = TRUE
```

At least one condition must be TRUE.

And:

```text
NOT (age >= 18)
```

The condition is TRUE when age is less than 18.

### Example: Account Access

A simplified system allows access when:

- User is active.
- User is not blocked.

```text
BEGIN

    INPUT isActive
    INPUT isBlocked

    IF isActive = TRUE AND NOT isBlocked THEN

        OUTPUT "Access Allowed"

    ELSE

        OUTPUT "Access Denied"

    END IF

END
```

### Let's Evaluate!

| isActive | isBlocked | NOT isBlocked | Final Result |
|---|---|---|---|
| TRUE | FALSE | TRUE | Allowed |
| TRUE | TRUE | FALSE | Denied |
| FALSE | FALSE | TRUE | Denied |
| FALSE | TRUE | FALSE | Denied |

### Pause! 😈

What if:

```text
isActive = TRUE
isBlocked = FALSE
```

Then:

```text
TRUE AND NOT FALSE
```

\[
TRUE \ AND \ TRUE
\]

Result:

```text
TRUE
```

Access allowed!

---

# 13. Logical Operator Precedence — Which Condition Is Evaluated First? 👀

Bhai, ab important topic.

Suppose:

```text
A OR B AND C
```

How will this expression be evaluated?

We need operator precedence.

For the conventions used in this module:

| Priority | Operator |
|---|---|
| Highest | NOT |
| Next | AND |
| Lowest | OR |

Therefore:

```text
A OR B AND C
```

is interpreted as:

```text
A OR (B AND C)
```

### Example

Suppose:

```text
A = TRUE
B = FALSE
C = FALSE
```

Expression:

```text
A OR B AND C
```

First evaluate AND:

```text
FALSE AND FALSE = FALSE
```

Then OR:

```text
TRUE OR FALSE = TRUE
```

Final result:

```text
TRUE
```

### Parentheses Make Logic Clearer

Compare:

```text
A OR B AND C
```

With:

```text
(A OR B) AND C
```

These expressions may produce different results.

### Example

```text
A = TRUE
B = FALSE
C = FALSE
```

First expression:

```text
A OR (B AND C)
```

\[
TRUE \ OR \ (FALSE \ AND \ FALSE)
\]

\[
TRUE \ OR \ FALSE = TRUE
\]

Second expression:

```text
(A OR B) AND C
```

\[
(TRUE \ OR \ FALSE) \ AND \ FALSE
\]

\[
TRUE \ AND \ FALSE = FALSE
\]

Different answers!

### Golden Rule 🏆

When logical expressions become complicated, use parentheses.

Readable conditions are easier to verify and maintain.

---

# 14. Decision Priority and Condition Ordering 🎯

Let's understand this with a practical example.

Suppose a delivery application calculates delivery priority:

- Orders above ₹10,000 → Priority A.
- Orders above ₹5,000 → Priority B.
- Remaining orders → Priority C.

A careless implementation:

```text
IF orderAmount > 5000 THEN

    OUTPUT "Priority B"

ELSE IF orderAmount > 10000 THEN

    OUTPUT "Priority A"

ELSE

    OUTPUT "Priority C"

END IF
```

Problem?

For an order of ₹15,000:

```text
15000 > 5000
```

TRUE!

The algorithm immediately displays Priority B.

The Priority A condition is never checked.

### Correct Implementation

```text
IF orderAmount > 10000 THEN

    OUTPUT "Priority A"

ELSE IF orderAmount > 5000 THEN

    OUTPUT "Priority B"

ELSE

    OUTPUT "Priority C"

END IF
```

Now the most specific/highest threshold is checked first.

### Why Does This Matter?

In an ELSE-IF ladder:

1. Conditions are evaluated from top to bottom.
2. The first TRUE condition determines the selected branch.
3. Remaining conditions are skipped.

Therefore, condition ordering must reflect the intended priority.

### Test Table

| Order Amount | Expected Priority |
|---:|---|
| 12000 | A |
| 7000 | B |
| 5000 | C |
| 3000 | C |

Notice the boundary carefully.

The condition is `> 5000`, not `>= 5000`.

Therefore exactly ₹5,000 belongs to Priority C.

Bhai, ek chhota sa `=` bhi business logic change kar sakta hai! 😭

---

# 15. Decision-Based Dry Runs and Tracing 🔍

Ab tum computer banoge.

Yes, literally! 😂

We will manually evaluate conditions and identify the selected execution path.

## Example 1 — Pass or Fail

```text
BEGIN

    INPUT marks

    IF marks >= 40 THEN

        result ← "PASS"

    ELSE

        result ← "FAIL"

    END IF

    OUTPUT result

END
```

Input:

```text
marks = 65
```

### Trace Table

| Step | Operation | marks | Condition | result |
|---|---|---:|---|---|
| 1 | Input marks | 65 | - | - |
| 2 | Check `marks >= 40` | 65 | TRUE | - |
| 3 | Execute IF block | 65 | TRUE | PASS |
| 4 | Output result | 65 | - | PASS |

Output:

```text
PASS
```

## Example 2 — ELSE-IF Ladder

```text
BEGIN

    INPUT temperature

    IF temperature >= 35 THEN

        OUTPUT "Hot"

    ELSE IF temperature >= 25 THEN

        OUTPUT "Warm"

    ELSE IF temperature >= 15 THEN

        OUTPUT "Cool"

    ELSE

        OUTPUT "Cold"

    END IF

END
```

Input:

```text
temperature = 28
```

Execution:

| Condition | Result |
|---|---|
| `28 >= 35` | FALSE |
| `28 >= 25` | TRUE |
| `28 >= 15` | Not evaluated |
| ELSE | Not executed |

Output:

```text
Warm
```

## Example 3 — Multiple Logical Conditions

```text
BEGIN

    INPUT age
    INPUT hasLicense

    IF age >= 18 AND hasLicense = TRUE THEN

        OUTPUT "Can Drive"

    ELSE

        OUTPUT "Cannot Drive"

    END IF

END
```

Input:

```text
age = 20
hasLicense = FALSE
```

Evaluation:

```text
20 >= 18 = TRUE

hasLicense = TRUE = FALSE
```

Therefore:

```text
TRUE AND FALSE = FALSE
```

Output:

```text
Cannot Drive
```

---

# 16. Common Mistakes in Decision-Based Pseudocode 💀

BHAI, ab dhyaan se sunna!

Ye mistakes logic ko completely incorrect bana sakti hain.

## Mistake 1 — Incorrect Boundary Condition

Requirement:

Students pass with marks greater than or equal to 40.

Incorrect:

```text
IF marks > 40 THEN
    OUTPUT "PASS"
ELSE
    OUTPUT "FAIL"
END IF
```

Problem:

A student scoring exactly 40 gets FAIL.

Correct:

```text
IF marks >= 40 THEN
    OUTPUT "PASS"
ELSE
    OUTPUT "FAIL"
END IF
```

## Mistake 2 — Incorrect AND/OR Selection

Requirement:

User must be at least 18 AND possess a valid ID.

Incorrect:

```text
IF age >= 18 OR hasValidID = TRUE THEN
    OUTPUT "Eligible"
END IF
```

This allows eligibility when only one condition is satisfied.

Correct:

```text
IF age >= 18 AND hasValidID = TRUE THEN
    OUTPUT "Eligible"
END IF
```

## Mistake 3 — Wrong ELSE-IF Ordering

Incorrect:

```text
IF marks >= 40 THEN
    OUTPUT "Pass"
ELSE IF marks >= 90 THEN
    OUTPUT "Excellent"
END IF
```

The second condition becomes unreachable for marks of 90 or above.

Correct:

```text
IF marks >= 90 THEN
    OUTPUT "Excellent"
ELSE IF marks >= 40 THEN
    OUTPUT "Pass"
ELSE
    OUTPUT "Fail"
END IF
```

## Mistake 4 — Missing ELSE

Suppose both outcomes must be handled.

Incorrect:

```text
IF balance >= amount THEN
    OUTPUT "Transaction Approved"
END IF
```

If balance is insufficient, the algorithm displays nothing.

Better:

```text
IF balance >= amount THEN
    OUTPUT "Transaction Approved"
ELSE
    OUTPUT "Insufficient Balance"
END IF
```

## Mistake 5 — Incorrect NOT Usage

Consider:

```text
NOT age >= 18
```

This can be interpreted as:

```text
NOT (age >= 18)
```

For clarity, explicitly write:

```text
NOT (age >= 18)
```

Or use the equivalent numeric condition:

```text
age < 18
```

## Mistake 6 — Incorrect Nesting

Every nested IF should have a matching END IF.

Poor indentation makes it difficult to identify which ELSE belongs to which IF.

Use consistent indentation.

## Mistake 7 — Ignoring Invalid Inputs

Suppose marks are expected between 0 and 100.

What if someone enters:

```text
marks = 150
```

A grading algorithm that checks only `marks >= 90` may incorrectly assign Grade A.

The input domain must be considered.

In this chapter, we focus on decision structures. Complete input-validation strategies will be developed through later exercises and engineering practice.

---

# 17. Industry Case Studies 🏢🔥

Now let's connect decision-making to real software engineering.

## Case Study 1 — ATM Withdrawal System 🏧

Imagine a simplified ATM transaction.

Requirements:

- Accept account balance.
- Accept withdrawal amount.
- Approve only if withdrawal amount is positive and balance is sufficient.

### Pseudocode

```text
BEGIN

    INPUT accountBalance
    INPUT withdrawalAmount

    IF withdrawalAmount > 0 AND accountBalance >= withdrawalAmount THEN

        accountBalance ← accountBalance - withdrawalAmount

        OUTPUT "Transaction Successful"
        OUTPUT accountBalance

    ELSE

        OUTPUT "Transaction Rejected"

    END IF

END
```

### Important Engineering Note

This is a simplified educational example.

A production banking system also needs authentication, transaction integrity, concurrency handling, audit logging, failure recovery and other security controls.

## Case Study 2 — Smartphone Battery Saver 🔋

Imagine an operating system feature that recommends battery saver mode.

Requirement:

If battery is below 20%, display a warning.

```text
BEGIN

    INPUT batteryPercentage

    IF batteryPercentage < 20 THEN

        OUTPUT "Battery Saver Recommended"

    ELSE

        OUTPUT "Normal Battery Mode"

    END IF

END
```

A real mobile operating system may consider charging status, user preferences, battery health and background workload.

## Case Study 3 — Login Access Decision 🔐

Simplified authentication decision:

```text
BEGIN

    INPUT usernameCorrect
    INPUT passwordCorrect

    IF usernameCorrect = TRUE AND passwordCorrect = TRUE THEN

        OUTPUT "Login Successful"

    ELSE

        OUTPUT "Login Failed"

    END IF

END
```

Production authentication should use secure credential verification, protected sessions, rate limiting and appropriate error handling. This pseudocode only illustrates conditional logic.

## Case Study 4 — Shopping Discount System 🛒

Requirement:

- Premium members receive a discount.
- Customers purchasing at least ₹5,000 also qualify.

```text
BEGIN

    INPUT totalPurchase
    INPUT isPremiumMember

    IF totalPurchase >= 5000 OR isPremiumMember = TRUE THEN

        OUTPUT "Discount Applicable"

    ELSE

        OUTPUT "No Discount"

    END IF

END
```

This demonstrates OR-based eligibility.

---

# 18. Practical Lab Exercises 🛠️

AB TUMHARI BAARI!!! 😭🔥

Try every problem before opening its hint or solution.

## Lab 01 — Even or Odd

**Problem:** Accept an integer and determine whether it is even or odd.

Hint:

An integer is even when:

```text
number MOD 2 = 0
```

<details>
<summary>💡 Hint</summary>

Use IF-ELSE.

Check the remainder after division by 2.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT number

    IF number MOD 2 = 0 THEN

        OUTPUT "Even"

    ELSE

        OUTPUT "Odd"

    END IF

END
```

</details>

## Lab 02 — Largest of Two Numbers

**Problem:** Accept two numbers and display the larger number. Handle equality as well.

<details>
<summary>💡 Hint</summary>

You need three possible outcomes:

- First number is greater.
- Second number is greater.
- Both are equal.

An ELSE-IF structure is suitable.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT a
    INPUT b

    IF a > b THEN

        OUTPUT "A is Greater"

    ELSE IF b > a THEN

        OUTPUT "B is Greater"

    ELSE

        OUTPUT "Both Are Equal"

    END IF

END
```

</details>

## Lab 03 — Voting Eligibility

**Problem:** Accept age and determine eligibility using a minimum age of 18.

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT age

    IF age >= 18 THEN

        OUTPUT "Eligible"

    ELSE

        OUTPUT "Not Eligible"

    END IF

END
```

</details>

## Lab 04 — Student Grading System

**Problem:** Assign grades:

| Marks | Grade |
|---|---|
| 90–100 | A |
| 80–89 | B |
| 70–79 | C |
| 60–69 | D |
| Below 60 | F |

Assume marks are valid and between 0 and 100.

<details>
<summary>💡 Hint</summary>

Use an ELSE-IF ladder.

Check the highest threshold first.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT marks

    IF marks >= 90 THEN

        OUTPUT "Grade A"

    ELSE IF marks >= 80 THEN

        OUTPUT "Grade B"

    ELSE IF marks >= 70 THEN

        OUTPUT "Grade C"

    ELSE IF marks >= 60 THEN

        OUTPUT "Grade D"

    ELSE

        OUTPUT "Grade F"

    END IF

END
```

</details>

## Lab 05 — Three Numbers: Find the Largest

**Problem:** Accept three numbers and display the largest.

<details>
<summary>💡 Hint</summary>

Use logical AND to compare one number against both others.

Be careful with equality.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT a
    INPUT b
    INPUT c

    IF a >= b AND a >= c THEN

        OUTPUT a

    ELSE IF b >= a AND b >= c THEN

        OUTPUT b

    ELSE

        OUTPUT c

    END IF

END
```

</details>

## Lab 06 — Leap Year Classification 📅

**Problem:** Determine whether a year is a leap year using the Gregorian calendar rules.

Rules:

- A year divisible by 400 is a leap year.
- Otherwise, a year divisible by 100 is not a leap year.
- Otherwise, a year divisible by 4 is a leap year.
- All remaining years are not leap years.

<details>
<summary>💡 Hint</summary>

The logical condition is:

```text
(year MOD 400 = 0)
OR
((year MOD 4 = 0) AND (year MOD 100 != 0))
```

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT year

    IF year MOD 400 = 0 THEN

        OUTPUT "Leap Year"

    ELSE IF year MOD 100 = 0 THEN

        OUTPUT "Not a Leap Year"

    ELSE IF year MOD 4 = 0 THEN

        OUTPUT "Leap Year"

    ELSE

        OUTPUT "Not a Leap Year"

    END IF

END
```

</details>

---

# 19. Interactive Knowledge Check — Let's Test Your Brain! 😈🧠

Bhai, ab dekhte hain kitna samajh aaya.

No cheating! 😂

## Question 1 — MCQ

Which statement is used to execute instructions based on a condition?

A. INPUT  
B. OUTPUT  
C. IF  
D. BEGIN

<details>
<summary>Answer</summary>

**C — IF**

</details>

## Question 2 — MCQ

What is the result of:

```text
TRUE AND FALSE
```

A. TRUE  
B. FALSE  
C. 1  
D. Undefined

<details>
<summary>Answer</summary>

**B — FALSE**

AND requires both operands to be TRUE.

</details>

## Question 3 — MCQ

Which logical operator returns TRUE when at least one operand is TRUE?

A. AND  
B. OR  
C. NOT  
D. MOD

<details>
<summary>Answer</summary>

**B — OR**

</details>

## Question 4 — Output Prediction

```text
BEGIN

    x ← 25

    IF x > 20 THEN

        OUTPUT "A"

    ELSE

        OUTPUT "B"

    END IF

END
```

What is the output?

<details>
<summary>Answer</summary>

`25 > 20` is TRUE.

Output:

```text
A
```

</details>

## Question 5 — Output Prediction

```text
BEGIN

    a ← 10
    b ← 20

    IF a > 5 AND b < 15 THEN

        OUTPUT "YES"

    ELSE

        OUTPUT "NO"

    END IF

END
```

<details>
<summary>Answer</summary>

First condition:

```text
10 > 5 = TRUE
```

Second condition:

```text
20 < 15 = FALSE
```

Therefore:

```text
TRUE AND FALSE = FALSE
```

Output:

```text
NO
```

</details>

## Question 6 — Debugging 🐛

Find the logical error:

```text
BEGIN

    INPUT marks

    IF marks >= 40 THEN

        OUTPUT "PASS"

    ELSE IF marks >= 90 THEN

        OUTPUT "EXCELLENT"

    ELSE

        OUTPUT "FAIL"

    END IF

END
```

<details>
<summary>Answer</summary>

The first condition catches all marks greater than or equal to 40.

Therefore, the second condition is unreachable.

Correct ordering:

```text
IF marks >= 90 THEN

    OUTPUT "EXCELLENT"

ELSE IF marks >= 40 THEN

    OUTPUT "PASS"

ELSE

    OUTPUT "FAIL"

END IF
```

</details>

## Question 7 — Logical Reasoning

Evaluate:

```text
NOT (TRUE OR FALSE) AND TRUE
```

<details>
<summary>Answer</summary>

First:

```text
TRUE OR FALSE = TRUE
```

Then:

```text
NOT TRUE = FALSE
```

Finally:

```text
FALSE AND TRUE = FALSE
```

Answer: **FALSE**

</details>

---

# 20. AKTU Examination Preparation 🎓📚

Ab university examination ke liye important practice areas revise karte hain.

**Note:** The questions below are chapter-based AKTU-style practice questions, not verified official AKTU PYQs.

## 20.1 Short Answer Questions

1. Define decision-based execution.
2. What is a condition?
3. Explain relational operators.
4. Define IF statement.
5. What is an IF-ELSE statement?
6. Define ELSE-IF ladder.
7. What is nested IF?
8. Explain AND, OR and NOT.
9. Write the truth table of AND.
10. Write the truth table of OR.
11. Explain logical operator precedence.
12. What is decision priority?

## 20.2 Long Answer Questions

### Q1. Explain IF and IF-ELSE statements with suitable examples and flowcharts.

Suggested answer structure:

1. Definition.
2. Syntax.
3. Working.
4. Example.
5. Dry run.
6. Flowchart.
7. Difference.

### Q2. Explain ELSE-IF ladder with an example.

Include:

- Definition.
- General syntax.
- Multiple-condition evaluation.
- Execution priority.
- Grading-system example.
- Flowchart.

### Q3. Explain nested IF with a suitable example.

Include:

- Definition.
- Syntax.
- Nested structure.
- Scholarship eligibility example.
- Dry run.

### Q4. Explain logical operators AND, OR and NOT with truth tables.

Include:

- Definition.
- Truth tables.
- Examples.
- Combined logical expressions.

### Q5. Write pseudocode to find the largest among three numbers.

Include:

- Problem statement.
- Conditions.
- Pseudocode.
- Dry run.
- Flowchart.

## 20.3 AKTU-Style Practice Problems

Write pseudocode for:

1. Check even or odd.
2. Check positive, negative or zero.
3. Find the largest of two numbers.
4. Find the largest of three numbers.
5. Check voting eligibility.
6. Calculate student grade.
7. Determine leap year.
8. Check admission eligibility.
9. Calculate shopping discount.
10. Validate simplified ATM withdrawal eligibility.

---

# 21. GATE CSE Practice 🧠🔥

These are original GATE-style practice questions, not official GATE PYQs.

## Question 1 — MCQ

Consider:

```text
A = TRUE
B = FALSE
C = TRUE
```

Evaluate:

```text
A AND B OR C
```

A. TRUE  
B. FALSE  
C. Undefined  
D. None

<details>
<summary>Answer</summary>

AND has higher precedence than OR.

```text
(A AND B) OR C
```

```text
(FALSE) OR TRUE
```

Result:

**TRUE — Option A**

</details>

## Question 2 — MCQ

Consider:

```text
x ← 75

IF x >= 90 THEN
    OUTPUT "A"
ELSE IF x >= 70 THEN
    OUTPUT "B"
ELSE IF x >= 40 THEN
    OUTPUT "C"
ELSE
    OUTPUT "F"
END IF
```

What is displayed?

A. A  
B. B  
C. C  
D. F

<details>
<summary>Answer</summary>

`75 >= 90` → FALSE.

`75 >= 70` → TRUE.

Output:

**B — Option B**

</details>

## Question 3 — NAT

Given:

```text
A = TRUE
B = FALSE
C = FALSE
```

Evaluate:

```text
NOT A OR B AND NOT C
```

<details>
<summary>Answer</summary>

NOT A:

```text
FALSE
```

NOT C:

```text
TRUE
```

B AND NOT C:

```text
FALSE AND TRUE = FALSE
```

Final:

```text
FALSE OR FALSE = FALSE
```

Answer: **FALSE**

</details>

## Question 4 — Analytical

Consider the following decision structure:

```text
IF x > 10 THEN
    OUTPUT "A"
ELSE IF x > 5 THEN
    OUTPUT "B"
ELSE IF x > 0 THEN
    OUTPUT "C"
ELSE
    OUTPUT "D"
END IF
```

Determine the output for:

1. x = 15
2. x = 10
3. x = 5
4. x = 0
5. x = -5

<details>
<summary>Answer</summary>

| x | Output |
|---:|---|
| 15 | A |
| 10 | B |
| 5 | C |
| 0 | D |
| -5 | D |

Notice that the conditions use strict greater-than operators.

</details>

## Question 5 — Logical Design

A user receives access when:

- Account is active.
- User is not blocked.
- User has either a valid password or an approved recovery token.

Write the Boolean condition.

<details>
<summary>Answer</summary>

```text
accountActive = TRUE
AND NOT userBlocked
AND (validPassword = TRUE OR recoveryTokenApproved = TRUE)
```

The parentheses make the intended grouping explicit.

</details>

---

# 22. Professional Engineering Assignment 🏢💻

Ab university exercises se thoda aage chalte hain.

## Project: Smart ATM Transaction Eligibility System 🏧

Imagine you are designing the decision logic for an ATM transaction.

### Requirements

The system receives:

- Account balance.
- Withdrawal amount.
- Account active status.
- Card blocked status.

### Simplified Rules

A withdrawal is approved only when:

1. Account is active.
2. Card is not blocked.
3. Withdrawal amount is greater than zero.
4. Account balance is sufficient.

If all conditions are satisfied:

- Deduct the withdrawal amount.
- Display transaction success.
- Display updated balance.

Otherwise:

- Display transaction rejected.

### Your Deliverables

1. Problem specification.
2. Input specification.
3. Output specification.
4. Assumptions.
5. Relational conditions.
6. Combined logical expression.
7. Pseudocode.
8. Flowchart.
9. Dry run for at least four test cases.
10. Explanation of decision priority.

### Evaluation Rubric

| Criterion | Marks |
|---|---:|
| Problem understanding | 10 |
| Input/output identification | 10 |
| Correct relational conditions | 15 |
| Correct logical expression | 15 |
| Pseudocode correctness | 20 |
| Flowchart | 10 |
| Dry-run accuracy | 10 |
| Edge-case identification | 5 |
| Documentation | 5 |
| **Total** | **100** |

### Bonus Challenge 😈

What should happen if:

- Withdrawal amount is zero?
- Withdrawal amount is negative?
- Card is blocked?
- Account is inactive?
- Balance is exactly equal to withdrawal amount?

Identify the expected result for each case.

Don't rush.

A good engineer thinks about boundaries before implementation.

---

# 23. Chapter Summary 📚

Let's revise everything in one place.

| Concept | Key Understanding |
|---|---|
| Decision-Based Execution | Execution depends on conditions |
| Condition | Expression producing TRUE or FALSE |
| Relational Operators | Compare values |
| IF | Executes block when condition is TRUE |
| IF-ELSE | Provides two alternative paths |
| ELSE-IF Ladder | Handles multiple alternative conditions |
| Nested IF | Places one IF inside another |
| AND | All operands must be TRUE |
| OR | At least one operand must be TRUE |
| NOT | Reverses Boolean result |
| Precedence | Determines evaluation priority |
| Decision Priority | Determines which branch is selected first |

## Important Rules to Remember

1. Conditions must evaluate to TRUE or FALSE.
2. IF executes its block only when the condition is TRUE.
3. IF-ELSE selects one of two alternative branches.
4. ELSE-IF conditions are evaluated in order.
5. Nested IF represents dependent decisions.
6. AND requires every operand to be TRUE.
7. OR requires at least one operand to be TRUE.
8. NOT reverses the logical result.
9. Use parentheses for clarity.
10. Order conditions carefully.
11. Pay attention to boundary values.
12. Test all possible decision paths.

---

# 24. Mastery Checklist ✅

Before moving to Chapter 08, check whether you can independently:

- [ ] Define decision-based execution.
- [ ] Explain conditions.
- [ ] Use all relational operators.
- [ ] Write IF statements.
- [ ] Write IF-ELSE statements.
- [ ] Construct ELSE-IF ladders.
- [ ] Design nested IF structures.
- [ ] Explain AND, OR and NOT.
- [ ] Create logical truth tables.
- [ ] Evaluate combined logical expressions.
- [ ] Apply operator precedence.
- [ ] Identify incorrect condition ordering.
- [ ] Perform decision-based dry runs.
- [ ] Debug conditional logic.
- [ ] Design decision-based algorithms.
- [ ] Complete the Smart ATM assignment.

**Reading is not mastery. You should be able to construct and verify decision logic independently.** 🧠🔥

---

# 25. What's Next? — Chapter 08: Iterative Pseudocode 🔁

BROOOOO!!! 😭🔥

Ab humne computer ko decision lena sikha diya.

Lekin ek aur problem baaki hai.

Imagine tumhe 1 se 100 tak numbers display karne hain.

Kya tum 100 baar manually OUTPUT likhoge?

```text
OUTPUT 1
OUTPUT 2
OUTPUT 3
...
OUTPUT 100
```

Bhai, itna patience toh mere phone ki battery mein bhi nahi hai. 😭💀

Yahin aata hai **Iteration**!

Iteration means repeating a set of instructions while a specified condition or repetition rule allows it.

Chapter 08 mein hum seekhenge:

1. Iteration fundamentals.
2. FOR loop.
3. WHILE loop.
4. REPEAT-UNTIL loop.
5. Entry-controlled and exit-controlled loops.
6. Counters.
7. Accumulators.
8. Flags.
9. Sentinel-controlled algorithms.
10. Nested loops.
11. Loop termination.
12. Infinite-loop mistakes.

Aur haan, infinite loop se bachna.

Warna laptop bolega:

**"Bhai, mujhe college bhejne aaye ho ya retirement tak chalana hai?"** 😭😂

---

# 26. FINAL CHALLENGE — THINK LIKE A REAL ENGINEER!!! ❤️💻

Imagine tum apne smartphone ke liye ek feature design kar rahe ho.

## Feature: Smart Battery Protection 🔋

The system receives:

- Battery percentage.
- Charging status.
- Battery temperature.

Simplified requirements:

- If battery temperature exceeds 45°C, display a temperature warning.
- Otherwise, if battery percentage is below 20%, display a low-battery warning.
- Otherwise, display normal battery status.

### Your Mission

1. Identify the input variables.
2. Identify the conditions.
3. Decide the condition priority.
4. Write the pseudocode.
5. Draw the flowchart.
6. Test three different input combinations.

### One Last Question 👀

Suppose:

```text
batteryPercentage = 10
batteryTemperature = 50
```

Both warning conditions are TRUE.

Which warning should be displayed?

Why?

Think about condition ordering and decision priority.

---

## A FINAL MESSAGE FROM YOUR SENIOR 🥹🤝

Bhai, aaj tumne ek bahut important programming concept seekha.

Computer ab sirf instructions execute nahi kar raha.

Ab woh conditions evaluate karke different execution paths choose kar sakta hai.

Yehi logic aage chal kar:

- Authentication systems 🔐
- Banking applications 💳
- Operating systems 💻
- Mobile applications 📱
- Game engines 🎮
- Embedded systems ⚙️
- Autonomous software systems 🤖

mein use hota hai.

Aur ek baat yaad rakhna:

**Programming mein correct answer dena important hai, lekin correct decision tak pahunchne ka logic design karna usse bhi zyada important hai.**

Aaj IF-ELSE seekha.

Kal loops seekhenge.

Phir modular algorithms, flowcharts, tracing, correctness aur complexity.

Slowly but surely, we are building an engineer's mindset. ❤️

AB CHALO BHAI!!! CHAPTER 08 MEIN MILTE HAIN!!! 😭🔥🚀

**Keep thinking. Keep building. Keep debugging.** 🤝
