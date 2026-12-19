# 😂 Chapter 08 — Loops, Nested Loops & Loop Control

### ☕ Java Programming Internship — Day 08

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Teach Java to repeat tasks intelligently.

---

# 🎬 1. Welcome to Internship Day 08!

Imagine tum ek school management software bana rahe ho.

Your senior developer gives you a task:

> "Print the names of 100 students."

You open your laptop and start writing:

```java
System.out.println("Student 1");
System.out.println("Student 2");
System.out.println("Student 3");
System.out.println("Student 4");
```

After 10 minutes...

```text
Student 1
Student 2
Student 3
...
```

Senior developer comes to your desk.

**Senior:** How many students have you printed?

**You:** Sir, 25. 😭

**Senior:** How many lines of code?

**You:** 25 print statements.

**Senior:** What if there are 10,000 students?

**You:** Sir, main resignation de deta hoon. 😂

**Senior:** NO! Learn loops.

And that's today's topic.

## 🎯 Learning Objectives

By the end of this chapter, you will understand:

1. What loops are and why we need them.
2. Entry-controlled and exit-controlled loops.
3. `while` loop.
4. `do-while` loop.
5. `for` loop.
6. Nested loops.
7. Infinite loops.
8. `break` and `continue`.
9. Loop control and execution flow.
10. Pattern printing.
11. Loop debugging and testing.
12. Practical Student Attendance Processing System.

---

# 🧸 2. What Is a Loop?

Let's understand with a simple example.

Imagine your teacher tells you:

"Write I LOVE JAVA 5 times."

You write:

```text
I LOVE JAVA
I LOVE JAVA
I LOVE JAVA
I LOVE JAVA
I LOVE JAVA
```

You repeated the same task five times.

Programming mein bhi jab humein kisi instruction ko repeatedly execute karna hota hai, we use loops.

### Definition

A loop is a control structure that repeatedly executes a block of statements as long as a specified condition is satisfied.

Simple language:

**Ek condition check karo → Code execute karo → Phir condition check karo → Repeat karo.**

### Why Do We Need Loops?

Without loops:

```java
System.out.println("Hello");
System.out.println("Hello");
System.out.println("Hello");
System.out.println("Hello");
System.out.println("Hello");
```

With a loop:

```java
for (int i = 1; i <= 5; i++) {

    System.out.println("Hello");

}
```

Output:

```text
Hello
Hello
Hello
Hello
Hello
```

Same output, much cleaner code!

### Applications of Loops

Loops are used in:

- Processing student records.
- Reading files.
- Searching arrays.
- Displaying menus.
- Processing database records.
- Running background tasks.
- Game development.
- Android applications.
- Network communication.
- Data processing.

### 🧠 Engineering Concept

Loops reduce code duplication and help automate repetitive operations.

However, loops must be designed carefully. An incorrect loop condition can cause infinite execution or incorrect results.

---

# 🔄 3. Types of Loops in Java

Java provides three fundamental looping statements:

| Loop | Description |
|---|---|
| `while` | Repeats while a condition is true |
| `do-while` | Executes once before checking the condition |
| `for` | Combines initialization, condition and update |

There are also nested loops and enhanced for loops, which we will learn later.

## Classification Based on Condition Checking

### 1. Entry-Controlled Loop

The condition is checked before executing the loop body.

Examples:

- `while`
- `for`

If the condition is false initially, the body does not execute.

### 2. Exit-Controlled Loop

The condition is checked after executing the loop body.

Example:

- `do-while`

The loop body executes at least once.

### Comparison

| Feature | Entry-Controlled | Exit-Controlled |
|---|---|---|
| Condition checking | Before body | After body |
| Minimum executions | Zero | One |
| Java examples | for, while | do-while |

Remember this distinction. It is important for AKTU examinations.

---

# 🚦 4. while Loop — Repeat Until the Condition Becomes False

Imagine you are eating chocolates. 🍫

Your mother says:

"Keep eating while chocolates are available."

You check:

- Chocolate available? Eat.
- Chocolate available? Eat.
- Chocolate available? Eat.
- No chocolate? Stop.

This is how a `while` loop works.

## Definition

The while loop repeatedly executes a block of statements as long as its condition evaluates to true.

### Syntax

```java
initialization;

while (condition) {

    // Statements

    update;

}
```

### Flowchart

```text
          START
            |
            ▼
       Initialization
            |
            ▼
       Check Condition
            |
       ┌────┴────┐
       |         |
      TRUE      FALSE
       |         |
       ▼         |
   Execute Body  |
       |         |
       ▼         |
     Update      |
       |         |
       └────┐    |
            |    |
            ▼    ▼
       Check     END
       Again
```

### Example 1 — Print Numbers 1 to 5

```java
public class Main {

    public static void main(String[] args) {

        int i = 1;

        while (i <= 5) {

            System.out.println(i);

            i++;

        }

    }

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

### Let's Understand Every Line

```java
int i = 1;
```

We create a variable `i`.

It stores the current number.

```java
while (i <= 5)
```

Java checks whether `i` is less than or equal to 5.

```java
System.out.println(i);
```

Prints the current value.

```java
i++;
```

Increases the value of `i` by 1.

### Dry Run

Dry run means manually tracking how a program executes.

| Iteration | i | Condition `i <= 5` | Output | Updated i |
|---|---:|---|---:|---:|
| 1 | 1 | true | 1 | 2 |
| 2 | 2 | true | 2 | 3 |
| 3 | 3 | true | 3 | 4 |
| 4 | 4 | true | 4 | 5 |
| 5 | 5 | true | 5 | 6 |
| 6 | 6 | false | No output | Stop |

Notice:

When `i` becomes 6, the condition becomes false.

Java exits the loop.

### Example 2 — Print Even Numbers

```java
public class Main {

    public static void main(String[] args) {

        int i = 2;

        while (i <= 10) {

            System.out.println(i);

            i += 2;

        }

    }

}
```

Output:

```text
2
4
6
8
10
```

### Example 3 — Sum of First 5 Natural Numbers

We want:

```text
1 + 2 + 3 + 4 + 5 = 15
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        int i = 1;

        int sum = 0;

        while (i <= 5) {

            sum = sum + i;

            i++;

        }

        System.out.println("Sum = " + sum);

    }

}
```

Output:

```text
Sum = 15
```

### Dry Run

| Iteration | i | sum before | sum after |
|---|---:|---:|---:|
| 1 | 1 | 0 | 1 |
| 2 | 2 | 1 | 3 |
| 3 | 3 | 3 | 6 |
| 4 | 4 | 6 | 10 |
| 5 | 5 | 10 | 15 |

### When Should You Use while?

Use `while` when the number of repetitions is not necessarily known in advance.

Examples:

- Repeat until the user enters a valid password.
- Continue while a device is connected.
- Process input until a special value is received.
- Keep running a game while the player is active.

---

# 🔁 5. do-while Loop — Execute At Least Once!

Imagine a restaurant.

You enter the restaurant and see the menu.

Even if you don't want to order anything, the waiter shows you the menu at least once.

That is the idea behind `do-while`.

## Definition

The do-while loop executes its body first and checks the condition afterward.

Therefore, its body executes at least once.

### Syntax

```java
do {

    // Statements

} while (condition);
```

⚠️ Notice the semicolon after the while condition.

### Flowchart

```text
           START
             |
             ▼
         Execute Body
             |
             ▼
       Check Condition
             |
        ┌────┴────┐
        |         |
       TRUE      FALSE
        |         |
        ▼         ▼
    Repeat      END
        |
        └───► Execute Body
```

### Example 1 — Print Numbers 1 to 5

```java
public class Main {

    public static void main(String[] args) {

        int i = 1;

        do {

            System.out.println(i);

            i++;

        } while (i <= 5);

    }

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

### Example 2 — Condition Is Initially False

This is where do-while becomes interesting.

```java
public class Main {

    public static void main(String[] args) {

        int i = 10;

        do {

            System.out.println("Hello Java");

            i++;

        } while (i <= 5);

    }

}
```

Output:

```text
Hello Java
```

Why?

Because Java executes the body first.

Only afterward does it check:

```java
10 <= 5
```

Result: false.

Therefore, the loop stops.

### Compare while and do-while

```java
int i = 10;

while (i <= 5) {

    System.out.println("Hello");

}
```

Output:

```text
```

Nothing is printed.

But:

```java
int i = 10;

do {

    System.out.println("Hello");

} while (i <= 5);
```

Output:

```text
Hello
```

### Practical Example — Menu System

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int choice;

        do {

            System.out.println("\n===== MENU =====");

            System.out.println("1. View Profile");

            System.out.println("2. Settings");

            System.out.println("3. Exit");

            System.out.print("Enter choice: ");

            choice = sc.nextInt();

            switch (choice) {

                case 1:
                    System.out.println("Opening Profile...");
                    break;

                case 2:
                    System.out.println("Opening Settings...");
                    break;

                case 3:
                    System.out.println("Exiting...");
                    break;

                default:
                    System.out.println("Invalid Choice!");

            }

        } while (choice != 3);

        sc.close();

    }

}
```

The menu appears at least once.

It continues appearing until the user selects option 3.

### When Should You Use do-while?

- Menu-driven programs.
- Asking for input at least once.
- Retry operations.
- Interactive programs where an initial action must happen before checking whether to continue.

---

# ⚙️ 6. for Loop — The Most Common Counting Loop

Imagine your teacher asks you to write numbers from 1 to 100.

You already know:

- Start from 1.
- Stop at 100.
- Increase by 1 each time.

A `for` loop puts all three instructions together.

## Definition

The for loop is an entry-controlled looping statement that combines initialization, condition checking and updating in a single statement.

### Syntax

```java
for (initialization; condition; update) {

    // Loop body

}
```

There are three important parts.

| Component | Purpose |
|---|---|
| Initialization | Initializes loop variable |
| Condition | Determines whether loop continues |
| Update | Changes loop variable |

### Example — Print Numbers 1 to 5

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 5; i++) {

            System.out.println(i);

        }

    }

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

### Understand the Execution Order

```java
for (int i = 1; i <= 5; i++)
```

Execution:

1. `int i = 1` → Initialization.
2. `i <= 5` → Condition check.
3. Execute loop body.
4. `i++` → Update.
5. Check condition again.
6. Repeat until condition becomes false.

Important:

Initialization happens only once.

Condition checking happens before every iteration.

Update happens after each completed iteration, unless control is changed using `break`, `continue` or another transfer statement.

### Dry Run

| Iteration | i | Condition | Output | Update |
|---|---:|---|---:|---|
| 1 | 1 | true | 1 | 2 |
| 2 | 2 | true | 2 | 3 |
| 3 | 3 | true | 3 | 4 |
| 4 | 4 | true | 4 | 5 |
| 5 | 5 | true | 5 | 6 |
| 6 | 6 | false | Stop | — |

### Example 2 — Print Numbers in Reverse

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 5; i >= 1; i--) {

            System.out.println(i);

        }

    }

}
```

Output:

```text
5
4
3
2
1
```

### Example 3 — Multiplication Table

```java
public class Main {

    public static void main(String[] args) {

        int number = 5;

        for (int i = 1; i <= 10; i++) {

            System.out.println(number + " x " + i + " = " + (number * i));

        }

    }

}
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

### Example 4 — Factorial of a Number

Factorial means multiplying all positive integers from 1 to a given number.

For example:

```text
5! = 5 × 4 × 3 × 2 × 1

5! = 120
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        int number = 5;

        long factorial = 1;

        for (int i = 1; i <= number; i++) {

            factorial = factorial * i;

        }

        System.out.println("Factorial = " + factorial);

    }

}
```

Output:

```text
Factorial = 120
```

### Dry Run

| i | factorial before | factorial after |
|---:|---:|---:|
| 1 | 1 | 1 |
| 2 | 1 | 2 |
| 3 | 2 | 6 |
| 4 | 6 | 24 |
| 5 | 24 | 120 |

### When Should You Use for?

Use `for` when the number of iterations is known or can be determined easily.

Examples:

- Print numbers 1 to 100.
- Process an array.
- Calculate factorial.
- Generate multiplication tables.
- Repeat a task a fixed number of times.

---

# 🧠 7. Difference Between for, while and do-while

This comparison is important for AKTU examinations and interviews.

| Feature | for | while | do-while |
|---|---|---|---|
| Type | Entry-controlled | Entry-controlled | Exit-controlled |
| Condition checked | Before body | Before body | After body |
| Minimum execution | 0 | 0 | 1 |
| Initialization | Usually in header | Usually before loop | Usually before loop |
| Update | Usually in header | Usually inside body | Usually inside body |
| Best use | Known repetitions | Condition-based repetition | Must execute at least once |

### Remember This Trick

- `for` = Fixed repetitions.
- `while` = Repeat while condition is true.
- `do-while` = Do first, check later.

---

# 🪆 8. Nested Loops — Loop Inside Another Loop

Now comes one of the most interesting concepts.

Imagine a classroom.

There are:

- 3 rows.
- 4 students in each row.

You want to print the position of every student.

One loop can handle rows.

Another loop can handle students in each row.

This is called a nested loop.

## Definition

A nested loop is a loop placed inside another loop.

### Syntax

```java
for (initialization1; condition1; update1) {

    for (initialization2; condition2; update2) {

        // Inner loop body

    }

}
```

### Example — Nested for Loop

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 3; i++) {

            for (int j = 1; j <= 4; j++) {

                System.out.println("Row: " + i + ", Student: " + j);

            }

        }

    }

}
```

Output:

```text
Row: 1, Student: 1
Row: 1, Student: 2
Row: 1, Student: 3
Row: 1, Student: 4
Row: 2, Student: 1
Row: 2, Student: 2
Row: 2, Student: 3
Row: 2, Student: 4
Row: 3, Student: 1
Row: 3, Student: 2
Row: 3, Student: 3
Row: 3, Student: 4
```

### How Does It Work?

The outer loop starts.

```java
for (int i = 1; i <= 3; i++)
```

For every outer-loop iteration, the inner loop runs completely.

```java
for (int j = 1; j <= 4; j++)
```

### Dry Run

| Outer i | Inner j | Output |
|---:|---:|---|
| 1 | 1 | Row 1, Student 1 |
| 1 | 2 | Row 1, Student 2 |
| 1 | 3 | Row 1, Student 3 |
| 1 | 4 | Row 1, Student 4 |
| 2 | 1 | Row 2, Student 1 |
| 2 | 2 | Row 2, Student 2 |
| 2 | 3 | Row 2, Student 3 |
| 2 | 4 | Row 2, Student 4 |
| 3 | 1 | Row 3, Student 1 |
| 3 | 2 | Row 3, Student 2 |
| 3 | 3 | Row 3, Student 3 |
| 3 | 4 | Row 3, Student 4 |

Total executions of the inner body:

```text
3 × 4 = 12
```

### Important Concept

If the outer loop runs 3 times and the inner loop runs 4 times for every outer iteration:

Total inner-body executions = 3 × 4 = 12.

This multiplication principle is extremely useful when understanding nested loops.

---

# ⭐ 9. Pattern Printing Using Nested Loops

Now let's build something fun!

Pattern printing helps develop your programming logic.

Your mission: make Java print shapes using symbols.

## Pattern 1 — Square Pattern

Expected output:

```text
* * * *
* * * *
* * * *
* * * *
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 4; i++) {

            for (int j = 1; j <= 4; j++) {

                System.out.print("* ");

            }

            System.out.println();

        }

    }

}
```

### Understand the Logic

Outer loop controls rows.

Inner loop controls columns.

```java
System.out.print("* ");
```

Prints symbols on the same line.

```java
System.out.println();
```

Moves to the next line after completing a row.

### Pattern 2 — Right-Angled Triangle

Expected output:

```text
*
* *
* * *
* * * *
* * * * *
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 5; i++) {

            for (int j = 1; j <= i; j++) {

                System.out.print("* ");

            }

            System.out.println();

        }

    }

}
```

### Why Does It Work?

Look carefully:

| Row i | Inner loop condition | Number of stars |
|---:|---|---:|
| 1 | `j <= 1` | 1 |
| 2 | `j <= 2` | 2 |
| 3 | `j <= 3` | 3 |
| 4 | `j <= 4` | 4 |
| 5 | `j <= 5` | 5 |

The number of stars increases with every row.

### Pattern 3 — Inverted Triangle

Expected output:

```text
* * * * *
* * * *
* * *
* *
*
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 5; i >= 1; i--) {

            for (int j = 1; j <= i; j++) {

                System.out.print("* ");

            }

            System.out.println();

        }

    }

}
```

### Pattern 4 — Number Triangle

Expected output:

```text
1
1 2
1 2 3
1 2 3 4
1 2 3 4 5
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 5; i++) {

            for (int j = 1; j <= i; j++) {

                System.out.print(j + " ");

            }

            System.out.println();

        }

    }

}
```

### Pattern 5 — Repeated Row Number

Expected output:

```text
1
2 2
3 3 3
4 4 4 4
5 5 5 5 5
```

Program:

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 5; i++) {

            for (int j = 1; j <= i; j++) {

                System.out.print(i + " ");

            }

            System.out.println();

        }

    }

}
```

### Pattern Printing Strategy

Whenever you see a pattern:

1. Count the rows.
2. Observe how many columns or symbols appear in each row.
3. Identify the outer-loop variable.
4. Identify the inner-loop variable.
5. Determine the inner-loop condition.
6. Decide whether to print with `print()` or `println()`.
7. Dry-run the first two rows manually.

**Don't memorize patterns. Understand how rows and columns are generated.**

---

# 🔁 10. Infinite Loops — When Java Never Stops!

Imagine you tell Java:

"Keep printing Hello forever."

Java says:

"Okay boss!" 😂

And your terminal becomes:

```text
Hello
Hello
Hello
Hello
Hello
Hello
...
```

This is an infinite loop.

## Definition

An infinite loop is a loop whose termination condition never becomes false, so the loop continues indefinitely unless interrupted externally or by a control statement.

### Example 1 — Infinite while Loop

```java
public class Main {

    public static void main(String[] args) {

        while (true) {

            System.out.println("Hello Java");

        }

    }

}
```

The condition is always true.

Therefore, the loop never terminates normally.

### Example 2 — Infinite for Loop

```java
public class Main {

    public static void main(String[] args) {

        for (;;) {

            System.out.println("Running...");

        }

    }

}
```

All three expressions in the `for` header are optional.

When the condition is omitted, it behaves as if the condition is always true.

### Example 3 — Accidental Infinite Loop

```java
int i = 1;

while (i <= 5) {

    System.out.println(i);

}
```

Problem?

We forgot:

```java
i++;
```

Therefore, `i` remains 1 forever.

The condition remains true.

### Correct Version

```java
int i = 1;

while (i <= 5) {

    System.out.println(i);

    i++;

}
```

### When Are Infinite Loops Useful?

They are not always bugs.

Intentional infinite loops are used in:

- Event-processing systems.
- Server applications.
- Game loops.
- Embedded systems.
- Background services.

However, they need a proper termination or shutdown mechanism.

### ⚠️ Professional Warning

An uncontrolled infinite loop can consume CPU resources and make an application unresponsive.

Always understand how and when your loop terminates.

---

# 🛑 11. break Statement — Stop the Loop Immediately

Imagine you are searching for a particular student in a classroom.

You check students one by one.

The moment you find the student, you stop searching.

That is what `break` does.

### Definition

The break statement terminates the nearest enclosing loop or switch statement immediately.

### Example

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 10; i++) {

            if (i == 5) {

                break;

            }

            System.out.println(i);

        }

    }

}
```

Output:

```text
1
2
3
4
```

When `i` becomes 5, the loop terminates.

### Example — Search a Number

```java
public class Main {

    public static void main(String[] args) {

        int target = 7;

        for (int i = 1; i <= 10; i++) {

            if (i == target) {

                System.out.println("Number Found!");

                break;

            }

        }

    }

}
```

Output:

```text
Number Found!
```

### break in Nested Loops

An ordinary `break` exits only the nearest enclosing loop.

Example:

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 3; i++) {

            for (int j = 1; j <= 3; j++) {

                if (j == 2) {

                    break;

                }

                System.out.println(i + " " + j);

            }

        }

    }

}
```

Output:

```text
1 1
2 1
3 1
```

The inner loop stops when `j == 2`.

The outer loop continues.

### Advanced: Labeled break

Java supports labeled break statements for exiting an outer loop.

```java
public class Main {

    public static void main(String[] args) {

        outer:

        for (int i = 1; i <= 3; i++) {

            for (int j = 1; j <= 3; j++) {

                if (i == 2 && j == 2) {

                    break outer;

                }

                System.out.println(i + " " + j);

            }

        }

    }

}
```

Output:

```text
1 1
1 2
1 3
2 1
```

When Java executes `break outer`, it exits the entire labeled outer loop.

---

# ⏭️ 12. continue Statement — Skip the Current Iteration

Imagine a teacher is checking attendance.

Students 1 to 10 are present, but student 5 is absent.

The teacher skips student 5 and continues checking the remaining students.

That's `continue`.

### Definition

The continue statement skips the remaining statements in the current loop iteration and proceeds to the next iteration.

### Example — Skip Number 5

```java
public class Main {

    public static void main(String[] args) {

        for (int i = 1; i <= 10; i++) {

            if (i == 5) {

                continue;

            }

            System.out.println(i);

        }

    }

}
```

Output:

```text
1
2
3
4
6
7
8
9
10
```

Number 5 is skipped.

The loop continues.

### continue in a while Loop

```java
public class Main {

    public static void main(String[] args) {

        int i = 0;

        while (i < 5) {

            i++;

            if (i == 3) {

                continue;

            }

            System.out.println(i);

        }

    }

}
```

Output:

```text
1
2
4
5
```

Notice that we update `i` before `continue`.

If we had placed `i++` after the `if` block, the loop could become infinite when `i == 3`.

### Important Difference

In a traditional `for` loop, `continue` transfers control to the update expression and then the condition check.

In a `while` loop, control returns directly to the condition check.

In a `do-while` loop, control transfers to the condition check.

This difference matters when writing correct loop logic.

---

# 🧩 13. Enhanced for Loop — The Cleaner Way to Process Arrays

Java also provides an enhanced for loop, commonly called the for-each loop.

Imagine you have a list of student names.

You want to print every name.

Traditional approach:

```java
String[] students = {"Aman", "Rahul", "Sneha"};

for (int i = 0; i < students.length; i++) {

    System.out.println(students[i]);

}
```

Enhanced for loop:

```java
String[] students = {"Aman", "Rahul", "Sneha"};

for (String student : students) {

    System.out.println(student);

}
```

Output:

```text
Aman
Rahul
Sneha
```

### Syntax

```java
for (dataType variable : arrayOrIterable) {

    // Statements

}
```

### How Does It Work?

Java takes elements one by one from the array or iterable collection and assigns each element to the loop variable.

### Comparison

| Traditional for | Enhanced for |
|---|---|
| Uses index | Directly accesses each element |
| More control over index | Simpler iteration |
| Can access selected positions | Processes elements sequentially |
| Useful for index-based operations | Useful for reading elements |

### Important Limitation

Enhanced for is not the best choice when you need to:

- Access an element by a particular index.
- Skip directly to a specific index.
- Modify array elements through their positions.
- Perform complex index-dependent operations.

Also, assigning a new value to the loop variable does not replace the corresponding array element.

Example:

```java
int[] numbers = {10, 20, 30};

for (int number : numbers) {

    number = 0;

}

System.out.println(numbers[0]);
```

Output:

```text
10
```

The array remains unchanged because `number` is a separate local variable holding the current element value.

---

# 🧠 14. Nested Loop Complexity — Engineering Perspective

Now let's think like software engineers.

Consider:

```java
for (int i = 0; i < 5; i++) {

    for (int j = 0; j < 5; j++) {

        System.out.println(i + " " + j);

    }

}
```

Outer loop executes 5 times.

Inner loop executes 5 times for each outer iteration.

Total executions:

```text
5 × 5 = 25
```

Now consider:

```java
for (int i = 0; i < n; i++) {

    for (int j = 0; j < n; j++) {

        System.out.println(i + " " + j);

    }

}
```

Total executions:

```text
n × n = n²
```

Time complexity:

```text
O(n²)
```

### What Is Time Complexity?

Time complexity describes how the amount of work performed by an algorithm grows as input size increases.

For example:

| Input Size n | n² Operations |
|---:|---:|
| 10 | 100 |
| 100 | 10,000 |
| 1,000 | 1,000,000 |
| 10,000 | 100,000,000 |

See the difference?

A small increase in input size can create a very large increase in work for quadratic algorithms.

### Important Engineering Lesson

Nested loops are not automatically bad.

They are useful for:

- Matrix processing.
- Comparing pairs of elements.
- Pattern printing.
- Grid-based applications.

But when input sizes become large, analyze their performance carefully.

---

# 🏢 15. Industry Reality Check — Hypothetical Production Incident

## Scenario: Student Attendance Processing System Becomes Unresponsive

Imagine your company develops a school management application.

Every morning, the application processes attendance records.

One day, the application becomes unresponsive during attendance processing.

Your senior developer assigns you to investigate.

### Step 1 — Understand the Problem

The application should process every student record exactly once.

But the processing function never finishes.

### Step 2 — Examine the Code

```java
int student = 1;

while (student <= 100) {

    System.out.println("Processing Student " + student);

}
```

### Step 3 — Find the Root Cause

The loop variable is never updated.

```java
student = 1;
```

It remains 1.

Therefore:

```java
student <= 100
```

always evaluates to true.

The loop never terminates normally.

### Step 4 — Fix the Code

```java
int student = 1;

while (student <= 100) {

    System.out.println("Processing Student " + student);

    student++;

}
```

Now the loop processes all 100 students.

### Step 5 — Add Validation

What if the number of students is negative?

What if the system receives zero?

What if the record count is unexpectedly large?

A production system should validate inputs and handle failures.

### Step 6 — Test

| Student Count | Expected Behavior |
|---:|---|
| 0 | Process zero records |
| 1 | Process one record |
| 10 | Process ten records |
| 100 | Process one hundred records |
| Negative | Reject invalid count |

### Step 7 — Engineering Trade-offs

For a small fixed number of records, a simple loop may be sufficient.

For a very large database:

- Use database pagination.
- Process records in batches.
- Avoid loading all records into memory.
- Monitor execution time.
- Handle failures and retries carefully.

### Career Connection

Understanding loops is essential for:

- Backend development.
- Database processing.
- Android development.
- Linux utilities.
- Systems programming.
- Data processing pipelines.

**A developer must understand not only how to repeat an operation, but also when to stop, how much work is performed and what happens when something goes wrong.**

---

# 🧪 16. Practical Internship Lab — Student Attendance Processing System

Now it's your turn to build something.

### Project Requirement

Create a Java program that processes student attendance.

The application should:

1. Store the number of students.
2. Accept attendance status for each student.
3. Count present students.
4. Count absent students.
5. Calculate attendance percentage.
6. Display the final report.

### Step 1 — Create Main.java

### Step 2 — Implement the Program

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter total students: ");

        int totalStudents = sc.nextInt();

        if (totalStudents <= 0) {

            System.out.println("Invalid student count.");

            sc.close();

            return;

        }

        int present = 0;

        int absent = 0;

        for (int i = 1; i <= totalStudents; i++) {

            System.out.print("Student " + i + " (1 = Present, 0 = Absent): ");

            int status = sc.nextInt();

            if (status == 1) {

                present++;

            } else if (status == 0) {

                absent++;

            } else {

                System.out.println("Invalid status. Enter again.");

                i--;

            }

        }

        double percentage = (present * 100.0) / totalStudents;

        System.out.println("\n===== ATTENDANCE REPORT =====");

        System.out.println("Total Students: " + totalStudents);

        System.out.println("Present: " + present);

        System.out.println("Absent: " + absent);

        System.out.println("Attendance Percentage: " + percentage + "%");

        sc.close();

    }

}
```

### Step 3 — Understand the Logic

```java
for (int i = 1; i <= totalStudents; i++)
```

Processes every student.

```java
if (status == 1)
```

Counts a present student.

```java
else if (status == 0)
```

Counts an absent student.

```java
i--;
```

If the input is invalid, the loop counter is decreased so that the next iteration repeats the same student number.

### Step 4 — Sample Input

```text
Enter total students: 4

Student 1 (1 = Present, 0 = Absent): 1
Student 2 (1 = Present, 0 = Absent): 1
Student 3 (1 = Present, 0 = Absent): 0
Student 4 (1 = Present, 0 = Absent): 1
```

### Step 5 — Expected Output

```text
===== ATTENDANCE REPORT =====

Total Students: 4
Present: 3
Absent: 1
Attendance Percentage: 75.0%
```

### Step 6 — Testing

Try:

- All students present.
- All students absent.
- One student.
- Invalid attendance status.
- Zero students.
- Negative student count.

### Professional Improvement

This version stores only the attendance counts.

A more advanced system would store individual student records, student IDs, timestamps and attendance history.

Also, `i--` is a simple way to retry the current iteration in this example. In production code, a dedicated input-validation loop or helper method would usually be clearer.

---

# 🧰 17. Debugging Common Loop Errors

A good programmer does not just write loops.

A good programmer knows how to debug them.

## Error 01 — Off-by-One Error

Incorrect:

```java
for (int i = 1; i < 5; i++) {

    System.out.println(i);

}
```

Output:

```text
1
2
3
4
```

But what if you wanted 1 to 5?

Correct:

```java
for (int i = 1; i <= 5; i++) {

    System.out.println(i);

}
```

The difference between `<` and `<=` matters.

This type of bug is called an off-by-one error.

## Error 02 — Incorrect Update

Incorrect:

```java
int i = 1;

while (i <= 5) {

    System.out.println(i);

    i--;

}
```

The variable decreases instead of increasing.

The condition remains true, so the loop does not terminate normally.

Correct:

```java
i++;
```

## Error 03 — Incorrect Semicolon

Incorrect:

```java
for (int i = 1; i <= 5; i++);

{

    System.out.println("Hello");

}
```

The semicolon creates an empty loop.

The block after it is independent and executes once.

Correct:

```java
for (int i = 1; i <= 5; i++) {

    System.out.println("Hello");

}
```

## Error 04 — Updating the Wrong Variable

Incorrect:

```java
int i = 1;

while (i <= 5) {

    int j = 1;

    System.out.println(i);

    j++;

}
```

`i` never changes.

Therefore, the loop continues forever.

Correct:

```java
int i = 1;

while (i <= 5) {

    System.out.println(i);

    i++;

}
```

## Error 05 — Wrong Nested Loop Condition

Suppose you want a triangle with 5 rows.

Incorrect:

```java
for (int i = 1; i <= 5; i++) {

    for (int j = 1; j <= 5; j++) {

        System.out.print("* ");

    }

    System.out.println();

}
```

This produces a square, not a triangle.

Correct:

```java
for (int i = 1; i <= 5; i++) {

    for (int j = 1; j <= i; j++) {

        System.out.print("* ");

    }

    System.out.println();

}
```

---

# 🎓 18. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define loop in Java.
2. What is an entry-controlled loop?
3. What is an exit-controlled loop?
4. Define while loop.
5. Define do-while loop.
6. What is a for loop?
7. What is a nested loop?
8. What is an infinite loop?
9. What is the purpose of break?
10. What is the purpose of continue?
11. Define enhanced for loop.
12. What is off-by-one error?

## Important 5-Mark Questions

1. Explain while loop with syntax and example.
2. Explain do-while loop with an example.
3. Explain for loop with syntax and flowchart.
4. Differentiate between while and do-while.
5. Differentiate between for and while.
6. Explain nested loops with an example.
7. Explain break and continue statements.
8. Explain infinite loops with examples.
9. Explain enhanced for loop.

## Important 10-Mark Questions

1. Explain different looping statements in Java with syntax, flowcharts and examples.
2. Differentiate between for, while and do-while loops.
3. Explain nested loops with a suitable Java program.
4. Explain break and continue with examples.
5. Write a Java program to print the multiplication table of a given number.
6. Write a Java program to find the factorial of a number.
7. Write a Java program to print a right-angled triangle pattern using nested loops.
8. Explain infinite loops and their causes.

### AKTU Answer-Writing Strategy

For a 10-mark loop question, structure your answer like this:

1. Introduction.
2. Definition.
3. Syntax.
4. Flowchart.
5. Working explanation.
6. Java program.
7. Dry run.
8. Output.
9. Applications.

For comparison questions, include a table.

For programming questions, include correct indentation and output.

---

# 🧩 19. Internship Assignments

Your senior developer has assigned three tasks.

Don't immediately look for solutions.

First, understand the problem and design the logic.

## 🟢 Assignment 01 — Beginner

### Task: Number Analyzer

Create a Java program that:

1. Accepts a positive integer.
2. Prints all numbers from 1 to that integer.
3. Prints all even numbers in that range.
4. Calculates the sum of all numbers.
5. Counts how many odd numbers exist.

Requirements:

- Use a `for` loop.
- Use an `if` statement.
- Use an accumulator variable.
- Test different inputs.

Skills tested:

- Loop control.
- Arithmetic.
- Conditions.
- Counting and accumulation.

## 🟡 Assignment 02 — Intermediate

### Task: Multiplication Table Generator

Create a program that:

1. Accepts a number.
2. Prints its multiplication table.
3. Allows the user to generate another table.
4. Stops when the user selects Exit.

Requirements:

- Use `do-while`.
- Use `switch`.
- Use `for`.
- Validate the input.

Skills tested:

- Menu-driven programming.
- Loop combinations.
- Switch statements.
- Input validation.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Console-Based Student Performance Analyzer

Build an application that:

1. Accepts the number of students.
2. Accepts marks for each student.
3. Validates marks between 0 and 100.
4. Calculates each student's grade.
5. Calculates class average.
6. Finds the highest marks.
7. Finds the lowest marks.
8. Counts passed students.
9. Counts failed students.
10. Displays a complete class report.

Requirements:

- Use nested loops where appropriate.
- Use `for` or `while`.
- Use `if-else-if`.
- Use `break` or `continue` where appropriate.
- Handle invalid input.
- Test boundary conditions.

Skills tested:

- Program design.
- Loop control.
- Data processing.
- Conditional logic.
- Testing.
- Debugging.

---

# 🧠 20. Final Knowledge Check

Answer these questions without looking at the notes.

1. What is a loop?
2. Why are loops required in programming?
3. Explain entry-controlled loops.
4. Explain exit-controlled loops.
5. Why does do-while execute at least once?
6. Explain the three components of a for loop.
7. What is a nested loop?
8. How many times does an inner loop execute when the outer loop executes 4 times and the inner loop executes 5 times per outer iteration?
9. What is an infinite loop?
10. What causes an infinite loop?
11. Differentiate between break and continue.
12. What is an enhanced for loop?
13. What is an off-by-one error?
14. What is the time complexity of two fully nested loops, each running n times?
15. Why should loop termination conditions be tested?

---

# 🏁 21. Internship Day 08 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Loop concept | Understand repetition |
| while | Implement condition-based loops |
| do-while | Execute at least once |
| for | Implement counting loops |
| Nested loops | Process rows and columns |
| Pattern printing | Generate patterns logically |
| Infinite loops | Identify termination problems |
| break | Exit loops |
| continue | Skip iterations |
| Enhanced for | Process arrays and collections |
| Dry run | Trace loop execution |
| Complexity | Understand basic loop performance |
| Debugging | Fix loop-related bugs |
| Testing | Verify boundary conditions |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned how to automate repetitive operations.

You now understand:

- Why loops are needed.
- for loop.
- while loop.
- do-while loop.
- Nested loops.
- Pattern printing.
- Infinite loops.
- break and continue.
- Enhanced for loop.
- Loop debugging.
- Basic time complexity.
- Practical attendance processing.

### 🏅 The Most Important Lesson

A beginner writes the same instruction again and again.

A programmer uses loops.

An engineer designs loops that are efficient, predictable, maintainable and safe.

**Your goal is not just to make Java repeat something. Your goal is to control exactly what repeats, how often it repeats and when it stops.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 09 — Methods, Parameters, Return Values & Recursion

Imagine your program has 500 lines.

The same calculation is required at 10 different places.

Will you copy-paste the same code 10 times?

Senior developer: "PLEASE DON'T!" 😭😂

Next, you will learn how to divide a large program into smaller reusable blocks called methods.

Topics:

- What are methods?
- Method declaration and definition.
- Method calling.
- Parameters and arguments.
- Return values.
- Void methods.
- Method overloading.
- Scope of variables.
- Recursion.
- Stack behavior during recursion.
- Practical calculator project.
- Hypothetical industry debugging scenario.

**See you in Internship Day 09!** ☕💻
