# Chapter 08 — Iterative Pseudocode 🔁💻

> **Subject:** Programming Fundamentals & Multi-Language Foundations  
> **Module:** 02 — Algorithms, Pseudocode & Flowcharts  
> **Part:** 02 — Pseudocode Engineering  
> **Level:** Beginner → Engineering Foundation  
> **Estimated Time:** 4–5 Hours  
> **Prerequisites:** Introduction to Pseudocode, Sequential Algorithms, Decision-Based Pseudocode  
> **Next Chapter:** Modular Pseudocode

---

# 1. WELCOME BACK, MERE CODING KE SHER!!! 😭🦁🔥

BROOOOO!!! 🤝

Aaj hum ek aisa concept seekhne wale hain jo programming mein literally everywhere use hota hai.

Naam suna hai?

**LOOPS!!! 🔁**

Pichhle chapter mein humne conditions seekhi thi.

For example:

```text
IF marks >= 40 THEN
    OUTPUT "PASS"
ELSE
    OUTPUT "FAIL"
END IF
```

Computer condition check karta hai aur appropriate path choose karta hai.

Lekin imagine karo tumhe ek application develop karni hai jo continuously sensor readings collect karti rahe.

Ya ek program jo 1 se 100 tak numbers display kare.

Ya ek system jo students ke 50 records process kare.

Kya har record ke liye manually alag-alag instructions likhoge?

```text
INPUT student1
INPUT student2
INPUT student3
...
INPUT student50
```

AREYYYY BHAI!!! 😭💀

Itna repetitive kaam karoge toh compiler se pehle tum khud crash ho jaoge! 😂

We need a mechanism that repeats instructions automatically.

And that mechanism is called **ITERATION**.

---

# 2. Learning Outcomes 🎯

Chapter complete karne ke baad tum:

- Iteration and looping explain kar paoge.
- Repetitive algorithms design kar paoge.
- FOR loop write aur trace kar paoge.
- WHILE loop understand kar paoge.
- REPEAT-UNTIL loop use kar paoge.
- Entry-controlled aur exit-controlled loops differentiate kar paoge.
- Counters aur accumulators implement kar paoge.
- Flag variables understand kar paoge.
- Sentinel-controlled algorithms design kar paoge.
- Nested loops construct kar paoge.
- Loop termination conditions identify kar paoge.
- Infinite loops detect aur debug kar paoge.
- Loop-based algorithms ka dry run perform kar paoge.

Aur sabse important:

**Tum kisi repetitive problem ko efficiently loop-based pseudocode mein convert kar paoge.** 🧠🔥

---

# 3. What Is Iteration? 🔁

## Definition

**Iteration is the process of repeatedly executing a sequence of instructions until a specified condition or repetition rule determines that execution should stop.**

Simple Hinglish:

Iteration ka matlab hai instructions ko baar-baar execute karna.

Ek instruction block execute hota hai.

Phir condition check hoti hai ya loop rule apply hota hai.

Agar repetition continue karni hai, toh instructions dobara execute hoti hain.

Aur jab stopping condition satisfy ho jaati hai, loop terminate ho jata hai.

### Real-Life Analogy: Alarm Clock ⏰

Imagine tumhara alarm snooze mode mein hai.

- Alarm rings.
- You press snooze.
- It waits.
- Alarm rings again.
- You press snooze again.

Bhai, 5 baar snooze karne ke baad bhi uthoge nahi toh college wale tumhara admission cancel kar denge. 😭😂

But concept samjho:

The same action repeats under a defined rule.

### Another Example: Attendance System 🎓

Suppose a teacher wants to take attendance of 60 students.

The process:

1. Identify a student.
2. Record attendance.
3. Move to the next student.
4. Repeat until all students are processed.

This is naturally represented using iteration.

### Visual Representation

```mermaid
flowchart TD
    A([Start]) --> B[Initialize]
    B --> C{Continue Condition?}
    C -->|Yes| D[Execute Statements]
    D --> E[Update State]
    E --> C
    C -->|No| F([End])
```

Notice the arrow returning to the condition.

That is the important visual feature of a loop.

**A loop creates a repetition path in an algorithm.** 🔁

---

# 4. Why Do We Need Loops? 🤔

Let's understand why iteration is important.

## 4.1 Avoids Repetitive Instructions

Without loops:

```text
OUTPUT 1
OUTPUT 2
OUTPUT 3
OUTPUT 4
OUTPUT 5
```

With a loop:

```text
FOR i ← 1 TO 5 DO
    OUTPUT i
END FOR
```

Much cleaner! 😎

## 4.2 Processes Large Amounts of Data

Examples:

- Processing thousands of student records.
- Calculating monthly transactions.
- Reading sensor measurements.
- Processing images.
- Handling multiple files.

## 4.3 Automates Repeated Operations

Examples:

- Checking battery status periodically.
- Updating application data.
- Processing queued tasks.
- Repeating calculations.

## 4.4 Improves Maintainability

Instead of writing the same instructions repeatedly, we define one block and execute it multiple times.

## 4.5 Supports Data Processing

Many algorithms depend on processing collections of values.

For example:

- Finding a sum.
- Calculating an average.
- Searching records.
- Counting occurrences.
- Generating patterns.

### One Important Observation 👀

Loops are not automatically faster than every alternative.

Their primary purpose is to represent repetition clearly and efficiently in terms of program structure.

Actual performance depends on the algorithm, implementation and workload.

---

# 5. Understanding Loop Components 🧱

Most loops contain a few fundamental components.

Let's understand them.

## 5.1 Initialization

Initialization establishes the initial value of a loop-control variable.

Example:

```text
i ← 1
```

This means the loop starts with `i = 1`.

## 5.2 Condition

The condition determines whether repetition should continue.

Example:

```text
i <= 5
```

If TRUE, the loop body executes.

If FALSE, the loop terminates.

## 5.3 Loop Body

The loop body contains the instructions that execute repeatedly.

Example:

```text
OUTPUT i
```

## 5.4 Update

The update changes the loop-control variable.

Example:

```text
i ← i + 1
```

This moves the counter toward the termination condition.

### Complete Example

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

    i ← i + 1

END WHILE
```

### Visual Structure

```mermaid
flowchart TD
    A([Start]) --> B[Initialize i = 1]
    B --> C{i <= 5?}
    C -->|TRUE| D[Display i]
    D --> E[Increment i]
    E --> C
    C -->|FALSE| F([End])
```

### The Four Important Components

| Component | Purpose | Example |
|---|---|---|
| Initialization | Establish starting value | `i ← 1` |
| Condition | Determine repetition | `i <= 5` |
| Body | Perform repeated work | `OUTPUT i` |
| Update | Change loop state | `i ← i + 1` |

Bhai, ye four components samajh aa gaye toh loops ka foundation strong ho jayega! 🤝🔥

---

# 6. FOR Loop — Jab Repetitions Ka Number Known Ho 🔢

Ab pehla loop structure!

**FOR loop.**

## Definition

A FOR loop is an iteration structure generally used when the number of repetitions or the iteration range is known in advance.

For example:

- Print numbers from 1 to 10.
- Process exactly 50 records.
- Generate a multiplication table.
- Calculate the sum of the first 100 natural numbers.

### General Syntax

```text
FOR variable ← start TO end DO

    statements

END FOR
```

Our module uses an inclusive range for this notation:

Both `start` and `end` are included when the loop progresses normally by one.

### Example: Print Numbers from 1 to 5

```text
BEGIN

    FOR i ← 1 TO 5 DO

        OUTPUT i

    END FOR

END
```

Output:

```text
1
2
3
4
5
```

Simple, right? 😭

### Dry Run

| Iteration | i | Output |
|---|---:|---|
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 3 | 3 |
| 4 | 4 | 4 |
| 5 | 5 | 5 |

After the fifth iteration, the loop completes.

### Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[i = 1]
    B --> C{i <= 5?}
    C -->|Yes| D[/Display i/]
    D --> E[i = i + 1]
    E --> C
    C -->|No| F([Stop])
```

### Senior's Observation 👀

The FOR loop hides some of the repetitive control mechanics inside one structured statement.

We do not need to write initialization, condition and update as separate statements in this particular notation.

But conceptually, these operations are still present.

---

# 7. FOR Loop — More Examples 🔥

## Example 1: Print Even Numbers from 2 to 10

```text
BEGIN

    FOR i ← 2 TO 10 STEP 2 DO

        OUTPUT i

    END FOR

END
```

Output:

```text
2
4
6
8
10
```

Here, `STEP 2` means the loop-control variable increases by 2 after each iteration.

### Dry Run

| Iteration | i | Output |
|---|---:|---|
| 1 | 2 | 2 |
| 2 | 4 | 4 |
| 3 | 6 | 6 |
| 4 | 8 | 8 |
| 5 | 10 | 10 |

## Example 2: Countdown

```text
BEGIN

    FOR i ← 5 TO 1 STEP -1 DO

        OUTPUT i

    END FOR

    OUTPUT "Blast Off!"

END
```

Output:

```text
5
4
3
2
1
Blast Off!
```

Bhai, rocket launch ho gaya! 🚀😂

## Example 3: Multiplication Table

Problem:

Display the multiplication table of a number.

```text
BEGIN

    INPUT number

    FOR i ← 1 TO 10 DO

        result ← number * i

        OUTPUT number, " x ", i, " = ", result

    END FOR

END
```

Input:

```text
number = 5
```

Output:

```text
5 x 1 = 5
5 x 2 = 10
5 x 3 = 15
5 x 4 = 20
5 x 5 = 25
5 x 6 = 30
5 x 7 = 35
5 x 8 = 40
5 x 9 = 45
5 x 10 = 50
```

### Your Turn! 😈

What happens if we write:

```text
FOR i ← 1 TO 5 STEP 2 DO
    OUTPUT i
END FOR
```

<details>
<summary>🔥 Reveal the answer</summary>

The value of `i` increases by 2.

Output:

```text
1
3
5
```

</details>

---

# 8. WHILE Loop — Jab Repetition Condition Par Depend Kare 🔄

Now comes another important loop.

## Definition

A WHILE loop repeatedly executes a block of statements as long as its specified condition remains TRUE.

### General Syntax

```text
WHILE condition DO

    statements

END WHILE
```

Unlike the FOR loop examples, we explicitly control the initialization and update.

### Example: Print Numbers from 1 to 5

```text
BEGIN

    i ← 1

    WHILE i <= 5 DO

        OUTPUT i

        i ← i + 1

    END WHILE

END
```

Output:

```text
1
2
3
4
5
```

### Execution Process

1. Initialize `i = 1`.
2. Check `i <= 5`.
3. If TRUE, display `i`.
4. Increment `i`.
5. Check the condition again.
6. Continue until the condition becomes FALSE.

### Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[i = 1]
    B --> C{i <= 5?}
    C -->|TRUE| D[/Display i/]
    D --> E[i = i + 1]
    E --> C
    C -->|FALSE| F([End])
```

### Important Observation

The WHILE loop checks its condition before executing the loop body.

Therefore, if the initial condition is FALSE, the body executes zero times.

Let's test this.

```text
BEGIN

    i ← 10

    WHILE i <= 5 DO

        OUTPUT i

        i ← i + 1

    END WHILE

END
```

Initial condition:

```text
10 <= 5
```

FALSE.

Output:

```text
No output
```

Bhai, loop ke andar entry hi nahi mili. 😂💀

---

# 9. WHILE Loop — Practical Examples 🛠️

## Example 1: Sum of First N Natural Numbers

Problem:

Accept a positive integer N and calculate the sum from 1 to N.

Example:

\[
N = 5
\]

\[
Sum = 1 + 2 + 3 + 4 + 5 = 15
\]

### Pseudocode

```text
BEGIN

    INPUT n

    i ← 1
    sum ← 0

    WHILE i <= n DO

        sum ← sum + i

        i ← i + 1

    END WHILE

    OUTPUT sum

END
```

### Dry Run

Input:

```text
n = 5
```

| Iteration | i | sum Before | sum After |
|---|---:|---:|---:|
| 1 | 1 | 0 | 1 |
| 2 | 2 | 1 | 3 |
| 3 | 3 | 3 | 6 |
| 4 | 4 | 6 | 10 |
| 5 | 5 | 10 | 15 |

After iteration 5:

```text
i = 6
```

Condition:

```text
6 <= 5
```

FALSE.

Loop terminates.

Output:

```text
15
```

## Example 2: Count Down

```text
BEGIN

    i ← 10

    WHILE i >= 1 DO

        OUTPUT i

        i ← i - 1

    END WHILE

END
```

Output:

```text
10
9
8
7
6
5
4
3
2
1
```

## Example 3: Repeated Sensor Monitoring — Conceptual Model 📱

Imagine a system that checks a sensor reading while monitoring remains enabled.

```text
BEGIN

    monitoringEnabled ← TRUE

    WHILE monitoringEnabled = TRUE DO

        INPUT sensorReading

        OUTPUT sensorReading

        INPUT continueMonitoring

        IF continueMonitoring = FALSE THEN

            monitoringEnabled ← FALSE

        END IF

    END WHILE

END
```

This is a simplified interactive model.

A real embedded system may obtain sensor readings from hardware interfaces and use different scheduling or event-driven mechanisms.

---

# 10. REPEAT-UNTIL Loop — Pehle Execute, Phir Condition Check! 🔁

Ab teesra important loop.

## Definition

A REPEAT-UNTIL loop executes its body first and checks the termination condition afterward. It repeats until the condition becomes TRUE.

### General Syntax

```text
REPEAT

    statements

UNTIL condition
```

Notice the difference?

WHILE checks first.

REPEAT-UNTIL executes first.

### Example: Print Numbers from 1 to 5

```text
BEGIN

    i ← 1

    REPEAT

        OUTPUT i

        i ← i + 1

    UNTIL i > 5

END
```

Output:

```text
1
2
3
4
5
```

### Execution

| Iteration | i Before Body | Output | i After Update | Termination Condition |
|---|---:|---:|---:|---|
| 1 | 1 | 1 | 2 | FALSE |
| 2 | 2 | 2 | 3 | FALSE |
| 3 | 3 | 3 | 4 | FALSE |
| 4 | 4 | 4 | 5 | FALSE |
| 5 | 5 | 5 | 6 | TRUE |

When:

```text
i > 5
```

becomes TRUE, the loop stops.

### Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Initialize i = 1]
    B --> C[Execute Loop Body]
    C --> D[/Display i/]
    D --> E[i = i + 1]
    E --> F{i > 5?}
    F -->|FALSE| C
    F -->|TRUE| G([End])
```

### VERY IMPORTANT!!! ⚠️

REPEAT-UNTIL executes its body at least once.

Even if the termination condition is already TRUE after the first execution, the body has already executed.

Let's see.

```text
BEGIN

    i ← 10

    REPEAT

        OUTPUT i

    UNTIL i > 5

END
```

Output:

```text
10
```

Why?

Because the body executes before the condition is checked.

Bhai, isi wajah se REPEAT-UNTIL is called an exit-controlled loop.

---

# 11. Entry-Controlled vs Exit-Controlled Loops ⚔️

Now let's compare the three loop structures.

| Feature | FOR | WHILE | REPEAT-UNTIL |
|---|---|---|---|
| Condition/check | Before each iteration conceptually | Before body | After body |
| Minimum executions | Depends on range | 0 | 1 |
| Common use | Known iteration range | Condition-controlled repetition | Body must execute at least once |
| Control style | Usually entry-controlled | Entry-controlled | Exit-controlled |
| Initialization | Usually part of loop header | Written separately | Written separately |
| Update | Defined by step/range | Usually inside body | Usually inside body |

### Entry-Controlled Loop

The condition is checked before the body executes.

Examples:

- FOR.
- WHILE.

### Exit-Controlled Loop

The condition is checked after the body executes.

Example:

- REPEAT-UNTIL.

### Visual Comparison

```mermaid
flowchart TD
    A[Loop Structures] --> B[Entry Controlled]
    A --> C[Exit Controlled]

    B --> D[FOR]
    B --> E[WHILE]

    C --> F[REPEAT-UNTIL]
```

### Remember This! 🧠

- WHILE continues while its condition is TRUE.
- REPEAT-UNTIL continues until its condition becomes TRUE.

Bhai, dono ki condition semantics opposite style mein likhi jaati hain.

Yahi beginner confusion ka favourite spot hai. 😂

---

# 12. Counters — Count Karna Seekho! 🔢

Ab ek important concept.

## Definition

A **counter** is a variable used to keep track of the number of occurrences or iterations.

Example:

```text
count ← 0
```

Whenever an event occurs:

```text
count ← count + 1
```

The counter increases by one.

### Example: Count Five Students

```text
BEGIN

    count ← 1

    WHILE count <= 5 DO

        OUTPUT "Processing Student ", count

        count ← count + 1

    END WHILE

END
```

Output:

```text
Processing Student 1
Processing Student 2
Processing Student 3
Processing Student 4
Processing Student 5
```

### Counter Trace

| Iteration | Counter Before | Counter After |
|---|---:|---:|
| 1 | 1 | 2 |
| 2 | 2 | 3 |
| 3 | 3 | 4 |
| 4 | 4 | 5 |
| 5 | 5 | 6 |

After the fifth iteration:

```text
count = 6
```

Condition becomes FALSE.

### Where Are Counters Used?

- Counting students.
- Counting transactions.
- Counting successful login attempts.
- Counting files processed.
- Counting loop iterations.
- Counting occurrences of a particular value.

### Senior's Example 😂

Imagine tumne 10 baar chai pi.

A counter can track:

```text
teaCount ← teaCount + 1
```

But agar 10 cups ke baad bhi chai chalti rahi...

Bhai, phir tumhara heart rate bhi ek separate counter maang lega. 😭☕💀

---

# 13. Accumulators — Values Collect Karna! ➕

A counter counts occurrences.

An accumulator stores a running total.

## Definition

An **accumulator** is a variable used to collect or accumulate values over multiple iterations.

Example:

```text
sum ← 0
```

Whenever a new value arrives:

```text
sum ← sum + value
```

### Example: Sum of Five Numbers

```text
BEGIN

    sum ← 0

    FOR i ← 1 TO 5 DO

        INPUT number

        sum ← sum + number

    END FOR

    OUTPUT sum

END
```

Suppose inputs are:

```text
10
20
30
40
50
```

### Dry Run

| Iteration | Input | Previous Sum | New Sum |
|---|---:|---:|---:|
| 1 | 10 | 0 | 10 |
| 2 | 20 | 10 | 30 |
| 3 | 30 | 30 | 60 |
| 4 | 40 | 60 | 100 |
| 5 | 50 | 100 | 150 |

Final output:

```text
150
```

### Counter vs Accumulator

| Counter | Accumulator |
|---|---|
| Tracks quantity or occurrences | Tracks cumulative value |
| Often increases by 1 | Adds varying values |
| Example: `count ← count + 1` | Example: `sum ← sum + number` |

### Real-Life Analogy

Counter:

"How many students attended?"

Accumulator:

"What is the total marks of all students?"

Samajh aaya? 😎🤝

---

# 14. Flags — A Variable That Represents a State 🚩

Now another useful concept.

## Definition

A **flag variable** is a variable, commonly Boolean, used to represent whether a particular condition or event has occurred.

For example:

```text
found ← FALSE
```

Suppose we are searching for a particular number in a small sequence.

```text
BEGIN

    found ← FALSE

    FOR i ← 1 TO 5 DO

        INPUT number

        IF number = 25 THEN

            found ← TRUE

        END IF

    END FOR

    IF found = TRUE THEN

        OUTPUT "Number Found"

    ELSE

        OUTPUT "Number Not Found"

    END IF

END
```

### How Does the Flag Work?

Initially:

```text
found = FALSE
```

If the required number is encountered:

```text
found ← TRUE
```

The flag records that the event has happened.

### Example Input

```text
10
15
25
30
40
```

When 25 is encountered:

```text
found = TRUE
```

Final output:

```text
Number Found
```

### Important Observation

This example continues reading all five values even after finding 25.

A more efficient search could stop early, but that requires an appropriate loop-control design.

We will encounter such problems in future algorithm and DSA topics.

### Where Are Flags Used?

- Tracking whether a value has been found.
- Recording whether an error occurred.
- Indicating whether a task is complete.
- Tracking application states.
- Representing success/failure conditions.

---

# 15. Sentinel-Controlled Loops — Special Value Se Stop! 🛑

Imagine a program that accepts numbers from the user.

But the number of inputs is not known in advance.

How will the program know when to stop?

We can use a special value called a **sentinel value**.

## Definition

A sentinel value is a special input value used to indicate the termination of an input-processing loop.

Example:

- User enters numbers.
- The program adds them.
- User enters `-1`.
- Input processing stops.

### Pseudocode

```text
BEGIN

    sum ← 0

    INPUT number

    WHILE number != -1 DO

        sum ← sum + number

        INPUT number

    END WHILE

    OUTPUT sum

END
```

### Dry Run

Inputs:

```text
10
20
30
-1
```

| Input | Condition `number != -1` | Sum |
|---:|---|---:|
| 10 | TRUE | 10 |
| 20 | TRUE | 30 |
| 30 | TRUE | 60 |
| -1 | FALSE | 60 |

Output:

```text
60
```

The sentinel `-1` is not included in the sum.

### Why Is Sentinel Processing Useful?

Sometimes the number of inputs is unknown.

Examples:

- Reading transactions until a termination command.
- Processing records until an end marker.
- Reading data from a stream.
- Accepting user entries until a special value is entered.

### Important Engineering Warning ⚠️

The sentinel should not be a valid ordinary data value unless the application explicitly reserves it.

If negative numbers are valid inputs, using `-1` as a sentinel may be ambiguous.

Choose a sentinel that can be distinguished from valid data.

---

# 16. Nested Loops — Loop Ke Andar Loop! 😭🔁

BROOOOO!!! Ab thoda advanced concept!

## Definition

A **nested loop** is a loop placed inside another loop.

The inner loop executes for each iteration of the outer loop, according to its own control structure.

### General Structure

```text
FOR i ← 1 TO 3 DO

    FOR j ← 1 TO 2 DO

        statements

    END FOR

END FOR
```

### Example: Display Coordinate Pairs

```text
BEGIN

    FOR i ← 1 TO 3 DO

        FOR j ← 1 TO 2 DO

            OUTPUT i, j

        END FOR

    END FOR

END
```

Output:

```text
1 1
1 2
2 1
2 2
3 1
3 2
```

### Understand the Execution

Outer loop:

```text
i = 1
```

Inner loop executes:

```text
j = 1
j = 2
```

Then outer loop moves to:

```text
i = 2
```

Inner loop executes again:

```text
j = 1
j = 2
```

Finally:

```text
i = 3
```

Inner loop executes again.

### Execution Table

| Outer i | Inner j | Output |
|---:|---:|---|
| 1 | 1 | 1, 1 |
| 1 | 2 | 1, 2 |
| 2 | 1 | 2, 1 |
| 2 | 2 | 2, 2 |
| 3 | 1 | 3, 1 |
| 3 | 2 | 3, 2 |

### Important Observation 👀

The inner loop completes its iterations for each outer-loop iteration.

This is the key behaviour of nested loops.

---

# 17. Nested Loops — Pattern Printing Example ⭐

Ab ek familiar programming problem!

Remember C pattern printing? 😂

Chalo logic pseudocode se samajhte hain.

### Problem

Print a rectangle of 3 rows and 4 columns using stars.

Expected pattern:

```text
****
****
****
```

### Pseudocode

```text
BEGIN

    FOR row ← 1 TO 3 DO

        FOR column ← 1 TO 4 DO

            OUTPUT "*", WITHOUT_NEWLINE

        END FOR

        OUTPUT NEWLINE

    END FOR

END
```

Here, `WITHOUT_NEWLINE` and `NEWLINE` are explanatory output conventions.

They indicate whether the output remains on the current line or moves to the next line.

### Visual Representation

```mermaid
flowchart TD
    A([Start]) --> B[row = 1]
    B --> C{row <= 3?}
    C -->|Yes| D[column = 1]
    D --> E{column <= 4?}
    E -->|Yes| F[Display *]
    F --> G[column = column + 1]
    G --> E
    E -->|No| H[Move to Next Line]
    H --> I[row = row + 1]
    I --> C
    C -->|No| J([End])
```

### Let's Count the Operations!

Outer loop:

3 iterations.

Inner loop:

4 iterations for each outer iteration.

Total star outputs:

\[
3 \times 4 = 12
\]

Output:

```text
****
****
****
```

Bhai, yehi concept later C programming ke nested loops mein kaam aayega! 🔥

---

# 18. Loop Termination — Loop Kab Rukega? 🛑

This is one of the most important concepts in iteration.

## Definition

Loop termination is the process by which a loop stops executing when its termination condition or repetition limit is reached.

A properly designed loop must have a valid termination mechanism.

### Example

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

    i ← i + 1

END WHILE
```

Why does this loop terminate?

Because:

1. `i` starts at 1.
2. Every iteration increases `i` by 1.
3. Eventually `i` becomes 6.
4. `6 <= 5` is FALSE.
5. The loop stops.

### Termination Depends on Progress

A loop may fail to terminate if its state never reaches the stopping condition.

Consider:

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

END WHILE
```

What is missing?

The update:

```text
i ← i + 1
```

Without it, `i` remains 1 forever.

Condition:

```text
1 <= 5
```

remains TRUE.

Congratulations! You created an infinite loop. 💀😭

---

# 19. Infinite Loops — The Programming Horror Story 💀

## Definition

An infinite loop is a loop that continues indefinitely because its termination condition never becomes satisfied or its control mechanism never exits.

### Example 1: Missing Update

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

END WHILE
```

Problem:

`i` never changes.

### Example 2: Incorrect Update Direction

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

    i ← i - 1

END WHILE
```

Values:

```text
1
0
-1
-2
-3
...
```

The condition `i <= 5` remains TRUE.

The counter moves away from termination.

### Example 3: Incorrect Termination Condition

```text
i ← 1

WHILE i > 5 DO

    OUTPUT i

    i ← i + 1

END WHILE
```

This particular example does not create an infinite loop.

It executes zero times because the initial condition is FALSE.

But if a developer expects it to print 1 to 5, the logic is incorrect.

### How to Avoid Infinite Loops

1. Initialize loop variables correctly.
2. Ensure the loop condition is meaningful.
3. Update loop-control variables.
4. Verify the update direction.
5. Ensure the termination condition can eventually become true or false as required.
6. Test boundary cases.
7. Trace the first few iterations manually.

### Senior's Warning 😂

BHAI RUK JAA!!! LAPTOP KO BHI JEENE DE!!! 😭💻

Agar loop terminate nahi ho raha, toh blindly program ko repeat karte rehne mat do.

Debug the loop condition and update logic.

---

# 20. Choosing the Right Loop Structure ⚖️

Now the practical question:

FOR, WHILE ya REPEAT-UNTIL?

Which one should we use?

| Situation | Suitable Structure | Reason |
|---|---|---|
| Print numbers from 1 to 100 | FOR | Known iteration range |
| Process until a condition becomes false | WHILE | Condition-controlled repetition |
| Accept input at least once | REPEAT-UNTIL | Body executes before termination check |
| Process unknown number of inputs until sentinel | WHILE | Number of inputs is unknown |
| Generate a multiplication table | FOR | Fixed iteration range |
| Repeat a menu until user selects exit | REPEAT-UNTIL or WHILE | Depends on required first-execution behaviour |
| Read sensor data while monitoring is enabled | WHILE | Condition-controlled monitoring |

### Important

There is often more than one correct way to design a loop.

The best choice depends on:

- Problem requirements.
- Number of expected iterations.
- Termination behaviour.
- Readability.
- Input availability.

Don't blindly use FOR everywhere.

Don't blindly use WHILE everywhere.

Understand the problem first.

---

# 21. Complete Integrated Examples 🛠️🔥

Ab kuch complete algorithms design karte hain.

## Example 1 — Factorial of a Number

### Problem

Calculate the factorial of a non-negative integer N.

Formula:

\[
N! = N \times (N-1) \times \cdots \times 1
\]

Special case:

\[
0! = 1
\]

### Pseudocode

```text
BEGIN

    INPUT n

    factorial ← 1

    FOR i ← 1 TO n DO

        factorial ← factorial * i

    END FOR

    OUTPUT factorial

END
```

This assumes that `n` is a valid non-negative integer and that the implementation can represent the result without overflow.

### Dry Run

Input:

```text
n = 5
```

| Iteration | i | Previous Factorial | New Factorial |
|---|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 2 | 2 | 1 | 2 |
| 3 | 3 | 2 | 6 |
| 4 | 4 | 6 | 24 |
| 5 | 5 | 24 | 120 |

Output:

```text
120
```

For `n = 0`, the loop executes zero times and the initialized result remains 1.

## Example 2 — Average of N Numbers

### Problem

Accept N numbers and calculate their average.

### Pseudocode

```text
BEGIN

    INPUT n

    sum ← 0

    FOR i ← 1 TO n DO

        INPUT number

        sum ← sum + number

    END FOR

    average ← sum / n

    OUTPUT average

END
```

This example assumes `n > 0`.

### Dry Run

Input:

```text
n = 4
```

Numbers:

```text
10
20
30
40
```

Total:

\[
10 + 20 + 30 + 40 = 100
\]

Average:

\[
100/4 = 25
\]

Output:

```text
25
```

If `n = 0`, division by zero would occur. A complete application must handle that case.

## Example 3 — Count Positive Numbers

### Problem

Read 5 numbers and count how many are positive.

### Pseudocode

```text
BEGIN

    positiveCount ← 0

    FOR i ← 1 TO 5 DO

        INPUT number

        IF number > 0 THEN

            positiveCount ← positiveCount + 1

        END IF

    END FOR

    OUTPUT positiveCount

END
```

### Example Input

```text
5
-2
8
0
10
```

Positive values:

- 5
- 8
- 10

Output:

```text
3
```

This example combines iteration, a counter and conditional execution.

## Example 4 — Menu-Driven Calculator

### Problem

Create a simplified calculator menu that repeats until the user chooses exit.

### Pseudocode

```text
BEGIN

    REPEAT

        OUTPUT "1. Addition"
        OUTPUT "2. Subtraction"
        OUTPUT "3. Exit"

        INPUT choice

        IF choice = 1 THEN

            INPUT a
            INPUT b

            result ← a + b

            OUTPUT result

        ELSE IF choice = 2 THEN

            INPUT a
            INPUT b

            result ← a - b

            OUTPUT result

        ELSE IF choice = 3 THEN

            OUTPUT "Exiting Calculator"

        ELSE

            OUTPUT "Invalid Choice"

        END IF

    UNTIL choice = 3

END
```

### What Is Happening?

- Menu is displayed.
- User selects an option.
- Appropriate action is performed.
- Menu repeats.
- When choice becomes 3, loop terminates.

This example combines decision-making and iteration.

Bhai, ab tum multiple control structures combine karna seekh rahe ho! 😭🔥

---

# 22. Industry Perspective — Where Are Loops Used? 🏢

Loops are fundamental to software engineering.

Let's connect them with real systems.

## 22.1 Operating Systems 💻

Operating systems perform repeated work such as:

- Processing events.
- Managing tasks.
- Monitoring system states.
- Handling requests.
- Updating internal structures.

Real operating systems use complex event-driven, interrupt-driven and scheduled execution mechanisms. These cannot be reduced to one simple pseudocode loop, but iteration is a fundamental concept behind repeated processing.

## 22.2 Android Applications 📱

An application may repeatedly process incoming events, update UI state and handle background work.

For example, a conceptual sensor-reading process:

```text
WHILE monitoringEnabled DO

    reading ← GET_SENSOR_READING

    PROCESS reading

END WHILE
```

Actual Android development should respect lifecycle management, sensor APIs, threading and power constraints.

## 22.3 Banking Systems 💳

A banking application may process a sequence of transactions:

```text
FOR each transaction IN transactionList DO

    VALIDATE transaction

    PROCESS transaction

END FOR
```

Each transaction is handled according to its own rules.

## 22.4 Data Processing 📊

Suppose a company needs the total revenue from a list of sales.

```text
totalRevenue ← 0

FOR each sale IN salesList DO

    totalRevenue ← totalRevenue + sale

END FOR
```

This is a simple accumulation algorithm.

## 22.5 Embedded Systems ⚙️

A microcontroller may repeatedly read sensor data and respond to system events.

However, production firmware often requires careful timing, power management, interrupts, concurrency and real-time constraints.

The simple loop illustrates repetition, not a complete embedded architecture.

---

# 23. Common Loop Mistakes — Senior's Bug Report 🐛

Bhai, ab mistakes revise karte hain.

## Mistake 1: Missing Initialization

Incorrect:

```text
WHILE i <= 5 DO

    OUTPUT i

    i ← i + 1

END WHILE
```

Problem:

`i` has no defined starting value in this example.

Correct:

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

    i ← i + 1

END WHILE
```

## Mistake 2: Missing Update

Incorrect:

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

END WHILE
```

Problem:

The loop variable never changes.

## Mistake 3: Wrong Boundary Condition

Requirement:

Print 1 to 5.

Incorrect:

```text
FOR i ← 1 TO 4 DO
    OUTPUT i
END FOR
```

The value 5 is missing.

## Mistake 4: Incorrect Counter Update

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

    i ← i - 1

END WHILE
```

The update moves in the wrong direction.

## Mistake 5: Wrong Accumulator Initialization

Incorrect:

```text
sum ← 10
```

If the intended calculation is the sum of a new sequence starting from zero, this produces an incorrect total.

Correct initialization:

```text
sum ← 0
```

## Mistake 6: Wrong REPEAT-UNTIL Condition

Remember:

```text
REPEAT
    statements
UNTIL condition
```

The loop stops when the condition becomes TRUE.

Do not confuse it with WHILE.

## Mistake 7: Sentinel Included in the Calculation

Incorrect:

```text
INPUT number

WHILE number != -1 DO

    sum ← sum + number

END WHILE
```

This example also lacks another input inside the loop, so it cannot process a sequence correctly.

Correct:

```text
INPUT number

WHILE number != -1 DO

    sum ← sum + number

    INPUT number

END WHILE
```

The sentinel is checked before it is added.

## Mistake 8: Incorrect Nested Loop Structure

Make sure every loop has a matching closing statement.

Poor indentation can make nested loop boundaries difficult to understand.

---

# 24. Practical Lab Exercises 🛠️

AB MERE BHAI, NOTEBOOK NIKALO!!! 😭🔥

This section is where real learning begins.

Try solving every problem before revealing its solution.

## Lab 01 — Print Natural Numbers

Print numbers from 1 to N.

<details>
<summary>💡 Hint</summary>

Use a FOR loop.

The ending value should be N.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT n

    FOR i ← 1 TO n DO

        OUTPUT i

    END FOR

END
```

</details>

## Lab 02 — Sum of Even Numbers

Calculate the sum of even numbers between 1 and N.

<details>
<summary>💡 Hint</summary>

Use a counter or FOR loop with a step of 2.

Start from 2.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT n

    sum ← 0

    FOR i ← 2 TO n STEP 2 DO

        sum ← sum + i

    END FOR

    OUTPUT sum

END
```

</details>

## Lab 03 — Multiplication Table

Display the multiplication table of a given number from 1 to 10.

<details>
<summary>💡 Hint</summary>

Use a FOR loop and calculate:

```text
result ← number * i
```

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT number

    FOR i ← 1 TO 10 DO

        result ← number * i

        OUTPUT result

    END FOR

END
```

</details>

## Lab 04 — Factorial

Calculate the factorial of a non-negative integer.

<details>
<summary>💡 Hint</summary>

Initialize:

```text
factorial ← 1
```

Multiply it by every integer from 1 to N.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT n

    factorial ← 1

    FOR i ← 1 TO n DO

        factorial ← factorial * i

    END FOR

    OUTPUT factorial

END
```

</details>

## Lab 05 — Count Digits

Accept a positive integer and count its digits.

For example:

```text
number = 54321
```

Expected output:

```text
5
```

<details>
<summary>💡 Hint</summary>

Repeatedly divide the number by 10 using integer division.

Count each operation until the number becomes zero.

Handle the special input zero separately.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT number

    IF number = 0 THEN

        digitCount ← 1

    ELSE

        digitCount ← 0

        WHILE number > 0 DO

            number ← INTEGER_DIVIDE(number, 10)

            digitCount ← digitCount + 1

        END WHILE

    END IF

    OUTPUT digitCount

END
```

This version assumes a non-negative integer input.

</details>

## Lab 06 — Reverse a Number

Accept a positive integer and reverse its digits.

Example:

```text
number = 1234
```

Expected output:

```text
4321
```

<details>
<summary>💡 Hint</summary>

Use:

```text
digit ← number MOD 10
```

Then:

```text
reverse ← reverse * 10 + digit
```

Remove the last digit using integer division by 10.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    INPUT number

    reverse ← 0

    WHILE number > 0 DO

        digit ← number MOD 10

        reverse ← reverse * 10 + digit

        number ← INTEGER_DIVIDE(number, 10)

    END WHILE

    OUTPUT reverse

END
```

This version assumes a non-negative integer input. Leading zeroes in the reversed representation are not preserved when the result is stored as an integer.

</details>

## Lab 07 — Sentinel-Controlled Sum

Accept numbers until the user enters -1. Display their sum.

<details>
<summary>💡 Hint</summary>

Read the first number before entering the loop.

Do not add the sentinel to the sum.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    sum ← 0

    INPUT number

    WHILE number != -1 DO

        sum ← sum + number

        INPUT number

    END WHILE

    OUTPUT sum

END
```

</details>

## Lab 08 — Pattern Printing

Print:

```text
*
**
***
****
*****
```

<details>
<summary>💡 Hint</summary>

Use nested loops.

Outer loop controls rows.

Inner loop controls stars in each row.

</details>

<details>
<summary>✅ Suggested Solution</summary>

```text
BEGIN

    FOR row ← 1 TO 5 DO

        FOR column ← 1 TO row DO

            OUTPUT "*", WITHOUT_NEWLINE

        END FOR

        OUTPUT NEWLINE

    END FOR

END
```

</details>

---

# 25. Interactive Knowledge Check 😈🧠

Bhai, ab dimaag ki gym shuru!

No cheating. 😂

## Question 1 — MCQ

Which loop is generally suitable when the number of iterations is known?

A. IF  
B. FOR  
C. ELSE  
D. NOT

<details>
<summary>Answer</summary>

**B — FOR**

</details>

## Question 2 — MCQ

Which loop checks its condition after executing the loop body?

A. FOR  
B. WHILE  
C. REPEAT-UNTIL  
D. IF

<details>
<summary>Answer</summary>

**C — REPEAT-UNTIL**

</details>

## Question 3 — Output Prediction

```text
i ← 1

WHILE i <= 4 DO

    OUTPUT i

    i ← i + 1

END WHILE
```

<details>
<summary>Answer</summary>

```text
1
2
3
4
```

</details>

## Question 4 — Output Prediction

```text
sum ← 0

FOR i ← 1 TO 4 DO

    sum ← sum + i

END FOR

OUTPUT sum
```

<details>
<summary>Answer</summary>

\[
1+2+3+4=10
\]

Output:

```text
10
```

</details>

## Question 5 — Debugging

Find the error:

```text
i ← 1

WHILE i <= 10 DO

    OUTPUT i

    i ← i + 2

END WHILE
```

The requirement is to print every integer from 1 to 10.

<details>
<summary>Answer</summary>

The update increases `i` by 2.

It prints:

```text
1
3
5
7
9
```

Correct update:

```text
i ← i + 1
```

</details>

## Question 6 — Conceptual

What is the difference between a counter and an accumulator?

<details>
<summary>Answer</summary>

A counter tracks occurrences or iterations, whereas an accumulator stores a running total of values.

</details>

## Question 7 — Loop Termination

Why does the following loop never terminate under ordinary integer arithmetic?

```text
i ← 1

WHILE i <= 5 DO

    OUTPUT i

    i ← i - 1

END WHILE
```

<details>
<summary>Answer</summary>

The value of `i` decreases every iteration.

It starts at 1 and becomes 0, -1, -2, and so on.

The condition `i <= 5` remains TRUE.

Therefore, the loop does not terminate.

</details>

---

# 26. AKTU Examination Preparation 🎓📚

Time for university exam preparation!

The following are chapter-based AKTU-style practice questions, not verified official AKTU previous-year questions.

## 26.1 Short Answer Questions

1. Define iteration.
2. What is a loop?
3. Define FOR loop.
4. Define WHILE loop.
5. What is REPEAT-UNTIL?
6. Differentiate entry-controlled and exit-controlled loops.
7. Define counter variable.
8. What is an accumulator?
9. Define flag variable.
10. What is a sentinel value?
11. Define nested loops.
12. What is an infinite loop?
13. Explain loop termination.

## 26.2 Long Answer Questions

### Q1. Explain the FOR, WHILE and REPEAT-UNTIL loops with syntax and examples.

Include:

- Definitions.
- Syntax.
- Execution mechanism.
- Flowcharts.
- Examples.
- Differences.

### Q2. Differentiate entry-controlled and exit-controlled loops.

Include:

- Condition checking.
- Minimum execution count.
- Examples.
- Flowcharts.

### Q3. Explain nested loops with a suitable example.

Include:

- Definition.
- General structure.
- Execution sequence.
- Pattern printing example.
- Dry run.

### Q4. Explain counters, accumulators, flags and sentinel values.

Include definitions and suitable pseudocode examples.

### Q5. Write pseudocode to calculate the factorial of a given number.

Include:

- Problem statement.
- Formula.
- Pseudocode.
- Dry run.
- Flowchart.

### Q6. Explain infinite loops and loop termination.

Include:

- Definition.
- Causes.
- Examples.
- Prevention methods.

## 26.3 AKTU-Style Programming Practice

Write pseudocode for:

1. Print natural numbers.
2. Sum of first N natural numbers.
3. Multiplication table.
4. Factorial.
5. Count digits.
6. Reverse a number.
7. Sum of even numbers.
8. Count positive and negative numbers.
9. Sentinel-controlled input.
10. Nested-loop pattern printing.

---

# 27. GATE CSE Practice 🧠🔥

These are original GATE-style practice questions, not official GATE PYQs.

## Question 1 — MCQ

Consider:

```text
sum ← 0

FOR i ← 1 TO 5 DO

    sum ← sum + i

END FOR
```

What is the final value of sum?

A. 10  
B. 15  
C. 20  
D. 25

<details>
<summary>Answer</summary>

\[
1+2+3+4+5=15
\]

Correct answer: **B**

</details>

## Question 2 — MCQ

Which loop executes its body at least once?

A. WHILE  
B. FOR  
C. REPEAT-UNTIL  
D. IF

<details>
<summary>Answer</summary>

**C — REPEAT-UNTIL**

</details>

## Question 3 — NAT

Consider:

```text
x ← 1

WHILE x < 20 DO

    x ← x * 2

END WHILE
```

Find the final value of x.

<details>
<summary>Answer</summary>

Execution:

```text
1 → 2 → 4 → 8 → 16 → 32
```

At 32:

```text
32 < 20
```

is FALSE.

Answer: **32**

</details>

## Question 4 — Analytical

How many times does the inner statement execute?

```text
FOR i ← 1 TO 4 DO

    FOR j ← 1 TO 3 DO

        OUTPUT i, j

    END FOR

END FOR
```

<details>
<summary>Answer</summary>

Outer loop iterations = 4.

Inner loop iterations per outer iteration = 3.

Total executions:

\[
4 \times 3 = 12
\]

Answer: **12**

</details>

## Question 5 — NAT

Consider:

```text
count ← 0

FOR i ← 1 TO 10 STEP 2 DO

    count ← count + 1

END FOR
```

Find the final value of count.

<details>
<summary>Answer</summary>

The values of i are:

```text
1, 3, 5, 7, 9
```

Total iterations = 5.

Answer: **5**

</details>

## Question 6 — Conceptual

Why is the following algorithm potentially infinite?

```text
i ← 10

WHILE i >= 1 DO

    OUTPUT i

    i ← i + 1

END WHILE
```

<details>
<summary>Answer</summary>

The value of `i` increases, so it never becomes less than 1.

The condition remains TRUE.

Therefore, the loop does not terminate under ordinary integer arithmetic.

</details>

---

# 28. Professional Engineering Assignment 🏢💻

Ab ek proper engineering problem!

## Project: Smartphone Battery Monitoring Simulator 🔋📱

Imagine you are designing a simplified battery-monitoring simulator.

The system receives battery readings repeatedly.

### Requirements

1. Accept an initial battery percentage.
2. Repeatedly accept the next battery reading.
3. Maintain the total number of readings.
4. Calculate the sum of all readings.
5. Stop when the user enters a sentinel value of -1.
6. Display the number of readings.
7. Display the average battery percentage.

### Assumptions

- Valid battery readings are between 0 and 100 inclusive.
- `-1` is reserved as the sentinel.
- At least one valid reading is supplied.
- Invalid readings are outside the scope of the basic version.

### Required Variables

- `batteryReading`
- `totalReadings`
- `sumReadings`
- `averageReading`

### Your Deliverables

1. Problem specification.
2. Input specification.
3. Output specification.
4. Variable definitions.
5. Sentinel-controlled pseudocode.
6. Dry run with at least five readings.
7. Trace table.
8. Flowchart.
9. Explanation of counter and accumulator.
10. Identification of edge cases.

### Evaluation Rubric

| Criterion | Marks |
|---|---:|
| Problem understanding | 10 |
| Input/output identification | 10 |
| Loop selection | 10 |
| Sentinel handling | 15 |
| Counter implementation | 10 |
| Accumulator implementation | 10 |
| Pseudocode correctness | 15 |
| Dry-run accuracy | 10 |
| Flowchart and documentation | 10 |
| **Total** | **100** |

### Bonus Challenge 😈

How would you improve the system to:

- Reject invalid readings.
- Avoid division by zero.
- Stop monitoring after a maximum number of readings.
- Track the highest battery reading.
- Track the lowest battery reading.

Hint: You will need combinations of decision-based and iterative pseudocode.

---

# 29. Chapter Summary 📚

Let's revise everything.

| Concept | Key Understanding |
|---|---|
| Iteration | Repeated execution of instructions |
| FOR | Usually used for known iteration ranges |
| WHILE | Repeats while condition remains TRUE |
| REPEAT-UNTIL | Repeats until condition becomes TRUE |
| Entry-Controlled | Condition checked before body |
| Exit-Controlled | Condition checked after body |
| Counter | Tracks occurrences or iterations |
| Accumulator | Stores a running total |
| Flag | Represents a Boolean state |
| Sentinel | Special value used to terminate input processing |
| Nested Loop | Loop inside another loop |
| Termination | Stopping mechanism of a loop |
| Infinite Loop | Loop that does not terminate as intended |

## Golden Rules 🏆

1. Initialize loop-control variables correctly.
2. Define a meaningful repetition condition.
3. Ensure the loop makes progress toward termination.
4. Update counters appropriately.
5. Initialize accumulators correctly.
6. Handle sentinel values separately from ordinary data.
7. Understand nested-loop execution order.
8. Test boundary conditions.
9. Watch for infinite loops.
10. Perform dry runs before implementation.

---

# 30. Mastery Checklist ✅

Before proceeding to Chapter 09, verify that you can:

- [ ] Define iteration.
- [ ] Explain the purpose of loops.
- [ ] Write FOR loops.
- [ ] Write WHILE loops.
- [ ] Write REPEAT-UNTIL loops.
- [ ] Differentiate entry-controlled and exit-controlled loops.
- [ ] Use counters.
- [ ] Use accumulators.
- [ ] Use Boolean flags.
- [ ] Design sentinel-controlled algorithms.
- [ ] Construct nested loops.
- [ ] Perform loop dry runs.
- [ ] Create trace tables.
- [ ] Identify infinite-loop conditions.
- [ ] Explain loop termination.
- [ ] Design a loop-based algorithm independently.
- [ ] Complete the Battery Monitoring Simulator assignment.

**Reading is not mastery. You should be able to design, trace and debug loops independently.** 🧠🔥

---

# 31. What's Next? — Chapter 09: Modular Pseudocode 🧩

BROOOOO!!! 😭

Ab humne programming ke teen fundamental control structures samajh liye:

1. Sequence.
2. Selection.
3. Iteration.

Lekin imagine karo tum ek huge application develop kar rahe ho.

Usmein:

- Login system.
- Payment system.
- Notification system.
- User management.
- Data processing.
- Reporting.

Kya poora algorithm ek hi jagah likhoge?

Bhai, aisa kiya toh pseudocode dekhkar tumhara future self resignation letter likh dega. 😂💀

We need to divide the solution into smaller reusable components.

And that's where **Modular Pseudocode** comes in!

Chapter 09 mein hum seekhenge:

1. Procedures.
2. Functions.
3. Parameters.
4. Arguments.
5. Return values.
6. Local and global variables — introductory level.
7. Reusable components.
8. Modular pseudocode.
9. Function calling and control flow.

Ab hum algorithm ko sirf execute nahi karenge.

Hum usko properly organize bhi karna seekhenge! 🧩🔥

---

# 32. FINAL CHALLENGE — THINK LIKE A REAL ENGINEER!!! ❤️💻

Imagine tum apne smartphone ke liye ek **Battery Usage Analyzer** design kar rahe ho.

The application should:

1. Accept battery readings.
2. Continue collecting readings until the user enters -1.
3. Count the total readings.
4. Calculate the sum of readings.
5. Find the average battery percentage.
6. Display the result.

### Sample Input

```text
90
85
80
75
70
-1
```

### Expected Output

```text
Total Readings = 5
Average Battery Percentage = 80
```

### Your Mission 😈

Try to solve this without looking at the professional assignment solution.

Then answer:

1. Which loop would you choose?
2. Which variable acts as a counter?
3. Which variable acts as an accumulator?
4. Why should -1 not be included in the average?
5. What happens if the user enters -1 immediately?

---

## A FINAL WORD FROM YOUR SENIOR 🥹🤝

Bhai, ek baat yaad rakhna.

Programming mein loops sirf numbers print karne ke liye nahi hote.

They are used to process repeated work in almost every major area of computing.

From operating systems to mobile applications, from data processing to embedded systems — iteration is everywhere. 💻⚙️

Aur tumne aaj ek important skill develop ki:

**You can now represent repetition using structured algorithmic logic.**

Don't rush through the chapters.

Har loop ka dry run karo.

Har condition trace karo.

Har bug ko samjho.

Aur jab infinite loop ban jaaye...

Toh laptop ko gaali dene se pehle update statement check karna. 😭😂

**ONE LOOP AT A TIME. ONE CONCEPT AT A TIME. ONE ENGINEER IN THE MAKING.** ❤️🔥

CHALO BHAI!!! CHAPTER 09 MEIN MILTE HAIN!!! 🚀🤝
