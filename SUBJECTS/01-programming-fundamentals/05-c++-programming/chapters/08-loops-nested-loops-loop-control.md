# 💻 Chapter 08 — Loops, Nested Loops & Loop Control

> Mastering Repetition, Iteration and the Logic Behind Pattern Printing 🔁🧠

---

# 🎯 1. Welcome to the World of Loops!

Hey programmer! 👋💙

Let's begin with a practical problem.

Imagine tum ek Student Management System develop kar rahe ho.

Tumhe 5 students ke marks display karne hain.

Without loops, you might write:

```cpp
#include <iostream>

int main() {

    std::cout << "Student 1\n";
    std::cout << "Student 2\n";
    std::cout << "Student 3\n";
    std::cout << "Student 4\n";
    std::cout << "Student 5\n";

    return 0;
}
```

Works perfectly! 😎

Lekin agar 500 students hon?

Kya tum 500 statements likhoge?

Aur agar kal requirement change hokar 5,000 students ho gayi toh?

This approach is repetitive, difficult to maintain and inefficient to write.

**We need a better solution.**

That solution is called a loop.

## 🧠 Learning Outcomes

By the end of this chapter, you will be able to:

- Understand iteration and repetition.
- Explain why loops are required.
- Implement `while` loops.
- Implement `do-while` loops.
- Implement `for` loops.
- Understand entry-controlled and exit-controlled loops.
- Design nested loops.
- Use `break` and `continue`.
- Identify infinite loops.
- Trace loop execution manually.
- Solve number-based programming problems.
- Understand pattern-printing logic.
- Build practical programs using iteration.

Chalo, repetition ko automate karte hain! 🚀

---

# 2. What Is a Loop?

### Definition

A loop is a control structure that repeatedly executes a block of statements while a specified condition remains satisfied.

Simple language:

**Loop ka matlab hai ek particular code ko baar-baar execute karwana without writing the same code repeatedly.**

Example:

```cpp
int i = 1;

while (i <= 5) {

    std::cout << i << '\n';

    i++;

}
```

Output:

```text
1
2
3
4
5
```

Notice something?

Humne sirf ek `cout` statement likha, lekin output five times print hua.

That's the power of loops! 🔥

## 2.1 Why Do We Need Loops?

Real-world applications frequently perform repetitive operations.

| Application | Loop Usage |
|---|---|
| Student Management | Processing multiple students |
| Banking | Processing multiple transactions |
| E-commerce | Displaying shopping cart products |
| Gaming | Updating game state repeatedly |
| Android Apps | Processing lists of messages |
| Operating Systems | Repeatedly scheduling tasks |
| Data Processing | Processing thousands of records |
| Networking | Handling incoming data |

Loops reduce code repetition and make programs easier to maintain.

### Without Loop vs With Loop

Without loop:

```cpp
std::cout << 1 << '\n';
std::cout << 2 << '\n';
std::cout << 3 << '\n';
std::cout << 4 << '\n';
std::cout << 5 << '\n';
```

With loop:

```cpp
for (int i = 1; i <= 5; i++) {

    std::cout << i << '\n';

}
```

Same result. Less repeated code. 😎

---

# 3. Understanding Iteration

Before studying different loops, let's understand one important term.

### What Is Iteration?

An iteration is one complete execution of a loop body.

Consider:

```cpp
for (int i = 1; i <= 3; i++) {

    std::cout << "Hello\n";

}
```

Execution:

| Iteration | Value of `i` | Output |
|---|---:|---|
| 1 | 1 | Hello |
| 2 | 2 | Hello |
| 3 | 3 | Hello |

Total iterations = 3.

After the third iteration:

```text
i = 4
```

Condition:

```cpp
i <= 3
```

becomes false.

The loop terminates.

### Important Terms

| Term | Meaning |
|---|---|
| Initialization | Sets the starting value |
| Condition | Determines whether another iteration should execute |
| Update | Changes the loop-control variable |
| Loop body | Statements executed repeatedly |
| Iteration | One execution of the loop body |
| Termination | Stopping the loop |

Ye six terms samajh gaye toh loops ka foundation strong ho jayega. 💙

---

# 4. Types of Loops in C++

C++ provides three primary loop statements:

1. `while`
2. `do-while`
3. `for`

```text
                 C++ LOOPS
                     |
          +----------+----------+
          |          |          |
          v          v          v
        while      do-while     for
```

We will understand all three through practical examples.

---

# 5. The `while` Loop

Let's begin with the first loop.

### Definition

A `while` loop repeatedly executes a block of statements as long as its condition evaluates to true.

### Syntax

```cpp
while (condition) {

    // Statements

}
```

### Example

```cpp
#include <iostream>

int main() {

    int i = 1;

    while (i <= 5) {

        std::cout << i << '\n';

        i++;

    }

    return 0;
}
```

### Output

```text
1
2
3
4
5
```

## 5.1 Understanding the Execution

Let's trace the program.

Initially:

```cpp
int i = 1;
```

The loop checks:

```cpp
i <= 5
```

Since `1 <= 5` is true, the body executes.

Then:

```cpp
i++;
```

The value becomes 2.

This process continues until `i` becomes 6.

Now:

```cpp
6 <= 5
```

is false.

Loop terminates.

### Flowchart

```text
              START
                |
                v
          Initialize i = 1
                |
                v
           Check i <= 5
                |
          +-----+-----+
          |           |
         TRUE        FALSE
          |           |
          v           v
      Execute       Exit Loop
      Loop Body
          |
          v
       Update i
          |
          +-------> Back to Condition
```

## 5.2 Dry Run of While Loop

Dry run means manually tracing program execution.

For:

```cpp
int i = 1;

while (i <= 4) {

    std::cout << i << " ";

    i++;

}
```

| Step | `i` | Condition | Output |
|---|---:|---|---|
| 1 | 1 | true | 1 |
| 2 | 2 | true | 2 |
| 3 | 3 | true | 3 |
| 4 | 4 | true | 4 |
| 5 | 5 | false | Stop |

Final output:

```text
1 2 3 4
```

### Practical Uses of While Loop

- Reading data until a condition changes.
- Repeated menu execution.
- Processing input streams.
- Waiting for a state transition.
- Searching until an element is found.

---

# 6. Entry-Controlled Loop

An entry-controlled loop checks its condition before executing the loop body.

The `while` loop is entry-controlled.

Example:

```cpp
int number = 10;

while (number < 5) {

    std::cout << number;

    number++;

}
```

Output:

```text
No output
```

Why?

Because the condition is false before the first iteration.

Therefore, the body never executes.

### Important Property

An entry-controlled loop may execute zero times.

This is useful when the loop body should run only if a condition is initially satisfied.

---

# 7. The `do-while` Loop

Now imagine an application menu.

When the user opens the application, you want to display the menu at least once.

Even if the user immediately chooses Exit, the menu should first appear.

Would an ordinary `while` loop guarantee this?

No.

Because it checks the condition before executing the body.

This is where `do-while` becomes useful.

### Definition

A `do-while` loop executes its body first and checks the condition afterward.

### Syntax

```cpp
do {

    // Statements

} while (condition);
```

### Important

There is a semicolon after the `while` condition.

Don't forget it!

### Example

```cpp
#include <iostream>

int main() {

    int i = 1;

    do {

        std::cout << i << '\n';

        i++;

    } while (i <= 5);

    return 0;
}
```

Output:

```text
1
2
3
4
5
```

## 7.1 Understanding Execution

1. Enter the `do` block.
2. Execute statements.
3. Update the variable.
4. Check the condition.
5. Repeat if true.
6. Exit if false.

### Flowchart

```text
             START
               |
               v
          Execute Body
               |
               v
           Update i
               |
               v
          Check Condition
               |
          +----+----+
          |         |
         TRUE      FALSE
          |         |
          v         v
       Repeat      Exit
       Body        Loop
```

## 7.2 Main Difference — While vs Do-While

Let's test an important situation.

```cpp
int number = 10;

while (number < 5) {

    std::cout << "Hello";

}
```

Output:

```text
No output
```

Now:

```cpp
int number = 10;

do {

    std::cout << "Hello";

} while (number < 5);
```

Output:

```text
Hello
```

Why?

Because `do-while` executes the body before checking the condition.

### Comparison

| Feature | `while` | `do-while` |
|---|---|---|
| Condition checking | Before body | After body |
| Type | Entry-controlled | Exit-controlled |
| Minimum executions | 0 | 1 |
| Semicolon after condition | No | Yes |
| Typical use | Condition-dependent repetition | At least one execution required |

---

# 8. The `for` Loop

Now comes one of the most commonly used loops in programming.

Imagine you want to print numbers from 1 to 100.

You need:

- Starting value.
- Ending condition.
- Increment operation.

A `for` loop brings these components together in one statement.

### Definition

A `for` loop is an iteration statement that combines initialization, condition checking and iteration expression.

### Syntax

```cpp
for (initialization; condition; update) {

    // Loop Body

}
```

### Example

```cpp
#include <iostream>

int main() {

    for (int i = 1; i <= 5; i++) {

        std::cout << i << '\n';

    }

    return 0;
}
```

Output:

```text
1
2
3
4
5
```

### Understanding the Three Components

```cpp
for (int i = 1; i <= 5; i++)
```

| Component | Code | Purpose |
|---|---|---|
| Initialization | `int i = 1` | Starting value |
| Condition | `i <= 5` | Continue while true |
| Update | `i++` | Increase after iteration |

### Execution Order

```text
Initialization
      |
      v
Check Condition
      |
 +----+----+
 |         |
TRUE      FALSE
 |         |
 v         v
Body       Exit
 |
 v
Update
 |
 +-----> Check Condition
```

### Dry Run

| Iteration | `i` | Condition | Output | Update |
|---|---:|---|---|---|
| 1 | 1 | true | 1 | 2 |
| 2 | 2 | true | 2 | 3 |
| 3 | 3 | true | 3 | 4 |
| 4 | 4 | true | 4 | 5 |
| 5 | 5 | true | 5 | 6 |
| 6 | 6 | false | — | Stop |

---

# 9. Different Forms of `for` Loop

A `for` loop can be written in different ways.

## 9.1 Increment by One

```cpp
for (int i = 1; i <= 5; i++) {

    std::cout << i << " ";

}
```

Output:

```text
1 2 3 4 5
```

## 9.2 Increment by Two

```cpp
for (int i = 2; i <= 10; i += 2) {

    std::cout << i << " ";

}
```

Output:

```text
2 4 6 8 10
```

## 9.3 Decrement

```cpp
for (int i = 5; i >= 1; i--) {

    std::cout << i << " ";

}
```

Output:

```text
5 4 3 2 1
```

## 9.4 Multiple Variables

```cpp
for (int i = 1, j = 10; i <= 5; i++, j--) {

    std::cout << i << " " << j << '\n';

}
```

Output:

```text
1 10
2 9
3 8
4 7
5 6
```

Notice that multiple variables can be initialised and updated in a `for` loop when the declarations and expressions follow the required syntax.

## 9.5 Omitting Loop Components

C++ allows certain `for` loop components to be omitted.

Example:

```cpp
int i = 1;

for (; i <= 5;) {

    std::cout << i << " ";

    i++;

}
```

Output:

```text
1 2 3 4 5
```

All three components can also be omitted:

```cpp
for (;;) {

    // Infinite loop unless exited internally

}
```

This creates an infinite loop unless a terminating mechanism is used.

---

# 10. While vs Do-While vs For

Let's compare all three.

| Feature | `while` | `do-while` | `for` |
|---|---|---|---|
| Condition check | Before body | After body | Before body |
| Minimum executions | 0 | 1 | 0 |
| Initialization location | Usually outside | Usually outside | Can be inside |
| Update location | Usually inside | Usually inside | In loop header |
| Best suited for | Condition-controlled repetition | At least one execution | Counter-controlled repetition |

### Which One Should You Use?

Use `for` when the number of iterations or counter progression is clear.

Use `while` when repetition depends on a condition that may change during execution.

Use `do-while` when the body must execute at least once.

These are practical guidelines, not strict restrictions.

---

# 11. Nested Loops

Now comes the section where pattern printing begins! ⭐🔥

First, let's understand nested loops.

### Definition

A nested loop is a loop placed inside another loop.

Example:

```cpp
for (int i = 1; i <= 3; i++) {

    for (int j = 1; j <= 2; j++) {

        std::cout << "* ";

    }

    std::cout << '\n';

}
```

Output:

```text
* *
* *
* *
```

### Understanding Execution

Outer loop:

```cpp
for (int i = 1; i <= 3; i++)
```

Runs 3 times.

Inner loop:

```cpp
for (int j = 1; j <= 2; j++)
```

Runs completely for every outer-loop iteration.

### Execution Table

| Outer `i` | Inner `j` | Output |
|---:|---:|---|
| 1 | 1 | `*` |
| 1 | 2 | `*` |
| 2 | 1 | `*` |
| 2 | 2 | `*` |
| 3 | 1 | `*` |
| 3 | 2 | `*` |

Total inner-loop executions:

```text
3 × 2 = 6
```

### Important Concept

The inner loop completes all its iterations before the outer loop moves to its next iteration.

This is the foundation of nested-loop reasoning.

---

# 12. Pattern Printing — Build the Logic, Not Just the Pattern!

Yaar, ab dhyaan se! 😂💙

Pattern printing mein sabse common mistake hoti hai directly code likhne ki koshish karna.

Aisa mat karna.

Pehle pattern observe karo.

Then rows identify karo.

Then columns count karo.

Then decide karo ki har row mein kitne characters print hone chahiye.

**Pattern printing is fundamentally a problem of controlling rows, columns and repetition.**

## 12.1 Pattern 1 — Square Pattern

Required output:

```text
* * * *
* * * *
* * * *
* * * *
```

### Step 1 — Observe

Rows = 4.

Columns = 4.

Every row contains four stars.

### Step 2 — Design Logic

Outer loop controls rows.

Inner loop controls columns.

### Step 3 — Code

```cpp
#include <iostream>

int main() {

    for (int i = 1; i <= 4; i++) {

        for (int j = 1; j <= 4; j++) {

            std::cout << "* ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

### How It Works

Outer loop:

```cpp
i = 1, 2, 3, 4
```

Inner loop:

```cpp
j = 1, 2, 3, 4
```

Each outer iteration prints four stars.

Total stars:

```text
4 × 4 = 16
```

Simple! 😎

## 12.2 Pattern 2 — Right-Angled Triangle

Required output:

```text
*
* *
* * *
* * * *
```

### Step 1 — Observe the Pattern

| Row | Number of Stars |
|---:|---:|
| 1 | 1 |
| 2 | 2 |
| 3 | 3 |
| 4 | 4 |

Notice the relationship?

**Number of stars = Row number.**

### Step 2 — Design Logic

Outer loop controls rows.

Inner loop runs from 1 to the current row number.

### Step 3 — Code

```cpp
#include <iostream>

int main() {

    for (int i = 1; i <= 4; i++) {

        for (int j = 1; j <= i; j++) {

            std::cout << "* ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

### Dry Run

| Row `i` | Inner Loop Condition | Stars |
|---:|---|---:|
| 1 | `j <= 1` | 1 |
| 2 | `j <= 2` | 2 |
| 3 | `j <= 3` | 3 |
| 4 | `j <= 4` | 4 |

Total stars:

```text
1 + 2 + 3 + 4 = 10
```

## 12.3 Pattern 3 — Inverted Triangle

Required output:

```text
* * * *
* * *
* *
*
```

### Step 1 — Observe

| Row | Stars |
|---:|---:|
| 1 | 4 |
| 2 | 3 |
| 3 | 2 |
| 4 | 1 |

Relationship:

```text
Stars = Total Rows - Current Row + 1
```

### Step 2 — Code

```cpp
#include <iostream>

int main() {

    int n = 4;

    for (int i = 1; i <= n; i++) {

        for (int j = 1; j <= n - i + 1; j++) {

            std::cout << "* ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

### Dry Run

| Row | Inner Loop Limit | Stars |
|---:|---:|---:|
| 1 | 4 | 4 |
| 2 | 3 | 3 |
| 3 | 2 | 2 |
| 4 | 1 | 1 |

## 12.4 Pattern 4 — Increasing Number Triangle

Required output:

```text
1
1 2
1 2 3
1 2 3 4
```

### Observation

The number printed depends on the inner-loop variable `j`.

### Code

```cpp
#include <iostream>

int main() {

    int n = 4;

    for (int i = 1; i <= n; i++) {

        for (int j = 1; j <= i; j++) {

            std::cout << j << " ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

### Logic

- Outer loop determines the row.
- Inner loop determines the numbers printed.
- `j` starts at 1 and ends at `i`.

## 12.5 Pattern 5 — Repeated Row Number Triangle

Required output:

```text
1
2 2
3 3 3
4 4 4 4
```

### Observation

Unlike the previous pattern, the printed number depends on the row variable `i`.

### Code

```cpp
#include <iostream>

int main() {

    int n = 4;

    for (int i = 1; i <= n; i++) {

        for (int j = 1; j <= i; j++) {

            std::cout << i << " ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

### Important Difference

Previous pattern:

```cpp
std::cout << j;
```

Current pattern:

```cpp
std::cout << i;
```

Small code change, completely different pattern!

## 12.6 Pattern 6 — Pyramid Pattern

Required output:

```text
   *
  * *
 * * *
* * * *
```

Ab ek naya concept introduce hota hai.

We need spaces before stars.

For four rows:

| Row | Leading Spaces | Stars |
|---:|---:|---:|
| 1 | 3 | 1 |
| 2 | 2 | 2 |
| 3 | 1 | 3 |
| 4 | 0 | 4 |

Relationships:

```text
Spaces = n - i

Stars = i
```

### Code

```cpp
#include <iostream>

int main() {

    int n = 4;

    for (int i = 1; i <= n; i++) {

        for (int j = 1; j <= n - i; j++) {

            std::cout << " ";

        }

        for (int k = 1; k <= i; k++) {

            std::cout << "* ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

### Understanding the Logic

For each row:

1. Print the required leading spaces.
2. Print the required stars.
3. Move to the next line.

Notice that we used two inner loops inside one outer loop.

That's how more complex patterns are constructed.

## 12.7 Pattern 7 — Diamond Pattern

Required output:

```text
   *
  * *
 * * *
* * * *
 * * *
  * *
   *
```

This pattern combines an increasing pyramid and a decreasing pyramid.

### Code

```cpp
#include <iostream>

int main() {

    int n = 4;

    // Upper Half
    for (int i = 1; i <= n; i++) {

        for (int j = 1; j <= n - i; j++) {

            std::cout << " ";

        }

        for (int j = 1; j <= i; j++) {

            std::cout << "* ";

        }

        std::cout << '\n';

    }

    // Lower Half
    for (int i = n - 1; i >= 1; i--) {

        for (int j = 1; j <= n - i; j++) {

            std::cout << " ";

        }

        for (int j = 1; j <= i; j++) {

            std::cout << "* ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

### How to Think About It

Don't treat the diamond as one complicated pattern.

Break it into:

- Upper half.
- Lower half.

Solve each part separately.

Then combine them.

This is a general problem-solving technique called **decomposition**.

---

# 13. Loop Control Statements

Sometimes we don't want a loop to continue normally.

For example:

- Stop searching when an element is found.
- Skip invalid records.
- Exit a menu when the user selects Exit.

C++ provides loop-control statements for these situations.

The two important statements are:

1. `break`
2. `continue`

---

# 14. The `break` Statement

### Definition

The `break` statement immediately terminates the nearest enclosing loop or switch statement.

### Example

```cpp
#include <iostream>

int main() {

    for (int i = 1; i <= 10; i++) {

        if (i == 5) {

            break;

        }

        std::cout << i << " ";

    }

    return 0;
}
```

Output:

```text
1 2 3 4
```

### Execution

- `i = 1`: print.
- `i = 2`: print.
- `i = 3`: print.
- `i = 4`: print.
- `i = 5`: condition true.
- `break` executes.
- Loop terminates.

### Practical Use — Searching

```cpp
int target = 7;

for (int i = 1; i <= 10; i++) {

    if (i == target) {

        std::cout << "Found";

        break;

    }

}
```

Once the target is found, further searching is unnecessary in this simple example.

---

# 15. The `continue` Statement

### Definition

The `continue` statement skips the remaining statements in the current loop iteration and proceeds to the next iteration according to the loop's control rules.

### Example

```cpp
#include <iostream>

int main() {

    for (int i = 1; i <= 5; i++) {

        if (i == 3) {

            continue;

        }

        std::cout << i << " ";

    }

    return 0;
}
```

Output:

```text
1 2 4 5
```

### Understanding

When `i = 3`:

1. Condition becomes true.
2. `continue` executes.
3. Remaining body statements are skipped.
4. Loop proceeds to the next iteration.

### Important Difference

| `break` | `continue` |
|---|---|
| Terminates the nearest enclosing loop | Skips current iteration |
| Execution exits the loop | Execution proceeds to another iteration |
| Used for early termination | Used for selective skipping |

### Important Loop-Specific Behaviour

In a `for` loop, `continue` proceeds to the iteration expression and then condition checking.

In a `while` loop, it proceeds to condition checking.

In a `do-while` loop, it proceeds to the condition check.

This distinction is important!

---

# 16. Infinite Loops

Now let's understand something that can become a serious programming problem. 😂

### Definition

An infinite loop is a loop that continues indefinitely because its termination condition is never reached or never becomes false.

Example:

```cpp
while (true) {

    std::cout << "Running...\n";

}
```

This loop continues until an external interruption or another termination mechanism stops execution.

### Another Example — Logical Mistake

```cpp
int i = 1;

while (i <= 5) {

    std::cout << i << '\n';

}
```

What's wrong?

We forgot:

```cpp
i++;
```

The value of `i` never changes.

Condition:

```cpp
i <= 5
```

remains true forever.

### Correct Version

```cpp
int i = 1;

while (i <= 5) {

    std::cout << i << '\n';

    i++;

}
```

### Why Infinite Loops Can Be Dangerous

- Application may stop responding.
- CPU usage may increase.
- Battery consumption may increase.
- Server workers may become unavailable.
- A program may never complete.

### Important Engineering Advice

Always identify the loop's termination mechanism.

Before executing a potentially infinite loop, understand how it will stop.

---

# 17. Loop Tracing — Develop Your Programmer's Brain

Yaar, this is one of the most important skills in the chapter. 🧠

A good programmer should be able to predict how a loop executes.

Let's practise.

### Example 1

```cpp
int i = 1;

while (i <= 3) {

    std::cout << i * 2 << " ";

    i++;

}
```

Trace:

| Iteration | `i` | `i * 2` | Output |
|---|---:|---:|---|
| 1 | 1 | 2 | 2 |
| 2 | 2 | 4 | 4 |
| 3 | 3 | 6 | 6 |

Output:

```text
2 4 6
```

### Example 2

```cpp
for (int i = 10; i >= 2; i -= 2) {

    std::cout << i << " ";

}
```

Values:

```text
10 8 6 4 2
```

### Example 3

```cpp
int i = 1;

do {

    std::cout << i << " ";

    i++;

} while (i < 1);
```

Output:

```text
1
```

Why?

Because the body executes once before the condition is checked.

### Example 4

```cpp
for (int i = 1; i <= 5; i++) {

    if (i == 3) {

        continue;

    }

    std::cout << i << " ";

}
```

Output:

```text
1 2 4 5
```

### Golden Rule for Dry Runs

Whenever you are confused:

1. Write the initial variable values.
2. Evaluate the condition.
3. Execute the body.
4. Apply the update.
5. Repeat until termination.

Don't guess. Trace!

---

# 18. Counter-Controlled vs Sentinel-Controlled Loops

Let's understand two useful iteration patterns.

## 18.1 Counter-Controlled Loop

A counter-controlled loop uses a counter to determine the number of iterations.

Example:

```cpp
for (int i = 1; i <= 10; i++) {

    std::cout << i << '\n';

}
```

The number of iterations is known in advance.

Applications:

- Printing a fixed number of records.
- Processing a known array size.
- Repeating a fixed number of calculations.

## 18.2 Sentinel-Controlled Loop

A sentinel-controlled loop continues until a special value is encountered.

Example:

```cpp
#include <iostream>

int main() {

    int number;

    std::cout << "Enter numbers (-1 to stop): ";

    while (std::cin >> number && number != -1) {

        std::cout << "You entered: "
                  << number << '\n';

    }

    return 0;
}
```

The value `-1` acts as a sentinel.

When the user enters `-1`, the loop terminates.

This example also stops if input fails.

### Comparison

| Counter-Controlled | Sentinel-Controlled |
|---|---|
| Uses a counter | Uses a special stopping value |
| Iteration count often known | Iteration count may be unknown |
| Example: Print 1–100 | Example: Read until -1 |
| Commonly uses `for` | Commonly uses `while` |

---

# 19. Practical Engineering Project — ATM Menu System

Let's combine loops and conditional statements.

### Problem Statement

Develop a simple ATM menu that repeatedly offers:

1. Check Balance.
2. Deposit.
3. Withdraw.
4. Exit.

The menu should continue until the user selects Exit.

### Implementation

```cpp
#include <iostream>

int main() {

    double balance = 10000.0;

    int choice;

    do {

        std::cout << "\n===== ATM MENU =====\n";

        std::cout << "1. Check Balance\n";
        std::cout << "2. Deposit\n";
        std::cout << "3. Withdraw\n";
        std::cout << "4. Exit\n";

        std::cout << "Enter choice: ";

        if (!(std::cin >> choice)) {

            std::cout << "Invalid input\n";

            break;

        }

        switch (choice) {

            case 1:

                std::cout << "Balance: "
                          << balance << '\n';

                break;

            case 2: {

                double amount;

                std::cout << "Enter deposit amount: ";

                if (!(std::cin >> amount)) {

                    std::cout << "Invalid input\n";

                    return 0;

                }

                if (amount <= 0) {

                    std::cout << "Invalid amount\n";

                }
                else {

                    balance += amount;

                    std::cout << "Deposit successful\n";

                }

                break;

            }

            case 3: {

                double amount;

                std::cout << "Enter withdrawal amount: ";

                if (!(std::cin >> amount)) {

                    std::cout << "Invalid input\n";

                    return 0;

                }

                if (amount <= 0) {

                    std::cout << "Invalid amount\n";

                }
                else if (amount > balance) {

                    std::cout << "Insufficient balance\n";

                }
                else {

                    balance -= amount;

                    std::cout << "Withdrawal successful\n";

                }

                break;

            }

            case 4:

                std::cout << "Thank you!\n";

                break;

            default:

                std::cout << "Invalid choice\n";

        }

    } while (choice != 4);

    return 0;
}
```

### What Concepts Did We Use?

| Concept | Application |
|---|---|
| `do-while` | Repeatedly displays the ATM menu |
| `switch` | Handles menu selection |
| `if-else` | Validates transactions |
| `break` | Exits switch or terminates loop |
| Arithmetic operators | Updates balance |
| Input validation | Detects failed input |

### Engineering Review

This is a learning simulation.

A real ATM system requires secure authentication, server-side transaction processing, concurrency control, audit logging and robust recovery mechanisms.

But the decision and repetition logic here gives you a foundation for understanding such workflows.

---

# 20. Industry Reality Check — An Infinite Loop in a Service

Let's simulate a hypothetical software engineering problem. 🏢

### Context

A background service repeatedly checks a queue for new tasks.

A developer writes:

```cpp
while (true) {

    if (queueIsEmpty) {

        continue;

    }

    processTask();

}
```

### What Is the Problem?

When the queue is empty, the loop immediately continues.

There is no delay, blocking operation or waiting mechanism.

The service repeatedly checks the same condition.

This can cause unnecessary CPU usage.

### Root-Cause Investigation

An engineer investigates:

1. Is the loop continuously executing?
2. Is the queue empty?
3. Is the process consuming excessive CPU?
4. Is the thread waiting or continuously polling?
5. Is a blocking queue or notification mechanism available?

### Possible Solution Design

For a real task-processing service, consider:

- Blocking queue operations.
- Condition variables.
- Event notifications.
- Appropriate scheduling.
- Controlled polling intervals when necessary.

A simple educational demonstration:

```cpp
#include <iostream>
#include <thread>
#include <chrono>

int main() {

    bool taskAvailable = false;

    while (!taskAvailable) {

        std::cout << "Waiting for task...\n";

        std::this_thread::sleep_for(
            std::chrono::seconds(1)
        );

        // Simulated task arrival
        taskAvailable = true;

    }

    std::cout << "Processing task...\n";

    return 0;
}
```

This example requires linking with the standard threading support of the platform where applicable.

### Trade-Off

Adding a sleep reduces busy polling but introduces response latency.

Blocking queues or event-driven mechanisms are generally more suitable for production task-processing systems.

**Industry Lesson:** Writing a loop is easy. Designing its execution, termination and resource behaviour is the real engineering challenge.

---

# 21. Time Complexity Introduction — How Expensive Is a Loop?

A small introduction to algorithm analysis! 📈

Imagine:

```cpp
for (int i = 0; i < n; i++) {

    std::cout << i << '\n';

}
```

If `n = 10`, the loop runs 10 times.

If `n = 1000`, it runs 1000 times.

The number of iterations grows linearly with `n`.

This is commonly described as:

```text
O(n)
```

Now consider nested loops:

```cpp
for (int i = 0; i < n; i++) {

    for (int j = 0; j < n; j++) {

        std::cout << "*";

    }

}
```

The inner loop runs `n` times for each of the `n` outer iterations.

Total iterations:

```text
n × n = n²
```

Time complexity:

```text
O(n²)
```

### Comparison

| Loop Structure | Approximate Complexity |
|---|---|
| One loop running `n` times | O(n) |
| Two nested loops each running `n` times | O(n²) |
| Three nested loops each running `n` times | O(n³) |

These are introductory estimates. Actual complexity depends on the loop bounds and work performed inside the loop.

### Why Does This Matter?

A program that works for 10 records may become slow for 1 million records.

Understanding iteration counts is the first step toward algorithm analysis.

We'll explore this deeply in DSA.

---

# 22. Practical Laboratory — Build Your Loop Skills

Ab actual practice time! 😂💙

For every problem:

1. Understand the expected output.
2. Identify the loop type.
3. Determine the initial value.
4. Define the condition.
5. Identify the update.
6. Dry-run your logic.
7. Write and test the code.

## Lab 01 — Print 1 to 100

Use a `for` loop.

## Lab 02 — Print 100 to 1

Use a decrementing loop.

## Lab 03 — Even Numbers

Print all even numbers between 1 and 100.

Hint: Increment by 2 or use `%`.

## Lab 04 — Odd Numbers

Print all odd numbers between 1 and 100.

## Lab 05 — Sum of First N Natural Numbers

Input:

```text
5
```

Output:

```text
15
```

Because:

```text
1 + 2 + 3 + 4 + 5 = 15
```

## Lab 06 — Multiplication Table

Input:

```text
5
```

Output:

```text
5 x 1 = 5
5 x 2 = 10
5 x 3 = 15
...
5 x 10 = 50
```

## Lab 07 — Factorial

Input:

```text
5
```

Output:

```text
120
```

Because:

```text
5! = 5 × 4 × 3 × 2 × 1
```

Use an integer type capable of representing your tested range and consider overflow.

## Lab 08 — Reverse a Number

Input:

```text
12345
```

Output:

```text
54321
```

Hint:

```cpp
digit = number % 10;

number = number / 10;
```

## Lab 09 — Count Digits

Input:

```text
123456
```

Output:

```text
6
```

Consider how you want to handle zero and negative input.

## Lab 10 — Sum of Digits

Input:

```text
1234
```

Output:

```text
10
```

Because:

```text
1 + 2 + 3 + 4 = 10
```

## Lab 11 — Prime Number Check

Input:

```text
7
```

Output:

```text
Prime
```

Try optimising the divisor search instead of checking every number up to `n - 1`.

## Lab 12 — Fibonacci Series

For `n = 7`:

```text
0 1 1 2 3 5 8
```

Use iterative logic.

## Lab 13 — Pattern Printing

Print:

```text
*
* *
* * *
* * * *
* * * * *
```

## Lab 14 — Inverted Pattern

Print:

```text
* * * * *
* * * *
* * *
* *
*
```

## Lab 15 — Pyramid Pattern

Print:

```text
    *
   * *
  * * *
 * * * *
* * * * *
```

## Lab 16 — Number Pattern

Print:

```text
1
1 2
1 2 3
1 2 3 4
1 2 3 4 5
```

## Lab 17 — Menu-Driven Calculator

Use `do-while` and `switch`.

Continue until the user selects Exit.

## Lab 18 — ATM Simulation

Implement:

- Balance checking.
- Deposit.
- Withdrawal.
- Exit.

## Lab 19 — Nested Loop Matrix

Print a 3 × 3 matrix of stars.

## Lab 20 — Loop Debugging

Find the mistakes:

```cpp
int i = 1;

while (i <= 5) {

    std::cout << i;

}
```

And:

```cpp
for (int i = 10; i >= 1; i++) {

    std::cout << i;

}
```

Explain why each program behaves incorrectly.

---

# 23. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define loop.
2. What is iteration?
3. Why are loops required?
4. Explain the `while` loop.
5. Explain the `do-while` loop.
6. Explain the `for` loop.
7. Differentiate entry-controlled and exit-controlled loops.
8. What is a nested loop?
9. Define infinite loop.
10. What is the purpose of `break`?
11. What is the purpose of `continue`?
12. Differentiate `while` and `do-while`.
13. Differentiate `while` and `for`.
14. What is loop tracing?
15. Define counter-controlled loop.
16. Define sentinel-controlled loop.

## Important Long Questions

1. Explain different looping statements in C++ with examples.
2. Explain `while`, `do-while` and `for` loops.
3. Differentiate entry-controlled and exit-controlled loops.
4. Explain nested loops with a suitable example.
5. Explain `break` and `continue` statements.
6. Explain infinite loops and their causes.
7. Explain pattern printing using nested loops.
8. Discuss the applications of loops in programming.

## Important Programming Questions

- Print natural numbers from 1 to N.
- Calculate sum of natural numbers.
- Generate multiplication table.
- Find factorial of a number.
- Reverse a number.
- Count digits.
- Check prime number.
- Generate Fibonacci series.
- Print star patterns.
- Print number patterns.
- Implement a menu-driven calculator.

---

# 24. GATE-Oriented Conceptual Questions 🧠

### Q1. Which loop executes at least once?

**Answer:** `do-while`.

### Q2. Which loops are entry-controlled?

**Answer:** `for` and `while`.

### Q3. What happens if the loop condition is initially false in a while loop?

**Answer:** The body executes zero times.

### Q4. What is one iteration?

**Answer:** One complete execution of the loop body.

### Q5. What happens when `break` executes inside a nested loop?

**Answer:** It terminates the nearest enclosing loop.

### Q6. What happens when `continue` executes in a for loop?

**Answer:** It skips the remaining body statements and proceeds to the iteration expression, then condition checking.

### Q7. What is the total number of inner-loop executions?

```cpp
for (int i = 0; i < 5; i++) {

    for (int j = 0; j < 3; j++) {

        // Statement

    }

}
```

**Answer:**

```text
5 × 3 = 15
```

### Q8. What is the complexity of two nested loops, each running N times?

**Answer:** O(N²).

### Q9. What causes an infinite loop?

**Answer:** A condition that never becomes false or an incorrect termination mechanism.

### Q10. Can a for loop omit its initialization, condition or update expression?

**Answer:** Yes. All three expressions can be omitted, but the loop may become infinite unless another termination mechanism exists.

---

# 25. Interview Questions 💼

**Q1. What is a loop?**

A loop repeatedly executes statements while its continuation condition is satisfied.

**Q2. Difference between while and do-while?**

`while` checks before execution, whereas `do-while` checks after execution.

**Q3. Difference between for and while?**

`for` groups initialization, condition and update in one header. `while` generally keeps initialization and update separate.

**Q4. What is a nested loop?**

A loop inside another loop.

**Q5. What is an infinite loop?**

A loop that continues indefinitely because its termination condition is never reached or becomes false.

**Q6. Difference between break and continue?**

`break` exits the nearest enclosing loop; `continue` skips the current iteration.

**Q7. What is the time complexity of a single loop running N times?**

Usually O(N), assuming constant work per iteration.

**Q8. What is the complexity of two nested N-iteration loops?**

O(N²), assuming both loop bounds are N.

**Q9. How do you debug an infinite loop?**

Inspect the condition, initial value, update expression and all control-flow paths that may skip updates.

**Q10. How do nested loops help in pattern printing?**

The outer loop controls rows, while inner loops control the content printed within each row.

---

# 🏆 26. Chapter Completion Checklist

Before moving to Chapter 09, verify that you can:

- [ ] Define loops and iteration.
- [ ] Explain the need for loops.
- [ ] Implement a while loop.
- [ ] Implement a do-while loop.
- [ ] Implement a for loop.
- [ ] Differentiate entry-controlled and exit-controlled loops.
- [ ] Trace loop execution manually.
- [ ] Use nested loops.
- [ ] Print square patterns.
- [ ] Print triangle patterns.
- [ ] Print inverted patterns.
- [ ] Print number patterns.
- [ ] Print pyramid patterns.
- [ ] Use break.
- [ ] Use continue.
- [ ] Identify infinite loops.
- [ ] Implement counter-controlled loops.
- [ ] Implement sentinel-controlled loops.
- [ ] Build an ATM menu.
- [ ] Understand basic loop complexity.
- [ ] Solve number-based loop problems.

---

# ❤️ 27. Final Takeaway — You Are Learning to Think in Repetition!

Yaar, aaj ka chapter tumhari programming journey ka important milestone hai. 😭💙

Ab tum computer ko ek kaam baar-baar karwa sakte ho without writing repeated statements.

Tum samajh sakte ho:

- Loop kab start hota hai.
- Condition kab check hoti hai.
- Variable kaise update hota hai.
- Loop kab terminate hota hai.
- Nested loops kaise execute hote hain.
- Pattern ke rows aur columns kaise control hote hain.
- Infinite loops kaise create hote hain.
- Iterations performance ko kaise affect karti hain.

Aur ek baat especially yaad rakhna:

**Pattern printing is not about memorising patterns. It is about understanding the relationship between rows, columns and repetition.**

Jab bhi koi pattern dekho, usko chhote questions mein break karo:

1. Kitni rows hain?
2. Har row mein kitne elements hain?
3. Spaces kitni hain?
4. Numbers kaise change ho rahe hain?
5. Kaunsa loop kis responsibility ko handle karega?

Bas! Logic build hona start ho jayega. ⭐

### Engineering Principle

> **A good programmer does not repeat instructions manually. A good programmer identifies repetition and designs a controlled process to automate it.**

Keep practising. Compiler errors se darna nahi. Dry run karna. Output predict karna. Aur har pattern ko khud derive karna. ❤️

---

# 🚀 NEXT CHAPTER

# Chapter 09 — Functions, Parameters & Return Values

Next chapter mein hum seekhenge ki large programs ko smaller, reusable components mein kaise divide karte hain.

Topics:

- What are functions?
- Why functions are required.
- Function declaration.
- Function definition.
- Function calling.
- Parameters and arguments.
- Return values.
- Void functions.
- Call by value.
- Function overloading introduction.
- Scope and local variables.
- Modular programming.
- Practical reusable components.

Aur hum ek important engineering question answer karenge:

**Jab program 1,000 lines ka ho jaye, toh usko maintainable aur understandable kaise banaya jata hai?** 🧠

See you in Chapter 09, engineer! 💻🔥
